• Introduced Adaptive Core types • Introduced exception-less API • Refined DDS network binding • Minor changes and bugfixes

• Datatype Namespaces changed

• Automatic Reconnection of Proxies

• Improved specification of SOME/IP

• DDS Network Binding

• E2E Protected Methods

• Introduction of Fields

functional behavior

communication • Introduction of TLV

• Initial release

— AUTOSAR CONFIDENTIAL —

• Minor changes and bugfixes

• Introduction of E2E protected

• Minor changes and bugfixes

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-0-0"></span>**Document Title** Specification of Communication

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 717

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 302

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

2 of 302

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other functional clusters](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-28-0) 29

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[7.1 General description](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.1 Architectural concepts](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.2 Design decisions](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.3 Communication paradigms](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [7.2 End-to-end communication protection for Events](#page-32-0) . . . . . . . . . . . . 33 [7.2.1 Publisher](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.2.2 Subscriber - Update](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [7.2.2.1 Case 1 - there are one or more serialized samples](#page-36-0) . 37 [7.2.2.2 Case 2 - there are no serialized samples](#page-36-1) . . . . . . . 37 [7.2.3 Subscriber - GetCachedSamples](#page-37-0) . . . . . . . . . . . . . . . . 38 [7.2.4 Subscriber - Access to E2E information](#page-37-1) . . . . . . . . . . . . 38 [7.3 End-to-end communication protection for Methods](#page-37-2) . . . . . . . . . . . 38 [7.4 Network binding](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.4.1 SOME/IP Network binding](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [7.4.1.1 Service Discovery](#page-39-1) . . . . . . . . . . . . . . . . . . . 40 [7.4.1.2 Accumulation of SOME/IP messages](#page-46-0) . . . . . . . . . 47 [7.4.1.3 Handling Events](#page-48-0) . . . . . . . . . . . . . . . . . . . . 49 [7.4.1.4 Handling Method Calls](#page-51-0) . . . . . . . . . . . . . . . . . 52 [7.4.1.5 Handling Fields](#page-59-0) . . . . . . . . . . . . . . . . . . . . . 60 [7.4.1.6 Serialization of Payload](#page-67-0) . . . . . . . . . . . . . . . . 68 [7.4.2 Signal-Based Network binding](#page-89-0) . . . . . . . . . . . . . . . . . 90 [7.4.3 DDS Network binding](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [7.4.3.1 Service Discovery](#page-90-1) . . . . . . . . . . . . . . . . . . . 91 [7.4.3.2 Handling Events](#page-98-0) . . . . . . . . . . . . . . . . . . . . 99 [7.4.3.3 Handling Method Calls](#page-104-0) . . . . . . . . . . . . . . . . . 105 [7.4.3.4 Handling Fields](#page-114-0) . . . . . . . . . . . . . . . . . . . . . 115 [7.4.3.5 Serialization of Payload](#page-126-0) . . . . . . . . . . . . . . . . 127

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . 8 [3.2 Related specification](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 Platform dependencies](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Table of Contents**

3 of 302

[7.5 Security](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [7.5.1 Access Control](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [7.5.2 Secure Communication](#page-130-0) . . . . . . . . . . . . . . . . . . . . . 131 [7.5.2.1 SOME/IP Network binding](#page-130-1) . . . . . . . . . . . . . . . 131 [7.5.2.2 DDS](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 137

[7.6 Communication API](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [7.6.1 Offer service](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 140 [7.6.2 Service skeleton creation](#page-139-1) . . . . . . . . . . . . . . . . . . . . 140 [7.6.3 Processing of service methods](#page-139-2) . . . . . . . . . . . . . . . . . 140 [7.6.4 Registering get handlers for fields](#page-140-0) . . . . . . . . . . . . . . . 141 [7.6.5 Registering set handlers for fields](#page-140-1) . . . . . . . . . . . . . . . 141 [7.6.6 Find service](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [7.6.7 Receive event by getting triggered](#page-141-1) . . . . . . . . . . . . . . . 142 [7.6.8 Call a service method](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . 143 [7.6.9 Update notification events for fields](#page-142-1) . . . . . . . . . . . . . . 143 [7.6.10 Instance Specifier Translation](#page-143-0) . . . . . . . . . . . . . . . . . . 144

[8 Communication API specification](#page-144-0) 145

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

4 of 302

[8.1 C++ language binding](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [8.1.1 API Header files](#page-144-2) . . . . . . . . . . . . . . . . . . . . . . . . . 145 [8.1.1.1 Service header files](#page-144-3) . . . . . . . . . . . . . . . . . . 145 [8.1.1.2 Common header file](#page-147-0) . . . . . . . . . . . . . . . . . . 148 [8.1.1.3 Types header file](#page-148-0) . . . . . . . . . . . . . . . . . . . . 149 [8.1.1.4 Implementation Types header files](#page-149-0) . . . . . . . . . . 150 [8.1.2 API Data Types](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . 152 [8.1.2.1 Service Identifier Data Types](#page-151-1) . . . . . . . . . . . . . 152 [8.1.2.2 Event Related Data Types](#page-155-0) . . . . . . . . . . . . . . . 156 [8.1.2.3 Method Related Data Types](#page-158-0) . . . . . . . . . . . . . . 159 [8.1.2.4 Generic Data Types](#page-159-0) . . . . . . . . . . . . . . . . . . 160 [8.1.2.5 Communication Payload Data Types](#page-169-0) . . . . . . . . . 170 [8.1.2.6 Error Types](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . 193 [8.1.2.7 E2E Related Data Types](#page-193-0) . . . . . . . . . . . . . . . . 194 [8.1.3 API Reference](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 197 [8.1.3.1 Object Creation via Construction Token](#page-197-0) . . . . . . . 198 [8.1.3.2 Offer service](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . 199 [8.1.3.3 Service skeleton creation](#page-198-1) . . . . . . . . . . . . . . . 199 [8.1.3.4 Send event](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . 202 [8.1.3.5 Provide a service method](#page-202-0) . . . . . . . . . . . . . . . 203 [8.1.3.6 Processing of service methods](#page-203-0) . . . . . . . . . . . . 204 [8.1.3.7 Registering get handlers for fields](#page-204-0) . . . . . . . . . . . 205 [8.1.3.8 Registering set handlers for fields](#page-205-0) . . . . . . . . . . . 206 [8.1.3.9 Find service](#page-205-1) . . . . . . . . . . . . . . . . . . . . . . . 206 [8.1.3.10 Service proxy creation](#page-208-0) . . . . . . . . . . . . . . . . . 209 [8.1.3.11 Service event subscription](#page-209-0) . . . . . . . . . . . . . . . 210 [8.1.3.12 Receive event using polling](#page-210-0) . . . . . . . . . . . . . . 211 [8.1.3.13 Receive event by getting triggered](#page-212-0) . . . . . . . . . . 213

[8.1.3.14 Call a service method](#page-212-1) . . . . . . . . . . . . . . . . . 213 [8.1.3.15 Get method for fields](#page-214-0) . . . . . . . . . . . . . . . . . . 215 [8.1.3.16 Set method for fields](#page-215-0) . . . . . . . . . . . . . . . . . . 216 [8.1.3.17 Instance Specifier Translation](#page-215-1) . . . . . . . . . . . . . 216

[A Mentioned Class Tables](#page-216-0) 217

[B History of Specification Items](#page-273-0) 274

[to AUTOSAR Release 17-10](#page-273-1) . . . . . . . . . . . . . . . . . . . . . . . . 274 [B.1.1 Added Traceables in 17-10](#page-273-2) . . . . . . . . . . . . . . . . . . . 274 [B.1.2 Changed Traceables in 17-10](#page-277-0) . . . . . . . . . . . . . . . . . . 278 [B.1.3 Deleted Traceables in 17-10](#page-279-0) . . . . . . . . . . . . . . . . . . 280

[to AUTOSAR Release 18-03](#page-279-1) . . . . . . . . . . . . . . . . . . . . . . . . 280 [B.2.1 Added Traceables in 18-03](#page-279-2) . . . . . . . . . . . . . . . . . . . 280 [B.2.2 Changed Traceables in 18-03](#page-283-0) . . . . . . . . . . . . . . . . . . 284 [B.2.3 Deleted Traceables in 18-03](#page-289-0) . . . . . . . . . . . . . . . . . . 290

[to AUTOSAR Release 18-10](#page-290-0) . . . . . . . . . . . . . . . . . . . . . . . . 291 [B.3.1 Added Traceables in 18-10](#page-290-1) . . . . . . . . . . . . . . . . . . . 291 [B.3.2 Changed Traceables in 18-10](#page-295-0) . . . . . . . . . . . . . . . . . . 296 [B.3.3 Deleted Traceables in 18-10](#page-300-0) . . . . . . . . . . . . . . . . . . 301

[B.1 Constraint and Specification Item History of this document according](#page-273-1)

[B.2 Constraint and Specification Item History of this document according](#page-279-1)

[B.3 Constraint and Specification Item History of this document according](#page-290-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

5 of 302

<span id="page-5-0"></span>**1 Introduction and functional overview**

ager software for central brokering and configuration.

and behavior descriptions of the ara::com API,

AUTOSAR platform foundation.

using polling.

6 of 302

This document contains the requirements on the functionality, API and the configuration of the AUTOSAR Adaptive Communication Management as part of the Adaptive

The Communication Management realizes Service Oriented Communication between Adaptive AUTOSAR Applications for all levels of communication, e.g. IntraProcess, InterProcess, InterMachine. It consists of potentially generated Service Provider Skeletons and Service Requester Proxies and optionally the generic Communication Man-

The Communication Management provides a build-in safety mechanism (E2E protection), which can be used for all levels of communication for events that are received

The documentation of the Communication Management consists of two documents:

• this document, providing the requirements on the ara::com API.

get an overview and understanding, and to read this document afterward.

• the ARAComAPI explanatory document [\[1\]](#page-7-2), providing explanations of the design

Therefore it is recommended to read the ARAComAPI explanatory document first to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

<span id="page-6-1"></span>CM Communication Management

TCP Transmission Control Protocol UDP User Datagram Protocol

DDS Data Distribution Service

E2E End-to-end communication protection SoC Service-Oriented Communication SecOC Secure Onboard Communication DTLS Datagram Transport Layer Security

RTPS Real Time Publish Subscribe Protocol

**Abbreviation / Acronym: Description:**

TTL Time To Live TLV Tag-Length-Value RPC Remote Procedure Call QoS Quality of Service BOM Byte Order Mark

**Term: Description:**

7 of 302

IP Internet Protocol

The glossary below includes acronyms and abbreviations relevant to the Communica-

serializedSample A serializedSample is the serialization of a C++ object to an array

Service Binding Act of connecting a Service Requester to a concrete Service Instance of a Service Provider. Multi-Binding Multi-Binding describes setups having multiple connections im-

— AUTOSAR CONFIDENTIAL —

serialized data.

and consists of the header that is part of e2e protection and the

plemented by different technical transport layers and protocol between different instances of a single proxy or skeleton class, e.g.:

with different skeleton instances.

mechanisms to get contacted.

• A proxy class uses different transport/IPC to communicate

• Different proxy instances for the same skeleton instance uses different transport/IPC to communicate with this instance: The skeleton instance supports multiple transport

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion Management that are not included in the AUTOSAR glossary [\[2\]](#page-7-3).

SOME/IP Scalable service-Oriented MiddlewarE over IP

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_EXP\_ARAComAPI

<span id="page-7-2"></span>[1] Explanation of ara::com API

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-7-5"></span>[4] E2E Protocol Specification

<span id="page-7-7"></span>[6] Specification of Manifest

<span id="page-7-8"></span>[7] Requirements on E2E AUTOSAR\_RS\_E2E

AUTOSAR\_PRS\_E2EProtocol

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-7-9"></span>[8] Requirements on Communication Management AUTOSAR\_RS\_CommunicationManagement

<span id="page-7-10"></span>[9] Middleware for Real-time and Embedded Systems <http://doi.acm.org/10.1145/508448.508472>

<http://dl.acm.org/citation.cfm?id=776816.776917>

<span id="page-7-12"></span>[11] Reference Model for Service Oriented Architecture 1.0

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-7-13"></span>[12] SOME/IP Service Discovery Protocol Specification

<span id="page-7-14"></span>[13] Specification of Platform Types

AUTOSAR\_SWS\_PlatformTypes

http://www.ietf.org/rfc/rfc3629.txt

AUTOSAR\_SWS\_SocketAdaptor

<span id="page-7-18"></span>[17] Data Distribution Service (DDS), Version 1.4

<span id="page-7-16"></span>[15] UTF-16, an encoding of ISO 10646 http://www.ietf.org/rfc/rfc2781.txt

<span id="page-7-17"></span>[16] Specification of Socket Adaptor

8 of 302

<span id="page-7-15"></span>[14] UTF-8, a transformation format of ISO 10646

<span id="page-7-11"></span>[10] Patterns, Frameworks, and Middleware: Their Synergistic Relationships

<https://www.oasis-open.org/committees/download.php/19679/soa-rm-cs.pdf>

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-7-6"></span>[5] SOME/IP Protocol Specification

<span id="page-7-3"></span>[2] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-4"></span>[3] General Requirements specific to Adaptive Platform

<http://www.omg.org/spec/DDS/1.4>

<span id="page-8-3"></span>[20] RPC over DDS, Version 1.0

<span id="page-8-6"></span>[23] DDS Security, Version 1.1

<span id="page-8-1"></span>[18] DDS Interoperability Wire Protocol, Version 2.2 <http://www.omg.org/spec/DDSI-RTPS/2.2>

<https://www.omg.org/spec/DDS-XTypes/1.2>

<https://www.omg.org/spec/DDS-RPC/1.0>

<span id="page-8-5"></span>[22] Interface Definition Language (IDL), Version 4.2

<https://www.omg.org/spec/IDL/4.2>

<span id="page-8-7"></span>[24] Methodology for Adaptive Platform

AUTOSAR\_SWS\_General

<span id="page-8-11"></span>[28] Software Component Template

<span id="page-8-0"></span>**3.2 Related specification**

eral], which is also valid for the [CM](#page-6-1).

quired specification for [CM](#page-6-1).

9 of 302

<http://www.iso.org>

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-8-8"></span>[25] General Specification of Adaptive Platform

<span id="page-8-4"></span>[21] ISO/IEC C++ 2003 Language DDS PSM, Version 1.0 <https://www.omg.org/spec/DDS-PSM-Cxx/1.0>

<https://www.omg.org/spec/DDS-SECURITY/1.1>

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-8-9"></span>[26] ISO/IEC 14882:2011, Information technology – Programming languages – C++

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-7-4) RS Gen-

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<span id="page-8-10"></span>[27] N4659: Working Draft, Standard for ProgrammingLanguage C++

<span id="page-8-2"></span>[19] Extensible and Dynamic Topic Types for DDS, Version 1.2

<span id="page-9-0"></span>**4 Constraints and assumptions**

The current version of this document is missing some functionality which is not standardized and specified within the *SWS Communication Management* document but described in *Explanation of ara::com API* [\[1\]](#page-7-2) and implemented in the demonstrator

Currently it is not specified what happens if local buffers are full because the

application accesses data slower than they are received over the network.

The Signal to Service mapping in this specification does not contain behavior specifi-

The E2E communication protection works only for events which are polled and which are transmitted at least once per fault tolerant time interval. This means, it requires:

In case Update or Send are not invoked periodically, then some communication failure modes are not detected (loss, delay and possibly also repetition). In this case, if E2E is used, then additional measures need to be taken at application level to address those

The values of the following E2E parameters are defined by the standard and shall not

The following limitations regarding optionality introduced with the Tag-Length-Value

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The Specification does not support the existence of optional method arguments.

• Periodic invocation of the method Update in a polling mode

• Periodic or mixed-periodic invocation of the method Send

[EndToEndTransformationComSpecProps](#page-236-0) are not supported.

serialization principle described in [\[5\]](#page-7-6) and [\[6\]](#page-7-7) apply:

• **Optional method arguments**

<span id="page-9-1"></span>**4.1 Limitations**

• **Local Buffer Overruns**

non-detected failure modes.

be changed. See [\[4\]](#page-7-5).

• dataIdMode

• counterOffset

• dataIdNibbleOffset

• crcOffset

• offset

10 of 302

code:

cation.

<span id="page-10-0"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

11 of 302

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-11-0"></span>**5 Dependencies to other functional clusters**

The Communication Management is dependent on the E2E protection protocol defined in [\[7\]](#page-7-8) and [\[4\]](#page-7-5). The E2E interfaces are used to execute end-to-end communication

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

protection between Service Provider Skeletons and Service Requester Proxies.

<span id="page-11-1"></span>**5.1 Platform dependencies**

12 of 302

[\[SWS\\_CM\\_10432\]](#page-193-1)

[\[SWS\\_CM\\_10375\]](#page-149-4)

[\[SWS\\_CM\\_10409\]](#page-192-1)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The following tables reference the requirements specified in the Requirements on Com-

Please note that if a requirement contained in [\[8\]](#page-7-9) is not mentioned in the below table, it

munication Management document [\[8\]](#page-7-9) and links to the fulfilment of these.

**Requirement Description Satisfied by**

environment.

shall represent a rich and modern programming

Management shall provide a standardized header file structure for each service.

define the namespace for the

Management shall define how language specific data types are derived from modeled data

— AUTOSAR CONFIDENTIAL —

respective service.

<span id="page-12-0"></span>**6 Requirements Tracing**

means that is not fulfilled by this document.

<span id="page-12-1"></span>**[RS\_CM\_00001]** The Communication

<span id="page-12-3"></span>**[RS\_CM\_00003]** The Communication

13 of 302

<span id="page-12-4"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-12-2"></span>**[RS\_CM\_00002]** The service header files shall

types.

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_01001\]](#page-147-1) [\[SWS\\_CM\\_01002\]](#page-144-4) [\[SWS\\_CM\\_01004\]](#page-144-5) [\[SWS\\_CM\\_01012\]](#page-147-2) [\[SWS\\_CM\\_01013\]](#page-148-1) [\[SWS\\_CM\\_01017\]](#page-148-2) [\[SWS\\_CM\\_01019\]](#page-149-1) [\[SWS\\_CM\\_01020\]](#page-144-6) [\[SWS\\_CM\\_10370\]](#page-148-3) [\[SWS\\_CM\\_10372\]](#page-147-3) [\[SWS\\_CM\\_10373\]](#page-149-2) [\[SWS\\_CM\\_10374\]](#page-149-3)

[\[SWS\\_CM\\_01005\]](#page-145-0) [\[SWS\\_CM\\_01006\]](#page-145-1) [\[SWS\\_CM\\_01007\]](#page-145-2) [\[SWS\\_CM\\_01008\]](#page-148-4) [\[SWS\\_CM\\_01009\]](#page-145-3) [\[SWS\\_CM\\_01015\]](#page-146-0) [\[SWS\\_CM\\_01018\]](#page-148-5) [\[SWS\\_CM\\_01031\]](#page-146-1)

[\[SWS\\_CM\\_00400\]](#page-173-0) [\[SWS\\_CM\\_00402\]](#page-173-1) [\[SWS\\_CM\\_00403\]](#page-174-0) [\[SWS\\_CM\\_00404\]](#page-175-0) [\[SWS\\_CM\\_00405\]](#page-177-0) [\[SWS\\_CM\\_00406\]](#page-181-0) [\[SWS\\_CM\\_00407\]](#page-183-0) [\[SWS\\_CM\\_00408\]](#page-184-0) [\[SWS\\_CM\\_00409\]](#page-186-0) [\[SWS\\_CM\\_00410\]](#page-190-0) [\[SWS\\_CM\\_00411\]](#page-170-0) [\[SWS\\_CM\\_00414\]](#page-177-1) [\[SWS\\_CM\\_00421\]](#page-170-1) [\[SWS\\_CM\\_00423\]](#page-169-1) [\[SWS\\_CM\\_00424\]](#page-190-1) [\[SWS\\_CM\\_00425\]](#page-191-0) [\[SWS\\_CM\\_00426\]](#page-191-1) [\[SWS\\_CM\\_00450\]](#page-185-0) [\[SWS\\_CM\\_00452\]](#page-185-1) [\[SWS\\_CM\\_00503\]](#page-184-1) [\[SWS\\_CM\\_00504\]](#page-173-2) [\[SWS\\_CM\\_00505\]](#page-187-0) [\[SWS\\_CM\\_00509\]](#page-182-0) [\[SWS\\_CM\\_01032\]](#page-179-0) [\[SWS\\_CM\\_10376\]](#page-191-2) [\[SWS\\_CM\\_10392\]](#page-165-0) [\[SWS\\_CM\\_10393\]](#page-166-0) [\[SWS\\_CM\\_10394\]](#page-166-1) [\[SWS\\_CM\\_10395\]](#page-166-2) [\[SWS\\_CM\\_10396\]](#page-167-0) [\[SWS\\_CM\\_10397\]](#page-167-1) [\[SWS\\_CM\\_10398\]](#page-167-2) [\[SWS\\_CM\\_10399\]](#page-167-3) [\[SWS\\_CM\\_10400\]](#page-167-4) [\[SWS\\_CM\\_10401\]](#page-167-5) [\[SWS\\_CM\\_10402\]](#page-168-0) [\[SWS\\_CM\\_10403\]](#page-168-1) [\[SWS\\_CM\\_10404\]](#page-168-2) [\[SWS\\_CM\\_10405\]](#page-168-3) [\[SWS\\_CM\\_10406\]](#page-168-4) [\[SWS\\_CM\\_10407\]](#page-168-5) [\[SWS\\_CM\\_10408\]](#page-169-2)

[\[SWS\\_CM\\_11031\]](#page-93-1)

[\[SWS\\_CM\\_11264\]](#page-193-2)

[\[SWS\\_CM\\_11005\]](#page-94-0)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

shall provide an interface to offer

shall provide an interface to find

shall provide an interface to subscribe to a specific event provided by an instance of a

shall provide an interface to stop the subscription to an event of a

shall provide an interface to stop

shall provide a means to monitor the state of the subscription to

— AUTOSAR CONFIDENTIAL —

certain service

service instance

offering services

<span id="page-13-0"></span>**[RS\_CM\_00101]** Communication Management

<span id="page-13-1"></span>**[RS\_CM\_00102]** Communication Management

<span id="page-13-3"></span>**[RS\_CM\_00103]** Communication Management

<span id="page-13-4"></span>**[RS\_CM\_00104]** Communication Management

<span id="page-13-2"></span>**[RS\_CM\_00105]** Communication Management

<span id="page-13-5"></span>**[RS\_CM\_00106]** Communication Management

14 of 302

an event

services

services

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_00002\]](#page-196-1) [\[SWS\\_CM\\_00101\]](#page-198-2) [\[SWS\\_CM\\_00102\]](#page-139-3) [\[SWS\\_CM\\_00103\]](#page-139-4) [\[SWS\\_CM\\_00130\]](#page-198-3) [\[SWS\\_CM\\_00134\]](#page-201-1) [\[SWS\\_CM\\_00135\]](#page-201-2) [\[SWS\\_CM\\_00152\]](#page-199-0) [\[SWS\\_CM\\_00153\]](#page-200-0) [\[SWS\\_CM\\_00201\]](#page-39-2) [\[SWS\\_CM\\_00203\]](#page-41-0) [\[SWS\\_CM\\_00302\]](#page-152-0) [\[SWS\\_CM\\_00319\]](#page-152-1) [\[SWS\\_CM\\_00350\]](#page-152-2) [\[SWS\\_CM\\_10410\]](#page-139-5) [\[SWS\\_CM\\_10433\]](#page-197-1) [\[SWS\\_CM\\_10434\]](#page-198-4) [\[SWS\\_CM\\_10435\]](#page-199-1) [\[SWS\\_CM\\_10436\]](#page-200-1) [\[SWS\\_CM\\_10437\]](#page-200-2) [\[SWS\\_CM\\_10450\]](#page-139-6) [\[SWS\\_CM\\_10451\]](#page-139-7) [\[SWS\\_CM\\_11001\]](#page-90-2) [\[SWS\\_CM\\_11002\]](#page-91-0) [\[SWS\\_CM\\_11003\]](#page-91-1) [\[SWS\\_CM\\_11004\]](#page-93-0) [\[SWS\\_CM\\_11029\]](#page-92-0) [\[SWS\\_CM\\_11030\]](#page-92-1)

[\[SWS\\_CM\\_00004\]](#page-196-2) [\[SWS\\_CM\\_00122\]](#page-205-2) [\[SWS\\_CM\\_00123\]](#page-206-0) [\[SWS\\_CM\\_00124\]](#page-141-2) [\[SWS\\_CM\\_00125\]](#page-207-0) [\[SWS\\_CM\\_00131\]](#page-208-1) [\[SWS\\_CM\\_00136\]](#page-208-2) [\[SWS\\_CM\\_00137\]](#page-208-3) [\[SWS\\_CM\\_00202\]](#page-40-0) [\[SWS\\_CM\\_00209\]](#page-40-1) [\[SWS\\_CM\\_00302\]](#page-152-0) [\[SWS\\_CM\\_00303\]](#page-153-0) [\[SWS\\_CM\\_00304\]](#page-154-0) [\[SWS\\_CM\\_00312\]](#page-153-1) [\[SWS\\_CM\\_00317\]](#page-154-1) [\[SWS\\_CM\\_00318\]](#page-154-2) [\[SWS\\_CM\\_00319\]](#page-152-1) [\[SWS\\_CM\\_00383\]](#page-155-1) [\[SWS\\_CM\\_00622\]](#page-206-1) [\[SWS\\_CM\\_00623\]](#page-207-1) [\[SWS\\_CM\\_10382\]](#page-141-3) [\[SWS\\_CM\\_10438\]](#page-208-4) [\[SWS\\_CM\\_11006\]](#page-95-0) [\[SWS\\_CM\\_11007\]](#page-95-1) [\[SWS\\_CM\\_11008\]](#page-95-2) [\[SWS\\_CM\\_11009\]](#page-95-3) [\[SWS\\_CM\\_11010\]](#page-96-0) [\[SWS\\_CM\\_11011\]](#page-97-0) [\[SWS\\_CM\\_11012\]](#page-97-1) [\[SWS\\_CM\\_11041\]](#page-126-1)

[\[SWS\\_CM\\_00005\]](#page-196-3) [\[SWS\\_CM\\_00141\]](#page-209-1) [\[SWS\\_CM\\_00205\]](#page-43-0) [\[SWS\\_CM\\_00310\]](#page-158-1) [\[SWS\\_CM\\_00311\]](#page-158-2) [\[SWS\\_CM\\_00313\]](#page-210-1) [\[SWS\\_CM\\_00314\]](#page-210-2) [\[SWS\\_CM\\_00315\]](#page-210-3) [\[SWS\\_CM\\_10377\]](#page-42-0) [\[SWS\\_CM\\_10381\]](#page-43-1) [\[SWS\\_CM\\_11018\]](#page-99-0) [\[SWS\\_CM\\_11019\]](#page-100-0) [\[SWS\\_CM\\_11020\]](#page-100-1) [\[SWS\\_CM\\_11133\]](#page-115-0) [\[SWS\\_CM\\_11134\]](#page-115-1) [\[SWS\\_CM\\_11135\]](#page-116-0)

[\[SWS\\_CM\\_00151\]](#page-209-2) [\[SWS\\_CM\\_00207\]](#page-46-1) [\[SWS\\_CM\\_00310\]](#page-158-1) [\[SWS\\_CM\\_00311\]](#page-158-2) [\[SWS\\_CM\\_00313\]](#page-210-1) [\[SWS\\_CM\\_00314\]](#page-210-2) [\[SWS\\_CM\\_00315\]](#page-210-3) [\[SWS\\_CM\\_10378\]](#page-45-0) [\[SWS\\_CM\\_11021\]](#page-101-0) [\[SWS\\_CM\\_11136\]](#page-116-1)

[\[SWS\\_CM\\_00111\]](#page-198-5) [\[SWS\\_CM\\_00204\]](#page-42-1)

[\[SWS\\_CM\\_00310\]](#page-158-1) [\[SWS\\_CM\\_00311\]](#page-158-2) [\[SWS\\_CM\\_00313\]](#page-210-1) [\[SWS\\_CM\\_00314\]](#page-210-2) [\[SWS\\_CM\\_00315\]](#page-210-3) [\[SWS\\_CM\\_00316\]](#page-209-3) [\[SWS\\_CM\\_00333\]](#page-209-4) [\[SWS\\_CM\\_00334\]](#page-209-5) [\[SWS\\_CM\\_11022\]](#page-101-1) [\[SWS\\_CM\\_11027\]](#page-103-0) [\[SWS\\_CM\\_11028\]](#page-103-1) [\[SWS\\_CM\\_11137\]](#page-116-2) [\[SWS\\_CM\\_11142\]](#page-116-3) [\[SWS\\_CM\\_11143\]](#page-116-4)

**Requirement Description Satisfied by**

offered service

Service IDs

shall provide a means to automatically update a proxy instance in case of restart of the

Management shall transform Fully Qualified Service IDs to communication protocol specific

shall provide an API to send events to other applications

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-14-2"></span>**[RS\_CM\_00107]** Communication Management

<span id="page-14-1"></span>**[RS\_CM\_00201]** Communication Management

15 of 302

<span id="page-14-0"></span>**[RS\_CM\_00200]** The Communication

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_00313\]](#page-210-1) [\[SWS\\_CM\\_00314\]](#page-210-2) [\[SWS\\_CM\\_00315\]](#page-210-3) [\[SWS\\_CM\\_10383\]](#page-208-5)

[\[SWS\\_CM\\_00102\]](#page-139-3) [\[SWS\\_CM\\_00202\]](#page-40-0) [\[SWS\\_CM\\_00203\]](#page-41-0) [\[SWS\\_CM\\_00205\]](#page-43-0) [\[SWS\\_CM\\_01010\]](#page-151-2) [\[SWS\\_CM\\_10291\]](#page-49-0) [\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10293\]](#page-50-0) [\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10303\]](#page-53-1) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10314\]](#page-57-0) [\[SWS\\_CM\\_10323\]](#page-60-0) [\[SWS\\_CM\\_10325\]](#page-61-0) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10346\]](#page-66-0) [\[SWS\\_CM\\_10377\]](#page-42-0) [\[SWS\\_CM\\_10381\]](#page-43-1) [\[SWS\\_CM\\_11001\]](#page-90-2) [\[SWS\\_CM\\_11002\]](#page-91-0) [\[SWS\\_CM\\_11003\]](#page-91-1) [\[SWS\\_CM\\_11004\]](#page-93-0) [\[SWS\\_CM\\_11006\]](#page-95-0) [\[SWS\\_CM\\_11007\]](#page-95-1) [\[SWS\\_CM\\_11008\]](#page-95-2) [\[SWS\\_CM\\_11009\]](#page-95-3) [\[SWS\\_CM\\_11010\]](#page-96-0) [\[SWS\\_CM\\_11011\]](#page-97-0) [\[SWS\\_CM\\_11012\]](#page-97-1) [\[SWS\\_CM\\_11013\]](#page-98-1) [\[SWS\\_CM\\_11014\]](#page-98-2) [\[SWS\\_CM\\_11029\]](#page-92-0) [\[SWS\\_CM\\_11030\]](#page-92-1) [\[SWS\\_CM\\_11031\]](#page-93-1) [\[SWS\\_CM\\_11041\]](#page-126-1) [\[SWS\\_CM\\_11101\]](#page-104-1) [\[SWS\\_CM\\_11102\]](#page-106-0) [\[SWS\\_CM\\_11107\]](#page-111-0) [\[SWS\\_CM\\_11151\]](#page-123-0) [\[SWS\\_CM\\_90403\]](#page-34-1) [\[SWS\\_CM\\_90409\]](#page-36-2) [\[SWS\\_CM\\_90414\]](#page-36-3)

[\[SWS\\_CM\\_00003\]](#page-196-4) [\[SWS\\_CM\\_00162\]](#page-201-3) [\[SWS\\_CM\\_00252\]](#page-70-0) [\[SWS\\_CM\\_00253\]](#page-70-1) [\[SWS\\_CM\\_00254\]](#page-71-0) [\[SWS\\_CM\\_00255\]](#page-71-1) [\[SWS\\_CM\\_00256\]](#page-72-0) [\[SWS\\_CM\\_00257\]](#page-81-0) [\[SWS\\_CM\\_00258\]](#page-82-0) [\[SWS\\_CM\\_00259\]](#page-82-1) [\[SWS\\_CM\\_00260\]](#page-83-0) [\[SWS\\_CM\\_00264\]](#page-85-0) [\[SWS\\_CM\\_00265\]](#page-86-0) [\[SWS\\_CM\\_00308\]](#page-157-0) [\[SWS\\_CM\\_10034\]](#page-67-1) [\[SWS\\_CM\\_10036\]](#page-69-0) [\[SWS\\_CM\\_10037\]](#page-68-0) [\[SWS\\_CM\\_10042\]](#page-70-2) [\[SWS\\_CM\\_10053\]](#page-77-0) [\[SWS\\_CM\\_10054\]](#page-77-1) [\[SWS\\_CM\\_10055\]](#page-77-2) [\[SWS\\_CM\\_10056\]](#page-77-3) [\[SWS\\_CM\\_10057\]](#page-77-4) [\[SWS\\_CM\\_10058\]](#page-78-0) [\[SWS\\_CM\\_10059\]](#page-78-1) [\[SWS\\_CM\\_10060\]](#page-78-2) [\[SWS\\_CM\\_10070\]](#page-84-0) [\[SWS\\_CM\\_10072\]](#page-84-1) [\[SWS\\_CM\\_10076\]](#page-83-1) [\[SWS\\_CM\\_10088\]](#page-87-0) [\[SWS\\_CM\\_10098\]](#page-89-1) [\[SWS\\_CM\\_10099\]](#page-89-2) [\[SWS\\_CM\\_10218\]](#page-72-1) [\[SWS\\_CM\\_10219\]](#page-72-2) [\[SWS\\_CM\\_10222\]](#page-83-2) [\[SWS\\_CM\\_10226\]](#page-88-0) [\[SWS\\_CM\\_10227\]](#page-88-1) [\[SWS\\_CM\\_10234\]](#page-83-3) [\[SWS\\_CM\\_10235\]](#page-83-4) [\[SWS\\_CM\\_10242\]](#page-78-3) [\[SWS\\_CM\\_10245\]](#page-80-0) [\[SWS\\_CM\\_10247\]](#page-80-1) [\[SWS\\_CM\\_10248\]](#page-77-5) [\[SWS\\_CM\\_10250\]](#page-88-2) [\[SWS\\_CM\\_10251\]](#page-88-3) [\[SWS\\_CM\\_10252\]](#page-70-3) [\[SWS\\_CM\\_10253\]](#page-71-2) [\[SWS\\_CM\\_10254\]](#page-88-4)

**Requirement Description Satisfied by**

<span id="page-15-1"></span>**[RS\_CM\_002013]** No description [\[SWS\\_CM\\_11108\]](#page-111-1)

shall provide an API to the application to poll received

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-15-0"></span>**[RS\_CM\_00202]** Communication Management

16 of 302

events

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_10255\]](#page-88-5) [\[SWS\\_CM\\_10256\]](#page-81-1) [\[SWS\\_CM\\_10257\]](#page-83-5) [\[SWS\\_CM\\_10258\]](#page-82-2) [\[SWS\\_CM\\_10259\]](#page-67-2) [\[SWS\\_CM\\_10260\]](#page-67-3) [\[SWS\\_CM\\_10261\]](#page-85-1) [\[SWS\\_CM\\_10262\]](#page-85-2) [\[SWS\\_CM\\_10263\]](#page-68-1) [\[SWS\\_CM\\_10264\]](#page-86-1) [\[SWS\\_CM\\_10265\]](#page-87-1) [\[SWS\\_CM\\_10266\]](#page-87-2) [\[SWS\\_CM\\_10267\]](#page-86-2) [\[SWS\\_CM\\_10268\]](#page-70-4) [\[SWS\\_CM\\_10269\]](#page-71-3) [\[SWS\\_CM\\_10270\]](#page-71-4) [\[SWS\\_CM\\_10271\]](#page-78-4) [\[SWS\\_CM\\_10272\]](#page-78-5) [\[SWS\\_CM\\_10273\]](#page-78-6) [\[SWS\\_CM\\_10274\]](#page-79-0) [\[SWS\\_CM\\_10275\]](#page-79-1) [\[SWS\\_CM\\_10276\]](#page-79-2) [\[SWS\\_CM\\_10277\]](#page-79-3) [\[SWS\\_CM\\_10278\]](#page-79-4) [\[SWS\\_CM\\_10279\]](#page-81-2) [\[SWS\\_CM\\_10280\]](#page-82-3) [\[SWS\\_CM\\_10281\]](#page-82-4) [\[SWS\\_CM\\_10282\]](#page-85-3) [\[SWS\\_CM\\_10283\]](#page-86-3) [\[SWS\\_CM\\_10284\]](#page-86-4) [\[SWS\\_CM\\_10285\]](#page-77-6) [\[SWS\\_CM\\_10287\]](#page-48-1) [\[SWS\\_CM\\_10288\]](#page-48-2) [\[SWS\\_CM\\_10289\]](#page-48-3) [\[SWS\\_CM\\_10290\]](#page-48-4) [\[SWS\\_CM\\_10291\]](#page-49-0) [\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10293\]](#page-50-0) [\[SWS\\_CM\\_10294\]](#page-50-1) [\[SWS\\_CM\\_10319\]](#page-59-1) [\[SWS\\_CM\\_10320\]](#page-60-1) [\[SWS\\_CM\\_10321\]](#page-60-2) [\[SWS\\_CM\\_10322\]](#page-60-3) [\[SWS\\_CM\\_10323\]](#page-60-0) [\[SWS\\_CM\\_10324\]](#page-61-1) [\[SWS\\_CM\\_10325\]](#page-61-0) [\[SWS\\_CM\\_10326\]](#page-61-2) [\[SWS\\_CM\\_10361\]](#page-69-1) [\[SWS\\_CM\\_10391\]](#page-69-2) [\[SWS\\_CM\\_11015\]](#page-98-3) [\[SWS\\_CM\\_11016\]](#page-99-1) [\[SWS\\_CM\\_11017\]](#page-99-2) [\[SWS\\_CM\\_11040\]](#page-126-2) [\[SWS\\_CM\\_11042\]](#page-126-3) [\[SWS\\_CM\\_11043\]](#page-127-0) [\[SWS\\_CM\\_11044\]](#page-127-1) [\[SWS\\_CM\\_11046\]](#page-127-2) [\[SWS\\_CM\\_11047\]](#page-127-3) [\[SWS\\_CM\\_11048\]](#page-127-4) [\[SWS\\_CM\\_11049\]](#page-128-2) [\[SWS\\_CM\\_11050\]](#page-128-3) [\[SWS\\_CM\\_11130\]](#page-114-1) [\[SWS\\_CM\\_11131\]](#page-114-2) [\[SWS\\_CM\\_11132\]](#page-114-3) [\[SWS\\_CM\\_11262\]](#page-68-2) [\[SWS\\_CM\\_11263\]](#page-68-3) [\[SWS\\_CM\\_90437\]](#page-202-1) [\[SWS\\_CM\\_90438\]](#page-202-2)

[\[SWS\\_CM\\_00172\]](#page-210-4) [\[SWS\\_CM\\_00173\]](#page-211-0) [\[SWS\\_CM\\_00174\]](#page-211-1) [\[SWS\\_CM\\_00252\]](#page-70-0) [\[SWS\\_CM\\_00253\]](#page-70-1) [\[SWS\\_CM\\_00254\]](#page-71-0) [\[SWS\\_CM\\_00255\]](#page-71-1) [\[SWS\\_CM\\_00256\]](#page-72-0) [\[SWS\\_CM\\_00257\]](#page-81-0) [\[SWS\\_CM\\_00258\]](#page-82-0) [\[SWS\\_CM\\_00259\]](#page-82-1) [\[SWS\\_CM\\_00260\]](#page-83-0) [\[SWS\\_CM\\_00264\]](#page-85-0) [\[SWS\\_CM\\_00265\]](#page-86-0) [\[SWS\\_CM\\_00266\]](#page-211-2) [\[SWS\\_CM\\_00300\]](#page-155-2) [\[SWS\\_CM\\_00306\]](#page-156-0) [\[SWS\\_CM\\_00307\]](#page-157-1) [\[SWS\\_CM\\_10016\]](#page-68-4) [\[SWS\\_CM\\_10017\]](#page-68-5) [\[SWS\\_CM\\_10036\]](#page-69-0) [\[SWS\\_CM\\_10037\]](#page-68-0) [\[SWS\\_CM\\_10042\]](#page-70-2) [\[SWS\\_CM\\_10053\]](#page-77-0)

**Requirement Description Satisfied by**

<span id="page-16-0"></span>**[RS\_CM\_00203]** Communication Management

17 of 302

shall trigger the application on

— AUTOSAR CONFIDENTIAL —

reception of an event

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_10054\]](#page-77-1) [\[SWS\\_CM\\_10055\]](#page-77-2) [\[SWS\\_CM\\_10056\]](#page-77-3) [\[SWS\\_CM\\_10057\]](#page-77-4) [\[SWS\\_CM\\_10058\]](#page-78-0) [\[SWS\\_CM\\_10059\]](#page-78-1) [\[SWS\\_CM\\_10060\]](#page-78-2) [\[SWS\\_CM\\_10070\]](#page-84-0) [\[SWS\\_CM\\_10072\]](#page-84-1) [\[SWS\\_CM\\_10076\]](#page-83-1) [\[SWS\\_CM\\_10088\]](#page-87-0) [\[SWS\\_CM\\_10098\]](#page-89-1) [\[SWS\\_CM\\_10099\]](#page-89-2) [\[SWS\\_CM\\_10169\]](#page-67-4) [\[SWS\\_CM\\_10218\]](#page-72-1) [\[SWS\\_CM\\_10219\]](#page-72-2) [\[SWS\\_CM\\_10222\]](#page-83-2) [\[SWS\\_CM\\_10226\]](#page-88-0) [\[SWS\\_CM\\_10227\]](#page-88-1) [\[SWS\\_CM\\_10234\]](#page-83-3) [\[SWS\\_CM\\_10235\]](#page-83-4) [\[SWS\\_CM\\_10242\]](#page-78-3) [\[SWS\\_CM\\_10245\]](#page-80-0) [\[SWS\\_CM\\_10247\]](#page-80-1) [\[SWS\\_CM\\_10248\]](#page-77-5) [\[SWS\\_CM\\_10250\]](#page-88-2) [\[SWS\\_CM\\_10251\]](#page-88-3) [\[SWS\\_CM\\_10252\]](#page-70-3) [\[SWS\\_CM\\_10253\]](#page-71-2) [\[SWS\\_CM\\_10254\]](#page-88-4) [\[SWS\\_CM\\_10255\]](#page-88-5) [\[SWS\\_CM\\_10256\]](#page-81-1) [\[SWS\\_CM\\_10257\]](#page-83-5) [\[SWS\\_CM\\_10258\]](#page-82-2) [\[SWS\\_CM\\_10259\]](#page-67-2) [\[SWS\\_CM\\_10260\]](#page-67-3) [\[SWS\\_CM\\_10261\]](#page-85-1) [\[SWS\\_CM\\_10262\]](#page-85-2) [\[SWS\\_CM\\_10264\]](#page-86-1) [\[SWS\\_CM\\_10265\]](#page-87-1) [\[SWS\\_CM\\_10266\]](#page-87-2) [\[SWS\\_CM\\_10267\]](#page-86-2) [\[SWS\\_CM\\_10268\]](#page-70-4) [\[SWS\\_CM\\_10269\]](#page-71-3) [\[SWS\\_CM\\_10270\]](#page-71-4) [\[SWS\\_CM\\_10271\]](#page-78-4) [\[SWS\\_CM\\_10272\]](#page-78-5) [\[SWS\\_CM\\_10273\]](#page-78-6) [\[SWS\\_CM\\_10274\]](#page-79-0) [\[SWS\\_CM\\_10275\]](#page-79-1) [\[SWS\\_CM\\_10276\]](#page-79-2) [\[SWS\\_CM\\_10277\]](#page-79-3) [\[SWS\\_CM\\_10278\]](#page-79-4) [\[SWS\\_CM\\_10279\]](#page-81-2) [\[SWS\\_CM\\_10280\]](#page-82-3) [\[SWS\\_CM\\_10281\]](#page-82-4) [\[SWS\\_CM\\_10282\]](#page-85-3) [\[SWS\\_CM\\_10283\]](#page-86-3) [\[SWS\\_CM\\_10284\]](#page-86-4) [\[SWS\\_CM\\_10285\]](#page-77-6) [\[SWS\\_CM\\_10295\]](#page-51-1) [\[SWS\\_CM\\_10327\]](#page-62-1) [\[SWS\\_CM\\_10361\]](#page-69-1) [\[SWS\\_CM\\_10391\]](#page-69-2) [\[SWS\\_CM\\_11023\]](#page-101-2) [\[SWS\\_CM\\_11024\]](#page-101-3) [\[SWS\\_CM\\_11042\]](#page-126-3) [\[SWS\\_CM\\_11043\]](#page-127-0) [\[SWS\\_CM\\_11044\]](#page-127-1) [\[SWS\\_CM\\_11046\]](#page-127-2) [\[SWS\\_CM\\_11047\]](#page-127-3) [\[SWS\\_CM\\_11048\]](#page-127-4) [\[SWS\\_CM\\_11049\]](#page-128-2) [\[SWS\\_CM\\_11050\]](#page-128-3) [\[SWS\\_CM\\_11138\]](#page-116-5) [\[SWS\\_CM\\_11139\]](#page-116-6) [\[SWS\\_CM\\_11262\]](#page-68-2) [\[SWS\\_CM\\_11263\]](#page-68-3)

[\[SWS\\_CM\\_00181\]](#page-212-2) [\[SWS\\_CM\\_00182\]](#page-141-4) [\[SWS\\_CM\\_00183\]](#page-212-3) [\[SWS\\_CM\\_00300\]](#page-155-2) [\[SWS\\_CM\\_00306\]](#page-156-0) [\[SWS\\_CM\\_00307\]](#page-157-1) [\[SWS\\_CM\\_00309\]](#page-157-2) [\[SWS\\_CM\\_10296\]](#page-51-2) [\[SWS\\_CM\\_10328\]](#page-62-2) [\[SWS\\_CM\\_10379\]](#page-50-2) [\[SWS\\_CM\\_10380\]](#page-61-3) [\[SWS\\_CM\\_11025\]](#page-102-0) [\[SWS\\_CM\\_11026\]](#page-102-1) [\[SWS\\_CM\\_11140\]](#page-116-7)

[\[SWS\\_CM\\_11141\]](#page-116-8)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

accordingly.

Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-17-0"></span>**[RS\_CM\_00204]** The Communication

18 of 302

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_00201\]](#page-39-2) [\[SWS\\_CM\\_00202\]](#page-40-0) [\[SWS\\_CM\\_00203\]](#page-41-0) [\[SWS\\_CM\\_00204\]](#page-42-1) [\[SWS\\_CM\\_00205\]](#page-43-0) [\[SWS\\_CM\\_00206\]](#page-44-0) [\[SWS\\_CM\\_00207\]](#page-46-1) [\[SWS\\_CM\\_00208\]](#page-45-1) [\[SWS\\_CM\\_00209\]](#page-40-1) [\[SWS\\_CM\\_00252\]](#page-70-0) [\[SWS\\_CM\\_00253\]](#page-70-1) [\[SWS\\_CM\\_00254\]](#page-71-0) [\[SWS\\_CM\\_00255\]](#page-71-1) [\[SWS\\_CM\\_00256\]](#page-72-0) [\[SWS\\_CM\\_00257\]](#page-81-0) [\[SWS\\_CM\\_00258\]](#page-82-0) [\[SWS\\_CM\\_00259\]](#page-82-1) [\[SWS\\_CM\\_00264\]](#page-85-0) [\[SWS\\_CM\\_01046\]](#page-73-0) [\[SWS\\_CM\\_10000\]](#page-39-3) [\[SWS\\_CM\\_10013\]](#page-39-4) [\[SWS\\_CM\\_10016\]](#page-68-4) [\[SWS\\_CM\\_10017\]](#page-68-5) [\[SWS\\_CM\\_10034\]](#page-67-1) [\[SWS\\_CM\\_10036\]](#page-69-0) [\[SWS\\_CM\\_10037\]](#page-68-0) [\[SWS\\_CM\\_10042\]](#page-70-2) [\[SWS\\_CM\\_10053\]](#page-77-0) [\[SWS\\_CM\\_10054\]](#page-77-1) [\[SWS\\_CM\\_10055\]](#page-77-2) [\[SWS\\_CM\\_10056\]](#page-77-3) [\[SWS\\_CM\\_10057\]](#page-77-4) [\[SWS\\_CM\\_10058\]](#page-78-0) [\[SWS\\_CM\\_10059\]](#page-78-1) [\[SWS\\_CM\\_10060\]](#page-78-2) [\[SWS\\_CM\\_10070\]](#page-84-0) [\[SWS\\_CM\\_10072\]](#page-84-1) [\[SWS\\_CM\\_10076\]](#page-83-1) [\[SWS\\_CM\\_10169\]](#page-67-4) [\[SWS\\_CM\\_10172\]](#page-39-5) [\[SWS\\_CM\\_10174\]](#page-90-3) [\[SWS\\_CM\\_10218\]](#page-72-1) [\[SWS\\_CM\\_10219\]](#page-72-2) [\[SWS\\_CM\\_10222\]](#page-83-2) [\[SWS\\_CM\\_10234\]](#page-83-3) [\[SWS\\_CM\\_10235\]](#page-83-4) [\[SWS\\_CM\\_10242\]](#page-78-3) [\[SWS\\_CM\\_10245\]](#page-80-0) [\[SWS\\_CM\\_10247\]](#page-80-1) [\[SWS\\_CM\\_10248\]](#page-77-5) [\[SWS\\_CM\\_10252\]](#page-70-3) [\[SWS\\_CM\\_10253\]](#page-71-2) [\[SWS\\_CM\\_10255\]](#page-88-5) [\[SWS\\_CM\\_10256\]](#page-81-1) [\[SWS\\_CM\\_10257\]](#page-83-5) [\[SWS\\_CM\\_10258\]](#page-82-2) [\[SWS\\_CM\\_10259\]](#page-67-2) [\[SWS\\_CM\\_10260\]](#page-67-3) [\[SWS\\_CM\\_10260\]](#page-67-3) [\[SWS\\_CM\\_10261\]](#page-85-1) [\[SWS\\_CM\\_10262\]](#page-85-2) [\[SWS\\_CM\\_10262\]](#page-85-2) [\[SWS\\_CM\\_10264\]](#page-86-1) [\[SWS\\_CM\\_10265\]](#page-87-1) [\[SWS\\_CM\\_10266\]](#page-87-2) [\[SWS\\_CM\\_10267\]](#page-86-2) [\[SWS\\_CM\\_10268\]](#page-70-4) [\[SWS\\_CM\\_10269\]](#page-71-3) [\[SWS\\_CM\\_10270\]](#page-71-4) [\[SWS\\_CM\\_10271\]](#page-78-4) [\[SWS\\_CM\\_10272\]](#page-78-5) [\[SWS\\_CM\\_10273\]](#page-78-6) [\[SWS\\_CM\\_10274\]](#page-79-0) [\[SWS\\_CM\\_10275\]](#page-79-1) [\[SWS\\_CM\\_10276\]](#page-79-2) [\[SWS\\_CM\\_10277\]](#page-79-3) [\[SWS\\_CM\\_10278\]](#page-79-4) [\[SWS\\_CM\\_10279\]](#page-81-2) [\[SWS\\_CM\\_10280\]](#page-82-3) [\[SWS\\_CM\\_10281\]](#page-82-4) [\[SWS\\_CM\\_10282\]](#page-85-3) [\[SWS\\_CM\\_10283\]](#page-86-3) [\[SWS\\_CM\\_10284\]](#page-86-4) [\[SWS\\_CM\\_10285\]](#page-77-6) [\[SWS\\_CM\\_10287\]](#page-48-1) [\[SWS\\_CM\\_10288\]](#page-48-2) [\[SWS\\_CM\\_10289\]](#page-48-3) [\[SWS\\_CM\\_10290\]](#page-48-4) [\[SWS\\_CM\\_10291\]](#page-49-0) [\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10293\]](#page-50-0) [\[SWS\\_CM\\_10294\]](#page-50-1) [\[SWS\\_CM\\_10295\]](#page-51-1) [\[SWS\\_CM\\_10296\]](#page-51-2) [\[SWS\\_CM\\_10297\]](#page-51-3) [\[SWS\\_CM\\_10298\]](#page-51-4)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

19 of 302

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_10299\]](#page-51-5) [\[SWS\\_CM\\_10300\]](#page-51-6) [\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10303\]](#page-53-1) [\[SWS\\_CM\\_10304\]](#page-54-0) [\[SWS\\_CM\\_10305\]](#page-54-1) [\[SWS\\_CM\\_10306\]](#page-54-2) [\[SWS\\_CM\\_10307\]](#page-54-3) [\[SWS\\_CM\\_10308\]](#page-54-4) [\[SWS\\_CM\\_10309\]](#page-54-5) [\[SWS\\_CM\\_10310\]](#page-54-6) [\[SWS\\_CM\\_10311\]](#page-55-1) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10314\]](#page-57-0) [\[SWS\\_CM\\_10315\]](#page-57-1) [\[SWS\\_CM\\_10316\]](#page-58-0) [\[SWS\\_CM\\_10317\]](#page-59-2) [\[SWS\\_CM\\_10318\]](#page-59-3) [\[SWS\\_CM\\_10319\]](#page-59-1) [\[SWS\\_CM\\_10320\]](#page-60-1) [\[SWS\\_CM\\_10321\]](#page-60-2) [\[SWS\\_CM\\_10322\]](#page-60-3) [\[SWS\\_CM\\_10323\]](#page-60-0) [\[SWS\\_CM\\_10324\]](#page-61-1) [\[SWS\\_CM\\_10325\]](#page-61-0) [\[SWS\\_CM\\_10326\]](#page-61-2) [\[SWS\\_CM\\_10327\]](#page-62-1) [\[SWS\\_CM\\_10328\]](#page-62-2) [\[SWS\\_CM\\_10330\]](#page-62-3) [\[SWS\\_CM\\_10331\]](#page-62-4) [\[SWS\\_CM\\_10332\]](#page-62-5) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10336\]](#page-64-1) [\[SWS\\_CM\\_10337\]](#page-64-2) [\[SWS\\_CM\\_10338\]](#page-64-3) [\[SWS\\_CM\\_10339\]](#page-65-0) [\[SWS\\_CM\\_10340\]](#page-65-1) [\[SWS\\_CM\\_10341\]](#page-65-2) [\[SWS\\_CM\\_10342\]](#page-65-3) [\[SWS\\_CM\\_10343\]](#page-65-4) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1) [\[SWS\\_CM\\_10346\]](#page-66-0) [\[SWS\\_CM\\_10347\]](#page-67-5) [\[SWS\\_CM\\_10348\]](#page-67-6) [\[SWS\\_CM\\_10349\]](#page-67-7) [\[SWS\\_CM\\_10350\]](#page-67-8) [\[SWS\\_CM\\_10357\]](#page-57-2) [\[SWS\\_CM\\_10358\]](#page-58-1) [\[SWS\\_CM\\_10361\]](#page-69-1) [\[SWS\\_CM\\_10377\]](#page-42-0) [\[SWS\\_CM\\_10378\]](#page-45-0) [\[SWS\\_CM\\_10379\]](#page-50-2) [\[SWS\\_CM\\_10380\]](#page-61-3) [\[SWS\\_CM\\_10381\]](#page-43-1) [\[SWS\\_CM\\_10387\]](#page-46-2) [\[SWS\\_CM\\_10388\]](#page-46-3) [\[SWS\\_CM\\_10389\]](#page-46-4) [\[SWS\\_CM\\_10390\]](#page-47-0) [\[SWS\\_CM\\_10391\]](#page-69-2) [\[SWS\\_CM\\_10429\]](#page-58-2) [\[SWS\\_CM\\_10430\]](#page-58-3) [\[SWS\\_CM\\_10431\]](#page-109-0) [\[SWS\\_CM\\_11000\]](#page-90-4) [\[SWS\\_CM\\_11001\]](#page-90-2) [\[SWS\\_CM\\_11002\]](#page-91-0) [\[SWS\\_CM\\_11003\]](#page-91-1) [\[SWS\\_CM\\_11004\]](#page-93-0) [\[SWS\\_CM\\_11005\]](#page-94-0) [\[SWS\\_CM\\_11006\]](#page-95-0) [\[SWS\\_CM\\_11007\]](#page-95-1) [\[SWS\\_CM\\_11008\]](#page-95-2) [\[SWS\\_CM\\_11009\]](#page-95-3) [\[SWS\\_CM\\_11010\]](#page-96-0) [\[SWS\\_CM\\_11011\]](#page-97-0) [\[SWS\\_CM\\_11012\]](#page-97-1) [\[SWS\\_CM\\_11013\]](#page-98-1) [\[SWS\\_CM\\_11014\]](#page-98-2) [\[SWS\\_CM\\_11015\]](#page-98-3) [\[SWS\\_CM\\_11016\]](#page-99-1) [\[SWS\\_CM\\_11017\]](#page-99-2) [\[SWS\\_CM\\_11018\]](#page-99-0) [\[SWS\\_CM\\_11019\]](#page-100-0) [\[SWS\\_CM\\_11020\]](#page-100-1) [\[SWS\\_CM\\_11021\]](#page-101-0) [\[SWS\\_CM\\_11022\]](#page-101-1) [\[SWS\\_CM\\_11023\]](#page-101-2) [\[SWS\\_CM\\_11024\]](#page-101-3) [\[SWS\\_CM\\_11025\]](#page-102-0) [\[SWS\\_CM\\_11026\]](#page-102-1) [\[SWS\\_CM\\_11027\]](#page-103-0) [\[SWS\\_CM\\_11028\]](#page-103-1)

[\[SWS\\_CM\\_11263\]](#page-68-3)

[\[SWS\\_CM\\_10000\]](#page-39-3)

[\[SWS\\_CM\\_10590\]](#page-39-6)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_01032\]](#page-179-0) [\[SWS\\_CM\\_01046\]](#page-73-0) [\[SWS\\_CM\\_01050\]](#page-159-1) [\[SWS\\_CM\\_01051\]](#page-160-0) [\[SWS\\_CM\\_01052\]](#page-160-1) [\[SWS\\_CM\\_01053\]](#page-161-0) [\[SWS\\_CM\\_01054\]](#page-161-1) [\[SWS\\_CM\\_01055\]](#page-161-2) [\[SWS\\_CM\\_01056\]](#page-161-3) [\[SWS\\_CM\\_01057\]](#page-162-0) [\[SWS\\_CM\\_01058\]](#page-162-1) [\[SWS\\_CM\\_01059\]](#page-162-2) [\[SWS\\_CM\\_01060\]](#page-162-3) [\[SWS\\_CM\\_01061\]](#page-163-0) [\[SWS\\_CM\\_01062\]](#page-163-1) [\[SWS\\_CM\\_01063\]](#page-163-2) [\[SWS\\_CM\\_01064\]](#page-163-3) [\[SWS\\_CM\\_01065\]](#page-165-1) [\[SWS\\_CM\\_01066\]](#page-163-4) [\[SWS\\_CM\\_01067\]](#page-164-0) [\[SWS\\_CM\\_01068\]](#page-164-1) [\[SWS\\_CM\\_01069\]](#page-164-2)

[\[SWS\\_CM\\_00191\]](#page-202-3) [\[SWS\\_CM\\_00198\]](#page-203-1) [\[SWS\\_CM\\_00199\]](#page-204-1) [\[SWS\\_CM\\_00252\]](#page-70-0) [\[SWS\\_CM\\_00253\]](#page-70-1) [\[SWS\\_CM\\_00254\]](#page-71-0) [\[SWS\\_CM\\_00255\]](#page-71-1) [\[SWS\\_CM\\_00256\]](#page-72-0) [\[SWS\\_CM\\_00257\]](#page-81-0) [\[SWS\\_CM\\_00258\]](#page-82-0) [\[SWS\\_CM\\_00259\]](#page-82-1) [\[SWS\\_CM\\_00260\]](#page-83-0) [\[SWS\\_CM\\_00264\]](#page-85-0) [\[SWS\\_CM\\_00265\]](#page-86-0) [\[SWS\\_CM\\_00301\]](#page-158-3) [\[SWS\\_CM\\_00400\]](#page-173-0) [\[SWS\\_CM\\_00402\]](#page-173-1) [\[SWS\\_CM\\_00403\]](#page-174-0) [\[SWS\\_CM\\_00404\]](#page-175-0) [\[SWS\\_CM\\_00405\]](#page-177-0) [\[SWS\\_CM\\_00406\]](#page-181-0) [\[SWS\\_CM\\_00407\]](#page-183-0) [\[SWS\\_CM\\_00408\]](#page-184-0) [\[SWS\\_CM\\_00409\]](#page-186-0)

**Requirement Description Satisfied by**

<span id="page-19-1"></span>**[RS\_CM\_00205]** The Communication

protocol).

<span id="page-19-2"></span>**[RS\_CM\_00211]** Communication Management

20 of 302

applications

Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E

shall provide an interface to provide methods to other

<span id="page-19-0"></span>**[RS\_CM\_00207]** No description [\[SWS\\_CM\\_00118\]](#page-215-2) [\[SWS\\_CM\\_10452\]](#page-143-1)

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_11029\]](#page-92-0) [\[SWS\\_CM\\_11030\]](#page-92-1) [\[SWS\\_CM\\_11031\]](#page-93-1) [\[SWS\\_CM\\_11040\]](#page-126-2) [\[SWS\\_CM\\_11041\]](#page-126-1) [\[SWS\\_CM\\_11042\]](#page-126-3) [\[SWS\\_CM\\_11043\]](#page-127-0) [\[SWS\\_CM\\_11044\]](#page-127-1) [\[SWS\\_CM\\_11046\]](#page-127-2) [\[SWS\\_CM\\_11047\]](#page-127-3) [\[SWS\\_CM\\_11048\]](#page-127-4) [\[SWS\\_CM\\_11049\]](#page-128-2) [\[SWS\\_CM\\_11050\]](#page-128-3) [\[SWS\\_CM\\_11100\]](#page-104-2) [\[SWS\\_CM\\_11101\]](#page-104-1) [\[SWS\\_CM\\_11102\]](#page-106-0) [\[SWS\\_CM\\_11103\]](#page-109-1) [\[SWS\\_CM\\_11104\]](#page-110-0) [\[SWS\\_CM\\_11105\]](#page-110-1) [\[SWS\\_CM\\_11106\]](#page-110-2) [\[SWS\\_CM\\_11107\]](#page-111-0) [\[SWS\\_CM\\_11108\]](#page-111-1) [\[SWS\\_CM\\_11109\]](#page-112-0) [\[SWS\\_CM\\_11110\]](#page-112-1) [\[SWS\\_CM\\_11111\]](#page-113-0) [\[SWS\\_CM\\_11112\]](#page-113-1) [\[SWS\\_CM\\_11130\]](#page-114-1) [\[SWS\\_CM\\_11131\]](#page-114-2) [\[SWS\\_CM\\_11132\]](#page-114-3) [\[SWS\\_CM\\_11133\]](#page-115-0) [\[SWS\\_CM\\_11134\]](#page-115-1) [\[SWS\\_CM\\_11135\]](#page-116-0) [\[SWS\\_CM\\_11136\]](#page-116-1) [\[SWS\\_CM\\_11137\]](#page-116-2) [\[SWS\\_CM\\_11138\]](#page-116-5) [\[SWS\\_CM\\_11139\]](#page-116-6) [\[SWS\\_CM\\_11140\]](#page-116-7) [\[SWS\\_CM\\_11141\]](#page-116-8) [\[SWS\\_CM\\_11142\]](#page-116-3) [\[SWS\\_CM\\_11143\]](#page-116-4) [\[SWS\\_CM\\_11144\]](#page-117-0) [\[SWS\\_CM\\_11145\]](#page-117-1) [\[SWS\\_CM\\_11146\]](#page-119-0) [\[SWS\\_CM\\_11147\]](#page-121-0) [\[SWS\\_CM\\_11148\]](#page-121-1) [\[SWS\\_CM\\_11149\]](#page-122-0) [\[SWS\\_CM\\_11150\]](#page-122-1) [\[SWS\\_CM\\_11151\]](#page-123-0) [\[SWS\\_CM\\_11152\]](#page-123-1) [\[SWS\\_CM\\_11153\]](#page-124-0) [\[SWS\\_CM\\_11154\]](#page-124-1) [\[SWS\\_CM\\_11155\]](#page-124-2) [\[SWS\\_CM\\_11156\]](#page-125-0) [\[SWS\\_CM\\_11262\]](#page-68-2)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

21 of 302

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_00410\]](#page-190-0) [\[SWS\\_CM\\_00411\]](#page-170-0) [\[SWS\\_CM\\_00414\]](#page-177-1) [\[SWS\\_CM\\_00421\]](#page-170-1) [\[SWS\\_CM\\_00423\]](#page-169-1) [\[SWS\\_CM\\_00424\]](#page-190-1) [\[SWS\\_CM\\_00425\]](#page-191-0) [\[SWS\\_CM\\_00426\]](#page-191-1) [\[SWS\\_CM\\_00449\]](#page-180-0) [\[SWS\\_CM\\_00450\]](#page-185-0) [\[SWS\\_CM\\_00452\]](#page-185-1) [\[SWS\\_CM\\_00503\]](#page-184-1) [\[SWS\\_CM\\_00504\]](#page-173-2) [\[SWS\\_CM\\_00505\]](#page-187-0) [\[SWS\\_CM\\_00509\]](#page-182-0) [\[SWS\\_CM\\_10036\]](#page-69-0) [\[SWS\\_CM\\_10037\]](#page-68-0) [\[SWS\\_CM\\_10042\]](#page-70-2) [\[SWS\\_CM\\_10053\]](#page-77-0) [\[SWS\\_CM\\_10054\]](#page-77-1) [\[SWS\\_CM\\_10055\]](#page-77-2) [\[SWS\\_CM\\_10056\]](#page-77-3) [\[SWS\\_CM\\_10057\]](#page-77-4) [\[SWS\\_CM\\_10058\]](#page-78-0) [\[SWS\\_CM\\_10059\]](#page-78-1) [\[SWS\\_CM\\_10060\]](#page-78-2) [\[SWS\\_CM\\_10070\]](#page-84-0) [\[SWS\\_CM\\_10072\]](#page-84-1) [\[SWS\\_CM\\_10076\]](#page-83-1) [\[SWS\\_CM\\_10088\]](#page-87-0) [\[SWS\\_CM\\_10098\]](#page-89-1) [\[SWS\\_CM\\_10099\]](#page-89-2) [\[SWS\\_CM\\_10218\]](#page-72-1) [\[SWS\\_CM\\_10219\]](#page-72-2) [\[SWS\\_CM\\_10222\]](#page-83-2) [\[SWS\\_CM\\_10226\]](#page-88-0) [\[SWS\\_CM\\_10227\]](#page-88-1) [\[SWS\\_CM\\_10234\]](#page-83-3) [\[SWS\\_CM\\_10235\]](#page-83-4) [\[SWS\\_CM\\_10242\]](#page-78-3) [\[SWS\\_CM\\_10245\]](#page-80-0) [\[SWS\\_CM\\_10247\]](#page-80-1) [\[SWS\\_CM\\_10248\]](#page-77-5) [\[SWS\\_CM\\_10250\]](#page-88-2) [\[SWS\\_CM\\_10251\]](#page-88-3) [\[SWS\\_CM\\_10252\]](#page-70-3) [\[SWS\\_CM\\_10253\]](#page-71-2) [\[SWS\\_CM\\_10254\]](#page-88-4) [\[SWS\\_CM\\_10255\]](#page-88-5) [\[SWS\\_CM\\_10256\]](#page-81-1) [\[SWS\\_CM\\_10257\]](#page-83-5) [\[SWS\\_CM\\_10258\]](#page-82-2) [\[SWS\\_CM\\_10259\]](#page-67-2) [\[SWS\\_CM\\_10260\]](#page-67-3) [\[SWS\\_CM\\_10261\]](#page-85-1) [\[SWS\\_CM\\_10262\]](#page-85-2) [\[SWS\\_CM\\_10263\]](#page-68-1) [\[SWS\\_CM\\_10264\]](#page-86-1) [\[SWS\\_CM\\_10265\]](#page-87-1) [\[SWS\\_CM\\_10266\]](#page-87-2) [\[SWS\\_CM\\_10267\]](#page-86-2) [\[SWS\\_CM\\_10268\]](#page-70-4) [\[SWS\\_CM\\_10269\]](#page-71-3) [\[SWS\\_CM\\_10270\]](#page-71-4) [\[SWS\\_CM\\_10271\]](#page-78-4) [\[SWS\\_CM\\_10272\]](#page-78-5) [\[SWS\\_CM\\_10273\]](#page-78-6) [\[SWS\\_CM\\_10274\]](#page-79-0) [\[SWS\\_CM\\_10275\]](#page-79-1) [\[SWS\\_CM\\_10276\]](#page-79-2) [\[SWS\\_CM\\_10277\]](#page-79-3) [\[SWS\\_CM\\_10278\]](#page-79-4) [\[SWS\\_CM\\_10279\]](#page-81-2) [\[SWS\\_CM\\_10280\]](#page-82-3) [\[SWS\\_CM\\_10281\]](#page-82-4) [\[SWS\\_CM\\_10282\]](#page-85-3) [\[SWS\\_CM\\_10283\]](#page-86-3) [\[SWS\\_CM\\_10284\]](#page-86-4) [\[SWS\\_CM\\_10285\]](#page-77-6) [\[SWS\\_CM\\_10361\]](#page-69-1) [\[SWS\\_CM\\_10362\]](#page-204-2) [\[SWS\\_CM\\_10371\]](#page-142-2) [\[SWS\\_CM\\_10376\]](#page-191-2) [\[SWS\\_CM\\_10391\]](#page-69-2) [\[SWS\\_CM\\_10409\]](#page-192-1) [\[SWS\\_CM\\_10411\]](#page-139-8) [\[SWS\\_CM\\_11042\]](#page-126-3) [\[SWS\\_CM\\_11043\]](#page-127-0) [\[SWS\\_CM\\_11044\]](#page-127-1) [\[SWS\\_CM\\_11046\]](#page-127-2) [\[SWS\\_CM\\_11047\]](#page-127-3) [\[SWS\\_CM\\_11048\]](#page-127-4) [\[SWS\\_CM\\_11049\]](#page-128-2) [\[SWS\\_CM\\_11050\]](#page-128-3) [\[SWS\\_CM\\_11262\]](#page-68-2) [\[SWS\\_CM\\_11263\]](#page-68-3) [\[SWS\\_CM\\_11265\]](#page-192-2) [\[SWS\\_CM\\_11266\]](#page-193-3)

**Requirement Description Satisfied by**

synchronously

shall provide an interface to call methods of other applications

<span id="page-21-0"></span>**[RS\_CM\_00212]** Communication Management

<span id="page-21-1"></span>**[RS\_CM\_00213]** Communication Management

22 of 302

shall provide an interface to call service methods asynchronously

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_00006\]](#page-197-2) [\[SWS\\_CM\\_00192\]](#page-213-0) [\[SWS\\_CM\\_00194\]](#page-213-1) [\[SWS\\_CM\\_00195\]](#page-213-2) [\[SWS\\_CM\\_00196\]](#page-212-4) [\[SWS\\_CM\\_10297\]](#page-51-3) [\[SWS\\_CM\\_10298\]](#page-51-4) [\[SWS\\_CM\\_10299\]](#page-51-5) [\[SWS\\_CM\\_10300\]](#page-51-6) [\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10303\]](#page-53-1) [\[SWS\\_CM\\_10304\]](#page-54-0) [\[SWS\\_CM\\_10305\]](#page-54-1) [\[SWS\\_CM\\_10306\]](#page-54-2) [\[SWS\\_CM\\_10307\]](#page-54-3) [\[SWS\\_CM\\_10308\]](#page-54-4) [\[SWS\\_CM\\_10309\]](#page-54-5) [\[SWS\\_CM\\_10310\]](#page-54-6) [\[SWS\\_CM\\_10311\]](#page-55-1) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10314\]](#page-57-0) [\[SWS\\_CM\\_10315\]](#page-57-1) [\[SWS\\_CM\\_10316\]](#page-58-0) [\[SWS\\_CM\\_10317\]](#page-59-2) [\[SWS\\_CM\\_10318\]](#page-59-3) [\[SWS\\_CM\\_10329\]](#page-62-6) [\[SWS\\_CM\\_10330\]](#page-62-3) [\[SWS\\_CM\\_10331\]](#page-62-4) [\[SWS\\_CM\\_10332\]](#page-62-5) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10336\]](#page-64-1) [\[SWS\\_CM\\_10337\]](#page-64-2) [\[SWS\\_CM\\_10338\]](#page-64-3) [\[SWS\\_CM\\_10339\]](#page-65-0) [\[SWS\\_CM\\_10340\]](#page-65-1) [\[SWS\\_CM\\_10341\]](#page-65-2) [\[SWS\\_CM\\_10342\]](#page-65-3) [\[SWS\\_CM\\_10343\]](#page-65-4) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1) [\[SWS\\_CM\\_10346\]](#page-66-0) [\[SWS\\_CM\\_10347\]](#page-67-5) [\[SWS\\_CM\\_10348\]](#page-67-6) [\[SWS\\_CM\\_10349\]](#page-67-7) [\[SWS\\_CM\\_10350\]](#page-67-8) [\[SWS\\_CM\\_10362\]](#page-204-2) [\[SWS\\_CM\\_10371\]](#page-142-2) [\[SWS\\_CM\\_10414\]](#page-142-3) [\[SWS\\_CM\\_11100\]](#page-104-2) [\[SWS\\_CM\\_11101\]](#page-104-1) [\[SWS\\_CM\\_11102\]](#page-106-0) [\[SWS\\_CM\\_11103\]](#page-109-1) [\[SWS\\_CM\\_11104\]](#page-110-0) [\[SWS\\_CM\\_11105\]](#page-110-1) [\[SWS\\_CM\\_11106\]](#page-110-2) [\[SWS\\_CM\\_11107\]](#page-111-0) [\[SWS\\_CM\\_11108\]](#page-111-1) [\[SWS\\_CM\\_11109\]](#page-112-0) [\[SWS\\_CM\\_11110\]](#page-112-1) [\[SWS\\_CM\\_11111\]](#page-113-0) [\[SWS\\_CM\\_11112\]](#page-113-1) [\[SWS\\_CM\\_11144\]](#page-117-0) [\[SWS\\_CM\\_11145\]](#page-117-1) [\[SWS\\_CM\\_11146\]](#page-119-0) [\[SWS\\_CM\\_11147\]](#page-121-0) [\[SWS\\_CM\\_11148\]](#page-121-1) [\[SWS\\_CM\\_11149\]](#page-122-0) [\[SWS\\_CM\\_11150\]](#page-122-1) [\[SWS\\_CM\\_11151\]](#page-123-0) [\[SWS\\_CM\\_11152\]](#page-123-1) [\[SWS\\_CM\\_11153\]](#page-124-0) [\[SWS\\_CM\\_11154\]](#page-124-1) [\[SWS\\_CM\\_11155\]](#page-124-2) [\[SWS\\_CM\\_11156\]](#page-125-0)

[\[SWS\\_CM\\_00006\]](#page-197-2) [\[SWS\\_CM\\_00193\]](#page-213-3) [\[SWS\\_CM\\_00194\]](#page-213-1) [\[SWS\\_CM\\_00196\]](#page-212-4) [\[SWS\\_CM\\_00197\]](#page-214-1) [\[SWS\\_CM\\_10297\]](#page-51-3) [\[SWS\\_CM\\_10298\]](#page-51-4) [\[SWS\\_CM\\_10299\]](#page-51-5) [\[SWS\\_CM\\_10300\]](#page-51-6) [\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10303\]](#page-53-1) [\[SWS\\_CM\\_10304\]](#page-54-0) [\[SWS\\_CM\\_10305\]](#page-54-1) [\[SWS\\_CM\\_10306\]](#page-54-2) [\[SWS\\_CM\\_10307\]](#page-54-3) [\[SWS\\_CM\\_10308\]](#page-54-4) [\[SWS\\_CM\\_10309\]](#page-54-5) [\[SWS\\_CM\\_10310\]](#page-54-6) [\[SWS\\_CM\\_10311\]](#page-55-1) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10314\]](#page-57-0) [\[SWS\\_CM\\_10315\]](#page-57-1)

[\[SWS\\_CM\\_11156\]](#page-125-0)

[\[SWS\\_CM\\_10371\]](#page-142-2)

[\[SWS\\_CM\\_00193\]](#page-213-3) [\[SWS\\_CM\\_10362\]](#page-204-2)

[\[SWS\\_CM\\_00197\]](#page-214-1) [\[SWS\\_CM\\_10317\]](#page-59-2) [\[SWS\\_CM\\_10318\]](#page-59-3) [\[SWS\\_CM\\_10349\]](#page-67-7) [\[SWS\\_CM\\_10350\]](#page-67-8) [\[SWS\\_CM\\_11104\]](#page-110-0) [\[SWS\\_CM\\_11108\]](#page-111-1) [\[SWS\\_CM\\_11148\]](#page-121-1)

[\[SWS\\_CM\\_00008\]](#page-197-3) [\[SWS\\_CM\\_01031\]](#page-146-1)

[\[SWS\\_CM\\_00113\]](#page-215-3) [\[SWS\\_CM\\_10329\]](#page-62-6) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10346\]](#page-66-0) [\[SWS\\_CM\\_11151\]](#page-123-0) [\[SWS\\_CM\\_11152\]](#page-123-1)

<span id="page-22-2"></span>**[RS\_CM\_00213)]** No description [\[SWS\\_CM\\_11145\]](#page-117-1) [\[SWS\\_CM\\_11146\]](#page-119-0)

shall provide an interface to query the result of an

asynchronously called service

shall trigger the application on completion of an asynchronously

shall provide an interface which aggregates methods to receive a notification on a changed field value as well as explicitly getting and setting the field value

called service method

shall provide a method to remotely set the field value

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-22-3"></span>**[RS\_CM\_00214]** Communication Management

<span id="page-22-0"></span>**[RS\_CM\_00215]** Communication Management

<span id="page-22-4"></span>**[RS\_CM\_00216]** Communication Management

<span id="page-22-1"></span>**[RS\_CM\_00217]** Communication Management

23 of 302

method

**Requirement Description Satisfied by**

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_10316\]](#page-58-0) [\[SWS\\_CM\\_10317\]](#page-59-2) [\[SWS\\_CM\\_10318\]](#page-59-3) [\[SWS\\_CM\\_10329\]](#page-62-6) [\[SWS\\_CM\\_10330\]](#page-62-3) [\[SWS\\_CM\\_10331\]](#page-62-4) [\[SWS\\_CM\\_10332\]](#page-62-5) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10336\]](#page-64-1) [\[SWS\\_CM\\_10337\]](#page-64-2) [\[SWS\\_CM\\_10338\]](#page-64-3) [\[SWS\\_CM\\_10339\]](#page-65-0) [\[SWS\\_CM\\_10340\]](#page-65-1) [\[SWS\\_CM\\_10341\]](#page-65-2) [\[SWS\\_CM\\_10342\]](#page-65-3) [\[SWS\\_CM\\_10343\]](#page-65-4) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1) [\[SWS\\_CM\\_10346\]](#page-66-0) [\[SWS\\_CM\\_10347\]](#page-67-5) [\[SWS\\_CM\\_10348\]](#page-67-6) [\[SWS\\_CM\\_10349\]](#page-67-7) [\[SWS\\_CM\\_10350\]](#page-67-8) [\[SWS\\_CM\\_10362\]](#page-204-2) [\[SWS\\_CM\\_10371\]](#page-142-2) [\[SWS\\_CM\\_10414\]](#page-142-3) [\[SWS\\_CM\\_11100\]](#page-104-2) [\[SWS\\_CM\\_11101\]](#page-104-1) [\[SWS\\_CM\\_11102\]](#page-106-0) [\[SWS\\_CM\\_11103\]](#page-109-1) [\[SWS\\_CM\\_11104\]](#page-110-0) [\[SWS\\_CM\\_11105\]](#page-110-1) [\[SWS\\_CM\\_11106\]](#page-110-2) [\[SWS\\_CM\\_11107\]](#page-111-0) [\[SWS\\_CM\\_11109\]](#page-112-0) [\[SWS\\_CM\\_11110\]](#page-112-1) [\[SWS\\_CM\\_11111\]](#page-113-0) [\[SWS\\_CM\\_11112\]](#page-113-1) [\[SWS\\_CM\\_11144\]](#page-117-0) [\[SWS\\_CM\\_11147\]](#page-121-0) [\[SWS\\_CM\\_11148\]](#page-121-1) [\[SWS\\_CM\\_11149\]](#page-122-0) [\[SWS\\_CM\\_11150\]](#page-122-1) [\[SWS\\_CM\\_11151\]](#page-123-0) [\[SWS\\_CM\\_11152\]](#page-123-1) [\[SWS\\_CM\\_11153\]](#page-124-0) [\[SWS\\_CM\\_11154\]](#page-124-1) [\[SWS\\_CM\\_11155\]](#page-124-2)

[\[SWS\\_CM\\_11152\]](#page-123-1)

[\[SWS\\_CM\\_00007\]](#page-196-5)

[\[SWS\\_CM\\_11156\]](#page-125-0)

[\[SWS\\_CM\\_11156\]](#page-125-0)

[\[SWS\\_CM\\_90433\]](#page-32-2)

[\[SWS\\_CM\\_90433\]](#page-32-2)

[\[SWS\\_CM\\_90436\]](#page-142-5)

[\[SWS\\_CM\\_10386\]](#page-38-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

shall provide a method to remotely get the field value

shall provide an interface which aggregates methods to send a notification on value change and to register a get and set function

shall trigger the set method of the application which provides

shall trigger the get method of the application which provides

Management shall transform Fully Qualified Service IDs, its instance and Event ID or Method

shall protect the transmission of data using E2E protocol, hidden

shall provide an interface to call fire&forget service methods

Management shall support a change of the configured protocol binding without

requiring a re-compilation of the

— AUTOSAR CONFIDENTIAL —

<span id="page-23-7"></span>**[RS\_CM\_200]** No description [\[SWS\\_CM\\_11112\]](#page-113-1)

behind the event API.

adaptive application

ID to E2E Data ID.

for the field value

<span id="page-23-4"></span>**[RS\_CM\_00218]** Communication Management

<span id="page-23-8"></span>**[RS\_CM\_00219]** Communication Management

<span id="page-23-5"></span>**[RS\_CM\_00220]** Communication Management

<span id="page-23-6"></span>**[RS\_CM\_00221]** Communication Management

<span id="page-23-1"></span>**[RS\_CM\_00223]** Communication Management

<span id="page-23-2"></span>**[RS\_CM\_00225]** Communication Management

<span id="page-23-3"></span>**[RS\_CM\_00315]** The Communication

24 of 302

<span id="page-23-0"></span>**[RS\_CM\_00222]** The Communication

the field

the field

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_00112\]](#page-214-2) [\[SWS\\_CM\\_00114\]](#page-204-3) [\[SWS\\_CM\\_00115\]](#page-204-4) [\[SWS\\_CM\\_00116\]](#page-205-3) [\[SWS\\_CM\\_00117\]](#page-205-4) [\[SWS\\_CM\\_00119\]](#page-205-5) [\[SWS\\_CM\\_00120\]](#page-142-4) [\[SWS\\_CM\\_00128\]](#page-140-2) [\[SWS\\_CM\\_00129\]](#page-141-5) [\[SWS\\_CM\\_00132\]](#page-215-4) [\[SWS\\_CM\\_00133\]](#page-215-5) [\[SWS\\_CM\\_10329\]](#page-62-6) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10346\]](#page-66-0) [\[SWS\\_CM\\_10412\]](#page-140-3) [\[SWS\\_CM\\_10413\]](#page-140-4) [\[SWS\\_CM\\_10415\]](#page-140-5) [\[SWS\\_CM\\_11151\]](#page-123-0)

[\[SWS\\_CM\\_10338\]](#page-64-3) [\[SWS\\_CM\\_10339\]](#page-65-0) [\[SWS\\_CM\\_10340\]](#page-65-1) [\[SWS\\_CM\\_11153\]](#page-124-0) [\[SWS\\_CM\\_11154\]](#page-124-1) [\[SWS\\_CM\\_11155\]](#page-124-2)

[\[SWS\\_CM\\_10338\]](#page-64-3) [\[SWS\\_CM\\_10339\]](#page-65-0) [\[SWS\\_CM\\_10340\]](#page-65-1) [\[SWS\\_CM\\_11153\]](#page-124-0) [\[SWS\\_CM\\_11154\]](#page-124-1) [\[SWS\\_CM\\_11155\]](#page-124-2)

[\[SWS\\_CM\\_90401\]](#page-33-1) [\[SWS\\_CM\\_90402\]](#page-32-1) [\[SWS\\_CM\\_90403\]](#page-34-1) [\[SWS\\_CM\\_90404\]](#page-34-2) [\[SWS\\_CM\\_90405\]](#page-34-3) [\[SWS\\_CM\\_90406\]](#page-34-4) [\[SWS\\_CM\\_90407\]](#page-36-4) [\[SWS\\_CM\\_90408\]](#page-36-5) [\[SWS\\_CM\\_90409\]](#page-36-2) [\[SWS\\_CM\\_90410\]](#page-36-6) [\[SWS\\_CM\\_90411\]](#page-36-7) [\[SWS\\_CM\\_90412\]](#page-36-8) [\[SWS\\_CM\\_90413\]](#page-36-9) [\[SWS\\_CM\\_90414\]](#page-36-3) [\[SWS\\_CM\\_90416\]](#page-36-10) [\[SWS\\_CM\\_90417\]](#page-37-4) [\[SWS\\_CM\\_90418\]](#page-37-5) [\[SWS\\_CM\\_90419\]](#page-37-6) [\[SWS\\_CM\\_90430\]](#page-33-2) [\[SWS\\_CM\\_90431\]](#page-37-7)

[\[SWS\\_CM\\_90419\]](#page-37-6) [\[SWS\\_CM\\_90431\]](#page-37-7) [\[SWS\\_CM\\_90434\]](#page-203-2) [\[SWS\\_CM\\_90435\]](#page-214-3)

[\[SWS\\_CM\\_10384\]](#page-38-0) [\[SWS\\_CM\\_10385\]](#page-38-1)

[\[SWS\\_CM\\_90433\]](#page-32-2)

[\[SWS\\_CM\\_90006\]](#page-129-3)

[\[SWS\\_CM\\_90006\]](#page-129-3)

[\[SWS\\_CM\\_90006\]](#page-129-3)

[\[SWS\\_CM\\_90210\]](#page-138-4)

[\[SWS\\_CM\\_90119\]](#page-133-3)

[\[SWS\\_CM\\_90004\]](#page-128-5)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

information for the detected communication failure

protected periodic/mixed periodic communication

<span id="page-24-4"></span><span id="page-24-3"></span>**[RS\_SEC\_03003]** No description [\[SWS\\_CM\\_90004\]](#page-128-5) **[RS\_SEC\_03005]** No description [\[SWS\\_CM\\_90004\]](#page-128-5)

performed through secure

communication to secure channels shall be defined

Foundation and Services

Protocol shall define the format of the Service Discovery

— AUTOSAR CONFIDENTIAL —

transparent on the communication API

<span id="page-24-6"></span>**[RS\_SEC\_03002]** No description [\[SWS\\_CM\\_90001\]](#page-128-4) [\[SWS\\_CM\\_90002\]](#page-129-0)

<span id="page-24-7"></span>**[RS\_SEC\_03008]** No description [\[SWS\\_CM\\_90001\]](#page-128-4) [\[SWS\\_CM\\_90002\]](#page-129-0)

<span id="page-24-8"></span>**[RS\_SEC\_03010]** No description [\[SWS\\_CM\\_90001\]](#page-128-4) [\[SWS\\_CM\\_90002\]](#page-129-0)

<span id="page-24-1"></span>**[RS\_E2E\_08534]** E2E Protocol shall provide error

<span id="page-24-0"></span>**[RS\_E2E\_08540]** E2E protocol shall support

<span id="page-24-9"></span>**[RS\_SEC\_04001]** Secure communication shall be

<span id="page-24-10"></span>**[RS\_SEC\_04003]** The assignment of

25 of 302

<span id="page-24-11"></span>**[RS\_SEC\_04004]** Using secure channels shall be

<span id="page-24-5"></span>**[RS\_SEC\_05019]** Access to Adaptive AUTOSAR

message

<span id="page-24-2"></span>**[RS\_SOMEIPSD\_00006]** SOME/IP Service Discovery

channels

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_90411\]](#page-36-7) [\[SWS\\_CM\\_90413\]](#page-36-9) [\[SWS\\_CM\\_90416\]](#page-36-10) [\[SWS\\_CM\\_90417\]](#page-37-4) [\[SWS\\_CM\\_90418\]](#page-37-5) [\[SWS\\_CM\\_90419\]](#page-37-6) [\[SWS\\_CM\\_90420\]](#page-157-3) [\[SWS\\_CM\\_90421\]](#page-193-4) [\[SWS\\_CM\\_90422\]](#page-194-0) [\[SWS\\_CM\\_90423\]](#page-195-0) [\[SWS\\_CM\\_90424\]](#page-211-3) [\[SWS\\_CM\\_90431\]](#page-37-7)

[\[SWS\\_CM\\_90401\]](#page-33-1) [\[SWS\\_CM\\_90402\]](#page-32-1) [\[SWS\\_CM\\_90403\]](#page-34-1) [\[SWS\\_CM\\_90404\]](#page-34-2) [\[SWS\\_CM\\_90405\]](#page-34-3) [\[SWS\\_CM\\_90406\]](#page-34-4) [\[SWS\\_CM\\_90407\]](#page-36-4) [\[SWS\\_CM\\_90408\]](#page-36-5) [\[SWS\\_CM\\_90409\]](#page-36-2) [\[SWS\\_CM\\_90410\]](#page-36-6) [\[SWS\\_CM\\_90411\]](#page-36-7) [\[SWS\\_CM\\_90412\]](#page-36-8) [\[SWS\\_CM\\_90413\]](#page-36-9) [\[SWS\\_CM\\_90414\]](#page-36-3) [\[SWS\\_CM\\_90415\]](#page-36-11) [\[SWS\\_CM\\_90416\]](#page-36-10) [\[SWS\\_CM\\_90417\]](#page-37-4) [\[SWS\\_CM\\_90430\]](#page-33-2)

[\[SWS\\_CM\\_90003\]](#page-129-1) [\[SWS\\_CM\\_90005\]](#page-129-2)

[\[SWS\\_CM\\_90003\]](#page-129-1) [\[SWS\\_CM\\_90005\]](#page-129-2)

[\[SWS\\_CM\\_90003\]](#page-129-1) [\[SWS\\_CM\\_90005\]](#page-129-2)

[\[SWS\\_CM\\_90101\]](#page-130-2) [\[SWS\\_CM\\_90102\]](#page-131-0) [\[SWS\\_CM\\_90103\]](#page-131-1) [\[SWS\\_CM\\_90104\]](#page-132-0) [\[SWS\\_CM\\_90105\]](#page-132-1) [\[SWS\\_CM\\_90106\]](#page-132-2) [\[SWS\\_CM\\_90107\]](#page-132-3) [\[SWS\\_CM\\_90108\]](#page-134-0) [\[SWS\\_CM\\_90109\]](#page-135-0) [\[SWS\\_CM\\_90110\]](#page-135-1) [\[SWS\\_CM\\_90115\]](#page-134-1) [\[SWS\\_CM\\_90116\]](#page-135-2) [\[SWS\\_CM\\_90117\]](#page-135-3) [\[SWS\\_CM\\_90118\]](#page-136-1) [\[SWS\\_CM\\_90120\]](#page-132-4) [\[SWS\\_CM\\_90121\]](#page-133-0) [\[SWS\\_CM\\_90201\]](#page-137-0) [\[SWS\\_CM\\_90202\]](#page-137-1) [\[SWS\\_CM\\_90203\]](#page-137-2) [\[SWS\\_CM\\_90204\]](#page-137-3) [\[SWS\\_CM\\_90205\]](#page-137-4) [\[SWS\\_CM\\_90206\]](#page-138-1) [\[SWS\\_CM\\_90207\]](#page-138-2) [\[SWS\\_CM\\_90209\]](#page-138-3)

[\[SWS\\_CM\\_90102\]](#page-131-0) [\[SWS\\_CM\\_90202\]](#page-137-1)

[\[SWS\\_CM\\_90111\]](#page-133-1) [\[SWS\\_CM\\_90112\]](#page-133-2) [\[SWS\\_CM\\_90113\]](#page-134-2) [\[SWS\\_CM\\_90114\]](#page-134-3)

[\[SWS\\_CM\\_00202\]](#page-40-0) [\[SWS\\_CM\\_00203\]](#page-41-0) [\[SWS\\_CM\\_00204\]](#page-42-1) [\[SWS\\_CM\\_00205\]](#page-43-0) [\[SWS\\_CM\\_00206\]](#page-44-0) [\[SWS\\_CM\\_00207\]](#page-46-1) [\[SWS\\_CM\\_00208\]](#page-45-1) [\[SWS\\_CM\\_10377\]](#page-42-0) [\[SWS\\_CM\\_10378\]](#page-45-0) [\[SWS\\_CM\\_10381\]](#page-43-1)

[\[SWS\\_CM\\_00206\]](#page-44-0)

[\[SWS\\_CM\\_00208\]](#page-45-1)

[\[SWS\\_CM\\_10380\]](#page-61-3)

[\[SWS\\_CM\\_10319\]](#page-59-1)

[\[SWS\\_CM\\_10314\]](#page-57-0)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

subscriptions

service interface

event communication

different strategies for event

Protocol shall support to subscribe to events

Protocol shall support to deny

support of multiple versions of a

shall support configurable

<span id="page-25-1"></span>**[RS\_SOMEIPSD\_00015]** SOME/IP Service Discovery

<span id="page-25-2"></span>**[RS\_SOMEIPSD\_00016]** SOME/IP Service Discovery

<span id="page-25-0"></span>**[RS\_SOMEIPSD\_00024]** SOME/IP Service Discovery

timings

<span id="page-25-5"></span>**[RS\_SOMEIP\_00003]** SOME/IP protocol shall provide

<span id="page-25-3"></span>**[RS\_SOMEIP\_00004]** SOME/IP protocol shall support

<span id="page-25-4"></span>**[RS\_SOMEIP\_00005]** SOME/IP protocol shall support

<span id="page-25-6"></span>**[RS\_SOMEIP\_00006]** SOME/IP protocol shall support

<span id="page-25-7"></span>**[RS\_SOMEIP\_00007]** SOME/IP protocol shall support

26 of 302

communication

uni-directional RPC communication

bi-directional RPC communication

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_00201\]](#page-39-2) [\[SWS\\_CM\\_00209\]](#page-40-1)

[\[SWS\\_CM\\_10291\]](#page-49-0) [\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10323\]](#page-60-0) [\[SWS\\_CM\\_10324\]](#page-61-1) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1)

[\[SWS\\_CM\\_10034\]](#page-67-1) [\[SWS\\_CM\\_10287\]](#page-48-1) [\[SWS\\_CM\\_10288\]](#page-48-2) [\[SWS\\_CM\\_10289\]](#page-48-3) [\[SWS\\_CM\\_10290\]](#page-48-4) [\[SWS\\_CM\\_10291\]](#page-49-0) [\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10293\]](#page-50-0) [\[SWS\\_CM\\_10294\]](#page-50-1) [\[SWS\\_CM\\_10295\]](#page-51-1) [\[SWS\\_CM\\_10296\]](#page-51-2) [\[SWS\\_CM\\_10319\]](#page-59-1) [\[SWS\\_CM\\_10320\]](#page-60-1) [\[SWS\\_CM\\_10321\]](#page-60-2) [\[SWS\\_CM\\_10322\]](#page-60-3) [\[SWS\\_CM\\_10323\]](#page-60-0) [\[SWS\\_CM\\_10324\]](#page-61-1) [\[SWS\\_CM\\_10325\]](#page-61-0) [\[SWS\\_CM\\_10326\]](#page-61-2) [\[SWS\\_CM\\_10327\]](#page-62-1) [\[SWS\\_CM\\_10328\]](#page-62-2) [\[SWS\\_CM\\_10379\]](#page-50-2)

[\[SWS\\_CM\\_10034\]](#page-67-1) [\[SWS\\_CM\\_10287\]](#page-48-1)

[\[SWS\\_CM\\_10297\]](#page-51-3) [\[SWS\\_CM\\_10298\]](#page-51-4) [\[SWS\\_CM\\_10300\]](#page-51-6) [\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10303\]](#page-53-1) [\[SWS\\_CM\\_10304\]](#page-54-0) [\[SWS\\_CM\\_10305\]](#page-54-1) [\[SWS\\_CM\\_10306\]](#page-54-2) [\[SWS\\_CM\\_10307\]](#page-54-3)

[\[SWS\\_CM\\_10297\]](#page-51-3) [\[SWS\\_CM\\_10298\]](#page-51-4) [\[SWS\\_CM\\_10300\]](#page-51-6) [\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10303\]](#page-53-1) [\[SWS\\_CM\\_10304\]](#page-54-0) [\[SWS\\_CM\\_10305\]](#page-54-1) [\[SWS\\_CM\\_10306\]](#page-54-2) [\[SWS\\_CM\\_10307\]](#page-54-3) [\[SWS\\_CM\\_10308\]](#page-54-4) [\[SWS\\_CM\\_10309\]](#page-54-5) [\[SWS\\_CM\\_10310\]](#page-54-6) [\[SWS\\_CM\\_10311\]](#page-55-1) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10314\]](#page-57-0) [\[SWS\\_CM\\_10316\]](#page-58-0) [\[SWS\\_CM\\_10317\]](#page-59-2) [\[SWS\\_CM\\_10318\]](#page-59-3) [\[SWS\\_CM\\_10329\]](#page-62-6) [\[SWS\\_CM\\_10330\]](#page-62-3) [\[SWS\\_CM\\_10331\]](#page-62-4) [\[SWS\\_CM\\_10332\]](#page-62-5)

[\[SWS\\_CM\\_10350\]](#page-67-8)

**Requirement Description Satisfied by**

error handling of RPC communication

field communication

<span id="page-26-3"></span>**[RS\_SOMEIP\_00008]** SOME/IP protocol shall support

<span id="page-26-6"></span>**[RS\_SOMEIP\_00009]** SOME/IP protocol shall support

<span id="page-26-1"></span>**[RS\_SOMEIP\_00010]** SOME/IP protocol shall support

<span id="page-26-5"></span>**[RS\_SOMEIP\_00012]** SOME/IP protocol shall support

<span id="page-26-4"></span>**[RS\_SOMEIP\_00014]** SOME/IP protocol shall support

<span id="page-26-0"></span>**[RS\_SOMEIP\_00017]** SOME/IP protocol shall support

<span id="page-26-7"></span>**[RS\_SOMEIP\_00018]** SOME/IP protocol shall support

<span id="page-26-2"></span>**[RS\_SOMEIP\_00019]** SOME/IP protocol shall identify

27 of 302

underneath

session handling

receiver side

eventgroups

grouping events into

different transport protocols

handling of protocol errors on

grouping fields in eventgroups

services using unique identifiers

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10336\]](#page-64-1) [\[SWS\\_CM\\_10337\]](#page-64-2) [\[SWS\\_CM\\_10338\]](#page-64-3) [\[SWS\\_CM\\_10339\]](#page-65-0) [\[SWS\\_CM\\_10340\]](#page-65-1) [\[SWS\\_CM\\_10341\]](#page-65-2) [\[SWS\\_CM\\_10342\]](#page-65-3) [\[SWS\\_CM\\_10343\]](#page-65-4) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1) [\[SWS\\_CM\\_10346\]](#page-66-0) [\[SWS\\_CM\\_10348\]](#page-67-6) [\[SWS\\_CM\\_10349\]](#page-67-7)

[\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10317\]](#page-59-2) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1) [\[SWS\\_CM\\_10357\]](#page-57-2) [\[SWS\\_CM\\_10358\]](#page-58-1) [\[SWS\\_CM\\_10429\]](#page-58-2) [\[SWS\\_CM\\_10430\]](#page-58-3)

[\[SWS\\_CM\\_10319\]](#page-59-1) [\[SWS\\_CM\\_10320\]](#page-60-1) [\[SWS\\_CM\\_10321\]](#page-60-2) [\[SWS\\_CM\\_10322\]](#page-60-3) [\[SWS\\_CM\\_10323\]](#page-60-0) [\[SWS\\_CM\\_10324\]](#page-61-1) [\[SWS\\_CM\\_10325\]](#page-61-0) [\[SWS\\_CM\\_10326\]](#page-61-2) [\[SWS\\_CM\\_10327\]](#page-62-1) [\[SWS\\_CM\\_10328\]](#page-62-2) [\[SWS\\_CM\\_10329\]](#page-62-6) [\[SWS\\_CM\\_10330\]](#page-62-3) [\[SWS\\_CM\\_10331\]](#page-62-4) [\[SWS\\_CM\\_10332\]](#page-62-5) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10336\]](#page-64-1) [\[SWS\\_CM\\_10337\]](#page-64-2) [\[SWS\\_CM\\_10338\]](#page-64-3) [\[SWS\\_CM\\_10339\]](#page-65-0) [\[SWS\\_CM\\_10340\]](#page-65-1) [\[SWS\\_CM\\_10341\]](#page-65-2) [\[SWS\\_CM\\_10342\]](#page-65-3) [\[SWS\\_CM\\_10343\]](#page-65-4) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1) [\[SWS\\_CM\\_10346\]](#page-66-0) [\[SWS\\_CM\\_10348\]](#page-67-6) [\[SWS\\_CM\\_10349\]](#page-67-7) [\[SWS\\_CM\\_10350\]](#page-67-8) [\[SWS\\_CM\\_10380\]](#page-61-3)

[\[SWS\\_CM\\_10288\]](#page-48-2) [\[SWS\\_CM\\_10298\]](#page-51-4) [\[SWS\\_CM\\_10299\]](#page-51-5) [\[SWS\\_CM\\_10309\]](#page-54-5) [\[SWS\\_CM\\_10310\]](#page-54-6) [\[SWS\\_CM\\_10320\]](#page-60-1) [\[SWS\\_CM\\_10330\]](#page-62-3) [\[SWS\\_CM\\_10331\]](#page-62-4) [\[SWS\\_CM\\_10341\]](#page-65-2) [\[SWS\\_CM\\_10342\]](#page-65-3)

[\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1)

[\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10324\]](#page-61-1) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10345\]](#page-66-1)

[\[SWS\\_CM\\_10287\]](#page-48-1) [\[SWS\\_CM\\_10319\]](#page-59-1)

[\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10324\]](#page-61-1) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10345\]](#page-66-1)

[\[SWS\\_CM\\_10319\]](#page-59-1)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

unique identifiers

RPC methods of services using

events of services using unique

the identification of callers of an RPC using unique identifiers

the endianness of header and

the serialization algorithm for

support of multiple versions of

unicast and multicast based event communication

serialization of extensible data

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-27-5"></span>**[RS\_SOMEIP\_00021]** SOME/IP protocol shall identify

<span id="page-27-3"></span>**[RS\_SOMEIP\_00022]** SOME/IP protocol shall identify

<span id="page-27-6"></span>**[RS\_SOMEIP\_00025]** SOME/IP protocol shall support

<span id="page-27-0"></span>**[RS\_SOMEIP\_00026]** SOME/IP protocol shall define

<span id="page-27-4"></span>**[RS\_SOMEIP\_00028]** SOME/IP protocol shall specify

data

<span id="page-27-2"></span>**[RS\_SOMEIP\_00041]** SOME/IP protocol shall provide

<span id="page-27-1"></span>**[RS\_SOMEIP\_00042]** SOME/IP protocol shall support

<span id="page-27-7"></span>**[RS\_SOMEIP\_00050]** SOME/IP protocol shall support

28 of 302

structs

the protocol

payload

identifiers

AUTOSAR AP Release 18-10

[\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10302\]](#page-53-0) [\[SWS\\_CM\\_10303\]](#page-53-1) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10314\]](#page-57-0) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10334\]](#page-63-0) [\[SWS\\_CM\\_10335\]](#page-64-0) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1) [\[SWS\\_CM\\_10346\]](#page-66-0)

[\[SWS\\_CM\\_10291\]](#page-49-0) [\[SWS\\_CM\\_10292\]](#page-49-1) [\[SWS\\_CM\\_10293\]](#page-50-0) [\[SWS\\_CM\\_10323\]](#page-60-0) [\[SWS\\_CM\\_10324\]](#page-61-1) [\[SWS\\_CM\\_10325\]](#page-61-0)

[\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1)

[\[SWS\\_CM\\_10013\]](#page-39-4) [\[SWS\\_CM\\_10172\]](#page-39-5)

[\[SWS\\_CM\\_10034\]](#page-67-1) [\[SWS\\_CM\\_10294\]](#page-50-1) [\[SWS\\_CM\\_10304\]](#page-54-0) [\[SWS\\_CM\\_10316\]](#page-58-0) [\[SWS\\_CM\\_10326\]](#page-61-2) [\[SWS\\_CM\\_10336\]](#page-64-1)

[\[SWS\\_CM\\_10291\]](#page-49-0) [\[SWS\\_CM\\_10301\]](#page-52-0) [\[SWS\\_CM\\_10312\]](#page-55-0) [\[SWS\\_CM\\_10313\]](#page-56-0) [\[SWS\\_CM\\_10323\]](#page-60-0) [\[SWS\\_CM\\_10333\]](#page-62-0) [\[SWS\\_CM\\_10344\]](#page-65-5) [\[SWS\\_CM\\_10345\]](#page-66-1)

[\[SWS\\_CM\\_10289\]](#page-48-3) [\[SWS\\_CM\\_10290\]](#page-48-4) [\[SWS\\_CM\\_10321\]](#page-60-2) [\[SWS\\_CM\\_10322\]](#page-60-3)

[\[SWS\\_CM\\_01032\]](#page-179-0) [\[SWS\\_CM\\_01046\]](#page-73-0) [\[SWS\\_CM\\_01050\]](#page-159-1) [\[SWS\\_CM\\_01051\]](#page-160-0) [\[SWS\\_CM\\_01052\]](#page-160-1) [\[SWS\\_CM\\_01053\]](#page-161-0) [\[SWS\\_CM\\_01054\]](#page-161-1) [\[SWS\\_CM\\_01055\]](#page-161-2) [\[SWS\\_CM\\_01056\]](#page-161-3) [\[SWS\\_CM\\_01057\]](#page-162-0) [\[SWS\\_CM\\_01058\]](#page-162-1) [\[SWS\\_CM\\_01059\]](#page-162-2) [\[SWS\\_CM\\_01060\]](#page-162-3) [\[SWS\\_CM\\_01061\]](#page-163-0) [\[SWS\\_CM\\_01062\]](#page-163-1) [\[SWS\\_CM\\_01063\]](#page-163-2) [\[SWS\\_CM\\_01064\]](#page-163-3) [\[SWS\\_CM\\_01065\]](#page-165-1) [\[SWS\\_CM\\_01066\]](#page-163-4) [\[SWS\\_CM\\_01067\]](#page-164-0) [\[SWS\\_CM\\_01068\]](#page-164-1) [\[SWS\\_CM\\_01069\]](#page-164-2)

[\[SWS\\_CM\\_10348\]](#page-67-6)

<span id="page-28-0"></span>**7 Functional specification**

cation paths between applications, both local and remote.

The AUTOSAR Adaptive architecture organizes the software of the AUTOSAR Adaptive foundation as functional clusters. These clusters offer common functionality as services to the applications. The Communication Management (CM) for AUTOSAR Adaptive is such a functional cluster and is part of "AUTOSAR Runtime for Adaptive Applications" - ARA. It is responsible for the construction and supervision of communi-

The CM provides the infrastructure that enables communication between Adaptive AUTOSAR Applications within one machine and with software entities on other machines, e.g. other Adaptive AUTOSAR applications or Classic AUTOSAR SWCs. All

This specification includes the syntax of the API, the relationship of API to the model and describes semantics, e.g. through state machines, and assumption of pre-, postconditions and use of APIs. The specification does not provide constraints on the SW architecture of a platform implementation, so there is no definition of basic software modules and no specification of implementation or internal technical architecture of

The Communication management of AUTOSAR Adaptive can be logically divided into

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

communication paths can be established at design- , start-up- or run-time.

<span id="page-28-1"></span>**7.1 General description**

the Communication Management.

<span id="page-28-2"></span>**7.1.1 Architectural concepts**

the following sub-parts:

29 of 302

• Language binding

• End-to-end communication protection

• Communication Management software

• Communication / Network binding

**Adaptive Platform Foundation (Virtual) Machine / Hardware**

<span id="page-29-0"></span>**Figure 7.1: Technical Architecture of Communication Management**

In the context of Communication Management, the following types of interfaces are

the SWS. This is the standardized ara::com API.

run in the execution context of the Adaptive Application.

For the design of ARA API the following constraints apply:

• Support the independence of application software components

ment software (grey arrow in [7.1\)](#page-29-0)

munication protocol

• Public Application Interface: Part of the Adaptive AUTOSAR API and specified in

• Functional Cluster Interactions: Interaction between functional clusters. Not normative, intended to make specification more readable and to support integration of SW into demonstrator. (dotted arrow in [7.1\)](#page-29-0) And also interactions between elements within a functional cluster. Not used in specifications, so it is a nonstandardized interface. Used for communication inside Communication Manage-

Please note, that Language Binding and Communication Binding depend on a specific configuration by the integrator, but they need to be deployed within the application binary. This results in the fact that the serialization of the Communication Binding will

• Use of Service-oriented communication without dependency on a specific com-

• Make the API as lean as possible, neither supporting very specific use cases which could also be done on top of the API, nor supporting component model

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

**Adaptive Application**

Execution Management

defined:

30 of 302

**API**

AUTOSAR AP Release 18-10

Communication Management

**ara::com API**

C++ 11 Language Binding Communication Binding

Dispatching and Discovery

IPC Transport

IPC

Ethernet Driver

TCP/IP

SOME/IP Transport

or higher level concepts. The API is restricted to support core communication

**–** No discovery by application middleware, the clients know the server but the Server does not know the clients. Event subscription is the only dynamic

**–** Full service discovery in the application. No communication paths are known at configuration time. An API for Service discovery allows the application

• Support both Event/Callback and Polling style usage of the API to enable classic RTE style paradigms. To support high determinism demands in case of callbackbased / event-based interaction, there shall be the possibility to avoid uncontrolled

• Support both synchronous callback-based communication and asynchronous

• Support of sender/receiver communication with both last-is-best and queued semantics. In case of queued communication, the receiver caches are configurable.

• Support of built-in end-to-end communication protection, where a use-case-

**–** The (service) proxy is the representative of the possibly remote (i.e. other process, other core, other node) service. It is an instance of a C++ class

**–** The (service) skeleton is the connection of the user provided service implementation to the middleware transport infrastructure. Service implementa-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

• Support of selection of trigger conditions for task activation.

specific behavior can be done on top of ARA API.

The design of the ARA API covers the following principles:

local to the application/client, which uses the service.

tion class is derived from the (service) skeleton.

mechanisms.

context switches.

communication philosophy.

• Extensions for security.

<span id="page-30-0"></span>**7.1.2 Design decisions**

31 of 302

• Support of client/server communication.

• Extensions for Quality Of Service QoS.

• Scalability for real-time systems.

• It uses the Proxy/Skeleton pattern:

• Support for dynamic communication:

communication pattern in the application.

code to choose the service instance.

**–** Beside proxies/skeletons, there might exist a so-called "Runtime" (singleton) class to provide some essentials to manage proxies and skeletons. But this is communication management software implementation specific and therefore not specified in this document, but may be specified in a future

Regarding proxy/skeleton design pattern in general and its role in middleware

• The API has zero-copy capabilities including the possibility for memory manage-

• It is aligned with the AUTOSAR service model (services, instances, events, methods, ...) to allow the generation of proxies and skeletons out of this model.

• Client/Server Communication uses concepts introduced by C++11 language, e.g. std::future, std::promise, to fully support method calls between different contexts.

• Abstract from SOME/IP specific behavior, but support SOME/IP service mecha-

• Support/implement the standard end-to-end protection protocols, as specified in

• Support Event and Polling style usage of the API equally to enable classic RT

• Fully exploit C++11/14 features in API design to provide usability and comfort for

See ARAComAPI explanatory [\[1\]](#page-7-2) for more details and explanations on the ARA API

Service-Oriented Communication (SoC) as a part of Service-Oriented Architecture (SOA) [\[11\]](#page-7-12) is the main communication pattern for Adaptive AUTOSAR Applications. It allows establishing communication paths both at run-time, so it can be used to build up dynamic communication with unknown number of participants. Figure [7.2](#page-32-3) shows

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the basic operation principle of Service-Oriented Communication.

• Full discovery and service instance selection support on API level.

version.

implementations, see [\[9,](#page-7-10) [10\]](#page-7-11).

• It supports filtering of received data.

nisms, as methods, events and fields.

ment in the middleware.

[\[7\]](#page-7-8) and [\[4\]](#page-7-5).

design.

32 of 302

style paradigms.

the application developer.

<span id="page-31-0"></span>**7.1.3 Communication paradigms**

• It supports callback mechanisms on data reception.

Application 2 Service requester

Service Registry

<span id="page-32-3"></span>**Figure 7.2: Service-Oriented Communication**

Service Discovery decides whether external and internal service-oriented communication is established. The discovery strategy shall allow either returning a specific service instance or all available instances providing the requested service at the time of the request, no matter if they are available locally or remote. The Communication Management software should provide an optimized implementation for both the Service discovery and the communication connection, depending on the location where the service provider resides. More about Service Discovery can be found in *SOME/IP*

The service class is the central element of the Service-Oriented Communication pattern applied in Adaptive AUTOSAR. It represents the service by collecting the methods and events which are provided or requested by the applications implementing the con-

This section specifies the integration of E2E protection in ara::com for processing periodic events, that are polled by the Subscriber. Note that there are limitations in

**[SWS\_CM\_90402]** d An e2e-protected event shall have its options configured in [End2EndEventProtectionProps](#page-236-1) and [E2EProfileConfiguration](#page-235-0). c

**[SWS\_CM\_90433]** d The E2E functions mentioned in this section - E2EProtect and E2ECheck - shall comply with the E2E protection protocol as specified in [\[7\]](#page-7-8) and [\[4\]](#page-7-5). c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-32-1"></span>the released E2E functionality, the limitations are documented in chapter [4.1.](#page-9-1)

<span id="page-32-0"></span>**7.2 End-to-end communication protection for Events**

find

Application 1 Service provider

*Service Discovery Protocol Specification* [\[12\]](#page-7-13).

crete service functionality.

<span id="page-32-2"></span>*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

33 of 302

*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540,](#page-24-0) [RS\\_CM\\_00223\)](#page-23-1)*

offer

call

<span id="page-33-1"></span>**[SWS\_CM\_90401]** d For e2e-protected events, E2E protection shall be performed within the context of Send, by means of Send invoking E2EProtect. c*[\(](#page-23-0)*

Figure [7.3](#page-33-3) shows an overview of the interaction of components involved during the E2E

<span id="page-33-3"></span>**Figure 7.3: E2E Publisher**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-33-0"></span>**7.2.1 Publisher**

protection.

<span id="page-33-2"></span>34 of 302

*[RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

**[SWS\_CM\_90430]** d For e2e-protected events, Send shall serialize the sample according to the agreed serialization protocol, resulting in serialized Sample. c

**[SWS\_CM\_90403]** d For e2e-protected events, Send shall determine dataID, based on Service ID, Instance ID and Event ID of this Event instance. c

<span id="page-34-2"></span>**[SWS\_CM\_90404]** d For e2e-protected events, Send shall provide the serialized-Sample to E2EProtect, where serializedSample is made of (1) the header that is part of e2e protection and (2) the serialized data (see [PRS\_SOMEIP\_00940] and

<span id="page-34-3"></span>**[SWS\_CM\_90405]** d For e2e-protected events, after the e2e protection is done, Send shall add the non-e2e-protected header (if any) and trigger the transmission. c

<span id="page-34-4"></span>**[SWS\_CM\_90406]** d For e2e-protected events, E2E Check [\[4\]](#page-7-5) shall be performed

Figure [7.4](#page-35-0) shows an overview of the interaction of components involved during the E2E

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-34-1"></span>*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

<span id="page-34-0"></span>**7.2.2 Subscriber - Update**

check.

35 of 302

*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_E2E\\_08540\)](#page-24-0)*

[PRS\_SOMEIP\_00941]) c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

within the context of Update. c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

<span id="page-35-0"></span>**Figure 7.4: E2E Subscriber**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

36 of 302

<span id="page-36-4"></span>**[SWS\_CM\_90407]** d For e2e-protected events, Update shall first get the collection of all SerializedSamples that appeared after the last triggering of this Update func-

For e2e-protected events, in case one or more SerializedSamples are received,

<span id="page-36-5"></span>**[SWS\_CM\_90408]** d For the given e2e-protected SerializedSample, Update shall process the non-e2e protected header (if any) of the serializedSample. c

<span id="page-36-2"></span>**[SWS\_CM\_90409]** d Update shall determine the DataID based on Service ID, Service Instance ID, Event ID of this Event instance. c*[\(RS\\_CM\\_00222,](#page-23-0)*

**[SWS\_CM\_90410]** d For the given e2e-protected SerializedSample, Update shall invoke the E2ECheck, providing to it dataID and serializedSample. c*[\(RS\\_CM\\_00222,](#page-23-0)*

**[SWS\_CM\_90411]** d In return, for the given e2e-protected SerializedSample, E2ECheck shall provide E2EResult containing E2EState and E2ECheckStatus.

<span id="page-36-8"></span>**[SWS\_CM\_90412]** d For the given e2e-protected SerializedSample, Update shall deserialize it, resulting with deserialized sample. c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

<span id="page-36-9"></span>**[SWS\_CM\_90413]** d For the given e2e-protected SerializedSample, Update shall store the pair sample and e2eCheckStatus in the application cache and it shall update/overwrite event.e2eState with e2eResult.e2eState. c*[\(RS\\_CM\\_00222,](#page-23-0)*

In case no e2e-protected SerializedSamples are received, the steps are simpler

**[SWS\_CM\_90414]** d In case no e2e-protected SerializedSamples are received, Update shall determine the DataID based on Service ID, Service Instance ID, Event ID of this Event instance. c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_CM\\_00200,](#page-14-0)*

**[SWS\_CM\_90415]** d In case no e2e-protected SerializedSamples are received, Update shall invoke the E2ECheck, providing to it dataID and null sample. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion. c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540\)](#page-24-0)*

<span id="page-36-6"></span>*[RS\\_CM\\_00200,](#page-14-0) [RS\\_E2E\\_08540\)](#page-24-0)*

*[RS\\_E2E\\_08540,](#page-24-0) [RS\\_E2E\\_08534\)](#page-24-1)*

<span id="page-36-3"></span>and E2E works as a timeout detection.

c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540,](#page-24-0) [RS\\_E2E\\_08534\)](#page-24-1)*

<span id="page-36-1"></span>**7.2.2.2 Case 2 - there are no serialized samples**

<span id="page-36-7"></span>*[RS\\_E2E\\_08540\)](#page-24-0)*

<span id="page-36-11"></span>*[RS\\_E2E\\_08540\)](#page-24-0)*

<span id="page-36-10"></span>*[\(RS\\_E2E\\_08540\)](#page-24-0)*

37 of 302

<span id="page-36-0"></span>**7.2.2.1 Case 1 - there are one or more serialized samples**

then for each SerializedSample, the following steps are to be done:

**[SWS\_CM\_90416]** d In case no e2e-protected SerializedSamples are received, in return, E2ECheck shall provide E2EResult containing E2EState and

<span id="page-37-4"></span>**[SWS\_CM\_90417]** d In case no e2e-protected SerializedSamples are received, Update shall store the pair sample and e2eCheckStatus in the application cache and it shall update/overwrite event.e2eState with e2eResult.e2eState. c

<span id="page-37-5"></span>**[SWS\_CM\_90418]** d GetCachedSamples shall provide a collection of smart pointers to pairs made of (sample and e2eCheckStatus), where the collection contains the samples determined/provided in the most recent invocation of Update according to

<span id="page-37-6"></span>**[SWS\_CM\_90419]** d Each sample shall have a getter function GetE2ECheckStatus allowing to access e2eCheckStatus of each Sample. c*[\(RS\\_CM\\_00222,](#page-23-0)*

<span id="page-37-7"></span>**[SWS\_CM\_90431]** d Each Event shall have a getter function GetE2EState allowing to access e2eState that was determined by the last run of E2ECheck function invoked during the last Update of the Event. c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_CM\\_00225,](#page-23-2)*

This section is a placeholder for the specification of the E2E protection in ara::com

The following chapters describe the requirements according to specific network proto-

Since the selection of a particular network protocol binding is an integrator driven deployment decision, any change in the selection of a particular network protocol binding or changes in the various attributes and parameters of a particular network protocol binding shall be possible without requiring a re-compilation of the involved adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-37-2"></span>**7.3 End-to-end communication protection for Methods**

E2ECheckStatus. c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540,](#page-24-0) [RS\\_E2E\\_08534\)](#page-24-1)*

*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08540,](#page-24-0) [RS\\_E2E\\_08534\)](#page-24-1)*

<span id="page-37-1"></span>**7.2.4 Subscriber - Access to E2E information**

*[RS\\_CM\\_00225,](#page-23-2) [RS\\_E2E\\_08534\)](#page-24-1)*

*[RS\\_E2E\\_08534\)](#page-24-1)*

for methods.

col bindings.

38 of 302

<span id="page-37-3"></span>**7.4 Network binding**

the selected cache policy. c*[\(RS\\_CM\\_00222,](#page-23-0) [RS\\_E2E\\_08534\)](#page-24-1)*

<span id="page-37-0"></span>**7.2.3 Subscriber - GetCachedSamples**

applications. The required changes to the involved adaptive application shall be limited

**[SWS\_CM\_10384] Change of Service Interface Deployment** d A change of the service interface deployment shall be possible without re-compiling the involved adaptive applications. – This means that the following changes in the service interface deployment shall be possible without the need for a re-compilation of the adaptive applica-

• changes to the concrete type of [ServiceInterfaceDeployment](#page-256-0) and the composed [ServiceMethodDeployment](#page-257-0), [ServiceFieldDeployment](#page-254-0), and [Ser](#page-254-1)[viceEventDeployment](#page-254-1) (e.g., changing a [SomeipServiceInterfaceDe-](#page-264-0)

• changes to one or more attributes of meta classes derived from [Servi](#page-256-0)[ceInterfaceDeployment](#page-256-0), [ServiceMethodDeployment](#page-257-0), [ServiceField-](#page-254-0)[Deployment](#page-254-0), and [ServiceEventDeployment](#page-254-1) (e.g., changing the value of

Note that changes to [SomeipServiceInterfaceVersion](#page-264-1).[majorVersion](#page-265-0) are an exception here, since any change to [SomeipServiceInterfaceVersion](#page-264-1).[ma](#page-265-0)[jorVersion](#page-265-0) indicates an incompatible change of the [ServiceInterface](#page-255-0) and thus affects the involved adaptive applications mandating a re-compilation of the involved

<span id="page-38-1"></span>**[SWS\_CM\_10385] Change of Service Instance Deployment** d A change of the service instance deployment shall be possible without re-compiling the involved adaptive applications. – This means that the following changes in the service instance deployment shall be possible without the need for a re-compilation of the adaptive applica-

• changes to the concrete type of [ProvidedApServiceInstance](#page-248-0) and/or [Re](#page-251-0)[quiredApServiceInstance](#page-251-0) (e.g., changing a [ProvidedSomeipService-](#page-248-1)[Instance](#page-248-1) to a [ProvidedUserDefinedServiceInstance](#page-249-0) and a [Required-](#page-251-1)[SomeipServiceInstance](#page-251-1) to a [RequiredUserDefinedServiceInstance](#page-252-0))

• changes to one or more attributes of meta class derived from [ProvidedApSer](#page-248-0)[viceInstance](#page-248-0) and/or [RequiredApServiceInstance](#page-251-0) (e.g., changing the value of the [SomeipProvidedEventGroup](#page-261-0).[multicastThreshold](#page-261-1) or the [SomeipSdServerServiceInstanceConfig](#page-262-0).[serviceOfferTimeToLive](#page-263-0)).

Note that changes to [SomeipServiceInterfaceVersion](#page-264-1).[majorVersion](#page-265-0) are an exception here, since any change to [SomeipServiceInterfaceVersion](#page-264-1).[ma](#page-265-0)[jorVersion](#page-265-0) indicates an incompatible change of the [ServiceInterface](#page-255-0) and thus affects the involved adaptive applications mandating a re-compilation of the involved

<span id="page-38-2"></span>**[SWS\_CM\_10386] Change of Network Configuration** d A change of the network configuration shall be possible without re-compiling the involved adaptive applications.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-38-0"></span>to a re-linking (either static or dynamic) of the involved adaptive application.

[ployment](#page-264-0) to a [UserDefinedServiceInterfaceDeployment](#page-272-0))

[SomeipEventDeployment](#page-258-0).[separationTime](#page-258-1))

adaptive applications. c*[\(RS\\_CM\\_00315\)](#page-23-3)*

adaptive applications. c*[\(RS\\_CM\\_00315\)](#page-23-3)*

tions:

tions:

39 of 302

– This means that the following changes in the network configuration shall be possible

Abstract network protocol bindings for service ports shall be specified inside the service

**[SWS\_CM\_10590] Abstract Network Protocol Binding** d The usage of abstract network protocol binding for [ProvidedApServiceInstance](#page-248-0) and [RequiredApServi](#page-251-0)[ceInstance](#page-251-0) shall be supported to deploy network bindings of [ServiceInterface](#page-255-0)s. An abstract network protocol binding shall cover SOME/IP, DDS and UserDefined protocols and is specified inside the service instance manifest. It is used with an In-

• <port context> specifies the instantiation context of the port which might be

Note: it is possible to specify multiple technology bindings for a port (Multi-Binding). c

<span id="page-39-3"></span>**[SWS\_CM\_10000]** d The SOME/IP network binding shall implement the SOME/IP Protocol and the SOME/IP Service Discovery Protocol defined in [\[5\]](#page-7-6) and [\[12\]](#page-7-13). c

<span id="page-39-4"></span>**[SWS\_CM\_10013]** d All headers shall be encoded in network byte order Big Endian

**[SWS\_CM\_10172]** d The byte order of the parameters inside the payload shall be defined by [byteOrder](#page-217-0) of [ApSomeipTransformationProps](#page-217-1). c*[\(RS\\_CM\\_00204,](#page-17-0)*

<span id="page-39-2"></span>**[SWS\_CM\_00201] Start of service discovery protocol on Server side** d The registration of a new offered service which is bound to SOME/IP shall trigger the start of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

(MostSignificantByteFirst) [RFC 791]. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_SOMEIP\\_00026\)](#page-27-0)*

<span id="page-39-5"></span>This means that Length and Type fields shall be always in network byte order.

an instantiation path or any other unique identifiable information.

• changes to one or more attributes of a concrete [ServiceInstance-](#page-254-2)[ToMachineMapping](#page-254-2) (e.g., changing the value of the [SomeipService-](#page-263-1)[InstanceToMachineMapping](#page-263-1).[udpPort](#page-264-2) or the [SomeipServiceInstance-](#page-263-1)

without the need for a re-compilation of the adaptive applications:

<span id="page-39-6"></span>instance manifest to deploy network bindings of service instances.

stanceSpecifier and shall be specified as followed:

<port context>::<port name>, where:

• <port name> specifies the port name.

<span id="page-39-0"></span>**7.4.1 SOME/IP Network binding**

*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00205\)](#page-19-1)*

*[RS\\_SOMEIP\\_00026\)](#page-27-0)*

40 of 302

<span id="page-39-1"></span>**7.4.1.1 Service Discovery**

[ToMachineMapping](#page-263-1).[tcpPort](#page-263-2).

c*[\(RS\\_CM\\_00315\)](#page-23-3)*

*[\(RS\\_CM\\_00207\)](#page-19-0)*

the initial wait phase of the SOME/IP service discovery protocol. c*[\(RS\\_CM\\_00204,](#page-17-0)*

The different phases of SOME/IP Service Discovery on the Server side are configured in the Manifest in the [ProvidedSomeipServiceInstance](#page-248-1) element. The configura-

<span id="page-40-1"></span>**[SWS\_CM\_00209] Start of service discovery protocol on Client side** d The search for a new service which is bound to SOME/IP shall trigger the start of the initial wait phase of the SOME/IP service discovery protocol. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00102,](#page-13-1)*

The different phases of SOME/IP Service Discovery on the Client side are configured in the Manifest in the [RequiredSomeipServiceInstance](#page-251-1) element. The configuration

<span id="page-40-0"></span>**[SWS\_CM\_00202] SOME/IP FindService message** d The entries in the SOME/IP

• The Service ID shall be derived from the Manifest where the [SomeipServi](#page-264-0)[ceInterfaceDeployment](#page-264-0) element defines the [serviceInterfaceId](#page-264-3).

• The Instance ID shall be derived from the Manifest where the [Required-](#page-251-1)[SomeipServiceInstance](#page-251-1) element defines the [requiredServiceInstan](#page-252-1)[ceId](#page-252-1) for the [SomeipServiceInterfaceDeployment](#page-264-0) that is referenced by the [RequiredSomeipServiceInstance](#page-251-1) in the role [serviceInterface](#page-216-1). If the [requiredServiceInstanceId](#page-252-1) is set to "ANY" then 0xFFFF shall be used.

• Major Version of the [RequiredSomeipServiceInstance](#page-251-1) that is searched shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-264-1)[sion](#page-264-1) element that is aggregated by the [SomeipServiceInterfaceDeploy](#page-264-0)[ment](#page-264-0) in the role [serviceInterfaceVersion](#page-264-4) defines the [majorVersion](#page-265-0).

• Minor Version of the [RequiredSomeipServiceInstance](#page-251-1) that is searched shall be derived from the Manifest from the [requiredMinorVersion](#page-251-2) attribute in the [RequiredSomeipServiceInstance](#page-251-1). If the [minorVersion](#page-265-1) is set to

• TTL shall be derived from the Manifest where the [SomeipSdClientService-](#page-262-1)[InstanceConfig](#page-262-1) element that is referenced by the [RequiredSomeipServi-](#page-251-1)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion is described in more detail in TPS\_ManifestSpecification by

*[RS\\_CM\\_00101,](#page-13-0) [RS\\_SOMEIPSD\\_00024\)](#page-25-0)*

• [TPS\_MANI\_03012] (Initial Wait Phase),

• [TPS\_MANI\_03014] (Main Phase).

*[RS\\_SOMEIPSD\\_00024\)](#page-25-0)*

• [TPS\_MANI\_03013] (Repetition Wait Phase),

is described in more detail in TPS\_ManifestSpecification by

• [TPS\_MANI\_03026] (Initial Wait Phase),

FindService message shall be as follows:

• [TPS\_MANI\_03027] (Repetition Wait Phase).

• The entry type shall be set to FindService (0x00).

"ANY" then 0xFFFF FFFF shall be used.

41 of 302

[ceInstance](#page-251-1) in the role [sdClientConfig](#page-252-2) defines the [serviceFindTimeTo-](#page-262-2)

• Configuration Option shall be used in the find message if at least one capabilityRecord is defined in the [SomeipSdClientServiceInstanceConfig](#page-262-1) element that is referenced by the [RequiredSomeipServiceInstance](#page-251-1) in the role [sdClientConfig](#page-252-2). The content of the Configuration Option shall be derived

from the key/value pairs defined in each capabilityRecord.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102,](#page-13-1) [RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

[edSomeipServiceInstance](#page-248-1) in the role [serviceInterface](#page-216-1).

<span id="page-41-0"></span>**[SWS\_CM\_00203] SOME/IP OfferService message** d The entries in the SOME/IP

• The Service ID shall be derived from the Manifest where the [SomeipServi](#page-264-0)[ceInterfaceDeployment](#page-264-0) element defines the [serviceInterfaceId](#page-264-3).

• The Instance ID shall be derived from the Manifest where the [Provided-](#page-248-1)[SomeipServiceInstance](#page-248-1) element defines the [serviceInstanceId](#page-249-1) for the [SomeipServiceInterfaceDeployment](#page-264-0) that is referenced by the [Provid-](#page-248-1)

• Major Version of the [SomeipServiceInterfaceDeployment](#page-264-0) that is offered shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-264-1)[sion](#page-264-1) element that is aggregated by the [SomeipServiceInterfaceDeploy](#page-264-0)[ment](#page-264-0) in the role [serviceInterfaceVersion](#page-264-4) defines the [majorVersion](#page-265-0).

• Minor Version of the [SomeipServiceInterfaceDeployment](#page-264-0) that is offered shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-264-1)[sion](#page-264-1) element that is aggregated by the [SomeipServiceInterfaceDeploy](#page-264-0)[ment](#page-264-0) in the role [serviceInterfaceVersion](#page-264-4) defines the [minorVersion](#page-265-1) .

• TTL shall be derived from the Manifest where the [SomeipSdServerService-](#page-262-0)[InstanceConfig](#page-262-0) element that is referenced by the [ProvidedSomeipServi](#page-248-1)[ceInstance](#page-248-1) in the role [sdServerConfig](#page-249-2) defines the [serviceOfferTime-](#page-263-0)

• IPv4 Endpoint Option shall be used if the [Machine](#page-245-0) to which the [Provid](#page-248-1)[edSomeipServiceInstance](#page-248-1) is mapped with the [ServiceInstanceToMa](#page-254-2)[chineMapping](#page-254-2) provides an [EthernetCommunicationConnector](#page-237-0) that refers to a [NetworkEndpoint](#page-246-0) in the role [unicastNetworkEndpoint](#page-238-0) where an IPv4

• IPv6 Endpoint Option shall be used if the [Machine](#page-245-0) to which the [Provid](#page-248-1)[edSomeipServiceInstance](#page-248-1) is mapped with the [ServiceInstanceToMa](#page-254-2)[chineMapping](#page-254-2) provides an [EthernetCommunicationConnector](#page-237-0) that refers to a [NetworkEndpoint](#page-246-0) in the role [unicastNetworkEndpoint](#page-238-0) where an IPv6

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Address is configured in the[Ipv4Configuration](#page-243-0) element.

Address is configured in the[Ipv6Configuration](#page-244-0) element.

[Live](#page-262-2).

[ToLive](#page-263-0).

42 of 302

OfferService message shall be as follows:

• The entry type shall be set to OfferService (0x01).

• The Transport Layer Protocol used in the IPv4 Endpoint option and/or IPv6 Endpoint option shall be derived from the Manifest where the [SomeipServiceIn](#page-263-1)[stanceToMachineMapping](#page-263-1) element that maps the [ProvidedSomeipServi](#page-248-1)[ceInstance](#page-248-1) to an [EthernetCommunicationConnector](#page-237-0) of a [Machine](#page-245-0) de-

**–** UDP shall be used if [SomeipServiceInstanceToMachineMap-](#page-263-1)

**–** TCP shall be used if [SomeipServiceInstanceToMachineMap-](#page-263-1)

• Configuration Option shall be used in the offer message if at least one capabilityRecord is defined for the [ProvidedSomeipServiceInstance](#page-248-1) in the referenced [SomeipSdServerServiceInstanceConfig](#page-262-0). The content of the Configuration Option shall be derived from the key/value pairs defined in each

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101,](#page-13-0) [RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

• The entry type shall be set to StopOfferService (0x01).

<span id="page-42-0"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00105,](#page-13-2) [RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

<span id="page-42-1"></span>**[SWS\_CM\_00204] SOME/IP StopOffer message** d The entries in the SOME/IP

• ServiceId shall be set to the same value as in the OfferService message.

• InstanceId shall be set to the same value as in the OfferService message.

• Major Version shall be set to the same value as in the OfferService message.

• Minor Version shall be set to the same value as in the OfferService message.

• IPv4 Endpoint Option shall be set to the same value as in the OfferService mes-

• IPv6 Endpoint Option shall be set to the same value as in the OfferService mes-

• Configuration Option shall be set to the same value as in the OfferService mes-

**[SWS\_CM\_10377] Sending SOME/IP SubscribeEventgroup messages - initial** d The subscription to *at least one* Event ([ServiceInterface](#page-255-0).[event](#page-255-1)) of an Eventgroup ([SomeipEventGroup](#page-259-0)) by invoking the Subscribe method (see [\[SWS\\_CM\\_00141\]](#page-209-1)) of the specific Event class of the ServiceProxy class shall cause the sending of a SOME/IP SubscribeEventgroup messages in case there is no active subscription for the particular Eventgroup (either because there was no previous subscription to this particular Eventgroup or the TTL of every received Sub-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

fines the TP and PortNumber.

capabilityRecord.

StopOffer message shall be as follows:

• TTL shall be set to 0x000000 value.

sage.

sage.

sage.

43 of 302

[ping](#page-263-1).[udpPort](#page-264-2) is configured.

[ping](#page-263-1).[tcpPort](#page-263-2) is configured.

scribeGroupAck message (see [\[SWS\\_CM\\_00206\]](#page-44-0)) for the particular Eventgroup has

The subscription to *at least one* Event of an Eventgroup by invoking the Subscribe method (see [\[SWS\\_CM\\_00141\]](#page-209-1)) of the specific Event class of the ServiceProxy class shall *not* cause the sending of a SOME/IP SubscribeEventgroup messages in case there is an active subscription for the particular Eventgroup (because there was some previous subscription to this particular Eventgroup and the TTL of at least one received SubscribeGroupAck message (see [\[SWS\\_CM\\_00206\]](#page-44-0)) for the particular Eventgroup has not yet expired). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00103,](#page-13-3)*

**[SWS\_CM\_10381] Sending SOME/IP SubscribeEventgroup messages - renewal** d If the TTL of an active subscription for a particular Eventgroup is about to expire and there is *at least one* active subscription for an Event of this Eventgroup, a SubscribeEventgroup message shall be sent to refresh the active subscription to the particular Eventgroup. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00103,](#page-13-3)*

**[SWS\_CM\_00205] Content of SOME/IP SubscribeEventgroup message** d The en-

• Eventgroup ID shall be derived from Manifest where the [RequiredSomeipSer](#page-251-1)[viceInstance](#page-251-1) element aggregates the [SomeipRequiredEventGroup](#page-261-2) in the role [requiredEventGroup](#page-251-3). The [SomeipRequiredEventGroup](#page-261-2) contains the [eventGroup](#page-261-3) reference to the [SomeipEventGroup](#page-259-0) where the [eventGroupId](#page-259-1)

• TTL shall be derived from Manifest where the [RequiredSomeipServiceIn](#page-251-1)[stance](#page-251-1) element aggregates the [SomeipRequiredEventGroup](#page-261-2) in the role [re](#page-251-3)[quiredEventGroup](#page-251-3). The [SomeipRequiredEventGroup](#page-261-2) aggregates the sd-

• IPv4 Endpoint Option shall be sent if the offer message contains an IPv4 Endpoint Option. In this case the IPv4 Address sent in the IPv4 Endpoint Option of the SubscribeEventgroup message is configured in the Manifest where the [Re](#page-251-1)[quiredSomeipServiceInstance](#page-251-1) element is mapped with the [ServiceIn](#page-254-2)[stanceToMachineMapping](#page-254-2) to an [EthernetCommunicationConnector](#page-237-0) of a [Machine](#page-245-0). The [EthernetCommunicationConnector](#page-237-0) refers to a [Network-](#page-246-0)[Endpoint](#page-246-0) in the role [unicastNetworkEndpoint](#page-238-0) where an IPv4 Address is

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ClientEventTimingConfig where the [timeToLive](#page-262-3) is defined.

tries in the SOME/IP SubscribeEventgroup message shall be as follows:

• The entry type shall be set to SubscribeEventgroup (0x06).

• The Service ID shall be taken from the offer message.

• The Instance ID shall be taken from the offer message.

• Major Version shall be derived from the offer message.

configured in the[Ipv4Configuration](#page-243-0) element.

already expired).

<span id="page-43-1"></span>*[RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

<span id="page-43-0"></span>*[RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

is defined.

44 of 302

• IPv6 Endpoint Option shall be sent if the offer message contains an IPv6 Endpoint Option. In this case the IPv6 Address sent in the IPv6 Endpoint Option of the SubscribeEventgroup message is configured in the Manifest where the [Re](#page-251-1)[quiredSomeipServiceInstance](#page-251-1) element is mapped with the [ServiceIn](#page-254-2)[stanceToMachineMapping](#page-254-2) to an [EthernetCommunicationConnector](#page-237-0) of a [Machine](#page-245-0). The [EthernetCommunicationConnector](#page-237-0) refers to a [Network-](#page-246-0)[Endpoint](#page-246-0) in the role [unicastNetworkEndpoint](#page-238-0) where an IPv6 Address is

• The Transport Layer Protocol used in the IPv4 Endpoint option and/or IPv6 Endpoint option shall be derived from the Manifest where the [SomeipEventGroup](#page-259-0) points either to [SomeipEventDeployment](#page-258-0)s where the [transportProtocol](#page-258-2) is set to [udp](#page-271-0) or to [tcp](#page-271-1). The [SomeipServiceInstanceToMachineMapping](#page-263-1) element that maps the [RequiredSomeipServiceInstance](#page-251-1) to an [Ethernet-](#page-237-0)[CommunicationConnector](#page-237-0) of a [Machine](#page-245-0) defines the TP and PortNumber.

**–** UDP shall be used if [SomeipServiceInstanceToMachineMap](#page-263-1)[ping](#page-263-1).[udpPort](#page-264-2) is configured and the [SomeipEventGroup](#page-259-0) contains [SomeipEventDeployment](#page-258-0)s where the [transportProtocol](#page-258-2) is set to [udp](#page-271-0). The UDP Port shall be derived from [SomeipServiceInstance-](#page-263-1)

**–** TCP shall be used if [SomeipServiceInstanceToMachineMap](#page-263-1)[ping](#page-263-1).[tcpPort](#page-263-2) is configured and the [SomeipEventGroup](#page-259-0) contains [SomeipEventDeployment](#page-258-0)s where the [transportProtocol](#page-258-2) is set to [tcp](#page-271-1). The TCP Port shall be derived from [SomeipServiceInstance-](#page-263-1)

<span id="page-44-0"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00103,](#page-13-3) [RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

the SOME/IP SubscribeEventgroupAck message shall be as follows:

• The entry type shall be set to SubscribeEventgroupAck (0x07).

that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

is answered by this SubscribeEventgroupAck message.

45 of 302

message that is answered by this SubscribeEventgroupAck message.

**[SWS\_CM\_00206] SOME/IP SubscribeEventgroupAck message** d The entries in

• ServiceId shall be set to the same value as in the SubscribeEventgroup message

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

• TTL shall be set to the same value as in the SubscribeEventgroup message that

• IPv4 Multicast Option shall be derived from the Manifest if a [multicastThresh](#page-261-1)[old](#page-261-1) with a value greater 0 is defined for the [SomeipProvidedEventGroup](#page-261-0) and

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

configured in the[Ipv6Configuration](#page-244-0) element.

[ToMachineMapping](#page-263-1).[udpPort](#page-264-2).

[ToMachineMapping](#page-263-1).[tcpPort](#page-263-2).

a [ipv4MulticastIpAddress](#page-263-3) is defined in the [SomeipServiceInstance-](#page-263-1)[ToMachineMapping](#page-263-1) that maps the [ProvidedSomeipServiceInstance](#page-248-1) that aggregates the [SomeipProvidedEventGroup](#page-261-0) to an [EthernetCommunica-](#page-237-0)

• IPv6 Multicast Option shall be derived from the Manifest if a [multicastThresh](#page-261-1)[old](#page-261-1) with a value greater 0 is defined for the [SomeipProvidedEventGroup](#page-261-0) and a [ipv6MulticastIpAddress](#page-263-4) is defined in the [SomeipServiceInstance-](#page-263-1)[ToMachineMapping](#page-263-1) that maps the [ProvidedSomeipServiceInstance](#page-248-1) that aggregates the [SomeipProvidedEventGroup](#page-261-0) to an [EthernetCommunica-](#page-237-0)

• The Transport Layer Protocol shall be set to UDP. Only UDP is supported as transport layer protocol in the IPv4 Multicast Option and/or IPv6 Multicast Option.

• The UDP Port shall be derived from the the Manifest where the [Provid](#page-248-1)[edSomeipServiceInstance](#page-248-1) that aggregates the [SomeipProvidedEvent-](#page-261-0)[Group](#page-261-0) is mapped with the [SomeipServiceInstanceToMachineMapping](#page-263-1) to an [EthernetCommunicationConnector](#page-237-0) of a [Machine](#page-245-0). The [SomeipServi](#page-263-1)[ceInstanceToMachineMapping](#page-263-1) defines the [eventMulticastUdpPort](#page-263-5).

<span id="page-45-1"></span>**[SWS\_CM\_00208] SOME/IP SubscribeEventgroupNack message** d The entries in

• ServiceId shall be set to the same value as in the SubscribeEventgroup message

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_SOMEIPSD\\_00015,](#page-25-1) [RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

the SOME/IP SubscribeEventgroupNack message shall be as follows:

• The entry type shall be set to SubscribeEventgroupNack (0x07).

that is answered by this SubscribeEventgroupNack message.

sage that is answered by this SubscribeEventgroupNack message.

sage that is answered by this SubscribeEventgroupNack message.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_SOMEIPSD\\_00016,](#page-25-2) [RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

active subscriptions for other Events of the same Eventgroup.

message that is answered by this SubscribeEventgroupNack message.

<span id="page-45-0"></span>**[SWS\_CM\_10378] Sending SOME/IP StopSubscribeEventgroup messages** d Stopping the subscription of an Event ([ServiceInterface](#page-255-0).[event](#page-255-1)) of an Eventgroup ([SomeipEventGroup](#page-259-0)) by invoking the Unsubscribe method (see [\[SWS\\_CM\\_00151\]](#page-209-2)) of the specific Event class of the ServiceProxy class shall *not* cause the sending of a SOME/IP StopSubscribeEventgroup message if there are still

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[tionConnector](#page-237-0) of a [Machine](#page-245-0).

[tionConnector](#page-237-0) of a [Machine](#page-245-0).

• TTL shall be set to the 0x000000 value.

46 of 302

Stopping the subscription of the *last* Event of an Eventgroup by invoking the Unsubscribe method (see [\[SWS\\_CM\\_00151\]](#page-209-2)) of the specific Event class of the ServiceProxy class shall cause the sending of a SOME/IP StopSubscribeEventgroup

<span id="page-46-1"></span>**[SWS\_CM\_00207] Content of SOME/IP StopSubscribeEventgroup message** d The

• ServiceId shall be set to the same value as in the SubscribeEventgroup message.

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

• IPv4 Endpoint Option shall be set to the same value as in the SubscribeEvent-

• IPv6 Endpoint Option shall be set to the same value as in the SubscribeEvent-

<span id="page-46-2"></span>**[SWS\_CM\_10387] Data accumulation for UDP data transmission** d To allow for the transmission of multiple SOME/IP event, method request and method response messages within a single UDP datagram, data accumulation for UDP data transmission

<span id="page-46-3"></span>**[SWS\_CM\_10388] Enabling of data accumulation for UDP data transmission** d Data accumulation for UDP data transmission over the [udpPort](#page-264-2) and [unicast-](#page-238-0)[NetworkEndpoint](#page-238-0) defined on the [EthernetCommunicationConnector](#page-237-0) that is referenced by a [SomeipServiceInstanceToMachineMapping](#page-263-1) shall be enabled if the attribute [SomeipServiceInstanceToMachineMapping](#page-263-1).[udpCollection-](#page-264-5)[BufferSizeThreshold](#page-264-5) is set to a value. In this case all event and method messages that are configured for data accumulation shall be aggregated in a buffer until a transmission trigger (see [\[SWS\\_CM\\_10389\]](#page-46-4) and [\[SWS\\_CM\\_10390\]](#page-47-0)) arrives and the

<span id="page-46-4"></span>**[SWS\_CM\_10389] Configuration of a data accumulation on a [ProvidedServi](#page-248-2)[ceInstance](#page-248-2) for transmission over UDP** d For a [ProvidedServiceInstance](#page-248-2) all

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

entries in the SOME/IP StopSubscribeEventgroup message shall be as follows:

message. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00104,](#page-13-4) [RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

• The entry type shall be set to StopSubscribeEventgroup (0x06).

sage.

sage.

message.

group message.

group message.

• TTL shall be set to the 0x000000 value.

<span id="page-46-0"></span>**7.4.1.2 Accumulation of SOME/IP messages**

shall be supported. c*[\(RS\\_CM\\_00204\)](#page-17-0)*

data transmission starts. c*[\(RS\\_CM\\_00204\)](#page-17-0)*

47 of 302

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00104,](#page-13-4) [RS\\_SOMEIPSD\\_00006\)](#page-24-2)*

[method](#page-261-4) responses and [event](#page-259-2)s for which the [udpCollectionTrigger](#page-257-1) is set to [never](#page-272-1) shall be aggregated in a buffer until a trigger arrives that starts the data trans-

• a SOME/IP message needs to be transmitted for which the [udpCollection-](#page-257-1)

• the [udpCollectionBufferTimeout](#page-257-2) is reached for one of the SOME/IP mes-

• the buffer size defined by the attribute [udpCollectionBufferSizeThresh-](#page-264-5)

• adding the [method](#page-261-4) response or [event](#page-259-2) to the buffer would lead to a message larger than the maximum possible size (e.g. MTU size). In this case the actual buffer shall be triggered before handling the new event or method response.

<span id="page-47-0"></span>**[SWS\_CM\_10390] Configuration of a data accumulation on a [Required-](#page-251-1)[SomeipServiceInstance](#page-251-1) for transmission over UDP** d For a [Required-](#page-251-1)[SomeipServiceInstance](#page-251-1) all [method](#page-261-4) requests for which the [udpCollection-](#page-257-1)[Trigger](#page-257-1) is set to [never](#page-272-1) shall be aggregated in a buffer until a trigger arrives that

• a SOME/IP message needs to be transmitted for which the [udpCollection-](#page-257-1)

• the [udpCollectionBufferTimeout](#page-257-2) is reached for one of the SOME/IP mes-

• the buffer size defined by the attribute [udpCollectionBufferSizeThresh-](#page-264-5)

• adding the [method](#page-261-4) request or [event](#page-259-2) to the buffer would lead to a message larger than the maximum possible size (e.g. MTU size). In this case the actual buffer shall be triggered before handling the new event or method response.

In the following sections the term "sending of a SOME/IP message shall be requested" will be used to describe that fact that the sending of the message is requested but may be deferred due to data accumulation for UDP data transmission according to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10388\]](#page-46-3), [\[SWS\\_CM\\_10389\]](#page-46-4), and [\[SWS\\_CM\\_10390\]](#page-47-0).

mission.

The following trigger options shall be supported:

sage already aggregated in the buffer.

The following trigger options shall be supported:

sage already aggregated in the buffer.

[Trigger](#page-257-1) is set to [always](#page-272-2).

[Trigger](#page-257-1) is set to [always](#page-272-2).

[old](#page-264-5) is reached.

starts the data transmission.

[old](#page-264-5) is reached.

c*[\(RS\\_CM\\_00204\)](#page-17-0)*

48 of 302

c*[\(RS\\_CM\\_00204\)](#page-17-0)*

<span id="page-48-1"></span>**[SWS\_CM\_10287] Conditions for sending of a SOME/IP event message** d The sending of a SOME/IP event message shall be requested by invoking the Send method of the respective Event class (see [\[SWS\\_CM\\_00162\]](#page-201-3) and [\[SWS\\_CM\\_90437\]](#page-202-1)) if there is at least one active subscriber and the offer of the service containing the event has not been stopped (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-41-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-198-5)) of the ServiceSkeleton class has been called). An active subscriber is an adaptive application that has invoked the Subscribe method of the respective Event class (see [\[SWS\\_CM\\_00141\]](#page-209-1)) and has not canceled the subscription by invoking the Unsubscribe method of the respective Event class (see [\[SWS\\_CM\\_00151\]](#page-209-2)) and where the subscription has not yet expired since the TTL contained in the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-43-0)) has been exceeded. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

**[SWS\_CM\_10288] Transport protocol for sending of a SOME/IP event message** d The SOME/IP event message shall be transmitted using UDP if the threshold defined by the [multicastThreshold](#page-261-1) attribute of the [SomeipProvidedEventGroup](#page-261-0) that is aggregated by the [ProvidedSomeipServiceInstance](#page-248-1) in the role [event-](#page-261-5)[Group](#page-261-5) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-264-0).[eventDeployment](#page-256-1).[trans](#page-258-2)[portProtocol](#page-258-2) in the Manifest if this threshold has not been reached (see [PRS\_SOMEIPSD\_00802]). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00004,](#page-25-3)*

**[SWS\_CM\_10289] Source of a SOME/IP event message** d The SOME/IP event message shall use the unicast IP address and port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP OfferService message ([\[SWS\\_CM\\_00203\]](#page-41-0)) as source address and source port for the transmission. c

**[SWS\_CM\_10290] Destination of a SOME/IP event message** d The SOME/IP event message shall use the multicast IP address and the port taken from the IPv4/v6 Multicast Option (see [PRS\_SOMEIPSD\_00322]) of the SOME/IP SubscribeEventgroupAck message (see [\[SWS\\_CM\\_00206\]](#page-44-0)) as destination address and destination port for the transmission if the threshold defined by the [multi](#page-261-1)[castThreshold](#page-261-1) attribute of the [SomeipProvidedEventGroup](#page-261-0) that is aggregated by the [ProvidedSomeipServiceInstance](#page-248-1) in the role [eventGroup](#page-261-5) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall use the unicast IP address and the port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP SubscribeEventgroup message ([\[SWS\\_CM\\_00205\]](#page-43-0)) as destination address and destination port for the transmission if this threshold has not been reached (see [PRS\_SOMEIPSD\_00134]). In case multiple Endpoint Options have been contained in the SOME/IP SubscribeEventgroup message, the one matching the selected transport

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-48-4"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00042\)](#page-27-1)*

<span id="page-48-2"></span>*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00005,](#page-25-4) [RS\\_SOMEIP\\_00017\)](#page-26-0)*

<span id="page-48-0"></span>**7.4.1.3 Handling Events**

<span id="page-48-3"></span>*[RS\\_SOMEIP\\_00010\)](#page-26-1)*

49 of 302

protocol (see [\[SWS\\_CM\\_10289\]](#page-48-3)) shall be used. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

**[SWS\_CM\_10291] Content of the SOME/IP event message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the [ser-](#page-264-3)

• The Event ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload in units of bytes incremented by 8 (second part of the SOME/IP

• The Client ID (see [PRS\_SOMEIP\_00702]) is unused for event messages (ac-

• In case of inactive Session Handling the Session ID (see [PRS\_SOMEIP\_00703]) is unused for event messages and thus shall be set to 0x000 (see [PRS\_SOMEIP\_00932]) and [PRS\_SOMEIP\_00925]). In case of active Session Handling the Session ID is used for event messages and thus shall be incremented (with proper wrap around) upon every transmission of an event message (see [PRS\_SOMEIP\_00933], [PRS\_SOMEIP\_00934], [PRS\_SOMEIP\_00521],

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to NOTIFICATION

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for event messages and thus (according to [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the serialized [Variable-](#page-272-3)[DataPrototype](#page-272-3) composed by the [ServiceInterface](#page-255-0) in role [event](#page-255-1)) accord-

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00041,](#page-27-2) [RS\\_SOMEIP\\_00022,](#page-27-3) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00004\)](#page-25-3)* The serializa-

<span id="page-49-1"></span>**[SWS\_CM\_10292] Checks for a received SOME/IP event message** d Upon recep-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion of a SOME/IP event message the following checks shall be conducted:

cording to [PRS\_SOMEIP\_00702]) and thus shall be set to 0x0000.

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

the [serviceInterfaceVersion](#page-264-4).[majorVersion](#page-265-0).

<span id="page-49-0"></span>*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00042\)](#page-27-1)*

SOME/IP event message shall be as follows:

[eventDeployment](#page-256-1).[eventId](#page-258-3).

and [PRS\_SOMEIP\_00925]).

ing to the SOME/IP serialization rules.

tion rules are explained in section [7.4.1.6.](#page-67-0)

(0x02).

50 of 302

header that is covered by the Length)

[viceInterfaceId](#page-264-3).

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to NOTIFI-CATION (0x02) to determine that the received SOME/IP message is actually a

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-264-3)[faceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element in

• Verify that the Event ID (see [PRS\_SOMEIP\_00040]) matches the [eventId](#page-258-3) attribute of one of the [SomeipEventDeployment](#page-258-0)s of the [SomeipServiceIn-](#page-264-0)

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-264-0).[serviceInterfaceVersion](#page-264-4).[ma-](#page-265-0)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP event message shall be discarded and and the incident shall be logged (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00019,](#page-26-2) [RS\\_SOMEIP\\_00022,](#page-27-3) [RS\\_SOMEIP\\_00003,](#page-25-5)*

**[SWS\_CM\_10293] Identifying the right event** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element as well as the Event ID (see [PRS\_SOMEIP\_00040]) and the [eventId](#page-258-3) attribute of the [SomeipEventDeploy](#page-258-0)[ment](#page-258-0)s of the [SomeipServiceInterfaceDeployment](#page-264-0), the right event shall be identified. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00004,](#page-25-3)*

**[SWS\_CM\_10379] Silently discarding SOME/IP event messages for unsubscribed events** d If the event identified according to [\[SWS\\_CM\\_10293\]](#page-50-0) does not have an active subscription because the Subscribe method (see [\[SWS\\_CM\\_00141\]](#page-209-1)) of the specific Event class of the ServiceProxy class has not been called, or the Unsubscribe method (see [\[SWS\\_CM\\_00151\]](#page-209-2)) of the specific Event class of the ServiceProxy class has been called, or the TTL of the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-43-0)) has expired, the received SOME/IP event message shall be silently discarded (i.e., [\[SWS\\_CM\\_10294\]](#page-50-1), [\[SWS\\_CM\\_10295\]](#page-51-1), and [\[SWS\\_CM\\_10296\]](#page-51-2) shall *not* be performed). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00203,](#page-16-0)*

<span id="page-50-1"></span>**[SWS\_CM\_10294] Deserializing the payload** d Based on the event determined according to [\[SWS\\_CM\\_10293\]](#page-50-0) the Payload of the SOME/IP event message (i.e.,

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Verify that the Client ID (see [PRS\_SOMEIP\_00702]) is set to 0x0000.

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

the Manifest to determine the right [ServiceInterface](#page-255-0).

<span id="page-50-0"></span>*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00008,](#page-26-3) [RS\\_SOMEIP\\_00014\)](#page-26-4)*

SOME/IP event messages.

[terfaceDeployment](#page-264-0).

[jorVersion](#page-265-0).

<span id="page-50-2"></span>*[RS\\_SOMEIP\\_00022\)](#page-27-3)*

*[RS\\_SOMEIP\\_00004\)](#page-25-3)*

51 of 302

the serialized [VariableDataPrototype](#page-272-3) composed by the [ServiceInterface](#page-255-0) in role [event](#page-255-1)) shall be deserialized according to the SOME/IP serialization rules. c *[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00028\)](#page-27-4)* The se-

<span id="page-51-1"></span>**[SWS\_CM\_10295] Store the received event data** d The deserialized payload containing the event data shall be stored for retrieval via the Update (see [\[SWS\\_CM\\_00172\]](#page-210-4)), GetCachedSamples (see [\[SWS\\_CM\\_00173\]](#page-211-0)), and Cleanup methods (see [\[SWS\\_CM\\_00174\]](#page-211-1)) of the respective Event class for the event determined according to [\[SWS\\_CM\\_10293\]](#page-50-0). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10296] Invoke receive handler** d In case a receive handler was registered using the SetReceiveHandler method (see [\[SWS\\_CM\\_00181\]](#page-212-2)) of the respective Event class for the event determined according to [\[SWS\\_CM\\_10293\]](#page-50-0) this registered receive handler shall be invoked. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00203,](#page-16-0)*

<span id="page-51-3"></span>**[SWS\_CM\_10297] Conditions for sending of a SOME/IP request message** d The sending of a SOME/IP request message shall be requested by invoking the function call operator (operator()) of the respective Method class (see [\[SWS\\_CM\\_00196\]](#page-212-4)) if the providing service instance has not stopped offering the service (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-41-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-198-5)) of the ServiceSkeleton class has been called). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0)*

**[SWS\_CM\_10298] Transport protocol for sending of a SOME/IP request message** d The SOME/IP request message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-264-0).[methodDe](#page-256-2)[ployment](#page-256-2).[transportProtocol](#page-260-0) in the Manifest. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00010\)](#page-26-1)*

<span id="page-51-5"></span>**[SWS\_CM\_10299] Source of a SOME/IP request message** d The SOME/IP request message shall use the unicast IP address defined in the Manifest by the [Ipv4Configuration](#page-243-0)/[Ipv6Configuration](#page-244-0) attribute of the [NetworkEndpoint](#page-246-0) that is referenced (in role [unicastNetworkEndpoint](#page-238-0)) by the [EthernetCom](#page-237-0)[municationConnector](#page-237-0) of a [Machine](#page-245-0) which in turn is mapped to the [Re](#page-251-1)[quiredSomeipServiceInstance](#page-251-1) by means of a [SomeipServiceInstance-](#page-263-1)[ToMachineMapping](#page-263-1) as source address for the transmission. The [udpPort](#page-264-2) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-51-4)) is UDP. The [tcpPort](#page-263-2) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-51-4)) is TCP. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-51-6"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00010\)](#page-26-1)*

<span id="page-51-4"></span>*[RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007\)](#page-25-7)*

rialization rules are explained in section [7.4.1.6.](#page-67-0)

<span id="page-51-2"></span>*[RS\\_SOMEIP\\_00004\)](#page-25-3)*

*[RS\\_SOMEIP\\_00004\)](#page-25-3)*

52 of 302

<span id="page-51-0"></span>**7.4.1.4 Handling Method Calls**

**[SWS\_CM\_10300] Destination of a SOME/IP request message** d The SOME/IP request message shall use the unicast IP address and port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP OfferService message ([\[SWS\\_CM\\_00203\]](#page-41-0)) as destination address and destination port for the transmission. In case multiple Endpoint Options have been contained in the SOME/IP OfferService message, the one matching the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-51-4)) shall be used. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10301] Content of the SOME/IP request message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the [ser-](#page-264-3)

• The Method ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload in units of bytes incremented by 8 (second part of the SOME/IP

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be set to a value that uniquely identifies the client within a [Machine](#page-245-0). - This may be achived by dynamically

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be set to 0x0001 for the first call of a particular method by a given client and shall be incremented by 1 after each call performed by this client for the respective method (see [PRS\_SOMEIP\_00533]). Once the Session ID reaches 0xFFFF, it shall wrap

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to RE-QUEST\_NO\_RETURN (0x01) in case the [ClientServerOperation](#page-224-0) referenced by [methodDeployment](#page-256-2).[method](#page-257-3) contains a [fireAndForget](#page-224-1) attribute which is

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for request messages and thus (according to [PRS\_SOMEIP\_00920]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the [ArgumentDataPro](#page-220-0)[totype](#page-220-0)s of the [ClientServerOperation](#page-224-0) which are not referenced by any of the [ClientServerOperation](#page-224-0)'s possible [ApplicationError](#page-219-0)s in role er-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

set to true. The Message Type shall be set to REQUEST (0x00) otherwise.

generating unique client IDs upon construction of the ServiceProxy.

around and start with 0x0001 again (see [PRS\_SOMEIP\_00521]).

the [serviceInterfaceVersion](#page-264-4).[majorVersion](#page-265-0).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

<span id="page-52-0"></span>*[RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007\)](#page-25-7)*

[viceInterfaceId](#page-264-3).

53 of 302

SOME/IP request message shall be as follows:

[methodDeployment](#page-256-2).[methodId](#page-260-1).

header that is covered by the Length)

rorContext with [direction](#page-220-1) set to [in](#page-221-0) and [inout](#page-221-1) serialized according to their

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00012,](#page-26-5) [RS\\_SOMEIP\\_00021,](#page-27-5) [RS\\_SOMEIP\\_00025,](#page-27-6) [RS\\_SOMEIP\\_00041\)](#page-27-2)* The SOME/IP serialization rules are explained in section [7.4.1.6.](#page-67-0)

<span id="page-53-0"></span>**[SWS\_CM\_10302] Checks for a received SOME/IP request message** d Upon recep-

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to either RE-QUEST\_NO\_RETURN (0x01) or REQUEST (0x00) to determine that the received

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-264-3)[faceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element in

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [metho](#page-260-1)[dId](#page-260-1) attribute of one of the [SomeipMethodDeployment](#page-260-2)s of the [SomeipSer-](#page-264-0)

• Verify that the Message Type (see [PRS\_SOMEIP\_00055]) is set to RE-QUEST\_NO\_RETURN (0x01) in case the the [ClientServerOperation](#page-224-0) referenced by [methodDeployment](#page-256-2).[method](#page-257-3) of the [SomeipMethodDeployment](#page-260-2) with matching [methodId](#page-260-1) attribute contains a [fireAndForget](#page-224-1) attribute which is set to true. Verify that the Message Type is set to REQUEST (0x00) otherwise.

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-264-0).[serviceInterfaceVersion](#page-264-4).[ma-](#page-265-0)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP request message shall be discarded and the incident shall be logged (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00019,](#page-26-2) [RS\\_SOMEIP\\_00021,](#page-27-5) [RS\\_SOMEIP\\_00008,](#page-26-3)*

**[SWS\_CM\_10303] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-260-1) attribute of the [SomeipMethodDeploy](#page-260-2)[ment](#page-260-2)s of the [SomeipServiceInterfaceDeployment](#page-264-0), the right method shall

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion of a SOME/IP request message the following checks shall be conducted:

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

SOME/IP message is actually a SOME/IP request message.

the Manifest to determine the right [ServiceInterface](#page-255-0).

[viceInterfaceDeployment](#page-264-0).

[jorVersion](#page-265-0).

<span id="page-53-1"></span>*[RS\\_SOMEIP\\_00014\)](#page-26-4)*

54 of 302

order) according to the SOME/IP serialization rules.

be identified. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10304] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10303\]](#page-53-1) the Payload of the SOME/IP request message shall be deserialized according to the SOME/IP serialization rules. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00028\)](#page-27-4)* The SOME/IP serialization rules are ex-

**[SWS\_CM\_10305] Store the received method data** d In case a MethodCall-ProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be stored for later processing (see [\[SWS\\_CM\\_10307\]](#page-54-3)). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10306] Invoke the method - event driven** d In case a MethodCall-ProcessingMode of either kEvent or kEventSingleThread has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke the service method (see [\[SWS\\_CM\\_00191\]](#page-202-3)) identified according to [\[SWS\\_CM\\_10303\]](#page-53-1) of the ServiceSkeleton class as a consequence to the reception of the SOME/IP request message. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

<span id="page-54-3"></span>**[SWS\_CM\_10307] Invoke the method - polling** d In case a MethodCall-ProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke the service method (see [\[SWS\\_CM\\_00191\]](#page-202-3)) identified according to [\[SWS\\_CM\\_10303\]](#page-53-1) of the ServiceSkeleton class upon a call to the ProcessNextMethodCall method (see [\[SWS\\_CM\\_00199\]](#page-204-1)) of the ServiceSkeleton class. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10308] Conditions for sending of a SOME/IP response message** d The sending of a SOME/IP response message shall be requested upon availability of a result of the ara::core::Future, which either contains a valid value or an ara::core::ErrorCode matching one of the possible [ApApplicationError](#page-217-2)s referenced by the [ClientServerOperation](#page-224-0) in the role possibleError of the service method (see [\[SWS\\_CM\\_10306\]](#page-54-2) and [\[SWS\\_CM\\_10307\]](#page-54-3)) in case the Message Type of the corresponding SOME/IP request message was set to REQUEST (0x00). c

**[SWS\_CM\_10309] Transport protocol for sending of a SOME/IP response message** d The SOME/IP response message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-264-0).[methodDe](#page-256-2)[ployment](#page-256-2).[transportProtocol](#page-260-0) in the Manifest. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-54-4"></span>*[RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007\)](#page-25-7)*

<span id="page-54-5"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007\)](#page-25-7)*

<span id="page-54-6"></span>*[RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00010\)](#page-26-1)*

55 of 302

<span id="page-54-0"></span>*[RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00021\)](#page-27-5)*

<span id="page-54-1"></span>plained in section [7.4.1.6.](#page-67-0)

<span id="page-54-2"></span>*[RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007\)](#page-25-7)*

*[RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007\)](#page-25-7)*

**[SWS\_CM\_10310] Source of a SOME/IP response message** d The SOME/IP response message shall use the unicast IP address defined in the Manifest by the [Ipv4Configuration](#page-243-0)/[Ipv6Configuration](#page-244-0) attribute of the [NetworkEndpoint](#page-246-0) that is referenced (in role [unicastNetworkEndpoint](#page-238-0)) by the [EthernetCommu](#page-237-0)[nicationConnector](#page-237-0) of a [Machine](#page-245-0) which in turn is mapped to the [Provid](#page-248-1)[edSomeipServiceInstance](#page-248-1) by means of a [SomeipServiceInstanceToMa](#page-263-1)[chineMapping](#page-263-1) as source address for the transmission. The [udpPort](#page-264-2) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10309\]](#page-54-5)) is UDP. The [tcpPort](#page-263-2) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10309\]](#page-54-5)) is TCP. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7)*

**[SWS\_CM\_10311] Destination of a SOME/IP response message** d The SOME/IP response message shall use the unicast source IP address and the source port of the corresponding received SOME/IP request message (see [\[SWS\\_CM\\_10299\]](#page-51-5)) as destination address and destination port for the transmission. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10312] Content of the SOME/IP response message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the [ser-](#page-264-3)

• The Method ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload in units of bytes incremented by 8 (second part of the SOME/IP

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be copied from the correspond-

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be copied from the corre-

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to ERROR (0x81) in case the [ClientServerOperation](#page-224-0) returned one of the possible [ApAppli-](#page-217-2)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-55-0"></span>*[RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007\)](#page-25-7)*

SOME/IP response message shall be as follows:

[methodDeployment](#page-256-2).[methodId](#page-260-1).

header that is covered by the Length)

ing SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-52-0)).

the [serviceInterfaceVersion](#page-264-4).[majorVersion](#page-265-0).

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-52-0)).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

[viceInterfaceId](#page-264-3).

56 of 302

<span id="page-55-1"></span>*[RS\\_SOMEIP\\_00010\)](#page-26-1)*

[cationError](#page-217-2)s referenced by the [ClientServerOperation](#page-224-0) in role possi-

• The Return Code (see [PRS\_SOMEIP\_00040]) shall be set to E\_NOT\_OK (0x01) in case the [ClientServerOperation](#page-224-0) raised one of the possible [ApAppli](#page-217-2)[cationError](#page-217-2)s referenced by the [ClientServerOperation](#page-224-0) in role possi-

• The Payload shall contain the serialized payload according to the SOME/IP serialization rules. In case of NO raised [ApApplicationError](#page-217-2), the [Ar](#page-220-0)[gumentDataPrototype](#page-220-0)s of the [ClientServerOperation](#page-224-0) with [direction](#page-220-1) set to [inout](#page-221-1) and [out](#page-221-2) shall be serialized according to their order. – otherwise in case of a raised [ApApplicationError](#page-217-2), which is represented as an ara::core::ErrorCode contained in the ara::core::Result, the payload shall contain the serialized application error according to [\[SWS\\_CM\\_10428\]](#page-56-2).

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00012,](#page-26-5) [RS\\_SOMEIP\\_00021,](#page-27-5) [RS\\_SOMEIP\\_00025,](#page-27-6) [RS\\_SOMEIP\\_00041,](#page-27-2) [RS\\_SOMEIP\\_00008\)](#page-26-3)* The SOME/IP serialization rules are explained in section [7.4.1.6.](#page-67-0)

<span id="page-56-2"></span>**[SWS\_CM\_10428] payload representing application error** d A raised application error shall be represented by a SOME/IP union: The type field of the union shall be set to 0x01. The element of the union with type field set to 0x01 shall be a SOME/IP struct

• an uint64 representing the [ApApplicationErrorDomain](#page-217-3).[value](#page-217-4), to which the raised [ApApplicationError](#page-217-2) belongs ([ApApplicationError](#page-217-2).[errorDo-](#page-217-5)

• an int32 representing the [ApApplicationError](#page-217-2).[errorCode](#page-217-6), which is repre-

• an int32 representing additional (vendor specific) support data, which is represented on binding level as ara::core::ErrorCode::SupportData().

• a variable lenght string representing a user message, which is represented on

<span id="page-56-0"></span>**[SWS\_CM\_10313] Checks for a received SOME/IP response message** d Upon reception of a SOME/IP response message the following checks shall be conducted:

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

<span id="page-56-1"></span><sup>1</sup>Note that this is in fact an incompatibility with the AUTOSAR classic platform (i.e., in cases where an AUTOSAR adaptive platform server operates with an AUTOSAR classic platform client) which defines that a Message Type of RESPONSE (0x80) shall be used in case an [ApplicationError](#page-219-0)s is raised. – Please consult the release notes of the AUTOSAR classic platform regarding details about this incom-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

sented on binding level as ara::core::ErrorCode::Value().

binding level as ara::core::ErrorCode::UserMessage().

with the following elements in depicted order:

patibility issue and how to create a project specific work-around.

[main](#page-217-5)).

c*()*

57 of 302

bleError. The Return Code shall be set to E\_OK (0x00) otherwise.

. The Message Type shall be set to RESPONSE (0x80) otherwise.

bleError[1](#page-56-1)

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

the Manifest to determine the right [ServiceInterface](#page-255-0).

[viceInterfaceDeployment](#page-264-0).

[jorVersion](#page-265-0).

<span id="page-57-2"></span>*[RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

58 of 302

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to either RE-SPONSE (0x80) or ERROR (0x81) to determine that the received SOME/IP message is actually a SOME/IP response message or error response message.

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-264-3)[faceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element in

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [metho](#page-260-1)[dId](#page-260-1) attribute of one of the [SomeipMethodDeployment](#page-260-2)s of the [SomeipSer-](#page-264-0)

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-264-0).[serviceInterfaceVersion](#page-264-4).[ma-](#page-265-0)

• Verify that the Client ID (see [PRS\_SOMEIP\_00702]) matches the client from the

• The Session ID (see [PRS\_SOMEIP\_00703]) matches the client from the corre-

If any of the above checks fails the received SOME/IP response message shall be discarded and the incident shall be logged (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00012,](#page-26-5) [RS\\_SOMEIP\\_00019,](#page-26-2) [RS\\_SOMEIP\\_00021,](#page-27-5) [RS\\_SOMEIP\\_00025,](#page-27-6)*

**[SWS\_CM\_10314] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-260-1) attribute of the [SomeipMethodDeploy](#page-260-2)[ment](#page-260-2)s of the [SomeipServiceInterfaceDeployment](#page-264-0), the right method shall be identified. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10315] Discarding orphaned responses** d In case the method call has been canceled according to [\[SWS\\_CM\\_00194\]](#page-213-1) in the mean time, the received response/error messages of the canceled methods shall be ignored. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10357] Distinguishing errors from normal responses** d The Message Type (see [PRS\_SOMEIP\_00055]) and the Return Code (see [PRS\_SOMEIP\_00040]) of the SOME/IP message shall be used to determine whether the received SOME/IP message is a normal response (Message Type set to RESPONSE (0x80) **and** Return Code set to 0x0) or an error response (Message Type set to ERROR (0x81) **or** Re-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

corresponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-52-0)).

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-52-0)).

<span id="page-57-0"></span>*[RS\\_SOMEIP\\_00041,](#page-27-2) [RS\\_SOMEIP\\_00008,](#page-26-3) [RS\\_SOMEIP\\_00014\)](#page-26-4)*

<span id="page-57-1"></span>*[RS\\_SOMEIP\\_00006,](#page-25-6) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00021\)](#page-27-5)*

turn Code set to a value different from 0x0)[2](#page-58-4) w.r.t. the further processing according to [\[SWS\\_CM\\_10316\]](#page-58-0), [\[SWS\\_CM\\_10358\]](#page-58-1), [\[SWS\\_CM\\_10429\]](#page-58-2), [\[SWS\\_CM\\_10430\]](#page-58-3) and

<span id="page-58-0"></span>**[SWS\_CM\_10316] Deserializing the payload - normal response messages** d Based on the method determined according to [\[SWS\\_CM\\_10314\]](#page-57-0) the Payload of the response message shall be deserialized according to the SOME/IP serialization rules. – Therefore the [ArgumentDataPrototype](#page-220-0)s with [direction](#page-220-1) set to [inout](#page-221-1) and [out](#page-221-2) shall be deserialized according to their order. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00028\)](#page-27-4)* The SOME/IP serializa-

**[SWS\_CM\_10358] Identifying the right application error in a message with Message Type set to RESPONSE (0x80)** d If the Return Code see [PRS\_SOMEIP\_00040]) contains a value larger than 0x1F the corresponding value of the [ApApplication-](#page-217-2)[Error](#page-217-2).[errorCode](#page-217-6) attribute shall be determined by subtracting 0x1F from the Return Code value. Using this computed [ApApplicationError](#page-217-2).[errorCode](#page-217-6) attribute value and the [ApApplicationError](#page-217-2).[errorCode](#page-217-6) attribute of all [ApApplication-](#page-217-2)[Error](#page-217-2)s referenced in role [possibleApError](#page-224-2) by the [ClientServerOperation](#page-224-0) corresponding to the method determined according to [\[SWS\\_CM\\_10314\]](#page-57-0), the right

If this computed [ApApplicationError](#page-217-2).[errorCode](#page-217-6) attribute value does not match any of the [ApApplicationError](#page-217-2).[errorCode](#page-217-6) attributes of all [ApApplication-](#page-217-2)[Error](#page-217-2)s referenced in role possibleError by the [ClientServerOperation](#page-224-0), the error response message shall be discarded and the incident shall be logged (if logging

If this computed [ApApplicationError](#page-217-2).[errorCode](#page-219-1) attribute value does match more than one of the [ApApplicationError](#page-217-2).[errorCode](#page-219-1) attributes of all [ApApplica](#page-217-2)[tionError](#page-217-2)s referenced in role possibleError by the [ClientServerOpera](#page-224-0)[tion](#page-224-0), the error response message shall be discarded and the incident shall be logged (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0)*

Note: This is for backward compatibility to old servers using RESPONSE (0x80) even in

**[SWS\_CM\_10429] Identifying the right application error in a message with Message Type set to ERROR (0x81)** d If the Return Code see [PRS\_SOMEIP\_00040]) contains a value equal to 0x01 (E\_NOT\_OK) then the corresponding [ApApplica](#page-217-2)[tionError](#page-217-2) shall be identfied by deserializing the Payload of the message according to the error payload format described in [\[SWS\\_CM\\_10428\]](#page-56-2). c*[\(RS\\_CM\\_00204,](#page-17-0)*

<span id="page-58-4"></span><span id="page-58-3"></span><sup>2</sup>The additional case of SOME/IP response messages with a Return Code (see [PRS\_SOMEIP\_00040]) set to a value different from 0x0 is in place for the sake of compatibility with the AUTOSAR classic platform (i.e., AUTOSAR adaptive platform client and AUTOSAR classic platform server) which defines that a Message Type of RESPONSE (0x80) shall be used even in case

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10317\]](#page-59-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_SOMEIP\\_00008\)](#page-26-3)*

<span id="page-58-1"></span>tion rules are explained in section [7.4.1.6.](#page-67-0)

application error shall be identified.

*[RS\\_SOMEIP\\_00008\)](#page-26-3)*

*[RS\\_SOMEIP\\_00008\)](#page-26-3)*

59 of 302

[ApplicationError](#page-219-0)s are raised.

<span id="page-58-2"></span>case of application errors.

is enabled for the ara::com implementation).

**[SWS\_CM\_10430] Handling invalid messages with Message Type set to RE-SPONSE (0x81)** d If the Return Code see [PRS\_SOMEIP\_00040]) contains a value NOT equal to 0x01 or the value is equal to 0x01, but either the contained payload does NOT comply with [\[SWS\\_CM\\_10428\]](#page-56-2) or the application error identified by the deserialized [ApApplicationErrorDomain](#page-217-3).[value](#page-217-4) and [ApApplicationError](#page-217-2).[error-](#page-217-6)[Code](#page-217-6) is not referenced in role possibleError by the related [ClientServerOp](#page-224-0)[eration](#page-224-0), the error response message shall be discarded and the incident shall be logged (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10317] Making the Future ready** d In order to make the Future returned by the function call operator (operator()) of the respective Method class (see [\[SWS\\_CM\\_00196\]](#page-212-4)) ready, depending on the type or received message (see [\[SWS\\_CM\\_10357\]](#page-57-2)) either the set\_value operation (see [SWS\_CORE\_00345] and [SWS\_CORE\_00346]) or the SetError (see [SWS\_CORE\_00347]) operation of the Promise corresponding to this Future shall be invoked. This will unblock any blocking get, wait, wait\_for, and wait\_until calls that have been performed on this Future. – The set\_Value operation shall be invoked in case of a received normal response message using the deserialized payload according to [\[SWS\\_CM\\_10316\]](#page-58-0) as an argument. The set\_Error operation shall be invoked in case of a received error response message using the determined application error according to [\[SWS\\_CM\\_10358\]](#page-58-1) and [\[SWS\\_CM\\_10429\]](#page-58-2) of type ara::core::ErrorCode as an argument. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00215,](#page-22-0)*

**[SWS\_CM\_10318] Invoke the notification function** d If a notification function has been registered with the Future's then method (see [\[SWS\\_CM\\_00197\]](#page-214-1)), this notification function shall be invoked. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

<span id="page-59-1"></span>**[SWS\_CM\_10319] Conditions for sending of a SOME/IP event message** d The sending of a SOME/IP event message shall be requested by invoking the Update method of the respective Field class (see [\[SWS\\_CM\\_00119\]](#page-205-5)) or if the Future returned by the SetHandler registered with Register-SetHandler (see [\[SWS\\_CM\\_00116\]](#page-205-3)) becomes ready if there is at least one active subscriber and the offer of the service containing the event has not been stopped (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-41-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-198-5)) of the ServiceSkeleton class has been called). An active subscriber is an adaptive application that has invoked the Subscribe method of the respective Field class (see [\[SWS\\_CM\\_00120\]](#page-142-4)) and has not canceled the subscription by invoking the Unsubscribe method of the respective Field class (see [\[SWS\\_CM\\_00120\]](#page-142-4)) and where the subscription has not yet expired since the TTL contained in the SOME/IP SubscribeEvent-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-59-2"></span>*[RS\\_SOMEIP\\_00008\)](#page-26-3)*

<span id="page-59-3"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00008\)](#page-26-3)*

*[RS\\_CM\\_00215,](#page-22-0) [RS\\_SOMEIP\\_00007\)](#page-25-7)*

<span id="page-59-0"></span>**7.4.1.5 Handling Fields**

60 of 302

group message (see [\[SWS\\_CM\\_00205\]](#page-43-0)) has been exceeded. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00005,](#page-25-4)*

**[SWS\_CM\_10320] Transport protocol for sending of a SOME/IP event message** d The SOME/IP event message shall be transmitted using UDP if the threshold defined by the [multicastThreshold](#page-261-1) attribute of the [SomeipProvidedEvent-](#page-261-0)[Group](#page-261-0) that is aggregated by the [ProvidedSomeipServiceInstance](#page-248-1) in the role [eventGroup](#page-261-5) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-264-0).[fieldDeploy](#page-256-3)[ment](#page-256-3).[notifier](#page-259-3).[transportProtocol](#page-258-2) in the Manifest if this threshold has not been reached (see [PRS\_SOMEIPSD\_00802]). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

<span id="page-60-2"></span>**[SWS\_CM\_10321] Source of a SOME/IP event message** d The source address and the source port of the SOME/IP event message shall set according to [\[SWS\\_CM\\_10289\]](#page-48-3). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00004,](#page-25-3)*

**[SWS\_CM\_10322] Destination of a SOME/IP event message** d The destination address and the destination port of the SOME/IP event message shall be set according to [\[SWS\\_CM\\_10290\]](#page-48-4). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00004,](#page-25-3)*

**[SWS\_CM\_10323] Content of the SOME/IP event message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the [ser-](#page-264-3)

• The Event ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload in units of bytes incremented by 8 (second part of the SOME/IP

• The Client ID (see [PRS\_SOMEIP\_00702]) is unused for event messages (ac-

• In case of inactive Session Handling the Session ID (see [PRS\_SOMEIP\_00703]) is unused for event messages and thus shall be set to 0x000 (see [PRS\_SOMEIP\_00932]) and [PRS\_SOMEIP\_00925]). In case of active Session Handling the Session ID is used for event messages and thus shall be incremented (with proper wrap around) upon every transmission of an event message (see [PRS\_SOMEIP\_00933], [PRS\_SOMEIP\_00934], [PRS\_SOMEIP\_00521],

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

cording to [PRS\_SOMEIP\_00702]) and thus shall be set to 0x0000.

*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00010\)](#page-26-1)*

<span id="page-60-1"></span>*[RS\\_SOMEIP\\_00017,](#page-26-0) [RS\\_SOMEIP\\_00018\)](#page-26-7)*

<span id="page-60-3"></span>*[RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00042\)](#page-27-1)*

<span id="page-60-0"></span>*[RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00042\)](#page-27-1)*

SOME/IP event message shall be as follows:

[fieldDeployment](#page-256-3).[notifier](#page-259-3).[eventId](#page-258-3).

header that is covered by the Length)

and [PRS\_SOMEIP\_00925]).

61 of 302

[viceInterfaceId](#page-264-3).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

the [serviceInterfaceVersion](#page-264-4).[majorVersion](#page-265-0).

<span id="page-61-0"></span>*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00014\)](#page-26-4)*

<span id="page-61-3"></span>*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00022\)](#page-27-3)*

*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

62 of 302

(0x02).

serialization rules.

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to NOTIFICATION

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for event messages and thus (according to [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the serialized [Field](#page-238-1) composed by the [ServiceInterface](#page-255-0) in role [field](#page-255-2)) according to the SOME/IP

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00041,](#page-27-2) [RS\\_SOMEIP\\_00022,](#page-27-3) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009\)](#page-26-6)* The SOME/IP serialization rules are explained in section [7.4.1.6.](#page-67-0)

<span id="page-61-1"></span>**[SWS\_CM\_10324] Checks for a received SOME/IP event message** d Upon reception of a SOME/IP event message the checks defined in [\[SWS\\_CM\\_10292\]](#page-49-1) shall be conducted. If any of the above checks fails the received SOME/IP event message shall be discarded and and the incident shall be logged (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00019,](#page-26-2) [RS\\_SOMEIP\\_00022,](#page-27-3) [RS\\_SOMEIP\\_00003,](#page-25-5)*

**[SWS\_CM\_10325] Identifying the right event** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element as well as the Event ID (see [PRS\_SOMEIP\_00040]) and the [eventId](#page-258-3) attribute of the [SomeipFieldDe](#page-259-4)[ployment](#page-259-4).[notifier](#page-259-3)s of the [SomeipServiceInterfaceDeployment](#page-264-0), the right event shall be identified. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00201,](#page-14-1)*

**[SWS\_CM\_10380] Silently discarding SOME/IP event messages for unsubscribed events** d If the event identified according to [\[SWS\\_CM\\_10325\]](#page-61-0) does not have an active subscription because the Subscribe method (see [\[SWS\\_CM\\_00141\]](#page-209-1)) of the specific Field class of the ServiceProxy class has not been called, or the Unsubscribe method (see [\[SWS\\_CM\\_00151\]](#page-209-2)) of the specific Field class of the ServiceProxy class has been called, or the TTL of the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-43-0)) has expired, the received SOME/IP event message shall be silently discarded (i.e., [\[SWS\\_CM\\_10326\]](#page-61-2), [\[SWS\\_CM\\_10327\]](#page-62-1), and [\[SWS\\_CM\\_10328\]](#page-62-2) shall *not* be performed). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00203,](#page-16-0)*

<span id="page-61-2"></span>**[SWS\_CM\_10326] Deserializing the payload** d Based on the event determined according to [\[SWS\\_CM\\_10325\]](#page-61-0) the Payload of the SOME/IP event message (i.e., the serialized [Field](#page-238-1) composed by the [ServiceInterface](#page-255-0) in role [field](#page-255-2)) shall be deseri-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

alized according to the SOME/IP serialization rules. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00028\)](#page-27-4)* The SOME/IP seri-

**[SWS\_CM\_10327] Store the received event data** d The deserialized payload containing the event data shall be stored for retrieval via the Update, GetCachedSamples, and Cleanup methods (see [\[SWS\\_CM\\_00120\]](#page-142-4)) of the respective Field class for the event determined according to [\[SWS\\_CM\\_10325\]](#page-61-0). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10328] Invoke receive handler** d In case a ReceiveHandler was registered using the SetReceiveHandler method (see [\[SWS\\_CM\\_00120\]](#page-142-4)) of the respective Field class for the event determined according to [\[SWS\\_CM\\_10325\]](#page-61-0) this registered receive handler shall be invoked. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00203,](#page-16-0)*

<span id="page-62-6"></span>**[SWS\_CM\_10329] Conditions for sending of a SOME/IP request message** d The sending of a SOME/IP request message shall be requested by invoking the Set or Get method of the respective Field class (see [\[SWS\\_CM\\_00112\]](#page-214-2) and [\[SWS\\_CM\\_00113\]](#page-215-3)) if the providing service instance has not stopped offering the service (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-41-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-198-5)) of the ServiceSkeleton class has been called). c*[\(RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10330] Transport protocol for sending of a SOME/IP request message** d The SOME/IP request message for the Set method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeploy](#page-264-0)[ment](#page-264-0).[fieldDeployment](#page-256-3).[set](#page-259-5).[transportProtocol](#page-260-0) in the Manifest. The SOME/IP request message for the Get method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-264-0).[fieldDeploy](#page-256-3)[ment](#page-256-3).[get](#page-259-6).[transportProtocol](#page-260-0) respectively. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00010\)](#page-26-1)*

<span id="page-62-4"></span>**[SWS\_CM\_10331] Source of a SOME/IP request message** d The source address and the source port of the SOME/IP request message shall be set according to [\[SWS\\_CM\\_10299\]](#page-51-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10332] Destination of a SOME/IP request message** d The destination address and the destination port of the SOME/IP request message shall be set according to [\[SWS\\_CM\\_10300\]](#page-51-6). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10333] Content of the SOME/IP request message** d The entries in the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the [ser-](#page-264-3)

<span id="page-62-5"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00010\)](#page-26-1)*

<span id="page-62-0"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

[viceInterfaceId](#page-264-3).

63 of 302

SOME/IP request message shall be as follows:

<span id="page-62-3"></span>*[RS\\_CM\\_00217,](#page-22-1) [RS\\_CM\\_00218,](#page-23-4) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

<span id="page-62-1"></span>alization rules are explained in section [7.4.1.6.](#page-67-0)

<span id="page-62-2"></span>*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

• The Method ID (see [PRS\_SOMEIP\_00038]) for the Set method shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the [fieldDeployment](#page-256-3).[set](#page-259-5).[methodId](#page-260-1). The Method ID for the Get method shall be derived from the Manifest where the [SomeipServiceInter](#page-264-0)[faceDeployment](#page-264-0) element defines the [fieldDeployment](#page-256-3).[get](#page-259-6).[methodId](#page-260-1).

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload in units of bytes incremented by 8 (second part of the SOME/IP

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be set to a value that uniquely identifies the client within a [Machine](#page-245-0). – This may be achieved by dynamically

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be set to 0x0001 for the first call of the particular method by a given client and shall be incremented by 1 after each call performed by this client for the respective method (see [PRS\_SOMEIP\_00533]). Once the Session ID reaches 0xFFFF, it shall wrap

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to REQUEST (0x00).

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for request messages and thus (according to [PRS\_SOMEIP\_00920]) shall be set to E\_OK (0x00).

• The Payload for the request message for the Set method shall contain the serialized payload (i.e., the serialized [Field](#page-238-1) composed by the [ServiceInterface](#page-255-0) in role [field](#page-255-2)) according to the SOME/IP serialization rules. The Payload for the

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_CM\\_00217,](#page-22-1) [RS\\_CM\\_00218,](#page-23-4) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00012,](#page-26-5) [RS\\_SOMEIP\\_00021,](#page-27-5) [RS\\_SOMEIP\\_00025,](#page-27-6) [RS\\_SOMEIP\\_00041\)](#page-27-2)* The SOME/IP serialization rules are

**[SWS\_CM\_10334] Checks for a received SOME/IP request message** d Upon recep-

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to REQUEST (0x00) to determine that the received SOME/IP message is actually a SOME/IP

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion of a SOME/IP request message the following checks shall be conducted:

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

generating unique client IDs upon construction of the ServiceProxy.

around and start with 0x0001 again (see [PRS\_SOMEIP\_00521]).

the [serviceInterfaceVersion](#page-264-4).[majorVersion](#page-265-0).

request message for the Get method will be empty.

<span id="page-63-0"></span>explained in section [7.4.1.6.](#page-67-0)

request message.

64 of 302

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

header that is covered by the Length)

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-264-3)[faceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element in

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [metho](#page-260-1)[dId](#page-260-1) attribute of one of the [SomeipMethodDeployment](#page-260-2)s of the [SomeipSer-](#page-264-0)

• Verify that the Message Type (see [PRS\_SOMEIP\_00055]) is set to REQUEST

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-264-0).[serviceInterfaceVersion](#page-264-4).[ma-](#page-265-0)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP request message shall be discarded and the incident shall be logged (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00019,](#page-26-2) [RS\\_SOMEIP\\_00021,](#page-27-5) [RS\\_SOMEIP\\_00008,](#page-26-3)*

**[SWS\_CM\_10335] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-260-1) attribute of the [SomeipFieldDe](#page-259-4)[ployment](#page-259-4).[set](#page-259-5)s and [SomeipFieldDeployment](#page-259-4).[get](#page-259-6)s of the [SomeipServiceIn](#page-264-0)[terfaceDeployment](#page-264-0), the right method shall be identified. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00217,](#page-22-1) [RS\\_CM\\_00218,](#page-23-4)*

**[SWS\_CM\_10336] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10335\]](#page-64-0) the Payload of the SOME/IP request message shall be deserialized according to the SOME/IP serialization rules. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00028\)](#page-27-4)* The SOME/IP serialization rules are ex-

**[SWS\_CM\_10337] Store the received method data** d The received method data shall be stored according to [\[SWS\\_CM\\_10305\]](#page-54-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0)*

**[SWS\_CM\_10338] Invoke the registered set/get handlers - event driven** d In case a MethodCallProcessingMode of either kEvent or kEventSingleThread has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-204-3) and [\[SWS\\_CM\\_00116\]](#page-205-3)) of the Field

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-64-1"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00021\)](#page-27-5)*

<span id="page-64-3"></span>*[RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

the Manifest to determine the right [ServiceInterface](#page-255-0).

[viceInterfaceDeployment](#page-264-0).

(0x00).

[jorVersion](#page-265-0).

<span id="page-64-0"></span>*[RS\\_SOMEIP\\_00014\)](#page-26-4)*

<span id="page-64-2"></span>plained in section [7.4.1.6.](#page-67-0)

65 of 302

class as a consequence to the reception of the SOME/IP request message. c *[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00220,](#page-23-5) [RS\\_CM\\_00221,](#page-23-6)*

**[SWS\_CM\_10339] Invoke the registered set/get handlers - polling** d In case a MethodCallProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-204-3) and [\[SWS\\_CM\\_00116\]](#page-205-3)) of the Field class upon a call to the ProcessNextMethod-Call method (see [\[SWS\\_CM\\_00199\]](#page-204-1)) of the ServiceSkeleton class. c *[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00220,](#page-23-5) [RS\\_CM\\_00221,](#page-23-6)*

**[SWS\_CM\_10340] Conditions for sending of a SOME/IP response message** d The sending of a SOME/IP response message shall be requested upon the return of a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-204-3) and [\[SWS\\_CM\\_00116\]](#page-205-3)). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10341] Transport protocol for sending of a SOME/IP response message** d The SOME/IP response message for the Set method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeploy](#page-264-0)[ment](#page-264-0).[fieldDeployment](#page-256-3).[set](#page-259-5).[transportProtocol](#page-260-0) in the Manifest. The SOME/IP response message for the Get method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-264-0).[fieldDeploy](#page-256-3)[ment](#page-256-3).[get](#page-259-6).[transportProtocol](#page-260-0) respectively. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00010\)](#page-26-1)*

<span id="page-65-3"></span>**[SWS\_CM\_10342] Source of a SOME/IP response message** d The source address and the source port of the SOME/IP response message shall be set according to [\[SWS\\_CM\\_10310\]](#page-54-6). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10343] Destination of a SOME/IP response message** d The destination address and the destination port of the SOME/IP response message shall be set according to [\[SWS\\_CM\\_10311\]](#page-55-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_10344] Content of the SOME/IP response message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the [ser-](#page-264-3)

• The Method ID (see [PRS\_SOMEIP\_00038]) for the Set method shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines the [fieldDeployment](#page-256-3).[set](#page-259-5).[methodId](#page-260-1). The Method ID for the Get

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-65-4"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00010\)](#page-26-1)*

<span id="page-65-2"></span>*[RS\\_CM\\_00220,](#page-23-5) [RS\\_CM\\_00221,](#page-23-6) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

<span id="page-65-0"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

<span id="page-65-1"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

<span id="page-65-5"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

[viceInterfaceId](#page-264-3).

66 of 302

SOME/IP response message shall be as follows:

method shall be derived from the Manifest where the [SomeipServiceInter](#page-264-0)[faceDeployment](#page-264-0) element defines the [fieldDeployment](#page-256-3).[get](#page-259-6).[methodId](#page-260-1).

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload in units of bytes incremented by 8 (second part of the SOME/IP

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be copied from the correspond-

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be copied from the corre-

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-264-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to RESPONSE

• The Payload shall contain the serialized payload (i.e., the serialized [Field](#page-238-1) composed by the [ServiceInterface](#page-255-0) in role [field](#page-255-2)) which has either been provided by the value of the Future returned by the registered SetHandler resp. GetHandler or obtained internally) according to the SOME/IP serialization rules.

• The Return Code (see [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00217,](#page-22-1) [RS\\_CM\\_00218,](#page-23-4) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00012,](#page-26-5) [RS\\_SOMEIP\\_00021,](#page-27-5) [RS\\_SOMEIP\\_00025,](#page-27-6) [RS\\_SOMEIP\\_00041,](#page-27-2) [RS\\_SOMEIP\\_00008\)](#page-26-3)* The SOME/IP serialization rules are

**[SWS\_CM\_10345] Checks for a received SOME/IP response message** d Upon reception of a SOME/IP response message the checks defined in [\[SWS\\_CM\\_10313\]](#page-56-0) shall be conducted. If any of the above checks fails the received SOME/IP event message shall be discarded and the incident shall be logged (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00003,](#page-25-5) [RS\\_SOMEIP\\_00012,](#page-26-5) [RS\\_SOMEIP\\_00019,](#page-26-2) [RS\\_SOMEIP\\_00021,](#page-27-5) [RS\\_SOMEIP\\_00025,](#page-27-6) [RS\\_SOMEIP\\_00041,](#page-27-2) [RS\\_SOMEIP\\_00008,](#page-26-3)*

**[SWS\_CM\_10346] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-264-3) attribute of the [SomeipServiceInterfaceDeployment](#page-264-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-260-1) attribute of the [SomeipFieldDe](#page-259-4)[ployment](#page-259-4).[set](#page-259-5)s and [SomeipFieldDeployment](#page-259-4).[get](#page-259-6)s of the [SomeipServiceIn](#page-264-0)[terfaceDeployment](#page-264-0), the right method shall be identified. c*[\(RS\\_CM\\_00204,](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

header that is covered by the Length)

(0x80).

<span id="page-66-1"></span>explained in section [7.4.1.6.](#page-67-0)

<span id="page-66-0"></span>*[RS\\_SOMEIP\\_00014\)](#page-26-4)*

67 of 302

ing SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-52-0)).

the [serviceInterfaceVersion](#page-264-4).[majorVersion](#page-265-0).

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-52-0)).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

*[RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00217,](#page-22-1) [RS\\_CM\\_00218,](#page-23-4)*

**[SWS\_CM\_10347] Discarding orphaned responses** d Orphaned responses shall be discarded according to [\[SWS\\_CM\\_10315\]](#page-57-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0)*

**[SWS\_CM\_10348] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10346\]](#page-66-0) the Payload of the SOME/IP response message shall be deserialized according to the SOME/IP serialization rules. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00028\)](#page-27-4)* The SOME/IP serialization rules are ex-

<span id="page-67-7"></span>**[SWS\_CM\_10349] Making the Future ready** d In order to make the Future returned by the Set or Get method of the respective Field class (see [\[SWS\\_CM\\_00113\]](#page-215-3) and [\[SWS\\_CM\\_00112\]](#page-214-2)) ready, the set\_value operation (see [SWS\_CORE\_00345] and [SWS\_CORE\_00346]) of the Promise corresponding to this Future shall be invoked using the deserialized payload as an argument. This will unblock any blocking get, wait, wait\_for, and wait\_until calls that have been performed on this Future. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00215,](#page-22-0)*

**[SWS\_CM\_10350] Invoke the notification function** d Any registered notification function shall be invoked according to [\[SWS\\_CM\\_10318\]](#page-59-3). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00215,](#page-22-0) [RS\\_SOMEIP\\_00007,](#page-25-7)*

<span id="page-67-1"></span>**[SWS\_CM\_10034]** d The serialization of the payload shall be based on the definition of the [ServiceInterface](#page-255-0) of the data. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

<span id="page-67-4"></span>**[SWS\_CM\_10169]** d To allow migration the deserialization shall ignore parameters attached to the end of previously known parameter list. c*[\(RS\\_CM\\_00204,](#page-17-0)*

This means: Parameters that were not defined in the [ServiceInterface](#page-255-0) used to generate or parametrize the deserialization code but exist at the end of the serialized

**[SWS\_CM\_10259]** d After the serialized data of a variable data length [DataProto](#page-229-0)[type](#page-229-0) a padding for alignment purposes shall be added for the configured alignment (see [\[SWS\\_CM\\_10260\]](#page-67-3)) if the variable data length [DataPrototype](#page-229-0) is not the last element in the serialized data stream. This requirement does not apply for the serialization of extensible structs and methods (see chapter [7.4.1.6.4\)](#page-70-5). c*[\(RS\\_CM\\_00204,](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[RS\\_SOMEIP\\_00004,](#page-25-3) [RS\\_SOMEIP\\_00005,](#page-25-4) [RS\\_SOMEIP\\_00028\)](#page-27-4)*

<span id="page-67-5"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009,](#page-26-6) [RS\\_SOMEIP\\_00021\)](#page-27-5)*

<span id="page-67-6"></span>*[RS\\_CM\\_00213\)](#page-21-1)*

plained in section [7.4.1.6.](#page-67-0)

*[RS\\_SOMEIP\\_00009\)](#page-26-6)*

*[RS\\_CM\\_00202\)](#page-15-0)*

68 of 302

<span id="page-67-0"></span>**7.4.1.6 Serialization of Payload**

<span id="page-67-2"></span>data will be ignored by the deserialization.

<span id="page-67-3"></span>*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-67-8"></span>*[RS\\_SOMEIP\\_00007,](#page-25-7) [RS\\_SOMEIP\\_00009\)](#page-26-6)*

**[SWS\_CM\_10260]** d If [SomeipDataPrototypeTransformationProps](#page-258-4).[someip-](#page-258-5)[TransformationProps](#page-258-5).[alignment](#page-217-7) is set for a variable data length data element, the value of [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransfor](#page-258-5)[mationProps](#page-258-5).[alignment](#page-217-7) shall define the alignment. This requirement does not apply for the serialization of extensible structs and methods (see chapter [7.4.1.6.4\)](#page-70-5). c *[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-68-2"></span>**[SWS\_CM\_11262]** d If [SomeipDataPrototypeTransformationProps](#page-258-4).[someip-](#page-258-5)[TransformationProps](#page-258-5).[alignment](#page-217-7) is not set for a variable data length data element, the value of [TransformationPropsToServiceInterfaceElementMap](#page-271-2)[pingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[alignment](#page-217-7) shall define the alignment. This requirement does not apply for the serialization of extensible structs and methods (see chapter [7.4.1.6.4\)](#page-70-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-68-3"></span>**[SWS\_CM\_11263]** d If [SomeipDataPrototypeTransformationProps](#page-258-4).[someip-](#page-258-5)[TransformationProps](#page-258-5).[alignment](#page-217-7) and [TransformationPropsToServiceIn](#page-271-2)[terfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[alignment](#page-217-7) are both not set for a variable data length data element, no alignment shall be applied. c

**[SWS\_CM\_10263]** d After serialized fixed data length data elements, the SOME/IP network binding shall never add automatically a padding for alignment. c*[\(RS\\_CM\\_00201,](#page-14-1)*

If the following data element shall be aligned, a padding element of according size

**[SWS\_CM\_10037]** d Alignment shall always be calculated from start of SOME/IP mes-

This attribute defines the memory alignment. The SOME/IP network binding does not try to automatically align parameters but aligns as specified. The alignment is currently

SOME/IP payload should be placed in memory so that the SOME/IP payload is suitable aligned. For infotainment ECUs an alignment of 8 Bytes (i.e. 64 bits) should be achieved, for all ECU at least an alignment of 4 Bytes should be achieved. An efficient

<span id="page-68-4"></span>**[SWS\_CM\_10016]** d If more data than expected shall be deserialized, the unexpected data shall be discarded. The known fraction shall be considered. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10017]** d If less data than expected shall be deserialized and the data to be deserialized belong to a [Field](#page-238-1), the initValue should be used if it is defined. Otherwise the data shall be discarded and the incident shall be logged (if logging is

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00202\)](#page-15-0)*

In the following the serialization of different parameters is specified.

<span id="page-68-1"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-68-0"></span>needs to be explicitly inserted into the [CppImplementationDataType](#page-227-0).

sage. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

constraint to multiple of 1 Byte to simplify code generators.

alignment is highly hardware dependent.

*[RS\\_CM\\_00211\)](#page-19-2)*

*[RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-68-5"></span>*[RS\\_CM\\_00202\)](#page-15-0)*

69 of 302

Note:

<span id="page-69-0"></span>**[SWS\_CM\_10036]** d The primitive [StdCppImplementationDataType](#page-265-2)s defined in [\[13\]](#page-7-14) which shall be supported for serialization are listed in Table [7.1.](#page-69-3) c*[\(RS\\_CM\\_00204,](#page-17-0)*

float floating point number 32 IEEE 754 binary32 (Single Preci-

double floating point number 64 IEEE 754 binary64 (Double Preci-

**Table 7.1: Primitive [StdCppImplementationDataType](#page-265-2)s supported for serialization**

The Byte Order is specified common for all parameters by [byteOrder](#page-217-0) of [ApSomeip-](#page-217-1)

<span id="page-69-1"></span>**[SWS\_CM\_10361]** d [Enumeration Data Types](#page-172-0) shall be serialized according to [\[SWS\\_CM\\_10036\]](#page-69-0) based on their underlying primitive [StdCppImplementation-](#page-265-2)[DataType](#page-265-2) (i.e., the [Primitive Cpp Implementation Data Type](#page-171-0) that is defined as the underlying type of the enumeration as defined in [\[SWS\\_CM\\_00424\]](#page-190-1)) c

<span id="page-69-2"></span>**[SWS\_CM\_10391]** d [Scale Linear And Texttable Data Types](#page-172-1) shall be serialized according to [\[SWS\\_CM\\_10361\]](#page-69-1) based on the [Enumeration Data Type](#page-172-0) they were specified with (see [\[SWS\\_CM\\_10409\]](#page-192-1)). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

**7.4.1.6.3 Scale Linear And Texttable Data Types**

sion)

sion)

**7.4.1.6.1 Basic Data Types**

[TransformationProps](#page-217-1).

**7.4.1.6.2 Enumeration Data Types**

*[RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

70 of 302

*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

uint8\_t unsigned Integer 8 uint16\_t unsigned Integer 16 uint32\_t unsigned Integer 32 uint64\_t unsigned Integer 64 int8\_t signed Integer 8 int16\_t signed Integer 16 int32\_t signed Integer 32 int64\_t signed Integer 64

<span id="page-69-3"></span>**Type Description Size [bit] Remark**

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

<span id="page-70-5"></span>**7.4.1.6.4 Structured Data Types (structs)**

*[RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

required alignment or set it globally.

structs which allow better migration of interfaces.

<span id="page-70-3"></span>*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-70-4"></span>*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

71 of 302

<span id="page-70-2"></span>**[SWS\_CM\_10042]** d A [Structure Cpp Implementation Data Type](#page-171-1) shall be serialized in order of depth-first traversal. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

Insert reserved/padding elements into the AUTOSAR data type if needed for alignment,

So if for example a struct includes a uint8\_t and a uint32\_t, they are just written sequentially into the buffer. This means that there is no padding between the uint8 and the first byte of the uint32\_t; therefore, the uint32\_t might not be aligned. So the system designer has to consider to add padding elements to the data type to achieve the

Warning about unaligned structs or similar shall not be done in the SOME/IP network binding but only in the tool chain used to generate the SOME/IP network binding.

The SOME/IP network binding does not automatically insert dummy/padding elements.

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of structs. The length field of a struct describes the number of bytes of the struct. This allows for extensible

<span id="page-70-0"></span>**[SWS\_CM\_00252]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfStructLengthField](#page-218-0) is set to a value equal to 0, no length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataProto](#page-258-4)[typeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10252]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfStructLengthField](#page-218-0) is set to a value greater 0, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataProto](#page-258-4)[typeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10268]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[byteOrder](#page-217-0) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataProto](#page-258-4)[typeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0)*

<span id="page-70-1"></span>**[SWS\_CM\_00253]** d If attribute [TransformationPropsToServiceIn-](#page-271-2)

[StructLengthField](#page-218-0) is set to a value equal to 0 and attribute [SomeipDat](#page-258-4)[aPrototypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5).[size-](#page-218-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[terfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOf-](#page-218-0)

The SOME/IP network binding doesn't automatically align parameters of a struct.

since the SOME/IP network binding shall not automatically add such padding.

[OfStructLengthField](#page-218-0) is not set, no length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)

<span id="page-71-0"></span>**[SWS\_CM\_00254]** d If attribute [TransformationPropsToServiceIn-](#page-271-2)

[StructLengthField](#page-218-0) is set to a value greater 0 and attribute [SomeipDat](#page-258-4)[aPrototypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOf-](#page-218-0)[StructLengthField](#page-218-0) is not set, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)[Props](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-71-3"></span>**[SWS\_CM\_10269]** d If attribute [TransformationPropsToServiceInter](#page-271-2)[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransfor](#page-258-5)[mationProps](#page-258-5).[byteOrder](#page-217-0) is not set, the attribute [TransformationPropsToSer](#page-271-2)[viceInterfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byte-](#page-217-0)[Order](#page-217-0) shall define the byte order for the length field that shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)

<span id="page-71-1"></span>**[SWS\_CM\_00255]** d If attribute [TransformationPropsToServiceIn-](#page-271-2)

[StructLengthField](#page-218-0) is not set and attribute [SomeipDataPrototypeTrans](#page-258-4)[formationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfStructLengthField](#page-218-0) is not set, no length field shall be inserted in front of the serialized struct. c

**[SWS\_CM\_10270]** d If attribute [TransformationPropsToServiceInter](#page-271-2)[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTrans](#page-258-5)[formationProps](#page-258-5).[byteOrder](#page-217-0) is not set, a byte order of [mostSignificantByte-](#page-223-0)[First](#page-223-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized associative struct. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-71-2"></span>**[SWS\_CM\_10253]** d If [SomeipDataPrototypeTransformationProps](#page-258-4).[someip-](#page-258-5)[TransformationProps](#page-258-5).[sizeOfStructLengthField](#page-218-0) defines the data type for the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Props](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-71-4"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

*[RS\\_CM\\_00211\)](#page-19-2)*

72 of 302

length field of a struct, the data shall be:

• *uint8* if [sizeOfStructLengthField](#page-218-0) equals 1

• *uint16* if [sizeOfStructLengthField](#page-218-0) equals 2

• *uint32* if [sizeOfStructLengthField](#page-218-0) equals 4

[terfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOf-](#page-218-0)

[Props](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

[terfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOf-](#page-218-0)

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

the SOME/IP network binding can use the supplied length information.

uint32 d

float32 e[2]

**Figure 7.5: Serialization of Structs without Length Fields (Example)**

— AUTOSAR CONFIDENTIAL —

Struct\_3 f

• *uint8* if [sizeOfStructLengthField](#page-218-0) equals 1

• *uint16* if [sizeOfStructLengthField](#page-218-0) equals 2

• *uint32* if [sizeOfStructLengthField](#page-218-0) equals 4

*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

Struct\_2 c Struct\_2

be:

Struct\_1

73 of 302

uint32 a

float32 b[2]

<span id="page-72-0"></span>**[SWS\_CM\_00256]** d If [TransformationPropsToServiceInterfaceEle](#page-271-2)[mentMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOfStructLength-](#page-218-0)[Field](#page-218-0) defines the the data type for the length field of a struct, the data shall

<span id="page-72-1"></span>**[SWS\_CM\_10218]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized struct (without the size of the length field) into the length field of

<span id="page-72-2"></span>**[SWS\_CM\_10219]** d If the length is greater than the expected length of a struct (as specified in the data type definition) a deserializing SOME/IP network binding shall only interpret the expected data and skip the unexpected. c*[\(RS\\_CM\\_00204,](#page-17-0)*

To determine the start of the next expected data following the skipped unexpected part,

serialization

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the struct. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

AUTOSAR AP Release 18-10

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

float32 b[2]

Struct\_2 c Struct\_2

*[RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

**Members**

serialized byte stream.

types.

74 of 302

uint32 d

float32 e[2]

**Figure 7.6: Serialization of Structs with Length Fields (Example)**

<span id="page-73-0"></span>**[SWS\_CM\_01046] Definition of tlvDataId** d Regarding the definition of [tlv-](#page-271-5)[DataId](#page-271-5) see [TPS\_MANI\_01097] and [constr\_1594] for details. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**7.4.1.6.5 Structured Datatypes and Arguments with Identifier and optional**

To achieve enhanced forward and backward compatibility, an additional Data ID can be added in front of struct members or method arguments. The receiver then can skip unknown members/arguments, i.e. where the Data ID is unknown. New members/arguments can be added at arbitrary positions when Data IDs are transferred in the

Structs are modeled in the Manifest using [CppImplementationDataType](#page-227-0) of category STRUCTURE and members are represented by [CppImplementation-](#page-227-1)[DataTypeElement](#page-227-1)s. Method arguments are represented by ArgumentDataProto-

The assignment of Data IDs is modeled in the Manifest in the context of [Transforma](#page-270-0)[tionPropsToServiceInterfaceElementMapping](#page-270-0). Refer to [\[6\]](#page-7-7) for more details.

Moreover, the usage of Data IDs allows describing structs with optional members. Whether a member is optional or not, is defined in the Manifest using the attribute

Whether an optional member is actually present in the struct or not, must be determined during runtime. This is realized in the Adaptive Platform using the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ara::com::Optional class template (see [8.1.2.4.2](#page-159-2) Optional Data Types).

[CppImplementationDataTypeElement](#page-227-1).[isOptional](#page-228-0).

Struct\_3 f

AUTOSAR AP Release 18-10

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

In addition to the Data ID, a wire type encodes the datatype of the following member.

Refer to Figure [7.7](#page-74-0) for the layout of the tag. Bit 7 is the highest significant bit of a byte, bit 0 is the lowest significant bit of a byte.

<span id="page-74-0"></span>**Figure 7.7: SOME/IP Struct Tag Layout**

**[SWS\_CM\_90441]** d The lower significant part of the Data ID of the member shall be encoded in bits 7-0 of the second byte of the tag. The higher significant part of the

Example: The Data ID of the member is 1266 (dec). Then bits 3-0 of the first byte are

**[SWS\_CM\_90442]** d The wire type shall determine the type of the following data of the

4 Complex Data Type: Array, Struct, String, Union with length field size 1 byte (configured in data definition) 5 Complex Data Type: Array, Struct, String, Union with length field size 1 byte (ignore static definition) 6 Complex Data Type: Array, Struct, String, Union with length field size 2 byte (ignore static definition) 7 Complex Data Type: Array, Struct, String, Union with length field size 4 byte (ignore static definition)

**Table 7.2: Message Types**

Note: Wire type 4 ensures the compatibility with the current approach where the size of length fields is statically configured. This approach has the drawback that changing the size of the length field during evolution of interfaces is always incompatible. Thus,

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Sig. Part) Data ID (Lower Sig. Part) Length Field (8/16/32 bit) Member Data ...**

Data ID and wire type are encoded in a so-called tag.

**[SWS\_CM\_90440]** d The tag shall consist of

• reserved (Bit 7 of the first byte)

**Wire Type Data ID (Higher**

**reserved**

c*()*

75 of 302

• wire type (Bit 6-4 of the first byte)

set to 0x4. The second byte is set to 0xF2.

**Wire Type Value**

**[SWS\_CM\_90439]** d The length of a tag shall be two bytes. c*()*

• Data ID (Bit 3-0 of the first byte and bit 7-0 of the second byte)

Byte n Byte n + 1 Byte n + 2 ...

Data ID of the member shall be encoded in bits 3-0 of the first byte. c*()*

<span id="page-74-1"></span>member. The value shall be assigned as shown in Table [7.2.](#page-74-1) c*()*

 8 Bit Data Base data type 16 Bit Data Base data type 32 Bit Data Base data type 64 Bit Data Base data type

7 0 7 0 7/15/31 0

wire types 5, 6 and 7 allow to encode the size of the used length field in the transferred

**[SWS\_CM\_90443]** d If [TransformationPropsToServiceInterfaceEle](#page-271-2)[mentMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[isDynamicLengthField-](#page-217-8)[Size](#page-217-8) is set to false or is not defined, the serializer shall use wire type 4 for serializing complex types and shall use the fixed size length fields. The size is defined in [Trans](#page-271-2)[formationPropsToServiceInterfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[trans](#page-271-4)[formationProps](#page-271-4).[sizeOfStructLengthField](#page-218-0), [sizeOfArrayLengthField](#page-218-1) or

**[SWS\_CM\_90444]** d If [TransformationPropsToServiceInterfaceEle](#page-271-2)[mentMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[isDynamicLengthField-](#page-217-8)[Size](#page-217-8) is set to true, the transformer shall use wire types 5,6,7 for serializing complex

**[SWS\_CM\_90445]** d A deserializer shall always be able to handle the wire types 4, 5, 6 and 7 independent of the setting of [TransformationPropsToServiceIn](#page-271-2)[terfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[isDynami-](#page-217-8)

**[SWS\_CM\_90446]** d If a Data ID is defined for an [ArgumentDataPrototype](#page-220-0) or [CppImplementationDataType](#page-227-0) by means of [TransformationPropsToServi](#page-271-2)[ceInterfaceElementMappingSet](#page-271-2).[TlvDataIdDefinition](#page-270-1).[id](#page-270-2), a tag shall be in-

**[SWS\_CM\_90447]** d If the datatype of the serialized member / argument is a basic datatype (wire types 0-3) and a Data ID is configured, the tag shall be inserted directly in front of the member/argument. No length field shall be inserted into the serialized

**[SWS\_CM\_90448]** d If the datatype of the serialized member/argument is not a basic datatype (wire type 4-7) and a Data ID is configured, the tag shall be inserted in front

**[SWS\_CM\_90449]** d If the datatype of the serialized member/argument is not a basic datatype and a Data ID is configured, a length field shall always be inserted in front of

Rationale: The length field is required to skip unknown members/arguments during

**[SWS\_CM\_90450]** d The length field shall always contain the length up to the next tag

**[SWS\_CM\_90451]** d [TransformationPropsToServiceInterfaceEle](#page-271-2)[mentMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) shall define

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

of the struct, but does not include the tag size and length field size itself. c*()*

types and shall chose the size of the length field according to this wire type. c*()*

byte stream.

[sizeOfStringLengthField](#page-218-2). c*()*

[cLengthFieldSize](#page-217-8). c*()*

stream. c*()*

of the length field. c*()*

deserialization.

76 of 302

the member/argument. c*()*

the byte order for the length field. c*()*

serted in the serialized byte stream. c*()*

Note: regarding existence of Data IDs, refer to [\[6\]](#page-7-7).

**[SWS\_CM\_90452]** d [TransformationPropsToServiceInterfaceEle](#page-271-2)[mentMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is not defined, a

**[SWS\_CM\_90453]** d If the member itself is of type struct, there shall be exactly one

**[SWS\_CM\_90454]** d If the member itself is of type dynamic length string, there shall

**[SWS\_CM\_90455]** d If the member itself is of type fixed length string, there shall be

Note: When serialized without tag, fixed length strings do not have a length field. For the serialization with tag, a length field is also required for fixed length strings in the

**[SWS\_CM\_90456]** d If the member itself is of type array or vector, there shall be exactly

**[SWS\_CM\_90457]** d If the member itself is of type fixed length array, there shall be

**[SWS\_CM\_90457]** d If the member itself is of type associative map, there shall be

**[SWS\_CM\_90458]** d If the member itself is of type Variant, there shall be exactly one

**[SWS\_CM\_90459]** d If the member itself is of type Variant, the length field shall cover

Note: For the serialization without tags, the length field of Variants does not cover the type field. For the serialization with tags, it is required that the complete content of the

**[SWS\_CM\_90460]** d A member of a non-extensible (standard) struct which is of type extensible struct, shall be serialized according to the requirements for extensi-

**[SWS\_CM\_90461]** d A member of an extensible struct which is of type non-extensible (standard) struct, shall be serialized according to the requirements for standard structs.

**[SWS\_CM\_90462]** d For extensible structs and extensible methods no alignment shall

Rationale: When alignment greater 8 bits is used, the serializer may add padding bytes after variable length data. The padding bytes are not covered by the length field. If the receiver does not know the Data ID of the member, it also does not know that it is

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

byte order of mostSignificantByteFirst shall be used for the length field. c*()*

exactly one length field corresponding to dynamic length strings. c*()*

exactly one length field corresponding to dynamic length arrays. c*()*

length field. The length field is added with a size of 8,16 or 32 bit. c*()*

the size of the type field, data and padding bytes. c*()*

variable length data and that there might be padding bytes.

serialized Variant is covered by the length field.

length field. c*()*

one length field. c*()*

ble structs. c*()*

be applied. c*()*

77 of 302

c*()*

exactly one length field. c*()*

be exactly one length field. c*()*

same way as for dynamic length strings.

**[SWS\_CM\_90463]** d The serializer shall not include optional members in the serialized

**[SWS\_CM\_90464]** d If optional members are not available in the serialized byte stream, the deserializer shall mark the member as not available using the reset() method. c*()*

**[SWS\_CM\_90465]** d If the deserializer reads an unknown Data ID (i.e. not contained in its data definition), it shall skip the unknown member/argument by using the information

**[SWS\_CM\_90466]** d If the deserializer cannot find a required (i.e. non-optional) member defined in its data definition in the serialized byte stream, the deserialization shall

<span id="page-77-0"></span>**[SWS\_CM\_10053]** d Strings shall be encoded using Unicode and terminated with a "\0"-character. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-77-1"></span>**[SWS\_CM\_10054]** d Different Unicode encoding shall be supported including UTF-8, UTF-16BE, and UTF-16LE. Since these encoding have a dynamic length of bytes per character, the maximum length in bytes is up to three times the length of characters in UTF-8 plus 1 Byte for the termination with a "\0" or two times the length of the characters in UTF-16 plus 2 Bytes for a "\0". UTF-8 character can be up to 6 bytes and an UTF-16 character can be up to 4 bytes. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

**[SWS\_CM\_10285] Responsibility of proper string encoding** d The application provides the string always in the UTF-8 encoding. The SOME/IP binding has to re-encode the data to the on-the-wire encoding that is configured by [ApSomeipTransforma](#page-217-1)[tionProps](#page-217-1).[stringEncoding](#page-218-3). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10055]** d UTF-16LE and UTF-16BE strings shall be zero terminated with a "\0" character. This means they shall end with (at least) two 0x00 Bytes. c

**[SWS\_CM\_10056]** d UTF-16LE and UTF-16BE strings shall have an even length. c

**[SWS\_CM\_10057]** d For UTF-16LE and UTF-16BE strings having an odd length the last byte shall be silently removed by the receiving SOME/IP network binding. c

<span id="page-77-5"></span>**[SWS\_CM\_10248]** d In case of UTF-16LE and UTF-16BE strings having an odd length, after removal of the last byte, the two bytes before shall be 0x00 bytes (ter-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-77-3"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-77-4"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

byte stream if the has\_value() method of the member returns false. c*()*

be aborted and Unchecked Exception shall be raised. c*()*

of the wire type and length field. c*()*

For examples, please refer to [\[5\]](#page-7-6).

<span id="page-77-6"></span>*[RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

**7.4.1.6.6 Strings**

<span id="page-77-2"></span>*[RS\\_CM\\_00211\)](#page-19-2)*

78 of 302

mination) for a string to be valid. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10058]** d All strings shall always start with a Byte Order Mark (BOM). c

For the specification of BOM, see [\[14\]](#page-7-15) and [\[15\]](#page-7-16). Please note that the BOM is used in

<span id="page-78-1"></span>**[SWS\_CM\_10059]** d The receiving SOME/IP network binding implementation shall check the BOM and handle a missing BOM or a malformed BOM as an error by discarding the complete payload and logging the incident (if logging is enabled for the ara::com implementation). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-78-2"></span>**[SWS\_CM\_10060]** d The BOM shall be added by the SOME/IP sending network binding implementation. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-78-3"></span>**[SWS\_CM\_10242] Model representation of UTF-8 Strings** d An UTF-8 String shall

• which may be mapped to an [ApplicationDataType](#page-219-2) with [category](#page-241-0) equal to

• with [ApplicationPrimitiveDataType](#page-219-3).[swDataDefProps](#page-221-3).[sw-](#page-268-0)[TextProps](#page-268-0).[baseType](#page-269-0).[baseTypeDefinition](#page-222-0).[baseTypeEncoding](#page-222-1) set

Please note that according to [constr\_1674] the only supported encoding of [CppIm-](#page-227-0)

According to SOME/IP serialized strings start with a length field of 8, 16 or 32 bit which preceeds the actual string data. The value of this length field holds the length of the

<span id="page-78-4"></span>**[SWS\_CM\_10271]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfStringLengthField](#page-218-2) is set to a value greater 0, a length field shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataProto](#page-258-4)[typeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10272]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[byteOrder](#page-217-0) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataProto](#page-258-4)[typeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

the serialized strings to achieve compatibility with Unicode.

be represented by an [CppImplementationDataType](#page-227-0)

to UTF-8 in case that the [DataTypeMap](#page-230-0) is defined.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

[plementationDataType](#page-227-0) with [category](#page-241-0) equal to STRING is UTF-8.

string including the BOM and any string termination in units of bytes.

<span id="page-78-5"></span>*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-78-6"></span>*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

79 of 302

• with [category](#page-241-0) equal to STRING

STRING using a [DataTypeMap](#page-230-0)

<span id="page-78-0"></span>*[RS\\_CM\\_00211\)](#page-19-2)*

*[RS\\_CM\\_00211\)](#page-19-2)*

**[SWS\_CM\_10273]** d If attribute [TransformationPropsToServiceIn-](#page-271-2)

[StringLengthField](#page-218-2) is set to a value greater 0 and attribute [SomeipDat](#page-258-4)[aPrototypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOf-](#page-218-2)[StringLengthField](#page-218-2) is not set, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)[Props](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-79-0"></span>**[SWS\_CM\_10274]** d If attribute [TransformationPropsToServiceInter](#page-271-2)[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransfor](#page-258-5)[mationProps](#page-258-5).[byteOrder](#page-217-0) is not set, the attribute [TransformationPropsToSer](#page-271-2)[viceInterfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byte-](#page-217-0)[Order](#page-217-0) shall define the byte order for the length field that shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)

<span id="page-79-1"></span>**[SWS\_CM\_10275]** d If attribute [TransformationPropsToServiceIn-](#page-271-2)

[StringLengthField](#page-218-2) is not set or set a value of 0 and attribute [SomeipDat](#page-258-4)[aPrototypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOf-](#page-218-2)[StringLengthField](#page-218-2) is not set or set to a value of 0, a length field of 4 bytes with the data type *uint32* shall be inserted in front of the serialized string. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_10276]** d If attribute [TransformationPropsToServiceInter](#page-271-2)[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTrans](#page-258-5)[formationProps](#page-258-5).[byteOrder](#page-217-0) is not set, a byte order of [mostSignificantByte-](#page-223-0)[First](#page-223-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized string. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-79-3"></span>**[SWS\_CM\_10277]** d If [SomeipDataPrototypeTransformationProps](#page-258-4).[someip-](#page-258-5)[TransformationProps](#page-258-5).[sizeOfStringLengthField](#page-218-2) defines the the data type for

<span id="page-79-4"></span>**[SWS\_CM\_10278]** d If [TransformationPropsToServiceInterfaceEle](#page-271-2)[mentMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOfStringLength-](#page-218-2)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Props](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-79-2"></span>*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

the length field of a string, the data shall be:

• *uint8* if [sizeOfStringLengthField](#page-218-2) equals 1

• *uint16* if [sizeOfStringLengthField](#page-218-2) equals 2

• *uint32* if [sizeOfStringLengthField](#page-218-2) equals 4

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

*[RS\\_CM\\_00211\)](#page-19-2)*

80 of 302

[terfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOf-](#page-218-2)

[terfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOf-](#page-218-2)

[Field](#page-218-2) defines the the data type for the length field of a string, the data shall

**[SWS\_CM\_10245] Serialization of strings** d Serialization of strings shall consist of

1. Add the Length Field - The value of the length field shall be filled with the number of bytes needed for the string (i.e., the result of ara::core::String::length()), including the BOM and any string termi-

2. Appending BOM right after the length field according to the configured [Ap-](#page-217-1)[SomeipTransformationProps](#page-217-1).[byteOrder](#page-217-0), if BOM is not already available in the first 3 (UTF-8) bytes of the to be serialized array containing the string. If

3. Perform the re-encoding from UTF-8 to UTF-16 if the on-the-wire encoding is configured as UTF-16 by [ApSomeipTransformationProps](#page-217-1).[stringEncod](#page-218-3)[ing](#page-218-3). The re-encoding from UTF-8 to UTF-16BE shall be done if the configured [ApSomeipTransformationProps](#page-217-1).[byteOrder](#page-217-0) is set to [mostSignificant-](#page-223-0)[ByteFirst](#page-223-0). The re-encoding rom UTF-8 to to UTF-16LE shall be done if the configured [ApSomeipTransformationProps](#page-217-1).[byteOrder](#page-217-0) is set to [mostSig-](#page-223-1)

5. Termination of the string with 0x00(UTF-8) or 0x0000 (UTF-16) if not terminated

<span id="page-80-1"></span>**[SWS\_CM\_10247] Deserialization of strings** d Deserialization of strings shall consist

1. Check whether the string starts with a BOM. If not, the complete payload shall be discarded and the incident shall be logged (if logging is enabled for the ara::com

2. Check whether BOM has the same value as [ApSomeipTransformation-](#page-217-1)[Props](#page-217-1).[byteOrder](#page-217-0). If not, error handling shall be performed according to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the BOM is already present, simply copy the BOM into the output buffer.

• *uint8* if [sizeOfStringLengthField](#page-218-2) equals 1

• *uint16* if [sizeOfStringLengthField](#page-218-2) equals 2

• *uint32* if [sizeOfStringLengthField](#page-218-2) equals 4

nation that needs to be added.

[nificantByteLast](#page-223-1).

of the following steps:

implementation).

3. Remove the BOM

81 of 302

[SWS\_CORE\_00001].

4. Copying the string data into the output buffer.

yet by appending 0x00(UTF-8) or 0x0000 (UTF-16).

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-80-0"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

be:

the following steps:

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If not, error handling shall be performed according to [SWS\_CORE\_00001].

6. Perform the re-encoding from UTF-16 to UTF-8 if the on-the-wire encoding is configured as UTF-16 by [ApSomeipTransformationProps](#page-217-1).[stringEncod](#page-218-3)[ing](#page-218-3). The re-encoding from UTF-16BE to UTF-8 shall be done if the configured [ApSomeipTransformationProps](#page-217-1).[byteOrder](#page-217-0) is set to [mostSignificant-](#page-223-0)[ByteFirst](#page-223-0). The re-encoding from UTF-16LE to UTF-8 shall be done if the configured [ApSomeipTransformationProps](#page-217-1).[byteOrder](#page-217-0) is set to [mostSig-](#page-223-1)

7. Copy the string data (i.e., everything but the BOM and any string termination

SOME/IP supports arrays with static and dynamic length but there is no definition of vectors on this abstraction level. Therefore, vectors are mapped to arrays with dynamic length. The SOME/IP specification requires to add a length field of 8, 16 or 32 bit in front of data structures with dynamic length. The length field of arrays describes the total number of bytes. Note that this section uses only the term array which can also

**[SWS\_CM\_00257]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfArrayLengthField](#page-218-1) is set to a value equal to 0, no length field shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototype-](#page-258-4)[TransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). – Note that omitting the length field by setting [someipTransformationProps](#page-258-5).[sizeOfArrayLength-](#page-218-1)[Field](#page-218-1) to 0 is only allowed for arrays with static length (i.e., fixed length arrays) though (see also [constr\_3447]). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10256]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfArrayLengthField](#page-218-1) is set to a value greater 0, a length field shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataProto](#page-258-4)[typeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0)*

<span id="page-81-2"></span>**[SWS\_CM\_10279]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[byteOrder](#page-217-0) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized array

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

length (in bytes)

[nificantByteLast](#page-223-1).

**7.4.1.6.7 Vectors and arrays**

<span id="page-81-0"></span>be used to realize vectors.

<span id="page-81-1"></span>*[RS\\_CM\\_00211\)](#page-19-2)*

82 of 302

*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

added during serialization).

for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataProto](#page-258-4)[typeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_00258]** d If attribute [TransformationPropsToServiceInter-](#page-271-2)

[rayLengthField](#page-218-1) is set to a value equal to 0 and attribute [SomeipDataPro](#page-258-4)[totypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfAr](#page-218-1)[rayLengthField](#page-218-1) is not set, no length field shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDat](#page-258-4)[aPrototypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). – Note that omitting the length field by setting [someipTransformationProps](#page-258-5).[sizeO](#page-218-1)[fArrayLengthField](#page-218-1) to 0 is only allowed for arrays with static length (i.e., fixed length arrays) though (see also [constr\_3447]). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

**[SWS\_CM\_00259]** d If attribute [TransformationPropsToServiceInter-](#page-271-2)

[rayLengthField](#page-218-1) is set to a value greater 0 and attribute [SomeipDataPro](#page-258-4)[totypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfAr](#page-218-1)[rayLengthField](#page-218-1) is not set, a length field shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-217-1) is defined via [Someip-](#page-258-4)[DataPrototypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). c

<span id="page-82-3"></span>**[SWS\_CM\_10280]** d If attribute [TransformationPropsToServiceInter](#page-271-2)[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransfor](#page-258-5)[mationProps](#page-258-5).[byteOrder](#page-217-0) is not set, the attribute [TransformationPropsToSer](#page-271-2)[viceInterfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byte-](#page-217-0)[Order](#page-217-0) shall define the byte order for the length field that shall be inserted in front of the serialized array for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)

<span id="page-82-2"></span>**[SWS\_CM\_10258]** d If attribute [TransformationPropsToServiceInter-](#page-271-2)

[rayLengthField](#page-218-1) is not set and attribute [SomeipDataPrototypeTransfor](#page-258-4)[mationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfArrayLengthField](#page-218-1) is not set, a length field of 4 bytes with the data type *uint32* shall be inserted in front of the serialized array. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-82-4"></span>**[SWS\_CM\_10281]** d If attribute [TransformationPropsToServiceInter](#page-271-2)[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTrans](#page-258-5)[formationProps](#page-258-5).[byteOrder](#page-217-0) is not set, a byte order of [mostSignificant-](#page-223-0)[ByteFirst](#page-223-0) (i.e., big endian) shall be used for the length field that shall be inserted

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Props](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOfAr-](#page-218-1)

[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOfAr-](#page-218-1)

*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOfAr-](#page-218-1)

<span id="page-82-0"></span>*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-82-1"></span>*[RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

83 of 302

in front of the serialized array. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10257]** d If [SomeipDataPrototypeTransformationProps](#page-258-4).[someip-](#page-258-5)[TransformationProps](#page-258-5).[sizeOfArrayLengthField](#page-218-1) defines the the data type for

<span id="page-83-0"></span>**[SWS\_CM\_00260]** d If [TransformationPropsToServiceInterfaceEle](#page-271-2)[mentMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOfArrayLength-](#page-218-1)[Field](#page-218-1) defines the the data type for the length field of a array, the data shall

<span id="page-83-1"></span>**[SWS\_CM\_10076]** d A array shall be serialized as the concatenation of the following

where the size of the length field shall be determined as specified by [ApSomeip-](#page-217-1)[TransformationProps](#page-217-1).[sizeOfArrayLengthField](#page-218-1) which applies to the array c

**[SWS\_CM\_10234]** d A vector is represented in adaptive platform by a [CppImple](#page-227-0)[mentationDataType](#page-227-0) with the category VECTOR. The payload is defined by a [tem](#page-227-2)[plateArgument](#page-227-2) that points with the [templateType](#page-229-1) reference to the data type of elements that are contained in the vector. Note that vectors are realized with dynamic sized arrays on SOME/IP level. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10235]** d An array is represented in adaptive platform by an [CppImple](#page-227-0)[mentationDataType](#page-227-0) with the category ARRAY. The payload is defined by a [tem](#page-227-2)[plateArgument](#page-227-2) that points with the [templateType](#page-229-1) reference to the data type of elements that are contained in the array. Note that [CppImplementationDataType](#page-227-0) with the category ARRAY are realized with fixed length arrays on SOME/IP level. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• the length indicator which holds the length (in bytes) of the following array

• the array which contains the serialized elements of the array

<span id="page-83-3"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-83-2"></span>In case of nested arrays, the same scheme applies.

<span id="page-83-5"></span>*[RS\\_CM\\_00211\)](#page-19-2)*

be:

elements:

<span id="page-83-4"></span>*[RS\\_CM\\_00211\)](#page-19-2)*

84 of 302

the length field of a array, the data shall be:

• *uint8* if [sizeOfArrayLengthField](#page-218-1) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-218-1) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-218-1) equals 4

• *uint8* if [sizeOfArrayLengthField](#page-218-1) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-218-1) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-218-1) equals 4

c*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

**…**

Element\_2 Element\_3 Element\_n

Element\_a[2][j…k\_2]

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

L\_2 **…**

L\_2 [byte]

E1,k\_2

**[SWS\_CM\_10222]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized array (without the size of the length field) into the length field. c

The layout of arrays with dynamic length is shown in [7.8](#page-84-2) and Figure [7.9](#page-84-3) where L\_1 and L\_2 denote the length in bytes. The serialization of one- and multi-dimensional

n [byte]

<span id="page-84-2"></span>**Figure 7.8: One-dimensional arrays (Example)**

<span id="page-84-0"></span>**[SWS\_CM\_10070]** d A one-dimensional array shall be serialized by concatenating the arrays elements in order. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-84-1"></span>**[SWS\_CM\_10072]** d The serialization of multi-dimensional arrays shall happen in depth-first order. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

E1,k\_1

**Figure 7.9: Multi-dimensional arrays (Example)**

In case of multi-dimensional dynamic length arrays, each array (serialized as SOME/IP

— AUTOSAR CONFIDENTIAL —

n [byte]

<span id="page-84-3"></span>L\_1 [byte]

array) needs to have its own length field. See L\_1 and L\_2 in Figure [7.9.](#page-84-3)

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

dynamic length arrays is described in the next two subchapters.

Element\_1

element size e

Element\_a[1][j…k\_1]

L\_1

A one-dimensional array carries a number of elements of the same type.

**One-dimensional**

Length n

8,16 or 32 bit

*[RS\\_CM\\_00211\)](#page-19-2)*

**Multi-dimensional**

Length n

8,16 or 32 bit

85 of 302

Associative map is modeled as [StdCppImplementationDataType](#page-265-2) with [cate](#page-241-0)[gory](#page-241-0) ASSOCIATIVE\_MAP in the Manifest. As stated in the AUTOSAR Manifest Specification [\[6\]](#page-7-7) the "natural" language binding in C++ for an associative map is ara::core::Map<key\_type,value\_type> where key\_type is the data type used for the key of a map element and value\_type is the data type for the value of a map element. Hereby key\_type and value\_type are derived from defined [CppTemplateArgument](#page-228-1)s aggregated by the [Associative Map Cpp Implemen-](#page-172-2)

<span id="page-85-1"></span>**[SWS\_CM\_10261] Serialization of an associative map** d As far as serialization is concerned the serialized representation of an associative map shall consist of the fol-

• **Length field:** A length field describing the size of the associative map excluding

**[SWS\_CM\_10262] Insertion of an associative map length field** d If attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)[Props](#page-258-5).[sizeOfArrayLengthField](#page-218-1) is set to a value greater 0, a length field shall be inserted in front of the serialized associative map for which the [ApSomeip-](#page-217-1)[TransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransforma](#page-258-4)[tionProps](#page-258-4).[someipTransformationProps](#page-258-5). – Note that omitting the length field by setting [someipTransformationProps](#page-258-5).[sizeOfArrayLengthField](#page-218-1) to 0 is only allowed for arrays with static length (i.e., fixed length arrays) though (see also [constr\_3447]). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10282]** d If attribute [SomeipDataPrototypeTransformation-](#page-258-4)[Props](#page-258-4).[someipTransformationProps](#page-258-5).[byteOrder](#page-217-0) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)[Props](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-85-0"></span>**[SWS\_CM\_00264]** d If attribute [TransformationPropsToServiceInter-](#page-271-2)

[rayLengthField](#page-218-1) is set to a value greater 0 and attribute [SomeipDataPrototype-](#page-258-4)[TransformationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeOfArrayLength-](#page-218-1)[Field](#page-218-1) is not set, a length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDat](#page-258-4)[aPrototypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5). – Note that omitting the length field by setting [someipTransformationProps](#page-258-5).[sizeO](#page-218-1)[fArrayLengthField](#page-218-1) to 0 is only allowed for arrays with static length (i.e., fixed

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOfAr-](#page-218-1)

[tation Data Type](#page-172-2). Please see [\[SWS\\_CM\\_00409\]](#page-186-0) for more details.

lowing parts without any intermediate padding:

the length field itself in units of bytes.

• **Elements:** The individual map elements themselves

<span id="page-85-2"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

**7.4.1.6.8 Associative Maps**

<span id="page-85-3"></span>*[RS\\_CM\\_00211\)](#page-19-2)*

86 of 302

length arrays) though (see also [constr\_3447]). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

**[SWS\_CM\_10283]** d If attribute [TransformationPropsToServiceInter](#page-271-2)[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransfor](#page-258-5)[mationProps](#page-258-5).[byteOrder](#page-217-0) is not set, the attribute [TransformationPropsToSer](#page-271-2)[viceInterfaceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byte-](#page-217-0)[Order](#page-217-0) shall define the byte order for the length field that shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-217-1) is defined via [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransfor](#page-258-5)[mationProps](#page-258-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-86-2"></span>**[SWS\_CM\_10267] Insertion of an associative map length field** d If attribute

[ping](#page-271-3).[transformationProps](#page-271-4).[sizeOfArrayLengthField](#page-218-1) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTransformation-](#page-258-5)[Props](#page-258-5).[sizeOfArrayLengthField](#page-218-1) is not set, a length field of 4 bytes with the data type *uint32* shall be inserted in front of the serialized associative map. c

**[SWS\_CM\_10284]** d If attribute [TransformationPropsToServiceInter](#page-271-2)[faceElementMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[byteOrder](#page-217-0) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-258-4).[someipTrans](#page-258-5)[formationProps](#page-258-5).[byteOrder](#page-217-0) is not set, a byte order of [mostSignificantByte-](#page-223-0)[First](#page-223-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized associative map. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10264] Size of the associative map length field** d If [SomeipDat](#page-258-4)[aPrototypeTransformationProps](#page-258-4).[someipTransformationProps](#page-258-5).[sizeO](#page-218-1)[fArrayLengthField](#page-218-1) defines the the data type for the length field of an associative

<span id="page-86-0"></span>**[SWS\_CM\_00265]** d If [TransformationPropsToServiceInterfaceEle](#page-271-2)[mentMappingSet](#page-271-2).[mapping](#page-271-3).[transformationProps](#page-271-4).[sizeOfArrayLength-](#page-218-1)[Field](#page-218-1) defines the the data type for the length field of an associative map, the data

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[TransformationPropsToServiceInterfaceElementMappingSet](#page-271-2).[map-](#page-271-3)

<span id="page-86-4"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

• *uint8* if [sizeOfArrayLengthField](#page-218-1) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-218-1) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-218-1) equals 4

• *uint8* if [sizeOfArrayLengthField](#page-218-1) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-218-1) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-218-1) equals 4

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-86-3"></span>*[RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-86-1"></span>*[RS\\_CM\\_00211\)](#page-19-2)*

shall be:

87 of 302

map, the data shall be:

c*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

key0 value0 key1 value1 key2 value2

<span id="page-87-3"></span>[fArrayLengthField](#page-218-1) is set to 4 bytes.

length field = 4 Bytes

*[RS\\_CM\\_00211\)](#page-19-2)*

**7.4.1.6.9 Variants**

<span id="page-87-4"></span>*[RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

Length field (optional)

Type field

88 of 302

<span id="page-87-1"></span>**[SWS\_CM\_10265] Serialization of associative map elements** d The individual elements of the associative map shall be serialized as a sequence of key-value pairs without any *additional* intermediate padding. Hereby the key attribute of an element shall be serialized first followed by the value attribute of this element. c*[\(RS\\_CM\\_00204,](#page-17-0)*

Table [7.3](#page-87-3) illustrates the serialized form of an example map consisting of 3 elements where each element consists of a key-value pair of type uint16 each. The [sizeO-](#page-218-1)

**Table 7.3: Example of a serialized associative map**

<span id="page-87-2"></span>**[SWS\_CM\_10266] Applicability of mandatory padding after variable length data elements** d Any mandatory padding after variable length data elements according to [TPS\_MANI\_03104] shall be applied after the serialized key attribute as well as after the value attribute in case the respective attributes is typed by a variable length data type. This requirement does not apply for the serialization of extensible structs and methods (see chapter [7.4.1.6.4\)](#page-70-5). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

Note: Adhering to [\[SWS\\_CM\\_10266\]](#page-87-2) is essential to ensure interoperability with the AUTOSAR classic platform where maps may be modelled as [ApplicationAr](#page-218-4)[rayDataType](#page-218-4) with a [dynamicArraySizeProfile](#page-218-5) of VSA\_LINEAR where each array element is an [ApplicationRecordDataType](#page-219-4) of variable length and thus

A Variant (type-safe union) can contain different types of elements. For example, if one defines a Variant of type uint8 and type uint16, the Variant shall carry an element of uint8 or uint16. When using different types of elements the alignment of subsequent

**[SWS\_CM\_10088]** d The default serialization layout of Variants are specified by the union data type in SOME/IP which is shown in Table [7.4.](#page-87-4) c*[\(RS\\_CM\\_00201,](#page-14-1)*

**Table 7.4: Default serialization layout of unions (Variants)**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[TPS\_SYST\_02126] applies to the individual [ApplicationRecordElement](#page-220-2)s.

<span id="page-87-0"></span>parameters may be distorted. To resolve this, padding might be needed.

Element including padding [sizeof(padding) = length - sizeof(element)]

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of unions (Variants). The length field of a union (Variant) describes the number of bytes in the union (Variant).

This allows the deserializing network binding to quickly calculate the position where the data after the union (Variant) begin in the serialized data stream. This gets necessary if the union (Variant) contains data which are larger than expected, for example if a struct was extended with appended new members and only the first "old" members are

**[SWS\_CM\_10254]** d If attribute [sizeOfUnionLengthField](#page-218-6) of [ApSomeipTrans](#page-217-1)[formationProps](#page-217-1) is set to a value greater 0, a length field shall be inserted in front of the serialized Variant for which the [ApSomeipTransformationProps](#page-217-1) is defined. c

<span id="page-88-5"></span>**[SWS\_CM\_10255]** d If [ApSomeipTransformationProps](#page-217-1).[sizeOfUnionLength-](#page-218-6)[Field](#page-218-6) is present for a Variant specified the data type of the length field for the Variant shall be determined by the value of [ApSomeipTransformationProps](#page-217-1).[sizeOfU-](#page-218-6)

<span id="page-88-0"></span>**[SWS\_CM\_10226]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized Variant (including padding bytes but without the size of the length field and type field) into the length field of the Variant. This requirement does not apply for the serialization of extensible structs and methods (see chapter [7.4.1.6.4\)](#page-70-5).

<span id="page-88-1"></span>**[SWS\_CM\_10227]** d If the length is greater than the expected length of a Variant a deserializing SOME/IP network binding shall only interpret the expected data and skip

To determine the start of the next expected data following the skipped unexpected part,

The type field describes the type of the element. The length of the type field can be 32,

**[SWS\_CM\_10250]** d The data type of the type field of a Variant shall be determined using the ara::core::Variant::index() member function. The Variant template

<span id="page-88-3"></span>**[SWS\_CM\_10251]** d The value of the type field shall be set to the value which is returned by the ara::core::Variant::index() member function and incremented

Note: The ara::core::Variant::index() member function returns a zero-based

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

class is specified in [**?**, ]. c*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-88-4"></span>deserialized by the SOME/IP network binding.

*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

• *uint8* if [sizeOfUnionLengthField](#page-218-6) equals 1

• *uint16* if [sizeOfUnionLengthField](#page-218-6) equals 2

• *uint32* if [sizeOfUnionLengthField](#page-218-6) equals 4

c*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

the unexpected. c*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

the SOME/IP network binding can use the supplied length information.

[nionLengthField](#page-218-6):

<span id="page-88-2"></span>16, 8 or 0 bits.

by 1.

89 of 302

index of the element hold in the Variant. A negative index represents a valueless Vari-

<span id="page-89-1"></span>**[SWS\_CM\_10098]** d Possible values of the type field are defined by the elements of the Variant. The types are encoded in ascending order starting with 1 reusing the index encoding format of the Variant incremented by 1. The encoded value 0 is reserved for the NULL type - i.e. a valueless (empty) Variant. c*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

**[SWS\_CM\_10099]** d The element is serialized depending on the type in the type field. This also defines the length of the data. All bytes behind the data that are covered by the length, are padding. The deserializer shall skip the padding bytes by calculating the required number according to the formula given in [\[SWS\\_CM\\_10088\]](#page-87-0). c

In this example a length of the length field is specified as 32 bits. The Variant shall support a uint8 and a uint16 as elements. Both are padded to the 32 bit boundary

uint8 Padding 0x00 Padding 0x00 Padding 0x00

uint16 Padding 0x00 Padding 0x00

The applications on the adaptive platform communicate with each other in a serviceoriented manner. When exchanging information with software components executed on an AUTOSAR classic platform which make use of signal-based communication, a conversion between this signal-based communication and the service-oriented communication needs to take place. Hereby the signals of a received signal-based communication is being made available as elements of a provided [ServiceInterface](#page-255-0). The signals of a sent signal-based communication are being made available as elements of a required [ServiceInterface](#page-255-0). The conversion between signal-based communication and service-oriented communication may be performed by a software component on an AUTOSAR classic platform gateway ECU or by an adaptive application on an

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**7.4.1.6.9.1 Example: Variant of uint8/uint16 both padded to 32 bit**

ant. c*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

*[\(RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-89-2"></span>*[RS\\_CM\\_00211\)](#page-19-2)*

(length=4 Bytes).

Type = 1

A uint8 will be serialized like this:

A uint16 will be serialized like this:

<span id="page-89-0"></span>**7.4.2 Signal-Based Network binding**

AUTOSAR adaptive platform ECU.

90 of 302

Length = 4 Bytes

Length = 4 Bytes

Type = 2

Note: Behavioral details of this signal-based "network binding" are currently not specified in this specification. The actual implementation is completely proprietary. Details on serialization, timing and transmission/reception behavior, however, can be found in

The modeling of the signal-based communication and the mapping between the individual elements of a [ServiceInterface](#page-255-0) to the corresponding [ISignalTrigger-](#page-239-0)

**[SWS\_CM\_10174] Mix of signal-based and SOME/IP communication** d A combination of signal-based network binding and SOME/IP network binding shall be possible in a way to support the reception of a mix of signal-based communication and SOME/IP communication within a single UDP datagram or a single TCP stream on one UDP/TCP socket. Such a mix can occur when using [\[16\]](#page-7-17) with enabled PDU-header option on the

<span id="page-90-4"></span>**[SWS\_CM\_11000]** d The DDS network binding shall comply with the DDS Minimum Profile defined in [\[17\]](#page-7-18), the DDS Wire Interoperability protocol (RTPS) defined in [\[18\]](#page-8-1), and the DDS-XTYPES Minimal Programming Interface and Network Interoperability

<span id="page-90-2"></span>**[SWS\_CM\_11001] Mapping of OfferService method** d When instructed to offer a

• [\[SWS\\_CM\\_11002\]](#page-91-0) It shall assign a DDS DomainParticipant to the Service In-

• [\[SWS\\_CM\\_11003\]](#page-91-1) It shall assign a DDS Topic and a DDS DataWriter to every [VariableDataPrototype](#page-272-3) defined in the [ServiceInterface](#page-255-0) in the role

• [\[SWS\\_CM\\_11029\]](#page-92-0) It shall assign a DDS Request Topic and a DDS Reply Topic, and create their corresponding DDS DataWriter and DataReader, to provide access to all [ClientServerOperation](#page-224-0)s defined in the [ServiceInterface](#page-255-0) the

• [\[SWS\\_CM\\_11030\]](#page-92-1) It shall assing a DDS Topic and a DDS DataWriter to every [Field](#page-238-1) defined in the [ServiceInterface](#page-255-0) in the role [field](#page-255-2) with its [hasNoti-](#page-238-2)

• [\[SWS\\_CM\\_11031\]](#page-93-1) It shall assign a DDS Request Topic and a DDS Reply Topic, and create their corresponding DDS DataWriter and DDS DataReader, to provide access to all the [Field](#page-238-1)s defined in the [ServiceInterface](#page-255-0) in the role [field](#page-255-2)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Service, the DDS Binding shall perform the following operations:

the specifications of the AUTOSAR Classic Platform.

sender side. c*[\(RS\\_CM\\_00204\)](#page-17-0)*

<span id="page-90-0"></span>**7.4.3 DDS Network binding**

<span id="page-90-1"></span>**7.4.3.1 Service Discovery**

stance.

[event](#page-255-1).

91 of 302

role [method](#page-255-3).

[fier](#page-238-2) attribute set to true.

Profiles defined in [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204\)](#page-17-0)*

<span id="page-90-3"></span>[ing](#page-239-0)s is defined in the chapter "Signal-based communication" in [\[6\]](#page-7-7).

with [hasGetter](#page-238-3) and/or [hasSetter](#page-238-4) attributes set to true via getter/setter invo-

• [\[SWS\\_CM\\_11004\]](#page-93-0) It shall add the Service and Service Instance IDs to the DDS

<span id="page-91-0"></span>**[SWS\_CM\_11002] Assigning a DDS DomainParticipant to a Service Instance** d The DDS Binding shall assign a DDS DomainParticipant to every Service Instance. The configuration of the DomainParticipant is described in the

• The Domain ID of the DomainParticipant shall be derived from the Manifest, where the [DdsProvidedServiceInstance](#page-232-0) element defines the [domainId](#page-234-0).

• The QoS Profile of the DomainParticipant shall be derived from the Manifest, where the [DdsProvidedServiceInstance](#page-232-0) element defines the [qosProfile](#page-233-0).

. If the search is successful, the binding shall assign the DomainParticipant

; otherwise, the binding shall create a new DomainParticipant

Before creating a new DomainParticipant, the DDS binding shall first look for existing DomainParticipants in the current process that match the configuration criteria speci-

Once the DomainParticipant is available to the Service Instance, the binding implementation shall create a DDS Publisher and a DDS Subscriber to enclose all DataWriters and DataWriters associated with the Instance. The Partition QoS of both the DDS

**<svcId>** is the Service Id derived from the Manifest, where the [DdsServiceInter-](#page-234-1)

**<svcInId>** is the Instance Id derived from the Manifest, where the [DdsProvided-](#page-232-0)

Publisher and Subscriber objects may be reused across events and other resources provided by the Service Instance; therefore, they shall not be removed until the enclos-

**[SWS\_CM\_11003] Assigning a DDS Topic and a DDS DataWriter to every Event in the ServiceInterface** d The DDS binding shall assign a DDS Topic to every [event](#page-255-1) in the [ServiceInterface](#page-255-0) according to the mapping rules specified in

<span id="page-91-2"></span><sup>3</sup>The DDS APIs that provide the ability to find existing DomainParticipants search in the scope of the

<span id="page-91-3"></span><sup>4</sup>The rules specified in this binding ensure the creation of only one DomainParticipant for a given

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

according to the desired configuration and assign it to the Service.

"ara.com://services/<svcId>\_<svcInId>"

<span id="page-91-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101\)](#page-13-0)*

ing DomainParticipant is destroyed.

Domain and set of QoS settings ([qosProfile](#page-233-0)).

Publisher and DDS Subscriber shall contain the following partition name:

[faceDeployment](#page-234-1) element defines the [serviceInterfaceId](#page-235-1).

[ServiceInstance](#page-232-0) element defines the [serviceInstanceId](#page-233-1).

address space of the current process—only local DomainParticipants may be reused.

DomainParticipant's USER\_DATA QoS Policy.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101\)](#page-13-0)*

cation.

fied above[3](#page-91-2)

Where:

92 of 302

found to the Service[4](#page-91-3)

TPS\_ManifestSpecification:

[\[SWS\\_CM\\_11015\]](#page-98-3). Since these DDS Topics may already be available in the Domain-Participant assigned to the Service Instance (e.g., because a different Service Instance assigned to the same DomainParticipant may have created them), the service shall first look for existing Topics in the DomainParticipant matching the required criteria. If the search is unsuccessful, the DomainParticipant shall create a new DDS Topic to repre-

Once all DDS Topics representing the [event](#page-255-1)s in the [ServiceInterface](#page-255-0) are ready for use, the DomainParticipant assigned to the Service Instance shall create one DDS DataWriter of the equivalent Topic per [event](#page-255-1) using the DDS Publisher created in [\[SWS\\_CM\\_11002\]](#page-91-0). The DataWriter shall be configured according to the [qosProfile](#page-233-0)

Topic objects may be reused across service instances; therefore, they shall not be removed until the enclosing DomainParticipant is destroyed. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_11029] Assigning a DDS Request and Reply Topic, and DataWriters and DataReaders, to the Methods in the ServiceInterface** d The DDS binding shall instantiate a DDS Service [\[20\]](#page-8-3) to handle requests to all the [method](#page-255-3)s in the [Servi-](#page-255-0)

In practice, this implies assigning a DDS Request Topic and a DDS Reply Topic to the DDS Service that handles those method calls according to the mapping rules specified in [\[SWS\\_CM\\_11100\]](#page-104-2). Since these DDS Topics may already be available in the DomainParticipant assigned to the Service Instance (e.g., because a different Service Instance assigned to the same DomainParticipant may have created them), the service shall first look for existing Topics in the DomainParticipant matching the required criteria. If the search is unsuccessful, the DomainParticipant shall create new DDS Request and Reply Topics to represent the DDS Service as specified in [\[SWS\\_CM\\_11100\]](#page-104-2).

Once the corresponding DDS Request and Reply Topics are ready for use, the Do-

quests using the DDS Subscriber created in [\[SWS\\_CM\\_11002\]](#page-91-0).

• [\[SWS\\_CM\\_11106\]](#page-110-2) A DDS DataReader of the DDS Request Topic to handle re-

• [\[SWS\\_CM\\_11107\]](#page-111-0) A DDS DataWriter of the DDS Reply Topic to handle replies

Topic objects may be reused across service instances; therefore, they shall not be removed until the enclosing DomainParticipant is destroyed. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101\)](#page-13-0)* The handling of method calls with DDS is specified

**[SWS\_CM\_11030] Assigning a DDS Topic and a DDS DataWriter to every Field in the ServiceInterface with its hasNotifier attribute equal to true** d The DDS binding shall assign a DDS Topic to every [field](#page-255-2) in the [ServiceInterface](#page-255-0) with its [hasNotifier](#page-238-2) attribute set to true according to the mapping rules specified in

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

mainParticipant assigned to the Service Instance shall create:

using the DDS Publisher created in [\[SWS\\_CM\\_11002\]](#page-91-0).

sent the [event](#page-255-1) as defined in [\[SWS\\_CM\\_11015\]](#page-98-3).

specified in the associated [DdsEventQosProps](#page-231-0).

<span id="page-92-0"></span>*[RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101\)](#page-13-0)*

[ceInterface](#page-255-0).

<span id="page-92-1"></span>in [7.4.3.3.](#page-104-0)

93 of 302

[\[SWS\\_CM\\_11130\]](#page-114-1). Since these DDS Topics may already be available in the Domain-Participant assigned to the Service Instance (e.g., because a different Service Instance assigned to the same DomainParticipant may have created them), the service shall first look for existing Topics in the DomainParticipant matching the required criteria. If the search is unsuccessful, the DomainParticipant shall create a new DDS Topic to repre-

Once all DDS Topics representing the [field](#page-255-2)s in the [ServiceInterface](#page-255-0) are ready for use, the DomainParticipant assigned to the Service Instance shall create one DDS DataWriter of the equivalent Topic per [field](#page-255-2) with the [hasNotifier](#page-238-2) attribute set to true using the DDS Publisher created in [\[SWS\\_CM\\_11002\]](#page-91-0). The DataWriter shall be configured according to the [qosProfile](#page-233-0) specified in the associated [DdsField-](#page-231-1)

Topic objects may be reused across service instances; therefore, they shall not be removed until the enclosing DomainParticipant is destroyed. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_11031] Assigning a DDS Request and Reply Topic, and DataWriters and DataReaders, to the Field Getters/Setters in the ServiceInterface** d The DDS binding shall instantiate a DDS Service [\[20\]](#page-8-3) to handle get/set requests to all the [field](#page-255-2)s

In practice, this implies assigning a DDS Request Topic and a DDS Reply Topic to the DDS Service according to the mapping rules specified in [\[SWS\\_CM\\_11144\]](#page-117-0). Since these DDS Topics may already be available in the DomainParticipant assigned to the Service Instance (e.g., because a different Service Instance assigned to the same DomainParticipant may have created them), the service shall first look for existing Topics in the DomainParticipant matching the required criteria. If the search is unsuccessful, the DomainParticipant shall create new DDS Request and Reply Topics to represent

Once the corresponding DDS Request and Reply Topics are ready for use, the Do-

quests using the DDS Subscriber created in [\[SWS\\_CM\\_11002\]](#page-91-0).

• [\[SWS\\_CM\\_11149\]](#page-122-0) A DDS DataReader of the DDS Request Topic to handle re-

• [\[SWS\\_CM\\_11150\]](#page-122-1) A DDS DataWriter of the DDS Reply Topic to handle replies

Topic objects may be reused across service instances; therefore, they shall not be removed until the enclosing DomainParticipant is destroyed. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101\)](#page-13-0)* The handling of fields with DDS is specified in sec-

**[SWS\_CM\_11004] Adding Service and Service Instance IDs to the DDS Domain-Participant's USER\_DATA QoS Policy** d The binding implementation shall configure

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

in the [ServiceInterface](#page-255-0) with [hasGetter](#page-238-3) and/or [hasSetter](#page-238-4) set to true.

sent the [field](#page-255-2) as defined in [\[SWS\\_CM\\_11130\]](#page-114-1).

the DDS Service as specified in [\[SWS\\_CM\\_11144\]](#page-117-0).

mainParticipant assigned to the Service Instance shall create:

using the DDS Publisher created in [\[SWS\\_CM\\_11002\]](#page-91-0).

[QosProps](#page-231-1).

<span id="page-93-0"></span>tion [7.4.3.4.](#page-114-0)

94 of 302

<span id="page-93-1"></span>*[RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101\)](#page-13-0)*

the USER\_DATA QoS Policy of the DDS DomainParticipant associated with the Service Instance to propagate the Service and Instance IDs using the native DDS discovery mechanisms defined in [\[18\]](#page-8-1). The USER\_DATA QoS Policy appends a user-defined value to the DomainParticipant's discovery messages. This information shall be used by ara::com Clients and DDS native applications to identify a DomainParticipant as an

Service and Service Instance IDs shall be encoded in the USER\_DATA QoS Policy in

**<svcId>** is the Service Id derived from the Manifest, where the [DdsServiceInter-](#page-234-1)

**<svcInId>** is the Instance Id derived from the Manifest, where the [DdsProvided-](#page-232-0)

Because a DomainParticipant may be associated with one or more Service Instances, the syntax specified above allows appending one or more <svcId>\_<svcInId> pairs

• If USER\_DATA QoS is empty, the binding implementation shall set it to

• Else, if USER\_DATA QoS is not empty, the binding implementation shall append the Service Id and Instance Id to the current value preceded by an ampersand

**[SWS\_CM\_11005] Mapping of StopOfferService method** d When instructed to stop

• It shall remove the appropriate Service and Instance IDs from the USER\_DATA QoS Policy of the DDS DomainParticipant assigned to the Service Instance.

• It shall remove all DDS DataWriters associated with [event](#page-255-1)s in the [ServiceIn-](#page-255-0)

• It shall remove all DDS DataWriters and DataReaders associated with the [ClientServerOperation](#page-224-0)s defined in the role [method](#page-255-3) created in previous

• It shall remove all DDS DataWriters associated with [field](#page-255-2)s in the [ServiceIn](#page-255-0)[terface](#page-255-0) with their [hasNotifier](#page-238-2) attribute set to true created in previous calls

• It shall remove all DDS DataWriters and DataReaders associated with the [field](#page-255-2)s in the [ServiceInterface](#page-255-0) with [hasGetter](#page-238-3) and/or [hasSetter](#page-238-4) attributes set to true created in previous calls to the OfferService() method.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[terface](#page-255-0) created in previous calls to the OfferService() method.

offering a Service, the DDS Binding shall perform the following operations:

"ara::com DomainParticipant" that provides one or more Service Instances.

"ara.com://services/<svcId>\_<svcInId>[&<svcId>\_<svcInId>]\*"

[faceDeployment](#page-234-1) element defines the [serviceInterfaceId](#page-235-1).

[ServiceInstance](#page-232-0) element defines the [serviceInstanceId](#page-233-1).

"ara.com://services/<svcId>\_<svcInId>".

symbol (i.e., "&<svcId>\_<svcInId>").

<span id="page-94-0"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101\)](#page-13-0)*

calls to the OfferService() method.

to the OfferService() method.

string format according to the following pattern:

Where:

95 of 302

to the USER\_DATA QoS:

<span id="page-95-0"></span>**[SWS\_CM\_11006] Mapping of FindService method** d When instructed to find remote

DDS binding shall create a new one as specified in [\[SWS\\_CM\\_11008\]](#page-95-2).

• [\[SWS\\_CM\\_11007\]](#page-95-1) It shall look for an existing DDS DomainParticipant capable of finding remote Services Instances. If such DomainParticipant does not exist, the

• [\[SWS\\_CM\\_11009\]](#page-95-3) It shall iterate the list of discovered remote DomainParticipants and look for those associated to Service Instances that match the filter

• It shall return a HandleType object for every Service Instance that matches the filter criteria. The Handle object shall contain a reference to both the Domain-Participant that was used in the discovery phase and the DDS Publisher and Subscriber created to match the partition of the remote service instance (see [\[SWS\\_CM\\_11009\]](#page-95-3)), so that they can be used to create the appropriate DataWrit-

**[SWS\_CM\_11007] Finding a DDS DomainParticipant suitable for performing client-side operations** d The DDS binding shall provide client-side methods with a DDS DomainParticipant capable of discovering and communicating with remote DDS DomainParticipants assigned to the requested Service Instance(s). The configuration

• The Domain ID of the DomainParticipant shall be derived from the Manifest, where the [DdsRequiredServiceInstance](#page-233-2) element defines the [domainId](#page-234-0).

• The QoS Profile of the DomainParticipant shall be derived from the Manifest, where the [DdsRequiredServiceInstance](#page-233-2) element defines the [qosProfile](#page-233-0).

<span id="page-95-2"></span>**[SWS\_CM\_11008] Creating a DDS DomainParticipant suitable for performing client-side operations** d To create a DomainParticipant capable of discovering and communicating with remote DDS DomainParticipants assigned to Service Instances, the binding implementation shall use the configuration parameters in the TPS\_ManifestSpecification described in [\[SWS\\_CM\\_11007\]](#page-95-1). c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_11009] Discovering remote Service Instances through DDS Domain-Participants** d DDS DomainParticipants created or retrieved in the context of Service Discoverty are responsible for discovering remote DomainParticipants assigned

To retrieve the list of discovered Service Instances, the DDS binding shall iterate first the list of remote DomainParticipants the DomainParticipant has discovered so far. This shall be done by calling read() on the DomainParticipant's built-in DataReader

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Services, the DDS Binding shall perform the following operations:

ers and DataReaders to handle remote communication.

of the DomainParticipant is described in the TPS\_ManifestSpecification:

criteria specified in the FindService() call.

<span id="page-95-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102\)](#page-13-1)*

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102\)](#page-13-1)*

<span id="page-95-3"></span>*[RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102\)](#page-13-1)*

to ara::com Service Instances.

96 of 302

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00105\)](#page-13-2)*

for the DCPSParticipant Topic. DCPSParticipant is a standard DDS Topic defined in [\[18\]](#page-8-1) that DomainParticipants use to inform other DomainParticipants of their presence in the network. Among other things, DCPSParticipant Topics propagate the DomainParticipant's USER\_DATA QoS Policy; therefore, these messages provide all the necessary information to identify remote DomainParticipants associated with

The DDS binding shall analyze the content of the USER\_DATA QoS of each remote DomainParticipant and check whether they are associated with Service Instances match-

If [requiredServiceInstanceId](#page-234-2) is set to "ANY", the binding shall return a new handle for each service instance found in remote DomainParticipants' USER\_DATA

Else, if [requiredServiceInstanceId](#page-234-2) is set to any value other than "ANY", the binding shall return a new handle for every service instance found in remote Domain-

Before returning new handles, the binding implementation shall ensure that the DomainParticipant used in the discovery phase has one DDS Publisher and one DDS

of both DDS Publisher and DDS Subscriber shall contain the following partition name to match the partition in which the DataReaders and DataWriters associated with the

If the binding implementation does not find a DDS Publisher with the aforementioned requirements, it shall create a new one and configure the Publisher's Partition QoS with the partition name defined above. Likewise, if it does not find a DDS Subscriber with

Publisher and Subscriber objects may be reused across proxies associated with a remote service instance; therefore, they shall not be removed until the enclosing Do-

<span id="page-96-1"></span><span id="page-96-0"></span><sup>5</sup>These Publishers and Subscribers will be used to enclose all the DDS DataWriters and DataReaders, respectively, that will handle communication with the corresponding remote service instance's DDS

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

remote service instance are operating (in consonance with [\[SWS\\_CM\\_11002\]](#page-91-0)):

those requirements, it shall create a new one and configure it accordingly.

Participants' USER\_DATA QoS according to the following pattern:

Subscriber per service instance found matching the filter criteria[5](#page-96-1)

**<reqSvcInId>** is the corresponding [requiredServiceInstanceId](#page-234-2).

"ara.com://services/.\*<svcId>\_<reqSvcInId>.\*"

**<svcId>** is the corresponding [serviceInterfaceId](#page-235-1).

"ara.com://services/<svcId>\_<reqSvcInId>"

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102\)](#page-13-1)*

mainParticipant is destroyed.

DataReaders and DataWriters.

97 of 302

ara::com Service Instances.

ing the following criteria:

Where:

QoS according to the following pattern:

"ara.com://services/.\*<svcId>.\*"

AUTOSAR AP Release 18-10

. The Partition QoS

**[SWS\_CM\_11010] Mapping of StartFindService method** d When instructed to start a continuous service search, the DDS Binding shall perform the following operations:

DDS binding shall create it as specified in [\[SWS\\_CM\\_11008\]](#page-95-2).

NOT\_ALIVE\_NO\_WRITERS).

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102\)](#page-13-1)*

new DomainParticipant is discovered.

<span id="page-97-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102\)](#page-13-1)*

events:

mainParticipant.

to the specified instructions:

further action.

98 of 302

• [\[SWS\\_CM\\_11007\]](#page-95-1) It shall look for an existing DDS DomainParticipant capable of finding remote Service Instances. If such DomainParticipant does not exist, the

• [\[SWS\\_CM\\_11011\]](#page-97-0) It shall define a DDS BuiltinParticipantListener capable of calling the given FindServiceHandler upon the occurrence of any of the following

1. A remote DomainParticipant assigned to a matching Service is discovered.

2. A remote DomainParticipant assigned to a matching Service does not contain the service anymore (i.e., any time a remote DomainParticipant stopped offering a matching Service by removing it from its USER\_DATA QoS).

3. A remote DomainParticipant assigned to a matching Service ceases to exist (i.e., the instance state is either NOT\_ALIVE\_DISPOSED or

• [\[SWS\\_CM\\_11012\]](#page-97-1) It shall bind the defined BuiltinParticipantListener to the Do-

<span id="page-97-0"></span>**[SWS\_CM\_11011] Defining a DDS BuiltinParticipantListener** d The DDS Binding implementation shall define a BuiltinParticipantListener class to handle notifications whenever a remote DomainParticipant is discovered. This class shall derive from the standard DataReaderListener class [\[17\]](#page-7-18), specifying that the data type of the samples to be handled is ParticipantBuiltinTopicData—the data type associated with the built-in DataReader for samples of DCPSParticipant Topic [\[18\]](#page-8-1).

BuiltinParticipantListener shall implement the following methods according

• A Constructor that takes as a parameter references to a FindServiceHandler and a [requiredServiceInstanceId](#page-234-2). These references shall be stored in member variables so that they can be used by subsequent executions of on\_data\_available()—which is the method the listener calls every time a

• An on\_data\_available() method that calls FindServiceHandler using the value of the member variable [requiredServiceInstanceId](#page-234-2). If the returned ServiceHandleContainer contains more than one element, on\_data\_available() shall invoke FindServiceHandler and pass the container as a parameter; otherwise the method shall return and perform no

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**[SWS\_CM\_11012] Binding a BuiltinParticipantListener to a DDS DomainParticipant** d To bind a BuiltinParticipantListener to a DDS DomainParticipant, the DDS binding implementation shall create a new BuiltinParticipantListener object (see [\[SWS\\_CM\\_11011\]](#page-97-0)) passing FindServiceHandler and [requiredSer](#page-234-2)[viceInstanceId](#page-234-2) to the listener's constructor. Then service shall then bind the newly created listener to the DomainParticipant using the set\_listener() method with

The BuiltinParticipantListener shall be removed when the enclosing DomainParticipant

**[SWS\_CM\_11013] Mapping of StopFindService method** d When instructed to stop a continuous service search initiated by a previous call to StartFindService(), the

• [\[SWS\\_CM\\_11007\]](#page-95-1) It shall look for an existing DDS DomainParticipant capable of finding remote Service Instances. If such DomainParticipant does not exist,

• [\[SWS\\_CM\\_11014\]](#page-98-2) It shall unbind the BuiltinParticipantListener from

.

**[SWS\_CM\_11014] Unbinding a BuiltinParticipantListener from a DDS Domain-Participant** d When instructed to unbind a BuiltinParticipantListener from a DDS DomainParticipant, the DDS binding implementation service shall invoke the DomainParticipant's set\_listener() method to disable the listener. In that case, set\_listener() shall be called with StatusMask = STATUS\_MASK\_NONE.

<span id="page-98-3"></span>**[SWS\_CM\_11015] Mapping Events to DDS Topics** d The DDS binding shall map every [VariableDataPrototype](#page-272-3) defined in the [ServiceInterface](#page-255-0) in the role [event](#page-255-1)

• The Topic Name shall be derived from the Manifest, where the [DdsEventDe-](#page-230-1)

• The Topic Data Type shall be defined as specified in [\[SWS\\_CM\\_11008\]](#page-95-2), and shall

<span id="page-98-4"></span><sup>6</sup>Note that the syntax of set\_listener() and StatusMask is described in terms of the DDS Platform-Independent Model specified in [\[17\]](#page-7-18). Different Platform-Specific Mappings, such as the DDS-

<span id="page-98-5"></span><sup>7</sup>Note that with the behavior specified for FindService() and StartFindService()—the only methods capable of creating DomainParticipants—guarantees that the DomainParticipant used by sub-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

to a DDS Topic. The equivalent DDS Topic shall be configured as follows:

CPP-PSM specified in [\[21\]](#page-8-4), map these concepts into more language-friendly constructs.

sequent calls to StartFindService() and StopFindService() will be the same.

[ployment](#page-230-1) element defines the [topicName](#page-230-2).

be registered under the equivalent data type's name.

StopFindService() shall return and perform no further action.

.

StatusMask = DATA\_AVAILABLE\_STATUS[6](#page-98-4)

DDS Binding shall perform the following operations:

the retrieved DDS DomainParticipant[7](#page-98-5)

<span id="page-98-2"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200\)](#page-14-0)*

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200\)](#page-14-0)*

<span id="page-98-0"></span>**7.4.3.2 Handling Events**

99 of 302

<span id="page-98-1"></span>is destroyed. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102\)](#page-13-1)*

<span id="page-99-1"></span>**[SWS\_CM\_11016] DDS Topic data type definition** d The data type of a DDS Topic representing an Event shall be constructed according to the following IDL definition[8](#page-99-3)

**instance\_id** is a @key member of the type, which identifies all samples with the

**data** is a reference (per language mapping of the @external annotation) to the ac-

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201\)](#page-14-1)* The DDS serialization rules are explained in sec-

**[SWS\_CM\_11017] Mapping of Send method** d When instructed to send an event message, the DDS Binding shall construct a new sample of the equivalent DDS Topic

• The Instance Id field (instance\_id) shall be derived from the Manifest, where the [DdsProvidedServiceInstance](#page-232-0) element defines the [serviceInstan-](#page-233-1)

• The Data field (data) shall point to the data input parameter of the Send()

That sample shall be then passed as a parameter to the write() method of the DDS DataWriter associated with the [event](#page-255-1), which shall serialize the sample and publish it over DDS according to the DDS serialization rules. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201\)](#page-14-1)*

**[SWS\_CM\_11018] Mapping of Subscribe method** d When instructed to create a sub-

• [\[SWS\\_CM\\_11019\]](#page-100-0) It shall create a DDS DataReader to handle the subscription

• It shall save the value of policy in a member variable for subsequent calls to

<span id="page-99-3"></span><sup>8</sup>DDS types are often defined in OMG IDL [\[22\]](#page-8-5), which provides a standard language-independent format to represent data types and interfaces. Even though we use IDL throughout the specification to define data types, the use of IDL to is not mandated (i.e., a compliant implementation could choose to hand-craft these types, run code generation from an equivalent XML syntax, or run vendor-specific

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

scription to an event, the DDS binding shall perform the following operations:

using the DDS Subscriber created for the proxy in [\[SWS\\_CM\\_11009\]](#page-95-3).

tual value of the [event](#page-255-1), which shall be constructed and encoded according to

**<eventTypeName>** is the [Cpp Implementation Data Type symbol](#page-173-3)

same instance\_id as samples of the same Topic Instance.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201\)](#page-14-1)*

<sup>4</sup> };

<span id="page-99-2"></span>tion [7.4.3.5.](#page-126-0)

[ceId](#page-233-1).

method.

Update().

100 of 302

mechanisms to generate the actual data types).

Where:

<sup>1</sup> struct <eventTypeName>EventType { <sup>2</sup> @key uint16 instance\_id;

the DDS serialization rules.

data type (see [\[SWS\\_CM\\_11016\]](#page-99-1)) as follows:

<span id="page-99-0"></span>The DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

<sup>3</sup> @external <eventTypeName> data;

AUTOSAR AP Release 18-10

:

• It shall create a SampleContainer (see [\[SWS\\_CM\\_00307\]](#page-157-1)) in a member vari-

<span id="page-100-0"></span>**[SWS\_CM\_11019] Creating a DDS DataReader for event subscription** d The DDS binding shall create a DDS DataReader for the Topic associated with the [event](#page-255-1) (see [\[SWS\\_CM\\_11015\]](#page-98-3)). To ensure the proxy communicates only with the service instance it is bound to, the binding implementation shall use the DDS Subscriber created in [\[SWS\\_CM\\_11009\]](#page-95-3) (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") to create the DataReader.

• DataReaderQos shall be set as specified in the Manifest, where the [DdsEven](#page-231-0)[tQosProps](#page-231-0) element defines the [qosProfile](#page-233-0) that shall be used. To configure the DataReader's cache size according to the cacheSize specified in the Subscribe() method call, the value of the DataReader's HISTORY QoS specified

• Listener shall be an instance of the DataReaderListener class specified in

**[SWS\_CM\_11020] Defining a DDS DataReaderListener** d The DDS Binding implementation shall define a DataReaderListener class capable of handling notifications when a new sample is received and/or when the matched status of the subscription changes. This class shall derive from the standard DataReaderListener class [\[17\]](#page-7-18), specifying that the samples to be handled are of the Topic data type specified in

The DataReaderListener shall implement the following methods according to the

• A Constructor that initializes two member variables that hold references to an EventReceiveHandler and a SubscriptionStateChangeHandler.

• An on\_data\_available() method that calls the EventReceiveHandler if it

• An on\_subscription\_matched() method that calls GetSubscription-State() and passes the resulting SubscriptionState to Subscription-

• A set\_event\_receive\_handler() method that takes as an input parameter a reference to an EventReceiveHandler and updates the member variable

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

has been set and there are valid samples in the DataReader's cache.

able to store references to the DataReader's internal cache.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00103\)](#page-13-3)*

[\[SWS\\_CM\\_11020\]](#page-100-1).

[\[SWS\\_CM\\_11016\]](#page-99-1).

specified instructions:

101 of 302

<span id="page-100-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00103\)](#page-13-3)*

The DataReader shall be configured as follows:

in [qosProfile](#page-233-0) shall be overridden as follows:

**–** history.depth = <cacheSize>

StateChangeHandler if it has been set.

• StatusMask shall be set to STATUS\_MASK\_NONE.

**–** history.kind = KEEP\_LAST\_HISTORY\_QOS

holding a reference to an EventReceiveHandler to point to the input parame-

• A set\_subscription\_state\_change\_handler() method that takes as an input parameter a reference to a SubscriptionStateChangeHandler and updates the member variable holding a reference to a SubscriptionState-

**[SWS\_CM\_11021] Mapping of Unsubscribe method** d When instructed to unsubscribe from a service event, the DDS binding shall call the Cleanup() method and delete the DataReader associated with the [event](#page-255-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00104\)](#page-13-4)*

<span id="page-101-1"></span>**[SWS\_CM\_11022] Mapping of GetSubscriptionState method** d When instructed to provide the subscription state, the DDS binding shall check if the DataReader associ-

• If it does exist, the binding shall call the DataReader's

**–** If the total\_count attribute of the resulting SubscriptionMatched-Status is greater than zero, GetSubscriptionState() shall return

**–** Otherwise, it shall return SubscriptionState = kSubscription-

• Else, if it does not exist—which indicates that either Subscribe() has never invoked or Unsubscribe() has been called before— GetSubscriptionState() shall return SubscriptionState = kNot-

<span id="page-101-2"></span>**[SWS\_CM\_11023] Mapping of Update method** d When instructed to update, the DDS binding shall evaluate the value of member variable that indicates whether the subscrip-

• If policy = kLastN, the method shall perform a take() on the DataReader.

• If policy = kNewestN, the method shall perform a read() on the

After calling read() or take(), the binding implementation shall clear the Sample-Container and populate it with references to every valid sample in the DataReader's cache. If the Update() call includes a FilterFunction, the binding implementation shall only populate the SampleContainer with references to samples for which the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion was created with kLastN or kNewestN EventCacheUpdatePolicy.

get\_subscription\_matched\_status() method next.

SubscriptionState = kSubscribed.

ChangeHandler to point to the input parameter.

<span id="page-101-0"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00103\)](#page-13-3)*

ated with the subscription exists:

Pending.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00106\)](#page-13-5)*

FilterFunction has returned true.

<span id="page-101-3"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00202\)](#page-15-0)*

Subscribed.

DataReader.

102 of 302

ter.

**[SWS\_CM\_11024] Mapping of GetCachedSamples method** d When instructed to return the cached samples, the binding implementation shall return a constant reference to the SampleContainer member variable with references to the DataReader's

<span id="page-102-0"></span>**[SWS\_CM\_11025] Mapping of SetReceiveHandler method** d When instructed to register an EventReceiveHandler, the binding implementation shall perform the

• It shall get a reference to the DataReader's listener using the get\_listener()

• It shall use the set\_event\_receive\_handler() method to instruct the listener to invoke the new EventReceiveHandler whenever there is data avail-

• It shall update the DataReader's listener by calling set\_listener() with lis-

DATA\_AVAILABLE\_STATUS, set it to DATA\_AVAILABLE\_STATUS.

DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

**[SWS\_CM\_11026] Mapping of UnsetReceiveHandler method** d When instructed to unregister an EventReceiveHandler, the binding implementation shall perform the

• It shall get a reference to the DataReader's listener using the get\_listener()

• It shall use the set\_event\_receive\_handler() method to unset the internal

• It shall update the DataReader's listener by calling set\_listener() with lis-

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or

**–** If the original value of StatusMask was SUBSCRIP-TION\_MATCHED\_STATUS, set it to SUBSCRIPTION\_MATCHED\_STATUS.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

EventReceiveHandler that is called whenever there is data available.

tener equal to the new listener object and StatusMask set as follows:

DATA\_AVAILABLE\_STATUS, set it to STATUS\_MASK\_NONE.

— AUTOSAR CONFIDENTIAL —

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or

**–** If the original value of StatusMask was SUBSCRIPTION\_MATCHED\_STATUS, set it to

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

tener equal to the new listener object and StatusMask set as follows:

cache. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00202\)](#page-15-0)*

<span id="page-102-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00203\)](#page-16-0)*

following operations:

method.

103 of 302

following operations:

method.

able.

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS, set

<span id="page-103-0"></span>**[SWS\_CM\_11027] Mapping of SetSubscriptionStateHandler method** d When instructed to register a SubscriptionStateChangeHandler, the binding implemen-

• It shall get a reference to the DataReader's listener using the get\_listener()

• It shall use the set\_subscription\_state\_change\_handler() method to instruct the listener to invoke the new SubscriptionStateChangeHandler

• It shall update the DataReader's listener by calling set\_listener() with lis-

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or SUBSCRIPTION\_MATCHED\_STATUS, set it to SUBSCRIP-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS, set it to DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS.

**[SWS\_CM\_11028] Mapping of UnsetSubscriptionStateHandler method** d When instructed to unregister a SubscriptionStateChangeHandler, the binding imple-

• It shall get a reference to the DataReader's listener using the get\_listener()

• It shall use the set\_subscription\_state\_change\_handler() method to instruct the listener to unset the internal SubscriptionStateChangeHandler that is called whenever there is a change in the SubscriptionMatchedSta-

• It shall update the DataReader's listener by calling set\_listener() with lis-

**–** If the original value of StatusMask was STATUS\_MASK\_NONE or SUB-

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS, set it

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tener equal to the new listener object and StatusMask set as follows:

SCRIPTION\_MATCHED\_STATUS, set it to STATUS\_MASK\_NONE.

— AUTOSAR CONFIDENTIAL —

whenever there is a change in the SubscriptionMatchedStatus.

tener equal to the new listener object and StatusMask set as follows:

it to SUBSCRIPTION\_MATCHED\_STATUS.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00203\)](#page-16-0)*

method.

tation shall perform the following operations:

TION\_MATCHED\_STATUS.

mentation shall perform the following operations:

to DATA\_AVAILABLE\_STATUS.

<span id="page-103-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00106\)](#page-13-5)*

method.

tus.

104 of 302

**–** If the original value of StatusMask was DATA\_AVAILABLE\_STATUS|SUBSCRIPTION\_MATCHED\_STATUS, set

The RPC over DDS Specification (DDS-RPC) [\[20\]](#page-8-3) introduces the concept of DDS Services. These Services provide the mechanisms required to define and implement methods that can be invoked remotely by DDS "client" applications using the building blocks of the DDS data-centric publish-subscribe middleware [\[17\]](#page-7-18). In this section, we specify how to handle ara::com method calls over DDS by defining the appropriate

<span id="page-104-2"></span>**[SWS\_CM\_11100] Mapping Methods to DDS Service Methods and Topics** d Every [ServiceInterface](#page-255-0) containing one or more [ClientServerOperation](#page-224-0)s defined in the role [method](#page-255-3) shall have an associated DDS Service to enable ara::com Service Instances to offer those operations, and to enable client applications to invoke them. The equivalent DDS Service shall provide all of the [method](#page-255-3)s of the corresponding

DDS Services shall be constructed according to the Basic Service Mapping Profile of the RPC over DDS specification [\[20\]](#page-8-3), which assigns two DDS Topics to every DDS Service: a Request Topic and a Reply Topic. Thus, every [ServiceInterface](#page-255-0) containing one or more [ClientServerOperation](#page-224-0)s defined in the role [method](#page-255-3) shall trigger the

• The Request Topic Name shall be derived from the Manifest, where the [DdsR](#page-234-3)[pcServiceDeployment](#page-234-3) element associated with the methods defines the [re-](#page-234-4)

• The Request Topic Data Type shall be defined as specified in [\[SWS\\_CM\\_11101\]](#page-104-1),

• The Reply Topic Name shall be derived from the Manifest, where the [DdsRpc-](#page-234-3)[ServiceDeployment](#page-234-3) element associated with the methods defines the [reply-](#page-234-5)

• The Reply Topic Data Type shall be defined as specified in [\[SWS\\_CM\\_11102\]](#page-106-0),

**[SWS\_CM\_11101] DDS Service Request Topic data type definition** d As specified in section 7.5.1.1.6 of [\[20\]](#page-8-3), the Request Topic data type is a structure composed of a

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

mapping between ara::com service methods and DDS service methods.

The equivalent DDS Request Topic shall be configured as follows:

The equivalent DDS Reply Topic shall be configured as follows:

<span id="page-104-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

and shall be registered under the equivalent data type's name.

and shall be registered under the equivalent data type's name.

it to DATA\_AVAILABLE\_STATUS.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00106\)](#page-13-5)*

<span id="page-104-0"></span>**7.4.3.3 Handling Method Calls**

[ServiceInterface](#page-255-0).

creation of two equivalent DDS Topics.

[questTopicName](#page-234-4).

[TopicName](#page-234-5).

105 of 302

Request Header with metadata a Call Structure with data. The IDL definition of the

**dds::rpc::RequestHeader** is the standard Request Header defined in section

**<svcId>Method\_Call** is the union that holds the value of the input parameters of

dds::rpc::RequestHeader shall be constructed as specified in section 7.5.1.1.1 of [\[20\]](#page-8-3). On top of that, the binding implementation shall set instanceName (a member of the RequestHeader structure that specifies the DDS Service instance name) to a string representation of the [serviceInstanceId](#page-233-1) of the service instance that

<svcId>Method\_Call shall be constructed as specified in section 7.5.1.1.6 of [\[20\]](#page-8-3):

• The union shall have a default case of type dds::rpc::UnknownOperation (defined in section 7.5.1.1.1 of [\[20\]](#page-8-3)) for unsupported and unknown operations.

• The union shall have a case label for each [ClientServerOperation](#page-224-0) defined

**–** The integer value of the case label shall be a 32-bit hash of the [ClientServerOperation](#page-224-0)'s [shortName](#page-251-4). The binding implementation shall compute the hash as specified in section 7.5.1.1.2 of [\[20\]](#page-8-3). Representations of the service interface in OMG IDL [\[22\]](#page-8-5) shall define 32-bit signed integer constants (i.e., const int32 <svcId>Method\_<methodName>\_Hash; where <methodName> is the [shortName](#page-251-4) of the [ClientServerOperation](#page-224-0)) to simplify the represen-

**–** The member name for the case label shall be the [shortName](#page-251-4) of the

**–** The type for each case label shall be <svcId>Method\_<methodName>\_In, which shall be constructed as specified

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

• The name of the union shall be <svcId>Method\_Call.

• The union discriminator shall be a 32-bit signed integer.

in the [ServiceInterface](#page-255-0) with the role [method](#page-255-3), where:

tation of the union cases (see below).

in section 7.5.1.1.4 of [\[20\]](#page-8-3) (see below).

The IDL definition of the <svcId>Method\_Call union is the following:

[ClientServerOperation](#page-224-0).

the corresponding methods, according to the rules specified in section 7.5.1.1.6

Request Topic data type is the following: <sup>1</sup> struct <svcId>Method\_Request { <sup>2</sup> dds::rpc::RequestHeader header;

<sup>3</sup> <svcId>Method\_Call data;

7.5.1.1.1 of [\[20\]](#page-8-3).

of [\[20\]](#page-8-3).

provides the methods.

106 of 302

**<svcId>** is the corresponding [serviceInterfaceId](#page-235-1).

<sup>4</sup> };

Where:

<sup>1</sup> union <svcId>Method\_Call switch(int32) {

<sup>3</sup> dds::rpc::UnknownOperation unknownOp; <sup>4</sup> case <svcId>Method\_<method0Name>\_Hash:

<sup>6</sup> case <svcId>Method\_<method1Name>\_Hash:

<sup>9</sup> case <svcId>Method\_<methodNName>\_Hash:

<sup>1</sup> struct <svcId>Method\_<methodName>\_In {

<sup>2</sup> <ArgumentDataPrototype[0]>; <sup>3</sup> <ArgumentDataPrototype[1]>;

<sup>5</sup> <ArgumentDataPrototype[n]>;

Topic data type is the following:

<sup>1</sup> struct <svcId>Method\_Reply { <sup>2</sup> dds::rpc::ReplyHeader header; <sup>3</sup> <svcId>Method\_Return data;

**<svcId>** is the corresponding [serviceInterfaceId](#page-235-1).

to the rules specified in section 7.5.1.1.7 of [\[20\]](#page-8-3).

<sup>5</sup> <svcId>Method\_<method0Name>\_In <method0Name>;

<sup>7</sup> <svcId>Method\_<method1Name>\_In <method1Name>;

<sup>10</sup> <svcId>Method\_<methodNName>\_In <methodNName>;

sentation of <svcId>Method\_<methodName>\_In is the following:

As defined in section 7.5.1.1.4 of [\[20\]](#page-8-3), the <svcId>Method\_<methodName>\_In structure shall contain as members all the [ArgumentDataPrototype](#page-220-0)s of the [ClientServerOperation](#page-224-0) with [direction](#page-220-1) set to [in](#page-221-0) or [inout](#page-221-1). The IDL repre-

In accordance with [\[20\]](#page-8-3), for methods with no input parameters, the DDS binding shall generate a <svcId>Method\_<methodName>\_In structure with a single member named dummy of type dds::rpc::UnusedMember (see section 7.5.1.1.1 of [\[20\]](#page-8-3)).

The resulting Request Topic data type shall be encoded according to the DDS serialization rules. Unions, such as the <svcId>Method\_Call union, shall be serialized as specified in section 7.4.3.5 of [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_11102] DDS Service Reply Topic data type definition** d As specified in section 7.5.1.1.7 of [\[20\]](#page-8-3), the Reply Topic data type is a structure composed of a Reply Header with metadata and a Return Structure with data. The IDL definition of the Reply

**dds::rpc::ReplyHeader** is the standard Reply Header defined in section 7.5.1.1.1

**<svcId>Method\_Return** is the union that holds the return values (i.e., return values,

— AUTOSAR CONFIDENTIAL —

output parameter values, and/or errors) of the corresponding response, according

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-106-0"></span>*[RS\\_CM\\_00200\)](#page-14-0)* The DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

<sup>2</sup> default:

<sup>8</sup> // ...

<sup>4</sup> // ...

<sup>6</sup> };

<sup>4</sup> };

of [\[20\]](#page-8-3).

Where:

107 of 302

<sup>11</sup> };

dds::rpc::ReplyHeader shall be constructed as specified in section 7.5.1.1.1 of

<svcId>Method\_Return shall be constructed as specified in section 7.5.1.1.7 of

• The union shall have a default case of type dds::rpc::UnknownOperation (defined in section 7.5.1.1.1 of [\[20\]](#page-8-3)) for unsupported and unknown operations.

• The union shall have a case label for each [ClientServerOperation](#page-224-0) defined

**–** The integer value of the case label shall be a 32-bit hash of the [ClientServerOperation](#page-224-0)'s [shortName](#page-251-4). The binding implementation shall compute the hash as specified in section 7.5.1.1.2 of [\[20\]](#page-8-3). Representations of the service interface in OMG IDL [\[22\]](#page-8-5) shall define 32-bit signed integer constants (i.e., const int32 <svcId>Method\_<methodName>\_Hash; where <methodName> is the [shortName](#page-251-4) of the [ClientServerOperation](#page-224-0)) to simplify the represen-

**–** The member name for the case label shall be the [shortName](#page-251-4) of the

**–** The type for each case label shall be <svcId>Method\_<methodName>\_Result, which shall be constructed

• The name of the union shall be <svcId>Method\_Return.

in the [ServiceInterface](#page-255-0) with the role [method](#page-255-3), where:

as specified in section 7.5.1.1.4 of [\[20\]](#page-8-3) (see below).

The IDL definition of <svcId>Method\_Return is the following:

<sup>5</sup> <svcId>Method\_<method0Name>\_Result <method0Name>;

<sup>7</sup> <svcId>Method\_<method1Name>\_Result <method1Name>;

<sup>10</sup> <svcId>Method\_<methodNName>\_Result <methodNName>

• The union discriminator shall be a 32-bit signed integer.

As defined in section 7.5.1.1.5 of [\[20\]](#page-8-3), the <sv-

• The union shall have a case with label dds::RETCODE\_OK to represent a suc-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

cId>Method\_<methodName>\_Result union shall be constructed as follows:

<sup>1</sup> union <svcId>Method\_Return switch(int32) {

<sup>3</sup> dds::rpc::UnknownOperation unknownOp; <sup>4</sup> case <svcId>Method\_<method0Name>\_Hash:

<sup>6</sup> case <svcId>Method\_<method1Name>\_Hash:

<sup>9</sup> case <svcId>Method\_<methodNName>\_Hash:

<sup>2</sup> default:

<sup>8</sup> // ...

cessful return:

<sup>11</sup> };

108 of 302

tation of the union cases (see below).

[ClientServerOperation](#page-224-0).

• The union discriminator shall be a 32-bit signed integer.

[\[20\]](#page-8-3).

[\[20\]](#page-8-3):

**–** The value of RETCODE\_OK shall be 0x00, as specified in section 2.3.3 of

**–** The successful case shall have a single member named result of type

**–** The value of RETCODE\_ERROR shall be 0x01, as specified in section 2.3.3

**–** The error case shall have a single member named [\[error\]](#page-0-0) of type

The IDL representation of <svcId>Method\_<methodName>\_Result is the follow-

Lastly, as defined in section 7.5.1.1.5 of [\[20\]](#page-8-3), the <sv-

the [ClientServerOperation](#page-224-0) with [direction](#page-220-1) set to [out](#page-221-2) or [inout](#page-221-1).

• The structure shall contain as members all the [ArgumentDataPrototype](#page-220-0)s of

• The members of the structure representing [out](#page-221-2) and [inout](#page-221-1) arguments shall ap-

• For non-void methods, the structure shall include a last member named return\_ of the method's return type. If the method has an argument named return\_, the member shall be renamed according to the rules specified in section 7.5.1.1.5 of [\[20\]](#page-8-3). If the return type of the method is of ara::core::Result<ValueType,ErrorType> then the ValueType is con-

• If the method has no return value, no [out](#page-221-2), and no [inout](#page-221-1) arguments, the structure shall contain a single member named dummy of type dds::rpc::UnusedMember (in accordance with section 7.5.1.1.1 of [\[20\]](#page-8-3)).

The IDL representation of <svcId>Method\_<methodName>\_Out is the following:

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• The union shall also have a case with label dds::RETCODE\_ERROR to represent

<svcId>Method\_<methodName>\_Out (see below).

ara::core::ErrorCode (see [\[SWS\\_CM\\_10428\]](#page-56-2)).

<sup>1</sup> union <svcId>Method\_<methodName>\_Result switch(int32) {

cId>Method\_<methodName>\_Out structure be constructed as follows:

pear in the structure in the same order as they were declared.

<sup>3</sup> <svcId>Method\_<methodName>\_Out result;

the [ApApplicationError](#page-217-2) the method may return:

[\[17\]](#page-7-18).

of [\[17\]](#page-7-18).

<sup>2</sup> case dds::RETCODE\_OK:

<sup>4</sup> case dds::RETCODE\_ERROR:

sidered as <ReturnType>.

<sup>1</sup> struct <svcId>Method\_<methodName>\_Out {

<sup>2</sup> <ArgumentDataPrototype[0]>; <sup>3</sup> <ArgumentDataPrototype[1]>;

<sup>5</sup> <ArgumentDataPrototype[n]>; <sup>6</sup> [<ReturnType> return\_;]

<sup>4</sup> // ...

<sup>7</sup> };

109 of 302

<sup>5</sup> ara::core::ErrorCode error;

ing:

<sup>6</sup> };

The resulting Reply Topic data type shall be encoded according to the DDS serialization rules. Unions, such as the <svcId>Method\_<methodName>\_Result union,

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00200\)](#page-14-0)* The DDS serial-

**[SWS\_CM\_10431] Mapping of ara::core::ErrorCode** d A [ApApplicationError](#page-217-2)

**error\_domain\_value** is a 64-bit unsigned integer representing the [ApApplica-](#page-217-3)

**error\_code** is a 32-bit signed integer representing the [ApApplica-](#page-217-2)

**support\_data** is a 32-bit signed integer representing additional (ven-

**user\_message** is a variable length string representing a user message, which is represented on binding level as ara::core::ErrorCode::UserMessage().

ara::core::ErrorCode shall be serialized according to the DDS serialization rules.

<span id="page-109-1"></span>**[SWS\_CM\_11103] Creating a DataWriter to handle method requests on the client side** d The DDS binding shall create a DDS DataWriter for the Request Topic associated with the [method](#page-255-3)s of the [ServiceInterface](#page-255-0) (see [\[SWS\\_CM\\_11101\]](#page-104-1)) upon

To ensure the proxy communicates only with the service instance it is bound to, the binding implementation shall use the DDS Publisher created in [\[SWS\\_CM\\_11009\]](#page-95-3) (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

c*[\(RS\\_CM\\_00204\)](#page-17-0)* The DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

[tionErrorDomain](#page-217-3). [value](#page-217-4), to which the raised [ApApplicationError](#page-217-2) be-

[tionError](#page-217-2). [errorCode](#page-217-6), which is represented on binding level as

dor specific) support data, which is represented on binding level as

shall be serialized as specified in section 7.4.3.5 of [\[19\]](#page-8-2).

shall be represented according to the following IDL [\[22\]](#page-8-5):

ara::core::ErrorCode::Value().

ara::core::ErrorCode::SupportData().

<span id="page-109-0"></span>ization rules are explained in section [7.4.3.5.](#page-126-0)

<sup>1</sup> module ara { module core {

<sup>4</sup> uint64 error\_domain\_value;

<sup>3</sup> struct ErrorCode {

<sup>5</sup> int32 error\_code; <sup>6</sup> int32 support\_data; <sup>7</sup> string user\_message;

<sup>10</sup> };}; // module ara::core

2

<sup>8</sup> }; 9

Where:

longs.

proxy instantiation.

create the DataWriter.

110 of 302

The DataWriter shall be configured as follows:

• DataWriterQos shall be set as specified in the Manifest, where the [DdsMethodQosProps](#page-232-1) element defines the [qosProfile](#page-233-0) that shall be used.

<span id="page-110-0"></span>**[SWS\_CM\_11104] Creating a DataReader to handle method responses on the client side** d The DDS binding shall create a DDS DataReader for the Reply Topic associated with the [method](#page-255-3)s of the [ServiceInterface](#page-255-0) (see [\[SWS\\_CM\\_11102\]](#page-106-0))

To ensure the proxy communicates only with the service instance it is bound to, the binding implementation shall use the DDS Subscriber created in [\[SWS\\_CM\\_11009\]](#page-95-3) (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") to

• DataReaderQos shall be set as specified in the Manifest, where the [DdsMethodQosProps](#page-232-1) element defines the [qosProfile](#page-233-0) that shall be used.

<span id="page-110-1"></span>**[SWS\_CM\_11105] Creating a DataReader to handle method requests on the server side** d The DDS binding shall create a DDS DataReader for the Request Topic associated with the [method](#page-255-3)s of the [ServiceInterface](#page-255-0) (see [\[SWS\\_CM\\_11101\]](#page-104-1)) as

The binding shall use the DDS Subscriber created in [\[SWS\\_CM\\_11002\]](#page-91-0) (whose partition name is "ara.com://services/<svcId>\_<svcInId>") to create the

• DataReaderQos shall be set as specified in the Manifest, where the [DdsMethodQosProps](#page-232-1) element defines the [qosProfile](#page-233-0) that shall be used.

• Listener and StatusMask shall be set according to the value of Method-CallProcessingMode that was selected in the constructor of the Ser-

**–** For MethodCallProcessingMode = kEvent or kEventSingleThread, Listener shall be set to an instance of the DataReaderListener class specified in [\[SWS\\_CM\\_11110\]](#page-112-1), and StatusMask shall

**–** For MethodCallProcessingMode = kPoll, Listener shall remain

unset, and StatusMask shall be set to STATUS\_MASK\_NONE.

<span id="page-110-2"></span>**[SWS\_CM\_11106] Creating a DataWriter to handle method responses on the server side** d The DDS binding shall create a DDS DataWriter for the Reply Topic

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00215\)](#page-22-0)*

part of the OfferService() operation (see [\[SWS\\_CM\\_11001\]](#page-90-2)).

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

The DataReader shall be configured as follows:

The DataReader shall be configured as follows:

be set to DATA\_AVAILABLE\_STATUS.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

viceSkeleton class:

upon proxy instantiation.

create the DataReader.

DataReader.

111 of 302

associated with the [method](#page-255-3)s of the [ServiceInterface](#page-255-0) (see [\[SWS\\_CM\\_11102\]](#page-106-0)) as

The binding implementation shall use the DDS Publisher created in [\[SWS\\_CM\\_11002\]](#page-91-0) (whose partition name is "ara.com://services/<svcId>\_<svcInId>") to cre-

• DataWriterQos shall be set as specified in the Manifest, where the [DdsMethodQosProps](#page-232-1) element defines the [qosProfile](#page-233-0) that shall be used.

<span id="page-111-0"></span>**[SWS\_CM\_11107] Calling a service method from the client side** d When instructed to call a method from the client side, the DDS binding shall construct a new sample of the Request Topic—an instance of the Request Topic data type defined in

**–** requestId shall be set by the underlying DDS implementation according

**–** instanceName shall be set by the binding implementation to the [servi-](#page-233-1)

• To initialize the <svcId>Method\_Call object, the binding implementation shall first select the appropriate union case (as specified in [\[SWS\\_CM\\_11101\]](#page-104-1), the hash of the method's name is the union discriminator that selects the union case), and then set accordingly the structure containing all the [in](#page-221-0) and [inout](#page-221-1) argu-

That sample shall then be passed as a parameter to the write() method of the DDS DataWriter created in [\[SWS\\_CM\\_11103\]](#page-109-1) to handle method requests on the client side, which shall serialize the sample according to the DDS serialization rules, and publish it over DDS. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)* The

**[SWS\_CM\_11108] Notifying the client of a response to a method call** d To notify the client application of a response as a result of a method call, the DDS binding implementation shall invoke either the set\_value() operation or the SetError() operation of the ara::core::Promise corresponding to the ara::core::Future

If the discriminator of the <svcId>Method\_<methodName>\_Result union holding the response for the specific method call in the received DDS Reply Topic sample is dds::RETCODE\_OK (i.e., 0 as defined in [\[17\]](#page-7-18)), the binding implementation shall call the ara::core::Promise's set\_value() operation (see [SWS\_CORE\_00345] and [SWS\_CORE\_00346]) using the members representing the [out](#page-221-2) and [inout](#page-221-1) arguments in the corresponding <svcId>Method\_<methodName>\_Out result (see

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

part of the OfferService() operation (see [\[SWS\\_CM\\_11101\]](#page-104-1)).

The DataWriter shall be configured as follows:

[\[SWS\\_CM\\_11101\]](#page-104-1))—as follows:

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

• To initialize the RequestHeader object,

to the rules specified in [\[20\]](#page-8-3).

<span id="page-111-1"></span>DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

[ceInstanceId](#page-233-1) of the remote service instance.

ate the DataWriter.

ments.

that is returned to the caller.

[\[SWS\\_CM\\_11102\]](#page-106-0)).

112 of 302

[9](#page-112-2)

Else, for any other discriminator value, the binding implementation shall call the ara::core::Promise's SetError() operation (see [SWS\_CORE\_00347]) with the corresponding ara::core::ErrorCode, which is based on the corresponding

In either case, the associated set operation shall be performed upon the reception of a new Reply Topic sample by the corresponding DDS DataReader (see [\[SWS\\_CM\\_11104\]](#page-110-0)). The DDS binding shall use the DataReader's take() to process the sample. Moreover, to correlate a request with a response, the binding shall compare the header.relatedRequestId of the received sample with the original

dRequestId does not correspond to a requestId that has been sent by the client, the response shall be discarded. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_002013,](#page-15-1)*

**[SWS\_CM\_11109] Processing a method call on the server side (event driven)** d In case a MethodCallProcessingMode of either kEvent or kEventSingleThread has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the binding implementation shall create a DataReaderListener to process the requests asynchronously—as described in [\[SWS\\_CM\\_11110\]](#page-112-1) and attach an instance of it to the DataReader processing the requests in accordance with [\[SWS\\_CM\\_11105\]](#page-110-1). The listener is responsible for identifying the method that shall process the request and dispatch it (see [\[SWS\\_CM\\_11110\]](#page-112-1)). c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_11110] Creating a DataReaderListener to process asynchronous requests on the server side** d According to [\[SWS\\_CM\\_11105\]](#page-110-1), a MethodCallProcessingMode of either kEvent or kEventSingleThread requires the instantiation of a DataReaderListener to process asynchronously requests on the server side. The resulting listener shall derive from the standard DataReaderListener class [\[17\]](#page-7-18), specifying that the data type of the samples to be handled is the Request Topic data

The DataReaderListener shall implement the following methods according to the

• An on\_data\_available() method responsible for reading the received requests from the DataReader's cache—using the take() operation—and dispatching them to the appropriate methods for processing. To identify

<span id="page-112-2"></span><sup>9</sup> The RPC over DDS specification [\[20\]](#page-8-3) does not mandate a specific mechanism or context to invoke the take() operation on the DataReader that subscribes to method replies. Implementers of this specification may therefore follow different approaches to address this issue. For instance, a proxy could provide a ara::core::Map<dds::SampleIdentity,ara::core::Promise<T> > to hold the ara::core::Promises assigned to every request (identified by their dds::SampleIdentity requestId), and install a DataReaderListener (on the DataReader created in [\[SWS\\_CM\\_11104\]](#page-110-0)) with an on\_data\_available() method that could call the setter of the corresponding ara::core::Promise using the relatedRequestId of the received Reply Topic sample to address it. Alternatively, a compliant solution could also call take() in the context of a std::async using a

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

dds::core::Waitset [\[17\]](#page-7-18) to block until the reception of the expected sample.

[ApApplicationError](#page-217-2) (see [\[SWS\\_CM\\_11102\]](#page-106-0)).

<span id="page-112-0"></span>*[RS\\_CM\\_00215\)](#page-22-0)*

<span id="page-112-1"></span>*[RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

type defined in [\[SWS\\_CM\\_11101\]](#page-104-1).

specified instructions:

113 of 302

requestId that was set and sent in [\[SWS\\_CM\\_11107\]](#page-111-0)

AUTOSAR AP Release 18-10

. If a received relate-

the method of the ServiceSkeleton class that shall process each request, on\_data\_available() shall use the union discriminator of the <svcId>Method\_Call and provide the destination method with the specific [Argu-](#page-220-0)

<span id="page-113-0"></span>**[SWS\_CM\_11111] Processing a method call on the server side (polling)** d In case a MethodCallProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the ProcessNextMethod-Call method is be responsible for calling take() on the DataReader processing the Request Topic associated with the service (see [\[SWS\\_CM\\_11105\]](#page-110-1)). Process-NextMethodCall, shall take only the first sample from the DataReader's cache and dispatch the call the appropriate service method (see [\[SWS\\_CM\\_00191\]](#page-202-3)) of the ServiceSkeleton class according to the value of the of the discriminator of the <svcId>Method\_Call union and provide the destination method with the specific [ArgumentDataPrototype](#page-220-0)s in the union case. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0)*

**[SWS\_CM\_11112] Sending a method call response from the server side** d The binding implementation shall send a response upon the return (either as a result of a normal return or through one of the possible [ApApplicationError](#page-217-2)s referenced by the [ClientServerOperation](#page-224-0) in the role [possibleApError](#page-224-2)) of the service method

To send the response, the DDS binding shall construct a new sample of the Reply Topic —an instance of the Reply Topic data type defined in [\[SWS\\_CM\\_11102\]](#page-106-0))—as follows:

**–** relatedRequestId shall be set to the value of the header.requestId attribute of the request that triggered the method call (see

**–** Select the appropriate union case (as specified in [\[SWS\\_CM\\_11102\]](#page-106-0), the hash of the method's name is the union discriminator that selects the union

**–** Set the <svcId>Method\_<methodName>\_Result union selecting its union discriminator based on whether the operation generated the correct

— AUTOSAR CONFIDENTIAL —

∗ If operation generated the correct result, the binding shall select the union case for dds::RETCODE\_OK and set the <svcId>Method\_<methodName>\_Out structure with all the [out](#page-221-2) and [in-](#page-221-1)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

result or raised an [ApApplicationError](#page-217-2):

• To initialize the <svcId>Method\_Return object, the binding implementation

[mentDataPrototype](#page-220-0)s in the union case.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

(see [\[SWS\\_CM\\_10306\]](#page-54-2) and [\[SWS\\_CM\\_10307\]](#page-54-3)).

• To initialize the ReplyHeader object,

[\[SWS\\_CM\\_11107\]](#page-111-0)).

[out](#page-221-1) arguments.

<span id="page-113-1"></span>*[RS\\_CM\\_00213\)](#page-21-1)*

shall:

114 of 302

case).

∗ Otherwise, if the operation raised an [ApApplicationError](#page-217-2), the binding shall select the union case 0x01 and construct the corresponding

ara::core::ErrorCode (see [\[SWS\\_CM\\_11102\]](#page-106-0)).

The DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

over DDS. The equivalent DDS Topic shall be configured as follows:

be registered under the equivalent data type's name.

<sup>1</sup> struct <fieldTypeName>FieldNotifierType {

<sup>3</sup> @external <fieldTypeName> data;

<span id="page-114-0"></span>**7.4.3.4 Handling Fields**

defines the [topicName](#page-230-2).

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201\)](#page-14-1)*

<sup>2</sup> @key uint16 instance\_id;

the DDS serialization rules.

IDL definition:

<sup>4</sup> };

<span id="page-114-3"></span>tion [7.4.3.5.](#page-126-0)

115 of 302

tion [8.1.2.5.2\)](#page-173-4).

Where:

The sample shall then be passed as a parameter to the write() method of the DDS DataWriter created in [\[SWS\\_CM\\_11105\]](#page-110-1) to handle method responses on the server side, which shall serialize the sample according to the DDS serialization rules, and publish it over DDS. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_200,](#page-23-7) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

<span id="page-114-1"></span>**[SWS\_CM\_11130] Mapping Fields with hasNotifier attribute to DDS Topics** d The DDS binding shall assign a DDS Topic to every [Field](#page-238-1) defined in the [ServiceInter](#page-255-0)[face](#page-255-0) in the role [field](#page-255-2) with [hasNotifier](#page-238-2) = true to enable its notification semantics

• The Topic Name shall be derived from the Manifest, where the [DdsEventDe](#page-230-1)[ployment](#page-230-1) element defined in the [DdsFieldDeployment](#page-231-2) in the role [notifier](#page-231-3)

• The Topic Data Type shall be defined as specified in [\[SWS\\_CM\\_11131\]](#page-114-2), and shall

<span id="page-114-2"></span>**[SWS\_CM\_11131] Field Notifier DDS Topic data type definition** d The data type of a DDS Topic representing a Field Notifier shall be constructed according to the following

**<fieldTypeName>** is the [Cpp Implementation Data Type symbol](#page-173-3) (see sec-

**instance\_id** is a @key member of the type, which identifies all samples with the

**data** is a reference (per language mapping of the @external annotation) to the ac-

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201\)](#page-14-1)* The DDS serialization rules are explained in sec-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tual value of the [field](#page-255-2), which shall be constructed and encoded according to

same instance\_id as samples of the same Topic Instance.

**[SWS\_CM\_11132] Mapping of Send method** d When instructed to send a field notification message, the DDS binding shall construct a new sample of the equivalent DDS

• The Instance Id field (instance\_id) shall be derived from the Manifest, where the [DdsProvidedServiceInstance](#page-232-0) element defines the [serviceInstan-](#page-233-1)

• The Data field (data) shall point to the data input parameter of the Send()

That sample shall be then passed as a parameter to the write() method of the DDS DataWriter associated with the [field](#page-255-2), which shall serialize the sample according to the DDS serialization rules, and publish it over DDS. c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_11133] Mapping of Subscribe method** d When instructed to create a sub-

using the DDS Subscriber created for the proxy in [\[SWS\\_CM\\_11009\]](#page-95-3).

• [\[SWS\\_CM\\_11134\]](#page-115-1) It shall create a DDS DataReader to handle the subscription

• It shall save the value of the policy argument in a member variable for subse-

• It shall create a SampleContainer (see [\[SWS\\_CM\\_00307\]](#page-157-1)) in a member vari-

**[SWS\_CM\_11134] Creating a DDS DataReader for field subscription** d The DDS binding shall create a DDS DataReader for the Topic associated with the [field](#page-255-2) (see [\[SWS\\_CM\\_11130\]](#page-114-1)). To ensure the proxy communicates only with the service intsance it is bound to, the binding implementation shall use the DDS Subscriber created in [\[SWS\\_CM\\_11009\]](#page-95-3) (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") to create the DataReader.

• DataReaderQos shall be set as specified in the Manifest, where the [DdsField-](#page-231-1)[QosProps](#page-231-1) element defines the [qosProfile](#page-233-0) that shall be used. To configure the DataReader's cache size according to the field subscription semantics, the cacheSize specified in the Subscribe() method call, the value of the DataReader's HISTORY QoS specified in [qosProfile](#page-233-0) shall be overridden as

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-115-0"></span>*[RS\\_CM\\_00201\)](#page-14-1)* The DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

scription to a field, the DDS binding shall perform the following operations:

able to store references to the DataReader's internal cache.

**–** history.kind = KEEP\_LAST\_HISTORY\_QOS

**–** history.depth = <cacheSize>

Topic data type (see [\[SWS\\_CM\\_11131\]](#page-114-2)) as follows:

[ceId](#page-233-1).

method.

quent calls to Update().

<span id="page-115-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00103\)](#page-13-3)*

follows:

116 of 302

The DataReader shall be configured as follows:

Moreover, to ensure that the proxy received the current value of the field as soon as it creates the subscription, the DataReaders's DURABILITY QoS shall be over-

**–** durability.kind = TRANSIENT\_LOCAL\_DURABILITY\_QOS

• Listener shall be an instance of the DataReaderListener class specified in

<span id="page-116-0"></span>**[SWS\_CM\_11135] Creating a DDS DataReaderListener for field subscription** d The DDS implementation shall define a DataReaderListener class to handle field notifications when a new sample is received and/or the matched status of the subscrip-

The DataReaderListener class shall specify that the samples to be handled are of the Topic data type specified in [\[SWS\\_CM\\_11131\]](#page-114-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00103\)](#page-13-3)*

<span id="page-116-1"></span>**[SWS\_CM\_11136] Mapping of Unsubscribe method** d When instructed to unsubscribe from a field event, the DDS binding shall call the Cleanup() method and delete the DataReader associated with the [field](#page-255-2) notifier. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00104\)](#page-13-4)*

<span id="page-116-2"></span>**[SWS\_CM\_11137] Mapping of GetSubscriptionState method** d The GetSubscriptionState method shall be mapped as specified in [\[SWS\\_CM\\_11022\]](#page-101-1) using the

<span id="page-116-5"></span>**[SWS\_CM\_11138] Mapping of Update method** d The Update method shall be mapped as specified in [\[SWS\\_CM\\_11023\]](#page-101-2) using the DataReader created in

<span id="page-116-6"></span>**[SWS\_CM\_11139] Mapping of GetCachedSamples method** d The GetCachedSamples method shall be mapped as specified in [\[SWS\\_CM\\_11024\]](#page-101-3) using the DataReader

**[SWS\_CM\_11140] Mapping of SetReceiveHandler method** d The SetReceiveHandler method shall be mapped as specified in [\[SWS\\_CM\\_11025\]](#page-102-0) using the DataReader

<span id="page-116-8"></span>**[SWS\_CM\_11141] Mapping of UnsetReceiveHandler method** d The UnsetReceiveHandler method shall be mapped as specified in [\[SWS\\_CM\\_11026\]](#page-102-1) using the

<span id="page-116-3"></span>**[SWS\_CM\_11142] Mapping of SetSubscriptionStateHandler method** d The Set-SubscriptionStateHandler method shall be mapped as specified in [\[SWS\\_CM\\_11027\]](#page-103-0) using the DataReader created in [\[SWS\\_CM\\_11134\]](#page-115-1). c*[\(RS\\_CM\\_00204,](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

DataReader created in [\[SWS\\_CM\\_11134\]](#page-115-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00203\)](#page-16-0)*

DataReader created in [\[SWS\\_CM\\_11134\]](#page-115-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00106\)](#page-13-5)*

Likewise, the RELIABILITY QoS shall be overridden as follows:

• StatusMask shall be set to STATUS\_MASK\_NONE.

[\[SWS\\_CM\\_11134\]](#page-115-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00202\)](#page-15-0)*

<span id="page-116-7"></span>created in [\[SWS\\_CM\\_11134\]](#page-115-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00202\)](#page-15-0)*

created in [\[SWS\\_CM\\_11134\]](#page-115-1). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00203\)](#page-16-0)*

tion changes following the instructions specified in [\[SWS\\_CM\\_11020\]](#page-100-1).

**–** reliability.kind = RELIABLE\_RELIABILITY\_QOS

ridden as follows:

[\[SWS\\_CM\\_11135\]](#page-116-0).

<span id="page-116-4"></span>*[RS\\_CM\\_00106\)](#page-13-5)*

117 of 302

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00103\)](#page-13-3)*

**[SWS\_CM\_11143] Mapping of UnsetSubscriptionStateHandler method** d The UnsetSubscriptionStateHandler method shall be mapped as specified in [\[SWS\\_CM\\_11028\]](#page-103-1) using the DataReader created in [\[SWS\\_CM\\_11134\]](#page-115-1). c

**[SWS\_CM\_11144] Mapping of Field Get/Set methods to DDS Service Methods and Topics** d Every [ServiceInterface](#page-255-0) containing one or more [Field](#page-238-1)s defined in the role [field](#page-255-2) with [hasGetter](#page-238-3) or [hasSetter](#page-238-4) attributes set to true shall have an associated DDS Service to enable ara::com Service Instances to offer those operations, and to enable client applications to invoke them. The equivalent DDS Service shall provide the getter and setter methods for all the [field](#page-255-2)s in the corresponding

In compliance with [\[SWS\\_CM\\_11100\]](#page-104-2), these DDS Services shall be constructed according to the Basic Service Mapping Profile of the RPC over DDS specification [\[20\]](#page-8-3). Thus, every [ServiceInterface](#page-255-0) containing one or more [field](#page-255-2)s with the [hasGet](#page-238-3)[ter](#page-238-3) or [hasSetter](#page-238-4) attributes enabled shall trigger the creation of a pair of DDS Topics:

• The Request Topic Name shall be derived from the Manifest, where the [DdsR](#page-234-3)[pcServiceDeployment](#page-234-3) element in the role [ddsRpcService](#page-232-2) of the field's [get](#page-231-4)

• The Request Topic Data Type shall be defined as specified in [\[SWS\\_CM\\_11145\]](#page-117-1).

• The Reply Topic Name shall be derived from the Manifest, where the [DdsRpc-](#page-234-3)[ServiceDeployment](#page-234-3) element in the role [ddsRpcService](#page-232-2) of the field's [get](#page-231-4)

• The Reply Topic Data Type shall be defined as specified in [\[SWS\\_CM\\_11146\]](#page-119-0).

<span id="page-117-1"></span>**[SWS\_CM\_11145] DDS Service Request Topic data type definition for Field getter and setter operations** d As specified in section 7.5.1.1.6 of [\[20\]](#page-8-3), the Request Topic data type is a structure composed of a Request Header with metadata and a Call Structure with data. The IDL definition of the Request Topic data type for the DDS

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The equivalent DDS Request Topic shall be configured as follows:

and [set](#page-231-5) methods defines the [requestTopicName](#page-234-4).

The equivalent DDS Reply Topic shall be configured as follows:

and [set](#page-231-5) methods defines the [replyTopicName](#page-234-5).

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

Service handling field getters and setters is the following:

**<svcId>** is the corresponding [serviceInterfaceId](#page-235-1).

<sup>1</sup> struct <svcId>Field\_Request {

<sup>3</sup> <svcId>Field\_Call data;

<sup>4</sup> };

Where:

118 of 302

<sup>2</sup> dds::rpc::RequestHeader header;

<span id="page-117-0"></span>*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00106\)](#page-13-5)*

a Request Topic and a Reply Topic.

[ServiceInterface](#page-255-0).

**dds::rpc::RequestHeader** is the standard Request Header defined in section

**<svcId>Field\_Call** is the union that holds the value of the input parameters of the

dds::rpc::RequestHeader shall be constructed as specified in section 7.5.1.1.1 of [\[20\]](#page-8-3). On top of that, the binding implementation shall set the instanceName (a member of the RequestHeader structure that specifies the DDS service instance name) to a string representation of the [serviceInstanceId](#page-233-1) of the service instance

<svcId>Field\_Call shall be constructed as specified in section 7.5.1.1.6 of [\[20\]](#page-8-3).

• The union shall have a default case of type dds::rpc::UnknownOperation (defined in section 7.5.1.1.1 of [\[20\]](#page-8-3)) for unsupported and unknown operations.

• The union shall have a case label for each [hasGetter](#page-238-3) and [hasSetter](#page-238-4) attribute equal to true in the [Field](#page-238-1)s defined in the [ServiceInterface](#page-255-0) with the role

**–** The integer value of the case label shall be a 32-bit hash of the field getter or setter name. That is, "Get<fieldName>" and "Set<fieldName>"; where <fieldName> is the [shortName](#page-251-4) of the [Field](#page-238-1). The binding implementation shall compute the hash as specified in section 7.5.1.1.2 of [\[20\]](#page-8-3). Representations of the service interface in OMG IDL [\[22\]](#page-8-5) shall define 32-bit signed integer constants (i.e., const int32 <svcId>Field\_Get<fieldName>\_Hash or const int32 <svcId>Field\_Set<fieldName>\_Hash) to simplify the repre-

**–** The member name for the case label shall be get<FieldName> for getter

**–** The type for each case level shall be <svcId>Field\_Get<fieldName>\_In for getter methods, and <svcId>Field\_Set<fieldName>\_In for setter methods, which shall be

constructed as specified in section 7.5.1.1.4 of [\[20\]](#page-8-3) (see below).

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

that provides the fields (which have getters or setters).

• The name of the union shall be <svcId>Field\_Call.

• The union discriminator shall be a 32-bit signed integer.

sentation of the union cases (see below).

methods and set<FieldName> for setter methods.

The IDL definition of the <svcId>Field\_Call union is the following:

<sup>5</sup> <svcId>Field\_Get<Field0Name>\_In get<Field0Name>;

<sup>7</sup> <svcId>Field\_Set<Field0Name>\_In set<Field0Name>;

<sup>1</sup> union <svcId>Field\_Call switch(int32) {

<sup>6</sup> case <svcId>Field\_Set<Field0Name>\_Hash:

<sup>3</sup> dds::rpc::UnknownOperation unknownOp; <sup>4</sup> case <svcId>Field\_Get<Field0Name>\_Hash:

corresponding methods, according to the rules specified in section 7.5.1.1.6 of

7.5.1.1.1 of [\[20\]](#page-8-3).

[field](#page-255-2), where:

<sup>2</sup> default:

119 of 302

[\[20\]](#page-8-3).

<sup>8</sup> case <svcId>Field\_Get<Field1Name>\_Hash:

<sup>10</sup> case <svcId>Field\_Set<Field1Name>\_Hash:

<sup>13</sup> case <svcId>Field\_Get<FieldNName>\_Hash:

<sup>15</sup> case <svcId>Field\_Set<FieldNName>\_Hash:

method has no input parameters.

field getters and setters is the following: <sup>1</sup> struct <svcId>Field\_Reply {

<sup>2</sup> dds::rpc::ReplyHeader header; <sup>3</sup> <svcId>Field\_Return data;

**<svcId>** is the corresponding [serviceInterfaceId](#page-235-1).

<sup>12</sup> // ...

<sup>17</sup> };

<sup>4</sup> };

of [\[20\]](#page-8-3).

Where:

[\[20\]](#page-8-3).

120 of 302

<sup>9</sup> <svcId>Field\_Get<Field1Name>\_In get<Field1Name>;

<sup>11</sup> <svcId>Field\_Set<Field1Name>\_In set<Field1Name>;

<sup>14</sup> <svcId>Field\_Get<FieldNName>\_In get<FieldNName>;

<sup>16</sup> <svcId>Field\_Set<FieldNName>\_In set<FieldNName>;

According to 7.5.1.1.4 of [\[20\]](#page-8-3), <svcId>Field\_Set<FieldName>\_In structures shall contain as member, the corresponding [StdCppImplementation-](#page-265-2)[DataType](#page-265-2) representing the value of [Field](#page-238-1) to be set. Conversely, <svcId>Field\_Get<FieldName>\_In shall contain a single member named dummy of type dds::rpc::UnusedMember (see section 7.5.1.1.1 of [\[20\]](#page-8-3)) to indicate that the

The resulting Request Topic data type shall be encoded according to the DDS serialization rules. Unions, such as the <svcId>Field\_Call union, shall be serialized as specified in section 7.4.3.5 of [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0)*

**[SWS\_CM\_11146] DDS Service Reply Topic data type definition for Field getter and setter operations** d As specified in section 7.5.1.1.7 of [\[20\]](#page-8-3), the Reply Topic data type is a structure composed of a Reply Header with metadata and a Return Structure with data. The IDL definition of the Reply Topic data type for the DDS Service handling

**dds::rpc::ReplyHeader** is the standard Reply Header defined in section 7.5.1.1.1

**<svcId>Field\_Return** is the union that holds the return values of the corresponding response, according to the rules specified in section 7.5.1.1.7 of [\[20\]](#page-8-3).

dds::rpc::ReplyHeader shall be constructed as specified in section 7.5.1.1.1 of

<svcId>Field\_Return shall be constructed as specified in section 7.5.1.1.7 of [\[20\]](#page-8-3):

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• The name of the union shall be <svcId>Field\_Return.

• The union discriminator shall be a 32-bit signed integer.

<span id="page-119-0"></span>*[RS\\_CM\\_00213\)\)](#page-22-2)* The DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

• The union shall have a default case of type dds::rpc::UnknownOperation (defined in section 7.5.1.1.1 of [\[20\]](#page-8-3)) for unsupported and unknown operations.

• The union shall have a case label for each [hasGetter](#page-238-3) and [hasSetter](#page-238-4) attribute equal to true in the [Field](#page-238-1)s defined in the [ServiceInterface](#page-255-0) with the role

sentation of the union cases (see below).

The IDL definition of <svcId>Field\_Return is the following:

<sup>1</sup> union <svcId>Field\_Return switch(int32) {

<sup>3</sup> dds::rpc::UnknownOperation unknownOp; <sup>4</sup> case <svcId>Field\_Get<Field0Name>\_Hash:

<sup>6</sup> case <svcId>Field\_Set<Field0Name>\_Hash:

<sup>8</sup> case <svcId>Field\_Get<Field1Name>\_Hash:

<sup>10</sup> case <svcId>Field\_Set<Field1Name>\_Hash:

<sup>13</sup> case <svcId>Field\_Get<FieldNName>\_Hash:

<sup>15</sup> case <svcId>Field\_Set<FieldNName>\_Hash:

methods and set<FieldName> for setter methods.

<sup>5</sup> <svcId>Field\_Get<Field0Name>\_Result get<Field0Name>;

<sup>7</sup> <svcId>Field\_Set<Field0Name>\_Result set<Field0Name>;

<sup>9</sup> <svcId>Field\_Get<Field1Name>\_Result get<Field1Name>;

<sup>11</sup> <svcId>Field\_Set<Field1Name>\_Result set<Field1Name>;

<sup>14</sup> <svcId>Field\_Get<FieldNName>\_Result get<FieldNName>;

<sup>16</sup> <svcId>Field\_Set<FieldNName>\_Result set<FieldNName>;

• The union discriminator shall be a 32-bit signed integer.

According with [\[SWS\\_CM\\_00112\]](#page-214-2) and [\[SWS\\_CM\\_00113\]](#page-215-3), both getters and setters have the same output parameter. Therefore, in accordance with section 7.5.1.1.5 of [\[20\]](#page-8-3), both the <svcId>Field\_Get<FieldName>\_Result and <svcId>Field\_Set<FieldName>\_Result unions shall be constructed as follows:

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**–** The integer value of the case label shall be a 32-bit hash of the field getter or setter name. That is, "Get<FieldName>" and "Set<FieldName>"; where <FieldName> is the [shortName](#page-251-4) of the [Field](#page-238-1). The binding implementation shall compute the hash as specified in section 7.5.1.1.2 of [\[20\]](#page-8-3). Representations of the service interface in OMG IDL [\[22\]](#page-8-5) shall define 32-bit signed integer constants (i.e., const int32 <svcId>Field\_Get<FieldName>\_Hash or const int32 <svcId>Field\_Set<FieldName>\_Hash) to simplify the repre-

**–** The member name of the case label shall be get<FieldName> for getter

**–** The type for each case label shall be <svcId>Field\_Get<FieldName>\_Result for getter methods and <svcId>Field\_Set<FieldName>\_Result for setter methods, which shall

be constructed as specified in section 7.5.1.1.4 of [\[20\]](#page-8-3) (see below).

[field](#page-255-2), where:

<sup>2</sup> default:

<sup>12</sup> // ...

<sup>17</sup> };

121 of 302

• The union shall have a case with label dds::RETCODE\_OK to represent a suc-

The IDL representation of <svcId>Field\_Get<FieldName>\_Result is the follow-

Likewise, the IDL representation of <svcId>Field\_Set<FieldName>\_Result is

Both types <svcId>Field\_Get<FieldName>\_Out and its counterpart <svcId>Field\_Set<FieldName>\_Out shall map to a structure with a single member named return\_ of the [StdCppImplementationDataType](#page-265-2) representing the value

The resulting Reply Topic data type shall be encoded according to the DDS serialization rules. Unions, such as the <svcId>Field\_Return union, shall be serialized as specified in section 7.4.3.5 of [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0)*

**[SWS\_CM\_11147] Creating a DataWriter to handle get/set requests on the client side** d The DDS binding shall create a DDS DataWriter for the Request Topic associated with the getters and setters of the [field](#page-255-2)s of the [ServiceInterface](#page-255-0) (see

To ensure the proxy communicates only with the service instance it is bound to, the binding implementation shall use the DDS Publisher created in [\[SWS\\_CM\\_11009\]](#page-95-3) (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") to

• DataWriterQos shall be set as specified in the Manifest, where the [DdsField-](#page-231-1)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[QosProps](#page-231-1) element defines the [qosProfile](#page-233-0) that shall be used.

<span id="page-121-0"></span>*[RS\\_CM\\_00213\)\)](#page-22-2)* The DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

value to be returned to the setter (see below).

<sup>3</sup> <svcId>Field\_Get<FieldName>\_Out result\_;

<sup>3</sup> <svcId>Field\_Set<FieldName>\_Out result\_;

<sup>1</sup> union <svcId>Field\_Get<FieldName>\_Result switch(int32) {

<sup>1</sup> union <svcId>Field\_Set<FieldName>\_Result switch(int32) {

**–** The value of RETCODE\_OK shall be 0, as specified in section 2.3.3 of [\[17\]](#page-7-18).

**–** The successful case shall have a single member named result\_ of type <svcId>Field\_Get<FieldName>\_Out to hold the value to be returned to the getter, or type <svcId>Field\_Set<FieldName>\_Out to hold the

cessful return:

<sup>2</sup> case dds::RETCODE\_OK:

<sup>2</sup> case dds::RETCODE\_OK:

of the corresponding [Field](#page-238-1).

create the DataWriter.

122 of 302

[\[SWS\\_CM\\_11145\]](#page-117-1)) upon proxy instantiation.

The DataWriter shall be configured as follows:

<span id="page-121-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

ing:

<sup>4</sup> };

the following:

<sup>4</sup> };

**[SWS\_CM\_11148] Creating a DataReader to handle get/set responses on the client side** d The DDS binding shall create a DDS DataReader for the Reply Topic associated with the getters and setters of the [field](#page-255-2)s of the [ServiceInterface](#page-255-0)

To ensure the proxy communicates only with the service instance it is bound to, the binding implementation shall use the DDS Subscriber created in [\[SWS\\_CM\\_11009\]](#page-95-3) (whose partition name is "ara.com://services/<svcId>\_<reqSvcInId>") to

• DataReaderQos shall be set as specified in the Manifest, where the [DdsField-](#page-231-1)

<span id="page-122-0"></span>**[SWS\_CM\_11149] Creating a DataReader to handle get/set requests on the server side** d The DDS binding shall create a DDS DataReader for the Request Topic associated with the getters and setters of the [field](#page-255-2)s of the [ServiceInterface](#page-255-0) (see

The binding shall use the DDS Subscriber created in [\[SWS\\_CM\\_11002\]](#page-91-0) (whose partition name is "ara.com://services/<svcId>\_<svcInId>") to create the

• DataReaderQos shall be set as specified in the Manifest, where the [DdsField-](#page-231-1)

• Listener and StatusMask shall be set according to the value of Method-CallProcessingMode that was selected in the constructor of the Ser-

**–** For MethodCallProcessingMode = kEvent or kEventSingleThread, Listener shall be set to an instance of the DataReaderListener class specified in [\[SWS\\_CM\\_11154\]](#page-124-1), and StatusMask shall

**–** For MethodCallProcessingMode = kPoll, Listener shall remain

unset, and StatusMask shall be set to STATUS\_MASK\_NONE.

**[SWS\_CM\_11150] Creating a DataWriter to handle get/set responses on the server side** d The DDS binding shall create a DDS DataWriter for the Reply Topic associated with the getters and setters of the [field](#page-255-2)s of the [ServiceInterface](#page-255-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[QosProps](#page-231-1) element defines the [qosProfile](#page-233-0) that shall be used.

[QosProps](#page-231-1) element defines the [qosProfile](#page-233-0) that shall be used.

c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00215\)](#page-22-0)*

(see [\[SWS\\_CM\\_11146\]](#page-119-0)) upon proxy instantiation.

The DataReader shall be configured as follows:

The DataReader shall be configured as follows:

be set to DATA\_AVAILABLE\_STATUS.

<span id="page-122-1"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

viceSkeleton class:

(see [\[SWS\\_CM\\_11146\]](#page-119-0)).

123 of 302

create the DataReader.

[\[SWS\\_CM\\_11145\]](#page-117-1)).

DataReader.

The binding implementation shall use the DDS Publisher created in [\[SWS\\_CM\\_11002\]](#page-91-0) (whose partition name is "ara.com://services/<svcId>\_<svcInId>") to cre-

• DataWriterQos shall be set as specified in the Manifest, where the [DdsField-](#page-231-1)

**[SWS\_CM\_11151] Calling get/set method associated with a field from the client side** d When instructed to call the Get() or Set() method associated with a [Field](#page-238-1) from the client side, the DDS binding shall construct a new sample of the corresponding Request Topic—an instance of the Request Topic data type defined in

**–** requestId shall be set by the underlying DDS implementation according

**–** instanceName shall be set by the binding implementation to the [servi-](#page-233-1)

**–** If the call corresponds to a getter, the binding shall leave the dummy member

**–** Else, if the call corresponds to a setter, the binding shall set accordingly the only member of the <svcId>Field\_Set<FieldName>\_In structure with

of the <svcId>Field\_Get<FieldName>\_In structure unset.

That sample shall then be passed as a parameter to the write() method of the DDS DataWriter created in [\[SWS\\_CM\\_11147\]](#page-121-0) to handle get/set requests on the client side, which shall serialize the sample according to the DDS serialization rules, and publish it over DDS. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00217,](#page-22-1) [RS\\_CM\\_00218\)](#page-23-4)* The DDS serialization rules are explained in sec-

**[SWS\_CM\_11152] Notifying the client of the response to the get/set method call** d To notify the client application of a response as a result of call to a Get() or Set() method associated with a [Field](#page-238-1), the DDS binding implementation shall invoke the set\_value() operation (see [SWS\_CORE\_00345] and [SWS\_CORE\_00346]) with the value of the corresponding result\_ member of either the <svcId>Field\_Get<FieldName>\_Result structure, for get operations; or

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• To initialize the <svcId>Field\_Call object, the binding implementation shall first select the appropriate union case (as specified in [\[SWS\\_CM\\_11145\]](#page-117-1), the hash of the field getter/setter's name is the union discriminator that selects the

[QosProps](#page-231-1) element defines the [qosProfile](#page-233-0) that shall be used.

[ceInstanceId](#page-233-1) of the remote service instance.

ate the DataWriter.

[\[SWS\\_CM\\_11145\]](#page-117-1)—as follows:

union case). Then,

<span id="page-123-1"></span>tion [7.4.3.5.](#page-126-0)

124 of 302

The DataWriter shall be configured as follows:

<span id="page-123-0"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

• To initialize the RequestHeader object,

to the rules specified in [\[20\]](#page-8-3).

the new value for the field.

<svcId>Field\_Set<FieldName>\_Out, for set operations.

[10](#page-124-3). If the relatedRequestId does not correspond

The associated set operation shall be performed upon the reception of a new Reply Topic sample by the corresponding DDS DataReader (see [\[SWS\\_CM\\_11148\]](#page-121-1)). The DDS binding shall use the DataReader's take() method to process the sample. Moreover, to correlate a request with a response, the binding shall compare the header.relatedRequestsId of the received sample with the original requestId

to a requestId that has been sent by the client, the response shall be discarded. c *[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00217,](#page-22-1) [RS\\_CM\\_00218\)](#page-23-4)*

<span id="page-124-0"></span>**[SWS\_CM\_11153] Processing a get/set method call associated with a field on the server side (event driven)** d In case a MethodCallProcessingMode of either kEvent or kEventSingleThread has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the binding implementation shall create a DataReaderListener to process the requests asynchronously—as described in [\[SWS\\_CM\\_11154\]](#page-124-1)—and attach an instance of it to the DataReader processing the requests for the getters and setters of the [ServiceInterface](#page-255-0)'s [field](#page-255-2)s in accordance with [\[SWS\\_CM\\_11149\]](#page-122-0). The listener is responsible for identifying the method that shall process the request and dispatch it (see [\[SWS\\_CM\\_11154\]](#page-124-1)). c*[\(RS\\_CM\\_00204,](#page-17-0)*

**[SWS\_CM\_11154] Creating a DataReaderListener to process asynchronous requests for field getters and setters on the server side** d According to [\[SWS\\_CM\\_11149\]](#page-122-0), a MethodCallProcessingMode of either kEvent or kEventSingleThread requires the instantiation of a DataReaderListener to process asynchronously requests on the server side. The resulting listener shall derive from the standard DataReaderListener class [\[17\]](#page-7-18), specifying that the type of the samples to

The DataReaderListener shall implement the following method according to the

<span id="page-124-2"></span>c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00220,](#page-23-5) [RS\\_CM\\_00221\)](#page-23-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• An on\_data\_available() method responsible for reading the received requests from the DataReader's cache—using the take() operation—and dispatching it to the corresponding registered SetHandler or—if it applies— GetHandler (see [\[SWS\\_CM\\_00114\]](#page-204-3) and [\[SWS\\_CM\\_00116\]](#page-205-3)). To identify the field of the ServiceSkeleton class, the operation (i.e., Set() or Get()), and therefore the corresponding handler; on\_data\_available() shall use the union discriminator of the <svcId>Field\_Call union (see [\[SWS\\_CM\\_11145\]](#page-117-1)). In the case of a Set() operation, the method shall provide the corresponding SetHandler with the only member of the received <svcId>Field\_<FieldName>\_In structure, which contains the new value to be set. In the case of a Get() operation, the binding shall dispatch to the corresponding GetHandler—if it was registered—or to an internal lookup operation

<span id="page-124-1"></span>*[RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00220,](#page-23-5) [RS\\_CM\\_00221\)](#page-23-6)*

be handled is the Request Topic data type defined in [\[SWS\\_CM\\_11145\]](#page-117-1).

for the current value of the field if it was not.

that was sent in [\[SWS\\_CM\\_11151\]](#page-123-0)

specified instructions:

<span id="page-124-3"></span><sup>10</sup>See footnote [9.](#page-112-2)

125 of 302

**[SWS\_CM\_11155] Processing a get/set method call associated with a field on the server side (polling)** d In case a MethodCallProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-198-3)), the ProcessNextMethodCall method is responsible for calling take() on the DataReader processing the Request Topic associated with the service (see [\[SWS\\_CM\\_11145\]](#page-117-1)). ProcessNextMethodCall shall take only the first sample from the DataReader's cache and dispatch it to the corresponding registered SetHandler

or—if it applies—GetHandler (see [\[SWS\\_CM\\_00114\]](#page-204-3) and [\[SWS\\_CM\\_00116\]](#page-205-3)).

<span id="page-125-0"></span>*[RS\\_CM\\_00220,](#page-23-5) [RS\\_CM\\_00221\)](#page-23-6)*

was previously registered.

• To initialize the ReplyHeader object,

[\[SWS\\_CM\\_11151\]](#page-123-0)).

the union case).

<span id="page-125-1"></span><sup>11</sup>An internal lookup operation to retrieve the current value of a field.

follows:

shall:

126 of 302

To identify the field of the ServiceSkeleton class, the operation (i.e., Set() or Get()), and therefore the corresponding handler, the binding implementation shall use the union discriminator of the <svcId>Field\_Call union (see [\[SWS\\_CM\\_11145\]](#page-117-1)). In the case of a Set() operation, the binding shall provide the corresponding SetHandler with the only member of the received <svcId>Field\_<FieldName>\_In structure, which contains the new value to be set. In the case of a Get() operation, the binding shall call the corresponding GetHandler—if it was registered—or dispatch to an internal lookup operation for the current value of the field if it was not. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1)*

**[SWS\_CM\_11156] Sending a response for a get/set method call associated with a field from the server side** d The binding implementation shall send a response upon the return of (1) a SetHandler in the case of a Set() operation; (2) a GetHandler in the case of a Get() operation where a GetHandler has previously been registered; or (3) a lookup operation[11](#page-125-1) as a result of a Get() operation where no GetHandler

To send the response, the DDS binding shall construct a new sample of the Reply Topic—an instance of the Reply Topic data type defined in [\[SWS\\_CM\\_11146\]](#page-119-0)—as

**–** relatedRequestId shall be set to the value of the header.requestId attribute of the request that triggered the method call (see

**–** Select the appropriate union case (as specified in [\[SWS\\_CM\\_11146\]](#page-119-0)), the hash of the field's getter/setter method is the union discriminator that selects

**–** Set the appropriate <svcId>Field\_Get<FieldName>\_Result—for Get() operations—or <svcId>Field\_Set<FieldName>\_Result—for Set() operations. In both cases, the binding shall select the union case

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

• To initialize the <svcId>Field\_Return object, the binding implementation

for dds::RETCODE\_OK and set the corresponding structure with the value

The sample shall then be passed as a parameter to the write() method of the DDS DataWriter created in [\[SWS\\_CM\\_11150\]](#page-122-1) to handle method responses on the server side, which shall serialize the sample according to the DDS serialization rules, an publish it over DDS. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00220,](#page-23-5)*

<span id="page-126-2"></span>**[SWS\_CM\_11040] DDS standard serialization rules** d The serialization of the payload shall be done according to the DDS standard serialization rules defined in section

<span id="page-126-1"></span>**[SWS\_CM\_11041] DDS serialization of [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VALUE** d [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VALUE shall be serialized according to the standard serialization rules for the equivalent DDS PRIMITIVE\_TYPE defined in section 7.4.3.5 of [\[19\]](#page-8-2). Table [7.5](#page-126-4) provides the equivalent DDS PRIMITIVE\_TYPEs for the primitive [StdCppImplementationDataType](#page-265-2)s with [category](#page-241-0) VALUE defined in [\[13\]](#page-7-14). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00102\)](#page-13-1)*

uint8\_t Byte Shall be encoded as a Byte type (opaque 8-bit type).

int8\_t Byte Shall be encoded as a Byte type (opaque 8-bit type).

**Table 7.5: [StdCppImplementationDataType](#page-265-2)s with categoy VALUE supported for seri-**

<span id="page-126-3"></span>**[SWS\_CM\_11042] DDS serialization of enumeration data types** d Enumeration data types shall be serialized according to the standard serialization rules for DDS

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[RS\\_CM\\_00221\)](#page-23-6)* The DDS serialization rules are explained in section [7.4.3.5.](#page-126-0)

retrieved upon the return of (1), (2), or (3).

<span id="page-126-0"></span>**7.4.3.5 Serialization of Payload**

**7.4.3.5.1 Basic Data Types**

boolean Boolean

uint16\_t UInt16 uint32\_t UInt32 uint64\_t UInt64

int16\_t Int16 int32\_t Int32 int64\_t Int64 float Float32 double Float64

**alization**

127 of 302

<span id="page-126-4"></span>**Type DDS Type Remark**

**7.4.3.5.2 Enumeration Data Types**

ENUM\_TYPE defined in section 7.4.3.5 of [\[19\]](#page-8-2).

7.4.3.5 of [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201\)](#page-14-1)*

The bit bound of the ENUM\_TYPE shall be set to the size of the enumeration's underlying basic data type (i.e., the [Primitive Cpp Implementation Data Type](#page-171-0) according to [\[SWS\\_CM\\_00424\]](#page-190-1)) in bits. c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-127-0"></span>**[SWS\_CM\_11043] DDS serialization of [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) STRUCTURE** d [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) STRUCTURE shall be serialized according to the standard serialization rules for DDS

Optional members of the structure shall be marked as optional as specified in section 7.2.2.4.4.5 of [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-127-1"></span>**[SWS\_CM\_11044] DDS serialization of [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) STRING with string [shortName](#page-251-4)** d An [StdCppImplementation-](#page-265-2)[DataType](#page-265-2) of [category](#page-241-0) STRING shall be serialized according to the standard serialization rules for DDS STRING\_TYPE defined in section 7.4.3.5 of [\[19\]](#page-8-2). c

<span id="page-127-2"></span>**[SWS\_CM\_11046] Encoding Format and Endianness of Strings in DDS** d Section 7.4.1.1.2 of [\[19\]](#page-8-2) specifies the standard character encoding format for STRING\_TYPE: UTF-8. The serialized version shall not include a Byte Order Mark (BOM), as byte order information is already available in the RTPS Encapsulation Identifier and the XCDR serialization format [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-127-3"></span>**[SWS\_CM\_11047] DDS serialization of [CppImplementationDataType](#page-227-0) of [cate](#page-241-0)[gory](#page-241-0) VECTOR** d A [CppImplementationDataType](#page-227-0) of [category](#page-241-0) VECTOR shall be serialized according to the standard serialization rules for DDS SEQUENCE\_TYPE de-

Binding implementations shall serialize VECTOR [CppImplementationDataType](#page-227-0)s with more than one dimension, as nested DDS sequences. c*[\(RS\\_CM\\_00204,](#page-17-0)*

<span id="page-127-4"></span>**[SWS\_CM\_11048] DDS serialization of [CppImplementationDataType](#page-227-0) of [cat](#page-241-0)[egory](#page-241-0) ARRAY** d A [CppImplementationDataType](#page-227-0) of [category](#page-241-0) ARRAY shall be

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

*[RS\\_CM\\_00211\)](#page-19-2)*

*[RS\\_CM\\_00211\)](#page-19-2)*

**7.4.3.5.4 Strings**

*[RS\\_CM\\_00211\)](#page-19-2)*

128 of 302

**7.4.3.5.5 Vectors and Arrays**

fined in section 7.4.3.5 of [\[19\]](#page-8-2).

*[RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

**7.4.3.5.3 Structured Data Types (structs)**

STRUCT\_TYPE defined in section 7.4.3.5 of [\[19\]](#page-8-2).

serialized according to the standard serialization rules for DDS ARRAY\_TYPE defined in section 7.4.3.5 of [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

<span id="page-128-2"></span>**[SWS\_CM\_11049] DDS serialization of [CppImplementationDataType](#page-227-0) of [cate](#page-241-0)[gory](#page-241-0) ASSOCIATIVE\_MAP** d [CppImplementationDataType](#page-227-0) of [category](#page-241-0) ASSO-CIATIVE\_MAP shall be serialized according to the standard serialization rules for DDS MAP\_TYPE defined in section 7.4.3.5 of [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1)*

<span id="page-128-3"></span>**[SWS\_CM\_11050] DDS serialization of [CppImplementationDataType](#page-227-0) of [cat](#page-241-0)[egory](#page-241-0) VARIANT** d [CppImplementationDataType](#page-227-0) of [category](#page-241-0) VARIANT shall be serialized according to the standard serialization rules for DDS UNION\_TYPE defined in section 7.4.3.5 of [\[19\]](#page-8-2). c*[\(RS\\_CM\\_00204,](#page-17-0) [RS\\_CM\\_00201,](#page-14-1) [RS\\_CM\\_00202,](#page-15-0)*

In the following chapter the behavior according to the meta model of access control

1. Communication between two applications must be realized by using ara::com

<span id="page-128-5"></span>**[SWS\_CM\_90004] Process separation of network and language binding for access control** d The application with the language binding part of proxies and the network binding part of proxies shall be located in different processes. c*[\(RS\\_SEC\\_03003,](#page-24-3)*

<span id="page-128-4"></span>**[SWS\_CM\_90001] Restrictions on executing methods** d The invocation of a method by an application shall be executed depending the value of [ClientComSpec](#page-223-2).[client-](#page-223-3)[Capability](#page-223-3). From a temporal perspective the enforcement of the capability shall take

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The following assumptions have to be held true to realize access control:

2. Process separation as defined in [\[SWS\\_CM\\_90004\]](#page-128-5)

interfaces Communication Management to enable access control.

*[RS\\_CM\\_00211\)](#page-19-2)*

**7.4.3.5.7 Variant**

*[RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-128-0"></span>**7.5 Security**

<span id="page-128-1"></span>**7.5.1 Access Control**

*[RS\\_SEC\\_03005,](#page-24-4) [RS\\_SEC\\_05019\)](#page-24-5)*

129 of 302

**7.4.3.5.6 Associative Maps**

*[RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00211\)](#page-19-2)*

and secure communication shall be described.

place between the invocation of one of the following methods and invocation of the continuation registered with then() (see [SWS\_CORE\_00331]) or the access to result of the Future (via the get() method (see [SWS\_CORE\_00326])) returned by these

• the function call operator (operator()) of the respective Method class (see

• the Set() method of the respective Field class (see [\[SWS\\_CM\\_00113\]](#page-215-3))

• the Get() method of the respective Field class (see [\[SWS\\_CM\\_00112\]](#page-214-2))

A failure of the capability enforcement (i.e., an invocation without appropriate capability modeling) shall be handled according to [SWS\_CORE\_00001]. c*[\(RS\\_SEC\\_03002,](#page-24-6)*

<span id="page-129-0"></span>**[SWS\_CM\_90002] Restrictions on sending events** d Sending an event by an application shall be enabled depending on the the value of [SenderComSpec](#page-253-0).[senderCa](#page-253-1)[pability](#page-253-1). From a temporal perspective the enforcement of the capability shall take

• the Send() method of the respective Event class (see [\[SWS\\_CM\\_00162\]](#page-201-3))

• the Update() method of the respective Field class (see [\[SWS\\_CM\\_00119\]](#page-205-5))

A failure of the capability enforcement (i.e., the triggering of an event without appropriate capability modeling) shall cause the event to be dropped silently. c

<span id="page-129-1"></span>**[SWS\_CM\_90003] Restrictions on receiving events** d Subscribing to event notifications shall be enabled depending on the value of [ReceiverComSpec](#page-250-0).[receiverCa](#page-250-1)[pability](#page-250-1). From a temporal perspective the enforcement of the capability shall take

• the Subscribe() method of the respective Event class (see

A failure of the capability enforcement (i.e., the subscription to an event without appropriate capability modeling) shall cause the subscription to the event to be dropped

<span id="page-129-2"></span>**[SWS\_CM\_90005] Restrictions on offering services** d Offering a service instance shall be enabled depending on the presence of a [PPortPrototype](#page-246-1) referencing a [ServiceInterface](#page-255-0). From a temporal perspective the enforcement of the capability

• the constructor of the respective ServiceSkeleton class (see

A failure of the capability enforcement (i.e., an invocation without appropriate modeling) shall be handled according to [SWS\_CORE\_00001]. c*[\(RS\\_SEC\\_03002,](#page-24-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

methods:

[\[SWS\\_CM\\_00196\]](#page-212-4))

*[RS\\_SEC\\_03008,](#page-24-7) [RS\\_SEC\\_03010\)](#page-24-8)*

place after the invocation of the following method:

*[\(RS\\_SEC\\_03002,](#page-24-6) [RS\\_SEC\\_03008,](#page-24-7) [RS\\_SEC\\_03010\)](#page-24-8)*

place after the invocation of the following method:

silently. c*[\(RS\\_SEC\\_03002,](#page-24-6) [RS\\_SEC\\_03008,](#page-24-7) [RS\\_SEC\\_03010\)](#page-24-8)*

shall take place after the invocation of the following method:

[\[SWS\\_CM\\_00141\]](#page-209-1))

[\[SWS\\_CM\\_00130\]](#page-198-3))

130 of 302

<span id="page-129-3"></span>*[RS\\_SEC\\_03008,](#page-24-7) [RS\\_SEC\\_03010\)](#page-24-8)*

**[SWS\_CM\_90006] Restrictions on using services** d Using a service instance shall be enabled depending on the presence of a [RPortPrototype](#page-250-2) referencing a [Servi](#page-255-0)[ceInterface](#page-255-0). From a temporal perspective the enforcement of the capability shall

• the constructor of the respective ServiceProxy class (see [\[SWS\\_CM\\_00131\]](#page-208-1))

A failure of the capability enforcement (i.e., an invocation without appropriate modeling) shall be handled according to [SWS\_CORE\_00001]. c*[\(RS\\_SEC\\_03002,](#page-24-6)*

In case of [\[SWS\\_CM\\_90002\]](#page-129-0) and [\[SWS\\_CM\\_90003\]](#page-129-1) dropping data, the application

A logging facility for security events is currently not defined in the AUTOSAR Adaptive Platform. Logging violations of access restrictions according to [\[SWS\\_CM\\_90001\]](#page-128-4), [\[SWS\\_CM\\_90002\]](#page-129-0), [\[SWS\\_CM\\_90003\]](#page-129-1), [\[SWS\\_CM\\_90005\]](#page-129-2) and [\[SWS\\_CM\\_90006\]](#page-129-3) is

SOME/IP communication can be transported via TCP and UDP. Therefore different security mechanism have to be available to secure the SOME/IP communication. The

SOME/IP supports one-to-many (unicast) and many-to-many (multicast) communication paradigms. These paradigms may switch at runtime for events (see [multicast-](#page-261-1)

It is therefore important to be aware of the limitations of the secure channel approach:

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-130-2"></span>multicast communication and SecOC does not offer confidentiality.

If events are transported using UDP and may be sent using multicast, they cannot be guaranteed confidential due to the fact that only SecOC can be used to secure

take place after the invocation of the following method:

up to the implementation or specific ECU projects.

following security protocols are currently supported:

*[RS\\_SEC\\_03008,](#page-24-7) [RS\\_SEC\\_03010\)](#page-24-8)*

<span id="page-130-0"></span>**7.5.2 Secure Communication**

<span id="page-130-1"></span>**7.5.2.1 SOME/IP Network binding**

• **Confidentiality of events**

Note:

will not be notified.

• TLS

• DTLS

• SecOC

• IPSec

[Threshold](#page-261-1)).

131 of 302

**[SWS\_CM\_90101] Secure UDP and TCP channel creation for TLS, DTLS and SecOC** d The Communication Management software shall create secure UDP channels according to the input for all [SecureComProps](#page-253-2) referenced by [ServiceIn](#page-254-2)[stanceToMachineMapping](#page-254-2) in the role [secureComPropsForUdp](#page-255-4). The Communication Management software shall create secure TCP channels according to the input for all [SecureComProps](#page-253-2) referenced by [ServiceInstanceToMachineMapping](#page-254-2) in the role [secureComPropsForTcp](#page-255-5). Secure channels may be shared by multiple [AdaptivePlatformServiceInstance](#page-216-2)s by multiplexing the communication, i.e. by

referencing the same [SecureComProps](#page-253-2) in the same role. c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-131-0"></span>**[SWS\_CM\_90102] Using secure TLS, DTLS and SecOC channels** d All communication triggered by a Skeleton or Proxy shall be sent via the respective secure channel according to the input. The appropriate secure channel is identified by examining the references to [SecureComProps](#page-253-2) of [ServiceInstanceToMachineMapping](#page-254-2) for the [AdaptivePlatformServiceInstance](#page-216-2) that is mapped to an [EthernetCommuni](#page-237-0)[cationConnector](#page-237-0) of a [Machine](#page-245-0) by this [ServiceInstanceToMachineMapping](#page-254-2).

In addition it is possible to define which elements of the [ServiceInterface](#page-255-0) of the particular [AdaptivePlatformServiceInstance](#page-216-2) needs to go via the secured channel. The selection of [ServiceInterface](#page-255-0) elements is done by the [ServiceInter](#page-256-4)[faceElementSecureComConfig](#page-256-4)that is aggregated by [AdaptivePlatformSer-](#page-216-2)

The following configuration in the [ServiceInterfaceElementSecureComConfig](#page-256-4)

be sent using the referenced secure channel.

The roles [methodCall](#page-257-4) and [methodReturn](#page-257-5) identify the method(s) that shall

The role [event](#page-256-5) identifies the event(s) that shall be sent using the referenced

The roles [fieldNotifier](#page-256-6), [getterCall](#page-256-7), [getterReturn](#page-256-8), [setterCall](#page-257-6) and [setterReturn](#page-257-7) identify the event and method(s) that shall be sent using the

The actual secure channel to be created is determined by the concrete sub-class of

<span id="page-131-1"></span>**[SWS\_CM\_90103] TLS secure channel for methods using reliable transport** d A

— AUTOSAR CONFIDENTIAL —

• a [TlsSecureComProps](#page-270-3) instance is referenced in the role [secureComProps-](#page-255-5)[ForTcp](#page-255-5) by a [ServiceInstanceToMachineMapping](#page-254-2) and a method of the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

A (D)TLS secure channel may provide authenticity, integrity and confidentiality.

[viceInstance](#page-216-2).

• **Methods**

• **Events**

• **Fields**

132 of 302

secure channel.

referenced secure channel.

c*[\(RS\\_SEC\\_04001,](#page-24-9) [RS\\_SEC\\_04003\)](#page-24-10)*

the [SecureComProps](#page-253-2) base-class.

TLS secure channel shall be created and used if

is applicable:

[AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this method is configured for transmission over "tcp" by [transportProtocol](#page-260-0)

<span id="page-132-0"></span>**[SWS\_CM\_90104] DTLS secure channel for methods using unreliable transport**

**[SWS\_CM\_90105] TLS secure channel for events using reliable transport** d A TLS

**[SWS\_CM\_90106] DTLS secure channel for events using unreliable transport** d A

**[SWS\_CM\_90107] TLS secure channel for fields** d The requirements [\[SWS\\_CM\\_90103\]](#page-131-1), [\[SWS\\_CM\\_90104\]](#page-132-0), [\[SWS\\_CM\\_90105\]](#page-132-1) and [\[SWS\\_CM\\_90106\]](#page-132-2) apply to fields in the same manner, since fields are a composition of methods and

<span id="page-132-4"></span>**[SWS\_CM\_90120] TLS client role of a Proxy** d The TLS secure channel shall be associated with the respective Proxy and the implementation shall act as a TLS client,

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• a [TlsSecureComProps](#page-270-3) instance is referenced in the role [secureComProps-](#page-255-4)[ForUdp](#page-255-4) by a [ServiceInstanceToMachineMapping](#page-254-2) and an event of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this event is configured for transmission over "udp" by [transportProtocol](#page-258-2) in

• a [TlsSecureComProps](#page-270-3) instance is referenced in the role [secureComProps-](#page-255-5)[ForTcp](#page-255-5) by a [ServiceInstanceToMachineMapping](#page-254-2) and an event of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this event is configured for transmission over "tcp" by [transportProtocol](#page-258-2) in

• a [TlsSecureComProps](#page-270-3) instance is referenced in the role [secureComProps-](#page-255-4)[ForUdp](#page-255-4) by a [ServiceInstanceToMachineMapping](#page-254-2) and a method of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this method is configured for transmission over "udp" by [transportProtocol](#page-260-0)

in the associated [SomeipMethodDeployment](#page-260-2).

in the associated [SomeipMethodDeployment](#page-260-2).

the associated [SomeipEventDeployment](#page-258-0).

the associated [SomeipEventDeployment](#page-258-0).

if the [AdaptivePlatformServiceInstance](#page-216-2) referenced in

DTLS secure channel shall be created and used if:

secure channel shall be created and used if:

d A DTLS secure channel shall be created and used if:

c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-132-1"></span>c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-132-2"></span>c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-132-3"></span>c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

133 of 302

events. c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

• [\[SWS\\_CM\\_90103\]](#page-131-1)

• [\[SWS\\_CM\\_90104\]](#page-132-0)

• [\[SWS\\_CM\\_90105\]](#page-132-1)

• [\[SWS\\_CM\\_90106\]](#page-132-2)

• [\[SWS\\_CM\\_90107\]](#page-132-3)

• [\[SWS\\_CM\\_90103\]](#page-131-1)

• [\[SWS\\_CM\\_90104\]](#page-132-0)

• [\[SWS\\_CM\\_90105\]](#page-132-1)

• [\[SWS\\_CM\\_90106\]](#page-132-2)

• [\[SWS\\_CM\\_90107\]](#page-132-3)

c*[\(RS\\_SEC\\_04004\)](#page-24-11)*

134 of 302

handshake is completed.

[\[SWS\\_CM\\_00196\]](#page-212-4))

is a [RequiredApServiceInstance](#page-251-0). c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

is a [ProvidedApServiceInstance](#page-248-0). c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-133-3"></span>their common channel shall be shared in the middleware.

<span id="page-133-2"></span>as if the peer was unreachable. c*[\(RS\\_SEC\\_04004\)](#page-24-11)*

server, if the [AdaptivePlatformServiceInstance](#page-216-2) referenced in

<span id="page-133-0"></span>**[SWS\_CM\_90121] TLS server role of a Skeleton** d The TLS secure channel shall be associated with the respective Skeleton and the implementation shall act as a TLS

According to the constraints [constr\_3485] and [constr\_3486] a Proxy and Skeleton cannot be bound to the identical local endpoint (IP address and port). Hence, a local endpoint can either act as a TLS client or as a TLS server exclusively. However, if multiple Proxys are bound to the same endpoint, their common channel shall be shared in the middleware. Likewise, if multiple Skeletons are bound to the same endpoint,

**[SWS\_CM\_90119] Behavior of a creating ServiceProxy over TLS or DTLS** d The instantiation according to [\[SWS\\_CM\\_00131\]](#page-208-1) shall trigger the asynchronous handshake.

<span id="page-133-1"></span>**[SWS\_CM\_90111] Behavior of a ServiceProxy over TLS before successful completion of the handshake** d The communication channel is ready as soon as the TLS

Therefore, the future returned by the following methods shall only be satisfied after the

• the Set() method of the respective Field class (see [\[SWS\\_CM\\_00113\]](#page-215-3))

• the Get() method of the respective Field class (see [\[SWS\\_CM\\_00112\]](#page-214-2))

If the handshake fails, error handling according to [SWS\_CORE\_00001] shall be done

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• the function call operator (operator()) of the respective Method class (see

handshake has finished and once the communication was successful:

**[SWS\_CM\_90112] Behavior of a ServiceProxy over DTLS before successful completion of the handshake** d The communication channel is ready as soon as the DTLS handshake is completed. Before completion the middleware shall drop all requests as

The rationale for choosing different behavior in [\[SWS\\_CM\\_90111\]](#page-133-1) and [\[SWS\\_CM\\_90112\]](#page-133-2) is to reflect the nature of the underlying transport. E.g. plain UDP would also silently discard packets that cannot be sent, where TCP would report

**[SWS\_CM\_90113] Behavior of a ServiceSkeleton over TLS before successful completion of the handshake** d The communication channel is ready as soon as the TLS handshake is completed. Therefore, [\[SWS\\_CM\\_10287\]](#page-48-1) and [\[SWS\\_CM\\_10319\]](#page-59-1) shall be extended to checking whether the TLS handshake did successfully finish.

Therefore, as if the proxy was not connected, the invocation of the following methods

• the Send() method of the respective Event class (see [\[SWS\\_CM\\_00162\]](#page-201-3))

• the Update() method of the respective Field class (see [\[SWS\\_CM\\_00119\]](#page-205-5))

<span id="page-134-3"></span>**[SWS\_CM\_90114] Behavior of a ServiceSkeleton over DTLS before successful completion of the handshake** d The communication channel is ready as soon as the TLS handshake is completed. Therefore, [\[SWS\\_CM\\_10287\]](#page-48-1) and [\[SWS\\_CM\\_10319\]](#page-59-1) shall be extended to checking whether the TLS handshake did successfully finish.

Therefore, as if the proxy was not connected, the invocation of the following methods

• the Send() method of the respective Event class (see [\[SWS\\_CM\\_00162\]](#page-201-3))

A SecOC secure channel may provide authenticity and integrity.

A SecOC secure channel shall be created and used if:

• the Update() method of the respective Field class (see [\[SWS\\_CM\\_00119\]](#page-205-5))

<span id="page-134-0"></span>**[SWS\_CM\_90108] SecOC secure channel for methods using reliable transport** d

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• A [SecOcSecureComProps](#page-252-3) instance is referenced in the role [secureComPro](#page-255-5)[psForTcp](#page-255-5) by a [ServiceInstanceToMachineMapping](#page-254-2) and a method of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this method of the [AdaptivePlatformServiceInstance](#page-216-2) is configured for transmission over "tcp" by [transportProtocol](#page-260-0) in the associated [Someip-](#page-260-2)

if the remote peer is unreachable. c*[\(RS\\_SEC\\_04004\)](#page-24-11)*

shall not result in sending any data:

shall not result in sending any data:

[MethodDeployment](#page-260-2).

c*[\(RS\\_SEC\\_04004\)](#page-24-11)*

c*[\(RS\\_SEC\\_04004\)](#page-24-11)*

<span id="page-134-1"></span>c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

135 of 302

<span id="page-134-2"></span>an error.

**[SWS\_CM\_90115] SecOC secure channel for methods using unreliable transport**

<span id="page-135-0"></span>**[SWS\_CM\_90109] SecOC secure channel for events using reliable transport** d A

<span id="page-135-2"></span>**[SWS\_CM\_90116] SecOC secure channel for events using unreliable transport** d

**[SWS\_CM\_90110] SecOC secure channel for fields** d The requirements [\[SWS\\_CM\\_90108\]](#page-134-0), [\[SWS\\_CM\\_90109\]](#page-135-0), [\[SWS\\_CM\\_90115\]](#page-134-1), [\[SWS\\_CM\\_90116\]](#page-135-2) apply to fields in the same manner, since fields are a composition of methods and events.

IPsec provides cryptographic protection for IP datagrams in IPv4 and IPv6 network

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• A [SecOcSecureComProps](#page-252-3) instance is referenced in the role [secureCom-](#page-255-4)[PropsForUdp](#page-255-4) by a [ServiceInstanceToMachineMapping](#page-254-2) and an event of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureCom-](#page-256-4)[Config](#page-256-4) and this event of the [AdaptivePlatformServiceInstance](#page-216-2) is configured for transmission over "udp" by [transportProtocol](#page-258-2) in the associated

• A [SecOcSecureComProps](#page-252-3) instance is referenced in the role [secureCom-](#page-255-5)[PropsForTcp](#page-255-5) by a [ServiceInstanceToMachineMapping](#page-254-2) and an event of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureCom-](#page-256-4)[Config](#page-256-4) and this event of the [AdaptivePlatformServiceInstance](#page-216-2) is configured for transmission over "tcp" by [transportProtocol](#page-258-2) in the associated

• A [SecOcSecureComProps](#page-252-3) instance is referenced in the role [secureComPro](#page-255-4)[psForUdp](#page-255-4) by a [ServiceInstanceToMachineMapping](#page-254-2) and a method of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this method of the [AdaptivePlatformServiceInstance](#page-216-2) is configured for transmission over "tcp" by [transportProtocol](#page-260-0) in the associated [Someip-](#page-260-2)

d A SecOC secure channel shall be created and used if:

SecOC secure channel shall be created and used if:

A SecOC secure channel shall be created and used if:

[MethodDeployment](#page-260-2).

[SomeipEventDeployment](#page-258-0).

[SomeipEventDeployment](#page-258-0).

c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-135-1"></span>c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-135-3"></span>packets.

136 of 302

**[SWS\_CM\_90117] IPsec secure channel between communication nodes** d An IPsec secure channel shall be created and used if an [AdaptivePlatformServi](#page-216-2)[ceInstance](#page-216-2) is mapped by [ServiceInstanceToMachineMapping](#page-254-2) to an [Ether](#page-237-0)[netCommunicationConnector](#page-237-0) that points with the [unicastNetworkEndpoint](#page-238-0) to

The [IPSecRule](#page-238-6)s in the [IPSecConfig](#page-238-5) define security associations between the [Net](#page-246-0)[workEndpoint](#page-246-0) that aggregates this [IPSecConfig](#page-238-5) and remote nodes that are de-

<span id="page-136-1"></span>**[SWS\_CM\_90118] Transport of Service communication over an IPsec security association** d If a communication connection is established between a Service Provider and Service Requester and the configured transport layer connection matches the defined security association then the IP packets exchanged between the Service

• the local Address (IP Address defined by the [networkEndpointAddress](#page-246-2), Port

• the remote Address (IP Address defined by the [remoteIpAddress](#page-239-1), Port and

• the [ServiceInstanceToMachineMapping](#page-254-2) for the [ProvidedApServiceIn-](#page-248-0)

• the [ServiceInstanceToMachineMapping](#page-254-2) for the [RequiredApServiceIn-](#page-251-0)

then the IP packets between the two nodes will be protected according to the configu-

DDS is built upon the Real-Time Publish-Subscribe (RTPS) wire protocol, which allows different implementations of the standard to interoperate at the wire level. The DDS-RTPS specification [\[18\]](#page-8-1) defines the wire protocol using a Model Driven Architecture; i.e., in terms of a Platform-Independent Model (PIM), which can be mapped to Platform Specific Models (PSM) targeting different transport protocols. In particular, [\[18\]](#page-8-1) defines a UDP PSM, and different DDS vendors have implemented TCP PSMs[12](#page-136-2), and Shared

<span id="page-136-2"></span><sup>12</sup>A standard TCP PSM for DDS-RTPS is under development, the RFP document is publicly available at the Object Management Group website: [https://www.omg.org/cgi-bin/doc.cgi?mars/](https://www.omg.org/cgi-bin/doc.cgi?mars/2017-9-24)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

a [NetworkEndpoint](#page-246-0) that aggregates an [IPSecConfig](#page-238-5).

Provider and Service Requester will be protected by IPsec.

equals the settings defined by

• this network connection is established

[stance](#page-248-0) and

[stance](#page-251-0) and

<span id="page-136-0"></span>**7.5.2.2 DDS**

[2017-9-24](https://www.omg.org/cgi-bin/doc.cgi?mars/2017-9-24).

137 of 302

In other words it means that if the IPsec security association defined by

Protocol defined by [udpRemotePort](#page-239-4) or [tcpRemotePort](#page-239-5))

ration that is also defined in the [IPSecRule](#page-238-6). c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

Memory PSMs for Inter-Process Communication (IPC).

and Protocol defined by [udpLocalPort](#page-239-2) or [tcpLocalPort](#page-239-3)) and

fined by the referenced [remoteIpAddress](#page-239-1). c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

For consistency with the secure channel modeling and secure communication mechanisms specified in [7.5.2.1,](#page-130-1) this section defines support for communication over the

Implementers of the DDS Network Binding who may want to provide transportindependent secure communication and fine-grained access control at the DDS Domain- and Topic-level may use the mechanisms defined in the DDS Security speci-

**[SWS\_CM\_90201] Secure channel creation** d Secure channels shall be created as

<span id="page-137-1"></span>**[SWS\_CM\_90202] Using secure channels** d Secure channels shall be used as spec-

**[SWS\_CM\_90203] TLS secure channel for methods using reliable transport** d A

The DataReaders and DataWriters associated with the method shall be configured to

<span id="page-137-3"></span>**[SWS\_CM\_90204] DTLS secure channel for methods using unreliable transport**

The DataReaders and DataWriters associated with the method shall be configured to

<span id="page-137-4"></span>**[SWS\_CM\_90205] TLS secure channel for events using reliable transport** d A TLS

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• A [TlsSecureComProps](#page-270-3) instance is referenced in the role [secureComProps-](#page-255-5)[ForTcp](#page-255-5) by a [ServiceInstanceToMachineMapping](#page-254-2) and an event of the

• a [TlsSecureComProps](#page-270-3) instance is referenced in the role [secureComProps-](#page-255-4)[ForUdp](#page-255-4) by a [ServiceInstanceToMachineMapping](#page-254-2) and a method of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this method is configured for transmission over "udp" by [transportProtocol](#page-232-3)

• a [TlsSecureComProps](#page-270-3) instance is referenced in the role [secureComProps-](#page-255-5)[ForTcp](#page-255-5) by a [ServiceInstanceToMachineMapping](#page-254-2) and a method of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secure channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this method is configured for transmission over "tcp" by [transportProtocol](#page-232-3)

following security protocols:

• DTLS, for secure communication over UDP.

• TLS, for secure communication over TCP.

• IPSec, for secure communication over IP.

<span id="page-137-0"></span>fication [\[23\]](#page-8-6) in accordance with [\[SWS\\_CM\\_90210\]](#page-138-4).

specified in [\[SWS\\_CM\\_90101\]](#page-130-2). c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

TLS secure channel shall be created and used if:

in the associated [DdsMethodDeployment](#page-231-6).

d A DTLS secure channel shall be created and used if:

in the associated [DdsMethodDeployment](#page-231-6).

operate over TLS. c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

operate over DTLS. c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

138 of 302

secure channel shall be created and used if:

<span id="page-137-2"></span>ified in [\[SWS\\_CM\\_90102\]](#page-131-0). c*[\(RS\\_SEC\\_04001,](#page-24-9) [RS\\_SEC\\_04003\)](#page-24-10)*

[AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this event is configured for transmission over "tcp" by [transportProtocol](#page-230-3) in

The DataReaders and DataWriters associated with the event shall be configured to

<span id="page-138-1"></span>**[SWS\_CM\_90206] DTLS secure channel for events using unreliable transport** d A

The DataReaders and DataWriters associated with the event shall be configured to

**[SWS\_CM\_90207] TLS secure channel for fields** d The requirements [\[SWS\\_CM\\_90203\]](#page-137-2), [\[SWS\\_CM\\_90204\]](#page-137-3), [\[SWS\\_CM\\_90205\]](#page-137-4) and [\[SWS\\_CM\\_90206\]](#page-138-1) apply to fields in the same manner, since fields are a composition of methods and

<span id="page-138-3"></span>**[SWS\_CM\_90209] IPsec secure channel between communication nodes and Transport of Service communication over an IPsec security association** d An IPsec secure channel shall be created and used according to the requirements and constraints specified in [\[SWS\\_CM\\_90117\]](#page-135-3) and [\[SWS\\_CM\\_90118\]](#page-136-1). c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-138-4"></span>**[SWS\_CM\_90210] Using the DDS Security standard plug-ins in the Adaptive Platform** d Implementers of the DDS binding may use the standard DDS Security plug-ins specified in [\[23\]](#page-8-6) instead of the security mechanisms defined in this document. The DDS Security plug-ins enable transport-independent secure communication and finegrained access control on the DDS Domains and Topics that are created as a result of the DDS network binding. These mechanisms shall be configured using the standard

When using DDS Security instead of the mechanisms specified in this document, [DdsProvidedServiceInstance](#page-232-0)s and [DdsRequiredServiceInstance](#page-233-2)s shall contain no [secureComConfig](#page-216-3) properties to ensure that the secure communi-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

cation relies solely on DDS Security mechanisms. c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

In the following chapter the functional API specification shall be described.

• a [TlsSecureComProps](#page-270-3) instance is referenced in the role [secureComProps-](#page-255-4)[ForUdp](#page-255-4) by a [ServiceInstanceToMachineMapping](#page-254-2) and an event of the [AdaptivePlatformServiceInstance](#page-216-2) is selected for transmission over the secured channel by the [ServiceInterfaceElementSecureComConfig](#page-256-4) and this event is configured for transmission over "udp" by [transportProtocol](#page-230-3) in

the associated [DdsEventDeployment](#page-230-1).

DTLS secure channel shall be created and used if:

the associated [DdsEventDeployment](#page-230-1).

Governance and Permission files specified in [\[23\]](#page-8-6).

operate over TLS. c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-138-2"></span>operate over DTLS. c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

events. c*[\(RS\\_SEC\\_04001\)](#page-24-9)*

<span id="page-138-0"></span>**7.6 Communication API**

139 of 302

<span id="page-139-0"></span>**7.6.1 Offer service**

<span id="page-139-3"></span>For the service offering C++ API reference, see chapter [8.1.3.2.](#page-198-0)

<span id="page-139-4"></span>[SWS\_CORE\_00001]. c*[\(RS\\_CM\\_00200,](#page-14-0) [RS\\_CM\\_00101\)](#page-13-0)*

spective protocol. c*[\(RS\\_CM\\_00101\)](#page-13-0)*

<span id="page-139-1"></span>**7.6.2 Service skeleton creation**

*[\(RS\\_CM\\_00101\)](#page-13-0)*

140 of 302

<span id="page-139-2"></span>**7.6.3 Processing of service methods**

**[SWS\_CM\_00102] Uniqueness of offered service** d The Communication Management shall check the offered service for uniqueness. If the implementation detects a duplication (i.e., a service with the same ServiceIdentifier and InstanceIdentifier is already registered), it shall perform error handling according to

**[SWS\_CM\_00103] Protocol where a service is offered** d When a new service is offered by the application, the Communication Management shall check over which protocols this service shall be offered. This information is configured in the class of [ServiceInterfaceDeployment](#page-256-0) referencing the offered [ServiceInterface](#page-255-0) in the role [serviceInterface](#page-256-9). According of the type of the [ServiceInterfaceDe](#page-256-0)[ployment](#page-256-0) the Communication Management shall trigger the service offering over re-

<span id="page-139-5"></span>**[SWS\_CM\_10410] InstanceIdentifier check during the creation of service skeleton** d The Communication Management shall check the value of the InstanceIdentifier argument: the identifier shall be unique, using the same instance identifier for the creation of more than one skeleton instance of the same service shall

<span id="page-139-6"></span>**[SWS\_CM\_10450] InstanceSpecifier check during the creation of service skeleton** d The Communication Management shall check the value of the Instance-Specifier argument: the specifier shall be unique, using the same instance specifier for the creation of more than one skeleton instance of the same service shall be han-

<span id="page-139-7"></span>**[SWS\_CM\_10451] InstanceIdentifierContainer check during the creation of service skeleton** d The Communication Management shall check the value of the InstanceIdentifierContainer argument: the container size shall be bigger than zero and the identifiers of the container shall be unique, having cotainer size of zero and using the same instance specifier for the creation of more than one skeleton instance of the same service shall be handled according to [SWS\_CORE\_00001]. c

<span id="page-139-8"></span>For the processing of service methods C++ API reference, see chapter [8.1.3.6.](#page-203-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For the service skeleton creation C++ API reference, see chapter [8.1.3.3.](#page-198-1)

cause error handling according to [SWS\_CORE\_00001]. c*[\(RS\\_CM\\_00101\)](#page-13-0)*

dled according to [SWS\_CORE\_00001]. c*[\(RS\\_CM\\_00101\)](#page-13-0)*

**[SWS\_CM\_10411] Service method processing modes** d The following service

vice method using the mechanism defined in [\[SWS\\_CM\\_00199\]](#page-204-1).

mechanisms in the implementation providing the service method.

<span id="page-140-3"></span>For the registering get handlers for fields C++ API reference, see chapter [8.1.3.7.](#page-204-0)

<span id="page-140-4"></span>For the registering set handlers for fields C++ API reference, see chapter [8.1.3.8.](#page-205-0)

**[SWS\_CM\_10413] Invoking SetHandlers** d The registered SetHandler shall be called by the implementation whenever the Communication Management receives a

Note: Upon a call to the SetHandler, the Service Provider has to validate the received field value (it can accept, modify or reject it). After that, it sets the new value in the

**[SWS\_CM\_10415] Notify the Field value after a call to the SetHandler function** d The Communication Management implementation shall take the effective field value returned by the SetHandler function, and send it back to the requester as return value of the set function (see [\[SWS\\_CM\\_00113\]](#page-215-3)), and to all the other subscribed entities via

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**[SWS\_CM\_10412] Invoking GetHandlers** d The registered GetHandler shall be called by the implementation whenever the Communication Management receives a

• **Polling**: Instead of calling a provided service method, the Communication Management software collects incoming service method invocations. The processing of each invocation is explicitly triggered by the implementation providing the ser-

• **Event-driven, concurrent**: The Communication Management software activates the invoked service method when the invocation arrives. Consumer concurrent calls are allowed and will be processed concurrently on provider side by using

• **Event-driven, sequential**: The Communication Management software activates the invoked service method when the invocation arrives. Consumer concurrent calls are allowed, but will not be processed concurrently on provider side, by instead executing them one after the other to avoid the need of synchronization

method processing modes shall be supported:

different threads.

c*[\(RS\\_CM\\_00211\)](#page-19-2)*

Get. c*[\(RS\\_CM\\_00218\)](#page-23-4)*

Set. c*[\(RS\\_CM\\_00218\)](#page-23-4)*

141 of 302

This is the default mode.

<span id="page-140-0"></span>**7.6.4 Registering get handlers for fields**

<span id="page-140-1"></span>**7.6.5 Registering set handlers for fields**

<span id="page-140-5"></span>future object (see [\[SWS\\_CM\\_00116\]](#page-205-3)).

<span id="page-140-2"></span>notification (see [\[SWS\\_CM\\_00119\]](#page-205-5)). c*[\(RS\\_CM\\_00218\)](#page-23-4)*

**[SWS\_CM\_00128] Ensuring the existence of valid Field values** d To ensure the existence of a valid field values upon a call to the Subscribe() method (see [\[SWS\\_CM\\_00141\]](#page-209-1)) or to the Get() method (see [\[SWS\\_CM\\_00112\]](#page-214-2)) the ara::com implementation shall do the following: If a service containing a Field is offered via a call to OfferService() (see [\[SWS\\_CM\\_00101\]](#page-198-2)), error handling according to [SWS\_CORE\_00001] shall be performed, if Update() has not been called yet and

• hasGetter = true and a GetHandler (eee [\[SWS\\_CM\\_00114\]](#page-204-3)) has not yet

<span id="page-141-5"></span>**[SWS\_CM\_00129] Ensuring the existence of SetHandler** d Upon a call to OfferService() in a skeleton implementation for a given service, error handling according to [SWS\_CORE\_00001] shall be performed, if for at least one contained Field having hasSetter = true no SetHandler (see [\[SWS\\_CM\\_00116\]](#page-205-3)) has been regis-

<span id="page-141-2"></span>**[SWS\_CM\_00124] Find service handler behavior** d After calling the StartFind-Service method, the FindServiceHandler shall be called by the Communication Management software to receive the found services. By the first call, the FindServiceHandler shall receive the initially known matches, if there are any. In following, the FindServiceHandler shall be called every time a new matching service

<span id="page-141-3"></span>**[SWS\_CM\_10382] Calling stop find service for already stopped finds** d Calls to the StopFindService method using a FindServiceHandle obtained from a StartFindService that already has been stopped shall be silently ignored. c

<span id="page-141-4"></span>For the receive event by getting triggered C++ API reference, see chapter [8.1.3.13.](#page-212-0)

as it is not guaranteed that the callback function is re-entrant. c*[\(RS\\_CM\\_00203\)](#page-16-0)*

**[SWS\_CM\_00182] Event Receive Handler call serialization** d The Communication Management shall serialize calls to the registered EventReceiveHandler function

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For the find service C++ API reference, see chapter [8.1.3.9.](#page-205-1)

one or more of the following applies:

• hasNotifier = true

been registered.

tered yet. c*[\(RS\\_CM\\_00218\)](#page-23-4)*

instance is found. c*[\(RS\\_CM\\_00102\)](#page-13-1)*

<span id="page-141-1"></span>**7.6.7 Receive event by getting triggered**

<span id="page-141-0"></span>**7.6.6 Find service**

*[\(RS\\_CM\\_00102\)](#page-13-1)*

142 of 302

c*[\(RS\\_CM\\_00218\)](#page-23-4)*

<span id="page-142-0"></span>**7.6.8 Call a service method**

<span id="page-142-2"></span>*[RS\\_CM\\_00213\)](#page-21-1)*

*[\(RS\\_CM\\_00225\)](#page-23-2)*

following requirements:

143 of 302

<span id="page-142-3"></span>For the call a service method C++ API reference, see chapter [8.1.3.14.](#page-212-1)

<span id="page-142-5"></span>*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00214\)](#page-22-3)*

<span id="page-142-1"></span>**7.6.9 Update notification events for fields**

provider side to the consumer.

service event using polling.

**[SWS\_CM\_10414] Initiate a method call** d At the point of time when the caller calls the method (see [\[SWS\\_CM\\_00196\]](#page-212-4)), the Communication Management software does not know yet if the result shall be returned with synchronous or asynchronous behavior. Therefore the Communication Management software shall instantiate the ara::core::Future object to be returned to the caller, but shall not perform actions which lead to uncontrolled context switches from the caller point of view, e.g. an asynchronous event-style mechanism for a wait-on-event. c*[\(RS\\_CM\\_00212,](#page-21-0)*

**[SWS\_CM\_10371] Context of return checked errors** d If during processing of a method call one of the checked errors (see [subsubsection](#page-192-0) [8.1.2.6\)](#page-192-0) occurs, the corresponding ara::core::ErrorCode shall be returned in the context of the ara::core::Future::GetResult()/ara::core::Future::get() call. c

**[SWS\_CM\_90436] No checked errors for Fire and Forget method calls** d There shall be no checked errors returned for Fire and Forget method calls. c

<span id="page-142-4"></span>**[SWS\_CM\_00120] Provision of an update notification event for a Field** d If [has-](#page-238-2)[Notifier](#page-238-2) is true, update notification events for the Field shall be provided as of the

• [\[SWS\\_CM\\_00141\]](#page-209-1) Method to subscribe to a service event. This subscribe leads immediately to a service event that contains the initial field value send from

• [\[SWS\\_CM\\_00172\]](#page-210-4), [\[SWS\\_CM\\_00173\]](#page-211-0), [\[SWS\\_CM\\_00174\]](#page-211-1) Methods to receive a

• [\[SWS\\_CM\\_00151\]](#page-209-2) Method to unsubscribe from a service event.

• [\[SWS\\_CM\\_00316\]](#page-209-3) Method to query the subscription state.

• [\[SWS\\_CM\\_00181\]](#page-212-2) Method to enable service event trigger.

• [\[SWS\\_CM\\_00182\]](#page-141-4) Event Receive Handler call serialization.

• [\[SWS\\_CM\\_00183\]](#page-212-3) Method to disable service event trigger.

• [\[SWS\\_CM\\_00333\]](#page-209-4) Method to set a subscription state change handler.

• [\[SWS\\_CM\\_00334\]](#page-209-5) Method to unset a subscription state change handler.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Except that the corresponding methods reside in the Field class instead of the Event

**[SWS\_CM\_10452] InstanceSpecifier translation to InstanceIdentifiers** d The Communication Management shall translate an InstancSpecifier to InstanceIdentifiers. Based on the match there shall be zero, 1 or multiple InstanceIdenti-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-143-1"></span>For the instance specifier translation C++ API reference, see chapter [8.1.3.17.](#page-215-1)

class. c*[\(RS\\_CM\\_00218\)](#page-23-4)*

fiers . c*[\(RS\\_CM\\_00207\)](#page-19-0)*

144 of 302

<span id="page-143-0"></span>**7.6.10 Instance Specifier Translation**

<span id="page-144-0"></span>**8 Communication API specification**

This chapter describes the header files of the ara::com API.

specific for a header file are described in own sub-chapters.

<namespace[0]>/<namespace[1]>/.../<namespace[n]>/

in [\[SWS\\_CM\\_01005\]](#page-145-0) and [\[SWS\\_CM\\_10375\]](#page-149-4). c*[\(RS\\_CM\\_00001\)](#page-12-1)*

the C++ language binding is implemented.

<span id="page-144-1"></span>**8.1 C++ language binding**

<span id="page-144-2"></span>**8.1.1 API Header files**

ology Specification [\[24\]](#page-8-7).

within the folder:

<span id="page-144-5"></span>*[\(RS\\_CM\\_00001\)](#page-12-1)*

145 of 302

<span id="page-144-3"></span>**8.1.1.1 Service header files**

<span id="page-144-4"></span>to use the communication management.

where:

The adaptive platform supports multiple language bindings. At the current state only

The so-called input for the header files are the AUTOSAR metamodel classes within the [ServiceInterface](#page-255-0) description, as defined in the AUTOSAR Adaptive Method-

The following requirements are applicable for all header files; requirements which are

The required folder structure for the ARA public header files is defined by [SWS\_AP\_00001] in AUTOSAR SWS General [\[25\]](#page-8-8). This applies to the *Types header file*, but the folder structure for the *Service header file*s, *Common header file*s, and the

**[SWS\_CM\_01020] Folder structure** d The *Service header file*s defined by [\[SWS\\_CM\\_01002\]](#page-144-4), the *Common header file*s defined by [\[SWS\\_CM\\_01012\]](#page-147-2), and the *Implementation Types header file*s defined by [\[SWS\\_CM\\_10373\]](#page-149-2) shall be located

<namespace[0]> ... <namespace[n]> are the namespace names as defined

The *Service header file*s are the central definition of the ara::com API and any associated data structures that are required by the AdaptiveApplication software components

**[SWS\_CM\_01002] Service header files existence** d The communication management shall provide one *Proxy header file* and one *Skeleton header file* for each [Ser](#page-255-0)[viceInterface](#page-255-0) defined in the input by using the file name <name>\_proxy.h for the *Proxy header file* and <name>\_skeleton.h for the *Skeleton header file*, where <name> is the [ServiceInterface](#page-255-0).[shortName](#page-251-4) converted to lower-case letters. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-144-6"></span>*Implementation Types header file*s is derived from the namespace hierarchy.

**[SWS\_CM\_01004] Inclusion of common header file** d The *Proxy* and *Skeleton*

<namespace[0]> ... <namespace[n]> are the namespace names as defined in [\[SWS\\_CM\\_01005\]](#page-145-0) and [\[SWS\\_CM\\_10375\]](#page-149-4). <name> is the the [ServiceInter-](#page-255-0)

Namespaces are used to separate the definition of services from each other to prevent

**[SWS\_CM\_01005] Namespace of Service header files** d Based on the [symbol](#page-243-1) attributes of the ordered [SymbolProps](#page-269-1) aggregated by [PortInterface](#page-247-0) in role [name-](#page-247-1)

[face](#page-255-0).[shortName](#page-251-4) converted to lower-case letters. c*[\(RS\\_CM\\_00001\)](#page-12-1)*

<span id="page-145-0"></span>name conflicts and they allow to use reasonably short names.

[space](#page-247-1), the C++ namespace of the *Service header file* shall be: <sup>1</sup> namespace <ServiceInterface.namespace[0].symbol> { <sup>2</sup> namespace <ServiceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <ServiceInterface.namespace[n].symbol> {

<sup>6</sup> } // namespace <ServiceInterface.namespace[n].symbol>

<sup>8</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>9</sup> } // namespace <ServiceInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. c*[\(RS\\_CM\\_00002\)](#page-12-2)*

Starting from the innermost namespace as defined by [\[SWS\\_CM\\_01005\]](#page-145-0), there are additional C++ namespaces for the proxy or the skeleton and for the events and methods. These namespaces are used for the declarations and definitions as described in

**[SWS\_CM\_01006] Service skeleton namespace** d The C++ namespace for a specific

<span id="page-145-2"></span>**[SWS\_CM\_01007] Service proxy namespace** d The C++ namespace for a specific

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> #include "<namespace[0]>/<namespace[1]>/.../<namespace[n]>/<name>

*header file* shall include the *Common header file*:

\_common.h"

<sup>3</sup> namespace <...> {

<sup>7</sup> } // namespace <...>

service skeleton class shall be: <sup>1</sup> namespace skeleton {

<sup>3</sup> } // namespace skeleton

service proxy class shall be: <sup>1</sup> namespace proxy {

<sup>3</sup> } // namespace proxy

<sup>5</sup> ...

<span id="page-145-1"></span>chapter [8.1.3.](#page-196-0)

<sup>2</sup> ...

<sup>2</sup> ...

146 of 302

c*[\(RS\\_CM\\_00002\)](#page-12-2)*

<span id="page-145-3"></span>c*[\(RS\\_CM\\_00002\)](#page-12-2)*

where:

**[SWS\_CM\_01009] Service events namespace** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of events within the namespace

<span id="page-146-0"></span>**[SWS\_CM\_01015] Service methods namespace** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of methods within the namespace

<span id="page-146-1"></span>**[SWS\_CM\_01031] Service fields namespace** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of fields within the namespace defined

As a summary of the C++ namespace requirements [\[SWS\\_CM\\_01005\]](#page-145-0), [\[SWS\\_CM\\_01006\]](#page-145-1), and [\[SWS\\_CM\\_01009\]](#page-145-3), the namespace hierarchy in the *Skeleton*

defined by [\[SWS\\_CM\\_01006\]](#page-145-1) and [\[SWS\\_CM\\_01007\]](#page-145-2) respectively:

defined by [\[SWS\\_CM\\_01006\]](#page-145-1) and [\[SWS\\_CM\\_01007\]](#page-145-2) respectively:

by [\[SWS\\_CM\\_01006\]](#page-145-1) and [\[SWS\\_CM\\_01007\]](#page-145-2) respectively:

 namespace <ServiceInterface.namespace[0].symbol> { namespace <ServiceInterface.namespace[1].symbol> {

namespace <ServiceInterface.namespace[n].symbol> {

} // namespace <ServiceInterface.namespace[n].symbol>

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

namespace events {

} // namespace events

namespace methods {

namespace fields {

*header file* looks like:

namespace <...> {

namespace skeleton {

} // namespace events

} // namespace methods

} // namespace fields

} // namespace skeleton

} // namespace <...>

namespace events {

namespace methods {

namespace fields {

} // namespace fields

c*[\(RS\\_CM\\_00002,](#page-12-2) [RS\\_CM\\_00216\)](#page-22-4)*

} // namespace methods

...

...

...

 ...

147 of 302

...

...

...

c*[\(RS\\_CM\\_00002\)](#page-12-2)*

c*[\(RS\\_CM\\_00002\)](#page-12-2)*

<sup>23</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>24</sup> } // namespace <ServiceInterface.namespace[0].symbol>

<sup>1</sup> namespace <ServiceInterface.namespace[0].symbol> { <sup>2</sup> namespace <ServiceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <ServiceInterface.namespace[n].symbol> {

<sup>21</sup> } // namespace <ServiceInterface.namespace[n].symbol>

<sup>23</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>24</sup> } // namespace <ServiceInterface.namespace[0].symbol>

The *Common header file* includes the ara::com specific type declarations derived from the [ApApplicationError](#page-217-2)s composed by a particular [ServiceInterface](#page-255-0) as well

**[SWS\_CM\_01012] Common header file existence** d The communication management shall provide a *Common header file* for each [ServiceInterface](#page-255-0) defined in the input by using the file name <name>\_common.h, where <name> is the [ServiceIn-](#page-255-0)

As a minimal requirement, the *Types header file* and the *Implementation Types header*

**[SWS\_CM\_01001] Inclusion of Types header file** d The *Common header file* shall

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-147-2"></span>Service Identifier type declarations related to a particular [ServiceInterface](#page-255-0).

[terface](#page-255-0).[shortName](#page-251-4) converted to lower-case letters. c*[\(RS\\_CM\\_00001\)](#page-12-1)*

hierarchy in the *Proxy header file* looks like:

<sup>3</sup> namespace <...> {

<sup>5</sup> namespace proxy {

<sup>7</sup> namespace events {

<sup>11</sup> namespace methods {

<sup>15</sup> namespace fields {

<sup>9</sup> } // namespace events

<sup>13</sup> } // namespace methods

<sup>17</sup> } // namespace fields

<sup>20</sup> } // namespace proxy

<sup>22</sup> } // namespace <...>

<span id="page-147-0"></span>**8.1.1.2 Common header file**

<span id="page-147-1"></span>*files* need to be included.

<span id="page-147-3"></span>c*[\(RS\\_CM\\_00001\)](#page-12-1)*

148 of 302

include the *Types header file*:

<sup>1</sup> #include "ara/com/types.h"

6

10

14

18 <sup>19</sup> ...

<sup>8</sup> ...

<sup>12</sup> ...

<sup>16</sup> ...

As a summary of the C++ namespace requirements [\[SWS\\_CM\\_01005\]](#page-145-0), [\[SWS\\_CM\\_01007\]](#page-145-2), [\[SWS\\_CM\\_01009\]](#page-145-3), and [\[SWS\\_CM\\_01015\]](#page-146-0), the namespace

**[SWS\_CM\_10372] Inclusion of Implementation Types header files** d The *Common header file* shall include the *Implementation Types header files* of those [CppImple](#page-227-0)[mentationDataType](#page-227-0)s that are actually *used* by the particular [ServiceInterface](#page-255-0): <sup>1</sup> #include "<namespace[0]>/<namespace[1]>/.../<namespace[n]>/impl\_type\_<

where <namespace[0..n]> is the namespace hierarchy defined in [\[SWS\\_CM\\_10375\]](#page-149-4), and <symbol> is the [Cpp Implementation Data Type](#page-173-3) [symbol](#page-173-3) according to section [8.1.2.5.2](#page-173-4) converted to lower-case letters. c

It is not mandatory that all declarations and definitions are located directly in the *Common header file*. A Communication Management implementation might also distribute the declarations and definitions into different header files, but at least all those header

**[SWS\_CM\_10370] Common header file for Application Errors** d The *Common header file* shall include the class definitions for all ApApplicationErrorDomains for the [ApApplicationError](#page-217-2)s of a [ServiceInterface](#page-255-0) according to

<span id="page-148-2"></span>**[SWS\_CM\_01017] Service Identifier Type definitions in Common header file** d The *Common header file* shall include the information to identify the service type according

<span id="page-148-4"></span>**[SWS\_CM\_01008] Namespace for Service Identifier Type definitions** d The declarations and definitions according to [\[SWS\\_CM\\_01017\]](#page-148-2) shall be located in the C++ namespace as defined by [\[SWS\\_CM\\_01005\]](#page-145-0) to match to the namespace of the re-

The *Types header file* includes the data type definitions which are specific for the ara::com API. Such data type definitions are used in the standardized proxy and skele-

**[SWS\_CM\_01013] Types header file existence** d The communication management shall provide a *Types header file* by using the file name types.h. c*[\(RS\\_CM\\_00001\)](#page-12-1)*

<span id="page-148-5"></span>**[SWS\_CM\_01018] Types header file namespace** d The C++ namespace for the data

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

symbol>.h"

<span id="page-148-3"></span>files need to be included into the *Common header file*.

to the requirement [\[SWS\\_CM\\_01010\]](#page-151-2). c*[\(RS\\_CM\\_00001\)](#page-12-1)*

lated skeleton and proxy header file. c*[\(RS\\_CM\\_00002\)](#page-12-2)*

type definitions included by the *Types header file* shall be:

[\[SWS\\_CM\\_11266\]](#page-193-3). c*[\(RS\\_CM\\_00001\)](#page-12-1)*

<span id="page-148-0"></span>**8.1.1.3 Types header file**

<sup>1</sup> namespace ara { <sup>2</sup> namespace com {

<sup>4</sup> } // namespace com <sup>5</sup> } // namespace ara

<sup>3</sup> ...

149 of 302

c*[\(RS\\_CM\\_00002\)](#page-12-2)*

<span id="page-148-1"></span>ton interfaces defined in chapter [8.1.3.](#page-196-0)

*[\(RS\\_CM\\_00001\)](#page-12-1)*

It is not mandatory that all data type definitions are located directly in the *Types header file*. A Communication Management implementation might also distribute the definitions into different header files, but at least all those header files need to be included

<span id="page-149-1"></span>**[SWS\_CM\_01019] Data Type declarations in Types header file** d The *Types header file* shall include the data type definitions according to [\[SWS\\_CM\\_00300\]](#page-155-2), [\[SWS\\_CM\\_00301\]](#page-158-3), [\[SWS\\_CM\\_00302\]](#page-152-0), [\[SWS\\_CM\\_00303\]](#page-153-0), [\[SWS\\_CM\\_00304\]](#page-154-0), [\[SWS\\_CM\\_00383\]](#page-155-1), [\[SWS\\_CM\\_00306\]](#page-156-0), [\[SWS\\_CM\\_00307\]](#page-157-1), [\[SWS\\_CM\\_00308\]](#page-157-0), [\[SWS\\_CM\\_00309\]](#page-157-2), [\[SWS\\_CM\\_00310\]](#page-158-1), and [\[SWS\\_CM\\_00311\]](#page-158-2). c*[\(RS\\_CM\\_00001\)](#page-12-1)*

The *Implementation Types header files* include the ara::com specific type declarations derived from the [CppImplementationDataType](#page-227-0)s created from the definitions of AUTOSAR meta model classes within the [ServiceInterface](#page-255-0) description. Such

**[SWS\_CM\_10373] Implementation Types header files existence** d The communication management shall provide an *Implementation Types header file* for each [CppImplementationDataType](#page-227-0) defined in the input by using the file name impl\_type\_<symbol>.h, where <symbol> is the [Cpp Implementation Data](#page-173-3) [Type symbol](#page-173-3) according to section [8.1.2.5.2](#page-173-4) converted to lower-case letters. c

The *Implementation Types header files* might need to include other header files, e.g.

**[SWS\_CM\_10374] Data Type definitions for AUTOSAR Data Types in Implementation Types header files** d The *Implementation Types header files* shall include the type definitions and structure and class definitions for all the AUTOSAR Data Types according to [\[SWS\\_CM\\_00402\]](#page-173-1), [\[SWS\\_CM\\_00403\]](#page-174-0), [\[SWS\\_CM\\_00404\]](#page-175-0), [\[SWS\\_CM\\_00405\]](#page-177-0), [\[SWS\\_CM\\_00406\]](#page-181-0), [\[SWS\\_CM\\_00407\]](#page-183-0), [\[SWS\\_CM\\_00408\]](#page-184-0), [\[SWS\\_CM\\_00409\]](#page-186-0), [\[SWS\\_CM\\_00410\]](#page-190-0) and [\[SWS\\_CM\\_00424\]](#page-190-1). c*[\(RS\\_CM\\_00001\)](#page-12-1)*

<span id="page-149-4"></span>**[SWS\_CM\_10375] Implementation Types header file namespace** d The C++ namespace of the *Implementation Types header file* for a given [CppImplementation-](#page-227-0)[DataType](#page-227-0) is defined via the aggregated [namespace](#page-227-3). Based on the [symbol](#page-243-1) attributes of the ordered [SymbolProps](#page-269-1) aggregated by [CppImplementationDataType](#page-227-0) in role [namespace](#page-227-3), the C++ namespace of the *Implementation Types header file* shall be:

<sup>1</sup> namespace <CppImplementationDataType.namespace[0].symbol> { <sup>2</sup> namespace <CppImplementationDataType.namespace[1].symbol> {

<sup>4</sup> namespace <CppImplementationDataType.namespace[n].symbol> {

<sup>6</sup> } // namespace <CppImplementationDataType.namespace[n].symbol>

<sup>8</sup> } // namespace <CppImplementationDataType.namespace[1].symbol> <sup>9</sup> } // namespace <CppImplementationDataType.namespace[0].symbol>

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

into the *Types header file*.

*[\(RS\\_CM\\_00001\)](#page-12-1)*

<sup>3</sup> namespace <...> {

<sup>7</sup> } // namespace <...>

<sup>5</sup> ...

150 of 302

<span id="page-149-0"></span>**8.1.1.4 Implementation Types header files**

<span id="page-149-2"></span>data type declarations are described in detail in chapter [8.1.2.5.](#page-169-0)

<span id="page-149-3"></span>for ara::core::String or ara::core::Vector.

with all namespace names converted to lower-case letters. c*[\(RS\\_CM\\_00002\)](#page-12-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

151 of 302

This chapter describes the data types used by the ara::com API, both the specific ones which are part of the standardized proxy and skeleton interfaces, and the ones derived

The data types described in this chapter are derived from the ara::com API design and as a part of the API, they are used to identify a specific service or service instance.

A service can be identified at least by a fully qualified name and a version. The ServiceIdentifier is not visible in the ara::com API, as the specific service skeleton and proxy class itself represent the service type, but the ServiceIdentifier is needed for the implementation of the Communication Management software. It is defined here

**[SWS\_CM\_01010] Service Identifier and Service Version Classes** d The Communication Management shall provide a C++ class named [ServiceInter](#page-255-0)[face](#page-255-0).[shortName](#page-251-4). The class contains at least a fully qualified name identifier (ServiceIdentifier) and a service version (ServiceVersion). The exact types of ServiceIdentifier and ServiceVersion are specific to the Communication Management software provider. Their concrete realization is implementation defined. To allow for logging and for storing and managing in C++ container classes by the using application, however, the types of both classes shall satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[26\]](#page-8-9). These requirements are fulfilled if the operators operator==,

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

<span id="page-151-1"></span>**8.1.2.1 Service Identifier Data Types**

<span id="page-151-2"></span>to guarantee a minimum amount of information.

<sup>1</sup> class <ServiceInterface.shortName> {

<sup>11</sup> ara::core::string\_view toString() const;

<sup>18</sup> ara::core::string\_view toString() const;

<sup>7</sup> class ServiceIdentifierType {

<sup>14</sup> class ServiceVersionType {

<sup>2</sup> public:

<sup>5</sup> }; 6

<sup>12</sup> }; 13

<sup>19</sup> };

152 of 302

<span id="page-151-0"></span>**8.1.2 API Data Types**

There might exist different instances of exactly the same service in the system. To handle this, an InstanceIdentifier or an InstanceSpecifier are used to identify a specific instance of a service. These are a necessary parameter of the API defined

• on service skeleton side, it types the parameter needed to identify the service instance when creating an instance by

• on service proxy side, it types the parameter needed to identify the service instance when searching for a specific instance by [\[SWS\\_CM\\_00122\]](#page-205-2) or

<span id="page-152-2"></span>**[SWS\_CM\_00350] Instance Specifier Class** d The class InstanceSpecifier is specified inside Adaptive Core Types, see also document

<span id="page-152-0"></span>**[SWS\_CM\_00302] Instance Identifier Class** d The Communication Management shall provide a class InstanceIdentifier. It only contains instance information, but does not contain a fully qualified name, which would also have service type infor-

The definition of the InstanceIdentifier can be extended by the Communication Management software provider, but at least the given class constructor, the class method signatures, and the static member Any must be preserved. InstanceIdentifier shall further satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[26\]](#page-8-9) to allow for logging of InstanceIdentifiers as well as storing and managing InstanceIdentifiers in C++ container classes by the using application. These requirements are fulfilled if the operators operator==, operator<, and operator=

[\[SWS\\_CM\\_00130\]](#page-198-3),[\[SWS\\_CM\\_00152\]](#page-199-0),[\[SWS\\_CM\\_00153\]](#page-200-0).

c*[\(RS\\_CM\\_00200\)](#page-14-0)*

for both the skeleton and proxy side:

[\[SWS\\_CM\\_00123\]](#page-206-0).

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

mation.

<sup>2</sup> public:

153 of 302

4

<sup>10</sup> };

SWS\_AdaptiveCoreTypes\_903 chapter 5.15.

as well as a toString() method is provided.

<sup>6</sup> ara::core::string\_view toString() const;

<sup>5</sup> explicit InstanceIdentifier(ara::core::string\_view value);

<sup>9</sup> InstanceIdentifier& operator=(const InstanceIdentifier& other);

<span id="page-152-1"></span>**[SWS\_CM\_00319] Instance Identifier Container Class** d The Communication Management shall provide the definition of a InstanceIdentifierContainer. The container holds a list of InstanceIdentifier. The assigned data type is allowed to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>7</sup> bool operator==(const InstanceIdentifier& other) const; <sup>8</sup> bool operator<(const InstanceIdentifier& other) const;

<sup>3</sup> static const InstanceIdentifier Any;

c*[\(RS\\_CM\\_00101,](#page-13-0) [RS\\_CM\\_00102\)](#page-13-1)*

<sup>1</sup> class InstanceIdentifier {

be changed by the Communication Management software provider, but must adhere to the *general container requirements* according to table 96 of section 23.2.1 and the *sequence container requirements* according to table 100 of section 23.2.3 of [\[26\]](#page-8-9). A

<sup>1</sup> using InstanceIdentifierContainer = ara::core::Vector<InstanceIdentifier>;

The following data types are used for the handling of services on the service consumer

To identify a triggered request to find a service, the StartFindService method of [\[SWS\\_CM\\_00123\]](#page-206-0) returns a FindServiceHandle which is used as parameter to

**[SWS\_CM\_00303] Find Service Handle** d The Communication Management shall provide the definition of an opaque FindServiceHandle with exactly this name. FindServiceHandle shall satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[26\]](#page-8-9) to allow storing and managing FindServiceHandles in C++ container classes by the using application. These requirements are fulfilled if the following operators are provided: operator==, operator<, and operator=. The exact definition of FindServiceHandle is communication management implementation specific. c

<span id="page-153-0"></span>cancel this request with StopFindService as described in [\[SWS\\_CM\\_00125\]](#page-207-0).

For example, a definition of FindServiceHandle could look like this:

<sup>8</sup> FindServiceHandle& operator=(const FindServiceHandle& other);

The usage of the API to find service instances, as defined in [\[SWS\\_CM\\_00122\]](#page-205-2) and [\[SWS\\_CM\\_00123\]](#page-206-0), provides a *handle container* holding a list of *handle*s. Each *handle* represents an existing service instance and by passing the *handle* as parameter to the proxy constructor [\[SWS\\_CM\\_00131\]](#page-208-1), it allows the ara::com API user to create a proxy

**[SWS\_CM\_00312] Handle Type Class** d The Communication Management shall provide the definition of HandleType. It types the handle for a specific service instance and shall contain the information that is needed to create a ServiceProxy. The definition of the HandleType can be extended by the Communication Management software provider, but at least the given class and class method signatures must be

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>6</sup> bool operator==(const FindServiceHandle& other) const; <sup>7</sup> bool operator<(const FindServiceHandle& other) const;

ara::core::Vector for example fulfills these requirements.

side, therefore they are part of the API defined for the proxy side.

c*[\(RS\\_CM\\_00101,](#page-13-0) [RS\\_CM\\_00102\)](#page-13-1)*

*[\(RS\\_CM\\_00102\)](#page-13-1)*

<sup>1</sup> struct FindServiceHandle {

<sup>4</sup> std::uint32\_t uid;

5

<sup>9</sup> ... <sup>10</sup> };

preserved.

154 of 302

<sup>2</sup> internal::ServiceId service\_id; <sup>3</sup> internal::InstanceId instance\_id;

<span id="page-153-1"></span>instance to access this service instance.

HandleType shall satisfy the EqualityComparable requirements according to table 17 and the LessThanComparable requirements according to table 18 of section 17.6.3.1 of [\[26\]](#page-8-9). These requirements are fulfilled if the following operators are provided: operator== and operator<. This, together with [\[SWS\\_CM\\_00317\]](#page-154-1) and [\[SWS\\_CM\\_00318\]](#page-154-2), allows storing and managing HandleTypes in C++ container

The definition of the HandleType class shall be located inside the ServiceProxy class defined by [\[SWS\\_CM\\_00004\]](#page-196-2). This allows the Communication Management software to provide handles with different implementation dependent on the binding

Since the Communication Management software is responsible for creation of handles and the application just uses instances of it, the constructor signature is not part of the

<span id="page-154-1"></span>**[SWS\_CM\_00317] Copy semantics of handle Type Class** d The Communication Management shall provide the possibility to copy construct and copy assign a Han-

<span id="page-154-2"></span>**[SWS\_CM\_00318] Move semantics of handle Type Class** d The Communication Management shall provide the possibility to move construct and move assign a Han-

<span id="page-154-0"></span>**[SWS\_CM\_00304] Service Handle Container** d The Communication Management shall provide the definition of a ServiceHandleContainer. The container holds a list of service handles and is used as a return value of the FindService methods. The assigned data type is allowed to be changed by the Communication Management software provider, but must adhere to the *general container requirements* according to table 96 of section 23.2.1 and the *sequence container requirements* according to table 100 of section 23.2.3 of [\[26\]](#page-8-9). A ara::core::Vector for example fulfills these

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

classes by the using application.

<sup>3</sup> bool operator==(const HandleType& other) const; <sup>4</sup> bool operator<(const HandleType& other) const;

<sup>5</sup> const ara::com::InstanceIdentifier& GetInstanceId() const;

to the represented service.

HandleType specification.

dleType instance from another instance.

dleType instance from another instance.

HandleType& operator=(HandleType &&);

<sup>2</sup> using ServiceHandleContainer = ara::core::Vector<T>;

HandleType(HandleType &&);

HandleType& operator=(const HandleType&);

HandleType(const HandleType&);

<sup>1</sup> class HandleType {

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

requirements.

155 of 302

<sup>1</sup> template <typename T>

<sup>2</sup> public:

<sup>6</sup> };

The possibility to continuously find services by registering a *handler function* as defined in [\[SWS\\_CM\\_00123\]](#page-206-0) requires a definition of such a *handler function*. The function

<span id="page-155-1"></span>**[SWS\_CM\_00383] Find Service Handler** d The Communication Management shall provide the definition of FindServiceHandler as a function wrapper for the handler function that gets called by the Communication Management software in case the service availability changes. It takes as input parameter a handle container containing handles for all matching service instances and a FindServiceHandle which can be used to invoke StopFindService (see [\[SWS\\_CM\\_00125\]](#page-207-0)) from within the Find-

<sup>3</sup> std::function<void(ServiceHandleContainer<T>, FindServiceHandle)>;

See [\[SWS\\_CM\\_00304\]](#page-154-0) for the type definition of ServiceHandleContainer.

Event handling on receiver side is based on queued communication with configurable caches. Beside the cache size, the Communication Management requests the update policy of the application local cache for the specific event when subscribing to a specific

**[SWS\_CM\_00300] Event Cache Update Policy** d The Communication Management shall provide an enumeration EventCacheUpdatePolicy which defines the policy of

• kLastN: With this policy, for each call of Update the new available events are added to the cache. If they do not fit into the cache, the least recently used entries

• kNewestN: With this policy, for each call of Update the cache gets cleared first and then filled with the new available events. Even if no event has arrived since

See ARAComAPI explanatory document [\[1\]](#page-7-2) for more details on the event cache policy.

After the receiver subscribed to an event, the method GetCachedSamples as defined in [\[SWS\\_CM\\_00173\]](#page-211-0) is used to retrieve the *data samples* of that event. It returns a

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the event cache update. The following policies shall be supported:

the last call to Update, the cache gets cleared.

<sup>1</sup> enum class EventCacheUpdatePolicy : uint8\_t {

implementation itself must be provided by the proxy user.

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

ServiceHandler. <sup>1</sup> template <typename T> <sup>2</sup> using FindServiceHandler =

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

<span id="page-155-0"></span>**8.1.2.2 Event Related Data Types**

<span id="page-155-2"></span>event by [\[SWS\\_CM\\_00141\]](#page-209-1).

are discarded first.

c*[\(RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00203\)](#page-16-0)*

<sup>2</sup> kLastN, <sup>3</sup> kNewestN

156 of 302

<sup>4</sup> };

*Sample Container* containing *Sample Pointer*s to the data samples stored in the event

SamplePtr behaves similar to std::shared\_ptr but it may be implemented with a subset of features. It also contains an additional method GetE2ECheckStatus of the

**[SWS\_CM\_00306] Sample Pointer** d The Communication Management shall provide a SamplePtr template which provides a pointer to a managed data object. The implementation shall at least contain the following constructors, assign operators and

//Returns the number of SamplePtr objects referring the same managed object

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

cache. A *Sample Pointer* is an alias for an event data type pointer.

<span id="page-156-0"></span>referred sample.

template< class... Types >

// Default constructor

// Copy constructor

// Move constructor

constexpr SamplePtr() noexcept;

SamplePtr( SamplePtr&& ) noexcept;

// Default copy assignment operator

// Dereferences the stored pointer T& operator\*() const noexcept; T\* operator->() const noexcept;

void Swap ( SamplePtr& ) noexcept;

//Checks if the stored pointer is null explicit operator bool () const noexept;

// Move assignment operator

// Swaps the managed object

//Returns the stored object T\* Get () const noexcept;

long UseCount () const noexcept;

// Returns the end 2 end protection check result E2ECheckStatus GetE2ECheckStatus() const noexcept;

void Reset (T\* ) ;

157 of 302

//Replaces the managed object

SamplePtr ( const SamplePtr& ) noexcept;

SamplePtr& operator=( const SamplePtr& ) noexcept;

SamplePtr& operator=( SamplePtr&& ) noexcept;

class SamplePtr {

methods:

<span id="page-157-3"></span>**[SWS\_CM\_90420] E2ECheckStatus of a sample** d The SamplePtr shall provide the access to the E2ECheckStatus of each sample by means of the method

<span id="page-157-1"></span>**[SWS\_CM\_00307] Sample Container** d The Communication Management shall provide the definition of SampleContainer. The container holds a list of pointers to data samples and is received via event communication. The assigned data type is allowed to be changed by the Communication Management software provider, but must adhere to the *general container requirements* according to table 96 of section 23.2.1 and the *sequence container requirements* according to table 100 of section 23.2.3 of [\[26\]](#page-8-9). A

On the event provider side, it is possible to let the Communication Management allocate the memory for the storage of the data before sending it as defined in [\[SWS\\_CM\\_90438\]](#page-202-2). A *Sample Allocatee Pointer* is an alias for an event data type

<span id="page-157-0"></span>**[SWS\_CM\_00308] Sample Allocatee Pointer** d The Communication Management shall provide the definition of SampleAllocateePtr as a pointer to a data sample allocated by the Communication Management implementation. The implementation is

The event receiver can register an *Event Receive Handler* as a callback to get notified if new event data has arrived. The callback function itself is defined in the event consumer implementation; the *Event Receive Handler* type is just an general purpose function alias for the use in the method SetReceiveHandler as defined by

**[SWS\_CM\_00309] Event Receive Handler** d The Communication Management shall provide the definition of EventReceiveHandler as a function wrapper without parameters for the handler function that gets called by the Communication Management software in case new event data arrives for an event. The event receiver must provide

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

allowed to be changed by the Communication Management software provider.

<sup>1</sup> ara::com::E2E\_state\_machine::E2ECheckStatus GetE2ECheckStatus() const

ara::core::Vector for example fulfills these requirements.

<sup>2</sup> using SampleContainer = ara::core::Vector<T>;

pointer used both for allocation and data sending.

<sup>2</sup> using SampleAllocateePtr = std::unique\_ptr<T>;

};

2

c*[\(RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00203\)](#page-16-0)*

GetE2ECheckStatus:

noexcept;

c*[\(RS\\_E2E\\_08534\)](#page-24-1)*

<sup>1</sup> template <typename T>

<sup>1</sup> template <typename T>

c*[\(RS\\_CM\\_00201\)](#page-14-1)*

<span id="page-157-2"></span>[\[SWS\\_CM\\_00181\]](#page-212-2).

158 of 302

c*[\(RS\\_CM\\_00202,](#page-15-0) [RS\\_CM\\_00203\)](#page-16-0)*

the function implementation which is not required to be re-entrant.

<sup>1</sup> using EventReceiveHandler = std::function<void()>;

<sup>1</sup> enum class SubscriptionState : uint8\_t {

<sup>1</sup> using SubscriptionStateChangeHandler = <sup>2</sup> std::function<void(SubscriptionState)>;

<span id="page-158-0"></span>**8.1.2.3 Method Related Data Types**

c*[\(RS\\_CM\\_00103,](#page-13-3) [RS\\_CM\\_00104,](#page-13-4) [RS\\_CM\\_00106\)](#page-13-5)*

c*[\(RS\\_CM\\_00103,](#page-13-3) [RS\\_CM\\_00104,](#page-13-4) [RS\\_CM\\_00106\)](#page-13-5)*

<span id="page-158-3"></span>viceSkeleton constructor defined by [\[SWS\\_CM\\_00130\]](#page-198-3).

processing modes for the service implementation side. <sup>1</sup> enum class MethodCallProcessingMode : uint8\_t {

c*[\(RS\\_CM\\_00203\)](#page-16-0)*

event.

<sup>2</sup> kPoll, <sup>3</sup> kEvent,

159 of 302

<sup>4</sup> kEventSingleThread

<sup>5</sup> };

<sup>2</sup> kSubscribed, <sup>3</sup> kNotSubscribed, <sup>4</sup> kSubscriptionPending

The symbolic name is set; for the alias it is recommended to use the C++ generalpurpose polymorphic function wrapper std::function, but this is not mandatory and

The event receiver can monitor the state of a service event subscription by requesting or getting a notification of the *Subscription State* (see [\[SWS\\_CM\\_00316\]](#page-209-3) and [\[SWS\\_CM\\_00311\]](#page-158-2)), as the real process of subscription might happen at a later point in time than the return of the call to Subscribe. The *Subscription State* related ara::com API methods require the definitions of a *Subscription State* enumeration ([\[SWS\\_CM\\_00310\]](#page-158-1)) and a *Subscription State Changed Handler* function wrapper.

<span id="page-158-1"></span>**[SWS\_CM\_00310] Subscription State** d The Communication Management shall provide an enumeration SubscriptionState which defines the subscription state of an

<span id="page-158-2"></span>**[SWS\_CM\_00311] Subscription State Changed Handler** d The Communication Management shall provide the definition of SubscriptionStateChangeHandler as a function wrapper for the handler function that gets called by the Communication

Service method invocation on provider side can be executed in different processing modes, where the *Method Call Processing Mode* is set as a parameter of the Ser-

**[SWS\_CM\_00301] Method Call Processing Mode** d The Communication Management shall provide an enumeration MethodCallProcessingMode which defines the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Management software in case the subscription state of an event has changed.

is allowed to be changed by the Communication Management software provider.

The expected behavior of each processing mode is described in [\[SWS\\_CM\\_00198\]](#page-203-1).

The Optional class template ara::core::Optional used in ara::com to provide access to optional record elements of a [Structure Cpp Implementation Data](#page-171-1)

The class template ara::core::Variant is used to provide a type-save union representation is described in [**?**, ]. Whenever there is a mention of the standard C++17

The class template std::variant at a given time either holds a value of one of its alter-

<span id="page-159-1"></span>**[SWS\_CM\_01050] Variant Class Template** d The Communication Management shall at least provide an Variant class template which provides a type-save union

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The Future and Promise class templates are described in [**?**, ].

Item std::variant, the implied source material is [\[27\]](#page-8-10).

native types, or in the case of an error, no value.

<sup>5</sup> };

c*[\(RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-159-0"></span>**8.1.2.4 Generic Data Types**

**8.1.2.4.1 Future and Promise**

<span id="page-159-2"></span>**8.1.2.4.2 Optional Data Types**

[Type](#page-171-1) is described in [**?**, ].

representation.

160 of 302

class Variant {

<span id="page-159-3"></span>**8.1.2.4.3 Variant Data Types**

template< class... Types >

// Default constructor Variant() noexcept; // Move constructor

// Copy constructor

template< class T >

Variant( Variant&& ) noexcept;

// Explicit converting constructors template< class T, class... Args >

Variant( const Variant& );

// Converting constructor

Variant ( T&& ) noexcept;

explicit Variant ( std::in\_place\_type\_t<T> , Arg&&... );

explicit Variant ( std::in\_place\_index\_t<I> , Arg&&... );

explicit Variant ( std::in\_place\_type\_t<T> , std::initializer\_list<U> ,

explicit Variant ( std::in\_place\_index\_t<I> , std::initializer\_list<U> ,

template< class T, class U, class... Args >

template< std::size\_t I, class... Args >

Variant& operator=( Variant&& ) noexcept;

// Default copy assignment operator Variant& operator=( const Variant& ); // Converting assignment operator

Variant& operator=( T&& ) noexcept;

template < class T, class... Args >

void emplace( Args&&... );

void emplace( Args&&... );

void swap( Variant& ) noexcept;

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

behaves as the std::variant constructor

<span id="page-160-1"></span>c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

// Destructor ~Variant();

// Move assignment operator

template < class T >

std::size\_t index();

// Modifiers

// Swap

<sup>1</sup> Variant();

<sup>1</sup> variant();

161 of 302

};

Arg&&... );

template< std::size\_t I, class U, class... Args >

Arg&&... );

// Returns the zero-based index of the alternative

// Checks if the Variant is an invalid state bool valueless\_by\_exception() const noexcept;

template < class T, class U, class... Args >

template <std::size\_t I, class U, class... Args> void emplace( initializer\_list<U> , Args&&... );

template < std::size\_t I, class... Args >

void emplace( std::initializer\_list<U> , Args&&... );

<span id="page-160-0"></span>**[SWS\_CM\_01051] Variant default constructor** d The Variant constructor

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**[SWS\_CM\_01052] Variant move constructor** d The Variant move constructor

<span id="page-161-0"></span>**[SWS\_CM\_01053] Variant copy constructor** d The Variant copy constructor

<span id="page-161-1"></span>**[SWS\_CM\_01054] Variant converting constructor** d The Variant converting con-

<span id="page-161-2"></span>**[SWS\_CM\_01055] Variant explicit converting constructor with specified alter-**

behaves as the std::variant explicit converting constructor with specified alterna-

<sup>2</sup> constexpr explicit variant ( std::in\_place\_type\_t<T> , Arg&&... args );

<span id="page-161-3"></span>**[SWS\_CM\_01056] Variant explicit converting constructor with specified alternative and initializer list** d The Variant explicit converting constructor with specified

<sup>2</sup> explicit Variant ( std::in\_place\_type\_t<T> , std::initializer\_list<U> ,

behaves as the std::variant explicit converting constructor with specified alterna-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**native** d The Variant explicit converting constructor with specified alternative

<sup>2</sup> explicit Variant ( std::in\_place\_type\_t<T> , Arg&&... );

<sup>1</sup> Variant( Variant&&) noexcept;

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

<sup>1</sup> Variant( const Variant& );

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

<sup>1</sup> template< class T >

<sup>1</sup> template< class T >

<sup>2</sup> Variant ( T&& ) noexcept;

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

structor

tive

behaves as the std::variant move constructor

behaves as the std::variant copy constructor

<sup>1</sup> constexpr variant( const variant& other );

behaves as the std::variant converting constructor

<sup>2</sup> constexpr variant( TT& t ) noexcept;

<sup>1</sup> template< class T, class... Args >

<sup>1</sup> template< class T, class... Args >

<sup>1</sup> template< class T, class U, class... Args >

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

alternative and initializer list

tive and initializer list

162 of 302

Arg&&... );

<sup>1</sup> constexpr variant( variant&& other ) noexcept;

<sup>1</sup> template< class T, class U, class... Args >

<sup>1</sup> template< std::size\_t I, class... Args >

<sup>1</sup> template< std::size\_t I, class... Args >

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

, Arg&&... );

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

behaves as the std::variant destructor

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

<sup>1</sup> Variant& operator=( Variant&& ) noexcept;

behaves as the std::variant move assignment operator <sup>1</sup> constexpr variant( variant&& rhs ) noexcept

alternative specified by index and initializer list

by index

;

<sup>1</sup> ~Variant();

<sup>1</sup> ~variant();

signment operator

163 of 302

initializer\_list<U> il, Arg&&... args );

<sup>2</sup> constexpr explicit variant ( std::in\_place\_type\_t<T> , std::

<sup>2</sup> explicit Variant ( std::in\_place\_index\_t<I> , Arg&&... );

behaves as the std::variant with alternative specified by index

<sup>1</sup> template< std::size\_t I, class U, class... Args >

<sup>1</sup> template< std::size\_t I, class U, class... Args >

initializer\_list<U> il, Arg&&... args );

<span id="page-162-2"></span>**[SWS\_CM\_01059] Variant destructor** d The Variant destructor

<span id="page-162-0"></span>**[SWS\_CM\_01057] Variant explicit converting constructor with alternative specified by index** d The Variant explicit converting constructor with alternative specified

<sup>2</sup> constexpr explicit variant ( std::in\_place\_index\_t<I> , Arg&&... args )

<span id="page-162-1"></span>**[SWS\_CM\_01058] Variant explicit converting constructor with alternative specified by index and initializer list** d The Variant explicit converting constructor with

<sup>2</sup> explicit Variant ( std::in\_place\_index\_t<I> , std::initializer\_list<U>

behaves as the std::variant with alternative specified by index and initializer list

<span id="page-162-3"></span>**[SWS\_CM\_01060] Variant move assignment operator** d The Variant move as-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>2</sup> constexpr explicit variant ( std::in\_place\_index\_t<I> , std::

<span id="page-163-0"></span>**[SWS\_CM\_01061] Variant default copy assignment operator** d The Variant de-

<span id="page-163-1"></span>**[SWS\_CM\_01062] Variant converting assignment operator** d The Variant con-

<span id="page-163-2"></span>**[SWS\_CM\_01063] Variant function to return the zero-based index of the alter-**

behaves as the std::variant function to return the zero-based index of the alterna-

<span id="page-163-3"></span>**[SWS\_CM\_01064] Variant function to check if the Variant is in invalid state** d

behaves as the std::variant function to return false if the variant holds a value,

<span id="page-163-4"></span>**[SWS\_CM\_01066] Variant function to create a new value in-place, in an existing Variant object** d The Variant creates a new value in-place, in an existing Variant

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**native** d The Variant function returns the zero-based index of the alternative

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

<sup>1</sup> constexpr std::size\_t index();

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

<sup>2</sup> void emplace( Args&&... );

<sup>1</sup> template < class T, class... Args >

<sup>1</sup> Variant& operator=(const Variant&);

<sup>2</sup> Variant& operator=( T&& ) noexcept;

<sup>2</sup> variant& operator=( T&& t ) noexcept;

<sup>1</sup> variant& operator=( const variant& rhs );

behaves as the std::variant default copy assignment operator

behaves as the std::variant converting assignment operator

The Variant function checks if the Variant is in invalid state <sup>1</sup> bool valueless\_by\_exception() const noexcept;

<sup>1</sup> constexpr bool valueless\_by\_exception() const noexcept;

fault copy assignment operator

verting assignment operator <sup>1</sup> template < class T >

<sup>1</sup> template < class T >

<sup>1</sup> std::size\_t index();

tive

else true

object

164 of 302

behaves as the std::variant emplace function to create a new value in-place, in an

<span id="page-164-0"></span>**[SWS\_CM\_01067] Variant function to create a new value in-place, in an existing Variant object using an initializer list** d The Variant creates a new value in-place,

behaves as the std::variant emplace function to create a new value in-place, in an

<span id="page-164-1"></span>**[SWS\_CM\_01068] Variant function to create a new value in-place, in an existing Variant object by destoying and initializing the contained value** d The Variant creates a new value in-place, in an existing Variant object by destoying and initializing

behaves as the std::variant emplace function to create a new value in-place, in an

The behavior is undefined if I is not less than sizeof...(Types) c*[\(RS\\_CM\\_00205,](#page-19-1)*

<span id="page-164-2"></span>**[SWS\_CM\_01069] Variant function to create a new value in-place, in an existing Variant object by destoying and initializing the contained value using an initializer list** d The Variant creates a new value in-place, in an existing Variant object by

behaves as the std::variant emplace function to create a new value in-place, in an existing Variant object by destoying and initializing the contained value using an

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

existing Variant object by destoying and initializing the contained value

destoying and initializing the contained value using an initializer list

<sup>2</sup> void emplace( initializer\_list<U> il , Args&&... args );

<sup>1</sup> template <size\_t I, class U, class... Args> <sup>2</sup> void emplace( initializer\_list<U> , Args&&... );

<sup>1</sup> template <size\_t I, class U, class... Args>

<sup>2</sup> void emplace( std::initializer\_list<U> il , Args&&... args );

existing Variant object

<sup>1</sup> template < class T, class... Args > <sup>2</sup> void emplace( Args&&... args );

in an existing Variant object using initializer list

existing Variant object using an initializer list

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

<sup>2</sup> void emplace( Args&&... );

<sup>2</sup> void emplace( Args&&... args );

the contained value

*[RS\\_SOMEIP\\_00050\)](#page-27-7)*

initializer list

165 of 302

<sup>1</sup> template < class T, class U, class... Args >

<sup>1</sup> template < class T, class U, class... Args >

<sup>1</sup> template < std::size\_t I, class... Args >

<sup>1</sup> template < std::size\_t I, class... Args >

<sup>2</sup> void emplace( std::initializer\_list<U> , Args&&... );

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

The behavior is undefined if I is not less than sizeof...(Types) c*[\(RS\\_CM\\_00205,](#page-19-1)*

<span id="page-165-1"></span>**[SWS\_CM\_01065] Variant function to swap two Variants** d The Variant function

<span id="page-165-3"></span><span id="page-165-2"></span>The following section describes the [ScaleLinearAndTexttable](#page-165-2) class template used in ara::com. The objects of this class at a given time either hold the value of an enumerator of a specific enum class or other values of the underlying type of this.

**[SWS\_CM\_10392] ScaleLinearAndTexttable Class Template** d The Communication Management shall at least provide an ScaleLinearAndTexttable class tem-

static\_assert(std::is\_enum<T>::value, "Type T has to be an enum"); using underlying\_type = typename std::underlying\_type<T>::type;

explicit ScaleLinearAndTexttable(const ScaleLinearAndTexttable &v);

ScaleLinearAndTexttable& operator=(const ScaleLinearAndTexttable &v);

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

// Constructing an object from the underlying type of an enum explicit ScaleLinearAndTexttable(const underlying\_type &v);

// Assignment operator from the underlying type of an enum ScaleLinearAndTexttable& operator=(const underlying\_type &v);

*[RS\\_SOMEIP\\_00050\)](#page-27-7)*

swaps two Variants

<sup>1</sup> void swap( Variant& ) noexcept;

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050\)](#page-27-7)*

plate that as described below:

class ScaleLinearAndTexttable

// Default constructor

// Copy assignment operator

// Copy constructor

template <typename T>

{

public:

166 of 302

<sup>1</sup> void swap( Variant& rhs ) noexcept;

**8.1.2.4.4 Scale Linear And Texttable Data Types**

// Declaration of the underlying\_type

explicit ScaleLinearAndTexttable();

// Assignment operator from an enum

// Constructing an object from an enum

explicit ScaleLinearAndTexttable(const T &v);

ScaleLinearAndTexttable& operator=(const T &v);

// Casting operator to the underlying\_type explicit operator underlying\_type() const;

behaves as the std::variant function to swap two Variants

<span id="page-165-0"></span>The used enum class is specified through a template argument.

const ScaleLinearAndTexttable<T> &rhs);

const ScaleLinearAndTexttable<T> &rhs);

const ScaleLinearAndTexttable<T> &rhs);

const ScaleLinearAndTexttable<T> &rhs);

const ScaleLinearAndTexttable<T> &rhs);

const ScaleLinearAndTexttable<T> &rhs);

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

const underlying\_type &rhs);

const underlying\_type &rhs);

// Equal to operator to another ScaleLinearAndTexttable<T> friend bool operator==(const ScaleLinearAndTexttable<T> &lhs,

friend bool operator==(const ScaleLinearAndTexttable<T> &lhs,

friend bool operator==(const ScaleLinearAndTexttable<T> &lhs, const T &rhs);

// Not-equal to operator to another ScaleLinearAndTexttable<T> friend bool operator!=(const ScaleLinearAndTexttable<T> &lhs,

friend bool operator!=(const ScaleLinearAndTexttable<T> &lhs,

friend bool operator!=(const ScaleLinearAndTexttable<T> &lhs, const T &rhs);

<span id="page-166-0"></span>**[SWS\_CM\_10393] [ScaleLinearAndTexttable](#page-165-2) static assertion** d The [Scale-](#page-165-2)[LinearAndTexttable](#page-165-2) shall check whether the T template argument is an enum type. <sup>1</sup> static\_assert(std::is\_enum<T>::value, "Type T has to be an enum");

Rationale: The std::underlying\_type<T> in [\[SWS\\_CM\\_10394\]](#page-166-1) has an undefined

<span id="page-166-1"></span>**[SWS\_CM\_10394] [ScaleLinearAndTexttable](#page-165-2) underlying type deduction** d The [ScaleLinearAndTexttable](#page-165-2) shall deduct and store the underlying type of the enum

Rationale: The [ScaleLinearAndTexttable](#page-165-2) is designed to hold values of this type.

— AUTOSAR CONFIDENTIAL —

<sup>1</sup> using underlying\_type = typename std::underlying\_type<T>::type;

// Equal to operator to the underlying\_type

// Equal to operator to the underlying\_type

// Equal to operator to the enum

// Equal to operator to the enum friend bool operator==(const T &lhs,

friend bool operator==(const underlying\_type &lhs,

// Not-equal to operator to the underlying\_type

// Not-equal to operator to the underlying\_type friend bool operator!=(const underlying\_type &lhs,

// Not-equal to operator to the enum

// Not-equal to operator to the enum friend bool operator!=(const T &lhs,

behavior for non-enum inputs. c*[\(RS\\_CM\\_00003\)](#page-12-3)*

};

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

it was defined with.

<span id="page-166-2"></span>c*[\(RS\\_CM\\_00003\)](#page-12-3)*

167 of 302

**[SWS\_CM\_10395] [ScaleLinearAndTexttable](#page-165-2) default constructor** d The [ScaleLinearAndTexttable](#page-165-2) shall have a default constructor with the following dec-

<span id="page-167-0"></span>**[SWS\_CM\_10396] [ScaleLinearAndTexttable](#page-165-2) copy constructor** d The [Scale-](#page-165-2)[LinearAndTexttable](#page-165-2) shall have a copy constructor with the following declaration: <sup>1</sup> explicit ScaleLinearAndTexttable(const ScaleLinearAndTexttable &v);

<span id="page-167-1"></span>**[SWS\_CM\_10397] [ScaleLinearAndTexttable](#page-165-2) constructor with enum class argument** d The [ScaleLinearAndTexttable](#page-165-2) shall have a constructor with the same argument as the enum class that was given as the T template parameter with the fol-

<span id="page-167-2"></span>**[SWS\_CM\_10398] [ScaleLinearAndTexttable](#page-165-2) constructor with underlying type argument** d The [ScaleLinearAndTexttable](#page-165-2) shall have a constructor with the same argument that was deducted from the T template parameter with the following

<span id="page-167-3"></span>**[SWS\_CM\_10399] [ScaleLinearAndTexttable](#page-165-2) copy assignment operator** d The [ScaleLinearAndTexttable](#page-165-2) shall have a copy assignment operator with the follow-

<sup>1</sup> ScaleLinearAndTexttable& operator=(const ScaleLinearAndTexttable &v);

<span id="page-167-4"></span>**[SWS\_CM\_10400] [ScaleLinearAndTexttable](#page-165-2) assignment operator with enum class argurment** d The [ScaleLinearAndTexttable](#page-165-2) shall have an assigment operator with the same argument as the enum class that was given as the T template

<span id="page-167-5"></span>**[SWS\_CM\_10401] [ScaleLinearAndTexttable](#page-165-2) assignment operator with underlying type argument** d The [ScaleLinearAndTexttable](#page-165-2) shall have an assignment operator with the same argument that was deducted from the T template param-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> explicit ScaleLinearAndTexttable(const underlying\_type &v);

laration:

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

lowing declaration:

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

ing declaration:

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

168 of 302

parameter with the following declaration:

eter with the following declaration:

<sup>1</sup> ScaleLinearAndTexttable& operator=(const T &v);

declaration:

<sup>1</sup> explicit ScaleLinearAndTexttable();

<sup>1</sup> explicit ScaleLinearAndTexttable(const T &v);

<sup>1</sup> ScaleLinearAndTexttable& operator=(const underlying\_type &v);

<sup>1</sup> explicit operator underlying\_type() const;

<span id="page-168-0"></span>**[SWS\_CM\_10402] [ScaleLinearAndTexttable](#page-165-2) cast operator to the underlying type** d The [ScaleLinearAndTexttable](#page-165-2) shall have a cast operator to the underlying type that was deducted from the T template parameter with the following declaration:

<span id="page-168-1"></span>**[SWS\_CM\_10403] Equal to operator between two [ScaleLinearAndTexttable](#page-165-2) objects** d The [ScaleLinearAndTexttable](#page-165-2) shall have an equal to operator to com-

<span id="page-168-2"></span>**[SWS\_CM\_10404] Equal to operators between [ScaleLinearAndTexttable](#page-165-2) and an underlying type** d The [ScaleLinearAndTexttable](#page-165-2) shall have equal to operators to compare a [ScaleLinearAndTexttable](#page-165-2) object to the the underlying type that

<span id="page-168-3"></span>**[SWS\_CM\_10405] Equal to operators between [ScaleLinearAndTexttables](#page-165-2) and an enum class** d The [ScaleLinearAndTexttable](#page-165-2) shall have equal to operators to compare a [ScaleLinearAndTexttable](#page-165-2) object to the same enum class that

<span id="page-168-4"></span>**[SWS\_CM\_10406] Not equal to operator between two [ScaleLinearAndText](#page-165-2)[table](#page-165-2) objects** d The [ScaleLinearAndTexttable](#page-165-2) shall have a not equal to operator to compare two [ScaleLinearAndTexttable](#page-165-2) objects with the following declaration:

<span id="page-168-5"></span>**[SWS\_CM\_10407] Not equal to operators between [ScaleLinearAndTexttable](#page-165-2) and an underlying type** d The [ScaleLinearAndTexttable](#page-165-2) shall have not equal to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

pare two [ScaleLinearAndTexttable](#page-165-2) objects with the following declaration: <sup>1</sup> friend bool operator==(const ScaleLinearAndTexttable<T> &lhs, <sup>2</sup> const ScaleLinearAndTexttable<T> &rhs);

was deducted from the T template parameter with the following declarations: <sup>1</sup> friend bool operator==(const ScaleLinearAndTexttable<T> &lhs,

<sup>4</sup> const ScaleLinearAndTexttable<T> &rhs);

<sup>2</sup> const underlying\_type &rhs); <sup>3</sup> friend bool operator==(const underlying\_type &lhs,

was given as the T template parameter with the following declarations:

<sup>2</sup> const T &rhs); <sup>3</sup> friend bool operator==(const T &lhs,

<sup>1</sup> friend bool operator==(const ScaleLinearAndTexttable<T> &lhs,

<sup>4</sup> const ScaleLinearAndTexttable<T> &rhs);

<sup>1</sup> friend bool operator!=(const ScaleLinearAndTexttable<T> &lhs, <sup>2</sup> const ScaleLinearAndTexttable<T> &rhs);

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

169 of 302

operators to compare an [ScaleLinearAndTexttable](#page-165-2) object to the underlying type that was deducted from the T template parameter with the following declarations:

<span id="page-169-2"></span>**[SWS\_CM\_10408] Not equal to operators between [ScaleLinearAndTexttables](#page-165-2) and an enum class** d The [ScaleLinearAndTexttable](#page-165-2) shall have not equal to operators to compare a [ScaleLinearAndTexttable](#page-165-2) object to the same enum class

The data types described in the previous chapters are derived from the ara::com API design and as an integral part of the API, they explicitly need to exist to make use of

In contrast to this, the types described in this chapter will exist only if there is a related [AutosarDataType](#page-221-4) configured by the user, i.e. they are fully dependent to the data type related input configuration. These data types are intended to be used for the definition of the "payload" of events, operations, fields, and errors but also for the implementation of the ara::com API and the functionality of the Adaptive Applications.

The parameters used in the event, method signatures, and errors of the ara::com API are depending on the design of the service. So they are usually generated based on the [DataPrototype](#page-229-0)s of the [ServiceInterface](#page-255-0) description. Their mapping to C++

The AUTOSAR Meta Model defines the [AutosarDataPrototype](#page-221-5) which can be typed by an [ApplicationDataType](#page-219-2) or an [CppImplementationDataType](#page-227-0), but the Communication Management maps only [CppImplementationDataType](#page-227-0)s to C++ data types. Therefore it is required in the input configuration that every [Application-](#page-219-2)[DataType](#page-219-2) used for the typing of a [DataPrototype](#page-229-0) is mapped by a [DataTypeMap](#page-230-0)

The [PortInterfaceToDataTypeMapping](#page-247-2) associates a particular [ServiceIn](#page-255-0)[terface](#page-255-0) with a [DataTypeMappingSet](#page-230-4) and defines thus the applicable

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> friend bool operator!=(const ScaleLinearAndTexttable<T> &lhs,

<sup>4</sup> const ScaleLinearAndTexttable<T> &rhs);

that was given as the T template parameter with the following declarations: <sup>1</sup> friend bool operator!=(const ScaleLinearAndTexttable<T> &lhs,

<sup>4</sup> const ScaleLinearAndTexttable<T> &rhs);

<sup>2</sup> const T &rhs); <sup>3</sup> friend bool operator!=(const T &lhs,

<span id="page-169-0"></span>**8.1.2.5 Communication Payload Data Types**

data types is described in following.

to an [CppImplementationDataType](#page-227-0).

<sup>2</sup> const underlying\_type &rhs); <sup>3</sup> friend bool operator!=(const underlying\_type &lhs,

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00003\)](#page-12-3)*

ara::com API.

<span id="page-169-1"></span>[DataTypeMap](#page-230-0)s.

170 of 302

**[SWS\_CM\_00423] Data Type Mapping** d The ARA generator shall reject input configurations containing a [AutosarDataPrototype](#page-221-5) which is typed by an [Ap](#page-219-2)[plicationDataType](#page-219-2), but not mapped to an [CppImplementationDataType](#page-227-0). c

The *Implementation Types header files* as defined in [\[SWS\\_CM\\_10373\]](#page-149-2) includes the type declarations derived from the [CppImplementationDataType](#page-227-0)s of the *AUTOSAR Adaptive Platform* meta-model classes, depending on the value of the [typeEmitter](#page-242-0) attribute (see [TPS\_MANI\_01176] and [TPS\_MANI\_01177] of the

**[SWS\_CM\_00421] Provide data type definitions** d The ARA generator shall provide the corresponding data type definition according to the rules defined in [TPS\_MANI\_01176] and [TPS\_MANI\_01177] of the AUTOSAR Manifest Specifica-

The redeclaration of C++ types due to the multiple descriptions of equivalent [CppIm](#page-227-0)[plementationDataType](#page-227-0)s in the [ServiceInterface](#page-255-0) description shall be avoided.

<span id="page-170-0"></span>**[SWS\_CM\_00411] Avoid Data Type redeclaration** d If there are several data types with equal [Cpp Implementation Data Type symbols](#page-173-3) defined which are referring to compatible [CppImplementationDataType](#page-227-0)s with identical [Cpp Implemen](#page-173-3)[tation Data Type symbols](#page-173-3), there shall exist only one corresponding type declaration as described in the following sub chapters. c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

The available meta-model classes are described in detail in the AUTOSAR Manifest

The type model [CppImplementationDataType](#page-227-0) is able to express following kinds of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**8.1.2.5.1 Classification of Cpp Implementation Data Types**

• [Primitive Cpp Implementation Data Type](#page-171-0)

• [Structure Cpp Implementation Data Type](#page-171-1)

• [Variant Cpp Implementation Data Type](#page-171-3)

• [String Cpp Implementation Data Type](#page-171-4)

• [Vector Cpp Implementation Data Type](#page-171-5)

• [Scale Linear And Texttable Data Type](#page-172-1)

• [Enumeration Data Type](#page-172-0)

• [Associative Map Cpp Implementation Data Type](#page-172-2)

• [Redefinition Cpp Implementation Data Type](#page-172-3)

• [Array Cpp Implementation Data Type](#page-171-2)

*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

<span id="page-170-1"></span>AUTOSAR Manifest Specification [\[6\]](#page-7-7)).

Specification [\[6\]](#page-7-7).

data types:

171 of 302

tion [\[6\]](#page-7-7). c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

<span id="page-171-0"></span>A Primitive Cpp Implementation Data Type is classified by the [category](#page-241-0) attribute set to VALUE. Please note that the usage of the [category](#page-241-0) VALUE is restricted to [StdCppImplementationDataType](#page-265-2)s according to [constr\_1578] defined in [\[6\]](#page-7-7).

<span id="page-171-2"></span>An Array Cpp Implementation Data Type is classified by the [category](#page-241-0) attribute set to ARRAY. If the subclass [StdCppImplementationDataType](#page-265-2) is used the array will be implemented as a ara::core::Array. The [StdCppImplemen](#page-265-2)[tationDataType](#page-265-2) of [category](#page-241-0) ARRAY has one [templateArgument](#page-227-2) that points with the [templateType](#page-229-1) reference to the data type of elements that are contained in the array. The referenced [CppImplementationDataType](#page-227-0) itself can be one of the listed kinds again. The array size is specified with the [arraySize](#page-227-4). If the subclass [CustomCppImplementationDataType](#page-229-2) is used the array will be implemented as a custom array that is declared in the [headerFile](#page-229-3) of the [CustomCppImplementa-](#page-229-2)

<span id="page-171-1"></span>A Structure Cpp Implementation Data Type is classified by the [category](#page-241-0) attribute of the [StdCppImplementationDataType](#page-265-2) set to STRUCTURE that has ag-

<span id="page-171-3"></span>A Variant Cpp Implementation Data Type is classified by the [category](#page-241-0) attribute of the [CppImplementationDataType](#page-227-0) set to VARIANT. A type alternative that is stored in a [CppImplementationDataType](#page-227-0) of category VARIANT is defined by an aggregated [templateArgument](#page-227-2) that points with the [templateType](#page-229-1) reference to the data type of the type alternative. If the subclass [StdCppImplementationDataType](#page-265-2) is used the variant will be implemented as ara::core::Variant. This template class is specified in [**?**, ]. If the subclass [CustomCppImplementationDataType](#page-229-2) is used the variant will be implemented as a custom variant that is declared in the [head-](#page-229-3)

<span id="page-171-4"></span>A String Cpp Implementation Data Type is classified by the [category](#page-241-0) attribute of the [CppImplementationDataType](#page-227-0) set to STRING. Please note that the usage of the [category](#page-241-0) STRING is restricted to [StdCppImplementationDataType](#page-265-2)s

A Vector Cpp Implementation Data Type is classified by the [category](#page-241-0) attribute of the [CppImplementationDataType](#page-227-0) set to VECTOR. If the subclass [StdCppImplementationDataType](#page-265-2) is used the vector will be implemented as a ara::core::Vector. The [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VECTOR is allowed to have one [templateArgument](#page-227-2) that points with the [templateType](#page-229-1) reference to the data type of elements that are contained in the vector. The referenced [CppImplementationDataTypeElement](#page-227-1) itself can be one of the listed kinds again. Optionally the [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VECTOR may have an additional [templateArgument](#page-227-2) that defines the used [Allocator](#page-216-4) with the [allo](#page-228-2)[cator](#page-228-2) reference. If the subclass [CustomCppImplementationDataType](#page-229-2) is used the vector will be implemented as a custom vector that is declared in the [headerFile](#page-229-3)

— AUTOSAR CONFIDENTIAL —

<span id="page-171-5"></span>Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

gregated [CppImplementationDataTypeElement](#page-227-1)s in the role [subElement](#page-227-5).

[erFile](#page-229-3) of the [CustomCppImplementationDataType](#page-229-2).

according to [constr\_1578] defined in [\[6\]](#page-7-7).

of the [CustomCppImplementationDataType](#page-229-2).

172 of 302

[tionDataType](#page-229-2).

<span id="page-172-2"></span>An Associative Map Cpp Implementation Data Type is classified by the [category](#page-241-0) attribute of the [CppImplementationDataType](#page-227-0) set to ASSOCIA-TIVE\_MAP. If the subclass [StdCppImplementationDataType](#page-265-2) is used the map will be implemented as a ara::core::Map. The [StdCppImplementationDataType](#page-265-2) of category ASSOCIATIVE\_MAP may have two or three [templateArgument](#page-227-2)s. The first [templateArgument](#page-227-2)s defines the key with the [templateType](#page-229-1) reference, the second defines the value and the third defines the optional [Allocator](#page-216-4) with the [allocator](#page-228-2) reference. If the subclass [CustomCppImplementationDataType](#page-229-2) is used the map will be implemented as a custom map that is declared in the [headerFile](#page-229-3) of the [Cus-](#page-229-2)

<span id="page-172-3"></span>A Redefinition Cpp Implementation Data Type is classified by the [cat](#page-241-0)[egory](#page-241-0) attribute of the referring [StdCppImplementationDataType](#page-265-2) set to TYPE\_REFERENCE. The [StdCppImplementationDataType](#page-265-2) with the category TYPE\_REFERENCE points to an another [CppImplementationDataType](#page-227-0) with the

An Enumeration Data Type is classified by a [Redefinition Cpp Imple](#page-172-3)[mentation Data Type](#page-172-3) that boils down to a [Primitive Cpp Implementation](#page-171-0) [Data Type](#page-171-0) having a [SwDataDefProps](#page-265-3) referencing a [CompuMethod](#page-225-0), where the

• and has a [CompuScales](#page-226-0) container located in the [compuInternalToPhys](#page-225-1) con-

• and the [CompuScales](#page-226-0) container has [CompuScale](#page-225-2)s in role [compuScale](#page-226-1) with point ranges only (i. e. lower and upper limit of a [CompuScale](#page-225-2) are identical).

• and has a [CompuScales](#page-226-0) container located in the [compuInternalToPhys](#page-225-1) con-

• and the [CompuScales](#page-226-0) container has [CompuScale](#page-225-2)s in role [compuScale](#page-226-1) with point ranges (i. e. lower and upper limit of a [CompuScale](#page-225-2) are identical) and non-

point ranges where the [CompuRationalCoeffs](#page-225-3) define a linear function

Please note that the usage of the different kinds of [CppImplementationDataType](#page-227-0)s

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

A Scale Linear And Texttable Data Type is classified by a [Redefinition](#page-172-3) [Cpp Implementation Data Type](#page-172-3) that boils down to a [Primitive Cpp Imple](#page-171-0)[mentation Data Type](#page-171-0) having a [SwDataDefProps](#page-265-3) referencing a [CompuMethod](#page-225-0),

• the [category](#page-241-0) attribute set to SCALE\_LINEAR\_AND\_TEXTTABLE,

is described in more detail in the AUTOSAR Manifest Specification [\[6\]](#page-7-7).

[tomCppImplementationDataType](#page-229-2).

[CompuMethod](#page-225-0) has:

<span id="page-172-1"></span>tainer,

tainer,

173 of 302

where the [CompuMethod](#page-225-0) has:

[typeReference](#page-227-6) and defines a type alias in this way.

<span id="page-172-0"></span>• the [category](#page-241-0) attribute set to TEXTTABLE,

<span id="page-173-4"></span>**8.1.2.5.2 Naming of Implementation Data Types**

[DataType](#page-227-0). c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

**8.1.2.5.3 Primitive Implementation Data Type**

is allowed to have one of the following [shortName](#page-251-4)s:

• int8\_t

• int16\_t

• int32\_t

• int64\_t

• uint8\_t

• uint16\_t

• uint32\_t

• uint64\_t

• bool

• float

• double

<span id="page-173-1"></span>header <cstint>.

174 of 302

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

<span id="page-173-0"></span>which is the [shortName](#page-251-4) of the [CppImplementationDataType](#page-227-0).

<span id="page-173-3"></span>The data type name is defined by the Cpp Implementation Data Type symbol,

**[SWS\_CM\_00400] Naming of data types by short name** d The [Cpp Implementa](#page-173-3)[tion Data Type symbol](#page-173-3) shall be the [shortName](#page-251-4) of the [CppImplementation-](#page-227-0)

The Communication Management declares C++ types for all [Primitive Cpp Im](#page-171-0)[plementation Data Types](#page-171-0) defined in the [ServiceInterface](#page-255-0) that are classified by the [category](#page-241-0) attribute set to VALUE. Please note that only [StdCppImplementa-](#page-265-2)

**[SWS\_CM\_00504] Supported [Primitive Cpp Implementation Data Types](#page-171-0)s** d The [StdCppImplementationDataType](#page-265-2) with the [category](#page-241-0) attribute set to VALUE

Since only a defined set of [StdCppImplementationDataType](#page-265-2)s with category VALUE is supported the primitive C++ datatypes float, bool and double are supported in addition to chosen fixed width integer types defined in the standard library

**[SWS\_CM\_00402] Primitive fixed width integer types** d If a [StdCppImplementa](#page-265-2)[tionDataType](#page-265-2) with the category VALUE is defined in the [ServiceInterface](#page-255-0) the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-173-2"></span>[tionDataType](#page-265-2) are allowed to have the [category](#page-241-0) attribute set to VALUE.

standard library header <cstdint> shall be included if the [StdCppImplementation-](#page-265-2)[DataType](#page-265-2) has one of the following [Cpp Implementation Data Type symbols](#page-173-3):

The Communication Management declares C++ types for all [Array Cpp Implemen](#page-171-2)[tation Data Types](#page-171-2) defined in the [ServiceInterface](#page-255-0). In AUTOSAR Adaptive Platform, the C++ binding of an [Array Cpp Implementation Data Type](#page-171-2) could

An [Array Cpp Implementation Data Type](#page-171-2) can have one or multiple dimen-

In the context of the definitions given in this chapter, the term *dimension* is not related to the real physical dimensions in the memory, but to the ostensible dimensions visible directly at the declaration of the data type. This means, that e.g. even if an [Array](#page-171-2) [Cpp Implementation Data Type](#page-171-2) holds elements of types different from [Array](#page-171-2) [Cpp Implementation Data Type](#page-171-2) which itself has array or vector elements, the

A *one-dimensional* [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) ARRAY aggregates exactly one [templateArgument](#page-227-2) that defines the type of elements that are contained in the array with the [templateType](#page-229-1) reference, e.g. in case of an one-dimensional array of uint16 elements the [templateType](#page-229-1) reference will point to a [Primitive Cpp Implementation Data Type](#page-171-0) that represents the uint16 ele-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

either be implemented as an ara::core::Array or as a custom array.

• int8\_t

• int16\_t

• int32\_t

• int64\_t

• uint8\_t

• uint16\_t

• uint32\_t

• uint64\_t

• the array type,

sions.

175 of 302

• the number of dimensions,

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

<span id="page-174-1"></span>**8.1.2.5.4 Array Implementation Data Type**

An array definition is based on the following information:

• the number of elements for each dimension.

term *one-dimensional* applies for the definition of the data type.

<span id="page-174-0"></span>ment. The array size is defined with the [arraySize](#page-227-4) attribute.

**[SWS\_CM\_00403] [StdCppImplementationDataType](#page-265-2) of category ARRAY with one dimension** d For each [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) AR-

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Array Cpp](#page-171-2)

**<element>** is the array element specification. It is defined by the [templateArgu-](#page-227-2)

[ment](#page-227-2) that refers to a [CppImplementationDataType](#page-227-0) with the [templateType](#page-229-1)

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false the [short-](#page-251-4)[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is used and the declaration of the referenced [CppImplementationDataType](#page-227-0) is defined

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true an unnamed [CppImplementationDataType](#page-227-0) is defined as value type of the array and the [shortName](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is ig-

In case that a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ARRAY and the [shortName](#page-251-4) *MyArray* has a [CppTemplateArgument](#page-228-1) that points with the [template-](#page-229-1)[Type](#page-229-1) reference to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ARRAY and the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true this will result in the fol-

If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false this will result in the

A *multidimensional* [CppImplementationDataType](#page-227-0) of category ARRAY contains nested [CppImplementationDataType](#page-227-0)s of category ARRAY. This means, that the [CppImplementationDataType](#page-227-0) of category ARRAY will refer to a [CppImplementa](#page-227-0)[tionDataType](#page-227-0) of category ARRAY via the aggregated [templateArgument](#page-227-2). Such a definition describes a *two-dimensional* [Array Cpp Implementation Data Type](#page-171-2); consequently a type with more dimensions is described by just nesting more [Cp](#page-227-0)[pImplementationDataType](#page-227-0)s of category ARRAY. The innermost [CppImplemen](#page-227-0)[tationDataType](#page-227-0) of category ARRAY has the reference to the type of elements that

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> using MyArray = ara::core::Array<ara::core::Array<uint16\_t, 10>, 5>>;

<sup>1</sup> using MyInsideArray = ara::core::Array<uint16\_t, 10>; <sup>2</sup> using MyArray = ara::core::Array<MyInsideArray, 5>;

RAY with one dimension, there shall exist the corresponding type declaration as:

<sup>1</sup> using <name> ara::core::Array<<element>, <size>>;

[Implementation Data Type](#page-171-2),

**outside** of the array.

where:

reference.

nored.

lowing code:

following code:

<span id="page-175-0"></span>are contained in the array.

176 of 302

**<size>** is the defined [arraySize](#page-227-4).

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

**[SWS\_CM\_00404] Array Data Type with more than one dimension** d For each [Array Cpp Implementation Data Type](#page-171-2) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_CM\\_00403\]](#page-174-0) as base where <element> has a nested array for each additional dimension. The total number of dimensions is equal to the number of nested [CppImplementationDataType](#page-227-0)s with [category](#page-241-0) ARRAY plus one for the top level [Array Cpp Implementation Data](#page-171-2) [Type](#page-171-2). The array element itself is specified by the innermost [CppImplementation-](#page-227-0)[DataType](#page-227-0) with [category](#page-241-0) different from ARRAY. c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

Please note that [\[SWS\\_CM\\_00404\]](#page-175-0) and a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ARRAY leads to an ara::core::Array type definition where the <size> definitions for each dimension are ordered from the leaf to the root [Implementation-](#page-242-1)

which is the same layout as the corresponding C-style array type definition where the

With the usage of [CustomCppImplementationDataType](#page-229-2) it is possible to specify a data type definition that is taken as the basis for a C++ language binding to a custom implementation that is declared in the configured [headerFile](#page-229-3). In case of a [Custom-](#page-229-2)

• Class-Name of the custom implementation ([CustomCppImplementation-](#page-229-2)

• Namespace of the custom implementation ([CustomCppImplementation-](#page-229-2)

• Header File that contains the custom class declaration ([CustomCppImplemen-](#page-229-2)

<span id="page-176-0"></span>**[SWS\_CM\_00502] [CustomCppImplementationDataType](#page-229-2) of [category](#page-241-0) ARRAY** d If a [CustomCppImplementationDataType](#page-229-2) of category ARRAY is used that contains a single [templateArgument](#page-227-2) that refers to a [CppImplementationDataType](#page-227-0) with the [templateType](#page-229-1) reference and has the [arraySize](#page-227-4) attribute set to a value the

**<ClassName>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Cus-](#page-229-2)

**<element>** is the array element specification. It is defined by the [templateArgu](#page-227-2)[ment](#page-227-2) that refers to the array element with the [templateType](#page-229-1) reference.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[tomCppImplementationDataType](#page-229-2) of category ARRAY. Please note that the [namespace](#page-227-3) that is defined with an ordered list of defined [symbol](#page-243-1) is already

following type declaration shall be available in the included [headerFile](#page-229-3):

<sup>1</sup> using My2DimArray = <ara::core::Array<ara::core::Array<uint16, 3>, 2>;

<size> definitions for each dimension are ordered from the root to the leaf, like:

[CppImplementationDataType](#page-229-2) the model defines the following:

[DataTypeElement](#page-242-1), like e.g.:

<sup>1</sup> typedef uint16 My2DimArray[2][3];

[DataType](#page-229-2).[shortName](#page-251-4))

[DataType](#page-229-2).[namespace](#page-227-3))

<sup>1</sup> <ClassName><<element>, <size>>;

handled by [\[SWS\\_CM\\_10375\]](#page-149-4),

where:

177 of 302

[tationDataType](#page-229-2).[headerFile](#page-229-3)).

Please note that multidimensional [CustomCppImplementationDataType](#page-229-2)s of [cat](#page-241-0)[egory](#page-241-0) ARRAY are handled in the same way as [StdCppImplementationDataType](#page-265-2)s of [category](#page-241-0) ARRAY. [\[SWS\\_CM\\_00404\]](#page-175-0) is also valid for [CustomCppImplementa-](#page-229-2)

The Communication Management declares C++ types for all [Structure Cpp Im-](#page-171-1)

**[SWS\_CM\_00405] Structure Data Type** d For each [Structure Cpp Implemen-](#page-171-1)

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Structure](#page-171-1)

**<elements>** are record element specifications defined in [Structure Cpp Im-](#page-171-1)

<span id="page-177-1"></span>**[SWS\_CM\_00414] Element specification typed by [CppImplementation-](#page-227-0)[DataType](#page-227-0)** d Record element specifications <elements> of [\[SWS\\_CM\\_00405\]](#page-177-0) shall

• is the [Cpp Implementation Data Type symbol](#page-173-3) of the referred [Cp](#page-227-0)[pImplementationDataType](#page-227-0) if the [typeReference](#page-228-3) is marked with [in](#page-228-4)[place](#page-228-4) = false. In this case the type declaration of the referenced [CppIm-](#page-227-0)

[plementationDataType](#page-227-0) is defined **outside** of the struct.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[plementation Data Type](#page-171-1) by ordered [CppImplementationDataType-](#page-227-1)[Element](#page-227-1)s. For each record element defined by one [CppImplementation-](#page-227-1)[DataTypeElement](#page-227-1) one record element specification <elements> is defined. The record element specifications shall be ordered according to the order of the related [CppImplementationDataTypeElement](#page-227-1)s in the input configura-

[tation Data Type](#page-171-1), there shall exist the corresponding type declaration as:

tion. Sequent record elements are separated with a semicolon.

<span id="page-177-0"></span>[plementation Data Types](#page-171-1) defined in the [ServiceInterface](#page-255-0).

**<size>** is the defined [arraySize](#page-227-4).

[tionDataType](#page-229-2)s of [category](#page-241-0) ARRAY.

struct <name> {<elements>};

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

**8.1.2.5.5 Structure Implementation Data Type**

[Cpp Implementation Data Type](#page-171-1),

c*()*

where:

exist as

where:

**<type>**

178 of 302

<type> <name>;

• is the type declaration of the referenced [CppImplementationDataType](#page-227-0) if the [typeReference](#page-228-3) is marked with [inplace](#page-228-4) = true. In this case the type

declaration is defined **inside** of the struct.

structure according to the rules defined in chapter [8.1.2.5.4.](#page-174-1)

<sup>5</sup> using myArray = ara::core::Array<uint8\_t, 5>;

<sup>2</sup> ara::core::Array<uint8\_t, 5> element\_X;

structure according to the rules defined in chapter [8.1.2.5.8.](#page-182-1)

the structure according to the rules defined in chapter [8.1.2.5.6.](#page-180-1)

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

<sup>1</sup> struct foo {

<sup>3</sup> }; 4

<sup>3</sup> };

<sup>2</sup> myArray element\_X;

[DataType](#page-265-2) is ignored.

[DataType](#page-265-2) is ignored.

[tationDataType](#page-265-2) is ignored.

179 of 302

<sup>1</sup> struct foo {

**<name>** is the [shortName](#page-251-4) of the [ImplementationDataTypeElement](#page-242-1).

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ARRAY and the [inplace](#page-228-4) flag is set to **false** for the [typeReference](#page-228-3) a using-declaration shall exist **outside** of the

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ARRAY and the [inplace](#page-228-4) flag is set to **true** for the [typeReference](#page-228-3) an unnamed array shall be defined as member type of the struct and the [shortName](#page-251-4) of the referenced [StdCppImplementation-](#page-265-2)

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) VECTOR and the [inplace](#page-228-4) flag is set to **false** for the [typeReference](#page-228-3) a using-declaration shall exist **outside** of the

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) VECTOR and the [inplace](#page-228-4) flag is set to **true** for the [typeReference](#page-228-3) an unnamed vector shall be defined as member type of the struct and the [shortName](#page-251-4) of the referenced [StdCppImplementation-](#page-265-2)

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) VARIANT and the [inplace](#page-228-4) flag is set to **false** for the [typeReference](#page-228-3) a using-declaration shall exist **outside** of

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) VARIANT and the [inplace](#page-228-4) flag is set to **true** for the [typeReference](#page-228-3) an unnamed variant shall be defined as member type of the struct and the [shortName](#page-251-4) of the referenced [StdCppImplemen-](#page-265-2)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ASSOCIATIVE\_MAP and the [inplace](#page-228-4) flag is set to **false** for the [typeReference](#page-228-3) a using-declaration shall exist

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ASSOCIATIVE\_MAP and the [inplace](#page-228-4) flag is set to **true** for the [typeReference](#page-228-3) an unnamed map shall be defined as member type of the struct and the [shortName](#page-251-4) of the referenced [StdCppImple-](#page-265-2)

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) STRUCTURE and the [inplace](#page-228-4) flag is set to **false** for the [typeReference](#page-228-3) a struct-declaration shall exist **outside** of

If the [CppImplementationDataTypeElement](#page-227-1) points with the [typeReference](#page-228-3) to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) STRUCTURE and the [inplace](#page-228-4) flag is set to **true** for the [typeReference](#page-228-3) an unnamed struct shall be defined as member type of the struct and the [shortName](#page-251-4) of the referenced [StdCppImplemen-](#page-265-2)

<span id="page-179-0"></span>**[SWS\_CM\_01032] Accessing optional record elements inside a [Structure](#page-171-1) [Cpp Implementation Data Type](#page-171-1) that are serialized with the Tag-Length-Value principle.** d For each record element inside a [Structure Cpp Implementa](#page-171-1)[tion Data Type](#page-171-1) which is marked as optional according to [TPS\_MANI\_01083], [TPS\_MANI\_01085] and [TPS\_MANI\_01084], there shall exist the corresponding type

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ara::core::Optional<element datatype> <name>;

ara::core::Optional<bool> my\_bool;

**outside** of the structure according to the rules defined in chapter [8.1.2.5.9.](#page-186-1)

the structure according to the rule defined in [\[SWS\\_CM\\_00405\]](#page-177-0).

[mentationDataType](#page-265-2) is ignored.

<sup>1</sup> struct foo {

<sup>5</sup> struct bar { <sup>6</sup> ... <sup>7</sup> };

<sup>1</sup> struct foo { <sup>2</sup> struct { <sup>3</sup> ... <sup>4</sup> } element\_X;

declaration as:

struct <struct name>{

struct my\_struct {

<sup>5</sup> };

} e.g.

}

where:

180 of 302

<sup>3</sup> }; 4

<sup>2</sup> bar element\_X;

[tationDataType](#page-265-2) is ignored.

**<name>** is the [shortName](#page-251-4) of the optional [CppImplementationDataTypeEle-](#page-227-1)

• is the [shortName](#page-251-4) of the referred [CppImplementationDataType](#page-227-0) if the [typeReference](#page-228-3) is marked with [inplace](#page-228-4) = false. In this case the type declaration of the referenced [CppImplementationDataType](#page-227-0) is defined

• is the type declaration of the referenced [CppImplementationDataType](#page-227-0) if the [typeReference](#page-228-3) is marked with [inplace](#page-228-4) = true. In this case the type

c*[\(RS\\_CM\\_00205,](#page-19-1) [RS\\_SOMEIP\\_00050,](#page-27-7) [RS\\_CM\\_00003\)](#page-12-3)* The template class

The Communication Management declares C++ types for all [Variant Cpp Imple-](#page-171-3)

**[SWS\_CM\_00449] Variant Data Type** d For each [Variant Cpp Implementation](#page-171-3)

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Variant Cpp](#page-171-3)

Each type alternative in a [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VARI-ANT is defined with a [CppTemplateArgument](#page-228-1) that points with the [templateType](#page-229-1) reference to the [StdCppImplementationDataType](#page-265-2) that represents the alternative. For each [CppTemplateArgument](#page-228-1) one element specification <elements> is defined. The Variant element specifications are ordered according the order of the related [CppTemplateArgument](#page-228-1)s in the input configuration. Sequent Variants elements are

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false the [short-](#page-251-4)[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is used and the declaration of the referenced [CppImplementationDataType](#page-227-0) is defined **outside** of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[ment](#page-227-1),

where:

**<element datatype>**

**outside** of the struct.

ara::core::Optional is specified in [**?**, ].

<span id="page-180-1"></span>**8.1.2.5.6 Variant Implementation Data Type**

[Implementation Data Type](#page-171-3),

separated with a semicolon.

the variant.

181 of 302

**<elements>** is the Variant element specification.

declaration is defined **inside** of the struct.

<span id="page-180-0"></span>[mentation Data Types](#page-171-3) defined in the [ServiceInterface](#page-255-0).

using <name> = ara::core::Variant< <elements> >;

[Data Type](#page-171-3), there shall exist the corresponding type declaration as:

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true an unnamed [Cp](#page-227-0)[pImplementationDataType](#page-227-0) is defined as type that may be stored in this variant and the [shortName](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is

A Variant data type describes a kind of structural overlay. Defining only one element in

**[SWS\_CM\_00508] [CustomCppImplementationDataType](#page-229-2) of [category](#page-241-0) VARIANT** d If a [CustomCppImplementationDataType](#page-229-2) of category VARIANT is used the fol-

**<ClassName>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Custom-](#page-229-2)

**<elements>** is the variant element specification. Each type alternative in a [Cus-](#page-229-2)

The Communication Management declares C++ types for all [String Cpp Imple-](#page-171-4)

**[SWS\_CM\_00406] [StdCppImplementationDataType](#page-265-2) with the category STRING** d For each [StdCppImplementationDataType](#page-265-2) of category STRING there shall exist

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [String Cpp](#page-171-4)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[CppImplementationDataType](#page-229-2) of category VARIANT. Please note that the [namespace](#page-227-3) that is defined with an ordered list of defined [symbol](#page-243-1) is already

[tomCppImplementationDataType](#page-229-2) of [category](#page-241-0) VARIANT is defined with a [CppTemplateArgument](#page-228-1) that points with the [templateType](#page-229-1) reference to the [CustomCppImplementationDataType](#page-229-2) that represents the alternative. For each [CppTemplateArgument](#page-228-1) one element specification <elements> is defined. The Variant element specifications are ordered according the order of the related [CppTemplateArgument](#page-228-1)s in the input configuration. Sequent Variants

a VARIANT is therefore not reasonable and indicates an error.

lowing type declaration shall be available in the included [headerFile](#page-229-3):

<span id="page-181-1"></span>This template class is specified in [paragraph](#page-159-3) [8.1.2.4.3.](#page-159-3)

ignored.

c*[\(RS\\_CM\\_00211\)](#page-19-2)*

<sup>1</sup> <ClassName><<elements>>;

handled by [\[SWS\\_CM\\_10375\]](#page-149-4),

elements are separated with a semicolon.

<span id="page-181-0"></span>[mentation Data Types](#page-171-4) defined in the [ServiceInterface](#page-255-0).

**8.1.2.5.7 String Implementation Data Type**

the corresponding type declaration as:

using <name> = ara::core::String;

[Implementation Data Type](#page-171-4).

where:

c*()*

where:

182 of 302

Please note that for the moment the C++ binding of a [String Cpp Implementa-](#page-171-4)

Please note that optionally a custom [Allocator](#page-216-4) is allowed to be defined as [tem-](#page-227-2)

**[SWS\_CM\_00509] [StdCppImplementationDataType](#page-265-2) with the category STRING with a defined [Allocator](#page-216-4)** d If a [StdCppImplementationDataType](#page-265-2) with the category STRING contains a [templateArgument](#page-227-2) that points with the [allocator](#page-228-2) refer-

using <name> = ara::core::String<<char>, char\_traits<char>, <allocator>>

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [String Cpp](#page-171-4)

**<allocator>** is the <allocator namespace>::<allocator shortname> of the defined

The Communication Management declares C++ types for all [Vector Cpp Imple](#page-171-5)[mentation Data Types](#page-171-5) defined in the [ServiceInterface](#page-255-0). In AUTOSAR Adaptive Platform, the C++ binding of a [Vector Cpp Implementation Data Type](#page-171-5) could either be implemented as an ara::core::Vector or as a custom vector.

• optionally an [Allocator](#page-216-4) that is used to acquire/release memory and to con-

A [Vector Cpp Implementation Data Type](#page-171-5) can have one or multiple dimen-

In the context of the definitions given in this chapter, the term *dimension* is used with

A [CppImplementationDataType](#page-227-0) of [category](#page-241-0) VECTOR aggregates one [tem](#page-227-2)[plateArgument](#page-227-2) that defines the type of elements that are contained in the vector with the [templateType](#page-229-1) reference, e.g. in case of an one-dimensional vector of uint16

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Implementation Data Type](#page-171-4) with the [allocator](#page-228-2) reference,

[Allocator](#page-216-4) that is referenced by a [CppTemplateArgument](#page-228-1) of [String Cpp](#page-171-4)

[tion Data Type](#page-171-4) is restricted to ara::core::String that is defined in [**?**, ].

<span id="page-182-0"></span>[plateArgument](#page-227-2) for a [String Cpp Implementation Data Type](#page-171-4).

ence to a custom [Allocator](#page-216-4) the following type is declared:

[Implementation Data Type](#page-171-4).

<span id="page-182-1"></span>**8.1.2.5.8 Vector Implementation Data Type**

• the data type the vector consists of,

• the number of dimensions,

A vector definition is based on the following information:

struct/destroy the elements in that memory.

the same sense as described in chapter [8.1.2.5.4.](#page-174-1)

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

where:

sions.

183 of 302

elements the [templateType](#page-229-1) reference will point to a [Primitive Cpp Implemen-](#page-171-0)

Optionally the [CppImplementationDataType](#page-227-0) of [category](#page-241-0) VECTOR may aggregate a second [templateArgument](#page-227-2) that defines the used [Allocator](#page-216-4) with the [al](#page-228-2)[locator](#page-228-2) reference. The type of the [Allocator](#page-216-4) is the same as the data type the

If an [Allocator](#page-216-4) is referenced then the attribute [arraySize](#page-227-4) in the [CppImplemen](#page-227-0)[tationDataType](#page-227-0) of [category](#page-241-0) VECTOR can be used to define the maximal size of

**[SWS\_CM\_00407] [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VECTOR with one dimension defined without an [Allocator](#page-216-4)** d For each [StdCppImple](#page-265-2)[mentationDataType](#page-265-2) of [category](#page-241-0) VECTOR having only one dimension, there shall

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Vector Cpp](#page-171-5)

**<element>** is the vector element specification. It is defined by the [templateArgu-](#page-227-2)

[ment](#page-227-2) that refers to a [CppImplementationDataType](#page-227-0) with the [templateType](#page-229-1) reference. The referenced [CppImplementationDataType](#page-227-0) itself can be one of

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false the [short-](#page-251-4)[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is used and the declaration of the referenced [CppImplementationDataType](#page-227-0) is defined

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true an unnamed [CppImplementationDataType](#page-227-0) is defined as value type of the vector and the [shortName](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is ig-

In case that a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) VECTOR and the [shortName](#page-251-4) *MyVector* has a [CppTemplateArgument](#page-228-1) that points with the [tem](#page-229-1)[plateType](#page-229-1) reference to a [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) VECTOR and the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true this will

If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false this will result in the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> using MyVector = ara::core::Vector<ara::core::Vector<uint16\_t>>;

<sup>1</sup> using MyVector = ara::core::Vector<MyInsideVector>;

[tation Data Type](#page-171-0) that represents the uint16 element.

exist the corresponding type declaration as:

[Implementation Data Type](#page-171-5).

**outside** of the vector.

nored.

result in the following code:

following code:

184 of 302

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

using <name> = ara::core::Vector<<element>>;

the data types allowed for the Adaptive Platform.

vector consists of.

<span id="page-183-0"></span>the vector.

where:

<sup>2</sup> using MyInsideVector = ara::core::Vector<uint16\_t>;

[Implementation Data Type](#page-171-5),

**outside** of the vector.

nored.

of [category](#page-241-0) VECTOR.

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

<span id="page-184-0"></span>elements that are contained in the vector.

185 of 302

the data types allowed for the Adaptive Platform.

where:

<span id="page-184-1"></span>**[SWS\_CM\_00503] [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VECTOR with one dimension defined with an [Allocator](#page-216-4)** d For each [Vector Cpp Imple](#page-171-5)[mentation Data Type](#page-171-5) having only one dimension and a defined [Allocator](#page-216-4) without a defined [arraySize](#page-227-4), there shall exist the corresponding type declaration as:

using <name> = ara::core::Vector<<element>,<allocator<element>,<maxSize>>>;

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Vector Cpp](#page-171-5)

**<element>** is the vector element specification. It is defined by the [templateArgu-](#page-227-2)

[ment](#page-227-2) that refers to a [CppImplementationDataType](#page-227-0) with the [templateType](#page-229-1) reference. The referenced [CppImplementationDataType](#page-227-0) itself can be one of

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false the [short-](#page-251-4)[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is used and the declaration of the referenced [CppImplementationDataType](#page-227-0) is defined

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true an unnamed [CppImplementationDataType](#page-227-0) is defined as value type of the vector and the [shortName](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is ig-

**<allocator>** is the <allocator namespace>::<allocator shortname> of the defined

**<maxSize>** is the defined [arraySize](#page-227-4) of the [StdCppImplementationDataType](#page-265-2)

A *multidimensional* [CppImplementationDataType](#page-227-0) of category VECTOR contains nested [CppImplementationDataType](#page-227-0)s of category VECTOR. This means, that the [CppImplementationDataType](#page-227-0) of category VECTOR will refer to a [CppIm](#page-227-0)[plementationDataType](#page-227-0) of category VECTOR via the aggregated [templateArgu](#page-227-2)[ment](#page-227-2). Such a definition describes a *two-dimensional* [Vector Cpp Implementa](#page-171-5)[tion Data Type](#page-171-5); consequently a type with more dimensions is described by just nesting more [CppImplementationDataType](#page-227-0)s of category VECTOR. The innermost [CppImplementationDataType](#page-227-0) of category VECTOR has the reference to the type of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Implementation Data Type](#page-171-5) with the [allocator](#page-228-2) reference,

[Allocator](#page-216-4) that is referenced by a [CppTemplateArgument](#page-228-1) of [Vector Cpp](#page-171-5)

using <name> = ara::core::Vector<<element>,<allocator<element>>>.

If an [arraySize](#page-227-4) is defined, the corresponding type declaration shall exist as:

**[SWS\_CM\_00408] Vector Data Type with more than one dimension** d For each [Vector Cpp Implementation Data Type](#page-171-5) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_CM\\_00407\]](#page-183-0) or [\[SWS\\_CM\\_00503\]](#page-184-1) as base where <element> has a nested vector for each additional dimension. The total number of dimensions is equal to the number of nested [CppIm](#page-227-0)[plementationDataType](#page-227-0)s with [category](#page-241-0) VECTOR plus one for the top level [Vector](#page-171-5) [Cpp Implementation Data Type](#page-171-5). The vector element itself is specified by the innermost [CppImplementationDataType](#page-227-0) with [category](#page-241-0) different from VECTOR. c

For a *two-dimensional* Vector Implementation Data Type, as it is given as example for the definition of a *Rectangular Vector Data Type* in [\[6\]](#page-7-7), the corresponding

<sup>1</sup> using DynamicDataArrayImplRectangular = ara::core::Vector<ara::core::Vector

<span id="page-185-1"></span>**[SWS\_CM\_00452] Usage of attribute [arraySize](#page-227-4) of an [CppImplementation-](#page-227-0)[DataType](#page-227-0) with category VECTOR** d The size of an [CppImplementationDataType](#page-227-0) of [category](#page-241-0) VECTOR that is specified in [CppImplementationDataType](#page-227-0).[array-](#page-227-4)[Size](#page-227-4) will only be taken into account when the respective [CppImplementation-](#page-227-0)[DataType](#page-227-0) defines an [Allocator](#page-216-4) as defined in [\[SWS\\_CM\\_00503\]](#page-184-1). c*[\(RS\\_CM\\_00211,](#page-19-2)*

**[SWS\_CM\_00450] Define the maximum size of allocated vector memory** d The maximum size of usable memory for an [CppImplementationDataType](#page-227-0) of [cate](#page-241-0)[gory](#page-241-0) VECTOR can be limited using an [Allocator](#page-216-4) as [CppTemplateArgument](#page-228-1) as

For more details how to model [Vector Cpp Implementation Data Type](#page-171-5), see

With the usage of [CustomCppImplementationDataType](#page-229-2) it is possible to specify a data type definition that is taken as the basis for a C++ language binding to a custom implementation that is declared in the configured [headerFile](#page-229-3). In case of a [Custom-](#page-229-2)

• Class-Name of the custom implementation ([CustomCppImplementation-](#page-229-2)

• Namespace of the custom implementation ([CustomCppImplementation-](#page-229-2)

• Header File that contains the custom class declaration ([CustomCppImplemen-](#page-229-2)

<span id="page-185-2"></span>**[SWS\_CM\_00507] [CustomCppImplementationDataType](#page-229-2) of category VECTOR** d If a [CustomCppImplementationDataType](#page-229-2) of category VECTOR is used that contains a single [templateArgument](#page-227-2) that refers to a [CppImplementationDataType](#page-227-0) with the [templateType](#page-229-1) reference the following type declaration shall be available in

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the chapter *Vector Data Type* of AUTOSAR Manifest Specification document [\[6\]](#page-7-7).

defined in [\[SWS\\_CM\\_00503\]](#page-184-1). c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

[CppImplementationDataType](#page-229-2) the model defines the following:

*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

type declaration would look like this:

[DataType](#page-229-2).[shortName](#page-251-4))

[DataType](#page-229-2).[namespace](#page-227-3))

the included [headerFile](#page-229-3):

186 of 302

[tationDataType](#page-229-2).[headerFile](#page-229-3)).

<uint16\_t>>;

<span id="page-185-0"></span>*[RS\\_CM\\_00003\)](#page-12-3)*

For each [CustomCppImplementationDataType](#page-229-2) of category VECTOR and a defined [Allocator](#page-216-4) without a defined [arraySize](#page-227-4), there shall exist the corresponding type

**<ClassName>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Custom-](#page-229-2)

**<element>** is the vector element specification. It is defined by the [templateArgu](#page-227-2)[ment](#page-227-2) that refers to the vector element with the [templateType](#page-229-1) reference,

**<allocator>** is the <allocator namespace>::<allocator shortname> of the defined

Please note that multidimensional [CustomCppImplementationDataType](#page-229-2)s of [cat](#page-241-0)[egory](#page-241-0) VECTOR are handled in the same way as [StdCppImplementation-](#page-265-2)[DataType](#page-265-2)s of [category](#page-241-0) VECTOR. [\[SWS\\_CM\\_00408\]](#page-184-0) is also valid for [CustomCp-](#page-229-2)

The Communication Management declares C++ types for all [Associative Map Cpp](#page-172-2) [Implementation Data Types](#page-172-2) defined in the [ServiceInterface](#page-255-0). In AUTOSAR Adaptive Platform, the C++ binding of an [Associative Map Cpp Implementa](#page-172-2)[tion Data Type](#page-172-2) could either be implemented as an ara::core::Map or as a cus-

**[SWS\_CM\_00409] [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ASSOCIA-TIVE\_MAP defined without an [Allocator](#page-216-4)** d For each [StdCppImplementation-](#page-265-2)[DataType](#page-265-2) with [category](#page-241-0) ASSOCIATIVE\_MAP , there shall exist the corresponding

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[Implementation Data Type](#page-171-5) with the [allocator](#page-228-2) reference,

[Allocator](#page-216-4) that is referenced by a [CppTemplateArgument](#page-228-1) of [Vector Cpp](#page-171-5)

[CppImplementationDataType](#page-229-2) of category VECTOR. Please note that the [namespace](#page-227-3) that is defined with an ordered list of defined [symbol](#page-243-1) is already

If an [arraySize](#page-227-4) is defined, the corresponding type declaration shall exist as:

<ClassName><<element>,<allocator<element>,<maxSize>>>

<sup>1</sup> <ClassName><<element>>;

<ClassName><<element>,<allocator<element>>>

handled by [\[SWS\\_CM\\_10375\]](#page-149-4),

**<size>** is the defined [arraySize](#page-227-4).

[pImplementationDataType](#page-229-2)s of [category](#page-241-0) VECTOR.

<span id="page-186-1"></span>**8.1.2.5.9 Associative Map Implementation Data Type**

using <name> = ara::core::Map<<key>, <value>>;

declaration as:

where:

c*()*

<span id="page-186-0"></span>tom map.

where:

187 of 302

type declaration as:

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Associative](#page-172-2)

**<key>** is the map key type specification. It is defined by the first [CppTemplateArgu-](#page-228-1)

tation (namely the applicability of std::less<key>) are met.

be one of the data types allowed for the Adaptive Platform.

[ment](#page-228-1) which is aggregated by the [Associative Map Cpp Implementation](#page-172-2) [Data Type](#page-172-2) and points to a [CppImplementationDataType](#page-227-0) with the [tem](#page-229-1)[plateType](#page-229-1) reference. The referenced [CppImplementationDataType](#page-227-0) itself can be one of the data types allowed for the Adaptive Platform as long as the requirements on the key data type imposed by the ara::core::Map implemen-

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false the [short-](#page-251-4)[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is used and the declaration of the referenced [CppImplementationDataType](#page-227-0) is defined

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true an unnamed [CppImplementationDataType](#page-227-0) is defined as key type and the [short-](#page-251-4)

[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is ignored.

[plateArgument](#page-228-1) which is aggregated by the [Associative Map Cpp Imple](#page-172-2)[mentation Data Type](#page-172-2) and points to a [CppImplementationDataType](#page-227-0) with the [templateType](#page-229-1) reference. The [CppImplementationDataType](#page-227-0) itself can

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false the [short-](#page-251-4)[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is used and the declaration of the referenced [CppImplementationDataType](#page-227-0) is defined

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true an unnamed [CppImplementationDataType](#page-227-0) is defined as value type and the [short-](#page-251-4)

[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is ignored.

For an [Associative Map Cpp Implementation Data Type](#page-172-2) as it is given as example in chapter *Associative Map Data Type* of [\[6\]](#page-7-7), the corresponding type declaration

<span id="page-187-0"></span>**[SWS\_CM\_00505] [StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ASSOCIA-TIVE\_MAP defined with an [Allocator](#page-216-4)** d For each [StdCppImplementation-](#page-265-2)[DataType](#page-265-2) with [category](#page-241-0) ASSOCIATIVE\_MAP with a defined [Allocator](#page-216-4), there

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ara::core::Map<<key>, <value>, std::less<<key>>, <allocator>>;

**<value>** is the mapped value type specification. It is defined by the second [CppTem-](#page-228-1)

[Map Cpp Implementation Data Type](#page-172-2),

**outside** of the map.

**outside** of the map.

<sup>1</sup> using MyMap = ara::core::Map<uint16\_t, uint8\_t>;

shall exist the corresponding type declaration as:

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

would look like this:

using <name> =

where:

188 of 302

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Associative](#page-172-2)

**<key>** is the map key type specification. It is defined by the first [CppTemplateArgu-](#page-228-1)

tation (namely the applicability of std::less<key>) are met.

be one of the data types allowed for the Adaptive Platform.

[ment](#page-228-1) which is aggregated by the [Associative Map Cpp Implementation](#page-172-2) [Data Type](#page-172-2) and points to a [CppImplementationDataType](#page-227-0) with the [tem](#page-229-1)[plateType](#page-229-1) reference. The referenced [CppImplementationDataType](#page-227-0) itself can be one of the data types allowed for the Adaptive Platform as long as the requirements on the key data type imposed by the ara::core::Map implemen-

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false the [short-](#page-251-4)[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is used and the declaration of the referenced [CppImplementationDataType](#page-227-0) is defined

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true an unnamed [CppImplementationDataType](#page-227-0) is defined as key type and the [short-](#page-251-4)

[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is ignored.

[plateArgument](#page-228-1) which is aggregated by the [Associative Map Cpp Imple](#page-172-2)[mentation Data Type](#page-172-2) and points to a [CppImplementationDataType](#page-227-0) with the [templateType](#page-229-1) reference. The [CppImplementationDataType](#page-227-0) itself can

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = false the [short-](#page-251-4)[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is used and the declaration of the referenced [CppImplementationDataType](#page-227-0) is defined

• If the [CppTemplateArgument](#page-228-1) is marked with [inplace](#page-229-4) = true an unnamed [CppImplementationDataType](#page-227-0) is defined as value type and the [short-](#page-251-4)

[Name](#page-251-4) of the referenced [CppImplementationDataType](#page-227-0) is ignored.

[plateArgument](#page-228-1) of [Associative Map Cpp Implementation Data Type](#page-172-2)

**<allocator>** is the defined [Allocator](#page-216-4) that is referenced by the third [CppTem-](#page-228-1)

With the usage of [CustomCppImplementationDataType](#page-229-2) it is possible to specify a data type definition that is taken as the basis for a C++ language binding to a custom implementation that is declared in the configured [headerFile](#page-229-3). In case of a [Custom-](#page-229-2)

• Class-Name of the custom implementation ([CustomCppImplementation-](#page-229-2)

• Namespace of the custom implementation ([CustomCppImplementation-](#page-229-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

[CppImplementationDataType](#page-229-2) the model defines the following:

**<value>** is the mapped value type specification. It is defined by the second [CppTem-](#page-228-1)

[Map Cpp Implementation Data Type](#page-172-2),

**outside** of the map.

**outside** of the map.

with the [allocator](#page-228-2) reference.

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

[DataType](#page-229-2).[shortName](#page-251-4))

[DataType](#page-229-2).[namespace](#page-227-3))

189 of 302

• Header File that contains the custom class declaration ([CustomCppImplemen-](#page-229-2)

<span id="page-189-0"></span>**[SWS\_CM\_00506] [CustomCppImplementationDataType](#page-229-2) of category ASSOCIA-TIVE\_MAP** d If a [CustomCppImplementationDataType](#page-229-2) of category ASSOCIA-TIVE\_MAP is used that contains two [templateArgument](#page-227-2)s that both refer to a [Cp](#page-227-0)[pImplementationDataType](#page-227-0) with the [templateType](#page-229-1) reference the following type

For each [CustomCppImplementationDataType](#page-229-2) of category ASSOCIATIVE\_MAP and a defined [Allocator](#page-216-4) the following type declaration shall be available in the in-

**<ClassName>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Custom-](#page-229-2)

**<key>** is the map key type specification. It is defined by the first [CppTemplateArgu-](#page-228-1)

**<value>** is the mapped value type specification. It is defined by the second [CppTem-](#page-228-1)

**<allocator>** is the defined [Allocator](#page-216-4) that is referenced by the third [CppTem-](#page-228-1)

For more details how to model [Associative Map Cpp Implementation Data](#page-172-2) [Type](#page-172-2), see the chapter *Map Data Type* of AUTOSAR Manifest Specification docu-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[plateArgument](#page-228-1) of [Associative Map Cpp Implementation Data Type](#page-172-2)

can be one of the data types allowed for the Adaptive Platform,

be one of the data types allowed for the Adaptive Platform,

**<compare>** is the comparison function used to sort the keys.

with the [allocator](#page-228-2) reference.

[CppImplementationDataType](#page-229-2) of category ASSOCIATIVE\_MAP. Please note that the [namespace](#page-227-3) that is defined with an ordered list of defined [symbol](#page-243-1) is

[ment](#page-228-1) which is aggregated by the [Associative Map Cpp Implementation](#page-172-2) [Data Type](#page-172-2) and points to a [CppImplementationDataType](#page-227-0) with the [tem](#page-229-1)[plateType](#page-229-1) reference. The referenced [CppImplementationDataType](#page-227-0) itself

[plateArgument](#page-228-1) which is aggregated by the [Associative Map Cpp Imple](#page-172-2)[mentation Data Type](#page-172-2) and points to a [CppImplementationDataType](#page-227-0) with the [templateType](#page-229-1) reference. The [CppImplementationDataType](#page-227-0) itself can

[tationDataType](#page-229-2).[headerFile](#page-229-3)).

<sup>1</sup> <ClassName><<key>, <value>>;

cluded [headerFile](#page-229-3):

where:

c*()*

ment [\[6\]](#page-7-7).

190 of 302

declaration shall be available in the included [headerFile](#page-229-3):

<ClassName><<key>, <value>, <compare>, <allocator>>

already handled by [\[SWS\\_CM\\_10375\]](#page-149-4),

**8.1.2.5.10 Redefinition of Implementation Data Type**

there shall exist the corresponding type declaration as:

[Cpp Implementation Data Type](#page-172-3),

[pImplementationDataType](#page-265-2).

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

<span id="page-190-2"></span>**8.1.2.5.11 Enumeration Data Types**

<span id="page-190-1"></span>ing an [Enumeration Data Type](#page-172-0).

enum class <name> : <type> {

[Implementation Data Type](#page-171-0).

<enumerator-list>

using <name> = <type>;

where:

fication reasons.

as a value.

names.

laration as:

};

where:

191 of 302

<span id="page-190-0"></span>**[SWS\_CM\_00410] Data Type redefinition** d For each [Redefinition Cpp Imple](#page-172-3)[mentation Data Type](#page-172-3) which is typed by an [StdCppImplementationDataType](#page-265-2),

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Redefinition](#page-172-3)

**<type>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the referred [StdCp-](#page-265-2)

Please note that the usage of the [category](#page-241-0) TYPE\_REFERENCE is restricted to [Std-](#page-265-2)[CppImplementationDataType](#page-265-2)s according to [constr\_1578] defined in [\[6\]](#page-7-7) for simpli-

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an Enumeration is a first-class object and can take any of these enumerators

It is recommended that the underlying type of the enumeration should be explicitly defined to achieve both type safety and a fixed, well-defined size. Additionally, declaring enumerations as scoped enumeration classes avoids the need of unique enumerator

Therefore enumerations being both typed and scoped are used instead of classic C++ enumerations; the underlying type must be provided by the input configuration by defin-

**[SWS\_CM\_00424] Enumeration Data Type** d For each [Enumeration Data Type](#page-172-0) referenced by the [ServiceInterface](#page-255-0), there shall exist the corresponding type dec-

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Redefinition](#page-172-3)

— AUTOSAR CONFIDENTIAL —

[Cpp Implementation Data Type](#page-172-3) that boils down to a [Primitive Cpp](#page-171-0)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**<type>** is the [Primitive Cpp Implementation Data Type](#page-171-0) that is referenced

The enumerator names base on the CompuScale code symbolic name as defined

**[SWS\_CM\_00425] Definition of enumerators** d For each [CompuScale](#page-225-2) with point range (i.e., [lowerLimit](#page-226-2) equals [upperLimit](#page-226-3) and both [lowerLimit](#page-226-2).[interval-](#page-245-1)[Type](#page-245-1) and [upperLimit](#page-226-3).[intervalType](#page-245-1) are either missing or set to CLOSED) in the [Enumeration Data Type](#page-172-0), there shall exist the corresponding enumeration nested

**<enumeratorLiteral>** is the name of the enumerator according to the following

1. the C++ compliant identifier specified by the [symbol](#page-226-4) attribute of [CompuS-](#page-225-2)

2. the string specified by the value of [vt](#page-224-3) element of the [CompuConst](#page-224-4) of the

3. the string specified by the value of [shortLabel](#page-226-5) attribute of [CompuScale](#page-225-2) if

**<initializer>** is the [CompuScale](#page-225-2)'s point range used as enumerator initializer,

**<suffix>** shall be "U" if <type> of [\[SWS\\_CM\\_00424\]](#page-190-1) is an unsigned data type

<span id="page-191-2"></span>**[SWS\_CM\_10376] Skip [CompuScale](#page-225-2)s with non-point range** d Any [CompuScale](#page-225-2) with non-point range shall be simply skipped, i.e., no enumeration according to [\[SWS\\_CM\\_00425\]](#page-191-0) shall be generated for those [CompuScale](#page-225-2)s. c*[\(RS\\_CM\\_00211,](#page-19-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

(i.e. if the [Redefinition Cpp Implementation Data Type](#page-172-3) boils down to a [Primitive Cpp Implementation Data Type](#page-171-0) where the [Cpp Imple](#page-173-3)[mentation Data Type symbol](#page-173-3) equals uint8\_t, uint16\_t, uint32\_t or uint64\_t. <suffix> shall empty if it is a signed data type (i.e. if the [Redefinition Cpp](#page-172-3) [Implementation Data Type](#page-172-3) boils down to a [Primitive Cpp Implemen](#page-171-0)[tation Data Type](#page-171-0) where the [Cpp Implementation Data Type symbol](#page-173-3)

by the [Redefinition Cpp Implementation Data Type](#page-172-3).

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

where:

in the declaration defined by [\[SWS\\_CM\\_00425\]](#page-191-0) as:

rule (lower values indicate higher priority):

<enumeratorLiteral> = <initializer><suffix>,

[cale](#page-225-2) if this attribute is available and not empty,

[CompuScale](#page-225-2) if the value is a valid C++ identifier,

the attribute is available and not empty.

equals int8\_t, int16\_t, int32\_t or int64\_t.

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

<span id="page-191-1"></span>*[RS\\_CM\\_00003\)](#page-12-3)*

192 of 302

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_CM\\_00425\]](#page-191-0).

<span id="page-191-0"></span>in [TPS\_SWCT\_01569] of the AUTOSAR Software Component Template [\[28\]](#page-8-11).

**[SWS\_CM\_00426] Reject incomplete [Enumeration Data Type](#page-172-0)s** d If the input configuration contains an [Enumeration Data Type](#page-172-0) and the name of an enumerator can not be determined according to [\[SWS\\_CM\\_00425\]](#page-191-0), the ARA generator shall

A [Scale Linear And Texttable Data Type](#page-172-1) is not a plain primitive data type, but a structural description defined with an [Enumeration Data Type](#page-172-0). The [Scale](#page-172-1) [Linear And Texttable Data Type](#page-172-1) can hold the values of the enumerators and also the values of the underlying type of the [Enumeration Data Type](#page-172-0) it was defined

The Communication Management declares C++ types for all [Scale Linear And](#page-172-1) [Texttable Data Types](#page-172-1) defined in the [ServiceInterface](#page-255-0). In AUTOSAR Adaptive Platform, the C++ binding of a [Scale Linear And Texttable Data Type](#page-172-1) is

<span id="page-192-1"></span>**[SWS\_CM\_10409] Scale Linear And Textable type definition** d For each [Scale](#page-172-1) [Linear And Texttable Data Type](#page-172-1) there shall exist the corresponding type dec-

**<name>** is the [Cpp Implementation Data Type symbol](#page-173-3) of the [Scale Linear](#page-172-1)

**<enum\_type>** is the generated [Enumeration Data Type](#page-172-0) used to specify the

c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)* For the specification of [Enumeration Data](#page-172-0)

<span id="page-192-2"></span>**[SWS\_CM\_11265] Use of general ara::com errors** d Any Checked Error of a service interface shall be reported via the return type as specified in [**?**, ]. c

1. General ara::com errors: These errors can occur in a call of a service interface method but are not specific to a certain service interface. They are defined in the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

always implemented by an [ara::com::ScaleLinearAndTexttable](#page-165-3).

using <name> = ScaleLinearAndTexttable<enum\_type>;

[Scale Linear And Texttable Data Type](#page-172-1).

In ara::com, there are the following types of Checked Errors:

error domain ara::com::ComErrorDomain.

[And Texttable Data Type](#page-172-1),

[Type](#page-172-0) see section [8.1.2.5.11\)](#page-190-2).

<span id="page-192-0"></span>**8.1.2.6 Error Types**

*[\(RS\\_CM\\_00211\)](#page-19-2)*

193 of 302

reject this input as an invalid configuration. c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00003\)](#page-12-3)*

**8.1.2.5.12 Scale Linear And Texttable Data Types**

with.

laration as:

where:

2. Application Errors: These errors specific to a certain service interface call. They

<span id="page-193-2"></span>**[SWS\_CM\_11264] Definition general ara::com errors** d General ara::com errors shall be defined in the error domain ara::com::ComErrorDomain in accordance

<span id="page-193-1"></span>**[SWS\_CM\_10432]** d The enum ara::com::ComErrc is defined in Table [8.1.](#page-193-5) c

**Table 8.1: enum ara::com::ComErrc**

<span id="page-193-3"></span>**[SWS\_CM\_11266] Definition of Application Errors** d Each [ApApplicationError](#page-217-2) references an [ApApplicationErrorDomain](#page-217-3). The error domain corresponding [ApApplicationErrorDomain](#page-217-3) shall be defined as specified in [**?**, ]. The corresponding enumeration shall contain an entry for each [ApApplicationError](#page-217-2) referencing this [ApApplicationErrorDomain](#page-217-3) using the [shortName](#page-251-4) of the [ApApplication-](#page-217-2)

<sup>2</sup> enum class <ApApplicationErrorDomain.SN>Errc : ara::core::ErrorDomain::

[Error](#page-217-2) as symbol and the errorCode of the [ApApplicationError](#page-217-2) as value:

<sup>4</sup> <ApApplicationError.SN> = <ApApplicationError.errorCode>,

<span id="page-193-4"></span>Some data types are used only in context of e2e-protected communication of events.

**[SWS\_CM\_90421] ara::com:E2E\_state\_machine::E2Echeckstatus** d The Communication Management shall provide an enumeration ara::com::E2E\_state\_machine::E2ECheckStatus which represents the

• Ok: OK: the checks of the sample in this cycle were successful (including counter

• WrongSequence: The checks of the sample in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

are defined as [ApApplicationError](#page-217-2) in the meta-model.

*Values:* service\_not\_available= 1 Service is not available.

*Description:* The {ComErrc} enumeration defines the error codes for the ComErrorDomain. .

*Header file:* #include "ara/com/com\_error\_domain.h"

with [**?**, ]. c*[\(RS\\_CM\\_00102\)](#page-13-1)*

<span id="page-193-5"></span>*Kind:* enum

CodeType

<span id="page-193-0"></span>**8.1.2.7 E2E Related Data Types**

results of the check of a single sample:

• Repeated: sample has a repeated counter.

*[\(RS\\_AP\\_00130\)](#page-12-4)*

1

5 <sup>6</sup> };

<sup>3</sup> {

c*[\(RS\\_CM\\_00211\)](#page-19-2)*

check).

194 of 302

• Error: Error not related to counters occurred (e.g. wrong crc, wrong length,

• NotAvailable: No value has been received yet (e.g. during initialization). This

• NoNewData: No new data is available (assuming a sample has already been

• CheckDisabled: No E2E check status available ( no E2E protection is config-

The E2E State is determined by checking a history of CheckStatuses.

• NoData: No data have been received from the publisher at all.

available since the initialization, sample(s) cannot be used.

cording to e2e checks, sample(s) *can* be used.

<span id="page-194-0"></span>**[SWS\_CM\_90422] ara::com:E2E\_state\_machine::E2EState** d The Communication Management shall provide an enumeration ara::com:E2E\_state\_machine::E2EState which represents in what state is the e2e check of the sample(s) of the event. If E2EState is Valid, then the

• Valid: Communication of the samples of this event functioning properly ac-

• Init: Not enough data where the e2e check yielded OK from the publisher is

• Invalid: Too few data where the e2e check yielded OK or to many data where the e2e check yielded ERROR were received within the E2E time window – communication of the sample of this event not functioning properly, sample(s) *can-*

• StateMDisabled: No E2E\_state\_machine available ( no statemachine is con-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

is used as the initialization value for the buffer.

received since the initialization).

<sup>1</sup> enum class E2ECheckStatus : uint8\_t

wrong Data ID).

ured).

<sup>2</sup> {

<sup>10</sup> };

<sup>3</sup> Ok,

<sup>4</sup> Repeated, <sup>5</sup> WrongSequence,

<sup>7</sup> NotAvailable, <sup>8</sup> NoNewData, <sup>9</sup> CheckDisabled

c*[\(RS\\_E2E\\_08534\)](#page-24-1)*

sample(s) can be used.

*not* be used.

<sup>1</sup> enum class E2EState : uint8\_t

figured).

<sup>2</sup> {

<sup>3</sup> Valid, <sup>4</sup> NoData, <sup>5</sup> Init, <sup>6</sup> Invalid,

195 of 302

<sup>6</sup> Error,

<sup>7</sup> StateMDisabled

c*[\(RS\\_E2E\\_08534\)](#page-24-1)*

<sup>1</sup> class E2EResult {

noexcept;

c*[\(RS\\_E2E\\_08534\)](#page-24-1)*

<sup>2</sup> public:

196 of 302

<sup>5</sup> };

<span id="page-195-0"></span>The E2EResult is a class providing E2ECheckStatus and E2EState.

<sup>3</sup> ara::com::E2E\_state\_machine::E2ECheckStatus GetCheckStatus() const

<sup>4</sup> ara::com::E2E\_state\_machine::E2EState GetState() const noexcept;

ara::com::E2E\_state\_machine::E2ECheckStatus.

**[SWS\_CM\_90423] E2EResult** d The Communication Management shall provide a C++ class named ara::com::e2exf::Result which provides ara::com::E2E\_state\_machine::E2EState and

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>8</sup> };

The [ServiceInterface](#page-255-0) description is the input for the generation of the service API

The proxy and skeleton header files contain different classes representing the [Servi-](#page-255-0)

**[SWS\_CM\_00002] Service skeleton class** d The Communication Management shall provide the definition of a C++ class named <name>Skeleton in the service skeleton header file within the namespace defined by [\[SWS\\_CM\\_01006\]](#page-145-1), where <name> is the

<span id="page-196-4"></span>**[SWS\_CM\_00003] Service skeleton Event class** d For each [VariableDataPro](#page-272-3)[totype](#page-272-3) defined in the [ServiceInterface](#page-255-0) in the role [event](#page-255-1) the definition of a C++ class using the [shortName](#page-251-4) of the [VariableDataPrototype](#page-272-3) shall be provided in the service skeleton header file within the namespace defined by [\[SWS\\_CM\\_01009\]](#page-145-3).

<span id="page-196-5"></span>**[SWS\_CM\_00007] Service skeleton Field class** d For each [Field](#page-238-1) defined in the [ServiceInterface](#page-255-0) in the role [field](#page-255-2) the definition of a C++ class using the [short-](#page-251-4)[Name](#page-251-4) of the [Field](#page-238-1) shall be provided in the service skeleton header file within the

<span id="page-196-2"></span>**[SWS\_CM\_00004] Service proxy class** d The Communication Management shall provide the definition of a C++ class named <name>Proxy in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01007\]](#page-145-2), where <name> is the [Ser-](#page-255-0)

<span id="page-196-3"></span>**[SWS\_CM\_00005] Service proxy Event class** d For each [VariableDataProto](#page-272-3)[type](#page-272-3) defined in the [ServiceInterface](#page-255-0) in the role [event](#page-255-1) the definition of a C++

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-196-1"></span>[ceInterface](#page-255-0) itself and its elements [event](#page-255-1), [method](#page-255-3) and [field](#page-255-2).

<sup>1</sup> class <ServiceInterface.shortName>Skeleton {

<sup>1</sup> class <VariableDataPrototype.shortName> {

<sup>1</sup> class <ServiceInterface.shortName>Proxy {

namespace defined by [\[SWS\\_CM\\_01031\]](#page-146-1).

<sup>1</sup> class <Field.shortName> {

[viceInterface](#page-255-0).[shortName](#page-251-4).

<span id="page-196-0"></span>**8.1.3 API Reference**

header files content.

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

197 of 302

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

c*[\(RS\\_CM\\_00219\)](#page-23-8)*

c*[\(RS\\_CM\\_00201\)](#page-14-1)*

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

[ServiceInterface](#page-255-0).[shortName](#page-251-4).

class using the [shortName](#page-251-4) of the [VariableDataPrototype](#page-272-3) shall be provided in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01009\]](#page-145-3).

**[SWS\_CM\_00006] Service proxy Method class** d For each [ClientServerOpera](#page-224-0)[tion](#page-224-0) defined in the [ServiceInterface](#page-255-0) in the role [method](#page-255-3) the definition of a C++ class using the [shortName](#page-251-4) of the [ClientServerOperation](#page-224-0) shall be provided in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01015\]](#page-146-0).

**[SWS\_CM\_00008] Service proxy Field class** d For each [Field](#page-238-1) defined in the [Ser](#page-255-0)[viceInterface](#page-255-0) in the role [field](#page-255-2) the definition of a C++ class using the [shortName](#page-251-4) of the [ServiceInterface](#page-255-0) shall be provided in the service proxy header file within the

The following sub-chapters describe the content of the previously defined classes.

The construction token approach enables exception-less error reporting for object construction. Since service skeletons and service proxies can be created using a ContructionToken, this section describes the general requirements of this approach. For the service skeleton and service proxy creation C++ API reference, see chapter

**[SWS\_CM\_10433] Declaration of Construction Token** d The construction token shall be declared within the namespace of the class to be created ClassToBeCreated::ConstructionToken. The token must hold all members which are necessary to instantiate a valid object of ClassToBeCreated. The ConstructionToken

ConstructionToken& operator=(const ConstructionToken&) = delete;

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> class <VariableDataPrototype.shortName> {

<sup>1</sup> class <ClientServerOperation.shortName> {

<span id="page-197-3"></span>c*[\(RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

namespace defined by [\[SWS\\_CM\\_01031\]](#page-146-1).

<span id="page-197-0"></span>**8.1.3.1 Object Creation via Construction Token**

<sup>1</sup> class <Field.shortName> {

<span id="page-197-1"></span>[8.1.3.3](#page-198-1) and [8.1.3.10,](#page-208-0) respectively.

shall implement move-only semantics.

ConstructionToken(ConstructionToken &&);

ConstructionToken& operator=(ConstructionToken &&); ConstructionToken(const ConstructionToken&) = delete;

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

<sup>2</sup> ... <sup>3</sup> };

198 of 302

c*[\(RS\\_CM\\_00216\)](#page-22-4)*

<span id="page-197-2"></span>c*[\(RS\\_CM\\_00103\)](#page-13-3)*

<span id="page-198-4"></span>**[SWS\_CM\_10434] Creation of a Construction Token** d The ClassToBeCreated shall provide a static member function Preconstruct returning the construction token embedded in an ara::core::Result. This function performs all operations for constructing an object of ClassToBeCreated which may fail or result in an error, e.g. parameter checks and resource allocation. If an error occurs during these operations, the error is returned as ara::core::ErrorCode. A non-throwing constructor of ClassToBeCreated shall take the ConstructionToken as r-value reference.

static ara::core::Result<ConstructionToken>

ClassToBeCreated (ConstructionToken&&) noexcept;

Preconstruct(/\* construction arguments \*/);

<span id="page-198-2"></span>For the functional description of the service offering API, see chapter [7.6.1.](#page-139-0)

**[SWS\_CM\_00101] Method to offer a service** d The Communication Management shall provide an OfferService method as part of the ServiceSkeleton class to

<span id="page-198-5"></span>**[SWS\_CM\_00111] Method to stop offering a service** d The Communication Management shall provide a StopOfferService method as part of the ServiceSkeleton

<span id="page-198-3"></span>For the functional description of the service skeleton creation API, see chapter [7.6.2.](#page-139-1)

**[SWS\_CM\_00130] Creation of service skeleton using Instance ID** d The Communication Management shall provide a constructor for each specific ServiceSkeleton

• InstanceIdentifier: The identifier of a specific instance of a service, needed to distinguish different instances of exactly the same service in the system. See

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

<span id="page-198-0"></span>**8.1.3.2 Offer service**

offer a service to applications.

void StopOfferService();

class taking two arguments:

<span id="page-198-1"></span>**8.1.3.3 Service skeleton creation**

class to stop offering services to applications.

[\[SWS\\_CM\\_00302\]](#page-152-0) for the type definition.

void OfferService();

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

c*[\(RS\\_CM\\_00105\)](#page-13-2)*

199 of 302

kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-158-3) for the type definition and

[\[SWS\\_CM\\_00198\]](#page-203-1) for more details on the behavior.

ara::com::MethodCallProcessingMode::kEvent

[\[SWS\\_CM\\_10434\]](#page-198-4). A Preconstruct function shall take two arguments:

ServiceSkeleton::ServiceSkeleton(ConstructionToken&&) noexcept;

ara::com::MethodCallProcessingMode::kEvent

**[SWS\_CM\_10435] Exception-less creation of service skeleton using Instance ID** d The Communication Management shall provide a non-throwing constructor for each specific ServiceSkeleton class according to [\[SWS\\_CM\\_10433\]](#page-197-1) and

• InstanceIdentifier: The identifier of a specific instance of a service, needed to distinguish different instances of exactly the same service in the system. See

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-158-3) for the type definition and

> ara::com::InstanceIdentifier instanceID, ara::com::MethodCallProcessingMode mode =

<span id="page-199-0"></span>**[SWS\_CM\_00152] Creation of service skeleton using Instance Spec** d The Communication Management shall provide a constructor for each specific ServiceSkele-

• InstanceSpecifier: The specifiers of a specific instance of a service, needed to distinguish different instances of exactly the same service in the system. See

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-158-3) for the type definition and

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ara::com::InstanceIdentifier instanceID, ara::com::MethodCallProcessingMode mode =

[\[SWS\\_CM\\_00302\]](#page-152-0) for the type definition.

static ara::core::Result<ConstructionToken> ServiceSkeleton::Preconstruct(

[\[SWS\\_CM\\_00302\]](#page-152-0) for the type definition.

[\[SWS\\_CM\\_00198\]](#page-203-1) for more details on the behavior.

ara::core::InstanceSpecifier instanceSpec, ara::com::MethodCallProcessingMode mode =

[\[SWS\\_CM\\_00198\]](#page-203-1) for more details on the behavior.

ServiceSkeleton(

<span id="page-199-1"></span>c*[\(RS\\_CM\\_00101\)](#page-13-0)*

);

ton class taking two arguments:

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

ServiceSkeleton(

200 of 302

);

ara::com::MethodCallProcessingMode::kEvent

Preconstruct function shall take two arguments:

[\[SWS\\_CM\\_00302\]](#page-152-0) for the type definition.

[\[SWS\\_CM\\_00198\]](#page-203-1) for more details on the behavior.

[\[SWS\\_CM\\_00198\]](#page-203-1) for more details on the behavior.

ara::com::MethodCallProcessingMode mode =

ara::com::InstanceIdentifierContainer instanceIDs,

ara::com::MethodCallProcessingMode::kEvent

<span id="page-200-2"></span>**[SWS\_CM\_10437] Exception-less creation of service skeleton using Instance ID Container** d The Communication Management shall provide a constructor

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

static ara::core::Result<ConstructionToken> Preconstruct(

ara::com::MethodCallProcessingMode::kEvent

<span id="page-200-0"></span>**[SWS\_CM\_00153] Creation of service skeleton using Instance ID Container** d The Communication Management shall provide a constructor for each specific Ser-

• InstanceIdentifierContainer: The container of instances of a service, each instance element needed to distinguish different instances of exactly the

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-158-3) for the type definition and

same service in the system. See [\[SWS\\_CM\\_00319\]](#page-152-1) for the type definition.

ServiceSkeleton(ConstructionToken&&) noexcept;

ara::core::InstanceSpecifier instanceSpec, ara::com::MethodCallProcessingMode mode =

viceSkeleton class taking two arguments:

<span id="page-200-1"></span>**[SWS\_CM\_10436] Exception-less creation of service skeleton using Instance Spec** d The Communication Management shall provide a constructor for each specific ServiceSkeleton class according to [\[SWS\\_CM\\_10433\]](#page-197-1) and [\[SWS\\_CM\\_10434\]](#page-198-4). A

• InstanceSpecifier: The specifiers of a specific instance of a service, needed to distinguish different instances of exactly the same service in the system. See

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-158-3) for the type definition and

);

);

);

201 of 302

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

ServiceSkeleton(

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

for each specific ServiceSkeleton class according to [\[SWS\\_CM\\_10433\]](#page-197-1) and

same service in the system. See [\[SWS\\_CM\\_00319\]](#page-152-1) for the type definition.

• InstanceIdentifierContainer: The container of instances of a service, each instance element needed to distinguish different instances of exactly the

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-158-3) for the type definition and

[\[SWS\\_CM\\_10434\]](#page-198-4). A Preconstruct function shall take two arguments:

[\[SWS\\_CM\\_00198\]](#page-203-1) for more details on the behavior.

assignment operator for each specific ServiceSkeleton class.

ServiceSkeleton(const ServiceSkeleton&) = delete;

ServiceSkeleton instance from another instance.

ServiceSkeleton& operator=(ServiceSkeleton &&);

ServiceSkeleton(ServiceSkeleton &&);

static ara::core::Result<ConstructionToken> Preconstruct( ara::com::InstanceIdentifierContainer instanceIDs,

ara::com::MethodCallProcessingMode::kEvent

ServiceSkeleton& operator=(const ServiceSkeleton&) = delete;

<span id="page-201-1"></span>**[SWS\_CM\_00134] Copy semantics of service skeleton class** d The Communication Management shall disable the generation of the copy constructor and the copy

<span id="page-201-2"></span>**[SWS\_CM\_00135] Move semantics of service skeleton class** d The Communication Management shall provide the possibility to move construct and move assign a

Inside the specific Event class belonging to the specific ServiceSkeleton class a Send method shall be provided to initiate sending the corresponding event .To support sending of events where the data is owned by the application and continuously updated and the data is explicitly created for sending the Send method shall be provided in two ways: One where the application is owner of the data and the Send method makes a copy for sending and one where Communication Management is responsible for the data and the application is not allowed to do anything with the data after sending.

<span id="page-201-3"></span>**[SWS\_CM\_00162] Send event where application is responsible for the data** d The Send method of the specific Event class where the application is responsible for the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ServiceSkeleton(ConstructionToken&&) noexcept;

ara::com::MethodCallProcessingMode mode =

);

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

c*[\(RS\\_CM\\_00101\)](#page-13-0)*

<span id="page-201-0"></span>**8.1.3.4 Send event**

202 of 302

data and the Communication Management creates a copy for sending takes in the input parameter data, the data to send and sends it to all subscribed applications. This version of the Send method shall be used whenever the application wants to work

<span id="page-202-1"></span>**[SWS\_CM\_90437] Send event where Communication Management is responsible for the data** d The Send method of the specific Event class where the Communication Management is responsible for the data and the application is not allowed to access the data after sending takes in the input parameter data, the data to send and sends

void Event::Send(ara::com::SampleAllocateePtr <SampleType> data);

Before sending the event the corresponding data has to be requested from the Communication Management (see [\[SWS\\_CM\\_90438\]](#page-202-2)) and filled with the respective data. c

<span id="page-202-2"></span>**[SWS\_CM\_90438] Allocating data for event transfer** d Data shall be requested by calling the Allocate method of the specific Event class. By calling the Send method with the data, it is ensured that the data will be freed by the Communication Manage-

This version of the Send method shall be used whenever the data is created explicitly for sending and no further processing is happening afterward by the application itself.

See [\[SWS\\_CM\\_00308\]](#page-157-0) for the type definition of SampleAllocateePtr and ARA-

<span id="page-202-3"></span>**[SWS\_CM\_00191] Provision of method** d A pure virtual method shall be defined inside the specific ServiceSkeleton class for each provided method of the service. The name of this method and its parameters are derived from the signature of the pro-

The service method input parameters shall become input parameters of the respective

An Output type combining the possible output parameters and optional return values

The method shall return an ara::core::Future object wrapping the output param-

A corresponding subclass providing implementations for the methods shall be created

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ara::com::SampleAllocateePtr <SampleType> Event::Allocate();

ComAPI explanatory document [\[1\]](#page-7-2) for more details on the behavior.

further with the data.

c*[\(RS\\_CM\\_00201\)](#page-14-1)*

*[\(RS\\_CM\\_00201\)](#page-14-1)*

c*[\(RS\\_CM\\_00201\)](#page-14-1)*

vided service method.

203 of 302

<span id="page-202-0"></span>**8.1.3.5 Provide a service method**

eters and return values as result.

method defined inside the ServiceSkeleton class.

shall be provided inside the ServiceSkeleton class.

to implement the methods of a respective ServiceSkeleton.

ment.

it to all subscribed applications.

void Event::Send(const SampleType &data);

struct Method1Output {

TypeResult result;

...

... ) = 0;

... ) = 0;

<span id="page-203-1"></span>[7.6.3.](#page-139-2)

204 of 302

c*[\(RS\\_CM\\_00225\)](#page-23-2)*

c*[\(RS\\_CM\\_00211\)](#page-19-2)*

};

TypeOutputParameter1 output1; TypeOutputParameter2 output2;

TypeInputParameter1 input1, TypeInputParameter2 input2,

vided Fire and Forget method.

tive ServiceSkeleton.

virtual void FF\_Method1(

TypeInputParameter1 input1, TypeInputParameter2 input2,

<span id="page-203-0"></span>**8.1.3.6 Processing of service methods**

The following processing modes shall be supported:

vided Fire and Forget method of the service.

virtual ara::core::Future <Method1Output> Method1(

<span id="page-203-2"></span>**[SWS\_CM\_90434] Provision of a Fire and Forget method** d A pure virtual method shall be defined inside the specific ServiceSkeleton class for each pro-

The name of this method and its parameters are derived from the signature of the pro-

The Fire and Forget method input parameters shall become input parameters of

A corresponding subclass providing implementations for the Fire and Forget methods shall be created to implement the Fire and Forget method of a respec-

For the functional description of the processing of service methods API, see chapter

**[SWS\_CM\_00198] Set service method processing mode** d With the instantiation of a specific ServiceSkeleton class, the mode for processing service method invocations is set by providing an ara::com::MethodCallProcessingMode as a parameter of the constructor. The mode allows the implementation providing the service method to select how the incoming service method invocations are processed. The selection is valid for all the methods of the specific ServiceSkeleton instance. The

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

data type representing the processing modes is defined by [\[SWS\\_CM\\_00301\]](#page-158-3).

the respective method defined inside the ServiceSkeleton class.

The Fire and Forget method shall have no return values.

• **Polling** (enumeration element kPoll)

c*[\(RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-204-2"></span>c*[\(RS\\_CM\\_00211\)](#page-19-2)*

<span id="page-204-3"></span>[7.6.4.](#page-140-0)

*[RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00214\)](#page-22-3)*

void RegisterGetHandler(

[Getter](#page-238-3). c*[\(RS\\_CM\\_00218\)](#page-23-4)*

c*[\(RS\\_CM\\_00218\)](#page-23-4)*

205 of 302

<span id="page-204-0"></span>**8.1.3.7 Registering get handlers for fields**

provided to give the possibility to register a GetHandler.

)> getHandler);

mode is set to Polling.

• **Event-driven, concurrent** (enumeration element kEvent)

when the next pending execution of a method request is finished.

ara::core::Future<bool> ProcessNextMethodCall();

• **Event-driven, sequential** (enumeration element kEventSingleThread)

<span id="page-204-1"></span>**[SWS\_CM\_00199] Process Service method invocation** d Inside the specific ServiceSkeleton class, a ProcessNextMethodCall method shall be provided. This method allows the implementation providing the service method to trigger the execution of the next service consumer method call at a specific point of time if the processing

The method shall return an ara::core::Future object wrapping a bool parameter as return value. A returned value true indicates that there is at least one pending invocation, returning false indicates the opposite. Additionally, the returned ara::core::Future object allows to register a callback function which is invoked

**[SWS\_CM\_10362] Raising checked errors for application errors** d Whenever on the skeleton side of a service method an [ApApplicationError](#page-217-2) – according to the interface description in the Manifest – is detected, the corresponding ara::core::ErrorCode representing this [ApApplicationError](#page-217-2) (see [\[SWS\\_CM\\_11266\]](#page-193-3)) shall be stored into the ara::core::Promise object, from which the ara::core::Future is returned to the caller. c*[\(RS\\_CM\\_00211,](#page-19-2) [RS\\_CM\\_00212,](#page-21-0)*

For the functional description of the registering get handlers for fields API, see chapter

**[SWS\_CM\_00114] Registering Getters** d Inside the specific Field class belonging to the specific ServiceSkeleton class a RegisterGetHandler method shall be

<span id="page-204-4"></span>**[SWS\_CM\_00115] Existence of RegisterGetHandler method** d The existence of RegisterGetHandler as part of the Field class shall be controlled by [Field](#page-238-1).[has-](#page-238-3)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

std::function<ara::core::Future<FieldType>(

<span id="page-205-0"></span>**8.1.3.8 Registering set handlers for fields**

void RegisterSetHandler(

[Setter](#page-238-4). c*[\(RS\\_CM\\_00218\)](#page-23-4)*

c*[\(RS\\_CM\\_00218\)](#page-23-4)*

c*[\(RS\\_CM\\_00218\)](#page-23-4)*

matches.

206 of 302

<span id="page-205-1"></span>**8.1.3.9 Find service**

InstanceIdentifier.

FindService();

provided to give the possibility to register a SetHandler.

the required behavior. The Update method shall look as follows:

For the functional description of the find service API, see chapter [7.6.6.](#page-141-0)

void Field::Update(const FieldType &value);

<span id="page-205-2"></span>registration and a immediately returned request style.

<span id="page-205-3"></span>[7.6.5.](#page-140-1)

For the functional description of the registering set handlers for fields API, see chapter

**[SWS\_CM\_00116] Registering Setters** d Inside the specific Field class belonging to the specific ServiceSkeleton class a RegisterSetHandler function shall be

const FieldType& value)> setHandler);

<span id="page-205-4"></span>**[SWS\_CM\_00117] Existence of the RegisterSetHandler method** d The existence of RegisterSetHandler as part of the Field class shall be controlled by [Field](#page-238-1).[has-](#page-238-4)

<span id="page-205-5"></span>**[SWS\_CM\_00119] Update Function** d Inside the specific Field class belonging to the specific ServiceSkeleton class an Update function shall be provided to initiate the transmission of updated field data to the subscribers. See [\[SWS\\_CM\\_00162\]](#page-201-3) for

The Communication Management shall provide FindService methods as part of the ServiceProxy class to enable applications to find services. To support event-based and time-triggered systems the FindService methods shall be provided in a handler

**[SWS\_CM\_00122] Find service with immediately returned request using Instance ID** d The FindService method of the ServiceProxy class with immediately returned request takes an instance ID qualifying the wanted instance of the service as optional input parameter. If no instance is specified, any instance of the service

As result a container containing handles for all matching service instances is returned. There are two FindService methods, one for ANY and one using a specified

static ara::com::ServiceHandleContainer<<ProxyClassName>::HandleType>

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

std::function<ara::core::Future<FieldType>(

static ara::com::ServiceHandleContainer<<ProxyClassName>::HandleType>

where <ProxyClassName> is the name of the ServiceProxy class as defined in

<span id="page-206-1"></span>**[SWS\_CM\_00622] Find service with immediately returned request using Instance Specifier** d The FindService method of the ServiceProxy class with immediately returned request takes an instance Specifier qualifying the wanted Abstract Network

As result a container containing handles for all matching service instances is returned.

static ara::com::ServiceHandleContainer<<ProxyClassName>::HandleType>

where <ProxyClassName> is the name of the ServiceProxy class as defined in

<span id="page-206-0"></span>**[SWS\_CM\_00123] Find service with handler registration using Instance ID** d The StartFindService method of the ServiceProxy class with handler registration takes as input parameters a FindServiceHandler, fitting for the corresponding ServiceProxy class which gets called upon detection of a matching service, and optionally an instance ID qualifying the wanted instance of the service. If no instance is specified any instance of the service matches. As result a FindServiceHandle for this search/find request is returned, which is needed to stop the service availability

There are two StartFindService methods one for ANY and one using a specified

ara::com::FindServiceHandler<<ProxyClassName>::HandleType> handler);

ara::com::FindServiceHandler<<ProxyClassName>::HandleType> handler,

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For the definition of the types used in the StartFindService signature, see:

For the definition of the types used in the StartFindService signature, see:

FindService(ara::com::InstanceIdentifier instance);

• [\[SWS\\_CM\\_00304\]](#page-154-0) for ServiceHandleContainer,

FindService(ara::core::InstanceSpecifier instance);

• [\[SWS\\_CM\\_00304\]](#page-154-0) for ServiceHandleContainer,

static ara::com::FindServiceHandle StartFindService(

static ara::com::FindServiceHandle StartFindService(

ara::com::InstanceIdentifier instance);

• [\[SWS\\_CM\\_00350\]](#page-152-2) for InstanceSpecifier.

• [\[SWS\\_CM\\_00302\]](#page-152-0) for InstanceIdentifier.

[\[SWS\\_CM\\_00004\]](#page-196-2). c*[\(RS\\_CM\\_00102\)](#page-13-1)*

Binding for the instance.

[\[SWS\\_CM\\_00004\]](#page-196-2). c*[\(RS\\_CM\\_00102\)](#page-13-1)*

• [\[SWS\\_CM\\_00312\]](#page-153-1) for HandleType,

monitoring and related firing of the given handler.

InstanceIdentifier.

207 of 302

• [\[SWS\\_CM\\_00312\]](#page-153-1) for HandleType,

where <ProxyClassName> is the name of the ServiceProxy class as defined in

<span id="page-207-1"></span>**[SWS\_CM\_00623] Find service with handler registration using Instance Specifier** d The StartFindService method of the ServiceProxy class with handler registration takes as input parameters a FindServiceHandler, fitting for the corresponding ServiceProxy class which gets called upon detection of a matching service, and an instance Specifier qualifying the wanted Abstact Network Binding of the instance of the service. As result a FindServiceHandle for this search/find request is returned, which is needed to stop the service availability monitoring and related firing of the given

ara::com::FindServiceHandler<<ProxyClassName>::HandleType> handler,

where <ProxyClassName> is the name of the ServiceProxy class as defined in

<span id="page-207-0"></span>**[SWS\_CM\_00125] Stop find service** d To stop receiving further notifications the ServiceProxy class shall provide a StopFindService method. The FindService-Handle returned by the FindService method with handler registration has to be

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For the definition of the types used in the StartFindService signature, see:

For the definition of the types used in the StartFindService signature, see:

[\[SWS\\_CM\\_00004\]](#page-196-2). c*[\(RS\\_CM\\_00102\)](#page-13-1)*

handler.

• [\[SWS\\_CM\\_00303\]](#page-153-0) for FindServiceHandle,

• [\[SWS\\_CM\\_00383\]](#page-155-1) for FindServiceHandler,

• [\[SWS\\_CM\\_00302\]](#page-152-0) for InstanceIdentifier.

static ara::com::FindServiceHandle StartFindService(

ara::core::InstanceSpecifier instance);

• [\[SWS\\_CM\\_00303\]](#page-153-0) for FindServiceHandle,

• [\[SWS\\_CM\\_00383\]](#page-155-1) for FindServiceHandler,

• [\[SWS\\_CM\\_00350\]](#page-152-2) for InstanceSpecifier.

void StopFindService(ara::com::FindServiceHandle handle)

See [\[SWS\\_CM\\_00303\]](#page-153-0) for the type definition of FindServiceHandle.

• [\[SWS\\_CM\\_00312\]](#page-153-1) for HandleType,

[\[SWS\\_CM\\_00004\]](#page-196-2). c*[\(RS\\_CM\\_00102\)](#page-13-1)*

provided as input parameter.

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

208 of 302

• [\[SWS\\_CM\\_00312\]](#page-153-1) for HandleType,

<span id="page-208-1"></span>**[SWS\_CM\_00131] Creation of service proxy** d The Communication Management shall provide a constructor for each specific ServiceProxy class taking a handle returned by any FindService method of the ServiceProxy class to get a valid

**[SWS\_CM\_10438] Exception-less creation of service proxy** d The Communication Management shall provide a non-throwing constructor for each specific ServiceProxy class according to [\[SWS\\_CM\\_10433\]](#page-197-1) and [\[SWS\\_CM\\_10434\]](#page-198-4). A Preconstruct function shall take a handle returned by any FindService method of the

explicit ServiceProxy::ServiceProxy(ConstructionToken&&) noexcept;

**[SWS\_CM\_10383] GetHandle function to return the proxy instance creation handle** d The Communication Management shall provide a GetHandle method for each specific ServiceProxy class to get the handle from which the ServiceProxy in-

<span id="page-208-2"></span>**[SWS\_CM\_00136] Copy semantics of service proxy class** d The Communication Management shall disable the generation of the copy constructor and the copy assign-

<span id="page-208-3"></span>**[SWS\_CM\_00137] Move semantics of service proxy class** d The Communication Management shall provide the possibility to move construct and move assign a Ser-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

const HandleType &handle);

ServiceProxy based on the handles returned by FindService.

static ara::core::Result<ConstructionToken> ServiceProxy::Preconstruct(

HandleType ServiceProxy::GetHandle() const;

ment operator for each specific ServiceProxy class.

ServiceProxy(const ServiceProxy&) = delete;

viceProxy instance from another instance.

ServiceProxy& operator=(ServiceProxy &&);

ServiceProxy(ServiceProxy &&);

See [\[SWS\\_CM\\_00312\]](#page-153-1) for the type definition of HandleType.

ServiceProxy& operator=(const ServiceProxy&) = delete;

explicit ServiceProxy::ServiceProxy(const HandleType &handle);

<span id="page-208-0"></span>**8.1.3.10 Service proxy creation**

<span id="page-208-4"></span>c*[\(RS\\_CM\\_00102\)](#page-13-1)*

ServiceProxy class.

<span id="page-208-5"></span>c*[\(RS\\_CM\\_00102\)](#page-13-1)*

c*[\(RS\\_CM\\_00107\)](#page-14-2)*

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

c*[\(RS\\_CM\\_00102\)](#page-13-1)*

209 of 302

stance has been created.

<span id="page-209-1"></span>**[SWS\_CM\_00141] Method to subscribe to a service event** d Inside the specific Event class belonging to the specific ServiceProxy class a Subscribe method shall be provided to start subscription of the corresponding event. As input parameters the policy regarding cache update (see [\[SWS\\_CM\\_00300\]](#page-155-2)) and the cacheSize of

Note that with ara::com::EventCacheUpdatePolicy::kNewestN policy the cache always contains the last n received events. Where n is equal to the cache-

**[SWS\_CM\_00151] Method to unsubscribe from a service event** d Inside the specific Event class belonging to the specific ServiceProxy class a Unsubscribe method

<span id="page-209-3"></span>**[SWS\_CM\_00316] Query Subscription State** d The Communication Management shall provide an API GetSubscriptionState which returns the subscription state of an event. The conditions for the Subscription state being returned by GetSubscriptionState shall be the same as for the SubscriptionStateChangeHandler described in [\[SWS\\_CM\\_00311\]](#page-158-2), [\[SWS\\_CM\\_00313\]](#page-210-1) and [\[SWS\\_CM\\_00314\]](#page-210-2).

<span id="page-209-4"></span>**[SWS\_CM\_00333] Set Subscription State change handler** d The Communication Management shall provide an API SetSubscriptionStateChangeHandler to give the possibility to set a subscription state change handler. This handler shall be called by the Communication Management implementation as soon as the subscription state

<span id="page-209-5"></span>**[SWS\_CM\_00334] Unset Subscription State change handler** d The Communication Management shall provide an API UnsetSubscriptionStateChangeHandler to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-209-2"></span>Size. The cache will contain less events until n events have been received.

shall be provided to allow for unsubscribing from previously subscribed events.

<sup>1</sup> ara::com::SubscriptionState GetSubscriptionState() const;

of this event has changed. Handler may be overwritten during runtime.

give the possibility to unset the subscription state change handler.

<sup>1</sup> void SetSubscriptionStateChangeHandler(ara::com:: SubscriptionStateChangeHandler handler);

<sup>1</sup> void UnsetSubscriptionStateChangeHandler();

<span id="page-209-0"></span>**8.1.3.11 Service event subscription**

the subscription needs to be specified.

ara::com::EventCacheUpdatePolicy policy,

void Event::Subscribe(

void Event::Unsubscribe();

size\_t cacheSize

c*[\(RS\\_CM\\_00103\)](#page-13-3)*

c*[\(RS\\_CM\\_00104\)](#page-13-4)*

c*[\(RS\\_CM\\_00106\)](#page-13-5)*

c*[\(RS\\_CM\\_00106\)](#page-13-5)*

210 of 302

);

<span id="page-210-1"></span>**[SWS\_CM\_00313] Call SubscriptionStateChangeHandler with kSubscription-Pending** d The Communication Management shall call the SubscriptionState-ChangeHandler with the value kSubscriptionPending in the following cases:

• the client subscribes to an event and the actual subscription does not happen

• the client is subscribed to an event and Communication Management has detected that the server instance is currently not available (due to restart, network

Note: Method Calls may lead to a service\_not\_available error

**[SWS\_CM\_00314] Call SubscriptionStateChangeHandler with kSubscribed** d The Communication Management shall call the SubscriptionStateChangeHandler

• the client subscribes to an event and the actual subscription is established suc-

• the client is subscribed to an event and the actual subscription is re-established again after being temporarily unavailable (due to restart, network problem or so)

<span id="page-210-3"></span>**[SWS\_CM\_00315] Re-establishing an active subscription** d The Communication Management shall re-establish the actual subscription again after the server service being temporarily unavailable (due to restart, network problem or so). This shall work independently of whether a network binding is involved or not. The re-establishment shall also provide a possible update of binding specific connection properties if needed.

Inside the specific Event class belonging to the specific ServiceProxy class, an Update, a GetCachedSamples and a Cleanup method shall be provided to allow

**[SWS\_CM\_00172] Method to update the event cache** d The Communication Management shall provide an Update method as part of the Event class to update the event cache with the meanwhile received events. As input parameter the Update method allows to specify a FilterFunction to throw away received events. A failure

of resource allocation shall be handled according to [SWS\_CORE\_00001].

ara::com::FilterFunction<SampleType> filter = {});

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

immediately (e.g. due to a bus protocol)

with the value kSubscribed in the following cases:

<span id="page-210-0"></span>**8.1.3.12 Receive event using polling**

<span id="page-210-4"></span>for polling of received events.

bool Event::Update(

211 of 302

c*[\(RS\\_CM\\_00103,](#page-13-3) [RS\\_CM\\_00104,](#page-13-4) [RS\\_CM\\_00106,](#page-13-5) [RS\\_CM\\_00107\)](#page-14-2)*

c*[\(RS\\_CM\\_00103,](#page-13-3) [RS\\_CM\\_00104,](#page-13-4) [RS\\_CM\\_00106,](#page-13-5) [RS\\_CM\\_00107\)](#page-14-2)*

c*[\(RS\\_CM\\_00103,](#page-13-3) [RS\\_CM\\_00104,](#page-13-4) [RS\\_CM\\_00106,](#page-13-5) [RS\\_CM\\_00107\)](#page-14-2)*

c*[\(RS\\_CM\\_00106\)](#page-13-5)*

problem or so)

cessfully

<span id="page-210-2"></span>[\[SWS\\_CM\\_11264\]](#page-193-2) at that time.

<span id="page-211-0"></span>**[SWS\_CM\_00173] Method to get the cached samples** d The Communication Management shall provide a GetCachedSamples method as part of the Event class to retrieve the current data in the event cache after updating the event cache via the Update method. The return value will be a container containing the events stored in the

const ara::com::SampleContainer<ara::com::SamplePtr<const SampleType>>

For the e2e-protected events, after updating the event cache via the Update method, and before calling GetCachedSamples, the current E2EResult needs to be retrieved

<span id="page-211-1"></span>**[SWS\_CM\_00174] Method to clean-up the event cache** d The Communication Management shall provide a Cleanup method as part of the Event class to clean-up the event cache after processing the data retrieved via the GetCachedSamples method. The Cleanup method removes all events from the event cache if the selected caching policy is ara::com::EventCacheUpdatePolicy::kNewestN. Otherwise calling

<span id="page-211-3"></span>**[SWS\_CM\_90424] Provide E2E Result** d Inside the specific e2e-protected Events belonging to the specific ServiceProxy class, the method GetE2EResult shall be

<span id="page-211-2"></span>**[SWS\_CM\_00266] FilterFunction for incoming event filtering** d The FilterFunction takes as input the received event and decides whether to store or throw away the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

const ara::com::e2exf::Result GetE2EResult() const;

event. By returning true the event is stored for further processing.

using FilterFunction = std::function<bool(const S& sample)>

For the definition of the type returned by GetE2EResult signature, see:

For the definition of the types used in the GetCachedSamples signature, see:

c*[\(RS\\_CM\\_00202\)](#page-15-0)*

event cache.

c*[\(RS\\_CM\\_00202\)](#page-15-0)*

&GetCachedSamples() const;

• [\[SWS\\_CM\\_00307\]](#page-157-1) for SampleContainer,

• [\[SWS\\_CM\\_00306\]](#page-156-0) for SamplePtr.

by calling the GetE2EResult method.

the Cleanup method has no effect.

• [\[SWS\\_CM\\_90423\]](#page-195-0) for E2EResult

void Event::Cleanup()

c*[\(RS\\_CM\\_00202\)](#page-15-0)*

c*[\(RS\\_E2E\\_08534\)](#page-24-1)*

c*[\(RS\\_CM\\_00202\)](#page-15-0)*

212 of 302

template<typename S>

provided.

<span id="page-212-0"></span>**8.1.3.13 Receive event by getting triggered**

parameter handler a pointer to the respective function.

to allow for disabling of triggering the application.

ServiceProxy class of the [ServiceInterface](#page-255-0).

allow the call of a method provided by a server.

[tion](#page-220-1) set to [in](#page-221-0) or [inout](#page-221-1)) of the provided method.

cated method Output type.

void Event::UnsetReceiveHandler()

<span id="page-212-1"></span>**8.1.3.14 Call a service method**

c*[\(RS\\_CM\\_00203\)](#page-16-0)*

provided.

213 of 302

<span id="page-212-2"></span>[7.6.7.](#page-141-1)

For the functional description of the receive event by getting triggered API, see chapter

**[SWS\_CM\_00181] Enable service event trigger** d To enable that applications get triggered upon receiving of an event inside the specific Event class belonging to the specific ServiceProxy class a SetReceiveHandler method shall be provided to allow for specifying the function to call upon event arrival. Therefore, it takes as input

void Event::SetReceiveHandler(ara::com::EventReceiveHandler handler)

The EventReceiveHandler constitutes a function without parameters and has to use the Update, Get, and Cleanup methods of the specific Event class to access the retrieved event data. See [\[SWS\\_CM\\_00309\]](#page-157-2) for its definition. c*[\(RS\\_CM\\_00203\)](#page-16-0)*

<span id="page-212-3"></span>**[SWS\_CM\_00183] Disable service event trigger** d To disable the triggering of the application upon receiving of an event inside the specific Event class belonging to the specific ServiceProxy class a UnsetReceiveHandler method shall be provided

For the functional description of the call a service method API, see chapter [7.6.8.](#page-142-0)

<span id="page-212-4"></span>**[SWS\_CM\_00196] Initiate a method call** d For each service method (i.e., [Ser](#page-255-0)[viceInterface](#page-255-0).[method](#page-255-3) with [ClientServerOperation](#page-224-0).[fireAndForget](#page-224-1) set to false) of a [ServiceInterface](#page-255-0) a specific Method class named by the [ServiceInterface](#page-255-0).[method](#page-255-3).shortName shall be provided inside the specific

Within this Method class, a dedicated method Output type combining the possible output parameters ([ClientServerOperation](#page-224-0).[argument](#page-224-5)s with [ArgumentDat](#page-220-0)[aPrototype](#page-220-0).[direction](#page-220-1) set to [out](#page-221-2) or [inout](#page-221-1)) and optional return values shall be

Additionally the operator() shall be provided inside the specific Method class to

As input parameters, the operator() shall take the respective input parameters ([ClientServerOperation](#page-224-0).[argument](#page-224-5)s with [ArgumentDataPrototype](#page-220-0).[direc-](#page-220-1)

The operator() shall return an ara::core::Future object wrapping the dedi-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

class Method {

...

...

};

); };

214 of 302

struct Output {

TypeOutputParameter1 output1; TypeOutputParameter2 output2;

ara::core::Future<Output> operator()(

TypeInputParameter1 input1, TypeInputParameter2 input2,

c*[\(RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

TypeResult result; // return value (optional)

query for method completion and result including possible error.

result is returned to the caller. c*[\(RS\\_CM\\_00212,](#page-21-0) [RS\\_CM\\_00213\)](#page-21-1)*

<span id="page-213-2"></span>method call is not propagated to the server side execution of the method.

throws the contained error as exception, respectively. c*[\(RS\\_CM\\_00212\)](#page-21-0)*

<span id="page-213-3"></span>event-style mechanism for a wait-on-event. c*[\(RS\\_CM\\_00212\)](#page-21-0)*

The method call according to [\[SWS\\_CM\\_00196\]](#page-212-4) will return immediately. The caller's selection of a synchronous or asynchronous behavior to get the method output is achieved by the use of the returned ara::core::Future object which is used to

<span id="page-213-1"></span>**[SWS\_CM\_00194] Cancel the method call** d The destructor of the returned ara::core::Future object shall be used by the caller to cancel the request after issuing a method call. Deleting the returned ara::core::Future object shall result in the abort of the method call and ensure that any related buffers are released and no

This is a mechanism on client side to tell the Communication Management software that the caller is not interested in the method result anymore. Cancellation of the

**[SWS\_CM\_00195] Retrieving results of the method call** d The method GetResult() of the returned ara::core::Future object shall be used to retrieve the result of the method call as ara::core::Result. The call of the method GetResult() will block if there is not yet a result available and will return after the result has been received returning an object of the respective Output or an error. As an alternative, get() returns the contained object of the result from GetResult(), or

<span id="page-213-0"></span>**[SWS\_CM\_00192] Synchronous behavior of method call** d To achieve synchronous behavior of the method call, the methods of ara::core::Future object with blocking behavior shall be used because they only return when the output of the method call according to [\[SWS\\_CM\\_00196\]](#page-212-4) is available: get(), wait(), wait\_for(), wait\_until(). With the call of one of these methods and the result still pending, the Communication Management software is allowed to perform actions which lead to uncontrolled context switches from the caller point of view, e.g. an asynchronous

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**[SWS\_CM\_00193] Asynchronous behavior of method call with polling** d To achieve asynchronous behavior of the method call with polling on the result availability, the non-blocking method is\_ready() of ara::core::Future object shall be used. If is\_ready() returns true, the next call of get() shall not block, but immediately

When the user just calls is\_ready() of ara::core::Future and on positive response, finally GetResult()/get() of ara::core::Future, retrieving the result works polling-based without any overhead in the middleware and uncontrolled context

**[SWS\_CM\_00197] Asynchronous behavior of method call with notification** d To achieve asynchronous behavior of the method call with event-driven notification on the result availability, the non-blocking method then() of ara::core::Future object shall be used. It allows to register a function, which gets asynchronously called in case

<span id="page-214-3"></span>**[SWS\_CM\_90435] Initiate a Fire and Forget method call** d For each fire and forget service method (i.e., [ServiceInterface](#page-255-0).[method](#page-255-3) with [ClientServerOper](#page-224-0)[ation](#page-224-0).[fireAndForget](#page-224-1) set to true) of a [ServiceInterface](#page-255-0) a specific FireAnd-ForgetMethod class named by the [ServiceInterface](#page-255-0).[method](#page-255-3).shortName shall be provided inside the specific ServiceProxy class of the [ServiceInterface](#page-255-0). Within this FireAndForgetMethod class, the operator() shall be provided to

As input parameters, the operator() shall take the respective input parameters ([ClientServerOperation](#page-224-0).[argument](#page-224-5)s with [ArgumentDataPrototype](#page-220-0).[direc-](#page-220-1)

<span id="page-214-2"></span>**[SWS\_CM\_00112] Method to get the value of a field** d The Communication Management shall provide a Get method as part of the Field class to offer a service to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

return the valid value. c*[\(RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00214\)](#page-22-3)*

<span id="page-214-1"></span>switches due to asynchronous event-style mechanisms.

the future has a valid result. c*[\(RS\\_CM\\_00213,](#page-21-1) [RS\\_CM\\_00215\)](#page-22-0)*

allow the call of a fire and forget method provided by a server.

[tion](#page-220-1) set to [in](#page-221-0)) of the provided fire and forget method.

The operator() shall not have return values.

TypeInputParameter1 input1, TypeInputParameter2 input2,

request the current value of the service provider.

ara::core::Future<FieldType> Get();

class FireAndForgetMethod {

<span id="page-214-0"></span>**8.1.3.15 Get method for fields**

void operator()(

...

c*[\(RS\\_CM\\_00225\)](#page-23-2)*

); };

215 of 302

**Note:**

<span id="page-215-4"></span>**[SWS\_CM\_00132] Existence of getter method** d The existence of the Get method as part of the Field class shall be controlled by [Field](#page-238-1).[hasGetter](#page-238-3). c*[\(RS\\_CM\\_00218\)](#page-23-4)*

<span id="page-215-3"></span>**[SWS\_CM\_00113] Method to set the value of a field** d The Communication Management shall provide a Set method as part of the Field class to offer a service to the

<span id="page-215-5"></span>**[SWS\_CM\_00133] Existence of the set method** d The existence of the set method as part of the Field class shall be controlled by [Field](#page-238-1).[hasSetter](#page-238-4). c*[\(RS\\_CM\\_00218\)](#page-23-4)*

For the functional description of the Instance Specifier Translation API, see chapter

**[SWS\_CM\_00118] Method Instance Specifier Translation** d The Communication Management shall provide ResolveInstanceIDs method to translate an InstanceSpecifier to a Instance Identifiers list. The size of the list could be

For the definition of the types used in the ResolveInstanceIDs signature, see:

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• [\[SWS\\_CM\\_00319\]](#page-152-1) for InstanceIdentifierContainer,

• [\[SWS\\_CM\\_00350\]](#page-152-2) for InstanceSpecifier.

ResolveInstanceIDs(ara::core::InstanceSpecifier modelName);

applications to request the setting of a new value within the service provider.

ara::core::Future<FieldType> Set(const FieldType& value);

c*[\(RS\\_CM\\_00218\)](#page-23-4)*

c*[\(RS\\_CM\\_00217\)](#page-22-1)*

c*[\(RS\\_CM\\_00207\)](#page-19-0)*

216 of 302

<span id="page-215-2"></span>[7.6.10.](#page-143-0)

<span id="page-215-0"></span>**8.1.3.16 Set method for fields**

<span id="page-215-1"></span>**8.1.3.17 Instance Specifier Translation**

0, 1 or greater than 1 depending on the match.

ara::com::InstanceIdentifierContainer

<span id="page-216-2"></span>\* aggr This aggregation allows to protect an event or a field

\* aggr Configuration settings to secure the communication of

0..1 ref Reference to a ServiceInterfaceDeployment that identifies

Interface.

Instance.

[SymbolProps](#page-269-1) \* aggr This aggregation allows for the definition of a namespace of an Allocator. **Tags:** atp.Status=draft

<span id="page-216-4"></span>**Table A.1: AdaptivePlatformServiceInstance**

*Note* This meta-class represents the ability to take influence on the way objects are allocated in memory, for example it can be controlled whether an objects is allocated on the heap or on the stack.

**Table A.2: Allocator**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

ServiceInterface elements. **Tags:** atp.Status=draft

notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role service

the ServiceInterface that is represented by the Service

<span id="page-216-0"></span>**A Mentioned Class Tables**

*Class AdaptivePlatformServiceInstance* (abstract)

an abstract way.

atp.Status=draft

[End2EndEvent](#page-236-1) [ProtectionProps](#page-236-1)

[ServiceInterface](#page-256-4) [ElementSecureCom](#page-256-4)

[Config](#page-256-4)

<span id="page-216-1"></span>[Deployment](#page-256-0)

**Tags:** atp.Status=draft

*Element*, *[Referrable](#page-250-3)*

atp.recommendedPackage=Allocators

*Attribute Type Mul. Kind Note*

serviceInterface [ServiceInterface](#page-256-0)

*Class* **Allocator**

namespace (ordered)

217 of 302

e2eEvent ProtectionProps

<span id="page-216-3"></span>secureCom Config

meta-classes mentioned in the context of this document.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Element*, *[Referrable](#page-250-3)*, *UploadablePackageElement*

*Subclasses [ProvidedApServiceInstance](#page-248-0)*, *[RequiredApServiceInstance](#page-251-0) Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a service instance in

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

value within the enclosing AdaptivePlatformApplication

1 ref This reference represents the error domain of the Ap

*Class* **ApApplicationError**

<span id="page-217-5"></span>errorDomain [ApApplicationError](#page-217-3) [Domain](#page-217-3)

namespace (ordered)

isDynamic LengthFieldSize

218 of 302

*Class* **ApApplicationErrorDomain**

**Tags:** atp.Status=draft

*Class* **ApSomeipTransformationProps**

*Note* SOME/IP serialization properties.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ApplicationErrors

*Element*, *[Referrable](#page-250-3)*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ApplicationErrorDomains

*Element*, *[Referrable](#page-250-3)*, *UploadablePackageElement*

<span id="page-217-2"></span>AUTOSAR adaptive platform **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to formally specify the semantics of an application error on the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-217-6"></span>errorCode Integer 1 attr This attribute has the ability to specify the error code

<span id="page-217-3"></span>**Table A.3: ApApplicationError**

*Note* This meta-class represents the ability to define a global error domain for an ApApplicationError.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-217-4"></span>value PositiveUnlimitedInteger 1 attr This attribute identifies the error category.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::SerializationProperties

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *TransformationProps*

<span id="page-217-1"></span>**Table A.4: ApApplicationErrorDomain**

<span id="page-217-7"></span>alignment PositiveInteger 0..1 attr Specifies the alignment of dynamic data in the serialized

5

— AUTOSAR CONFIDENTIAL —

stream.

<span id="page-217-8"></span>Boolean 0..1 attr This attribute represents the ability to control the setting

used.

type 4 shall be used.

<span id="page-217-0"></span>byteOrder [ByteOrderEnum](#page-223-4) 0..1 attr Specifies the byte order of data in the serialized data

Error.

[SymbolProps](#page-269-1) \* aggr This aggregation defines the namespace of the Ap

ApplicationErrorDomain **Tags:** atp.Status=draft

data stream. The alignment is specified in Bits.

If the attribute is set to True then wire type 5-7 shall be

If the attribute does not exist or is set to False then wire

of the wire type for TLV encoding.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ApplicationError. **Tags:** atp.Status=draft

session handling for Sender/Receiver communication.

dataPrototype in case of a variable size Array (Vector),

It describes the size of the length field (in Bytes) that will be put in front of the Array or Associative\_Map in the

It describes the size of the length field (in Bytes) that will be put in front of the String in the SOME/IP message.

It describes the size of the length field (in Bytes) that will be put in front of the Struct in the SOME/IP message.

It describes the size of the length field (in Bytes) that will be put in front of the Union in the SOME/IP message.

It describes the size of the type selector field (in Bytes) that will be put in front of the Union in the SOME/IP

0..1 attr Defines whether the SOME/IP transformer shall use

dataPrototype in case of a String.

dataPrototype in case of an Struct.

dataPrototype in case of a Union.

dataPrototype in case of a Union.

<span id="page-218-4"></span>0..1 attr Configures the encoding for SOME/IP serialization for the referenced dataPrototype in case of an String.

fixed-size Array or an Associative\_Map.

4

<span id="page-218-1"></span>PositiveInteger 0..1 attr Configures the SOME/IP serialization for the referenced

<span id="page-218-2"></span>PositiveInteger 0..1 attr Configures the SOME/IP serialization for the referenced

<span id="page-218-0"></span>PositiveInteger 0..1 attr Configures the SOME/IP serialization for the referenced

<span id="page-218-6"></span>PositiveInteger 0..1 attr Configures the SOME/IP serialization for the referenced

<span id="page-218-3"></span>PositiveInteger 0..1 attr Configures the SOME/IP serialization for the referenced

message.

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-221-4)*, *CollectableElement*, *[Identifiable](#page-240-0)*, *Multilanguage*

<span id="page-218-5"></span>String 0..1 attr Specifies the profile which the array will follow if it is a

variable size array.

an interpolation routine.

1 aggr This association implements the concept of an array

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for

**Table A.5: ApSomeipTransformationProps**

*Note* An application data type which is an array, each element is of the same application data type.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-219-2)*, *AtpBlueprint*, *Atp*

**Table A.6: ApplicationArrayDataType**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=ApplicationDataTypes

SOME/IP message.

*Class* **ApSomeipTransformationProps**

SOMEIPTransformer SessionHandlingEnum

session Handling

sizeOfArray LengthField

sizeOfString LengthField

sizeOfStruct LengthField

sizeOfUnion LengthField

sizeOfUnion TypeSelector Field

dynamicArray SizeProfile

219 of 302

stringEncoding BaseTypeEncoding String

element ApplicationArray

Element

*Class* **ApplicationArrayDataType**

corresponding error symbol. Note that for error codes certain ranges are predefined (see RTE specification).

*Class ApplicationDataType* (abstract)

Types only.

*Class* **ApplicationPrimitiveDataType**

*[Referrable](#page-250-3)*

*Class* **ApplicationRecordDataType**

220 of 302

*Class* **ApplicationError**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

<span id="page-219-2"></span>whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, [ApplicationPrimitiveDataType](#page-219-3)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=ApplicationDataTypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

*Note* A primitive data type defines a set of allowed values.

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note* – – – – –

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-221-4)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*

<span id="page-219-0"></span>**Table A.7: ApplicationDataType**

*Note* This is a user-defined error that is associated with an element of an AUTOSAR interface. It is specific for the particular functionality or service provided by the AUTOSAR software component.

<span id="page-219-1"></span>errorCode Integer 1 attr The RTE generator is forced to assign this value to the

<span id="page-219-3"></span>**Table A.8: ApplicationError**

*Base ARElement*, *ARObject*, *[ApplicationDataType](#page-219-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

<span id="page-219-4"></span>**Table A.9: ApplicationPrimitiveDataType**

*Note* An application data type which can be decomposed into prototypes of other application data types.

*Base ARElement*, *ARObject*, *ApplicationCompositeDataType*, *[ApplicationDataType](#page-219-2)*, *AtpBlueprint*, *Atp*

5

— AUTOSAR CONFIDENTIAL —

*[AutosarDataType](#page-221-4)*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*,

*Blueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-221-4)*, *CollectableElement*, *[Identifiable](#page-240-0)*, *Multilanguage*

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a ApplicationrecordData

enclosing ApplicationRecordElement as optional. This means the that, at runtime, the ApplicationRecord Element may or may not have a valid value and shall

The underlying runtime software provides means to set the ApplicationRecordElement as not valid at the sending end of a communication and determine its validity at the

**Tags:** vh.latestBindingTime=preCompileTime

4

<span id="page-220-2"></span>**Table A.10: ApplicationRecordDataType**

*Base ARObject*, *ApplicationCompositeElementDataPrototype*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-229-0)*,

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

<span id="page-220-0"></span>**Table A.11: ApplicationRecordElement**

*Note* An argument of an operation, much like a data element, but also carries direction information and is

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-221-5)*, *[DataPrototype](#page-229-0)*, *[Identifiable](#page-240-0)*, *Multilanguage*

**Table A.12: ArgumentDataPrototype**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes *Note* Describes the properties of one particular element of an application record data type.

*[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

owned by a particular ClientServerOperation.

*Attribute Type Mul. Kind Note*

1..\* aggr Specifies an element of a record.

**Stereotypes:** atpVariation

therefore be ignored.

**Tags:** atp.Status=draft

1 attr This attribute specifies the direction of the argument

primitive arguments and structures.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

receiving end.

prototype.

Type.

*Class* **ApplicationRecordDataType**

[Element](#page-220-2)

*Class* **ApplicationRecordElement**

*Class* **ArgumentDataPrototype**

<span id="page-220-1"></span>direction [ArgumentDirection](#page-221-6) [Enum](#page-221-6)

serverArgument ImplPolicy

221 of 302

*Referrable*, *[Referrable](#page-250-3)*

ServerArgumentImpl PolicyEnum

*Attribute Type Mul. Kind Note*

[ApplicationRecord](#page-220-2)

element (ordered)

*Enumeration* **ArgumentDirectionEnum**

<span id="page-221-0"></span>in The argument value is passed to the callee.

*Class AutosarDataPrototype* (abstract)

[Prototype](#page-272-3)

*Class AutosarDataType* (abstract)

*Class BaseType* (abstract)

*Package* M2::MSR::AsamHdo::BaseTypes

*Element*, *[Referrable](#page-250-3)*

<span id="page-221-3"></span>swDataDef Props

222 of 302

**Tags:** atp.EnumerationValue=0

<span id="page-221-2"></span>**Tags:** atp.EnumerationValue=1 out The argument value is passed from the callee to the caller. **Tags:** atp.EnumerationValue=2

*Note* Base class for prototypical roles of an AutosarDataType.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software.

*Referrable*, *PackageableElement*, *[Referrable](#page-250-3)*

*Subclasses AbstractImplementationDataType*, *[ApplicationDataType](#page-219-2) Attribute Type Mul. Kind Note*

*Note* Use cases:

*Literal Description*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

used to specify the semantics, especially of pointer arguments.

<span id="page-221-1"></span>inout The argument value is passed to the callee but also passed back from the callee to the caller.

<span id="page-221-5"></span>**Table A.13: ArgumentDirectionEnum**

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[DataPrototype](#page-229-0)*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Subclasses* [ArgumentDataPrototype,](#page-220-0) [Field,](#page-238-1) ParameterDataPrototype, PersistencyDataElement, [VariableData](#page-272-3)

<span id="page-221-4"></span>**Table A.14: AutosarDataPrototype**

[SwDataDefProps](#page-265-3) 0..1 aggr The properties of this AutosarDataType.

**Table A.15: AutosarDataType**

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

type [AutosarDataType](#page-221-4) 1 tref This represents the corresponding data type.

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-240-0)*, *Multilanguage*

*Note* This abstract meta-class represents the ability to specify a platform dependant base type. *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-221-6"></span>• Arguments in ClientServerOperation can have different directions that need to be formally indicated because they have an impact on how the function signature looks like eventually. • Arguments in BswModuleEntry already determine a function signature, but the direction is

**Stereotypes:** isOfType

4

BaseTypeDefinition 1 aggr This is the actual definition of the base type.

**Table A.16: BaseType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

byteOrder [ByteOrderEnum](#page-223-4) 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

**Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

a header file. For example

BaseType with

Results in

Size.

5

— AUTOSAR CONFIDENTIAL —

container in bits.

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

shortName: "MyUnsignedInt"

nativeDeclaration: "unsigned short"

typedef unsigned short MyUnsignedInt;

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

5

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Class BaseType* (abstract) *Subclasses* SwBaseType

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition*

<span id="page-222-2"></span>String

BaseTypeEncoding

<span id="page-222-0"></span>baseType Definition

<span id="page-222-1"></span>baseType Encoding

native Declaration

223 of 302

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

4 This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

client. The client may decide to claim that existing resources of a ServiceInterface are expressly not used by this specific client. The conceptual background of this

claim may be driven by security, safety, etc.

ComSpec refers to the getter of a Field.

ComSpec refers to the setter of a Field.

\* aggr This references the TransformationComSpecProps which

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

define port-specific configuration for data transformation.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

<span id="page-223-4"></span>**Table A.17: BaseTypeDirectDefinition**

*Note* When more than one byte is stored in the memory the order of those bytes may differ depending on

ByteOrder is very important in case of communication between different PUs or ECUs.

Most significant byte shall come at the lowest address (also known as BigEndian or as

Most significant byte shall come highest address (also known as LittleEndian or as Intel-Format)

architecture is called little endian and otherwise it is called big endian.

opaque For opaque data endianness conversion has to be configured to Opaque. See AUTOSAR COM

<span id="page-223-2"></span>**Table A.18: ByteOrderEnum**

*Note* Client-specific communication attributes (RPortPrototype typed by ServiceInterface) that are relevant for

clientCapability ClientCapabilityEnum 0..1 attr This attribute represents the expressed capability of the

getter [Field](#page-238-1) 0..1 ref The existence of this reference indicates that the Client

operation [ClientServerOperation](#page-224-0) 0..1 ref This represents the corresponding ClientServerOperation. setter [Field](#page-238-1) 0..1 ref The existence of this reference indicates that the Client

**Table A.19: ClientComSpec**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

MCM systems.

the architecture of the processing unit. If the least significant byte is stored at the lowest address, this

**Tags:** xml.sequenceOffset=120

*Class* **BaseTypeDirectDefinition**

*Enumeration* **ByteOrderEnum**

*Literal Description*

*Class* **ClientComSpec**

*Base ARObject*, *RPortComSpec*

Motorola-Format)

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

Specification for more details. **Tags:** atp.EnumerationValue=2

<span id="page-223-3"></span>methods and field getters and setters.

*Attribute Type Mul. Kind Note*

TransformationCom SpecProps

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

<span id="page-223-0"></span>mostSignificantByte

mostSignificantByte

transformation ComSpecProps

224 of 302

First

<span id="page-223-1"></span>Last

**Tags:** vh.latestBindingTime=blueprintDerivationTime

Errors as a possible error raised by the enclosing Client

group of ApApplicationErrors as one model element instead of having to refer to all the represented Ap

*Class* **ClientServerOperation**

<span id="page-224-5"></span>argument (ordered)

possibleApError

*Class* **CompuConst**

*Base ARObject*

*Class* **CompuConstTextContent**

*Base ARObject*, *CompuConstContent*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Note* This meta-class represents the textual content of a scale.

*Attribute Type Mul. Kind Note*

compuConst ContentType

225 of 302

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

Set

<span id="page-224-0"></span>*[Referrable](#page-250-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mul. Kind Note*

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*,

<span id="page-224-1"></span>[ArgumentDataPrototype](#page-220-0) \* aggr An argument of this ClientServerOperation

fireAndForget Boolean 0..1 attr This attribute defines whether this method is a fire&forget

possibleApError [ApApplicationError](#page-217-2) \* ref This reference identifies AdaptivePlatformApplication

<span id="page-224-4"></span>**Table A.20: ClientServerOperation**

**Table A.21: CompuConst**

<span id="page-224-3"></span>vt VerbatimString 1 attr This represents a textual constant in the computation

**Table A.22: CompuConstTextContent**

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class represents the fact that the value of a computation method scale is constant.

**Stereotypes:** atpVariation

method (true) or not (false). **Tags:** atp.Status=draft

ApplicationErrors separately. **Tags:** atp.Status=draft

**Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=10 xml.typeElement=false xml.typeWrapperElement=false

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ServerOperation. **Tags:** atp.Status=draft

<span id="page-224-2"></span>ApApplicationErrorSet \* ref This reference represents the ability to refer to an entire

CompuConstContent 1 aggr This is the actual content of the constant compu method scale.

method.

*Class* **CompuMethod**

*Class* **CompuRationalCoeffs**

*Base ARObject*

*Class* **CompuScale**

*Base ARObject*

desc MultiLanguageOverview Paragraph

compu Denominator

compu Numerator

226 of 302

*Package* M2::MSR::AsamHdo::ComputationMethod

CompuNominator Denominator

CompuNominator Denominator

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

nominator and denominator.

*Attribute Type Mul. Kind Note*

<span id="page-225-1"></span>compuInternal ToPhys

compuPhysTo Internal

*Package* M2::MSR::AsamHdo::ComputationMethod

<span id="page-225-0"></span>mathematical representation.

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to express the relationship between a physical value and the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-240-0)*, *Multilanguage*

displayFormat DisplayFormatString 0..1 attr This property specifies, how the physical value shall be

unit Unit 0..1 ref This is the physical unit of the Physical values for which

<span id="page-225-3"></span>**Table A.23: CompuMethod**

*Note* This meta-class represents the ability to express a rational function by specifying the coefficients of

<span id="page-225-2"></span>**Table A.24: CompuRationalCoeffs**

*Note* This meta-class represents the ability to specify one segment of a segmented computation method.

5

— AUTOSAR CONFIDENTIAL —

formula how the internal value corresponds to its physical pendant.

**Tags:** atp.recommendedPackage=CompuMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-250-3)*

Note that this is still independent of the technical implementation in data types. It only specifies the

Compu 0..1 aggr This specifies the computation from internal values to physical values.

Compu 0..1 aggr This represents the computation from physical values to

the internal values.

calibration tools.

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=20

the CompuMethod applies. **Tags:** xml.sequenceOffset=30

1 aggr This is the denominator of the expression. **Tags:** xml.sequenceOffset=30

1 aggr This is the numerator of the rational expression. **Tags:** xml.sequenceOffset=20

0..1 aggr <desc> represents a general but brief description of the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** xml.sequenceOffset=30

object in question.

displayed e.g. in documents or measurement and

the case that the scale is not reversible per se.

**Tags:** vh.latestBindingTime=preCompileTime

be summed up. The sum is finally transmitted. The processing has to be done in order of the

COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for this type of COMPU-METHOD,

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to

scale. The name can for example be used to derive a

a C identifier for the CompuScale. The name will be used as is for the code generation, therefore it needs to be

**Tags:** xml.sequenceOffset=60

**Tags:** xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=70 xml.typeElement=false xml.typeWrapperElement=false

**Stereotypes:** atpVariation

that COMPU-SCALES overlap.

COMPU-SCALE elements. **Tags:** xml.sequenceOffset=35

programming language identifier. **Tags:** xml.sequenceOffset=20

unique within the generation context. **Tags:** xml.sequenceOffset=25

**Tags:** vh.latestBindingTime=preCompileTime

that it contains a Variationpoint in order to support

**Tags:** vh.latestBindingTime=blueprintDerivationTime 5

**Stereotypes:** atpVariation

xml.sequenceOffset=50

[CompuScale](#page-225-2) \* aggr This represents one scale within the compu method. Note

blueprints of enumerations. **Stereotypes:** atpVariation

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

xml.sequenceOffset=40

4

mask PositiveInteger 0..1 attr In difference to all the other computational methods every

<span id="page-226-5"></span>shortLabel Identifier 0..1 attr This element specifies a short name for the particular

<span id="page-226-4"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code generators to get

<span id="page-226-0"></span>**Table A.25: CompuScale**

5

— AUTOSAR CONFIDENTIAL —

<span id="page-226-3"></span>upperLimit [Limit](#page-245-2) 0..1 attr This specifies the upper limit of a of the scale.

*Note* This meta-class represents the ability to stepwise express a computation method.

<span id="page-226-2"></span>lowerLimit [Limit](#page-245-2) 0..1 attr This specifies the lower limit of the scale.

[CompuConst](#page-224-4) 0..1 aggr This is the inverse value of the constraint. This supports

CompuScaleContents 0..1 aggr This represents the computation details of the scale.

*Class* **CompuScale**

*Class* **CompuScales**

<span id="page-226-1"></span>compu Scale (ordered)

227 of 302

*Base ARObject*, *CompuContent*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

compuInverse Value

compuScale Contents

4

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

0..1 ref This reference shall be defined to define a type reference

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** vh.latestBindingTime=preCompileTime

4

<span id="page-227-0"></span>**Table A.26: CompuScales**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-221-4)*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

<span id="page-227-4"></span>arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

**Table A.27: CppImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

5

— AUTOSAR CONFIDENTIAL —

A CppImplementationDataTypeElement Ãs used to represent an element of a struct, defining its type.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

semantics.

<span id="page-227-3"></span>[SymbolProps](#page-269-1) \* aggr This aggregation allows for the definition an own

Type.

[CppTemplateArgument](#page-228-1) \* aggr This aggreation allows for the specification of properties

**Stereotypes:** atpVariation

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

of template arguments **Tags:** atp.Status=draft

language binding.

<span id="page-227-1"></span>(a.k.a. typedef). **Tags:** atp.Status=draft

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*

*Subclasses* [CustomCppImplementationDataType,](#page-229-2) [StdCppImplementationDataType](#page-265-2)

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=40 xml.typeElement=false xml.typeWrapperElement=false

*Class* **CompuScales**

namespace (ordered)

subElement (ordered)

<span id="page-227-2"></span>templateArgument (ordered)

228 of 302

*Class CppImplementationDataType* (abstract)

C++ language binding **Tags:** atp.Status=draft

<span id="page-227-5"></span>[CppImplementation](#page-227-1) [DataTypeElement](#page-227-1)

*Class* **CppImplementationDataTypeElement**

where it is aggregated.

**Tags:** atp.Status=draft

<span id="page-227-6"></span>typeReference [CppImplementation](#page-227-0) [DataType](#page-227-0)

*Attribute Type Mul. Kind Note*

enclosing CppImplementationDataTypeElement as optional. This means the that, at runtime, the Cpp ImplementationDataTypeElement may or may not have a

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

ImplementationDataTypeElement and determines whether in C++ the CppImplementationDataTypeElement is defined inside or outside of the enclosing Cpp

CppImplementationDataTypeElement in C++ is an embedded type element inside of the enclosing struct (true) or whether the type declaration is defined outside of

clarification regarding the semantics of the enclosing Cpp

valid value and shall therefore be ignored.

validity at the receiving end.

0..1 aggr This aggregation defines the type of the Cpp

<span id="page-228-5"></span>ImplementationDataType. **Tags:** atp.Status=draft

4

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

**Table A.28: CppImplementationDataTypeElement**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType *Note* This element qualifies the typeReference of the CppImplementationDataTypeElement to the Cpp

<span id="page-228-4"></span>inplace Boolean 0..1 attr This attribute defines whether the member type of the

**Table A.29: CppImplementationDataTypeElementQualifier**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

category CategoryString 0..1 attr This attribute shall be used to contribute further

<span id="page-228-2"></span>allocator [Allocator](#page-216-4) 0..1 ref This reference identifies the applicable allocator.

5

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class has the ability to define properties for template arguments.

the struct.

<span id="page-228-1"></span>1 ref This reference defines a type reference. **Tags:** atp.Status=draft

TemplateArgument.

**Tags:** atp.Status=draft

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-228-0"></span>isOptional Boolean 0..1 attr This attribute represents the ability to declare the

*CppImplementationDataTypeContextTarget*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

*Class* **CppImplementationDataTypeElement**

typeReference [CppImplementation](#page-228-5)

*Base ARObject*

typeReference [CppImplementation](#page-227-0) [DataType](#page-227-0)

*Class* **CppTemplateArgument**

*Base ARObject*

229 of 302

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

<span id="page-228-3"></span>[DataTypeElement](#page-228-5) [Qualifier](#page-228-5)

*Class* **CppImplementationDataTypeElementQualifier**

ImplementationDataType. **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

referenced templateType is used in the code generation and the type declaration is defined outside of the enclosing CppImplementationDataType (true) or whether the type definition is embedded inside of the enclosing CppImplementationDataType and the shortName is

Type shall be considered a variadic template.

template argument required for the language binding.

0..1 ref This reference identifies the data type of the specific

<span id="page-229-2"></span>**Tags:** atp.Status=draft

4

**Table A.30: CppTemplateArgument**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-229-3"></span>headerFile String 1 attr Configuration of the Header File with the custom class

<span id="page-229-0"></span>**Table A.31: CustomCppImplementationDataType**

**Table A.32: DataPrototype**

— AUTOSAR CONFIDENTIAL —

*TypeContextTarget*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*

Name of this CustomCppImplementationDataType defines the Class-Name of the custom

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

atp.recommendedPackage=CppImplementationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Subclasses ApplicationCompositeElementDataPrototype*, *[AutosarDataPrototype](#page-221-5)*

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

ignored (false).

<span id="page-229-1"></span>Boolean 0..1 attr This attribute indicates that the CppImplementationData

language binding to a custom implementation that is declared in the configured header file. The Short

*AtpType*, *[AutosarDataType](#page-221-4)*, *CollectableElement*, *[CppImplementationDataType](#page-227-0)*, *CppImplementationData*

declaration.

[SwDataDefProps](#page-265-3) 0..1 aggr This property allows to specify data definition properties

which apply on data prototype level.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-229-4"></span>inplace Boolean 0..1 attr This attribute specifies whether the shortName of the

*Class* **CppTemplateArgument**

templateType [CppImplementation](#page-227-0) [DataType](#page-227-0)

*Class* **CustomCppImplementationDataType**

implementation. **Tags:** atp.Status=draft

*Class DataPrototype* (abstract)

swDataDef Props

230 of 302

*Attribute Type Mul. Kind Note*

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

isVariadic Template

1 ref This is the corresponding AbstractImplementationData

DataType and its AbstractImplementationDataType.

DeclarationGroup and its AbstractImplementationData

*Class* **DataTypeMap**

*Base ARObject*

applicationData

implementation DataType

modeRequest TypeMap

<span id="page-230-3"></span>transport Protocol

231 of 302

Type

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

*Referrable*, *PackageableElement*, *[Referrable](#page-250-3)*

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Attribute Type Mul. Kind Note*

**Tags:** atp.recommendedPackage=DataTypeMappingSets

<span id="page-230-0"></span>ImplementationDataType.

AbstractImplementation

DataType

*Class* **DataTypeMappingSet**

*Class* **DdsEventDeployment**

[Enum](#page-271-6)

*Note* DDS configuration settings for an Event.

*Attribute Type Mul. Kind Note*

[TransportLayerProtocol](#page-271-6)

atp.Status=draft

*Attribute Type Mul. Kind Note*

*Note* This class represents the relationship between ApplicationDataType and its implementing Abstract

[ApplicationDataType](#page-219-2) 1 ref This is the corresponding ApplicationDataType

<span id="page-230-4"></span>**Table A.33: DataTypeMap**

*Note* This class represents a list of mappings between ApplicationDataTypes and ImplementationDataTypes.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-240-0)*, *Multilanguage*

dataTypeMap [DataTypeMap](#page-230-0) \* aggr This is one particular association between an Application

<span id="page-230-1"></span>**Table A.34: DataTypeMappingSet**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

<span id="page-230-2"></span>topicName DDSIdentifier 1 attr Name of the DDS Topic associated with the Event.

**Table A.35: DdsEventDeployment**

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *[ServiceEventDeployment](#page-254-1)*

Type.

In addition, it can contain mappings between ImplementationDataTypes and ModeDeclarationGroups.

ModeRequestTypeMap \* aggr This is one particular association between an Mode

Type.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

1..\* attr This attribute defines over which Transport Layer

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Protocol(s) this event is intended to be sent.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment

<span id="page-231-2"></span>**Table A.36: DdsEventQosProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

<span id="page-231-4"></span>get [DdsMethodDeployment](#page-231-6) 0..1 aggr This aggregation represents the setting of the get method.

<span id="page-231-1"></span>**Table A.37: DdsFieldDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* Configuration properties of the Field interaction when using DDS as the underlying network binding.

<span id="page-231-6"></span>**Table A.38: DdsFieldQosProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

5

— AUTOSAR CONFIDENTIAL —

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *[ServiceMethodDeployment](#page-257-0)*

<span id="page-231-3"></span>notifier [DdsEventDeployment](#page-230-1) 0..1 aggr This aggregation represents the settings of the notifier.

<span id="page-231-5"></span>set [DdsMethodDeployment](#page-231-6) 0..1 aggr This aggregation represents the settings of the set

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *[ServiceFieldDeployment](#page-254-0)*

1 ref Reference to an event that is provided. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

method.

1 ref Reference to the field.

*Note* Configuration properties of the Event using DDS as the underlying network binding.

<span id="page-231-0"></span>**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Class* **DdsEventQosProps**

*Base ARObject*, *[DdsQosProps](#page-233-3)*

*Class* **DdsFieldDeployment**

*Class* **DdsFieldQosProps**

*Base ARObject*, *[DdsQosProps](#page-233-3)*

*Class* **DdsMethodDeployment**

[Deployment](#page-254-0)

field [ServiceField](#page-254-0)

232 of 302

**Tags:** atp.Status=draft

*Note* DDS configuration settings for a Method. **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

event [ServiceEvent](#page-254-1)

atp.Status=draft

[Deployment](#page-254-1)

*Note* DDS configuration settings for a Field. **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

to the method when using DDS as the underlying network

0..1 ref Configuration of the DDS-RPC service providing access

Protocol(s) this method is intended to be sent.

4

<span id="page-232-1"></span>**Table A.39: DdsMethodDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* Configuration properties of the Method that handles method request/replies when using DDS as the

<span id="page-232-0"></span>**Table A.40: DdsMethodQosProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-216-2)*, *CollectableElement*, *[DdsQosProps](#page-233-3)*, *[Dds](#page-234-6)*

eventQosProps [DdsEventQosProps](#page-231-0) \* aggr List of configuration properties for the Events that are

5

— AUTOSAR CONFIDENTIAL —

binding.

1 ref Reference to the method.

*[ServiceInstanceProps](#page-234-6)*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[ProvidedApService](#page-248-0)*

[DdsFieldQosProps](#page-231-1) \* aggr List of configuration properties for the DDS-RPC service

[DdsFieldQosProps](#page-231-1) \* aggr List of configuration properties for Field notifiers that are

provided by the Service Instance.

provided by the Service Instance.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

that provides access to the field getters/setters of the

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

service instance. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

1..\* attr This attribute defines over which Transport Layer

*Class* **DdsMethodDeployment**

[Enum](#page-271-6)

*Class* **DdsMethodQosProps**

*Base ARObject*, *[DdsQosProps](#page-233-3)*

method [ServiceMethod](#page-257-0)

fieldGetSetQos Props

fieldNotifierQos Props

233 of 302

<span id="page-232-2"></span>[Deployment](#page-234-3)

[TransportLayerProtocol](#page-271-6)

underlying network binding.

*Attribute Type Mul. Kind Note*

atp.Status=draft

[Deployment](#page-257-0)

*Class* **DdsProvidedServiceInstance**

atp.Status=draft

**Tags:** atp.ManifestKind=ServiceInstanceManifest

instance in a concrete implementation on top of DDS. **Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=ServiceInstances

*Attribute Type Mul. Kind Note*

*[Instance](#page-248-0)*, *[Referrable](#page-250-3)*, *UploadablePackageElement*

ddsRpcService [DdsRpcService](#page-234-3)

<span id="page-232-3"></span>transport Protocol

*Attribute Type Mul. Kind Note*

that provides the methods of the Service Instance.

DomainParticipants associated with an instance of the

entities associated with the event, method, field, or the

4

<span id="page-233-3"></span>**Table A.41: DdsProvidedServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* QoS configuration properties for the DDS entities associated with an event, method, or field provided by or requested from a Service Instance using DDS as the underlying network binding.

<span id="page-233-0"></span>qosProfile String 0..1 attr Identifies a group of QoS Policies that apply to the DDS

<span id="page-233-2"></span>**Table A.42: DdsQosProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a required service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-216-2)*, *CollectableElement*, *[DdsQosProps](#page-233-3)*, *[Dds](#page-234-6)*

eventQosProps [DdsEventQosProps](#page-231-0) \* aggr List of configuration properties for the Events that are

*[ServiceInstanceProps](#page-234-6)*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*,

required by the Service Instance.

required by the Service Instance.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

that requires access to the field getters/setters of the

that requires access to the methods of the service

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

service instance. **Tags:** atp.Status=draft

[DdsFieldQosProps](#page-231-1) \* aggr List of configuration properties for the DDS-RPC service

[DdsFieldQosProps](#page-231-1) \* aggr List of configuration properties for Field notifiers that are

[DdsMethodQosProps](#page-232-1) \* aggr List of configuration properties for the DDS-RPC service

instance.

5

— AUTOSAR CONFIDENTIAL —

instance in a concrete implementation on top of DDS. **Tags:** atp.ManifestKind=ServiceInstanceManifest

*[RequiredApServiceInstance](#page-251-0)*, *UploadablePackageElement*

atp.recommendedPackage=ServiceInstances

*Attribute Type Mul. Kind Note*

*Subclasses* [DdsEventQosProps,](#page-231-0) [DdsFieldQosProps,](#page-231-1) [DdsMethodQosProps,](#page-232-1) *[DdsServiceInstanceProps](#page-234-6)*

[DdsMethodQosProps](#page-232-1) \* aggr List of configuration properties for the DDS-RPC service

PositiveInteger 1 attr Identification number that is used by DDS to identify

service.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

service instance. **Tags:** atp.Status=draft

*Class* **DdsProvidedServiceInstance**

*Class DdsQosProps* (abstract)

*Base ARObject*

fieldGetSetQos Props

fieldNotifierQos Props

methodQos Props

234 of 302

**Tags:** atp.Status=draft

*Class* **DdsRequiredServiceInstance**

atp.Status=draft

*Attribute Type Mul. Kind Note*

methodQos Props

serviceInstance

<span id="page-233-1"></span>Id

4

<span id="page-234-3"></span>**Table A.43: DdsRequiredServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* Configuration settings for a DDS-RPC service capable of providing access to the methods and field

replyTopicName DDSIdentifier 0..1 attr Name of the DDS Reply Topic associated with the

<span id="page-234-6"></span>**Table A.44: DdsRpcServiceDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* Common configuration properties for the DDS entities provided by or requested from a Service Instance

<span id="page-234-0"></span>domainId Integer 1 attr This attribute identifies the DDS Domain the Service

transportPlugin String 1..\* attr Enable a transport plug-in (e.g., sharedMemory) in the

**Table A.45: DdsServiceInstanceProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

5

— AUTOSAR CONFIDENTIAL —

<span id="page-234-2"></span>AnyServiceInstanceId 1 attr This attribute represents the ability to describe the

Method.

DDSIdentifier 0..1 attr Name of the DDS Request Topic associated with the Method.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Instance shall join. **Tags:** atp.Status=draft

<span id="page-234-1"></span>**Tags:** atp.Status=draft

underlying DDS binding implementation.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

required service instance ID. **Tags:** atp.Status=draft

*Class* **DdsRequiredServiceInstance**

*Class* **DdsRpcServiceDeployment**

getters/setters of a service interface.

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

using DDS as the underlying network binding.

*Subclasses* [DdsProvidedServiceInstance,](#page-232-0) [DdsRequiredServiceInstance](#page-233-2) *Attribute Type Mul. Kind Note*

<span id="page-234-5"></span>**Tags:** atp.Status=draft

*Class DdsServiceInstanceProps* (abstract)

**Tags:** atp.Status=draft

*Class* **DdsServiceInterfaceDeployment**

atp.Status=draft

*Note* DDS configuration settings for a ServiceInterface.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=ServiceInterfaceDeployments

*Base ARObject*, *[DdsQosProps](#page-233-3)*

requiredService InstanceId

<span id="page-234-4"></span>requestTopic Name

235 of 302

services associated with a Service Interface to handle methods and field getters and setters when using DDS as

DDS. This Identifier is encoded in the USER\_DATA QoS of the DomainParticipant associated with the Service Instance and its value is propagated by DDS Discovery

include the implicit two-byte Data ID in the one-byte CRC.

E2E\_P\_ERROR was determined, within the last Window

E2E\_P\_ERROR was determined, within the last Window

E2E\_P\_ERROR was determined, within the last Window

E2E\_P\_OK was determined, within the last WindowSize

E2E\_P\_OK was determined, within the last WindowSize

E2E\_P\_OK was determined, within the last WindowSize

of two consecutively received valid messages. For example, if the receiver gets data with counter 1 and Max DeltaCounter is 3, then at the next reception the receiver

can accept Counters with values 2, 3 or 4.

Size checks, for the state E2E\_SM\_INIT.

Size checks, for the state E2E\_SM\_INVALID.

Size checks, for the state E2E\_SM\_VALID.

checks, for the state E2E\_SM\_INIT.

checks, for the state E2E\_SM\_INVALID.

checks, for the state E2E\_SM\_VALID.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

\* aggr This aggregation represents the settings of DDS-RPC

the underlying network binding.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

String 1 attr Unique Identifier that identifies the ServiceInterface in

messages.

PositiveInteger 0..1 attr Maximum allowed difference between two counter values

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus equal to

4

<span id="page-235-0"></span>**Table A.46: DdsServiceInterfaceDeployment**

dataIdMode DataIdModeEnum 0..1 attr This attribute describes the inclusion mode that is used to

minOkStateInit PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus equal to

windowSize PositiveInteger 0..1 attr Size of the monitoring window for the E2E state machine. **Table A.47: E2EProfileConfiguration**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::E2E

profileName NameToken 1 attr Definition of the E2E profile.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Note* This element holds E2E profile specific configuration settings.

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-250-3)*, *[ServiceInterfaceDeployment](#page-256-0)*, *UploadablePackageElement*

*Class* **DdsServiceInterfaceDeployment**

[Deployment](#page-234-3)

*Class* **E2EProfileConfiguration**

atp.Status=draft

ddsRpcService [DdsRpcService](#page-234-3)

serviceInterface

maxDelta Counter

maxErrorState

maxErrorState Invalid

maxErrorState Valid

minOkState Invalid

minOkState Valid

236 of 302

Init

<span id="page-235-1"></span>Id

*Attribute Type Mul. Kind Note*

<span id="page-236-1"></span>referenced event or field notifier that is included in the

Note: ID is used for protection against masquerading.

maximum number of values (this information is specific

attribute are controlled by a semantic constraint that

applications are assumed to process E2E-protected messages. The middleware does not use this attribute at

valid to protect the referenced event or field notifier.

removed from the payload independent from the setting of

of two consecutively received valid messages. For example, if the receiver gets data with counter 1 and Max DeltaCounter is 3, then at the next reception the receiver

can accept Counters with values 2, 3 or 4.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 ref Reference to an event that is protected by the E2E profile.

0..1 ref Reference to a field notifier that is protected by an E2E

*Class* **End2EndEventProtectionProps**

atp.Status=draft

dataUpdate Period

e2eProfile Configuration

disableEndTo EndCheck

maxDelta Counter

237 of 302

event [ServiceEvent](#page-254-1)

notifier [ServiceField](#page-254-0)

[Deployment](#page-254-1)

[Deployment](#page-254-0)

*Class* **EndToEndTransformationComSpecProps**

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base ARObject*, *Describable*, *TransformationComSpecProps Attribute Type Mul. Kind Note*

*Note* The class EndToEndTransformationIComSpecProps specifies port specific configuration properties for EndToEnd transformer attributes.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::E2E *Note* This element allows to protect an event or a field notifier with an E2E profile. **Tags:** atp.ManifestKind=ServiceInstanceManifest

dataId (ordered) PositiveInteger \* attr This represents a unique numerical identifier for the

dataLength PositiveInteger 0..1 attr Length of payload including E2E header in bits.

TimeValue 0..1 attr This attribute describes the period in which the

maxDataLength PositiveInteger 0..1 attr Maximum length of payload including E2E header in bits. minDataLength PositiveInteger 0..1 attr Minimum length of payload including E2E header in bits.

**Table A.48: End2EndEventProtectionProps**

5

— AUTOSAR CONFIDENTIAL —

all.

[E2EProfileConfiguration](#page-235-0) 0..1 ref Reference to E2E profile configuration settings that are

profile.

Boolean 1 attr Disables/Enables the E2E check. The E2Eheader is

this attribute.

PositiveInteger 0..1 attr Maximum allowed difference between two counter values

CRC calculation.

The details concerning the

EndToEndProtection.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-236-0"></span>**Tags:** atp.Status=draft

depends on the category of the

for each E2E profile) applicable for this

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

E2E\_P\_ERROR was determined, within the last Window

E2E\_P\_ERROR was determined, within the last Window

E2E\_P\_ERROR was determined, within the last Window

E2E\_P\_OK was determined, within the last WindowSize

E2E\_P\_OK was determined, within the last WindowSize

E2E\_P\_OK was determined, within the last WindowSize

"Packet Too Big" messages and stores a MTU value for

stored for each destination after n seconds.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Ethernet Transceiver for partial network wakeup.

Size checks, for the state E2E\_SM\_INIT.

Size checks, for the state E2E\_SM\_INVALID.

Size checks, for the state E2E\_SM\_VALID.

checks, for the state E2E\_SM\_INIT.

checks, for the state E2E\_SM\_INVALID.

checks, for the state E2E\_SM\_VALID.

The meaning is the number of correct cycles (E2E\_P\_OK) that are required in E2E\_SM\_INITCOM

<span id="page-237-0"></span>before the transition to E2E\_SM\_VALID. The minimum allowed value is 1.

4

minOkStateInit PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus equal to

windowSize PositiveInteger 0..1 attr Size of the monitoring window for the E2E state machine.

**Table A.49: EndToEndTransformationComSpecProps**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Base ARObject*, *CommunicationConnector*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

[NetworkEndpoint](#page-246-0) \* ref NetworkEndpoints

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus equal to

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming ICMP

PositiveUnlimitedInteger 0..1 attr Bit mask for Ethernet Payload used to configure the

pathMtuTimeout TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU value

5

— AUTOSAR CONFIDENTIAL —

each destination address.

The minimum value is 0.

The minimum value is 0.

The minimum value is 0.

The minimum value is 1.

The minimum value is 1.

The minimum value is 1.

*Class* **EndToEndTransformationComSpecProps**

*Class* **EthernetCommunicationConnector**

*Note* Ethernet specific attributes to the CommunicationConnector. **Tags:** atp.ManifestKind=MachineManifest

*Attribute Type Mul. Kind Note*

maxErrorState

maxErrorState Invalid

maxErrorState Valid

minOkState Invalid

minOkState Valid

maximum Transmission Unit

network Endpoint

pathMtu Enabled

pncFilterData Mask

238 of 302

Init

4

<span id="page-238-1"></span>**Table A.50: EthernetCommunicationConnector**

*Note* This meta-class represents the ability to define a piece of data that can be accessed with read and/or

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-221-5)*, *[DataPrototype](#page-229-0)*, *[Identifiable](#page-240-0)*, *Multilanguage*

<span id="page-238-3"></span>hasGetter Boolean 1 attr This attribute controls whether read access is foreseen to

<span id="page-238-2"></span>hasNotifier Boolean 1 attr This attribute controls whether a notification semantics is

<span id="page-238-4"></span>hasSetter Boolean 1 attr This attribute controls whether write access is foreseen to

**Table A.51: Field**

*Note* IPSec is a protocol that is designed to provide "end-to-end" cryptographically-based security for IP

ipSecRule [IPSecRule](#page-238-6) \* aggr IPSec rules and filters that are defined in the IPSecConfig

**Table A.52: IPSecConfig**

*Note* This element defines an IPSec rule that describes communication traffic that is monitored, protected and

5

— AUTOSAR CONFIDENTIAL —

String \* attr AH (Authentication Header) algorithm to be used for the

write semantics. It is also possible to generate a notification if the value of the data changes.

this field.

this field.

foreseen to this field.

for a specific NetworkEndpoint.

connection, e.g. sha1-sha256-modp1024.

1 attr This attribute defines the type of the connection.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

[NetworkEndpoint](#page-246-0) 0..1 ref Network Endpoint that defines the IPAddress of the machine.

**Tags:** atp.Status=draft

*Class* **EthernetCommunicationConnector**

**Tags:** atp.Status=draft

*Referrable*, *[Referrable](#page-250-3)*

<span id="page-238-5"></span>network connections. **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SystemDesign

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SystemDesign

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

<span id="page-238-0"></span>unicastNetwork Endpoint

*Class* **Field**

*Class* **IPSecConfig**

*Base ARObject*

*Class* **IPSecRule**

ahCipherSuite Name

239 of 302

<span id="page-238-6"></span>filtered.

connectionType IPSecConnectionType Enum

**Tags:** atp.Status=draft

monitored. If this attribute is not set a bidirectional traffic

provides encryption and optional authentication for the

seconds) the Security Association (SA) defined by this

this reference the connection between the local Network Endpoint and the remote NetworkEndpoint is described

on the PhysicalChannel. This reference forms an XOR relationship with the ISignalTriggering-ISignalGroup

transported on the PhysicalChannel. This reference forms an XOR relationship with the ISignal

system which sends and/or receives the ISignal. References for both the sender and the receiver side shall be included when the system is completely defined.

is used locally and is expected on the remote side.

0..1 attr This attribute defines the direction in which the traffic is

connection, e.g. aes128-sha256.

0..1 attr This attribute defines the IKE authentication method that

monitoring is assumed.

IPSecRule shall be used.

**Tags:** atp.Status=draft

defined local port. LocalPort = 0 means ANY.

defined remote port. LocalPort = 0 means ANY.

defined local port. LocalPort = 0 means ANY.

defined remote port. LocalPort = 0 means ANY.

on which the traffic is monitored.

String \* attr ESP (Encapsulating Security Payload) algorithm that

[NetworkEndpoint](#page-246-0) \* ref Definition of the remote NetworkEndpoint. With

4

rekeyInterval TimeValue 0..1 attr This attribute provides the information how long (in

<span id="page-239-3"></span>tcpLocalPort PositiveInteger 0..1 attr This attribute restricts the traffic monitoring to tcp and a

<span id="page-239-5"></span>tcpRemotePort PositiveInteger 0..1 attr This attribute restricts the traffic monitoring to tcp and a

<span id="page-239-2"></span>udpLocalPort PositiveInteger 0..1 attr This attribute restricts the traffic monitoring to udp and a

<span id="page-239-4"></span>udpRemotePort PositiveInteger 0..1 attr This attribute restricts the traffic monitoring to udp and a

<span id="page-239-0"></span>**Table A.53: IPSecRule**

iSignal ISignal 0..1 ref This reference shall be used if an ISignal is transported

iSignalGroup ISignalGroup 0..1 ref This reference shall be used if an ISignalGroup is

iSignalPort ISignalPort \* ref References to the ISignalPort on every ECU of the

**Table A.54: ISignalTriggering**

— AUTOSAR CONFIDENTIAL —

reference.

Triggering-ISignal reference.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::FibexCore::CoreCommunication

*Note* A ISignalTriggering allows an assignment of ISignals to physical channels.

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

*Class* **IPSecRule** direction Communication

*Class* **ISignalTriggering**

espCipherSuite Name

Authentication Method

<span id="page-239-1"></span>remoteIp Address

240 of 302

ike

DirectionType

IkeAuthentication MethodEnum

*Class Identifiable* (abstract)

Point

desc MultiLanguageOverview Paragraph

241 of 302

*Attribute Type Mul. Kind Note*

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

<span id="page-240-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApplicationEndpoint, [ApplicationError,](#page-219-0) ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResultPoint, *AtpBlueprint*, *Atp Blueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTp Address, CanTpChannel, CanTpNode, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, [ClientServerOperation,](#page-224-0) Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *CryptoServiceMapping*, Data PrototypeGroup, DataTransformation, [DdsRpcServiceDeployment,](#page-234-3) DependencyOnArtifact, Deterministic ClientResourceNeeds, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticFunctionInhibitSource, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutine Subfunction*, DoIpLogicAddress, [E2EProfileConfiguration,](#page-235-0) ECUMapping, *EOCExecutableEntityRef Abstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, Ecuc EnumerationLiteralDef, EcucQuery, EcucValidationCondition, [End2EndEventProtectionProps,](#page-236-1) EndToEnd Protection, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeature MapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeature Restriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, FlatInstanceDescriptor, Flexray ArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, General Parameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, Hw AttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, [IPSecRule,](#page-238-6) IPv6ExtHeaderFilterList, ISignalToI PduMapping, [ISignalTriggering,](#page-239-0) *IdentCaption*, InterfaceMapping, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, McDataInstance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclaration Mapping, ModeSwitchPoint, [NetworkEndpoint,](#page-246-0) *NmCluster*, *NmNode*, NvBlockDescriptor, *Packageable Element*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, PersistencyFile Proxy, PersistencyKeyValuePair, PhmAction, *PhmActionItem*, PhmActionList, PhmArbitration, Phm LogicalExpression, PhmRule, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlot Mapping, ResourceConsumption, ResourceGroup, *RestAbstractEndpoint*, RestElementDef, Rest ResourceDef, RootSwComponentPrototype, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, *[SecureComProps](#page-253-2)*, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCallPoint*, *[ServiceEventDeployment](#page-254-1)*, *[ServiceField](#page-254-0) [Deployment](#page-254-0)*, ServiceInstanceToSignalMapping, *ServiceInterfaceElementMapping*, [ServiceInterface](#page-256-4) [ElementSecureComConfig,](#page-256-4) ServiceInterfaceMapping, *[ServiceMethodDeployment](#page-257-0)*, *ServiceNeeds*, Signal BasedFieldToISignalTriggeringMapping, SocketAddress, [SomeipEventGroup,](#page-259-0) [SomeipProvidedEvent](#page-261-0) [Group,](#page-261-0) SomeipTpChannel, *SpecElementReference*, *StackUsage*, StartupConfig, StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcTo ApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilter List, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtension Resource, TimingModeInstance, TlsCryptoCipherSuite, TlsJobMapping, Topic1, TpAddress, Traceable Text, *TracedFailure*, *TransformationProps*, [TransformationPropsToServiceInterfaceElementMapping,](#page-270-0) TransformationTechnology, Trigger, VariableAccess, VariationPointProxy, ViewMap, VlanConfig, Wait

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:** xml.sequenceOffset=-60

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

5

— AUTOSAR CONFIDENTIAL —

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR

The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of

If the id namespace is omitted, DCE is assumed.

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

the IDs is not in practice disputed.

question is built or is used. Therefore it is a

are mere design notes.

DocumentationBlock.

4

<span id="page-241-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

models.

An example is

<span id="page-241-1"></span>**Table A.55: Identifiable**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

— AUTOSAR CONFIDENTIAL —

*AtpType*, *[AutosarDataType](#page-221-4)*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

data type is a variable size array.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

**Tags:** xml.attribute=true

*Class Identifiable* (abstract)

*Class* **ImplementationDataType**

C-code.

dynamicArray SizeProfile

242 of 302

*Element*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

the size of an array and declares that this Implementation DataTypeElement represents the type of each single

**Tags:** vh.latestBindingTime=preCompileTime

0..1 attr The way how the size of the array is handled in case of a

0..1 attr This attribute controls the meaning of the value of the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

4

symbolProps [SymbolProps](#page-269-1) 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.56: ImplementationDataType**

*Note* Declares a data object which is locally aggregated. Such an element can only be used within the scope

*Base ARObject*, *AbstractImplementationDataTypeElement*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*,

arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0) defines

5

— AUTOSAR CONFIDENTIAL —

• It can represent an element of a struct, defining its type • It can be the local declaration of a debug element.

This element either consists of further subElements or it is further defined via its swDataDefProps. There are several use cases within the system of ImplementationDataTypes fur such a local declaration:

• It can represent the elements of an array, defining the element type and array size

array element.

variable size array.

array size.

**Stereotypes:** atpVariation

<span id="page-242-0"></span>typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

*[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

ArraySizeHandling

ArraySizeSemantics

Enum

Enum

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

DataType.

<span id="page-242-1"></span>definitions.

**Tags:** atp.Status=draft

*Class* **ImplementationDataType**

[ImplementationData](#page-242-1) [TypeElement](#page-242-1)

*Class* **ImplementationDataTypeElement**

where it is aggregated.

isStructWith Optional Element

subElement (ordered)

arraySize Handling

arraySize Semantics

243 of 302

enclosing ImplementationDataTypeElement as optional. This means that, at runtime, the ImplementationDataType Element may or may not have a valid value and shall

The underlying runtime software provides means to set the CppImplementationDataTypeElement as not valid at the sending end of a communication and determine its

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

therefore be ignored.

validity at the receiving end. **Tags:** atp.Status=draft

\* aggr Element of an array, struct, or union in case of a nested declaration (i.e. without using "typedefs").

DataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

case) either a complete replacement or a prefix.

from an assignment method with a higher priority is available, it overwrites the IP address previously assigned

**Tags:** xml.namePlural=DNS-SERVER-ADDRESSES

by an assignment method with a lower priority.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpVariation

[SwDataDefProps](#page-265-3) 0..1 aggr The properties of this ImplementationDataTypeElement.

<span id="page-243-2"></span>**Table A.57: ImplementationDataTypeElement**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete replacement or a

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix, [SymbolProps,](#page-269-1)

<span id="page-243-1"></span>symbol CIdentifier 1 attr The symbol to be used as (depending on the concrete

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

defaultGateway Ip4AddressString 0..1 attr IP address of the default gateway.

<span id="page-243-0"></span>**Table A.58: ImplementationProps**

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new address

Ip4AddressString \* attr IP addresses of preconfigured DNS servers.

5

— AUTOSAR CONFIDENTIAL —

4

isOptional Boolean 0..1 attr This attribute represents the ability to declare the

*Class* **ImplementationDataTypeElement**

[ImplementationData](#page-242-1) [TypeElement](#page-242-1)

*Class ImplementationProps* (abstract)

SymbolicNameProps

*Base ARObject*, *[Referrable](#page-250-3)*

*Class* **Ipv4Configuration**

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

prefix when generating code artifacts.

*Attribute Type Mul. Kind Note*

*Note* Internet Protocol version 4 (IPv4) configuration.

*Attribute Type Mul. Kind Note*

*Base ARObject*, *NetworkEndpointAddress*

subElement (ordered)

swDataDef Props

assignment Priority

dnsServer Address

244 of 302

The IP Address shall be declared in case the ipv4Address Source is FIXED and thus no auto-configuration

field is to avoid a situation in which an undeliverable

from an assignment method with a higher priority is available, it overwrites the IP address previously assigned

**Tags:** xml.namePlural=DNS-SERVER-ADDRESSES

that n gateways separate the source host from the

The IP Address shall be declared in case the ipv6Address Source is FIXED and thus no auto-configuration

by an assignment method with a lower priority.

one of multiple receivers).

that is the network prefix.

0..1 attr Defines how the node obtains its IP address.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

mechanism is used.

destination host (Range 0..255)

IpAddressKeepEnum 0..1 attr Defines the lifetime of a dynamically fetched IP address.

PositiveInteger 0..1 attr IPv6 prefix length defines the part of the IPv6 address

datagram keeps circulating on a system.

4

ttl PositiveInteger 0..1 attr Lifespan of data (0..255). The purpose of the TimeToLive

<span id="page-244-0"></span>**Table A.59: Ipv4Configuration**

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new address

Ip6AddressString \* attr IP addresses of pre configured DNS servers.

enableAnycast Boolean 0..1 attr This attribute is used to enable anycast addressing (i.e. to

hopCount PositiveInteger 0..1 attr The distance between two hosts. The hop count n means

**Table A.60: Ipv6Configuration**

— AUTOSAR CONFIDENTIAL —

ipv4Address Ip4AddressString 0..1 attr IPv4 Address. Notation: 255.255.255.255.

networkMask Ip4AddressString 0..1 attr Network mask. Notation 255.255.255.255

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

defaultRouter Ip6AddressString 0..1 attr IP address of the default router.

ipv6Address Ip6AddressString 0..1 attr IPv6 Address. Notation: FFFF:...:FFFF.

IpAddressKeepEnum 0..1 attr Defines the lifetime of a dynamically fetched IP address.

mechanism is used.

0..1 attr Defines how the node obtains its IP address.

*Class* **Ipv4Configuration**

Ipv4AddressSource

*Note* Internet Protocol version 6 (IPv6) configuration.

*Attribute Type Mul. Kind Note*

*Base ARObject*, *NetworkEndpointAddress*

Ipv6AddressSource

Enum

Enum

*Class* **Ipv6Configuration**

ipAddressKeep Behavior

ipv4Address Source

assignment Priority

dnsServer Address

ipAddressKeep Behavior

ipAddressPrefix Length

ipv6Address Source

245 of 302

missing the interval shall be considered as "CLOSED".

given Machine with respect to the launching and

variables that shall be added to the environment defined

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

**Tags:** xml.attribute=true

EnterExitTimeout 0..1 aggr This aggration defines a default timeout in the context of a

TagWithOptionalValue \* aggr This aggregation represents the collection of environment

atp.Status=draft

atp.Status=draft

implementing.

atp.Status=draft

machine.

**Tags:** atp.Status=draft

termination of applications. **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

resources of the machine. **Stereotypes:** atpUriDef **Tags:** atp.Status=draft

on the level of the enclosing Machine.

**Tags:** atp.Splitkey=environmentVariable

\* aggr This aggregation represents the collection of function groups of the enclosing Machine. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr Set of MachineStates (Modes) that are defined for the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Primitive* **Limit**

*Class* **Machine**

default Application Timeout

environment Variable

machineMode Machine

246 of 302

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.pattern=(0[xX][0-9a-fA-F]+)|(0[0-7]+)|(0[bB][0-1]+)|(([+\-]?[1-9] [0-9]+(\.[0-9]+)?|[+\-]?[0-9](\.[0-9]+)?)([eE]([+\-]?)[0-9]+)?)|\.0|INF|-INF|NaN

<span id="page-245-2"></span>Point but has the additional attribute intervalType. **Tags:** xml.xsd.customType=LIMIT-VALUE

<span id="page-245-1"></span>xml.xsd.type=string

<span id="page-245-0"></span>atp.Status=draft

functionGroup ModeDeclarationGroup Prototype

ModeDeclarationGroup

Prototype

*Attribute Datatype Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest *Note* Machine that represents an Adaptive Autosar Software Stack. **Tags:** atp.ManifestKind=MachineManifest

atp.recommendedPackage=Machines

*Attribute Type Mul. Kind Note*

*Note* This class represents the ability to express a numerical limit. Note that this is in fact a NumericalVariation

intervalType IntervalTypeEnum 0..1 attr This specifies the type of the interval. If the attribute is

**Table A.61: Limit**

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*

hwElement HwElement \* ref This reference is used to describe the hardware

machineDesign MachineDesign 1 ref Reference to the MachineDesign this Machine is

5

— AUTOSAR CONFIDENTIAL —

\* aggr Configuration of Adaptive Autosar module instances that

per-state-timeouts in the context of the enclosing

configuration settings to crypto module entities.

**Tags:** atp.Splitkey=shortName, variationPoint.shortLabel

are running on the machine. **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=perStateTimeout

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

4

PerStateTimeout \* aggr This aggregation represens the definition of

processor Processor 1..\* aggr This represents the collection of processors owned by the

<span id="page-246-0"></span>**Table A.62: Machine**

*Note* The network endpoint defines the network addressing (e.g. IP-Address or MAC multicast address).

ipSecConfig [IPSecConfig](#page-238-5) 0..1 aggr Optional IPSec configuration that provides security

priority PositiveInteger 0..1 attr Defines the frame priority where values from 0 (best

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-240-0)*,

5

— AUTOSAR CONFIDENTIAL —

<span id="page-246-1"></span>**Table A.63: NetworkEndpoint**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

**Tags:** atp.ManifestKind=MachineManifest *Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *PortPrototype*, *[Referrable](#page-250-3)*

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

machine.

atp.Status=draft

atp.Status=draft

String 0..1 attr Defines the fully qualified domain name (FQDN) e.g.

InfrastructureServices 0..1 aggr Defines the network infrastructure services provided or consumed.

some.example.host.

services for IP packets. **Tags:** atp.Status=draft

Plural=NETWORK-ENDPOINT-ADDRESSES

effort) to 7 (highest) are allowed.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

1..\* aggr Definition of a Network Address. **Tags:** xml.name

enclosing machine. **Tags:** atp.Status=draft

*Class* **Machine**

AdaptiveModule Instantiation

SecureCommunication

Deployment

NetworkEndpoint Address

*Class* **PPortPrototype**

*Class* **NetworkEndpoint**

module Instantiation

perState Timeout

secure Communication Deployment

fullyQualified DomainName

infrastructure Services

<span id="page-246-2"></span>network Endpoint Address

247 of 302

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

atp.StatusComment=Reserved for adaptive platform

atp.StatusComment=Reserved for adaptive platform

4

[PortInterface](#page-247-0) 1 tref The interface that this port provides.

<span id="page-247-0"></span>**Table A.64: PPortPrototype**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3) Subclasses* ClientServerInterface, *DataInterface*, ModeSwitchInterface, *PersistencyInterface*, *PlatformHealth*

<span id="page-247-2"></span>**Table A.65: PortInterface**

*Note* This meta-class represents the ability to associate a PortInterface with a DataTypeMappingSet. This

association is needed for the generation of header files in the scope of a single PortInterface.

The association is intentionally made outside the scope of the PortInterface itself because the designers of a PortInterface most likely will not want to add details about the level of ImplementationDataType.

[DataTypeMappingSet](#page-230-4) 1..\* ref This represents the reference to the applicable data

Interface

TypemappingSet **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Element*, *[Referrable](#page-250-3)*, *UploadablePackageElement*

atp.recommendedPackage=ServiceInterfaceToDataTypeMappings

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

portInterface [PortInterface](#page-247-0) 1 ref This represents the reference to the applicable Port

**Table A.66: PortInterfaceToDataTypeMapping**

— AUTOSAR CONFIDENTIAL —

*ManagementInterface*, RestServiceInterface, [ServiceInterface,](#page-255-0) *TimeSynchronizationInterface*, Trigger

<span id="page-247-1"></span>[SymbolProps](#page-269-1) \* aggr This represents the SymbolProps used for the definition

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

atp.Status=draft

**Stereotypes:** isOfType

*Class* **PPortPrototype**

*Class PortInterface* (abstract)

Interface

*Class* **PortInterfaceToDataTypeMapping**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

provided Interface

namespace (ordered)

dataType MappingSet

248 of 302

*Class ProvidedApServiceInstance* (abstract)

atp.Status=draft

*Class* **ProvidedServiceInstance**

instance Identifier

loadBalancing Priority

loadBalancing Weight

249 of 302

<span id="page-248-0"></span>instance in an abstract way.

*Attribute Type Mul. Kind Note* – – – – –

CommunicationConnector.

*Class* **ProvidedSomeipServiceInstance**

atp.Status=draft

*PackageElement*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*, *UploadablePackageElement Subclasses* [DdsProvidedServiceInstance,](#page-232-0) [ProvidedSomeipServiceInstance,](#page-248-1) [ProvidedUserDefinedServiceInstance](#page-249-0)

<span id="page-248-2"></span>**Table A.67: ProvidedApServiceInstance**

PositiveInteger 0..1 attr Instance identifier. Can be used for e.g. service discovery

PositiveInteger 0..1 attr Defines the value to be used for load balancing priority in

PositiveInteger 0..1 attr Defines the value to be used for load balancing weight in

be chosen.

<span id="page-248-1"></span>service discovery.

*MultilanguageReferrable*, *PackageableElement*, *[ProvidedApServiceInstance](#page-248-0)*, *[Referrable](#page-250-3)*, *Uploadable*

to identify the instance of the service.

effort) to 7 (highest) are allowed.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the service offer. Lower value means higher priority.

the service offer. Higher value means higher probability to

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-216-2)*, *CollectableElement*, *[Identifiable](#page-240-0)*,

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Base ARObject*, *AbstractServiceInstance*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

EventHandler EventHandler \* aggr Collection of event callback configurations.

*Note* Service instances that are provided by the ECU that is connected via the ApplicationEndpoint to a

priority PositiveInteger 0..1 attr Defines the frame priority where values from 0 (best

serviceIdentifier PositiveInteger 0..1 attr Service ID. Shall be unique within one system to allow

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-216-2)*, *CollectableElement*, *[Identifiable](#page-240-0)*,

5

— AUTOSAR CONFIDENTIAL —

**Table A.68: ProvidedServiceInstance**

sdServerConfig SdServerConfig 0..1 aggr Service Discovery Server configuration.

instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=ServiceInstances

conveying additional information about the named

balancing option of SOME/IP that is added to the Offer

When a client searches for all service instances of a service, the client shall choose the service instance with

balancing option of SOME/IP that is added to the Offer

When a client searches for all service instances of a service, the client shall choose the service instance with highest priority if one is defined. If several service instances exist with the highest priority the service instance shall be chosen based on the weights of the

4

eventProps [SomeipEventProps](#page-259-7) \* aggr Configuration settings for individual events that are

TagWithOptionalValue \* aggr A sequence of records to store arbitrary name/value pairs

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

provided by the ServiceInstance.

highest priority if one is defined.

provided by the ServiceInstance.

\* aggr List of EventGroups that are provided by the Service

1 ref Server specific configuration settings relevant for the SOME/IP service discovery. **Tags:** atp.Status=draft

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-249-0"></span>discovery to identify the instance of the service.

service.

PositiveInteger 0..1 attr This attribute is used to specify the priority in the load

Service.

PositiveInteger 0..1 attr This attribute is used to specify the weight in the load

[SomeipMethodProps](#page-260-3) \* aggr Configuration settings for individual methods that are

Instance.

PositiveInteger 1 attr Identification number that is used by SOME/IP service

*MultilanguageReferrable*, *PackageableElement*, *[ProvidedApServiceInstance](#page-248-0)*, *[Referrable](#page-250-3)*, *Uploadable*

**Table A.69: ProvidedSomeipServiceInstance**

**Table A.70: ProvidedUserDefinedServiceInstance**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a provided service instance in a concrete implementation that is not standardized by AUTOSAR.

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-216-2)*, *CollectableElement*, *[Identifiable](#page-240-0)*,

**Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=ServiceInstances

Service.

service instances.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Class* **ProvidedSomeipServiceInstance**

[SomeipProvidedEvent](#page-261-0)

<span id="page-249-2"></span>[ServiceInstanceConfig](#page-262-0)

*Class* **ProvidedUserDefinedServiceInstance**

atp.Status=draft

*PackageElement*

*Attribute Type Mul. Kind Note* – – – – –

[Group](#page-261-0)

sdServerConfig [SomeipSdServer](#page-262-0)

capability Record (ordered)

loadBalancing Priority

loadBalancing Weight

method ResponseProps

providedEvent Group

serviceInstance

250 of 302

<span id="page-249-1"></span>Id

on another port providing the specified interface.

shall check for updated data. This attribute is used for the

receiver. The receiver may decide to claim that existing resources of a ServiceInterface are expressly not used by this specific receiver. The conceptual background of this

define port-specific configuration for data transformation.

configuration of the E2E protection.

0..1 attr This attribute represents the expressed capability of the

claim may be driven by security, safety, etc.

\* aggr This references the TransformationComSpecProps which

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Class* **RPortPrototype**

*Class ReceiverComSpec* (abstract)

*Base ARObject*, *RPortComSpec*

Enum

*Class Referrable* (abstract)

*Base ARObject*

required Interface

dataUpdate Period

<span id="page-250-1"></span>receiver Capability

transformation ComSpecProps

251 of 302

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-250-2"></span>*MultilanguageReferrable*, *PortPrototype*, *[Referrable](#page-250-3)*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-240-0)*,

<span id="page-250-0"></span>**Table A.71: RPortPrototype**

*Note* Receiver-specific communication attributes (RPortPrototype typed by ServiceInterface) that are relevant

<span id="page-250-3"></span>**Table A.72: ReceiverComSpec**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

5

— AUTOSAR CONFIDENTIAL —

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *[ImplementationProps](#page-243-2)*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, *NetworkConfiguration*, PncMappingIdent, *SingleLanguage Referrable*, SocketConnectionBundle, [SomeipRequiredEventGroup,](#page-261-2) TimeSyncServerConfiguration, Tp

dataElement [AutosarDataPrototype](#page-221-5) 0..1 ref Data element these attributes belong to.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

[PortInterface](#page-247-0) 1 tref The interface that this port requires, i.e. the port depends

TimeValue 0..1 attr This attribute defines the period in which the application

**Stereotypes:** isOfType

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

for events and field notifiers.

ReceiverCapability

TransformationCom SpecProps

ConnectionIdent

*Attribute Type Mul. Kind Note*

*Subclasses* NonqueuedReceiverComSpec, QueuedReceiverComSpec *Attribute Type Mul. Kind Note*

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

4

<span id="page-251-4"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

<span id="page-251-0"></span>**Table A.73: Referrable**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a required service

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*, *UploadablePackageElement Subclasses* [DdsRequiredServiceInstance,](#page-233-2) [RequiredSomeipServiceInstance,](#page-251-1) [RequiredUserDefinedServiceInstance](#page-252-0)

<span id="page-251-1"></span>**Table A.74: RequiredApServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a required service

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-216-2)*, *CollectableElement*, *[Identifiable](#page-240-0)*,

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*, *[RequiredApServiceInstance](#page-251-0)*, *Uploadable*

TagWithOptionalValue \* aggr A sequence of records to store arbitrary name/value pairs

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

requested by the ServiceInstance.

\* aggr List of EventGroups that are used by the RequiredService

Version of the searched service or to ANY.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

service.

[SomeipMethodProps](#page-260-3) \* aggr Configuration settings for individual methods that are

Instance.

AnyVersionString 0..1 attr This attribute is used to configure for which minor version

search.

5

— AUTOSAR CONFIDENTIAL —

conveying additional information about the named

of the SomeIp ServiceInterface the Service Discovery will

Value can be set to a number that represents the Minor

instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=ServiceInstances

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-216-2)*, *CollectableElement*, *[Identifiable](#page-240-0)*,

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Class Referrable* (abstract)

*Class RequiredApServiceInstance* (abstract)

atp.Status=draft

*Class* **RequiredSomeipServiceInstance**

atp.Status=draft

*PackageElement*

[SomeipRequiredEvent](#page-261-2)

[Group](#page-261-2)

*Attribute Type Mul. Kind Note*

instance in an abstract way.

*Attribute Type Mul. Kind Note* – – – – –

**Tags:** atp.ManifestKind=ServiceInstanceManifest

shortName Fragment

capability Record (ordered)

Props

methodRequest

<span id="page-251-3"></span>requiredEvent Group

<span id="page-251-2"></span>requiredMinor Version

252 of 302

4

**Table A.75: RequiredSomeipServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class represents the ability to describe the existence and configuration of a required service instance in a concrete implementation that is not standardized by AUTOSAR.

*Base ARElement*, *ARObject*, *[AdaptivePlatformServiceInstance](#page-216-2)*, *CollectableElement*, *[Identifiable](#page-240-0)*,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication

authAlgorithm String 0..1 attr This attribute defines the authentication algorithm used

jobRequirement SecOcJobRequirement \* aggr Collection of cryptographic job requirements.

**Table A.77: SecOcSecureComProps**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute defines the length in bits of the

PositiveInteger 0..1 attr This attribute defines the complete length in bits of the

PositiveInteger 0..1 attr This attribute defines the length in bits of the Freshness

<span id="page-252-3"></span>**Table A.76: RequiredUserDefinedServiceInstance**

**Tags:** atp.ManifestKind=ServiceInstanceManifest

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *[SecureComProps](#page-253-2)*

atp.recommendedPackage=ServiceInstances

<span id="page-252-1"></span>AnyServiceInstanceId 0..1 attr This attribute represents the ability to describe the

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*, *[RequiredApServiceInstance](#page-251-0)*, *Uploadable*

required service instance ID.

<span id="page-252-0"></span>1 ref Client specific configuration settings relevant for the SOME/IP service discovery. **Tags:** atp.Status=draft

for MAC generation and verification.

authenticated Message.

of the authenticated Message.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

Freshness Value.

authentication code to be included in the payload of the

Value to be included in the payload of the secured message. In other words this attribute defines the length

*Class* **RequiredSomeipServiceInstance**

<span id="page-252-2"></span>[InstanceConfig](#page-262-1)

*Class* **RequiredUserDefinedServiceInstance**

atp.Status=draft

*PackageElement*

*Class* **SecOcSecureComProps**

authInfoTx Length

freshnessValue Length

freshnessValue TxLength

253 of 302

*Note* Configuration of AUTOSAR SecOC.

atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

sdClientConfig [SomeipSdClientService](#page-262-1)

requiredService InstanceId

\* aggr This represents a CompositeNetworkRepresentation defined in the context of a SenderComSpec.

> applications are assumed to transmit E2E-protected messages. The middleware does not use this attribute at

sender. The sender may decide to claim that existing resources of a ServiceInterface are expressly not used by this specific sender. The conceptual background of this

Element is mapped to a communication bus.

claim may be driven by security, safety, etc.

shall be transmitted using end-to-end protection.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Class SecureComProps* (abstract)

*Class SenderComSpec* (abstract)

*Base ARObject*, *PPortComSpec*

composite Network Representation

dataUpdate Period

network Representation

<span id="page-253-1"></span>sender Capability

transmission Acknowledge

usesEndToEnd Protection

254 of 302

atp.Status=draft

*Subclasses* [SecOcSecureComProps,](#page-252-3) [TlsSecureComProps](#page-270-3) *Attribute Type Mul. Kind Note* – – – – –

for events and field notifiers.

*Attribute Type Mul. Kind Note*

CompositeNetwork Representation

Transmission Acknowledgement Request

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication *Note* This meta-class defines a communication security protocol and its configuration settings.

<span id="page-253-0"></span>**Table A.78: SecureComProps**

*Note* Communication attributes for a sender port (PPortPrototype typed by ServiceInterface) that are relevant

dataElement [AutosarDataPrototype](#page-221-5) 0..1 ref Data element these quality of service attributes apply to.

TimeValue 0..1 attr This attribute describes the period in which the

all.

[SwDataDefProps](#page-265-3) 0..1 aggr A networkRepresentation is used to define how the data

SenderCapabilityEnum 0..1 attr This attribute represents the expressed capability of the

element.

Boolean 0..1 attr This indicates whether the corresponding dataElement

**Table A.79: SenderComSpec**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Stereotypes:** atpVariation

0..1 aggr Requested transmission acknowledgement for data

<span id="page-253-2"></span>**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication

*Subclasses* FieldSenderComSpec, NonqueuedSenderComSpec, QueuedSenderComSpec

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

*Class ServiceEventDeployment* (abstract)

<span id="page-254-1"></span>transport layer.

atp.Status=draft

*Class ServiceFieldDeployment* (abstract)

transport layer.

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* This abstract meta-class represents the ability to specify a deployment of an Event to a middleware

event [VariableDataPrototype](#page-272-3) 0..1 ref Reference to an Event that is deployed to a middleware

<span id="page-254-0"></span>**Table A.80: ServiceEventDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* This abstract meta-class represents the ability to specify a deployment of a Field to a middleware

field [Field](#page-238-1) 1 ref Reference to a Field that is deployed to a middleware

**Table A.81: ServiceFieldDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping *Note* This meta-class represents the ability to map one or several AdaptivePlatformServiceInstances to a

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses* DdsServiceInstanceToMachineMapping, [SomeipServiceInstanceToMachineMapping,](#page-263-1) UserDefined

5

— AUTOSAR CONFIDENTIAL —

mapped.

**Tags:** atp.Status=draft

transport layer.

transport layer.

<span id="page-254-2"></span>**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

0..1 ref Reference to the Machine to which the ServiceInstance is

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Tags:** atp.ManifestKind=ServiceInstanceManifest

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Subclasses* [DdsFieldDeployment,](#page-231-2) [SomeipFieldDeployment,](#page-259-4) UserDefinedFieldDeployment

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

*Class ServiceInstanceToMachineMapping* (abstract)

atp.Status=draft

Communication Connector

communication Connector

255 of 302

CommunicationConnector of a Machine.

ServiceInstanceToMachineMapping *Attribute Type Mul. Kind Note*

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Element*, *[Referrable](#page-250-3)*, *UploadablePackageElement*

*Subclasses* [DdsEventDeployment,](#page-230-1) [SomeipEventDeployment,](#page-258-0) UserDefinedEventDeployment

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

settings that are valid for the udp multicast endpoint (Port + Multicast IP Address) defined by the ServiceInstanceTo

settings that are valid for the tcp unicast endpoint (Tcp Port + Unicast IP Address) defined by the Service

settings that are valid for the udp unicast endpoint (Udp Port + Unicast IP Address) defined by the Service

\* ref Reference to communication security configuration

InstanceToMachineMapping. **Tags:** atp.Status=draft

InstanceToMachineMapping. **Tags:** atp.Status=draft

context of a ServiceInterface. **Stereotypes:** atpVariation **Tags:** atp.Status=draft

context of a ServiceInterface. **Stereotypes:** atpVariation **Tags:** atp.Status=draft

context of a ServiceInterface. **Stereotypes:** atpVariation **Tags:** atp.Status=draft

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

\* ref Reference to a ServiceInstance that is mapped to the

MachineMapping. **Tags:** atp.Status=draft

<span id="page-255-5"></span>[SecureComProps](#page-253-2) \* ref Reference to communication security configuration

<span id="page-255-4"></span>[SecureComProps](#page-253-2) \* ref Reference to communication security configuration

Machine.

<span id="page-255-0"></span>**Table A.82: ServiceInstanceToMachineMapping**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-247-0)*, *[Referrable](#page-250-3)*

<span id="page-255-1"></span>event [VariableDataPrototype](#page-272-3) \* aggr This represents the collection of events defined in the

<span id="page-255-2"></span>field [Field](#page-238-1) \* aggr This represents the collection of fields defined in the

<span id="page-255-3"></span>method [ClientServerOperation](#page-224-0) \* aggr This represents the collection of methods defined in the

**Table A.83: ServiceInterface**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

4

*Class ServiceInstanceToMachineMapping* (abstract)

[SecOcSecureCom](#page-252-3)

[Props](#page-252-3)

serviceInstance [AdaptivePlatform](#page-216-2)

*Class* **ServiceInterface**

[ServiceInstance](#page-216-2)

methods, events and fields. **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

secOcCom PropsFor Multicast

secureCom PropsForTcp

secureCom PropsForUdp

256 of 302

\* aggr Middleware transport layer specific configuration settings

\* aggr Middleware transport layer specific configuration settings for a Field that is defined in the ServiceInterface.

\* aggr Middleware transport layer specific configuration settings

referenced ServiceInterface element.

0..1 ref Reference to a field notifier that is protected by a security

0..1 ref Reference to a field getter call message that is protected

0..1 ref Reference to a field getter return message that is protected by a security protocol.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 ref Reference to an event that is protected by a security

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

by a security protocol. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-256-4"></span>middleware transport layer. **Stereotypes:** atpUriDef **Tags:** atp.Status=draft

for an Event that is defined in the ServiceInterface.

for a method that is defined in the ServiceInterface.

*Class ServiceInterfaceDeployment* (abstract)

atp.Status=draft

<span id="page-256-1"></span>[ServiceEvent](#page-254-1) [Deployment](#page-254-1)

<span id="page-256-3"></span>[Deployment](#page-254-0)

<span id="page-256-9"></span><span id="page-256-2"></span>[ServiceMethod](#page-257-0) [Deployment](#page-257-0)

*Class* **ServiceInterfaceElementSecureComConfig**

atp.Status=draft

[Deployment](#page-254-1)

<span id="page-256-6"></span>[Deployment](#page-254-0)

[Deployment](#page-254-0)

<span id="page-256-8"></span>[Deployment](#page-254-0)

<span id="page-256-5"></span>event [ServiceEvent](#page-254-1)

fieldNotifier [ServiceField](#page-254-0)

<span id="page-256-7"></span>getterCall [ServiceField](#page-254-0)

getterReturn [ServiceField](#page-254-0)

freshnessValue

257 of 302

Id

fieldDeployment [ServiceField](#page-254-0)

event Deployment

method Deployment <span id="page-256-0"></span>ServiceInterface elements.

*Attribute Type Mul. Kind Note*

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Element*, *[Referrable](#page-250-3)*, *UploadablePackageElement*

[Deployment,](#page-264-0) [UserDefinedServiceInterfaceDeployment](#page-272-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* Middleware transport layer specific configuration settings for the ServiceInterface and all contained

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

*Subclasses* [DdsServiceInterfaceDeployment,](#page-234-1) SignalBasedServiceInterfaceDeployment, [SomeipServiceInterface](#page-264-0)

serviceInterface [ServiceInterface](#page-255-0) 0..1 ref Reference to a ServiceInterface that is deployed to a

**Table A.84: ServiceInterfaceDeployment**

dataId PositiveInteger 0..1 attr This attribute defines a unique numerical identifier for the

5

— AUTOSAR CONFIDENTIAL —

protocol.

protocol.

PositiveInteger 0..1 attr This attribute defines the Id of the Freshness Value.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication *Note* This element allows to secure the communication of the referenced ServiceInterface element.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

0..1 ref Reference to a method call message that is protected by

0..1 ref Reference to a method return message that is protected

0..1 ref Reference to a field setter call message that is protected

<span id="page-257-0"></span>0..1 ref Reference to a field setter return message that is protected by a security protocol.

a security protocol. **Tags:** atp.Status=draft

by a security protocol. **Tags:** atp.Status=draft

by a security protocol. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

**Table A.85: ServiceInterfaceElementSecureComConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* This abstract meta-class represents the ability to specify a deployment of a Method to a middleware

<span id="page-257-3"></span>method [ClientServerOperation](#page-224-0) 0..1 ref Reference to a method that is deployed to a middleware

<span id="page-257-8"></span>**Table A.86: ServiceMethodDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* Collection of attributes that are configurable for an event that is provided by a ServiceInstance or for a

**Table A.87: SomeipCollectionProps**

— AUTOSAR CONFIDENTIAL —

method that is provided or requested by a ServiceInstance.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

transport layer.

<span id="page-257-2"></span>TimeValue 0..1 attr Maximum time, an outgoing message (event, method call

collection.

or method response) may be delayed, due to data

method) contributes to the triggering of the udp data

0..1 attr Defines whether the ServiceInterface element (event or

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

transmission if data collection is enabled.

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Subclasses* [DdsMethodDeployment,](#page-231-6) [SomeipMethodDeployment,](#page-260-2) UserDefinedMethodDeployment

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

*Class* **ServiceInterfaceElementSecureComConfig**

<span id="page-257-4"></span>[Deployment](#page-257-0)

<span id="page-257-5"></span>[Deployment](#page-257-0)

[Deployment](#page-254-0)

<span id="page-257-7"></span>[Deployment](#page-254-0)

*Class ServiceMethodDeployment* (abstract)

transport layer.

atp.Status=draft

*Class* **SomeipCollectionProps**

*Base ARObject*

udpCollection BufferTimeout

<span id="page-257-1"></span>udpCollection Trigger

258 of 302

atp.Status=draft

[UdpCollectionTrigger](#page-272-4)

[Enum](#page-272-4)

*Attribute Type Mul. Kind Note*

methodCall [ServiceMethod](#page-257-0)

methodReturn [ServiceMethod](#page-257-0)

<span id="page-257-6"></span>setterCall [ServiceField](#page-254-0)

setterReturn [ServiceField](#page-254-0)

\* aggr Collection of DataPrototypes for which the settings in

**Tags:** atp.Status=draft

serialization/deserialization. **Tags:** atp.Status=draft

serialization.

**Tags:** atp.Status=draft

<span id="page-258-0"></span>0..1 ref This reference represents the ability to define data

transformation props specifically for a SOME/IP

the Event in SOME/IP. This Identifier is sent as part of the

SOME/IP segment. This includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes. If this attribute is set to a value and the data length is

maximumSegmentLength then the corresponding SOME/IP message will be segmented into smaller parts

SOME/IP shall wait between the transmissions of

Message ID in SOME/IP messages.

that are transmitted over the network.

1 attr This attribute defines over which Transport Layer Protocol this event is intended to be sent.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-258-4"></span>SomeipDataPrototypeTransformationProps are valid. For reuse reasons the SomeipDataPrototypeTransformation Props is able to aggregate several DataPrototypes.

representation for the referenced primitive DataPrototype. If a network representation is provided then the baseType available in the SwDataDefProps shall be used as input for the serialization/deserialization. If the network Representation is not provided then the baseType of the AbstractImplementationDataType shall be used for the

*Class* **SomeipDataPrototypeTransformationProps**

**Tags:** atp.Status=draft

*Element*, *[Referrable](#page-250-3)*

InterfaceRef

[ApSomeip](#page-217-1)

*Class* **SomeipEventDeployment**

[TransformationProps](#page-217-1)

*Note* SOME/IP configuration settings for an Event.

<span id="page-258-1"></span>[TransportLayerProtocol](#page-271-6)

[Enum](#page-271-6)

*Attribute Type Mul. Kind Note*

atp.Status=draft

**Tags:** atp.ManifestKind=ServiceInstanceManifest

dataPrototype DataPrototypeInPort

network Representation

<span id="page-258-5"></span>someip Transformation Props

maximum SegmentLength

<span id="page-258-2"></span>transport Protocol

259 of 302

*Attribute Type Mul. Kind Note*

serialization for a given DataPrototype.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::SerializationProperties

atp.recommendedPackage=SomeipDataPrototypeTransformationPropss *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

*Note* This meta-class represents the ability to define data transformation props specifically for a SOME/IP

[SwDataDefProps](#page-265-3) 0..1 aggr Optional specification of the actual network

**Table A.88: SomeipDataPrototypeTransformationProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

<span id="page-258-3"></span>eventId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that identifies

separationTime TimeValue 0..1 attr Sets the duration of the minimum time in seconds

**Table A.89: SomeipEventDeployment**

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute describes the length in bytes of the

larger than

segments.

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *[ServiceEventDeployment](#page-254-1)*

\* ref Reference to an event that is part of the EventGroup.

SOME/IP Service Discovery messages.

that is provided by a Service Instance.

0..1 ref Reference to the event for which the SomeipEventProps

0..1 aggr This aggregation represents the setting of the get method.

0..1 aggr This aggregation represents the settings of the notifier.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 aggr This aggregation represents the settings of the set

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

method

**Table A.92: SomeipFieldDeployment**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

are applicable. **Tags:** atp.Status=draft

SOME/IP. This Identifier is sent as Eventgroup ID in

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment *Note* Grouping of events and notification events inside a ServiceInterface in order to allow subscriptions.

eventGroupId PositiveInteger 1 attr Unique Identifier that identifies the EventGroup in

<span id="page-259-7"></span>**Table A.90: SomeipEventGroup**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class allows to set configuration options for an event in the provided service instance.

collectionProps [SomeipCollectionProps](#page-257-8) 0..1 aggr Collection of timing attributes configurable for an event

<span id="page-259-4"></span>**Table A.91: SomeipEventProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

<span id="page-259-0"></span>**Tags:** atp.ManifestKind=ServiceInstanceManifest

**Tags:** atp.ManifestKind=ServiceInstanceManifest

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *[ServiceFieldDeployment](#page-254-0)*

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

*Class* **SomeipEventGroup**

event [SomeipEvent](#page-258-0)

*Class* **SomeipEventProps**

*Base ARObject*

<span id="page-259-2"></span>event [SomeipEvent](#page-258-0)

<span id="page-259-6"></span>get [SomeipMethod](#page-260-2)

<span id="page-259-3"></span>notifier [SomeipEvent](#page-258-0)

<span id="page-259-5"></span>set [SomeipMethod](#page-260-2)

260 of 302

atp.Status=draft

<span id="page-259-1"></span>[Deployment](#page-258-0)

atp.Status=draft

[Deployment](#page-258-0)

*Class* **SomeipFieldDeployment**

*Note* SOME/IP configuration settings for a Field.

*Attribute Type Mul. Kind Note*

atp.Status=draft

[Deployment](#page-260-2)

[Deployment](#page-258-0)

[Deployment](#page-260-2)

*Attribute Type Mul. Kind Note*

SOME/IP segment into which the Method Call Message

This length field includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes. If this attribute is set to a value and the data length is larger than maximumSegmentLengthRequest then the corresponding SOME/IP message will be segmented into smaller parts that are transmitted over the network.

SOME/IP segment into which the Method Return

This length field includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes. If this attribute is set to a value and the data length is larger than maximumSegmentLengthResponse then the corresponding SOME/IP message will be segmented into smaller parts that are transmitted over the network.

the Method in SOME/IP. This Identifier is sent as part of

SOME/IP shall wait between the transmissions of segments into which the Method Call Message will be

SOME/IP shall wait between the transmissions of segments into which the Method Return Message will be

that is provided or requested by a Service Instance.

**Tags:** atp.Status=draft

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the Message ID in SOME/IP messages.

1 attr This attribute defines over which Transport Layer Protocol this method is intended to be sent.

*Class* **SomeipMethodDeployment**

maximum SegmentLength Request

maximum SegmentLength Response

separationTime Request

separationTime Response

<span id="page-260-0"></span>transport Protocol

261 of 302

*Note* SOME/IP configuration settings for a Method.

[TransportLayerProtocol](#page-271-6)

[Enum](#page-271-6)

*Class* **SomeipMethodProps**

*Base ARObject*

atp.Status=draft

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

atp.Status=draft

<span id="page-260-2"></span>**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

PositiveInteger 0..1 attr This attribute describes the length in bytes of one

PositiveInteger 0..1 attr This attribute describes the length in bytes of one

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

divided.

divided.

<span id="page-260-1"></span>methodId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that identifies

<span id="page-260-3"></span>**Table A.93: SomeipMethodDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment

collectionProps [SomeipCollectionProps](#page-257-8) 0..1 aggr Collection of timing attributes configurable for a method

5

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class allows to set configuration options for a method in the service instance.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

will be divided.

Message will be divided.

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *[ServiceMethodDeployment](#page-257-0)*

Manifest for which the ServiceInstance related Event

server to change the transmission of events to multicast.

If configured to 1 the first client will be already served by

If configured to 2 the first client will be server with unicast and as soon as the 2nd client arrives both will be served

This does not influence the handling of initial events,

Manifest for which the ServiceInstance related Event

1 ref Client Timing configuration settings that are EventGroup

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

If configured to 0 only unicast will be used.

which are served using unicast only.

0..1 ref Server Timing configuration settings that are EventGroup

0..1 ref Reference to the method for which the SomeipMethod

Props are applicable. **Tags:** atp.Status=draft

Group settings are valid. **Tags:** atp.Status=draft

PositiveInteger 1 attr Specifies the number of subscribed clients that trigger the

Example:

multicast.

by multicast.

specific.

<span id="page-261-2"></span>**Table A.95: SomeipProvidedEventGroup**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* The meta-class represents the ability to configure ServiceInstance related communication settings on the

<span id="page-261-3"></span>eventGroup [SomeipEventGroup](#page-259-0) 0..1 ref Reference to the SomeipEventGroup in the System

**Table A.96: SomeipRequiredEventGroup**

— AUTOSAR CONFIDENTIAL —

required side for each EventGroup separately. **Tags:** atp.ManifestKind=ServiceInstanceManifest

**Tags:** atp.Status=draft

Group settings are valid. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

specific.

4

<span id="page-261-0"></span>**Table A.94: SomeipMethodProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* The meta-class represents the ability to configure ServiceInstance related communication settings on the

<span id="page-261-5"></span>eventGroup [SomeipEventGroup](#page-259-0) 0..1 ref Reference to the SomeipEventGroup in the System

provided side for each EventGroup separately. **Tags:** atp.ManifestKind=ServiceInstanceManifest

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note*

<span id="page-261-4"></span>*Class* **SomeipMethodProps** method [SomeipMethod](#page-260-2)

[Deployment](#page-260-2)

*Class* **SomeipProvidedEventGroup**

atp.Status=draft

SomeipSdServerEvent GroupTimingConfig

*Class* **SomeipRequiredEventGroup**

atp.Status=draft

[SomeipSdClientEvent](#page-262-4) [GroupTimingConfig](#page-262-4)

*Attribute Type Mul. Kind Note*

*Base ARObject*, *[Referrable](#page-250-3)*

<span id="page-261-1"></span>multicast Threshold

sdServerEvent GroupTiming Config

sdClientEvent GroupTiming Config

262 of 302

<span id="page-262-4"></span>messages triggered by multicast messages (e.g. Subscribe Eventgroup after Offer Service).

this value is sent from the client to the server in the

*Class* **SomeipSdClientEventGroupTimingConfig**

**Tags:** atp.ManifestKind=ServiceInstanceManifest

**Tags:** atp.ManifestKind=ServiceInstanceManifest

**Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=SomeipSdTimingConfigs

atp.recommendedPackage=SomeipSdTimingConfigs

atp.recommendedPackage=SomeipSdTimingConfigs

group on SOME/IP.

*Element*, *[Referrable](#page-250-3)*

*Class* **SomeipSdClientServiceInstanceConfig**

atp.Status=draft

*Element*, *[Referrable](#page-250-3)*

*Class* **SomeipSdServerServiceInstanceConfig**

atp.Status=draft

*Element*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

atp.Status=draft

request ResponseDelay

initialFind Behavior

serviceFind TimeToLive

initialOffer Behavior

263 of 302

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* This meta-class is used to specify configuration related to service discovery in the context of an event

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-262-3"></span>timeToLive PositiveInteger 1 attr Defines the time in seconds the subscription of this event

**Table A.97: SomeipSdClientEventGroupTimingConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* Client specific settings that are relevant for the configuration of SOME/IP Service-Discovery.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

InitialSdDelayConfig 0..1 aggr Controls initial find behavior of clients.

**Table A.98: SomeipSdClientServiceInstanceConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* Server specific settings that are relevant for the configuration of SOME/IP Service-Discovery.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

InitialSdDelayConfig 0..1 aggr Controls offer behavior of the server.

offerCyclicDelay TimeValue 0..1 attr Optional attribute to define cyclic offers. Cyclic offer is

5

— AUTOSAR CONFIDENTIAL —

RequestResponseDelay 0..1 aggr The Service Discovery shall delay answers to unicast

**Tags:** atp.Status=draft

is expected by the client.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

active, if the delay is set (in seconds).

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-262-0"></span>seconds the service find is valid.

<span id="page-262-2"></span>PositiveInteger 1 attr This attribute represents the ability to define the time in

<span id="page-262-1"></span>SD-subscribeEvent message.

The Service Discovery shall delay answers to entries that were transported in a multicast SOME/IP-SD message

4

**Table A.99: SomeipSdServerServiceInstanceConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceMapping *Note* This meta-class allows to map SomeipServiceInstances to a CommunicationConnector of a Machine. In

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

Ip4AddressString 0..1 attr Multicast IPv4 Address that is

Ip6AddressString 0..1 attr Multicast IPv6 Address that is

<span id="page-263-2"></span>tcpPort PositiveInteger 0..1 attr TcpPort configuration that is used for Method and Event

Method:

Event:

case.

5

— AUTOSAR CONFIDENTIAL —

*Element*, *[Referrable](#page-250-3)*, *[ServiceInstanceToMachineMapping](#page-254-2)*, *UploadablePackageElement*

PositiveInteger 0..1 attr UdpPort configuration that is used for Event

RequestResponseDelay 0..1 aggr Maximum/Minimum allowable response delay to entries

<span id="page-263-0"></span>PositiveInteger 1 attr Defines the time in seconds the service offer is valid.

this step the network configuration (IP Address, Transport Protocol, Port Number) for the ServiceInstance

<span id="page-263-1"></span>(e.g. FindService). **Tags:** atp.Status=draft

received by multicast in seconds.

communication in the IP-Multicast case.

the ProvidedSomeipServiceInstance.

the ProvidedSomeipServiceInstance.

communication in IP-Unicast case. SOME/IP Service Discovery:

(answer on SD-find) or clients (SD-offer).

method call messages (from the clients). This is the source-port where the server sends the method response messages (to the client).

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

SD-SubscribeEventGroup).

Instance is exceeded.

EventGroupAck Message to client (answer to

SOME/IP Service Discovery: Send in the SD-Subscribe

Event: This is the destination-port where the server sends the multicast event messages if the mulicastThreshold of the corresponding ProvidedEventGroupInSomeipService

transmitted in the EventGroupSubscribeAck message for all available EventGroups that are available in

transmitted in the EventGroupSubscribeAck message for all available EventGroups that are available in

PortNumber that is sent in the SD-Offer Message to client

This is the destination-port where the server accepts the

This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast

*Class* **SomeipSdServerServiceInstanceConfig**

*Class* **SomeipServiceInstanceToMachineMapping**

*Attribute Type Mul. Kind Note*

**Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=ServiceInstanceToMachineMappings

is defined.

atp.Status=draft

request ResponseDelay

serviceOffer TimeToLive

<span id="page-263-5"></span>eventMulticast UdpPort

<span id="page-263-3"></span>ipv4MulticastIp Address

<span id="page-263-4"></span>ipv6MulticastIp Address

264 of 302

buffered for data transmission over the udp connection specified by this SomeipServiceInstanceToMachine Mapping in case data collection is enabled.

PortNumber that is sent in the SD-Offer Message to client

This is the destination-port where the server accepts the

This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast

SOME/IP. This Identifier is sent as Service ID in SOME/IP

communication in IP-Unicast case. SOME/IP Service Discovery:

(answer on SD-find) or clients (SD-offer).

method call messages (from the clients). This is the source-port where the server sends the method response messages (to the client).

4

<span id="page-264-2"></span>udpPort PositiveInteger 0..1 attr UdpPort configuration that is used for Method and Event

PositiveInteger 0..1 attr Specifies the amount of data in bytes that shall be

Method:

Event:

<span id="page-264-0"></span>case.

SOME/IP ServiceClass. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Service Discovery messages.

<span id="page-264-1"></span>1 aggr The SOME/IP major and minor Version of the Service.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

PositiveInteger 1 attr Unique Identifier that identifies the ServiceInterface in

**Table A.100: SomeipServiceInstanceToMachineMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-250-3)*, *[ServiceInterfaceDeployment](#page-256-0)*, *UploadablePackageElement*

eventGroup [SomeipEventGroup](#page-259-0) \* aggr SOME/IP EventGroups that are defined within the

**Table A.101: SomeipServiceInterfaceDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment

5

— AUTOSAR CONFIDENTIAL —

*Note* This meta-class represents the ability to describe a version of a SOME/IP ServiceInterface.

**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Class* **SomeipServiceInstanceToMachineMapping**

*Class* **SomeipServiceInterfaceDeployment**

atp.Status=draft

*Note* SOME/IP configuration settings for a ServiceInterface.

*Attribute Type Mul. Kind Note*

[SomeipServiceInterface](#page-264-1)

[Version](#page-264-1)

*Class* **SomeipServiceInterfaceVersion**

atp.Status=draft

*Attribute Type Mul. Kind Note*

*Base ARObject*

265 of 302

**Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=ServiceInterfaceDeployments

<span id="page-264-5"></span>udpCollection BufferSize Threshold

serviceInterface

<span id="page-264-4"></span>serviceInterface Version

<span id="page-264-3"></span>Id

4

<span id="page-265-2"></span>**Table A.102: SomeipServiceInterfaceVersion**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-265-3"></span>**Table A.103: StdCppImplementationDataType**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:** vh.latestBindingTime=codeGenerationTime

*TypeContextTarget*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-250-3)*

*AtpType*, *[AutosarDataType](#page-221-4)*, *CollectableElement*, *[CppImplementationDataType](#page-227-0)*, *CppImplementationData*

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

language binding to a C++ Standard Library feature.

atp.recommendedPackage=CppImplementationDataTypes

<span id="page-265-1"></span><span id="page-265-0"></span>majorVersion PositiveInteger 1 attr Major Version of the ServiceInterface. minorVersion PositiveInteger 1 attr Minor Version of the ServiceInterface.

*Class* **SomeipServiceInterfaceVersion**

*Class* **StdCppImplementationDataType**

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

invalidValue

*Attribute Type Mul. Kind Note*

*Base ARObject*

266 of 302

SwDataDefProps covers various aspects:

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod [CompuMethod](#page-225-0) 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

5

— AUTOSAR CONFIDENTIAL —

element.

section itself.

dataConstr DataConstr 0..1 ref Data constraint for this data object.

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

be put into one string.

**Tags:** xml.sequenceOffset=235

**Tags:** xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

refer to a base type directly

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

added to or subtracted from the value of a DataPrototype

this data object.

system.

...) related to the current data object.

*Class* «atpVariation» **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

additionalNative TypeQualifier

display Presentation

267 of 302

implementation DataType

DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memory AllocationKeywordPolicy of the referenced SwAddr

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

4

Method.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process.

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects.

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

5

— AUTOSAR CONFIDENTIAL —

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=170 xml.typeElement=false

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

swIntendedResolution.

0..1 attr Specifies the read or write access by MCD tools for this

swAlignment AlignmentType 0..1 attr The attribute describes the intended alignment of the

*Class* «atpVariation» **SwDataDefProps**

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

swInterpolation Method

268 of 302

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

have a swDataDependency . **Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

**Tags:** vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

Numerical \* attr This attribute is used to specify the dimensions of a value

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

**Table A.104: SwDataDefProps**

— AUTOSAR CONFIDENTIAL —

another data object.

4

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps [SwTextProps](#page-269-2) 0..1 aggr the specific properties if the data object is a text object.

<span id="page-268-0"></span>Numerical 0..1 attr This represents the size of a Value Block

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

*Class* «atpVariation» **SwDataDefProps**

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

swValueBlock Size Mult (ordered)

valueAxisData Type

269 of 302

[ApplicationPrimitive](#page-219-3)

[DataType](#page-219-3)

1 attr This attribute controls the semantics of the arraysize for

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

size in bytes depends on the encoding in the

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

maximum length swMaxTextSize.

DataType.

SAE J1939.

filler character.

Semantics.

Type.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

*Class* **SwTextProps**

*Base ARObject*

*Class* **SymbolProps**

270 of 302

arraySize Semantics

*Package* M2::MSR::DataDictionary::DataDefProperties

ArraySizeSemantics

*Attribute Type Mul. Kind Note*

<span id="page-269-2"></span>parameters.

Enum

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

<span id="page-269-0"></span>baseType SwBaseType 0..1 ref This is the base type of one character in the string. In

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

swMaxTextSize Integer 1 attr Specifies the maximum text size in characters. Note the

<span id="page-269-1"></span>**Table A.105: SwTextProps**

*Note* This meta-class represents the ability to attach with the symbol attribute a symbolic name that is conform

**Table A.106: SymbolProps**

— AUTOSAR CONFIDENTIAL —

to C language requirements to another meta-class, e.g. AtomicSwComponentType, that is a potential

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *[ImplementationProps](#page-243-2)*, *[Referrable](#page-250-3) Attribute Type Mul. Kind Note* – – – – –

subject to a name clash on the level of RTE source code.

each of the aggreated cipher suites) crypto service primitive for the execution of key exchange during the

negotiate the security settings for a network connection defined by the ServiceInstanceToMachineMapping.

handshake phase. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Class* **TlsSecureComProps**

*Class* **TlvDataIdDefinition**

*Base ARObject*

tlvRecord Element

271 of 302

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::SecureCommunication

keyExchange CryptoServicePrimitive \* ref This reference identifies the shared (i.e. applicable for

tlsCipherSuite TlsCryptoCipherSuite \* aggr Collection of supported cipher suites that are used to

<span id="page-270-1"></span>**Table A.107: TlsSecureComProps**

<span id="page-270-2"></span>id PositiveInteger 1 attr This attribute represents the definition of the value of the

tlvArgument [ArgumentDataPrototype](#page-220-0) 0..1 ref This reference assigns a tlvDataId to a given argument of

**Table A.108: TlvDataIdDefinition**

*Note* This meta-class represents the ability to associate a ServiceInterface element with TransformationProps.

5

— AUTOSAR CONFIDENTIAL —

The referenced elements of the Service Interface will be serialized according to the settings defined in

TlvDataId

a ClientServerOperation. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=tlvSubElement

<span id="page-270-0"></span>atp.Status=draft

0..1 ref This reference associates the definition of a TLV data id with a given ApplicationRecordElement.

0..1 ref This reference associates the definition of a TLV data id

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

with a given CppImplementationDataTypeElement.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::SerializationProperties

*Note* Configuration of the Transport Layer Security protocol (TLS).

*Note* This meta-class represents the ability to define the tlvDataId.

*Class* **TransformationPropsToServiceInterfaceElementMapping**

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*

the TransformationProps. **Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

**Tags:** atp.Status=draft

[ApplicationRecord](#page-220-2)

[DataTypeElement](#page-227-1)

[Element](#page-220-2)

tlvSubElement [CppImplementation](#page-227-1)

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

<span id="page-270-3"></span>**Tags:** atp.ManifestKind=ServiceInstanceManifest

*Base ARObject*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *[Referrable](#page-250-3)*, *[SecureComProps](#page-253-2)*

4

event [VariableDataPrototype](#page-272-3) \* ref This represents the reference to one or several events of

field [Field](#page-238-1) \* ref This represents the reference to one or several fields of

method [ClientServerOperation](#page-224-0) \* ref This represents the reference to one or several methods

<span id="page-271-5"></span>tlvDataId [TlvDataIdDefinition](#page-270-1) \* aggr This aggregation represents the collection of tlvDataIds

TransformationProps 0..1 ref This represents the reference to the applicable

**Table A.109: TransformationPropsToServiceInterfaceElementMapping**

atp.recommendedPackage=TransformationPropsToServiceInterfaceMappingSets *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable*

**Table A.110: TransformationPropsToServiceInterfaceElementMappingSet**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment

**Table A.111: TransportLayerProtocolEnum**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::SerializationProperties

one ServiceInterface. **Tags:** atp.Status=draft

one ServiceInterface. **Tags:** atp.Status=draft

of one ServiceInterface. **Tags:** atp.Status=draft

atp.Status=draft

<span id="page-271-2"></span>Serialization properties. **Tags:** atp.Status=draft

defined in the enclosing context. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=tlvDataId

\* aggr Mapping that assigns serialization properties to elements

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-271-6"></span>of a ServiceInterface. **Tags:** atp.Status=draft

*Class* **TransformationPropsToServiceInterfaceElementMapping**

*Class* **TransformationPropsToServiceInterfaceElementMappingSet**

**Tags:** atp.Status=draft

*Element*, *[Referrable](#page-250-3)*

[ServiceInterface](#page-270-0) [ElementMapping](#page-270-0)

*Enumeration* **TransportLayerProtocolEnum**

<span id="page-271-1"></span>tcp Transmission control protocol

<span id="page-271-0"></span>udp User datagram protocol

<span id="page-271-3"></span>mapping [TransformationPropsTo](#page-270-0)

*Literal Description*

272 of 302

*Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

*Note* Collection of TransformationPropsToServiceInterfaceElementMappings.

*Note* This enumeration allows to choose a TCP/IP transport layer protocol.

*Attribute Type Mul. Kind Note*

<span id="page-271-4"></span>transformation Props

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInstanceDeployment *Note* Defines whether the ServiceInterface element (event or method) contributes to the triggering of the

<span id="page-272-1"></span>never ServiceInterface element will be buffered and will not trigger the transmission of the data.

<span id="page-272-0"></span>**Table A.112: UdpCollectionTriggerEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceManifest::ServiceInterfaceDeployment

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-240-0)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-250-3)*, *[ServiceInterfaceDeployment](#page-256-0)*, *UploadablePackageElement*

<span id="page-272-3"></span>**Table A.113: UserDefinedServiceInterfaceDeployment**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *[AutosarDataPrototype](#page-221-5)*, *[DataPrototype](#page-229-0)*, *[Identifiable](#page-240-0)*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.114: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

might lead to a situation where the memory allocation can be avoided.

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

<span id="page-272-4"></span>udp data transmission if data collection is enabled.

<span id="page-272-2"></span>always ServiceInterface element will trigger the transmission of the data.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

*Note* UserDefined configuration settings for a ServiceInterface.

*Attribute Type Mul. Kind Note* – – – – –

**Tags:** atp.ManifestKind=ServiceInstanceManifest

atp.recommendedPackage=ServiceInterfaceDeployments

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Enumeration* **UdpCollectionTriggerEnum**

*Literal Description*

**Tags:** atp.Status=draft

*Class* **UserDefinedServiceInterfaceDeployment**

atp.Status=draft

*Class* **VariableDataPrototype**

executes.

273 of 302

*Referrable*, *[Referrable](#page-250-3)*

*Attribute Type Mul. Kind Note*

<span id="page-273-0"></span>**B History of Specification Items**

<span id="page-273-2"></span>**B.1.1 Added Traceables in 17-10**

[\[SWS\\_CM\\_00114\]](#page-204-3) Registering Getters

[\[SWS\\_CM\\_00116\]](#page-205-3) Registering Setters

[\[SWS\\_CM\\_00119\]](#page-205-5) Update Function

[\[SWS\\_CM\\_00252\]](#page-70-0) [\[SWS\\_CM\\_00253\]](#page-70-1) [\[SWS\\_CM\\_00254\]](#page-71-0) [\[SWS\\_CM\\_00255\]](#page-71-1) [\[SWS\\_CM\\_00256\]](#page-72-0) [\[SWS\\_CM\\_00257\]](#page-81-0) [\[SWS\\_CM\\_00258\]](#page-82-0) [\[SWS\\_CM\\_00259\]](#page-82-1) [\[SWS\\_CM\\_00260\]](#page-83-0) [SWS\_CM\_00262] [SWS\_CM\_00263] [\[SWS\\_CM\\_00264\]](#page-85-0) [\[SWS\\_CM\\_00265\]](#page-86-0)

274 of 302

[\[SWS\\_CM\\_00007\]](#page-196-5) Service skeleton Field class [\[SWS\\_CM\\_00112\]](#page-214-2) Method to get the value of a field [\[SWS\\_CM\\_00113\]](#page-215-3) Method to set the value of a field

**Number Heading**

**according to AUTOSAR Release 17-10**

[\[SWS\\_CM\\_00115\]](#page-204-4) Existence of RegisterGetHandler method

[\[SWS\\_CM\\_00117\]](#page-205-4) Existence of the RegisterSetHandler method

[\[SWS\\_CM\\_00128\]](#page-140-2) Ensuring the existence of valid Field values

[\[SWS\\_CM\\_00182\]](#page-141-4) Event Receive Handler call serialization

[\[SWS\\_CM\\_00266\]](#page-211-2) FilterFunction for incoming event filtering [SWS\_CM\_00427] String Data Type with [baseTypeSize](#page-222-2) of 16

[SWS\_CM\_00428] Element specification typed by String Data Type with [baseTypeSize](#page-222-2) of 16 5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00129\]](#page-141-5) Ensuring existence of SetHandler

[\[SWS\\_CM\\_00132\]](#page-215-4) Existence of getter method [\[SWS\\_CM\\_00133\]](#page-215-5) Existence of the set method

[\[SWS\\_CM\\_00183\]](#page-212-3) Disable service event trigger

[\[SWS\\_CM\\_00120\]](#page-142-4) Provision of an update notification event for a Field

<span id="page-273-1"></span>**B.1 Constraint and Specification Item History of this document**

4

**Number Heading**

[\[SWS\\_CM\\_10268\]](#page-70-4) [\[SWS\\_CM\\_10269\]](#page-71-3) [\[SWS\\_CM\\_10270\]](#page-71-4) [\[SWS\\_CM\\_10271\]](#page-78-4) [\[SWS\\_CM\\_10272\]](#page-78-5) [\[SWS\\_CM\\_10273\]](#page-78-6) [\[SWS\\_CM\\_10274\]](#page-79-0) [\[SWS\\_CM\\_10275\]](#page-79-1) [\[SWS\\_CM\\_10276\]](#page-79-2) [\[SWS\\_CM\\_10277\]](#page-79-3) [\[SWS\\_CM\\_10278\]](#page-79-4) [\[SWS\\_CM\\_10279\]](#page-81-2) [\[SWS\\_CM\\_10280\]](#page-82-3) [\[SWS\\_CM\\_10281\]](#page-82-4) [\[SWS\\_CM\\_10282\]](#page-85-3) [\[SWS\\_CM\\_10283\]](#page-86-3) [\[SWS\\_CM\\_10284\]](#page-86-4)

[\[SWS\\_CM\\_01031\]](#page-146-1) Service fields namespace

[\[SWS\\_CM\\_10285\]](#page-77-6) Responsibility of proper string encoding [SWS\_CM\_10286] Encoding mismatch in input configurations

[\[SWS\\_CM\\_10289\]](#page-48-3) Source of a SOME/IP event message [\[SWS\\_CM\\_10290\]](#page-48-4) Destination of a SOME/IP event message [\[SWS\\_CM\\_10291\]](#page-49-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10299\]](#page-51-5) Source of a SOME/IP request message [\[SWS\\_CM\\_10300\]](#page-51-6) Destination of a SOME/IP request message [\[SWS\\_CM\\_10301\]](#page-52-0) Content of the SOME/IP request message

[\[SWS\\_CM\\_10293\]](#page-50-0) Identifying the right event [\[SWS\\_CM\\_10294\]](#page-50-1) Deserializing the payload [\[SWS\\_CM\\_10295\]](#page-51-1) Store the received event data

[\[SWS\\_CM\\_10296\]](#page-51-2) Invoke receive handler

[\[SWS\\_CM\\_10303\]](#page-53-1) Identifying the right method

275 of 302

[\[SWS\\_CM\\_10287\]](#page-48-1) Conditions for sending of a SOME/IP event message

[\[SWS\\_CM\\_10292\]](#page-49-1) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10297\]](#page-51-3) Conditions for sending of a SOME/IP request message

[\[SWS\\_CM\\_10302\]](#page-53-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10298\]](#page-51-4) Transport protocol for sending of a SOME/IP request message

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10288\]](#page-48-2) Transport protocol for sending of a SOME/IP event message

4

[\[SWS\\_CM\\_10308\]](#page-54-4) Conditions for sending of a SOME/IP response message

[\[SWS\\_CM\\_10313\]](#page-56-0) Checks for a received SOME/IP response message

[\[SWS\\_CM\\_10319\]](#page-59-1) Conditions for sending of a SOME/IP event message

[\[SWS\\_CM\\_10324\]](#page-61-1) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10329\]](#page-62-6) Conditions for sending of a SOME/IP request message

[\[SWS\\_CM\\_10334\]](#page-63-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10338\]](#page-64-3) Invoke the registered set/get handlers - event driven

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10339\]](#page-65-0) Invoke the registered set/get handlers - polling

[\[SWS\\_CM\\_10330\]](#page-62-3) Transport protocol for sending of a SOME/IP request message

[\[SWS\\_CM\\_10320\]](#page-60-1) Transport protocol for sending of a SOME/IP event message

[\[SWS\\_CM\\_10316\]](#page-58-0) Deserializing the payload - response mesages

[\[SWS\\_CM\\_10309\]](#page-54-5) Transport protocol for sending of a SOME/IP response message

**Number Heading**

[\[SWS\\_CM\\_10304\]](#page-54-0) Deserializing the payload

[\[SWS\\_CM\\_10314\]](#page-57-0) Identifying the right method [\[SWS\\_CM\\_10315\]](#page-57-1) Discarding orphaned responses

[\[SWS\\_CM\\_10317\]](#page-59-2) Making the Future ready

[\[SWS\\_CM\\_10325\]](#page-61-0) Identifying the right event [\[SWS\\_CM\\_10326\]](#page-61-2) Deserializing the payload [\[SWS\\_CM\\_10327\]](#page-62-1) Store the received event data

[\[SWS\\_CM\\_10328\]](#page-62-2) Invoke receive handler

[\[SWS\\_CM\\_10335\]](#page-64-0) Identifying the right method [\[SWS\\_CM\\_10336\]](#page-64-1) Deserializing the payload

276 of 302

[\[SWS\\_CM\\_10337\]](#page-64-2) Store the received method data

[\[SWS\\_CM\\_10318\]](#page-59-3) Invoke the notification function

[\[SWS\\_CM\\_10321\]](#page-60-2) Source of a SOME/IP event message [\[SWS\\_CM\\_10322\]](#page-60-3) Destination of a SOME/IP event message [\[SWS\\_CM\\_10323\]](#page-60-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10331\]](#page-62-4) Source of a SOME/IP request message [\[SWS\\_CM\\_10332\]](#page-62-5) Destination of a SOME/IP request message [\[SWS\\_CM\\_10333\]](#page-62-0) Content of the SOME/IP request message

[\[SWS\\_CM\\_10305\]](#page-54-1) Store the received method data [\[SWS\\_CM\\_10306\]](#page-54-2) Invoke the method - event driven [\[SWS\\_CM\\_10307\]](#page-54-3) Invoke the method - polling

[\[SWS\\_CM\\_10310\]](#page-54-6) Source of a SOME/IP response message [\[SWS\\_CM\\_10311\]](#page-55-1) Destination of a SOME/IP response message [\[SWS\\_CM\\_10312\]](#page-55-0) Content of the SOME/IP response message

4

[\[SWS\\_CM\\_10340\]](#page-65-1) Conditions for sending of a SOME/IP response message

[\[SWS\\_CM\\_10345\]](#page-66-1) Checks for a received SOME/IP response message

[SWS\_CM\_10352] Definition of ServiceNotAvailableException [SWS\_CM\_10353] Use of ServiceNotAvailableException [SWS\_CM\_10354] Definition of ApplicationErrorException [SWS\_CM\_10355] Use of ApplicationErrorException

[\[SWS\\_CM\\_10357\]](#page-57-2) Distinguishing errors from normal responses

[SWS\_CM\_10359] Deserializing the payload - error response mesages

[\[SWS\\_CM\\_10362\]](#page-204-2) Raising checked exceptions for application errors

[\[SWS\\_CM\\_90103\]](#page-131-1) TLS secure channel for methods using reliable transport [\[SWS\\_CM\\_90104\]](#page-132-0) DTLS secure channel for methods using unreliable transport

[\[SWS\\_CM\\_90105\]](#page-132-1) TLS secure channel for events using reliable transport [\[SWS\\_CM\\_90106\]](#page-132-2) DTLS secure channel for events using unreliable transport

[\[SWS\\_CM\\_10358\]](#page-58-1) Identifying the right application error

[\[SWS\\_CM\\_10371\]](#page-142-2) Context of thrown checked exceptions

[\[SWS\\_CM\\_90101\]](#page-130-2) Secure channel creation [\[SWS\\_CM\\_90102\]](#page-131-0) Using secure channels

[\[SWS\\_CM\\_90107\]](#page-132-3) TLS secure channel for fields

[\[SWS\\_CM\\_90108\]](#page-134-0) SecOC secure channel for methods [\[SWS\\_CM\\_90109\]](#page-135-0) SecOC secure channel for events [\[SWS\\_CM\\_90110\]](#page-135-1) SecOC secure channel for fields

[\[SWS\\_CM\\_10361\]](#page-69-1)

[\[SWS\\_CM\\_11262\]](#page-68-2) [\[SWS\\_CM\\_11263\]](#page-68-3)

[\[SWS\\_CM\\_90401\]](#page-33-1)

277 of 302

[SWS\_CM\_10356] Definition of sub-classes of ApplicationErrorException

[\[SWS\\_CM\\_10370\]](#page-148-3) Data Type definitions for Application Errors in Common header file

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10342\]](#page-65-3) Source of a SOME/IP response message [\[SWS\\_CM\\_10343\]](#page-65-4) Destination of a SOME/IP response message [\[SWS\\_CM\\_10344\]](#page-65-5) Content of the SOME/IP response message

[\[SWS\\_CM\\_10346\]](#page-66-0) Identifying the right method [\[SWS\\_CM\\_10347\]](#page-67-5) Discarding orphaned responses

[\[SWS\\_CM\\_10348\]](#page-67-6) Deserializing the payload [\[SWS\\_CM\\_10349\]](#page-67-7) Making the Future ready

[\[SWS\\_CM\\_10350\]](#page-67-8) Invoke the notification function [SWS\_CM\_10351] Service application errors

[\[SWS\\_CM\\_10341\]](#page-65-2) Transport protocol for sending of a SOME/IP response message

**Number Heading**

4

**Table B.1: Added Traceables in 17-10**

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Number Heading**

[\[SWS\\_CM\\_90420\]](#page-157-3) E2ECheckStatus of a sample

[\[SWS\\_CM\\_90422\]](#page-194-0) ara::com:state\_machine::State

[SWS\_CM\_90425] Namespace of Sample Pointer

[SWS\_CM\_90432] Functionality of Sample Pointer

[\[SWS\\_CM\\_90423\]](#page-195-0) E2EResult

[\[SWS\\_CM\\_90430\]](#page-33-2) [\[SWS\\_CM\\_90431\]](#page-37-7)

278 of 302

[\[SWS\\_CM\\_90424\]](#page-211-3) Provide E2E Result

<span id="page-277-0"></span>**B.1.2 Changed Traceables in 17-10**

**Number Heading**

[\[SWS\\_CM\\_90421\]](#page-193-4) ara::com:state\_machine::E2E check status

[\[SWS\\_CM\\_00122\]](#page-205-2) Find service with immediately returned request

[\[SWS\\_CM\\_00123\]](#page-206-0) Find service with handler registration

[SWS\_CM\_00171] Receive a service event using polling

[\[SWS\\_CM\\_00124\]](#page-141-2) Find service handler behavior

[\[SWS\\_CM\\_90402\]](#page-32-1) [\[SWS\\_CM\\_90403\]](#page-34-1) [\[SWS\\_CM\\_90404\]](#page-34-2) [\[SWS\\_CM\\_90405\]](#page-34-3) [\[SWS\\_CM\\_90406\]](#page-34-4) [\[SWS\\_CM\\_90407\]](#page-36-4) [\[SWS\\_CM\\_90408\]](#page-36-5) [\[SWS\\_CM\\_90409\]](#page-36-2) [\[SWS\\_CM\\_90410\]](#page-36-6) [\[SWS\\_CM\\_90411\]](#page-36-7) [\[SWS\\_CM\\_90412\]](#page-36-8) [\[SWS\\_CM\\_90413\]](#page-36-9) [\[SWS\\_CM\\_90414\]](#page-36-3) [\[SWS\\_CM\\_90415\]](#page-36-11) [\[SWS\\_CM\\_90416\]](#page-36-10) [\[SWS\\_CM\\_90417\]](#page-37-4) [\[SWS\\_CM\\_90418\]](#page-37-5) [\[SWS\\_CM\\_90419\]](#page-37-6)

4

**Number Heading**

[\[SWS\\_CM\\_00181\]](#page-212-2) Enable service event trigger

[\[SWS\\_CM\\_00300\]](#page-155-2) Event Cache Update Policy [\[SWS\\_CM\\_00302\]](#page-152-0) Instance Identifier Class [\[SWS\\_CM\\_00303\]](#page-153-0) Find Service Handle [\[SWS\\_CM\\_00304\]](#page-154-0) Service Handle Container [SWS\_CM\_00305] Find Service Handler

[\[SWS\\_CM\\_00308\]](#page-157-0) Sample Allocatee Pointer [\[SWS\\_CM\\_00309\]](#page-157-2) Event Receive Handler [\[SWS\\_CM\\_00310\]](#page-158-1) Subscription State [\[SWS\\_CM\\_00312\]](#page-153-1) Handle Type Class

[\[SWS\\_CM\\_00409\]](#page-186-0) Associative Map Data Type

[\[SWS\\_CM\\_00306\]](#page-156-0) Sample Pointer [\[SWS\\_CM\\_00307\]](#page-157-1) Sample Container

[\[SWS\\_CM\\_10242\]](#page-78-3) UTF-8 Strings [SWS\_CM\_10243] UTF-16 Strings

[\[SWS\\_CM\\_10245\]](#page-80-0) Serialization of strings [\[SWS\\_CM\\_10247\]](#page-80-1) Deserialization of strings

[\[SWS\\_CM\\_10017\]](#page-68-5) [\[SWS\\_CM\\_10034\]](#page-67-1) [\[SWS\\_CM\\_10059\]](#page-78-1)

[\[SWS\\_CM\\_10252\]](#page-70-3) [\[SWS\\_CM\\_10253\]](#page-71-2) [\[SWS\\_CM\\_10256\]](#page-81-1) [\[SWS\\_CM\\_10257\]](#page-83-5) [\[SWS\\_CM\\_10258\]](#page-82-2)

279 of 302

[\[SWS\\_CM\\_00195\]](#page-213-2) Retrieving results of the method call [\[SWS\\_CM\\_00202\]](#page-40-0) SOME/IP FindService message [\[SWS\\_CM\\_00203\]](#page-41-0) SOME/IP OfferService message

[\[SWS\\_CM\\_00205\]](#page-43-0) SOME/IP SubscribeEventgroup message [\[SWS\\_CM\\_00206\]](#page-44-0) SOME/IP SubscribeEventgroupAck message

[SWS\_CM\_00346] Promise::set\_value, forwarding reference version

[SWS\_CM\_00420] Element specification typed by String Data Type with [baseTypeSize](#page-222-2) of 8

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[SWS\_CM\_01016] Data Type definitions for AUTOSAR Data Types in Common header file

[\[SWS\\_CM\\_00406\]](#page-181-0) String Data Type with [baseTypeSize](#page-222-2) of 8

[\[SWS\\_CM\\_01010\]](#page-151-2) Service Identifier and Service Version Classes

[\[SWS\\_CM\\_01019\]](#page-149-1) Data Type declarations in Types header file

4

**Table B.2: Changed Traceables in 17-10**

**Table B.3: Deleted Traceables in 17-10**

<span id="page-279-1"></span>**B.2 Constraint and Specification Item History of this document**

[\[SWS\\_CM\\_00313\]](#page-210-1) Call SubscriptionStateChangeHandler with kSubscriptionPending

[SWS\_CM\_00451] Namespace specification for an ImplementationDataType of category VEC-

5

— AUTOSAR CONFIDENTIAL —

Accessing optional record elements inside a Structure Implementation

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Data Type that are serialized with the Tag-Length-Value principle.

[\[SWS\\_CM\\_00314\]](#page-210-2) Call SubscriptionStateChangeHandler with kSubscribed

**Number Heading**

<span id="page-279-0"></span>**B.1.3 Deleted Traceables in 17-10**

[SWS\_CM\_01003] Inclusion protection

<span id="page-279-2"></span>**B.2.1 Added Traceables in 18-03**

[\[SWS\\_CM\\_00008\]](#page-197-3) Service proxy Field class

[\[SWS\\_CM\\_00316\]](#page-209-3) Query Subscription State

[SWS\_CM\_00412] Union Data Type

[\[SWS\\_CM\\_00449\]](#page-180-0) Variant Data Type

[\[SWS\\_CM\\_01032\]](#page-179-0)

280 of 302

[\[SWS\\_CM\\_00383\]](#page-155-1) Extended Find Service Handler

TOR

[\[SWS\\_CM\\_00172\]](#page-210-4) Method to update the event cache [\[SWS\\_CM\\_00173\]](#page-211-0) Method to get the cached samples [\[SWS\\_CM\\_00174\]](#page-211-1) Method to clean-up the event cache

[\[SWS\\_CM\\_00315\]](#page-210-3) Re-establishing an active subscription

[SWS\_CM\_00417] Element specification typed by Union [SWS\_CM\_00448] Element specification typed by Variant

[\[SWS\\_CM\\_00450\]](#page-185-0) Maximum size of allocated vector memory

**Number Heading**

**Number Heading**

[\[SWS\\_CM\\_10262\]](#page-85-2) Insertion of an associative map length field [\[SWS\\_CM\\_10264\]](#page-86-1) Size of the associative map length field [\[SWS\\_CM\\_10267\]](#page-86-2) Insertion of an associative map length field

**according to AUTOSAR Release 18-03**

[\[SWS\\_CM\\_10260\]](#page-67-3)

4

[SWS\_CM\_01045] Every record element inside a struct that contains at least one optional record

[SWS\_CM\_01047] Every record element shall have a wire type assigned when the optionality is used for at least one record element inside the struct. [SWS\_CM\_01048] Every record element shall have a tag assigned when the optionality is used for at least one record element inside the struct. [SWS\_CM\_01049] The tlvDataIds shall be synchronized between the interacting proxy and

element shall be serialized based on the Tag-Length-Value principle.

Regarding the definition of tlvDataId see [TPS\_MANI\_01097] and [con-

Data Type definitions for AUTOSAR Data Types in Implementation Types

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Number Heading**

[SWS\_CM\_01044]

[\[SWS\\_CM\\_01046\]](#page-73-0)

[SWS\_CM\_10040] [\[SWS\\_CM\\_10235\]](#page-83-4)

[\[SWS\\_CM\\_10374\]](#page-149-3)

281 of 302

[SWS\_CM\_01033] Optional Class Template [SWS\_CM\_01034] Optional default constructor [SWS\_CM\_01035] Optional move constructor [SWS\_CM\_01036] Optional copy constructor

[SWS\_CM\_01037] Optional destructor

[SWS\_CM\_01042] Optional bool operator [SWS\_CM\_01043] Optional reset function

[\[SWS\\_CM\\_01050\]](#page-159-1) Variant Class Template [\[SWS\\_CM\\_01051\]](#page-160-0) Variant default constructor [\[SWS\\_CM\\_01052\]](#page-160-1) Variant move constructor [\[SWS\\_CM\\_01053\]](#page-161-0) Variant copy constructor

[\[SWS\\_CM\\_01054\]](#page-161-1) Variant destructor

[SWS\_CM\_10244] UTF-16LE Strings

[SWS\_CM\_01038] Optional move assignment operator

[SWS\_CM\_01039] Optional default copy assignment operator [SWS\_CM\_01040] Optional function to get contained value

str\_1532] for details.

skeleton instances.

[\[SWS\\_CM\\_01055\]](#page-161-2) Variant move assignment operator

[\[SWS\\_CM\\_01056\]](#page-161-3) Variant default copy assignment operator

[\[SWS\\_CM\\_10372\]](#page-147-3) Inclusion of Implementation Types header files [\[SWS\\_CM\\_10373\]](#page-149-2) Implementation Types header files existence

[\[SWS\\_CM\\_10375\]](#page-149-4) Implementation Types header file namespace

header files

[\[SWS\\_CM\\_01057\]](#page-162-0) Variant function to return the zero-based index of the alternative

5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_01058\]](#page-162-1) Variant function to check if the Variant is in invalid state

[SWS\_CM\_01041] Optional function to check availability of contained value

4

**Number Heading**

[\[SWS\\_CM\\_10389\]](#page-46-4)

[\[SWS\\_CM\\_10390\]](#page-47-0)

[\[SWS\\_CM\\_11000\]](#page-90-4)

[\[SWS\\_CM\\_11003\]](#page-91-1)

[\[SWS\\_CM\\_11004\]](#page-93-0)

[\[SWS\\_CM\\_11007\]](#page-95-1)

[\[SWS\\_CM\\_11008\]](#page-95-2)

282 of 302

[\[SWS\\_CM\\_10376\]](#page-191-2) Skip [CompuScale](#page-225-2)s with non-point range

[\[SWS\\_CM\\_10377\]](#page-42-0) Sending SOME/IP SubscribeEventgroup messages - initial [\[SWS\\_CM\\_10378\]](#page-45-0) Sending SOME/IP StopSubscribeEventgroup messages

[\[SWS\\_CM\\_10381\]](#page-43-1) Sending SOME/IP SubscribeEventgroup messages - renewal

[\[SWS\\_CM\\_10388\]](#page-46-3) Enabling of data accumulation for UDP data transmission

[stance](#page-251-1) for transmission over UDP

[\[SWS\\_CM\\_11002\]](#page-91-0) Assigning a DDS DomainParticipant to a Service Instance

[\[SWS\\_CM\\_11009\]](#page-95-3) Discovering remote Service Instances through DDS DomainParticipants

[\[SWS\\_CM\\_11012\]](#page-97-1) Binding a BuiltinParticipantListener to a DDS DomainParticipant

[\[SWS\\_CM\\_11014\]](#page-98-2) Unbinding a BuiltinParticipantListener from a DDS DomainParticipant

5

— AUTOSAR CONFIDENTIAL —

USER\_DATA QoS Policy

[\[SWS\\_CM\\_10382\]](#page-141-3) Calling stop find service for already stopped finds

[\[SWS\\_CM\\_10384\]](#page-38-0) Change of Service Interface Deployment [\[SWS\\_CM\\_10385\]](#page-38-1) Change of Service Instance Deployment

[\[SWS\\_CM\\_10387\]](#page-46-2) Data accumulation for UDP data transmission

transmission over UDP

[\[SWS\\_CM\\_10386\]](#page-38-2) Change of Network Configuration

[\[SWS\\_CM\\_11001\]](#page-90-2) Mapping of OfferService method

ceInterface

[\[SWS\\_CM\\_11005\]](#page-94-0) Mapping of StopOfferService method [\[SWS\\_CM\\_11006\]](#page-95-0) Mapping of FindService method

tions

tions

[\[SWS\\_CM\\_11010\]](#page-96-0) Mapping of StartFindService method [\[SWS\\_CM\\_11011\]](#page-97-0) Defining a DDS BuiltinParticipantListener

[\[SWS\\_CM\\_11013\]](#page-98-1) Mapping of StopFindService method

[\[SWS\\_CM\\_11015\]](#page-98-3) Mapping Events to DDS Topics [\[SWS\\_CM\\_11016\]](#page-99-1) DDS Topic datatype definition [\[SWS\\_CM\\_11017\]](#page-99-2) Mapping of Send method

[\[SWS\\_CM\\_10379\]](#page-50-2) Silently discarding SOME/IP event messages for unsubscribed events [\[SWS\\_CM\\_10380\]](#page-61-3) Silently discarding SOME/IP event messages for unsubscribed events

Configuration of a data accumulation on a [ProvidedServiceInstance](#page-248-2) for

Configuration of a data accumulation on a [RequiredSomeipServiceIn-](#page-251-1)

Assigning a DDS Topic and a DDS DataWriter to every Event in the Servi-

Adding Service and Service Instance IDs to the DDS Domain Participant's

Finding a DDS DomainParticipant suitable for performing client-side opera-

Creating a DDS DomainParticipant suitable for performing client-side opera-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

4

**Number Heading**

[\[SWS\\_CM\\_11041\]](#page-126-1) [\[SWS\\_CM\\_11042\]](#page-126-3) [\[SWS\\_CM\\_11043\]](#page-127-0)

[\[SWS\\_CM\\_11048\]](#page-127-4)

[\[SWS\\_CM\\_90433\]](#page-32-2)

283 of 302

[\[SWS\\_CM\\_11018\]](#page-99-0) Mapping of Subscribe method

[\[SWS\\_CM\\_11023\]](#page-101-2) Mapping of Update method

[\[SWS\\_CM\\_11020\]](#page-100-1) Defining a DDS DataReaderListener [\[SWS\\_CM\\_11021\]](#page-101-0) Mapping of Unsubscribe method

[\[SWS\\_CM\\_11022\]](#page-101-1) Mapping of GetSubscriptionState method

[\[SWS\\_CM\\_11024\]](#page-101-3) Mapping of GetCachedSamples method [\[SWS\\_CM\\_11025\]](#page-102-0) Mapping of SetReceiveHandler method [\[SWS\\_CM\\_11026\]](#page-102-1) Mapping of UnsetReceiveHandler method

[\[SWS\\_CM\\_11027\]](#page-103-0) Mapping of SetSubscriptionStateHandler method [\[SWS\\_CM\\_11028\]](#page-103-1) Mapping of UnsetSubscriptionStateHandler method

[\[SWS\\_CM\\_11044\]](#page-127-1) Serialization of Strings of [baseTypeSize](#page-222-2) 8 [SWS\_CM\_11045] Serialization of Strings of [baseTypeSize](#page-222-2) 16

[\[SWS\\_CM\\_90434\]](#page-203-2) Provision of a Fire and Forget method [\[SWS\\_CM\\_90435\]](#page-214-3) Initiate a Fire and Forget method call

[\[SWS\\_CM\\_90001\]](#page-128-4) Restrictions on executing methods [\[SWS\\_CM\\_90002\]](#page-129-0) Restrictions on sending events [\[SWS\\_CM\\_90003\]](#page-129-1) Restrictions on receiving events

[\[SWS\\_CM\\_90438\]](#page-202-2) Allocating data for event transfer

[\[SWS\\_CM\\_11046\]](#page-127-2) Serialization of [ImplementationDataType](#page-241-1) of [category](#page-241-0) VECTOR [\[SWS\\_CM\\_11047\]](#page-127-3) Serialization of [ImplementationDataType](#page-241-1) of [category](#page-241-0) ARRAY

[\[SWS\\_CM\\_90004\]](#page-128-5) Process separation of network and language binding for access control

[\[SWS\\_CM\\_90436\]](#page-142-5) No checked exceptions thrown for Fire and Forget method calls [\[SWS\\_CM\\_90437\]](#page-202-1) Send event where Communication Management is responsible for the data

**Table B.4: Added Traceables in 18-03**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_11019\]](#page-100-0) Creating a DDS DataReader for event subscription

<span id="page-283-0"></span>**B.2.2 Changed Traceables in 18-03**

[\[SWS\\_CM\\_00002\]](#page-196-1) Service skeleton class

[\[SWS\\_CM\\_00004\]](#page-196-2) Service proxy class

[\[SWS\\_CM\\_00003\]](#page-196-4) Service skeleton Event class

[\[SWS\\_CM\\_00120\]](#page-142-4) Provision of an update notification event for a Field

[\[SWS\\_CM\\_00162\]](#page-201-3) Send event where application is responsible for the data

[\[SWS\\_CM\\_00201\]](#page-39-2) Start of service discovery protocol on Server side

[\[SWS\\_CM\\_00205\]](#page-43-0) Content of SOME/IP SubscribeEventgroup message

[\[SWS\\_CM\\_00207\]](#page-46-1) Content of SOME/IP StopSubscribeEventgroup message

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00206\]](#page-44-0) SOME/IP SubscribeEventgroupAck message

[\[SWS\\_CM\\_00208\]](#page-45-1) SOME/IP SubscribeEventgroupNack message [\[SWS\\_CM\\_00209\]](#page-40-1) Start of service discovery protocol on Client side

[\[SWS\\_CM\\_00123\]](#page-206-0) Find service with handler registration

[\[SWS\\_CM\\_00141\]](#page-209-1) Method to subscribe to a service event

[\[SWS\\_CM\\_00124\]](#page-141-2) Find service handler behavior

[\[SWS\\_CM\\_00202\]](#page-40-0) SOME/IP FindService message [\[SWS\\_CM\\_00203\]](#page-41-0) SOME/IP OfferService message [\[SWS\\_CM\\_00204\]](#page-42-1) SOME/IP StopOffer message

[\[SWS\\_CM\\_00302\]](#page-152-0) Instance Identifier Class [\[SWS\\_CM\\_00303\]](#page-153-0) Find Service Handle [\[SWS\\_CM\\_00306\]](#page-156-0) Sample Pointer

[\[SWS\\_CM\\_00005\]](#page-196-3) Service proxy Event class [\[SWS\\_CM\\_00006\]](#page-197-2) Service proxy Method class [\[SWS\\_CM\\_00007\]](#page-196-5) Service skeleton Field class [\[SWS\\_CM\\_00102\]](#page-139-3) Uniqueness of offered service

**Number Heading**

[\[SWS\\_CM\\_00252\]](#page-70-0) [\[SWS\\_CM\\_00253\]](#page-70-1) [\[SWS\\_CM\\_00254\]](#page-71-0) [\[SWS\\_CM\\_00255\]](#page-71-1) [\[SWS\\_CM\\_00256\]](#page-72-0) [\[SWS\\_CM\\_00257\]](#page-81-0) [\[SWS\\_CM\\_00258\]](#page-82-0) [\[SWS\\_CM\\_00259\]](#page-82-1) [\[SWS\\_CM\\_00260\]](#page-83-0) [SWS\_CM\_00262] [SWS\_CM\_00263] [\[SWS\\_CM\\_00264\]](#page-85-0) [\[SWS\\_CM\\_00265\]](#page-86-0)

284 of 302

4

**Number Heading**

[\[SWS\\_CM\\_00310\]](#page-158-1) Subscription State

[\[SWS\\_CM\\_00312\]](#page-153-1) Handle Type Class

[\[SWS\\_CM\\_00402\]](#page-173-1) Primitive Data Type

[\[SWS\\_CM\\_00405\]](#page-177-0) Structure Data Type

[\[SWS\\_CM\\_00311\]](#page-158-2) Subscription State Changed Handler

[\[SWS\\_CM\\_00400\]](#page-173-0) Naming of data types by short name [SWS\_CM\_00401] Naming of data types by symbol

[\[SWS\\_CM\\_00403\]](#page-174-0) Array Data Type with one dimension

[\[SWS\\_CM\\_00407\]](#page-183-0) Vector Data Type with one dimension

[\[SWS\\_CM\\_00409\]](#page-186-0) Associative Map Data Type [\[SWS\\_CM\\_00410\]](#page-190-0) Data Type redefinition

[\[SWS\\_CM\\_00411\]](#page-170-0) Avoid Data Type redeclaration

[\[SWS\\_CM\\_00421\]](#page-170-1) Provide data type definitions [SWS\_CM\_00422] Reject data type definitions

[\[SWS\\_CM\\_00423\]](#page-169-1) Data Type Mapping [\[SWS\\_CM\\_00424\]](#page-190-1) Enumeration Data Type [\[SWS\\_CM\\_00425\]](#page-191-0) Definition of enumerators

[\[SWS\\_CM\\_00404\]](#page-175-0) Array Data Type with more than one dimension

[\[SWS\\_CM\\_00408\]](#page-184-0) Vector Data Type with more than one dimension

[\[SWS\\_CM\\_00426\]](#page-191-1) Reject incomplete [Enumeration Data Type](#page-172-0)s [SWS\_CM\_00427] String Data Type with [baseTypeSize](#page-222-2) of 16

[\[SWS\\_CM\\_01010\]](#page-151-2) Service Identifier and Service Version Classes

[\[SWS\\_CM\\_01017\]](#page-148-2) Service Identifier Type definitions in Common header file

[\[SWS\\_CM\\_01005\]](#page-145-0) Namespace of Service header files [\[SWS\\_CM\\_01008\]](#page-148-4) Common header file namespace

[\[SWS\\_CM\\_01015\]](#page-146-0) Service methods namespace

[\[SWS\\_CM\\_01031\]](#page-146-1) Service fields namespace

[\[SWS\\_CM\\_01020\]](#page-144-6) Folder structure

285 of 302

[\[SWS\\_CM\\_00414\]](#page-177-1) Element specification typed by Implementation Data Type

[SWS\_CM\_00420] Element specification typed by String Data Type with [baseTypeSize](#page-222-2) of 8

[SWS\_CM\_00428] Element specification typed by String Data Type with [baseTypeSize](#page-222-2) of 16

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00406\]](#page-181-0) String Data Type with [baseTypeSize](#page-222-2) of 8

[SWS\_CM\_00413] Element specification typed by Base Type

[SWS\_CM\_00415] Element specification typed by Array [SWS\_CM\_00416] Element specification typed by Structure [SWS\_CM\_00418] Element specification typed by Vector [SWS\_CM\_00419] Element specification typed by Map

4

**Number Heading**

[\[SWS\\_CM\\_10242\]](#page-78-3) UTF-8 Strings [SWS\_CM\_10243] UTF-16BE Strings [\[SWS\\_CM\\_10245\]](#page-80-0) Serialization of strings [\[SWS\\_CM\\_10247\]](#page-80-1) Deserialization of strings

[\[SWS\\_CM\\_10261\]](#page-85-1) Serialization of an associative map

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10248\]](#page-77-5) [\[SWS\\_CM\\_10252\]](#page-70-3) [\[SWS\\_CM\\_10253\]](#page-71-2) [\[SWS\\_CM\\_10256\]](#page-81-1) [\[SWS\\_CM\\_10257\]](#page-83-5) [\[SWS\\_CM\\_10258\]](#page-82-2) [\[SWS\\_CM\\_10259\]](#page-67-2) [\[SWS\\_CM\\_10260\]](#page-67-3)

286 of 302

[\[SWS\\_CM\\_10013\]](#page-39-4) [\[SWS\\_CM\\_10016\]](#page-68-4) [\[SWS\\_CM\\_10017\]](#page-68-5) [\[SWS\\_CM\\_10034\]](#page-67-1) [\[SWS\\_CM\\_10036\]](#page-69-0) [\[SWS\\_CM\\_10037\]](#page-68-0) [\[SWS\\_CM\\_10042\]](#page-70-2) [\[SWS\\_CM\\_10053\]](#page-77-0) [\[SWS\\_CM\\_10054\]](#page-77-1) [\[SWS\\_CM\\_10055\]](#page-77-2) [\[SWS\\_CM\\_10056\]](#page-77-3) [\[SWS\\_CM\\_10057\]](#page-77-4) [\[SWS\\_CM\\_10058\]](#page-78-0) [\[SWS\\_CM\\_10059\]](#page-78-1) [\[SWS\\_CM\\_10060\]](#page-78-2) [\[SWS\\_CM\\_10070\]](#page-84-0) [\[SWS\\_CM\\_10072\]](#page-84-1) [\[SWS\\_CM\\_10076\]](#page-83-1) [\[SWS\\_CM\\_10169\]](#page-67-4) [\[SWS\\_CM\\_10172\]](#page-39-5) [\[SWS\\_CM\\_10218\]](#page-72-1) [\[SWS\\_CM\\_10219\]](#page-72-2) [\[SWS\\_CM\\_10222\]](#page-83-2) [\[SWS\\_CM\\_10234\]](#page-83-3)

4

[\[SWS\\_CM\\_10266\]](#page-87-2) Applicability of mandatory padding after variable length data elements

**Number Heading**

[\[SWS\\_CM\\_10268\]](#page-70-4) [\[SWS\\_CM\\_10269\]](#page-71-3) [\[SWS\\_CM\\_10270\]](#page-71-4) [\[SWS\\_CM\\_10271\]](#page-78-4) [\[SWS\\_CM\\_10272\]](#page-78-5) [\[SWS\\_CM\\_10273\]](#page-78-6) [\[SWS\\_CM\\_10274\]](#page-79-0) [\[SWS\\_CM\\_10275\]](#page-79-1) [\[SWS\\_CM\\_10276\]](#page-79-2) [\[SWS\\_CM\\_10277\]](#page-79-3) [\[SWS\\_CM\\_10278\]](#page-79-4) [\[SWS\\_CM\\_10279\]](#page-81-2) [\[SWS\\_CM\\_10280\]](#page-82-3) [\[SWS\\_CM\\_10281\]](#page-82-4) [\[SWS\\_CM\\_10282\]](#page-85-3) [\[SWS\\_CM\\_10283\]](#page-86-3) [\[SWS\\_CM\\_10284\]](#page-86-4)

[\[SWS\\_CM\\_10262\]](#page-85-2) Insertion of an associative map length field [\[SWS\\_CM\\_10264\]](#page-86-1) Size of the associative map length field [\[SWS\\_CM\\_10265\]](#page-87-1) Serialization of associative map elements

[\[SWS\\_CM\\_10267\]](#page-86-2) Insertion of an associative map length field

[\[SWS\\_CM\\_10285\]](#page-77-6) Responsibility of proper string encoding [SWS\_CM\_10286] Encoding mismatch in input configurations

[\[SWS\\_CM\\_10289\]](#page-48-3) Source of a SOME/IP event message [\[SWS\\_CM\\_10290\]](#page-48-4) Destination of a SOME/IP event message [\[SWS\\_CM\\_10291\]](#page-49-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10299\]](#page-51-5) Source of a SOME/IP request message

[\[SWS\\_CM\\_10293\]](#page-50-0) Identifying the right event [\[SWS\\_CM\\_10294\]](#page-50-1) Deserializing the payload [\[SWS\\_CM\\_10295\]](#page-51-1) Store the received event data

[\[SWS\\_CM\\_10296\]](#page-51-2) Invoke receive handler

287 of 302

[\[SWS\\_CM\\_10287\]](#page-48-1) Conditions for sending of a SOME/IP event message

[\[SWS\\_CM\\_10292\]](#page-49-1) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10297\]](#page-51-3) Conditions for sending of a SOME/IP request message

[\[SWS\\_CM\\_10298\]](#page-51-4) Transport protocol for sending of a SOME/IP request message

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10288\]](#page-48-2) Transport protocol for sending of a SOME/IP event message

4

[\[SWS\\_CM\\_10300\]](#page-51-6) Destination of a SOME/IP request message [\[SWS\\_CM\\_10301\]](#page-52-0) Content of the SOME/IP request message

[\[SWS\\_CM\\_10310\]](#page-54-6) Source of a SOME/IP response message [\[SWS\\_CM\\_10311\]](#page-55-1) Destination of a SOME/IP response message [\[SWS\\_CM\\_10312\]](#page-55-0) Content of the SOME/IP response message

[\[SWS\\_CM\\_10303\]](#page-53-1) Identifying the right method [\[SWS\\_CM\\_10304\]](#page-54-0) Deserializing the payload

[\[SWS\\_CM\\_10314\]](#page-57-0) Identifying the right method [\[SWS\\_CM\\_10315\]](#page-57-1) Discarding orphaned responses

[\[SWS\\_CM\\_10317\]](#page-59-2) Making the Future ready

[\[SWS\\_CM\\_10325\]](#page-61-0) Identifying the right event [\[SWS\\_CM\\_10326\]](#page-61-2) Deserializing the payload [\[SWS\\_CM\\_10327\]](#page-62-1) Store the received event data

[\[SWS\\_CM\\_10328\]](#page-62-2) Invoke receive handler

[\[SWS\\_CM\\_10335\]](#page-64-0) Identifying the right method

288 of 302

[\[SWS\\_CM\\_10318\]](#page-59-3) Invoke the notification function

[\[SWS\\_CM\\_10321\]](#page-60-2) Source of a SOME/IP event message [\[SWS\\_CM\\_10322\]](#page-60-3) Destination of a SOME/IP event message [\[SWS\\_CM\\_10323\]](#page-60-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10331\]](#page-62-4) Source of a SOME/IP request message [\[SWS\\_CM\\_10332\]](#page-62-5) Destination of a SOME/IP request message [\[SWS\\_CM\\_10333\]](#page-62-0) Content of the SOME/IP request message

[\[SWS\\_CM\\_10305\]](#page-54-1) Store the received method data [\[SWS\\_CM\\_10306\]](#page-54-2) Invoke the method - event driven [\[SWS\\_CM\\_10307\]](#page-54-3) Invoke the method - polling

[\[SWS\\_CM\\_10302\]](#page-53-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10308\]](#page-54-4) Conditions for sending of a SOME/IP response message

[\[SWS\\_CM\\_10313\]](#page-56-0) Checks for a received SOME/IP response message

[\[SWS\\_CM\\_10316\]](#page-58-0) Deserializing the payload - response messages

[\[SWS\\_CM\\_10324\]](#page-61-1) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10329\]](#page-62-6) Conditions for sending of a SOME/IP request message

[\[SWS\\_CM\\_10334\]](#page-63-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10330\]](#page-62-3) Transport protocol for sending of a SOME/IP request message

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10319\]](#page-59-1) Conditions for sending of a SOME/IP event message

[\[SWS\\_CM\\_10320\]](#page-60-1) Transport protocol for sending of a SOME/IP event message

[\[SWS\\_CM\\_10309\]](#page-54-5) Transport protocol for sending of a SOME/IP response message

**Number Heading**

4

**Number Heading**

[\[SWS\\_CM\\_10336\]](#page-64-1) Deserializing the payload

[\[SWS\\_CM\\_10346\]](#page-66-0) Identifying the right method [\[SWS\\_CM\\_10347\]](#page-67-5) Discarding orphaned responses

[\[SWS\\_CM\\_10348\]](#page-67-6) Deserializing the payload [\[SWS\\_CM\\_10349\]](#page-67-7) Making the Future ready

[\[SWS\\_CM\\_10361\]](#page-69-1) [\[SWS\\_CM\\_11262\]](#page-68-2) [\[SWS\\_CM\\_11263\]](#page-68-3)

[\[SWS\\_CM\\_90401\]](#page-33-1) [\[SWS\\_CM\\_90402\]](#page-32-1) [\[SWS\\_CM\\_90403\]](#page-34-1) [\[SWS\\_CM\\_90404\]](#page-34-2) [\[SWS\\_CM\\_90405\]](#page-34-3) [\[SWS\\_CM\\_90406\]](#page-34-4) [\[SWS\\_CM\\_90407\]](#page-36-4) [\[SWS\\_CM\\_90408\]](#page-36-5) [\[SWS\\_CM\\_90409\]](#page-36-2) [\[SWS\\_CM\\_90410\]](#page-36-6) [\[SWS\\_CM\\_90411\]](#page-36-7)

289 of 302

[\[SWS\\_CM\\_10350\]](#page-67-8) Invoke the notification function

[\[SWS\\_CM\\_10357\]](#page-57-2) Distinguishing errors from normal responses

[SWS\_CM\_10359] Deserializing the payload - error response mesages

[\[SWS\\_CM\\_90103\]](#page-131-1) TLS secure channel for methods using reliable transport [\[SWS\\_CM\\_90104\]](#page-132-0) DTLS secure channel for methods using unreliable transport

[\[SWS\\_CM\\_90105\]](#page-132-1) TLS secure channel for events using reliable transport [\[SWS\\_CM\\_90106\]](#page-132-2) DTLS secure channel for events using unreliable transport

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10358\]](#page-58-1) Identifying the right application error

[\[SWS\\_CM\\_10337\]](#page-64-2) Store the received method data

[\[SWS\\_CM\\_10338\]](#page-64-3) Invoke the registered set/get handlers - event driven

[\[SWS\\_CM\\_10345\]](#page-66-1) Checks for a received SOME/IP response message

[\[SWS\\_CM\\_10340\]](#page-65-1) Conditions for sending of a SOME/IP response message

[\[SWS\\_CM\\_10341\]](#page-65-2) Transport protocol for sending of a SOME/IP response message

[SWS\_CM\_10356] Definition of sub-classes of ApplicationErrorException

[\[SWS\\_CM\\_10339\]](#page-65-0) Invoke the registered set/get handlers - polling

[\[SWS\\_CM\\_10342\]](#page-65-3) Source of a SOME/IP response message [\[SWS\\_CM\\_10343\]](#page-65-4) Destination of a SOME/IP response message [\[SWS\\_CM\\_10344\]](#page-65-5) Content of the SOME/IP response message

4

**Table B.5: Changed Traceables in 18-03**

[SWS\_CM\_00163] Send event where Communication Management is responsible for the data

[SWS\_CM\_01016] Data Type definitions for AUTOSAR Data Types in Common header file

**Table B.6: Deleted Traceables in 18-03**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Number Heading**

[\[SWS\\_CM\\_90423\]](#page-195-0) E2EResult

[\[SWS\\_CM\\_90424\]](#page-211-3) Provide E2E Result

<span id="page-289-0"></span>**B.2.3 Deleted Traceables in 18-03**

[SWS\_CM\_00121] Method to find a service

[SWS\_CM\_00161] Method to send a service event

[SWS\_CM\_90425] Namespace of Sample Pointer

[SWS\_CM\_00171] Receive a service event using polling [SWS\_CM\_01014] No memory allocation in header files

**Number Heading**

[\[SWS\\_CM\\_90420\]](#page-157-3) E2ECheckStatus of a sample

[\[SWS\\_CM\\_90421\]](#page-193-4) ara::com:E2E\_state\_machine::E2Echeckstatus

[\[SWS\\_CM\\_90422\]](#page-194-0) ara::com:E2E\_state\_machine::E2EState

[\[SWS\\_CM\\_90412\]](#page-36-8) [\[SWS\\_CM\\_90413\]](#page-36-9) [\[SWS\\_CM\\_90414\]](#page-36-3) [\[SWS\\_CM\\_90416\]](#page-36-10) [\[SWS\\_CM\\_90417\]](#page-37-4) [\[SWS\\_CM\\_90418\]](#page-37-5) [\[SWS\\_CM\\_90419\]](#page-37-6)

[\[SWS\\_CM\\_90430\]](#page-33-2) [\[SWS\\_CM\\_90431\]](#page-37-7)

290 of 302

Usage of attribute [arraySize](#page-227-4) of an [CppImplementationDataType](#page-227-0) with

[StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VECTOR with one di-

[StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ASSOCIATIVE\_MAP

[StdCppImplementationDataType](#page-265-2) with the category STRING with a de-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-290-0"></span>**B.3 Constraint and Specification Item History of this document**

**according to AUTOSAR Release 18-10**

[\[SWS\\_CM\\_00152\]](#page-199-0) Creation of service skeleton using Instance Spec

[\[SWS\\_CM\\_00153\]](#page-200-0) Creation of service skeleton using Instance ID Container

[\[SWS\\_CM\\_00502\]](#page-176-0) [CustomCppImplementationDataType](#page-229-2) of [category](#page-241-0) ARRAY

mension defined with an [Allocator](#page-216-4) [\[SWS\\_CM\\_00504\]](#page-173-2) Supported [Primitive Cpp Implementation Data Types](#page-171-0)s

[\[SWS\\_CM\\_00507\]](#page-185-2) [CustomCppImplementationDataType](#page-229-2) of category VECTOR [\[SWS\\_CM\\_00508\]](#page-181-1) [CustomCppImplementationDataType](#page-229-2) of [category](#page-241-0) VARIANT

[\[SWS\\_CM\\_00623\]](#page-207-1) Find service with handler registration using Instance Specifier

[\[SWS\\_CM\\_01063\]](#page-163-2) Variant function to return the zero-based index of the alternative

[\[SWS\\_CM\\_01066\]](#page-163-4) Variant function to create a new value in-place, in an existing Variant object 5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_01064\]](#page-163-3) Variant function to check if the Variant is in invalid state

[\[SWS\\_CM\\_00506\]](#page-189-0) [CustomCppImplementationDataType](#page-229-2) of category ASSOCIATIVE\_MAP

[\[SWS\\_CM\\_00622\]](#page-206-1) Find service with immediately returned request using Instance Specifier

defined with an [Allocator](#page-216-4)

[\[SWS\\_CM\\_00118\]](#page-215-2) Method Instance Specifier Translation [\[SWS\\_CM\\_00134\]](#page-201-1) Copy semantics of service skeleton class [\[SWS\\_CM\\_00135\]](#page-201-2) Move semantics of service skeleton class [\[SWS\\_CM\\_00136\]](#page-208-2) Copy semantics of service proxy class [\[SWS\\_CM\\_00137\]](#page-208-3) Move semantics of service proxy class

[\[SWS\\_CM\\_00317\]](#page-154-1) Copy semantics of handle Type Class [\[SWS\\_CM\\_00318\]](#page-154-2) Move semantics of handle Type Class [\[SWS\\_CM\\_00333\]](#page-209-4) Set Subscription State change handler [\[SWS\\_CM\\_00334\]](#page-209-5) Unset Subscription State change handler

category VECTOR

fined [Allocator](#page-216-4)

[\[SWS\\_CM\\_01061\]](#page-163-0) Variant default copy assignment operator [\[SWS\\_CM\\_01062\]](#page-163-1) Variant converting assignment operator

[\[SWS\\_CM\\_01060\]](#page-162-3) Variant move assignment operator

[\[SWS\\_CM\\_01065\]](#page-165-1) Variant function to swap two Variants

[\[SWS\\_CM\\_00350\]](#page-152-2) Instance Specifier Class

[\[SWS\\_CM\\_01059\]](#page-162-2) Variant destructor

[\[SWS\\_CM\\_00452\]](#page-185-1)

[\[SWS\\_CM\\_00503\]](#page-184-1)

[\[SWS\\_CM\\_00505\]](#page-187-0)

[\[SWS\\_CM\\_00509\]](#page-182-0)

291 of 302

<span id="page-290-1"></span>**B.3.1 Added Traceables in 18-10**

**Number Heading**

4

by destoying and initializing the contained value

using an initializer list

[\[SWS\\_CM\\_10174\]](#page-90-3) Mix of signal-based and SOME/IP communication

[\[SWS\\_CM\\_10392\]](#page-165-0) ScaleLinearAndTexttable Class Template [\[SWS\\_CM\\_10393\]](#page-166-0) [ScaleLinearAndTexttable](#page-165-2) static assertion

[\[SWS\\_CM\\_10395\]](#page-166-2) [ScaleLinearAndTexttable](#page-165-2) default constructor [\[SWS\\_CM\\_10396\]](#page-167-0) [ScaleLinearAndTexttable](#page-165-2) copy constructor

ment

gument

ing type

derlying type

class

[\[SWS\\_CM\\_10383\]](#page-208-5) GetHandle function to return the proxy instance creation handle

[\[SWS\\_CM\\_10397\]](#page-167-1) [ScaleLinearAndTexttable](#page-165-2) constructor with enum class argument [\[SWS\\_CM\\_10398\]](#page-167-2) [ScaleLinearAndTexttable](#page-165-2) constructor with underlying type argument

[\[SWS\\_CM\\_10402\]](#page-168-0) [ScaleLinearAndTexttable](#page-165-2) cast operator to the underlying type [\[SWS\\_CM\\_10403\]](#page-168-1) Equal to operator between two [ScaleLinearAndTexttable](#page-165-2) objects

[\[SWS\\_CM\\_10406\]](#page-168-4) Not equal to operator between two [ScaleLinearAndTexttable](#page-165-2) objects

5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_10394\]](#page-166-1) [ScaleLinearAndTexttable](#page-165-2) underlying type deduction

[\[SWS\\_CM\\_10399\]](#page-167-3) [ScaleLinearAndTexttable](#page-165-2) copy assignment operator

Variant function to create a new value in-place, in an existing Variant object

Variant function to create a new value in-place, in an existing Variant object

Variant function to create a new value in-place, in an existing Variant object by destoying and initializing the contained value using an initializer list

[ScaleLinearAndTexttable](#page-165-2) assignment operator with enum class argur-

[ScaleLinearAndTexttable](#page-165-2) assignment operator with underlying type ar-

Equal to operators between [ScaleLinearAndTexttable](#page-165-2) and an underly-

Equal to operators between [ScaleLinearAndTexttables](#page-165-2) and an enum

Not equal to operators between [ScaleLinearAndTexttable](#page-165-2) and an un-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Number Heading**

[\[SWS\\_CM\\_01067\]](#page-164-0)

[\[SWS\\_CM\\_01068\]](#page-164-1)

[\[SWS\\_CM\\_01069\]](#page-164-2)

[\[SWS\\_CM\\_10088\]](#page-87-0) [\[SWS\\_CM\\_10098\]](#page-89-1) [\[SWS\\_CM\\_10099\]](#page-89-2)

[\[SWS\\_CM\\_10226\]](#page-88-0) [\[SWS\\_CM\\_10227\]](#page-88-1) [\[SWS\\_CM\\_10250\]](#page-88-2) [\[SWS\\_CM\\_10251\]](#page-88-3) [\[SWS\\_CM\\_10254\]](#page-88-4) [\[SWS\\_CM\\_10255\]](#page-88-5)

[\[SWS\\_CM\\_10391\]](#page-69-2)

[\[SWS\\_CM\\_10400\]](#page-167-4)

[\[SWS\\_CM\\_10401\]](#page-167-5)

[\[SWS\\_CM\\_10404\]](#page-168-2)

[\[SWS\\_CM\\_10405\]](#page-168-3)

[\[SWS\\_CM\\_10407\]](#page-168-5)

292 of 302

4

[\[SWS\\_CM\\_10410\]](#page-139-5) InstanceIdentifier check during the creation of service skeleton

[\[SWS\\_CM\\_10430\]](#page-58-3) Handling invalid messages with Message Type set to RESPONSE (0x81)

[\[SWS\\_CM\\_10437\]](#page-200-2) Exception-less creation of service skeleton using Instance ID Container

[\[SWS\\_CM\\_10450\]](#page-139-6) InstanceSpecifier check during the creation of service skeleton

ers, to the Methods in the ServiceInterface

terface with its hasNotifier attribute equal to true

ers, to the Field Getters/Setters in the ServiceInterface

5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_10415\]](#page-140-5) Notify the Field value after a call to the SetHandler function

[\[SWS\\_CM\\_10435\]](#page-199-1) Exception-less creation of service skeleton using Instance ID [\[SWS\\_CM\\_10436\]](#page-200-1) Exception-less creation of service skeleton using Instance Spec

Not equal to operators between [ScaleLinearAndTexttables](#page-165-2) and an

Identifying the right application error in a message with Message Type set to

InstanceIdentifierContainer check during the creation of service

Assigning a DDS Request and Reply Topic, and DataWriters and DataRead-

Assigning a DDS Topic and a DDS DataWriter to every Field in the ServiceIn-

Assigning a DDS Request and Reply Topic, and DataWriters and DataRead-

DDS serialization of [CppImplementationDataType](#page-227-0) of [category](#page-241-0) ASSO-

DDS serialization of [CppImplementationDataType](#page-227-0) of [category](#page-241-0) VARI-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Number Heading**

enum class [\[SWS\\_CM\\_10409\]](#page-192-1) Scale Linear And Textable type definition

[\[SWS\\_CM\\_10411\]](#page-139-8) Service method processing modes

[\[SWS\\_CM\\_10428\]](#page-56-2) payload representing application error

ERROR (0x81)

[\[SWS\\_CM\\_10431\]](#page-109-0) Mapping of ara::core::ErrorCode

[\[SWS\\_CM\\_10433\]](#page-197-1) Declaration of Construction Token [\[SWS\\_CM\\_10434\]](#page-198-4) Creation of a Construction Token

[\[SWS\\_CM\\_10438\]](#page-208-4) Exception-less creation of service proxy

[\[SWS\\_CM\\_10452\]](#page-143-1) InstanceSpecifier translation to InstanceIdentifiers

skeleton

[\[SWS\\_CM\\_10590\]](#page-39-6) Abstract Network Protocol Binding

[\[SWS\\_CM\\_11040\]](#page-126-2) DDS standard serialization rules

ANT

CIATIVE\_MAP

[\[SWS\\_CM\\_11100\]](#page-104-2) Mapping Methods to DDS Service Methods and Topics

[\[SWS\\_CM\\_11101\]](#page-104-1) DDS Service Request Topic data type definition

[\[SWS\\_CM\\_10412\]](#page-140-3) Invoking GetHandlers [\[SWS\\_CM\\_10413\]](#page-140-4) Invoking SetHandlers [\[SWS\\_CM\\_10414\]](#page-142-3) Initiate a method call

[\[SWS\\_CM\\_10408\]](#page-169-2)

[\[SWS\\_CM\\_10429\]](#page-58-2)

[\[SWS\\_CM\\_10432\]](#page-193-1)

[\[SWS\\_CM\\_10451\]](#page-139-7)

[\[SWS\\_CM\\_11029\]](#page-92-0)

[\[SWS\\_CM\\_11030\]](#page-92-1)

[\[SWS\\_CM\\_11031\]](#page-93-1)

[\[SWS\\_CM\\_11049\]](#page-128-2)

[\[SWS\\_CM\\_11050\]](#page-128-3)

293 of 302

4

Creating a DataReaderListener to process asynchronous requests on the

DDS Service Request Topic data type definition for Field getter and setter

DDS Service Reply Topic data type definition for Field getter and setter oper-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_11103\]](#page-109-1) Creating a DataWriter to handle method requests on the client side [\[SWS\\_CM\\_11104\]](#page-110-0) Creating a DataReader to handle method responses on the client side [\[SWS\\_CM\\_11105\]](#page-110-1) Creating a DataReader to handle method requests on the server side [\[SWS\\_CM\\_11106\]](#page-110-2) Creating a DataWriter to handle method responses on the server side

[\[SWS\\_CM\\_11102\]](#page-106-0) DDS Service Reply Topic data type definition

[\[SWS\\_CM\\_11107\]](#page-111-0) Calling a service method from the client side [\[SWS\\_CM\\_11108\]](#page-111-1) Notifying the client of a response to a method call

[\[SWS\\_CM\\_11131\]](#page-114-2) Field Notifier DDS Topic data type definition

[\[SWS\\_CM\\_11134\]](#page-115-1) Creating a DDS DataReader for field subscription

[\[SWS\\_CM\\_11142\]](#page-116-3) Mapping of SetSubscriptionStateHandler method [\[SWS\\_CM\\_11143\]](#page-116-4) Mapping of UnsetSubscriptionStateHandler method

[\[SWS\\_CM\\_11144\]](#page-117-0) Mapping of Field Get/Set methods to DDS Service Methods and Topics

[\[SWS\\_CM\\_11147\]](#page-121-0) Creating a DataWriter to handle get/set requests on the client side [\[SWS\\_CM\\_11148\]](#page-121-1) Creating a DataReader to handle get/set responses on the client side [\[SWS\\_CM\\_11149\]](#page-122-0) Creating a DataReader to handle get/set requests on the server side [\[SWS\\_CM\\_11150\]](#page-122-1) Creating a DataWriter to handle get/set responses on the server side [\[SWS\\_CM\\_11151\]](#page-123-0) Calling get/set method associated with a field from the client side [\[SWS\\_CM\\_11152\]](#page-123-1) Notifying the client of the response to the get/set method call

5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_11135\]](#page-116-0) Creating a DDS DataReaderListener for field subscription

server side

[\[SWS\\_CM\\_11132\]](#page-114-3) Mapping of Send method [\[SWS\\_CM\\_11133\]](#page-115-0) Mapping of Subscribe method

[\[SWS\\_CM\\_11136\]](#page-116-1) Mapping of Unsubscribe method

[\[SWS\\_CM\\_11138\]](#page-116-5) Mapping of Update method

[\[SWS\\_CM\\_11137\]](#page-116-2) Mapping of GetSubscriptionState method

[\[SWS\\_CM\\_11139\]](#page-116-6) Mapping of GetCachedSamples method [\[SWS\\_CM\\_11140\]](#page-116-7) Mapping of SetReceiveHandler method [\[SWS\\_CM\\_11141\]](#page-116-8) Mapping of UnsetReceiveHandler method

operations

ations

[\[SWS\\_CM\\_11109\]](#page-112-0) Processing a method call on the server side (event driven)

[\[SWS\\_CM\\_11111\]](#page-113-0) Processing a method call on the server side (polling) [\[SWS\\_CM\\_11112\]](#page-113-1) Sending a method call response from the server side [\[SWS\\_CM\\_11130\]](#page-114-1) Mapping Fields with hasNotifier attribute to DDS Topics

**Number Heading**

[\[SWS\\_CM\\_11110\]](#page-112-1)

[\[SWS\\_CM\\_11145\]](#page-117-1)

[\[SWS\\_CM\\_11146\]](#page-119-0)

294 of 302

4

getters and setters on the server side

[\[SWS\\_CM\\_90115\]](#page-134-1) SecOC secure channel for methods using unreliable transport [\[SWS\\_CM\\_90116\]](#page-135-2) SecOC secure channel for events using unreliable transport

[\[SWS\\_CM\\_90118\]](#page-136-1) Transport of Service communication over an IPsec security association

[\[SWS\\_CM\\_90117\]](#page-135-3) IPsec secure channel between communication nodes

[\[SWS\\_CM\\_90119\]](#page-133-3) Behavior of a creating ServiceProxy over TLS or DTLS

[\[SWS\\_CM\\_90203\]](#page-137-2) TLS secure channel for methods using reliable transport [\[SWS\\_CM\\_90204\]](#page-137-3) DTLS secure channel for methods using unreliable transport

[\[SWS\\_CM\\_90205\]](#page-137-4) TLS secure channel for events using reliable transport [\[SWS\\_CM\\_90206\]](#page-138-1) DTLS secure channel for events using unreliable transport

Processing a get/set method call associated with a field on the server side

Creating a DataReaderListener to process asynchronous requests for field

Processing a get/set method call associated with a field on the server side

Sending a response for a get/set method call associated with a field from the

Behavior of a ServiceProxy over TLS before successful completion of the

Behavior of a ServiceProxy over DTLS before successful completion of the

Behavior of a ServiceSkeleton over TLS before successful completion of the

Behavior of a ServiceSkeleton over DTLS before successful completion of the

IPsec secure channel between communication nodes and Transport of Ser-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

vice communication over an IPsec security association

**Table B.7: Added Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_90210\]](#page-138-4) Using the DDS Security standard plug-ins in the Adaptive Platform

**Number Heading**

(event driven)

(polling)

server side [\[SWS\\_CM\\_11264\]](#page-193-2) Definition general ara::com errors [\[SWS\\_CM\\_11265\]](#page-192-2) Use of general ara::com errors [\[SWS\\_CM\\_11266\]](#page-193-3) Definition of Application Errors [\[SWS\\_CM\\_90005\]](#page-129-2) Restrictions on offering services [\[SWS\\_CM\\_90006\]](#page-129-3) Restrictions on using services

handshake

handshake

handshake

handshake

[\[SWS\\_CM\\_90120\]](#page-132-4) TLS client role of a Proxy [\[SWS\\_CM\\_90121\]](#page-133-0) TLS server role of a Skeleton [\[SWS\\_CM\\_90201\]](#page-137-0) Secure channel creation [\[SWS\\_CM\\_90202\]](#page-137-1) Using secure channels

[\[SWS\\_CM\\_90207\]](#page-138-2) TLS secure channel for fields

[\[SWS\\_CM\\_11153\]](#page-124-0)

[\[SWS\\_CM\\_11154\]](#page-124-1)

[\[SWS\\_CM\\_11155\]](#page-124-2)

[\[SWS\\_CM\\_11156\]](#page-125-0)

[\[SWS\\_CM\\_90111\]](#page-133-1)

[\[SWS\\_CM\\_90112\]](#page-133-2)

[\[SWS\\_CM\\_90113\]](#page-134-2)

[\[SWS\\_CM\\_90114\]](#page-134-3)

[\[SWS\\_CM\\_90209\]](#page-138-3)

295 of 302

<span id="page-295-0"></span>**B.3.2 Changed Traceables in 18-10**

[\[SWS\\_CM\\_00114\]](#page-204-3) Registering Getters [\[SWS\\_CM\\_00116\]](#page-205-3) Registering Setters

[\[SWS\\_CM\\_00102\]](#page-139-3) Uniqueness of offered service [\[SWS\\_CM\\_00103\]](#page-139-4) Protocol where a service is offered [\[SWS\\_CM\\_00112\]](#page-214-2) Method to get the value of a field [\[SWS\\_CM\\_00113\]](#page-215-3) Method to set the value of a field

[\[SWS\\_CM\\_00124\]](#page-141-2) Find service handler behavior

[\[SWS\\_CM\\_00131\]](#page-208-1) Creation of service proxy

[\[SWS\\_CM\\_00191\]](#page-202-3) Provision of method

[\[SWS\\_CM\\_00194\]](#page-213-1) Cancel the method call

[\[SWS\\_CM\\_00196\]](#page-212-4) Initiate a method call

[\[SWS\\_CM\\_00302\]](#page-152-0) Instance Identifier Class [\[SWS\\_CM\\_00304\]](#page-154-0) Service Handle Container

[\[SWS\\_CM\\_00306\]](#page-156-0) Sample Pointer [\[SWS\\_CM\\_00307\]](#page-157-1) Sample Container

[\[SWS\\_CM\\_00257\]](#page-81-0) [\[SWS\\_CM\\_00258\]](#page-82-0) [\[SWS\\_CM\\_00264\]](#page-85-0)

296 of 302

[\[SWS\\_CM\\_00120\]](#page-142-4) Provision of an update notification event for a Field

[\[SWS\\_CM\\_00128\]](#page-140-2) Ensuring the existence of valid Field values

[\[SWS\\_CM\\_00130\]](#page-198-3) Creation of service skeleton using Instance ID

[\[SWS\\_CM\\_00193\]](#page-213-3) Asynchronous behavior of method call with polling

[\[SWS\\_CM\\_00197\]](#page-214-1) Asynchronous behavior of method call with notification

[\[SWS\\_CM\\_00205\]](#page-43-0) Content of SOME/IP SubscribeEventgroup message

[\[SWS\\_CM\\_00207\]](#page-46-1) Content of SOME/IP StopSubscribeEventgroup message

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00206\]](#page-44-0) SOME/IP SubscribeEventgroupAck message

[\[SWS\\_CM\\_00208\]](#page-45-1) SOME/IP SubscribeEventgroupNack message

[\[SWS\\_CM\\_00129\]](#page-141-5) Ensuring the existence of SetHandler

[\[SWS\\_CM\\_00172\]](#page-210-4) Method to update the event cache

[\[SWS\\_CM\\_00192\]](#page-213-0) Synchronous behavior of method call

[\[SWS\\_CM\\_00195\]](#page-213-2) Retrieving results of the method call

[\[SWS\\_CM\\_00198\]](#page-203-1) Set service method processing mode [\[SWS\\_CM\\_00199\]](#page-204-1) Process Service method invocation [\[SWS\\_CM\\_00202\]](#page-40-0) SOME/IP FindService message [\[SWS\\_CM\\_00203\]](#page-41-0) SOME/IP OfferService message

[\[SWS\\_CM\\_00123\]](#page-206-0) Find service with handler registration using Instance ID

[\[SWS\\_CM\\_00122\]](#page-205-2) Find service with immediately returned request using Instance ID

**Number Heading**

4

[\[SWS\\_CM\\_00403\]](#page-174-0) [StdCppImplementationDataType](#page-265-2) of category ARRAY with one dimension

[StdCppImplementationDataType](#page-265-2) of [category](#page-241-0) VECTOR with one di-

[StdCppImplementationDataType](#page-265-2) with [category](#page-241-0) ASSOCIATIVE\_MAP

Accessing optional record elements inside a [Structure Cpp Implemen](#page-171-1)[tation Data Type](#page-171-1) that are serialized with the Tag-Length-Value principle.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[SWS\_CM\_01049] Synchronization of tlvDataIds between the interacting proxy and skeleton

5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_00406\]](#page-181-0) [StdCppImplementationDataType](#page-265-2) with the category STRING

mension defined without an [Allocator](#page-216-4)

[\[SWS\\_CM\\_00414\]](#page-177-1) Element specification typed by [CppImplementationDataType](#page-227-0)

[\[SWS\\_CM\\_00314\]](#page-210-2) Call SubscriptionStateChangeHandler with kSubscribed

[\[SWS\\_CM\\_00315\]](#page-210-3) Re-establishing an active subscription

[\[SWS\\_CM\\_00400\]](#page-173-0) Naming of data types by short name [\[SWS\\_CM\\_00402\]](#page-173-1) Primitive fixed width integer types

[\[SWS\\_CM\\_00404\]](#page-175-0) Array Data Type with more than one dimension

[\[SWS\\_CM\\_00408\]](#page-184-0) Vector Data Type with more than one dimension

[\[SWS\\_CM\\_00426\]](#page-191-1) Reject incomplete [Enumeration Data Type](#page-172-0)s

[\[SWS\\_CM\\_01008\]](#page-148-4) Namespace for Service Identifier Type definitions [\[SWS\\_CM\\_01010\]](#page-151-2) Service Identifier and Service Version Classes

[\[SWS\\_CM\\_01019\]](#page-149-1) Data Type declarations in Types header file

[SWS\_CM\_01045] Use cases for the definition of tlvDataId

instances.

[\[SWS\\_CM\\_00450\]](#page-185-0) Define the maximum size of allocated vector memory

defined without an [Allocator](#page-216-4)

**Number Heading**

[\[SWS\\_CM\\_00312\]](#page-153-1) Handle Type Class

[\[SWS\\_CM\\_00316\]](#page-209-3) Query Subscription State [\[SWS\\_CM\\_00383\]](#page-155-1) Find Service Handler

[\[SWS\\_CM\\_00405\]](#page-177-0) Structure Data Type

[\[SWS\\_CM\\_00410\]](#page-190-0) Data Type redefinition

[\[SWS\\_CM\\_00423\]](#page-169-1) Data Type Mapping [\[SWS\\_CM\\_00424\]](#page-190-1) Enumeration Data Type [\[SWS\\_CM\\_00425\]](#page-191-0) Definition of enumerators

[\[SWS\\_CM\\_00449\]](#page-180-0) Variant Data Type

[\[SWS\\_CM\\_01020\]](#page-144-6) Folder structure

[\[SWS\\_CM\\_01032\]](#page-179-0)

297 of 302

[\[SWS\\_CM\\_00411\]](#page-170-0) Avoid Data Type redeclaration

[\[SWS\\_CM\\_00421\]](#page-170-1) Provide data type definitions

[\[SWS\\_CM\\_01004\]](#page-144-5) Inclusion of common header file

[\[SWS\\_CM\\_01015\]](#page-146-0) Service methods namespace

[\[SWS\\_CM\\_01046\]](#page-73-0) Definition of tlvDataId

[\[SWS\\_CM\\_00407\]](#page-183-0)

[\[SWS\\_CM\\_00409\]](#page-186-0)

4

[\[SWS\\_CM\\_01057\]](#page-162-0) Variant explicit converting constructor with alternative specified by index

Variant explicit converting constructor with specified alternative and initial-

Variant explicit converting constructor with alternative specified by index

[\[SWS\\_CM\\_01055\]](#page-161-2) Variant explicit converting constructor with specified alternative

**Number Heading**

[\[SWS\\_CM\\_01056\]](#page-161-3)

[\[SWS\\_CM\\_01058\]](#page-162-1)

[\[SWS\\_CM\\_10017\]](#page-68-5) [\[SWS\\_CM\\_10036\]](#page-69-0) [\[SWS\\_CM\\_10042\]](#page-70-2) [\[SWS\\_CM\\_10059\]](#page-78-1) [\[SWS\\_CM\\_10070\]](#page-84-0) [\[SWS\\_CM\\_10234\]](#page-83-3) [\[SWS\\_CM\\_10235\]](#page-83-4)

[\[SWS\\_CM\\_10253\]](#page-71-2)

298 of 302

[\[SWS\\_CM\\_01050\]](#page-159-1) Variant Class Template

[\[SWS\\_CM\\_01054\]](#page-161-1) Variant converting constructor

izer list

and initializer list

[\[SWS\\_CM\\_10242\]](#page-78-3) Model representation of UTF-8 Strings

[\[SWS\\_CM\\_10262\]](#page-85-2) Insertion of an associative map length field [\[SWS\\_CM\\_10265\]](#page-87-1) Serialization of associative map elements [\[SWS\\_CM\\_10285\]](#page-77-6) Responsibility of proper string encoding [\[SWS\\_CM\\_10291\]](#page-49-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10292\]](#page-49-1) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10302\]](#page-53-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10313\]](#page-56-0) Checks for a received SOME/IP response message [\[SWS\\_CM\\_10316\]](#page-58-0) Deserializing the payload - normal response messages

[\[SWS\\_CM\\_10308\]](#page-54-4) Conditions for sending of a SOME/IP response message

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10301\]](#page-52-0) Content of the SOME/IP request message

[\[SWS\\_CM\\_10312\]](#page-55-0) Content of the SOME/IP response message

[\[SWS\\_CM\\_10323\]](#page-60-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10333\]](#page-62-0) Content of the SOME/IP request message

[\[SWS\\_CM\\_10324\]](#page-61-1) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10245\]](#page-80-0) Serialization of strings [\[SWS\\_CM\\_10247\]](#page-80-1) Deserialization of strings

[\[SWS\\_CM\\_10294\]](#page-50-1) Deserializing the payload

[\[SWS\\_CM\\_10304\]](#page-54-0) Deserializing the payload

[\[SWS\\_CM\\_10317\]](#page-59-2) Making the Future ready

[\[SWS\\_CM\\_10326\]](#page-61-2) Deserializing the payload

4

Identifying the right application error in a message with Message Type set to

Data Type definitions for AUTOSAR Data Types in Implementation Types

Configuration of a data accumulation on a [ProvidedServiceInstance](#page-248-2) for

Configuration of a data accumulation on a [RequiredSomeipServiceIn-](#page-251-1)

Assigning a DDS Topic and a DDS DataWriter to every Event in the Servi-

Adding Service and Service Instance IDs to the DDS DomainParticipant's

Finding a DDS DomainParticipant suitable for performing client-side opera-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10334\]](#page-63-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10345\]](#page-66-1) Checks for a received SOME/IP response message

[\[SWS\\_CM\\_10339\]](#page-65-0) Invoke the registered set/get handlers - polling [\[SWS\\_CM\\_10344\]](#page-65-5) Content of the SOME/IP response message

[\[SWS\\_CM\\_10357\]](#page-57-2) Distinguishing errors from normal responses

RESPONSE (0x80)

[\[SWS\\_CM\\_10362\]](#page-204-2) Raising checked errors for application errors [\[SWS\\_CM\\_10370\]](#page-148-3) Common header file for Application Errors

[\[SWS\\_CM\\_10372\]](#page-147-3) Inclusion of Implementation Types header files [\[SWS\\_CM\\_10373\]](#page-149-2) Implementation Types header files existence

[\[SWS\\_CM\\_10375\]](#page-149-4) Implementation Types header file namespace [\[SWS\\_CM\\_10382\]](#page-141-3) Calling stop find service for already stopped finds

transmission over UDP

USER\_DATA QoS Policy

[\[SWS\\_CM\\_10388\]](#page-46-3) Enabling of data accumulation for UDP data transmission

[stance](#page-251-1) for transmission over UDP

[\[SWS\\_CM\\_11002\]](#page-91-0) Assigning a DDS DomainParticipant to a Service Instance

[\[SWS\\_CM\\_11009\]](#page-95-3) Discovering remote Service Instances through DDS DomainParticipants

5

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_11012\]](#page-97-1) Binding a BuiltinParticipantListener to a DDS DomainParticipant

[\[SWS\\_CM\\_10371\]](#page-142-2) Context of return checked errors

header files

[\[SWS\\_CM\\_11001\]](#page-90-2) Mapping of OfferService method

ceInterface

[\[SWS\\_CM\\_11005\]](#page-94-0) Mapping of StopOfferService method [\[SWS\\_CM\\_11006\]](#page-95-0) Mapping of FindService method

[\[SWS\\_CM\\_11010\]](#page-96-0) Mapping of StartFindService method [\[SWS\\_CM\\_11011\]](#page-97-0) Defining a DDS BuiltinParticipantListener

tions

**Number Heading**

[\[SWS\\_CM\\_10358\]](#page-58-1)

[\[SWS\\_CM\\_10361\]](#page-69-1)

[\[SWS\\_CM\\_10374\]](#page-149-3)

[\[SWS\\_CM\\_10389\]](#page-46-4)

[\[SWS\\_CM\\_10390\]](#page-47-0)

[\[SWS\\_CM\\_11003\]](#page-91-1)

[\[SWS\\_CM\\_11004\]](#page-93-0)

[\[SWS\\_CM\\_11007\]](#page-95-1)

299 of 302

[\[SWS\\_CM\\_10336\]](#page-64-1) Deserializing the payload

[\[SWS\\_CM\\_10348\]](#page-67-6) Deserializing the payload [\[SWS\\_CM\\_10349\]](#page-67-7) Making the Future ready

4

DDS serialization of [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0)

DDS serialization of [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0)

DDS serialization of [StdCppImplementationDataType](#page-265-2) of [category](#page-241-0)

[\[SWS\\_CM\\_11014\]](#page-98-2) Unbinding a BuiltinParticipantListener from a DDS DomainParticipant

**Number Heading**

[\[SWS\\_CM\\_11041\]](#page-126-1)

[\[SWS\\_CM\\_11043\]](#page-127-0)

[\[SWS\\_CM\\_11044\]](#page-127-1)

[\[SWS\\_CM\\_90401\]](#page-33-1) [\[SWS\\_CM\\_90404\]](#page-34-2)

300 of 302

[\[SWS\\_CM\\_11015\]](#page-98-3) Mapping Events to DDS Topics [\[SWS\\_CM\\_11016\]](#page-99-1) DDS Topic data type definition [\[SWS\\_CM\\_11017\]](#page-99-2) Mapping of Send method [\[SWS\\_CM\\_11018\]](#page-99-0) Mapping of Subscribe method

[\[SWS\\_CM\\_11020\]](#page-100-1) Defining a DDS DataReaderListener [\[SWS\\_CM\\_11021\]](#page-101-0) Mapping of Unsubscribe method

[\[SWS\\_CM\\_11023\]](#page-101-2) Mapping of Update method

VALUE

[\[SWS\\_CM\\_11022\]](#page-101-1) Mapping of GetSubscriptionState method

[\[SWS\\_CM\\_11025\]](#page-102-0) Mapping of SetReceiveHandler method [\[SWS\\_CM\\_11026\]](#page-102-1) Mapping of UnsetReceiveHandler method

[\[SWS\\_CM\\_11019\]](#page-100-0) Creating a DDS DataReader for event subscription

[\[SWS\\_CM\\_11027\]](#page-103-0) Mapping of SetSubscriptionStateHandler method [\[SWS\\_CM\\_11028\]](#page-103-1) Mapping of UnsetSubscriptionStateHandler method

[\[SWS\\_CM\\_11042\]](#page-126-3) DDS serialization of enumeration data types

STRING with string [shortName](#page-251-4) [\[SWS\\_CM\\_11046\]](#page-127-2) Encoding Format and Endianness of Strings in DDS

[\[SWS\\_CM\\_11047\]](#page-127-3) DDS serialization of [CppImplementationDataType](#page-227-0) of [category](#page-241-0) VECTOR [\[SWS\\_CM\\_11048\]](#page-127-4) DDS serialization of [CppImplementationDataType](#page-227-0) of [category](#page-241-0) ARRAY

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_90101\]](#page-130-2) Secure UDP and TCP channel creation for TLS, DTLS and SecOC

STRUCTURE

[\[SWS\\_CM\\_90001\]](#page-128-4) Restrictions on executing methods

[\[SWS\\_CM\\_90110\]](#page-135-1) SecOC secure channel for fields

[\[SWS\\_CM\\_90420\]](#page-157-3) E2ECheckStatus of a sample

[\[SWS\\_CM\\_90102\]](#page-131-0) Using secure TLS, DTLS and SecOC channels

[\[SWS\\_CM\\_90103\]](#page-131-1) TLS secure channel for methods using reliable transport [\[SWS\\_CM\\_90104\]](#page-132-0) DTLS secure channel for methods using unreliable transport

[\[SWS\\_CM\\_90105\]](#page-132-1) TLS secure channel for events using reliable transport [\[SWS\\_CM\\_90106\]](#page-132-2) DTLS secure channel for events using unreliable transport [\[SWS\\_CM\\_90108\]](#page-134-0) SecOC secure channel for methods using reliable transport [\[SWS\\_CM\\_90109\]](#page-135-0) SecOC secure channel for events using reliable transport

4

**Table B.8: Changed Traceables in 18-10**

[\[SWS\\_CM\\_90421\]](#page-193-4) ara::com:E2E\_state\_machine::E2Echeckstatus

[\[SWS\\_CM\\_90436\]](#page-142-5) No checked errors for Fire and Forget method calls

[\[SWS\\_CM\\_90422\]](#page-194-0) ara::com:E2E\_state\_machine::E2EState

**Number Heading**

<span id="page-300-0"></span>**B.3.3 Deleted Traceables in 18-10**

[SWS\_CM\_00305] Find Service Handler [SWS\_CM\_00320] FutureStatus

[SWS\_CM\_00321] Future Class Template [SWS\_CM\_00322] Future default constructor [SWS\_CM\_00323] Future move constructor

[SWS\_CM\_00324] Future unwrapping constructor

[SWS\_CM\_00343] Promise move assignment operator

[SWS\_CM\_00346] Promise::set\_value, forwarding reference version

5

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[SWS\_CM\_00348] Promise::set\_future\_dtor\_handler

[SWS\_CM\_00413] Element specification typed by Base Type

[SWS\_CM\_00344] Promise::get\_future [SWS\_CM\_00345] Promise::set\_value

[SWS\_CM\_00347] Promise::set\_exception

[SWS\_CM\_00401] Naming of data types by symbol

[SWS\_CM\_00412] Union Data Type

301 of 302

[SWS\_CM\_00325] Move assignment operator

[SWS\_CM\_00326] Future::get [SWS\_CM\_00327] Future::valid [SWS\_CM\_00328] Future::wait [SWS\_CM\_00329] Future::wait\_for [SWS\_CM\_00330] Future::wait\_until

[SWS\_CM\_00331] Future::then [SWS\_CM\_00332] Future::is\_ready [SWS\_CM\_00340] Promise Class Template [SWS\_CM\_00341] Promise default constructor [SWS\_CM\_00342] Promise move constructor

**Number Heading**

[\[SWS\\_CM\\_90430\]](#page-33-2)

[SWS\_CM\_00262] [SWS\_CM\_00263]

4

[SWS\_CM\_00420] Element specification typed by String Data Type with [baseTypeSize](#page-222-2) of 8

[SWS\_CM\_00428] Element specification typed by String Data Type with [baseTypeSize](#page-222-2) of 16

[SWS\_CM\_00451] Namespace specification for an ImplementationDataType of category VEC-

**Number Heading**

[SWS\_CM\_00415] Element specification typed by Array [SWS\_CM\_00416] Element specification typed by Structure [SWS\_CM\_00417] Element specification typed by Union [SWS\_CM\_00418] Element specification typed by Vector [SWS\_CM\_00419] Element specification typed by Map

[SWS\_CM\_00427] String Data Type with [baseTypeSize](#page-222-2) of 16

[SWS\_CM\_00448] Element specification typed by Variant

[SWS\_CM\_01038] Optional move assignment operator

[SWS\_CM\_01039] Optional default copy assignment operator [SWS\_CM\_01040] Optional function to get contained value

[SWS\_CM\_10286] Encoding mismatch in input configurations

[SWS\_CM\_10352] Definition of ServiceNotAvailableException [SWS\_CM\_10353] Use of ServiceNotAvailableException [SWS\_CM\_10354] Definition of ApplicationErrorException [SWS\_CM\_10355] Use of ApplicationErrorException

[SWS\_CM\_10359] Deserializing the payload - error response mesages

[SWS\_CM\_11045] Serialization of Strings of [baseTypeSize](#page-222-2) 16

[SWS\_CM\_90432] Functionality of Sample Pointer

[SWS\_CM\_10356] Definition of sub-classes of ApplicationErrorException

**Table B.9: Deleted Traceables in 18-10**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[SWS\_CM\_01041] Optional function to check availability of contained value

[SWS\_CM\_00422] Reject data type definitions

TOR [SWS\_CM\_01033] Optional Class Template [SWS\_CM\_01034] Optional default constructor [SWS\_CM\_01035] Optional move constructor [SWS\_CM\_01036] Optional copy constructor

[SWS\_CM\_01037] Optional destructor

[SWS\_CM\_01042] Optional bool operator [SWS\_CM\_01043] Optional reset function

[SWS\_CM\_10351] Service application errors

[SWS\_CM\_10243] UTF-16BE Strings [SWS\_CM\_10244] UTF-16LE Strings

[SWS\_CM\_01044] [SWS\_CM\_10040]

302 of 302