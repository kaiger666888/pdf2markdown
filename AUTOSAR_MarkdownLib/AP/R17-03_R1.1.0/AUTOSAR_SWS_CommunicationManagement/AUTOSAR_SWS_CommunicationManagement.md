**Document Title** Specification of Communication

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 717

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 108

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

2 of 108

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other functional clusters](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-14-0) 15

[8 Communication API specification](#page-35-0) 36

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[8.1 C++ language binding](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.1.1 API Header files](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.1.1.1 Service header files](#page-35-3) . . . . . . . . . . . . . . . . . . 36 [8.1.1.2 Common header file](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [8.1.1.3 Types header file](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [8.1.2 API Data Types](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.1.2.1 Service Identifier Data Types](#page-39-2) . . . . . . . . . . . . . 40 [8.1.2.2 Event Related Data Types](#page-42-0) . . . . . . . . . . . . . . . 43 [8.1.2.3 Method Related Data Types](#page-43-0) . . . . . . . . . . . . . . 44 [8.1.2.4 Generic Data Types](#page-43-1) . . . . . . . . . . . . . . . . . . 44 [8.1.2.5 Communication Payload Data Types](#page-49-0) . . . . . . . . . 50 [8.1.3 API Reference](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.1.3.1 Offer service](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63 [8.1.3.2 Stop service offer](#page-62-1) . . . . . . . . . . . . . . . . . . . . 63 [8.1.3.3 Find service](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [8.1.3.4 Service skeleton creation](#page-64-0) . . . . . . . . . . . . . . . 65 [8.1.3.5 Service proxy creation](#page-64-1) . . . . . . . . . . . . . . . . . 65

[7.1 General description](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Architectural concepts](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 Design decisions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.3 Communication paradigms](#page-17-0) . . . . . . . . . . . . . . . . . . . 18 [7.2 Network binding](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 SOME/IP Network binding](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [7.2.1.1 Service Discovery](#page-19-1) . . . . . . . . . . . . . . . . . . . 20 [7.2.1.2 Serialization of Payload](#page-25-0) . . . . . . . . . . . . . . . . 26

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . 8 [3.3 Related specification](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 108

[8.1.3.6 Subscribe service event](#page-64-2) . . . . . . . . . . . . . . . . 65 [8.1.3.7 Stop event subscription](#page-65-0) . . . . . . . . . . . . . . . . 66 [8.1.3.8 Send event](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . 66 [8.1.3.9 Receive event using polling](#page-66-0) . . . . . . . . . . . . . . 67 [8.1.3.10 Receive event by getting triggered](#page-67-0) . . . . . . . . . . 68 [8.1.3.11 Provide a service method](#page-67-1) . . . . . . . . . . . . . . . 68 [8.1.3.12 Processing of service methods](#page-68-0) . . . . . . . . . . . . 69 [8.1.3.13 Call a service method](#page-69-0) . . . . . . . . . . . . . . . . . 70

[A Mentioned Class Tables](#page-71-0) 72

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

4 of 108

<span id="page-4-0"></span>**1 Introduction and functional overview**

ager software for central brokering and configuration.

and behavior descriptions of the ara::com API,

AUTOSAR platform foundation.

5 of 108

This document contains the requirements on the functionality, API and the configuration of the AUTOSAR Adaptive Communication Management as part of the Adaptive

The Communication Management realizes Service Oriented Communication between Adaptive AUTOSAR Applications for all levels of communication, e.g. IntraProcess, InterProcess, InterMachine. It consists of potentially generated Service Provider Skeletons and Service Requester Proxies and optionally the generic Communication Man-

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

**Abbreviation / Acronym: Description:**

**Terms: Description:**

6 of 108

The glossary below includes acronyms and abbreviations relevant to the Communica-

Service Binding Act of connecting a Service Requester to a concrete Service Instance of a Service Provider. Multi-Binding Multi-Binding describes setups having multiple connections im-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion Management that are not included in the AUTOSAR glossary [\[2\]](#page-6-3).

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_EXP\_ARAComAPI

<span id="page-6-4"></span>[3] Requirements on Communication Management AUTOSAR\_RS\_CommunicationManagement

<span id="page-6-6"></span>[5] SOME/IP Service Discovery Protocol Specification

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-6-1"></span>**3.1 Input documents**

<span id="page-6-3"></span>[2] Glossary

<span id="page-6-2"></span>[1] Explanation of ara::com API

AUTOSAR\_TR\_Glossary

<span id="page-6-5"></span>[4] SOME/IP Protocol Specification

<span id="page-6-7"></span>[6] Specification of Platform Types

AUTOSAR\_SWS\_PlatformTypes

http://www.ietf.org/rfc/rfc3629.txt

<span id="page-6-9"></span>[8] UTF-16, an encoding of ISO 10646 http://www.ietf.org/rfc/rfc2781.txt

<span id="page-6-11"></span>[10] Methodology for Adaptive Platform

AUTOSAR\_SWS\_General

C++ extensions for concurrency

<span id="page-6-16"></span>[15] Software Component Template

<span id="page-6-13"></span>[12] C++ concepts: Container

<http://www.iso.org>

<http://www.iso.org>

7 of 108

<span id="page-6-10"></span>[9] Specification of Manifest

<span id="page-6-8"></span>[7] UTF-8, a transformation format of ISO 10646

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_TR\_AdaptiveMethodology

<span id="page-6-12"></span>[11] General Specification of Adaptive Platform

<http://en.cppreference.com/w/cpp/concept/Container>

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-6-14"></span>[13] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-6-15"></span>[14] ISO/IEC TS 19571:2016, Programming Languages – Technical specification for

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-7-0"></span>**3.2 Related standards and norms**

<span id="page-7-1"></span>**3.3 Related specification**

See chapter [3.1.](#page-6-1)

See chapter [3.1.](#page-6-1)

8 of 108

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-8-0"></span>**4 Constraints and assumptions**

• **[ApplicationError](#page-73-0)s of methods**

• **Exceptions in C++ language binding**

arguments of the method signatures.

*Subscription* of *Explanation of ara::com API* [\[1\]](#page-6-2).

The following functionality is treated as critical but not worked out currently:

to output parameters).

• **SubscriptionState**

• **Local Buffer Overruns**

No restrictions to applicability.

9 of 108

<span id="page-8-2"></span>**4.2 Applicability to car domains**

The current version of this document is missing some functionality which is not standardized and specified within the *SWS Communication Management* document but described in *Explanation of ara::com API* [\[1\]](#page-6-2) and implemented in the demonstrator

Attributes will be transported over the SOME/IP binding as Fields. For preliminary information how this should look like from the point of view of applications, please

[ApplicationError](#page-73-0)s are used to specify the results of operations (additionally

The [ArgumentDataPrototype](#page-75-0)s of methods which are referenced by [Appli](#page-73-0)[cationError](#page-73-0).[errorContext](#page-74-0) will not be treated as output parameters but as C++ exception objects. Therefore these parameters will not be included in the

The state of a service subscription will be accessible by using the function Get-SubscriptionState(). For preliminary information how this should look like from the point of view of applications, please refer to chapter *6.1.3.2 Monitoring Event*

Currently it is not specified what happens if local buffers are full because the

application accesses data slower than they are received over the network.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

refer to chapter *6.1.5 Fields* of *Explanation of ara::com API* [\[1\]](#page-6-2).

<span id="page-8-1"></span>**4.1 Limitations**

• **Attributes**

code:

<span id="page-9-0"></span>**5 Dependencies to other functional clusters**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

There are currently no dependencies to other functional clusters.

10 of 108

[\[SWS\\_CM\\_01001\]](#page-38-1) [\[SWS\\_CM\\_01002\]](#page-35-4) [\[SWS\\_CM\\_01003\]](#page-35-5) [\[SWS\\_CM\\_01004\]](#page-36-0) [\[SWS\\_CM\\_01012\]](#page-38-2) [\[SWS\\_CM\\_01013\]](#page-39-3) [\[SWS\\_CM\\_01014\]](#page-35-6) [\[SWS\\_CM\\_01016\]](#page-38-3) [\[SWS\\_CM\\_01017\]](#page-38-4) [\[SWS\\_CM\\_01019\]](#page-39-4)

[\[SWS\\_CM\\_01005\]](#page-36-1) [\[SWS\\_CM\\_01006\]](#page-36-2) [\[SWS\\_CM\\_01007\]](#page-36-3) [\[SWS\\_CM\\_01008\]](#page-38-5) [\[SWS\\_CM\\_01009\]](#page-37-0) [\[SWS\\_CM\\_01015\]](#page-37-1)

[\[SWS\\_CM\\_00002\]](#page-61-1) [\[SWS\\_CM\\_00101\]](#page-62-2) [\[SWS\\_CM\\_00102\]](#page-62-3) [\[SWS\\_CM\\_00103\]](#page-62-4) [\[SWS\\_CM\\_00130\]](#page-64-3) [\[SWS\\_CM\\_00201\]](#page-19-2) [\[SWS\\_CM\\_00203\]](#page-20-0) [\[SWS\\_CM\\_00302\]](#page-40-0)

[\[SWS\\_CM\\_00004\]](#page-61-2) [\[SWS\\_CM\\_00121\]](#page-63-1) [\[SWS\\_CM\\_00122\]](#page-63-2) [\[SWS\\_CM\\_00123\]](#page-63-3) [\[SWS\\_CM\\_00124\]](#page-63-4) [\[SWS\\_CM\\_00125\]](#page-63-5) [\[SWS\\_CM\\_00131\]](#page-64-4) [\[SWS\\_CM\\_00202\]](#page-19-3) [\[SWS\\_CM\\_00209\]](#page-19-4) [\[SWS\\_CM\\_00303\]](#page-40-1) [\[SWS\\_CM\\_00304\]](#page-41-0) [\[SWS\\_CM\\_00305\]](#page-41-1)

[\[SWS\\_CM\\_00005\]](#page-61-3) [\[SWS\\_CM\\_00141\]](#page-64-5) [\[SWS\\_CM\\_00205\]](#page-22-0) [\[SWS\\_CM\\_00310\]](#page-43-2)

[\[SWS\\_CM\\_00151\]](#page-65-2) [\[SWS\\_CM\\_00207\]](#page-24-0) [\[SWS\\_CM\\_00310\]](#page-43-2) [\[SWS\\_CM\\_00311\]](#page-43-3)

[\[SWS\\_CM\\_00111\]](#page-62-5) [\[SWS\\_CM\\_00204\]](#page-21-0)

[\[SWS\\_CM\\_01020\]](#page-35-7)

[\[SWS\\_CM\\_01018\]](#page-39-5)

[\[SWS\\_CM\\_00312\]](#page-41-2)

[\[SWS\\_CM\\_00311\]](#page-43-3)

[\[SWS\\_CM\\_01010\]](#page-39-6)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The following tables reference the requirements specified in the Requirements on Com-

Please note that if column "Satisfied by" is empty for a specific requirement this means

munication Management document [\[3\]](#page-6-4) and links to the fulfillment of these.

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-6"></span>**[RS\_CM\_00001]** The Communication

<span id="page-10-7"></span>**[RS\_CM\_00002]** The service header files shall

<span id="page-10-1"></span>**[RS\_CM\_00101]** Communication Management

<span id="page-10-2"></span>**[RS\_CM\_00102]** Communication Management

<span id="page-10-4"></span>**[RS\_CM\_00103]** Communication Management

<span id="page-10-5"></span>**[RS\_CM\_00104]** Communication Management

<span id="page-10-3"></span>**[RS\_CM\_00105]** Communication Management

<span id="page-10-8"></span>**[RS\_CM\_00200]** The Communication

11 of 108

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

[\[SWS\\_CM\\_10267\]](#page-33-3)

[\[SWS\\_CM\\_00171\]](#page-66-1) [\[SWS\\_CM\\_00300\]](#page-42-2) [\[SWS\\_CM\\_00306\]](#page-42-3) [\[SWS\\_CM\\_00307\]](#page-42-4) [\[SWS\\_CM\\_10016\]](#page-26-2) [\[SWS\\_CM\\_10017\]](#page-26-3) [\[SWS\\_CM\\_10034\]](#page-25-1) [\[SWS\\_CM\\_10036\]](#page-26-0) [\[SWS\\_CM\\_10037\]](#page-26-1) [\[SWS\\_CM\\_10042\]](#page-27-0) [\[SWS\\_CM\\_10053\]](#page-29-0) [\[SWS\\_CM\\_10054\]](#page-29-1) [\[SWS\\_CM\\_10055\]](#page-29-2) [\[SWS\\_CM\\_10056\]](#page-29-3) [\[SWS\\_CM\\_10057\]](#page-29-4) [\[SWS\\_CM\\_10058\]](#page-29-5) [\[SWS\\_CM\\_10059\]](#page-29-6) [\[SWS\\_CM\\_10060\]](#page-29-7) [\[SWS\\_CM\\_10070\]](#page-32-0) [\[SWS\\_CM\\_10072\]](#page-32-1) [\[SWS\\_CM\\_10076\]](#page-31-0) [\[SWS\\_CM\\_10169\]](#page-25-5) [\[SWS\\_CM\\_10218\]](#page-27-1) [\[SWS\\_CM\\_10219\]](#page-28-0) [\[SWS\\_CM\\_10222\]](#page-32-2) [\[SWS\\_CM\\_10234\]](#page-31-1) [\[SWS\\_CM\\_10242\]](#page-29-8) [\[SWS\\_CM\\_10243\]](#page-30-0) [\[SWS\\_CM\\_10245\]](#page-30-1) [\[SWS\\_CM\\_10247\]](#page-30-2) [\[SWS\\_CM\\_10248\]](#page-29-9) [\[SWS\\_CM\\_10252\]](#page-27-2) [\[SWS\\_CM\\_10253\]](#page-27-3) [\[SWS\\_CM\\_10256\]](#page-31-2) [\[SWS\\_CM\\_10257\]](#page-31-3) [\[SWS\\_CM\\_10258\]](#page-31-4) [\[SWS\\_CM\\_10259\]](#page-25-2) [\[SWS\\_CM\\_10260\]](#page-25-3) [\[SWS\\_CM\\_10261\]](#page-33-0) [\[SWS\\_CM\\_10262\]](#page-33-1) [\[SWS\\_CM\\_10264\]](#page-33-2) [\[SWS\\_CM\\_10265\]](#page-34-0) [\[SWS\\_CM\\_10266\]](#page-34-1) [\[SWS\\_CM\\_10267\]](#page-33-3)

[\[SWS\\_CM\\_00181\]](#page-67-2) [\[SWS\\_CM\\_00300\]](#page-42-2) [\[SWS\\_CM\\_00306\]](#page-42-3) [\[SWS\\_CM\\_00307\]](#page-42-4)

[\[SWS\\_CM\\_00309\]](#page-42-5)

[\[SWS\\_CM\\_10000\]](#page-19-5)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00003\]](#page-61-4) [\[SWS\\_CM\\_00161\]](#page-65-3) [\[SWS\\_CM\\_00162\]](#page-65-4) [\[SWS\\_CM\\_00163\]](#page-65-5) [\[SWS\\_CM\\_00308\]](#page-42-1) [\[SWS\\_CM\\_10034\]](#page-25-1) [\[SWS\\_CM\\_10036\]](#page-26-0) [\[SWS\\_CM\\_10037\]](#page-26-1) [\[SWS\\_CM\\_10042\]](#page-27-0) [\[SWS\\_CM\\_10053\]](#page-29-0) [\[SWS\\_CM\\_10054\]](#page-29-1) [\[SWS\\_CM\\_10055\]](#page-29-2) [\[SWS\\_CM\\_10056\]](#page-29-3) [\[SWS\\_CM\\_10057\]](#page-29-4) [\[SWS\\_CM\\_10058\]](#page-29-5) [\[SWS\\_CM\\_10059\]](#page-29-6) [\[SWS\\_CM\\_10060\]](#page-29-7) [\[SWS\\_CM\\_10070\]](#page-32-0) [\[SWS\\_CM\\_10072\]](#page-32-1) [\[SWS\\_CM\\_10076\]](#page-31-0) [\[SWS\\_CM\\_10218\]](#page-27-1) [\[SWS\\_CM\\_10219\]](#page-28-0) [\[SWS\\_CM\\_10222\]](#page-32-2) [\[SWS\\_CM\\_10234\]](#page-31-1) [\[SWS\\_CM\\_10242\]](#page-29-8) [\[SWS\\_CM\\_10243\]](#page-30-0) [\[SWS\\_CM\\_10245\]](#page-30-1) [\[SWS\\_CM\\_10247\]](#page-30-2) [\[SWS\\_CM\\_10248\]](#page-29-9) [\[SWS\\_CM\\_10252\]](#page-27-2) [\[SWS\\_CM\\_10253\]](#page-27-3) [\[SWS\\_CM\\_10256\]](#page-31-2) [\[SWS\\_CM\\_10257\]](#page-31-3) [\[SWS\\_CM\\_10258\]](#page-31-4) [\[SWS\\_CM\\_10259\]](#page-25-2) [\[SWS\\_CM\\_10260\]](#page-25-3) [\[SWS\\_CM\\_10261\]](#page-33-0) [\[SWS\\_CM\\_10262\]](#page-33-1) [\[SWS\\_CM\\_10263\]](#page-25-4) [\[SWS\\_CM\\_10264\]](#page-33-2) [\[SWS\\_CM\\_10265\]](#page-34-0) [\[SWS\\_CM\\_10266\]](#page-34-1)

**Requirement Description Satisfied by**

shall provide an API to send events to other applications

<span id="page-11-1"></span>**[RS\_CM\_00201]** Communication Management

<span id="page-11-2"></span>**[RS\_CM\_00202]** Communication Management

events

<span id="page-11-3"></span>**[RS\_CM\_00203]** Communication Management

accordingly.

<span id="page-11-0"></span>**[RS\_CM\_00204]** The Communication

12 of 108

shall trigger the application on

Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol

— AUTOSAR CONFIDENTIAL —

reception of an event

shall provide an API to the application to poll received

[\[SWS\\_CM\\_00191\]](#page-67-3) [\[SWS\\_CM\\_00198\]](#page-68-1) [\[SWS\\_CM\\_00199\]](#page-68-2) [\[SWS\\_CM\\_00301\]](#page-43-4) [\[SWS\\_CM\\_00400\]](#page-52-0) [\[SWS\\_CM\\_00401\]](#page-52-1) [\[SWS\\_CM\\_00402\]](#page-52-2) [\[SWS\\_CM\\_00403\]](#page-53-0) [\[SWS\\_CM\\_00404\]](#page-54-0) [\[SWS\\_CM\\_00405\]](#page-54-1) [\[SWS\\_CM\\_00406\]](#page-56-0) [\[SWS\\_CM\\_00407\]](#page-57-0) [\[SWS\\_CM\\_00408\]](#page-57-1) [\[SWS\\_CM\\_00409\]](#page-58-0) [\[SWS\\_CM\\_00410\]](#page-59-0) [\[SWS\\_CM\\_00411\]](#page-50-0) [\[SWS\\_CM\\_00413\]](#page-55-0) [\[SWS\\_CM\\_00414\]](#page-55-1) [\[SWS\\_CM\\_00415\]](#page-55-2) [\[SWS\\_CM\\_00416\]](#page-55-3) [\[SWS\\_CM\\_00418\]](#page-56-1) [\[SWS\\_CM\\_00419\]](#page-56-2) [\[SWS\\_CM\\_00420\]](#page-55-4) [\[SWS\\_CM\\_00421\]](#page-50-1) [\[SWS\\_CM\\_00422\]](#page-50-2) [\[SWS\\_CM\\_00423\]](#page-50-3) [\[SWS\\_CM\\_00424\]](#page-59-1) [\[SWS\\_CM\\_00425\]](#page-60-0) [\[SWS\\_CM\\_00426\]](#page-60-1) [\[SWS\\_CM\\_10034\]](#page-25-1) [\[SWS\\_CM\\_10036\]](#page-26-0) [\[SWS\\_CM\\_10037\]](#page-26-1) [\[SWS\\_CM\\_10042\]](#page-27-0) [\[SWS\\_CM\\_10053\]](#page-29-0) [\[SWS\\_CM\\_10054\]](#page-29-1) [\[SWS\\_CM\\_10055\]](#page-29-2) [\[SWS\\_CM\\_10056\]](#page-29-3) [\[SWS\\_CM\\_10057\]](#page-29-4) [\[SWS\\_CM\\_10058\]](#page-29-5) [\[SWS\\_CM\\_10059\]](#page-29-6) [\[SWS\\_CM\\_10060\]](#page-29-7) [\[SWS\\_CM\\_10070\]](#page-32-0) [\[SWS\\_CM\\_10072\]](#page-32-1) [\[SWS\\_CM\\_10076\]](#page-31-0) [\[SWS\\_CM\\_10218\]](#page-27-1) [\[SWS\\_CM\\_10219\]](#page-28-0) [\[SWS\\_CM\\_10222\]](#page-32-2) [\[SWS\\_CM\\_10234\]](#page-31-1) [\[SWS\\_CM\\_10242\]](#page-29-8) [\[SWS\\_CM\\_10243\]](#page-30-0) [\[SWS\\_CM\\_10245\]](#page-30-1) [\[SWS\\_CM\\_10247\]](#page-30-2) [\[SWS\\_CM\\_10248\]](#page-29-9) [\[SWS\\_CM\\_10252\]](#page-27-2) [\[SWS\\_CM\\_10253\]](#page-27-3) [\[SWS\\_CM\\_10256\]](#page-31-2) [\[SWS\\_CM\\_10257\]](#page-31-3) [\[SWS\\_CM\\_10258\]](#page-31-4) [\[SWS\\_CM\\_10259\]](#page-25-2) [\[SWS\\_CM\\_10260\]](#page-25-3) [\[SWS\\_CM\\_10261\]](#page-33-0) [\[SWS\\_CM\\_10262\]](#page-33-1) [\[SWS\\_CM\\_10263\]](#page-25-4) [\[SWS\\_CM\\_10264\]](#page-33-2) [\[SWS\\_CM\\_10265\]](#page-34-0) [\[SWS\\_CM\\_10266\]](#page-34-1)

[\[SWS\\_CM\\_10000\]](#page-19-5)

[\[SWS\\_CM\\_10267\]](#page-33-3)

[\[SWS\\_CM\\_00196\]](#page-69-3)

[\[SWS\\_CM\\_00197\]](#page-70-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[\[SWS\\_CM\\_00006\]](#page-61-5) [\[SWS\\_CM\\_00192\]](#page-70-0) [\[SWS\\_CM\\_00194\]](#page-69-1) [\[SWS\\_CM\\_00195\]](#page-69-2)

[\[SWS\\_CM\\_00006\]](#page-61-5) [\[SWS\\_CM\\_00193\]](#page-70-1) [\[SWS\\_CM\\_00194\]](#page-69-1) [\[SWS\\_CM\\_00196\]](#page-69-3)

**Requirement Description Satisfied by**

Management shall realize the SOME/IP service discovery protocol and the SOME/IP

shall provide an interface to provide methods to other

<span id="page-12-0"></span>**[RS\_CM\_00205]** The Communication

protocol.

applications

<span id="page-12-1"></span>**[RS\_CM\_00211]** Communication Management

<span id="page-12-2"></span>**[RS\_CM\_00212]** Communication Management

<span id="page-12-3"></span>**[RS\_CM\_00213]** Communication Management

13 of 108

synchronously

shall provide an interface to call methods of other applications

shall provide an interface to call service methods asynchronously

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CM\\_00193\]](#page-70-1) [\[SWS\\_CM\\_00320\]](#page-44-0) [\[SWS\\_CM\\_00321\]](#page-44-1) [\[SWS\\_CM\\_00322\]](#page-45-0) [\[SWS\\_CM\\_00323\]](#page-45-1) [\[SWS\\_CM\\_00324\]](#page-45-2) [\[SWS\\_CM\\_00325\]](#page-46-0) [\[SWS\\_CM\\_00326\]](#page-46-1) [\[SWS\\_CM\\_00327\]](#page-46-2) [\[SWS\\_CM\\_00328\]](#page-46-3) [\[SWS\\_CM\\_00329\]](#page-46-4) [\[SWS\\_CM\\_00330\]](#page-46-5) [\[SWS\\_CM\\_00332\]](#page-47-0) [\[SWS\\_CM\\_00340\]](#page-47-1) [\[SWS\\_CM\\_00341\]](#page-48-0) [\[SWS\\_CM\\_00342\]](#page-48-1) [\[SWS\\_CM\\_00343\]](#page-48-2) [\[SWS\\_CM\\_00344\]](#page-48-3) [\[SWS\\_CM\\_00345\]](#page-49-1) [\[SWS\\_CM\\_00346\]](#page-49-2) [\[SWS\\_CM\\_00347\]](#page-49-3) [\[SWS\\_CM\\_00348\]](#page-49-4)

[\[SWS\\_CM\\_00197\]](#page-70-2) [\[SWS\\_CM\\_00321\]](#page-44-1) [\[SWS\\_CM\\_00331\]](#page-47-2) [\[SWS\\_CM\\_00340\]](#page-47-1) [\[SWS\\_CM\\_00341\]](#page-48-0) [\[SWS\\_CM\\_00342\]](#page-48-1) [\[SWS\\_CM\\_00343\]](#page-48-2) [\[SWS\\_CM\\_00344\]](#page-48-3) [\[SWS\\_CM\\_00345\]](#page-49-1) [\[SWS\\_CM\\_00346\]](#page-49-2) [\[SWS\\_CM\\_00347\]](#page-49-3) [\[SWS\\_CM\\_00348\]](#page-49-4)

[\[SWS\\_CM\\_00202\]](#page-19-3) [\[SWS\\_CM\\_00203\]](#page-20-0) [\[SWS\\_CM\\_00204\]](#page-21-0) [\[SWS\\_CM\\_00205\]](#page-22-0) [\[SWS\\_CM\\_00206\]](#page-23-0) [\[SWS\\_CM\\_00207\]](#page-24-0)

[\[SWS\\_CM\\_00201\]](#page-19-2) [\[SWS\\_CM\\_00209\]](#page-19-4)

[\[SWS\\_CM\\_10013\]](#page-19-6) [\[SWS\\_CM\\_10172\]](#page-19-7)

[\[SWS\\_CM\\_00208\]](#page-24-1)

[\[SWS\\_CM\\_00206\]](#page-23-0)

[\[SWS\\_CM\\_00208\]](#page-24-1)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Requirement Description Satisfied by**

shall provide an interface to query the result of an

asynchronously called service

shall trigger the application on completion of an asynchronously

Protocol shall define the format of the Service Discovery

called service method

Protocol shall support to subscribe to events

Protocol shall support to deny

the endianness of header and

— AUTOSAR CONFIDENTIAL —

shall support configurable

<span id="page-13-5"></span>**[RS\_CM\_00214]** Communication Management

method

<span id="page-13-6"></span>**[RS\_CM\_00215]** Communication Management

<span id="page-13-2"></span>**[RS\_SOMEIPSD\_00006]** SOME/IP Service Discovery

<span id="page-13-3"></span>**[RS\_SOMEIPSD\_00015]** SOME/IP Service Discovery

<span id="page-13-4"></span>**[RS\_SOMEIPSD\_00016]** SOME/IP Service Discovery

<span id="page-13-1"></span>**[RS\_SOMEIPSD\_00024]** SOME/IP Service Discovery

timings

<span id="page-13-0"></span>**[RS\_SOMEIP\_00026]** SOME/IP protocol shall define

payload

14 of 108

subscriptions

message

<span id="page-14-0"></span>**7 Functional specification**

cation paths between applications, both local and remote.

The AUTOSAR Adaptive architecture organizes the software of the AUTOSAR Adaptive foundation as functional clusters. These clusters offer common functionality as services to the applications. The Communication Management (CM) for AUTOSAR Adaptive is such a functional cluster and is part of "AUTOSAR Runtime for Adaptive Applications" - ARA. It is responsible for the construction and supervision of communi-

The CM provides the infrastructure that enables communication between Adaptive AUTOSAR Applications within one machine and with software entities on other machines, e.g. other Adaptive AUTOSAR applications or Classic AUTOSAR SWCs. All

This specification includes the syntax of the API, the relationship of API to the model and describes semantics, e.g. through state machines, and assumption of pre-, postconditions and use of APIs. The specification does not provide constraints on the SW architecture of a platform implementation, so there is no definition of basic software modules and no specification of implementation or internal technical architecture of

The Communication management of AUTOSAR Adaptive can be logically divided into

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

communication paths can be established at design- , start-up- or run-time.

<span id="page-14-1"></span>**7.1 General description**

the Communication Management.

<span id="page-14-2"></span>**7.1.1 Architectural concepts**

the following sub-parts:

15 of 108

• Language binding

• Communication / Network binding

• Communication Management software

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

<span id="page-15-0"></span>**Figure 7.1: Technical Architecture of Communication Management**

In the context of Communication Management, the following types of interfaces are

• Public Interface: Part of the Adaptive AUTOSAR API and specified in the SWS.

• Protected Interface: Interaction between functional clusters. Not normative, intended to make specification more readable and to support integration of SW

• Private Interface: Interaction between elements within a functional cluster. Not used in specifications, so it is a non-standardized interface. Used for communi-

cation inside Communication Management software (grey arrow in [7.1\)](#page-15-0)

Please note, that Language Binding and Communication Binding depend on a specific configuration by the integrator, but they need to be deployed within the application binary. This results in the fact that the serialization of the Communication Binding will

• Use of Service-oriented communication without dependency on a specific com-

• Make the API as lean as possible, neither supporting very specific use cases which could also be done on top of the API, nor supporting component model or higher level concepts. The API is restricted to support core communication

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Adaptive Application**

Execution Management **API**

This is the standardized ara::com API.

into demonstrator. (dotted arrow in [7.1\)](#page-15-0)

run in the execution context of the Adaptive Application.

munication protocol

mechanisms.

16 of 108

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

**–** The (service) proxy is the representative of the possibly remote (i.e. other process, other core, other node) service. It is an instance of a C++ class

**–** The (service) skeleton is the connection of the user provided service implementation to the middleware transport infrastructure. Service implementa-

**–** Beside proxies/skeletons, there might exist a so-called "Runtime" (singleton) class to provide some essentials to manage proxies and skeletons. But this is communication management software implementation specific and therefore not specified in this document, but may be specified in a future

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

knows all clients and clients know the server

communication pattern in the application.

• Support of selection of trigger conditions for task activation

local to the application/client, which uses the service.

• Extensions for security and Quality Of Service QOS

• Scalability for safety relevant real-time systems

The design of the ARA API covers the following principles:

tion is sub-classing the (service) skeleton.

• It supports callback mechanisms on data reception

• It uses the Proxy/Skeleton pattern:

code to choose the service instance.

context switches.

<span id="page-16-0"></span>**7.1.2 Design decisions**

version.

17 of 108

communication philosophy.

• Support of client/server communication

• The API has zero-copy capabilities including the possibility for memory manage-

• It is aligned with the AUTOSAR service model (services, instances, events, methods, ...) to allow the generation of proxies and skeletons out of this model

• Client/Server Communication uses concepts introduced by C++11 language, e.g. std::future, std::promise, to fully support method calls between different contexts.

• Abstract from SOME/IP specific behavior, but support SOME/IP service mecha-

• Support Event and Polling style usage of the API equally to enable classic RT

• Fully exploit C++11/14 features in API design to provide usability and comfort for

See ARAComAPI explanatory [\[1\]](#page-6-2) for more details and explanations on the ARA API

Service-Oriented Communication (SoC) is the main communication pattern for Adaptive AUTOSAR Applications. It allows establishing communication paths both at design- and run-time, so it can be used to build up both static communication with known numbers of participants and dynamic communication with unknown number of participants. Figure [7.2](#page-18-1) shows the basic operation principle of Service-Oriented Com-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• Full discovery and service instance selection support on API level

ment in the middleware

style paradigms

design.

munication.

18 of 108

the application developer.

<span id="page-17-0"></span>**7.1.3 Communication paradigms**

• It supports filtering of received data

nisms, as methods, events and fields

Application 2 Service requester

Service Registry

<span id="page-18-1"></span>**Figure 7.2: Service-Oriented Communication**

Service Discovery decides whether external and internal service-oriented communication is established. The discovery strategy shall allow either returning a specific service instance or all available instances providing the requested service at the time of the request, no matter if they are available locally or remote. The Communication Management software should provide an optimized implementation for both the Service discovery and the communication connection, depending on the location where

The Communication Management software using Service-Oriented Communication will not achieve hard real time requirements, as the implementation will behave like a virtual ethernet including latencies of communication. This behavior must be respected

The service class is the central element of the Service-Oriented Communication pattern applied in Adaptive AUTOSAR. It represents the service by collecting the methods and events which are provided or requested by the applications implementing the con-

The following chapters describe the requirements according to specific bus protocol

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

find

Application 1 Service provider

the service provider resides.

crete service functionality.

<span id="page-18-0"></span>**7.2 Network binding**

19 of 108

with the design of the overall ECU and SW system.

bindings. In the current version, only SOME/IP is supported.

offer

call

<span id="page-19-5"></span>**[SWS\_CM\_10000]** d The SOME/IP network binding shall implement the SOME/IP Protocol and the SOME/IP Service Discovery Protocol defined in [\[4\]](#page-6-5) and [\[5\]](#page-6-6). c

<span id="page-19-6"></span>**[SWS\_CM\_10013]** d All headers shall be encoded in network byte order Big Endian

**[SWS\_CM\_10172]** d The byte order of the parameters inside the payload shall be defined by [byteOrder](#page-71-1) of [ApSomeipTransformationProps](#page-71-2). c*[\(RS\\_SOMEIP\\_00026\)](#page-13-0)*

<span id="page-19-2"></span>**[SWS\_CM\_00201] Start of service discovery protocol on Server side** d The registration of a new offered service which is bound to SOME/IP shall trigger the start of the initial wait phase of the SOME/IP service discovery protocol. c*[\(RS\\_CM\\_00101,](#page-10-1)*

The different phases of SOME/IP Service Discovery on the Server side are configured in the Manifest in the [ProvidedSomeipServiceInstance](#page-89-0) element. The configura-

<span id="page-19-4"></span>**[SWS\_CM\_00209] Start of service discovery protocol on Client side** d The search for a new service which is bound to SOME/IP shall trigger the start of the initial wait phase of the SOME/IP service discovery protocol. c*[\(RS\\_CM\\_00102,](#page-10-2)*

The different phases of SOME/IP Service Discovery on the Client side are configured in the Manifest in the [RequiredSomeipServiceInstance](#page-90-0) element. The configuration

<span id="page-19-3"></span>**[SWS\_CM\_00202] SOME/IP service find message** d The entries in the SOME/IP

• The Service ID shall be derived from the Manifest where the [SomeipServi-](#page-99-0)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

<span id="page-19-7"></span>This means that Length and Type fields shall be always in network byte order.

(MostSignificantByteFirst) [RFC 791]. c*[\(RS\\_SOMEIP\\_00026\)](#page-13-0)*

tion is described in more detail in TPS\_ManifestSpecification by

• [TPS\_MANI\_03012] (Initial Wait Phase),

• [TPS\_MANI\_03014] (Main Phase).

• [TPS\_MANI\_03013] (Repetition Wait Phase),

is described in more detail in TPS\_ManifestSpecification by

• [TPS\_MANI\_03026] (Initial Wait Phase),

service find message shall be as follows:

• [TPS\_MANI\_03027] (Repetition Wait Phase).

• The entry type shall be set to FindService (0x00).

[ceInterface](#page-99-0) element defines the [serviceInterfaceId](#page-99-1).

<span id="page-19-0"></span>**7.2.1 SOME/IP Network binding**

*[\(RS\\_CM\\_00204,](#page-11-0) [RS\\_CM\\_00205\)](#page-12-0)*

<span id="page-19-1"></span>**7.2.1.1 Service Discovery**

*[RS\\_SOMEIPSD\\_00024\)](#page-13-1)*

*[RS\\_SOMEIPSD\\_00024\)](#page-13-1)*

20 of 108

• The Instance ID shall be derived from the Manifest where the [Required-](#page-90-0)[SomeipServiceInstance](#page-90-0) element defines the [requiredServiceInstan](#page-90-1)[ceId](#page-90-1) for the [SomeipServiceInterface](#page-99-0) that is referenced by the [Required-](#page-90-0)[SomeipServiceInstance](#page-90-0) in the role [serviceInterface](#page-71-3). If the [required-](#page-90-1)

• Major Version of the [RequiredSomeipServiceInstance](#page-90-0) that is searched shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-100-0)[sion](#page-100-0) element that is aggregated by the [RequiredSomeipServiceInstance](#page-90-0) in the role [requiredServiceVersion](#page-90-2) defines the [majorVersion](#page-100-1). If the [ma-](#page-100-1)

• Minor Version of the [RequiredSomeipServiceInstance](#page-90-0) that is searched shall be derived from the Manifest where the [SomeipServiceInterfaceVer](#page-100-0)[sion](#page-100-0) element that is aggregated by the [RequiredSomeipServiceInstance](#page-90-0) in the role [requiredServiceVersion](#page-90-2) defines the [minorVersion](#page-100-2). If the [mi-](#page-100-2)

• TTL shall be derived from the Manifest where the [SomeipSdClientService-](#page-97-0)[InstanceConfig](#page-97-0) element that is aggregated by the [RequiredSomeipServi](#page-90-0)[ceInstance](#page-90-0) in the role [sdClientConfig](#page-91-0) defines the [serviceFindTimeTo-](#page-98-0)

• Configuration Option shall be used in the find message if at least one [capabil](#page-97-1)[ityRecord](#page-97-1) is defined in the [SomeipSdClientServiceInstanceConfig](#page-97-0) element that is aggregated by the [RequiredSomeipServiceInstance](#page-90-0) in the role [sdClientConfig](#page-91-0). The content of the Configuration Option shall be derived

**[SWS\_CM\_00203] SOME/IP service offer message** d The entries in the SOME/IP

• The Service ID shall be derived from the Manifest where the [SomeipServi-](#page-99-0)

• The Instance ID shall be derived from the Manifest where the [Provided-](#page-89-0)[SomeipServiceInstance](#page-89-0) element defines the [serviceInstanceId](#page-90-3) for the [SomeipServiceInterface](#page-99-0) that is referenced by the [ProvidedSomeipSer-](#page-89-0)

• Major Version of the [SomeipServiceInterface](#page-99-0) that is offered shall be derived from the Manifest where the [SomeipServiceInterfaceVersion](#page-100-0) element that is aggregated by the [SomeipServiceInterface](#page-99-0) in the role [serviceInter-](#page-99-2)

• Minor Version of the [SomeipServiceInterface](#page-99-0) that is offered shall be derived from the Manifest where the [SomeipServiceInterfaceVersion](#page-100-0) element that

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

[ServiceInstanceId](#page-90-1) is set to "ANY" then 0xFFFF shall be used.

[jorVersion](#page-100-1) is set to "ANY" then 0xFF shall be used.

[Live](#page-98-0).

21 of 108

[norVersion](#page-100-2) is set to "ANY" then 0xFFFF FFFF shall be used.

from the key/value pairs defined in each [capabilityRecord](#page-97-1).

[ceInterface](#page-99-0) element defines the [serviceInterfaceId](#page-99-1).

<span id="page-20-0"></span>c*[\(RS\\_CM\\_00102,](#page-10-2) [RS\\_SOMEIPSD\\_00006\)](#page-13-2)*

service offer message shall be as follows:

• The entry type shall be set to OfferService (0x01).

[viceInstance](#page-89-0) in the role [serviceInterface](#page-71-3).

[faceVersion](#page-99-2) defines the [majorVersion](#page-100-1).

is aggregated by the [SomeipServiceInterface](#page-99-0) in the role [serviceInter-](#page-99-2)

• TTL shall be derived from the Manifest where the [SomeipSdServerService-](#page-98-1)[InstanceConfig](#page-98-1) element that is aggregated by the [ProvidedSomeipServi](#page-89-0)[ceInstance](#page-89-0) in the role [sdServerConfig](#page-89-1) defines the [serviceOfferTime-](#page-98-2)

• IPv4 Endpoint Option shall be used if the [Machine](#page-88-0) to which the [Provid](#page-89-0)[edSomeipServiceInstance](#page-89-0) is mapped with the [ServiceInstanceToMa](#page-92-0)[chineMapping](#page-92-0) provides an [EthernetCommunicationConnector](#page-81-0) that refers to a [NetworkEndpoint](#page-88-1) in the role [unicastNetworkEndpoint](#page-82-0) where an IPv4

• IPv6 Endpoint Option shall be used if the [Machine](#page-88-0) to which the [Provid](#page-89-0)[edSomeipServiceInstance](#page-89-0) is mapped with the [ServiceInstanceToMa](#page-92-0)[chineMapping](#page-92-0) provides an [EthernetCommunicationConnector](#page-81-0) that refers to a [NetworkEndpoint](#page-88-1) in the role [unicastNetworkEndpoint](#page-82-0) where an IPv6

• The Transport Layer Protocol used in the IPv4 Endpoint option and/or IPv6 Endpoint option shall be derived from the Manifest where the [SomeipServiceIn](#page-99-3)[stanceToMachineMapping](#page-99-3) element that maps the [ProvidedSomeipServi](#page-89-0)[ceInstance](#page-89-0) to an [EthernetCommunicationConnector](#page-81-0) of a [Machine](#page-88-0) defines the TP and PortNumber with the aggregated [ServiceInstancePort-](#page-91-1)

**–** UDP shall be used if [udpPort](#page-92-1) is configured in [ServiceInstancePort-](#page-91-1)[Config](#page-91-1). The UDP Port shall be derived from [udpPort](#page-92-1).[portNumber](#page-107-0).

**–** TCP shall be used if [tcpPort](#page-91-2) is configured in [ServiceInstancePort-](#page-91-1)[Config](#page-91-1). The TCP Port shall be derived from [tcpPort](#page-91-2).[portNumber](#page-107-0).

• Configuration Option shall be used in the offer message if at least one [capa](#page-98-3)[bilityRecord](#page-98-3) is defined for the [ProvidedSomeipServiceInstance](#page-89-0) in the aggregated [SomeipSdServerServiceInstanceConfig](#page-98-1). The content of the Configuration Option shall be derived from the key/value pairs defined in each

**[SWS\_CM\_00204] SOME/IP StopOffer message** d The entries in the SOME/IP

• ServiceId shall be set to the same value as in the OfferService message.

• InstanceId shall be set to the same value as in the OfferService message.

• Major Version shall be set to the same value as in the OfferService message.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Address is configured in the[Ipv4Configuration](#page-86-0) element.

Address is configured in the[Ipv6Configuration](#page-87-0) element.

[faceVersion](#page-99-2) defines the [minorVersion](#page-100-2) .

[ToLive](#page-98-2).

[Config](#page-91-1).

22 of 108

[capabilityRecord](#page-98-3).

<span id="page-21-0"></span>c*[\(RS\\_CM\\_00101,](#page-10-1) [RS\\_SOMEIPSD\\_00006\)](#page-13-2)*

• The entry type shall be set to StopOfferService (0x01).

StopOffer message shall be as follows:

• Minor Version shall be set to the same value as in the OfferService message.

• Eventgroup ID shall be set to the same value as in the OfferService message.

• IPv4 Endpoint Option shall be set to the same value as in the OfferService mes-

• IPv6 Endpoint Option shall be set to the same value as in the OfferService mes-

• Configuration Option shall be set to the same value as in the OfferService mes-

<span id="page-22-0"></span>**[SWS\_CM\_00205] SOME/IP SubscribeEventgroup message** d The entries in the

• Eventgroup ID shall be derived from Manifest where the [RequiredSomeipSer](#page-90-0)[viceInstance](#page-90-0) element aggregates the [SomeipRequiredEventGroup](#page-97-2) in the role [requiredEventGroup](#page-90-4). The [SomeipRequiredEventGroup](#page-97-2) contains the [eventGroup](#page-97-3) reference to the [SomeipEventGroup](#page-95-0) where the [eventGroupId](#page-96-0)

• TTL shall be derived from Manifest where the [RequiredSomeipServiceIn](#page-90-0)[stance](#page-90-0) element aggregates the [SomeipRequiredEventGroup](#page-97-2) in the role [re](#page-90-4)[quiredEventGroup](#page-90-4). The [SomeipRequiredEventGroup](#page-97-2) aggregates the [sd-](#page-97-4)

• IPv4 Endpoint Option shall be sent if the offer message contains an IPv4 Endpoint Option. In this case the IPv4 Address send in the IPv4 Endpoint Option of the SubscribeEventgroup message is configured in the Manifest where the [Re](#page-90-0)[quiredSomeipServiceInstance](#page-90-0) element is mapped with the [ServiceIn](#page-92-0)[stanceToMachineMapping](#page-92-0) to an [EthernetCommunicationConnector](#page-81-0) of a [Machine](#page-88-0). The [EthernetCommunicationConnector](#page-81-0) refers to a [Network-](#page-88-1)[Endpoint](#page-88-1) in the role [unicastNetworkEndpoint](#page-82-0) where an IPv4 Address is

• IPv6 Endpoint Option shall be sent if the offer message contains an IPv6 Endpoint Option. In this case the IPv6 Address send in the IPv6 Endpoint Option of the SubscribeEventgroup message is configured in the Manifest where the [Re-](#page-90-0)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[ClientEventTimingConfig](#page-97-4) where the [timeToLive](#page-97-5) is defined.

• TTL shall be set to 0x000000 value.

c*[\(RS\\_CM\\_00105,](#page-10-3) [RS\\_SOMEIPSD\\_00006\)](#page-13-2)*

SOME/IP SubscribeEventgroup message shall be as follows:

• The Service ID shall be taken from the offer message.

• The Instance ID shall be taken from the offer message.

• Major Version shall be derived from the offer message.

• Minor Version shall be derived from the offer message.

configured in the[Ipv4Configuration](#page-86-0) element.

• The entry type shall be set to SubscribeEventgroup (0x06).

sage.

sage.

sage.

is defined.

23 of 108

[quiredSomeipServiceInstance](#page-90-0) element is mapped with the [ServiceIn](#page-92-0)[stanceToMachineMapping](#page-92-0) to an [EthernetCommunicationConnector](#page-81-0) of a [Machine](#page-88-0). The [EthernetCommunicationConnector](#page-81-0) refers to a [Network-](#page-88-1)[Endpoint](#page-88-1) in the role [unicastNetworkEndpoint](#page-82-0) where an IPv6 Address is

• The Transport Layer Protocol used in the IPv4 Endpoint option and/or IPv6 Endpoint option shall be derived from the Manifest where the [SomeipEventGroup](#page-95-0) points either to [SomeipEvent](#page-95-1)s where the [transportProtocol](#page-95-2) is set to [udp](#page-106-0) or to [tcp](#page-106-1). The [SomeipServiceInstanceToMachineMapping](#page-99-3) element that maps the [RequiredSomeipServiceInstance](#page-90-0) to an [EthernetCommunica](#page-81-0)[tionConnector](#page-81-0) of a [Machine](#page-88-0) defines the TP and PortNumber with the aggre-

**–** UDP shall be used if [udpPort](#page-92-1) is configured in [ServiceInstancePort-](#page-91-1)[Config](#page-91-1) and the [SomeipEventGroup](#page-95-0) contains [SomeipEvent](#page-95-1)s where the [transportProtocol](#page-95-2) is set to [udp](#page-106-0). The UDP Port shall be derived from

**–** TCP shall be used if [tcpPort](#page-91-2) is configured in [ServiceInstancePort-](#page-91-1)[Config](#page-91-1) and the [SomeipEventGroup](#page-95-0) contains [SomeipEvent](#page-95-1)s where the [transportProtocol](#page-95-2) is set to [tcp](#page-106-1). The TCP Port shall be derived from

**[SWS\_CM\_00206] SOME/IP SubscribeEventgroupAck message** d The entries in

• ServiceId shall be set to the same value as in the SubscribeEventgroup message

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Minor Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

• TTL shall be set to the same value as in the SubscribeEventgroup message that

• IPv4 Multicast Option shall shall be derived from the Manifest if a [multicast-](#page-96-1)[Threshold](#page-96-1) with a value greater 0 is defined for the [SomeipProvidedEvent-](#page-96-2)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

the SOME/IP SubscribeEventgroupAck message shall be as follows:

• The entry type shall be set to SubscribeEventgroupAck (0x07).

that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

sage that is answered by this SubscribeEventgroupAck message.

is answered by this SubscribeEventgroupAck message.

message that is answered by this SubscribeEventgroupAck message.

configured in the[Ipv6Configuration](#page-87-0) element.

gated [ServiceInstancePortConfig](#page-91-1).

[udpPort](#page-92-1).[portNumber](#page-107-0).

[tcpPort](#page-91-2).[portNumber](#page-107-0).

<span id="page-23-0"></span>c*[\(RS\\_CM\\_00103,](#page-10-4) [RS\\_SOMEIPSD\\_00006\)](#page-13-2)*

24 of 108

[Group](#page-96-2) and a [ipv4MulticastIpAddress](#page-99-4) is defined in the [SomeipService-](#page-99-3)[InstanceToMachineMapping](#page-99-3) that maps the [ProvidedSomeipServiceIn](#page-89-0)[stance](#page-89-0) that aggregates the [SomeipProvidedEventGroup](#page-96-2) to an [Ethernet-](#page-81-0)

• IPv6 Multicast Option shall shall be derived from the Manifest if a [multicast-](#page-96-1)[Threshold](#page-96-1) with a value greater 0 is defined for the [SomeipProvidedEvent-](#page-96-2)[Group](#page-96-2) and a [ipv6MulticastIpAddress](#page-99-5) is defined in the [SomeipService-](#page-99-3)[InstanceToMachineMapping](#page-99-3) that maps the [ProvidedSomeipServiceIn](#page-89-0)[stance](#page-89-0) that aggregates the [SomeipProvidedEventGroup](#page-96-2) to an [Ethernet-](#page-81-0)

• The Transport Layer Protocol shall be set to UDP. Only UDP is supported as transport layer protocol in the IPv4 Multicast Option and/or IPv6 Multicast Option.

• The UDP Port shall be derived from the the Manifest where the [Provid](#page-89-0)[edSomeipServiceInstance](#page-89-0) that aggregates the [SomeipProvidedEvent-](#page-96-2)[Group](#page-96-2) is mapped with the [SomeipServiceInstanceToMachineMapping](#page-99-3) to an [EthernetCommunicationConnector](#page-81-0) of a [Machine](#page-88-0). The [ServiceIn](#page-91-1)[stancePortConfig](#page-91-1) that is aggregated by the [SomeipServiceInstance-](#page-99-3)[ToMachineMapping](#page-99-3) in the role [portConfig](#page-99-6) defines the eventMulticas-

<span id="page-24-1"></span>**[SWS\_CM\_00208] SOME/IP SubscribeEventgroupNack message** d The entries in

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

message that is answered by this SubscribeEventgroupNack message.

**[SWS\_CM\_00207] SOME/IP StopSubscribeEventgroup message** d The entries in

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[CommunicationConnector](#page-81-0) of a [Machine](#page-88-0).

[CommunicationConnector](#page-81-0) of a [Machine](#page-88-0).

c*[\(RS\\_SOMEIPSD\\_00015,](#page-13-3) [RS\\_SOMEIPSD\\_00006\)](#page-13-2)*

• TTL shall be set to the 0x000000 value.

25 of 108

<span id="page-24-0"></span>c*[\(RS\\_SOMEIPSD\\_00016,](#page-13-4) [RS\\_SOMEIPSD\\_00006\)](#page-13-2)*

tPort.[portNumber](#page-107-0).

• The entry type shall be set to StopSubscribeEventgroup (0x06).

sage.

sage.

sage.

<span id="page-25-5"></span>*[RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-25-4"></span>*[RS\\_CM\\_00211\)](#page-12-1)*

26 of 108

message.

group message.

group message.

• TTL shall be set to the 0x000000 value.

c*[\(RS\\_CM\\_00104,](#page-10-5) [RS\\_SOMEIPSD\\_00006\)](#page-13-2)*

data will be ignored by the deserialization.

<span id="page-25-0"></span>**7.2.1.2 Serialization of Payload**

• ServiceId shall be set to the same value as in the SubscribeEventgroup message.

• InstanceId shall be set to the same value as in the SubscribeEventgroup mes-

• Major Version shall be set to the same value as in the SubscribeEventgroup mes-

• Minor Version shall be set to the same value as in the SubscribeEventgroup mes-

• Eventgroup ID shall be set to the same value as in the SubscribeEventgroup

• IPv4 Endpoint Option shall be set to the same value as in the SubscribeEvent-

• IPv6 Endpoint Option shall be set to the same value as in the SubscribeEvent-

<span id="page-25-1"></span>**[SWS\_CM\_10034]** d The serialization of the payload shall be based on the definition of the [ServiceInterface](#page-93-0) of the data. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2)*

**[SWS\_CM\_10169]** d To allow migration the deserialization shall ignore parameters at-

This means: Parameters that were not defined in the [ServiceInterface](#page-93-0) used to generate or parameterize the deserialization code but exist at the end of the serialized

<span id="page-25-2"></span>**[SWS\_CM\_10259]** d After the serialized data of a variable data length [DataProto](#page-80-0)[type](#page-80-0) a padding for alignment purposes shall be added for the configured alignment (see [\[SWS\\_CM\\_10260\]](#page-25-3)) if the variable data length [DataPrototype](#page-80-0) is not the last element in the serialized data stream. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-25-3"></span>**[SWS\_CM\_10260]** d If [ApSomeipTransformationProps](#page-71-2).[alignment](#page-71-4) is set for a variable data length data element, the value of [ApSomeipTransformation-](#page-71-2)[Props](#page-71-2).[alignment](#page-71-4) defines the alignment. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tached to the end of previously known parameter list. c*[\(RS\\_CM\\_00202\)](#page-11-2)*

**[SWS\_CM\_10263]** d After serialized fixed data length data elements, the SOME/IP network binding shall never add automatically a padding for alignment. c*[\(RS\\_CM\\_00201,](#page-11-1)*

If the following data element shall be aligned, a padding element of according size

<span id="page-26-1"></span>**[SWS\_CM\_10037]** d Alignment shall always be calculated from start of SOME/IP mes-

This attribute defines the memory alignment. The SOME/IP network binding does not try to automatically align parameters but aligns as specified. The alignment is currently

SOME/IP payload should be placed in memory so that the SOME/IP payload is suitable aligned. For infotainment ECUs an alignment of 8 Bytes (i.e. 64 bits) should be achieved, for all ECU at least an alignment of 4 Bytes should be achieved. An efficient

<span id="page-26-2"></span>**[SWS\_CM\_10016]** d If more data than expected shall be deserialized, the unexpected data shall be discarded. The known fraction shall be considered. c*[\(RS\\_CM\\_00202\)](#page-11-2)*

<span id="page-26-3"></span>**[SWS\_CM\_10017]** d If less data than expected shall be deserialized and the data to be deserialized belong to a [Field](#page-82-1), the [initValue](#page-82-2) should be used if it is defined.

<span id="page-26-0"></span>**[SWS\_CM\_10036]** d The [SwBaseType](#page-100-3)s defined in [\[6\]](#page-6-7) and according to [TPS\_STDT\_00067] placed in the package /AUTOSAR\_Platform/BaseTypes (e.g., /AUTOSAR\_Platform/BaseTypes/uint32) which shall be supported for serializa-

float32 floating point number 32 IEEE 754 binary32 (Single Preci-

float64 floating point number 64 IEEE 754 binary64 (Double Preci-

— AUTOSAR CONFIDENTIAL —

sion)

sion)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

tion are listed in Table [7.1.](#page-26-4) c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

boolean TRUE/FALSE value 8 FALSE (0), TRUE (1)

needs to be explicitly inserted into the [ImplementationDataType](#page-84-0).

sage. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

constraint to multiple of 1 Byte to simplify code generators.

Otherwise the data shall be discarded. c*[\(RS\\_CM\\_00202\)](#page-11-2)*

In the following the serialization of different parameters is specified.

<span id="page-26-4"></span>**Type Description Size [bit] Remark**

alignment is highly hardware dependent.

uint8 unsigned Integer 8 uint16 unsigned Integer 16 uint32 unsigned Integer 32 uint64 unsigned Integer 64 sint8 signed Integer 8 sint16 signed Integer 16 sint32 signed Integer 32 sint64 signed Integer 64

**7.2.1.2.1 Basic Datatypes**

27 of 108

*[RS\\_CM\\_00211\)](#page-12-1)*

Note:

**Table 7.1: [SwBaseType](#page-100-3)s supported for serialization**

The Byte Order is specified common for all parameters by [byteOrder](#page-71-1) of [ApSomeip-](#page-71-2)

<span id="page-27-0"></span>**[SWS\_CM\_10042]** d A struct shall be serialized in order of depth-first traversal. c

Insert reserved/padding elements into the AUTOSAR data type if needed for alignment,

So if for example a struct includes a uint8 and a uint32, they are just written sequentially into the buffer. This means that there is no padding between the uint8 and the first byte of the uint32; therefore, the uint32 might not be aligned. So the system designer has to consider to add padding elements to the data type to achieve the required alignment

Warning about unaligned structs or similar shall not be done in the SOME/IP network binding but only in the tool chain used to generate the SOME/IP network binding.

The SOME/IP network binding does not automatically insert dummy/padding elements.

SOME/IP allows to add a length field of 8, 16 or 32 bit in front of structs. The length field of a struct describes the number of bytes of the struct. This allows for extensible

**[SWS\_CM\_10252]** d If attribute [sizeOfStructLengthField](#page-71-5) of [ApSomeipTrans](#page-71-2)[formationProps](#page-71-2) is set to a value greater 0, a length field shall be inserted in front of the serialized struct for which the [ApSomeipTransformationProps](#page-71-2) is defined via [SomeipDataPrototypeTransformationProps](#page-94-0).[someipTransforma-](#page-95-3)

<span id="page-27-3"></span>**[SWS\_CM\_10253]** d If [ApSomeipTransformationProps](#page-71-2).[sizeOfStructLength-](#page-71-5)[Field](#page-71-5) is present for a struct the data type for the length field of the struct shall be determined by the value of [ApSomeipTransformationProps](#page-71-2).[sizeOfStructLength-](#page-71-5)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

The SOME/IP network binding doesn't automatically align parameters of a struct.

since the SOME/IP network binding shall not automatically add such padding.

[TransformationProps](#page-71-2).

or set it globally.

[Field](#page-71-5):

28 of 108

**7.2.1.2.2 Structured Datatypes (structs)**

*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-27-2"></span>structs which allow better migration of interfaces.

[tionProps](#page-95-3). c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

• *uint8* if [sizeOfStructLengthField](#page-71-5) equals 1

• *uint16* if [sizeOfStructLengthField](#page-71-5) equals 2

• *uint32* if [sizeOfStructLengthField](#page-71-5) equals 4

<span id="page-27-1"></span>c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

**[SWS\_CM\_10218]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized struct (without the size of the length field) into the length field of

<span id="page-28-0"></span>**[SWS\_CM\_10219]** d If the length is greater than the expected length of a struct (as specified in the data type definition) a deserializing SOME/IP network binding shall only interpret the expected data and skip the unexpected. c*[\(RS\\_CM\\_00201,](#page-11-1)*

To determine the start of the next expected data following the skipped unexpected part,

serialization

serialization

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the struct. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

the SOME/IP network binding can use the supplied length information.

uint32 d

float32 e[2]

**Figure 7.3: Serialization of Structs without Length Fields (Example)**

Struct\_3 f

uint32 d

float32 e[2]

**Figure 7.4: Serialization of Structs with Length Fields (Example)**

— AUTOSAR CONFIDENTIAL —

Struct\_3 f

*[RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

Struct\_1

Struct\_1

29 of 108

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

uint32 a

float32 b[2]

Struct\_2 c Struct\_2

AUTOSAR AP Release 17-03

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

<span id="page-29-0"></span>**[SWS\_CM\_10053]** d Strings shall be encoded using Unicode and terminated with a

<span id="page-29-1"></span>**[SWS\_CM\_10054]** d Different Unicode encoding shall be supported including UTF-8, UTF-16BE, and UTF-16LE. Since these encoding have a dynamic length of bytes per character, the maximum length in bytes is up to three times the length of characters in UTF-8 plus 1 Byte for the termination with a "\0" or two times the length of the characters in UTF-16 plus 2 Bytes for a "\0". UTF-8 character can be up to 6 bytes and an UTF-16 character can be up to 4 bytes. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2)*

**[SWS\_CM\_10055]** d UTF-16LE and UTF-16BE strings shall be zero terminated with a "\0" character. This means they shall end with (at least) two 0x00 Bytes. c

<span id="page-29-3"></span>**[SWS\_CM\_10056]** d UTF-16LE and UTF-16BE strings shall have an even length. c

**[SWS\_CM\_10057]** d For UTF-16LE and UTF-16BE strings having an odd length the last byte shall be silently removed by the receiving SOME/IP network binding. c

**[SWS\_CM\_10248]** d In case of UTF-16LE and UTF-16BE strings having an odd length, after removal of the last byte, the two bytes before shall be 0x00 bytes (termination) for

<span id="page-29-5"></span>**[SWS\_CM\_10058]** d All strings shall always start with a Byte Order Mark (BOM). c

For the specification of BOM, see [\[7\]](#page-6-8) and [\[8\]](#page-6-9). Please note that the BOM is used in the

**[SWS\_CM\_10059]** d The receiving SOME/IP network binding implementation shall check the BOM and handle a missing BOM or a malformed BOM as an error. c

**[SWS\_CM\_10060]** d The BOM shall be added by the SOME/IP sending network bind-

**[SWS\_CM\_10242] UTF-8 Strings** d An UTF-8 String shall be represented by an [Ap-](#page-74-1)

• which is mapped to an [ImplementationDataType](#page-84-0) with [category](#page-83-0) equal to

• with [ApplicationPrimitiveDataType](#page-74-1).[swDataDefProps](#page-76-0).[sw-](#page-105-0)[TextProps](#page-105-0).[baseType](#page-105-1).[baseTypeDefinition](#page-76-1).[baseTypeEncoding](#page-76-2) set

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

a string to be valid. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-29-8"></span>ing implementation. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

"\0"-character. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-29-4"></span>*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-29-9"></span>*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-29-7"></span>*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

[plicationPrimitiveDataType](#page-74-1)

to UTF-8

30 of 108

• with [category](#page-83-0) equal to STRING

STRING using a [DataTypeMap](#page-81-1)

<span id="page-29-6"></span>serialized strings to achieve compatibility with Unicode.

**7.2.1.2.3 Strings**

<span id="page-29-2"></span>*[RS\\_CM\\_00211\)](#page-12-1)*

c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

[mationProps](#page-71-2).[byteOrder](#page-71-1) have different values

[Props](#page-71-2).[byteOrder](#page-71-1). If not, an error shall be issued

c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

[ApplicationPrimitiveDataType](#page-74-1)

to UTF-16

the following steps:

Field shall be *uint32*.

of the following steps:

3. Remove the BOM

length (in bytes)

31 of 108

not, an error shall be issued

• with [category](#page-83-0) equal to STRING

STRING using a [DataTypeMap](#page-81-1)

<span id="page-30-0"></span>**[SWS\_CM\_10243] UTF-16 Strings** d An UTF-16 String shall be represented by an

• which is mapped to an [ImplementationDataType](#page-84-0) with [category](#page-83-0) equal to

• with [ApplicationPrimitiveDataType](#page-74-1).[swDataDefProps](#page-76-0).[sw-](#page-105-0)[TextProps](#page-105-0).[baseType](#page-105-1).[baseTypeDefinition](#page-76-1).[baseTypeEncoding](#page-76-2) set

<span id="page-30-1"></span>**[SWS\_CM\_10245] Serialization of strings** d Serialization of strings shall consist of

1. Appending BOM at the beginning, if BOM is not already available in the first 3 (UTF-8) or 2 (UTF-16) bytes of the to be serialized array containing the string. If

2. Add the Length Field - The value of the length field shall be filled with the number of bytes needed for the string, including the BOM. The data type of the Length

3. Copying the string data into the output buffer, optionally performing a conversion between UTF-16LE and UTF-16BE between platform and network byte order if [BaseTypeDirectDefinition](#page-76-3).[byteOrder](#page-76-4) and [ApSomeipTransfor-](#page-71-2)

4. Termination of the string with 0x00 (UTF-8) or 0x0000 (UTF-16) if not terminated yet - Note that this basically means that 0x00 (UTF-8) is written into the last byte or 0x0000 (UTF-16) into the last two bytes of the variable length string

<span id="page-30-2"></span>**[SWS\_CM\_10247] Deserialization of strings** d Deserialization of strings shall consist

2. Check whether BOM has the same value as [ApSomeipTransformation-](#page-71-2)

4. Silently discard the last byte of the string in case of an UTF-16 string with odd

5. Check whether the string terminates with 0x00 (UTF-8) or 0x0000 (UTF-16). If

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

1. Check whether the string starts with a BOM. If not, an error shall be issued

the BOM is already present, simply copy the BOM into the output buffer

6. Copy the string data, optionally performing a conversion between UTF-16LE and UTF-16BE between network and ECU byte order if [BaseTypeDirectDefini](#page-76-3)[tion](#page-76-3).[byteOrder](#page-76-4) and [ApSomeipTransformationProps](#page-71-2).[byteOrder](#page-71-1) have different values, optionally performing a conversion between UTF-16LE and UTF-16BE between platform and network if [BaseTypeDirectDefinition](#page-76-3).[byte-](#page-76-4)[Order](#page-76-4) and [ApSomeipTransformationProps](#page-71-2).[byteOrder](#page-71-1) have different val-

SOME/IP requires to add a length field of 8, 16 or 32 bit in front of vectors which are treated by SOME/IP as arrays with flexible length. The length field of an array describes

**[SWS\_CM\_10256]** d If attribute [sizeOfArrayLengthField](#page-71-6) of [ApSomeipTrans](#page-71-2)[formationProps](#page-71-2) is set to a value greater 0, a length field shall be inserted in front of the serialized vector for which the [ApSomeipTransformationProps](#page-71-2) is defined. c

**[SWS\_CM\_10258]** d If attribute [sizeOfArrayLengthField](#page-71-6) of [ApSomeipTrans](#page-71-2)[formationProps](#page-71-2) is not set, a length field shall be inserted in front of the serialized vector for which the [ApSomeipTransformationProps](#page-71-2) is defined. This length field shall have the data type *uint32*. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-31-3"></span>**[SWS\_CM\_10257]** d If [ApSomeipTransformationProps](#page-71-2).[sizeOfArrayLength-](#page-71-6)[Field](#page-71-6) is present for a vector the data type for the length field of the array in the serialized data stream shall be determined by the value of [ApSomeipTransforma-](#page-71-2)

**[SWS\_CM\_10076]** d A vector shall be serialized as the concatenation of the following

• the length indicator which holds the length (in bytes) of the following vector

where the size of the length field shall be determined as specified by [ApSomeip-](#page-71-2)[TransformationProps](#page-71-2).[sizeOfArrayLengthField](#page-71-6) which applies to the vector c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

• the array which contains the serialized elements of the vector

ues

**7.2.1.2.4 Vectors**

elements:

32 of 108

<span id="page-31-2"></span>the number of bytes of the array.

c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-31-4"></span>*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

[tionProps](#page-71-2).[sizeOfArrayLengthField](#page-71-6):

• *uint8* if [sizeOfArrayLengthField](#page-71-6) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-71-6) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-71-6) equals 4

<span id="page-31-0"></span>c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-31-1"></span>*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

**…**

Element\_2 Element\_3 Element\_n

**[SWS\_CM\_10234]** d A vector is represented in adaptive platform by an [Imple](#page-84-0)[mentationDataType](#page-84-0) with the category VECTOR and the attribute [dynamicArray-](#page-84-1)[SizeProfile](#page-84-1) **not** set. The payload is typed by the [ImplementationDataType](#page-84-0)

**[SWS\_CM\_10222]** d The serializing SOME/IP network binding shall write the size (in bytes) of the serialized vector (without the size of the length field) into the length field.

The layout of vectors is shown in [7.5](#page-32-3) and Figure [7.6](#page-33-4) where L\_1 and L\_2 denote the length in bytes. The serialization of one- and multi-dimensional vectors is described in

n [byte]

<span id="page-32-3"></span>**Figure 7.5: One-dimensional vector (Example)**

<span id="page-32-0"></span>**[SWS\_CM\_10070]** d A one-dimensional vector shall be serialized by concatenating the

<span id="page-32-1"></span>**[SWS\_CM\_10072]** d The serialization of multi-dimensional vectors shall happen in

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

vector elements in order. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

depth-first order. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

A one-dimensional vector carries a number of elements of the same type.

referenced by [subElement](#page-84-2) c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-32-2"></span>In case of nested vectors, the same scheme applies.

c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

Element\_1

element size e

the next two subchapters.

Length n

8,16 or 32 bit

33 of 108

**7.2.1.2.5 One-dimensional**

**7.2.1.2.6 Multi-dimensional**

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

L\_2 **…**

L\_2 [byte]

Element\_a[2][j…k\_2]

Element\_a[1][j…k\_1]

L\_1

**7.2.1.2.7 Associative Maps**

Length n

8,16 or 32 bit

<span id="page-33-0"></span>respectively.

*[RS\\_CM\\_00211\)](#page-12-1)*

34 of 108

<span id="page-33-4"></span>L\_1 [byte]

E1,k\_1

**Figure 7.6: Multi-dimensional vector (Example)**

In case of multi-dimensional vectors, each vector (serialized as SOME/IP array) needs

Associative maps are modeled as [ApplicationAssocMapDataType](#page-72-0)s in the Manifest. As stated in the AUTOSAR Manifest Specification [\[9\]](#page-6-10) the "natural" language binding for C++ for an associative map is std::map<key\_type,value\_type> where key\_type is the data type used for the key of the a map element and value\_type is the data type for the value of a map element. Hereby key\_type and value\_type are derived from the [ApplicationAssocMapElement](#page-73-1) of the [key](#page-72-1) and the [value](#page-73-2)

**[SWS\_CM\_10261] Serialization of an associative map** d As far as serialization is concerned the serialized representation of an associative map shall consist of the fol-

• **Length field:** A length field describing the size of the associative map excluding

<span id="page-33-1"></span>**[SWS\_CM\_10262] Insertion of an associative map length field** d If attribute [sizeO](#page-71-6)[fArrayLengthField](#page-71-6) of [ApSomeipTransformationProps](#page-71-2) is set to a value greater than 0, a length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-71-2) is defined. This length field shall have

<span id="page-33-3"></span>**[SWS\_CM\_10267] Insertion of an associative map length field** d If attribute [size-](#page-71-6)[OfArrayLengthField](#page-71-6) of [ApSomeipTransformationProps](#page-71-2) is not set, a length field shall be inserted in front of the serialized associative map for which the [ApSomeipTransformationProps](#page-71-2) is defined. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2)*

<span id="page-33-2"></span>**[SWS\_CM\_10264] Size of the associative map length field** d If [ApSomeipTrans](#page-71-2)[formationProps](#page-71-2).[sizeOfArrayLengthField](#page-71-6) is present for an associative map

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

the data type *uint32*. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

n [byte]

<sup>E</sup>1,1 <sup>E</sup>1,2 **…**

to have its own length field. See k\_1 and k\_2 in Figure [7.6.](#page-33-4)

lowing parts without any intermediate padding:

the length field itself in units of bytes.

c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

• **Elements:** The individual map elements themselves

AUTOSAR AP Release 17-03

E1,k\_2

the data type of the length field for the associative map shall be determined by the

<span id="page-34-0"></span>**[SWS\_CM\_10265] Serialization of associative map elements** d The individual elements of the associative map shall be serialized as a sequence of key-value pairs without any *additonal* intermediate padding. Hereby the key attribute of an element shall be serialized first followed by the value attribute of this element. c*[\(RS\\_CM\\_00201,](#page-11-1)*

Table [7.2](#page-34-2) illustrates the serialized form of an exaple map consisting of 3 elements where each element consists of a key-value pair of type uint16 each. The [sizeO-](#page-71-6)

**Table 7.2: Example of a serialized associative map**

<span id="page-34-1"></span>**[SWS\_CM\_10266] Applicability of mandatory padding after variable length data elements** d Any mandatory padding after variable length data elements according to [TPS\_MANI\_03104] shall be applied after the serialized key attribute as well as after the value attribute in case the respective attributes is typed by a variable length data

Note: Adhering to [\[SWS\\_CM\\_10266\]](#page-34-1) is essential to ensure interoperability with the AUTOSAR classic platform where maps may be modelled as [ApplicationAr](#page-72-2)[rayDataType](#page-72-2) with a [dynamicArraySizeProfile](#page-72-3) of VSA\_LINEAR where each array element is an [ApplicationRecordDataType](#page-74-2) of variable length and thus

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[TPS\_SYST\_02126] applies to the individual [ApplicationRecordElement](#page-75-1)s.

value of [ApSomeipTransformationProps](#page-71-2).[sizeOfArrayLengthField](#page-71-6):

• *uint8* if [sizeOfArrayLengthField](#page-71-6) equals 1

• *uint16* if [sizeOfArrayLengthField](#page-71-6) equals 2

• *uint32* if [sizeOfArrayLengthField](#page-71-6) equals 4

key0 value0 key1 value1 key2 value2

type. c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

c*[\(RS\\_CM\\_00201,](#page-11-1) [RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

*[RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00211\)](#page-12-1)*

length field = 12 Bytes

35 of 108

<span id="page-34-2"></span>[fArrayLengthField](#page-71-6) is set to 4 bytes.

<span id="page-35-0"></span>**8 Communication API specification**

This chapter describes the header files of the ara::com API.

<span id="page-35-5"></span>specific for a header file are described in own sub-chapters.

<span id="page-35-6"></span>The header files are not allowed to create objects in memory.

contain code that creates objects in memory. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

The so-called input for the header files are the AUTOSAR metamodel classes within the [ServiceInterface](#page-93-0) description, as defined in the AUTOSAR Adaptive Method-

The following requirements are applicable for all header files; requirements which are

**[SWS\_CM\_01003] Inclusion protection** d Before any other definitions, a header file shall contain the multiple inclusion protection mechanism as defined by [SWS\_AP\_00002] in AUTOSAR SWS General [\[11\]](#page-6-12), with the corresponding #endif at

**[SWS\_CM\_01014] No memory allocation in header files** d The header files shall not

The required folder structure for the ARA public header files is defined by [SWS\_AP\_00001] in AUTOSAR SWS General [\[11\]](#page-6-12). This applies to the *Types header file*, but the folder structure for the *Service header file*s and the *Common header file* is

**[SWS\_CM\_01020] Folder structure** d The *Service header file*s defined by [\[SWS\\_CM\\_01002\]](#page-35-4) and the *Common header file* defined by [\[SWS\\_CM\\_01012\]](#page-38-2) shall

<folder> is the start folder for the ara::com header files specific for a project or plat-

<namespace[0]> ... <namespace[n]> are the namespace names as defined in

The *Service header file*s are the central definition of the ara::com API and any associated data structures that are required by the AdaptiveApplication software components

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<folder>/<namespace[0]>/<namespace[1]>/.../<namespace[n]>/

<span id="page-35-1"></span>**8.1 C++ language binding**

the end of the file. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<span id="page-35-7"></span>derived from the namespace hierarchy.

[\[SWS\\_CM\\_01005\]](#page-36-1). c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<span id="page-35-4"></span>to use the communication management.

<span id="page-35-3"></span>**8.1.1.1 Service header files**

be located within the folder:

where:

36 of 108

form vendor,

<span id="page-35-2"></span>**8.1.1 API Header files**

ology Specification [\[10\]](#page-6-11).

**[SWS\_CM\_01002] Service header files existence** d The communication management shall provide one *Proxy header file* and one *Skeleton header file* for each [Ser](#page-93-0)[viceInterface](#page-93-0) defined in the input by using the file name <name>\_proxy.h for the *Proxy header file* and <name>\_skeleton.h for the *Skeleton header file*, where <name> is the [ServiceInterface](#page-93-0).[shortName](#page-90-5) converted to lower-case letters. c

<span id="page-36-0"></span>**[SWS\_CM\_01004] Inclusion of common header file** d The *Proxy* and *Skeleton*

where <name> is the the [ServiceInterface](#page-93-0).[shortName](#page-90-5) converted to lower-case

Namespaces are used to separate the definition of services from each other to prevent name conflicts and they allow to use reasonably short names. It is recommended to

<span id="page-36-1"></span>**[SWS\_CM\_01005] Namespace of Service header files** d Based on the [symbol](#page-86-1) attributes of the ordered [SymbolProps](#page-106-2) aggregated by [ServiceInterface](#page-93-0) in role

define the name space unique, e.g. by using the company domain name.

[namespace](#page-93-1), the C++ namespace of the *Service header file* shall be:

<sup>1</sup> namespace <ServiceInterface.namespace[0].symbol> { <sup>2</sup> namespace <ServiceInterface.namespace[1].symbol> {

<sup>4</sup> namespace <ServiceInterface.namespace[n].symbol> {

<sup>6</sup> } // namespace <ServiceInterface.namespace[n].symbol>

<sup>8</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>9</sup> } // namespace <ServiceInterface.namespace[0].symbol>

with all namespace names converted to lower-case letters. c*[\(RS\\_CM\\_00002\)](#page-10-7)*

Starting from the innermost namespace as defined by [\[SWS\\_CM\\_01005\]](#page-36-1), there are additional C++ namespaces for the proxy or the skeleton and for the events and methods. These namespaces are used for the declarations and definitions as described in

**[SWS\_CM\_01006] Service skeleton namespace** d The C++ namespace for a specific

<span id="page-36-3"></span>**[SWS\_CM\_01007] Service proxy namespace** d The C++ namespace for a specific

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*[\(RS\\_CM\\_00001\)](#page-10-6)*

*header file* shall include the *Common header file*:

<sup>1</sup> **#include** "<name>\_common.h"

letters. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<sup>3</sup> namespace <...> {

<sup>7</sup> } // namespace <...>

service skeleton class shall be: <sup>1</sup> namespace skeleton {

service proxy class shall be: <sup>1</sup> namespace proxy {

<sup>3</sup> } // namespace proxy

<sup>3</sup> } // namespace skeleton

<sup>5</sup> ...

<span id="page-36-2"></span>chapter [8.1.3.](#page-61-0)

<sup>2</sup> ...

<sup>2</sup> ...

37 of 108

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

<span id="page-37-0"></span>**[SWS\_CM\_01009] Service events namespace** d The *Proxy* and *Skeleton header file* shall provide a C++ namespace for the definition of events within the namespace

<span id="page-37-1"></span>**[SWS\_CM\_01015] Service methods namespace** d The *Proxy header file* shall provide a C++ namespace for the definition of methods within the namespace defined by

As a summary of the C++ namespace requirements [\[SWS\\_CM\\_01005\]](#page-36-1), [\[SWS\\_CM\\_01006\]](#page-36-2) and [\[SWS\\_CM\\_01009\]](#page-37-0), the namespace hierarchy in the *Skeleton*

As a summary of the C++ namespace requirements [\[SWS\\_CM\\_01005\]](#page-36-1), [\[SWS\\_CM\\_01007\]](#page-36-3), [\[SWS\\_CM\\_01009\]](#page-37-0) and [\[SWS\\_CM\\_01015\]](#page-37-1), the namespace

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

defined by [\[SWS\\_CM\\_01006\]](#page-36-2) and [\[SWS\\_CM\\_01007\]](#page-36-3) respectively:

 namespace <ServiceInterface.namespace[0].symbol> { namespace <ServiceInterface.namespace[1].symbol> {

namespace <ServiceInterface.namespace[n].symbol> {

} // namespace <ServiceInterface.namespace[n].symbol>

 } // namespace <ServiceInterface.namespace[1].symbol> } // namespace <ServiceInterface.namespace[0].symbol>

 namespace <ServiceInterface.namespace[0].symbol> { namespace <ServiceInterface.namespace[1].symbol> {

namespace <ServiceInterface.namespace[n].symbol> {

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

[\[SWS\\_CM\\_01007\]](#page-36-3):

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

*header file* looks like:

namespace <...> {

namespace skeleton{

namespace events {

} // namespace events

} // namespace skeleton

hierarchy in the *Proxy header file* looks like:

} // namespace <...>

namespace <...> {

namespace proxy{

namespace events {

} // namespace events

...

...

 ...

38 of 108

...

...

namespace events {

} // namespace events

namespace methods {

} // namespace methods

10

14 <sup>15</sup> ...

<sup>12</sup> ...

<sup>11</sup> namespace methods {

<sup>13</sup> } // namespace methods

<sup>16</sup> } // namespace proxy

<sup>18</sup> } // namespace <...>

<span id="page-38-0"></span>**8.1.1.2 Common header file**

<span id="page-38-2"></span>tions are described in detail in chapter [8.1.2.5.](#page-49-0)

<span id="page-38-1"></span>[BaseType](#page-76-5) of the data type declarations.

<sup>1</sup> **#include** "ara/com/types.h"

<span id="page-38-3"></span>files need to be included into the *Common header file*.

<span id="page-38-5"></span>requirement [\[SWS\\_CM\\_01010\]](#page-39-6). c*[\(RS\\_CM\\_00001\)](#page-10-6)*

include the *Types header file*:

c*[\(RS\\_CM\\_00001\)](#page-10-6)*

*[\(RS\\_CM\\_00001\)](#page-10-6)*

39 of 108

<sup>17</sup> } // namespace <ServiceInterface.namespace[n].symbol>

<sup>19</sup> } // namespace <ServiceInterface.namespace[1].symbol> <sup>20</sup> } // namespace <ServiceInterface.namespace[0].symbol>

The *Common header file* includes the ara::com specific type declarations derived from the [ImplementationDataType](#page-84-0)s created from the definitions of AUTOSAR meta model classes within the [ServiceInterface](#page-93-0) description. Such data type declara-

**[SWS\_CM\_01012] Common header file existence** d The communication management shall provide a *Common header file* for each [ServiceInterface](#page-93-0) defined in the input by using the file name <name>\_common.h, where <name> is the [ServiceIn-](#page-93-0)

As a minimal requirement, the *Types header file* needs to be included, but there might be additional includes, e.g. for std::string or std::vector, depending on the

**[SWS\_CM\_01001] Inclusion of Types header file** d The *Common header file* shall

It is not mandatory that all declarations and definitions are located directly in the *Common header file*. A Communication Management implementation might also distribute the declarations and definitions into different header files, but at least all those header

**[SWS\_CM\_01016] Data Type definitions in Common header file** d The *Common header file* shall include the type definitions and structure and class definitions for all the AUTOSAR Data Types according to [\[SWS\\_CM\\_00402\]](#page-52-2), [\[SWS\\_CM\\_00403\]](#page-53-0), [\[SWS\\_CM\\_00404\]](#page-54-0), [\[SWS\\_CM\\_00405\]](#page-54-1), [\[SWS\\_CM\\_00406\]](#page-56-0), [\[SWS\\_CM\\_00407\]](#page-57-0), [\[SWS\\_CM\\_00408\]](#page-57-1), [\[SWS\\_CM\\_00409\]](#page-58-0), [\[SWS\\_CM\\_00410\]](#page-59-0) and [\[SWS\\_CM\\_00424\]](#page-59-1).c

<span id="page-38-4"></span>**[SWS\_CM\_01017] Service Type definitions in Common header file** d The *Common header file* shall include the information to identify the service type according to the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[terface](#page-93-0).[shortName](#page-90-5) converted to lower-case letters. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

**[SWS\_CM\_01008] Common header file namespace** d The declarations and definitions according [\[SWS\\_CM\\_01016\]](#page-38-3) and [\[SWS\\_CM\\_01017\]](#page-38-4) shall be located in the C++ namespace as defined by [\[SWS\\_CM\\_01005\]](#page-36-1) to match to the namespace of the related

The *Types header file* includes the data type definitions which are specific for the ara::com API. Such data type definitions are used in the standardized proxy and skele-

**[SWS\_CM\_01013] Types header file existence** d The communication management shall provide a *Types header file* by using the file name types.h. c*[\(RS\\_CM\\_00001\)](#page-10-6)*

<span id="page-39-5"></span>**[SWS\_CM\_01018] Types header file namespace** d The C++ namespace for the data

It is not mandatory that all data type definitions are located directly in the *Types header file*. A Communication Management implementation might also distribute the definitions into different header files, but at least all those header files need to be included

**[SWS\_CM\_01019] Data Type declarations in Types header file** d The *Types header file* shall include the data type definitions according to [\[SWS\\_CM\\_00300\]](#page-42-2), [\[SWS\\_CM\\_00301\]](#page-43-4), [\[SWS\\_CM\\_00302\]](#page-40-0), [\[SWS\\_CM\\_00303\]](#page-40-1), [\[SWS\\_CM\\_00304\]](#page-41-0), [\[SWS\\_CM\\_00305\]](#page-41-1), [\[SWS\\_CM\\_00306\]](#page-42-3), [\[SWS\\_CM\\_00307\]](#page-42-4), [\[SWS\\_CM\\_00308\]](#page-42-1), [\[SWS\\_CM\\_00309\]](#page-42-5), [\[SWS\\_CM\\_00310\]](#page-43-2), [\[SWS\\_CM\\_00311\]](#page-43-3) and [\[SWS\\_CM\\_00312\]](#page-41-2). c

This chapter describes the data types used by the ara::com API, both the specific ones which are part of the standardized proxy and skeleton interfaces, and the ones derived

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

skeleton and proxy header file. c*[\(RS\\_CM\\_00002\)](#page-10-7)*

type definitions included by the *Types header file* shall be:

from the description based on the AUTOSAR Metamodel.

<span id="page-39-6"></span>A service can be identified by a fully qualified name and a version.

<span id="page-39-2"></span>**8.1.2.1 Service Identifier Data Types**

<span id="page-39-0"></span>**8.1.1.3 Types header file**

<sup>1</sup> namespace ara { <sup>2</sup> namespace com {

<sup>4</sup> } // namespace com <sup>5</sup> } // namespace ara

<span id="page-39-4"></span>into the *Types header file*.

<sup>3</sup> ...

c*[\(RS\\_CM\\_00002\)](#page-10-7)*

*[\(RS\\_CM\\_00001\)](#page-10-6)*

40 of 108

<span id="page-39-1"></span>**8.1.2 API Data Types**

<span id="page-39-3"></span>ton interfaces defined in chapter [8.1.3.](#page-61-0)

**[SWS\_CM\_01010] Service Identifier Class** d The Communication Management shall provide a C++ class named [ServiceInterface](#page-93-0).[shortName](#page-90-5). The class contains at least a fully qualified name identifier and a service version identifier to express the service type information, but the type of these identifiers and additional extensions are specific to the communication management provider: their concrete realization is

There might exist different instances of exactly the same service in the system. To handle this, an InstanceIdentifier is used to identify a specific instance of a

**[SWS\_CM\_00302] Instance Identifier Class** d The Communication Management shall provide a class InstanceIdentifier. It only contains instance information, but does not contain a fully qualified name, which would also have service type infor-

The definition of the InstanceIdentifier can be extended by the Communication Management software provider, but at least the given class constructor and class

The following data types are used for the handling of services on the service consumer

To identify a triggered request to find a service, the StartFindService method returns a FindServiceHandle which can be used to cancel this request with StopFindService. See [\[SWS\\_CM\\_00123\]](#page-63-3) and [\[SWS\\_CM\\_00125\]](#page-63-5) for more details

**[SWS\_CM\_00303] Find Service Handle** d The Communication Management shall provide the definition of an opaque FindServiceHandle with exactly this name. FindServiceHandle shall be equality comparable (operator==), less-than comparable (operator<) and copy-assignable (operator=) to allow storing and managing FindServiceHandles in C++ container classes by the using application. The

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

implementation defined.

c*[\(RS\\_CM\\_00200\)](#page-10-8)*

<sup>2</sup> public:

mation.

<sup>2</sup> public:

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

<span id="page-40-1"></span>on these methods.

41 of 108

<sup>8</sup> };

<sup>5</sup> };

<sup>1</sup> class <ServiceInterface.shortName> {

method signatures must be preserved.

<sup>3</sup> static const InstanceIdentifier Any;

<sup>4</sup> explicit InstanceIdentifier(std::string value);

side. They are part of the API defined for the proxy side.

<sup>6</sup> bool operator==(const InstanceIdentifier& other) const; <sup>7</sup> bool operator<(const InstanceIdentifier& other) const;

<sup>1</sup> class InstanceIdentifier {

<sup>5</sup> std::string toString() const;

<sup>3</sup> static constexpr ServiceIdentifierType ServiceIdentifier;

<sup>4</sup> static constexpr ServiceVersionType ServiceVersion;

<span id="page-40-0"></span>service. It is part of the API defined for the skeleton side.

exact definition of FindServiceHandle is communication management implementa-

<span id="page-41-2"></span>**[SWS\_CM\_00312] Handle Type Class** d The Communication Management shall provide the definition of HandleType. It types the handle for a specific service instance and shall contain the information that is needed to create a ServiceProxy. The definition of the HandleType can be extended by the Communication Management software provider, but at least the given class and class method signatures must be

The definition of the HandleType class shall be located inside the ServiceProxy class defined by [\[SWS\\_CM\\_00004\]](#page-61-2). This allows the Communication Management software to provide handles with different implementation dependent on the binding

Since the Communication Management software is responsible for creation of handles and the application just uses instances of it, the constructor signature is not part of the

**[SWS\_CM\_00304] Service Handle Container** d The Communication Management shall provide the definition of ServiceHandleContainer. The container holds a list of service handles and is used as a return value of the FindService methods. The assigned data type is allowed to be changed by the Communication Management

<span id="page-41-1"></span>**[SWS\_CM\_00305] Find Service Handler** d The Communication Management shall provide the definition of FindServiceHandler as a function wrapper for the handler function that gets called by the Communication Management software in case the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

software provider, but must be compliant to C++11 containers according to [\[12\]](#page-6-13).

For example, a definition of FindServiceHandle could look like this:

<sup>3</sup> inline bool operator==(const HandleType &other) const; <sup>4</sup> const ara::com::InstanceIdentifier &GetInstanceId() const;

<sup>2</sup> using ServiceHandleContainer = std::vector<T>;

tion specific. c*[\(RS\\_CM\\_00102\)](#page-10-2)*

<sup>2</sup> internal::ServiceId service\_id; <sup>3</sup> internal::InstanceId instance\_id;

<sup>1</sup> struct FindServiceHandle {

to the represented service.

<span id="page-41-0"></span>HandleType specification.

<sup>1</sup> template <typename T>

service availability changes.

<sup>1</sup> template <typename T> <sup>2</sup> using FindServiceHandler =

42 of 108

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

<sup>1</sup> class HandleType {

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

<sup>4</sup> std::uint32\_t uid;

<sup>5</sup> // operators

preserved.

<sup>2</sup> public:

<sup>5</sup> };

<sup>6</sup> ... <sup>7</sup> };

<sup>3</sup> std::function<void(ServiceHandleContainer<T>)>;

<sup>1</sup> enum class EventCacheUpdatePolicy : uint8\_t {

<span id="page-42-2"></span>**[SWS\_CM\_00300] Event Cache Update Policy** d The Communication Management shall provide an enumeration EventCacheUpdatePolicy which defines the policy of

<span id="page-42-3"></span>**[SWS\_CM\_00306] Sample Pointer** d The Communication Management shall provide the definition of SamplePtr as a pointer to a data sample. The implementation is

<span id="page-42-4"></span>**[SWS\_CM\_00307] Sample Container** d The Communication Management shall provide the definition of SampleContainer. The container holds a list of pointers to data samples and is received via event communication. The assigned data type is allowed to be changed by the Communication Management software provider, but must be

<span id="page-42-1"></span>**[SWS\_CM\_00308] Sample Allocatee Pointer** d The Communication Management shall provide the definition of SampleAllocateePtr as a pointer to a data sample allocated by the middleware implementation. The implementation is allowed to

**[SWS\_CM\_00309] Event Receive Handler** d The Communication Management shall provide the definition of EventReceiveHandler as a function wrapper for the handler function that gets called by the Communication Management software in case new event data arrives for an event. The implementation is allowed to be changed by the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

be changed by the Communication Management software provider.

allowed to be changed by the Communication Management software provider.

<span id="page-42-0"></span>**8.1.2.2 Event Related Data Types**

c*[\(RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00203\)](#page-11-3)*

<sup>2</sup> using SamplePtr = std::shared\_ptr<T>;

compliant to C++11 containers according to [\[12\]](#page-6-13).

<sup>2</sup> using SampleAllocateePtr = std::unique\_ptr<T>;

Communication Management software provider.

<sup>2</sup> using SampleContainer = std::vector<T>;

c*[\(RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00203\)](#page-11-3)*

c*[\(RS\\_CM\\_00202,](#page-11-2) [RS\\_CM\\_00203\)](#page-11-3)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

the event cache update.

<sup>1</sup> template <typename T>

<sup>1</sup> template <typename T>

<sup>1</sup> template <typename T>

<span id="page-42-5"></span>c*[\(RS\\_CM\\_00201\)](#page-11-1)*

43 of 108

<sup>2</sup> kLastN, <sup>3</sup> kNewestN

<sup>4</sup> };

<sup>1</sup> using EventReceiveHandler = std::function<void()>;

<sup>1</sup> enum class SubscriptionState : uint8\_t {

c*[\(RS\\_CM\\_00103,](#page-10-4) [RS\\_CM\\_00104\)](#page-10-5)*

c*[\(RS\\_CM\\_00103,](#page-10-4) [RS\\_CM\\_00104\)](#page-10-5)*

<span id="page-43-0"></span>**8.1.2.3 Method Related Data Types**

processing modes for the service implementation side. <sup>1</sup> enum class MethodCallProcessingMode : uint8\_t {

<sup>1</sup> using SubscriptionStateChangeHandler = <sup>2</sup> std::function<void(SubscriptionState)>;

<span id="page-43-2"></span>**[SWS\_CM\_00310] Subscription State** d The Communication Management shall provide an enumeration SubscriptionState which defines the subscription state of an

<span id="page-43-3"></span>**[SWS\_CM\_00311] Subscription State Changed Handler** d The Communication Management shall provide the definition of SubscriptionStateChangeHandler as a function wrapper for the handler function that gets called by the Communication

<span id="page-43-4"></span>**[SWS\_CM\_00301] Method Call Processing Mode** d The Communication Management shall provide an enumeration MethodCallProcessingMode which defines the

The expected behavior of each processing mode is described in [\[SWS\\_CM\\_00198\]](#page-68-1).

The following section describes the Future and Promise class templates used in ara::com to provide and retrieve the results of method calls. Whenever there is a mention of a standard C++11 item (class, class template, enum or function) such as std::future or std::promise, the implied source material is

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Management software in case the subscription state of an event has changed.

c*[\(RS\\_CM\\_00203\)](#page-11-3)*

<sup>2</sup> kSubscribed, <sup>3</sup> kNotSubscribed

event.

<sup>2</sup> kPoll, <sup>3</sup> kEvent,

44 of 108

<sup>5</sup> };

<sup>4</sup> kEventSingleThread

<span id="page-43-1"></span>**8.1.2.4 Generic Data Types**

**8.1.2.4.1 Future and Promise**

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

<sup>4</sup> };

[\[13\]](#page-6-14). Whenever there is a mention of an experimental C++ item such as std::experimental::future::is\_ready, the implied source material is [\[14\]](#page-6-15).

Futures are technically referred to as "asynchronous return objects", and promises are referred to as "asynchronous providers". Their interaction is made possible by a "shared state". The "shared state" concept is described in [\[13\]](#page-6-14), section 30.6.4. The description also applies to the shared state behind ara::com Future and Promise,

• ", as used by async when policy is launch::deferred" is removed from paragraph

• Paragraph 10, referring to "promise::set\_value\_at\_thread\_exit", is re-

<span id="page-44-0"></span>**[SWS\_CM\_00320] FutureStatus** d The Communication Management shall provide an enumeration FutureStatus which contains an operation status for timed wait

**Note:** The meaning of the values is the same as that of the corresponding ones in

**[SWS\_CM\_00321] Future Class Template** d The Communication Management shall provide a Future class template which provides a way to check and retrieve results of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

with the following amendments:

functions of ara::com::Future.

enum class FutureStatus : uint8\_t {

2.

moved.

ready, timeout

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

method calls.

class Future {

~Future();

45 of 108

<span id="page-44-1"></span>std::future\_status.

template<typename T>

// Default constructor Future() noexcept; // Move constructor

Future(Future&&) noexcept;

// Move assignment operator

// Returns the result

// Default copy constructor deleted Future(const Future&) = delete;

// Specialized unwrapping constructor Future(Future<Future<T>>&&) noexcept;

Future& operator=(Future&&) noexcept;

// Default copy assignment operator deleted Future& operator=(const Future&) = delete;

};

T get();

// Check if the Future has any shared state

// Block until the shared state is ready.

const std::chrono::duration<Rep,Period>& timeout\_duration) const;

const std::chrono::time\_point<Clock,Duration>& abs\_time) const;

auto then(F&& func) -> Future<decltype(func(std::move(\*this)))>;

// Set a continuation for when the shared state is ready.

<span id="page-45-0"></span>**[SWS\_CM\_00322] Future default constructor** d The Future constructor

<span id="page-45-1"></span>**[SWS\_CM\_00323] Future move constructor** d The Future constructor

<span id="page-45-2"></span>**[SWS\_CM\_00324] Future unwrapping constructor** d The Future constructor

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

// Return true only when the shared state is ready.

// Wait for a specified relative time. template< class Rep, class Period >

// Wait until a specified absolute time. template <class Clock, class Duration>

bool valid() const noexcept;

void wait() const;

FutureStatus wait\_for(

FutureStatus wait\_until(

template <typename F>

bool is\_ready() const;

c*[\(RS\\_CM\\_00214,](#page-13-5) [RS\\_CM\\_00215\)](#page-13-6)*

behaves as the std::future constructor

<sup>1</sup> Future(Future&&) noexcept;

<sup>1</sup> future(future&&) noexcept;

behaves as the std::future constructor

<sup>1</sup> Future(Future<Future<T>>&&) noexcept;

<sup>1</sup> future(future<future<R>>&&) noexcept;

behaves as the std::experimental::future constructor

<sup>1</sup> Future() noexcept;

<sup>1</sup> future() noexcept;

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

46 of 108

};

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

<sup>1</sup> T get();

<sup>1</sup> R get();

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

*[\(RS\\_CM\\_00214\)](#page-13-5)*

47 of 108

<sup>1</sup> **void** wait() **const**;

<sup>1</sup> **void** wait() **const**;

<sup>2</sup> FutureStatus wait\_for(

<sup>2</sup> future\_status wait\_for(

behaves as the std::future function

<span id="page-46-0"></span>**[SWS\_CM\_00325] Move assignment operator** d The Future operator

<sup>1</sup> Future& operator=(Future&&) noexcept;

<sup>1</sup> future& operator=(future&& rhs) noexcept;

<span id="page-46-1"></span>**[SWS\_CM\_00326] Future::get** d The Future function

<span id="page-46-2"></span>**[SWS\_CM\_00327] Future::valid** d The Future function

<span id="page-46-3"></span>**[SWS\_CM\_00328] Future::wait** d The Future function

<span id="page-46-4"></span>**[SWS\_CM\_00329] Future::wait\_for** d The Future function

<sup>3</sup> **const** chrono::duration<Rep, Period>& rel\_time) **const**;

<span id="page-46-5"></span>**[SWS\_CM\_00330] Future::wait\_until** d The Future function

but using FutureStatus instead of std::future\_status.

<sup>3</sup> **const** std::chrono::duration<Rep,Period>& timeout\_duration) **const**;

**Note:** The value std::future\_status::deferred has no correpondent. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

behaves as the std::future operator

behaves as the std::future function

<sup>1</sup> bool valid() **const** noexcept;

behaves as the std::future function <sup>1</sup> bool valid() **const** noexcept;

Behaves as the std::future function

<sup>1</sup> template< class Rep, class Period >

<sup>1</sup> template <class Rep, class Period>

<sup>1</sup> template <class Clock, class Duration>

<sup>1</sup> template <class Clock, class Duration>

but using FutureStatus instead of std::future\_status.

<span id="page-47-2"></span>**[SWS\_CM\_00331] Future::then** d The Future function

behaves as the std::experimental::future function

but without performing *implicit unwrapping*. c*[\(RS\\_CM\\_00215\)](#page-13-6)*

behaves as the std::experimental::future function

<span id="page-47-0"></span>**[SWS\_CM\_00332] Future::is\_ready** d The Future function

<sup>3</sup> **const** std::chrono::time\_point<Clock,Duration>& abs\_time) **const**;

<sup>3</sup> **const** chrono::time\_point<Clock, Duration>& abs\_time) **const**;

**Note:** The value std::future\_status::deferred has no correpondent. c

<span id="page-47-1"></span>**[SWS\_CM\_00340] Promise Class Template** d The Communication Management shall provide a Promise class template which provides a way to set a value or ex-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<sup>2</sup> **auto** then(F&& func) -> Future<decltype(func(std::move(\*this)))>;

<sup>2</sup> FutureStatus wait\_until(

behaves as the std::future function

<sup>2</sup> future\_status wait\_until(

<sup>1</sup> template <typename F>

<sup>1</sup> template <class F>

<sup>1</sup> bool is\_ready() **const**;

<sup>1</sup> bool is\_ready() **const**;

ception into the shared state.

// Default constructor

// Move constructor

// Default copy constructor deleted Promise(const Promise&) = delete;

// Default copy assignment operator deleted Promise& operator=(const Promise&) = delete;

Promise(Promise&&) noexcept;

template <class T> class Promise {

Promise();

~Promise();

public:

48 of 108

c*[\(RS\\_CM\\_00214\)](#page-13-5)*

<sup>2</sup> <<see below>> then(F&& func);

*[\(RS\\_CM\\_00214\)](#page-13-5)*

// Move assignment operator

Future<T> get\_future();

Promise& operator=(Promise&&) noexcept;

// Return a Future with the same shared state.

// Set a handler to be called, upon future destruction. void set\_future\_dtor\_handler(std::function<void> handler);

<span id="page-48-0"></span>**[SWS\_CM\_00341] Promise default constructor** d The Promise constructor

<span id="page-48-1"></span>**[SWS\_CM\_00342] Promise move constructor** d The Promise constructor

<span id="page-48-2"></span>**[SWS\_CM\_00343] Promise move assignment operator** d The Promise operator

Note: the promise::swap function the explanation in the standard refers to has no correspondent for Promise, but the standard function's behaviour is considered. c

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

// Store an exception in the shared state. void set\_exception(std::exception\_ptr p);

// Store a value in the shared state.

void set\_value(const T& value);

behaves as the std::promise constructor

void set\_value(T&& value);

c*[\(RS\\_CM\\_00214,](#page-13-5) [RS\\_CM\\_00215\)](#page-13-6)*

c*[\(RS\\_CM\\_00214,](#page-13-5) [RS\\_CM\\_00215\)](#page-13-6)*

<sup>1</sup> Promise(Promise&&) noexcept;

<sup>1</sup> promise(promise&&) noexcept;

behaves as the std::promise operator

c*[\(RS\\_CM\\_00214,](#page-13-5) [RS\\_CM\\_00215\)](#page-13-6)*

*[\(RS\\_CM\\_00214,](#page-13-5) [RS\\_CM\\_00215\)](#page-13-6)*

<sup>1</sup> Future<T> get\_future();

49 of 108

behaves as the std::promise function

behaves as the std::promise constructor

<sup>1</sup> Promise& operator=(Promise&&) noexcept;

<sup>1</sup> promise& operator=(promise&& rhs) noexcept;

<span id="page-48-3"></span>**[SWS\_CM\_00344] Promise::get\_future** d The Promise function

<sup>1</sup> Promise();

<sup>1</sup> promise();

};

but returning a Future instead of an std::future. c*[\(RS\\_CM\\_00214,](#page-13-5)*

<span id="page-49-2"></span>**[SWS\_CM\_00346] Promise::set\_value, universal reference version** d The

<span id="page-49-4"></span>**[SWS\_CM\_00348] Promise::set\_future\_dtor\_handler** d The Promise func-

sets a handler to be called upon destruction of the Future associated with the

Note: the destruction of the associated Future implies the value or exception set by the Promise cannot be received from that point on. c*[\(RS\\_CM\\_00214,](#page-13-5)*

The data types described in the previous chapters are derived from the ara::com API design and as an integral part of the API, they explicitly need to exist to make use of

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-49-3"></span>**[SWS\_CM\_00347] Promise::set\_exception** d The Promise function

<sup>1</sup> **void** set\_future\_dtor\_handler(std::function<**void**> handler);

**[SWS\_CM\_00345] Promise::set\_value** d The Promise function

<sup>1</sup> future<R> get\_future();

<sup>1</sup> **void** set\_value(**const** T& value);

<sup>1</sup> **void** promise::set\_value(**const** R& r);

behaves as the std::promise function

c*[\(RS\\_CM\\_00214,](#page-13-5) [RS\\_CM\\_00215\)](#page-13-6)*

<sup>1</sup> **void** set\_value(T&& value);

c*[\(RS\\_CM\\_00214,](#page-13-5) [RS\\_CM\\_00215\)](#page-13-6)*

c*[\(RS\\_CM\\_00214,](#page-13-5) [RS\\_CM\\_00215\)](#page-13-6)*

Promise's shared state.

*[RS\\_CM\\_00215\)](#page-13-6)*

ara::com API.

50 of 108

behaves as the std::promise function <sup>1</sup> **void** promise::set\_value(R&& r);

behaves as the std::promise function

<sup>1</sup> **void** set\_exception(std::exception\_ptr p);

<sup>1</sup> **void** set\_exception(exception\_ptr p);

<span id="page-49-0"></span>**8.1.2.5 Communication Payload Data Types**

<span id="page-49-1"></span>*[RS\\_CM\\_00215\)](#page-13-6)*

Promise function

tion

In contrast to this, the types described in this chapter will exist only if there is a related [AutosarDataType](#page-75-2) configured by the user, i.e. they are fully dependent to the data type related input configuration. These data types are intended to be used for the definition of the "payload" of events, operations and fields, but also for the implementation

The parameters used in the event and method signatures of the ara::com API are depending on the design of the service. So they are usually generated based on the [DataPrototype](#page-80-0)s of the [ServiceInterface](#page-93-0) description. Their mapping to C++

The AUTOSAR Meta Model defines the [AutosarDataPrototype](#page-75-3) which can be typed by an [ApplicationDataType](#page-73-3) or an [ImplementationDataType](#page-84-0), but the Communication Management maps only [ImplementationDataType](#page-84-0)s to C++ data types. Therefore it is required in the input configuration that every [ApplicationDataType](#page-73-3) used for the typing of a [DataPrototype](#page-80-0) is mapped by a [DataTypeMap](#page-81-1) to an [Im-](#page-84-0)

The [PortInterfaceToDataTypeMapping](#page-89-2) associates a particular [ServiceIn](#page-93-0)[terface](#page-93-0) with a [DataTypeMappingSet](#page-81-2) and defines thus the applicable

**[SWS\_CM\_00423] Data Type Mapping** d The ara::com generator shall reject input configurations containing a [AutosarDataPrototype](#page-75-3) which is typed by an [ApplicationDataType](#page-73-3), but not mapped to an [ImplementationDataType](#page-84-0). c

The *Common Types Header File* as defined in [\[SWS\\_CM\\_01012\]](#page-38-2) includes the type declarations derived from the [ImplementationDataType](#page-84-0)s of the *AUTOSAR Adaptive Platform* meta-model classes, depending on the values of the attributes [type-](#page-85-0)

**[SWS\_CM\_00421] Provide data type definitions** d The ara::com generator shall provide the corresponding data type definition if the value of attribute [typeEmitter](#page-85-0) is either NOT defined or set to "ARA\_COM" and shall silently not generate the data type

<span id="page-50-2"></span>**[SWS\_CM\_00422] Reject data type definitions** d The ara::com generator shall reject configurations where [\[SWS\\_CM\\_00421\]](#page-50-1) is satisfied, but the [Implementation-](#page-84-0)[DataType](#page-84-0) directly references a [SwBaseType](#page-100-3) without defined [nativeDeclaration](#page-77-0).

The redeclaration of C++ types due to the multiple descriptions of equivalent Implementation Data Types in the [ServiceInterface](#page-93-0) description shall be avoided.

<span id="page-50-0"></span>**[SWS\_CM\_00411] Avoid Data Type redeclaration** d If there is defined more than one data type with equal [Implementation Data Type symbol](#page-52-3)s which are referring to compatible [ImplementationDataType](#page-84-0)s with identical [Implementation Data](#page-52-3) [Type symbol](#page-52-3)s, there shall exist only once the corresponding type declaration as de-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

definition if [typeEmitter](#page-85-0) is set to anything else. c*[\(RS\\_CM\\_00211\)](#page-12-1)*

scribed in the following sub chapters. c*[\(RS\\_CM\\_00211\)](#page-12-1)*

of the ara::com API and the functionality of the Adaptive Applications.

data types is described in following.

<span id="page-50-1"></span>[Emitter](#page-85-0) and [nativeDeclaration](#page-77-0).

[plementationDataType](#page-84-0).

<span id="page-50-3"></span>[DataTypeMap](#page-81-1)s.

*[\(RS\\_CM\\_00211\)](#page-12-1)*

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

51 of 108

The available meta-model classes are described in detail in the AUTOSAR Manifest Specification [\[9\]](#page-6-10) and allow to use most of the data types of the *AUTOSAR Classic Platform* like primitive values and structures. Additionally there are *AUTOSAR Adaptive*

The type model [ImplementationDataType](#page-84-0) is able to express following kinds of data

A Primitive Implementation Data Type is classified either by the [category](#page-83-0) attribute set to VALUE and that it directly refers to a [SwBaseType](#page-100-3) in the role [baseType](#page-101-0) of its [SwDataDefProps](#page-101-1); or by a [Redefinition Implementation Data Type](#page-52-5), which, after all type references have been resolved, boils down to an [Implementa-](#page-84-0)

<span id="page-51-1"></span>An Array Implementation Data Type is classified by the [category](#page-83-0) attribute set to ARRAY and that it defines [ImplementationDataTypeElement](#page-85-1)s for each dimension of the array. The [arraySize](#page-85-2) specifies the number of array elements of the

A Structure Implementation Data Type is classified by the [category](#page-83-0) attribute of the [ImplementationDataType](#page-84-0) set to STRUCTURE and that it has [Imple](#page-85-1)[mentationDataTypeElement](#page-85-1)s. Each [ImplementationDataTypeElement](#page-85-1) itself

A String Implementation Data Type is classified by the [category](#page-83-0) attribute of

A Vector Implementation Data Type is classified by the [category](#page-83-0) attribute of the [ImplementationDataType](#page-84-0) set to VECTOR and that it has one [Implementa](#page-85-1)[tionDataTypeElement](#page-85-1). The [ImplementationDataTypeElement](#page-85-1) itself can be

— AUTOSAR CONFIDENTIAL —

<span id="page-51-4"></span><span id="page-51-3"></span><span id="page-51-2"></span>Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

For more details, see chapter 3.3.3.1 of AUTOSAR Manifest Specification [\[9\]](#page-6-10).

For more details, see chapter 3.3.3.2 of AUTOSAR Manifest Specification [\[9\]](#page-6-10).

*Platform* specific data types available, like string, vector and map.

**8.1.2.5.1 Classification of Implementation Data Types**

• [Primitive Implementation Data Type](#page-51-0)

• [Structure Implementation Data Type](#page-51-2)

• [Associative Map Implementation Data Type](#page-52-4)

• [Redefinition Implementation Data Type](#page-52-5)

• [Array Implementation Data Type](#page-51-1)

• [String Implementation Data Type](#page-51-3)

• [Vector Implementation Data Type](#page-51-4)

<span id="page-51-0"></span>• [Enumeration Data Type](#page-52-6)

[tionDataType](#page-84-0) of [category](#page-83-0) VALUE.

can be one of the listed kinds again.

one of the listed kinds again.

the [ImplementationDataType](#page-84-0) set to STRING.

types:

dimension.

52 of 108

<span id="page-52-4"></span>An Associative Map Implementation Data Type is classified by the [cate](#page-83-0)[gory](#page-83-0) attribute of the [ImplementationDataType](#page-84-0) set to ASSOCIATIVE\_MAP and that

<span id="page-52-5"></span>A Redefinition Implementation Data Type is classified by the [category](#page-83-0) attribute of the referring [ImplementationDataType](#page-84-0) set to TYPE\_REFERENCE and that it refers to an [ImplementationDataType](#page-84-0) in the role [implementationDataType](#page-102-0)

An Enumeration Data Type is classified by a [Primitive Implementation](#page-51-0) [Data Type](#page-51-0) or [ApplicationPrimitiveDataType](#page-74-1) having a [SwDataDefProps](#page-101-1) ref-

• and has a [CompuScales](#page-80-1) container located in the [compuInternalToPhys](#page-78-1) con-

• and the [CompuScales](#page-80-1) container has [CompuScale](#page-79-0)s in role [compuScale](#page-80-2) with point ranges only (i. e. lower and upper limit of a [CompuScale](#page-79-0) are identical).

The data type name is defined by the Implementation Data Type symbol, which is either the [shortName](#page-90-5) or the value of the [symbol](#page-86-1) attribute of the [Implementa-](#page-84-0)

**[SWS\_CM\_00400] Naming of data types by short name** d The [Implementa](#page-52-3)[tion Data Type symbol](#page-52-3) shall be the [shortName](#page-90-5) of the [Implementation-](#page-84-0)[DataType](#page-84-0) if no [symbol](#page-86-1) attribute for this [ImplementationDataType](#page-84-0) is defined. c

**[SWS\_CM\_00401] Naming of data types by symbol** d The [Implementation Data](#page-52-3) [Type symbol](#page-52-3) shall be the value of the [SymbolProps](#page-106-2).[symbol](#page-86-1) attribute of the [Im-](#page-84-0)

The Communication Management declares C++ types for all [Primitive Implemen](#page-51-0)[tation Data Type](#page-51-0)s defined in the [ServiceInterface](#page-93-0) where the referred [Base-](#page-76-5)

**[SWS\_CM\_00402] Primitive Data Type** d For each [Primitive Implementation](#page-51-0) [Data Type](#page-51-0) with a [nativeDeclaration](#page-77-0) attribute, there shall exist the corresponding

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

[plementationDataType](#page-84-0) if the [symbol](#page-86-1) attribute is defined. c*[\(RS\\_CM\\_00211\)](#page-12-1)*

For more details, see chapter 3.3.3.3 of AUTOSAR Manifest Specification [\[9\]](#page-6-10).

it has two [ImplementationDataTypeElement](#page-85-1)s.

erencing a [CompuMethod](#page-78-0), where the [CompuMethod](#page-78-0) has:

<span id="page-52-6"></span>• the [category](#page-83-0) attribute set to TEXTTABLE,

**8.1.2.5.2 Naming of Implementation Data Types**

**8.1.2.5.3 Primitive Implementation Data Type**

<span id="page-52-2"></span>[Type](#page-76-5) has a [nativeDeclaration](#page-77-0) attribute.

using <name> = <nativeDeclaration>;

of its [SwDataDefProps](#page-101-1).

<span id="page-52-3"></span>tainer,

<span id="page-52-0"></span>[tionDataType](#page-84-0).

<span id="page-52-1"></span>*[\(RS\\_CM\\_00211\)](#page-12-1)*

type declaration as:

53 of 108

**<name>** is the [Implementation Data Type symbol](#page-52-3) of the [Primitive Imple-](#page-51-0)

**<nativeDeclaration>** is the [nativeDeclaration](#page-77-0) attribute of the referred

The Communication Management declares C++ types for all [Array Implementa](#page-51-1)[tion Data Type](#page-51-1)s defined in the [ServiceInterface](#page-93-0). In AUTOSAR Adaptive Platform, the C++ binding of an [Array Implementation Data Type](#page-51-1) could either be implemented as a C-style array or as an std::array. It was chosen to implement it as an std::array, because it avoids several limitations of the C-style arrays, e.g. by

An [Array Implementation Data Type](#page-51-1) can have one or multiple dimensions. In the context of the definitions given in this chapter, the term *dimension* is not related to the real physical dimensions in the memory, but to the ostensible dimensions visible directly at the declaration of the data type. This means, that e.g. even if an [Ar](#page-51-1)[ray Implementation Data Type](#page-51-1) holds elements of [Structure Implementa](#page-51-2)[tion Data Type](#page-51-2) which itself has array or vector elements, the term *one-dimensional*

A *one-dimensional* [Array Implementation Data Type](#page-51-1) aggregates one [Imple](#page-85-1)[mentationDataTypeElement](#page-85-1) which itself is not defined as an [Array Implemen-](#page-51-1)

**[SWS\_CM\_00403] Array Data Type with one dimension** d For each [Array Imple](#page-51-1)[mentation Data Type](#page-51-1) with one dimension, there shall exist the corresponding type

**<name>** is the [Implementation Data Type symbol](#page-52-3) of the [Array Implemen-](#page-51-1)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

where:

[mentation Data Type](#page-51-0),

<span id="page-53-1"></span>**8.1.2.5.4 Array Implementation Data Type**

having a member size() that provides the size of the array.

An array definition is based on the following information:

• the number of elements for each dimension.

using <name> = std::array<<element>, <size>>;

[BaseType](#page-76-5).

• the array type,

<span id="page-53-0"></span>[tation Data Type](#page-51-1).

[tation Data Type](#page-51-1),

declaration as:

where:

54 of 108

• the number of dimensions,

applies for the definition of the data type.

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

**<element>** is the array element specification. It is defined by the [Implementa-](#page-85-1)

A *multidimensional* [Array Implementation Data Type](#page-51-1) aggregates one [Imple](#page-85-1)[mentationDataTypeElement](#page-85-1) which itself is defined as an [Array Implemen](#page-51-1)[tation Data Type](#page-51-1). This means, that the [ImplementationDataTypeElement](#page-85-1) defined as <element> according to [\[SWS\\_CM\\_00403\]](#page-53-0) is again categorized as a [Array Implementation Data Type](#page-51-1) and aggregates one further [Implementa](#page-85-1)[tionDataTypeElement](#page-85-1). This definition describes a *two-dimensional* [Array Im](#page-51-1)[plementation Data Type](#page-51-1); consequently a type with more dimensions is described

<span id="page-54-0"></span>**[SWS\_CM\_00404] Array Data Type with more than one dimension** d For each [Ar](#page-51-1)[ray Implementation Data Type](#page-51-1) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_CM\\_00403\]](#page-53-0) as base where <element> has a nested std::array for each additional dimension. The total number of dimensions is equal to the number of nested [ImplementationDataTypeEle](#page-85-1)[ment](#page-85-1)s with [category](#page-83-0) ARRAY plus one for the top level [Array Implementation](#page-51-1) [Data Type](#page-51-1). The array element itself is specified by the innermost [Implementa](#page-85-1)[tionDataTypeElement](#page-85-1) with [category](#page-83-0) different from ARRAY. c*[\(RS\\_CM\\_00211\)](#page-12-1)*

Please note that [\[SWS\\_CM\\_00404\]](#page-54-0) leads to an std::array type definition where the <size> definitions for each dimension are ordered from the leaf to the root [Imple-](#page-85-1)

which is the same layout as the corresponding C-style array type definition where the <size> definitions for each dimension are ordered from the root to the leaf [Imple-](#page-85-1)

The Communication Management declares C++ types for all [Structure Implemen-](#page-51-2)

**[SWS\_CM\_00405] Structure Data Type** d For each [Structure Implementation](#page-51-2)

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**<size>** is the [arraySize](#page-85-2) of the Array's [ImplementationDataTypeElement](#page-85-1).

by just nesting more [ImplementationDataTypeElement](#page-85-1)s.

<sup>1</sup> using My2DimArray = std::array<std::array<uint16, 3>, 2>;

[mentationDataTypeElement](#page-85-1), like e.g.:

[mentationDataTypeElement](#page-85-1), like: <sup>1</sup> typedef uint16 My2DimArray[2][3];

**8.1.2.5.5 Structure Implementation Data Type**

using <name> = struct{<elements>};

where:

55 of 108

<span id="page-54-1"></span>[tation Data Type](#page-51-2)s defined in the [ServiceInterface](#page-93-0).

[Data Type](#page-51-2), there shall exist the corresponding type declaration as:

[Data Type](#page-51-1),

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

[tionDataTypeElement](#page-85-1) which is aggregated by the [Array Implementation](#page-51-1)

**<name>** is the [Implementation Data Type symbol](#page-52-3) of the [Structure Imple-](#page-51-2)

**<elements>** is the record element specification. For each record element defined

configuration. Sequent record elements are separated with a semicolon.

<span id="page-55-0"></span>**[SWS\_CM\_00413] Element specification typed by Base Type** d Record element

if the [ImplementationDataTypeElement](#page-85-1) has the [category](#page-83-0) attribute set to VALUE and if it refers to an [BaseType](#page-76-5). The meaning of the fields is identical to

<span id="page-55-1"></span>**[SWS\_CM\_00414] Element specification typed by Implementation Data Type** d

if the [ImplementationDataTypeElement](#page-85-1) has the [category](#page-83-0) attribute set to TYPE\_REFERENCE and if it refers to an [ImplementationDataType](#page-84-0). <type> is the [Implementation Data Type symbol](#page-52-3) of the referred [Implementation-](#page-84-0)[DataType](#page-84-0) and <name> is the [shortName](#page-90-5) of the [ImplementationDataTypeEle-](#page-85-1)

<span id="page-55-2"></span>**[SWS\_CM\_00415] Element specification typed by Array** d Record element specifi-

if the [ImplementationDataTypeElement](#page-85-1) has the [category](#page-83-0) attribute set to ARRAY. The meaning of <element>, <size> and <name> is identical to

<span id="page-55-3"></span>**[SWS\_CM\_00416] Element specification typed by Structure** d Record element

if the [ImplementationDataTypeElement](#page-85-1) has the [category](#page-83-0) attribute set to STRUCTURE. The meaning and order of the fields is identical to [\[SWS\\_CM\\_00405\]](#page-54-1).

<span id="page-55-4"></span>**[SWS\_CM\_00420] Element specification typed by String** d Record element specifi-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

by one [ImplementationDataTypeElement](#page-85-1) one record element specification <elements> is defined. The record element specifications are ordered according the order of the related [ImplementationDataTypeElement](#page-85-1)s in the input

[mentation Data Type](#page-51-2),

specifications <elements> shall exist as

<nativeDeclaration> <name>;

[\[SWS\\_CM\\_00402\]](#page-52-2). c*[\(RS\\_CM\\_00211\)](#page-12-1)*

Record element specifications <elements> shall exist as

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

<type> <name>;

[ment](#page-85-1). c*[\(RS\\_CM\\_00211\)](#page-12-1)*

cations <elements> shall exist as

std::array<<element>, <size>> <name>;

specifications <elements> shall exist as

struct { <elements> } <name>;

cations <elements> shall exist as

std::string <name>;

56 of 108

[\[SWS\\_CM\\_00403\]](#page-53-0) and [\[SWS\\_CM\\_00404\]](#page-54-0). c*[\(RS\\_CM\\_00211\)](#page-12-1)*

Sequent elements are separated with a semicolon. c*[\(RS\\_CM\\_00211\)](#page-12-1)*

if the [ImplementationDataTypeElement](#page-85-1) has the [category](#page-83-0) attribute set to STRING. The meaning of <name> is identical to [\[SWS\\_CM\\_00406\]](#page-56-0). c*[\(RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-56-1"></span>**[SWS\_CM\_00418] Element specification typed by Vector** d Record element speci-

if the [ImplementationDataTypeElement](#page-85-1) has the [category](#page-83-0) attribute set to VECTOR. The meaning of <element> and <name> is identical to [\[SWS\\_CM\\_00407\]](#page-57-0)

<span id="page-56-2"></span>**[SWS\_CM\_00419] Element specification typed by Map** d Record element specifica-

if the [ImplementationDataTypeElement](#page-85-1) has the [category](#page-83-0) attribute set to ASSOCIATIVE\_MAP. The meaning of <key>, <value> and <name> is identical to

The Communication Management declares C++ types for all [String Implementa](#page-51-3)[tion Data Type](#page-51-3)s defined in the [ServiceInterface](#page-93-0). In AUTOSAR Adaptive Platform, the C++ binding of a [String Implementation Data Type](#page-51-3) is always imple-

**[SWS\_CM\_00406] String Data Type** d For each [String Implementation Data](#page-51-3)

where <name> is the [Implementation Data Type symbol](#page-52-3) of the [String Im-](#page-51-3)

The Communication Management declares C++ types for all [Vector Implementa](#page-51-4)[tion Data Type](#page-51-4)s defined in the [ServiceInterface](#page-93-0). In AUTOSAR Adaptive Platform, the C++ binding of a [Vector Implementation Data Type](#page-51-4) is always imple-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

fications <elements> shall exist as

std::vector<<element>> <name>;

tions <elements> shall exist as

<span id="page-56-0"></span>mented by an std::string.

using <name> = std::string;

mented by an std::vector.

57 of 108

and [\[SWS\\_CM\\_00408\]](#page-57-1). c*[\(RS\\_CM\\_00211\)](#page-12-1)*

std::map<<key>, <value>> <name>;

[\[SWS\\_CM\\_00409\]](#page-58-0). c*[\(RS\\_CM\\_00211\)](#page-12-1)*

**8.1.2.5.6 String Implementation Data Type**

[plementation Data Type](#page-51-3). c*[\(RS\\_CM\\_00211\)](#page-12-1)*

**8.1.2.5.7 Vector Implementation Data Type**

• the data type the vector consists of,

• the number of dimensions.

A vector definition is based on the following information:

[Type](#page-51-3), there shall exist the corresponding type declaration as:

A [Vector Implementation Data Type](#page-51-4) can have one or multiple dimensions. In the context of the definitions given in this chapter, the term *dimension* is used with

A *one-dimensional* [Vector Implementation Data Type](#page-51-4) aggregates one [Im](#page-85-1)[plementationDataTypeElement](#page-85-1) which itself is not defined as an [Vector Imple-](#page-51-4)

**[SWS\_CM\_00407] Vector Data Type with one dimension** d For each [Vector Im](#page-51-4)[plementation Data Type](#page-51-4) having only one dimension, there shall exist the corre-

**<name>** is the [Implementation Data Type symbol](#page-52-3) of the [Vector Implemen-](#page-51-4)

**<element>** is the vector element specification. It is defined by the [Implementa-](#page-85-1)

For a *one-dimensional* [Vector Implementation Data Type](#page-51-4), as it is given as example for the definition of a *Linear Vector Data Type* in [\[9\]](#page-6-10), the corresponding type

A *multidimensional* [Vector Implementation Data Type](#page-51-4) aggregates one [Im](#page-85-1)[plementationDataTypeElement](#page-85-1) which itself is defined as an [Vector Imple](#page-51-4)[mentation Data Type](#page-51-4). This means, that the [ImplementationDataTypeEle](#page-85-1)[ment](#page-85-1) defined as <element> according to [\[SWS\\_CM\\_00407\]](#page-57-0) is again categorized as a [Vector Implementation Data Type](#page-51-4) and aggregates one further [Implementa](#page-85-1)[tionDataTypeElement](#page-85-1). This definition describes a *two-dimensional* [Vector Im](#page-51-4)[plementation Data Type](#page-51-4); consequently a type with more dimensions is described

<span id="page-57-1"></span>**[SWS\_CM\_00408] Vector Data Type with more than one dimension** d For each [Vector Implementation Data Type](#page-51-4) having more than one dimension, there shall exist the corresponding type declaration according to [\[SWS\\_CM\\_00407\]](#page-57-0) as base where <element> has a nested std::vector for each additional dimension. The total number of dimensions is equal to the number of nested [Implementation-](#page-85-1)[DataTypeElement](#page-85-1)s with [category](#page-83-0) VECTOR plus one for the top level [Vector Im](#page-51-4)[plementation Data Type](#page-51-4). The vector element itself is specified by the innermost [ImplementationDataTypeElement](#page-85-1) with [category](#page-83-0) different from VECTOR.

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

one of the data types allowed for the Adaptive Platform.

<sup>1</sup> using DynamicDataArrayImplLinear = std::vector<uint16>;

by just nesting more [ImplementationDataTypeElement](#page-85-1)s.

[tionDataTypeElement](#page-85-1) which is aggregated by the [Vector Implementa](#page-51-4)[tion Data Type](#page-51-4). The [ImplementationDataTypeElement](#page-85-1) itself can be

the same sense as described in chapter [8.1.2.5.4.](#page-53-1)

using <name> = std::vector<<element>>;

<span id="page-57-0"></span>[mentation Data Type](#page-51-4).

sponding type declaration as:

[tation Data Type](#page-51-4),

declaration would look like this:

where:

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

58 of 108

For a *two-dimensional* [Vector Implementation Data Type](#page-51-4), as it is given as example for the definition of a *Rectangular Vector Data Type* in [\[9\]](#page-6-10), the corresponding

For more details how to model [Vector Implementation Data Type](#page-51-4), see the

The Communication Management declares C++ types for all [Associative Map Im](#page-52-4)[plementation Data Type](#page-52-4)s defined in the [ServiceInterface](#page-93-0). In AUTOSAR Adaptive Platform, the C++ binding of a [Associative Map Implementation](#page-52-4)

**[SWS\_CM\_00409] Associative Map Data Type** d For each [Associative Map Im](#page-52-4)[plementation Data Type](#page-52-4), there shall exist the corresponding type declaration as:

**<name>** is the [Implementation Data Type symbol](#page-52-3) of the [Associative Map](#page-52-4)

**<key>** is the map key type specification. It is defined by the first [Implementation-](#page-85-1)

**<value>** is the mapped value type specification. It is defined by the second [Imple-](#page-85-1)

For a [Associative Map Implementation Data Type](#page-52-4) as it is given as example in chapter *Associative Map Data Type* of [\[9\]](#page-6-10), the corresponding type declaration would

For more details how to model [Associative Map Implementation Data Type](#page-52-4), see the chapter *Associative Map Data Type* of AUTOSAR Manifest Specification doc-

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

self can be one of the data types allowed for the Adaptive Platform.

[DataTypeElement](#page-85-1) which is aggregated by the [Associative Map Imple-](#page-52-4)

[mentationDataTypeElement](#page-85-1) which is aggregated by the [Associative Map](#page-52-4) [Implementation Data Type](#page-52-4). The [ImplementationDataTypeElement](#page-85-1) it-

<sup>1</sup> using DynamicDataArrayImplRectangular = std::vector<std::vector<uint16>>;

chapter *Vector Data Type* of AUTOSAR Manifest Specification document [\[9\]](#page-6-10).

**8.1.2.5.8 Associative Map Implementation Data Type**

<span id="page-58-0"></span>[Data Type](#page-52-4) is always implemented by an std::map.

using <name> = std::map<<key>, <value>>;

[Implementation Data Type](#page-52-4),

[mentation Data Type](#page-52-4),

<sup>1</sup> using MyMap = std::map<uint16, uint8>;

where:

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

look like this:

ument [\[9\]](#page-6-10).

59 of 108

type declaration would look like this:

**8.1.2.5.9 Redefinition of Implementation Data Type**

exist the corresponding type declaration as:

[plementation Data Type](#page-52-5),

**8.1.2.5.10 Enumeration Data Types**

ing an [Enumeration Data Type](#page-52-6).

enum class <name> : <type> {

[mentation Data Type](#page-51-0),

<enumerator-list>

using <name> = <type>;

[tationDataType](#page-84-0).

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

as a value.

names.

laration as:

};

where:

60 of 108

where:

<span id="page-59-0"></span>**[SWS\_CM\_00410] Data Type redefinition** d For each [Redefinition Implemen](#page-52-5)[tation Data Type](#page-52-5) which is typed by an [ImplementationDataType](#page-84-0), there shall

**<name>** is the [Implementation Data Type symbol](#page-52-3) of the [Redefinition Im-](#page-52-5)

**<type>** is the [Implementation Data Type symbol](#page-52-3) of the referred [Implemen-](#page-84-0)

An Enumeration is not a plain primitive data type, but a structural description defined with a set of custom identifiers known as *enumerators* representing the possible values. In C++, an Enumeration is a first-class object and can take any of these enumerators

It is recommended that the underlying type of the enumeration should be explicitly defined to achieve both type safety and a fixed, well-defined size. Additionally, declaring enumerations as scoped enumeration classes avoids the need of unique enumerator

Therefore enumerations being both typed and scoped are used instead of classic C++ enumerations; the underlying type must be provided by the input configuration by defin-

<span id="page-59-1"></span>**[SWS\_CM\_00424] Enumeration Data Type** d For each [Enumeration Data Type](#page-52-6) referenced by the [ServiceInterface](#page-93-0), there shall exist the corresponding type dec-

**<name>** is the [Implementation Data Type symbol](#page-52-3) of the [Primitive Imple-](#page-51-0)

**<type>** is the type of the [Primitive Implementation Data Type](#page-51-0), i.e. the

— AUTOSAR CONFIDENTIAL —

[nativeDeclaration](#page-77-0) attribute of the directly referred [BaseType](#page-76-5) if this [na](#page-77-0)[tiveDeclaration](#page-77-0) exists, else the [Implementation Data Type symbol](#page-52-3)

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

of the [ImplementationDataType](#page-84-0) where, after all type references have been

resolved, the [Primitive Implementation Data Type](#page-51-0) boils down to.

The enumerator names base on the CompuScale code symbolic name as defined

**[SWS\_CM\_00425] Definition of enumerators** d For each [CompuScale](#page-79-0) in the [Enu](#page-52-6)[meration Data Type](#page-52-6), there shall exist the corresponding enumeration nested in the

**<enumeratorLiteral>** is the name of the enumerator according to the following

1. the C++ compliant identifier specified by the [symbol](#page-80-3) attribute of [CompuS-](#page-79-0)

2. the string specified by the value of [vt](#page-78-2) element of the [CompuConst](#page-78-3) of the

3. the string specified by the value of [shortLabel](#page-80-4) attribute of [CompuScale](#page-79-0) if

**<initializer>** is the [CompuScale](#page-79-0)'s point range used as enumerator initializer,

**<suffix>** shall be "U" if <type> of [\[SWS\\_CM\\_00425\]](#page-60-0) is an unsigned data type, or

<span id="page-60-1"></span>**[SWS\_CM\_00426] Reject incomplete [Enumeration Data Type](#page-52-6)s** d If the input configuration contains an [Enumeration Data Type](#page-52-6) and the name of an enumerator can not be determined according to [\[SWS\\_CM\\_00425\]](#page-60-0), the ara::com generator

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**<enumerator-list>** are the enumerators as defined by [\[SWS\\_CM\\_00425\]](#page-60-0).

<span id="page-60-0"></span>in [TPS\_SWCT\_01569] of the AUTOSAR Software Component Template [\[15\]](#page-6-16).

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

where:

declaration defined by [\[SWS\\_CM\\_00425\]](#page-60-0) as:

empty if it is a signed data type.

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

61 of 108

<enumeratorLiteral> = <initializer><suffix>,

[cale](#page-79-0) if this attribute is available and not empty,

[CompuScale](#page-79-0) if the value is a valid C++ identifier,

shall reject this input as an invalid configuration. c*[\(RS\\_CM\\_00211\)](#page-12-1)*

the attribute is available and not empty.

rule (lower values indicate higher priority):

The [ServiceInterface](#page-93-0) description is the input for the generation of the service API

The proxy and skeleton header files contain different classes representing the [Servi-](#page-93-0)

**[SWS\_CM\_00002] Service skeleton class** d The Communication Management shall provide the definition of a C++ class named <name>Skeleton in the service skeleton header file within the namespace defined by [\[SWS\\_CM\\_01006\]](#page-36-2), where <name> is the

<span id="page-61-4"></span>**[SWS\_CM\_00003] Service skeleton Event class** d For each [VariableDataPro](#page-107-1)[totype](#page-107-1) defined in the [ServiceInterface](#page-93-0) in the role [event](#page-93-2) the definition of a C++ class using the [shortName](#page-90-5) of the [VariableDataPrototype](#page-107-1) shall be provided in the service skeleton header file within the namespace defined by [\[SWS\\_CM\\_01009\]](#page-37-0).

<span id="page-61-2"></span>**[SWS\_CM\_00004] Service proxy class** d The Communication Management shall provide the definition of a C++ class named <name>Proxy in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01007\]](#page-36-3), where <name> is the [Ser-](#page-93-0)

<span id="page-61-3"></span>**[SWS\_CM\_00005] Service proxy Event class** d For each [VariableDataProto](#page-107-1)[type](#page-107-1) defined in the [ServiceInterface](#page-93-0) in the role [event](#page-93-2) the definition of a C++ class using the [shortName](#page-90-5) of the [VariableDataPrototype](#page-107-1) shall be provided in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01009\]](#page-37-0).

<span id="page-61-5"></span>**[SWS\_CM\_00006] Service proxy Method class** d For each [ClientServerOpera](#page-77-1)[tion](#page-77-1) defined in the [ServiceInterface](#page-93-0) in the role [method](#page-93-3) the definition of a C++

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-61-1"></span>[ceInterface](#page-93-0) itself and its elements [event](#page-93-2), [method](#page-93-3) and [field](#page-93-4).

<sup>1</sup> class <ServiceInterface.shortName>Skeleton {

<sup>1</sup> class <VariableDataPrototype.shortName> {

<sup>1</sup> class <ServiceInterface.shortName>Proxy {

<sup>1</sup> class <VariableDataPrototype.shortName> {

<span id="page-61-0"></span>**8.1.3 API Reference**

header files content.

<sup>2</sup> ... <sup>3</sup> }

<sup>2</sup> ... <sup>3</sup> }

<sup>2</sup> ... <sup>3</sup> }

<sup>2</sup> ... <sup>3</sup> }

62 of 108

c*[\(RS\\_CM\\_00103\)](#page-10-4)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00201\)](#page-11-1)*

[viceInterface](#page-93-0).[shortName](#page-90-5).

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

[ServiceInterface](#page-93-0).[shortName](#page-90-5).

class using the [shortName](#page-90-5) of the [ClientServerOperation](#page-77-1) shall be provided in the service proxy header file within the namespace defined by [\[SWS\\_CM\\_01015\]](#page-37-1).

The following sub-chapters describe the content of the previously defined classes.

<span id="page-62-2"></span>**[SWS\_CM\_00101] Method to offer a service** d The Communication Management shall provide an OfferService method as part of the ServiceSkeleton class to

**[SWS\_CM\_00102] Uniqueness of offered service** d The Communication Management shall check the offered service for uniqueness. If the same or another service with the same service ID and instance ID is already registered the Communication

<span id="page-62-4"></span>**[SWS\_CM\_00103] Protocol where a service is offered** d When a new service is offered by the application the Communication Management shall check over which protocols this service shall be offered. This information is configured in the class of [Servi](#page-93-5)[ceInterfaceDeployment](#page-93-5) referencing the offered [ServiceInterface](#page-93-0) in the role [serviceInterface](#page-94-1). According of the type of the [ServiceInterfaceDeployment](#page-93-5) the Communication Management shall trigger the service offering over respective pro-

<span id="page-62-5"></span>**[SWS\_CM\_00111] Method to stop offering a service** d The Communication Management shall provide a StopOfferService method as part of the ServiceSkeleton

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Management shall skip further processing. c*[\(RS\\_CM\\_00101\)](#page-10-1)*

<sup>1</sup> class <ClientServerOperation.shortName> {

c*[\(RS\\_CM\\_00212,](#page-12-2) [RS\\_CM\\_00213\)](#page-12-3)*

<span id="page-62-0"></span>**8.1.3.1 Offer service**

offer a service to applications.

void OfferService();

tocol. c*[\(RS\\_CM\\_00101\)](#page-10-1)*

<span id="page-62-1"></span>**8.1.3.2 Stop service offer**

void StopOfferService();

c*[\(RS\\_CM\\_00105\)](#page-10-3)*

63 of 108

class to stop offering services to applications.

<span id="page-62-3"></span>c*[\(RS\\_CM\\_00101\)](#page-10-1)*

<sup>2</sup> ... <sup>3</sup> }

<span id="page-63-1"></span>**[SWS\_CM\_00121] Method to find a service** d The Communication Management shall provide a FindService method as part of the ServiceProxy class to enable applications to find services. To support event-based and time-triggered systems the FindService method shall be provided in a handler registration and a immediately

<span id="page-63-2"></span>**[SWS\_CM\_00122] Find service with immediately returned request** d The Find-Service method of the ServiceProxy class with immediately returned request takes an instance ID qualifying the wanted instance of the service as optional input param-

As result a container containing handles for all matching service instances is returned.

<span id="page-63-3"></span>**[SWS\_CM\_00123] Find service with handler registration** d The StartFindService method of the ServiceProxy class with handler registration takes as input parameters a FindServiceHandler, fitting for the corresponding ServiceProxy class which gets called upon detection of a matching service, and optionally an instance ID qualifying the wanted instance of the service. If no instance is specified any instance of the service matches. As result a FindServiceHandle for this search/find request is returned, which is needed to stop the service availability moni-

ara::com::FindServiceHandler<ProxyClass::HandleType> handler,

**[SWS\_CM\_00124] Find service handler** d After calling FindService method with a handler, the FindServiceHandler is called by the Communication Management software to receive the found services. By the first call, the FindServiceHandler receives the initially known matches, if there are any. In following, the FindService-Handler is called every time a new matching service instance is found. The Find-ServiceHandler therefore has to adhere to the following declaration and receives as input parameter a container containing handles for all matching service instances.

<span id="page-63-5"></span>**[SWS\_CM\_00125] Stop find service** d To stop receiving further notifications the ServiceProxy class shall provide a StopFindService method. The FindService-Handle returned by the FindService method with handler registration has to be

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

static ara::com::ServiceHandleContainer<ServiceProxy::HandleType>

eter. If no instance is specified, any instance of the service matches.

FindService(ara::com::InstanceIdentifier instance =

static ara::com::FindServiceHandle StartFindService(

<span id="page-63-4"></span>For the definition of FindServiceHandler, see [\[SWS\\_CM\\_00305\]](#page-41-1).

ara::com::InstanceIdentifier::Any);

toring and related firing of the given handler.

ara::com::InstanceIdentifier instance = ara::com::InstanceIdentifier::Any);

<span id="page-63-0"></span>**8.1.3.3 Find service**

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

64 of 108

provided as input parameter.

returned request style. c*[\(RS\\_CM\\_00102\)](#page-10-2)*

void StopFindService(ara::com::FindServiceHandle handle)

<span id="page-64-3"></span>**[SWS\_CM\_00130] Creation of service skeleton** d The Communication Management shall provide a constructor for each specific ServiceSkeleton class taking two ar-

• InstanceIdentifier: The identifier of a specific instance of a service, needed to distinguish different instances of exactly the same service in the system. See

The identifier shall be unique, so using the same instance identifier for the cre-

• MethodCallProcessingMode: As a default argument, this is the mode of the service implementation for processing service method invocations with kEvent as default value. See [\[SWS\\_CM\\_00301\]](#page-43-4) for the type definition and

ation of more than one skeleton instance shall raise an exception.

ara::com::MethodCallProcessingMode::kEvent

<span id="page-64-4"></span>**[SWS\_CM\_00131] Creation of service proxy** d The Communication Management shall provide a constructor for each specific ServiceProxy class taking a handle returned by any FindService method of the ServiceProxy class to get a valid

<span id="page-64-5"></span>**[SWS\_CM\_00141] Method to subscribe to a service event** d Inside the specific Event class belonging to the specific ServiceProxy class a Subscribe method shall be provided to start subscription of the corresponding event. As input parameters the policy regarding cache update and

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

ServiceSkeleton(

c*[\(RS\\_CM\\_00101\)](#page-10-1)*

c*[\(RS\\_CM\\_00102\)](#page-10-2)*

65 of 108

<span id="page-64-1"></span>**8.1.3.5 Service proxy creation**

<span id="page-64-2"></span>**8.1.3.6 Subscribe service event**

);

guments:

<span id="page-64-0"></span>**8.1.3.4 Service skeleton creation**

[\[SWS\\_CM\\_00302\]](#page-40-0) for the type definition.

ara::com::InstanceIdentifier instance, ara::com::MethodCallProcessingMode mode =

[\[SWS\\_CM\\_00198\]](#page-68-1) for more details on the behavior.

ServiceProxy based on the handles returned by FindService.

explicit ServiceProxy::ServiceProxy(HandleType &handle);

the cacheSize of the subscription needs to be specified. Possible event cache update policies are ara::com::EventCacheUpdatePolicy::kLastN and ara::com::EventCacheUpdatePolicy::kNewestN. With the last policy the cache always contains the last n received events. Where n is equal to the cache-

<span id="page-65-2"></span>**[SWS\_CM\_00151] Method to unsubscribe from a service event** d Inside the specific Event class belonging to the specific ServiceProxy class a Unsubscribe method

<span id="page-65-3"></span>**[SWS\_CM\_00161] Method to send a service event** d Inside the specific Event class belonging to the specific ServiceSkeleton class a Send method shall be provided to initiate sending the corresponding event .To support sending of events where the data is owned by the application and continuously updated and the data is explicitly created for sending the Send method shall be provided in two ways: One where the application is owner of the data and the Send method makes a copy for sending and one where Communication Management is responsible for the data and the application

<span id="page-65-4"></span>**[SWS\_CM\_00162] Send event where application is responsible for the data** d The Send method of the specific Event class where the application is responsible for the data and the Communication Management creates a copy for sending takes in the input parameter data the data to send and sends it to all subscribed applications. This version of the Send method shall be used whenever the application wants to work

**[SWS\_CM\_00163] Send event where Communication Management is responsible for the data** d The Send method of the specific Event class where the Communication Management is responsible for the data and the application is not allowed to access

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

is not allowed to do anything with the data after sending. c*[\(RS\\_CM\\_00201\)](#page-11-1)*

shall be provided to allow for unsubscribing from previously subscribed events.

Size. The cache will contain less events until n events have been received.

ara::com::EventCacheUpdatePolicy policy,

void Event::Subscribe(

<span id="page-65-0"></span>**8.1.3.7 Stop event subscription**

void Event::Unsubscribe();

size\_t cacheSize

c*[\(RS\\_CM\\_00103\)](#page-10-4)*

c*[\(RS\\_CM\\_00104\)](#page-10-5)*

<span id="page-65-1"></span>**8.1.3.8 Send event**

further with the data.

<span id="page-65-5"></span>c*[\(RS\\_CM\\_00201\)](#page-11-1)*

66 of 108

void Event::Send(const SampleType &data);

);

the data after sending takes in the input parameter data the data to send and sends it

Before sending the event the corresponding data has to be requested from the Communication Management and filled with the respective data. The data is requested by calling the Allocate method of the specific Event class. By calling the Send method

This version of the Send method shall be used whenever the data is created explicitly for sending and no further processing is happening afterward by the application itself.

<span id="page-66-1"></span>**[SWS\_CM\_00171] Receive a service event using polling** d Inside the specific Event class belonging to the specific ServiceProxy class, an Update, a GetCachedSamples and a Cleanup method shall be provided to allow for polling of received events.

By calling the Update method the event cache is updated with the meanwhile received events. As input parameter the Update method allows to specify a FilterFunction

ara::com::FilterFunction<SampleType> filter = {});

using FilterFunction = std::function<bool(const S& sample)>

will be a container containing the events stored in the event cache.

The FilterFunction takes as input the received event and decides whether to store or throw away the event. By returning true the event is stored for further processing.

After updating the event cache via the Update method, the current data in the event cache can be retrieved by calling the GetCachedSamples method. The return value

const ara::com::SampleContainer<ara::com::SamplePtr<const SampleType>>

Finally the event cache can be cleaned-up after processing by calling the Cleanup method. The Cleanup method removes all events from the event cache if the selected caching policy is ara::com::EventCacheUpdatePolicy::kNewestN. Otherwise

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

void Event::Send(ara::com::SampleAllocateePtr <SampleType> data);

it is ensured that the data is freed by the Communication Management.

ara::com::SampleAllocateePtr <SampleType> Event::Allocate();

to all subscribed applications.

c*[\(RS\\_CM\\_00201\)](#page-11-1)*

<span id="page-66-0"></span>**8.1.3.9 Receive event using polling**

to throw away received events.

bool Event::Update(

template<typename S>

&GetCachedSamples() const;

void Event::Cleanup()

c*[\(RS\\_CM\\_00202\)](#page-11-2)*

67 of 108

calling the Cleanup method has no effect.

)

<span id="page-67-0"></span>**8.1.3.10 Receive event by getting triggered**

void Event::UnsetReceiveHandler()

<span id="page-67-1"></span>**8.1.3.11 Provide a service method**

method defined inside the ServiceSkeleton class.

shall be provided inside the ServiceSkeleton class.

to implement the methods of a respective ServiceSkeleton.

virtual ara::com::Future <Method1Output> Method1(

c*[\(RS\\_CM\\_00203\)](#page-11-3)*

vided service method.

ters and return values as result.

TypeOutputParameter1 output1; TypeOutputParameter2 output2;

TypeInputParameter1 input1, TypeInputParameter2 input2,

struct Method1Output {

TypeResult result;

...

... ) = 0;

68 of 108

}

<span id="page-67-2"></span>**[SWS\_CM\_00181] Receive a service event by getting triggered** d To enable that applications get triggered upon receiving of an event inside the specific Event class belonging to the specific ServiceProxy class a SetReceiveHandler method shall be provided to allow for specifying the function to call upon event arrival. Therefore, it

void Event::SetReceiveHandler(ara::com::EventReceiveHandler handler)

The EventReceiveHandler constitutes a function without parameters and has to use the Update, Get, and Cleanup methods of the specific Event class to access

To disable the triggering of the application upon receiving of an event inside the specific Event class belonging to the specific ServiceProxy class a UnsetReceiveHandler method shall be provided to allow for disabling of triggering the application.

<span id="page-67-3"></span>**[SWS\_CM\_00191] Provision of method** d A pure virtual method shall be defined inside the specific ServiceSkeleton class for each provided method of the service. The name of this method and its parameters are derived from the signature of the pro-

The service method input parameters shall become input parameters of the respective

An Output type combining the possible output parameters and optional return values

The method shall return an ara::com::Future object wrapping the output parame-

A corresponding subclass providing implementations for the methods shall be created

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

takes as input parameter handler a pointer to the respective function.

the retrieved event data. For its definition, see [\[SWS\\_CM\\_00309\]](#page-42-5).

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

<span id="page-68-0"></span>**8.1.3.12 Processing of service methods**

The following processing modes shall be supported:

rently on provider side by using different threads.

in [\[SWS\\_CM\\_00199\]](#page-68-2).

This is the default mode.

providing the service method.

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

c*[\(RS\\_CM\\_00211\)](#page-12-1)*

69 of 108

mode is set to Polling.

<span id="page-68-1"></span>**[SWS\_CM\_00198] Set service method processing mode** d With the instantiation of a specific ServiceSkeleton class, the mode for processing service method invocations is set by providing an ara::com::MethodCallProcessingMode as a parameter of the constructor. The mode allows the implementation providing the service method to select how the incoming service method invocations are processed. The selection is valid for all the methods of the specific ServiceSkeleton instance. The

• **Polling** (enumeration element kPoll): Instead of calling a provided service method, the Communication Management software collects incoming service method invocations. The processing of each invocation is explicitly triggered by the implementation providing the service method using the mechanism defined

• **Event-driven, concurrent** (enumeration element kEvent): The Communication Management software activates the invoked service method when the invocation arrives. Consumer concurrent calls are allowed and will be processed concur-

• **Event-driven, sequential** (enumeration element kEventSingleThread): The Communication Management software activates the invoked service method when the invocation arrives. Consumer concurrent calls are allowed, but will not be processed concurrently on provider side, by instead executing them one after the other to avoid the need of synchronization mechanisms in the implementation

<span id="page-68-2"></span>**[SWS\_CM\_00199] Process Service method invocation** d Inside the specific ServiceSkeleton class, a ProcessNextMethodCall method shall be provided. This method allows the implementation providing the service method to trigger the execution of the next service consumer method call at a specific point of time if the processing

The method shall return an ara::com::Future object wrapping a bool parameter as return value. A returned value true indicates that there is at least one pending invocation, returning false indicates the opposite. Additionally, the returned ara::com::Future object allows to register a callback function which is invoked

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

when the next pending execution of a method request is finished.

ara::com::Future<bool> ProcessNextMethodCall();

data type representing the processing modes is defined by [\[SWS\\_CM\\_00301\]](#page-43-4).

<span id="page-69-3"></span>**[SWS\_CM\_00196] Initiate a method call** d The operator() shall be provided inside the specific Method class belonging to the specific ServiceProxy class to allow the

As input parameters, the operator() shall take the respective input parameters of

An Output type combining the possible output parameters and optional return values shall be provided inside the specific Method class belonging to the specific Service-

The operator() shall return an ara::com::Future object wrapping the output pa-

At the point of time when the caller calls the method, the Communication Management software does not know yet if the result shall be returned with synchronous or asynchronous behavior. Therefore the Communication Management software shall instantiate the ara::com::Future object to be returned to the caller, but shall not perform actions which lead to uncontrolled context switches from the caller point of

The method call according to [\[SWS\\_CM\\_00196\]](#page-69-3) will return immediately. The caller's selection of a synchronous or asynchronous behavior to get the method output is achieved by the use of the returned ara::com::Future object which is used to query

**[SWS\_CM\_00194] Cancel the method call** d The destructor of the returned ara::com::Future object shall be used by the caller to cancel the request after issuing a method call. Deleting the returned ara::com::Future object shall result in the abort of the method call and ensure that any related buffers are released and no

This is a mechanism on client side to tell the Communication Management software that the caller is not interested in the method result anymore. Cancellation of the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

view, e.g. an asynchronous event-style mechanism for a wait-on-event.

ara::com::Future<Method1::Output> Method1::operator()(

result is returned to the caller. c*[\(RS\\_CM\\_00212,](#page-12-2) [RS\\_CM\\_00213\)](#page-12-3)*

<span id="page-69-2"></span>method call is not propagated to the server side execution of the method.

<span id="page-69-0"></span>**8.1.3.13 Call a service method**

call of a method provided by a server.

the provided method.

rameters and return values.

struct Method1::Output {

TypeResult result;

TypeOutputParameter1 output1; TypeOutputParameter2 output2;

TypeInputParameter1 input1, TypeInputParameter2 input2,

c*[\(RS\\_CM\\_00212,](#page-12-2) [RS\\_CM\\_00213\)](#page-12-3)*

<span id="page-69-1"></span>for method completion and result.

Proxy class.

...

...

70 of 108

);

}

**[SWS\_CM\_00195] Retrieving results of the method call** d The method get() of the returned ara::com::Future object shall be used to retrieve the result of the method call. The call of method get() will block if there is not yet a result available and will return after the result has been received returning an object of the respective Output

<span id="page-70-0"></span>**[SWS\_CM\_00192] Synchronous behavior of method call** d To achieve synchronous behavior of the method call, the methods of ara::com::Future object with blocking behavior shall be used because they only return when the output of the method call according to [\[SWS\\_CM\\_00196\]](#page-69-3) is available: get(), wait(), wait\_for(), wait\_until(). With the call of one of these methods and the result still pending, the Communication Management software is allowed to perform actions which lead to uncontrolled context switches from the caller point of view, e.g. an asynchronous

<span id="page-70-1"></span>**[SWS\_CM\_00193] Asynchronous behavior of method call with polling** d To achieve asynchronous behavior of the method call with polling on the result availability, the non-blocking method is\_ready() of ara::com::Future object shall be used. If is\_ready() returns true, the next call of get() shall not block, but immediately

When the user just calls is\_ready() of ara::com::Future and on positive response, finally get() of ara::com::Future, retrieving the result of the method call works polling-based without any overhead in the middleware and uncontrolled context

**[SWS\_CM\_00197] Asynchronous behavior of method call with notification** d To achieve asynchronous behavior of the method call with event-driven notification on the result availability, the non-blocking method then() of ara::com::Future object shall be used. It allows to register a function, which gets asynchronously called in case

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

event-style mechanism for a wait-on-event. c*[\(RS\\_CM\\_00212\)](#page-12-2)*

return the valid value. c*[\(RS\\_CM\\_00213,](#page-12-3) [RS\\_CM\\_00214\)](#page-13-5)*

<span id="page-70-2"></span>switches due to asynchronous event-style mechanisms.

the future has a valid result. c*[\(RS\\_CM\\_00213,](#page-12-3) [RS\\_CM\\_00215\)](#page-13-6)*

type. c*[\(RS\\_CM\\_00212\)](#page-12-2)*

**Note:**

71 of 108

<span id="page-71-0"></span>**A Mentioned Class Tables**

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class represents the ability to describe the existence and configuration of a

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

**Table A.1: AdaptivePlatformServiceInstance**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable,](#page-90-6) TransformationProps

<span id="page-71-4"></span>alignment PositiveInteger 0..1 attr Specifies the alignment of dynamic data in the

<span id="page-71-1"></span>byteOrder ByteOrderEnum 0..1 attr Specifies the byte order of data in the serialized

in Bits.

data stream.

communication.

dynamic-size arrays.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

— AUTOSAR CONFIDENTIAL —

0..1 attr Defines whether the SOME/IP transformer shall

use session handling for Sender/Receiver

referenced dataPrototype in case of an Array. It describes the size of the length field (in Bytes) that will be put in front of the Array in the SOME/IP message. In contrast to Classic AUTOSAR this attirbute defines the value for both, fixed-size and

referenced dataPrototype in case of an Struct. It describes the size of the length field (in Bytes) that will be put in front of the Struct in the SOME/IP

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 ref Reference to a ServiceInterfaceDeployment that

by the ServiceInstance.

<span id="page-71-2"></span>**Tags:** atp.Status=draft

<span id="page-71-7"></span>identifies the ServiceInterface that is represented

serialized data stream. The alignment is specified

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Class* **AdaptivePlatformServiceInstance (abstract)**

service instance in an abstract way.

PackageableElement, [Referrable](#page-90-6)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[ServiceInterface](#page-93-5) [Deployment](#page-93-5)

*Class* **ApSomeipTransformationProps**

*Note* SOME/IP serialization properties.

SOMEIPTransfo rmerSessionHa ndlingEnum

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

<span id="page-71-3"></span>serviceInte rface

sessionHa ndling

<span id="page-71-6"></span>sizeOfArra yLengthFie

<span id="page-71-5"></span>sizeOfStru ctLengthFi

ld

eld

72 of 108

referenced dataPrototype in case of a Union. It describes the size of the length field (in Bytes) that will be put in front of the Union in the SOME/IP

referenced dataPrototype in case of a Union. It describes the size of the type selector field (in Bytes) that will be put in front of the Union in the

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

message.

PositiveInteger 0..1 attr Configures the SOME/IP serialization for the

**Table A.2: ApSomeipTransformationProps**

*Note* An application data type which is an array, each element is of the same application

*Base* ARElement, ARObject, ApplicationCompositeDataType, [ApplicationDataType,](#page-73-3) Atp

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-75-2) Collectable Element, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-90-6)

String 0..1 attr Specifies the profile which the array will follow if it

<span id="page-72-0"></span>routine.

**Table A.3: ApplicationArrayDataType**

**Tags:** atp.Status=draft; atp.recommendedPackage=ApplicationDataTypes *Base* ARElement, ARObject, ApplicationCompositeDataType, [ApplicationDataType,](#page-73-3) Atp

— AUTOSAR CONFIDENTIAL —

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-75-2) Collectable Element, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-90-6)

*Note* An application data type which is a map and consists of a key and a value

is a variable size array.

1 aggr This association implements the concept of an

1 aggr Key element of the map that is used to uniquely identify the value of the map.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

array element. That is, in some cases it is necessary to be able to identify single array elements, e.g. as input values for an interpolation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

<span id="page-72-2"></span>SOME/IP message.

*Attribute Type Mul. Kind Note*

*Class* **ApplicationArrayDataType**

*Attribute Type Mul. Kind Note*

*Class* **ApplicationAssocMapDataType**

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DataTypes

data type.

element ApplicationArray Element

<span id="page-72-1"></span>key [ApplicationAsso](#page-73-1)

73 of 108

[cMapElement](#page-73-1)

sizeOfUnio nLengthFie

sizeOfUnio nTypeSele ctorField

<span id="page-72-3"></span>dynamicAr raySizePro

file

ld

1 aggr Value element of the map that stores the content

associated to a key.

**Table A.4: ApplicationAssocMapDataType**

*Base* ARObject, ApplicationCompositeElementDataPrototype, AtpFeature, AtpPrototype, [DataPrototype,](#page-80-0) [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

<span id="page-73-3"></span>**Table A.5: ApplicationAssocMapElement**

*Note* ApplicationDataType defines a data type from the application point of view. Especially

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as

It should be possible to model the application level aspects of a VFB system by using

[AutosarDataType,](#page-75-2) CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

<span id="page-73-0"></span>**Table A.6: ApplicationDataType**

interface. It is specific for the particular functionality or service provided by the

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Note* This is a user-defined error that is associated with an element of an AUTOSAR

*Note* Describes the properties of the elements of an application map data type.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

it should be used whenever something "physical" is at stake.

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

<span id="page-73-1"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

<span id="page-73-2"></span>value [ApplicationAsso](#page-73-1)

[cMapElement](#page-73-1)

*Class* **ApplicationAssocMapElement**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ApplicationDataType (abstract)**

bit-size, endianess, etc.

ApplicationDataTypes only.

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ApplicationError**

74 of 108

PackageableElement, [Referrable](#page-90-6)

AUTOSAR software component.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::DataTypes

to the corresponding error symbol. Note that for error codes certain ranges are predefined (see

Comment=Reserved for AUTOSAR adaptive

\* ref This reference identifies out arguments that shall have a meaning (even) if an error occurs.

**Tags:** atp.Status=draft; atp.Status

*Attribute Type Mul. Kind Note*

[ArgumentDataP](#page-75-0)

*Class* **ApplicationPrimitiveDataType**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **ApplicationRecordDataType**

application data types.

*Attribute Type Mul. Kind Note*

[ApplicationReco](#page-75-1) [rdElement](#page-75-1)

[rototype](#page-75-0)

<span id="page-74-0"></span>errorConte

element (ordered)

75 of 108

xt

errorCode Integer 1 attr The RTE generator is forced to assign this value

RTE specification).

<span id="page-74-1"></span>platform

Classifier, AtpType, [AutosarDataType,](#page-75-2) CollectableElement, [Identifiable,](#page-83-1) Multilanguage

**Table A.7: ApplicationError**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* An application data type which can be decomposed into prototypes of other

**Tags:** atp.recommendedPackage=ApplicationDataTypes

*Base* ARElement, ARObject, ApplicationCompositeDataType, [ApplicationDataType,](#page-73-3) Atp

**Table A.9: ApplicationRecordDataType**

— AUTOSAR CONFIDENTIAL —

Blueprint, AtpBlueprintable, AtpClassifier, AtpType, [AutosarDataType,](#page-75-2) Collectable Element, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-90-6)

1..\* aggr Specifies an element of a record.

ApplicationrecordDataType.

**Stereotypes:** atpVariation

The aggregation of ApplicationRecordElement is subject to variability with the purpose to support the conditional existence of elements inside a

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Base* ARElement, ARObject, [ApplicationDataType,](#page-73-3) AtpBlueprint, AtpBlueprintable, Atp

<span id="page-74-2"></span>**Table A.8: ApplicationPrimitiveDataType**

*Note* A primitive data type defines a set of allowed values.

Referrable, PackageableElement, [Referrable](#page-90-6)

*Class* **ApplicationRecordElement**

*Class* **ArgumentDataPrototype**

direction ArgumentDirecti onEnum

serverArgu mentImplP olicy

*Attribute Type Mul. Kind Note* – – – – –

*Attribute Type Mul. Kind Note*

ServerArgument ImplPolicyEnum

*Class* **AutosarDataPrototype (abstract)**

Referrable, [Referrable](#page-90-6) *Attribute Type Mul. Kind Note*

*Class* **AutosarDataType (abstract)**

*Attribute Type Mul. Kind Note*

type [AutosarDataTyp](#page-75-2) [e](#page-75-2)

76 of 108

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Note* Describes the properties of one particular element of an application record data type. *Base* ARObject, ApplicationCompositeElementDataPrototype, AtpFeature, AtpPrototype, [DataPrototype,](#page-80-0) [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

<span id="page-75-1"></span><span id="page-75-0"></span>**Table A.10: ApplicationRecordElement**

*Note* An argument of an operation, much like a data element, but also carries direction information and is owned by a particular ClientServerOperation. *Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-75-3) [DataPrototype,](#page-80-0)

1 attr This attribute specifies the direction of the

0..1 attr This defines how the argument type of the servers RunnableEntity is implemented.

1 tref This represents the corresponding data type.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** isOfType

If the attribute is not defined this has the same semantics as if the attribute is set to the value useArgumentType for primitive arguments and structures and to the value useArrayBaseType for

argument prototype.

arrays.

<span id="page-75-3"></span>**Table A.11: ArgumentDataPrototype**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [DataPrototype,](#page-80-0) [Identifiable,](#page-83-1) Multilanguage

<span id="page-75-2"></span>**Table A.12: AutosarDataPrototype**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software. *Base* ARElement, ARObject, AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-90-6)

*Note* Base class for prototypical roles of an AutosarDataType.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

[Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

0..1 aggr The properties of this AutosarDataType.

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

<span id="page-76-4"></span>byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

bits.

— AUTOSAR CONFIDENTIAL —

PositiveInteger 0..1 attr This attribute describes the alignment of the

"unspecified".

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

BaseType is encoded, e.g. in an ECU within a

<span id="page-76-5"></span>**Table A.13: AutosarDataType**

*Note* This abstract meta-class represents the ability to specify a platform dependant base

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

<span id="page-76-3"></span>**Table A.14: BaseType**

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mul. Kind Note*

[SwDataDefProp](#page-101-1)

*Package* M2::MSR::AsamHdo::BaseTypes

BaseTypeDefini

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base* ARObject, BaseTypeDefinition

BaseTypeEnco dingString

*Attribute Type Mul. Kind Note*

PackageableElement, [Referrable](#page-90-6)

*Attribute Type Mul. Kind Note*

[s](#page-101-1)

*Class* **BaseType (abstract)**

type.

tion

<span id="page-76-0"></span>swDataDef Props

<span id="page-76-1"></span>baseType Definition

<span id="page-76-2"></span>baseType Encoding

baseType Size

maxBaseT ypeSize

memAlign ment

77 of 108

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

\* aggr An argument of this ClientServerOperation

**Tags:** vh.latestBindingTime=blueprintDerivation

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpVariation

baseTypeSize.

<span id="page-77-1"></span>**Table A.15: BaseTypeDirectDefinition**

Time

**Table A.16: ClientServerOperation**

— AUTOSAR CONFIDENTIAL —

[ApplicationError](#page-73-0) \* ref Possible errors that may by raised by the referring operation.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface. *Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-83-1)

MultilanguageReferrable, [Referrable](#page-90-6)

*Attribute Type Mul. Kind Note*

[ArgumentDataP](#page-75-0)

[rototype](#page-75-0)

BaseType with

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

*Class* **ClientServerOperation**

argument (ordered)

possibleErr

or

78 of 108

<span id="page-77-0"></span>nativeDecl aration

1 aggr This is the actual content of the constant compu

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=10; xml.type Element=false; xml.typeWrapperElement=false

method scale.

computation method.

Note that this is still independent of the technical implementation in data types. It only specifies the formula how the internal value corresponds to its physical pendant.

*Class* **CompuConst**

*Base* ARObject

compuCon stContentT

ype

<span id="page-78-3"></span>constant.

ntent

CompuConstCo

*Class* **CompuConstTextContent**

*Class* **CompuMethod**

<span id="page-78-1"></span>compuInter nalToPhys

compuPhy sToInternal

displayFor mat

79 of 108

*Base* ARObject, CompuConstContent

*Package* M2::MSR::AsamHdo::ComputationMethod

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

*Note* This meta-class represents the fact that the value of a computation method scale is

**Table A.17: CompuConst**

<span id="page-78-0"></span>**Table A.18: CompuConstTextContent**

*Note* This meta-class represents the ability to express the relationship between a physical

[Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-90-6)

— AUTOSAR CONFIDENTIAL —

Compu 0..1 aggr This specifies the computation from internal

Compu 0..1 aggr This represents the computation from physical

values to physical values.

**Tags:** xml.sequenceOffset=80

values to the internal values.

**Tags:** xml.sequenceOffset=90

0..1 attr This property specifies, how the physical value

**Tags:** xml.sequenceOffset=20

shall be displayed e.g. in documents or measurement and calibration tools.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-78-2"></span>vt VerbatimString 1 attr This represents a textual constant in the

which the CompuMethod applies.

0..1 aggr <desc> represents a general but brief description

supports the case that the scale is not reversible

**Tags:** xml.roleElement=false; xml.roleWrapper Element=false; xml.sequenceOffset=70; xml.type Element=false; xml.typeWrapperElement=false

**Tags:** vh.latestBindingTime=preCompileTime

methods every COMPU-SCALE will be applied including the bit MASK. Therefore it is allowed for

To calculate the string reverse to a value, the string has to be split and the according value for each substring has to be summed up. The sum is

The processing has to be done in order of the

this type of COMPU-METHOD, that

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=60

0..1 aggr This represents the computation details of the

**Stereotypes:** atpVariation

COMPU-SCALES overlap.

COMPU-SCALE elements.

**Tags:** xml.sequenceOffset=35

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

finally transmitted.

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=40

of the object in question.

[CompuConst](#page-78-3) 0..1 aggr This is the inverse value of the constraint. This

per se.

scale.

lowerLimit Limit 0..1 attr This specifies the lower limit of the scale.

mask PositiveInteger 0..1 attr In difference to all the other computational

**Tags:** xml.sequenceOffset=30

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

computation method.

OverviewParagr

CompuScaleCo

ntents

*Class* **CompuScale**

*Base* ARObject

compuInve rseValue

compuScal eContents

80 of 108

desc MultiLanguage

aph

unit Unit 0..1 ref This is the physical unit of the Physical values for

<span id="page-79-0"></span>**Table A.19: CompuMethod**

*Note* This meta-class represents the ability to specify one segment of a segmented

particular scale. The name can for example be used to derive a programming language identifier.

CompuScale. The name will be used as is for the code generation, therefore it needs to be unique

**Tags:** vh.latestBindingTime=preCompileTime

method. Note that it contains a Variationpoint in order to support blueprints of enumerations.

**Tags:** vh.latestBindingTime=blueprintDerivation

Element=true; xml.sequenceOffset=40; xml.type Element=false; xml.typeWrapperElement=false

properties which apply on data prototype level.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

xml.roleElement=true; xml.roleWrapper

**Tags:** xml.sequenceOffset=20

within the generation context.

**Tags:** xml.sequenceOffset=25

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

0..1 aggr This property allows to specify data definition

xml.sequenceOffset=50

generators to get a C identifier for the

*Attribute Type Mul. Kind Note*

*Package* M2::MSR::AsamHdo::ComputationMethod

*Attribute Type Mul. Kind Note*

*Class* **CompuScales**

<span id="page-80-2"></span>compuScal e (ordered)

swDataDef Props

81 of 108

*Base* ARObject, CompuContent

*Class* **DataPrototype (abstract)**

[Referrable](#page-90-6)

[s](#page-101-1)

[SwDataDefProp](#page-101-1)

*Note* Base class for prototypical roles of any data type.

*Attribute Type Mul. Kind Note*

<span id="page-80-4"></span>shortLabel Identifier 0..1 attr This element specifies a short name for the

<span id="page-80-3"></span>symbol CIdentifier 0..1 attr The symbol, if provided, is used by code

upperLimit Limit 0..1 attr This specifies the upper limit of a of the scale.

<span id="page-80-1"></span>**Table A.20: CompuScale**

*Note* This meta-class represents the ability to stepwise express a computation method.

[CompuScale](#page-79-0) \* aggr This represents one scale within the compu

Time

<span id="page-80-0"></span>**Table A.21: CompuScales**

**Table A.22: DataPrototype**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [Identifiable,](#page-83-1) MultilanguageReferrable,

1 ref This is the corresponding ApplicationDataType

ImplementationDataType.

1 ref This is the corresponding

<span id="page-81-2"></span>**Table A.23: DataTypeMap**

ImplementationDataTypes. In addition, it can contain mappings between

[Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-90-6)

<span id="page-81-0"></span>**Table A.24: DataTypeMappingSet**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Base* ARObject, CommunicationConnector, [Identifiable,](#page-83-1) MultilanguageReferrable,

*Note* Ethernet specific attributes to the CommunicationConnector.

[DataTypeMap](#page-81-1) \* aggr This is one particular association between an

PositiveInteger 0..1 attr This attribute specifies the maximum transmission unit in bytes.

\* ref NetworkEndpoints

— AUTOSAR CONFIDENTIAL —

Boolean 0..1 attr If enabled the IPv4/IPv6 processes incoming

TimeValue 0..1 attr If this value is >0 the IPv4/IPv6 will reset the MTU

ICMP "Packet Too Big" messages and stores a MTU value for each destination address.

value stored for each destination after n seconds.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ApplicationDataType and its ImplementationDataType.

\* aggr This is one particular association between an ModeDeclarationGroup and its ImplementationDataType.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents a list of mappings between ApplicationDataTypes and

ImplementationDataTypes and ModeDeclarationGroups.

**Tags:** atp.recommendedPackage=DataTypeMappingSets *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

*Class* **DataTypeMap**

*Base* ARObject

application DataType

implement ationDataT

dataTypeM

modeRequ estTypeMa

maximumT ransmissio nUnit

networkEn dpoint

pathMtuEn abled

pathMtuTi meout

82 of 108

ap

p

ype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* This class represents the relationship between ApplicationDataType and its

<span id="page-81-1"></span>implementing ImplementationDataType.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Class* **EthernetCommunicationConnector**

*Attribute Type Mul. Kind Note*

ModeRequestT

ypeMap

Topology

[Referrable](#page-90-6)

[NetworkEndpoi](#page-88-1)

[nt](#page-88-1)

[ApplicationData](#page-73-3)

[Implementation](#page-84-0) [DataType](#page-84-0)

[Type](#page-73-3)

*Class* **DataTypeMappingSet**

0..1 attr Bit mask for Ethernet Payload used to configure

introduction of additional PNCs.

System.pncVectorOffset.

**Tags:** atp.Status=draft

the machine.

with read and/or write semantics. It is also possible to generate a notification if the

foreseen to this field.

foreseen to this field.

1 aggr Specifies initial value(s) of the Field.

semantics is foreseen to this field.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

<span id="page-82-1"></span>**Table A.25: EthernetCommunicationConnector**

*Note* This meta-class represents the ability to define a piece of data that can be accessed

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-75-3) [DataPrototype,](#page-80-0)

hasGetter Boolean 1 attr This attribute controls whether read access is

hasNotifier Boolean 1 attr This attribute controls whether a notification

hasSetter Boolean 1 attr This attribute controls whether write access is

**Table A.26: Field**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

[Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

0..1 ref Network Endpoint that defines the IPAddress of

wakeup.

the Ethernet Transceiver for partial network

This attribute should not be computed from the pncIdentifier values in order to support future

Note that for one EcuInstance all contributing pncFilterDataMask will be bitwise ORed to obtain the value of UdpNmPnFilterMaskByte. Note that this data mask is calculated over the whole payload (8 Byte) of the NmPdu ignoring the leading bytes which do not contain pncVector information. The number of leading bytes which shall be ignored is equivalent to the value of

*Attribute Type Mul. Kind Note*

PositiveUnlimite

[NetworkEndpoi](#page-88-1)

value of the data changes.

*Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

[nt](#page-88-1)

<span id="page-82-2"></span>initValue ValueSpecificati on

83 of 108

dInteger

pncFilterD ataMask

<span id="page-82-0"></span>unicastNet workEndpo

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

> <span id="page-83-1"></span>borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

> > 0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-83-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

*Class* **Identifiable (abstract)**

desc MultiLanguage

introductio

n

84 of 108

aph

contain Identifiables.

OverviewParagr

Documentation

Block

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, [Referrable](#page-90-6)

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

<span id="page-84-0"></span>**Table A.27: Identifiable**

[AutosarDataType,](#page-75-2) CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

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

<span id="page-84-1"></span>dynamicAr raySizePro

<span id="page-84-2"></span>subElemen t (ordered)

file

85 of 108

correspond to a typedef in C-code.

PackageableElement, [Referrable](#page-90-6)

*Attribute Type Mul. Kind Note*

[Implementation](#page-85-1) [DataTypeEleme](#page-85-1)

[nt](#page-85-1)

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

[SymbolProps](#page-106-2) 0..1 aggr This represents the SymbolProps for the

**Table A.28: ImplementationDataType**

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

used within the scope where it is aggregated.

*Note* Declares a data object which is locally aggregated. Such an element can only be

• It can represent an element of a struct, defining its type

<span id="page-85-2"></span>arraySize PositiveInteger 0..1 attr The existence of this attributes (if bigger than 0)

• It can be the local declaration of a debug element.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-83-1)

MultilanguageReferrable, [Referrable](#page-90-6)

*Attribute Type Mul. Kind Note*

This element either consists of further subElements or it is further defined via its

There are several use cases within the system of ImplementationDataTypes fur such

• It can represent the elements of an array, defining the element type and array

NameToken 0..1 attr This attribute is used to control which part of the

<span id="page-85-1"></span>type definitions.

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

<span id="page-85-0"></span>typeEmitte

arraySizeH andling

arraySizeS emantics

86 of 108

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

<span id="page-86-2"></span>**Table A.29: ImplementationDataTypeElement**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete

<span id="page-86-1"></span>symbol CIdentifier 1 attr The symbol to be used as (depending on the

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

<span id="page-86-0"></span>**Table A.30: ImplementationProps**

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

replacement or a prefix when generating code artifacts.

**Stereotypes:** atpVariation

ImplementationDataTypeElementt.

*Attribute Type Mul. Kind Note*

[Implementation](#page-85-1) [DataTypeEleme](#page-85-1)

[SwDataDefProp](#page-101-1)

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

[nt](#page-85-1)

[s](#page-101-1)

*Base* ARObject, [Referrable](#page-90-6)

*Class* **Ipv4Configuration**

Topology

subElemen t (ordered)

swDataDef Props

assignmen tPriority

defaultGat eway

dnsServer Address

ipAddress KeepBeha vior

87 of 108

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

**Table A.32: Ipv6Configuration**

— AUTOSAR CONFIDENTIAL —

with a lower priority.

\* attr IP addresses of pre configured DNS servers.

0..1 attr IP address of the default router.

<span id="page-87-0"></span>**Table A.31: Ipv4Configuration**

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

88 of 108

th

s

ter

s

sk

*Class* **Machine**

communic ationConn ector

machineM odeMachin

moduleInst antiation

serviceDis coverConfi

fullyQualifi edDomain Name

infrastructu reServices

networkEn dpointAddr

ess

89 of 108

e

g

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Machine

*Attribute Type Mul. Kind Note*

Communication Connector

ModeDeclaratio nGroupPrototyp

AdaptiveModule Instantiation

ServiceDiscover yConfiguration

*Class* **NetworkEndpoint**

Topology

multicast address).

InfrastructureSe

NetworkEndpoi ntAddress

rvices

*Attribute Type Mul. Kind Note*

e

*Note* Machine that represents an Adaptive Autosar Software Stack.

<span id="page-88-0"></span>**Tags:** atp.Status=draft; atp.recommendedPackage=Machines

*Base* ARElement, ARObject, AtpClassifier, AtpFeature, AtpStructureElement, Collectable

hwElement HwElement \* ref This reference is used to describe the hardware

Element, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-90-6)

of the machine.

the machine.

**Tags:** atp.Status=draft

resources of the machine.

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

\* aggr Configuration of Adaptive Autosar module

CommunicationConnectors.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-88-1"></span>**Table A.33: Machine**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::Ethernet

*Note* The network endpoint defines the network addressing (e.g. IP-Address or MAC

String 0..1 attr Defines the fully qualified domain name (FQDN)

1..\* aggr Definition of a Network Address.

DDRESSES

— AUTOSAR CONFIDENTIAL —

e.g. some.example.host.

0..1 aggr Defines the network infrastructure services provided or consumed.

**Tags:** xml.namePlural=NETWORK-ENDPOINT-A

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

\* aggr This aggregation defines the network connection

0..1 aggr Set of MachineStates (Modes) that are defined for

vh.latestBindingTime=preCompileTime

\* aggr Set of service discovery configuration settings that are defined on the machine for individual

instances that are running on the machine.

*Attribute Type Mul. Kind Note*

*Class* **PortInterfaceToDataTypeMapping**

Mappings

[ngSet](#page-81-2)

[DataTypeMappi](#page-81-2)

*Class* **ProvidedSomeipServiceInstance**

Instance, [Referrable](#page-90-6) *Attribute Type Mul. Kind Note*

> [SomeipProvide](#page-96-2) [dEventGroup](#page-96-2)

[SomeipSdServe](#page-98-1) [rServiceInstanc](#page-98-1)

[eConfig](#page-98-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

dataTypeM appingSet

portInterfa

providedEv entGroup

<span id="page-89-1"></span>sdServerC onfig

90 of 108

ce

priority PositiveInteger 0..1 attr Priority of this Network-Endpoint.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

the scope of a single PortInterface.

the level of ImplementationDataType.

PackageableElement, [Referrable](#page-90-6)

*Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to associate a PortInterface with a

<span id="page-89-2"></span>**Table A.34: NetworkEndpoint**

DataTypeMappingSet. This association is needed for the generation of header files in

The association is intentionally made outside the scope of the PortInterface itself because the designers of a PortInterface most likely will not want to add details about

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceToDataType

PortInterface 1 ref This represents the reference to the applicable PortInterface

**Table A.35: PortInterfaceToDataTypeMapping**

*Note* This meta-class represents the ability to describe the existence and configuration of a provided service instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstances *Base* ARElement, ARObject, [AdaptivePlatformServiceInstance,](#page-71-7) CollectableElement,

— AUTOSAR CONFIDENTIAL —

[Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, ProvidedApService

Service Instance.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

1..\* ref This represents the reference to the applicable

**Tags:** atp.Status=draft; atp.Status

**Tags:** atp.Status=draft; atp.Status

\* aggr List of EventGroups that are provided by the

0..1 aggr Server specific configuration settings relevant for the SOME/IP service discovery.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

Comment=Reserved for adaptive platform

<span id="page-89-0"></span>Comment=Reserved for adaptive platform

dataTypemappingSet

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

service discovery to identify the instance of the

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

\* aggr This specifies how the Referrable.shortName is

<span id="page-90-0"></span>**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

PositiveInteger 1 attr Identification number that is used by SOME/IP

service.

<span id="page-90-6"></span>**Table A.36: ProvidedSomeipServiceInstance**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-90-5"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table A.37: Referrable**

*Note* This meta-class represents the ability to describe the existence and configuration of a required service instance in a concrete implementation on top of SOME/IP.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstances *Base* ARElement, ARObject, [AdaptivePlatformServiceInstance,](#page-71-7) CollectableElement,

— AUTOSAR CONFIDENTIAL —

[Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable,](#page-90-6) RequiredAp

\* aggr List of EventGroups that are used by the RequiredServiceInstance.

0..1 aggr This element is used to configure for which

0..1 attr This attribute represents the ability to describe the required service instance ID.

> version (major version/minor version) of the SomeIp Service the Service Discovery will search.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

*Attribute Type Mul. Kind Note*

*Class* **Referrable (abstract)**

*Base* ARObject

shortName Fragment

<span id="page-90-4"></span>requiredEv entGroup

<span id="page-90-1"></span>requiredSe rviceInstan ceId

<span id="page-90-2"></span>requiredSe rviceVersio

n

91 of 108

namespace borders).

ShortNameFrag

*Class* **RequiredSomeipServiceInstance**

ServiceInstance

[SomeipRequire](#page-97-2) [dEventGroup](#page-97-2)

AnyServiceInsta

[SomeipServiceI](#page-100-0) [nterfaceVersion](#page-100-0)

nceId

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

ment

*Attribute Type Mul. Kind Note*

<span id="page-90-3"></span>serviceInst anceId

0..1 aggr Client specific configuration settings relevant for the SOME/IP service discovery.

<span id="page-91-1"></span>**Tags:** atp.Status=draft

0..1 aggr UdpPort configuration that is used for Event

communication in the IP-Multicast case.

SOME/IP Service Discovery: Send in the SD-SubscribeEventGroupAck Message to client

Event: This is the destination-port where the server sends the multicast event messages if the

ProvidedEventGroupInSomeipServiceInstance is

SOME/IP Service Discovery: PortNumber that is sent in the SD-Offer Message to client (answer on

Method: This is the destination-port where the server accepts the method call messages (from the clients). This is the source-port where the server sends the method response messages (to

Event: This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast case.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

(answer to SD-SubscribeEventGroup).

mulicastThreshold of the corresponding

0..1 aggr TcpPort configuration that is used for Method and Event communication in IP-Unicast case.

SD-find) or clients (SD-offer).

**Table A.38: RequiredSomeipServiceInstance**

*Note* This element is used to configure the Transport Protocol (UDP/TCP) and TP Port for

exceeded.

the client).

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Attribute Type Mul. Kind Note*

the ProvidedServiceInstance.

**Tags:** atp.Status=draft

[TransportProtoc](#page-107-2)

[olPort](#page-107-2)

<span id="page-91-2"></span>tcpPort [TransportProtoc](#page-107-2) [olPort](#page-107-2)

*Attribute Type Mul. Kind Note*

[SomeipSdClient](#page-97-0) [ServiceInstance](#page-97-0)

*Class* **ServiceInstancePortConfig**

[Config](#page-97-0)

*Base* ARObject

eventMulti castUdpPo

rt

92 of 108

<span id="page-91-0"></span>sdClientCo

nfig

SOME/IP Service Discovery: PortNumber that is sent in the SD-Offer Message to client (answer on

Method: This is the destination-port where the server accepts the method call messages (from the clients). This is the source-port where the server sends the method response messages (to

Event: This is the event source-port where the server sends the event messages to the subscribed clients in IP-Unicast case.

0..1 aggr UdpPort configuration that is used for Method and Event communication in IP-Unicast case.

SD-find) or clients (SD-offer).

the client).

**Table A.39: ServiceInstancePortConfig**

*Note* This meta-class represents the ability to map a AdaptivePlatformServiceInstance to a

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceMapping

<span id="page-92-0"></span>**Tags:** atp.Status=draft

0..1 ref Reference to the Machine to which the ServiceInstance is mapped.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the Machine.

**Table A.40: ServiceInstanceToMachineMapping**

— AUTOSAR CONFIDENTIAL —

0..1 ref Reference to a ServiceInstance that is mapped to

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Attribute Type Mul. Kind Note*

*Class* **ServiceInstanceToMachineMapping (abstract)**

PackageableElement, [Referrable](#page-90-6)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

Communication Connector

[AdaptivePlatfor](#page-71-7) [mServiceInstan](#page-71-7)

[ce](#page-71-7)

communic ationConn ector

serviceInst ance

93 of 108

CommunicationConnector of a Machine.

<span id="page-92-1"></span>udpPort [TransportProtoc](#page-107-2) [olPort](#page-107-2)

*Class* **ServiceInterface**

<span id="page-93-2"></span>event [VariableDataPr](#page-107-1) [ototype](#page-107-1)

<span id="page-93-3"></span>method [ClientServerOp](#page-77-1) [eration](#page-77-1)

<span id="page-93-1"></span>namespac e (ordered)

possibleErr

or

94 of 108

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign

<span id="page-93-0"></span>collection of methods, events and fields.

Interface, [Referrable](#page-90-6) *Attribute Type Mul. Kind Note*

*Class* **ServiceInterfaceDeployment (abstract)**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

all contained ServiceInterface elements.

PackageableElement, [Referrable](#page-90-6)

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaces *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

<span id="page-93-4"></span>field [Field](#page-82-1) \* aggr This represents the collection of fields defined in

CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, Port

\* aggr This represents the collection of events defined in the context of a ServiceInterface.

the context of a ServiceInterface.

\* aggr This represents the collection of methods defined in the context of a ServiceInterface.

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

definition of a hierarchical namespace applicable for the generation of code artifacts out of the

**Tags:** atp.Splitkey=shortName; atp.Status=draft

defined in the context of the enclosing

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

definition of a ServiceInterface.

**Stereotypes:** atpSplitable

[SymbolProps](#page-106-2) \* aggr This represents the SymbolProps used for the

[ApplicationError](#page-73-0) \* aggr This represents the collection of ApplicationErrors

<span id="page-93-5"></span>**Table A.41: ServiceInterface**

*Note* Middleware transport layer specific configuration settings for the ServiceInterface and

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

ServiceInterface.

\* aggr Middleware transport layer specific configuration settings for an Event that is defined in the

\* aggr Middleware transport layer specific configuration settings for a Field that is defined in the

\* aggr Middleware transport layer specific configuration

to a middleware transport layer.

\* aggr Collection of DataPrototypes for which the settings

to aggregate several DataPrototypes.

representation for the referenced primitive DataPrototype. If a network representation is provided then the baseType available in the SwDataDefProps shall be used as input for the

networkRepresentation is not provided then the baseType of the ImplementationDataType shall be

used for the serialization/deserialization.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

valid. For reuse reasons the

0..1 aggr Optional specification of the actual network

serialization/deserialization. If the

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

— AUTOSAR CONFIDENTIAL —

in SomeipDataPrototypeTransformationProps are

SomeipDataPrototypeTransformationProps is able

settings for a method that is defined in the

ServiceInterface.

ServiceInterface.

ServiceInterface.

[ServiceInterface](#page-93-0) 0..1 ref Reference to a ServiceInterface that is deployed

**Table A.42: ServiceInterfaceDeployment**

*Note* This meta-class represents the ability to define data transformation props specifically

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

**Tags:** atp.Status=draft; atp.recommendedPackage=SomeipDataPrototype

*Package* M2::AUTOSARTemplates::AdaptivePlatform::TransformationConfiguration

for a SOME/IP serialization for a given DataPrototype.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-94-0"></span>**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

ServiceEventDe ployment

ServiceFieldDe ployment

ServiceMethod Deployment

*Class* **SomeipDataPrototypeTransformationProps**

PackageableElement, [Referrable](#page-90-6)

TransformationPropss

CompositionDat aPrototypeRef

[SwDataDefProp](#page-101-1)

[s](#page-101-1)

*Attribute Type Mul. Kind Note*

eventDepl oyment

fieldDeploy ment

methodDe ployment

<span id="page-94-1"></span>serviceInte rface

dataProtot ype

networkRe presentatio

n

95 of 108

transformation props specifically for a SOME/IP

identifies the Event in SOME/IP. This Identifier is sent as part of the Message ID in SOME/IP

SOME/IP segment. This includes 8 bytes for the Request ID, Protocol Version, Interface Version, Message Type and Return Code and 4 additional

If this attribute is set to a value and the data length is larger than maximumSegmentLength then the corresponding SOME/IP message will be

segmented into smaller parts that are transmitted

SOME/IP shall wait between the transmissions of

1 attr This attribute defines over which Transport Layer Protocol this event is intended to be sent.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

0..1 ref This reference represents the ability to define data

serialization.

<span id="page-95-1"></span>**Table A.43: SomeipDataPrototypeTransformationProps**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable,](#page-90-6) ServiceEvent

eventId PositiveInteger 1 attr Unique Identifier within a ServiceInterface that

messages.

PositiveInteger 0..1 attr This attribute describes the length in bytes of the

SOME/IP TP bytes.

over the network.

TimeValue 0..1 attr Sets the duration of the minimum time in seconds

segments.

<span id="page-95-0"></span>**Table A.44: SomeipEvent**

*Note* Grouping of events and notification events inside a ServiceInterface in order to allow

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Note* SOME/IP configuration settings for an Event.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

Deployment

[TransportLayer](#page-106-3) [ProtocolEnum](#page-106-3)

*Class* **SomeipEventGroup**

subscriptions.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

[ApSomeipTrans](#page-71-2) [formationProps](#page-71-2)

*Class* **SomeipEvent**

<span id="page-95-3"></span>someipTra nsformatio nProps

maximumS egmentLen

separation Time

<span id="page-95-2"></span>transportPr otocol

96 of 108

gth

SOME/IP. This Identifier is sent as Eventgroup ID in SOME/IP Service Discovery messages.

System Manifest for which the ServiceInstance

trigger the server to change the transmission of

Example: If configured to 0 only unicast will be used. If configured to 1 the first client will be already served by multicast. If configured to 2 the first client will be server with unicast and as soon as the 2nd client arrives both will be served by

This does not influence the handling of initial events, which are served using unicast only.

0..1 aggr Server Timing configuration settings that are

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

EventGroup specific.

**Tags:** atp.Status=draft

related EventGroup settings are valid.

*Attribute Type Mul. Kind Note*

*Class* **SomeipProvidedEventGroup**

[SomeipEventGr](#page-95-0)

SomeipSdServe rEventTimingCo

nfig

[oup](#page-95-0)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

<span id="page-96-0"></span>eventGrou

eventGrou

<span id="page-96-1"></span>multicastT hreshold

sdServerE ventConfig

97 of 108

p

pId

event [SomeipEvent](#page-95-1) \* ref Reference to an event that is part of the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

*Note* The meta-class represents the ability to configure ServiceInstance related

EventGroup.

PositiveInteger 1 attr Unique Identifier that identifies the EventGroup in

<span id="page-96-2"></span>**Table A.45: SomeipEventGroup**

communication settings on the provided side for each EventGroup separately.

**Tags:** atp.Status=draft

0..1 ref Reference to the SomeipEventGroup in the

**Tags:** atp.Status=draft

events to multicast.

PositiveInteger 1 attr Specifies the number of subscribed clients that

multicast.

**Table A.46: SomeipProvidedEventGroup**

— AUTOSAR CONFIDENTIAL —

System Manifest for which the ServiceInstance

related EventGroup settings are valid.

*Class* **SomeipRequiredEventGroup**

**Tags:** atp.Status=draft

[SomeipEventGr](#page-95-0)

[SomeipSdClient](#page-97-6) [EventGroupTimi](#page-97-6)

[ngConfig](#page-97-6)

*Base* ARObject

*Base* ARObject

<span id="page-97-1"></span>capabilityR ecord

98 of 108

requestRe sponseDel

ay

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdClientEventGroupTimingConfig**

**Tags:** atp.Status=draft

RequestRespon

seDelay

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdClientServiceInstanceConfig**

Service-Discovery.

TagWithOptiona

lValue

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* Client specific settings that are relevant for the configuration of SOME/IP

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

context of an event group on SOME/IP.

*Base* ARObject, [Referrable](#page-90-6)

[oup](#page-95-0)

<span id="page-97-3"></span>eventGrou

<span id="page-97-4"></span>sdClientEv entTiming Config

p

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* The meta-class represents the ability to configure ServiceInstance related

communication settings on the required side for each EventGroup separately.

**Table A.47: SomeipRequiredEventGroup**

*Note* This meta-class is used to specify configuration related to service discovery in the

<span id="page-97-5"></span>timeToLive PositiveInteger 1 attr Defines the time in seconds the subscription of

**Table A.48: SomeipSdClientEventGroupTimingConfig**

— AUTOSAR CONFIDENTIAL —

Service).

<span id="page-97-2"></span>0..1 ref Reference to the SomeipEventGroup in the

0..1 aggr Client Timing configuration settings that are

0..1 aggr The Service Discovery shall delay answers to

<span id="page-97-0"></span>SD-subscribeEvent message.

\* aggr A sequence of records to store arbitrary

about the named service.

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

unicast messages triggered by multicast

send from the client to the server in the

messages (e.g. Subscribe Eventgroup after Offer

this event is expected by the client. this value is

name/value pairs conveying additional information

**Tags:** atp.Status=draft

EventGroup specific.

<span id="page-97-6"></span>**Tags:** atp.Status=draft

<span id="page-98-1"></span>time in seconds the service find is valid.

0..1 aggr Controls initial find behavior of clients.

\* aggr A sequence of records to store arbitrary

about the named service.

**Tags:** atp.Status=draft

0..1 aggr Controls offer behavior of the server.

**Tags:** atp.Status=draft

TimeValue 0..1 attr Optional attribute to define cyclic offers. Cyclic

PositiveInteger 1 attr Defines the time in seconds the service offer is valid.

**Table A.50: SomeipSdServerServiceInstanceConfig**

— AUTOSAR CONFIDENTIAL —

name/value pairs conveying additional information

offer is active, if the delay is set (in seconds).

entries received by multicast in seconds. The Service Discovery shall delay answers to entries that were transported in a multicast SOME/IP-SD

0..1 aggr Maximum/Minimum allowable response delay to

message (e.g. FindService).

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.Status=draft

PositiveInteger 1 attr This attribute represents the ability to define the

**Table A.49: SomeipSdClientServiceInstanceConfig**

*Attribute Type Mul. Kind Note*

*Class* **SomeipSdServerServiceInstanceConfig**

Service-Discovery.

TagWithOptiona

InitialSdDelayC

RequestRespon

lValue

onfig

seDelay

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* Server specific settings that are relevant for the configuration of SOME/IP

InitialSdDelayC

onfig

*Base* ARObject

<span id="page-98-3"></span>capabilityR ecord

initialOffer Behavior

offerCyclic Delay

requestRe sponseDel

<span id="page-98-2"></span>serviceOff erTimeToL

ay

ive

99 of 108

initialFindB ehavior

<span id="page-98-0"></span>serviceFin dTimeToLi

ve

*Class* **SomeipServiceInstanceToMachineMapping**

*Attribute Type Mul. Kind Note*

Mappings

g

g

<span id="page-99-6"></span>portConfig [ServiceInstance](#page-91-1)

[PortConfig](#page-91-1)

*Class* **SomeipServiceInterface**

Ip4AddressStrin

Ip6AddressStrin

<span id="page-99-4"></span>ipv4Multica stIpAddres

<span id="page-99-5"></span>ipv6Multica stIpAddres

eventGrou

<span id="page-99-1"></span>serviceInte rfaceId

<span id="page-99-2"></span>serviceInte rfaceVersi

on

100 of 108

p

s

s

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstanceMapping

CommunicationConnector of a Machine. In this step the network configuration (IP Address, Transport Protocol, Port Number) for the ServiceInstance is defined.

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInstanceToMachine

0..1 attr Multicast IPv4 Address that is transmitted in the

ProvidedSomeipServiceInstance.

0..1 attr Multicast IPv6 Address that is transmitted in the

ProvidedSomeipServiceInstance.

\* aggr SOME/IP EventGroups that are defined within the

1 aggr The SOME/IP major and minor Version of the

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

ServiceInterface in SOME/IP. This Identifier is sent as Service ID in SOME/IP Service Discovery

SOME/IP ServiceClass.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

\* aggr Transport Layer Protocol configuration for a ServiceInstance that is mapped to a CommunicationConnector of a Machine.

<span id="page-99-0"></span>**Tags:** atp.Status=draft

<span id="page-99-3"></span>EventGroupSubscribeAck message for all available EventGroups that are available in the

EventGroupSubscribeAck message for all available EventGroups that are available in the

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable,](#page-90-6) [ServiceInstanceToMachineMapping](#page-92-0)

**Table A.51: SomeipServiceInstanceToMachineMapping**

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaceDeployments

messages.

Service.

**Table A.52: SomeipServiceInterface**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInterfaceDeployment

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable,](#page-90-6) [ServiceInterfaceDeployment](#page-93-5)

PositiveInteger 1 attr Unique Identifier that identifies the

*Note* SOME/IP configuration settings for a ServiceInterface.

*Attribute Type Mul. Kind Note*

[SomeipEventGr](#page-95-0)

[SomeipServiceI](#page-100-0) [nterfaceVersion](#page-100-0)

[oup](#page-95-0)

*Note* This meta-class allows to map SomeipServiceInstances to a

1 attr Major Version of the ServiceInterface. Value can

1 attr Minor Version of the ServiceInterface. Value can

<span id="page-100-0"></span>be set to a number that represents the Major Version of the searched service or to ANY.

be set to a number that represents the Minor Version of the searched service or to ANY.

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

<span id="page-100-1"></span>majorVersi

<span id="page-100-2"></span>minorVersi

101 of 108

on

on

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* This meta-class represents the ability to describe a version of a SOME/IP

<span id="page-100-3"></span>**Table A.53: SomeipServiceInterfaceVersion**

*Note* This meta-class represents a base type used within ECU software.

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, [BaseType,](#page-76-5) Collectable

Element, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-90-6)

**Table A.54: SwBaseType**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

**Tags:** atp.recommendedPackage=BaseTypes

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base* ARObject

additionalN ativeType Qualifier

102 of 108

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

<span id="page-101-0"></span>baseType [SwBaseType](#page-100-3) 0..1 ref Base type associated with the containing data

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

<span id="page-101-1"></span>One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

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

[CompuMethod](#page-78-0) 0..1 ref Computation method associated with the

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

[Implementation](#page-84-0) [DataType](#page-84-0)

ValueSpecificati

on

tring

compuMet hod

displayFor mat

<span id="page-102-0"></span>implement ationDataT

invalidValu

swAddrMet

hod

103 of 108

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

104 of 108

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

105 of 108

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

[SwTextProps](#page-105-2) 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

<span id="page-105-2"></span>**Table A.55: SwDataDefProps**

*Note* This meta-class expresses particular properties applicable to strings in variables or

<span id="page-105-1"></span>baseType [SwBaseType](#page-100-3) 0..1 ref This is the base type of one character in the string.

— AUTOSAR CONFIDENTIAL —

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

*Attribute Type Mul. Kind Note*

[ApplicationPrimi](#page-74-1) [tiveDataType](#page-74-1)

*Package* M2::MSR::DataDictionary::DataDefProperties

calibration parameters.

ArraySizeSema nticsEnum

*Attribute Type Mul. Kind Note*

*Class* **SwTextProps**

*Base* ARObject

arraySizeS emantics

106 of 108

<span id="page-105-0"></span>swTextPro

swValueBl ockSize

valueAxisD ataType

ps

Integer 0..1 attr Filler character for text parameter to pad up to the

arraySizeSemantics.

Integer 1 attr Specifies the maximum text size in characters.

<span id="page-106-2"></span>**Table A.56: SwTextProps**

*Note* This meta-class represents the ability to attach with the symbol attribute a symbolic

<span id="page-106-3"></span>**Table A.57: SymbolProps**

**Table A.58: TransportLayerProtocolEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

name that is conform to C language requirements to another meta-class, e.g. AtomicSwComponentType, that is a potential subject to a name clash on the level of

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance

*Note* This enumeration allows to choose a TCP/IP transport layer protocol.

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

*Literal Description*

107 of 108

RTE source code.

*Enumeration* **TransportLayerProtocolEnum**

<span id="page-106-1"></span>tcp Transmission control protocol

<span id="page-106-0"></span>udp User datagram protocol

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

*Base* ARObject, [ImplementationProps,](#page-86-2) [Referrable](#page-90-6) *Attribute Type Mul. Kind Note* – – – – –

*Class* **TransportProtocolPort**

*Class* **VariableDataPrototype**

initValue ValueSpecificati on

108 of 108

*Base* ARObject

<span id="page-107-0"></span>portNumbe

r

<span id="page-107-2"></span>**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ServiceInstance *Note* This meta-class represents the ability to describe a UDP/TCP Port.

PositiveInteger 1 attr This attribute represents the ability to specify a

that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

0..1 aggr Specifies initial value(s) of the

VariableDataPrototype

<span id="page-107-1"></span>**Table A.59: TransportProtocolPort**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

**Table A.60: VariableDataPrototype**

— AUTOSAR CONFIDENTIAL —

Document ID 717: AUTOSAR\_SWS\_CommunicationManagement

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, [AutosarDataPrototype,](#page-75-3) [DataPrototype,](#page-80-0)

[Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-90-6)

UDP or TCP Port number.