**Document Title** Specification of Communication

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Introduction of Fields

functional behavior

communication • Introduction of TLV

• Initial release

• Introduction of E2E protected

• Minor changes and bugfixes

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Improved specification of SOME/IP

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 717

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

2017-03-31 17-03

1 of 181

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

2 of 181

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other functional clusters](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-20-0) 21

[7.1 General description](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.1 Architectural concepts](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.2 Design decisions](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.3 Communication paradigms](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.2 End-to-end communication protection](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [7.2.1 Publisher](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.2 Subscriber - Update](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.2.1 Case 1 - there are one or more serialized samples](#page-28-0) . 29 [7.2.2.2 Case 2 - there are no serialized samples](#page-28-1) . . . . . . . 29 [7.2.3 Subscriber - GetCachedSamples](#page-29-0) . . . . . . . . . . . . . . . . 30 [7.2.4 Subscriber - Access to E2E information](#page-29-1) . . . . . . . . . . . . 30 [7.3 Network binding](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.1 SOME/IP Network binding](#page-29-3) . . . . . . . . . . . . . . . . . . . 30 [7.3.1.1 Service Discovery](#page-29-4) . . . . . . . . . . . . . . . . . . . 30 [7.3.1.2 Handling Events](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [7.3.1.3 Handling Method Calls](#page-39-0) . . . . . . . . . . . . . . . . . 40 [7.3.1.4 Handling Fields](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [7.3.1.5 Serialization of Payload](#page-53-0) . . . . . . . . . . . . . . . . 54

[7.4 Security](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.4.1 Access Control](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.4.2 Secure Communication](#page-70-1) . . . . . . . . . . . . . . . . . . . . . 71 [7.4.2.1 SOME/IP](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . 71

[8 Communication API specification](#page-74-0) 75

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[8.1 C++ language binding](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.1.1 API Header files](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.1.1.1 Service header files](#page-74-3) . . . . . . . . . . . . . . . . . . 75

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Related specification](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 181

[8.1.1.2 Common header file](#page-77-0) . . . . . . . . . . . . . . . . . . 78 [8.1.1.3 Types header file](#page-78-0) . . . . . . . . . . . . . . . . . . . . 79 [8.1.2 API Data Types](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.1.2.1 Service Identifier Data Types](#page-80-1) . . . . . . . . . . . . . 81 [8.1.2.2 Event Related Data Types](#page-83-0) . . . . . . . . . . . . . . . 84 [8.1.2.3 Method Related Data Types](#page-86-0) . . . . . . . . . . . . . . 87 [8.1.2.4 Generic Data Types](#page-86-1) . . . . . . . . . . . . . . . . . . 87 [8.1.2.5 Communication Payload Data Types](#page-95-0) . . . . . . . . . 96 [8.1.2.6 Error Exception Types](#page-107-0) . . . . . . . . . . . . . . . . . 108 [8.1.2.7 E2E Related Data Types](#page-109-0) . . . . . . . . . . . . . . . . 110 [8.1.3 API Reference](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.1.3.1 Offer service](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . 113 [8.1.3.2 Service skeleton creation](#page-113-0) . . . . . . . . . . . . . . . 114 [8.1.3.3 Send event](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . 114 [8.1.3.4 Provide a service method](#page-114-0) . . . . . . . . . . . . . . . 115 [8.1.3.5 Processing of service methods](#page-115-0) . . . . . . . . . . . . 116 [8.1.3.6 Registering get handlers for fields](#page-116-0) . . . . . . . . . . . 117 [8.1.3.7 Registering set handlers for fields](#page-116-1) . . . . . . . . . . . 117 [8.1.3.8 Find service](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . 118 [8.1.3.9 Service proxy creation](#page-118-0) . . . . . . . . . . . . . . . . . 119 [8.1.3.10 Service event subscription](#page-119-0) . . . . . . . . . . . . . . . 120 [8.1.3.11 Receive event using polling](#page-119-1) . . . . . . . . . . . . . . 120 [8.1.3.12 Receive event by getting triggered](#page-120-0) . . . . . . . . . . 121 [8.1.3.13 Call a service method](#page-121-0) . . . . . . . . . . . . . . . . . 122 [8.1.3.14 Get method for fields](#page-123-0) . . . . . . . . . . . . . . . . . . 124 [8.1.3.15 Set method for fields](#page-123-1) . . . . . . . . . . . . . . . . . . 124 [8.1.3.16 Update notification events for fields](#page-123-2) . . . . . . . . . . 124

[A Mentioned Class Tables](#page-125-0) 126

[B History of Specification Items](#page-174-0) 175

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[to AUTOSAR Release 17-10](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . . . 175 [B.1.1 Added Traceables in 17-10](#page-174-2) . . . . . . . . . . . . . . . . . . . 175 [B.1.2 Changed Traceables in 17-10](#page-178-0) . . . . . . . . . . . . . . . . . . 179 [B.1.3 Deleted Traceables in 17-10](#page-180-0) . . . . . . . . . . . . . . . . . . 181

[B.1 Constraint and Specification Item History of this document according](#page-174-1)

4 of 181

<span id="page-4-0"></span>**1 Introduction and functional overview**

ager software for central brokering and configuration.

and behavior descriptions of the ara::com API,

AUTOSAR platform foundation.

using polling.

5 of 181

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

plemented by different technical transport layers and protocol between different instances of a single proxy or skeleton class, e.g.:

with different skeleton instances.

mechanisms to get contacted.

• A proxy class uses different transport/IPC to communicate

• Different proxy instances for the same skeleton instance uses different transport/IPC to communicate with this instance: The skeleton instance supports multiple transport

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

CM Communication Management

E2E End-to-end communication protection

**Abbreviation / Acronym: Description:**

**Terms: Description:**

6 of 181

The glossary below includes acronyms and abbreviations relevant to the Communica-

Service Binding Act of connecting a Service Requester to a concrete Service Instance of a Service Provider. Multi-Binding Multi-Binding describes setups having multiple connections im-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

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

<span id="page-6-13"></span>[12] Methodology for Adaptive Platform

AUTOSAR\_SWS\_General

C++ extensions for concurrency

<http://www.iso.org>

<http://www.iso.org>

7 of 181

<span id="page-6-11"></span>[10] UTF-8, a transformation format of ISO 10646

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-6-14"></span>[13] General Specification of Adaptive Platform

<span id="page-6-4"></span>[3] SOME/IP Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-6-6"></span>[5] Requirements on Communication Management AUTOSAR\_RS\_CommunicationManagement

<span id="page-6-9"></span>[8] SOME/IP Service Discovery Protocol Specification

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-6-15"></span>[14] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-6-16"></span>[15] ISO/IEC TS 19571:2016, Programming Languages – Technical specification for

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-6-17"></span>[16] N4659: Working Draft, Standard for ProgrammingLanguage C++

<http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2017/n4659.pdf>

<span id="page-7-2"></span>[17] Software Component Template

<span id="page-7-1"></span>**3.3 Related specification**

AUTOSAR\_RS\_CPP14Guidelines

<span id="page-7-0"></span>**3.2 Related standards and norms**

tems

See chapter [3.1.](#page-6-1)

See chapter [3.1.](#page-6-1)

8 of 181

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-7-3"></span>[18] Guidelines for the use of the C++14 language in critical and safety-related sys-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-8-0"></span>**4 Constraints and assumptions**

*Subscription* of *Explanation of ara::com API* [\[1\]](#page-6-2).

The following functionality is treated as critical but not worked out currently:

• Periodic invocation of the method Update in a polling mode

• Periodic or mixed-periodic invocation of the method Send

[EndToEndTransformationComSpecProps](#page-140-0) are not supported.

• **Definition of wire types 4 to 7 for Complex Data Types**

serialization principle described in [\[3\]](#page-6-4) and [\[4\]](#page-6-5) apply:

Data Types is implementation defined.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

9 of 181

• **Optional method arguments**

The current version of this document is missing some functionality which is not standardized and specified within the *SWS Communication Management* document but described in *Explanation of ara::com API* [\[1\]](#page-6-2) and implemented in the demonstrator

The state of a service subscription will be accessible by using the function Get-SubscriptionState(). For preliminary information how this should look like from the point of view of applications, please refer to chapter *6.1.3.2 Monitoring Event*

Currently it is not specified what happens if local buffers are full because the

application accesses data slower than they are received over the network.

The E2E communication protection is works only for events which are polled and which are transmitted at least once per fault tolerant time interval. This means, it requires:

In case Update or Send are not invoked periodically, then some communication failure modes are not detected (loss, delay and possibly also repetition). In this case, if E2E is used, then additional measures need to be taken at application level to address those

The following limitations regarding optionality introduced with the Tag-Length-Value

The Specification does not support the existence of optional method arguments.

The definition on sender side of which wire type should be used for Complex

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-8-1"></span>**4.1 Limitations**

• **SubscriptionState**

• **Local Buffer Overruns**

non-detected failure modes.

code:

<span id="page-9-0"></span>**5 Dependencies to other functional clusters**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

There are currently no dependencies to other functional clusters.

10 of 181

[\[SWS\\_CM\\_01001\]](#page-78-1) [\[SWS\\_CM\\_01002\]](#page-74-4) [\[SWS\\_CM\\_01004\]](#page-75-0) [\[SWS\\_CM\\_01012\]](#page-77-1) [\[SWS\\_CM\\_01013\]](#page-78-2) [\[SWS\\_CM\\_01014\]](#page-74-5) [\[SWS\\_CM\\_01016\]](#page-78-3) [\[SWS\\_CM\\_01017\]](#page-78-4) [\[SWS\\_CM\\_01019\]](#page-79-0) [\[SWS\\_CM\\_01020\]](#page-74-6)

[\[SWS\\_CM\\_01005\]](#page-75-1) [\[SWS\\_CM\\_01006\]](#page-75-2) [\[SWS\\_CM\\_01007\]](#page-75-3) [\[SWS\\_CM\\_01008\]](#page-78-6) [\[SWS\\_CM\\_01009\]](#page-75-4) [\[SWS\\_CM\\_01015\]](#page-76-0) [\[SWS\\_CM\\_01018\]](#page-78-7) [\[SWS\\_CM\\_01031\]](#page-76-1)

[\[SWS\\_CM\\_00002\]](#page-111-1) [\[SWS\\_CM\\_00101\]](#page-112-1) [\[SWS\\_CM\\_00102\]](#page-112-2) [\[SWS\\_CM\\_00103\]](#page-112-3) [\[SWS\\_CM\\_00130\]](#page-113-2) [\[SWS\\_CM\\_00201\]](#page-29-5) [\[SWS\\_CM\\_00203\]](#page-31-0) [\[SWS\\_CM\\_00302\]](#page-81-0)

[\[SWS\\_CM\\_00004\]](#page-111-2) [\[SWS\\_CM\\_00121\]](#page-117-1) [\[SWS\\_CM\\_00122\]](#page-117-2) [\[SWS\\_CM\\_00123\]](#page-117-3) [\[SWS\\_CM\\_00124\]](#page-118-1) [\[SWS\\_CM\\_00125\]](#page-118-2) [\[SWS\\_CM\\_00131\]](#page-118-3) [\[SWS\\_CM\\_00202\]](#page-30-0) [\[SWS\\_CM\\_00209\]](#page-30-1) [\[SWS\\_CM\\_00303\]](#page-81-1) [\[SWS\\_CM\\_00304\]](#page-83-1) [\[SWS\\_CM\\_00305\]](#page-83-2) [\[SWS\\_CM\\_00312\]](#page-82-0) [\[SWS\\_CM\\_10352\]](#page-107-1)

[\[SWS\\_CM\\_00005\]](#page-111-3) [\[SWS\\_CM\\_00141\]](#page-119-2) [\[SWS\\_CM\\_00205\]](#page-32-0) [\[SWS\\_CM\\_00310\]](#page-85-0)

[\[SWS\\_CM\\_00151\]](#page-119-3) [\[SWS\\_CM\\_00207\]](#page-35-0) [\[SWS\\_CM\\_00310\]](#page-85-0) [\[SWS\\_CM\\_00311\]](#page-85-1)

[\[SWS\\_CM\\_00111\]](#page-112-4) [\[SWS\\_CM\\_00204\]](#page-32-1)

[\[SWS\\_CM\\_10370\]](#page-78-5)

[\[SWS\\_CM\\_10351\]](#page-76-2)

[\[SWS\\_CM\\_10353\]](#page-107-2)

[\[SWS\\_CM\\_00311\]](#page-85-1)

[\[SWS\\_CM\\_01010\]](#page-80-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The following tables reference the requirements specified in the Requirements on Com-

Please note that if column "Satisfied by" is empty for a specific requirement this means

munication Management document [\[5\]](#page-6-6) and links to the fulfillment of these.

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-6"></span>**[RS\_CM\_00001]** The Communication

<span id="page-10-7"></span>**[RS\_CM\_00002]** The service header files shall

<span id="page-10-1"></span>**[RS\_CM\_00101]** Communication Management

<span id="page-10-2"></span>**[RS\_CM\_00102]** Communication Management

<span id="page-10-4"></span>**[RS\_CM\_00103]** Communication Management

<span id="page-10-5"></span>**[RS\_CM\_00104]** Communication Management

<span id="page-10-3"></span>**[RS\_CM\_00105]** Communication Management

<span id="page-10-8"></span>**[RS\_CM\_00200]** The Communication

11 of 181

certain service

service instance

offering services

Service IDs

services

services

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Management shall provide a standardized header file structure for each service.

define the namespace for the

shall provide an interface to offer

shall provide an interface to find

shall provide an interface to subscribe to a specific event provided by an instance of a

shall provide an interface to stop the subscription to an event of a

shall provide an interface to stop

— AUTOSAR CONFIDENTIAL —

Management shall transform Fully Qualified Service IDs to communication protocol specific

respective service.

[\[SWS\\_CM\\_00003\]](#page-111-4) [\[SWS\\_CM\\_00161\]](#page-113-3) [\[SWS\\_CM\\_00162\]](#page-113-4) [\[SWS\\_CM\\_00163\]](#page-113-5) [\[SWS\\_CM\\_00252\]](#page-56-0) [\[SWS\\_CM\\_00253\]](#page-56-1) [\[SWS\\_CM\\_00254\]](#page-56-2) [\[SWS\\_CM\\_00255\]](#page-57-0) [\[SWS\\_CM\\_00256\]](#page-57-1) [\[SWS\\_CM\\_00257\]](#page-63-0) [\[SWS\\_CM\\_00258\]](#page-64-0) [\[SWS\\_CM\\_00259\]](#page-64-1) [\[SWS\\_CM\\_00260\]](#page-65-0) [\[SWS\\_CM\\_00262\]](#page-67-0) [\[SWS\\_CM\\_00263\]](#page-67-1) [\[SWS\\_CM\\_00264\]](#page-68-0) [\[SWS\\_CM\\_00265\]](#page-68-1) [\[SWS\\_CM\\_00308\]](#page-85-2) [\[SWS\\_CM\\_10034\]](#page-53-1) [\[SWS\\_CM\\_10036\]](#page-55-0) [\[SWS\\_CM\\_10037\]](#page-54-0) [\[SWS\\_CM\\_10042\]](#page-55-1) [\[SWS\\_CM\\_10053\]](#page-59-0) [\[SWS\\_CM\\_10054\]](#page-59-1) [\[SWS\\_CM\\_10055\]](#page-60-0) [\[SWS\\_CM\\_10056\]](#page-60-1) [\[SWS\\_CM\\_10057\]](#page-60-2) [\[SWS\\_CM\\_10058\]](#page-60-3) [\[SWS\\_CM\\_10059\]](#page-60-4) [\[SWS\\_CM\\_10060\]](#page-60-5) [\[SWS\\_CM\\_10070\]](#page-66-0) [\[SWS\\_CM\\_10072\]](#page-66-1) [\[SWS\\_CM\\_10076\]](#page-65-1) [\[SWS\\_CM\\_10218\]](#page-57-2) [\[SWS\\_CM\\_10219\]](#page-58-0) [\[SWS\\_CM\\_10222\]](#page-66-2) [\[SWS\\_CM\\_10234\]](#page-65-2) [\[SWS\\_CM\\_10242\]](#page-60-6) [\[SWS\\_CM\\_10243\]](#page-61-0) [\[SWS\\_CM\\_10245\]](#page-62-0) [\[SWS\\_CM\\_10247\]](#page-63-1) [\[SWS\\_CM\\_10248\]](#page-60-7) [\[SWS\\_CM\\_10252\]](#page-56-3) [\[SWS\\_CM\\_10253\]](#page-57-3) [\[SWS\\_CM\\_10256\]](#page-64-2) [\[SWS\\_CM\\_10257\]](#page-65-3) [\[SWS\\_CM\\_10258\]](#page-64-3) [\[SWS\\_CM\\_10259\]](#page-53-2) [\[SWS\\_CM\\_10260\]](#page-54-1) [\[SWS\\_CM\\_10261\]](#page-67-2) [\[SWS\\_CM\\_10262\]](#page-67-3) [\[SWS\\_CM\\_10263\]](#page-54-2) [\[SWS\\_CM\\_10264\]](#page-68-2) [\[SWS\\_CM\\_10265\]](#page-69-1) [\[SWS\\_CM\\_10266\]](#page-69-2) [\[SWS\\_CM\\_10267\]](#page-68-3) [\[SWS\\_CM\\_10268\]](#page-56-4) [\[SWS\\_CM\\_10269\]](#page-57-4) [\[SWS\\_CM\\_10270\]](#page-57-5) [\[SWS\\_CM\\_10271\]](#page-61-1) [\[SWS\\_CM\\_10272\]](#page-61-2) [\[SWS\\_CM\\_10273\]](#page-61-3) [\[SWS\\_CM\\_10274\]](#page-61-4) [\[SWS\\_CM\\_10275\]](#page-62-1) [\[SWS\\_CM\\_10276\]](#page-62-2) [\[SWS\\_CM\\_10277\]](#page-62-3) [\[SWS\\_CM\\_10278\]](#page-62-4) [\[SWS\\_CM\\_10279\]](#page-64-4) [\[SWS\\_CM\\_10280\]](#page-64-5) [\[SWS\\_CM\\_10281\]](#page-65-4) [\[SWS\\_CM\\_10282\]](#page-67-4) [\[SWS\\_CM\\_10283\]](#page-68-4) [\[SWS\\_CM\\_10284\]](#page-68-5) [\[SWS\\_CM\\_10285\]](#page-59-2) [\[SWS\\_CM\\_10286\]](#page-60-8) [\[SWS\\_CM\\_10287\]](#page-36-1) [\[SWS\\_CM\\_10288\]](#page-36-2) [\[SWS\\_CM\\_10289\]](#page-36-3) [\[SWS\\_CM\\_10290\]](#page-36-4) [\[SWS\\_CM\\_10291\]](#page-37-0) [\[SWS\\_CM\\_10292\]](#page-37-1) [\[SWS\\_CM\\_10293\]](#page-38-0) [\[SWS\\_CM\\_10294\]](#page-38-1) [\[SWS\\_CM\\_10319\]](#page-46-1) [\[SWS\\_CM\\_10320\]](#page-46-2) [\[SWS\\_CM\\_10321\]](#page-46-3) [\[SWS\\_CM\\_10322\]](#page-47-0) [\[SWS\\_CM\\_10323\]](#page-47-1) [\[SWS\\_CM\\_10324\]](#page-47-2) [\[SWS\\_CM\\_10325\]](#page-48-0) [\[SWS\\_CM\\_10326\]](#page-48-1) [\[SWS\\_CM\\_10361\]](#page-55-2)

**Requirement Description Satisfied by**

shall provide an API to send events to other applications

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-11-0"></span>**[RS\_CM\_00201]** Communication Management

12 of 181

[\[SWS\\_CM\\_10361\]](#page-55-2)

[\[SWS\\_CM\\_10328\]](#page-48-3)

[\[SWS\\_CM\\_10000\]](#page-29-6)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00181\]](#page-120-2) [\[SWS\\_CM\\_00182\]](#page-120-3) [\[SWS\\_CM\\_00183\]](#page-121-1) [\[SWS\\_CM\\_00300\]](#page-83-3) [\[SWS\\_CM\\_00306\]](#page-84-0) [\[SWS\\_CM\\_00307\]](#page-84-1) [\[SWS\\_CM\\_00309\]](#page-85-3) [\[SWS\\_CM\\_10296\]](#page-38-3)

[\[SWS\\_CM\\_00171\]](#page-119-4) [\[SWS\\_CM\\_00252\]](#page-56-0) [\[SWS\\_CM\\_00253\]](#page-56-1) [\[SWS\\_CM\\_00254\]](#page-56-2) [\[SWS\\_CM\\_00255\]](#page-57-0) [\[SWS\\_CM\\_00256\]](#page-57-1) [\[SWS\\_CM\\_00257\]](#page-63-0) [\[SWS\\_CM\\_00258\]](#page-64-0) [\[SWS\\_CM\\_00259\]](#page-64-1) [\[SWS\\_CM\\_00260\]](#page-65-0) [\[SWS\\_CM\\_00262\]](#page-67-0) [\[SWS\\_CM\\_00263\]](#page-67-1) [\[SWS\\_CM\\_00264\]](#page-68-0) [\[SWS\\_CM\\_00265\]](#page-68-1) [\[SWS\\_CM\\_00266\]](#page-120-1) [\[SWS\\_CM\\_00300\]](#page-83-3) [\[SWS\\_CM\\_00306\]](#page-84-0) [\[SWS\\_CM\\_00307\]](#page-84-1) [\[SWS\\_CM\\_10016\]](#page-54-3) [\[SWS\\_CM\\_10017\]](#page-54-4) [\[SWS\\_CM\\_10036\]](#page-55-0) [\[SWS\\_CM\\_10037\]](#page-54-0) [\[SWS\\_CM\\_10042\]](#page-55-1) [\[SWS\\_CM\\_10053\]](#page-59-0) [\[SWS\\_CM\\_10054\]](#page-59-1) [\[SWS\\_CM\\_10055\]](#page-60-0) [\[SWS\\_CM\\_10056\]](#page-60-1) [\[SWS\\_CM\\_10057\]](#page-60-2) [\[SWS\\_CM\\_10058\]](#page-60-3) [\[SWS\\_CM\\_10059\]](#page-60-4) [\[SWS\\_CM\\_10060\]](#page-60-5) [\[SWS\\_CM\\_10070\]](#page-66-0) [\[SWS\\_CM\\_10072\]](#page-66-1) [\[SWS\\_CM\\_10076\]](#page-65-1) [\[SWS\\_CM\\_10169\]](#page-53-3) [\[SWS\\_CM\\_10218\]](#page-57-2) [\[SWS\\_CM\\_10219\]](#page-58-0) [\[SWS\\_CM\\_10222\]](#page-66-2) [\[SWS\\_CM\\_10234\]](#page-65-2) [\[SWS\\_CM\\_10242\]](#page-60-6) [\[SWS\\_CM\\_10243\]](#page-61-0) [\[SWS\\_CM\\_10245\]](#page-62-0) [\[SWS\\_CM\\_10247\]](#page-63-1) [\[SWS\\_CM\\_10248\]](#page-60-7) [\[SWS\\_CM\\_10252\]](#page-56-3) [\[SWS\\_CM\\_10253\]](#page-57-3) [\[SWS\\_CM\\_10256\]](#page-64-2) [\[SWS\\_CM\\_10257\]](#page-65-3) [\[SWS\\_CM\\_10258\]](#page-64-3) [\[SWS\\_CM\\_10259\]](#page-53-2) [\[SWS\\_CM\\_10260\]](#page-54-1) [\[SWS\\_CM\\_10261\]](#page-67-2) [\[SWS\\_CM\\_10262\]](#page-67-3) [\[SWS\\_CM\\_10264\]](#page-68-2) [\[SWS\\_CM\\_10265\]](#page-69-1) [\[SWS\\_CM\\_10266\]](#page-69-2) [\[SWS\\_CM\\_10267\]](#page-68-3) [\[SWS\\_CM\\_10268\]](#page-56-4) [\[SWS\\_CM\\_10269\]](#page-57-4) [\[SWS\\_CM\\_10270\]](#page-57-5) [\[SWS\\_CM\\_10271\]](#page-61-1) [\[SWS\\_CM\\_10272\]](#page-61-2) [\[SWS\\_CM\\_10273\]](#page-61-3) [\[SWS\\_CM\\_10274\]](#page-61-4) [\[SWS\\_CM\\_10275\]](#page-62-1) [\[SWS\\_CM\\_10276\]](#page-62-2) [\[SWS\\_CM\\_10277\]](#page-62-3) [\[SWS\\_CM\\_10278\]](#page-62-4) [\[SWS\\_CM\\_10279\]](#page-64-4) [\[SWS\\_CM\\_10280\]](#page-64-5) [\[SWS\\_CM\\_10281\]](#page-65-4) [\[SWS\\_CM\\_10282\]](#page-67-4) [\[SWS\\_CM\\_10283\]](#page-68-4) [\[SWS\\_CM\\_10284\]](#page-68-5) [\[SWS\\_CM\\_10285\]](#page-59-2) [\[SWS\\_CM\\_10286\]](#page-60-8) [\[SWS\\_CM\\_10295\]](#page-38-2) [\[SWS\\_CM\\_10327\]](#page-48-2)

**Requirement Description Satisfied by**

shall provide an API to the application to poll received

<span id="page-12-1"></span>**[RS\_CM\_00202]** Communication Management

events

<span id="page-12-2"></span>**[RS\_CM\_00203]** Communication Management

accordingly.

<span id="page-12-0"></span>**[RS\_CM\_00204]** The Communication

13 of 181

shall trigger the application on

Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol

— AUTOSAR CONFIDENTIAL —

reception of an event

[\[SWS\\_CM\\_10000\]](#page-29-6)

[\[SWS\\_CM\\_01032\]](#page-102-0) [\[SWS\\_CM\\_01033\]](#page-92-0) [\[SWS\\_CM\\_01034\]](#page-93-0) [\[SWS\\_CM\\_01035\]](#page-93-1) [\[SWS\\_CM\\_01036\]](#page-93-2) [\[SWS\\_CM\\_01037\]](#page-94-0) [\[SWS\\_CM\\_01038\]](#page-94-1) [\[SWS\\_CM\\_01039\]](#page-94-2) [\[SWS\\_CM\\_01040\]](#page-94-3) [\[SWS\\_CM\\_01041\]](#page-94-4) [\[SWS\\_CM\\_01042\]](#page-94-5) [\[SWS\\_CM\\_01043\]](#page-95-1) [\[SWS\\_CM\\_01044\]](#page-58-1) [\[SWS\\_CM\\_01045\]](#page-59-3) [\[SWS\\_CM\\_01046\]](#page-59-4) [\[SWS\\_CM\\_01047\]](#page-59-5) [\[SWS\\_CM\\_01048\]](#page-59-6) [\[SWS\\_CM\\_01049\]](#page-59-7)

[\[SWS\\_CM\\_00191\]](#page-114-1) [\[SWS\\_CM\\_00198\]](#page-115-1) [\[SWS\\_CM\\_00199\]](#page-115-2) [\[SWS\\_CM\\_00252\]](#page-56-0) [\[SWS\\_CM\\_00253\]](#page-56-1) [\[SWS\\_CM\\_00254\]](#page-56-2) [\[SWS\\_CM\\_00255\]](#page-57-0) [\[SWS\\_CM\\_00256\]](#page-57-1) [\[SWS\\_CM\\_00257\]](#page-63-0) [\[SWS\\_CM\\_00258\]](#page-64-0) [\[SWS\\_CM\\_00259\]](#page-64-1) [\[SWS\\_CM\\_00260\]](#page-65-0) [\[SWS\\_CM\\_00262\]](#page-67-0) [\[SWS\\_CM\\_00263\]](#page-67-1) [\[SWS\\_CM\\_00264\]](#page-68-0) [\[SWS\\_CM\\_00265\]](#page-68-1) [\[SWS\\_CM\\_00301\]](#page-86-2) [\[SWS\\_CM\\_00400\]](#page-98-0) [\[SWS\\_CM\\_00401\]](#page-98-1) [\[SWS\\_CM\\_00402\]](#page-98-2) [\[SWS\\_CM\\_00403\]](#page-99-0) [\[SWS\\_CM\\_00404\]](#page-99-1) [\[SWS\\_CM\\_00405\]](#page-100-0) [\[SWS\\_CM\\_00406\]](#page-102-1) [\[SWS\\_CM\\_00407\]](#page-103-0) [\[SWS\\_CM\\_00408\]](#page-104-0) [\[SWS\\_CM\\_00409\]](#page-104-1) [\[SWS\\_CM\\_00410\]](#page-105-0) [\[SWS\\_CM\\_00411\]](#page-96-0) [\[SWS\\_CM\\_00413\]](#page-100-1) [\[SWS\\_CM\\_00414\]](#page-100-2) [\[SWS\\_CM\\_00415\]](#page-101-0) [\[SWS\\_CM\\_00416\]](#page-101-1) [\[SWS\\_CM\\_00418\]](#page-101-2) [\[SWS\\_CM\\_00419\]](#page-101-3) [\[SWS\\_CM\\_00420\]](#page-101-4) [\[SWS\\_CM\\_00421\]](#page-96-1) [\[SWS\\_CM\\_00422\]](#page-96-2) [\[SWS\\_CM\\_00423\]](#page-95-2) [\[SWS\\_CM\\_00424\]](#page-106-0) [\[SWS\\_CM\\_00425\]](#page-106-1) [\[SWS\\_CM\\_00426\]](#page-107-3) [\[SWS\\_CM\\_00427\]](#page-102-2) [\[SWS\\_CM\\_00428\]](#page-101-5) [\[SWS\\_CM\\_10036\]](#page-55-0) [\[SWS\\_CM\\_10037\]](#page-54-0) [\[SWS\\_CM\\_10042\]](#page-55-1) [\[SWS\\_CM\\_10053\]](#page-59-0) [\[SWS\\_CM\\_10054\]](#page-59-1) [\[SWS\\_CM\\_10055\]](#page-60-0) [\[SWS\\_CM\\_10056\]](#page-60-1) [\[SWS\\_CM\\_10057\]](#page-60-2) [\[SWS\\_CM\\_10058\]](#page-60-3) [\[SWS\\_CM\\_10059\]](#page-60-4) [\[SWS\\_CM\\_10060\]](#page-60-5) [\[SWS\\_CM\\_10070\]](#page-66-0) [\[SWS\\_CM\\_10072\]](#page-66-1) [\[SWS\\_CM\\_10076\]](#page-65-1) [\[SWS\\_CM\\_10218\]](#page-57-2) [\[SWS\\_CM\\_10219\]](#page-58-0) [\[SWS\\_CM\\_10222\]](#page-66-2) [\[SWS\\_CM\\_10234\]](#page-65-2) [\[SWS\\_CM\\_10242\]](#page-60-6) [\[SWS\\_CM\\_10243\]](#page-61-0) [\[SWS\\_CM\\_10245\]](#page-62-0) [\[SWS\\_CM\\_10247\]](#page-63-1) [\[SWS\\_CM\\_10248\]](#page-60-7) [\[SWS\\_CM\\_10252\]](#page-56-3) [\[SWS\\_CM\\_10253\]](#page-57-3) [\[SWS\\_CM\\_10256\]](#page-64-2) [\[SWS\\_CM\\_10257\]](#page-65-3) [\[SWS\\_CM\\_10258\]](#page-64-3)

**Requirement Description Satisfied by**

Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E

shall provide an interface to provide methods to other

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-13-0"></span>**[RS\_CM\_00205]** The Communication

protocol).

<span id="page-13-1"></span>**[RS\_CM\_00211]** Communication Management

14 of 181

applications

[\[SWS\\_CM\\_10259\]](#page-53-2) [\[SWS\\_CM\\_10260\]](#page-54-1) [\[SWS\\_CM\\_10261\]](#page-67-2) [\[SWS\\_CM\\_10262\]](#page-67-3) [\[SWS\\_CM\\_10263\]](#page-54-2) [\[SWS\\_CM\\_10264\]](#page-68-2) [\[SWS\\_CM\\_10265\]](#page-69-1) [\[SWS\\_CM\\_10266\]](#page-69-2) [\[SWS\\_CM\\_10267\]](#page-68-3) [\[SWS\\_CM\\_10268\]](#page-56-4) [\[SWS\\_CM\\_10269\]](#page-57-4) [\[SWS\\_CM\\_10270\]](#page-57-5) [\[SWS\\_CM\\_10271\]](#page-61-1) [\[SWS\\_CM\\_10272\]](#page-61-2) [\[SWS\\_CM\\_10273\]](#page-61-3) [\[SWS\\_CM\\_10274\]](#page-61-4) [\[SWS\\_CM\\_10275\]](#page-62-1) [\[SWS\\_CM\\_10276\]](#page-62-2) [\[SWS\\_CM\\_10277\]](#page-62-3) [\[SWS\\_CM\\_10278\]](#page-62-4) [\[SWS\\_CM\\_10279\]](#page-64-4) [\[SWS\\_CM\\_10280\]](#page-64-5) [\[SWS\\_CM\\_10281\]](#page-65-4) [\[SWS\\_CM\\_10282\]](#page-67-4) [\[SWS\\_CM\\_10283\]](#page-68-4) [\[SWS\\_CM\\_10284\]](#page-68-5) [\[SWS\\_CM\\_10285\]](#page-59-2) [\[SWS\\_CM\\_10286\]](#page-60-8) [\[SWS\\_CM\\_10354\]](#page-108-0) [\[SWS\\_CM\\_10355\]](#page-108-1) [\[SWS\\_CM\\_10356\]](#page-108-2) [\[SWS\\_CM\\_10361\]](#page-55-2) [\[SWS\\_CM\\_10362\]](#page-115-3) [\[SWS\\_CM\\_10371\]](#page-122-0)

[\[SWS\\_CM\\_00006\]](#page-112-5) [\[SWS\\_CM\\_00192\]](#page-122-1) [\[SWS\\_CM\\_00194\]](#page-122-2) [\[SWS\\_CM\\_00195\]](#page-122-3) [\[SWS\\_CM\\_00196\]](#page-121-2) [\[SWS\\_CM\\_10297\]](#page-39-1) [\[SWS\\_CM\\_10298\]](#page-39-2) [\[SWS\\_CM\\_10299\]](#page-39-3) [\[SWS\\_CM\\_10300\]](#page-39-4) [\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10303\]](#page-41-0) [\[SWS\\_CM\\_10304\]](#page-41-1) [\[SWS\\_CM\\_10305\]](#page-41-2) [\[SWS\\_CM\\_10306\]](#page-41-3) [\[SWS\\_CM\\_10307\]](#page-41-4) [\[SWS\\_CM\\_10308\]](#page-42-0) [\[SWS\\_CM\\_10309\]](#page-42-1) [\[SWS\\_CM\\_10310\]](#page-42-2) [\[SWS\\_CM\\_10311\]](#page-42-3) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10314\]](#page-44-1) [\[SWS\\_CM\\_10315\]](#page-44-2) [\[SWS\\_CM\\_10316\]](#page-45-0) [\[SWS\\_CM\\_10317\]](#page-45-1) [\[SWS\\_CM\\_10318\]](#page-46-4) [\[SWS\\_CM\\_10329\]](#page-48-4) [\[SWS\\_CM\\_10330\]](#page-48-5) [\[SWS\\_CM\\_10331\]](#page-49-0) [\[SWS\\_CM\\_10332\]](#page-49-1) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10335\]](#page-50-0) [\[SWS\\_CM\\_10336\]](#page-50-1) [\[SWS\\_CM\\_10337\]](#page-51-0) [\[SWS\\_CM\\_10338\]](#page-51-1) [\[SWS\\_CM\\_10339\]](#page-51-2) [\[SWS\\_CM\\_10340\]](#page-51-3) [\[SWS\\_CM\\_10341\]](#page-51-4) [\[SWS\\_CM\\_10342\]](#page-51-5) [\[SWS\\_CM\\_10343\]](#page-51-6) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1) [\[SWS\\_CM\\_10346\]](#page-53-4) [\[SWS\\_CM\\_10347\]](#page-53-5) [\[SWS\\_CM\\_10348\]](#page-53-6) [\[SWS\\_CM\\_10349\]](#page-53-7) [\[SWS\\_CM\\_10350\]](#page-53-8) [\[SWS\\_CM\\_10359\]](#page-45-2) [\[SWS\\_CM\\_10362\]](#page-115-3)

[\[SWS\\_CM\\_10371\]](#page-122-0)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00006\]](#page-112-5) [\[SWS\\_CM\\_00193\]](#page-122-4) [\[SWS\\_CM\\_00194\]](#page-122-2) [\[SWS\\_CM\\_00196\]](#page-121-2) [\[SWS\\_CM\\_00197\]](#page-122-5) [\[SWS\\_CM\\_10297\]](#page-39-1) [\[SWS\\_CM\\_10298\]](#page-39-2) [\[SWS\\_CM\\_10299\]](#page-39-3) [\[SWS\\_CM\\_10300\]](#page-39-4) [\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10303\]](#page-41-0) [\[SWS\\_CM\\_10304\]](#page-41-1) [\[SWS\\_CM\\_10305\]](#page-41-2) [\[SWS\\_CM\\_10306\]](#page-41-3) [\[SWS\\_CM\\_10307\]](#page-41-4) [\[SWS\\_CM\\_10308\]](#page-42-0) [\[SWS\\_CM\\_10309\]](#page-42-1) [\[SWS\\_CM\\_10310\]](#page-42-2) [\[SWS\\_CM\\_10311\]](#page-42-3) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10314\]](#page-44-1) [\[SWS\\_CM\\_10315\]](#page-44-2)

**Requirement Description Satisfied by**

<span id="page-14-0"></span>**[RS\_CM\_00212]** Communication Management

<span id="page-14-1"></span>**[RS\_CM\_00213]** Communication Management

15 of 181

shall provide an interface to call service methods asynchronously

— AUTOSAR CONFIDENTIAL —

synchronously

shall provide an interface to call methods of other applications

[\[SWS\\_CM\\_10316\]](#page-45-0) [\[SWS\\_CM\\_10317\]](#page-45-1) [\[SWS\\_CM\\_10318\]](#page-46-4) [\[SWS\\_CM\\_10329\]](#page-48-4) [\[SWS\\_CM\\_10330\]](#page-48-5) [\[SWS\\_CM\\_10331\]](#page-49-0) [\[SWS\\_CM\\_10332\]](#page-49-1) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10334\]](#page-50-2) [\[SWS\\_CM\\_10335\]](#page-50-0) [\[SWS\\_CM\\_10336\]](#page-50-1) [\[SWS\\_CM\\_10337\]](#page-51-0) [\[SWS\\_CM\\_10338\]](#page-51-1) [\[SWS\\_CM\\_10339\]](#page-51-2) [\[SWS\\_CM\\_10340\]](#page-51-3) [\[SWS\\_CM\\_10341\]](#page-51-4) [\[SWS\\_CM\\_10342\]](#page-51-5) [\[SWS\\_CM\\_10343\]](#page-51-6) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1) [\[SWS\\_CM\\_10346\]](#page-53-4) [\[SWS\\_CM\\_10347\]](#page-53-5) [\[SWS\\_CM\\_10348\]](#page-53-6) [\[SWS\\_CM\\_10349\]](#page-53-7) [\[SWS\\_CM\\_10350\]](#page-53-8) [\[SWS\\_CM\\_10359\]](#page-45-2) [\[SWS\\_CM\\_10362\]](#page-115-3) [\[SWS\\_CM\\_10371\]](#page-122-0)

[\[SWS\\_CM\\_00193\]](#page-122-4) [\[SWS\\_CM\\_00320\]](#page-87-0) [\[SWS\\_CM\\_00321\]](#page-87-1) [\[SWS\\_CM\\_00322\]](#page-88-0) [\[SWS\\_CM\\_00323\]](#page-88-1) [\[SWS\\_CM\\_00324\]](#page-88-2) [\[SWS\\_CM\\_00325\]](#page-88-3) [\[SWS\\_CM\\_00326\]](#page-88-4) [\[SWS\\_CM\\_00327\]](#page-89-0) [\[SWS\\_CM\\_00328\]](#page-89-1) [\[SWS\\_CM\\_00329\]](#page-89-2) [\[SWS\\_CM\\_00330\]](#page-89-3) [\[SWS\\_CM\\_00332\]](#page-90-0) [\[SWS\\_CM\\_00340\]](#page-90-1) [\[SWS\\_CM\\_00341\]](#page-91-0) [\[SWS\\_CM\\_00342\]](#page-91-1) [\[SWS\\_CM\\_00343\]](#page-91-2) [\[SWS\\_CM\\_00344\]](#page-91-3) [\[SWS\\_CM\\_00345\]](#page-91-4) [\[SWS\\_CM\\_00346\]](#page-92-1) [\[SWS\\_CM\\_00347\]](#page-92-2) [\[SWS\\_CM\\_00348\]](#page-92-3) [\[SWS\\_CM\\_10362\]](#page-115-3) [\[SWS\\_CM\\_10371\]](#page-122-0)

[\[SWS\\_CM\\_00197\]](#page-122-5) [\[SWS\\_CM\\_00321\]](#page-87-1) [\[SWS\\_CM\\_00331\]](#page-90-2) [\[SWS\\_CM\\_00340\]](#page-90-1) [\[SWS\\_CM\\_00341\]](#page-91-0) [\[SWS\\_CM\\_00342\]](#page-91-1) [\[SWS\\_CM\\_00343\]](#page-91-2) [\[SWS\\_CM\\_00344\]](#page-91-3) [\[SWS\\_CM\\_00345\]](#page-91-4) [\[SWS\\_CM\\_00346\]](#page-92-1) [\[SWS\\_CM\\_00347\]](#page-92-2) [\[SWS\\_CM\\_00348\]](#page-92-3) [\[SWS\\_CM\\_10317\]](#page-45-1) [\[SWS\\_CM\\_10318\]](#page-46-4) [\[SWS\\_CM\\_10349\]](#page-53-7) [\[SWS\\_CM\\_10350\]](#page-53-8)

[\[SWS\\_CM\\_00113\]](#page-123-3) [\[SWS\\_CM\\_10329\]](#page-48-4) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10335\]](#page-50-0) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10346\]](#page-53-4)

[\[SWS\\_CM\\_00112\]](#page-123-4) [\[SWS\\_CM\\_00114\]](#page-116-2) [\[SWS\\_CM\\_00115\]](#page-116-3) [\[SWS\\_CM\\_00116\]](#page-116-4) [\[SWS\\_CM\\_00117\]](#page-116-5) [\[SWS\\_CM\\_00119\]](#page-116-6) [\[SWS\\_CM\\_00120\]](#page-123-5) [\[SWS\\_CM\\_00128\]](#page-117-4) [\[SWS\\_CM\\_00129\]](#page-117-5) [\[SWS\\_CM\\_00132\]](#page-123-6) [\[SWS\\_CM\\_00133\]](#page-123-7) [\[SWS\\_CM\\_10329\]](#page-48-4) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10335\]](#page-50-0) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10346\]](#page-53-4)

[\[SWS\\_CM\\_10338\]](#page-51-1) [\[SWS\\_CM\\_10339\]](#page-51-2)

[\[SWS\\_CM\\_00007\]](#page-111-5)

[\[SWS\\_CM\\_10340\]](#page-51-3)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

shall provide an interface to query the result of an

asynchronously called service

shall trigger the application on completion of an asynchronously

called service method

shall provide a method to remotely set the field value

shall provide a method to remotely get the field value

shall provide an interface which aggregates methods to send an event and to register a get and set function for the field value

shall trigger the set method of the application which provides

— AUTOSAR CONFIDENTIAL —

<span id="page-15-4"></span>**[RS\_CM\_00214]** Communication Management

method

<span id="page-15-0"></span>**[RS\_CM\_00215]** Communication Management

<span id="page-15-1"></span>**[RS\_CM\_00217]** Communication Management

<span id="page-15-2"></span>**[RS\_CM\_00218]** Communication Management

<span id="page-15-5"></span>**[RS\_CM\_00219]** Communication Management

<span id="page-15-3"></span>**[RS\_CM\_00220]** Communication Management

the field

16 of 181

[\[SWS\\_CM\\_10340\]](#page-51-3)

[\[SWS\\_CM\\_90433\]](#page-24-1)

[\[SWS\\_CM\\_90433\]](#page-24-1)

[\[SWS\\_CM\\_90001\]](#page-70-3)

[\[SWS\\_CM\\_90102\]](#page-71-1)

[\[SWS\\_CM\\_00208\]](#page-35-1)

[\[SWS\\_CM\\_00206\]](#page-34-0)

[\[SWS\\_CM\\_00208\]](#page-35-1)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10338\]](#page-51-1) [\[SWS\\_CM\\_10339\]](#page-51-2)

[\[SWS\\_CM\\_90411\]](#page-28-2) [\[SWS\\_CM\\_90413\]](#page-28-3) [\[SWS\\_CM\\_90416\]](#page-28-4) [\[SWS\\_CM\\_90417\]](#page-28-5) [\[SWS\\_CM\\_90418\]](#page-29-7) [\[SWS\\_CM\\_90419\]](#page-29-8) [\[SWS\\_CM\\_90420\]](#page-84-2) [\[SWS\\_CM\\_90421\]](#page-109-1) [\[SWS\\_CM\\_90422\]](#page-109-2) [\[SWS\\_CM\\_90423\]](#page-110-0) [\[SWS\\_CM\\_90424\]](#page-120-4) [\[SWS\\_CM\\_90431\]](#page-29-9)

[\[SWS\\_CM\\_90401\]](#page-25-1) [\[SWS\\_CM\\_90402\]](#page-24-2) [\[SWS\\_CM\\_90403\]](#page-25-2) [\[SWS\\_CM\\_90404\]](#page-25-3) [\[SWS\\_CM\\_90405\]](#page-26-1) [\[SWS\\_CM\\_90406\]](#page-26-2) [\[SWS\\_CM\\_90407\]](#page-27-0) [\[SWS\\_CM\\_90408\]](#page-28-6) [\[SWS\\_CM\\_90409\]](#page-28-7) [\[SWS\\_CM\\_90410\]](#page-28-8) [\[SWS\\_CM\\_90411\]](#page-28-2) [\[SWS\\_CM\\_90412\]](#page-28-9) [\[SWS\\_CM\\_90413\]](#page-28-3) [\[SWS\\_CM\\_90414\]](#page-28-10) [\[SWS\\_CM\\_90415\]](#page-28-11) [\[SWS\\_CM\\_90416\]](#page-28-4) [\[SWS\\_CM\\_90417\]](#page-28-5) [\[SWS\\_CM\\_90430\]](#page-25-4)

[\[SWS\\_CM\\_90003\]](#page-70-5) [\[SWS\\_CM\\_90004\]](#page-70-6)

[\[SWS\\_CM\\_90101\]](#page-71-0) [\[SWS\\_CM\\_90102\]](#page-71-1) [\[SWS\\_CM\\_90103\]](#page-71-2) [\[SWS\\_CM\\_90104\]](#page-72-0) [\[SWS\\_CM\\_90105\]](#page-72-1) [\[SWS\\_CM\\_90106\]](#page-72-2) [\[SWS\\_CM\\_90107\]](#page-72-3) [\[SWS\\_CM\\_90108\]](#page-73-0) [\[SWS\\_CM\\_90109\]](#page-73-1) [\[SWS\\_CM\\_90110\]](#page-73-2)

[\[SWS\\_CM\\_00202\]](#page-30-0) [\[SWS\\_CM\\_00203\]](#page-31-0) [\[SWS\\_CM\\_00204\]](#page-32-1) [\[SWS\\_CM\\_00205\]](#page-32-0) [\[SWS\\_CM\\_00206\]](#page-34-0) [\[SWS\\_CM\\_00207\]](#page-35-0)

[\[SWS\\_CM\\_00201\]](#page-29-5) [\[SWS\\_CM\\_00209\]](#page-30-1)

**Requirement Description Satisfied by**

behind the event API.

information for the detected communication failure

protected periodic/mixed periodic communication

Application shall be authentically

<span id="page-16-8"></span>**[RS\_SEC\_03019]** No description [\[SWS\\_CM\\_90001\]](#page-70-3) [\[SWS\\_CM\\_90002\]](#page-70-4)

— AUTOSAR CONFIDENTIAL —

linked to the manifest

performed through secure

communication to secure channels shall be defined

Protocol shall support to subscribe to events

Protocol shall support to deny

shall support configurable

Protocol shall define the format of the Service Discovery

shall trigger the get method of the application which provides

shall protect the transmission of data using E2E protocol, hidden

<span id="page-16-7"></span>**[RS\_CM\_00221]** Communication Management

the field

<span id="page-16-2"></span>**[RS\_E2E\_08534]** E2E Protocol shall provide error

<span id="page-16-0"></span>**[RS\_E2E\_08540]** E2E protocol shall support

<span id="page-16-9"></span>**[RS\_SEC\_03018]** Capabilities of an Adaptive

<span id="page-16-10"></span>**[RS\_SEC\_04001]** Secure communication shall be

channels

<span id="page-16-4"></span>**[RS\_SOMEIPSD\_00006]** SOME/IP Service Discovery

<span id="page-16-5"></span>**[RS\_SOMEIPSD\_00015]** SOME/IP Service Discovery

<span id="page-16-6"></span>**[RS\_SOMEIPSD\_00016]** SOME/IP Service Discovery

<span id="page-16-3"></span>**[RS\_SOMEIPSD\_00024]** SOME/IP Service Discovery

17 of 181

timings

subscriptions

message

<span id="page-16-11"></span>**[RS\_SEC\_04003]** The assignment of

<span id="page-16-1"></span>**[RS\_CM\_00223]** Communication Management

[\[SWS\\_CM\\_10291\]](#page-37-0) [\[SWS\\_CM\\_10292\]](#page-37-1) [\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10323\]](#page-47-1) [\[SWS\\_CM\\_10324\]](#page-47-2) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10334\]](#page-50-2) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1)

[\[SWS\\_CM\\_10034\]](#page-53-1) [\[SWS\\_CM\\_10287\]](#page-36-1) [\[SWS\\_CM\\_10288\]](#page-36-2) [\[SWS\\_CM\\_10289\]](#page-36-3) [\[SWS\\_CM\\_10290\]](#page-36-4) [\[SWS\\_CM\\_10291\]](#page-37-0) [\[SWS\\_CM\\_10292\]](#page-37-1) [\[SWS\\_CM\\_10293\]](#page-38-0) [\[SWS\\_CM\\_10294\]](#page-38-1) [\[SWS\\_CM\\_10295\]](#page-38-2) [\[SWS\\_CM\\_10296\]](#page-38-3) [\[SWS\\_CM\\_10319\]](#page-46-1) [\[SWS\\_CM\\_10320\]](#page-46-2) [\[SWS\\_CM\\_10321\]](#page-46-3) [\[SWS\\_CM\\_10322\]](#page-47-0) [\[SWS\\_CM\\_10323\]](#page-47-1) [\[SWS\\_CM\\_10324\]](#page-47-2) [\[SWS\\_CM\\_10325\]](#page-48-0) [\[SWS\\_CM\\_10326\]](#page-48-1) [\[SWS\\_CM\\_10327\]](#page-48-2)

[\[SWS\\_CM\\_10034\]](#page-53-1) [\[SWS\\_CM\\_10287\]](#page-36-1)

[\[SWS\\_CM\\_10297\]](#page-39-1) [\[SWS\\_CM\\_10298\]](#page-39-2) [\[SWS\\_CM\\_10300\]](#page-39-4) [\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10303\]](#page-41-0) [\[SWS\\_CM\\_10304\]](#page-41-1) [\[SWS\\_CM\\_10305\]](#page-41-2) [\[SWS\\_CM\\_10306\]](#page-41-3) [\[SWS\\_CM\\_10307\]](#page-41-4)

[\[SWS\\_CM\\_10297\]](#page-39-1) [\[SWS\\_CM\\_10298\]](#page-39-2) [\[SWS\\_CM\\_10300\]](#page-39-4) [\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10303\]](#page-41-0) [\[SWS\\_CM\\_10304\]](#page-41-1) [\[SWS\\_CM\\_10305\]](#page-41-2) [\[SWS\\_CM\\_10306\]](#page-41-3) [\[SWS\\_CM\\_10307\]](#page-41-4) [\[SWS\\_CM\\_10308\]](#page-42-0) [\[SWS\\_CM\\_10309\]](#page-42-1) [\[SWS\\_CM\\_10310\]](#page-42-2) [\[SWS\\_CM\\_10311\]](#page-42-3) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10314\]](#page-44-1) [\[SWS\\_CM\\_10316\]](#page-45-0) [\[SWS\\_CM\\_10317\]](#page-45-1) [\[SWS\\_CM\\_10318\]](#page-46-4) [\[SWS\\_CM\\_10329\]](#page-48-4) [\[SWS\\_CM\\_10330\]](#page-48-5) [\[SWS\\_CM\\_10331\]](#page-49-0) [\[SWS\\_CM\\_10332\]](#page-49-1) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10334\]](#page-50-2) [\[SWS\\_CM\\_10335\]](#page-50-0) [\[SWS\\_CM\\_10336\]](#page-50-1) [\[SWS\\_CM\\_10337\]](#page-51-0) [\[SWS\\_CM\\_10338\]](#page-51-1) [\[SWS\\_CM\\_10339\]](#page-51-2) [\[SWS\\_CM\\_10340\]](#page-51-3) [\[SWS\\_CM\\_10341\]](#page-51-4) [\[SWS\\_CM\\_10342\]](#page-51-5) [\[SWS\\_CM\\_10343\]](#page-51-6) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1) [\[SWS\\_CM\\_10346\]](#page-53-4) [\[SWS\\_CM\\_10348\]](#page-53-6) [\[SWS\\_CM\\_10349\]](#page-53-7) [\[SWS\\_CM\\_10350\]](#page-53-8) [\[SWS\\_CM\\_10359\]](#page-45-2)

[\[SWS\\_CM\\_10292\]](#page-37-1) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10317\]](#page-45-1) [\[SWS\\_CM\\_10334\]](#page-50-2) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1) [\[SWS\\_CM\\_10357\]](#page-44-3) [\[SWS\\_CM\\_10358\]](#page-45-3)

[\[SWS\\_CM\\_10359\]](#page-45-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10328\]](#page-48-3)

[\[SWS\\_CM\\_10319\]](#page-46-1)

[\[SWS\\_CM\\_10314\]](#page-44-1)

**Requirement Description Satisfied by**

support of multiple versions of a

<span id="page-17-2"></span>**[RS\_SOMEIP\_00003]** SOME/IP protocol shall provide

<span id="page-17-0"></span>**[RS\_SOMEIP\_00004]** SOME/IP protocol shall support

<span id="page-17-1"></span>**[RS\_SOMEIP\_00005]** SOME/IP protocol shall support

<span id="page-17-4"></span>**[RS\_SOMEIP\_00006]** SOME/IP protocol shall support

<span id="page-17-5"></span>**[RS\_SOMEIP\_00007]** SOME/IP protocol shall support

<span id="page-17-3"></span>**[RS\_SOMEIP\_00008]** SOME/IP protocol shall support

18 of 181

error handling of RPC communication

— AUTOSAR CONFIDENTIAL —

communication

uni-directional RPC communication

bi-directional RPC communication

service interface

event communication

different strategies for event

[\[SWS\\_CM\\_10350\]](#page-53-8)

[\[SWS\\_CM\\_10319\]](#page-46-1)

[\[SWS\\_CM\\_10319\]](#page-46-1) [\[SWS\\_CM\\_10320\]](#page-46-2) [\[SWS\\_CM\\_10321\]](#page-46-3) [\[SWS\\_CM\\_10322\]](#page-47-0) [\[SWS\\_CM\\_10323\]](#page-47-1) [\[SWS\\_CM\\_10324\]](#page-47-2) [\[SWS\\_CM\\_10325\]](#page-48-0) [\[SWS\\_CM\\_10326\]](#page-48-1) [\[SWS\\_CM\\_10327\]](#page-48-2) [\[SWS\\_CM\\_10328\]](#page-48-3) [\[SWS\\_CM\\_10329\]](#page-48-4) [\[SWS\\_CM\\_10330\]](#page-48-5) [\[SWS\\_CM\\_10331\]](#page-49-0) [\[SWS\\_CM\\_10332\]](#page-49-1) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10334\]](#page-50-2) [\[SWS\\_CM\\_10335\]](#page-50-0) [\[SWS\\_CM\\_10336\]](#page-50-1) [\[SWS\\_CM\\_10337\]](#page-51-0) [\[SWS\\_CM\\_10338\]](#page-51-1) [\[SWS\\_CM\\_10339\]](#page-51-2) [\[SWS\\_CM\\_10340\]](#page-51-3) [\[SWS\\_CM\\_10341\]](#page-51-4) [\[SWS\\_CM\\_10342\]](#page-51-5) [\[SWS\\_CM\\_10343\]](#page-51-6) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1) [\[SWS\\_CM\\_10346\]](#page-53-4) [\[SWS\\_CM\\_10348\]](#page-53-6) [\[SWS\\_CM\\_10349\]](#page-53-7)

[\[SWS\\_CM\\_10288\]](#page-36-2) [\[SWS\\_CM\\_10298\]](#page-39-2) [\[SWS\\_CM\\_10299\]](#page-39-3) [\[SWS\\_CM\\_10309\]](#page-42-1) [\[SWS\\_CM\\_10310\]](#page-42-2) [\[SWS\\_CM\\_10320\]](#page-46-2) [\[SWS\\_CM\\_10330\]](#page-48-5) [\[SWS\\_CM\\_10331\]](#page-49-0) [\[SWS\\_CM\\_10341\]](#page-51-4) [\[SWS\\_CM\\_10342\]](#page-51-5)

[\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1)

[\[SWS\\_CM\\_10292\]](#page-37-1) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10324\]](#page-47-2) [\[SWS\\_CM\\_10334\]](#page-50-2) [\[SWS\\_CM\\_10345\]](#page-52-1)

[\[SWS\\_CM\\_10287\]](#page-36-1) [\[SWS\\_CM\\_10319\]](#page-46-1)

[\[SWS\\_CM\\_10292\]](#page-37-1) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10324\]](#page-47-2) [\[SWS\\_CM\\_10334\]](#page-50-2) [\[SWS\\_CM\\_10345\]](#page-52-1)

[\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10302\]](#page-40-0) [\[SWS\\_CM\\_10303\]](#page-41-0) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10314\]](#page-44-1) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10334\]](#page-50-2) [\[SWS\\_CM\\_10335\]](#page-50-0) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1) [\[SWS\\_CM\\_10346\]](#page-53-4)

[\[SWS\\_CM\\_10291\]](#page-37-0) [\[SWS\\_CM\\_10292\]](#page-37-1) [\[SWS\\_CM\\_10293\]](#page-38-0) [\[SWS\\_CM\\_10323\]](#page-47-1) [\[SWS\\_CM\\_10324\]](#page-47-2) [\[SWS\\_CM\\_10325\]](#page-48-0)

[\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1)

[\[SWS\\_CM\\_10013\]](#page-29-10) [\[SWS\\_CM\\_10172\]](#page-29-11)

[\[SWS\\_CM\\_10034\]](#page-53-1) [\[SWS\\_CM\\_10294\]](#page-38-1) [\[SWS\\_CM\\_10304\]](#page-41-1) [\[SWS\\_CM\\_10316\]](#page-45-0) [\[SWS\\_CM\\_10326\]](#page-48-1) [\[SWS\\_CM\\_10336\]](#page-50-1) [\[SWS\\_CM\\_10348\]](#page-53-6) [\[SWS\\_CM\\_10359\]](#page-45-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

field communication

<span id="page-18-10"></span>**[RS\_SOMEIP\_00009]** SOME/IP protocol shall support

<span id="page-18-2"></span>**[RS\_SOMEIP\_00010]** SOME/IP protocol shall support

<span id="page-18-7"></span>**[RS\_SOMEIP\_00012]** SOME/IP protocol shall support

<span id="page-18-5"></span>**[RS\_SOMEIP\_00014]** SOME/IP protocol shall support

<span id="page-18-1"></span>**[RS\_SOMEIP\_00017]** SOME/IP protocol shall support

<span id="page-18-11"></span>**[RS\_SOMEIP\_00018]** SOME/IP protocol shall support

<span id="page-18-4"></span>**[RS\_SOMEIP\_00019]** SOME/IP protocol shall identify

<span id="page-18-8"></span>**[RS\_SOMEIP\_00021]** SOME/IP protocol shall identify

<span id="page-18-3"></span>**[RS\_SOMEIP\_00022]** SOME/IP protocol shall identify

identifiers

<span id="page-18-9"></span>**[RS\_SOMEIP\_00025]** SOME/IP protocol shall support

<span id="page-18-0"></span>**[RS\_SOMEIP\_00026]** SOME/IP protocol shall define

payload

<span id="page-18-6"></span>**[RS\_SOMEIP\_00028]** SOME/IP protocol shall specify

data

19 of 181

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

the endianness of header and

the serialization algorithm for

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_10291\]](#page-37-0) [\[SWS\\_CM\\_10301\]](#page-39-5) [\[SWS\\_CM\\_10312\]](#page-42-4) [\[SWS\\_CM\\_10313\]](#page-44-0) [\[SWS\\_CM\\_10323\]](#page-47-1) [\[SWS\\_CM\\_10333\]](#page-49-2) [\[SWS\\_CM\\_10344\]](#page-52-0) [\[SWS\\_CM\\_10345\]](#page-52-1)

[\[SWS\\_CM\\_10289\]](#page-36-3) [\[SWS\\_CM\\_10290\]](#page-36-4) [\[SWS\\_CM\\_10321\]](#page-46-3) [\[SWS\\_CM\\_10322\]](#page-47-0)

[\[SWS\\_CM\\_01032\]](#page-102-0) [\[SWS\\_CM\\_01033\]](#page-92-0) [\[SWS\\_CM\\_01034\]](#page-93-0) [\[SWS\\_CM\\_01035\]](#page-93-1) [\[SWS\\_CM\\_01036\]](#page-93-2) [\[SWS\\_CM\\_01037\]](#page-94-0) [\[SWS\\_CM\\_01038\]](#page-94-1) [\[SWS\\_CM\\_01039\]](#page-94-2) [\[SWS\\_CM\\_01040\]](#page-94-3) [\[SWS\\_CM\\_01041\]](#page-94-4) [\[SWS\\_CM\\_01042\]](#page-94-5) [\[SWS\\_CM\\_01043\]](#page-95-1) [\[SWS\\_CM\\_01044\]](#page-58-1) [\[SWS\\_CM\\_01045\]](#page-59-3) [\[SWS\\_CM\\_01046\]](#page-59-4) [\[SWS\\_CM\\_01047\]](#page-59-5) [\[SWS\\_CM\\_01048\]](#page-59-6) [\[SWS\\_CM\\_01049\]](#page-59-7)

**Requirement Description Satisfied by**

support of multiple versions of

unicast and multicast based event communication

serialization of extensible data

<span id="page-19-2"></span>**[S\_CM\_00212]** No description [\[SWS\\_CM\\_10334\]](#page-50-2)

<span id="page-19-3"></span>**[SRS\_Xfrm\_00101]** No description [\[SWS\\_CM\\_11262\]](#page-54-5) [\[SWS\\_CM\\_11263\]](#page-54-6)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-19-1"></span>**[RS\_SOMEIP\_00041]** SOME/IP protocol shall provide

<span id="page-19-0"></span>**[RS\_SOMEIP\_00042]** SOME/IP protocol shall support

<span id="page-19-4"></span>**[RS\_SOMEIP\_00050]** SOME/IP protocol shall support

structs

20 of 181

the protocol

<span id="page-20-0"></span>**7 Functional specification**

cation paths between applications, both local and remote.

The AUTOSAR Adaptive architecture organizes the software of the AUTOSAR Adaptive foundation as functional clusters. These clusters offer common functionality as services to the applications. The Communication Management (CM) for AUTOSAR Adaptive is such a functional cluster and is part of "AUTOSAR Runtime for Adaptive Applications" - ARA. It is responsible for the construction and supervision of communi-

The CM provides the infrastructure that enables communication between Adaptive AUTOSAR Applications within one machine and with software entities on other machines, e.g. other Adaptive AUTOSAR applications or Classic AUTOSAR SWCs. All

This specification includes the syntax of the API, the relationship of API to the model and describes semantics, e.g. through state machines, and assumption of pre-, postconditions and use of APIs. The specification does not provide constraints on the SW architecture of a platform implementation, so there is no definition of basic software modules and no specification of implementation or internal technical architecture of

The Communication management of AUTOSAR Adaptive can be logically divided into

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

communication paths can be established at design- , start-up- or run-time.

<span id="page-20-1"></span>**7.1 General description**

the Communication Management.

<span id="page-20-2"></span>**7.1.1 Architectural concepts**

the following sub-parts:

21 of 181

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

<span id="page-21-0"></span>**Figure 7.1: Technical Architecture of Communication Management**

In the context of Communication Management, the following types of interfaces are

• Public Interface: Part of the Adaptive AUTOSAR API and specified in the SWS.

• Protected Interface: Interaction between functional clusters. Not normative, intended to make specification more readable and to support integration of SW

• Private Interface: Interaction between elements within a functional cluster. Not used in specifications, so it is a non-standardized interface. Used for communi-

cation inside Communication Management software (grey arrow in [7.1\)](#page-21-0)

Please note, that Language Binding and Communication Binding depend on a specific configuration by the integrator, but they need to be deployed within the application binary. This results in the fact that the serialization of the Communication Binding will

• Use of Service-oriented communication without dependency on a specific com-

• Make the API as lean as possible, neither supporting very specific use cases which could also be done on top of the API, nor supporting component model or higher level concepts. The API is restricted to support core communication

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Adaptive Application**

Execution Management **API**

This is the standardized ara::com API.

into demonstrator. (dotted arrow in [7.1\)](#page-21-0)

run in the execution context of the Adaptive Application.

munication protocol

mechanisms.

22 of 181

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

<span id="page-22-0"></span>**7.1.2 Design decisions**

23 of 181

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

Service-Oriented Communication (SoC) is the main communication pattern for Adaptive AUTOSAR Applications. It allows establishing communication paths both at design- and run-time, so it can be used to build up both static communication with known numbers of participants and dynamic communication with unknown number of participants. Figure [7.2](#page-24-3) shows the basic operation principle of Service-Oriented Com-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Full discovery and service instance selection support on API level

version.

[\[6\]](#page-6-7) and [\[7\]](#page-6-8)

design.

munication.

24 of 181

style paradigms

the application developer.

<span id="page-23-0"></span>**7.1.3 Communication paradigms**

ment in the middleware

• It supports filtering of received data

nisms, as methods, events and fields

• It supports callback mechanisms on data reception

Application 2 Service requester

Service Registry

<span id="page-24-3"></span>**Figure 7.2: Service-Oriented Communication**

Service Discovery decides whether external and internal service-oriented communication is established. The discovery strategy shall allow either returning a specific service instance or all available instances providing the requested service at the time of the request, no matter if they are available locally or remote. The Communication Management software should provide an optimized implementation for both the Service discovery and the communication connection, depending on the location where

The Communication Management software using Service-Oriented Communication will not achieve hard real time requirements, as the implementation will behave like a virtual ethernet including latencies of communication. This behavior must be respected

The service class is the central element of the Service-Oriented Communication pattern applied in Adaptive AUTOSAR. It represents the service by collecting the methods and events which are provided or requested by the applications implementing the con-

This section specifies the integration of ara::e2e within ara::com for processing

**[SWS\_CM\_90402]** d An e2e-protected event shall have its options configured in [End2EndEventProtectionProps](#page-139-0) and [E2EProfileConfiguration](#page-138-0). c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

find

Application 1 Service provider

the service provider resides.

crete service functionality.

<span id="page-24-1"></span>*[\(RS\\_E2E\\_08540\)](#page-16-0)*

25 of 181

with the design of the overall ECU and SW system.

<span id="page-24-0"></span>**7.2 End-to-end communication protection**

<span id="page-24-2"></span>periodic events, that are polled by the Subscriber.

offer

call

**[SWS\_CM\_90433]** d The E2E functions mentioned in this section - E2EProtect and E2ECheck - shall comply with the E2E protection protocol as defined in as specified in

<span id="page-25-1"></span>**[SWS\_CM\_90401]** d For e2e-protected events, E2E protection shall be performed within the context of Send, by means of Send invoking E2ECheck. c*[\(RS\\_E2E\\_08540\)](#page-16-0)*

Figure [7.3](#page-25-5) shows an overview of the interaction of components involved during the E2E

<span id="page-25-5"></span>**Figure 7.3: E2E Publisher**

<span id="page-25-4"></span>**[SWS\_CM\_90430]** d For e2e-protected events, Send shall serialize the sample according to the agreed serialization protocol, resulting with sample. c*[\(RS\\_E2E\\_08540\)](#page-16-0)*

<span id="page-25-2"></span>**[SWS\_CM\_90403]** d For e2e-protected events, Send shall determine dataID, based on Service ID, Instance ID and Event ID of this Event instance. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[6\]](#page-6-7) and [\[7\]](#page-6-8). c*[\(RS\\_E2E\\_08540,](#page-16-0) [RS\\_CM\\_00223\)](#page-16-1)*

<span id="page-25-0"></span>**7.2.1 Publisher**

<span id="page-25-3"></span>*[\(RS\\_E2E\\_08540\)](#page-16-0)*

26 of 181

protection.

**[SWS\_CM\_90404]** d For e2e-protected events, Send shall provide the serialized-Sample to E2ECheck, where serializedSample is made of (1) the header that is

<span id="page-26-1"></span>**[SWS\_CM\_90405]** d For e2e-protected events, after the e2e protection is done, Send shall add the non-e2e-protected header (if any) and trigger the transmission. c

<span id="page-26-2"></span>**[SWS\_CM\_90406]** d For e2e-protected events, E2E Check shall be performed within

Figure [7.4](#page-27-1) shows an overview of the interaction of components involved during the E2E

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

part of e2e protection and (2) the serialized data. c*[\(RS\\_E2E\\_08540\)](#page-16-0)*

*[\(RS\\_E2E\\_08540\)](#page-16-0)*

check.

27 of 181

<span id="page-26-0"></span>**7.2.2 Subscriber - Update**

the context of Update. c*[\(RS\\_E2E\\_08540\)](#page-16-0)*

<span id="page-27-1"></span>**Figure 7.4: E2E Subscriber**

<span id="page-27-0"></span>**[SWS\_CM\_90407]** d For e2e-protected events, Update shall first get the collection of all SerializedSamples that appeared after the last triggering of this Update func-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion. c*[\(RS\\_E2E\\_08540\)](#page-16-0)*

28 of 181

<span id="page-28-0"></span>**7.2.2.1 Case 1 - there are one or more serialized samples**

<span id="page-28-7"></span>*[\(RS\\_E2E\\_08540\)](#page-16-0)*

*[\(RS\\_E2E\\_08540\)](#page-16-0)*

*[RS\\_E2E\\_08534\)](#page-16-2)*

<span id="page-28-4"></span>*[\(RS\\_E2E\\_08540\)](#page-16-0)*

29 of 181

<span id="page-28-9"></span>c*[\(RS\\_E2E\\_08540,](#page-16-0) [RS\\_E2E\\_08534\)](#page-16-2)*

<span id="page-28-6"></span>then for each SerializedSample, the following steps are to be done:

For e2e-protected events, in case one or more SerializedSamples are received,

**[SWS\_CM\_90408]** d For the given e2e-protected SerializedSample, Update shall process the non-e2e protected header (if any) of the serializedSample. c

**[SWS\_CM\_90409]** d Update shall determine the DataID based on Service ID, Service Instance ID, Event ID of this Event instance. c*[\(RS\\_E2E\\_08540\)](#page-16-0)*

<span id="page-28-8"></span>**[SWS\_CM\_90410]** d For the given e2e-protected SerializedSample, Update shall invoke the E2ECheck, providing to it dataID and serializedSample. c

<span id="page-28-2"></span>**[SWS\_CM\_90411]** d In return, for the given e2e-protected SerializedSample, E2ECheck shall provide E2EResult containing E2EState and E2ECheckStatus.

**[SWS\_CM\_90412]** d For the given e2e-protected SerializedSample, Update shall

<span id="page-28-3"></span>**[SWS\_CM\_90413]** d For the given e2e-protected SerializedSample, Update shall store the pair sample and e2eCheckStatus in the application cache and it shall update/overwrite event.e2eState with e2eResult.e2eState. c*[\(RS\\_E2E\\_08540,](#page-16-0)*

In case no e2e-protected SerializedSamples are received, the steps are simpler

**[SWS\_CM\_90414]** d In case no e2e-protected SerializedSamples are received, Update shall determine the DataID based on Service ID, Service Instance

<span id="page-28-11"></span>**[SWS\_CM\_90415]** d In case no e2e-protected SerializedSamples are received, Update shall invoke the E2ECheck, providing to it dataID and null sample. c

**[SWS\_CM\_90416]** d In case no e2e-protected SerializedSamples are received, in return, E2ECheck shall provide E2EResult containing E2EState and

<span id="page-28-5"></span>**[SWS\_CM\_90417]** d In case no e2e-protected SerializedSamples are received, Update shall store the pair sample and e2eCheckStatus in the application cache and it shall update/overwrite event.e2eState with e2eResult.e2eState. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

deserialize it, resulting with deserialized sample. c*[\(RS\\_E2E\\_08540\)](#page-16-0)*

<span id="page-28-1"></span>**7.2.2.2 Case 2 - there are no serialized samples**

ID, Event ID of this Event instance. c*[\(RS\\_E2E\\_08540\)](#page-16-0)*

E2ECheckStatus. c*[\(RS\\_E2E\\_08540,](#page-16-0) [RS\\_E2E\\_08534\)](#page-16-2)*

<span id="page-28-10"></span>and E2E works as a timeout detection.

*[\(RS\\_E2E\\_08540,](#page-16-0) [RS\\_E2E\\_08534\)](#page-16-2)*

<span id="page-29-0"></span>**7.2.3 Subscriber - GetCachedSamples**

the selected cache policy. c*[\(RS\\_E2E\\_08534\)](#page-16-2)*

<span id="page-29-2"></span>**7.3 Network binding**

<span id="page-29-3"></span>**7.3.1 SOME/IP Network binding**

<span id="page-29-10"></span>*[\(RS\\_CM\\_00204,](#page-12-0) [RS\\_CM\\_00205\)](#page-13-0)*

<span id="page-29-4"></span>**7.3.1.1 Service Discovery**

*[RS\\_SOMEIPSD\\_00024\)](#page-16-3)*

30 of 181

<span id="page-29-1"></span>**7.2.4 Subscriber - Access to E2E information**

during the last Update of the Event. c*[\(RS\\_E2E\\_08534\)](#page-16-2)*

bindings. In the current version, only SOME/IP is supported.

(MostSignificantByteFirst) [RFC 791]. c*[\(RS\\_SOMEIP\\_00026\)](#page-18-0)*

<span id="page-29-7"></span>**[SWS\_CM\_90418]** d GetCachedSamples shall provide a collection of smart pointers to pairs made of (sample and e2eCheckStatus), where the collection contains the samples determined/provided in the most recent invocation of Update according to

<span id="page-29-8"></span>**[SWS\_CM\_90419]** d Each sample shall have a getter function GetE2ECheckStatus

<span id="page-29-9"></span>**[SWS\_CM\_90431]** d Each Event shall have a getter function GetE2EState allowing to access e2eState that was determined by the last run of E2ECheck function invoked

The following chapters describe the requirements according to specific bus protocol

<span id="page-29-6"></span>**[SWS\_CM\_10000]** d The SOME/IP network binding shall implement the SOME/IP Protocol and the SOME/IP Service Discovery Protocol defined in [\[3\]](#page-6-4) and [\[8\]](#page-6-9). c

**[SWS\_CM\_10013]** d All headers shall be encoded in network byte order Big Endian

**[SWS\_CM\_10172]** d The byte order of the parameters inside the payload shall be defined by [byteOrder](#page-125-1) of [ApSomeipTransformationProps](#page-125-2). c*[\(RS\\_SOMEIP\\_00026\)](#page-18-0)*

<span id="page-29-5"></span>**[SWS\_CM\_00201] Start of service discovery protocol on Server side** d The registration of a new offered service which is bound to SOME/IP shall trigger the start of the initial wait phase of the SOME/IP service discovery protocol. c*[\(RS\\_CM\\_00101,](#page-10-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-29-11"></span>This means that Length and Type fields shall be always in network byte order.

allowing to access e2eCheckStatus of each Sample. c*[\(RS\\_E2E\\_08534\)](#page-16-2)*

The different phases of SOME/IP Service Discovery on the Server side are configured in the Manifest in the [ProvidedSomeipServiceInstance](#page-150-0) element. The configura-

<span id="page-30-1"></span>**[SWS\_CM\_00209] Start of service discovery protocol on Client side** d The search for a new service which is bound to SOME/IP shall trigger the start of the initial wait phase of the SOME/IP service discovery protocol. c*[\(RS\\_CM\\_00102,](#page-10-2)*

The different phases of SOME/IP Service Discovery on the Client side are configured in the Manifest in the [RequiredSomeipServiceInstance](#page-152-0) element. The configuration

<span id="page-30-0"></span>**[SWS\_CM\_00202] SOME/IP FindService message** d The entries in the SOME/IP

• The Service ID shall be derived from the Manifest where the [SomeipServi](#page-165-0)[ceInterfaceDeployment](#page-165-0) element defines the [serviceInterfaceId](#page-166-0).

• The Instance ID shall be derived from the Manifest where the [Required-](#page-152-0)[SomeipServiceInstance](#page-152-0) element defines the [requiredServiceInstan](#page-152-1)[ceId](#page-152-1) for the [SomeipServiceInterfaceDeployment](#page-165-0) that is referenced by the [RequiredSomeipServiceInstance](#page-152-0) in the role [serviceInterface](#page-125-3). If the [requiredServiceInstanceId](#page-152-1) is set to "ANY" then 0xFFFF shall be used.

• Major Version of the [RequiredSomeipServiceInstance](#page-152-0) that is searched shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-166-1)[sion](#page-166-1) element that is aggregated by the [RequiredSomeipServiceInstance](#page-152-0) in the role [requiredServiceVersion](#page-152-2) defines the [majorVersion](#page-166-2). If the [ma-](#page-166-2)

• Minor Version of the [RequiredSomeipServiceInstance](#page-152-0) that is searched shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-166-1)[sion](#page-166-1) element that is aggregated by the [RequiredSomeipServiceInstance](#page-152-0) in the role [requiredServiceVersion](#page-152-2) defines the [minorVersion](#page-166-3). If the [mi-](#page-166-3)

• TTL shall be derived from the Manifest where the [SomeipSdClientService-](#page-163-0)[InstanceConfig](#page-163-0) element that is aggregated by the [RequiredSomeipServi-](#page-152-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion is described in more detail in TPS\_ManifestSpecification by

• [TPS\_MANI\_03012] (Initial Wait Phase),

• [TPS\_MANI\_03014] (Main Phase).

*[RS\\_SOMEIPSD\\_00024\)](#page-16-3)*

31 of 181

• [TPS\_MANI\_03013] (Repetition Wait Phase),

is described in more detail in TPS\_ManifestSpecification by

• [TPS\_MANI\_03026] (Initial Wait Phase),

FindService message shall be as follows:

• [TPS\_MANI\_03027] (Repetition Wait Phase).

• The entry type shall be set to FindService (0x00).

[jorVersion](#page-166-2) is set to "ANY" then 0xFF shall be used.

[norVersion](#page-166-3) is set to "ANY" then 0xFFFF FFFF shall be used.

[ceInstance](#page-152-0) in the role [sdClientConfig](#page-152-3) defines the [serviceFindTimeTo-](#page-163-1)

• Configuration Option shall be used in the find message if at least one [capabil](#page-163-2)[ityRecord](#page-163-2) is defined in the [SomeipSdClientServiceInstanceConfig](#page-163-0) element that is aggregated by the [RequiredSomeipServiceInstance](#page-152-0) in the role [sdClientConfig](#page-152-3). The content of the Configuration Option shall be derived

<span id="page-31-0"></span>**[SWS\_CM\_00203] SOME/IP OfferService message** d The entries in the SOME/IP

• The Service ID shall be derived from the Manifest where the [SomeipServi](#page-165-0)[ceInterfaceDeployment](#page-165-0) element defines the [serviceInterfaceId](#page-166-0).

• The Instance ID shall be derived from the Manifest where the [Provided-](#page-150-0)[SomeipServiceInstance](#page-150-0) element defines the [serviceInstanceId](#page-151-0) for the [SomeipServiceInterfaceDeployment](#page-165-0) that is referenced by the [Provid-](#page-150-0)

• Major Version of the [SomeipServiceInterfaceDeployment](#page-165-0) that is offered shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-166-1)[sion](#page-166-1) element that is aggregated by the [SomeipServiceInterfaceDeploy](#page-165-0)[ment](#page-165-0) in the role [serviceInterfaceVersion](#page-166-4) defines the [majorVersion](#page-166-2).

• Minor Version of the [SomeipServiceInterfaceDeployment](#page-165-0) that is offered shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-166-1)[sion](#page-166-1) element that is aggregated by the [SomeipServiceInterfaceDeploy](#page-165-0)[ment](#page-165-0) in the role [serviceInterfaceVersion](#page-166-4) defines the [minorVersion](#page-166-3) .

• TTL shall be derived from the Manifest where the [SomeipSdServerService-](#page-163-3)[InstanceConfig](#page-163-3) element that is aggregated by the [ProvidedSomeipServi](#page-150-0)[ceInstance](#page-150-0) in the role [sdServerConfig](#page-150-1) defines the [serviceOfferTime-](#page-164-0)

• IPv4 Endpoint Option shall be used if the [Machine](#page-148-0) to which the [Provid](#page-150-0)[edSomeipServiceInstance](#page-150-0) is mapped with the [ServiceInstanceToMa](#page-154-0)[chineMapping](#page-154-0) provides an [EthernetCommunicationConnector](#page-141-0) that refers to a [NetworkEndpoint](#page-149-0) in the role [unicastNetworkEndpoint](#page-142-0) where an IPv4

• IPv6 Endpoint Option shall be used if the [Machine](#page-148-0) to which the [Provid](#page-150-0)[edSomeipServiceInstance](#page-150-0) is mapped with the [ServiceInstanceToMa](#page-154-0)[chineMapping](#page-154-0) provides an [EthernetCommunicationConnector](#page-141-0) that refers to a [NetworkEndpoint](#page-149-0) in the role [unicastNetworkEndpoint](#page-142-0) where an IPv6

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Address is configured in the[Ipv4Configuration](#page-146-0) element.

Address is configured in the[Ipv6Configuration](#page-147-0) element.

from the key/value pairs defined in each [capabilityRecord](#page-163-2).

[edSomeipServiceInstance](#page-150-0) in the role [serviceInterface](#page-125-3).

c*[\(RS\\_CM\\_00102,](#page-10-2) [RS\\_SOMEIPSD\\_00006\)](#page-16-4)*

OfferService message shall be as follows:

• The entry type shall be set to OfferService (0x01).

[Live](#page-163-1).

[ToLive](#page-164-0).

32 of 181

• The Transport Layer Protocol used in the IPv4 Endpoint option and/or IPv6 Endpoint option shall be derived from the Manifest where the [SomeipServiceIn](#page-164-1)[stanceToMachineMapping](#page-164-1) element that maps the [ProvidedSomeipServi](#page-150-0)[ceInstance](#page-150-0) to an [EthernetCommunicationConnector](#page-141-0) of a [Machine](#page-148-0) de-

**–** UDP shall be used if [SomeipServiceInstanceToMachineMap-](#page-164-1)

**–** TCP shall be used if [SomeipServiceInstanceToMachineMap-](#page-164-1)

• Configuration Option shall be used in the offer message if at least one [capa](#page-163-4)[bilityRecord](#page-163-4) is defined for the [ProvidedSomeipServiceInstance](#page-150-0) in the aggregated [SomeipSdServerServiceInstanceConfig](#page-163-3). The content of the Configuration Option shall be derived from the key/value pairs defined in each

<span id="page-32-1"></span>**[SWS\_CM\_00204] SOME/IP StopOffer message** d The entries in the SOME/IP

• ServiceId shall be set to the same value as in the OfferService message.

• InstanceId shall be set to the same value as in the OfferService message.

• Major Version shall be set to the same value as in the OfferService message.

• Minor Version shall be set to the same value as in the OfferService message.

• Eventgroup ID shall be set to the same value as in the OfferService message.

• IPv4 Endpoint Option shall be set to the same value as in the OfferService mes-

• IPv6 Endpoint Option shall be set to the same value as in the OfferService mes-

• Configuration Option shall be set to the same value as in the OfferService mes-

<span id="page-32-0"></span>**[SWS\_CM\_00205] SOME/IP SubscribeEventgroup message** d The entries in the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

fines the TP and PortNumber.

[capabilityRecord](#page-163-4).

c*[\(RS\\_CM\\_00101,](#page-10-1) [RS\\_SOMEIPSD\\_00006\)](#page-16-4)*

• TTL shall be set to 0x000000 value.

c*[\(RS\\_CM\\_00105,](#page-10-3) [RS\\_SOMEIPSD\\_00006\)](#page-16-4)*

SOME/IP SubscribeEventgroup message shall be as follows:

• The Service ID shall be taken from the offer message.

• The entry type shall be set to SubscribeEventgroup (0x06).

sage.

sage.

sage.

33 of 181

• The entry type shall be set to StopOfferService (0x01).

StopOffer message shall be as follows:

[ping](#page-164-1).[udpPort](#page-165-1) is configured.

[ping](#page-164-1).[tcpPort](#page-165-2) is configured.

• The Instance ID shall be taken from the offer message.

• Major Version shall be derived from the offer message.

• Minor Version shall be derived from the offer message.

configured in the[Ipv4Configuration](#page-146-0) element.

configured in the[Ipv6Configuration](#page-147-0) element.

[ToMachineMapping](#page-164-1).[udpPort](#page-165-1).

34 of 181

is defined.

• Eventgroup ID shall be derived from Manifest where the [RequiredSomeipSer](#page-152-0)[viceInstance](#page-152-0) element aggregates the [SomeipRequiredEventGroup](#page-162-0) in the role [requiredEventGroup](#page-152-4). The [SomeipRequiredEventGroup](#page-162-0) contains the [eventGroup](#page-162-1) reference to the [SomeipEventGroup](#page-159-0) where the [eventGroupId](#page-159-1)

• TTL shall be derived from Manifest where the [RequiredSomeipServiceIn](#page-152-0)[stance](#page-152-0) element aggregates the [SomeipRequiredEventGroup](#page-162-0) in the role [re](#page-152-4)[quiredEventGroup](#page-152-4). The [SomeipRequiredEventGroup](#page-162-0) aggregates the [s-](#page-162-2)

• IPv4 Endpoint Option shall be sent if the offer message contains an IPv4 Endpoint Option. In this case the IPv4 Address sent in the IPv4 Endpoint Option of the SubscribeEventgroup message is configured in the Manifest where the [Re](#page-152-0)[quiredSomeipServiceInstance](#page-152-0) element is mapped with the [ServiceIn](#page-154-0)[stanceToMachineMapping](#page-154-0) to an [EthernetCommunicationConnector](#page-141-0) of a [Machine](#page-148-0). The [EthernetCommunicationConnector](#page-141-0) refers to a [Network-](#page-149-0)[Endpoint](#page-149-0) in the role [unicastNetworkEndpoint](#page-142-0) where an IPv4 Address is

• IPv6 Endpoint Option shall be sent if the offer message contains an IPv6 Endpoint Option. In this case the IPv6 Address sent in the IPv6 Endpoint Option of the SubscribeEventgroup message is configured in the Manifest where the [Re](#page-152-0)[quiredSomeipServiceInstance](#page-152-0) element is mapped with the [ServiceIn](#page-154-0)[stanceToMachineMapping](#page-154-0) to an [EthernetCommunicationConnector](#page-141-0) of a [Machine](#page-148-0). The [EthernetCommunicationConnector](#page-141-0) refers to a [Network-](#page-149-0)[Endpoint](#page-149-0) in the role [unicastNetworkEndpoint](#page-142-0) where an IPv6 Address is

• The Transport Layer Protocol used in the IPv4 Endpoint option and/or IPv6 Endpoint option shall be derived from the Manifest where the [SomeipEventGroup](#page-159-0) points either to [SomeipEventDeployment](#page-158-0)s where the [transportProtocol](#page-159-2) is set to [udp](#page-174-3) or to [tcp](#page-174-4). The [SomeipServiceInstanceToMachineMapping](#page-164-1) element that maps the [RequiredSomeipServiceInstance](#page-152-0) to an [Ethernet-](#page-141-0)[CommunicationConnector](#page-141-0) of a [Machine](#page-148-0) defines the TP and PortNumber.

**–** UDP shall be used if [SomeipServiceInstanceToMachineMap](#page-164-1)[ping](#page-164-1).[udpPort](#page-165-1) is configured and the [SomeipEventGroup](#page-159-0) contains [SomeipEventDeployment](#page-158-0)s where the [transportProtocol](#page-159-2) is set to [udp](#page-174-3). The UDP Port shall be derived from [SomeipServiceInstance-](#page-164-1)

**–** TCP shall be used if [SomeipServiceInstanceToMachineMap](#page-164-1)[ping](#page-164-1).[tcpPort](#page-165-2) is configured and the [SomeipEventGroup](#page-159-0) contains

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

[dClientEventTimingConfig](#page-162-2) where the [timeToLive](#page-163-5) is defined.

[SomeipEventDeployment](#page-158-0)s where the [transportProtocol](#page-159-2) is set to [tcp](#page-174-4). The TCP Port shall be derived from [SomeipServiceInstance-](#page-164-1)

<span id="page-34-0"></span>**[SWS\_CM\_00206] SOME/IP SubscribeEventgroupAck message** d The entries in

• ServiceId shall be set to the same value as in the SubscribeEventgroup message

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Minor Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

• TTL shall be set to the same value as in the SubscribeEventgroup message that

• IPv4 Multicast Option shall shall be derived from the Manifest if a [multicast-](#page-162-3)[Threshold](#page-162-3) with a value greater 0 is defined for the [SomeipProvidedEvent-](#page-161-0)[Group](#page-161-0) and a [ipv4MulticastIpAddress](#page-164-2) is defined in the [SomeipService-](#page-164-1)[InstanceToMachineMapping](#page-164-1) that maps the [ProvidedSomeipServiceIn](#page-150-0)[stance](#page-150-0) that aggregates the [SomeipProvidedEventGroup](#page-161-0) to an [Ethernet-](#page-141-0)

• IPv6 Multicast Option shall shall be derived from the Manifest if a [multicast-](#page-162-3)[Threshold](#page-162-3) with a value greater 0 is defined for the [SomeipProvidedEvent-](#page-161-0)[Group](#page-161-0) and a [ipv6MulticastIpAddress](#page-164-3) is defined in the [SomeipService-](#page-164-1)[InstanceToMachineMapping](#page-164-1) that maps the [ProvidedSomeipServiceIn](#page-150-0)[stance](#page-150-0) that aggregates the [SomeipProvidedEventGroup](#page-161-0) to an [Ethernet-](#page-141-0)

• The Transport Layer Protocol shall be set to UDP. Only UDP is supported as transport layer protocol in the IPv4 Multicast Option and/or IPv6 Multicast Option.

• The UDP Port shall be derived from the the Manifest where the [Provid](#page-150-0)[edSomeipServiceInstance](#page-150-0) that aggregates the [SomeipProvidedEvent-](#page-161-0)[Group](#page-161-0) is mapped with the [SomeipServiceInstanceToMachineMapping](#page-164-1) to an [EthernetCommunicationConnector](#page-141-0) of a [Machine](#page-148-0). The [SomeipServi](#page-164-1)[ceInstanceToMachineMapping](#page-164-1) defines the [eventMulticastUdpPort](#page-164-4).

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the SOME/IP SubscribeEventgroupAck message shall be as follows:

• The entry type shall be set to SubscribeEventgroupAck (0x07).

that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

is answered by this SubscribeEventgroupAck message.

[CommunicationConnector](#page-141-0) of a [Machine](#page-148-0).

[CommunicationConnector](#page-141-0) of a [Machine](#page-148-0).

35 of 181

message that is answered by this SubscribeEventgroupAck message.

[ToMachineMapping](#page-164-1).[tcpPort](#page-165-2).

c*[\(RS\\_CM\\_00103,](#page-10-4) [RS\\_SOMEIPSD\\_00006\)](#page-16-4)*

c*[\(RS\\_SOMEIPSD\\_00015,](#page-16-5) [RS\\_SOMEIPSD\\_00006\)](#page-16-4)*

• TTL shall be set to the 0x000000 value.

• TTL shall be set to the 0x000000 value.

c*[\(RS\\_CM\\_00104,](#page-10-5) [RS\\_SOMEIPSD\\_00006\)](#page-16-4)*

sage.

sage.

sage.

36 of 181

message.

group message.

group message.

c*[\(RS\\_SOMEIPSD\\_00016,](#page-16-6) [RS\\_SOMEIPSD\\_00006\)](#page-16-4)*

<span id="page-35-1"></span>**[SWS\_CM\_00208] SOME/IP SubscribeEventgroupNack message** d The entries in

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

the SOME/IP StopSubscribeEventgroup message shall be as follows:

• The entry type shall be set to StopSubscribeEventgroup (0x06).

message that is answered by this SubscribeEventgroupNack message.

<span id="page-35-0"></span>**[SWS\_CM\_00207] SOME/IP StopSubscribeEventgroup message** d The entries in

• ServiceId shall be set to the same value as in the SubscribeEventgroup message.

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Minor Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

• IPv4 Endpoint Option shall be set to the same value as in the SubscribeEvent-

• IPv6 Endpoint Option shall be set to the same value as in the SubscribeEvent-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-36-1"></span>**[SWS\_CM\_10287] Conditions for sending of a SOME/IP event message** d The sending of a SOME/IP event message shall be initiated by invoking the Send method of the respective Event class (see [\[SWS\\_CM\\_00161\]](#page-113-3)) if there is at least one active subscriber and the offer of the service containing the event has not been stopped (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-31-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-112-4)) of the ServiceSkeleton class has been called). An active subscriber is an adaptive application that has invoked the Subscribe method of the respective Event class (see [\[SWS\\_CM\\_00141\]](#page-119-2)) and has not cancelled the subscripton by invoking the Unsubscribe method of the respective Event class (see [\[SWS\\_CM\\_00151\]](#page-119-3)) and where the subscription has not yet expired since the TTL contained in the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-32-0)) has been exceeded. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00005,](#page-17-1)*

**[SWS\_CM\_10288] Transport protocol for sending of a SOME/IP event message** d The SOME/IP event message shall be transmitted using UDP if the threshold defined by the [multicastThreshold](#page-162-3) attribute of the [SomeipProvidedEvent-](#page-161-0)[Group](#page-161-0) that is aggregated by the [ProvidedSomeipServiceInstance](#page-150-0) in the role [eventGroup](#page-161-1) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-165-0).[eventDe](#page-156-0)[ployment](#page-156-0).[transportProtocol](#page-159-2) in the Manifest if this threshold has not been reached (see [PRS\_SOMEIPSD\_00802]). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0)*

**[SWS\_CM\_10289] Source of a SOME/IP event message** d The SOME/IP event message shall use the unicast IP address and port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP OfferService message ([\[SWS\\_CM\\_00203\]](#page-31-0)) as source address and source port for the transmission. c

**[SWS\_CM\_10290] Destination of a SOME/IP event message** d The SOME/IP event message shall use the multicast IP address and the port taken from the IPv4/v6 Multicast Option (see [PRS\_SOMEIPSD\_00322]) of the SOME/IP SubscribeEventgroupAck message (see [\[SWS\\_CM\\_00206\]](#page-34-0)) as destination address and destination port for the transmission if the threshold defined by the [multicastThresh](#page-162-3)[old](#page-162-3) attribute of the [SomeipProvidedEventGroup](#page-161-0) that is aggregated by the [Pro](#page-150-0)[videdSomeipServiceInstance](#page-150-0) in the role [eventGroup](#page-161-1) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall use the unicast IP address and the port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP SubscribeEventgroup message ([\[SWS\\_CM\\_00205\]](#page-32-0)) as destination address and destination port for the transmission if this threshold has not been reached (see [PRS\_SOMEIPSD\_00134]). In case multiple Endpoint Options have been contained in the SOME/IP SubscribeEventgroup mes-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-36-4"></span>*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00042\)](#page-19-0)*

<span id="page-36-0"></span>**7.3.1.2 Handling Events**

<span id="page-36-2"></span>*[RS\\_SOMEIP\\_00017\)](#page-18-1)*

<span id="page-36-3"></span>*[RS\\_SOMEIP\\_00010\)](#page-18-2)*

37 of 181

sage, the one matching the selected transport protocol (see [\[SWS\\_CM\\_10289\]](#page-36-3)) shall

<span id="page-37-0"></span>**[SWS\_CM\_10291] Content of the SOME/IP event message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the [ser-](#page-166-0)

• The Event ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.5\)](#page-53-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) is unused for event messages (ac-

• In case of inactive Session Handling the Session ID (see [PRS\_SOMEIP\_00703]) is unused for event messages and thus shall be set to 0x000 (see [PRS\_SOMEIP\_00932]) and [PRS\_SOMEIP\_00925]). In case of active Session Handling the Session ID is used for event messages and thus shall shall be incremented (with proper wrap around) upon every transmission of an event message (see [PRS\_SOMEIP\_00933], [PRS\_SOMEIP\_00934], [PRS\_SOMEIP\_00521],

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to NOTIFICATION

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for event messages and thus (according to [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the serialized [Variable-](#page-174-5)[DataPrototype](#page-174-5) composed by the [ServiceInterface](#page-155-0) in role [event](#page-155-1)) accord-

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00041,](#page-19-1) [RS\\_SOMEIP\\_00022,](#page-18-3) [RS\\_SOMEIP\\_00003,](#page-17-2)*

**[SWS\_CM\_10292] Checks for a received SOME/IP event message** d Upon recep-

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion of a SOME/IP event message the following checks shall be conducted:

cording to [PRS\_SOMEIP\_00702]) and thus shall be set to 0x0000.

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

be used. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00042\)](#page-19-0)*

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-166-4).[majorVersion](#page-166-2).

SOME/IP event message shall be as follows:

[eventDeployment](#page-156-0).[eventId](#page-159-3).

and [PRS\_SOMEIP\_00925]).

(0x02).

<span id="page-37-1"></span>*[RS\\_SOMEIP\\_00004\)](#page-17-0)*

38 of 181

ing to section [7.3.1.5.](#page-53-0)

[viceInterfaceId](#page-166-0).

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

the Manifest to determine the right [ServiceInterface](#page-155-0).

<span id="page-38-0"></span>*[RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00008,](#page-17-3) [RS\\_SOMEIP\\_00014\)](#page-18-5)*

identified. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00022\)](#page-18-3)*

SOME/IP event messages.

[terfaceDeployment](#page-165-0).

<span id="page-38-2"></span>*[RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00028\)](#page-18-6)*

<span id="page-38-3"></span>*[RS\\_SOMEIP\\_00004\)](#page-17-0)*

39 of 181

[jorVersion](#page-166-2).

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to NOTIFI-CATION (0x02) to determine that the received SOME/IP message is actually a

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-166-0)[faceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element in

• Verify that the Event ID (see [PRS\_SOMEIP\_00040]) matches the [eventId](#page-159-3) attribute of one of the [SomeipEventDeployment](#page-158-0)s of the [SomeipServiceIn-](#page-165-0)

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-165-0).[serviceInterfaceVersion](#page-166-4).[ma-](#page-166-2)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP event message shall be discarded and an [Unchecked Exception](#page-107-4) shall be raised. c *[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00019,](#page-18-4) [RS\\_SOMEIP\\_00022,](#page-18-3) [RS\\_SOMEIP\\_00003,](#page-17-2)*

**[SWS\_CM\_10293] Identifying the right event** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element as well as the Event ID (see [PRS\_SOMEIP\_00040]) and the [eventId](#page-159-3) attribute of the [SomeipEventDeploy](#page-158-0)[ment](#page-158-0)s of the [SomeipServiceInterfaceDeployment](#page-165-0), the right event shall be

<span id="page-38-1"></span>**[SWS\_CM\_10294] Deserializing the payload** d Based on the event determined according to [\[SWS\\_CM\\_10293\]](#page-38-0) the Payload of the SOME/IP event message (i.e., the serialized [VariableDataPrototype](#page-174-5) composed by the [ServiceInterface](#page-155-0) in role [event](#page-155-1)) shall be deserialized according to section [7.3.1.5.](#page-53-0) c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_10295] Store the received event data** d The deserialized payload containing the event data shall be stored for rertrieval via the Update, GetCached-Samples, and Cleanup methods (see [\[SWS\\_CM\\_00171\]](#page-119-4)) of the respective Event class for the event determined according to [\[SWS\\_CM\\_10293\]](#page-38-0). c*[\(RS\\_CM\\_00202,](#page-12-1)*

**[SWS\_CM\_10296] Invoke receive handler** d In case a receive handler was registered using the SetReceiveHandler method (see [\[SWS\\_CM\\_00181\]](#page-120-2)) of the respective Event class for the event determined according to [\[SWS\\_CM\\_10293\]](#page-38-0) this registered

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

receive handler shall be invoked. c*[\(RS\\_CM\\_00203,](#page-12-2) [RS\\_SOMEIP\\_00004\)](#page-17-0)*

• Verify that the Client ID (see [PRS\_SOMEIP\_00702]) is set to 0x0000.

<span id="page-39-1"></span>**[SWS\_CM\_10297] Conditions for sending of a SOME/IP request message** d The sending of a SOME/IP request message shall be initiated by invoking the function call operator (operator()) of the respective Method class (see [\[SWS\\_CM\\_00196\]](#page-121-2)) if the providing service instance has not stopped offering the service (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-31-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-112-4)) of the ServiceSkeleton class has been called). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10298] Transport protocol for sending of a SOME/IP request message** d The SOME/IP request message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-165-0).[methodDe](#page-156-1)[ployment](#page-156-1).[transportProtocol](#page-161-2) in the Manifest. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10299] Source of a SOME/IP request message** d The SOME/IP request message shall use the unicast IP address defined in the Manifest by the [Ipv4Configuration](#page-146-0)/[Ipv6Configuration](#page-147-0) attribute of the [NetworkEndpoint](#page-149-0) that is referenced (in role [unicastNetworkEndpoint](#page-142-0)) by the [EthernetCom](#page-141-0)[municationConnector](#page-141-0) of a [Machine](#page-148-0) which in turn is mapped to the [Re](#page-152-0)[quiredSomeipServiceInstance](#page-152-0) by means of a [SomeipServiceInstance-](#page-164-1)[ToMachineMapping](#page-164-1) as source address for the transmission. The [udpPort](#page-165-1) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-39-2)) is UDP. The [tcpPort](#page-165-2) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-39-2)) is TCP. c

**[SWS\_CM\_10300] Destination of a SOME/IP request message** d The SOME/IP request message shall use the unicast IP address and port taken from the IPv4/v6 Endpoint Option (see [PRS\_SOMEIPSD\_00304]) of the SOME/IP OfferService message ([\[SWS\\_CM\\_00203\]](#page-31-0)) as destination address and destination port for the transmission. In case multiple Endpoint Options have been contained in the SOME/IP OfferService message, the one matching the selected transport protocol (see [\[SWS\\_CM\\_10298\]](#page-39-2)) shall be used. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10301] Content of the SOME/IP request message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the [ser-](#page-166-0)

• The Method ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-39-3"></span>*[RS\\_SOMEIP\\_00006,](#page-17-4) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

<span id="page-39-4"></span>*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

<span id="page-39-5"></span>*[RS\\_SOMEIP\\_00006,](#page-17-4) [RS\\_SOMEIP\\_00007\)](#page-17-5)*

[viceInterfaceId](#page-166-0).

40 of 181

SOME/IP request message shall be as follows:

[methodDeployment](#page-156-1).[methodId](#page-161-3).

<span id="page-39-0"></span>**7.3.1.3 Handling Method Calls**

<span id="page-39-2"></span>*[RS\\_SOMEIP\\_00006,](#page-17-4) [RS\\_SOMEIP\\_00007\)](#page-17-5)*

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.5\)](#page-53-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be set to a value that uniquely identifies the client within a [Machine](#page-148-0). - This may be achived by dynamically

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be set to 0x0001 for the first call of a particular method by a given client and shall be incremented by 1 after each call performed by this client for the respective method (see [PRS\_SOMEIP\_00533]). Once the Session ID reaches 0xFFFF, it shall wrap

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to RE-QUEST\_NO\_RETURN (0x01) in case the [ClientServerOperation](#page-133-0) referenced by [methodDeployment](#page-156-1).[method](#page-157-0) contains a [fireAndForget](#page-134-0) attribute which is

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for request messages and thus (according to [PRS\_SOMEIP\_00920]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the [ArgumentDataPro](#page-129-0)[totype](#page-129-0)s of the [ClientServerOperation](#page-133-0) which are not referenced by any of the [ClientServerOperation](#page-133-0)'s possible [ApplicationError](#page-128-0)s in role [er](#page-128-1)[rorContext](#page-128-1) with [direction](#page-129-1) set to [in](#page-130-0) and [inout](#page-130-1) serialized according to their

c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00006,](#page-17-4) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00003,](#page-17-2) [RS\\_SOMEIP\\_00012,](#page-18-7) [RS\\_SOMEIP\\_00021,](#page-18-8)*

<span id="page-40-0"></span>**[SWS\_CM\_10302] Checks for a received SOME/IP request message** d Upon recep-

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to either RE-QUEST\_NO\_RETURN (0x01) or REQUEST (0x00) to determine that the received

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-166-0)[faceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element in

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion of a SOME/IP request message the following checks shall be conducted:

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

SOME/IP message is actually a SOME/IP request message.

the Manifest to determine the right [ServiceInterface](#page-155-0).

set to true. The Message Type shall be set to REQUEST (0x00) otherwise.

generating unique client IDs upon construction of the ServiceProxy.

around and start with 0x0001 again (see [PRS\_SOMEIP\_00521]).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-166-4).[majorVersion](#page-166-2).

order) according to section [7.3.1.5.](#page-53-0)

*[RS\\_SOMEIP\\_00025,](#page-18-9) [RS\\_SOMEIP\\_00041\)](#page-19-1)*

41 of 181

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [method-](#page-161-3)[Id](#page-161-3) attribute of one of the [SomeipMethodDeployment](#page-160-0)s of the [SomeipServi-](#page-165-0)

• Verify that the Message Type (see [PRS\_SOMEIP\_00055]) is set to RE-QUEST\_NO\_RETURN (0x01) in case the the [ClientServerOperation](#page-133-0) referenced by [methodDeployment](#page-156-1).[method](#page-157-0) of the [SomeipMethodDeployment](#page-160-0) with matching [methodId](#page-161-3) attribute contains a [fireAndForget](#page-134-0) attribute which is set to true. Verify that the Message Type is set to REQUEST (0x00) otherwise.

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-165-0).[serviceInterfaceVersion](#page-166-4).[ma-](#page-166-2)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP request message shall be discarded and an [Unchecked Exception](#page-107-4) shall be raised. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00006,](#page-17-4) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00003,](#page-17-2) [RS\\_SOMEIP\\_00019,](#page-18-4) [RS\\_SOMEIP\\_00021,](#page-18-8) [RS\\_SOMEIP\\_00008,](#page-17-3)*

**[SWS\_CM\_10303] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-161-3) attribute of the [SomeipMethodDe](#page-160-0)[ployment](#page-160-0)s of the [SomeipServiceInterfaceDeployment](#page-165-0), the right method shall be identified. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00006,](#page-17-4)*

**[SWS\_CM\_10304] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10303\]](#page-41-0) the Payload of the SOME/IP request message shall be deserialized according to section [7.3.1.5.](#page-53-0) c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10305] Store the received method data** d In case a MethodCall-ProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-113-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be stored for later processing (see [\[SWS\\_CM\\_10307\]](#page-41-4)). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00006,](#page-17-4)*

**[SWS\_CM\_10306] Invoke the method - event driven** d In case a MethodCall-ProcessingMode of either kEvent or kEventSingleThread has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-113-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke the service method (see [\[SWS\\_CM\\_00191\]](#page-114-1)) identified according to [\[SWS\\_CM\\_10303\]](#page-41-0) of the ServiceSkeleton class as a consequence to the reception of the SOME/IP request message. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-41-2"></span>*[RS\\_SOMEIP\\_00006,](#page-17-4) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00028\)](#page-18-6)*

[ceInterfaceDeployment](#page-165-0).

<span id="page-41-1"></span>*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00021\)](#page-18-8)*

<span id="page-41-4"></span>*[RS\\_SOMEIP\\_00006,](#page-17-4) [RS\\_SOMEIP\\_00007\)](#page-17-5)*

[jorVersion](#page-166-2).

<span id="page-41-0"></span>*[RS\\_SOMEIP\\_00014\)](#page-18-5)*

<span id="page-41-3"></span>*[RS\\_SOMEIP\\_00007\)](#page-17-5)*

42 of 181

**[SWS\_CM\_10307] Invoke the method - polling** d In case a MethodCall-ProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-113-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke the service method (see [\[SWS\\_CM\\_00191\]](#page-114-1)) identified according to [\[SWS\\_CM\\_10303\]](#page-41-0) of the ServiceSkeleton class upon a call to the ProcessNextMethodCall method (see [\[SWS\\_CM\\_00199\]](#page-115-2)) of the ServiceSkeleton class. c*[\(RS\\_CM\\_00212,](#page-14-0)*

**[SWS\_CM\_10308] Conditions for sending of a SOME/IP response message** d The sending of a SOME/IP response message shall be initiated upon the return (either via a normal return from the method or via the throwing one of the possible [Application-](#page-128-0)[Error](#page-128-0)s referenced by the [ClientServerOperation](#page-133-0) in the role [possibleError](#page-134-1)) of the service method (see [\[SWS\\_CM\\_10306\]](#page-41-3) and [\[SWS\\_CM\\_10307\]](#page-41-4)) in case the Message Type of the corresponding SOME/IP request message was set to REQUEST

<span id="page-42-1"></span>**[SWS\_CM\_10309] Transport protocol for sending of a SOME/IP response message** d The SOME/IP response message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-165-0).[methodDe](#page-156-1)[ployment](#page-156-1).[transportProtocol](#page-161-2) in the Manifest. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10310] Source of a SOME/IP response message** d The SOME/IP response message shall use the unicast IP address defined in the Manifest by the [Ipv4Configuration](#page-146-0)/[Ipv6Configuration](#page-147-0) attribute of the [NetworkEndpoint](#page-149-0) that is referenced (in role [unicastNetworkEndpoint](#page-142-0)) by the [EthernetCommu](#page-141-0)[nicationConnector](#page-141-0) of a [Machine](#page-148-0) which in turn is mapped to the [Provid](#page-150-0)[edSomeipServiceInstance](#page-150-0) by means of a [SomeipServiceInstanceToMa](#page-164-1)[chineMapping](#page-164-1) as source address for the transmission. The [udpPort](#page-165-1) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10309\]](#page-42-1)) is UDP. The [tcpPort](#page-165-2) shall be used as source port for the transmission in case the selected transport protocol (see [\[SWS\\_CM\\_10309\]](#page-42-1)) is TCP. c

*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

<span id="page-42-3"></span>**[SWS\_CM\_10311] Destination of a SOME/IP response message** d The SOME/IP response message shall use the unicast source IP address and the source port of the corresponding received SOME/IP request message (see [\[SWS\\_CM\\_10299\]](#page-39-3)) as destination address and destination port for the transmission. c*[\(RS\\_CM\\_00212,](#page-14-0)*

**[SWS\_CM\_10312] Content of the SOME/IP response message** d The entries in the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the [ser-](#page-166-0)

<span id="page-42-0"></span>*[RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00006,](#page-17-4) [RS\\_SOMEIP\\_00007\)](#page-17-5)*

(0x00). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007\)](#page-17-5)*

<span id="page-42-2"></span>*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

<span id="page-42-4"></span>*[RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007\)](#page-17-5)*

[viceInterfaceId](#page-166-0).

43 of 181

SOME/IP response message shall be as follows:

• The Method ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.5\)](#page-53-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be copied from the correspond-

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be copied from the corre-

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to ERROR (0x81) in case the [ClientServerOperation](#page-133-0) raised one of the possible [Application-](#page-128-0)[Error](#page-128-0)s referenced by the [ClientServerOperation](#page-133-0) in role [possibleEr-](#page-134-1)

• The Return Code (see [PRS\_SOMEIP\_00040]) shall be filled with the value of [ApplicationError](#page-128-0).[errorCode](#page-128-2) increased by 0x1F (see [PRS\_SOMEIP\_00191]) in case the [ClientServerOperation](#page-133-0) raised one of the possible [ApplicationError](#page-128-0)s referenced by the [ClientServerOpera](#page-133-0)[tion](#page-133-0) in role [possibleError](#page-134-1). The Return Code shall be set to E\_OK (0x00)

• The Payload shall contain the serialized payload according to section [7.3.1.5.](#page-53-0) – In case of a raised [ApplicationError](#page-128-0), the [ArgumentDataProto](#page-129-0)[type](#page-129-0)s referenced by this [ApplicationError](#page-128-0) in role [errorContext](#page-128-1) shal-

of the [ClientServerOperation](#page-133-0) which are not referenced by any of the [ClientServerOperation](#page-133-0)'s possible [ApplicationError](#page-128-0)s in role [error-](#page-128-1)[Context](#page-128-1) with [direction](#page-129-1) set to [inout](#page-130-1) and [out](#page-130-2) shall be serialized according

<span id="page-43-0"></span><sup>1</sup>Note that this is in fact an incompatibility with the AUTOSAR classic platform (i.e., in cases where an AUTOSAR adaptive platform server operates with an AUTOSAR classic platform client) which defines that a Message Type of RESPONSE (0x80) shall be used in case an [ApplicationError](#page-128-0)s is raised. – Please consult the release notes of the AUTOSAR classic platform regarding details about this incom-

<span id="page-43-1"></span><sup>2</sup>Note that this is in fact an incompatibility with the AUTOSAR classic platform (i.e., in cases where an AUTOSAR adaptive platform server operates with an AUTOSAR classic platform client) which defines that all [ArgumentDataPrototype](#page-129-0)s of the [ClientServerOperation](#page-133-0) with [direction](#page-129-1) set to [inout](#page-130-1) and [out](#page-130-2) shall be serialized according to their order in that case. – Please consult the release notes of the AUTOSAR classic platform regarding details about this incompatibility issue and how to create a

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

. The Message Type shall be set to RESPONSE (0x80) otherwise.

[methodDeployment](#page-156-1).[methodId](#page-161-3).

[ror](#page-134-1)[1](#page-43-0)

otherwise.

to their order otherwise.

project specific work-around.

44 of 181

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-166-4).[majorVersion](#page-166-2).

l be serialized according to their order[2](#page-43-1)

patibility issue and how to create a project specific work-around.

ing SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-39-5)).

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-39-5)).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

AUTOSAR AP Release 17-10

. The [ArgumentDataPrototype](#page-129-0)s

c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00003,](#page-17-2) [RS\\_SOMEIP\\_00012,](#page-18-7) [RS\\_SOMEIP\\_00021,](#page-18-8) [RS\\_SOMEIP\\_00025,](#page-18-9)*

**[SWS\_CM\_10313] Checks for a received SOME/IP response message** d Upon reception of a SOME/IP response message the following checks shall be conducted:

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to either RE-SPONSE (0x80) or ERROR (0x81) to determine that the received SOME/IP message is actually a SOME/IP response message or error response message.

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-166-0)[faceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element in

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [method-](#page-161-3)[Id](#page-161-3) attribute of one of the [SomeipMethodDeployment](#page-160-0)s of the [SomeipServi-](#page-165-0)

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-165-0).[serviceInterfaceVersion](#page-166-4).[ma-](#page-166-2)

• Verify that the Client ID (see [PRS\_SOMEIP\_00702]) matches the client from the

• The Session ID (see [PRS\_SOMEIP\_00703]) matches the client from the corre-

If any of the above checks fails the received SOME/IP response message shall be discarded and an [Unchecked Exception](#page-107-4) shall be raised. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00003,](#page-17-2) [RS\\_SOMEIP\\_00012,](#page-18-7) [RS\\_SOMEIP\\_00019,](#page-18-4) [RS\\_SOMEIP\\_00021,](#page-18-8) [RS\\_SOMEIP\\_00025,](#page-18-9)*

**[SWS\_CM\_10314] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-161-3) attribute of the [SomeipMethodDe](#page-160-0)[ployment](#page-160-0)s of the [SomeipServiceInterfaceDeployment](#page-165-0), the right method shall be identified. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00006,](#page-17-4)*

**[SWS\_CM\_10315] Discarding orphaned responses** d In case the method call has been cancelled according to [\[SWS\\_CM\\_00194\]](#page-122-2) in the mean time, the received SOME/IP response message shall be silently discarded and any further processing

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

corresponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-39-5)).

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-39-5)).

<span id="page-44-1"></span>*[RS\\_SOMEIP\\_00041,](#page-19-1) [RS\\_SOMEIP\\_00008,](#page-17-3) [RS\\_SOMEIP\\_00014\)](#page-18-5)*

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

the Manifest to determine the right [ServiceInterface](#page-155-0).

<span id="page-44-0"></span>*[RS\\_SOMEIP\\_00041,](#page-19-1) [RS\\_SOMEIP\\_00008\)](#page-17-3)*

[ceInterfaceDeployment](#page-165-0).

<span id="page-44-2"></span>*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00021\)](#page-18-8)*

45 of 181

<span id="page-44-3"></span>shall be omitted. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213\)](#page-14-1)*

[jorVersion](#page-166-2).

**[SWS\_CM\_10357] Distinguishing errors from normal responses** d The Message Type (see [PRS\_SOMEIP\_00055]) and the Return Code (see [PRS\_SOMEIP\_00040]) of the SOME/IP message shall be used to determine whether the received SOME/IP message is a normal response (Message Type set to RESPONSE (0x80) **and** Return Code set to 0x0) or an error response (Message Type set to ERROR (0x81) **or** Return Code set to a value different from 0x0)[3](#page-45-4) w.r.t. the further processing according to [\[SWS\\_CM\\_10316\]](#page-45-0), [\[SWS\\_CM\\_10359\]](#page-45-2), and [\[SWS\\_CM\\_10317\]](#page-45-1). c

**[SWS\_CM\_10316] Deserializing the payload - response mesages** d Based on the method determined according to [\[SWS\\_CM\\_10314\]](#page-44-1) the Payload of the response message shall be deserialized according to section [7.3.1.5.](#page-53-0) – Therefore the [Argu](#page-129-0)[mentDataPrototype](#page-129-0)s which are not referenced by any of the method's possible [ApplicationError](#page-128-0)s in role [errorContext](#page-128-1) with [direction](#page-129-1) set to [inout](#page-130-1) and [out](#page-130-2) shall be deserialized according to their order. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

<span id="page-45-3"></span>**[SWS\_CM\_10358] Identifying the right application error** d If the Return Code see [PRS\_SOMEIP\_00040]) contains a value larger than 0x1F the corresponding value of the [ApplicationError](#page-128-0).[errorCode](#page-128-2) attribute shall be determined by subtracting 0x1F from the Return Code value. Using this computed [ApplicationError](#page-128-0).[error-](#page-128-2)[Code](#page-128-2) attribute value and the [ApplicationError](#page-128-0).[errorCode](#page-128-2) attribute of all [Appli](#page-128-0)[cationError](#page-128-0)s referenced in role [possibleError](#page-134-1) by the [ClientServerOpera](#page-133-0)[tion](#page-133-0) corresponding to the method determined according to [\[SWS\\_CM\\_10314\]](#page-44-1), the

If this computed [ApplicationError](#page-128-0).[errorCode](#page-128-2) attribute value does not match any of the [ApplicationError](#page-128-0).[errorCode](#page-128-2) attributes of all [ApplicationError](#page-128-0)s referenced in role [possibleError](#page-134-1) by the [ClientServerOperation](#page-133-0), an [Unchecked](#page-107-4)

<span id="page-45-2"></span>**[SWS\_CM\_10359] Deserializing the payload - error response mesages** d Based on the method determined according to [\[SWS\\_CM\\_10314\]](#page-44-1) and the application error determined according to [\[SWS\\_CM\\_10358\]](#page-45-3) the Payload of an error response message shall be deserialized according to section [7.3.1.5.](#page-53-0) – Therefore the [Argument-](#page-129-0)[DataPrototype](#page-129-0)s referenced by this [ApplicationError](#page-128-0) in role [errorContex](#page-128-1)[t](#page-128-1) shall be deserialized according to their order. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10317] Making the Future ready** d In order to make the Future returned by the function call operator (operator()) of the respective Method class (see [\[SWS\\_CM\\_00196\]](#page-121-2)) ready, depending on the type or received message (see [\[SWS\\_CM\\_10357\]](#page-44-3)) either the set\_value operation (see [\[SWS\\_CM\\_00345\]](#page-91-4) and [\[SWS\\_CM\\_00346\]](#page-92-1)) or the set\_exception (see [\[SWS\\_CM\\_00347\]](#page-92-2)) operation of

<span id="page-45-4"></span><sup>3</sup>The additional case of SOME/IP response messages with a Return Code (see [PRS\_SOMEIP\_00040]) set to a value different from 0x0 is in place for the sake of compatibility with the AUTOSAR classic platform (i.e., AUTOSAR adaptive platform client and AUTOSAR classic platform server) which defines that a Message Type of RESPONSE (0x80) shall be used even in case

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-45-0"></span>*[\(RS\\_SOMEIP\\_00008\)](#page-17-3)*

*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00028\)](#page-18-6)*

right application error shall be identified.

[Exception](#page-107-4) shall be raised. c*[\(RS\\_SOMEIP\\_00008\)](#page-17-3)*

[ApplicationError](#page-128-0)s (without [errorContext](#page-128-1)) are raised.

46 of 181

<span id="page-45-1"></span>*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00008,](#page-17-3) [RS\\_SOMEIP\\_00028\)](#page-18-6)*

the Promise corresponding to this Future shall be invoked. This will unblock any blocking get, wait, wait\_for, and wait\_until calls that have been performed on this Future. – The set\_value operation shall be invoked in case of a received normal response message using the deserialized payload according to [\[SWS\\_CM\\_10316\]](#page-45-0) as an argument. The set\_exception operation shall be invoked in case of a received error response message using the deserialized payload according to [\[SWS\\_CM\\_10359\]](#page-45-2) as an argument. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10318] Invoke the notification function** d If a notification function has been registered with the Future's then method (see [\[SWS\\_CM\\_00197\]](#page-122-5)), this notification function shall be invoked. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00215,](#page-15-0)*

<span id="page-46-1"></span>**[SWS\_CM\_10319] Conditions for sending of a SOME/IP event message** d The sending of a SOME/IP event message shall be initiated by invoking the Update method of the respective Field class (see [\[SWS\\_CM\\_00119\]](#page-116-6)) or if the Future returned by the SetHandler registered with RegisterSetHandler (see [\[SWS\\_CM\\_00116\]](#page-116-4)) becomes ready if there is at least one active subscriber and the offer of the service containing the event has not been stopped (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-31-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-112-4)) of the ServiceSkeleton class has been called). An active subscriber is an adaptive application that has invoked the Subscribe method of the respective Field class (see [\[SWS\\_CM\\_00120\]](#page-123-5)) and has not cancelled the subscripton by invoking the Unsubscribe method of the respective Field class (see [\[SWS\\_CM\\_00120\]](#page-123-5)) and where the subscription has not yet expired since the TTL contained in the SOME/IP SubscribeEventgroup message (see [\[SWS\\_CM\\_00205\]](#page-32-0)) has been exceeded. c *[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00005,](#page-17-1)*

**[SWS\_CM\_10320] Transport protocol for sending of a SOME/IP event message** d The SOME/IP event message shall be transmitted using UDP if the threshold defined by the [multicastThreshold](#page-162-3) attribute of the [SomeipProvidedEvent-](#page-161-0)[Group](#page-161-0) that is aggregated by the [ProvidedSomeipServiceInstance](#page-150-0) in the role [eventGroup](#page-161-1) in the Manifest has been reached (see [PRS\_SOMEIPSD\_00134]). The SOME/IP event message shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeployment](#page-165-0).[fieldDeploymen](#page-156-2)[t](#page-156-2).[notifier](#page-160-1).[transportProtocol](#page-159-2) in the Manifest if this threshold has not been reached (see [PRS\_SOMEIPSD\_00802]). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0)*

**[SWS\_CM\_10321] Source of a SOME/IP event message** d The source address and the source port of the SOME/IP event message shall set according to

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-46-4"></span>*[RS\\_CM\\_00215,](#page-15-0) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00008\)](#page-17-3)*

*[RS\\_SOMEIP\\_00007\)](#page-17-5)*

<span id="page-46-0"></span>**7.3.1.4 Handling Fields**

<span id="page-46-2"></span>*[RS\\_SOMEIP\\_00017,](#page-18-1) [RS\\_SOMEIP\\_00018\)](#page-18-11)*

<span id="page-46-3"></span>*[RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

47 of 181

[\[SWS\\_CM\\_10289\]](#page-36-3). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00009,](#page-18-10)*

**[SWS\_CM\_10322] Destination of a SOME/IP event message** d The destination address and the destination port of the SOME/IP event message shall be set according to [\[SWS\\_CM\\_10290\]](#page-36-4). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00009,](#page-18-10)*

<span id="page-47-1"></span>**[SWS\_CM\_10323] Content of the SOME/IP event message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the [ser-](#page-166-0)

• The Event ID (see [PRS\_SOMEIP\_00040]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.5\)](#page-53-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) is unused for event messages (ac-

• In case of inactive Session Handling the Session ID (see [PRS\_SOMEIP\_00703]) is unused for event messages and thus shall be set to 0x000 (see [PRS\_SOMEIP\_00932]) and [PRS\_SOMEIP\_00925]). In case of active Session Handling the Session ID is used for event messages and thus shall shall be incremented (with proper wrap around) upon every transmission of an event message (see [PRS\_SOMEIP\_00933], [PRS\_SOMEIP\_00934], [PRS\_SOMEIP\_00521],

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to NOTIFICATION

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for event messages and thus (according to [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

• The Payload shall contain the serialized payload (i.e., the serialized [Field](#page-142-1) composed by the [ServiceInterface](#page-155-0) in role [field](#page-155-2)) according to section [7.3.1.5.](#page-53-0)

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00041,](#page-19-1) [RS\\_SOMEIP\\_00022,](#page-18-3) [RS\\_SOMEIP\\_00003,](#page-17-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

cording to [PRS\_SOMEIP\_00702]) and thus shall be set to 0x0000.

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

<span id="page-47-0"></span>*[RS\\_SOMEIP\\_00042\)](#page-19-0)*

*[RS\\_SOMEIP\\_00042\)](#page-19-0)*

SOME/IP event message shall be as follows:

[fieldDeployment](#page-156-2).[notifier](#page-160-1).[eventId](#page-159-3).

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-166-4).[majorVersion](#page-166-2).

[viceInterfaceId](#page-166-0).

and [PRS\_SOMEIP\_00925]).

<span id="page-47-2"></span>*[RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

(0x02).

48 of 181

**[SWS\_CM\_10324] Checks for a received SOME/IP event message** d Upon reception of a SOME/IP event message the checks defined in [\[SWS\\_CM\\_10292\]](#page-37-1) shall be conducted. If any of the above checks fails the received SOME/IP event message shall be discarded and an [Unchecked Exception](#page-107-4) shall be raised. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00019,](#page-18-4) [RS\\_SOMEIP\\_00022,](#page-18-3) [RS\\_SOMEIP\\_00003,](#page-17-2)*

<span id="page-48-0"></span>**[SWS\_CM\_10325] Identifying the right event** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element as well as the Event ID (see [PRS\_SOMEIP\_00040]) and the [eventId](#page-159-3) attribute of the [SomeipFieldDeploy](#page-160-2)[ment](#page-160-2).[notifier](#page-160-1)s of the [SomeipServiceInterfaceDeployment](#page-165-0), the right event shall be identified. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00009,](#page-18-10)*

<span id="page-48-1"></span>**[SWS\_CM\_10326] Deserializing the payload** d Based on the event determined according to [\[SWS\\_CM\\_10325\]](#page-48-0) the Payload of the SOME/IP event message (i.e., the serialized [Field](#page-142-1) composed by the [ServiceInterface](#page-155-0) in role [field](#page-155-2)) shall be deserialized according to section [7.3.1.5.](#page-53-0) c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0)*

**[SWS\_CM\_10327] Store the received event data** d The deserialized payload containing the event data shall be stored for retrieval via the Update, GetCached-Samples, and Cleanup methods (see [\[SWS\\_CM\\_00120\]](#page-123-5)) of the respective Field class for the event determined according to [\[SWS\\_CM\\_10325\]](#page-48-0). c*[\(RS\\_CM\\_00202,](#page-12-1)*

**[SWS\_CM\_10328] Invoke receive handler** d In case a ReceiveHandler was registered using the SetReceiveHandler method (see [\[SWS\\_CM\\_00120\]](#page-123-5)) of the respective Field class for the event determined according to [\[SWS\\_CM\\_10325\]](#page-48-0) this registered receive handler shall be invoked. c*[\(RS\\_CM\\_00203,](#page-12-2) [RS\\_SOMEIP\\_00004,](#page-17-0)*

**[SWS\_CM\_10329] Conditions for sending of a SOME/IP request message** d The sending of a SOME/IP request message shall be initiated by invoking the Set or Get method of the respective Field class (see [\[SWS\\_CM\\_00112\]](#page-123-4) and [\[SWS\\_CM\\_00113\]](#page-123-3)) if the providing service instance has not stopped offering the service (either because the TTL contained in the SOME/IP OfferService message (see [\[SWS\\_CM\\_00203\]](#page-31-0)) has expired or because the StopOfferService method (see [\[SWS\\_CM\\_00111\]](#page-112-4)) of the ServiceSkeleton class has been called). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10330] Transport protocol for sending of a SOME/IP request message** d The SOME/IP request message for the Set method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeploymen](#page-165-0)[t](#page-165-0).[fieldDeployment](#page-156-2).[set](#page-160-3).[transportProtocol](#page-161-2) in the Manifest. The SOME/IP request message for the Get method shall be transmitted using the transport protocol [d](#page-156-2)efined by the attribute [SomeipServiceInterfaceDeployment](#page-165-0).[fieldDeploy-](#page-156-2)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-48-5"></span>*[RS\\_CM\\_00217,](#page-15-1) [RS\\_CM\\_00218,](#page-15-2) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

*[RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00014\)](#page-18-5)*

*[RS\\_SOMEIP\\_00022\)](#page-18-3)*

<span id="page-48-4"></span>*[RS\\_SOMEIP\\_00009\)](#page-18-10)*

49 of 181

<span id="page-48-2"></span>*[RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00028\)](#page-18-6)*

<span id="page-48-3"></span>*[RS\\_SOMEIP\\_00004,](#page-17-0) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

[ment](#page-156-2).[get](#page-160-4).[transportProtocol](#page-161-2) respectively. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10331] Source of a SOME/IP request message** d The source address and the source port of the SOME/IP request message shall be set according to [\[SWS\\_CM\\_10299\]](#page-39-3). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5)*

**[SWS\_CM\_10332] Destination of a SOME/IP request message** d The destination address and the destination port of the SOME/IP request message shall be set according to [\[SWS\\_CM\\_10300\]](#page-39-4). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5)*

**[SWS\_CM\_10333] Content of the SOME/IP request message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the [ser-](#page-166-0)

• The Method ID (see [PRS\_SOMEIP\_00038]) for the Set method shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the [fieldDeployment](#page-156-2).[set](#page-160-3).[methodId](#page-161-3). The Method ID for the Get method shall be derived from the Manifest where the [SomeipServiceInter](#page-165-0)[faceDeployment](#page-165-0) element defines the [fieldDeployment](#page-156-2).[get](#page-160-4).[methodId](#page-161-3).

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.5\)](#page-53-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be set to a value that uniquely identifies the client within a [Machine](#page-148-0). – This may be achieved by dynamically

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be set to 0x0001 for the first call of the particular method by a given client and shall be incremented by 1 after each call performed by this client for the respective method (see [PRS\_SOMEIP\_00533]). Once the Session ID reaches 0xFFFF, it shall wrap

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to REQUEST (0x00).

• The Return Code (see [PRS\_SOMEIP\_00040]) is unused for request messages and thus (according to [PRS\_SOMEIP\_00920]) shall be set to E\_OK (0x00).

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

generating unique client IDs upon construction of the ServiceProxy.

around and start with 0x0001 again (see [PRS\_SOMEIP\_00521]).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-166-4).[majorVersion](#page-166-2).

<span id="page-49-0"></span>*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

<span id="page-49-1"></span>*[RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

SOME/IP request message shall be as follows:

<span id="page-49-2"></span>*[RS\\_SOMEIP\\_00009\)](#page-18-10)*

50 of 181

[viceInterfaceId](#page-166-0).

• The Payload for the request message for the Set method shall contain the serialized payload (i.e., the serialized [Field](#page-142-1) composed by the [ServiceInterface](#page-155-0) in role [field](#page-155-2)) according to section [7.3.1.5.](#page-53-0) The Payload for the request message

c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_CM\\_00217,](#page-15-1) [RS\\_CM\\_00218,](#page-15-2) [RS\\_SOMEIP\\_00003,](#page-17-2) [RS\\_SOMEIP\\_00012,](#page-18-7)*

**[SWS\_CM\_10334] Checks for a received SOME/IP request message** d Upon recep-

• Verify that the Protocol Version (see [PRS\_SOMEIP\_00052]) is set to 0x01.

• Use the Message Type (see [PRS\_SOMEIP\_00055]) which is set to REQUEST (0x00) to determine that the received SOME/IP message is actually a SOME/IP

• Use the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInter](#page-166-0)[faceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element in

• Verify that the Method ID (see [PRS\_SOMEIP\_00038]) matches the [method-](#page-161-3)[Id](#page-161-3) attribute of one of the [SomeipMethodDeployment](#page-160-0)s of the [SomeipServi-](#page-165-0)

• Verify that the Message Type (see [PRS\_SOMEIP\_00055]) is set to REQUEST

• Verify that the Interface Version (see [PRS\_SOMEIP\_00053]) matches [SomeipServiceInterfaceDeployment](#page-165-0).[serviceInterfaceVersion](#page-166-4).[ma-](#page-166-2)

• Verify that the Return Code (see [PRS\_SOMEIP\_00040]) is set to E\_OK (0x00).

If any of the above checks fails the received SOME/IP request message shall be discarded and an [Unchecked Exception](#page-107-4) shall be raised. c*[\(S\\_CM\\_00212,](#page-19-2) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00003,](#page-17-2) [RS\\_SOMEIP\\_00019,](#page-18-4) [RS\\_SOMEIP\\_00021,](#page-18-8) [RS\\_SOMEIP\\_00008,](#page-17-3)*

**[SWS\_CM\_10335] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-161-3) attribute of the [SomeipFieldDeploy](#page-160-2)[ment](#page-160-2).[set](#page-160-3)s and [SomeipFieldDeployment](#page-160-2).[get](#page-160-4)s of the [SomeipServiceIn](#page-165-0)[terfaceDeployment](#page-165-0), the right method shall be identified. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00217,](#page-15-1) [RS\\_CM\\_00218,](#page-15-2) [RS\\_SOMEIP\\_00007,](#page-17-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion of a SOME/IP request message the following checks shall be conducted:

• Verify that the Length (see [PRS\_SOMEIP\_00042]) is larger than 7.

the Manifest to determine the right [ServiceInterface](#page-155-0).

<span id="page-50-2"></span>*[RS\\_SOMEIP\\_00021,](#page-18-8) [RS\\_SOMEIP\\_00025,](#page-18-9) [RS\\_SOMEIP\\_00041\)](#page-19-1)*

for the Get method will be empty.

request message.

(0x00).

[jorVersion](#page-166-2).

<span id="page-50-0"></span>*[RS\\_SOMEIP\\_00014\)](#page-18-5)*

51 of 181

[ceInterfaceDeployment](#page-165-0).

<span id="page-50-1"></span>*[RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00021\)](#page-18-8)*

**[SWS\_CM\_10336] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10335\]](#page-50-0) the Payload of the SOME/IP request message shall be deserialized according to section [7.3.1.5.](#page-53-0) c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

<span id="page-51-0"></span>**[SWS\_CM\_10337] Store the received method data** d The received method data shall be stored according to [\[SWS\\_CM\\_10305\]](#page-41-2). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10338] Invoke the registered set/get handlers - event driven** d In case a MethodCallProcessingMode of either kEvent or kEventSingleThread has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-113-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-116-2) and [\[SWS\\_CM\\_00116\]](#page-116-4)) of the Field class as a consequence to the reception of the SOME/IP request message. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

<span id="page-51-2"></span>**[SWS\_CM\_10339] Invoke the registered set/get handlers - polling** d In case a MethodCallProcessingMode of kPoll has been passed to the constructor of the ServiceSkeleton (see [\[SWS\\_CM\\_00130\]](#page-113-2)), the deserialized payload containing the method data (i.e., method ID and input arguments) shall be used to invoke invoke a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-116-2) and [\[SWS\\_CM\\_00116\]](#page-116-4)) of the Field class upon a call to the ProcessNextMethodCall method (see [\[SWS\\_CM\\_00199\]](#page-115-2)) of the ServiceSkeleton class. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00220,](#page-15-3) [RS\\_CM\\_00221,](#page-16-7)*

**[SWS\_CM\_10340] Conditions for sending of a SOME/IP response message** d The sending of a SOME/IP response message shall be initiated upon the return of a registered SetHandler resp. GetHandler (see [\[SWS\\_CM\\_00114\]](#page-116-2) and [\[SWS\\_CM\\_00116\]](#page-116-4)). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00220,](#page-15-3)*

**[SWS\_CM\_10341] Transport protocol for sending of a SOME/IP response message** d The SOME/IP response message for the Set method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInter](#page-165-0)[faceDeployment](#page-165-0).[fieldDeployment](#page-156-2).[set](#page-160-3).[transportProtocol](#page-161-2) in the Manifest. The SOME/IP response message for the Get method shall be transmitted using the transport protocol defined by the attribute [SomeipServiceInterfaceDeploy](#page-165-0)[ment](#page-165-0).[fieldDeployment](#page-156-2).[get](#page-160-4).[transportProtocol](#page-161-2) respetively. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

<span id="page-51-5"></span>**[SWS\_CM\_10342] Source of a SOME/IP response message** d The source address and the source port of the SOME/IP response message shall be set according to [\[SWS\\_CM\\_10310\]](#page-42-2). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[RS\\_CM\\_00220,](#page-15-3) [RS\\_CM\\_00221,](#page-16-7) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00028\)](#page-18-6)*

<span id="page-51-1"></span>*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

<span id="page-51-3"></span>*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

<span id="page-51-6"></span>*[RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00010\)](#page-18-2)*

52 of 181

<span id="page-51-4"></span>*[RS\\_CM\\_00221,](#page-16-7) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

**[SWS\_CM\_10343] Destination of a SOME/IP response message** d The destination address and the destination port of the SOME/IP response message shall be set according to [\[SWS\\_CM\\_10311\]](#page-42-3). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

<span id="page-52-0"></span>**[SWS\_CM\_10344] Content of the SOME/IP response message** d The entries in the

• The Service ID (see [PRS\_SOMEIP\_00038]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the [ser-](#page-166-0)

• The Method ID (see [PRS\_SOMEIP\_00038]) for the Set method shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines the [fieldDeployment](#page-156-2).[set](#page-160-3).[methodId](#page-161-3). The Method ID for the Get method shall be derived from the Manifest where the [SomeipServiceInter](#page-165-0)[faceDeployment](#page-165-0) element defines the [fieldDeployment](#page-156-2).[get](#page-160-4).[methodId](#page-161-3).

• The Length (see [PRS\_SOMEIP\_00042]) shall be set to the length of the serialized payload (see section [7.3.1.5\)](#page-53-0) in units of bytes incremented by 8 (second part

• The Client ID (see [PRS\_SOMEIP\_00702]) shall be copied from the correspond-

• The Session ID (see [PRS\_SOMEIP\_00703]) shall be copied from the corre-

• The Interface Version (see [PRS\_SOMEIP\_00053]) shall be derived from the Manifest where the [SomeipServiceInterfaceDeployment](#page-165-0) element defines

• The Message Type (see [PRS\_SOMEIP\_00055]) shall be set to RESPONSE

• The Payload shall contain the serialized payload (i.e., the serialized [Field](#page-142-1) composed by the [ServiceInterface](#page-155-0) in role [field](#page-155-2)) which has either been provided by the value of the Future returned by the registered SetHandler resp.

• The Return Code (see [PRS\_SOMEIP\_00040]) shall be set to E\_OK (0x00).

c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00217,](#page-15-1) [RS\\_CM\\_00218,](#page-15-2) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00003,](#page-17-2) [RS\\_SOMEIP\\_00012,](#page-18-7) [RS\\_SOMEIP\\_00021,](#page-18-8) [RS\\_SOMEIP\\_00025,](#page-18-9)*

<span id="page-52-1"></span>**[SWS\_CM\_10345] Checks for a received SOME/IP response message** d Upon reception of a SOME/IP response message the checks defined in [\[SWS\\_CM\\_10313\]](#page-44-0) shall be conducted. If any of the above checks fails the received SOME/IP event

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

GetHandler or obtained internally) according to section [7.3.1.5.](#page-53-0)

of the SOME/IP header that is covered by the Length)

the [serviceInterfaceVersion](#page-166-4).[majorVersion](#page-166-2).

*[RS\\_SOMEIP\\_00041,](#page-19-1) [RS\\_SOMEIP\\_00008\)](#page-17-3)*

ing SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-39-5)).

sponding SOME/IP request message (see [\[SWS\\_CM\\_10301\]](#page-39-5)).

• The Protocol Version (see [PRS\_SOMEIP\_00052]) shall be set to 0x01.

*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

[viceInterfaceId](#page-166-0).

(0x80).

53 of 181

SOME/IP response message shall be as follows:

message shall be discarded and an [Unchecked Exception](#page-107-4) shall be raised. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00003,](#page-17-2) [RS\\_SOMEIP\\_00012,](#page-18-7) [RS\\_SOMEIP\\_00019,](#page-18-4) [RS\\_SOMEIP\\_00021,](#page-18-8) [RS\\_SOMEIP\\_00025,](#page-18-9) [RS\\_SOMEIP\\_00041,](#page-19-1)*

**[SWS\_CM\_10346] Identifying the right method** d Using the Service ID (see [PRS\_SOMEIP\_00040]) and the [serviceInterfaceId](#page-166-0) attribute of the [SomeipServiceInterfaceDeployment](#page-165-0) element as well as the Method ID (see [PRS\_SOMEIP\_00038]) and the [methodId](#page-161-3) attribute of the [SomeipFieldDeploy](#page-160-2)[ment](#page-160-2).[set](#page-160-3)s and [SomeipFieldDeployment](#page-160-2).[get](#page-160-4)s of the [SomeipServiceIn](#page-165-0)[terfaceDeployment](#page-165-0), the right method shall be identified. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00217,](#page-15-1) [RS\\_CM\\_00218,](#page-15-2) [RS\\_SOMEIP\\_00007,](#page-17-5)*

<span id="page-53-5"></span>**[SWS\_CM\_10347] Discarding orphaned responses** d Orphaned responses shall be

<span id="page-53-6"></span>**[SWS\_CM\_10348] Deserializing the payload** d Based on the method determined according to [\[SWS\\_CM\\_10346\]](#page-53-4) the Payload of the SOME/IP response message shall be deserialized according to section [7.3.1.5.](#page-53-0) c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1)*

**[SWS\_CM\_10349] Making the Future ready** d In order to make the Future returned by the Set or Get method of the respective Field class (see [\[SWS\\_CM\\_00113\]](#page-123-3) and [\[SWS\\_CM\\_00112\]](#page-123-4)) ready, the set\_value operation (see [\[SWS\\_CM\\_00345\]](#page-91-4) and [\[SWS\\_CM\\_00346\]](#page-92-1)) of the Promise corresponding to this Future shall be invoked using the deserialized payload as an argument. This will unblock any blocking get, wait, wait\_for, and wait\_until calls that have been performed on this Future. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00215,](#page-15-0) [RS\\_SOMEIP\\_00007,](#page-17-5)*

**[SWS\_CM\_10350] Invoke the notification function** d Any registered notification function shall be invoked according to [\[SWS\\_CM\\_10318\]](#page-46-4). c*[\(RS\\_CM\\_00212,](#page-14-0)*

<span id="page-53-1"></span>**[SWS\_CM\_10034]** d The serialization of the payload shall be based on the definition of the [ServiceInterface](#page-155-0) of the data. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_SOMEIP\\_00004,](#page-17-0)*

**[SWS\_CM\_10169]** d To allow migration the deserialization shall ignore parameters at-

This means: Parameters that were not defined in the [ServiceInterface](#page-155-0) used to generate or parameterize the deserialization code but exist at the end of the serialized

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tached to the end of previously known parameter list. c*[\(RS\\_CM\\_00202\)](#page-12-1)*

*[RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00215,](#page-15-0) [RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009\)](#page-18-10)*

discarded according to [\[SWS\\_CM\\_10315\]](#page-44-2). c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213\)](#page-14-1)*

<span id="page-53-7"></span>*[RS\\_SOMEIP\\_00007,](#page-17-5) [RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00028\)](#page-18-6)*

<span id="page-53-4"></span>*[RS\\_SOMEIP\\_00008,](#page-17-3) [RS\\_SOMEIP\\_00014\)](#page-18-5)*

*[RS\\_SOMEIP\\_00009,](#page-18-10) [RS\\_SOMEIP\\_00021\)](#page-18-8)*

<span id="page-53-8"></span>*[RS\\_SOMEIP\\_00009\)](#page-18-10)*

54 of 181

<span id="page-53-0"></span>**7.3.1.5 Serialization of Payload**

<span id="page-53-3"></span>*[RS\\_SOMEIP\\_00005,](#page-17-1) [RS\\_SOMEIP\\_00028\)](#page-18-6)*

<span id="page-53-2"></span>data will be ignored by the deserialization.

**[SWS\_CM\_10259]** d After the serialized data of a variable data length [DataProto](#page-137-0)[type](#page-137-0) a padding for alignment purposes shall be added for the configured alignment (see [\[SWS\\_CM\\_10260\]](#page-54-1)) if the variable data length [DataPrototype](#page-137-0) is not the last element in the serialized data stream. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-54-1"></span>**[SWS\_CM\_10260]** d If [SomeipDataPrototypeTransformationProps](#page-158-1).[someip-](#page-158-2)[TransformationProps](#page-158-2).[alignment](#page-125-4) is set for a variable data length data element, the value of [SomeipDataPrototypeTransformationProps](#page-158-1).[someip-](#page-158-2)[TransformationProps](#page-158-2).[alignment](#page-125-4) shall define the alignment. c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_11262]** d If [SomeipDataPrototypeTransformationProps](#page-158-1).[someip-](#page-158-2)[TransformationProps](#page-158-2).[alignment](#page-125-4) is not set for a variable data length data element, the value of [TransformationPropsToServiceInterfaceElementMap](#page-173-0)[pingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[alignment](#page-125-4) shall define the alignment.

<span id="page-54-6"></span>**[SWS\_CM\_11263]** d If [SomeipDataPrototypeTransformationProps](#page-158-1).[someip-](#page-158-2)[TransformationProps](#page-158-2).[alignment](#page-125-4) and [TransformationPropsToServiceIn](#page-173-0)[terfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[alignment](#page-125-4) are both not set for a variable data length data element, no alignment shall be applied. c

**[SWS\_CM\_10263]** d After serialized fixed data length data elements, the SOME/IP network binding shall never add automatically a padding for alignment. c*[\(RS\\_CM\\_00201,](#page-11-0)*

If the following data element shall be aligned, a padding element of according size

<span id="page-54-0"></span>**[SWS\_CM\_10037]** d Alignment shall always be calculated from start of SOME/IP mes-

This attribute defines the memory alignment. The SOME/IP network binding does not try to automatically align parameters but aligns as specified. The alignment is currently

SOME/IP payload should be placed in memory so that the SOME/IP payload is suitable aligned. For infotainment ECUs an alignment of 8 Bytes (i.e. 64 bits) should be achieved, for all ECU at least an alignment of 4 Bytes should be achieved. An efficient

**[SWS\_CM\_10016]** d If more data than expected shall be deserialized, the unexpected data shall be discarded. The known fraction shall be considered. c*[\(RS\\_CM\\_00202\)](#page-12-1)*

<span id="page-54-4"></span>**[SWS\_CM\_10017]** d If less data than expected shall be deserialized and the data to be deserialized belong to a [Field](#page-142-1), the [initValue](#page-142-2) should be used if it is defined. Otherwise the data shall be discarded and an [Unchecked Exception](#page-107-4) shall be raised. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

needs to be explicitly inserted into the [ImplementationDataType](#page-144-0).

sage. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

constraint to multiple of 1 Byte to simplify code generators.

<span id="page-54-3"></span>alignment is highly hardware dependent.

<span id="page-54-5"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

c*[\(SRS\\_Xfrm\\_00101\)](#page-19-3)*

<span id="page-54-2"></span>*[\(SRS\\_Xfrm\\_00101\)](#page-19-3)*

*[RS\\_CM\\_00211\)](#page-13-1)*

*[\(RS\\_CM\\_00202\)](#page-12-1)*

55 of 181

Note:

In the following the serialization of different parameters is specified.

<span id="page-55-3"></span>**Type Description Size [bit] Remark**

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 uint64 unsigned Integer 64 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32 sint64 signed Integer 64

<span id="page-55-0"></span>**[SWS\_CM\_10036]** d The [SwBaseType](#page-166-5)s defined in [\[9\]](#page-6-10) and according to [TP-S\_STDT\_00067] placed in the package /AUTOSAR\_Platform/BaseTypes (e.g., /AUTOSAR\_Platform/BaseTypes/uint32) which shall be supported for serializa-

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

**Table 7.1: [SwBaseType](#page-166-5)s supported for serialization**

The Byte Order is specified common for all parameters by [byteOrder](#page-125-1) of [ApSomeip-](#page-125-2)

<span id="page-55-2"></span>**[SWS\_CM\_10361]** d Enumeration datatypes shall be serialized according to [\[SWS\\_CM\\_10036\]](#page-55-0) based on their underlying basic datatype (i.e., the [Primitive](#page-96-3) [Implementation Data Type](#page-96-3) according to [\[SWS\\_CM\\_00424\]](#page-106-0)) c*[\(RS\\_CM\\_00201,](#page-11-0)*

<span id="page-55-1"></span>**[SWS\_CM\_10042]** d A struct shall be serialized in order of depth-first traversal. c

Insert reserved/padding elements into the AUTOSAR data type if needed for alignment,

— AUTOSAR CONFIDENTIAL —

The SOME/IP network binding doesn't automatically align parameters of a struct.

since the SOME/IP network binding shall not automatically add such padding.

sion)

sion)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion are listed in Table [7.1.](#page-55-3) c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

**7.3.1.5.1 Basic Datatypes**

[TransformationProps](#page-125-2).

**7.3.1.5.2 Enumeration Datatypes**

*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

56 of 181

**7.3.1.5.3 Structured Datatypes (structs)**

*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

So if for example a struct includes a uint8 and a uint32, they are just written sequentially into the buffer. This means that there is no padding between the uint8 and the first byte of the uint32; therefore, the uint32 might not be aligned. So the system designer has to consider to add padding elements to the data type to achieve the required alignment

Warning about unaligned structs or similar shall not be done in the SOME/IP network binding but only in the tool chain used to generate the SOME/IP network binding.

The SOME/IP network binding does not automatically insert dummy/padding elements.

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of structs. The length field of a struct describes the number of bytes of the struct. This allows for extensible

<span id="page-56-0"></span>**[SWS\_CM\_00252]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfStructLengthField](#page-126-0) is set to a value equal to 0, no length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_10252]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfStructLengthField](#page-126-0) is set to a value greater 0, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_10268]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[byteOrder](#page-125-1) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

<span id="page-56-1"></span>**[SWS\_CM\_00253]** d If attribute [TransformationPropsToServiceIn-](#page-173-0)

[StructLengthField](#page-126-0) is set to a value equal to 0 and attribute [SomeipDat](#page-158-1)[aPrototypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[size-](#page-126-0)[OfStructLengthField](#page-126-0) is not set, no length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)

<span id="page-56-2"></span>**[SWS\_CM\_00254]** d If attribute [TransformationPropsToServiceIn-](#page-173-0)

[StructLengthField](#page-126-0) is set to a value greater 0 and attribute [SomeipDat](#page-158-1)[aPrototypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOf-](#page-126-0)[StructLengthField](#page-126-0) is not set, a length field shall be inserted in front of the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[terfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOf-](#page-126-0)

[terfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOf-](#page-126-0)

[Props](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

structs which allow better migration of interfaces.

<span id="page-56-3"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-56-4"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

57 of 181

or set it globally.

serialized struct for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)

<span id="page-57-4"></span>**[SWS\_CM\_10269]** d If attribute [TransformationPropsToServiceInter](#page-173-0)[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byteOrder](#page-125-1) is set and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransfor](#page-158-2)[mationProps](#page-158-2).[byteOrder](#page-125-1) is not set, the attribute [TransformationPropsToSer](#page-173-0)[viceInterfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byte-](#page-125-1)[Order](#page-125-1) shall define the byte order for the length field that shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)

<span id="page-57-0"></span>**[SWS\_CM\_00255]** d If attribute [TransformationPropsToServiceIn-](#page-173-0)

[StructLengthField](#page-126-0) is not set and attribute [SomeipDataPrototypeTrans](#page-158-1)[formationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfStructLengthField](#page-126-0) is not set, no length field shall be inserted in front of the serialized struct. c

**[SWS\_CM\_10270]** d If attribute [TransformationPropsToServiceInter](#page-173-0)[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byteOrder](#page-125-1) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTrans](#page-158-2)[formationProps](#page-158-2).[byteOrder](#page-125-1) is not set, a byte order of [mostSignificantByte-](#page-132-0)[First](#page-132-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized associative struct. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-57-3"></span>**[SWS\_CM\_10253]** d If [SomeipDataPrototypeTransformationProps](#page-158-1).[someip-](#page-158-2)[TransformationProps](#page-158-2).[sizeOfStructLengthField](#page-126-0) defines the the data type for

<span id="page-57-1"></span>**[SWS\_CM\_00256]** d If [TransformationPropsToServiceInterfaceEle](#page-173-0)[mentMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfStructLength-](#page-126-0)[Field](#page-126-0) defines the the data type for the length field of a struct, the data shall

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[terfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOf-](#page-126-0)

[Props](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

[Props](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-57-5"></span>*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

the length field of a struct, the data shall be:

be:

58 of 181

• *uint8* if [sizeOfStructLengthField](#page-126-0) equals 1

• *uint16* if [sizeOfStructLengthField](#page-126-0) equals 2

• *uint32* if [sizeOfStructLengthField](#page-126-0) equals 4

• *uint8* if [sizeOfStructLengthField](#page-126-0) equals 1

• *uint16* if [sizeOfStructLengthField](#page-126-0) equals 2

• *uint32* if [sizeOfStructLengthField](#page-126-0) equals 4

<span id="page-57-2"></span>c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

**[SWS\_CM\_10218]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized struct (without the size of the length field) into the length field of

<span id="page-58-0"></span>**[SWS\_CM\_10219]** d If the length is greater than the expected length of a struct (as specified in the data type definition) a deserializing SOME/IP network binding shall only interpret the expected data and skip the unexpected. c*[\(RS\\_CM\\_00201,](#page-11-0)*

To determine the start of the next expected data following the skipped unexpected part,

serialization

serialization

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the struct. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

the SOME/IP network binding can use the supplied length information.

uint32 d

float32 e[2]

**Figure 7.5: Serialization of Structs without Length Fields (Example)**

Struct\_3 f

uint32 d

float32 e[2]

**Figure 7.6: Serialization of Structs with Length Fields (Example)**

— AUTOSAR CONFIDENTIAL —

Struct\_3 f

*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

Struct\_1

Struct\_1

<span id="page-58-1"></span>59 of 181

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

AUTOSAR AP Release 17-10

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

**[SWS\_CM\_01044]** d To define a record element as optional on [ServiceInterface](#page-155-0) level see [TPS\_MANI\_01083], [TPS\_MANI\_01084] and [TPS\_MANI\_01085] for detail-

<span id="page-59-3"></span>**[SWS\_CM\_01045] Every record element inside a struct that contains at least one optional record element shall be serialized based on the Tag-Length-Value principle.** d The serialization of optional record elements shall use the Tag-Length-Value principle, see [\[3\]](#page-6-4) (chapter 4.1.4.3) for details. c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

<span id="page-59-4"></span>**[SWS\_CM\_01046] Regarding the definition of tlvDataId see [TPS\_MANI\_01097]**

<span id="page-59-7"></span>**[SWS\_CM\_01049] The tlvDataIds shall be synchronized between the interacting proxy and skeleton instances.** d The tlvDataId is defined in the context of [SomeipDataPrototypeTransformationProps](#page-158-1) over the attribute [SomeipDat](#page-158-1)[aPrototypeTransformationProps](#page-158-1).[dataPrototype](#page-158-3).[tlvDataId](#page-134-2). In other words, the definition is done on the level of specific port instances. Therefore, the tlv-DataIds need to be shared between the interacting proxy and skeleton instances, see

<span id="page-59-5"></span>**[SWS\_CM\_01047] Every record element shall have a wire type assigned when the optionality is used for at least one record element inside the struct.** d The wire type determines the wire type (e.g. Base Datatype, Complex Datatype) of the corresponding record element, see [PRS\_SOMEIP\_00205] for details. c

**[SWS\_CM\_01048] Every record element shall have a tag assigned when the optionality is used for at least one record element inside the struct.** d The tag shall consist of the wire type and tlvDataId and will be added in front of every optional record element during serialization, see [PRS\_SOMEIP\_00203] and [TP-

<span id="page-59-0"></span>**[SWS\_CM\_10053]** d Strings shall be encoded using Unicode and terminated with a

<span id="page-59-1"></span>**[SWS\_CM\_10054]** d Different Unicode encoding shall be supported including UTF-8, UTF-16BE, and UTF-16LE. Since these encoding have a dynamic length of bytes per character, the maximum length in bytes is up to three times the length of characters in UTF-8 plus 1 Byte for the termination with a "\0" or two times the length of the characters in UTF-16 plus 2 Bytes for a "\0". UTF-8 character can be up to 6 bytes and an UTF-16 character can be up to 4 bytes. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1)*

<span id="page-59-2"></span>**[SWS\_CM\_10285] Responsibility of proper string encoding** d It is the responsibility of the application to provide the string in the encoding de[f](#page-131-0)ined by [AutosarDataType](#page-130-3).[swDataDefProps](#page-130-4).[swTextProps](#page-171-0).[baseType](#page-171-1).[base-](#page-131-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**and [constr\_1532] for details.** d c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

[TPS\_MANI\_01097] for details. c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

S\_MANI\_01097] for details. c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

"\0"-character. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

s. c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

<span id="page-59-6"></span>*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

**7.3.1.5.4 Strings**

*[RS\\_CM\\_00211\)](#page-13-1)*

60 of 181

[TypeDefinition](#page-131-0).[baseTypeEncoding](#page-131-1) of the respective [DataPrototype](#page-137-0). The proper encoding will not be checked by the sending SOME/IP network binding implementation during run-time. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-60-8"></span>**[SWS\_CM\_10286] Encoding mismatch in input configurations** d The ara::com generator shall reject input configurations where the [SomeipDataPrototypeTrans](#page-158-1)[formationProps](#page-158-1).[networkRepresentation](#page-158-4).[swTextProps](#page-171-0).[baseType](#page-171-1).[base-](#page-131-0)[TypeDefinition](#page-131-0).[baseTypeEncoding](#page-131-1) is different from the [BaseType](#page-131-2).[base-](#page-131-0)[TypeDefinition](#page-131-0).[baseTypeEncoding](#page-131-1) of the [AutosarDataType](#page-130-3) which is referenced by [SomeipDataPrototypeTransformationProps](#page-158-1).[dataPrototype](#page-158-3).

<span id="page-60-0"></span>**[SWS\_CM\_10055]** d UTF-16LE and UTF-16BE strings shall be zero terminated with a "\0" character. This means they shall end with (at least) two 0x00 Bytes. c

<span id="page-60-1"></span>**[SWS\_CM\_10056]** d UTF-16LE and UTF-16BE strings shall have an even length. c

**[SWS\_CM\_10057]** d For UTF-16LE and UTF-16BE strings having an odd length the last byte shall be silently removed by the receiving SOME/IP network binding. c

**[SWS\_CM\_10248]** d In case of UTF-16LE and UTF-16BE strings having an odd length, after removal of the last byte, the two bytes before shall be 0x00 bytes (termination) for

**[SWS\_CM\_10058]** d All strings shall always start with a Byte Order Mark (BOM). c

For the specification of BOM, see [\[10\]](#page-6-11) and [\[11\]](#page-6-12). Please note that the BOM is used in

**[SWS\_CM\_10059]** d The receiving SOME/IP network binding implementation shall check the BOM and handle a missing BOM or a malformed BOM as an error by raising an [Unchecked Exception](#page-107-4). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-60-5"></span>**[SWS\_CM\_10060]** d The BOM shall be added by the SOME/IP sending network bind-

**[SWS\_CM\_10242] UTF-8 Strings** d An UTF-8 String shall be represented by an [Im-](#page-144-0)

• which may be mapped to an [ApplicationDataType](#page-127-0) with [category](#page-143-0) equal to

• with [ApplicationPrimitiveDataType](#page-128-3).[swDataDefProps](#page-130-4).[swTextProp](#page-171-0)[s](#page-171-0).[baseType](#page-171-1).[baseTypeDefinition](#page-131-0).[baseTypeEncoding](#page-131-1) set to UTF-8

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-60-3"></span>a string to be valid. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-60-6"></span>ing implementation. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-60-2"></span>*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-60-7"></span>*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

[plementationDataType](#page-144-0)

61 of 181

• with [category](#page-143-0) equal to STRING

STRING using a [DataTypeMap](#page-137-1)

<span id="page-60-4"></span>the serialized strings to achieve compatibility with Unicode.

• or with [ImplementationDataType](#page-144-0).[swDataDefProps](#page-130-4).[baseType](#page-167-0).[base-](#page-131-0)[TypeDefinition](#page-131-0).[baseTypeEncoding](#page-131-1) set to UTF-8 in case that the

<span id="page-61-0"></span>**[SWS\_CM\_10243] UTF-16 Strings** d An UTF-16 String shall be represented by an

• which may be mapped to an [ApplicationDataType](#page-127-0) with [category](#page-143-0) equal to

• with [AutosarDataType](#page-130-3).[swDataDefProps](#page-130-4).[swTextProps](#page-171-0).[baseType](#page-171-1).[base-](#page-131-0)

• or with [ImplementationDataType](#page-144-0).[swDataDefProps](#page-130-4).[baseType](#page-167-0).[base-](#page-131-0)[TypeDefinition](#page-131-0).[baseTypeEncoding](#page-131-1) set to UTF-16 in case that the

According to SOME/IP serialized strings start with a length field of 8, 16 or 32 bit which preceeds the actual string data. The value of this length field holds the length of the

<span id="page-61-1"></span>**[SWS\_CM\_10271]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfStringLengthField](#page-126-1) is set to a value greater 0, a length field shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_10272]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[byteOrder](#page-125-1) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_10273]** d If attribute [TransformationPropsToServiceIn-](#page-173-0)

[StringLengthField](#page-126-1) is set to a value greater 0 and attribute [SomeipDat](#page-158-1)[aPrototypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOf-](#page-126-1)[StringLengthField](#page-126-1) is not set, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)

<span id="page-61-4"></span>**[SWS\_CM\_10274]** d If attribute [TransformationPropsToServiceInter](#page-173-0)[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byteOrder](#page-125-1) is set

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[terfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOf-](#page-126-1)

[Props](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

[DataTypeMap](#page-137-1) to an [ApplicationDataType](#page-127-0) is missing.

[TypeDefinition](#page-131-0).[baseTypeEncoding](#page-131-1) set to UTF-16

[DataTypeMap](#page-137-1) to an [ApplicationDataType](#page-127-0) is missing.

string including the BOM and any string termination in units of bytes.

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

[ImplementationDataType](#page-144-0)

<span id="page-61-2"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-61-3"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

62 of 181

• with [category](#page-143-0) equal to STRING

STRING using a [DataTypeMap](#page-137-1)

and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransfor](#page-158-2)[mationProps](#page-158-2).[byteOrder](#page-125-1) is not set, the attribute [TransformationPropsToSer](#page-173-0)[viceInterfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byte-](#page-125-1)[Order](#page-125-1) shall define the byte order for the length field that shall be inserted in front of the serialized string for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)

**[SWS\_CM\_10275]** d If attribute [TransformationPropsToServiceIn-](#page-173-0)

[StringLengthField](#page-126-1) is not set or set a value of 0 and attribute [SomeipDat](#page-158-1)[aPrototypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOf-](#page-126-1)[StringLengthField](#page-126-1) is not set or set to a value of 0, a length field of 4 bytes with the data type *uint32* shall be inserted in front of the serialized string. c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_10276]** d If attribute [TransformationPropsToServiceInter](#page-173-0)[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byteOrder](#page-125-1) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTrans](#page-158-2)[formationProps](#page-158-2).[byteOrder](#page-125-1) is not set, a byte order of [mostSignificantByte-](#page-132-0)[First](#page-132-0) (i.e., big endian) shall be used for the length field that shall be inserted in front

<span id="page-62-3"></span>**[SWS\_CM\_10277]** d If [SomeipDataPrototypeTransformationProps](#page-158-1).[someip-](#page-158-2)[TransformationProps](#page-158-2).[sizeOfStringLengthField](#page-126-1) defines the the data type for

<span id="page-62-4"></span>**[SWS\_CM\_10278]** d If [TransformationPropsToServiceInterfaceEle](#page-173-0)[mentMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfStringLength-](#page-126-1)[Field](#page-126-1) defines the the data type for the length field of a string, the data shall

<span id="page-62-0"></span>**[SWS\_CM\_10245] Serialization of strings** d Serialization of strings shall consist of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

of the serialized string. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

[terfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOf-](#page-126-1)

<span id="page-62-1"></span>[Props](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-62-2"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

the length field of a string, the data shall be:

be:

the following steps:

63 of 181

• *uint8* if [sizeOfStringLengthField](#page-126-1) equals 1

• *uint16* if [sizeOfStringLengthField](#page-126-1) equals 2

• *uint32* if [sizeOfStringLengthField](#page-126-1) equals 4

• *uint8* if [sizeOfStringLengthField](#page-126-1) equals 1

• *uint16* if [sizeOfStringLengthField](#page-126-1) equals 2

• *uint32* if [sizeOfStringLengthField](#page-126-1) equals 4

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

1. Add the Length Field - The value of the length field shall be filled with the number of bytes needed for the string (i.e., the result of std::string::length()),

2. Appending BOM right after the length field, if BOM is not already available in the first 3 (UTF-8) or 2 (UTF-16) bytes of the to be serialized array containing the string. If the BOM is already present, simply copy the BOM into the output buffer

3. Copying the string data into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between platform and network byte order if [BaseTypeDirectDefinition](#page-131-3).[byteOrder](#page-131-4) and [ApSomeipTransfor-](#page-125-2)

4. Termination of the string with 0x00 (UTF-8) or 0x0000 (UTF-16) if not terminat-

<span id="page-63-1"></span>**[SWS\_CM\_10247] Deserialization of strings** d Deserialization of strings shall consist

1. Check whether the string starts with a BOM. If not, an [Unchecked Exception](#page-107-4)

2. Check whether BOM has the same value as [ApSomeipTransformationProp-](#page-125-2)

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

6. Copy the string data (i.e., everything but the BOM and any string termination added during serialization), optionally performing a conversion between UTF-16LE and UTF-16BE between network and ECU byte order if [BaseTypeDi](#page-131-3)[rectDefinition](#page-131-3).[byteOrder](#page-131-4) and [ApSomeipTransformationProps](#page-125-2).[by-](#page-125-1)

SOME/IP requires to add a length field of 8, 16 or 32 bit in front of vectors which are treated by SOME/IP as arrays with flexible length. The length field of an array describes

<span id="page-63-0"></span>**[SWS\_CM\_00257]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfArrayLengthField](#page-126-2) is set to a value

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[s](#page-125-2).[byteOrder](#page-125-1). If not, an [Unchecked Exception](#page-107-4) shall be raised

including the BOM and any string termination that needs to be added.

[mationProps](#page-125-2).[byteOrder](#page-125-1) have different values

not, an [Unchecked Exception](#page-107-4) shall be raised

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

of the following steps:

shall be raised

3. Remove the BOM

length (in bytes)

**7.3.1.5.5 Vectors**

64 of 181

the number of bytes of the array.

[teOrder](#page-125-1) have different values

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

ed yet by appending 0x00 (UTF-8) or 0x0000 (UTF-16).

equal to 0, no length field shall be inserted in front of the serialized vector for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

<span id="page-64-2"></span>**[SWS\_CM\_10256]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfArrayLengthField](#page-126-2) is set to a value greater 0, a length field shall be inserted in front of the serialized vector for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_10279]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[byteOrder](#page-125-1) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized vector for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_00258]** d If attribute [TransformationPropsToServiceInter-](#page-173-0)

[rayLengthField](#page-126-2) is set to a value equal to 0 and attribute [SomeipDataPro](#page-158-1)[totypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfAr](#page-126-2)[rayLengthField](#page-126-2) is not set, no length field shall be inserted in front of the serialized vector for which the [ApSomeipTransformationProps](#page-125-2) is defined via [Someip-](#page-158-1)[DataPrototypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c

**[SWS\_CM\_00259]** d If attribute [TransformationPropsToServiceInter-](#page-173-0)

[rayLengthField](#page-126-2) is set to a value greater 0 and attribute [SomeipDataPro](#page-158-1)[totypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfAr](#page-126-2)[rayLengthField](#page-126-2) is not set, a length field shall be inserted in front of the serialized vector for which the [ApSomeipTransformationProps](#page-125-2) is defined via [Someip-](#page-158-1)[DataPrototypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c

**[SWS\_CM\_10280]** d If attribute [TransformationPropsToServiceInter](#page-173-0)[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byteOrder](#page-125-1) is set and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransfor](#page-158-2)[mationProps](#page-158-2).[byteOrder](#page-125-1) is not set, the attribute [TransformationPropsToSer](#page-173-0)[viceInterfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byte-](#page-125-1)[Order](#page-125-1) shall define the byte order for the length field that shall be inserted in front of the serialized vector for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)

**[SWS\_CM\_10258]** d If attribute [TransformationPropsToServiceInter-](#page-173-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfAr-](#page-126-2)

[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfAr-](#page-126-2)

[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfAr-](#page-126-2)

*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-64-4"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-64-0"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-64-1"></span>*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-64-5"></span>*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-64-3"></span>[Props](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

65 of 181

[rayLengthField](#page-126-2) is not set and attribute [SomeipDataPrototypeTransfor](#page-158-1)[mationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfArrayLengthField](#page-126-2) is not set, a length field of 4 bytes with the data type *uint32* shall be inserted in front of

<span id="page-65-4"></span>**[SWS\_CM\_10281]** d If attribute [TransformationPropsToServiceInter](#page-173-0)[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byteOrder](#page-125-1) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTrans](#page-158-2)[formationProps](#page-158-2).[byteOrder](#page-125-1) is not set, a byte order of [mostSignificantByte-](#page-132-0)[First](#page-132-0) (i.e., big endian) shall be used for the length field that shall be inserted in front

**[SWS\_CM\_10257]** d If [SomeipDataPrototypeTransformationProps](#page-158-1).[someip-](#page-158-2)[TransformationProps](#page-158-2).[sizeOfArrayLengthField](#page-126-2) defines the the data type for

<span id="page-65-0"></span>**[SWS\_CM\_00260]** d If [TransformationPropsToServiceInterfaceEle](#page-173-0)[mentMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfArrayLength-](#page-126-2)[Field](#page-126-2) defines the the data type for the length field of a vector, the data shall

<span id="page-65-1"></span>**[SWS\_CM\_10076]** d A vector shall be serialized as the concatenation of the following

• the length indicator which holds the length (in bytes) of the following vector

where the size of the length field shall be determined as specified by [ApSomeip-](#page-125-2)[TransformationProps](#page-125-2).[sizeOfArrayLengthField](#page-126-2) which applies to the vector c

**[SWS\_CM\_10234]** d A vector is represented in adaptive platform by an [Imple](#page-144-0)[mentationDataType](#page-144-0) with the category VECTOR and the attribute [dynamicArray-](#page-144-1)[SizeProfile](#page-144-1) **not** set. The payload is typed by the [ImplementationDataType](#page-144-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

referenced by [subElement](#page-144-2) c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

• the array which contains the serialized elements of the vector

the serialized vector. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-65-3"></span>of the serialized vector. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

the length field of a vector, the data shall be:

be:

elements:

66 of 181

• *uint8* if [sizeOfArrayLengthField](#page-126-2) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-126-2) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-126-2) equals 4

• *uint8* if [sizeOfArrayLengthField](#page-126-2) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-126-2) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-126-2) equals 4

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-65-2"></span>*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

**…**

Element\_2 Element\_3 Element\_n

Element\_a[2][j…k\_2]

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

L\_2 **…**

L\_2 [byte]

E1,k\_2

<span id="page-66-2"></span>In case of nested vectors, the same scheme applies.

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

Element\_1

element size e

Element\_a[1][j…k\_1]

the next two subchapters.

Length n

8,16 or 32 bit

Length n

8,16 or 32 bit

67 of 181

**7.3.1.5.6 One-dimensional**

**7.3.1.5.7 Multi-dimensional**

L\_1

**[SWS\_CM\_10222]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized vector (without the size of the length field) into the length field.

The layout of vectors is shown in [7.7](#page-66-3) and Figure [7.8](#page-66-4) where L\_1 and L\_2 denote the length in bytes. The serialization of one- and multi-dimensional vectors is described in

n [byte]

n [byte]

<span id="page-66-3"></span>**Figure 7.7: One-dimensional vector (Example)**

<span id="page-66-0"></span>**[SWS\_CM\_10070]** d A one-dimensional vector shall be serialized by concatenating the

<span id="page-66-1"></span>**[SWS\_CM\_10072]** d The serialization of multi-dimensional vectors shall happen in

E1,k\_1

**Figure 7.8: Multi-dimensional vector (Example)**

In case of multi-dimensional vectors, each vector (serialized as SOME/IP array) needs

— AUTOSAR CONFIDENTIAL —

vector elements in order. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

depth-first order. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-66-4"></span>L\_1 [byte]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

to have its own length field. See L\_1 and L\_2 in Figure [7.8.](#page-66-4)

A one-dimensional vector carries a number of elements of the same type.

Associative maps are modeled as [ApplicationAssocMapDataType](#page-127-1)s in the Manifest. As stated in the AUTOSAR Manifest Specification [\[4\]](#page-6-5) the "natural" language binding for C++ for an associative map is std::map<key\_type,value\_type> where key\_type is the data type used for the key of the a map element and value\_type is the data type for the value of a map element. Hereby key\_type and value\_type are derived from the [ApplicationAssocMapElement](#page-127-2) of the [key](#page-127-3) and the [value](#page-127-4)

**[SWS\_CM\_10261] Serialization of an associative map** d As far as serialization is concerned the serialized representation of an associative map shall consist of the fol-

• **Length field:** A length field describing the size of the associative map excluding

<span id="page-67-0"></span>**[SWS\_CM\_00262]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfArrayLengthField](#page-126-2) is set to a value equal to 0, no length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataProto](#page-158-1)[typeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0)*

**[SWS\_CM\_10262] Insertion of an associative map length field** d If attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)[Props](#page-158-2).[sizeOfArrayLengthField](#page-126-2) is set to a value greater 0, a length field shall be inserted in front of the serialized associative map for which the [ApSomeip-](#page-125-2)[TransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransforma](#page-158-1)[tionProps](#page-158-1).[someipTransformationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1)*

**[SWS\_CM\_10282]** d If attribute [SomeipDataPrototypeTransformationProp](#page-158-1)[s](#page-158-1).[someipTransformationProps](#page-158-2).[byteOrder](#page-125-1) is set this attribute shall define the byte order for the length field that shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransforma-](#page-158-2)

<span id="page-67-1"></span>**[SWS\_CM\_00263]** d If attribute [TransformationPropsToServiceInter-](#page-173-0)

[rayLengthField](#page-126-2) is set to a value equal to 0 and attribute [SomeipDataPro](#page-158-1)[totypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfAr](#page-126-2)[rayLengthField](#page-126-2) is not set, no length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-125-2) is defined via

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfAr-](#page-126-2)

[tionProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

**7.3.1.5.8 Associative Maps**

lowing parts without any intermediate padding:

the length field itself in units of bytes.

<span id="page-67-3"></span>*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-67-4"></span>*[RS\\_CM\\_00211\)](#page-13-1)*

68 of 181

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

• **Elements:** The individual map elements themselves

<span id="page-67-2"></span>respectively.

[SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)

[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfAr-](#page-126-2)

<span id="page-68-0"></span>**[SWS\_CM\_00264]** d If attribute [TransformationPropsToServiceInter-](#page-173-0)

[rayLengthField](#page-126-2) is set to a value greater 0 and attribute [SomeipDataPro](#page-158-1)[totypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeOfAr](#page-126-2)[rayLengthField](#page-126-2) is not set, a length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)

<span id="page-68-4"></span>**[SWS\_CM\_10283]** d If attribute [TransformationPropsToServiceInter](#page-173-0)[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byteOrder](#page-125-1) is set and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransfor](#page-158-2)[mationProps](#page-158-2).[byteOrder](#page-125-1) is not set, the attribute [TransformationPropsToSer](#page-173-0)[viceInterfaceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byte-](#page-125-1)[Order](#page-125-1) shall define the byte order for the length field that shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-125-2) is defined via [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransfor-](#page-158-2)

<span id="page-68-3"></span>**[SWS\_CM\_10267] Insertion of an associative map length field** d If attribute

[ping](#page-173-1).[transformationProps](#page-173-2).[sizeOfArrayLengthField](#page-126-2) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTransformation-](#page-158-2)[Props](#page-158-2).[sizeOfArrayLengthField](#page-126-2) is not set, a length field of 4 bytes with the data type *uint32* shall be inserted in front of the serialized associative map. c

**[SWS\_CM\_10284]** d If attribute [TransformationPropsToServiceInter](#page-173-0)[faceElementMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[byteOrder](#page-125-1) is not set and attribute [SomeipDataPrototypeTransformationProps](#page-158-1).[someipTrans](#page-158-2)[formationProps](#page-158-2).[byteOrder](#page-125-1) is not set, a byte order of [mostSignificantByte-](#page-132-0)[First](#page-132-0) (i.e., big endian) shall be used for the length field that shall be inserted in front of the serialized associative map. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-68-2"></span>**[SWS\_CM\_10264] Size of the associative map length field** d If [SomeipDat](#page-158-1)[aPrototypeTransformationProps](#page-158-1).[someipTransformationProps](#page-158-2).[sizeO](#page-126-2)[fArrayLengthField](#page-126-2) defines the the data type for the length field of an associative

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[TransformationPropsToServiceInterfaceElementMappingSet](#page-173-0).[map-](#page-173-1)

[Props](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

[Props](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

[mationProps](#page-158-2). c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-68-5"></span>*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

• *uint8* if [sizeOfArrayLengthField](#page-126-2) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-126-2) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-126-2) equals 4

<span id="page-68-1"></span>c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

map, the data shall be:

69 of 181

**[SWS\_CM\_00265]** d If [TransformationPropsToServiceInterfaceEle](#page-173-0)[mentMappingSet](#page-173-0).[mapping](#page-173-1).[transformationProps](#page-173-2).[sizeOfArrayLength-](#page-126-2)[Field](#page-126-2) defines the the data type for the length field of an associative map, the data

<span id="page-69-1"></span>**[SWS\_CM\_10265] Serialization of associative map elements** d The individual elements of the associative map shall be serialized as a sequence of key-value pairs without any *additonal* intermediate padding. Hereby the key attribute of an element shall be serialized first followed by the value attribute of this element. c*[\(RS\\_CM\\_00201,](#page-11-0)*

Table [7.2](#page-69-3) illustrates the serialized form of an exaple map consisting of 3 elements where each element consists of a key-value pair of type uint16 each. The [sizeO-](#page-126-2)

**Table 7.2: Example of a serialized associative map**

<span id="page-69-2"></span>**[SWS\_CM\_10266] Applicability of mandatory padding after variable length data elements** d Any mandatory padding after variable length data elements according to [TPS\_MANI\_03104] shall be applied after the serialized key attribute as well as after the value attribute in case the respective attributes is typed by a variable length data

Note: Adhering to [\[SWS\\_CM\\_10266\]](#page-69-2) is essential to ensure interoperability with the AUTOSAR classic platform where maps may be modelled as [ApplicationArray-](#page-126-3)[DataType](#page-126-3) with a [dynamicArraySizeProfile](#page-126-4) of VSA\_LINEAR where each array element is an [ApplicationRecordDataType](#page-128-4) of variable length and thus [TP-

In the following chapter the behavior according to the meta model of access control

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

S\_SYST\_02126] applies to the individual [ApplicationRecordElement](#page-129-2)s.

• *uint8* if [sizeOfArrayLengthField](#page-126-2) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-126-2) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-126-2) equals 4

key0 value0 key1 value1 key2 value2

type. c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

and secure communication shall be described.

c*[\(RS\\_CM\\_00201,](#page-11-0) [RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

*[RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00211\)](#page-13-1)*

length field = 12 Bytes

<span id="page-69-0"></span>**7.4 Security**

70 of 181

<span id="page-69-3"></span>[fArrayLengthField](#page-126-2) is set to 4 bytes.

shall be:

<span id="page-70-0"></span>**7.4.1 Access Control**

<span id="page-70-4"></span>*[\(RS\\_SEC\\_03018,](#page-16-9) [RS\\_SEC\\_03019\)](#page-16-8)*

sending application. c*[\(RS\\_SEC\\_03019\)](#page-16-8)*

drop the data. c*[\(RS\\_SEC\\_03019\)](#page-16-8)*

<span id="page-70-1"></span>**7.4.2 Secure Communication**

following security protocols are currently supported:

Note:

projects.

<span id="page-70-2"></span>**7.4.2.1 SOME/IP**

• DTLS

71 of 181

The following assumptions have to be held true to realize access control:

2. Process separation as defined in [\[SWS\\_CM\\_90004\]](#page-70-6)

interfaces Communication Management to enable access control.

1. Communication between two applications must be realized by using ara::com

<span id="page-70-6"></span>**[SWS\_CM\_90004] Process separation of network and language binding for access control** d The application with the language binding part of proxies and the network binding part of proxies shall be located in different processes. c*[\(RS\\_SEC\\_03019\)](#page-16-8)*

<span id="page-70-3"></span>**[SWS\_CM\_90001] Restrictions on executing methods** d The invocation of a method by an application shall be executed depending the value of [ClientComSpec](#page-133-1).[client-](#page-133-2)[Capability](#page-133-2). In case of an invocation without appropriate capability modeling, the network binding of the communication partner which issues the method call shall throw an *UnauthorizedExecutionException* to inform the calling application. c

**[SWS\_CM\_90002] Restrictions on sending events** d Sending an event by an application shall be enabled depending on the the value of [SenderComSpec](#page-153-0).[senderCa](#page-154-1)[pability](#page-154-1). In case of triggering an event without appropriate modeling, the network binding of the event sender shall throw an *UnauthorizedEventException* to inform the

<span id="page-70-5"></span>**[SWS\_CM\_90003] Restrictions on receiving events** d Receiving an event notification by a subscriber application shall be enabled depending on the the value of [Re](#page-151-1)[ceiverComSpec](#page-151-1).[receiverCapability](#page-151-2). In case of a reception of an event without appropriate capability modeling, the the network binding of the event subscriber shall

In case of [\[SWS\\_CM\\_90003\]](#page-70-5) dropping data, the application will not be notified.

A logging facility for security events is currently not defined in the AUTOSAR Adaptive Platform. Logging violations of access restrictions according to [\[SWS\\_CM\\_90001\]](#page-70-3), [\[SWS\\_CM\\_90002\]](#page-70-4) and [\[SWS\\_CM\\_90003\]](#page-70-5) is up to the implementation or specific ECU

SOME/IP communication can be transported via TCP and UDP. Therefore different security mechanism have to be available to secure the SOME/IP communication. The

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

SOME/IP supports one-to-many (unicast) and many-to-many (multicast) communication paradigms. These paradigms may switch at runtime for events (see [multicast-](#page-162-3)

It is therefore important to be aware of the limitations of the secure channel approach:

<span id="page-71-0"></span>**[SWS\_CM\_90101] Secure channel creation** d The Communication Management software shall create secure channels according to the input for all [SecureCom-](#page-153-1)[Props](#page-153-1) referenced by [ServiceInterfaceElementSecureComConfig](#page-156-3) in the role [secureComProps](#page-157-1). Secure channels may be shared for multiple communication by

**[SWS\_CM\_90102] Using secure channels** d All communication triggered by a Skeleton or Proxy shall be sent via the respective secure channel according to the input. The appropriate secure channel is identified by examining the role [secure-](#page-157-1)[ComProps](#page-157-1) of [ServiceInterfaceElementSecureComConfig](#page-156-3) for the [Adaptive-](#page-125-5)[PlatformServiceInstance](#page-125-5) referencing the [ServiceInterfaceDeployment](#page-156-4) in

The following configuration in the [ServiceInterfaceElementSecureComConfig](#page-156-3)

The roles [methodCall](#page-157-2) and [methodReturn](#page-157-3) identify the method(s) that shall

The role [event](#page-156-5) identifies the event(s) that shall be sent using the referenced

The roles [fieldNotifier](#page-156-6), [getterCall](#page-157-4), [getterReturn](#page-157-5), [setterCall](#page-157-6) and [setterReturn](#page-157-7) identify the event and method(s) that shall be sent using the

The actual secure channel to be created is determined by the concrete sub-class of

<span id="page-71-2"></span>**[SWS\_CM\_90103] TLS secure channel for methods using reliable transport** d A

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

A (D)TLS secure channel may provide authenticity, integrity and confidentiality.

multicast communication and SecOC does not offer confidentiality.

If events are transported using UDP and may be sent using multicast, they cannot be guaranteed confidential due to the fact that only SecOC can be used to secure

• SecOC

[Threshold](#page-162-3)).

• **Confidentiality of events**

the role [serviceInterface](#page-125-3).

is applicable:

• **Methods**

• **Events**

• **Fields**

72 of 181

secure channel.

referenced secure channel.

c*[\(RS\\_SEC\\_04001,](#page-16-10) [RS\\_SEC\\_04003\)](#page-16-11)*

the [SecureComProps](#page-153-1) base-class.

TLS secure channel shall be created and used if:

<span id="page-71-1"></span>multiplexing the communication. c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

be sent using the referenced secure channel.

A [TlsSecureComProps](#page-172-0) instance is referenced in the role [secureComProps](#page-157-1) by a [ServiceInterfaceElementSecureComConfig](#page-156-3) for the respective method

The [transportProtocol](#page-161-2) of the associated [SomeipMethodDeployment](#page-160-0) in-

A [TlsSecureComProps](#page-172-0) instance is referenced in the role [secureComProps](#page-157-1) by a [ServiceInterfaceElementSecureComConfig](#page-156-3) for the respective method

The [transportProtocol](#page-161-2) of the associated [SomeipMethodDeployment](#page-160-0) in-

A [TlsSecureComProps](#page-172-0) instance is referenced in the role [secureComProps](#page-157-1) by a [ServiceInterfaceElementSecureComConfig](#page-156-3) for the respective event

The [transportProtocol](#page-159-2) of the associated [SomeipEventDeployment](#page-158-0) in-

A [TlsSecureComProps](#page-172-0) instance is referenced in the role [secureComProps](#page-157-1) by a [ServiceInterfaceElementSecureComConfig](#page-156-3) for the respective event

The [transportProtocol](#page-159-2) of the associated [SomeipEventDeployment](#page-158-0) in-

The current number of subscriptions is below the configured [multicast-](#page-162-3)[Threshold](#page-162-3) in an [SomeipProvidedEventGroup](#page-161-0) referencing the associated

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-72-2"></span>**[SWS\_CM\_90106] DTLS secure channel for events using unreliable transport** d A

**[SWS\_CM\_90105] TLS secure channel for events using reliable transport** d A TLS

**[SWS\_CM\_90104] DTLS secure channel for methods using unreliable transport**

• **secureComProps**

• **transportProtocol**

• **secureComProps**

• **transportProtocol**

• **secureComProps**

• **transportProtocol**

• **secureComProps**

• **transportProtocol**

• **multicastThreshold**

<span id="page-72-3"></span>c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

73 of 181

stance has the value "udp"

stance has the value "tcp"

DTLS secure channel shall be created and used if:

[SomeipEventDeployment](#page-158-0) in the role [eventGroup](#page-161-1).

stance has the value "udp"

secure channel shall be created and used if:

<span id="page-72-0"></span>c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

<span id="page-72-1"></span>c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

stance has the value "tcp"

d A DTLS secure channel shall be created and used if:

**[SWS\_CM\_90107] TLS secure channel for fields** d The requirements [\[SWS\\_CM\\_90103\]](#page-71-2), [\[SWS\\_CM\\_90104\]](#page-72-0), [\[SWS\\_CM\\_90105\]](#page-72-1) and [\[SWS\\_CM\\_90106\]](#page-72-2) apply to fields in the same manner, since fields are a composition of methods and

**[SWS\_CM\_90108] SecOC secure channel for methods** d A SecOC secure channel

<span id="page-73-1"></span>**[SWS\_CM\_90109] SecOC secure channel for events** d A SecOC secure channel

<span id="page-73-2"></span>**[SWS\_CM\_90110] SecOC secure channel for fields** d The requirements [\[SWS\\_CM\\_90108\]](#page-73-0) and [\[SWS\\_CM\\_90109\]](#page-73-1) apply to fields in the same manner, since

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

fields are a composition of methods and events. c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

A [SecOcSecureComProps](#page-152-5) instance is referenced in the role [secureComPro](#page-157-1)[ps](#page-157-1) by a [ServiceInterfaceElementSecureComConfig](#page-156-3) for the respective

A [SecOcSecureComProps](#page-152-5) instance is referenced in the role [secureComPro](#page-157-1)[ps](#page-157-1) by a [ServiceInterfaceElementSecureComConfig](#page-156-3) for the respective

<span id="page-73-0"></span>A SecOC secure channel may provide authenticity and integrity.

events. c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

shall be created and used if:

• **secureComProps**

shall be created and used if:

• **secureComProps**

method

c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

event.

c*[\(RS\\_SEC\\_04001\)](#page-16-10)*

74 of 181

<span id="page-74-0"></span>**8 Communication API specification**

This chapter describes the header files of the ara::com API.

specific for a header file are described in own sub-chapters.

The header files are not allowed to create objects in memory.

contain code that creates objects in memory. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

The so-called input for the header files are the AUTOSAR metamodel classes within the [ServiceInterface](#page-155-0) description, as defined in the AUTOSAR Adaptive Method-

The following requirements are applicable for all header files; requirements which are

<span id="page-74-5"></span>**[SWS\_CM\_01014] No memory allocation in header files** d The header files shall not

The required folder structure for the ARA public header files is defined by [SWS\_AP\_00001] in AUTOSAR SWS General [\[13\]](#page-6-14). This applies to the *Types header file*, but the folder structure for the *Service header file*s and the *Common header file* is

**[SWS\_CM\_01020] Folder structure** d The *Service header file*s defined by [\[SWS\\_CM\\_01002\]](#page-74-4) and the *Common header file* defined by [\[SWS\\_CM\\_01012\]](#page-77-1) shall

<folder> is the start folder for the ara::com header files specific for a project or plat-

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

The *Service header file*s are the central definition of the ara::com API and any associated data structures that are required by the AdaptiveApplication software components

**[SWS\_CM\_01002] Service header files existence** d The communication management shall provide one *Proxy header file* and one *Skeleton header file* for each [Ser](#page-155-0)[viceInterface](#page-155-0) defined in the input by using the file name <name>\_proxy.h for the *Proxy header file* and <name>\_skeleton.h for the *Skeleton header file*, where

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<folder>/<namespace[0]>/<namespace[1]>/.../<namespace[n]>/

<span id="page-74-1"></span>**8.1 C++ language binding**

<span id="page-74-6"></span>derived from the namespace hierarchy.

[\[SWS\\_CM\\_01005\]](#page-75-1). c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<span id="page-74-4"></span>to use the communication management.

<span id="page-74-3"></span>**8.1.1.1 Service header files**

be located within the folder:

where:

75 of 181

form vendor,

<span id="page-74-2"></span>**8.1.1 API Header files**

ology Specification [\[12\]](#page-6-13).

<name> is the [ServiceInterface](#page-155-0).[shortName](#page-151-3) converted to lower-case letters. c

**[SWS\_CM\_01004] Inclusion of common header file** d The *Proxy* and *Skeleton head-*

where <name> is the the [ServiceInterface](#page-155-0).[shortName](#page-151-3) converted to lower-case

Namespaces are used to separate the definition of services from each other to prevent name conflicts and they allow to use reasonably short names. It is recommended to

<span id="page-75-1"></span>**[SWS\_CM\_01005] Namespace of Service header files** d Based on the [symbol](#page-146-1) attributes of the ordered [SymbolProps](#page-172-1) aggregated by [PortInterface](#page-149-1) in role [name-](#page-149-2)

define the name space unique, e.g. by using the company domain name.

[space](#page-149-2), the C++ namespace of the *Service header file* shall be: <sup>1</sup> namespace <ServiceInterface.namespace[0].symbol> { <sup>2</sup> namespace <ServiceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <ServiceInterface.namespace[n].symbol> {

<sup>6</sup> } // namespace <ServiceInterface.namespace[n].symbol>

<sup>8</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>9</sup> } // namespace <ServiceInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. c*[\(RS\\_CM\\_00002\)](#page-10-7)*

Starting from the innermost namespace as defined by [\[SWS\\_CM\\_01005\]](#page-75-1), there are additional C++ namespaces for the proxy or the skeleton and for the events and methods. These namespaces are used for the declarations and definitions as described in

**[SWS\_CM\_01006] Service skeleton namespace** d The C++ namespace for a specific

**[SWS\_CM\_01007] Service proxy namespace** d The C++ namespace for a specific

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-75-0"></span>*[\(RS\\_CM\\_00001\)](#page-10-6)*

*er file* shall include the *Common header file*:

<sup>1</sup> **#include** "<name>\_common.h"

letters. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<sup>3</sup> namespace <...> {

<sup>7</sup> } // namespace <...>

service skeleton class shall be: <sup>1</sup> namespace skeleton {

<sup>3</sup> } // namespace skeleton

service proxy class shall be: <sup>1</sup> namespace proxy {

<sup>3</sup> } // namespace proxy

<sup>5</sup> ...

<span id="page-75-2"></span>chapter [8.1.3.](#page-111-0)

<sup>2</sup> ...

<sup>2</sup> ...

76 of 181

<span id="page-75-3"></span>c*[\(RS\\_CM\\_00002\)](#page-10-7)*

<span id="page-75-4"></span>c*[\(RS\\_CM\\_00002\)](#page-10-7)*

**[SWS\_CM\_01009] Service events namespace** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of events within the namespace

<span id="page-76-0"></span>**[SWS\_CM\_01015] Service methods namespace** d The *Proxy header file* shall provide a C++ namespace for the definition of methods within the namespace defined by

**[SWS\_CM\_01031] Service fields namespace** d The *Proxy header file* shall provide a C++ namespace for the definition of fields within the namespace defined by

<span id="page-76-2"></span>**[SWS\_CM\_10351] Service application errors** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of application errors within the name-

As a summary of the C++ namespace requirements [\[SWS\\_CM\\_01005\]](#page-75-1), [\[SWS\\_CM\\_01006\]](#page-75-2), [\[SWS\\_CM\\_01009\]](#page-75-4), and [\[SWS\\_CM\\_10351\]](#page-76-2), the namespace

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

space defined by [\[SWS\\_CM\\_01006\]](#page-75-2) and [\[SWS\\_CM\\_01007\]](#page-75-3) respectively:

<sup>1</sup> namespace <ServiceInterface.namespace[0].symbol> { <sup>2</sup> namespace <ServiceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <ServiceInterface.namespace[n].symbol> {

defined by [\[SWS\\_CM\\_01006\]](#page-75-2) and [\[SWS\\_CM\\_01007\]](#page-75-3) respectively:

<sup>1</sup> namespace events {

<sup>3</sup> } // namespace events

<sup>1</sup> namespace methods {

<sup>1</sup> namespace fields {

<sup>3</sup> } // namespace fields

<sup>1</sup> namespace application\_errors {

<sup>3</sup> } // namespace application\_errors

hierarchy in the *Skeleton header file* looks like:

<sup>3</sup> } // namespace methods

[\[SWS\\_CM\\_01006\]](#page-75-2) and [\[SWS\\_CM\\_01007\]](#page-75-3) respectively:

<sup>2</sup> ...

<sup>2</sup> ...

<sup>2</sup> ...

<sup>2</sup> ...

6

10

<sup>8</sup> ...

<sup>12</sup> ...

77 of 181

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

[\[SWS\\_CM\\_01007\]](#page-75-3):

<span id="page-76-1"></span>c*[\(RS\\_CM\\_00002\)](#page-10-7)*

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

<sup>3</sup> namespace <...> {

<sup>5</sup> namespace skeleton{

<sup>7</sup> namespace events {

<sup>9</sup> } // namespace events

<sup>11</sup> namespace application\_errors {

} // application\_errors

} // namespace skeleton

} // namespace <...>

namespace <...> {

namespace proxy{

namespace events {

namespace methods {

namespace fields {

} // namespace events

} // namespace methods

} // namespace fields

} // application\_errors

} // namespace proxy

} // namespace <...>

<span id="page-77-0"></span>**8.1.1.2 Common header file**

<span id="page-77-1"></span>tions are described in detail in chapter [8.1.2.5.](#page-95-0)

namespace application\_errors {

} // namespace <ServiceInterface.namespace[n].symbol>

 } // namespace <ServiceInterface.namespace[1].symbol> } // namespace <ServiceInterface.namespace[0].symbol>

the namespace hierarchy in the *Proxy header file* looks like:

 namespace <ServiceInterface.namespace[0].symbol> { namespace <ServiceInterface.namespace[1].symbol> {

namespace <ServiceInterface.namespace[n].symbol> {

} // namespace <ServiceInterface.namespace[n].symbol>

 } // namespace <ServiceInterface.namespace[1].symbol> } // namespace <ServiceInterface.namespace[0].symbol>

The *Common header file* includes the ara::com specific type declarations derived from the [ImplementationDataType](#page-144-0)s created from the definitions of AUTOSAR meta model classes within the [ServiceInterface](#page-155-0) description. Such data type declara-

**[SWS\_CM\_01012] Common header file existence** d The communication management shall provide a *Common header file* for each [ServiceInterface](#page-155-0) defined in the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

As a summary of the C++ namespace requirements [\[SWS\\_CM\\_01005\]](#page-75-1), [\[SWS\\_CM\\_01007\]](#page-75-3), [\[SWS\\_CM\\_01009\]](#page-75-4), [\[SWS\\_CM\\_01015\]](#page-76-0), and [\[SWS\\_CM\\_10351\]](#page-76-2),

 ...

 ...

78 of 181

...

...

...

...

input by using the file name <name>\_common.h, where <name> is the [ServiceIn-](#page-155-0)

As a minimal requirement, the *Types header file* needs to be included, but there might be additional includes, e.g. for std::string or std::vector, depending on the

**[SWS\_CM\_01001] Inclusion of Types header file** d The *Common header file* shall

It is not mandatory that all declarations and definitions are located directly in the *Common header file*. A Communication Management implementation might also distribute the declarations and definitions into different header files, but at least all those header

**[SWS\_CM\_01016] Data Type definitions for AUTOSAR Data Types in Common header file** d The *Common header file* shall include the type definitions and structure and class definitions for all the AUTOSAR Data Types according to [\[SWS\\_CM\\_00402\]](#page-98-2), [\[SWS\\_CM\\_00403\]](#page-99-0), [\[SWS\\_CM\\_00404\]](#page-99-1), [\[SWS\\_CM\\_00405\]](#page-100-0), [\[SWS\\_CM\\_00406\]](#page-102-1), [\[SWS\\_CM\\_00407\]](#page-103-0), [\[SWS\\_CM\\_00408\]](#page-104-0), [\[SWS\\_CM\\_00409\]](#page-104-1), [\[SWS\\_CM\\_00410\]](#page-105-0) and

**[SWS\_CM\_10370] Data Type definitions for Application Errors in Common header file** d The *Common header file* shall include the class definitions for all sub-classes of ApplicationErrorException for the [ApplicationError](#page-128-0)s of a [ServiceIn-](#page-155-0)

<span id="page-78-4"></span>**[SWS\_CM\_01017] Service Type definitions in Common header file** d The *Common header file* shall include the information to identify the service type according to the

<span id="page-78-6"></span>**[SWS\_CM\_01008] Common header file namespace** d The declarations and definitions according [\[SWS\\_CM\\_01016\]](#page-78-3) and [\[SWS\\_CM\\_01017\]](#page-78-4) shall be located in the C++ namespace as defined by [\[SWS\\_CM\\_01005\]](#page-75-1) to match to the namespace of the related

The *Types header file* includes the data type definitions which are specific for the ara::com API. Such data type definitions are used in the standardized proxy and skele-

<span id="page-78-7"></span>**[SWS\_CM\_01013] Types header file existence** d The communication management shall provide a *Types header file* by using the file name types.h. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[terface](#page-155-0).[shortName](#page-151-3) converted to lower-case letters. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<span id="page-78-1"></span>[BaseType](#page-131-2) of the data type declarations.

<sup>1</sup> **#include** "ara/com/types.h"

<span id="page-78-5"></span>[\[SWS\\_CM\\_00424\]](#page-106-0).c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<span id="page-78-3"></span>files need to be included into the *Common header file*.

[terface](#page-155-0) according to [\[SWS\\_CM\\_10356\]](#page-108-2). c*[\(RS\\_CM\\_00001\)](#page-10-6)*

requirement [\[SWS\\_CM\\_01010\]](#page-80-2). c*[\(RS\\_CM\\_00001\)](#page-10-6)*

skeleton and proxy header file. c*[\(RS\\_CM\\_00002\)](#page-10-7)*

<span id="page-78-0"></span>**8.1.1.3 Types header file**

79 of 181

<span id="page-78-2"></span>ton interfaces defined in chapter [8.1.3.](#page-111-0)

include the *Types header file*:

c*[\(RS\\_CM\\_00001\)](#page-10-6)*

**[SWS\_CM\_01018] Types header file namespace** d The C++ namespace for the data

It is not mandatory that all data type definitions are located directly in the *Types header file*. A Communication Management implementation might also distribute the definitions into different header files, but at least all those header files need to be included

**[SWS\_CM\_01019] Data Type declarations in Types header file** d The *Types header file* shall include the data type definitions according to [\[SWS\\_CM\\_00300\]](#page-83-3), [\[SWS\\_CM\\_00301\]](#page-86-2), [\[SWS\\_CM\\_00302\]](#page-81-0), [\[SWS\\_CM\\_00303\]](#page-81-1), [\[SWS\\_CM\\_00304\]](#page-83-1), [\[SWS\\_CM\\_00305\]](#page-83-2), [\[SWS\\_CM\\_00306\]](#page-84-0), [\[SWS\\_CM\\_00307\]](#page-84-1), [\[SWS\\_CM\\_00308\]](#page-85-2), [\[SWS\\_CM\\_00309\]](#page-85-3), [\[SWS\\_CM\\_00310\]](#page-85-0), [\[SWS\\_CM\\_00311\]](#page-85-1), [\[SWS\\_CM\\_00312\]](#page-82-0),

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

type definitions included by the *Types header file* shall be:

[\[SWS\\_CM\\_10352\]](#page-107-1), and [\[SWS\\_CM\\_10354\]](#page-108-0). c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<sup>1</sup> namespace ara { <sup>2</sup> namespace com {

<sup>4</sup> } // namespace com <sup>5</sup> } // namespace ara

<span id="page-79-0"></span>into the *Types header file*.

<sup>3</sup> ...

80 of 181

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

This chapter describes the data types used by the ara::com API, both the specific ones which are part of the standardized proxy and skeleton interfaces, and the ones derived

The data types described in this chapter are derived from the ara::com API design and as a part of the API, they are used to identify a specific service or service instance.

A service can be identified at least by a fully qualified name and a version. The ServiceIdentifier is not visible in the ara::com API, as the specific service skeleton and proxy class itself represent the service type, but the ServiceIdentifier is needed for the implementation of the Communication Management software. It is defined here

**[SWS\_CM\_01010] Service Identifier and Service Version Classes** d The Communication Management shall provide a C++ class named [ServiceInter](#page-155-0)[face](#page-155-0).[shortName](#page-151-3). The class contains at least a fully qualified name identifier (ServiceIdentifier) and a service version (ServiceVersion). The exact types of ServiceIdentifier and ServiceVersion are specific to the Communication Management software provider. Their concrete realization is implementation defined. To allow for logging and for storing and managing in C++ container classes by the using application, however, the types of both classes shall satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[14\]](#page-6-15). These requirements are fulfilled if the operators operator==,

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

<span id="page-80-1"></span>**8.1.2.1 Service Identifier Data Types**

<span id="page-80-2"></span>to guarantee a minimum amount of information.

<sup>1</sup> class <ServiceInterface.shortName> {

<sup>7</sup> class ServiceIdentifierType {

<sup>11</sup> std::string toString() const;

<sup>18</sup> std::string toString() const;

<sup>14</sup> class ServiceVersionType {

<sup>2</sup> public:

<sup>5</sup> }; 6

<sup>12</sup> } 13

<sup>19</sup> }

81 of 181

<span id="page-80-0"></span>**8.1.2 API Data Types**

There might exist different instances of exactly the same service in the system. To handle this, an InstanceIdentifier is used to identify a specific instance of a service. It is a necessary parameter of the API defined for both the skeleton and proxy

• on service skeleton side, it types the parameter needed to identify the service

• on service proxy side, it types the parameter needed to identify the service instance when searching for a specific instance by [\[SWS\\_CM\\_00122\]](#page-117-2) or

<span id="page-81-0"></span>**[SWS\_CM\_00302] Instance Identifier Class** d The Communication Management shall provide a class InstanceIdentifier. It only contains instance information, but does not contain a fully qualified name, which would also have service type infor-

The definition of the InstanceIdentifier can be extended by the Communication Management software provider, but at least the given class constructor, the class method signatures, and the static member Any must be preserved. InstanceIdentifier shall further satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[14\]](#page-6-15) to allow for logging of InstanceIdentifiers as well as storing and managing InstanceIdentifiers in C++ container classes by the using application. These requirements are fulfilled if the operators operator==, operator<, and operator=

instance when creating an instance by [\[SWS\\_CM\\_00130\]](#page-113-2),

c*[\(RS\\_CM\\_00200\)](#page-10-8)*

[\[SWS\\_CM\\_00123\]](#page-117-3).

<sup>1</sup> class InstanceIdentifier {

<sup>6</sup> std::string toString() const;

as well as a toString() method is provided.

<sup>5</sup> explicit InstanceIdentifier(std::string value);

<sup>7</sup> bool operator==(const InstanceIdentifier& other) const; <sup>8</sup> bool operator<(const InstanceIdentifier& other) const;

side, therefore they are part of the API defined for the proxy side.

<sup>9</sup> InstanceIdentifier& operator=(const InstanceIdentifier& other);

The following data types are used for the handling of services on the service consumer

To identify a triggered request to find a service, the StartFindService method of [\[SWS\\_CM\\_00123\]](#page-117-3) returns a FindServiceHandle which is used as parameter to

<span id="page-81-1"></span>**[SWS\_CM\_00303] Find Service Handle** d The Communication Management shall provide the definition of an opaque FindServiceHandle with exactly this name. FindServiceHandle shall satisfy the EqualityComparable requirements accord-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

cancel this request with StopFindService as described in [\[SWS\\_CM\\_00125\]](#page-118-2).

<sup>3</sup> static const InstanceIdentifier Any;

side:

mation.

<sup>2</sup> public:

82 of 181

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

4

<sup>10</sup> };

ing to table 17, the LessThanComparable requirements according to table 18, and the CopyAssignable requirements according to table 23 of section 17.6.3.1 of [\[14\]](#page-6-15) to allow storing and managing FindServiceHandles in C++ container classes by the using application. These requirements are fulfilled if the following operators are provided: operator==, operator<, and operator=. The exact definition of FindServiceHandle is communication management implementation specific. c

The usage of the API to find service instances, as defined in [\[SWS\\_CM\\_00122\]](#page-117-2) and [\[SWS\\_CM\\_00123\]](#page-117-3), provides a *handle container* holding a list of *handle*s. Each *handle* represents an existing service instance and by passing the *handle* as parameter to the proxy constructor [\[SWS\\_CM\\_00131\]](#page-118-3), it allows the ara::com API user to create a proxy

**[SWS\_CM\_00312] Handle Type Class** d The Communication Management shall provide the definition of HandleType. It types the handle for a specific service instance and shall contain the information that is needed to create a ServiceProxy. The definition of the HandleType can be extended by the Communication Management software provider, but at least the given class and class method signatures must be

HandleType shall satisfy the EqualityComparable requirements according to table 17, the LessThanComparable requirements according to table 18, and the Copy-Assignable requirements according to table 23 of section 17.6.3.1 of [\[14\]](#page-6-15) to allow storing and managing HandleTypes in C++ container classes by the using application. These requirements are fulfilled if the following operators are provided: operator==,

The definition of the HandleType class shall be located inside the ServiceProxy class defined by [\[SWS\\_CM\\_00004\]](#page-111-2). This allows the Communication Management software to provide handles with different implementation dependent on the binding to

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

<span id="page-82-0"></span>instance to access this service instance.

operator<, and operator=.

<sup>3</sup> bool operator==(const HandleType& other) const; <sup>4</sup> bool operator<(const HandleType& other) const; <sup>5</sup> HandleType& operator=(const HandleType& other);

<sup>6</sup> const ara::com::InstanceIdentifier& GetInstanceId() const;

the represented service.

<sup>1</sup> class HandleType {

<sup>2</sup> public:

83 of 181

<sup>7</sup> };

Since the Communication Management software is responsible for creation of handles and the application just uses instances of it, the constructor signature is not part of the

<span id="page-83-1"></span>**[SWS\_CM\_00304] Service Handle Container** d The Communication Management shall provide the definition of a ServiceHandleContainer. The container holds a list of service handles and is used as a return value of the FindService methods. The assigned data type is allowed to be changed by the Communication Management software provider, but must adhere to the *general container requirements* according to table 96 of section 23.2.1 and the *sequence container requirements* according to table 100 of section 23.2.3 of [\[14\]](#page-6-15). A std::vector for example fulfills these require-

The possibility to continuously find services by registering a *handler function* as defined in [\[SWS\\_CM\\_00123\]](#page-117-3) requires a definition of such a *handler function*. The function

**[SWS\_CM\_00305] Find Service Handler** d The Communication Management shall provide the definition of FindServiceHandler as a function wrapper for the handler function that gets called by the Communication Management software in case the service availability changes. It takes as input parameter a handle container containing

See [\[SWS\\_CM\\_00304\]](#page-83-1) for the type definition of ServiceHandleContainer.

Event handling on receiver side is based on queued communication with configurable caches. Beside the cache size, the Communication Management requests the update policy of the application local cache for the specific event when subscribing to a specific

**[SWS\_CM\_00300] Event Cache Update Policy** d The Communication Management shall provide an enumeration EventCacheUpdatePolicy which defines the policy of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the event cache update. The following policies shall be supported:

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

ments.

HandleType specification.

<sup>1</sup> template <typename T>

<sup>1</sup> template <typename T> <sup>2</sup> using FindServiceHandler =

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

<sup>2</sup> using ServiceHandleContainer = std::vector<T>;

handles for all matching service instances.

<span id="page-83-0"></span>**8.1.2.2 Event Related Data Types**

<span id="page-83-3"></span>event by [\[SWS\\_CM\\_00141\]](#page-119-2).

84 of 181

<sup>3</sup> std::function<void(ServiceHandleContainer<T>)>;

<span id="page-83-2"></span>implementation itself must be provided by the proxy user.

• kLastN: With this policy, for each call of Update the new available events are added to the cache. If they do not fit into the cache, the least recently used entries

• kNewestN: With this policy, for each call of Update the cache gets cleared first and then filled with the new available events. Even if no event has arrived since

After the receiver subscribed to an event, the method GetCachedSamples as defined in [\[SWS\\_CM\\_00171\]](#page-119-4) is used to retrieve the *data samples* of that event. It returns a *Sample Container* containing *Sample Pointer*s to the data samples stored in the event

SamplePtr behaves as std::shared\_ptr but it may be implemented differently or with a subset of features. It also contains some an additional method

<span id="page-84-0"></span>**[SWS\_CM\_00306] Sample Pointer** d The Communication Management shall provide the definition of SamplePtr as a pointer to a data sample. The implementation is allowed to be changed by the Communication Management software provider. c

<span id="page-84-3"></span>**[SWS\_CM\_90432] Functionality of Sample Pointer** d SamplePtr shall have behav-

<span id="page-84-2"></span>**[SWS\_CM\_90420] E2ECheckStatus of a sample** d The SamplePtr shall provide the access to the E2ECheckStatus of each sample by means of the method

**[SWS\_CM\_00307] Sample Container** d The Communication Management shall provide the definition of SampleContainer. The container holds a list of pointers to data samples and is received via event communication. The assigned data type is allowed to be changed by the Communication Management software provider, but must adhere to the *general container requirements* according to table 96 of section 23.2.1 and the *sequence container requirements* according to table 100 of section 23.2.3 of [\[14\]](#page-6-15). A

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

are discarded first.

c*[\(RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00203\)](#page-12-2)*

E2ECheckStatus of the referred sample.

ior of the standard C++ std::shared\_ptr. c*()*

<sup>1</sup> ara::e2e::state\_machine::CheckStatus GetE2ECheckStatus();

std::vector for example fulfills these requirements.

<sup>2</sup> using SampleContainer = std::vector<T>;

c*[\(RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00203\)](#page-12-2)*

*[\(RS\\_CM\\_00202,](#page-12-1) [RS\\_CM\\_00203\)](#page-12-2)*

GetE2ECheckStatus:

<span id="page-84-1"></span>c*[\(RS\\_E2E\\_08534\)](#page-16-2)*

<sup>1</sup> template <typename T>

85 of 181

<sup>2</sup> kLastN, <sup>3</sup> kNewestN

<sup>4</sup> };

2

the last call to Update, the cache gets cleared.

cache. A *Sample Pointer* is an alias for an event data type pointer.

<sup>1</sup> enum class EventCacheUpdatePolicy : uint8\_t {

On the event provider side, it is possible to let the Communication Management allocate the memory for the storage of the data before sending it as defined in [\[SWS\\_CM\\_00163\]](#page-113-5). A *Sample Allocatee Pointer* is an alias for an event data type

<span id="page-85-2"></span>**[SWS\_CM\_00308] Sample Allocatee Pointer** d The Communication Management shall provide the definition of SampleAllocateePtr as a pointer to a data sample allocated by the Communication Management implementation. The implementation is

The event receiver can register an *Event Receive Handler* as a callback to get notified if new event data has arrived. The callback function itself is defined in the event consumer implementation; the *Event Receive Handler* type is just an general purpose function alias for the use in the method SetReceiveHandler as defined by

**[SWS\_CM\_00309] Event Receive Handler** d The Communication Management shall provide the definition of EventReceiveHandler as a function wrapper without parameters for the handler function that gets called by the Communication Management software in case new event data arrives for an event. The event receiver must provide

The symbolic name is set; for the alias it is recommended to use the C++ generalpurpose polymorphic function wrapper std::function, but this is not mandatory and

The event receiver can monitor the state of a service event subscription by requesting or getting a notification of the *Subscription State*, as the real process of subscription might happen at a later point in time than the return of the call to Subscribe. The *Subscription State* related ara::com API methods require the definitions of a *Subscription*

**[SWS\_CM\_00310] Subscription State** d The Communication Management shall provide an enumeration SubscriptionState which defines the subscription state of an

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

is allowed to be changed by the Communication Management software provider.

<span id="page-85-0"></span>*State* enumeration and a *Subscription State Changed Handler* function wrapper.

the function implementation which is not required to be re-entrant.

<sup>1</sup> using EventReceiveHandler = std::function<void()>;

<sup>1</sup> enum class SubscriptionState : uint8\_t {

<span id="page-85-1"></span>c*[\(RS\\_CM\\_00103,](#page-10-4) [RS\\_CM\\_00104\)](#page-10-5)*

allowed to be changed by the Communication Management software provider.

pointer used both for allocation and data sending.

<sup>2</sup> using SampleAllocateePtr = std::unique\_ptr<T>;

<sup>1</sup> template <typename T>

c*[\(RS\\_CM\\_00201\)](#page-11-0)*

<span id="page-85-3"></span>[\[SWS\\_CM\\_00181\]](#page-120-2).

c*[\(RS\\_CM\\_00203\)](#page-12-2)*

event.

86 of 181

<sup>5</sup> };

<sup>2</sup> kSubscribed, <sup>3</sup> kNotSubscribed, <sup>4</sup> kSubscriptionPending

**[SWS\_CM\_00311] Subscription State Changed Handler** d The Communication Management shall provide the definition of SubscriptionStateChangeHandler as a function wrapper for the handler function that gets called by the Communication

Service method invocation on provider side can be executed in different processing modes, where the *Method Call Processing Mode* is set as a parameter of the Ser-

<span id="page-86-2"></span>**[SWS\_CM\_00301] Method Call Processing Mode** d The Communication Management shall provide an enumeration MethodCallProcessingMode which defines the

The expected behavior of each processing mode is described in [\[SWS\\_CM\\_00198\]](#page-115-1).

The following section describes the Future and Promise class templates used in ara::com to provide and retrieve the results of method calls. Whenever there is a mention of a standard C++11 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is [\[14\]](#page-6-15). Whenever there is a mention of an experimental C++ item such as std::experimental::future::is\_ready, the implied source material is [\[15\]](#page-6-16).

Futures are technically referred to as "asynchronous return objects", and promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[14\]](#page-6-15), section 30.6.4. The description also applies to the shared state behind ara::com Future and Promise,

• ", as used by async when policy is launch::deferred" is removed from paragraph 2.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

Management software in case the subscription state of an event has changed.

<sup>1</sup> using SubscriptionStateChangeHandler = <sup>2</sup> std::function<void(SubscriptionState)>;

c*[\(RS\\_CM\\_00103,](#page-10-4) [RS\\_CM\\_00104\)](#page-10-5)*

<sup>2</sup> kPoll, <sup>3</sup> kEvent,

<sup>5</sup> };

<sup>4</sup> kEventSingleThread

<span id="page-86-1"></span>**8.1.2.4 Generic Data Types**

**8.1.2.4.1 Future and Promise**

with the following amendments:

87 of 181

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

<span id="page-86-0"></span>**8.1.2.3 Method Related Data Types**

viceSkeleton constructor defined by [\[SWS\\_CM\\_00130\]](#page-113-2).

processing modes for the service implementation side. <sup>1</sup> enum class MethodCallProcessingMode : uint8\_t {

• Paragraph 10, referring to "promise::set\_value\_at\_thread\_exit", is re-

<span id="page-87-0"></span>**[SWS\_CM\_00320] FutureStatus** d The Communication Management shall provide an enumeration FutureStatus which contains an operation status for timed wait

**Note:** The meaning of the values is the same as that of the corresponding ones in

**[SWS\_CM\_00321] Future Class Template** d The Communication Management shall provide a Future class template which provides a way to check and retrieve results of

const std::chrono::duration<Rep,Period>& timeout\_duration) const;

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

moved.

ready, timeout

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

method calls.

class Future {

~Future();

T get();

88 of 181

<span id="page-87-1"></span>std::future\_status.

template<typename T>

// Default constructor Future() noexcept; // Move constructor

Future(Future&&) noexcept;

// Move assignment operator

bool valid() const noexcept;

// Returns the result

void wait() const;

FutureStatus wait\_for(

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

// Wait until a specified absolute time. template <class Clock, class Duration>

const std::chrono::time\_point<Clock,Duration>& abs\_time) const;

auto then(F&& func) -> Future<decltype(func(std::move(\*this)))>;

// Set a continuation for when the shared state is ready.

<span id="page-88-0"></span>**[SWS\_CM\_00322] Future default constructor** d The Future constructor

<span id="page-88-1"></span>**[SWS\_CM\_00323] Future move constructor** d The Future constructor

<span id="page-88-2"></span>**[SWS\_CM\_00324] Future unwrapping constructor** d The Future constructor

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

// Return true only when the shared state is ready.

FutureStatus wait\_until(

template <typename F>

bool is\_ready() const;

c*[\(RS\\_CM\\_00214,](#page-15-4) [RS\\_CM\\_00215\)](#page-15-0)*

behaves as the std::future constructor

<sup>1</sup> Future(Future&&) noexcept;

<sup>1</sup> future(future&&) noexcept;

behaves as the std::future constructor

<sup>1</sup> Future(Future<Future<T>>&&) noexcept;

<sup>1</sup> future(future<future<R>>&&) noexcept;

<sup>1</sup> Future& operator=(Future&&) noexcept;

<sup>1</sup> future& operator=(future&& rhs) noexcept;

<span id="page-88-4"></span>**[SWS\_CM\_00326] Future::get** d The Future function

behaves as the std::future operator

behaves as the std::experimental::future constructor

<span id="page-88-3"></span>**[SWS\_CM\_00325] Move assignment operator** d The Future operator

<sup>1</sup> Future() noexcept;

<sup>1</sup> future() noexcept;

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

89 of 181

};

<sup>1</sup> T get();

<sup>1</sup> R get();

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

<span id="page-89-3"></span>*[\(RS\\_CM\\_00214\)](#page-15-4)*

90 of 181

<sup>1</sup> **void** wait() **const**;

<sup>1</sup> **void** wait() **const**;

<sup>2</sup> FutureStatus wait\_for(

<sup>2</sup> future\_status wait\_for(

<sup>2</sup> FutureStatus wait\_until(

behaves as the std::future function

<sup>2</sup> future\_status wait\_until(

behaves as the std::future function

behaves as the std::future function

<sup>1</sup> bool valid() **const** noexcept;

behaves as the std::future function <sup>1</sup> bool valid() **const** noexcept;

Behaves as the std::future function

<sup>1</sup> template< class Rep, class Period >

<sup>1</sup> template <class Rep, class Period>

<sup>1</sup> template <class Clock, class Duration>

<sup>1</sup> template <class Clock, class Duration>

<span id="page-89-0"></span>**[SWS\_CM\_00327] Future::valid** d The Future function

<span id="page-89-1"></span>**[SWS\_CM\_00328] Future::wait** d The Future function

<span id="page-89-2"></span>**[SWS\_CM\_00329] Future::wait\_for** d The Future function

<sup>3</sup> **const** chrono::duration<Rep, Period>& rel\_time) **const**;

**[SWS\_CM\_00330] Future::wait\_until** d The Future function

but using FutureStatus instead of std::future\_status.

<sup>3</sup> **const** std::chrono::duration<Rep,Period>& timeout\_duration) **const**;

**Note:** The value std::future\_status::deferred has no correpondent. c

<sup>3</sup> **const** std::chrono::time\_point<Clock,Duration>& abs\_time) **const**;

<sup>3</sup> **const** chrono::time\_point<Clock, Duration>& abs\_time) **const**;

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

but using FutureStatus instead of std::future\_status.

**[SWS\_CM\_00331] Future::then** d The Future function

behaves as the std::experimental::future function

but without performing *implicit unwrapping*. c*[\(RS\\_CM\\_00215\)](#page-15-0)*

behaves as the std::experimental::future function

<span id="page-90-0"></span>**[SWS\_CM\_00332] Future::is\_ready** d The Future function

<span id="page-90-2"></span>*[\(RS\\_CM\\_00214\)](#page-15-4)*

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

91 of 181

c*[\(RS\\_CM\\_00214\)](#page-15-4)*

<sup>2</sup> <<see below>> then(F&& func);

**Note:** The value std::future\_status::deferred has no correpondent. c

<span id="page-90-1"></span>**[SWS\_CM\_00340] Promise Class Template** d The Communication Management shall provide a Promise class template which provides a way to set a value or ex-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>2</sup> **auto** then(F&& func) -> Future<decltype(func(std::move(\*this)))>;

// Store a value in the shared state.

// Set a handler to be called, upon future destruction. void set\_future\_dtor\_handler(std::function<void> handler);

<span id="page-91-0"></span>**[SWS\_CM\_00341] Promise default constructor** d The Promise constructor

<span id="page-91-1"></span>**[SWS\_CM\_00342] Promise move constructor** d The Promise constructor

<span id="page-91-2"></span>**[SWS\_CM\_00343] Promise move assignment operator** d The Promise operator

Note: the promise::swap function the explanation in the standard refers to has no correspondent for Promise, but the standard function's behaviour is considered. c

but returning a Future instead of an std::future. c*[\(RS\\_CM\\_00214,](#page-15-4)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

void set\_value(const T& value);

behaves as the std::promise constructor

void set\_value(T&& value);

c*[\(RS\\_CM\\_00214,](#page-15-4) [RS\\_CM\\_00215\)](#page-15-0)*

c*[\(RS\\_CM\\_00214,](#page-15-4) [RS\\_CM\\_00215\)](#page-15-0)*

<sup>1</sup> Promise(Promise&&) noexcept;

<sup>1</sup> promise(promise&&) noexcept;

behaves as the std::promise operator

c*[\(RS\\_CM\\_00214,](#page-15-4) [RS\\_CM\\_00215\)](#page-15-0)*

<span id="page-91-3"></span>*[\(RS\\_CM\\_00214,](#page-15-4) [RS\\_CM\\_00215\)](#page-15-0)*

<sup>1</sup> Future<T> get\_future();

<sup>1</sup> future<R> get\_future();

*[RS\\_CM\\_00215\)](#page-15-0)*

92 of 181

behaves as the std::promise function

<sup>1</sup> **void** set\_value(**const** T& value);

behaves as the std::promise constructor

<sup>1</sup> Promise& operator=(Promise&&) noexcept;

<sup>1</sup> promise& operator=(promise&& rhs) noexcept;

**[SWS\_CM\_00344] Promise::get\_future** d The Promise function

<span id="page-91-4"></span>**[SWS\_CM\_00345] Promise::set\_value** d The Promise function

<sup>1</sup> Promise();

<sup>1</sup> promise();

};

behaves as the std::promise function

c*[\(RS\\_CM\\_00214,](#page-15-4) [RS\\_CM\\_00215\)](#page-15-0)*

<sup>1</sup> **void** set\_value(T&& value);

c*[\(RS\\_CM\\_00214,](#page-15-4) [RS\\_CM\\_00215\)](#page-15-0)*

c*[\(RS\\_CM\\_00214,](#page-15-4) [RS\\_CM\\_00215\)](#page-15-0)*

Promise's shared state.

<span id="page-92-4"></span>**8.1.2.4.2 Optional Data Types**

*[RS\\_CM\\_00215\)](#page-15-0)*

93 of 181

behaves as the std::promise function <sup>1</sup> **void** promise::set\_value(R&& r);

behaves as the std::promise function

Promise function

tion

<sup>1</sup> **void** promise::set\_value(**const** R& r);

<sup>1</sup> **void** set\_exception(std::exception\_ptr p);

Item std::optional, the implied source material is [\[16\]](#page-6-17).

[plementationDataType](#page-144-0) without using std::optional.

set the availability of optional record elements.

<sup>1</sup> **void** set\_exception(exception\_ptr p);

<span id="page-92-1"></span>**[SWS\_CM\_00346] Promise::set\_value, forwarding reference version** d The

<span id="page-92-3"></span>**[SWS\_CM\_00348] Promise::set\_future\_dtor\_handler** d The Promise func-

sets a handler to be called upon destruction of the Future associated with the

Note: the destruction of the associated Future implies the value or exception set by the Promise cannot be received from that point on. c*[\(RS\\_CM\\_00214,](#page-15-4)*

The following section describes the Optional class template ara::com::Optional used in ara::com to provide access to optional record elements of a [Structure Im](#page-97-0)[plementation Data Type](#page-97-0). Whenever there is a mention of the standard C++17

The class template std::optional manages optional record elements, i.e. values that may or may not be present. Every instance of an optional record element either con-

**Note:** Mandatory record elements are declared directly with the corresponding [Im-](#page-144-0)

<span id="page-92-0"></span>**[SWS\_CM\_01033] Optional Class Template** d The Communication Management shall at least provide an Optional class template which provides a way to check and

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tains a value or does not. The existence can be evaluated during runtime.

<span id="page-92-2"></span>**[SWS\_CM\_00347] Promise::set\_exception** d The Promise function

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

94 of 181

};

// Overload bool operator

c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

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

<span id="page-93-0"></span>**[SWS\_CM\_01034] Optional default constructor** d The Optional constructor

<span id="page-93-1"></span>**[SWS\_CM\_01035] Optional move constructor** d The Optional move constructor

<span id="page-93-2"></span>**[SWS\_CM\_01036] Optional copy constructor** d The Optional copy constructor

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

// Move assignment operator

<sup>1</sup> Optional( **const** Optional& );

c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

behaves as the std::optional destructor

<sup>1</sup> Optional& operator=(Optional&&) noexcept;

<sup>1</sup> Optional& operator=(**const** Optional&);

behaves as the std::optional move assignment operator <sup>1</sup> constexpr optional( optional&& other ) noexcept

behaves as the std::optional default copy assignment operator

If \*this contains a value, returns a reference to the contained value.

<sup>1</sup> optional& operator=( **const** optional& other );

c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

function to get contained value

<sup>1</sup> T& value();

<span id="page-94-4"></span>*[RS\\_SOMEIP\\_00050\)](#page-19-4)*

95 of 181

<sup>1</sup> bool has\_value();

*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

default copy assignment operator

<sup>1</sup> ~Optional();

<sup>1</sup> ~optional();

assignment operator

behaves as the std::optional copy constructor

<sup>1</sup> constexpr optional( **const** optional& other );

<span id="page-94-0"></span>**[SWS\_CM\_01037] Optional destructor** d The Optional destructor

<span id="page-94-1"></span>**[SWS\_CM\_01038] Optional move assignment operator** d The Optional move

<span id="page-94-2"></span>**[SWS\_CM\_01039] Optional default copy assignment operator** d The Optional

<span id="page-94-3"></span>**[SWS\_CM\_01040] Optional function to get contained value** d The Optional

Otherwise, throws a std::bad\_optional\_access exception. c*[\(RS\\_CM\\_00205,](#page-13-0)*

**[SWS\_CM\_01041] Optional function to check availability of contained value** d

true if \*this contains a value, false if \*this does not contain a value. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The Optional checker function to check the availability of the contained value

<span id="page-94-5"></span>**[SWS\_CM\_01042] Optional bool operator** d The Optional bool operator

true if \*this contains a value, false if \*this does not contain a value. c

If \*this contains a value, destroy that value as if by value().T::~T(). Otherwise,

\*this does not contain a value after this call. c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

The data types described in the previous chapters are derived from the ara::com API design and as an integral part of the API, they explicitly need to exist to make use of

In contrast to this, the types described in this chapter will exist only if there is a related [AutosarDataType](#page-130-3) configured by the user, i.e. they are fully dependent to the data type related input configuration. These data types are intended to be used for the definition of the "payload" of events, operations, fields, and exceptions but also for the implementation of the ara::com API and the functionality of the Adaptive Applications.

The parameters used in the event, method signatures, and exceptions of the ara::com API are depending on the design of the service. So they are usually generated based on the [DataPrototype](#page-137-0)s of the [ServiceInterface](#page-155-0) description. Their mapping to

The AUTOSAR Meta Model defines the [AutosarDataPrototype](#page-130-5) which can be typed by an [ApplicationDataType](#page-127-0) or an [ImplementationDataType](#page-144-0), but the Communication Management maps only [ImplementationDataType](#page-144-0)s to C++ data types. Therefore it is required in the input configuration that every [ApplicationDataType](#page-127-0) used for the typing of a [DataPrototype](#page-137-0) is mapped by a [DataTypeMap](#page-137-1) to an [Im-](#page-144-0)

The [PortInterfaceToDataTypeMapping](#page-150-2) associates a particular [ServiceIn](#page-155-0)[terface](#page-155-0) with a [DataTypeMappingSet](#page-138-1) and defines thus the applicable

**[SWS\_CM\_00423] Data Type Mapping** d The ara::com generator shall reject input configurations containing a [AutosarDataPrototype](#page-130-5) which is typed by an [ApplicationDataType](#page-127-0), but not mapped to an [ImplementationDataType](#page-144-0). c

The *Common Types Header File* as defined in [\[SWS\\_CM\\_01012\]](#page-77-1) includes the type declarations derived from the [ImplementationDataType](#page-144-0)s of the *AUTOSAR Adap-*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**[SWS\_CM\_01043] Optional reset function** d The Optional reset function

<sup>1</sup> operator bool();

<sup>1</sup> **void** reset();

there are no effects.

ara::com API.

<span id="page-95-1"></span>*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

<span id="page-95-0"></span>**8.1.2.5 Communication Payload Data Types**

C++ data types is described in following.

[plementationDataType](#page-144-0).

<span id="page-95-2"></span>[DataTypeMap](#page-137-1)s.

*[\(RS\\_CM\\_00211\)](#page-13-1)*

96 of 181

*tive Platform* meta-model classes, depending on the values of the attributes [type-](#page-145-0)

**[SWS\_CM\_00421] Provide data type definitions** d The ara::com generator shall provide the corresponding data type definition if the value of attribute [typeEmitter](#page-145-0) is either NOT defined or set to "ARA\_COM" and shall silently not generate the data type

<span id="page-96-2"></span>**[SWS\_CM\_00422] Reject data type definitions** d The ara::com generator shall reject configurations where [\[SWS\\_CM\\_00421\]](#page-96-1) is satisfied, but the [Implementation-](#page-144-0)[DataType](#page-144-0) directly references a [SwBaseType](#page-166-5) without defined [nativeDeclaration](#page-132-1).

The redeclaration of C++ types due to the multiple descriptions of equivalent Implementation Data Types in the [ServiceInterface](#page-155-0) description shall be avoided.

<span id="page-96-0"></span>**[SWS\_CM\_00411] Avoid Data Type redeclaration** d If there is defined more than one data type with equal [Implementation Data Type symbol](#page-98-3)s which are referring to compatible [ImplementationDataType](#page-144-0)s with identical [Implementation Data](#page-98-3) [Type symbol](#page-98-3)s, there shall exist only once the corresponding type declaration as de-

The available meta-model classes are described in detail in the AUTOSAR Manifest Specification [\[4\]](#page-6-5) and allow to use most of the data types of the *AUTOSAR Classic Platform* like primitive values and structures. Additionally there are *AUTOSAR Adaptive*

The type model [ImplementationDataType](#page-144-0) is able to express following kinds of data

A Primitive Implementation Data Type is classified either by the [category](#page-143-0) attribute set to VALUE and that it directly refers to a [SwBaseType](#page-166-5) in the role [baseType](#page-167-0) of its [SwDataDefProps](#page-167-1); or by a [Redefinition Implementation Data Type](#page-97-5),

— AUTOSAR CONFIDENTIAL —

<span id="page-96-3"></span>Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

definition if [typeEmitter](#page-145-0) is set to anything else. c*[\(RS\\_CM\\_00211\)](#page-13-1)*

scribed in the following sub chapters. c*[\(RS\\_CM\\_00211\)](#page-13-1)*

*Platform* specific data types available, like string, vector and map.

**8.1.2.5.1 Classification of Implementation Data Types**

• [Primitive Implementation Data Type](#page-96-3)

• [Structure Implementation Data Type](#page-97-0)

• [Associative Map Implementation Data Type](#page-97-4)

• [Redefinition Implementation Data Type](#page-97-5)

• [Array Implementation Data Type](#page-97-1)

• [String Implementation Data Type](#page-97-2)

• [Vector Implementation Data Type](#page-97-3)

• [Enumeration Data Type](#page-97-6)

<span id="page-96-1"></span>[Emitter](#page-145-0) and [nativeDeclaration](#page-132-1).

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

types:

97 of 181

which, after all type references have been resolved, boils down to an [Implementa-](#page-144-0)

<span id="page-97-1"></span>An Array Implementation Data Type is classified by the [category](#page-143-0) attribute set to ARRAY and that it defines [ImplementationDataTypeElement](#page-145-1)s for each dimension of the array. The [arraySize](#page-145-2) specifies the number of array elements of the

<span id="page-97-0"></span>A Structure Implementation Data Type is classified by the [category](#page-143-0) attribute of the [ImplementationDataType](#page-144-0) set to STRUCTURE and that it has [Imple](#page-145-1)[mentationDataTypeElement](#page-145-1)s. Each [ImplementationDataTypeElement](#page-145-1) itself

<span id="page-97-2"></span>A String Implementation Data Type is classified by the [category](#page-143-0) attribute of

<span id="page-97-3"></span>A Vector Implementation Data Type is classified by the [category](#page-143-0) attribute of the [ImplementationDataType](#page-144-0) set to VECTOR and that it has one [Implementa](#page-145-1)[tionDataTypeElement](#page-145-1). The [ImplementationDataTypeElement](#page-145-1) itself can be

<span id="page-97-4"></span>An Associative Map Implementation Data Type is classified by the [cate](#page-143-0)[gory](#page-143-0) attribute of the [ImplementationDataType](#page-144-0) set to ASSOCIATIVE\_MAP and that

<span id="page-97-5"></span>A Redefinition Implementation Data Type is classified by the [category](#page-143-0) attribute of the referring [ImplementationDataType](#page-144-0) set to TYPE\_REFERENCE and that it refers to an [ImplementationDataType](#page-144-0) in the role [implementationDataType](#page-168-0)

An Enumeration Data Type is classified by a [Primitive Implementation](#page-96-3) [Data Type](#page-96-3) or [ApplicationPrimitiveDataType](#page-128-3) having a [SwDataDefProps](#page-167-1) ref-

• and has a [CompuScales](#page-137-2) container located in the [compuInternalToPhys](#page-135-1) con-

• and the [CompuScales](#page-137-2) container has [CompuScale](#page-136-0)s in role [compuScale](#page-137-3) with point ranges only (i. e. lower and upper limit of a [CompuScale](#page-136-0) are identical).

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For more details, see chapter 3.3.3.1 of AUTOSAR Manifest Specification [\[4\]](#page-6-5).

For more details, see chapter 3.3.3.2 of AUTOSAR Manifest Specification [\[4\]](#page-6-5).

For more details, see chapter 3.3.3.3 of AUTOSAR Manifest Specification [\[4\]](#page-6-5).

[tionDataType](#page-144-0) of [category](#page-143-0) VALUE.

can be one of the listed kinds again.

one of the listed kinds again.

of its [SwDataDefProps](#page-167-1).

tainer,

98 of 181

the [ImplementationDataType](#page-144-0) set to STRING.

it has two [ImplementationDataTypeElement](#page-145-1)s.

erencing a [CompuMethod](#page-135-0), where the [CompuMethod](#page-135-0) has:

<span id="page-97-6"></span>• the [category](#page-143-0) attribute set to TEXTTABLE,

dimension.

**8.1.2.5.2 Naming of Implementation Data Types**

**8.1.2.5.3 Primitive Implementation Data Type**

<span id="page-98-2"></span>[Type](#page-131-2) has a [nativeDeclaration](#page-132-1) attribute.

using <name> = <nativeDeclaration>;

<span id="page-98-4"></span>**8.1.2.5.4 Array Implementation Data Type**

having a member size() that provides the size of the array.

An array definition is based on the following information:

[mentation Data Type](#page-96-3),

<span id="page-98-0"></span>[tionDataType](#page-144-0).

<span id="page-98-1"></span>*[\(RS\\_CM\\_00211\)](#page-13-1)*

type declaration as:

[BaseType](#page-131-2).

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

where:

99 of 181

<span id="page-98-3"></span>The data type name is defined by the Implementation Data Type symbol, which is either the [shortName](#page-151-3) or the value of the [symbol](#page-146-1) attribute of the [Implementa-](#page-144-0)

**[SWS\_CM\_00400] Naming of data types by short name** d The [Implementa](#page-98-3)[tion Data Type symbol](#page-98-3) shall be the [shortName](#page-151-3) of the [Implementation-](#page-144-0)[DataType](#page-144-0) if no [symbol](#page-146-1) attribute for this [ImplementationDataType](#page-144-0) is defined. c

**[SWS\_CM\_00401] Naming of data types by symbol** d The [Implementation Da](#page-98-3)[ta Type symbol](#page-98-3) shall be the value of the [SymbolProps](#page-172-1).[symbol](#page-146-1) attribute of the [ImplementationDataType](#page-144-0) if the [symbol](#page-146-1) attribute is defined. c*[\(RS\\_CM\\_00211\)](#page-13-1)*

The Communication Management declares C++ types for all [Primitive Implemen](#page-96-3)[tation Data Type](#page-96-3)s defined in the [ServiceInterface](#page-155-0) where the referred [Base-](#page-131-2)

**[SWS\_CM\_00402] Primitive Data Type** d For each [Primitive Implementation](#page-96-3) [Data Type](#page-96-3) with a [nativeDeclaration](#page-132-1) attribute, there shall exist the corresponding

**<name>** is the [Implementation Data Type symbol](#page-98-3) of the [Primitive Imple-](#page-96-3)

**<nativeDeclaration>** is the [nativeDeclaration](#page-132-1) attribute of the referred

The Communication Management declares C++ types for all [Array Implementa](#page-97-1)[tion Data Type](#page-97-1)s defined in the [ServiceInterface](#page-155-0). In AUTOSAR Adaptive Platform, the C++ binding of an [Array Implementation Data Type](#page-97-1) could either be implemented as a C-style array or as an std::array. It was chosen to implement it as an std::array, because it avoids several limitations of the C-style arrays, e.g. by

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• the array type,

<span id="page-99-0"></span>[tation Data Type](#page-97-1).

[tation Data Type](#page-97-1),

[Data Type](#page-97-1),

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

100 of 181

declaration as:

where:

• the number of dimensions,

applies for the definition of the data type.

• the number of elements for each dimension.

using <name> = std::array<<element>, <size>>;

<span id="page-99-1"></span>by just nesting more [ImplementationDataTypeElement](#page-145-1)s.

An [Array Implementation Data Type](#page-97-1) can have one or multiple dimensions. In the context of the definitions given in this chapter, the term *dimension* is not related to the real physical dimensions in the memory, but to the ostensible dimensions visible directly at the declaration of the data type. This means, that e.g. even if an [Ar](#page-97-1)[ray Implementation Data Type](#page-97-1) holds elements of [Structure Implementa](#page-97-0)[tion Data Type](#page-97-0) which itself has array or vector elements, the term *one-dimensional*

A *one-dimensional* [Array Implementation Data Type](#page-97-1) aggregates one [Imple](#page-145-1)[mentationDataTypeElement](#page-145-1) which itself is not defined as an [Array Implemen-](#page-97-1)

**[SWS\_CM\_00403] Array Data Type with one dimension** d For each [Array Imple](#page-97-1)[mentation Data Type](#page-97-1) with one dimension, there shall exist the corresponding type

**<name>** is the [Implementation Data Type symbol](#page-98-3) of the [Array Implemen-](#page-97-1)

**<element>** is the array element specification. It is defined by the [Implementa-](#page-145-1)

A *multidimensional* [Array Implementation Data Type](#page-97-1) aggregates one [Imple](#page-145-1)[mentationDataTypeElement](#page-145-1) which itself is defined as an [Array Implemen](#page-97-1)[tation Data Type](#page-97-1). This means, that the [ImplementationDataTypeElemen](#page-145-1)[t](#page-145-1) defined as <element> according to [\[SWS\\_CM\\_00403\]](#page-99-0) is again categorized as a [Array Implementation Data Type](#page-97-1) and aggregates one further [Implementa](#page-145-1)[tionDataTypeElement](#page-145-1). This definition describes a *two-dimensional* [Array Im](#page-97-1)[plementation Data Type](#page-97-1); consequently a type with more dimensions is described

**[SWS\_CM\_00404] Array Data Type with more than one dimension** d For each [Ar](#page-97-1)[ray Implementation Data Type](#page-97-1) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_CM\\_00403\]](#page-99-0) as base where <element> has a nested std::array for each additional dimension. The total number of dimensions is equal to the number of nested [ImplementationDataTypeEle](#page-145-1)[ment](#page-145-1)s with [category](#page-143-0) ARRAY plus one for the top level [Array Implementation](#page-97-1)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**<size>** is the [arraySize](#page-145-2) of the Array's [ImplementationDataTypeElement](#page-145-1).

[tionDataTypeElement](#page-145-1) which is aggregated by the [Array Implementation](#page-97-1)

[Data Type](#page-97-1). The array element itself is specified by the innermost [Implementa](#page-145-1)[tionDataTypeElement](#page-145-1) with [category](#page-143-0) different from ARRAY. c*[\(RS\\_CM\\_00211\)](#page-13-1)*

Please note that [\[SWS\\_CM\\_00404\]](#page-99-1) leads to an std::array type definition where the <size> definitions for each dimension are ordered from the leaf to the root [Imple-](#page-145-1)

which is the same layout as the corresponding C-style array type definition where the <size> definitions for each dimension are ordered from the root to the leaf [Imple-](#page-145-1)

The Communication Management declares C++ types for all [Structure Implemen-](#page-97-0)

**[SWS\_CM\_00405] Structure Data Type** d For each [Structure Implementation](#page-97-0)

**<name>** is the [Implementation Data Type symbol](#page-98-3) of the [Structure Imple-](#page-97-0)

**<elements>** is the record element specification. For each record element defined

configuration. Sequent record elements are separated with a semicolon.

<span id="page-100-1"></span>**[SWS\_CM\_00413] Element specification typed by Base Type** d Record element

if the [ImplementationDataTypeElement](#page-145-1) has the [category](#page-143-0) attribute set to VALUE and if it refers to an [BaseType](#page-131-2). The meaning of the fields is identical to

<span id="page-100-2"></span>**[SWS\_CM\_00414] Element specification typed by Implementation Data Type** d

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

by one [ImplementationDataTypeElement](#page-145-1) one record element specification <elements> is defined. The record element specifications are ordered according the order of the related [ImplementationDataTypeElement](#page-145-1)s in the input

[mentationDataTypeElement](#page-145-1), like e.g.:

[mentationDataTypeElement](#page-145-1), like: <sup>1</sup> typedef uint16 My2DimArray[2][3];

**8.1.2.5.5 Structure Implementation Data Type**

using <name> = struct{<elements>};

[mentation Data Type](#page-97-0),

specifications <elements> shall exist as

<nativeDeclaration> <name>;

[\[SWS\\_CM\\_00402\]](#page-98-2). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

Record element specifications <elements> shall exist as

where:

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

<type> <name>;

101 of 181

<span id="page-100-0"></span>[tation Data Type](#page-97-0)s defined in the [ServiceInterface](#page-155-0).

[Data Type](#page-97-0), there shall exist the corresponding type declaration as:

<sup>1</sup> using My2DimArray = std::array<std::array<uint16, 3>, 2>;

if the [ImplementationDataTypeElement](#page-145-1) has the [category](#page-143-0) attribute set to TYPE\_REFERENCE and if it refers to an [ImplementationDataType](#page-144-0). <type> is the [Implementation Data Type symbol](#page-98-3) of the referred [Implementation-](#page-144-0)[DataType](#page-144-0) and <name> is the [shortName](#page-151-3) of the [ImplementationDataTypeEle-](#page-145-1)

<span id="page-101-0"></span>**[SWS\_CM\_00415] Element specification typed by Array** d Record element specifi-

if the [ImplementationDataTypeElement](#page-145-1) has the [category](#page-143-0) attribute set to ARRAY. The meaning of <element>, <size> and <name> is identical to

<span id="page-101-1"></span>**[SWS\_CM\_00416] Element specification typed by Structure** d Record elemen-

if the [ImplementationDataTypeElement](#page-145-1) has the [category](#page-143-0) attribute set to STRUCTURE. The meaning and order of the fields is identical to [\[SWS\\_CM\\_00405\]](#page-100-0).

<span id="page-101-4"></span>**[SWS\_CM\_00420] Element specification typed by String Data Type with [base-](#page-131-5)**

if the [ImplementationDataTypeElement](#page-145-1) has the [category](#page-143-0) attribute set to

<span id="page-101-5"></span>**[SWS\_CM\_00428] Element specification typed by String Data Type with [base-](#page-131-5)**

if the [ImplementationDataTypeElement](#page-145-1) has the [category](#page-143-0) attribute set to

<span id="page-101-2"></span>**[SWS\_CM\_00418] Element specification typed by Vector** d Record element speci-

if the [ImplementationDataTypeElement](#page-145-1) has the [category](#page-143-0) attribute set to VECTOR. The meaning of <element> and <name> is identical to [\[SWS\\_CM\\_00407\]](#page-103-0)

<span id="page-101-3"></span>**[SWS\_CM\_00419] Element specification typed by Map** d Record element specifica-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[ment](#page-145-1). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

cations <elements> shall exist as

std::array<<element>, <size>> <name>;

t specifications <elements> shall exist as

struct { <elements> } <name>;

std::string <name>;

std::u16string <name>;

fications <elements> shall exist as

std::vector<<element>> <name>;

tions <elements> shall exist as

102 of 181

and [\[SWS\\_CM\\_00408\]](#page-104-0). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

[\[SWS\\_CM\\_00403\]](#page-99-0) and [\[SWS\\_CM\\_00404\]](#page-99-1). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

Sequent elements are separated with a semicolon. c*[\(RS\\_CM\\_00211\)](#page-13-1)*

STRING and the [baseTypeSize](#page-131-5) is set to a value of 8.

STRING and the [baseTypeSize](#page-131-5) is set to a value of 16.

**[TypeSize](#page-131-5) of 8** d Record element specifications <elements> shall exist as

The meaning of <name> is identical to [\[SWS\\_CM\\_00406\]](#page-102-1). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

**[TypeSize](#page-131-5) of 16** d Record element specifications <elements> shall exist as

The meaning of <name> is identical to [\[SWS\\_CM\\_00427\]](#page-102-2). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

if the [ImplementationDataTypeElement](#page-145-1) has the [category](#page-143-0) attribute set to ASSOCIATIVE\_MAP. The meaning of <key>, <value> and <name> is identical to

<span id="page-102-0"></span>**[SWS\_CM\_01032] Accessing optional record elements inside a [Structure Im](#page-97-0)[plementation Data Type](#page-97-0) that are serialized with the Tag-Length-Value principle.** d For each record element inside a [Structure Implementation Data Type](#page-97-0) which is marked as optional according to [TPS\_MANI\_01083], [TPS\_MANI\_01085]

and [TPS\_MANI\_01084], there shall exist the corresponding type declaration as:

**<name>** is the shortName of the optional [ImplementationDataTypeElement](#page-145-1),

**ara::com::Optional** the template class is specified in [paragraph](#page-92-4) [8.1.2.4.2.](#page-92-4)

**<element datatype>** is the Implementation Data Type Symbol of the [Im-](#page-144-0)

The Communication Management declares C++ types for all [String Implementa](#page-97-2)[tion Data Type](#page-97-2)s defined in the [ServiceInterface](#page-155-0). In AUTOSAR Adaptive Platform, the C++ binding of a [String Implementation Data Type](#page-97-2) is implemented

<span id="page-102-1"></span>**[SWS\_CM\_00406] String Data Type with [baseTypeSize](#page-131-5) of 8** d For each [String](#page-97-2) [Implementation Data Type](#page-97-2) where the [baseTypeSize](#page-131-5) is set to a value of 8, there

where <name> is the [Implementation Data Type symbol](#page-98-3) of the [String Im-](#page-97-2)

<span id="page-102-2"></span>**[SWS\_CM\_00427] String Data Type with [baseTypeSize](#page-131-5) of 16** d For each [String](#page-97-2) [Implementation Data Type](#page-97-2) where the [baseTypeSize](#page-131-5) is set to a value of 16,

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[plementationDataType](#page-144-0) of the optional [ImplementationDataTypeEle-](#page-145-1)

ara::com::Optional<element datatype> <name>;

ara::com::Optional<bool> my\_bool;

std::map<<key>, <value>> <name>;

[\[SWS\\_CM\\_00409\]](#page-104-1). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

struct <struct name>{

struct my\_struct{

[ment](#page-145-1).

c*[\(RS\\_CM\\_00205,](#page-13-0) [RS\\_SOMEIP\\_00050\)](#page-19-4)*

**8.1.2.5.6 String Implementation Data Type**

by an std::string or by std::u16string.

shall exist the corresponding type declaration as:

[plementation Data Type](#page-97-2). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

there shall exist the corresponding type declaration as:

using <name> = std::string;

103 of 181

} e.g.

}

where:

where <name> is the [Implementation Data Type symbol](#page-98-3) of the [String Im-](#page-97-2)

The Communication Management declares C++ types for all [Vector Implementa](#page-97-3)[tion Data Type](#page-97-3)s defined in the [ServiceInterface](#page-155-0). In AUTOSAR Adaptive Platform, the C++ binding of a [Vector Implementation Data Type](#page-97-3) is always imple-

A [Vector Implementation Data Type](#page-97-3) can have one or multiple dimensions. In the context of the definitions given in this chapter, the term *dimension* is used with

A *one-dimensional* [Vector Implementation Data Type](#page-97-3) aggregates one [Im](#page-145-1)[plementationDataTypeElement](#page-145-1) which itself is not defined as an [Vector Imple-](#page-97-3)

**[SWS\_CM\_00407] Vector Data Type with one dimension** d For each [Vector Im](#page-97-3)[plementation Data Type](#page-97-3) having only one dimension, there shall exist the corre-

**<name>** is the [Implementation Data Type symbol](#page-98-3) of the [Vector Implemen-](#page-97-3)

**<element>** is the vector element specification. It is defined by the [Implementa-](#page-145-1)

For a *one-dimensional* [Vector Implementation Data Type](#page-97-3), as it is given as example for the definition of a *Linear Vector Data Type* in [\[4\]](#page-6-5), the corresponding type

A *multidimensional* [Vector Implementation Data Type](#page-97-3) aggregates one [Im](#page-145-1)[plementationDataTypeElement](#page-145-1) which itself is defined as an [Vector Imple-](#page-97-3)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

one of the data types allowed for the Adaptive Platform.

<sup>1</sup> using DynamicDataArrayImplLinear = std::vector<uint16>;

[tionDataTypeElement](#page-145-1) which is aggregated by the [Vector Implementa](#page-97-3)[tion Data Type](#page-97-3). The [ImplementationDataTypeElement](#page-145-1) itself can be

using <name> = std::u16string;

mented by an std::vector.

<span id="page-103-0"></span>[mentation Data Type](#page-97-3).

sponding type declaration as:

[tation Data Type](#page-97-3),

declaration would look like this:

where:

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

104 of 181

[plementation Data Type](#page-97-2). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

**8.1.2.5.7 Vector Implementation Data Type**

• the data type the vector consists of,

the same sense as described in chapter [8.1.2.5.4.](#page-98-4)

using <name> = std::vector<<element>>;

• the number of dimensions.

A vector definition is based on the following information:

[mentation Data Type](#page-97-3). This means, that the [ImplementationDataTypeEle](#page-145-1)[ment](#page-145-1) defined as <element> according to [\[SWS\\_CM\\_00407\]](#page-103-0) is again categorized as a [Vector Implementation Data Type](#page-97-3) and aggregates one further [Implementa](#page-145-1)[tionDataTypeElement](#page-145-1). This definition describes a *two-dimensional* [Vector Im](#page-97-3)[plementation Data Type](#page-97-3); consequently a type with more dimensions is described

**[SWS\_CM\_00408] Vector Data Type with more than one dimension** d For each [Vector Implementation Data Type](#page-97-3) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_CM\\_00407\]](#page-103-0) as base where <element> has a nested std::vector for each additional dimension. The total number of dimensions is equal to the number of nested [Implementation-](#page-145-1)[DataTypeElement](#page-145-1)s with [category](#page-143-0) VECTOR plus one for the top level [Vector Im](#page-97-3)[plementation Data Type](#page-97-3). The vector element itself is specified by the innermost [ImplementationDataTypeElement](#page-145-1) with [category](#page-143-0) different from VECTOR.

For a *two-dimensional* [Vector Implementation Data Type](#page-97-3), as it is given as example for the definition of a *Rectangular Vector Data Type* in [\[4\]](#page-6-5), the corresponding

For more details how to model [Vector Implementation Data Type](#page-97-3), see the

The Communication Management declares C++ types for all [Associative Map Im](#page-97-4)[plementation Data Type](#page-97-4)s defined in the [ServiceInterface](#page-155-0). In AUTOSAR Adaptive Platform, the C++ binding of a [Associative Map Implementation Da-](#page-97-4)

**[SWS\_CM\_00409] Associative Map Data Type** d For each [Associative Map Im](#page-97-4)[plementation Data Type](#page-97-4), there shall exist the corresponding type declaration as:

**<name>** is the [Implementation Data Type symbol](#page-98-3) of the [Associative Map](#page-97-4)

**<key>** is the map key type specification. It is defined by the first [Implementation-](#page-145-1)

— AUTOSAR CONFIDENTIAL —

[DataTypeElement](#page-145-1) which is aggregated by the [Associative Map Imple](#page-97-4)[mentation Data Type](#page-97-4). The [ImplementationDataTypeElement](#page-145-1) itself can be one of the data types allowed for the Adaptive Platform as long as the require-

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> using DynamicDataArrayImplRectangular = std::vector<std::vector<uint16>>;

chapter *Vector Data Type* of AUTOSAR Manifest Specification document [\[4\]](#page-6-5).

**8.1.2.5.8 Associative Map Implementation Data Type**

<span id="page-104-1"></span>[ta Type](#page-97-4) is always implemented by an std::map.

using <name> = std::map<<key>, <value>>;

[Implementation Data Type](#page-97-4),

<span id="page-104-0"></span>by just nesting more [ImplementationDataTypeElement](#page-145-1)s.

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

where:

105 of 181

type declaration would look like this:

ments on the key data type imposed by the std::map implementation (namely

[mentationDataTypeElement](#page-145-1) which is aggregated by the [Associative Map](#page-97-4) [Implementation Data Type](#page-97-4). The [ImplementationDataTypeElement](#page-145-1) it-

**<value>** is the mapped value type specification. It is defined by the second [Imple-](#page-145-1)

For a [Associative Map Implementation Data Type](#page-97-4) as it is given as example in chapter *Associative Map Data Type* of [\[4\]](#page-6-5), the corresponding type declaration would

For more details how to model [Associative Map Implementation Data Type](#page-97-4), see the chapter *Associative Map Data Type* of AUTOSAR Manifest Specification doc-

<span id="page-105-0"></span>**[SWS\_CM\_00410] Data Type redefinition** d For each [Redefinition Implemen](#page-97-5)[tation Data Type](#page-97-5) which is typed by an [ImplementationDataType](#page-144-0), there shall

**<name>** is the [Implementation Data Type symbol](#page-98-3) of the [Redefinition Im-](#page-97-5)

**<type>** is the [Implementation Data Type symbol](#page-98-3) of the referred [Implemen-](#page-144-0)

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an Enumeration is a first-class object and can take any of these enumerators

It is recommended that the underlying type of the enumeration should be explicitly defined to achieve both type safety and a fixed, well-defined size. Additionally, declaring enumerations as scoped enumeration classes avoids the need of unique enumerator

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

self can be one of the data types allowed for the Adaptive Platform.

the applicability of std::less<key>) are met.

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

<sup>1</sup> using MyMap = std::map<uint16, uint8>;

exist the corresponding type declaration as:

[plementation Data Type](#page-97-5),

**8.1.2.5.10 Enumeration Data Types**

using <name> = <type>;

[tationDataType](#page-144-0).

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

as a value.

names.

106 of 181

**8.1.2.5.9 Redefinition of Implementation Data Type**

look like this:

ument [\[4\]](#page-6-5).

where:

Therefore enumerations being both typed and scoped are used instead of classic C++ enumerations; the underlying type must be provided by the input configuration by defin-

**[SWS\_CM\_00424] Enumeration Data Type** d For each [Enumeration Data Type](#page-97-6) referenced by the [ServiceInterface](#page-155-0), there shall exist the corresponding type dec-

**<name>** is the [Implementation Data Type symbol](#page-98-3) of the [Primitive Imple-](#page-96-3)

**<type>** is the type of the [Primitive Implementation Data Type](#page-96-3), i.e. the

resolved, the [Primitive Implementation Data Type](#page-96-3) boils down to.

The enumerator names base on the CompuScale code symbolic name as defined

**[SWS\_CM\_00425] Definition of enumerators** d For each [CompuScale](#page-136-0) in the [Enu](#page-97-6)[meration Data Type](#page-97-6), there shall exist the corresponding enumeration nested in the

**<enumeratorLiteral>** is the name of the enumerator according to the following

1. the C++ compliant identifier specified by the [symbol](#page-136-1) attribute of [CompuS-](#page-136-0)

2. the string specified by the value of [vt](#page-135-2) element of the [CompuConst](#page-134-3) of the

3. the string specified by the value of [shortLabel](#page-136-2) attribute of [CompuScale](#page-136-0) if

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**<initializer>** is the [CompuScale](#page-136-0)'s point range used as enumerator initializer,

— AUTOSAR CONFIDENTIAL —

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_CM\\_00425\]](#page-106-1).

<span id="page-106-1"></span>in [TPS\_SWCT\_01569] of the AUTOSAR Software Component Template [\[17\]](#page-7-2).

[nativeDeclaration](#page-132-1) attribute of the directly referred [BaseType](#page-131-2) if this [na](#page-132-1)[tiveDeclaration](#page-132-1) exists, else the [Implementation Data Type symbol](#page-98-3) of the [ImplementationDataType](#page-144-0) where, after all type references have been

<span id="page-106-0"></span>ing an [Enumeration Data Type](#page-97-6).

enum class <name> : <type> {

[mentation Data Type](#page-96-3),

declaration defined by [\[SWS\\_CM\\_00425\]](#page-106-1) as:

<enumeratorLiteral> = <initializer><suffix>,

[cale](#page-136-0) if this attribute is available and not empty,

[CompuScale](#page-136-0) if the value is a valid C++ identifier,

the attribute is available and not empty.

rule (lower values indicate higher priority):

<enumerator-list>

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

where:

107 of 181

laration as:

};

where:

**<suffix>** shall be "U" if <type> of [\[SWS\\_CM\\_00425\]](#page-106-1) is an unsigned data type, or

<span id="page-107-3"></span>**[SWS\_CM\_00426] Reject incomplete [Enumeration Data Type](#page-97-6)s** d If the input configuration contains an [Enumeration Data Type](#page-97-6) and the name of an enumerator can not be determined according to [\[SWS\\_CM\\_00425\]](#page-106-1), the ara::com generator

The ara::com API make use of C++ exceptions to notify the user of the API about any errors occurred. ara::com API does hereby strictly follow [\[18,](#page-7-3) AUTOSAR CPP14 guidelines] regarding exception usage. I.e. there is a clean seperation of exception types into [Checked Exception](#page-107-5)s and [Unchecked Exception](#page-107-4)s, which ara::com API builds

<span id="page-107-4"></span>The latter ones (i.e., Unchecked Exceptions) can basically occur in *any* ara::com API call, are not formally modeled in the Manifest, and are fully implementation specific.

<span id="page-107-5"></span>The former ones (i.e., Checked Exceptions) can only occur in the context of a call of a service interface method, are formally modeled in the Manifest (as [Application-](#page-128-0)

The types described in this chapter are related to [Checked Exception](#page-107-5)s and the

There are two types of [Checked Exception](#page-107-5)s, which might be thrown in the course

**ServiceNotAvailableException:** This exception indicates that the Communica-

**ApplicationErrorException:** This exception serves as the base class for al-

service provider (skeleton) side and transported to the caller (proxy) side.

<span id="page-107-1"></span>**[SWS\_CM\_10352] Definition of ServiceNotAvailableException** d The ServiceNotAvailableException shall be a direct sub-class of std::exception. -

This definition of the ServiceNotAvailableException may be extended by the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> class ServiceNotAvailableException: public std::exception

<span id="page-107-2"></span>Communication Management software provider. c*[\(RS\\_CM\\_00102\)](#page-10-2)*

tion Management implementation detected during the processing of a method call, that the providing service instance has already stopped offering the service.

l kinds of exceptions related to the [ApplicationError](#page-128-0)s defined on meta-model level for a specific [ServiceInterface](#page-155-0). They are created at the application level

shall reject this input as an invalid configuration. c*[\(RS\\_CM\\_00211\)](#page-13-1)*

[Error](#page-128-0)s), and are fully covered by the AUTOSAR standard.

empty if it is a signed data type.

<span id="page-107-0"></span>**8.1.2.6 Error Exception Types**

corresponding [ApplicationError](#page-128-0)s.

of a service method call on the proxy side:

Thus the definition should look the following way:

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

upon.

<sup>2</sup> { <sup>3</sup> };

108 of 181

**[SWS\_CM\_10353] Use of ServiceNotAvailableException** d The ServiceNotAvailableException shall be thrown by the Communication Management implementation in case it detects during processing of a method call, that the providing

<span id="page-108-0"></span>**[SWS\_CM\_10354] Definition of ApplicationErrorException** d The ApplicationErrorException shall be a direct sub-class of std::exception which shall provide a pure virtual what method that shall be overridden by all derived classes.

service instance has already stopped offering the service. c*[\(RS\\_CM\\_00102\)](#page-10-2)*

<sup>4</sup> virtual **const char** \*what() **const** noexcept override = 0;

This definition of the ApplicationErrorException may be extended by the Com-

<span id="page-108-1"></span>**[SWS\_CM\_10355] Use of ApplicationErrorException** d The Application-ErrorException shall serve as a base class for all kinds of exceptions related to the [ApplicationError](#page-128-0)s defined on meta-model level for a specific [ServiceInter-](#page-155-0)

<span id="page-108-2"></span>**[SWS\_CM\_10356] Definition of sub-classes of ApplicationErrorException** d For each [ApplicationError](#page-128-0) composed by a [ServiceInterface](#page-155-0) in role [possi](#page-155-3)[bleError](#page-155-3), a dedicated direct sub-class of ApplicationErrorException shall be defined. Hereby the name of this subclass shall be the [shortName](#page-151-3) of the [Applica-](#page-128-0)

This sub-class shall override the what method in order to return a descriptive error

Additionally for every [ArgumentDataPrototype](#page-129-0) referenced by the [Application-](#page-128-0)[Error](#page-128-0) in role [errorContext](#page-128-1) the sub-class shall contain a dedicated getter method named get<ADP.SN> where <ADP.SN> is the [shortName](#page-151-3) of the [ArgumentDat](#page-129-0)[aPrototype](#page-129-0). The return type of this getter method shall be the [Implementa](#page-98-3)[tion Data Type symbol](#page-98-3) (<IDTS>) of the [ArgumentDataPrototype](#page-129-0) according to [\[SWS\\_CM\\_00401\]](#page-98-1) and [\[SWS\\_CM\\_00400\]](#page-98-0). - Thus the definition should look the

<sup>1</sup> class <ApplicationError.SN>: public ApplicationErrorException

<sup>5</sup> **const char** \*what() **const** noexcept final override;

<sup>6</sup> **const** <IDTS0>& get<ADP0.SN>() **const**;

<sup>4</sup> <ApplicationError.SN>(<IDTS0> <ADP0.SN>, <IDTS0> <ADP0.SN> [..]);

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>1</sup> class ApplicationErrorException: public std::exception

munication Management software provider. c*[\(RS\\_CM\\_00211\)](#page-13-1)*

Thus the definition should look the following way:

<sup>2</sup> {

<sup>5</sup> };

<sup>3</sup> public:

[face](#page-155-0). c*[\(RS\\_CM\\_00211\)](#page-13-1)*

[tionError](#page-128-0) (<AE.SN>).

following way:

<sup>3</sup> public:

<sup>2</sup> {

109 of 181

message containing the following information:

• the [shortName](#page-151-3) of the [ApplicationError](#page-128-0)

• the [errorCode](#page-128-2) of the [ApplicationError](#page-128-0)

• the fully qualified [shortName](#page-151-3) of the [ServiceInterface](#page-155-0)

<sup>7</sup> **const** <IDTS1>& get<ADP1.SN>() **const**;

<span id="page-109-0"></span>**8.1.2.7 E2E Related Data Types**

the check of a single sample:

wrong Data ID).

check).

<sup>2</sup> {

<sup>9</sup> };

<sup>3</sup> Ok,

<sup>4</sup> Repeated, <sup>5</sup> WrongSequence,

<sup>7</sup> NotAvailable, <sup>8</sup> NoNewData

c*[\(RS\\_E2E\\_08534\)](#page-16-2)*

<sup>6</sup> Error,

110 of 181

cation Management software provider. c*[\(RS\\_CM\\_00211\)](#page-13-1)*

• Repeated: sample has a repeated counter.

is used as the initialization value for the buffer.

received since the initialization).

Valid, then the sample(s) can be used.

<sup>1</sup> enum class CheckStatus : uint8\_t

This definition of the <ApplicationError.SN> may be extended by the Communi-

Some data types are used only in context of e2e-protected communication of events.

<span id="page-109-1"></span>**[SWS\_CM\_90421] ara::e2e:state\_machine::E2E check status** d The Communication Management shall provide an enumeration ara::e2e::state\_machine::CheckStatus which represents the results of

• Ok: OK: the checks of the sample in this cycle were successful (including counter

• WrongSequence: The checks of the sample in this cycle were successful, with the exception of counter jump, which changed more than the allowed delta.

• Error: Error not related to counters occurred (e.g. wrong crc, wrong length,

• NotAvailable: No value has been received yet (e.g. during initialization). This

• NoNewData: No new data is available (assuming a sample has already been

The E2E State is determined by checking a history of CheckStatuses.

<span id="page-109-2"></span>**[SWS\_CM\_90422] ara::e2e:state\_machine::State** d The Communication Management shall provide an enumeration ara::e2e:state\_machine::E2EState which represents in what state is the e2e check of the sample(s) of the event. If State is

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>8</sup> [..] <sup>9</sup> };

• Valid: Communication of the samples of this event functioning properly ac-

• Init: No data from the publisher is available since the initialization, sample(s)

• Invalid: Communication of the sample of this event not functioning properly,

<span id="page-110-0"></span>**[SWS\_CM\_90423] E2EResult** d The Communication Management shall provide a C++ class named ara::e2e::e2exf::Result which provides ara::e2e:state\_machine::State and

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• NoData: State before ara::e2e is initialized, sample cannot be used.

cording to e2e checks, sample(s) *can* be used.

The E2EResult is a class providing CheckStatus and State.

<sup>3</sup> e2e::state\_machine::CheckStatus GetCheckStatus() const noexcept;

ara::e2e::state\_machine::CheckStatus.

<sup>4</sup> e2e::state\_machine::State GetState() const noexcept;

cannot be used.

<sup>1</sup> enum class State : uint8\_t

<sup>2</sup> {

<sup>7</sup> };

<sup>3</sup> Valid, <sup>4</sup> NoData, <sup>5</sup> Init, <sup>6</sup> Invalid

c*[\(RS\\_E2E\\_08534\)](#page-16-2)*

<sup>1</sup> class E2EResult {

c*[\(RS\\_E2E\\_08534\)](#page-16-2)*

<sup>2</sup> public:

111 of 181

<sup>5</sup> };

sample(s) *cannot* be used.

The [ServiceInterface](#page-155-0) description is the input for the generation of the service API

The proxy and skeleton header files contain different classes representing the [Servi-](#page-155-0)

**[SWS\_CM\_00002] Service skeleton class** d The Communication Management shall provide the definition of a C++ class named <name>Skeleton in the service skeleton header file within the namespace defined by [\[SWS\\_CM\\_01006\]](#page-75-2), where <name> is the

<span id="page-111-4"></span>**[SWS\_CM\_00003] Service skeleton Event class** d For each [VariableDataPro](#page-174-5)[totype](#page-174-5) defined in the [ServiceInterface](#page-155-0) in the role [event](#page-155-1) the definition of a C++ class using the [shortName](#page-151-3) of the [VariableDataPrototype](#page-174-5) shall be provided in the service skeleton header file within the namespace defined by [\[SWS\\_CM\\_01009\]](#page-75-4).

<span id="page-111-5"></span>**[SWS\_CM\_00007] Service skeleton Field class** d For each [Field](#page-142-1) defined in the [ServiceInterface](#page-155-0) in the role [field](#page-155-2) the definition of a C++ class using the [short-](#page-151-3)[Name](#page-151-3) of the [Field](#page-142-1) shall be provided in the service skeleton header file within the

<span id="page-111-2"></span>**[SWS\_CM\_00004] Service proxy class** d The Communication Management shall provide the definition of a C++ class named <name>Proxy in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01007\]](#page-75-3), where <name> is the [Ser-](#page-155-0)

<span id="page-111-3"></span>**[SWS\_CM\_00005] Service proxy Event class** d For each [VariableDataProto](#page-174-5)[type](#page-174-5) defined in the [ServiceInterface](#page-155-0) in the role [event](#page-155-1) the definition of a C++

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-111-1"></span>[ceInterface](#page-155-0) itself and its elements [event](#page-155-1), [method](#page-155-4) and [field](#page-155-2).

<sup>1</sup> class <ServiceInterface.shortName>Skeleton {

<sup>1</sup> class <VariableDataPrototype.shortName> {

<sup>1</sup> class <ServiceInterface.shortName>Proxy {

namespace defined by [\[SWS\\_CM\\_01031\]](#page-76-1).

<sup>1</sup> class <Field.shortName> {

[viceInterface](#page-155-0).[shortName](#page-151-3).

<span id="page-111-0"></span>**8.1.3 API Reference**

header files content.

<sup>2</sup> ... <sup>3</sup> }

<sup>2</sup> ... <sup>3</sup> }

<sup>2</sup> ... <sup>3</sup> }

<sup>2</sup> ... <sup>3</sup> }

112 of 181

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00219\)](#page-15-5)*

c*[\(RS\\_CM\\_00201\)](#page-11-0)*

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

[ServiceInterface](#page-155-0).[shortName](#page-151-3).

class using the [shortName](#page-151-3) of the [VariableDataPrototype](#page-174-5) shall be provided in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01009\]](#page-75-4).

<span id="page-112-5"></span>**[SWS\_CM\_00006] Service proxy Method class** d For each [ClientServerOpera](#page-133-0)[tion](#page-133-0) defined in the [ServiceInterface](#page-155-0) in the role [method](#page-155-4) the definition of a C++ class using the [shortName](#page-151-3) of the [ClientServerOperation](#page-133-0) shall be provided in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01015\]](#page-76-0).

The following sub-chapters describe the content of the previously defined classes.

<span id="page-112-1"></span>**[SWS\_CM\_00101] Method to offer a service** d The Communication Management shall provide an OfferService method as part of the ServiceSkeleton class to

<span id="page-112-2"></span>**[SWS\_CM\_00102] Uniqueness of offered service** d The Communication Management shall check the offered service for uniqueness. If the same or another service with the same service ID and instance ID is already registered the Communication

**[SWS\_CM\_00103] Protocol where a service is offered** d When a new service is offered by the application the Communication Management shall check over which protocols this service shall be offered. This information is configured in the class of [Servi](#page-156-4)[ceInterfaceDeployment](#page-156-4) referencing the offered [ServiceInterface](#page-155-0) in the role [serviceInterface](#page-156-7). According of the type of the [ServiceInterfaceDeployment](#page-156-4) the Communication Management shall trigger the service offering over respective pro-

**[SWS\_CM\_00111] Method to stop offering a service** d The Communication Management shall provide a StopOfferService method as part of the ServiceSkeleton

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-112-3"></span>Management shall skip further processing. c*[\(RS\\_CM\\_00101\)](#page-10-1)*

<sup>1</sup> class <VariableDataPrototype.shortName> {

<sup>1</sup> class <ClientServerOperation.shortName> {

c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213\)](#page-14-1)*

<span id="page-112-0"></span>**8.1.3.1 Offer service**

offer a service to applications.

void OfferService();

<span id="page-112-4"></span>tocol. c*[\(RS\\_CM\\_00101\)](#page-10-1)*

c*[\(RS\\_CM\\_00105\)](#page-10-3)*

113 of 181

void StopOfferService();

class to stop offering services to applications.

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

<sup>2</sup> ... <sup>3</sup> }

<sup>2</sup> ... <sup>3</sup> }

c*[\(RS\\_CM\\_00103\)](#page-10-4)*

<span id="page-113-2"></span>**[SWS\_CM\_00130] Creation of service skeleton** d The Communication Management shall provide a constructor for each specific ServiceSkeleton class taking two ar-

• InstanceIdentifier: The identifier of a specific instance of a service, needed to distinguish different instances of exactly the same service in the system.

The identifier shall be unique, so using the same instance identifier for the cre-

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-86-2) for the type definition and

ation of more than one skeleton instance shall raise an exception.

ara::com::MethodCallProcessingMode::kEvent

is not allowed to do anything with the data after sending. c*[\(RS\\_CM\\_00201\)](#page-11-0)*

<span id="page-113-3"></span>**[SWS\_CM\_00161] Method to send a service event** d Inside the specific Event class belonging to the specific ServiceSkeleton class a Send method shall be provided to initiate sending the corresponding event .To support sending of events where the data is owned by the application and continuously updated and the data is explicitly created for sending the Send method shall be provided in two ways: One where the application is owner of the data and the Send method makes a copy for sending and one where Communication Management is responsible for the data and the application

<span id="page-113-4"></span>**[SWS\_CM\_00162] Send event where application is responsible for the data** d The Send method of the specific Event class where the application is responsible for the data and the Communication Management creates a copy for sending takes in the input parameter data the data to send and sends it to all subscribed applications. This version of the Send method shall be used whenever the application wants to work

<span id="page-113-5"></span>**[SWS\_CM\_00163] Send event where Communication Management is responsible for the data** d The Send method of the specific Event class where the Communication

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-113-0"></span>**8.1.3.2 Service skeleton creation**

See [\[SWS\\_CM\\_00302\]](#page-81-0) for the type definition.

[\[SWS\\_CM\\_00198\]](#page-115-1) for more details on the behavior.

ara::com::InstanceIdentifier instance, ara::com::MethodCallProcessingMode mode =

void Event::Send(const SampleType &data);

guments:

ServiceSkeleton(

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

<span id="page-113-1"></span>**8.1.3.3 Send event**

further with the data.

c*[\(RS\\_CM\\_00201\)](#page-11-0)*

114 of 181

);

Management is responsible for the data and the application is not allowed to access the data after sending takes in the input parameter data the data to send and sends it

Before sending the event the corresponding data has to be requested from the Communication Management and filled with the respective data. The data is requested by calling the Allocate method of the specific Event class. By calling the Send method

This version of the Send method shall be used whenever the data is created explicitly for sending and no further processing is happening afterward by the application itself.

See [\[SWS\\_CM\\_00308\]](#page-85-2) for the type definition of SampleAllocateePtr and ARA-

<span id="page-114-1"></span>**[SWS\_CM\_00191] Provision of method** d A pure virtual method shall be defined inside the specific ServiceSkeleton class for each provided method of the service. The name of this method and its parameters are derived from the signature of the pro-

The service method input parameters shall become input parameters of the respective

An Output type combining the possible output parameters and optional return values

The method shall return an ara::com::Future object wrapping the output parame-

A corresponding subclass providing implementations for the methods shall be created

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

void Event::Send(ara::com::SampleAllocateePtr <SampleType> data);

it is ensured that the data is freed by the Communication Management.

ComAPI explanatory document [\[1\]](#page-6-2) for more details on the behavior.

ara::com::SampleAllocateePtr <SampleType> Event::Allocate();

to all subscribed applications.

c*[\(RS\\_CM\\_00201\)](#page-11-0)*

vided service method.

ters and return values as result.

TypeOutputParameter1 output1; TypeOutputParameter2 output2;

TypeInputParameter1 input1, TypeInputParameter2 input2,

struct Method1Output {

TypeResult result;

...

... ) = 0;

115 of 181

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

}

<span id="page-114-0"></span>**8.1.3.4 Provide a service method**

method defined inside the ServiceSkeleton class.

shall be provided inside the ServiceSkeleton class.

to implement the methods of a respective ServiceSkeleton.

virtual ara::com::Future <Method1Output> Method1(

<span id="page-115-0"></span>**8.1.3.5 Processing of service methods**

The following processing modes shall be supported:

rently on provider side by using different threads.

in [\[SWS\\_CM\\_00199\]](#page-115-2).

This is the default mode.

providing the service method.

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

c*[\(RS\\_CM\\_00211\)](#page-13-1)*

116 of 181

mode is set to Polling.

<span id="page-115-1"></span>**[SWS\_CM\_00198] Set service method processing mode** d With the instantiation of a specific ServiceSkeleton class, the mode for processing service method invocations is set by providing an ara::com::MethodCallProcessingMode as a parameter of the constructor. The mode allows the implementation providing the service method to select how the incoming service method invocations are processed. The selection is valid for all the methods of the specific ServiceSkeleton instance. The

• **Polling** (enumeration element kPoll): Instead of calling a provided service method, the Communication Management software collects incoming service method invocations. The processing of each invocation is explicitly triggered by the implementation providing the service method using the mechanism defined

• **Event-driven, concurrent** (enumeration element kEvent): The Communication Management software activates the invoked service method when the invocation arrives. Consumer concurrent calls are allowed and will be processed concur-

• **Event-driven, sequential** (enumeration element kEventSingleThread): The Communication Management software activates the invoked service method when the invocation arrives. Consumer concurrent calls are allowed, but will not be processed concurrently on provider side, by instead executing them one after the other to avoid the need of synchronization mechanisms in the implementation

<span id="page-115-2"></span>**[SWS\_CM\_00199] Process Service method invocation** d Inside the specific ServiceSkeleton class, a ProcessNextMethodCall method shall be provided. This method allows the implementation providing the service method to trigger the execution of the next service consumer method call at a specific point of time if the processing

The method shall return an ara::com::Future object wrapping a bool parameter as return value. A returned value true indicates that there is at least one pending invocation, returning false indicates the opposite. Additionally, the returned ara::com::Future object allows to register a callback function which is invoked

<span id="page-115-3"></span>**[SWS\_CM\_10362] Raising checked exceptions for application errors** d Whenever on the skeleton side of a service method an [ApplicationError](#page-128-0) – according to the interface description in the Manifest – is detected, the sub-class of Application-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

when the next pending execution of a method request is finished.

ara::com::Future<bool> ProcessNextMethodCall();

data type representing the processing modes is defined by [\[SWS\\_CM\\_00301\]](#page-86-2).

ErrorException representing this [ApplicationError](#page-128-0) (see [\[SWS\\_CM\\_10356\]](#page-108-2)) simply shall be stored into the ara::com::Promise object, from which the ara::com::Future is returned to the caller. c*[\(RS\\_CM\\_00211,](#page-13-1) [RS\\_CM\\_00212,](#page-14-0)*

<span id="page-116-2"></span>**[SWS\_CM\_00114] Registering Getters** d Inside the specific Field class belonging to the specific ServiceSkeleton class a RegisterGetHandler method shall be provided to give the possibility to register a GetHandler. This GetHandler (if registered) shall be called by the implementation whenever the Communication Manage-

<span id="page-116-3"></span>**[SWS\_CM\_00115] Existence of RegisterGetHandler method** d The existence of RegisterGetHandler as part of the Field class shall be controlled by [Field](#page-142-1).[has-](#page-142-3)

<span id="page-116-4"></span>**[SWS\_CM\_00116] Registering Setters** d Inside the specific Field class belonging to the specific ServiceSkeleton class a RegisterSetHandler function shall be provided to give the possibility to register a SetHandler. This SetHandler (if registered) shall be called by the implementation whenever the Communication Manage-

const FieldType& value)> setHandler);

<span id="page-116-5"></span>**[SWS\_CM\_00117] Existence of the RegisterSetHandler method** d The existence of RegisterSetHandler as part of the Field class shall be controlled by [Field](#page-142-1).[has-](#page-142-4)

<span id="page-116-6"></span>**[SWS\_CM\_00119] Update Function** d Inside the specific Field class belonging to the specific ServiceSkeleton class an Update function shall be provided to initiate the transmission of updated field data to the subscribers. See [\[SWS\\_CM\\_00162\]](#page-113-4) for

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

std::function<ara::com::Future<FieldType>(

std::function<ara::com::Future<FieldType>(

the required behavior. The Update method shall look as follows:

void Field::Update(const FieldType &value);

)> getHandler);

*[RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00214\)](#page-15-4)*

ment receives a Get.

c*[\(RS\\_CM\\_00218\)](#page-15-2)*

void RegisterGetHandler(

[Getter](#page-142-3). c*[\(RS\\_CM\\_00218\)](#page-15-2)*

ment receives a Set.

c*[\(RS\\_CM\\_00218\)](#page-15-2)*

117 of 181

void RegisterSetHandler(

[Setter](#page-142-4). c*[\(RS\\_CM\\_00218\)](#page-15-2)*

<span id="page-116-0"></span>**8.1.3.6 Registering get handlers for fields**

<span id="page-116-1"></span>**8.1.3.7 Registering set handlers for fields**

<span id="page-117-4"></span>**[SWS\_CM\_00128] Ensuring the existence of valid Field values** d If a service containing a Field is offered, an [Unchecked Exception](#page-107-4) shall be raised, if Update()

<span id="page-117-5"></span>**[SWS\_CM\_00129] Ensuring existence of SetHandler** d Upon a call to OfferService() in a skeleton implementation for a given service, an [Unchecked Exception](#page-107-4) shall be raised, if for at least one contained Field having hasSetter = true no

<span id="page-117-1"></span>**[SWS\_CM\_00121] Method to find a service** d The Communication Management shall provide a FindService method as part of the ServiceProxy class to enable applications to find services. To support event-based and time-triggered systems the FindService method shall be provided in a handler registration and a immediately

<span id="page-117-2"></span>**[SWS\_CM\_00122] Find service with immediately returned request** d The Find-Service method of the ServiceProxy class with immediately returned request takes an instance ID qualifying the wanted instance of the service as optional input param-

As result a container containing handles for all matching service instances is returned.

static ara::com::ServiceHandleContainer<<ProxyClassName>::HandleType>

where <ProxyClassName> is the name of the ServiceProxy class as defined in

<span id="page-117-3"></span>**[SWS\_CM\_00123] Find service with handler registration** d The StartFindService method of the ServiceProxy class with handler registration takes as input parameters a FindServiceHandler, fitting for the corresponding ServiceProxy class which gets called upon detection of a matching service, and optionally an instance ID qualifying the wanted instance of the service. If no instance is spec-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For the definition of the types used in the StartFindService signature, see:

eter. If no instance is specified, any instance of the service matches.

FindService(ara::com::InstanceIdentifier instance =

• [\[SWS\\_CM\\_00304\]](#page-83-1) for ServiceHandleContainer,

• [\[SWS\\_CM\\_00302\]](#page-81-0) for InstanceIdentifier.

ara::com::InstanceIdentifier::Any);

has not been called yet and one or more of the following applies:

SetHandler has been registered yet. c*[\(RS\\_CM\\_00218\)](#page-15-2)*

returned request style. c*[\(RS\\_CM\\_00102\)](#page-10-2)*

[\[SWS\\_CM\\_00004\]](#page-111-2). c*[\(RS\\_CM\\_00102\)](#page-10-2)*

118 of 181

• [\[SWS\\_CM\\_00312\]](#page-82-0) for HandleType,

• hasGetter = true and a Getter has not yet been registered.

c*[\(RS\\_CM\\_00218\)](#page-15-2)*

c*[\(RS\\_CM\\_00218\)](#page-15-2)*

<span id="page-117-0"></span>**8.1.3.8 Find service**

• hasNotifier = true

ified any instance of the service matches. As result a FindServiceHandle for this search/find request is returned, which is needed to stop the service availability moni-

ara::com::FindServiceHandler<<ProxyClassName>::HandleType> handler,

where <ProxyClassName> is the name of the ServiceProxy class as defined in

<span id="page-118-1"></span>**[SWS\_CM\_00124] Find service handler behavior** d After calling the StartFind-Service method, the FindServiceHandler shall be called by the Communication Management software to receive the found services. By the first call, the FindServiceHandler shall receive the initially known matches, if there are any. In following, the FindServiceHandler shall be called every time a new matching service

**[SWS\_CM\_00125] Stop find service** d To stop receiving further notifications the ServiceProxy class shall provide a StopFindService method. The FindService-Handle returned by the FindService method with handler registration has to be

<span id="page-118-3"></span>**[SWS\_CM\_00131] Creation of service proxy** d The Communication Management shall provide a constructor for each specific ServiceProxy class taking a handle returned by any FindService method of the ServiceProxy class to get a valid

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

void StopFindService(ara::com::FindServiceHandle handle)

See [\[SWS\\_CM\\_00303\]](#page-81-1) for the type definition of FindServiceHandle.

ServiceProxy based on the handles returned by FindService.

See [\[SWS\\_CM\\_00312\]](#page-82-0) for the type definition of HandleType.

explicit ServiceProxy::ServiceProxy(HandleType &handle);

For the definition of the types used in the StartFindService signature, see:

toring and related firing of the given handler.

[\[SWS\\_CM\\_00004\]](#page-111-2). c*[\(RS\\_CM\\_00102\)](#page-10-2)*

<span id="page-118-2"></span>instance is found. c*[\(RS\\_CM\\_00102\)](#page-10-2)*

provided as input parameter.

<span id="page-118-0"></span>**8.1.3.9 Service proxy creation**

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

119 of 181

ara::com::InstanceIdentifier instance = ara::com::InstanceIdentifier::Any);

• [\[SWS\\_CM\\_00303\]](#page-81-1) for FindServiceHandle,

• [\[SWS\\_CM\\_00305\]](#page-83-2) for FindServiceHandler,

• [\[SWS\\_CM\\_00302\]](#page-81-0) for InstanceIdentifier.

• [\[SWS\\_CM\\_00312\]](#page-82-0) for HandleType,

static ara::com::FindServiceHandle StartFindService(

<span id="page-119-2"></span>**[SWS\_CM\_00141] Method to subscribe to a service event** d Inside the specific Event class belonging to the specific ServiceProxy class a Subscribe method shall be provided to start subscription of the corresponding event. As input parameters the policy regarding cache update and the cacheSize of the subscription needs to be specified. Possible event cache update policies are ara::com::EventCacheUpdatePolicy::kLastN and ara::com::EventCacheUpdatePolicy::kNewestN. With the last policy the cache always contains the last n received events. Where n is equal to the cacheSize.

See [\[SWS\\_CM\\_00300\]](#page-83-3) for the type definition of EventCacheUpdatePolicy and

**[SWS\_CM\_00151] Method to unsubscribe from a service event** d Inside the specific Event class belonging to the specific ServiceProxy class a Unsubscribe method

<span id="page-119-4"></span>**[SWS\_CM\_00171] Receive a service event using polling** d Inside the specific Event class belonging to the specific ServiceProxy class, an Update, a GetCachedSamples and a Cleanup method shall be provided to allow for polling of received events.

By calling the Update method the event cache is updated with the meanwhile received events. As input parameter the Update method allows to specify a FilterFunction

ara::com::FilterFunction<SampleType> filter = {});

will be a container containing the events stored in the event cache.

After updating the event cache via the Update method, the current data in the event cache can be retrieved by calling the GetCachedSamples method. The return value

const ara::com::SampleContainer<ara::com::SamplePtr<const SampleType>>

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For the definition of the types used in the GetCachedSamples signature, see:

shall be provided to allow for unsubscribing from previously subscribed events.

The cache will contain less events until n events have been received.

<span id="page-119-3"></span>ARAComAPI explanatory document [\[1\]](#page-6-2) for more details on the behavior.

ara::com::EventCacheUpdatePolicy policy,

<span id="page-119-0"></span>**8.1.3.10 Service event subscription**

void Event::Subscribe(

void Event::Unsubscribe();

to throw away received events.

&GetCachedSamples() const;

bool Event::Update(

120 of 181

<span id="page-119-1"></span>**8.1.3.11 Receive event using polling**

size\_t cacheSize

c*[\(RS\\_CM\\_00103\)](#page-10-4)*

c*[\(RS\\_CM\\_00104\)](#page-10-5)*

);

• [\[SWS\\_CM\\_00307\]](#page-84-1) for SampleContainer,

Finally the event cache can be cleaned-up after processing by calling the Cleanup method. The Cleanup method removes all events from the event cache if the selected caching policy is ara::com::EventCacheUpdatePolicy::kNewestN. Otherwise

For the e2e-protected events, after updating the event cache via the Update method, and before calling GetCachedSamples, the current E2EResult needs to be retrieved

<span id="page-120-4"></span>**[SWS\_CM\_90424] Provide E2E Result** d Inside the specific e2e-protected Events belonging to the specific ServiceProxy class, the method GetE2EResult shall be

<span id="page-120-1"></span>**[SWS\_CM\_00266] FilterFunction for incoming event filtering** d The FilterFunction takes as input the received event and decides whether to store or throw away the

<span id="page-120-2"></span>**[SWS\_CM\_00181] Enable service event trigger** d To enable that applications get triggered upon receiving of an event inside the specific Event class belonging to the specific ServiceProxy class a SetReceiveHandler method shall be provided to allow for specifying the function to call upon event arrival. Therefore, it takes as input

void Event::SetReceiveHandler(ara::com::EventReceiveHandler handler)

<span id="page-120-3"></span>The EventReceiveHandler constitutes a function without parameters and has to use the Update, Get, and Cleanup methods of the specific Event class to access the retrieved event data. See [\[SWS\\_CM\\_00309\]](#page-85-3) for its definition. c*[\(RS\\_CM\\_00203\)](#page-12-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

const ara::e2e::e2exf::Result GetE2EResult() const;

event. By returning true the event is stored for further processing.

using FilterFunction = std::function<bool(const S& sample)>

For the definition of the type returned by GetE2EResult signature, see:

• [\[SWS\\_CM\\_00306\]](#page-84-0) for SamplePtr.

calling the Cleanup method has no effect.

by calling the GetE2EResult method.

• [\[SWS\\_CM\\_90423\]](#page-110-0) for E2EResult

<span id="page-120-0"></span>**8.1.3.12 Receive event by getting triggered**

parameter handler a pointer to the respective function.

void Event::Cleanup()

c*[\(RS\\_CM\\_00202\)](#page-12-1)*

c*[\(RS\\_E2E\\_08534\)](#page-16-2)*

c*[\(RS\\_CM\\_00202\)](#page-12-1)*

121 of 181

template<typename S>

provided.

**[SWS\_CM\_00182] Event Receive Handler call serialization** d The Communication Management shall serialize calls to the registered EventReceiveHandler function

<span id="page-121-1"></span>**[SWS\_CM\_00183] Disable service event trigger** d To disable the triggering of the application upon receiving of an event inside the specific Event class belonging to the specific ServiceProxy class a UnsetReceiveHandler method shall be provided

<span id="page-121-2"></span>**[SWS\_CM\_00196] Initiate a method call** d The operator() shall be provided inside the specific Method class belonging to the specific ServiceProxy class to allow the

As input parameters, the operator() shall take the respective input parameters of

An Output type combining the possible output parameters and optional return values shall be provided inside the specific Method class belonging to the specific Service-

The operator() shall return an ara::com::Future object wrapping the output pa-

At the point of time when the caller calls the method, the Communication Management software does not know yet if the result shall be returned with synchronous or asynchronous behavior. Therefore the Communication Management software shall instantiate the ara::com::Future object to be returned to the caller, but shall not perform actions which lead to uncontrolled context switches from the caller point of

The method call according to [\[SWS\\_CM\\_00196\]](#page-121-2) will return immediately. The caller's selection of a synchronous or asynchronous behavior to get the method output is

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

view, e.g. an asynchronous event-style mechanism for a wait-on-event.

ara::com::Future<Method1::Output> Method1::operator()(

as it is not guaranteed that the callback function is re-entrant. c*[\(RS\\_CM\\_00203\)](#page-12-2)*

to allow for disabling of triggering the application.

void Event::UnsetReceiveHandler()

<span id="page-121-0"></span>**8.1.3.13 Call a service method**

call of a method provided by a server.

c*[\(RS\\_CM\\_00203\)](#page-12-2)*

the provided method.

rameters and return values.

struct Method1::Output {

TypeResult result;

TypeOutputParameter1 output1; TypeOutputParameter2 output2;

TypeInputParameter1 input1, TypeInputParameter2 input2,

c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213\)](#page-14-1)*

Proxy class.

...

...

122 of 181

);

}

achieved by the use of the returned ara::com::Future object which is used to query

**[SWS\_CM\_00194] Cancel the method call** d The destructor of the returned ara::com::Future object shall be used by the caller to cancel the request after issuing a method call. Deleting the returned ara::com::Future object shall result in the abort of the method call and ensure that any related buffers are released and no

This is a mechanism on client side to tell the Communication Management software that the caller is not interested in the method result anymore. Cancellation of the

**[SWS\_CM\_00195] Retrieving results of the method call** d The method get() of the returned ara::com::Future object shall be used to retrieve the result of the method call or to obtain any exception thrown by the method. The call of method get() will block if there is not yet a result available and will return after the result has been received returning an object of the respective Output type or throwing an

**[SWS\_CM\_00192] Synchronous behavior of method call** d To achieve synchronous behavior of the method call, the methods of ara::com::Future object with blocking behavior shall be used because they only return when the output of the method call according to [\[SWS\\_CM\\_00196\]](#page-121-2) is available: get(), wait(), wait\_for(), wait\_until(). With the call of one of these methods and the result still pending, the Communication Management software is allowed to perform actions which lead to uncontrolled context switches from the caller point of view, e.g. an asynchronous

<span id="page-122-4"></span>**[SWS\_CM\_00193] Asynchronous behavior of method call with polling** d To achieve asynchronous behavior of the method call with polling on the result availability, the non-blocking method is\_ready() of ara::com::Future object shall be used. If is\_ready() returns true, the next call of get() shall not block, but immediately

When the user just calls is\_ready() of ara::com::Future and on positive response, finally get() of ara::com::Future, retrieving the result of the method call or any exception thown by the method works polling-based without any overhead in the middleware and uncontrolled context switches due to asynchronous event-style

**[SWS\_CM\_00197] Asynchronous behavior of method call with notification** d To achieve asynchronous behavior of the method call with event-driven notification on the result availability, the non-blocking method then() of ara::com::Future object shall be used. It allows to register a function, which gets asynchronously called in case

<span id="page-122-0"></span>**[SWS\_CM\_10371] Context of thrown checked exceptions** d If during processing of a method call one of the checked exceptions (see section [subsubsection](#page-107-0) [8.1.2.6\)](#page-107-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-122-2"></span>for method completion and result including a possibly thrown exception.

<span id="page-122-3"></span>method call is not propagated to the server side execution of the method.

result is returned to the caller. c*[\(RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213\)](#page-14-1)*

event-style mechanism for a wait-on-event. c*[\(RS\\_CM\\_00212\)](#page-14-0)*

return the valid value. c*[\(RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00214\)](#page-15-4)*

the future has a valid result. c*[\(RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00215\)](#page-15-0)*

<span id="page-122-1"></span>exception. c*[\(RS\\_CM\\_00212\)](#page-14-0)*

**Note:**

<span id="page-122-5"></span>mechanisms.

123 of 181

occurs, the corresponding checked exception (i.e., either ServiceNotAvailable-Exception or the proper sub-class of ApplicationErrorException) shall be thrown in the context of the ara::com::Future::Get() call. c*[\(RS\\_CM\\_00211,](#page-13-1)*

<span id="page-123-4"></span>**[SWS\_CM\_00112] Method to get the value of a field** d The Communication Management shall provide a Get method as part of the Field class to offer a service to

<span id="page-123-6"></span>**[SWS\_CM\_00132] Existence of getter method** d The existence of the Get method as part of the Field class shall be controlled by [Field](#page-142-1).[hasGetter](#page-142-3). c*[\(RS\\_CM\\_00218\)](#page-15-2)*

<span id="page-123-3"></span>**[SWS\_CM\_00113] Method to set the value of a field** d The Communication Management shall provide a Set method as part of the Field class to offer a service to the

<span id="page-123-7"></span>**[SWS\_CM\_00133] Existence of the set method** d The existence of the set method as part of the Field class shall be controlled by [Field](#page-142-1).[hasSetter](#page-142-4). c*[\(RS\\_CM\\_00218\)](#page-15-2)*

<span id="page-123-5"></span>**[SWS\_CM\_00120] Provision of an update notification event for a Field** d If [has-](#page-142-5)[Notifier](#page-142-5) is true, update notification events for the Field shall be provided as of the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

applications to request the setting of a new value within the service provider.

ara::com::Future<FieldType> Set(const FieldType& value);

• [\[SWS\\_CM\\_00141\]](#page-119-2) Method to subscribe to a service event

• [\[SWS\\_CM\\_00171\]](#page-119-4) Receive a service event using polling

• [\[SWS\\_CM\\_00182\]](#page-120-3) Event Receive Handler call serialization

• [\[SWS\\_CM\\_00181\]](#page-120-2) Enable service event trigger

• [\[SWS\\_CM\\_00183\]](#page-121-1) Disable service event trigger

• [\[SWS\\_CM\\_00151\]](#page-119-3) Method to unsubscribe from a service event

*[RS\\_CM\\_00212,](#page-14-0) [RS\\_CM\\_00213,](#page-14-1) [RS\\_CM\\_00214\)](#page-15-4)*

request the current value of the service provider.

<span id="page-123-2"></span>**8.1.3.16 Update notification events for fields**

ara::com::Future<FieldType> Get();

<span id="page-123-0"></span>**8.1.3.14 Get method for fields**

<span id="page-123-1"></span>**8.1.3.15 Set method for fields**

c*[\(RS\\_CM\\_00218\)](#page-15-2)*

c*[\(RS\\_CM\\_00217\)](#page-15-1)*

following requirements:

124 of 181

Except that the corresponding methods reside in the Field class instead of the Event

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

class. c*[\(RS\\_CM\\_00218\)](#page-15-2)*

125 of 181

<span id="page-125-5"></span>\* aggr This aggregation allows to protect an event or a field notifier that is defined inside of the ServiceInterface that is referenced by the ServiceInstance in the role serviceInterface.

communication of ServiceInterface elements.

identifies the ServiceInterface that is represented

serialized data stream. The alignment is specified

**Tags:** atp.Status=draft

\* aggr Configuration settings to secure the

**Tags:** atp.Status=draft

by the ServiceInstance.

<span id="page-125-2"></span>**Tags:** atp.Status=draft

**Table A.1: AdaptivePlatformServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable,](#page-151-4) TransformationProps

<span id="page-125-4"></span>alignment PositiveInteger 0..1 attr Specifies the alignment of dynamic data in the

<span id="page-125-1"></span>byteOrder [ByteOrderEnum](#page-132-2) 0..1 attr Specifies the byte order of data in the serialized

— AUTOSAR CONFIDENTIAL —

in Bits.

data stream.

communication.

0..1 attr Defines whether the SOME/IP transformer shall

use session handling for Sender/Receiver

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 ref Reference to a ServiceInterfaceDeployment that

<span id="page-125-0"></span>**A Mentioned Class Tables**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class represents the ability to describe the existence and configuration of a

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable,](#page-151-4) UploadablePackageElement

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

*Class* **AdaptivePlatformServiceInstance (abstract)**

service instance in an abstract way.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[End2EndEvent](#page-139-0) [ProtectionProps](#page-139-0)

[ServiceInterface](#page-156-3) [ElementSecure](#page-156-3) [ComConfig](#page-156-3)

[ServiceInterface](#page-156-4) [Deployment](#page-156-4)

*Class* **ApSomeipTransformationProps**

*Note* SOME/IP serialization properties.

SOMEIPTransfo rmerSessionHa ndlingEnum

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

e2eEventP rotectionPr

secureCo mConfig

<span id="page-125-3"></span>serviceInte rface

sessionHa ndling

126 of 181

ops

referenced dataPrototype in case of an Array. It describes the size of the length field (in Bytes) that will be put in front of the Array in the SOME/IP message. In contrast to Classic AUTOSAR this attribute defines the value for both, fixed-size and

referenced dataPrototype in case of a String. It describes the size of the length field (in Bytes) that will be put in front of the String in the SOME/IP

referenced dataPrototype in case of an Struct. It describes the size of the length field (in Bytes) that will be put in front of the Struct in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the length field (in Bytes) that will be put in front of the Union in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the type selector field (in Bytes) that will be put in front of the Union in the

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

**Table A.2: ApSomeipTransformationProps**

*Note* An application data type which is an array, each element is of the same application

*Base* ARElement, ARObject, ApplicationCompositeDataType, [ApplicationDataType,](#page-127-0) Atp

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-130-3) Collectable Element, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-4)

String 0..1 attr Specifies the profile which the array will follow if it

routine.

**Table A.3: ApplicationArrayDataType**

— AUTOSAR CONFIDENTIAL —

is a variable size array.

1 aggr This association implements the concept of an

array element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for an interpolation

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

<span id="page-126-3"></span>SOME/IP message.

dynamic-size arrays.

*Attribute Type Mul. Kind Note*

<span id="page-126-2"></span>sizeOfArra yLengthFie

<span id="page-126-1"></span>sizeOfStrin gLengthFie

<span id="page-126-0"></span>sizeOfStru ctLengthFi

sizeOfUnio nLengthFie

sizeOfUnio nTypeSele ctorField

<span id="page-126-4"></span>dynamicAr raySizePro

file

127 of 181

*Class* **ApplicationArrayDataType**

*Attribute Type Mul. Kind Note*

data type.

element ApplicationArray Element

ld

ld

eld

ld

*Class* **ApplicationAssocMapDataType**

*Attribute Type Mul. Kind Note*

<span id="page-127-3"></span>key [ApplicationAsso](#page-127-2)

<span id="page-127-4"></span>value [ApplicationAsso](#page-127-2)

[cMapElement](#page-127-2)

[cMapElement](#page-127-2)

*Class* **ApplicationAssocMapElement**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ApplicationDataType (abstract)**

bit-size, endianess, etc.

ApplicationDataTypes only.

*Attribute Type Mul. Kind Note* – – – – –

128 of 181

PackageableElement, [Referrable](#page-151-4)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::DataTypes *Note* An application data type which is a map and consists of a key and a value

**Tags:** atp.Status=draft; atp.recommendedPackage=ApplicationDataTypes *Base* ARElement, ARObject, ApplicationCompositeDataType, [ApplicationDataType,](#page-127-0) Atp

**Table A.4: ApplicationAssocMapDataType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::DataTypes *Note* Describes the properties of the elements of an application map data type.

*Base* ARObject, ApplicationCompositeElementDataPrototype, AtpFeature, AtpPrototype, [DataPrototype,](#page-137-0) [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

<span id="page-127-0"></span>**Table A.5: ApplicationAssocMapElement**

*Note* ApplicationDataType defines a data type from the application point of view. Especially

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as

It should be possible to model the application level aspects of a VFB system by using

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[AutosarDataType,](#page-130-3) CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable,

**Table A.6: ApplicationDataType**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

it should be used whenever something "physical" is at stake.

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-130-3) Collectable Element, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-4)

> <span id="page-127-1"></span>1 aggr Key element of the map that is used to uniquely identify the value of the map.

1 aggr Value element of the map that stores the content

**Tags:** atp.Status=draft

<span id="page-127-2"></span>**Tags:** atp.Status=draft

associated to a key.

to the corresponding error symbol. Note that for error codes certain ranges are predefined (see

Comment=Reserved for AUTOSAR adaptive

\* ref This reference identifies out arguments that shall have a meaning only if an error occurs.

**Tags:** atp.Status=draft; atp.Status

*Class* **ApplicationError**

<span id="page-128-1"></span>errorConte

129 of 181

xt

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

AUTOSAR software component.

*Attribute Type Mul. Kind Note*

[ArgumentDataP](#page-129-0)

*Class* **ApplicationPrimitiveDataType**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ApplicationRecordDataType**

application data types.

*Attribute Type Mul. Kind Note*

[rototype](#page-129-0)

*Note* This is a user-defined error that is associated with an element of an AUTOSAR

<span id="page-128-2"></span>errorCode Integer 1 attr The RTE generator is forced to assign this value

<span id="page-128-0"></span>interface. It is specific for the particular functionality or service provided by the

<span id="page-128-3"></span>platform

Classifier, AtpType, [AutosarDataType,](#page-130-3) CollectableElement, [Identifiable,](#page-143-1) Multilanguage

**Table A.7: ApplicationError**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* An application data type which can be decomposed into prototypes of other

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base* ARElement, ARObject, ApplicationCompositeDataType, [ApplicationDataType,](#page-127-0) Atp

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-130-3) Collectable Element, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-4)

*Base* ARElement, ARObject, [ApplicationDataType,](#page-127-0) AtpBlueprint, AtpBlueprintable, Atp

<span id="page-128-4"></span>**Table A.8: ApplicationPrimitiveDataType**

*Note* A primitive data type defines a set of allowed values.

Referrable, PackageableElement, [Referrable](#page-151-4)

RTE specification).

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a

<span id="page-129-2"></span>**Tags:** vh.latestBindingTime=preCompileTime

1..\* aggr Specifies an element of a record.

**Table A.9: ApplicationRecordDataType**

*Note* Describes the properties of one particular element of an application record data type. *Base* ARObject, ApplicationCompositeElementDataPrototype, AtpFeature, AtpPrototype, [DataPrototype,](#page-137-0) [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

<span id="page-129-0"></span>**Table A.10: ApplicationRecordElement**

*Note* An argument of an operation, much like a data element, but also carries direction information and is owned by a particular ClientServerOperation. *Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-130-5) [DataPrototype,](#page-137-0)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

[Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

ApplicationrecordDataType.

**Stereotypes:** atpVariation

1 attr This attribute specifies the direction of the

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for primitive arguments and structures and to the value useArrayBaseType for

argument prototype.

<span id="page-129-3"></span>arrays.

**Table A.11: ArgumentDataPrototype**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Primitive

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

[ApplicationReco](#page-129-2) [rdElement](#page-129-2)

*Class* **ApplicationRecordElement**

*Class* **ArgumentDataPrototype**

<span id="page-129-1"></span>direction [ArgumentDirecti](#page-129-3) [onEnum](#page-129-3)

serverArgu mentImplP olicy

130 of 181

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

ServerArgument ImplPolicyEnum

*Enumeration* **ArgumentDirectionEnum**

Types

element (ordered)

• Arguments in ClientServerOperation can have different directions that need to be formally indicated because they have an impact on how the function

• Arguments in BswModuleEntry already determine a function signature, but the direction is used to specify the semantics, especially of pointer

<span id="page-130-1"></span>inout The argument value is passed to the callee but also passed back from the callee to

<span id="page-130-5"></span>**Table A.12: ArgumentDirectionEnum**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [DataPrototype,](#page-137-0) [Identifiable,](#page-143-1) Multilanguage

<span id="page-130-3"></span>**Table A.13: AutosarDataPrototype**

**Table A.14: AutosarDataType**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software. *Base* ARElement, ARObject, AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-4)

1 tref This represents the corresponding data type.

**Stereotypes:** isOfType

0..1 aggr The properties of this AutosarDataType.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

signature looks like eventually.

arguments.

<span id="page-130-0"></span>in The argument value is passed to the callee.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=2

*Note* Base class for prototypical roles of an AutosarDataType.

<span id="page-130-2"></span>out The argument value is passed from the callee to the caller.

*Note* Use cases:

*Literal Description*

the caller.

*Class* **AutosarDataPrototype (abstract)**

Referrable, [Referrable](#page-151-4) *Attribute Type Mul. Kind Note*

*Class* **AutosarDataType (abstract)**

[SwDataDefProp](#page-167-1)

[s](#page-167-1)

*Attribute Type Mul. Kind Note*

type [AutosarDataTyp](#page-130-3) [e](#page-130-3)

<span id="page-130-4"></span>swDataDef Props

131 of 181

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

BaseType is encoded, e.g. in an ECU within a

1 aggr This is the actual definition of the base type.

1 attr This specifies, how an object of the current

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

**Tags:** xml.sequenceOffset=80

**Tags:** xml.sequenceOffset=100

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

memory object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning shall be interpreted as

message sequence.

PositiveInteger 0..1 attr Describes the length of the data type specified in the container in bits.

PositiveInteger 0..1 attr Describes the maximum length of the BaseType in

<span id="page-131-4"></span>byteOrder [ByteOrderEnum](#page-132-2) 0..1 attr This attribute specifies the byte order of the base type.

bits.

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute describes the alignment of the

"unspecified".

*Class* **BaseType (abstract)**

<span id="page-131-2"></span>type.

tion

<span id="page-131-0"></span>baseType Definition

<span id="page-131-1"></span>baseType Encoding

<span id="page-131-5"></span>baseType Size

maxBaseT ypeSize

memAlign ment

132 of 181

*Package* M2::MSR::AsamHdo::BaseTypes

BaseTypeDefini

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base* ARObject, BaseTypeDefinition

BaseTypeEnco dingString

*Attribute Type Mul. Kind Note*

PackageableElement, [Referrable](#page-151-4)

*Attribute Type Mul. Kind Note*

*Note* This abstract meta-class represents the ability to specify a platform dependant base

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable,

<span id="page-131-3"></span>**Table A.15: BaseType**

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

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

<span id="page-132-2"></span>**Table A.16: BaseTypeDirectDefinition**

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

<span id="page-132-0"></span>mostSignificantByte First

mostSignificantByte Last

133 of 181

otherwise it is called big endian.

**Tags:** atp.EnumerationValue=0

**Tags:** atp.EnumerationValue=1

<span id="page-132-1"></span>nativeDecl aration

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

<span id="page-133-1"></span>**Table A.17: ByteOrderEnum**

getter [Field](#page-142-1) 0..1 ref The existence of this reference indicates that the

setter [Field](#page-142-1) 0..1 ref The existence of this reference indicates that the

\* aggr This references the

<span id="page-133-0"></span>**Table A.18: ClientComSpec**

Time

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-143-1)

MultilanguageReferrable, [Referrable](#page-151-4)

*Attribute Type Mul. Kind Note*

[ArgumentDataP](#page-129-0)

[rototype](#page-129-0)

AUTOSAR COM Specification for more details.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication *Note* Client-specific communication attributes (RPortPrototype typed by

**Tags:** atp.EnumerationValue=2

ClientServerInterface).

*Attribute Type Mul. Kind Note*

*Base* ARObject, RPortComSpec

Enum

operation [ClientServerOp](#page-133-0) [eration](#page-133-0)

> Transformation ComSpecProps

*Class* **ClientServerOperation**

ClientCapability

*Class* **ClientComSpec**

<span id="page-133-2"></span>clientCapa bility

transforma tionComSp ecProps

argument (ordered)

134 of 181

fire&forget method (true) or not (false).

Boolean 0..1 attr This attribute defines whether this method is a

[ApplicationError](#page-128-0) \* ref Possible errors that may by raised by the referring operation.

[DataPrototype](#page-137-0) 0..1 iref This attribute shall exist if the InstanceRef points

ApplicationDataType.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

to a DataPrototype typed by an

0..1 aggr This attribute shall exist if the InstanceRef points to a DataPrototype typed by an ImplementationDataType.

> TLV data-id for the serialization of a specific DataPrototype in the context of a (potentially deeply-nested) composite data structure for the case that the data structure has optional elements.

This value does not represent the entire value of

the tag, e.g. the wire-type is not included (because it can be derived from the information

about the underlying AutosarDataType).

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-134-4"></span>**Table A.19: ClientServerOperation**

*Note* This meta-class represents the ability to refer to an AUTOSAR DataPrototype in the

<span id="page-134-2"></span>tlvDataId PositiveInteger 0..1 attr This attribute represents the ability to specify a

<span id="page-134-3"></span>**Table A.20: CompositionDataPrototypeRef**

*Note* This meta-class represents the fact that the value of a computation method scale is

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **CompositionDataPrototypeRef**

**Tags:** atp.Status=draft

ElementInImple mentationDataty peInstanceRef

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::General

context of a CompositionSwComponentType.

<span id="page-134-0"></span>fireAndFor

<span id="page-134-1"></span>possibleErr

*Base* ARObject

*Class* **CompuConst**

*Base* ARObject

135 of 181

constant.

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

dataProtot ype

elementInI mplDataty

pe

get

or

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=10; xml.type Element=false; xml.typeWrapperElement=false

1 aggr This is the actual content of the constant compu

method scale.

computation method.

Note that this is still independent of the technical implementation in data types. It only specifies the formula how the internal value corresponds to its physical pendant.

**Table A.21: CompuConst**

<span id="page-135-0"></span>**Table A.22: CompuConstTextContent**

*Note* This meta-class represents the ability to express the relationship between a physical

[Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-4)

unit Unit 0..1 ref This is the physical unit of the Physical values for

**Table A.23: CompuMethod**

— AUTOSAR CONFIDENTIAL —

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

<span id="page-135-2"></span>vt VerbatimString 1 attr This represents a textual constant in the

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

DisplayFormatS

tring

*Note* This meta-class represents the textual content of a scale.

value and the mathematical representation.

**Tags:** atp.recommendedPackage=CompuMethods

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

CompuConstCo

*Class* **CompuConstTextContent**

*Class* **CompuMethod**

<span id="page-135-1"></span>compuInter nalToPhys

compuPhy sToInternal

displayFor mat

136 of 181

*Base* ARObject, CompuConstContent

ntent

compuCon stContentT

ype

supports the case that the scale is not reversible

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=70; xml.type Element=false; xml.typeWrapperElement=false

**Tags:** vh.latestBindingTime=preCompileTime

methods every COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to be summed up. The sum is

The processing has to be done in order of the

particular scale. The name can for example be used to derive a programming language identifier.

CompuScale. The name will be used as is for the code generation, therefore it needs to be unique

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

generators to get a C identifier for the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

finally transmitted.

xml.sequenceOffset=40

of the object in question.

[CompuConst](#page-134-3) 0..1 aggr This is the inverse value of the constraint. This

per se.

scale.

lowerLimit Limit 0..1 attr This specifies the lower limit of the scale.

mask PositiveInteger 0..1 attr In difference to all the other computational

<span id="page-136-2"></span>shortLabel Identifier 0..1 attr This element specifies a short name for the

<span id="page-136-1"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code

— AUTOSAR CONFIDENTIAL —

*Class* **CompuScale**

*Base* ARObject

compuInve rseValue

compuScal eContents

137 of 181

desc MultiLanguage

aph

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

<span id="page-136-0"></span>computation method.

OverviewParagr

CompuScaleCo

ntents

*Note* This meta-class represents the ability to specify one segment of a segmented

**Tags:** vh.latestBindingTime=preCompileTime

method. Note that it contains a Variationpoint in order to support blueprints of enumerations.

**Tags:** vh.latestBindingTime=blueprintDerivation

Element=true; xml.sequenceOffset=40; xml.type Element=false; xml.typeWrapperElement=false

properties which apply on data prototype level.

xml.roleElement=true; xml.roleWrapper

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

0..1 aggr This property allows to specify data definition

1 ref This is the corresponding ApplicationDataType

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ImplementationDataType.

1 ref This is the corresponding

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=50

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

*Class* **CompuScales**

<span id="page-137-3"></span>compuScal e (ordered)

swDataDef Props

application DataType

implement ationDataT

ype

138 of 181

*Base* ARObject, CompuContent

*Class* **DataPrototype (abstract)**

[Referrable](#page-151-4)

[s](#page-167-1)

*Class* **DataTypeMap**

*Base* ARObject

[SwDataDefProp](#page-167-1)

*Note* Base class for prototypical roles of any data type.

implementing ImplementationDataType.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

[ApplicationData](#page-127-0)

[Implementation](#page-144-0) [DataType](#page-144-0)

[Type](#page-127-0)

upperLimit Limit 0..1 attr This specifies the upper limit of a of the scale.

<span id="page-137-2"></span>**Table A.24: CompuScale**

*Note* This meta-class represents the ability to stepwise express a computation method.

[CompuScale](#page-136-0) \* aggr This represents one scale within the compu

Time

<span id="page-137-0"></span>**Table A.25: CompuScales**

<span id="page-137-1"></span>**Table A.26: DataPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-143-1) MultilanguageReferrable,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents the relationship between ApplicationDataType and its

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

ModeRequestT

ypeMap

*Class* **E2EProfileConfiguration**

**Tags:** atp.Status=draft

DataIdModeEnu

m

*Attribute Type Mul. Kind Note*

*Class* **DataTypeMappingSet**

dataTypeM

modeRequ estTypeMa

dataIdMod

dataUpdat ePeriod

maxDeltaC ounter

maxErrorS tateInit

maxErrorS tateInvalid

139 of 181

e

ap

p

<span id="page-138-1"></span>**Table A.27: DataTypeMap**

ImplementationDataTypes. In addition, it can contain mappings between

[Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-4)

<span id="page-138-0"></span>**Table A.28: DataTypeMappingSet**

[DataTypeMap](#page-137-1) \* aggr This is one particular association between an

ApplicationDataType and its ImplementationDataType.

\* aggr This is one particular association between an ModeDeclarationGroup and its ImplementationDataType.

0..1 attr This attribute describes the inclusion mode that is

applications are assumed to process

values of two consecutively received valid messages. For example, if the receiver gets data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept

the last WindowSize checks, for the state

the last WindowSize checks, for the state

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

not use this attribute at all.

Counters with values 2, 3 or 4.

one-byte CRC.

PositiveInteger 0..1 attr Maximum allowed difference between two counter

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

E2E\_SM\_INIT.

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

— AUTOSAR CONFIDENTIAL —

E2E\_SM\_INVALID.

TimeValue 0..1 attr This attribute describes the period in which the

used to include the implicit two-byte Data ID in the

E2E-protected messages. The middleware does

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_ERROR was determined, within

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents a list of mappings between ApplicationDataTypes and

ImplementationDataTypes and ModeDeclarationGroups.

**Tags:** atp.recommendedPackage=DataTypeMappingSets *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::E2E *Note* This element holds E2E profile specific configuration settings.

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_OK was determined, within the

equal to E2E\_P\_OK was determined, within the

equal to E2E\_P\_OK was determined, within the

the last WindowSize checks, for the state

last WindowSize checks, for the state

last WindowSize checks, for the state

last WindowSize checks, for the state

the referenced event or field notifier that is

Note: ID is used for protection against masquerading. The details concerning the maximum number of values (this information is specific for each E2E profile) applicable for this attribute are controlled by a semantic constraint

that depends on the category of the

0..1 ref Reference to an event that is protected by the E2E

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

that are valid to protect the referenced event or

0..1 ref Reference to E2E profile configuration settings

EndToEndProtection.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

field notifier.

profile.

— AUTOSAR CONFIDENTIAL —

included in the CRC calculation.

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

E2E\_SM\_VALID.

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

E2E\_SM\_INIT.

E2E\_SM\_INVALID.

E2E\_SM\_VALID.

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

PositiveInteger 0..1 attr Size of the monitoring window for the E2E state machine.

PositiveInteger \* attr This represents a unique numerical identifier for

NameToken 1 attr Definition of the E2E profile.

*Note* This element allows to protect an event or a field notifier with an E2E profile.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::E2E

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

<span id="page-139-0"></span>**Table A.29: E2EProfileConfiguration**

*Attribute Type Mul. Kind Note*

*Class* **End2EndEventProtectionProps**

**Tags:** atp.Status=draft

[E2EProfileConfi](#page-138-0)

[guration](#page-138-0)

event ServiceEventDe ployment

*Attribute Type Mul. Kind Note*

maxErrorS tateValid

minOkStat eInit

minOkStat eInvalid

minOkStat eValid

profileNam

windowSiz

dataId (ordered)

e2eProfile Configurati

140 of 181

on

e

e

is removed from the payload independent from the

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_ERROR was determined, within

equal to E2E\_P\_OK was determined, within the

values of two consecutively received valid messages. For example, if the receiver gets data with counter 1 and MaxDeltaCounter is 3, then at the next reception the receiver can accept

the last WindowSize checks, for the state

the last WindowSize checks, for the state

the last WindowSize checks, for the state

last WindowSize checks, for the state

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 ref Reference to a field notifier that is protected by an

*Attribute Type Mul. Kind Note*

*Class* **EndToEndTransformationComSpecProps**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Transformer

*Base* ARObject, Describable, TransformationComSpecProps

PositiveInteger 0..1 attr Maximum length of Data in bits.

PositiveInteger 0..1 attr Minimum length of Data in bits.

**Table A.30: End2EndEventProtectionProps**

*Note* The class EndToEndTransformationIComSpecProps specifies port specific configuration properties for EndToEnd transformer attributes.

E2E profile.

Boolean 1 attr Disables/Enables the E2E check. The E2Eheader

PositiveInteger 0..1 attr Maximum allowed difference between two counter

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

E2E\_SM\_INIT.

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

PositiveInteger 0..1 attr Maximal number of checks in which ProfileStatus

E2E\_SM\_VALID.

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

E2E\_SM\_INIT.

— AUTOSAR CONFIDENTIAL —

E2E\_SM\_INVALID.

The minimum value is 0.

The minimum value is 0.

The minimum value is 0.

The minimum value is 1.

setting of this attribute.

Counters with values 2, 3 or 4.

<span id="page-140-0"></span>**Tags:** atp.Status=draft

maxDataL ength

minDataLe ngth

disableEnd ToEndChe

maxDeltaC ounter

maxErrorS tateInit

maxErrorS tateInvalid

maxErrorS tateValid

minOkStat eInit

141 of 181

ck

notifier ServiceFieldDe

ployment

equal to E2E\_P\_OK was determined, within the

equal to E2E\_P\_OK was determined, within the

The meaning is the number of correct cycles

E2E\_SM\_INITCOM before the transition to

ICMP "Packet Too Big" messages and stores a MTU value for each destination address.

value stored for each destination after n seconds.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

(E2E\_P\_OK) that are required in

<span id="page-141-0"></span>The minimum allowed value is 1.

last WindowSize checks, for the state

last WindowSize checks, for the state

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

PositiveInteger 0..1 attr Minimal number of checks in which ProfileStatus

PositiveInteger 0..1 attr Size of the monitoring window for the E2E state machine.

E2E\_SM\_VALID.

E2E\_SM\_VALID.

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

\* ref NetworkEndpoints

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming

TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU

**Table A.31: EndToEndTransformationComSpecProps**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Base* ARObject, CommunicationConnector, [Identifiable,](#page-143-1) MultilanguageReferrable,

*Note* Ethernet specific attributes to the CommunicationConnector.

E2E\_SM\_INVALID.

The minimum value is 1.

The minimum value is 1.

*Attribute Type Mul. Kind Note*

*Class* **EthernetCommunicationConnector**

*Attribute Type Mul. Kind Note*

Topology

[Referrable](#page-151-4)

[NetworkEndpoi](#page-149-0)

[nt](#page-149-0)

minOkStat eInvalid

minOkStat eValid

windowSiz

maximumT ransmissio nUnit

networkEn dpoint

pathMtuEn abled

pathMtuTi meout

142 of 181

e

0..1 attr Bit mask for Ethernet Payload used to configure

introduction of additional PNCs.

System.pncVectorOffset.

**Tags:** atp.Status=draft

the machine.

with read and/or write semantics. It is also possible to generate a notification if the

foreseen to this field.

foreseen to this field.

1 aggr Specifies initial value(s) of the Field.

**Tags:** atp.Status=draft

semantics is foreseen to this field.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-142-1"></span>**Table A.32: EthernetCommunicationConnector**

*Note* This meta-class represents the ability to define a piece of data that can be accessed

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-130-5) [DataPrototype,](#page-137-0)

<span id="page-142-3"></span>hasGetter Boolean 1 attr This attribute controls whether read access is

<span id="page-142-5"></span>hasNotifier Boolean 1 attr This attribute controls whether a notification

<span id="page-142-4"></span>hasSetter Boolean 1 attr This attribute controls whether write access is

**Table A.33: Field**

— AUTOSAR CONFIDENTIAL —

[Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

0..1 ref Network Endpoint that defines the IPAddress of

wakeup.

the Ethernet Transceiver for partial network

This attribute should not be computed from the pncIdentifier values in order to support future

Note that for one EcuInstance all contributing pncFilterDataMask will be bitwise ORed to obtain the value of UdpNmPnFilterMaskByte. Note that this data mask is calculated over the whole payload (8 Byte) of the NmPdu ignoring the leading bytes which do not contain pncVector information. The number of leading bytes which shall be ignored is equivalent to the value of

*Attribute Type Mul. Kind Note*

PositiveUnlimite

[NetworkEndpoi](#page-149-0)

value of the data changes.

*Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

[nt](#page-149-0)

<span id="page-142-2"></span>initValue ValueSpecificati on

143 of 181

dInteger

pncFilterD ataMask

<span id="page-142-0"></span>unicastNet workEndpo

*Class* **Field**

int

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

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

> <span id="page-143-1"></span>borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

> > 0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-143-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

*Class* **Identifiable (abstract)**

desc MultiLanguage

introductio

144 of 181

n

aph

contain Identifiables.

OverviewParagr

Documentation

Block

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, [Referrable](#page-151-4)

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

<span id="page-144-0"></span>**Table A.34: Identifiable**

[AutosarDataType,](#page-130-3) CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable,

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

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataType**

<span id="page-144-1"></span>dynamicAr raySizePro

<span id="page-144-2"></span>subElemen t (ordered)

145 of 181

file

correspond to a typedef in C-code.

PackageableElement, [Referrable](#page-151-4)

*Attribute Type Mul. Kind Note*

[Implementation](#page-145-1) [DataTypeEleme](#page-145-1)

[nt](#page-145-1)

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

[SymbolProps](#page-172-1) 0..1 aggr This represents the SymbolProps for the

**Table A.35: ImplementationDataType**

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

used within the scope where it is aggregated.

*Note* Declares a data object which is locally aggregated. Such an element can only be

• It can represent an element of a struct, defining its type

<span id="page-145-2"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0)

• It can be the local declaration of a debug element.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-143-1)

MultilanguageReferrable, [Referrable](#page-151-4)

*Attribute Type Mul. Kind Note*

This element either consists of further subElements or it is further defined via its

There are several use cases within the system of ImplementationDataTypes fur such

• It can represent the elements of an array, defining the element type and array

NameToken 0..1 attr This attribute is used to control which part of the

<span id="page-145-1"></span>type definitions.

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataTypeElement**

swDataDefProps.

a local declaration:

size

ArraySizeHandli

ArraySizeSema nticsEnum

ngEnum

symbolPro

<span id="page-145-0"></span>typeEmitte

arraySizeH andling

arraySizeS emantics

146 of 181

ps

r

nested declaration (i.e. without using "typedefs").

ImplementationDataType representing a structure.

concrete case) either a complete replacement or a

address from an assignment method with a higher priority is available, it overwrites the IP address previously assigned by an assignment method

**Tags:** xml.namePlural=DNS-SERVER-ADDRESS

**Tags:** vh.latestBindingTime=preCompileTime

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

\* aggr Element of an array, struct, or union in case of a

The aggregation of

0..1 aggr The properties of this

<span id="page-146-2"></span>**Table A.36: ImplementationDataTypeElement**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete

<span id="page-146-1"></span>symbol CIdentifier 1 attr The symbol to be used as (depending on the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

prefix.

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new

ES

— AUTOSAR CONFIDENTIAL —

address.

with a lower priority.

0..1 attr IP address of the default gateway.

\* attr IP addresses of preconfigured DNS servers.

0..1 attr Defines the lifetime of a dynamically fetched IP

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-146-0"></span>**Table A.37: ImplementationProps**

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

replacement or a prefix when generating code artifacts.

**Stereotypes:** atpVariation

ImplementationDataTypeElementt.

*Attribute Type Mul. Kind Note*

[Implementation](#page-145-1) [DataTypeEleme](#page-145-1)

[SwDataDefProp](#page-167-1)

*Class* **ImplementationProps (abstract)**

*Attribute Type Mul. Kind Note*

*Note* Internet Protocol version 4 (IPv4) configuration.

*Base* ARObject, NetworkEndpointAddress *Attribute Type Mul. Kind Note*

Ip4AddressStrin

Ip4AddressStrin

IpAddressKeep

g

g

Enum

[nt](#page-145-1)

[s](#page-167-1)

*Base* ARObject, [Referrable](#page-151-4)

*Class* **Ipv4Configuration**

Topology

subElemen t (ordered)

swDataDef Props

assignmen tPriority

defaultGat eway

dnsServer Address

ipAddress KeepBeha vior

147 of 181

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

0..1 attr IPv4 Address. Notation: 255.255.255.255. The IP Address shall be declared in case the ipv4AddressSource is FIXED and thus no auto-configuration mechanism is used.

0..1 attr Defines how the node obtains its IP address.

0..1 attr Network mask. Notation 255.255.255.255

ttl PositiveInteger 0..1 attr Lifespan of data (0..255). The purpose of the

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

system.

PositiveInteger 0..1 attr Priority of assignment (1 is highest). If a new

ES

Boolean 0..1 attr This attribute is used to enable anycast

address.

PositiveInteger 0..1 attr IPv6 prefix length defines the part of the IPv6

hopCount PositiveInteger 0..1 attr The distance between two hosts. The hop count n

**Table A.39: Ipv6Configuration**

— AUTOSAR CONFIDENTIAL —

with a lower priority.

\* attr IP addresses of pre configured DNS servers.

0..1 attr IP address of the default router.

<span id="page-147-0"></span>**Table A.38: Ipv4Configuration**

*Attribute Type Mul. Kind Note*

Ip4AddressStrin

Ipv4AddressSo urceEnum

Ip4AddressStrin

g

g

*Class* **Ipv6Configuration**

Topology

*Note* Internet Protocol version 6 (IPv6) configuration.

*Base* ARObject, NetworkEndpointAddress *Attribute Type Mul. Kind Note*

Ip6AddressStrin

Ip6AddressStrin

IpAddressKeep

Ip6AddressStrin

Ipv6AddressSo urceEnum

Enum

g

g

g

ipv4Addres

ipv4Addres sSource

networkMa

assignmen tPriority

defaultRou

dnsServer Address

enableAny cast

ipAddress KeepBeha vior

ipAddress PrefixLeng

ipv6Addres

ipv6Addres sSource

148 of 181

th

s

ter

s

sk

*Class* **Machine**

communic ationConn ector

defaultAppl icationTim eout

functionGr oup

machineM odeMachin

moduleInst antiation

perStateTi meout

149 of 181

e

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Machine *Note* Machine that represents an Adaptive Autosar Software Stack.

*Attribute Type Mul. Kind Note*

Communication Connector

EnterExitTimeo

ModeDeclaratio nGroupPrototyp

ModeDeclaratio nGroupPrototyp

AdaptiveModule Instantiation

PerStateTimeou

ut

e

e

t

<span id="page-148-0"></span>**Tags:** atp.Status=draft; atp.recommendedPackage=Machines

*Base* ARElement, ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

hwElement HwElement \* ref This reference is used to describe the hardware

Element, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-4)

of the machine.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

\* aggr This aggregation defines the network connection

0..1 aggr This aggration defines a default timeout in the

\* aggr This aggregation represents the collection of

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

resources of the machine.

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

\* aggr Configuration of Adaptive Autosar module

\* aggr This aggregation represens the definition of

**Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the machine.

machine.

Status=draft

processor Processor 1..\* aggr This represents the collection of processors

— AUTOSAR CONFIDENTIAL —

context of a given Machine with respect to the launching and termination of applications.

function groups of the enclosing Machine.

vh.latestBindingTime=preCompileTime

0..1 aggr Set of MachineStates (Modes) that are defined for

vh.latestBindingTime=preCompileTime

instances that are running on the machine.

**Tags:** atp.Splitkey=perStateTimeout; atp.

owned by the enclosing machine.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

per-state-timeouts in the context of the enclosing

configuration settings to crypto module entities.

**Tags:** atp.Splitkey=shortName, variation Point.shortLabel; atp.Status=draft

\* aggr Set of service discovery configuration settings that are defined on the machine for individual

\* aggr Deployment of secure communication protocol

**Stereotypes:** atpSplitable

CommunicationConnectors.

**Tags:** atp.Status=draft

<span id="page-149-0"></span>**Table A.40: Machine**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* The network endpoint defines the network addressing (e.g. IP-Address or MAC

String 0..1 attr Defines the fully qualified domain name (FQDN)

1..\* aggr Definition of a Network Address.

DDRESSES

<span id="page-149-1"></span>**Table A.41: NetworkEndpoint**

*Note* Abstract base class for an interface that is either provided or required by a port of a

CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement,

[SymbolProps](#page-172-1) \* aggr This represents the SymbolProps used for the

— AUTOSAR CONFIDENTIAL —

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

e.g. some.example.host.

0..1 aggr Defines the network infrastructure services provided or consumed.

**Tags:** xml.namePlural=NETWORK-ENDPOINT-A

definition of a hierarchical namespace applicable for the generation of code artifacts out of the

**Tags:** atp.Splitkey=shortName; atp.Status=draft

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

definition of a ServiceInterface.

**Stereotypes:** atpSplitable

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

priority PositiveInteger 0..1 attr Priority of this Network-Endpoint.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mul. Kind Note*

SecureCommun icationDeploym

ServiceDiscover yConfiguration

ent

*Class* **NetworkEndpoint**

Topology

multicast address).

InfrastructureSe

NetworkEndpoi ntAddress

*Class* **PortInterface (abstract)**

[Referrable](#page-151-4)

software component.

*Attribute Type Mul. Kind Note*

rvices

*Attribute Type Mul. Kind Note*

secureCo mmunicat ionDeploy ment

serviceDis coverConfi

fullyQualifi edDomain Name

infrastructu reServices

networkEn dpointAddr

<span id="page-149-2"></span>namespac e (ordered)

150 of 181

ess

g

*Attribute Type Mul. Kind Note*

*Class* **PortInterfaceToDataTypeMapping**

Mappings

[ngSet](#page-138-1)

[DataTypeMappi](#page-138-1)

*Class* **ProvidedSomeipServiceInstance**

*Attribute Type Mul. Kind Note*

[SomeipProvide](#page-161-0) [dEventGroup](#page-161-0)

[SomeipSdServe](#page-163-3) [rServiceInstanc](#page-163-3)

[eConfig](#page-163-3)

dataTypeM appingSet

portInterfa

providedEv entGroup

<span id="page-150-1"></span>sdServerC onfig

151 of 181

ce

the scope of a single PortInterface.

the level of ImplementationDataType.

PackageableElement, [Referrable](#page-151-4)

*Attribute Type Mul. Kind Note*

<span id="page-150-2"></span>**Table A.42: PortInterface**

DataTypeMappingSet. This association is needed for the generation of header files in

The association is intentionally made outside the scope of the PortInterface itself because the designers of a PortInterface most likely will not want to add details about

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceToDataType

[PortInterface](#page-149-1) 1 ref This represents the reference to the applicable PortInterface

**Table A.43: PortInterfaceToDataTypeMapping**

*Note* This meta-class represents the ability to describe the existence and configuration of a provided service instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstances *Base* ARElement, ARObject, [AdaptivePlatformServiceInstance,](#page-125-5) CollectableElement,

— AUTOSAR CONFIDENTIAL —

[Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, ProvidedApService

Service Instance.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

Instance, [Referrable,](#page-151-4) UploadablePackageElement

1..\* ref This represents the reference to the applicable

**Tags:** atp.Status=draft; atp.Status

**Tags:** atp.Status=draft; atp.Status

\* aggr List of EventGroups that are provided by the

0..1 aggr Server specific configuration settings relevant for the SOME/IP service discovery.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Comment=Reserved for adaptive platform

<span id="page-150-0"></span>Comment=Reserved for adaptive platform

dataTypemappingSet

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class represents the ability to associate a PortInterface with a

service discovery to identify the instance of the

application shall check for updated data. This attribute is used for the configuration of the E2E

of the receiver. The receiver may decide to claim that existing resources of a ServiceInterface are expressly not used by this specific receiver. The conceptual background of this claim may be driven

TransformationComSpecProps which define port-specific configuration for data transformation.

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

xml.sequenceOffset=-100

PositiveInteger 1 attr Identification number that is used by SOME/IP

0..1 ref Data element these attributes belong to.

**Tags:** atp.Status=draft

by security, safety, etc.

**Tags:** atp.Status=draft

0..1 attr This attribute represents the expressed capability

service.

TimeValue 0..1 attr This attribute defines the period in which the

protection.

\* aggr This references the

<span id="page-151-4"></span>**Table A.45: ReceiverComSpec**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-151-3"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

— AUTOSAR CONFIDENTIAL —

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

<span id="page-151-1"></span>**Table A.44: ProvidedSomeipServiceInstance**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication *Note* Receiver-specific communication attributes (RPortPrototype typed by

*Attribute Type Mul. Kind Note*

SenderReceiverInterface).

*Attribute Type Mul. Kind Note*

*Class* **ReceiverComSpec (abstract)**

*Base* ARObject, RPortComSpec

[totype](#page-130-5)

[AutosarDataPro](#page-130-5)

ReceiverCapabi

Transformation ComSpecProps

*Class* **Referrable (abstract)**

*Base* ARObject

namespace borders).

*Attribute Type Mul. Kind Note*

lityEnum

<span id="page-151-0"></span>serviceInst anceId

dataEleme

dataUpdat ePeriod

<span id="page-151-2"></span>receiverCa pability

transforma tionComSp ecProps

152 of 181

nt

\* aggr This specifies how the Referrable.shortName is

<span id="page-152-0"></span>**Tags:** xml.sequenceOffset=-90

**Table A.46: Referrable**

*Note* This meta-class represents the ability to describe the existence and configuration of a required service instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstances *Base* ARElement, ARObject, [AdaptivePlatformServiceInstance,](#page-125-5) CollectableElement,

[Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable,](#page-151-4) RequiredAp

\* aggr List of EventGroups that are used by the RequiredServiceInstance.

0..1 aggr This element is used to configure for which

0..1 aggr Client specific configuration settings relevant for the SOME/IP service discovery.

0..1 attr This attribute represents the ability to describe the required service instance ID.

> version (major version/minor version) of the SomeIp Service the Service Discovery will search.

used for MAC generation and verification.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

of the authenticated Message.

authentication code to be included in the payload

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-152-5"></span>**Tags:** atp.Status=draft

String 0..1 attr This attribute defines the authentication algorithm

PositiveInteger 0..1 attr This attribute defines the length in bits of the

— AUTOSAR CONFIDENTIAL —

**Table A.47: RequiredSomeipServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::SecureCommunication

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable,](#page-151-4) [SecureComProps](#page-153-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

ServiceInstance, UploadablePackageElement

composed of several shortNameFragments.

*Attribute Type Mul. Kind Note*

ShortNameFrag

*Class* **RequiredSomeipServiceInstance**

*Attribute Type Mul. Kind Note*

[SomeipRequire](#page-162-0) [dEventGroup](#page-162-0)

AnyServiceInsta

[SomeipServiceI](#page-166-1) [nterfaceVersion](#page-166-1)

[SomeipSdClient](#page-163-0) [ServiceInstance](#page-163-0)

nceId

[Config](#page-163-0)

*Class* **SecOcSecureComProps**

*Note* Configuration of AUTOSAR SecOC.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

ment

shortName Fragment

<span id="page-152-4"></span>requiredEv entGroup

<span id="page-152-1"></span>requiredSe rviceInstan ceId

<span id="page-152-2"></span>requiredSe rviceVersio

<span id="page-152-3"></span>sdClientCo

authAlgorit

authInfoTx Length

153 of 181

hm

n

nfig

Freshness Value to be included in the payload of the secured message. In other words this attribute defines the length of the authenticated Message.

CompositeNetworkRepresentation defined in the

E2E-protected messages. The middleware does

the dataElement is mapped to a communication

context of a SenderComSpec.

0..1 ref Data element these quality of service attributes

not use this attribute at all.

0..1 aggr A networkRepresentation is used to define how

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

applications are assumed to transmit

\* aggr Collection of cryptographic job requirements.

**Tags:** atp.Status=draft

PositiveInteger 0..1 attr This attribute defines the complete length in bits of the Freshness Value.

PositiveInteger 0..1 attr This attribute defines the length in bits of the

<span id="page-153-1"></span>**Table A.48: SecOcSecureComProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::SecureCommunication *Note* This meta-class defines a communication security protocol and its configuration

<span id="page-153-0"></span>**Table A.49: SecureComProps**

\* aggr This represents a

apply to.

bus.

— AUTOSAR CONFIDENTIAL —

TimeValue 0..1 attr This attribute describes the period in which the

*Attribute Type Mul. Kind Note*

SecOcJobRequi

*Class* **SecureComProps (abstract)**

*Class* **SenderComSpec (abstract)**

*Base* ARObject, PPortComSpec

on

[s](#page-167-1)

[totype](#page-130-5)

CompositeNetw orkRepresentati

[AutosarDataPro](#page-130-5)

[SwDataDefProp](#page-167-1)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

SenderReceiverInterface).

*Attribute Type Mul. Kind Note*

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Communication *Note* Communication attributes for a sender port (PPortPrototype typed by

settings.

rement

freshnessV alueLength

freshnessV alueTxLen

jobRequire ment

composite NetworkRe presentatio

dataEleme

dataUpdat ePeriod

networkRe presentatio

154 of 181

n

nt

n

gth

of the sender. The sender may decide to claim that existing resources of a ServiceInterface are expressly not used by this specific sender. The conceptual background of this claim may be driven

dataElement shall be transmitted using end-to-end

<span id="page-154-0"></span>**Tags:** vh.latestBindingTime=preCompileTime

0..1 attr This attribute represents the expressed capability

by security, safety, etc.

**Tags:** atp.Status=draft

data element.

Boolean 1 attr This indicates whether the corresponding

**Table A.50: SenderComSpec**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstanceMapping *Note* This meta-class represents the ability to map a AdaptivePlatformServiceInstance to a

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable,](#page-151-4) UploadablePackageElement

protection.

0..1 aggr Requested transmission acknowledgement for

**Stereotypes:** atpVariation

0..1 ref Reference to the Machine to which the ServiceInstance is mapped.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the Machine.

**Table A.51: ServiceInstanceToMachineMapping**

— AUTOSAR CONFIDENTIAL —

0..1 ref Reference to a ServiceInstance that is mapped to

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Attribute Type Mul. Kind Note*

SenderCapabilit

TransmissionAc knowledgement

*Class* **ServiceInstanceToMachineMapping (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

Communication Connector

[AdaptivePlatfor](#page-125-5) [mServiceInstan](#page-125-5)

[ce](#page-125-5)

CommunicationConnector of a Machine.

Request

yEnum

<span id="page-154-1"></span>senderCap ability

transmissi onAcknowl edge

usesEndT oEndProte ction

communic ationConn ector

serviceInst ance

155 of 181

*Class* **ServiceInterface**

<span id="page-155-1"></span>event [VariableDataPr](#page-174-5) [ototype](#page-174-5)

<span id="page-155-4"></span>method [ClientServerOp](#page-133-0) [eration](#page-133-0)

> ServiceInterface SubElement

optionalEle ment

<span id="page-155-3"></span>possibleErr

156 of 181

or

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This represents the ability to define a PortInterface that consists of a heterogeneous

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaces *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

<span id="page-155-2"></span>field [Field](#page-142-1) \* aggr This represents the collection of fields defined in

CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Port](#page-149-1)

\* aggr This represents the collection of events defined in the context of a ServiceInterface.

the context of a ServiceInterface.

\* aggr This represents the collection of methods defined in the context of a ServiceInterface.

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

optional elements within the scope of the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation Point.shortLabel; atp.Status=draft

defined in the context of the enclosing

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

\* aggr This aggregation represents the collectionof

enclosing ServiceInterface.

[ApplicationError](#page-128-0) \* aggr This represents the collection of ApplicationErrors

**Table A.52: ServiceInterface**

— AUTOSAR CONFIDENTIAL —

ServiceInterface.

**Tags:** atp.Status=draft

<span id="page-155-0"></span>collection of methods, events and fields.

[Interface,](#page-149-1) [Referrable](#page-151-4) *Attribute Type Mul. Kind Note*

\* aggr Middleware transport layer specific configuration settings for an Event that is defined in the

\* aggr Middleware transport layer specific configuration settings for a Field that is defined in the

\* aggr Middleware transport layer specific configuration

to a middleware transport layer.

settings for a method that is defined in the

for the referenced ServiceInterface element.

0..1 ref Reference to an event that is protected by a

0..1 ref Reference to a field notifier that is protected by a

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

security protocol.

security protocol.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

ServiceInterface.

ServiceInterface.

ServiceInterface.

[ServiceInterface](#page-155-0) 0..1 ref Reference to a ServiceInterface that is deployed

**Table A.53: ServiceInterfaceDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::SecureCommunication *Note* This element allows to secure the communication of the referenced ServiceInterface

dataId PositiveInteger 0..1 attr This attribute defines a unique numerical identifier

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-156-3"></span>**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

*Class* **ServiceInterfaceDeployment (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

ServiceEventDe ployment

ServiceFieldDe ployment

[ServiceMethod](#page-157-8) [Deployment](#page-157-8)

element.

<span id="page-156-5"></span>event ServiceEventDe ployment

<span id="page-156-6"></span>fieldNotifier ServiceFieldDe

157 of 181

ployment

*Class* **ServiceInterfaceElementSecureComConfig**

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

all contained ServiceInterface elements.

<span id="page-156-4"></span>Deployment

<span id="page-156-0"></span>eventDepl oyment

<span id="page-156-2"></span>fieldDeploy ment

<span id="page-156-1"></span>methodDe ployment

<span id="page-156-7"></span>serviceInte rface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Note* Middleware transport layer specific configuration settings for the ServiceInterface and

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable,](#page-151-4) UploadablePackageElement

PositiveInteger 0..1 attr This attribute defines the Id of the Freshness Value.

> 0..1 ref Reference to a field getter call message that is protected by a security protocol.

0..1 ref Reference to a field getter return message that is protected by a security protocol.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-157-8"></span>**Tags:** atp.Status=draft

0..1 ref Reference to a method that is deployed to a middleware transport layer.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Table A.54: ServiceInterfaceElementSecureComConfig**

*Note* This abstract meta-class represents the ability to specify a deployment of a Method to

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

0..1 ref Reference to a method call message that is protected by a security protocol.

0..1 ref Reference to a method return message that is protected by a security protocol.

0..1 ref Reference to the communication security protocol

several RequiredServiceInstances.

0..1 ref Reference to a field setter call message that is protected by a security protocol.

0..1 ref Reference to a field setter return message that is protected by a security protocol.

and its configuration settings that will provide communication security for the referenced ServiceInterfaceElement that is exchanged between a ProvidedServiceInstance and one or

*Attribute Type Mul. Kind Note*

freshnessV alueId

<span id="page-157-5"></span>getterRetur

<span id="page-157-2"></span>methodCal

<span id="page-157-3"></span>methodRet

<span id="page-157-1"></span>secureCo mProps

<span id="page-157-7"></span>setterRetur

n

n

l

urn

<span id="page-157-4"></span>getterCall ServiceFieldDe

ployment

ServiceFieldDe ployment

[ServiceMethod](#page-157-8) [Deployment](#page-157-8)

[ServiceMethod](#page-157-8) [Deployment](#page-157-8)

[SecureComPro](#page-153-1)

[ps](#page-153-1)

<span id="page-157-6"></span>setterCall ServiceFieldDe

ployment

ServiceFieldDe ployment

Deployment

<span id="page-157-0"></span>method [ClientServerOp](#page-133-0) [eration](#page-133-0)

158 of 181

*Class* **ServiceMethodDeployment (abstract)**

a middleware transport layer.

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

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

<span id="page-158-0"></span>**Tags:** atp.Status=draft

serialization.

**Table A.56: SomeipDataPrototypeTransformationProps**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable,](#page-151-4) ServiceEvent

in SomeipDataPrototypeTransformationProps are

SomeipDataPrototypeTransformationProps is able

*Attribute Type Mul. Kind Note*

TransformationPropss

[CompositionDat](#page-134-4) [aPrototypeRef](#page-134-4)

[SwDataDefProp](#page-167-1)

[ApSomeipTrans](#page-125-2) [formationProps](#page-125-2)

*Class* **SomeipEventDeployment**

Deployment

Deployment

*Note* SOME/IP configuration settings for an Event.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[s](#page-167-1)

<span id="page-158-3"></span>dataProtot ype

<span id="page-158-4"></span>networkRe presentatio

<span id="page-158-2"></span>someipTra nsformatio nProps

159 of 181

n

*Attribute Type Mul. Kind Note*

*Class* **SomeipDataPrototypeTransformationProps**

PackageableElement, [Referrable](#page-151-4)

<span id="page-158-1"></span>**Table A.55: ServiceMethodDeployment**

*Note* This meta-class represents the ability to define data transformation props specifically

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable,

**Tags:** atp.Status=draft; atp.recommendedPackage=SomeipDataPrototype

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

for a SOME/IP serialization for a given DataPrototype.

identifies the Event in SOME/IP. This Identifier is sent as part of the Message ID in SOME/IP

SOME/IP segment. This includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional

If this attribute is set to a value and the data length is larger than maximumSegmentLength then the corresponding SOME/IP message will be

segmented into smaller parts that are transmitted

SOME/IP shall wait between the transmissions of

SOME/IP. This Identifier is sent as Eventgroup ID in SOME/IP Service Discovery messages.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

1 attr This attribute defines over which Transport Layer Protocol this event is intended to be sent.

\* ref Reference to an event that is part of the

**Tags:** atp.Status=draft

EventGroup.

PositiveInteger 1 attr Unique Identifier that identifies the EventGroup in

**Table A.58: SomeipEventGroup**

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

[TransportLayer](#page-173-3) [ProtocolEnum](#page-173-3)

*Class* **SomeipEventGroup**

event [SomeipEventDe](#page-158-0) [ployment](#page-158-0)

Deployment

subscriptions.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

maximumS egmentLen

separation Time

<span id="page-159-2"></span>transportPr otocol

<span id="page-159-1"></span>eventGrou

160 of 181

pId

gth

<span id="page-159-3"></span>eventId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that

messages.

PositiveInteger 0..1 attr This attribute describes the length in bytes of the

SOME/IP TP bytes.

over the network.

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

segments.

<span id="page-159-0"></span>**Table A.57: SomeipEventDeployment**

*Note* Grouping of events and notification events inside a ServiceInterface in order to allow

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

<span id="page-160-2"></span>0..1 aggr This aggregation represents the setting of the get

0..1 aggr This aggregation represents the settings of the

0..1 aggr This aggregation represents the settings of the set

SOME/IP segment into which the Method Call Message will be divided. This length field includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes.

If this attribute is set to a value and the data length is larger than maximumSegmentLengthRequest then the corresponding SOME/IP message will be segmented into smaller parts that are transmitted

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-160-0"></span>**Tags:** atp.Status=draft

PositiveInteger 0..1 attr This attribute describes the length in bytes of one

over the network.

— AUTOSAR CONFIDENTIAL —

*Class* **SomeipFieldDeployment**

Deployment

[Deployment](#page-160-0)

[Deployment](#page-160-0)

*Class* **SomeipMethodDeployment**

*Note* SOME/IP configuration settings for a Method.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

Deployment

[Deployment](#page-157-8)

maximumS egmentLen gthReques

t

161 of 181

<span id="page-160-4"></span>get [SomeipMethod](#page-160-0)

<span id="page-160-1"></span>notifier [SomeipEventDe](#page-158-0) [ployment](#page-158-0)

<span id="page-160-3"></span>set [SomeipMethod](#page-160-0)

*Note* SOME/IP configuration settings for a Field.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable,](#page-151-4) ServiceFieldDeployment

method.

notifier.

method

**Table A.59: SomeipFieldDeployment**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable,](#page-151-4) [ServiceMethod](#page-157-8)

SOME/IP segment into which the Method Return Message will be divided. This length field includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional SOME/IP TP bytes.

If this attribute is set to a value and the data length is larger than maximumSegmentLengthResponse then the corresponding SOME/IP message will be segmented into smaller parts that are transmitted

identifies the Method in SOME/IP. This Identifier is sent as part of the Message ID in SOME/IP

SOME/IP shall wait between the transmissions of segments into which the Method Call Message will

SOME/IP shall wait between the transmissions of segments into which the Method Return Message

1 attr This attribute defines over which Transport Layer

0..1 ref Reference to the SomeipEventGroup in the

**Tags:** atp.Status=draft

System Manifest for which the ServiceInstance

related EventGroup settings are valid.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-161-0"></span>Protocol this method is intended to be sent.

PositiveInteger 0..1 attr This attribute describes the length in bytes of one

over the network.

messages.

be divided.

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

will be divided.

**Table A.60: SomeipMethodDeployment**

communication settings on the provided side for each EventGroup separately.

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* The meta-class represents the ability to configure ServiceInstance related

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

<span id="page-161-3"></span>methodId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that

*Attribute Type Mul. Kind Note*

maximumS egmentLen gthRespon

separation TimeRequ

separation TimeResp onse

<span id="page-161-2"></span>transportPr otocol

<span id="page-161-1"></span>eventGrou

162 of 181

p

[TransportLayer](#page-173-3) [ProtocolEnum](#page-173-3)

*Class* **SomeipProvidedEventGroup**

[SomeipEventGr](#page-159-0)

[oup](#page-159-0)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

est

se

trigger the server to change the transmission of

Example: If configured to 0 only unicast will be used. If configured to 1 the first client will be already served by multicast. If configured to 2 the first client will be server with unicast and as soon as the 2nd client arrives both will be served by

This does not influence the handling of initial events, which are served using unicast only.

0..1 aggr Server Timing configuration settings that are

0..1 ref Reference to the SomeipEventGroup in the

0..1 aggr Client Timing configuration settings that are

**Tags:** atp.Status=draft

EventGroup specific.

<span id="page-162-4"></span>**Tags:** atp.Status=draft

System Manifest for which the ServiceInstance

related EventGroup settings are valid.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

EventGroup specific.

<span id="page-162-0"></span>**Tags:** atp.Status=draft

PositiveInteger 1 attr Specifies the number of subscribed clients that

multicast.

**Table A.61: SomeipProvidedEventGroup**

communication settings on the required side for each EventGroup separately.

**Table A.62: SomeipRequiredEventGroup**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance

*Note* This meta-class is used to specify configuration related to service discovery in the

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* The meta-class represents the ability to configure ServiceInstance related

events to multicast.

*Attribute Type Mul. Kind Note*

SomeipSdServe rEventTimingCo

*Class* **SomeipRequiredEventGroup**

**Tags:** atp.Status=draft

[SomeipEventGr](#page-159-0)

[SomeipSdClient](#page-162-4) [EventGroupTimi](#page-162-4)

[ngConfig](#page-162-4)

*Base* ARObject

163 of 181

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdClientEventGroupTimingConfig**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

context of an event group on SOME/IP.

*Base* ARObject, [Referrable](#page-151-4)

[oup](#page-159-0)

nfig

<span id="page-162-3"></span>multicastT hreshold

sdServerE ventConfig

<span id="page-162-1"></span>eventGrou

<span id="page-162-2"></span>sdClientEv entTiming Config

p

messages (e.g. Subscribe Eventgroup after Offer

this event is expected by the client. this value is

name/value pairs conveying additional information

<span id="page-163-3"></span>time in seconds the service find is valid.

0..1 aggr The Service Discovery shall delay answers to

**Tags:** atp.Status=draft

Service).

<span id="page-163-5"></span>timeToLive PositiveInteger 1 attr Defines the time in seconds the subscription of

**Table A.63: SomeipSdClientEventGroupTimingConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* Client specific settings that are relevant for the configuration of SOME/IP

unicast messages triggered by multicast

sent from the client to the server in the

<span id="page-163-0"></span>SD-subscribeEvent message.

\* aggr A sequence of records to store arbitrary

about the named service.

**Tags:** atp.Status=draft

0..1 aggr Controls initial find behavior of clients.

**Tags:** atp.Status=draft

\* aggr A sequence of records to store arbitrary

about the named service.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

name/value pairs conveying additional information

PositiveInteger 1 attr This attribute represents the ability to define the

**Table A.64: SomeipSdClientServiceInstanceConfig**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* Server specific settings that are relevant for the configuration of SOME/IP

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdClientServiceInstanceConfig**

Service-Discovery.

TagWithOptiona

InitialSdDelayC

lValue

onfig

*Base* ARObject

<span id="page-163-2"></span>capabilityR ecord

initialFindB ehavior

<span id="page-163-1"></span>serviceFin dTimeToLi

ve

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdServerServiceInstanceConfig**

Service-Discovery.

TagWithOptiona

lValue

*Base* ARObject

<span id="page-163-4"></span>capabilityR ecord

164 of 181

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

RequestRespon

seDelay

requestRe sponseDel

ay

offer is active, if the delay is set (in seconds).

entries received by multicast in seconds. The Service Discovery shall delay answers to entries that were transported in a multicast SOME/IP-SD

0..1 aggr Maximum/Minimum allowable response delay to

message (e.g. FindService).

<span id="page-164-1"></span>**Tags:** atp.Status=draft

0..1 aggr Controls offer behavior of the server.

**Tags:** atp.Status=draft

TimeValue 0..1 attr Optional attribute to define cyclic offers. Cyclic

PositiveInteger 1 attr Defines the time in seconds the service offer is valid.

CommunicationConnector of a Machine. In this step the network configuration (IP Address, Transport Protocol, Port Number) for the ServiceInstance is defined.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstanceToMachine

PositiveInteger 0..1 attr UdpPort configuration that is used for Event

exceeded.

— AUTOSAR CONFIDENTIAL —

PackageableElement, [Referrable,](#page-151-4) [ServiceInstanceToMachineMapping,](#page-154-0) Uploadable

communication in the IP-Multicast case.

SOME/IP Service Discovery: Send in the SD-SubscribeEventGroupAck Message to client

Event: This is the destination-port where the server sends the multicast event messages if the

ProvidedEventGroupInSomeipServiceInstance is

(answer to SD-SubscribeEventGroup).

mulicastThreshold of the corresponding

EventGroupSubscribeAck message for all available EventGroups that are available in the

EventGroupSubscribeAck message for all available EventGroups that are available in the

0..1 attr Multicast IPv4 Address that is transmitted in the

ProvidedSomeipServiceInstance.

0..1 attr Multicast IPv6 Address that is transmitted in the

ProvidedSomeipServiceInstance.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Table A.65: SomeipSdServerServiceInstanceConfig**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstanceMapping

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable,

*Attribute Type Mul. Kind Note*

*Class* **SomeipServiceInstanceToMachineMapping**

*Note* This meta-class allows to map SomeipServiceInstances to a

InitialSdDelayC

RequestRespon

onfig

seDelay

Mappings

PackageElement

Ip4AddressStrin

Ip6AddressStrin

g

g

*Attribute Type Mul. Kind Note*

initialOffer Behavior

offerCyclic Delay

requestRe sponseDel

<span id="page-164-0"></span>serviceOff erTimeToL

<span id="page-164-4"></span>eventMulti castUdpPo

<span id="page-164-2"></span>ipv4Multica stIpAddres

<span id="page-164-3"></span>ipv6Multica stIpAddres

165 of 181

s

s

rt

ay

ive

Event communication in IP-Unicast case.

SD-find) or clients (SD-offer).

SOME/IP Service Discovery: PortNumber that is sent in the SD-Offer Message to client (answer on

Method: This is the destination-port where the server accepts the method call messages (from the clients). This is the source-port where the server sends the method response messages (to

Event: This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast case.

SOME/IP Service Discovery: PortNumber that is sent in the SD-Offer Message to client (answer on

Method: This is the destination-port where the server accepts the method call messages (from the clients). This is the source-port where the server sends the method response messages (to

<span id="page-165-0"></span>Event: This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast case.

Event communication in IP-Unicast case.

SD-find) or clients (SD-offer).

*Attribute Type Mul. Kind Note*

*Class* **SomeipServiceInterfaceDeployment**

*Attribute Type Mul. Kind Note*

*Note* SOME/IP configuration settings for a ServiceInterface.

Deployment

Element

[oup](#page-159-0)

[SomeipEventGr](#page-159-0)

eventGrou

166 of 181

p

<span id="page-165-2"></span>tcpPort PositiveInteger 0..1 attr TcpPort configuration that is used for Method and

the client).

the client).

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceDeployments

PackageableElement, [Referrable,](#page-151-4) [ServiceInterfaceDeployment,](#page-156-4) UploadablePackage

\* aggr SOME/IP EventGroups that are defined within the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

SOME/IP ServiceClass.

**Tags:** atp.Status=draft

**Table A.66: SomeipServiceInstanceToMachineMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInterface

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

<span id="page-165-1"></span>udpPort PositiveInteger 0..1 attr UdpPort configuration that is used for Method and

ServiceInterface in SOME/IP. This Identifier is sent as Service ID in SOME/IP Service Discovery

*Attribute Type Mul. Kind Note*

[SomeipServiceI](#page-166-1) [nterfaceVersion](#page-166-1)

*Class* **SomeipServiceInterfaceVersion**

ServiceInterface.

AnyVersionStrin

AnyVersionStrin

*Package* M2::MSR::AsamHdo::BaseTypes

*Attribute Type Mul. Kind Note* – – – – –

*Base* ARObject

g

g

*Class* **SwBaseType**

<span id="page-166-2"></span>majorVersi

<span id="page-166-3"></span>minorVersi

167 of 181

on

on

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

PositiveInteger 1 attr Unique Identifier that identifies the

messages.

Service.

**Table A.67: SomeipServiceInterfaceDeployment**

<span id="page-166-5"></span>**Table A.68: SomeipServiceInterfaceVersion**

*Note* This meta-class represents a base type used within ECU software.

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, [BaseType,](#page-131-2) Collectable

Element, [Identifiable,](#page-143-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-151-4)

**Table A.69: SwBaseType**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.recommendedPackage=BaseTypes

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* This meta-class represents the ability to describe a version of a SOME/IP

1 aggr The SOME/IP major and minor Version of the

1 attr Major Version of the ServiceInterface. Value can

1 attr Minor Version of the ServiceInterface. Value can

be set to a number that represents the Major Version of the searched service or to ANY.

be set to a number that represents the Minor Version of the searched service or to ANY.

<span id="page-166-1"></span>**Tags:** atp.Status=draft

<span id="page-166-0"></span>serviceInte rfaceId

<span id="page-166-4"></span>serviceInte rfaceVersi

on

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base* ARObject

additionalN ativeType Qualifier

168 of 181

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

<span id="page-167-0"></span>baseType [SwBaseType](#page-166-5) 0..1 ref Base type associated with the containing data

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

<span id="page-167-1"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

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

[CompuMethod](#page-135-0) 0..1 ref Computation method associated with the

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

specifying the memory section itself.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** xml.sequenceOffset=30

data element.

calibrating.

SwAddrMethod 0..1 ref Addressing method related to this data object. Via

stepSize Float 0..1 attr This attribute can be used to define a value which

— AUTOSAR CONFIDENTIAL —

• the target type of a pointer (see

not refer to a base type directly

is added to or subtracted from the value of a DataPrototype when using up/down keys while

an association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already

and calibration system.

0..1 ref This association denotes the

*Attribute Type Mul. Kind Note*

DisplayFormatS

[Implementation](#page-144-0) [DataType](#page-144-0)

ValueSpecificati

on

tring

compuMet hod

displayFor mat

<span id="page-168-0"></span>implement ationDataT

invalidValu

swAddrMet

hod

169 of 181

e

ype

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

SwBitRepresent

SwCalibrationA ccessEnum

SwCalprmAxisS

SwVariableRefP

SwDataDepend

SwVariableRefP

SwImplPolicyEn

ation

et

roxy

ency

roxy

um

swAlignme

swBitRepr esentation

swCalibrati onAccess

swCalprm AxisSet

swCompari sonVariabl

swDataDe pendency

swHostVar iable

swImplPoli

170 of 181

cy

e

nt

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

swIntende dResolutio

swInterpol ationMetho

swPointerT argetProps

swRecordL ayout

swRefresh Timing

171 of 181

SwPointerTarge

SwRecordLayo

Multidimensiona

tProps

ut

lTime

d

n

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

[SwTextProps](#page-171-2) 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

<span id="page-171-2"></span>**Table A.70: SwDataDefProps**

*Note* This meta-class expresses particular properties applicable to strings in variables or

<span id="page-171-1"></span>baseType [SwBaseType](#page-166-5) 0..1 ref This is the base type of one character in the string.

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

*Attribute Type Mul. Kind Note*

[ApplicationPrimi](#page-128-3) [tiveDataType](#page-128-3)

*Package* M2::MSR::DataDictionary::DataDefProperties

calibration parameters.

ArraySizeSema nticsEnum

*Attribute Type Mul. Kind Note*

*Class* **SwTextProps**

*Base* ARObject

arraySizeS emantics

172 of 181

<span id="page-171-0"></span>swTextPro

swValueBl ockSize

valueAxisD ataType

ps

Integer 0..1 attr Filler character for text parameter to pad up to the

arraySizeSemantics.

Integer 1 attr Specifies the maximum text size in characters.

<span id="page-172-1"></span>**Table A.71: SwTextProps**

*Note* This meta-class represents the ability to attach with the symbol attribute a symbolic

<span id="page-172-0"></span>**Table A.72: SymbolProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::SecureCommunication

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable,](#page-151-4) [SecureComProps](#page-153-1)

TlsCipherSuite \* aggr Collection of supported cipher suites that are used

**Tags:** atp.Status=draft

connection.

**Table A.73: TlsSecureComProps**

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

swFillChar acter

swMaxTex tSize

*Class* **SymbolProps**

RTE source code.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Class* **TlsSecureComProps**

supported CipherSuit

173 of 181

e

*Base* ARObject, [ImplementationProps,](#page-146-2) [Referrable](#page-151-4) *Attribute Type Mul. Kind Note* – – – – –

\* ref This represents the reference to one or several events of one ServiceInterface.

fields of one ServiceInterface.

\* ref This represents the reference to one or several methods of one ServiceInterface.

0..1 ref This represents the reference to the applicable

\* aggr Mapping that assigns serialization properties to elements of a ServiceInterface.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-173-3"></span>**Tags:** atp.Status=draft

<span id="page-173-4"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Serialization properties.

<span id="page-173-0"></span>**Tags:** atp.Status=draft

*Class* **TransformationPropsToServiceInterfaceElementMapping**

*Base* ARObject, [Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

**Tags:** atp.Status=draft

event [VariableDataPr](#page-174-5) [ototype](#page-174-5)

method [ClientServerOp](#page-133-0) [eration](#page-133-0)

Props

<span id="page-173-1"></span>mapping [Transformation](#page-173-4)

*Literal Description*

174 of 181

Transformation

InterfaceMappingSets

[PropsToService](#page-173-4) [InterfaceElemen](#page-173-4) [tMapping](#page-173-4)

*Enumeration* **TransportLayerProtocolEnum**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

PackageableElement, [Referrable](#page-151-4)

<span id="page-173-2"></span>transforma tionProps

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure *Note* This meta-class represents the ability to associate a ServiceInterface element with

field [Field](#page-142-1) \* ref This represents the reference to one or several

**Table A.74: TransformationPropsToServiceInterfaceElementMapping**

**Tags:** atp.Status=draft; atp.recommendedPackage=TransformationPropsToService

*Class* **TransformationPropsToServiceInterfaceElementMappingSet**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration *Note* Collection of TransformationPropsToServiceInterfaceElementMappings.

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-143-1) MultilanguageReferrable,

**Table A.75: TransformationPropsToServiceInterfaceElementMappingSet**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::ServiceInstance *Note* This enumeration allows to choose a TCP/IP transport layer protocol.

TransformationProps. The referenced elements of the Service Interface will be serialized according to the settings defined in the TransformationProps.

<span id="page-174-4"></span>tcp Transmission control protocol

<span id="page-174-3"></span>udp User datagram protocol

*Class* **VariableDataPrototype**

initValue ValueSpecificati on

<span id="page-174-2"></span>**B.1.1 Added Traceables in 17-10**

[\[SWS\\_CM\\_00007\]](#page-111-5) Service skeleton Field class [\[SWS\\_CM\\_00112\]](#page-123-4) Method to get the value of a field [\[SWS\\_CM\\_00113\]](#page-123-3) Method to set the value of a field

[\[SWS\\_CM\\_00115\]](#page-116-3) Existence of RegisterGetHandler method

[\[SWS\\_CM\\_00117\]](#page-116-5) Existence of the RegisterSetHandler method

[\[SWS\\_CM\\_00128\]](#page-117-4) Ensuring the existence of valid Field values

[\[SWS\\_CM\\_00120\]](#page-123-5) Provision of an update notification event for a Field

[\[SWS\\_CM\\_00114\]](#page-116-2) Registering Getters

[\[SWS\\_CM\\_00116\]](#page-116-4) Registering Setters

[\[SWS\\_CM\\_00119\]](#page-116-6) Update Function

175 of 181

**Number Heading**

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

<span id="page-174-0"></span>**B History of Specification Items**

**according to AUTOSAR Release 17-10**

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

<span id="page-174-5"></span>**Table A.76: TransportLayerProtocolEnum**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

**Table A.77: VariableDataPrototype**

<span id="page-174-1"></span>**B.1 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

0..1 aggr Specifies initial value(s) of the

VariableDataPrototype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-130-5) [DataPrototype,](#page-137-0)

[Identifiable,](#page-143-1) MultilanguageReferrable, [Referrable](#page-151-4)

**Number Heading**

[\[SWS\\_CM\\_00252\]](#page-56-0) [\[SWS\\_CM\\_00253\]](#page-56-1) [\[SWS\\_CM\\_00254\]](#page-56-2) [\[SWS\\_CM\\_00255\]](#page-57-0) [\[SWS\\_CM\\_00256\]](#page-57-1) [\[SWS\\_CM\\_00257\]](#page-63-0) [\[SWS\\_CM\\_00258\]](#page-64-0) [\[SWS\\_CM\\_00259\]](#page-64-1) [\[SWS\\_CM\\_00260\]](#page-65-0) [\[SWS\\_CM\\_00262\]](#page-67-0) [\[SWS\\_CM\\_00263\]](#page-67-1) [\[SWS\\_CM\\_00264\]](#page-68-0) [\[SWS\\_CM\\_00265\]](#page-68-1)

[\[SWS\\_CM\\_10268\]](#page-56-4) [\[SWS\\_CM\\_10269\]](#page-57-4) [\[SWS\\_CM\\_10270\]](#page-57-5) [\[SWS\\_CM\\_10271\]](#page-61-1) [\[SWS\\_CM\\_10272\]](#page-61-2) [\[SWS\\_CM\\_10273\]](#page-61-3) [\[SWS\\_CM\\_10274\]](#page-61-4) [\[SWS\\_CM\\_10275\]](#page-62-1) [\[SWS\\_CM\\_10276\]](#page-62-2) [\[SWS\\_CM\\_10277\]](#page-62-3) [\[SWS\\_CM\\_10278\]](#page-62-4) [\[SWS\\_CM\\_10279\]](#page-64-4) [\[SWS\\_CM\\_10280\]](#page-64-5) [\[SWS\\_CM\\_10281\]](#page-65-4) [\[SWS\\_CM\\_10282\]](#page-67-4) [\[SWS\\_CM\\_10283\]](#page-68-4) [\[SWS\\_CM\\_10284\]](#page-68-5)

176 of 181

[\[SWS\\_CM\\_00129\]](#page-117-5) Ensuring existence of SetHandler

[\[SWS\\_CM\\_00182\]](#page-120-3) Event Receive Handler call serialization

[\[SWS\\_CM\\_00266\]](#page-120-1) FilterFunction for incoming event filtering [\[SWS\\_CM\\_00427\]](#page-102-2) String Data Type with [baseTypeSize](#page-131-5) of 16

[\[SWS\\_CM\\_10285\]](#page-59-2) Responsibility of proper string encoding [\[SWS\\_CM\\_10286\]](#page-60-8) Encoding mismatch in input configurations

[\[SWS\\_CM\\_01031\]](#page-76-1) Service fields namespace

[\[SWS\\_CM\\_00428\]](#page-101-5) Element specification typed by String Data Type with [baseTypeSize](#page-131-5) of 16

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00132\]](#page-123-6) Existence of getter method [\[SWS\\_CM\\_00133\]](#page-123-7) Existence of the set method

[\[SWS\\_CM\\_00183\]](#page-121-1) Disable service event trigger

**Number Heading**

[\[SWS\\_CM\\_10287\]](#page-36-1) Conditions for sending of a SOME/IP event message

[\[SWS\\_CM\\_10292\]](#page-37-1) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10297\]](#page-39-1) Conditions for sending of a SOME/IP request message

[\[SWS\\_CM\\_10302\]](#page-40-0) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10308\]](#page-42-0) Conditions for sending of a SOME/IP response message

[\[SWS\\_CM\\_10313\]](#page-44-0) Checks for a received SOME/IP response message

[\[SWS\\_CM\\_10319\]](#page-46-1) Conditions for sending of a SOME/IP event message

[\[SWS\\_CM\\_10324\]](#page-47-2) Checks for a received SOME/IP event message

[\[SWS\\_CM\\_10320\]](#page-46-2) Transport protocol for sending of a SOME/IP event message

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10316\]](#page-45-0) Deserializing the payload - response mesages

[\[SWS\\_CM\\_10309\]](#page-42-1) Transport protocol for sending of a SOME/IP response message

[\[SWS\\_CM\\_10298\]](#page-39-2) Transport protocol for sending of a SOME/IP request message

[\[SWS\\_CM\\_10289\]](#page-36-3) Source of a SOME/IP event message [\[SWS\\_CM\\_10290\]](#page-36-4) Destination of a SOME/IP event message [\[SWS\\_CM\\_10291\]](#page-37-0) Content of the SOME/IP event message

[\[SWS\\_CM\\_10299\]](#page-39-3) Source of a SOME/IP request message [\[SWS\\_CM\\_10300\]](#page-39-4) Destination of a SOME/IP request message [\[SWS\\_CM\\_10301\]](#page-39-5) Content of the SOME/IP request message

[\[SWS\\_CM\\_10293\]](#page-38-0) Identifying the right event [\[SWS\\_CM\\_10294\]](#page-38-1) Deserializing the payload [\[SWS\\_CM\\_10295\]](#page-38-2) Store the received event data

[\[SWS\\_CM\\_10296\]](#page-38-3) Invoke receive handler

[\[SWS\\_CM\\_10303\]](#page-41-0) Identifying the right method [\[SWS\\_CM\\_10304\]](#page-41-1) Deserializing the payload

[\[SWS\\_CM\\_10314\]](#page-44-1) Identifying the right method [\[SWS\\_CM\\_10315\]](#page-44-2) Discarding orphaned responses

[\[SWS\\_CM\\_10317\]](#page-45-1) Making the Future ready

[\[SWS\\_CM\\_10325\]](#page-48-0) Identifying the right event [\[SWS\\_CM\\_10326\]](#page-48-1) Deserializing the payload

177 of 181

[\[SWS\\_CM\\_10318\]](#page-46-4) Invoke the notification function

[\[SWS\\_CM\\_10321\]](#page-46-3) Source of a SOME/IP event message [\[SWS\\_CM\\_10322\]](#page-47-0) Destination of a SOME/IP event message [\[SWS\\_CM\\_10323\]](#page-47-1) Content of the SOME/IP event message

[\[SWS\\_CM\\_10305\]](#page-41-2) Store the received method data [\[SWS\\_CM\\_10306\]](#page-41-3) Invoke the method - event driven [\[SWS\\_CM\\_10307\]](#page-41-4) Invoke the method - polling

[\[SWS\\_CM\\_10310\]](#page-42-2) Source of a SOME/IP response message [\[SWS\\_CM\\_10311\]](#page-42-3) Destination of a SOME/IP response message [\[SWS\\_CM\\_10312\]](#page-42-4) Content of the SOME/IP response message

[\[SWS\\_CM\\_10288\]](#page-36-2) Transport protocol for sending of a SOME/IP event message

**Number Heading**

[\[SWS\\_CM\\_10327\]](#page-48-2) Store the received event data

[\[SWS\\_CM\\_10335\]](#page-50-0) Identifying the right method [\[SWS\\_CM\\_10336\]](#page-50-1) Deserializing the payload

[\[SWS\\_CM\\_10346\]](#page-53-4) Identifying the right method [\[SWS\\_CM\\_10347\]](#page-53-5) Discarding orphaned responses

[\[SWS\\_CM\\_10348\]](#page-53-6) Deserializing the payload [\[SWS\\_CM\\_10349\]](#page-53-7) Making the Future ready

[\[SWS\\_CM\\_10350\]](#page-53-8) Invoke the notification function [\[SWS\\_CM\\_10351\]](#page-76-2) Service application errors

[\[SWS\\_CM\\_10337\]](#page-51-0) Store the received method data

[\[SWS\\_CM\\_10331\]](#page-49-0) Source of a SOME/IP request message [\[SWS\\_CM\\_10332\]](#page-49-1) Destination of a SOME/IP request message [\[SWS\\_CM\\_10333\]](#page-49-2) Content of the SOME/IP request message

[\[SWS\\_CM\\_10329\]](#page-48-4) Conditions for sending of a SOME/IP request message

[\[SWS\\_CM\\_10334\]](#page-50-2) Checks for a received SOME/IP request message

[\[SWS\\_CM\\_10338\]](#page-51-1) Invoke the registered set/get handlers - event driven

[\[SWS\\_CM\\_10345\]](#page-52-1) Checks for a received SOME/IP response message

[\[SWS\\_CM\\_10352\]](#page-107-1) Definition of ServiceNotAvailableException [\[SWS\\_CM\\_10353\]](#page-107-2) Use of ServiceNotAvailableException [\[SWS\\_CM\\_10354\]](#page-108-0) Definition of ApplicationErrorException [\[SWS\\_CM\\_10355\]](#page-108-1) Use of ApplicationErrorException

[\[SWS\\_CM\\_10357\]](#page-44-3) Distinguishing errors from normal responses

[\[SWS\\_CM\\_10359\]](#page-45-2) Deserializing the payload - error response mesages

[\[SWS\\_CM\\_10362\]](#page-115-3) Raising checked exceptions for application errors

[\[SWS\\_CM\\_10358\]](#page-45-3) Identifying the right application error

[\[SWS\\_CM\\_10371\]](#page-122-0) Context of thrown checked exceptions

[\[SWS\\_CM\\_90101\]](#page-71-0) Secure channel creation

[\[SWS\\_CM\\_10361\]](#page-55-2)

[\[SWS\\_CM\\_11262\]](#page-54-5) [\[SWS\\_CM\\_11263\]](#page-54-6)

178 of 181

[\[SWS\\_CM\\_10356\]](#page-108-2) Definition of sub-classes of ApplicationErrorException

[\[SWS\\_CM\\_10370\]](#page-78-5) Data Type definitions for Application Errors in Common header file

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_10340\]](#page-51-3) Conditions for sending of a SOME/IP response message

[\[SWS\\_CM\\_10341\]](#page-51-4) Transport protocol for sending of a SOME/IP response message

[\[SWS\\_CM\\_10339\]](#page-51-2) Invoke the registered set/get handlers - polling

[\[SWS\\_CM\\_10342\]](#page-51-5) Source of a SOME/IP response message [\[SWS\\_CM\\_10343\]](#page-51-6) Destination of a SOME/IP response message [\[SWS\\_CM\\_10344\]](#page-52-0) Content of the SOME/IP response message

[\[SWS\\_CM\\_10330\]](#page-48-5) Transport protocol for sending of a SOME/IP request message

[\[SWS\\_CM\\_10328\]](#page-48-3) Invoke receive handler

**Number Heading**

[\[SWS\\_CM\\_90401\]](#page-25-1) [\[SWS\\_CM\\_90402\]](#page-24-2) [\[SWS\\_CM\\_90403\]](#page-25-2) [\[SWS\\_CM\\_90404\]](#page-25-3) [\[SWS\\_CM\\_90405\]](#page-26-1) [\[SWS\\_CM\\_90406\]](#page-26-2) [\[SWS\\_CM\\_90407\]](#page-27-0) [\[SWS\\_CM\\_90408\]](#page-28-6) [\[SWS\\_CM\\_90409\]](#page-28-7) [\[SWS\\_CM\\_90410\]](#page-28-8) [\[SWS\\_CM\\_90411\]](#page-28-2) [\[SWS\\_CM\\_90412\]](#page-28-9) [\[SWS\\_CM\\_90413\]](#page-28-3) [\[SWS\\_CM\\_90414\]](#page-28-10) [\[SWS\\_CM\\_90415\]](#page-28-11) [\[SWS\\_CM\\_90416\]](#page-28-4) [\[SWS\\_CM\\_90417\]](#page-28-5) [\[SWS\\_CM\\_90418\]](#page-29-7) [\[SWS\\_CM\\_90419\]](#page-29-8)

[\[SWS\\_CM\\_90102\]](#page-71-1) Using secure channels

[\[SWS\\_CM\\_90107\]](#page-72-3) TLS secure channel for fields

[\[SWS\\_CM\\_90420\]](#page-84-2) E2ECheckStatus of a sample

[\[SWS\\_CM\\_90422\]](#page-109-2) ara::e2e:state\_machine::State

[SWS\_CM\_90425] Namespace of Sample Pointer

[\[SWS\\_CM\\_90432\]](#page-84-3) Functionality of Sample Pointer

[\[SWS\\_CM\\_90423\]](#page-110-0) E2EResult

[\[SWS\\_CM\\_90430\]](#page-25-4) [\[SWS\\_CM\\_90431\]](#page-29-9)

179 of 181

[\[SWS\\_CM\\_90424\]](#page-120-4) Provide E2E Result

<span id="page-178-0"></span>**B.1.2 Changed Traceables in 17-10**

[\[SWS\\_CM\\_90421\]](#page-109-1) ara::e2e:state\_machine::E2E check status

**Table B.1: Added Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_90108\]](#page-73-0) SecOC secure channel for methods [\[SWS\\_CM\\_90109\]](#page-73-1) SecOC secure channel for events [\[SWS\\_CM\\_90110\]](#page-73-2) SecOC secure channel for fields

[\[SWS\\_CM\\_90103\]](#page-71-2) TLS secure channel for methods using reliable transport [\[SWS\\_CM\\_90104\]](#page-72-0) DTLS secure channel for methods using unreliable transport

[\[SWS\\_CM\\_90105\]](#page-72-1) TLS secure channel for events using reliable transport [\[SWS\\_CM\\_90106\]](#page-72-2) DTLS secure channel for events using unreliable transport

**Number Heading**

[\[SWS\\_CM\\_00122\]](#page-117-2) Find service with immediately returned request

[\[SWS\\_CM\\_00123\]](#page-117-3) Find service with handler registration

[\[SWS\\_CM\\_00171\]](#page-119-4) Receive a service event using polling

[\[SWS\\_CM\\_00195\]](#page-122-3) Retrieving results of the method call [\[SWS\\_CM\\_00202\]](#page-30-0) SOME/IP FindService message [\[SWS\\_CM\\_00203\]](#page-31-0) SOME/IP OfferService message

[\[SWS\\_CM\\_00205\]](#page-32-0) SOME/IP SubscribeEventgroup message [\[SWS\\_CM\\_00206\]](#page-34-0) SOME/IP SubscribeEventgroupAck message

[\[SWS\\_CM\\_00346\]](#page-92-1) Promise::set\_value, forwarding reference version

[\[SWS\\_CM\\_00420\]](#page-101-4) Element specification typed by String Data Type with [baseTypeSize](#page-131-5) of 8

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_01016\]](#page-78-3) Data Type definitions for AUTOSAR Data Types in Common header file

[\[SWS\\_CM\\_00406\]](#page-102-1) String Data Type with [baseTypeSize](#page-131-5) of 8

[\[SWS\\_CM\\_01010\]](#page-80-2) Service Identifier and Service Version Classes

[\[SWS\\_CM\\_01019\]](#page-79-0) Data Type declarations in Types header file

[\[SWS\\_CM\\_00124\]](#page-118-1) Find service handler behavior

[\[SWS\\_CM\\_00181\]](#page-120-2) Enable service event trigger

[\[SWS\\_CM\\_00300\]](#page-83-3) Event Cache Update Policy [\[SWS\\_CM\\_00302\]](#page-81-0) Instance Identifier Class [\[SWS\\_CM\\_00303\]](#page-81-1) Find Service Handle [\[SWS\\_CM\\_00304\]](#page-83-1) Service Handle Container [\[SWS\\_CM\\_00305\]](#page-83-2) Find Service Handler

[\[SWS\\_CM\\_00308\]](#page-85-2) Sample Allocatee Pointer [\[SWS\\_CM\\_00309\]](#page-85-3) Event Receive Handler [\[SWS\\_CM\\_00310\]](#page-85-0) Subscription State [\[SWS\\_CM\\_00312\]](#page-82-0) Handle Type Class

[\[SWS\\_CM\\_00409\]](#page-104-1) Associative Map Data Type

[\[SWS\\_CM\\_00306\]](#page-84-0) Sample Pointer [\[SWS\\_CM\\_00307\]](#page-84-1) Sample Container

[\[SWS\\_CM\\_10242\]](#page-60-6) UTF-8 Strings [\[SWS\\_CM\\_10243\]](#page-61-0) UTF-16 Strings

[\[SWS\\_CM\\_10245\]](#page-62-0) Serialization of strings [\[SWS\\_CM\\_10247\]](#page-63-1) Deserialization of strings

[\[SWS\\_CM\\_10017\]](#page-54-4) [\[SWS\\_CM\\_10034\]](#page-53-1) [\[SWS\\_CM\\_10059\]](#page-60-4)

[\[SWS\\_CM\\_10252\]](#page-56-3) [\[SWS\\_CM\\_10253\]](#page-57-3) [\[SWS\\_CM\\_10256\]](#page-64-2) [\[SWS\\_CM\\_10257\]](#page-65-3) [\[SWS\\_CM\\_10258\]](#page-64-3) [\[SWS\\_CM\\_10260\]](#page-54-1)

180 of 181

**Number Heading**

<span id="page-180-0"></span>**B.1.3 Deleted Traceables in 17-10**

[SWS\_CM\_01003] Inclusion protection

**Number Heading**

181 of 181

[\[SWS\\_CM\\_10262\]](#page-67-3) Insertion of an associative map length field [\[SWS\\_CM\\_10264\]](#page-68-2) Size of the associative map length field [\[SWS\\_CM\\_10267\]](#page-68-3) Insertion of an associative map length field

**Table B.2: Changed Traceables in 17-10**

**Table B.3: Deleted Traceables in 17-10**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement