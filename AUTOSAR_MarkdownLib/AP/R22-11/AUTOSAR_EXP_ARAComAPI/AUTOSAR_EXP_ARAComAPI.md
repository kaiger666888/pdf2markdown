**Document Title** Explanation of ara::com API

**Document Change History**

• Fully reworked version of this

• Added new Tutorials chapter.

• Replaced term "(Un)Checked

released in R22-11.

of "Instance Specifier" • Removed the reference to

from Get/SetHandler

Final to published

• No changes. Fully reworked version of this document is going to be

Exception" by proper formulations • Clarified the usage and transferation

"AUTOSAR\_RS\_CPP14Guidelines"

• Added access to current field value

• Changed Document Status from

• Changed explanation of Event

reception due to new ara::com API

document.

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**Document Identification No** 846

• Added InstanceIdentifier and InstanceSpecifier explanation • Restructured chapter structure • Adapt FindService signatures

• Added sample code for event usage

• Proxy and skeleton instances are not

• Adapted to new error handling based

• Restructured chapter structure

• Changed certain data types to

ara::core namespace.

on ara::core::ErrorCode

• Added explanation of TLV • Minor changes and bugfixes

• Added Fire&Forget Methods • Minor changes and bugfixes

copyable

• Initial release

2 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

3 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Preface](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Introduction](#page-12-0) 13

[4 Fundamentals](#page-16-0) 17

[5 Detailed API description](#page-26-0) 27

5 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[5.1 High Level API Structure](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.2 API Elements](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [5.3 Proxy Class](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [5.3.1 Proxy Class API's](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [5.3.2 RadarService Proxy Class Example](#page-29-1) . . . . . . . . . . . . . . 30 [5.3.3 Constructor and Handle Concept](#page-32-0) . . . . . . . . . . . . . . . . 33 [5.3.4 Finding Services](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [5.3.4.1 Auto Update Proxy instance](#page-34-0) . . . . . . . . . . . . . . 35 [5.3.5 Events](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [5.3.5.1 Event Subscription and Local Cache](#page-40-0) . . . . . . . . . 41 [5.3.5.2 Monitoring Event Subscription](#page-41-0) . . . . . . . . . . . . . 42 [5.3.5.3 Accessing Event Data — aka Samples](#page-44-0) . . . . . . . . 45 [5.3.5.4 Event Sample Management via](#page-45-0) SamplePtrs . . . . 46 [5.3.5.5 Event-Driven vs Polling-Based access](#page-46-0) . . . . . . . . 47 [5.3.5.6 Buffering Strategies](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [5.3.6 Methods](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [5.3.6.1 One-Way aka Fire-and-Forget Methods](#page-53-0) . . . . . . . 54 [5.3.6.2 Event-Driven vs Polling access to method results](#page-54-0) . . 55 [5.3.6.3 Canceling Method Result](#page-58-0) . . . . . . . . . . . . . . . 59 [5.3.7 Fields](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [5.3.8 Triggers](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [5.4 Skeleton Class](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[3.1 Approach](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2 API Design Visions and Guidelines](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15

[4.1 Proxy/Skeleton Architecture](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 Means of Communication](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.3 ara::com Event and Trigger based communication](#page-17-1) . . . . . . . . . . . . 18 [4.4 ara::com Method based communication](#page-18-0) . . . . . . . . . . . . . . . . . 19 [4.5 ara::com Field based communication](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [4.6 Data Type Abstractions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.7 Error Handling](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.8 Service Connection Approach](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22 [4.8.1 Instance Identifiers and Instance Specifiers](#page-21-2) . . . . . . . . . . 22 [4.8.2 When to use InstanceIdentifier versus InstanceSpecifier](#page-24-0) . . . 25 [4.8.2.1 Transfer of an InstanceIdentifier](#page-25-0) . . . . . . . . . . . . 26

**Contents**

[5.4.1 Skeleton Class API's](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . 64 [5.4.2 RadarService Skeleton Class Example](#page-63-1) . . . . . . . . . . . . 64 [5.4.3 Instantiation \(Constructors\)](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [5.4.4 Offering Service instance](#page-67-0) . . . . . . . . . . . . . . . . . . . . 68 [5.4.5 Polling and event-driven processing modes](#page-68-0) . . . . . . . . . . 69 [5.4.5.1 Polling Mode](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [5.4.5.2 Event-Driven Mode](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [5.4.6 Methods](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [5.4.6.1 One-Way aka Fire-and-Forget Methods](#page-75-0) . . . . . . . 76 [5.4.6.2 Raising Application Errors](#page-75-1) . . . . . . . . . . . . . . . 76 [5.4.7 Events](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [5.4.8 Fields](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [5.4.8.1 Registering Getters](#page-81-0) . . . . . . . . . . . . . . . . . . . 82 [5.4.8.2 Registering Setters](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [5.4.8.3 Ensuring existence of "SetHandler"](#page-83-0) . . . . . . . . . . 84 [5.4.8.4 Ensuring existence of valid Field values](#page-83-1) . . . . . . . 84 [5.4.8.5 Access to current field value from Get/SetHandler](#page-83-2) . . 84 [5.4.9 Triggers](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [5.5 Data Types on Service Interface level](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [5.5.1 Optional data elements](#page-84-1) . . . . . . . . . . . . . . . . . . . . . 85 [5.6 Raw Data Streaming Interface](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [5.6.1 Introduction](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [5.6.2 Functional description](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . 89 [5.6.3 Class and Model](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . 89 [5.6.3.1 Class and signatures](#page-88-2) . . . . . . . . . . . . . . . . . . 89 [5.6.3.2 Destructor](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . 90 [5.6.3.3 Manifest Model](#page-89-1) . . . . . . . . . . . . . . . . . . . . . 90 [5.6.4 Methods of class RawDataStream](#page-90-0) . . . . . . . . . . . . . . . 91 [5.6.4.1 Timeout parameter](#page-90-1) . . . . . . . . . . . . . . . . . . . 91 [5.6.4.2 Methods](#page-90-2) . . . . . . . . . . . . . . . . . . . . . . . . . 91 [5.6.5 Security](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [5.6.6 Safety](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [5.6.7 Hints for implementers](#page-92-2) . . . . . . . . . . . . . . . . . . . . . 93 [5.7 Communication Groups](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [5.7.1 Objective](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [5.7.2 Realization](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [5.7.3 Usage Scope](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [5.7.4 Special Topics](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [5.7.4.1 Architecture](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . 96 [5.7.4.2 Remote Connection](#page-96-0) . . . . . . . . . . . . . . . . . . 97 [5.7.4.3 Service Versioning](#page-96-1) . . . . . . . . . . . . . . . . . . . 97

[6 Tutorials](#page-97-0) 98

6 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[6.1 Usage of Service Interfaces](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . 98 [6.1.1 Service Interface Deployment](#page-97-2) . . . . . . . . . . . . . . . . . 98 [6.1.2 Service Instance Deployment](#page-98-0) . . . . . . . . . . . . . . . . . . 99

[6.1.3 Service Implementation](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 [6.2 Usage of InstanceSpecifier](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . 104 [6.2.1 Modeling and configuration/mapping over Manifest from user](#page-105-0)

[6.2.2 Instance IDs only for provided Services](#page-108-0) . . . . . . . . . . . . 109 [6.3 Usage in context of MultiBinding](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . 109 [6.4 Usage of RawDataStreaming](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . 114 [6.4.1 Sequence diagrams](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . 114 [6.4.2 Usage](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [6.4.2.1 Example of usage as server](#page-115-1) . . . . . . . . . . . . . . 116 [6.4.2.2 Example of usage as client](#page-116-0) . . . . . . . . . . . . . . 117

[6.5 Usage of CommunicationGroups](#page-117-0) . . . . . . . . . . . . . . . . . . . . . 118 [6.5.1 Setup](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [6.5.1.1 Service Interface Description Generation](#page-117-2) . . . . . . 118 [6.5.1.2 Proxy and Skeleton Generation](#page-119-0) . . . . . . . . . . . . 120 [6.5.2 Example](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121

[7 Appendix](#page-124-0) 125

[7.1 Serialization](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [7.1.1 Zero-Copy implications](#page-125-0) . . . . . . . . . . . . . . . . . . . . . 126 [7.2 Service Discovery Implementation Strategies](#page-125-1) . . . . . . . . . . . . . . 126 [7.2.1 Central vs Distributed approach](#page-126-0) . . . . . . . . . . . . . . . . 127 [7.3 Multi-Binding implications](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . 130 [7.3.1 Simple Multi-Binding use case](#page-129-1) . . . . . . . . . . . . . . . . . 130 [7.3.2 Local/Network Multi-Binding use case](#page-132-0) . . . . . . . . . . . . . 133 [7.3.3 Typical SOME/IP Multi-Binding use case](#page-133-0) . . . . . . . . . . . 134 [7.4 ara::com and AUTOSAR meta-model relationship](#page-135-0) . . . . . . . . . . . . 136 [7.4.1 Connection to AUTOSAR\\_TR\\_AdaptiveMethodology](#page-136-0) . . . . 137 [7.4.2 Service Interface](#page-136-1) . . . . . . . . . . . . . . . . . . . . . . . . . 137 [7.4.3 Software Component](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . 138 [7.4.4 Adaptive Application/Executables and Processes](#page-139-0) . . . . . . . 140

[7.4.5 Usage of meta-model identifiers within ara::com based appli-](#page-140-0)

[7.5 Abstract Protocol Network Binding Examples](#page-142-0) . . . . . . . . . . . . . . 143

7 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[cation code](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141

[perspective](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

**References**

<span id="page-7-1"></span>[2] Specification of Manifest

<span id="page-7-0"></span>[1] Specification of Communication Management

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-7-2"></span>[3] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_SWS\_StateManagement

<span id="page-7-3"></span>[4] Specification of State Management

<span id="page-7-4"></span>[5] Software Component Template

<span id="page-7-5"></span>[6] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-7-8"></span>[9] SOME/IP Protocol Specification

AUTOSAR\_PRS\_E2EProtocol

<span id="page-7-10"></span>[11] Serialization and Unserialization

<span id="page-7-9"></span>[10] E2E Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol

<https://isocpp.org/wiki/faq/serialization>

<span id="page-7-11"></span>[12] Copying and Comparing: Problems and Solutions [http://dx.doi.org/10.1007/3-540-45102-1\\_11](http://dx.doi.org/10.1007/3-540-45102-1_11)

<span id="page-7-12"></span>[13] SOME/IP Service Discovery Protocol Specification

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR\_SWS\_CommunicationManagement

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-7-6"></span>[7] Middleware for Real-time and Embedded Systems <http://doi.acm.org/10.1145/508448.508472>

<http://dl.acm.org/citation.cfm?id=776816.776917>

<span id="page-7-7"></span>[8] Patterns, Frameworks, and Middleware: Their Synergistic Relationships

8 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Typically, reading formal specifications isn't the easiest way to learn and understand a certain technology. This especially holds true for the Communication Management API

Therefore this document shall serve as an entry point not only for the developer of software components for the Adaptive Platform, who will use the [ara::com](#page-9-1) API to interact with other application or service components, but also for Adaptive Platform product vendors, who are going to implement an optimized[IPC](#page-11-0)binding for the [ara::-](#page-9-1)

We strongly encourage both groups of readers to read this document at hand before

9 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-8-0"></span>**1 Preface**

[com](#page-9-1) API on their platform.

([ara::com](#page-9-1)) in the AUTOSAR Adaptive Platform.

going into the formal details of the related SWS.

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-9-28"></span><span id="page-9-19"></span><span id="page-9-13"></span>ctor C++ constructor dtor C++ destructor

of ara::com API.

The glossary below includes acronyms and abbreviations relevant to the explanation

ment

[\[1\]](#page-7-0)

[\[1\]](#page-7-0)

<span id="page-9-1"></span>ara::com C++ namespace of functional cluster Communication Manage-

<span id="page-9-23"></span><span id="page-9-22"></span>ara::com::raw C++ namespace of Raw Data Stream API according to [SWS\_- CM\_10481] of [\[1\]](#page-7-0) ara::com::raw::RawDataStreamClient RawDataStreamClient class according to [SWS\_CM\_10481] of

<span id="page-9-24"></span>ara::com::raw::RawDataStreamServer RawDataStreamServer class according to [SWS\_CM\_11311] of

<span id="page-9-27"></span><span id="page-9-26"></span><span id="page-9-25"></span>RawDataStreamMapping RawDataStreamMapping according to [TPS\_MANI\_01287] of [\[2\]](#page-7-1) EthernetRawDataStreamMapping EthernetRawDataStreamMapping in accordance to [TPS\_- MANI\_01355] of [\[2\]](#page-7-1) COMMUNICATION\_GROUP\_SERVER COMMUNICATION\_GROUP\_SERVER according to [TPS\_- MANI\_03628] of [\[2\]](#page-7-1) COMMUNICATION\_GROUP\_CLIENT COMMUNICATION\_GROUP\_CLIENT according to [TPS\_- MANI\_03628] of [\[2\]](#page-7-1)

<span id="page-9-4"></span>std::future C++ std::future provides a mechanism to access the result of

<span id="page-9-5"></span>std::promise C++ std::promise provides a facility to store a value or an excep-

<span id="page-9-6"></span>Error Recoverable Errors according to [SWS\_CORE\_00020] of [\[3\]](#page-7-2).

<span id="page-9-20"></span>ara::core::ErrorCode ara::core::ErrorCode according to [SWS\_CORE\_00501] of [\[3\]](#page-7-2)

<span id="page-9-15"></span><span id="page-9-12"></span>ara::com::InstanceIdentifier ara::com Instance Identifier according to [SWS\_CM\_00302] of [\[1\]](#page-7-0) ara::com::InstanceIdentifierContainer ara::com Instance Identifier Container according to [SWS\_CM\_- 00319] of [\[1\]](#page-7-0) ara::com::ComErrorDomain ara::com::ComErrorDomain according to [SWS\_CM\_10432] of

<span id="page-9-9"></span><span id="page-9-8"></span>ara::com::e2e::E2EErrorDomain ara::com::e2e::E2EErrorDomain according to [SWS\_CM\_10474]

<span id="page-9-7"></span><span id="page-9-3"></span><span id="page-9-2"></span>ara::core::Result Returned result object according to [SWS\_CORE\_00701] of [\[3\]](#page-7-2) ara::core::Future Returned future object according to [SWS\_CORE\_00322] of [\[3\]](#page-7-2) ara::core::Promise Returned promise object according to [SWS\_CORE\_00341] of

<span id="page-9-21"></span>ara::core::Optional Provides access to optional record elements according to

<span id="page-9-17"></span>ara::com MethodCallProcessingMode MethodCallProcessingMode according to [SWS\_CM\_00301] of

<span id="page-9-14"></span>ara::core::InstanceSpecifier ara::core Instance Specifier according to [SWS\_CORE\_08001] and following of [\[3\]](#page-7-2)

[SWS\_CORE\_01033] of [\[3\]](#page-7-2)

<span id="page-9-11"></span><span id="page-9-10"></span>Violation Violation according to [SWS\_CORE\_00021] of [\[3\]](#page-7-2) Corruption Corruption according to [SWS\_CORE\_00022] of [\[3\]](#page-7-2)

[\[1\]](#page-7-0)

[\[3\]](#page-7-2)

<span id="page-9-18"></span><span id="page-9-16"></span>ara::core::GetResult GetResult according to [SWS\_CORE\_00336] of [\[3\]](#page-7-2) ara::com SubscriptionState SubscriptionState according to [SWS\_CM\_00310] of [\[1\]](#page-7-0)

[\[1\]](#page-7-0)

10 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

of [\[1\]](#page-7-0)

asynchronous operations

created by the std::promise object

tion that is later acquired asynchronously via a std::future object

Defined for [ara::com](#page-9-1) functions using ara::Core::Error-

Codes, e.g. according to [SWS\_CM\_10432] of [\[1\]](#page-7-0)

**Abbreviation / Acronym: Description:**

<span id="page-10-14"></span><span id="page-10-13"></span>Proxy::SetSubscriptionStateHandler with Ex-

Skeleton::ProcessNextMethodCall with Ex-

Skeleton::RegisterGetHandler with Execu-

<span id="page-10-15"></span>ecutorT

ecutorT

<span id="page-10-9"></span>torT

<span id="page-10-18"></span>ara::com::HandleType ara::com HandleType according to [SWS\_CM\_00312] and follow-

<span id="page-10-20"></span><span id="page-10-19"></span>ara::com::FindServiceHandle ara::com FindServiceHandle according to [SWS\_CM\_00303] and following of [\[1\]](#page-7-0) ara::com::FindServiceHandler ara::com FindServiceHandler according to [SWS\_CM\_00383] and following of [\[1\]](#page-7-0) ara::com::SamplePtr ara::com::SamplePtr according to [SWS\_CM\_00702] and follow-

ara::com::SampleAllocateePtr ara::com::SampleAllocateePtr according to [SWS\_CM\_00308]

11354] of [\[1\]](#page-7-0) Proxy::UnsetSubscriptionStateChangeHandler UnsetSubscriptionStateChangeHandler according to [SWS\_- CM\_00334] of [\[1\]](#page-7-0)

Proxy::GetNewSamples with ExecutorT GetNewSamples with ExecutorT according to [SWS\_CM\_11358]

<span id="page-10-1"></span>Proxy::FindService with Instance Specifier FindService with Instance Specifier according to [SWS\_CM\_- 00623] of [\[1\]](#page-7-0) Proxy::StartFindService StartFindService according to [SWS\_CM\_00123] of [\[1\]](#page-7-0)

<span id="page-10-2"></span>Proxy::StartFindService with ExecutorT StartFindService with ExecutorT according to [SWS\_CM\_11352]

<span id="page-10-25"></span><span id="page-10-23"></span><span id="page-10-22"></span>Skeleton::Send with SampleAllocateePtr Send with SampleAllocateePtr according to [SWS\_CM\_90437]

<span id="page-10-6"></span>Skeleton::ProcessNextMethodCall ProcessNextMethodCall according to [SWS\_CM\_00199] of [\[1\]](#page-7-0)

<span id="page-10-24"></span>Skeleton::RegisterGetHandler RegisterGetHandler according to [SWS\_CM\_00114] of [\[1\]](#page-7-0)

11360] of [\[1\]](#page-7-0) Skeleton::RegisterSetHandler RegisterSetHandler according to [SWS\_CM\_00116] of [\[1\]](#page-7-0)

CM\_11350] of [\[1\]](#page-7-0)

<span id="page-10-21"></span><span id="page-10-11"></span><span id="page-10-0"></span>of [\[1\]](#page-7-0) Proxy::StopFindService StopFindService according to [SWS\_CM\_00125] of [\[1\]](#page-7-0) Skeleton::OfferService OfferService according to [SWS\_CM\_00101] of [\[1\]](#page-7-0) Skeleton::StopOfferService StopOfferService according to [SWS\_CM\_00111] of [\[1\]](#page-7-0) Skeleton::Trigger Send Trigger::Send according to [SWS\_CM\_00721] of [\[1\]](#page-7-0) Skeleton::Event::Send Event::Send according to [SWS\_CM\_00162] of [\[1\]](#page-7-0) Skeleton::Allocate Allocate according to [SWS\_CM\_90438] of [\[1\]](#page-7-0)

of [\[1\]](#page-7-0)

11 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-10-4"></span>Proxy::GetNewSamples GetNewSamples according to [SWS\_CM\_00701] of [\[1\]](#page-7-0)

<span id="page-10-16"></span><span id="page-10-5"></span>of [\[1\]](#page-7-0) Proxy::GetFreeSampleCount GetFreeSampleCount according to [SWS\_CM\_00705] of [\[1\]](#page-7-0) Proxy::SetReceiveHandler SetReceiveHandler according to [SWS\_CM\_00181] of [\[1\]](#page-7-0) Proxy::SetReceiveHandler with ExecutorT SetReceiveHandler with ExecutorT according to [SWS\_CM\_- 11356] of [\[1\]](#page-7-0) Proxy::Trigger SetReceiveHandler TriggerSetReceiveHandler according to [SWS\_CM\_00249] of [\[1\]](#page-7-0) Proxy::UnsetReceiveHandler UnsetReceiveHandler according to [SWS\_CM\_00183] of [\[1\]](#page-7-0) Proxy::ResolveInstanceIDs ResolveInstanceIDs according to [SWS\_CM\_00118] of [\[1\]](#page-7-0)

<span id="page-10-17"></span><span id="page-10-10"></span><span id="page-10-8"></span><span id="page-10-7"></span>Proxy::Field Get FieldGet according to [SWS\_CM\_00112] of [\[1\]](#page-7-0) Proxy::Field Set FieldSet according to [SWS\_CM\_00113] of [\[1\]](#page-7-0) Proxy::FindService FindService according to [SWS\_CM\_00622] of [\[1\]](#page-7-0)

and [SWS\_CM\_00306] and following of [\[1\]](#page-7-0)

SetSubscriptionState with ExecutorT according to [SWS\_CM\_-

ProcessNextMethodCall with ExecutorT according to [SWS\_-

RegisterGetHandler with ExecutorT according to [SWS\_CM\_-

ing of [\[1\]](#page-7-0)

ing of [\[1\]](#page-7-0)

<span id="page-10-12"></span><span id="page-10-3"></span>Proxy::Event::Subscribe EventSubscribe according to [SWS\_CM\_00141] of [\[1\]](#page-7-0) Proxy::Trigger::Subscribe TriggerEventSubscribe according to [SWS\_CM\_00723] of [\[1\]](#page-7-0) Proxy::Event::Unsubscribe EventUnsubscribe according to [SWS\_CM\_00151] of [\[1\]](#page-7-0) Proxy::Trigger::Unsubscribe TriggerUnsubscribe according to [SWS\_CM\_00151] of [\[1\]](#page-7-0) Proxy::GetSubscriptionState GetSubscriptionState according to [SWS\_CM\_00316] of [\[1\]](#page-7-0) Proxy::SetSubscriptionStateHandler GetSubscriptionState according to [SWS\_CM\_00333] of [\[1\]](#page-7-0)

**Abbreviation / Acronym: Description:**

RT Realtime

**Terms: Description:**

<span id="page-11-1"></span>SI Service Interface

Skeleton::RegisterSetHandler with Executort RegisterSetHandler with Executor according to [SWS\_CM\_- 11362] of [\[1\]](#page-7-0)

<span id="page-11-5"></span><span id="page-11-4"></span>FieldSenderComSpec FieldSenderComSpec according to [TPS\_MANI\_03211] of [\[2\]](#page-7-1) PPortPrototype PPortPrototype according to [TPS\_SWCT\_01111] of [\[5\]](#page-7-4)

<span id="page-11-6"></span>CppImplementationDataType CppImplementationDataType according to [TPS\_MANI\_01166]

with a specific implementation or technology.

interface model described in the methodology.

we do have a C++ language binding.

In AUTOSAR, for instance, we have an abstract data type and

Mapping it to a concrete programming language is called *language binding*. In the AUTOSAR Adaptive Platform for instance

In this explanatory document we typically use the tech term *binding* to refer to the implementation of the abstract (technology independent) ara::com API to a concrete communication transport technology like for instance sockets, pipes, shared memory, ...

type for which the INVOKE operation (used by, e.g., std::function, std::bind, and std::thread::thread) is applicable. This operation may be performed explicitly using the library function std::invoke.

<span id="page-11-2"></span>Skeleton::Field Update Update according to [SWS\_CM\_00119] of [\[1\]](#page-7-0)

<span id="page-11-8"></span><span id="page-11-7"></span>PowerMode PowerMode according to [SWS\_SM\_91020] of [\[4\]](#page-7-3) DiagnosticReset DiagnosticReset according to [SWS\_SM\_91015] of [\[4\]](#page-7-3)

of [\[2\]](#page-7-1)

Binding This typically describes the realization of some abstract concept

<span id="page-11-3"></span>Callable In the context of C++ a Callable is defined as: A Callable type is a

12 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

(since C++17)

<span id="page-11-0"></span>IPC Inter Process Communication

WET Worst Case Execution Time

Why did AUTOSAR invent yet another communication middleware API/technology, while there are dozens on the market — the more so as one of the guidelines of Adap-

Before coming up with a new middleware design, we did evaluate existing technologies,

The final decision to come up with a new and AUTOSAR-specific Communication Management API was made due to the fact, that not all of our key requirements were met

• We need a Communication Management, which is NOT bound to a concrete network communication protocol. It has to support the SOME/IP protocol but

• The AUTOSAR service model, which defines services as a collection of provided

• The API shall support an event-driven and a polling model to get access to communicated data equally well. The latter one is typically needed by real-time applications to avoid unnecessary context switches, while the former one is much

• Possibility for seamless integration of end-to-end protection to fulfill ASIL require-

• Support for static (preconfigured) and dynamic (runtime) selection of service in-

So in the final [ara::com](#page-9-1) API specification, the reader will find concepts (which we will describe in-depth in the upcoming chapters), which might be familiar for him from

• Proxy (or Stub)/Skeleton approach (CORBA, Ice, CommonAPI, Java RMI, ...)

• Queued communication with configurable receiver-side caches (DDS, DADDY,

13 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

methods, events and fields shall be supported naturally/straight forward.

more convenient for applications without real-time requirements.

technologies, we have evaluated or even from the existing Classic Platform:

• Protocol independent API (CommonAPI, Java RMI)

which — at first glance — seemed to be valid candidates. Among those were:

tive Platform was to reuse existing and field proven technology?

there has to be flexibility to exchange that.

<span id="page-12-0"></span>**3 Introduction**

<span id="page-12-1"></span>**3.1 Approach**

• ROS API

• DDS API

by existing solutions:

ments.

stances to communicate with.

Classic Platform)

• CommonAPI (GENIVI)

• DADDY API (Bosch)

• Zero-copy capable API with possibility to shift memory management to the mid-

Now that we have established the introduction of a new middleware API, we go into the

The following statement is the basis for basically all AUTOSAR AP specifications, but

**[ara::com](#page-9-1) only defines the API signatures and its behavior visible to the application developer. Providing an implementation of those APIs and the underlying middleware transport layer is the responsibility of the AUTOSAR AP vendor.**

For a rough parallel with the AUTOSAR Classic Platform, [ara::com](#page-9-1) can be seen as fulfilling functional requirements in the Adaptive Platform similar to those covered in the Classic Platform by the RTE APIs [\[6\]](#page-7-5) such as Rte\_Write, Rte\_Read, Rte\_Send,

Overview of Modeling elements and how they are related to each other: [SI](#page-11-1), Deployment, Actual generation dependant from provided Deployment Information (E.g. also [SI](#page-11-1) Elements that will be generated later and connection to Service Instance Manifest)

AUTOSAR Adaptive Platform methodology explains the process aspects necessary to build an Adaptive AUTOSAR system and how they relate to each other [TR\_AMETH\_- 00100]. It defines activities and work products delivered or consumed [TR\_AMETH\_-

Adaptive applications run on top of ARA layer and exchanges the information using [SI](#page-11-1)s and Ports. Important contribution for [ara::com](#page-9-1) API work performed during the Integration and Deployment step of Adaptive Methodology. It supports the generation of [SI](#page-11-1) Description ARXML file, which aggregates the [SI](#page-11-1)s and ports. [SI](#page-11-1)s for service-oriented communication defined by Events, Methods and Fields [\[](#page-26-3) [5.1\]](#page-26-3). This is done independent

Adaptive Platform supports two types of ports namely Provided and Required. [SI](#page-11-1) along with Provided port details used for the generation of the Service Skeleton class and Required port details used for the generation of Proxy classes [\[Figure](#page-49-0) [5.2\]](#page-49-0). Proxy and Skeleton classes use [ara::com](#page-9-1) API to communicate with other Adaptive Platform

Service instances are configured, notably the binding of the [SI](#page-11-1)s to a chosen transport layer, whether a specific service instance is either Provided or Required and whether

14 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

of Software components or Transport layer used for underlying communication.

dleware (DADDY)

• Data reception filtering (DDS, DADDY)

details of the API in the following chapters.

should be explicitly pointed out here again:

Rte\_Receive, Rte\_Call, Rte\_Result.

• Architecture and Design

• Adaptive Software Development

• Integration and Deployment

clusters and Adaptive Applications.

00102] and the Roles performed by OEMs and suppliers.

Major steps involved in the development of Adaptive Software are

there is a mapping to a dedicated Machine. The configurations of the service instance

Executable of an Adaptive Software are instantiated by means of the Execution Manifest. Instantiation here means to bind the executables to the context of specific processes of the operating system. Each process may start with a different start-up configuration depending on a machine mode. Further on, the Execution Manifest also

One goal of the API design was to have it as lean as possible. Meaning, that it should only provide the minimal set of functionality needed to support the service based communication paradigm consisting of the basic mechanisms: methods, events and fields.

Our definition of the notion "as lean as possible" in this context means: Essentially the API shall only deal with the functionality to handle method, field and event communica-

If we decided to provide a bit more than just that, then the reason generally was *"If solving a certain communication-related problem ABOVE our API could not be done*

Consequently, [ara::com](#page-9-1) does not provide any kind of component model or framework, which would take care of things like component life cycle, management of program flow or simply setting up [ara::com](#page-9-1) API objects according to the formal compo-

All this could be easily built on top of the basic [ara::com](#page-9-1) API and needs not be

During the design phase of the API we constantly challenged each part of our drafts, whether it would allow for efficient [IPC](#page-11-0) implementations from AP vendors, since we were aware, that you could easily break it already on the API abstraction level, making

One of the central design points was — as already stated in the introduction — to

So you will see in the later chapters, that the application developer, when using [ara:-](#page-9-1) [:com](#page-9-1) is free to chose the approach, which fits best to his application design, independent whether he implements the service consumer or service provider side of a

This allows for support of strictly real-time scheduled applications, where the application requires total control of what (amount) is done when and where unnecessary

15 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

tion on service consumer and service provider implementation side.

*efficiently, we provide the solution as part of* [ara::com](#page-9-1) *API layer."*

it hard or almost impossible to implement a well performing binding.

support polling and event-driven programming paradigms equally well.

are manifested in the Service Instance Manifest.

<span id="page-14-0"></span>**3.2 API Design Visions and Guidelines**

nent description of the respective application.

communication relation.

context switches are most critical.

standardized to support typical collaboration models.

defines Software process dependencies.

On the other hand the more relaxed event based applications, which simply want to get notified whenever the communication layer has data available for them is also fully

The decision within AUTOSAR to genuinely support C++11/C++14 for AP was a very

For enhanced usability, comfort and a breeze of elegance [ara::com](#page-9-1) API exploits C++ features like smart pointers, template functions and classes, proven concepts for asyn-

16 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

supported.

good fit for the [ara::com](#page-9-1) API design.

chronous operations and reasonable operator overloading.

Service Implementation

Service Skeleton

<span id="page-16-0"></span>**4 Fundamentals**

proach".

<span id="page-16-1"></span>**4.1 Proxy/Skeleton Architecture**

pattern and also name it accordingly.

Service Consumer Implementation

Service Proxy

are generated:

on code level.

and back.

If you've ever had contact with middleware technology from a programmer's perspective, then the approach of a Proxy/Skeleton architecture might be well known to you.

Looking at the number of middleware technologies using the Proxy/Skeleton (sometimes even called Stub/Skeleton) paradigm, it is reasonable to call it the "classic ap-

So with [ara::com](#page-9-1) we also decided to use this classical Proxy/Skeleton architectural

Service Interface Definition

generated from generated from Client Application Service Application

Middleware Transport Layer

**Figure 4.1: Proxy Skeleton Pattern**

The basic idea of this pattern is, that from a formal service definition two code artifacts

• Service Proxy: This code is - from the perspective of the service consumer, which wants to use a possibly remote service - the facade that represents this service

In an object-oriented language binding, this typically is an instance of a generated class, which provides methods for all functionalities the service provides. So the service consumer side application code interacts with this local facade, which then knows how to propagate these calls to the remote service implementation

• Service Skeleton: This code is - from the perspective of the service implementation, which provides functionalities according to the service definition - the code, which allows to connect the service implementation to the Communication Man-

17 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

agement transport layer, so that the service implementation can be contacted by

In an object-oriented language binding, this typically is an instance of a generated class. Usually the service implementation from the application developer is

So the service side application code interacts with this middleware adapter either by implementing abstract methods of the generated class or by calling methods

Further details regarding the structure of [ara::com](#page-9-1) Proxies and Skeletons are shown in section [section](#page-28-0) [5.3](#page-28-0) and [section](#page-62-1) [5.4.](#page-62-1) Regarding this design pattern in general and its

Now, that we've talked about the Proxy/Skeleton Architecture, let us continue to talk

ara::com defines four different mechanisms to communicate between a server and a

Before any of these mechanisms can be used, a service must be instantiated and the server must offer itself to the system [\(OfferService\(\)\)](#page-10-0). Then a client needs to find and connect to the service instance using the Proxy [\(FindService\(\)](#page-10-1) or [StartFindService\(\)](#page-10-2) ).

When a client application has connected to a server, it can subscribe [\(Subscribe\(\)\)](#page-10-3) to events in the service that is offered by the server, as described in figure [Figure](#page-18-1) [4.2.](#page-18-1)

When data is available for an event, the server application sends the event data to communication management middleware, that notifies all subscribing client applications. The subscribers can then fetch the event samples, using [GetNewSamples\(\),](#page-10-4) either directly or via a callback (defined by [SetReceiveHandler\(\)\)](#page-10-5) that is triggered by

18 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-17-1"></span>**4.3 ara::com Event and Trigger based communication**

connected with this generated class via a subclass relationship.

distributed service consumers.

of that generated class.

<span id="page-17-0"></span>**4.2 Means of Communication**

client

• Methods

• Events

• Fields

• Triggers

the notification.

role in middleware implementations, see [\[7\]](#page-7-6) and [\[8\]](#page-7-7).

about how to communicate between proxies and skeletons.

Triggers are used by the server to notify when a specific condition occurs. It does not transfer any data. It uses the same subscription and notification mechanisms as

<span id="page-18-1"></span>**Figure 4.2: ara::com event based communication**

With method based communication a client application calls a method that is executed on the remote server. This is shown in figure [Figure](#page-19-1) [4.3.](#page-19-1) The method may, or may not return a value to the client. If a return value is provided, the [ara::core::Future](#page-9-2) and [ara::core::Promise](#page-9-3) pattern is used to give a possibility of a non-blocking behavior for

The server can be configured for different processing modes of method invocations.

19 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• **Event-driven, concurrent** (kEvent): Incoming service method calls are pro-

<span id="page-18-0"></span>**4.4 ara::com Method based communication**

the communication. See chapter [5.3.6](#page-51-0) for details.

cessed in an event based manner.

The options are

events.

• **Event-driven, sequential** (kEventSingleThread): Same as kEvent on sin-

• **Polling** (KPoll): Incoming service method calls need to be explicitly processed

<span id="page-19-1"></span>**Figure 4.3: ara::com method based communication**

With field based communication a server can provide a value for some data that a client can access or update at any time. The functionality of a field can be viewed as a

20 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-19-0"></span>**4.5 ara::com Field based communication**

combination of event and methods:

in polling manner by calling [ProcessNextMethodCall.](#page-10-6)

gle thread basis.

• Like an event the client can subscribe to changes of the value. The client will be notified using the same notification mechanisms as for events (defined by

• Using methods, the client can retrieve the value by calling a get-operation [\(Get\(\)](#page-10-7) [\)](#page-10-7), or update the value by calling a set-operation for the field in the proxy [\(Set\(\)\)](#page-10-8).

• Defining a callback that is called when the value is updated by a client (defined

• Calling an update-method when a new value shall be published to the clients [\(](#page-11-2)

[ara::com](#page-9-1) API introduces specific data types, which are used throughout its various

• Types for async operation result management: [ara::com](#page-9-1) relies on AUTOSAR AP specific data types (see [\[3\]](#page-7-2)), which are specific versions of C++ [std::fu-](#page-9-4)

• Function wrappers: for various application side callback or handler functions to

[ara::com](#page-9-1) defines signature and expected behavior of those types, but does not provide an implementation. The idea of this approach is, that platform vendors could easily

This is obvious for collection and pointer types as one of the major jobs of an [IPC](#page-11-0) implementation has to deal with memory allocation for the data which is exchanged

Being able to provide their own implementations allows to optimize for their chosen

For most of the types [ara::com](#page-9-1) provides a default mapping to existing C++ types in ara/com/types.h. The default mapping of the types provided by [\[3\]](#page-7-2) can be found in, e.g. ara/core/future.h or ara/core/promise.h. This default mapping decision could be

The default mapping provided by [ara::com](#page-9-1) even has a real benefit for a product vendor, who wants to implement its own variant: He can validate the functional behavior

21 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

of his own implementation against the implementation of the default mapping.

On the server side, the field is handled in the skeleton implementation by

interfaces. They can roughly be divided into the following classes:

come up with their own optimized implementation of those types.

• Pointer types: for pointers to data transmitted via middleware

• Collection types: for collections of data transmitted via middleware.

[SetReceiveHandler\(\)\)](#page-10-5).

by [RegisterSetHandler\(\)\)](#page-10-9).

<span id="page-20-0"></span>**4.6 Data Type Abstractions**

[ture](#page-9-4)/[std::promise](#page-9-5)

between middleware users.

reused by an AP product vendor.

memory model.

be called by the middleware

[Update\(\)\)](#page-11-2).

<span id="page-21-0"></span>**4.7 Error Handling**

ara::Core::ErrorCode.

section [subsection](#page-72-0) [5.4.6.](#page-72-0)

<span id="page-21-1"></span>**4.8 Service Connection Approach**

specific instance of a service is created.

*string<256>* as service\_instance\_name.

<sup>4</sup> static ara::core::Result<InstanceIdentifier>

<sup>1</sup> class InstanceIdentifier {

<span id="page-21-2"></span>**4.8.1 Instance Identifiers and Instance Specifiers**

of [ara::com](#page-9-1) proxies and skeletons in upcoming chapters.

cation developer.

identifier.

[com](#page-9-1):

3

<sup>2</sup> public:

[ara::com](#page-9-1) API follows the concepts of error handling described in chapter "Error handling" in [\[3\]](#page-7-2). Recoverable [Error](#page-9-6)s will be returned via an ara::Core::ErrorCode embedded into a [ara::core::Result](#page-9-7), which either holds a valid return value or the

For each function in the [ara::com](#page-9-1) API a set of predefined ara::Core::Error-Codes from the error domain [ara::com::ComErrorDomain](#page-9-8), (or from [ara::com:-](#page-9-9) [:e2e::E2EErrorDomain](#page-9-9) for E2E checks) are defined. These errors should be handled by the application that is using the API. Besides these a stack vendor may also

Application Errors within [ara::com](#page-9-1) API can only occur in the context of a call of a [SI](#page-11-1) method and is therefore fully covered in subsection [subsection](#page-51-0) [5.3.6](#page-51-0) and sub-

Exceptions in the [ara::com](#page-9-1) API are only used in case of [Violation](#page-9-10)s or [Corrup](#page-9-11)[tion](#page-9-11)s. These are non-recoverable and should normally not be handled by the appli-

Instance identifiers, which get used at proxy and as well at skeleton side, are such a central concept, that their explanation is drawn here — before the detailed description

Instance identifiers are used within [ara::com](#page-9-1), on client/proxy side, when a specific instance of a service shall be searched for or — at the server/skeleton side — when a

At [ara::com](#page-9-1) API level the instance identifier is generally a technical binding specific

Therefore the concrete content/structure of which such an instance identifier consists, is totally technology specific: So f.i. SOME/IP is using 16 bit unsigned integer identifiers to distinguish different instances of the same service type, while DDS (DDS-RPC) uses

Independant of the binding technology the abstract facade of any concrete instance identifier shall apply to this signature at [ara::com](#page-9-1) API level in namespace [ara::-](#page-9-1)

22 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

define additional error codes, that might need to be handles as well.

<sup>5</sup> Create(StringView serializedFormat) noexcept;

<sup>10</sup> bool operator==(const InstanceIdentifier& other) const; <sup>11</sup> bool operator<(const InstanceIdentifier& other) const;

<sup>12</sup> InstanceIdentifier& operator=(const InstanceIdentifier& other);

**Listing 4.1: InstanceIdentifier class**

As you can see the instance identifier interface [ara::com::InstanceIdentifier](#page-9-12) provides a [ctor](#page-9-13) taking a string, which means it can be constructed from a string representation. It also provides a ToString() method, which allows to get a stringified

This pair of [ctor](#page-9-13) taking a string representation and the possibility to write out the string representation makes the [ara::com::InstanceIdentifier](#page-9-12) "serializable". This allows it to be transferred, persisted, later re-used, ... (more on potential use

Introspection into this string (trying to interpret the content) makes no sense for the user of [ara::com](#page-9-1). As mentioned: The content will be highly middleware product/binding

Since it is a core feature, that the technical binding used by an [ara::com](#page-9-1) based application is defined/specified by the integrator during deployment any expectations from an [ara::com](#page-9-1) software developer regarding its content/structure are typically invalid. Logging it/tracing it out to a log channel might be helpful for debug analysis however.

Then, where does the software-developer get such a highly binding specific [ara::-](#page-9-12)

The answer is: By an [ara::com](#page-9-1) provided functionality, which translates a logical local name used typically by the software developer in his realm into the technology/binding specific [ara::com::InstanceIdentifier](#page-9-12). This indirection masters both chal-

• developer using [ara::com](#page-9-1) does not need to know anything about bindings and

The local name from which the [ara::com::InstanceIdentifier](#page-9-12) is constructed comes basically from the AUTOSAR meta-model, describing your software component

The requirement for this local name — we will call it "instance specifier" from now on

23 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

— is, that it is unambiguous within an executable. It has basically the form:

<context 0>/<context 1>/.../<context N>/<port name>

[com::InstanceIdentifier](#page-9-12) to be used in [ara::com](#page-9-1) API calls?

• Integrators can adapt bindings in deployments

representation of the technology specific [ara::com::InstanceIdentifier](#page-9-12).

<sup>8</sup> (ara::core::StringView serializedFormat); <sup>9</sup> ara::core::StringView ToString() const;

<sup>7</sup> explicit InstanceIdentifier

6

<sup>13</sup> };

cases later).

specific!

lenges:

model.

their specifics

The C++ representation of such an "instance specifier" is the class [ara::core::In](#page-9-14)[stanceSpecifier](#page-9-14). Structurally it looks similar to the [ara::com::InstanceIden-](#page-9-12)

<sup>6</sup> static Result<InstanceSpecifier> Create(StringView metaModelIdentifier);

**Listing 4.2: InstanceSpecifier class**

If the unambiguousness is ensured, the integrator/deployer can assign a dedicated technical binding with its specific instance IDs to those "instance specifier" via a "manifest file", which is specifically used for a distinct instantiation/execution of the exe-

This explicitly allows, to start the same executable N times, each time with a different manifest, which maps the same [ara::core::InstanceSpecifier](#page-9-14) differently.

Details about the [ara::com](#page-9-1) relation to the meta-model and the nature of nested con-

The API [ara::com](#page-9-1) provides the following function, to do the translation from the [ara::core::InstanceSpecifier](#page-9-14) (local name in the software developers realm)

24 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>4</sup> // ctor to build specifier from AUTOSAR short name identifier

<sup>7</sup> explicit InstanceSpecifier(StringView metaModelIdentifier);

<sup>10</sup> InstanceSpecifier& operator=(const InstanceSpecifier& other); <sup>11</sup> InstanceSpecifier& operator=(InstanceSpecifier&& other);

<sup>14</sup> bool operator==(const InstanceSpecifier& other) const noexcept;

<sup>16</sup> bool operator!=(const InstanceSpecifier& other) const noexcept;

<sup>18</sup> bool operator<(const InstanceSpecifier& other) const noexcept;

<sup>5</sup> // with '/' as separator between package names

<sup>8</sup> InstanceSpecifier(const InstanceSpecifier& other); <sup>9</sup> InstanceSpecifier(InstanceSpecifier&& other) noexcept;

<sup>15</sup> bool operator==(StringView other) const noexcept;

<sup>17</sup> bool operator!=(StringView other) const noexcept;

[tifier](#page-9-12):

<sup>3</sup> public:

<sup>2</sup> {

<sup>19</sup> };

cutable.

<span id="page-23-0"></span><sup>1</sup> class InstanceSpecifier final

<sup>12</sup> ~InstanceSpecifier() noexcept;

<sup>13</sup> StringView ToString() const noexcept;

texts can be read more detailed in [section](#page-135-0) [7.4.](#page-135-0)

to the technical [ara::com::InstanceIdentifier](#page-9-12):

<sup>4</sup> ara::core::Result<ara::com::InstanceIdentifierContainer> ResolveInstanceIDs

**Listing 4.3: InstanceSpecifier Resolution**

Why this API does return an [ara::com::InstanceIdentifierContainer](#page-9-15), which represents a collection of [ara::com::InstanceIdentifier](#page-9-12) is in need of explanation: AUTOSAR supports, that the integrator may configure multiple technical bindings

This feature is called multi-binding and referred to at different parts in this document

Using multi-binding on the skeleton/server side is a common use case, since it simply

Contrary using multi-binding on the proxy/client side is a rather exotic one. E.g. it could be used to support some fail-over approaches (if binding A does not work, fall back on

• empty list: The integrator failed to provide a mapping for the abstract identifier.

• list with one element: The common case. Mapping to one concrete instance id of

• list with more than one element: Mapping to multiple technical instances with

Technically the middleware implementation of [ResolveInstanceIDs\(\)d](#page-10-10)oes a lookup of the [ara::core::InstanceSpecifier](#page-9-14) from the service instance manifest

Therefore the [ara::core::InstanceSpecifier](#page-9-14) must be unambiguous within the

According to the previous explanations, the impression may have arisen that a software developer always has to resolve [ara::core::InstanceSpecifier](#page-9-14) to [ara:-](#page-9-12) [:com::InstanceIdentifier](#page-9-12) manually (by a call to [ResolveInstanceIDs\(\)\)](#page-10-10) first, be-

25 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-24-0"></span>**4.8.2 When to use InstanceIdentifier versus InstanceSpecifier**

fore using [ara::com](#page-9-1) APIs, which need instance identifier information.

allows different clients to use their preferred binding, when contacting the server.

behind one abstract identifier visible to the software component developer.

(ara::core::InstanceSpecifier modelName);

(you find a more detailed explanation in [section](#page-129-0) [7.3\)](#page-129-0).

This most likely is a configuration error.

one concrete technical binding.

bundled within the process.

possibly multiple technical bindings.

bundled service instance manifest.

So the possible returns for a call of [ResolveInstanceIDs\(\)](#page-10-10) are:

<span id="page-24-1"></span><sup>1</sup> namespace ara { <sup>2</sup> namespace com { <sup>3</sup> namespace runtime {

binding B).

<sup>5</sup> } <sup>6</sup> } <sup>7</sup> }

This would be indeed a bit awkward as we already mentioned, that the "typical" approach for a software developer, which implements an Adaptive AUTOSAR SWC, is to use abstract "instance specifiers" from the realm of the software component model.

As you will see in the upcoming chapters, which detail the APIs on the proxy and skeleton side, [ara::com](#page-9-1) provides typically function overloads, which either take [ara::](#page-9-12) [com::InstanceIdentifier](#page-9-12) OR [ara::core::InstanceSpecifier](#page-9-14), freeing the developer in the most common use cases, where he simply uses [ara::core::In-](#page-9-14)

This means, that the direct use of [ara::com::InstanceIdentifier](#page-9-12) and manual resolution of [ara::core::InstanceSpecifier](#page-9-14) is intended more for power users with rather specific/exotic use cases. Some examples will be given in the chapters, where the corresponding [ara::com](#page-9-1) API overrides at proxy/skeleton side are dis-

The fundamental difference between the two variants is this: An [ara::com::In](#page-9-12)[stanceIdentifier](#page-9-12) can be exchanged more easily between Adaptive Application-

As they already exactly contain all the technology specific information and do not need any further resolution via content of a service instance manifest such a serialized [ara::com::InstanceIdentifier](#page-9-12) can be reconstructed within a different process and be used as long as his process has access to the same binding technol-

As discussed before the [ara::com::InstanceIdentifier](#page-9-12) should only be used for "power users" since its format is stack vendor dependent and it contains technology binding information. The transfer or the storage of an [ara::com::InstanceIden](#page-9-12)[tifier](#page-9-12) may be very risky, therefore. As the transfer binding may not exist anymore after the transfer or re-storing or the [ara::com::InstanceIdentifier](#page-9-12) of stack

26 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

vendor A may be interpreted by an application using the stack of vendor B.

[stanceSpecifier](#page-9-14) from explicitly calling [ResolveInstanceIDs\(\).](#page-10-10)

ogy the [ara::com::InstanceIdentifier](#page-9-12) is based upon.

<span id="page-25-0"></span>**4.8.2.1 Transfer of an InstanceIdentifier**

cussed.

s/processes!

<span id="page-26-0"></span>**5 Detailed API description**

[ara::com](#page-9-1) provides an API that supports the AUTOSAR service model. The services

• **Methods**: Execute a function in the Service Application which can also return a

• **Events**: The Service Application sends an event (may also include a value) when specific conditions occur (e.g. Brake event). A Client Application can subscribe

• **Fields**: Have a value at any time, like a status value. Can be read using Get or modified using Set (e.g. UpdateRate field). A Client Application can be notified

• **Triggers**: The Service Application sends a trigger when specific conditions occur.

As described in [section](#page-16-1) [4.1,](#page-16-1) Client and Service Application communicate with each other and therefore the API supports methods, events and fields in both sides. This means that the API defines interfaces for sending and receiving events, provides and calls service methods, register handlers for field setters and getters amongst others.

The [ara::com](#page-9-1) API also defines ctors/dtors to create and destroy instances for Proxy

Finally, the [ara::com](#page-9-1) API also provides methods to offer / find services and subscribe

The following subchapters will guide through the different API elements, which [ara::](#page-9-1) [com](#page-9-1) defines. Since we will give code examples for various artifacts and provide sample code how to use those APIs from a developer perspective, it is a good idea to have

So we will use a virtual service (interface) called "RadarService". The following is a kind of a semi-formal description, which should give you an impression of what this "RadarService" provides/does and might be easier to read than a formal AUTOSAR

27 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-26-1"></span>**5.1 High Level API Structure**

have methods, events, fields and triggers.

value (e.g. Calibrate method).

when a Field value changes.

A Client Application can subscribe to triggers.

to events.

and Skeleton classes.

/ unsubscribe to events.

<span id="page-26-2"></span>**5.2 API Elements**

some uniformity in our examples.

ARXML service description:

 type RadarObjects { active : bool objects : array { elementtype: uint8

<sup>2</sup> // types used within service

<span id="page-26-3"></span><sup>1</sup> RadarService {

size: variable

// events provided by service

// fields provided by service

error CalibrationFailed {

failureText : string

error InvalidConfigString {

 invalidConfig : string currentValidConfig : string

// methods provided by service

 type Position { x: uint32 y: uint32 z: uint32

 event BrakeEvent { type:RadarObjects

 field UpdateRate { type:uint32 get: true set: true

 errorCode : 1 errorContext {

 errorCode : 2 errorContext {

 method Calibrate { param configuration {

 type: string direction: in

 param result { type: bool direction: out

method Adjust {

type: Position

 CalibrationFailed InvalidConfigString

param target\_position {

28 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

 } } 

 } 

 } 

 } 

 } } 

 } } 

}

}

 } } 

raises {

<sup>63</sup> direction: in

<sup>65</sup> param success { <sup>66</sup> type: bool <sup>67</sup> direction: out

<sup>70</sup> type: Position <sup>71</sup> direction: out

"InvalidConfigString".

<span id="page-28-0"></span>**5.3 Proxy Class**

ing this interface.

tive AUTOSAR SWCs.

<sup>69</sup> param effective\_position {

<sup>75</sup> oneway method LogCurrentState {}

calls and finally it provides three methods.

the final (maybe deviating) effective position.

**Listing 5.1: RadarService Definition**

So the example service RadarService provides an event "BrakeEvent", which consists of a structure containing a flag and a variable length array of uint8 (as extra pay-

Then it provides a field "UpdateRate", which is of uint32 type and supports get and set

Method "Adjust", to position the radar, which contains a target position as in-parameter and two out-parameters. One to signal the success of the positioning and one to report

The method "Calibrate" to calibrate the radar, getting an configuration string as inparameter and returning a success indicator as out-parameter. This method may raise two different application errors, in case the calibration failed: "CalibrationFailed" and

The method "LogCurrentState" is a one way method, which means, that no feedback is returned to the caller, if the method is executed at all and with which outcome. It instructs the service RadarService to output its current state into its local log files.

The Proxy class is generated from the [SI](#page-11-1) description of the AUTOSAR meta model.

[ara::com](#page-9-1) does standardize the interface of the generated Proxy class.The toolchain of an AP product vendor will generate a Proxy implementation class exactly implement-

Note: Since the interfaces the Proxy class has to provide are defined by [ara::com](#page-9-1), a generic (product independent) generator could generate an abstract class or a mock class against which the application developer could implement his service consumer application. This perfectly suits the platform vendor independent development of Adap-

29 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>64</sup> }

<sup>68</sup> }

<sup>72</sup> } <sup>73</sup> } 74

load).

<sup>76</sup> }

[ara::com](#page-9-1) expects proxy related artifacts inside a namespace "proxy". This namespace is typically included in a namespace hierarchy deduced from the service defini-

tion and its context.

<span id="page-29-0"></span>**5.3.1 Proxy Class API's**

• [StartFindService\(\)](#page-10-2)

• [StopFindService\(\)](#page-10-11)

• [GetSubscriptionState\(\)](#page-10-13)

• [GetNewSamples\(\)](#page-10-4)

• [GetFreeSampleCount\(\)](#page-10-16)

• [UnsetReceiveHandler\(\)](#page-10-17)

• [ResolveInstanceIDs\(\)](#page-10-10)

• [SetReceiveHandler\(\)](#page-10-5)

• GetResult()

• [Field::Get\(\)](#page-10-7)

• [Field::Set\(\)](#page-10-8)

<sup>2</sup> public: <sup>3</sup> /\*\*

<sup>7</sup> \* a proxy.

the

<sup>5</sup> \*

<sup>8</sup> \*

<sup>12</sup> \*/

<span id="page-29-2"></span><sup>1</sup> class RadarServiceProxy {

• [SetSubscriptionStateChangeHandler\(\)](#page-10-14)

<span id="page-29-1"></span>**5.3.2 RadarService Proxy Class Example**

<sup>9</sup> \* This information shall be hidden.

<sup>4</sup> \* \brief Implementation is platform vendor specific

<sup>6</sup> \* A HandleType must contain the information that is needed to create

<sup>10</sup> \* Since the platform vendor is responsible for creation of handles,

<sup>11</sup> \* ctor signature is not given as it is not of interest to the user.

30 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• [UnsetSubscriptionStateChangeHandler\(\)](#page-10-15)

• [FindService\(\)](#page-10-1)

• [Subscribe\(\)](#page-10-3)

• [Unsubscribe\(\)](#page-10-12)

class HandleType {

\* \param other

\* \return bool

\* the same service instance.

\* is internally available in ProxyClass.

\* and call the handler on any change.

ara::com::InstanceIdentifier instanceId);

\* \param instanceSpec instance specifier

ara::core::InstanceSpecifier instanceSpec);

\* is a "one-shot" find request, which is:

\* Method to stop finding service request (see above)

\* by T shall be searched/found.

\* \brief Two ServiceHandles are considered equal if they represent

\* StartFindService does not need an explicit version parameter as this

\* \param handler this handler gets called any time the service

\* \param instanceId which instance of the service type defined

 \* \return a handle for this search/find request, which shall \* be used to stop the availability monitoring and related \* firing of the given handler. (\see StopFindService())

 \* This is an overload of the StartFindService method using an \* instance specifier, which gets resolved via service instance

 static ara::core::Result<ara::com::FindServiceHandle> StartFindService( ara::com::FindServiceHandler<RadarServiceProxy::HandleType> handler,

static ara::core::Result<ara::com::FindServiceHandle> StartFindService

ara::com::FindServiceHandler<RadarServiceProxy::HandleType> handler,

static void StopFindService(ara::com::FindServiceHandle handle);

\* Opposed to StartFindService(handler, instance) this version

\* - synchronous, i.e. it returns after the find has been done

31 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

 inline bool operator==(const HandleType &other) const; const ara::com::InstanceIdentifier &GetInstanceId() const;

\* That means only compatible services are returned.

\* availability of the services matching the given

 \* instance criteria changes. If you use this variant of \* FindService, the Communication Management has to \* continuously monitor the availability of the services

/\*\*

\*

\*

\*/

};

/\*\*

\*

\*

\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

(

\* manifest.

 \* and a result list of matching service instances is \* available. (list may be empty, if no matching service

 \* - does reflect the availability at the time of the method \* call. No further (background) checks of availability are

\* \param instanceId which instance of the service type defined

static ara::core::Result<ara::com::ServiceHandleContainer

FindService(ara::com::InstanceIdentifier instanceId);

\* This is an overload of the FindService method using an

static ara::core::Result<ara::com::ServiceHandleContainer

\* \brief The proxy can only be created using a specific

\* This handle can be a known value which is defined at

\* \param handle The identification of the service the

RadarServiceProxy(RadarServiceProxy &other) = delete;

RadarServiceProxy& operator=(const RadarServiceProxy &other) = delete;

32 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

FindService(ara::core::InstanceSpecifier instanceSpec);

\* instance specifier, which gets resolved via service instance

\* instances currently exist)

\* by T shall be searched/found.

<RadarServiceProxy::HandleType>>

<RadarServiceProxy::HandleType>>

\* handle which identifies a service.

\* ProxyClass::FindService method.

\* proxy should represent.

\* deployment or it can be obtained using the

explicit RadarServiceProxy(HandleType &handle);

\* proxy instances are not copy constructible.

\* proxy instances are not copy assignable

\* \brief Public member for the BrakeEvent

\* \brief Public Field for UpdateRate

events::BrakeEvent BrakeEvent;

fields::UpdateRate UpdateRate;

\* done.

\*

 \* \*/

/\*\*

\*/

/\*\*

\*

\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

\* manifest.

124

129

134

<sup>125</sup> /\*\*

<sup>127</sup> \*/

<sup>130</sup> /\*\*

<sup>132</sup> \*/

<sup>135</sup> /\*\*

<sup>137</sup> \*/

<sup>139</sup> };

<sup>126</sup> \* \brief Public member for the Calibrate method

<sup>131</sup> \* \brief Public member for the Adjust method

<sup>138</sup> methods::LogCurrentState LogCurrentState;

<span id="page-32-0"></span>**5.3.3 Constructor and Handle Concept**

to communicate with a possibly remote service.

*handle and how to create it/where to get it from?"*

binding implementation is able to contact the service.

plementation/technical transport layer!

service instances, which returns such handles.

really backed by an existing service instance.

Management independent.

<sup>136</sup> \* \brief Public member for the LogCurrentState fire-and-forget method

**Listing 5.2: RadarService Proxy**

As you can see in the Listing [5.2](#page-29-2) [ara::com](#page-9-1) prescribes the Proxy class to provide a constructor. This means, that the developer is responsible for creating a proxy instance

The [ctor](#page-9-13) takes a parameter of type RadarServiceProxy::HandleType — an inner class of the generated proxy class. Probably the immediate question then is: *"What is this*

What it is, should be straightforward: After the call to the [ctor](#page-9-13) you have a proxy instance, which allows you to communicate with the service, therefore the handle has to contain the needed addressing information, so that the Communication Management

What exactly this address information contains is totally dependent on the binding im-

That already partly answers the question *"how to create/where to get it"*: Really creating is not possible for an application developer as he is — according to AUTOSAR core concepts — implementing his application AP product and therefore Communication

The solution is, that [ara::com](#page-9-1) provides the application developer with an API to find

This part of the API is described in detail here: [subsection](#page-33-0) [5.3.4.](#page-33-0) The co-benefit from this approach — that proxy instances can only be created from handles, which are the result of a "FindService" API — is, that you are only able to create proxies, which are

So the question which probably might come up here: Why this indirection, that an application developer first has to call some [ara::com](#page-9-1) provided functionality, to get a

33 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>128</sup> methods::Calibrate Calibrate;

<sup>133</sup> methods::Adjust Adjust;

handle, which I then have to use in a [ctor](#page-9-13) call? [ara::com](#page-9-1) could have given back

The reason for that could be better understood, after reading how [ara::com](#page-9-1) handles the access to events [\(subsection](#page-37-0) [5.3.5\)](#page-37-0). But what is sufficient to say at this point is,

And because of this there are use cases, where the application developer wants to use

So if you just accept, that there are such cases, the decision for this indirection via handles becomes clear: [ara::com](#page-9-1) cannot know, whether an application developer wants always the same proxy instance (explicitly sharing state) or always a new instance each time he triggers some "FindService" functionality, which returns a proxy for exactly the

So by providing this indirection/decoupling the decision is in the hands of the [ara::-](#page-9-1)

Instances of the Proxy class on the other hand are neither copy constructible nor copy assignable! This is an explicit design decision, which complements the idea of forcing

The instances of a proxy class might be very resource intensive because of owning event/field caches, registered handlers, complex state,... and so on. Thus, when allowing copy construction/copy assignment, there is a risk that such copies are done

So — in a nutshell — forcing the user to go the route via [HandleType](#page-10-18) for Proxy creation

The Proxy class provides class (static) methods to find service instances, which are

Since the availability of service instances is dynamic by nature, as they have a life cycle, [ara::com](#page-9-1) provides two different ways to do a "FindService" for convenience in

• [StartFindService](#page-10-2) is a class method, which starts a continuous "FindService" activity in the background, which notifies the caller via a given callback anytime the

• [FindService](#page-10-1) is a one-off call, which returns available instances at the point in time

Both of those methods come in two different overrides, depending on the instance

34 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

shall sensitize him, that this decision shall be well thought out.

availability of instances of the service changes.

identifier approach taken (see [subsection](#page-21-2) [4.8.1\)](#page-21-2):

directly a proxy instance instead of a handle from "FindService" functionality.

different instances of a proxy, all "connected" to the same service instance.

that a proxy instance contains certain state.

same service instance.

the construction via [HandleType.](#page-10-18)

<span id="page-33-0"></span>**5.3.4 Finding Services**

of the call.

compatible with the Proxy class.

[com](#page-9-1) user.

unintended.

general:

• one taking an [ara::com::InstanceIdentifier](#page-9-12)

• one taking an [ara::core::InstanceSpecifier](#page-9-14)

matching service instance is currently available.

handler function with the following signature:

instances, which might be also an empty handle list.

care for serializing calls to the user provided handler function.

deployment.

via call to [StopFindService.](#page-10-11)

>, FindServiceHandle)>;

this initial service availability.

[Service](#page-10-11) within the user provided handler.

requirements of the C++ programming language.

from which you then create your proxy instance.

<span id="page-34-0"></span>**5.3.4.1 Auto Update Proxy instance**

Note that only technical bindings will be used for finding/searching, which are configured for the corresponding [SI](#page-11-1) within the service instance manifest in the form of a [SI](#page-11-1)

The synchronous one-off variant [FindService](#page-10-1) returns a container of handles (see [sub](#page-32-0)[section](#page-32-0) [5.3.3\)](#page-32-0) for the matching service instances, which might also be empty, if no

Opposed to that, the [StartFindService](#page-10-2) returns a [FindServiceHandle,](#page-10-19) which can be used to stop the ongoing background activity of monitoring service instance availability

The first (and specific for this variant) parameter to [StartFindService](#page-10-2) is a user provided

Any time the binding detects, that the availability of service instances matching the given instance criteria in the call to [StartFindService](#page-10-2) has changed, it will call the user provided handler with an updated list of handles of the now available service instances.

Right after being called, [StartFindService](#page-10-2) behaves similar to [FindService](#page-10-1) in the sense, that it will fire the user provided handler function with the currently available service

After that initial callback, it will call the provided handler again in case of changes of

*Note*, that it is explicitly allowed, that the [ara::com](#page-9-1) user/developer does call [StopFind-](#page-10-11)

For this purpose, the handler explicitly gets the [FindServiceHandle](#page-10-19) argument. The handler needs not to be re-entrant. This means, that the binding implementer has to

*Note*, that ServiceHandleContainer can be implemented as an allocating or nonallocating container, when used either as a return value of [FindService](#page-10-1) or as a parameter to [FindServiceHandler,](#page-10-20) as long as it fulfils general and sequence container

Regardless whether you use the one-off [FindService](#page-10-1) or the [StartFindService](#page-10-2) variant, in both cases you get a handle identifying the — possibly remote — service instance,

35 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>1</sup> using FindServiceHandler = std::function<void(ServiceHandleContainer<T

But what happens if the service instance goes down and later comes up again e.g. due to some life cycle state changes? Can the existing proxy instance at the service consumer side still be re-used later, when the service instance gets available again?

The good news is: The [ara::com](#page-9-1) design team decided to require this re-use possibility from the binding implementation as it eases the typical task of implementing service

In the service based communication universe it is expected, that during the life time of the entire system (e.g. vehicle) service provider and consumer instances are starting

To deal with that, there is the service discovery infrastructure, where the life cycle of service providers and consumers is monitored in terms of service offerings and service

If a service consumer application has instantiated a service proxy instance from a handle returned from some of the Find Service variants, the sequence which might

callMethod : success

callMethod : failed

<span id="page-35-0"></span>callMethod : success

**Figure 5.1: Auto Updating of Proxy Instance**

• **T0**: The service consumer may successfully call a service method of that proxy (and [GetSubscriptionState\(\)](#page-10-13) on subscribed events will return kSubscribed ac-

• **T1**: The service instance goes down, correctly notified via service discovery.

36 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Auto Update Proxy Instance

Service Instance

Service Instance

down

Service Instance

Service Instance

down

Service Instance

up

up

up

up and going down again due to their own life cycle concepts frequently.

consumers.

(re)subscriptions!

possibly occur is shown in the figure below.

ara::com App

T0

T1

T2

T3

T4

Explanation of figure [5.1:](#page-35-0)

cording to [5.3.5.2\)](#page-41-0).

ara::com App

ara::com App

ara::com App

ara::com App

Proxy

Proxy

Proxy

Proxy

Proxy

• **T2**: A call of a service method on that proxy will lead to a kServiceNotAvailable error, since the targeted service instance of the call does not exist anymore. Correspondingly [GetSubscriptionState\(\)](#page-10-13) on any subscribed event will return kSubscriptionPending (see also [5.3.5.2\)](#page-41-0) at this point even if the event

• **T3**: The service instance comes up again, notified via service discovery infrastructure. The Communication Management at the proxy side will be notified and will silently update the proxy object instance with a possibly changed transport layer addressing information. This is illustrated in the figure with transport layer

• **T4**: Consequently service method calls on that proxy instance will succeed again and [GetSubscriptionState\(\)](#page-10-13) on events which the service consumer had sub-

This convenience behavior of a proxy instance saves the implementer of a service

• polling via [GetSubscriptionState\(\)](#page-10-13) on events, which indicates that service in-

• registering a [FindServiceHandler,](#page-10-20) which gets called in case service instance gets

and then to recreate a proxy instance from the new handle (and redo needed event

37 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

has been successfully subscribed (kSubscribed) before.

part of the proxy, which changed the color from blue to rose.

scribed before, will return kSubscribed again.

• re-triggering a one-off [FindService](#page-10-1) to get a new handle.

consumer from either:

subscribe calls).

or:

stance has gone down

down or up with a new handle.

*Note*, in case you have registered a [FindServiceHandler,](#page-10-20) then the binding implementation must assure, that it does the "auto updating" of existing proxy instances **before**

The reason for this is: It shall be supported, that the application developer can interact successfully with an existing proxy instance within the [FindServiceHandler,](#page-10-20) when the handle of the proxy instance is given in the call, signaling, that the service instance is

RadarServiceProxy::HandleType> curHandles, FindServiceHandle handle) {

**Listing 5.3: Access to proxy instance within FindService handler**

For each event the remote service provides, the proxy class contains a member of a event specific wrapper class. In our example the member has the name BrakeEvent

As you see in [5.2](#page-29-2) all the event classes needed for the proxy class are generated inside a specific namespace events, which is contained inside the proxy namespace.

The member in the proxy is used to access events/event data, which are sent by the service instance our proxy is connected to. Let's have a look at the generated event

38 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

it calls the registered [FindServiceHandler!](#page-10-20)

This expectation is shown in the following code snippet:

<sup>7</sup> void radarServiceAvailabilityHandler(ServiceHandleContainer<

<sup>8</sup> for (RadarServiceProxy::HandleType handle : curHandles) { <sup>9</sup> if (handle.GetInstanceId() == myRadarProxy->GetHandle().

<sup>11</sup> \* This call on the proxy instance shall NOT lead to an

<sup>12</sup> \* regarding service instance not reachable, since proxy

<sup>13</sup> \* should be already auto updated at this point in time.

<sup>15</sup> ara::core::Future<Calibrate::Output> out =

<sup>16</sup> myRadarProxy->Calibrate("test");

<sup>18</sup> // ... do something with out.

and is of type events::BrakeEvent.

<sup>2</sup> \* Reference to radar instance, we work with,

<sup>3</sup> \* initialized during startup

GetInstanceId()) {

<sup>10</sup> /\*\*

exception,

instance

<sup>14</sup> \*/

<span id="page-37-0"></span>**5.3.5 Events**

class for our example:

<sup>1</sup> class BrakeEvent {

<sup>19</sup> } <sup>20</sup> } <sup>21</sup> }

<sup>5</sup> RadarServiceProxy \*myRadarProxy;

up again.

<sup>1</sup> /\*\*

<sup>4</sup> \*/

6

17

/\*\*

\*/

/\*\*

\*

. \*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*

void Unsubscribe();

\* \brief Shortcut for the events data type.

\* until \see Unsubscribe() is called explicitly.

\* then called after subscription was successful.

\* \brief Query current subscription state.

\* \brief Unsubscribe from the service.

size\_t GetFreeSampleCount() const noexcept;

\* implementation to use event style mode.

\* \return Current state of the subscription.

ara::core::Result<void> Subscribe(size\_t maxSampleCount);

ara::com::SubscriptionState GetSubscriptionState() const;

\* \brief Get the number of currently free/available sample slots.

\* already exceeds the max number given in Subscribe().

\* Setting a receive handler signals the Communication Management

 \* I.e. the registered handler gets called asynchronously by the \* Communication Management as soon as new event data arrives for \* that event. If the user wants to have strict polling behavior, \* where no handler is called, NO handler should be registered.

 \* Communication Management implementation has to serialize calls \* to the handler: Handler gets called once by the MW, when new

39 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* Handler may be overwritten anytime during runtime.

\* Provided Handler needs not to be re-entrant since the

 \* \return number from 0 - N (N = count given in call to Subscribe()) \* or an ErrorCode in case of number of currently held samples

\* \brief The application expects the CM to subscribe the event.

\* The Communication Management shall try to subscribe and resubscribe

\* The error handling shall be kept within the Communication Management

 \* The function returns immediately. If the user wants to get notified, \* when subscription has succeeded, he needs to register a handler \* via \see SetSubscriptionStateChangeHandler(). This handler gets

\* \param maxSampleCount maximum number of samples, which can be held.

using SampleType = RadarObjects;

\* events arrived since the last call to GetNewSamples().

\* Remove handler set by SetReceiveHandler()

ara::core::Result<void> UnsetReceiveHandler();

\* Handler may be overwritten during runtime.

void UnsetSubscriptionStateChangeHandler();

\* When application calls GetNewSamples() again in the context of the

ara::core::Result<void> SetReceiveHandler(ara::com::EventReceiveHandler

 \* receive handler, MW must - in case new events arrived in the \* meantime - defer next call to receive handler until after \* the previous call to receive handler has been completed.

 \* Setting a subscription state change handler, which shall get \* called by the Communication Management implementation as soon

\* Communication Management implementation will serialize calls

\* as the subscription state of this event has changed.

 \* to the registered handler. If multiple changes of the \* subscription state take place during the runtime of a \* previous call to a handler, the Communication Management \* aggregates all changes to one call with the last/effective

 ara::core::Result<void> SetSubscriptionStateChangeHandler( ara::com::SubscriptionStateChangeHandler handler);

\* Remove handler set by SetSubscriptionStateChangeHandler()

\* buffers and provide it in callbacks to the given callable f.

\* upper bound of samples to be fetched from middleware buffers.

\* Default value means "no restriction", i.e. all newly arrived samples

40 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* \brief Get new data from the Communication Management

 \* \pre BrakeEvent::Subscribe has been called before \* (and not be withdrawn by BrakeEvent::Unsubscribe)

\* callback, which shall be called with new sample.

 \* This callable has to fulfill signature \* void(ara::com::SamplePtr<SampleType const>)

\*

\*/

/\*\*

\*/

/\*\*

\*

\*

\*/

/\*\*

\*/

/\*\*

\*

\*

\*

\*

 \* \param f \* \parblock

\* \parblockend

\* \parblock

\* \param maxNumberOfSamples

\* state.

handler);

<sup>112</sup> \* are fetched as long as there are free sample slots.

<sup>115</sup> \* \return Result, which contains the number of samples,

to the concrete type, which is then used throughout the interface.

<sup>116</sup> \* which have been fetched and presented to user via calls to f or an <sup>117</sup> \* ErrorCode in case of error (e.g. precondition not fullfilled)

<sup>122</sup> size\_t maxNumberOfSamples = std::numeric\_limits<size\_t>::max());

**Listing 5.4: Proxy side BrakeEvent Class**

The data type of the event data in our example event is RadarObjects (see [5.1\)](#page-26-3). The first you encounter is the using-directive which assigns the generic name SampleType

The mere fact, that there exists a member of the event wrapper class inside the proxy instance does not mean, that the user gets instant access to events raised/sent out by

First you have to "subscribe" for the event, in order to tell the Communication Manage-

For that purpose the event wrapper class of [ara::com](#page-9-1) provides the method

<sup>2</sup> \* \brief The application expects the CM to subscribe the event.

<sup>8</sup> ara::core::Result<void> Subscribe(size\_t maxSampleCount);

event wrapper instance with the given maxSampleCount.

How that works in detail is described in [subsubsection](#page-44-0) [5.3.5.3\)](#page-44-0).

<sup>6</sup> \* \param maxSampleCount maximum number of samples, which can be held.

This method expects a parameter maxSampleCount, which basically informs Communication Management implementation, how many event samples the application intends to hold at maximum. Therefore — with calling this method, you not only tell the Communication Management, that you now are interested in receiving event updates, but you are at the same time setting up a "local cache" for those events bound to the

This cache is allocated and filled by the Communication Management implementation, which hands out smartpointers to the application for accessing the event sample data.

41 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>113</sup> \* \parblockend

<sup>119</sup> template <typename F>

<sup>120</sup> ara::core::Result<size\_t> GetNewSamples(

<span id="page-40-0"></span>**5.3.5.1 Event Subscription and Local Cache**

ment, that you are now interested in receiving events.

<sup>114</sup> \*

<sup>118</sup> \*/

<sup>123</sup> };

<sup>121</sup> F&& f,

service instance.

<sup>1</sup> /\*\*

<sup>3</sup> \* <sup>4</sup> \* .... <sup>5</sup> \*

<sup>7</sup> \*/

<span id="page-41-0"></span>**5.3.5.2 Monitoring Event Subscription**

<sup>1</sup> /\*\*

<sup>3</sup> \*

<sup>5</sup> \*/

arrived.

stance: <sup>1</sup> /\*\*

<sup>5</sup> \*

<sup>7</sup> \*/

ture:

Management has accepted the order to care for subscription.

get feedback about the success of the subscription, he might call:

<sup>6</sup> ara::com::SubscriptionState GetSubscriptionState() const;

for setting up the subscription might take some time.

<sup>2</sup> \* \brief query current subscription state.

<sup>4</sup> \* \return current state of the subscription.

• Polling via [GetSubscriptionState\(\)](#page-10-13)

The call to the Subscribe() method is asynchronous by nature. This means that at the point in time Subscribe() returns, it is just the indication, that the Communication

The subscription process itself may (most likely, but depends on the underlying [IPC](#page-11-0) implementation) involve the event provider side. Contacting the possibly remote service

So the binding implementation of the subscribe is allowed to return immediately after accepting the subscribe, even if for instance the remote service instance has not yet acknowledged the subscription (in case the underlying [IPC](#page-11-0) would support mechanism like acknowledgment at all). If the user — after having called Subscribe() — wants to

In the case the underlying [IPC](#page-11-0) implementation uses some mechanism like a subscription acknowledge from the service side, then an immediate call to [GetSubscriptionState](#page-10-13) [\(\)](#page-10-13) after Subscribe() may return [kSubscriptionPending,](#page-9-16) if the acknowledge has not yet

Otherwise — in case the underlying [IPC](#page-11-0) implementation gets instant feedback, which is very likely for local communication — the call might also already return [kSubscribed.](#page-9-16)

• Registering a handler, which gets called, when the subscription state changes

The first possibility by using [GetSubscriptionState\(\)](#page-10-13) we have already described above. The second possibility relies on using the following method on the event wrapper in-

<sup>2</sup> \* Setting a subscription state change handler, which shall get called

Here the user may register a handler function, which has to fulfill the following signa-

42 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>3</sup> \* by the Communication Management implementation as soon as the

<sup>8</sup> ara::core::Result<void> SetSubscriptionStateChangeHandler <sup>9</sup> (ara::com::SubscriptionStateChangeHandler handler);

<sup>4</sup> \* subscription state of this event has changed.

<sup>6</sup> \* Handler may be overwritten during runtime.

If the user needs to monitor the subscription state, he has two possibilities:

<sup>1</sup> enum class SubscriptionState { kSubscribed, kNotSubscribed,

<sup>2</sup> using SubscriptionStateChangeHandler = std::function<void(

the handler with argument [SubscriptionState.kSubscribed.](#page-9-16)

with argument [SubscriptionState.kSubscribed.](#page-9-16)

returned. The user has to be aware of this!

(maybe bound to certain vehicle modes).

nected to it automatically once the service is available.

Management implementation.

subscription state.

whenever needed.

Anytime the subscription state changes, the Communication Management implementation calls the registered handler. A typical usage pattern for an application developer, who wants to get notified about latest subscription state, would be to register a handler

After having accepted the "subscribe order" the Communication Management implementation will call the handler first with argument [SubscriptionState.kSubscription-](#page-9-16)[Pending](#page-9-16) and later — as it gets acknowledgment from the service side — it will call

Again the note: If the underlying implementation does not support a subscribe acknowledgment from the service side, the implementation could also skip the first call to the handler with argument [SubscriptionState.kSubscriptionPending](#page-9-16) and **directly** call it

Calls to the registered "subscription state change" handler are done fully asynchronous. That means, they can even happen, while the call to Subscribe() has not yet

Once the user has registered such a "subscription state change" handler for a certain event, he may receive multiple calls to this handler. Not only initially, when the state changes from [SubscriptionState.kNotSubscribed](#page-9-16) to [SubscriptionState.kSub](#page-9-16)[scribed](#page-9-16) (eventually via an intermediate step [SubscriptionState.kSubscriptionPending\)](#page-9-16), but also anytime later as the service providing this event may have a certain life-cycle

The service might therefore toggle between availability and (temporarily) unavailability or it might even unexpectedly crash and restart. Those changes of the availability of the service instance providing the event may be visible to the proxy side Communication

The Communication Management therefore will fire the registered "subscription state change" handler, whenever it detects such changes, which have influence on the event

Additionally (and maybe even more important) — the Communication Management implementation takes care of renewing/updating event subscriptions done by the user,

This mechanism is closely coupled with the "Auto Update Proxy instance" mechanism already described above [\(5.3.4.1\)](#page-34-0): Since the Communication Management implementation monitors the availability of the service instances, the service proxies are con-

43 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

kSubscriptionPending };

**before** the first call to Subscribe().

SubscriptionState)>;

The mechanism does not only "auto-update" its proxies if needed, but also "silently" re-subscribes any event subscription already done by the user, after it has updated a

This can be roughly seen as a very useful comfort feature — without this "re-subscribe

With registration of a "subscription state change" handler, the user has now another possibility to monitor the current availability of a service! Beside the possibility to register a [FindServiceHandler](#page-10-20) as described in [5.3.4,](#page-33-0) the user, who has registered a "subscription state change" handler, can monitor the service availability indirectly by calls

In case the service instance, the proxy is connected to, goes down, the Communication Management calls the handler with argument [SubscriptionState.kSubscriptionPending.](#page-9-16) As soon as the "re-subscribe after update" was successful, the Communication Man-

An [ara::com](#page-9-1) compliant Communication Management implementation has to serialize calls to the user registered handler. I.e.: If a new subscription state change happens, while the user provided handler from a previous call of a state change is still running, the Communication Management implementation has to postpone the next call until

Several subscription state changes, which happen during the runtime of a user registered state change handler, shall be aggregated to one call to the user registered

44 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

after update", the "auto-update" alone seemed to be a halfhearted approach.

agement calls the handler with argument [SubscriptionState.kSubscribed.](#page-9-16)

proxy instance.

to his handler.

the previous has returned.

handler with the effective/last state.

<span id="page-44-0"></span>**5.3.5.3 Accessing Event Data — aka Samples**

<sup>8</sup> ara::core::Result<size\_t> GetNewSamples(

• there aren't any new samples in the buffers

<sup>2</sup> \* \brief Get new data from the Communication Management

<sup>3</sup> \* buffers and provide it in callbacks to the given callable f.

<sup>10</sup> size\_t maxNumberOfSamples = std::numeric\_limits<size\_t>::max());

requirement: void(ara::com::SamplePtr<SampleType const>).

As you can see, the API is a function template, due to the fact, that the first parameter f is a very flexible user provided [Callable](#page-11-3), which has to fulfill the following singnature

The second argument of type size\_t controls the maximum number of event samples, that shall be fetched/deserialized from the middleware buffers and then presented to

On a call to [GetNewSamples\(\),](#page-10-4) the [ara::com](#page-9-1) implementation checks first, whether the number of event samples held by the application already exceeds the maximum number, which it had committed in the previous call to Subscribe(). If so, an ara::Core::ErrorCode is returned. Otherwise [ara::com](#page-9-1) implementation checks, whether underlying buffers contain a new event sample and — if it's the case — deserializes it into a sample slot and then calls the application provided f with a SamplePtr pointing to this new event sample. This processing (checking for further samples in the buffer and calling back the application provided callback f) is repeated until either:

• there are further samples in the buffers, but the application provided maxNumberOfSamples argument in call to [GetNewSamples\(\)](#page-10-4) has been reached.

• there are further samples in the buffers, but the application already exceeds its

Within the implementation of callback f, which the application/user provides, it can be decided, what to do with the passed SamplePtr argument (i.e. by eventually doing a deep inspection of the event data): Shall the new sample be "thrown away", because it is not of interest or shall it be kept for later. To get an idea, what keeping/throwing away

45 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

maxSampleCount, which it had committed in Subscribe().

[GetNewSamples\(\).](#page-10-4)

<sup>9</sup> F&& f,

<sup>7</sup> template <typename F>

the application in form of a call to f.

<sup>1</sup> /\*\*

<sup>4</sup> \* <sup>5</sup> \* .... <sup>6</sup> \*/

So, after you successfully subscribed to an event according to the previous chapters, how is the access to received event data samples achieved? The event data, which is sent from the event emitter (service provider) to subscribing proxy instances is in typical[IPC](#page-11-0) implementations — accumulated/queued in some buffers (e.g. kernel buffers, special[IPC](#page-11-0)implementation controlled shared memory regions, ...). So there has to be taken an **explicit** action, to get/fetch those event samples from those buffers, eventually deserialze it and and then put them into the event wrapper class instance specific cache in form of a correct SampleType. The API to trigger this action is

of event samples means, the semantics of the SamplePtr, which is the access/entry

The returned [ara::core::Result](#page-9-7) contains either an ErrorCode or — in the success case — the number of calls to f, which have been done in the context of the

A SamplePtr, which is handed over from the [ara::com](#page-9-1) implementation to application/user layer is — from a semantical perspective — a unique-pointer (very similar to a std::unique\_ptr): When the [ara::com](#page-9-1) implementation hands it over an ownership transfer takes place. From now on the application/user is responsible for the lifetime management of the underlying sample. As long as the user doesn't free the sample by destroying the SamplePtr or by calling explicit assignment-ops/modifiers on the SamplePtr instance, the [ara::com](#page-9-1) implementation can not reclaim the mem-

Those memory-slots, in which the event sample data reside, are allocated by the [ara::com](#page-9-1) implementation. This typically takes place in the context of the call to Subscribe(), where the user/application defines by parameter maxSampleCount, what maximum number of event data samples it wants to have concurrently accessible. Within later [GetNewSamples\(\)](#page-10-4) calls, the [ara::com](#page-9-1) implementation then populates/ fills such a "sample slot" (if one is free) and passes a SamplePtr pointing to it in the

In the callback implementation the user/application decides then, what to do with this passed in SamplePtr. If it wants to keep the sample for later access (i.e. after the return of the callback, it will make a copy at some outer scope location, where it fits in its software component architecture. The decission, whether to copy it (i.e. keep it) might simply depend on the properties/values of the event sample data. In this case the callback implementation is basically applying a "filter" on the received event samples. Since we stated, that the SamplePtr behaves like a std::unique\_ptr), the above statement has to be slightly corrected: The implementation — when deciding to keep that event sample — is obviously not copying that passed in SamplePtr, but moving

The small example in [5.5](#page-47-0) shows — beside other things — in method handleBrakeEventReception() how such a callback implementation could realize simple filtering and moving of samples to a global storage with a "LastN" semantic for later

46 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

point to the event sample data has to be fully understood.

<span id="page-45-0"></span>**5.3.5.4 Event Sample Management via SamplePtrs**

The following chapter shall clarify this.

ory slot occupied by this sample.

user/application callback f.

it to a outer scope location.

use/processing.

[GetNewSamples\(\)](#page-10-4) call.

<span id="page-46-0"></span>**5.3.5.5 Event-Driven vs Polling-Based access**

not want to process that new data as it is not time for it.

do support this flavor with the following API mechanism:

this example we are using the "Event-Driven" approach.

a bit off and vastly inefficient.

handler);

to keep.

As already promised, we fully support event-driven and polling approaches to access new data. For the polling approach no other APIs are needed than those, which we have discussed up to this point. The typical use case is, that you have an application, which is cyclically triggered to do some processing and provide its output to certain deadlines. This is the typical pattern of a regulator/control algorithm — the cyclic activation might additionally be driven by a real-time timer, which assures a minimal jitter.

In such a setup you call [GetNewSamples\(\)](#page-10-4) in each activation cycle and then use those updated cache data as input for the current processing iteration. Here it is fully sufficient to get the latest data to process at the time the processing algorithm is scheduled.

It would be counterproductive, if the Communication Management would notify your application anytime new data is available: This would just mean unnecessary context switches to your application process, since at the time you get the notification you do

However, there are other use cases as well. If your application does not have such a cyclical, deadline driven approach, but shall simply react in case certain events occur, then setting up cyclical alarms and poll for new events via calls to [GetNewSamples\(\)](#page-10-4) is

In this case you explicitly want the Communication Management to notify your application thereby issuing asynchronous context switches to your application process. We

<sup>1</sup> ara::core::Result<void> SetReceiveHandler(ara::com::EventReceiveHandler

This API allows you to register a user defined callback, which the Communication Management has to call in case new event data is available since the last call to [GetNewSamples\(\).](#page-10-4) The registered function needs NOT to be re-entrant as the Com-

It is explicitly allowed to call [GetNewSamples\(\)](#page-10-4) from within the registered callback!

Note, that the user can alter the behavior between event-driven and polling style anytime as he also has the possibility to withdraw the user specific "receive handler" with

The following short code snippet is a simple example of how to work with events on proxy/client side. In this sample a proxy instance of type RadarService is created within main and a reception handler is registered, which gets called by the [ara::com](#page-9-1) implementation any time new BrakeEvent events get received. This means, that in

In our sample receive handler, we update our local cache with newly received events, thereby filtering out all BrakeEvent events, which do not fulfill a certain property. Afterwards we call a processing function, which processes the samples, we have decided

47 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

munication Management has to serialize calls to the registered callback.

the UnsetReceiveHandler() method provided by the event wrapper.

<span id="page-47-0"></span>#include "RadarServiceProxy.hpp"

using namespace ara::com;

lastNActiveSamples;

void processLastBrakeEvents(

using namespace com::mycompany::division::radarservice;

\* our radar proxy - initially the unique ptr is invalid.

std::deque<SamplePtr<const proxy::events::BrakeEvent::SampleType>>

\* \brief application function, which processes current set of BrakeEvent

std::deque<SamplePtr<const proxy::events::BrakeEvent::SampleType>>&

\* \brief event reception handler for BrakeEvent events, which we register

\* So this few lines basically implement filtering and a LastN policy.

48 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

 \* we get newly arrived BrakeEvent events into our process space. \* For each sample we get passed in, we check for a certain property \* "active" and if it fulfills the check, we move it into our Last10-

[](SamplePtr<proxy::events::BrakeEvent::SampleType> samplePtr) {

lastNActiveSamples.push\_back(std::move(samplePtr));

std::unique\_ptr<proxy::RadarServiceProxy> myRadarProxy;

\* a storage for BrakeEvent samples in fifo style

// do whatever with those BrakeEvent samples ...

to get informed about new events.

myRadarProxy->BrakeEvent.GetNewSamples(

// ... now process those samples ...

int main(int argc, char\*\* argv) {

processLastBrakeEvents(lastNActiveSamples);

 if (lastNActiveSamples.size() > 10) lastNActiveSamples.pop\_front();

void handleBrakeEventReception() {

if(samplePtr->active) {

 #include <memory> #include <deque>

 /\*\*

 /\*\*

 /\*\*

\*/

\*/

\*/

 } /\*\*

\*/

/\*\*

\*/

 } 

\* samples.

\* \param samples

samples) {

storage.

 } });

/\* Instance Specifier from model \*/

\* register a callback for it!

handleBrakeEventReception);

<span id="page-48-0"></span>**5.3.5.6 Buffering Strategies**

respective [ara::com](#page-9-1) proxies/event wrappers.

implementation specific "demon" process.

if (!handles.empty()) {

[0]);

care

}

}

ara::core::InstanceSpecifier instspec {...}

 \* sample algo averages over at most 10.\*/ myRadarProxy->BrakeEvent.Subscribe(10);

myRadarProxy->BrakeEvent.SetReceiveHandler(

auto handles = proxy::RadarServiceProxy::FindService(instspec);

\* here and take the first one to create our proxy \*/

/\* we have at least one valid handle - we are not very particular

myRadarProxy = std::make\_unique<proxy::RadarServiceProxy>(handles

 /\* we are interested in receiving the event "BrakeEvent" - so we \* subscribe for it. We want to access up to 10 events, since our

/\* whenever new BrakeEvent events come in, we want be called, so we

 \* reception handler BEFORE subscribing, to avoid race conditions. \* After a field subscription, you would get instantly so called \* "initial events" and to be sure not to miss them, you should

// ... wait for application shutdown trigger by application exec mgmt.

**Listing 5.5: Sample Code how to access Events**

The following figure sketches a simple deployment, where we have a service providing an event, for which two different local adaptive SWCs have subscribed through their

As you can see in the picture both proxies have a local event cache. This is the cache, which gets filled via [GetNewSamples\(\).](#page-10-4) What this picture also depicts is, that the service implementation sends its event data to a Communication Management buffer, which is apparently outside the process space of the service implementation — the picture here assumes, that this buffer is owned by kernel or it is realized as a shared memory between communicating proxies and skeleton or owned by a separate binding

49 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

 \* Note: If the entity we would subscribe to, would be a field \* instead of an event, it would be crucial, to register our

\* for that your reception handler is registered before.\*/

ara::com App Skeleton

Event.Send()

Skeleton

Middleware controlled Event Buffers

<span id="page-49-0"></span>**Figure 5.2: Event Buffering Approaches**

The background of those assumptions made in the figure is the following: Adaptive applications are realized as processes with separated/protected memory/address

Event Data sent out by the service implementation (via the skeleton) cannot be buffered inside the service/skeleton process private address space: If that would be the case, event data access by the proxies would typically lead to context switches to the service

Something, which we want to have total control over on service side via the [Method-](#page-9-17)[CallProcessingMode](#page-9-17) (see [subsection](#page-68-0) [5.4.5\)](#page-68-0) and should therefore not be triggered by the communication behavior of arbitrary service consumers. Now let's have a rough look at the three different places, where the buffer, which is target for the "send event"

• Kernel Space: Data is sent to a memory region not mapped directly to an application process. This is typically the case, when binding implementation use[s](#page-11-0) [IPC](#page-11-0)primitives like pipes or sockets, where data written to such a primitive ends

• Shared Memory: Data is sent to a memory region, which is also directly readable from receivers/proxies. Writing/reading between different parties is synchronized

• IPC-Daemon Space: Data is sent to an explicit non-application process, which acts as a kind of demon for the IPC/binding implementation. Note, that technically this approach might be built on an[IPC](#page-11-0)primitive like communication via kernel space or shared memory to get the data from service process to demon process.

50 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

specifically (lightweight with mem barriers or with explicit mutexes).

Kernel Space? Shared Mem? IPC Daemon Space: Data is sent to an explicit

ara::com App Proxy

ECU with AP product

Local Event Cache

Proxy

Event.GetNewSamples()

Event.GetNewSamples()

ara::com App Proxy

Local Event Cache

spaces.

application process.

might be located:

up in kernel buffer space.

Proxy

Each of those approaches might have different pros and cons regarding flexibility/size of buffer space, efficiency in terms of access speed/overhead and protection against malicious access/writing of buffers. Therefore consideration of different constraints in

What shall be emphasized here in this example, is, that the AP product vendor is explicitly encouraged to use a reference based approach to access event data: The [ara:-](#page-9-1) [:com](#page-9-1) API of event wrapper intentionally models the access via SamplePtr, which are

In those rather typical scenarios of 1:N event communication, this would allow to have inside the "Local Event Cache" not the event data values itself but pointers/references to the data contained in a central Communication Management buffer. Updating the local cache via [GetNewSamples\(\)](#page-10-4) could then be implemented not as a value copy but

To be honest: This is obviously a coarse grained picture of optimization possibilities regarding buffer usage! As hinted here [\(section](#page-124-1) [7.1\)](#page-124-1) data transferred to application

Since de-serialization has to be specific to the alignment of the consuming application the central sharing of an already de-serialized representation might be tricky. But at least you get the point, that the API design for event data access on the proxy/service

51 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

processes must typically be de-serialized latest before first application access.

consumer side gives room to apply event data sharing among consumers.

an AP product and its use might lead to different solutions.

passed to the callbacks and not the value!

as reference updates.

For each method the remote service provides, the proxy class contains a member of a

In our example, we have three methods and the corresponding members have the name Calibrate (of type methods::Calibrate), Adjust (of type methods::- Adjust) and LogCurrentState (of type methods::LogCurrentState). Just like the event classes the needed method classes of the proxy class are generated inside a specific namespace methods, which is contained inside the proxy namespace.

The method member in the proxy is used to call a method provided by the possibly

Let's have a look at the generated method class for our example — we pick out the

<sup>16</sup> \* Using the operator the call will be made by the Communication <sup>17</sup> \* Management and a future returned, which allows the caller to

<sup>24</sup> ara::core::Future<Output> operator()(const Position &target\_position);

**Listing 5.6: Proxy side Adjust Method Class**

So the method wrapper class is not that complex. It just consists of two parts: An inner structure definition, which aggregates all OUT-/INOUT-parameters of the method, and

The operator contains all of the service methods IN-/INOUT-parameters as INparameters. That means INOUT-parameters in the abstract service method description

52 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>20</sup> \* \param[in] target\_position See service description.

a bracket operator, which is used to call the service method.

are split in a pair of IN and OUT parameters in the [ara::com](#page-9-1) API.

<span id="page-51-0"></span>**5.3.6 Methods**

Adjust method here:

<sup>8</sup> struct Output { <sup>9</sup> bool success;

<sup>10</sup> Position effective\_position;

<sup>14</sup> \* \brief Operation will call the method.

<sup>22</sup> \* \return A future containing Output struct

<sup>18</sup> \* get access to the method result.

<sup>1</sup> class Adjust { <sup>2</sup> public: <sup>3</sup> /\*\*

<sup>7</sup> \*/

<sup>11</sup> };

<sup>13</sup> /\*\*

<sup>15</sup> \*

<sup>19</sup> \*

<sup>21</sup> \*

<sup>23</sup> \*/

<sup>25</sup> };

12

method specific wrapper class.

remote service instance our proxy is connected to.

<sup>4</sup> \* For all output and non-void return parameters <sup>5</sup> \* an enclosing struct is generated, which contains <sup>6</sup> \* non-void return value and/or out parameters.

The return value of a call to a service method, which is **not** a "one-way method" is an [ara::core::Future,](#page-9-2) where the template parameter is of the type of the inner struct, which aggregates all OUT-parameters of the method. More about this [ara::core::Future](#page-9-2)

53 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

in the following subsection.

<span id="page-53-0"></span>**5.3.6.1 One-Way aka Fire-and-Forget Methods**

server/callee has processed a "one-way" call or not.

<sup>4</sup> \* \brief Operation will call the method.

simpler, than that from a regular method:

<sup>1</sup> class LogCurrentState {

<sup>7</sup> \* Management.

<sup>12</sup> void operator()();

<sup>10</sup> \* is given.

<sup>2</sup> public: <sup>3</sup> /\*\*

<sup>5</sup> \*

<sup>8</sup> \*

<sup>11</sup> \*/

<sup>13</sup> };

Before proceeding with the functionalities provided for "normal" methods, we briefly introduce "one-way methods" here as we already referred to this term in the previous section. [ara::com](#page-9-1) supports a special flavor of a method, which we call "one-way" or "fire-and-forget". Technically this is a method with only IN-params — no OUT-params and no raising of errors allowed. There is also no hand-shaking/synchronisation possible with the server! The client/caller therefore gets no feedback at all, whether the

There are communication patterns, where such a best-effort approach is fully sufficient. In this case such a "one-way/fire-and-forget" semantics is very light-weight from a resource perspective. If we look at the signature of such a method, we see, that it is

<sup>6</sup> \* Using the operator the call will be made by the Communication

<sup>9</sup> \* It is a one-way method, so no feedback (return value/out-parameter)

**Listing 5.7: Proxy side LogCurrentState Method Class**

54 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-54-0"></span>**5.3.6.2 Event-Driven vs Polling access to method results**

ment implementation as soon as the method call result has arrived.

cessing the results of a service method call.

[:future](#page-9-4) class; see [\[3\]](#page-7-2) for details.

enum class future\_status : uint8\_t

timeout has passed

Future() noexcept = default;

Future(const Future&) = delete;

Future(Future&& other) noexcept;

\* @brief Get the value.

\* @returns value of type T

ready, ///< the shared state is ready

template <typename T, typename E = ErrorCode>

Future& operator=(const Future&) = delete;

Future& operator=(Future&& other) noexcept;

\* corresponding Promise via Promise::SetError

{

 }; 

/\*\*

\*

\*

 \* \*/ T get();

/\*\*

\* function.

 class Future { public:

~Future();

Similar to the access to event data described in the previous section [\(subsection](#page-37-0) [5.3.5\)](#page-37-0), we provide API support for an event-driven and polling-based approach also for ac-

The magic of differentiation between both approaches lies in the returned [ara::core::-](#page-9-2) [Future:](#page-9-2) [ara::core::Future](#page-9-2) is basically an extended version of the C++11/C++14 [std:-](#page-9-4)

Like in the event data access, event-driven here means, that the caller of the method (the application with the proxy instance) gets notified by the Communication Manage-

For a Communication Management implementation of [ara::com](#page-9-1) this means, it has to setup some kind of waiting mechanism (WaitEvent) behind the scene, which gets woken up as soon as the method result becomes available, to notify the [ara::com](#page-9-1)

user. So how do the different usage patterns of the [ara::core::Future](#page-9-2) work then?

Let's have a deeper look at our [ara::core::Future](#page-9-2) and the interfaces it provides:

timeout, ///< the shared state did not become ready before the specified

\* This function shall behave the same as the corresponding std::future

55 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* @error Domain:error the error that has been put into the

\* @brief Get the result.

 \* Similar to get(), this call blocks until the value or an error is \* available. However, this call will never throw an exception.

\* @brief Checks if the Future is valid, i.e. if it has a shared state.

\* This function shall behave the same as the corresponding std::future

\* This function shall behave the same as the corresponding std::future

\* @brief Wait for the given period, or until a value or an error is

\* This function shall behave the same as the corresponding std::future

\* @returns status that indicates whether the timeout hit or if a value

future\_status wait\_for(std::chrono::duration<Rep, Period> const&

\* @brief Wait until the given time, or until a value or an error is

\* This function shall behave the same as the corresponding std::future

\* @returns status that indicates whether the time was reached or if a

56 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* @returns a Result with either a value or an error

\* corresponding Promise via Promise::SetError

Result<T, E> GetResult() noexcept;

bool valid() const noexcept;

\* @error Domain:error the error that has been put into the

\* @returns true if the Future is usable, false otherwise

\* @brief Wait for a value or an error to be available.

\* @param timeoutDuration maximal duration to wait for

template <typename Rep, typename Period>

\* @param deadline latest point in time to wait

timeoutDuration) const;

\*

\*

 \* \*/

/\*\*

\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*

\*/

/\*\*

\*

\*

\*/

\* function.

\* function.

\* available.

\* function.

\* is available

\* available.

\* function.

\* value is available

void wait() const;

template <typename Clock, typename Duration>

>& deadline) const;

\* will not block.

\* (aka continuation).

\* Future unwrapping.

\* Result unwrapping.

template <typename F>

\* - Otherwise it is Future<U,E>.

\* are guaranteed not to block.

proaches in the Addaptive Platform.

\* @param func a callable to register

auto then(F&& func) -> Future<SEE\_COMMENT\_ABOVE>;

/\*\*

\*

\*

\*

\*

\*

\*/

/\*\*

\*

\*

\*

\*/

};

\* otherwise

bool is\_ready() const;

or throws exception.

\* ready.

future\_status wait\_until(const std::chrono::time\_point<Clock, Duration

\* @brief Register a callable that gets called when the Future becomes

\* When @a func is called, it is guaranteed that get() and GetResult()

 \* @a func may be called in the context of this call or in the context \* of Promise::set\_value() or Promise::SetError() or somewhere else.

\* Let U be the return type of the continuation (i.e. a type equivalent

 \* - If U is Future<T2,E2> for some types T2, E2, then the return \* type of @a then() is Future<T2,E2>. This is known as implicit

 \* - If U is Result<T2,E2> for some types T2, E2, then the return \* type of @a then() is Future<T2,E2>. This is known as implicit

\* @returns a new Future instance for the result of the continuation

\* @brief Return whether the asynchronous operation has finished.

\* If this function returns true, get(), GetResult() and the wait calls

\* The behavior of this function is undefined if valid() returns false.

**Listing 5.8: ara::core::Future Class**

[ara::core::GetResult\(\)](#page-9-18) returns Result or an Error inside an [ara::core::Future](#page-9-2) object and throws no exception. get() returns the corresponding ara::core::Future and /

See [\[3\]](#page-7-2) chapter "Error handling" for detailed documentation of the error handling ap-

57 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* @returns true if the Future contains a value or an error, false

\* The return type of @a then depends on the return type of @a func

\* to std::result\_of\_t<std::decay\_t<F>(Future<T,E>)>).

Below is the sample of using "exception-based" approach to synchronously call a

<sup>7</sup> Future<Calibrate::Output> callFuture = service.Calibrate(

<sup>10</sup> \* Now we do a blocking get(), which will return in case the result

<sup>13</sup> \* If Calibrate could throw an exception and the service has set one,

**Listing 5.9: Synchronous method call sample**

In a nutshell: A synchronous call (from the viewpoint of the application developer) to a service method, simply consists of the ()-operator call-syntax with a subsequent

There are other ways for the user to get a notification from the Communication Management implementation as soon as the method result is available beside resuming

• The variants of "wait" , which the [ara::core::Future](#page-9-2) has taken over from [std::fu](#page-9-4)[ture](#page-9-4). They basically provide the functionality of a blocking wait for the fulfillment

• Registering a callback method via then(). This is one of the extensions to the

The plain parameterless wait() variant has the same blocking semantics like get()

The variants of "wait", where you either give a duration (wait\_for()) or a target point in time (wait\_until()) will return either if the future has a valid result or in case the timeout/deadline restriction has been met — therefore they both return fu-

58 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

method:

<sup>3</sup> int main() {

<sup>5</sup> // ...

<sup>9</sup> /\*\*

<sup>12</sup> \*

<sup>15</sup> \*/

<sup>19</sup> return 0;

2

8

17

<sup>20</sup> }

<sup>1</sup> using namespace ara::com;

myConfigString);

<sup>4</sup> // some code to acquire a handle

<sup>6</sup> RadarServiceProxy service(handle);

<sup>11</sup> \* (valid or exception) is received.

blocking get() call on the returned future.

execution from a blocking call to get():

[std::future](#page-9-4); see [\[3\]](#page-7-2) for details.

— i.e. blocks till the future has a valid result (value or exception).

ture\_status to allow distinction between those cases.

of the future.

<sup>16</sup> Calibrate::Output callOutput = callFuture.get();

<sup>14</sup> \* it would be thrown by get()

<sup>18</sup> // process callOutput ...

The last possibility to get notification of the result of the future (valid or exception) is by registering a callback method via then(). This is one of the extensions to the

As you can see, all the possibilities to get access to the future's method result we have discussed (and partly showed in examples) up to now — blocking "get", all "wait" variants and "then" — are **event-driven**. I.e. the event of the arrival of the method result (or an error) leads to either resuming of a blocked user thread or call to a user

There are of course cases, where the [ara::com](#page-9-1) users does not want his application (process) getting activated by some method-call return event at all! Think for a typical RT (real time) application, which must be in total control of its execution. We discussed this RT/polling use case already in the context of event data access already

So we did foresee the following usage pattern with regards to [ara::core::Future:](#page-9-2) After you have called the service method via the ()-operator, you just use ara::core::- Future::is\_ready() to poll, whether the method call has been finished. This call is defined to be **non-blocking**. Sure, it might involve some syscall/context-switch (for instance to look into some kernel buffers), which is not for free, but it does not block!

After ara::core::Future::is\_ready() has returned true, it is guaranteed that the next call to ara::core::Future::get() will NOT block, but immediately return

There may be cases, where you already have called a service method via the () operator, which returned you an [ara::core::Future,](#page-9-2) but you are not interested in the

It could even be the case, that you already have registered a callback via ara:: core::Future::then() for it. Instead of just let things go and "ignore" the callback,

This might free resources and avoid unnecessary processing load on the binding implementation level. Telling that you are not interested in the method call result anymore is simply done by letting the [ara::core::Future](#page-9-2) go out of scope, so that its destructor

Call of the [dtor](#page-9-19) of the [ara::core::Future](#page-9-2) is a signal to the binding implementation, that any registered callback for this future shall not be called anymore, reserved/allocated memory for the method call result might be freed and event waiting mechanisms for

To trigger the call to the [dtor](#page-9-19) you could obviously let the future go out of scope. Depending on the application architecture this might not be feasible, as you already might have assigned the returned [ara::core::Future](#page-9-2) to some variable with greater scope.

59 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

( [subsubsection](#page-44-0) [5.3.5.3\)](#page-44-0). For method calls the same approach applies!

either the valid value or throw an exception in case of error.

you should tell the Communication Management explicitly.

<span id="page-58-0"></span>**5.3.6.3 Canceling Method Result**

the method result shall be stopped.

result anymore.

gets called.

[ara::core::Future](#page-9-2) over [std::future](#page-9-4).

provided function!

To solve this, the [ara::core::Future](#page-9-2) is default-constructible. Therefore you simply overwrite the returned [ara::core::Future](#page-9-2) in the variable with a default constructed instance

as is shown in the example below:

<sup>6</sup> // some code to acquire handle

<sup>13</sup> \* result superfluous ...

<sup>20</sup> // go on doing something ...

<sup>16</sup> \* constructed Future.

<sup>8</sup> RadarServiceProxy service(handle);

<sup>9</sup> calibrateFuture = service.Calibrate(myConfigString);

<sup>18</sup> calibrateFuture = Future<Calibrate::Output>();

in the following additions compared to an event:

updated via a [Set\(\)](#page-10-8) method.

(of type fields::UpdateRate).

<sup>12</sup> \* Some state changes happened, which render the calibrate method

<sup>15</sup> \* We force deletion by resetting our variable to a new default

**Listing 5.10: Example of discarding a future**

Conceptually a field has — unlike an event — a certain value at any time. That results

back to the subscriber in an event-like notification pattern.

example field (see below), we have all three mechanisms configured.

• if a subscription to a field has been done, "immediately" current values are sent

• the current field value can be queried via a call to a [Get\(\)](#page-10-7) method or could be

Note, that all the features a field provides are optionally: In the configuration (IDL) of your field, you decide, whether it has "on-change-notification", [Get\(\)](#page-10-7) or [Set\(\).](#page-10-8) In our

For each field the remote service provides, the proxy class contains a member of a field specific wrapper class. In our example the member has the name UpdateRate

Just like the event and method classes the needed field classes of the proxy class are generated inside a specific namespace fields, which is contained inside the proxy

60 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>3</sup> Future<Calibrate::Output> calibrateFuture;

<sup>1</sup> using namespace ara::com;

2

4

10

19

<sup>22</sup> }

<sup>5</sup> int main() {

<sup>7</sup> // ...

<sup>11</sup> /\*\* ....

<sup>21</sup> return 0;

<span id="page-59-0"></span>**5.3.7 Fields**

namespace.

<sup>14</sup> \*

<sup>17</sup> \*/

The explanation of fields has been intentionally put after the explanation of events and methods, since the field concept is roughly an aggregation of an event with correlated get()/set() methods. Therefore technically we also implement the [ara::com](#page-9-1) field rep-

• call [Get\(\)](#page-10-7) or [Set\(\)](#page-10-8) methods of the field with exactly the same mechanism as reg-

• access field update notifications in the form of events/event data, which are sent by the service instance our proxy is connected to with exactly the same mecha-

61 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

resentation as a combination of [ara::com](#page-9-1) event and method.

Consequently the field member in the proxy is used to

ular methods

nism as regular events

Let's have a look at the generated field class for our example UpdateRate field here:

 \* \brief See Events for details, as a field contains the possibility \* for notifications the details of the interfaces described there.

ara::core::Result<void> SetReceiveHandler(ara::com::EventReceiveHandler

ara::core::Result<void> SetSubscriptionStateChangeHandler(ara::com::

size\_t maxNumberOfSamples = std::numeric\_limits<size\_t>::max());

\* The getter allows to request the actual value of the service

\* The setter allows to request the setting of a new value.

ara::core::Future<FieldType> Set(const FieldType& value);

\* It is up to the Service Provider ro accept the request or modify it.

**Listing 5.11: Proxy side UpdateRate Field Class**

There is nothing more to be described here. For documentation of the mechanisms of event-like part of the field have a look at [subsection](#page-37-0) [5.3.5](#page-37-0) and for documentation of the

62 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* The new value shall be sent back to the requester as response.

\* For a description of the future, see the method.

\* For a description of the future, see the method.

method-like part of the field have a look at [subsection](#page-51-0) [5.3.6.](#page-51-0)

ara::core::Result<void> Subscribe(size\_t maxSampleCount);

ara::com::SubscriptionState GetSubscriptionState() const;

class UpdateRate {

void Unsubscribe();

template <typename F>

handler);

F&& f,

\* provider.

using FieldType = uint32\_t;

\* \brief Shortcut for the events data type.

size\_t GetFreeSampleCount() const noexcept;

ara::core::Result<void> UnsetReceiveHandler();

SubscriptionStateChangeHandler handler); void UnsetSubscriptionStateChangeHandler();

ara::core::Result<size\_t> GetNewSamples(

\* It should behave like a Method.

ara::core::Future<FieldType> Get();

\* It should behave like a Method.

/\*\*

\*/

/\*\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

};

Triggers are simply a class of dataless events. Which means that all the documentation in [subsection](#page-37-0) [5.3.5](#page-37-0) is also applicable for Triggers, except for the data related

From Proxy point of view, subscribing to a Trigger is the same as described in

A *Subscribe()* call will inform Communication Management for receiving Trigger up-

The other subscription capabilities (e.g. *SubscribeChangeSetSubscriptionHandler()*,

In contrary to Events, where we were interested in the recieved data, for Triggers we are only interested in the number of Triggers received since last check. Therefore

Where the return value has the number of received Triggers that took place since

Polling-based and Event-driven access, as mentioned in [subsubsection](#page-46-0) [5.3.5.5,](#page-46-0) is also

The Skeleton class is generated from the [SI](#page-11-1) description of the AUTOSAR meta model. [ara::com](#page-9-1) does standardize the interface of the generated Skeleton class. The toolchain of an AP product vendor will generate a Skeleton implementation class

The generated Skeleton class is an abstract class. It cannot be instantiated directly, because it does not contain implementations of the service methods, which the service shall provide. Therefore the service implementer has to subclass the skeleton and

63 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

provide the service method implementation within the subclass.

<sup>2</sup> \* \brief The application expects the CM to subscribe the event.

<span id="page-62-0"></span>**5.3.8 Triggers**

<sup>1</sup> /\*\*

<sup>3</sup> \*/

dates.

<sup>1</sup> /\*\*

<sup>3</sup> \*

<sup>6</sup> \*/

<sup>7</sup> size\_t GetNewTriggers();

supported for Triggers

<span id="page-62-1"></span>**5.4 Skeleton Class**

the last call to *GetNewTriggers()*.

exactly implementing this interface.

part, which is described in this section.

[subsubsection](#page-40-0) [5.3.5.1](#page-40-0) without the local cache part.

<sup>4</sup> ara::core::Result<void> Subscribe();

*Unsubscribe()*) are the same as for Events.

A big difference from Events is receiving Trigger updates.

*GetNewTriggers()* is more simple than *GetNewSamples()*:

<sup>2</sup> \* \brief Get number of triggeres if any recieved.

<sup>5</sup> \* (zero means no new trigger has been recieved).

<sup>4</sup> \* \return Result, which indicates the number of new triggers

Note: Equal to the Proxy class the interfaces the Skeleton class has to provide are defined by [ara::com](#page-9-1), a generic (product independent) generator could generate an abstract class or a mock class against which the application developer could implement his service provider application. This perfectly suits the platform vendor independent

[ara::com](#page-9-1) expects skeleton related artifacts inside a namespace "skeleton". This namespace is typically included in a namespace hierarchy deduced from the service

development of Adaptive AUTOSAR SWCs.

definition and its context.

• [OfferService\(\)](#page-10-0)

• [Send\(\)](#page-10-22)

• [Allocate\(\)](#page-10-23)

<span id="page-63-0"></span>**5.4.1 Skeleton Class API's**

• [StopOfferService\(\)](#page-10-21)

• [ProcessNextMethodCall\(\)](#page-10-6)

<span id="page-63-1"></span>**5.4.2 RadarService Skeleton Class Example**

<sup>8</sup> ara::com::MethodCallProcessingMode mode = <sup>9</sup> ara::com::MethodCallProcessingMode::kEvent);

<sup>17</sup> ara::com::MethodCallProcessingMode mode =

<sup>5</sup> \* request processing mode kEvent.

<sup>4</sup> \* Ctor taking instance identifier as parameter and having default

<sup>7</sup> RadarServiceSkeleton(ara::com::InstanceIdentifier instanceId,

<sup>12</sup> \* Exception-less ctor taking instance identifier as parameter

<sup>21</sup> \* Ctor taking instance identifier container as parameter and having

64 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>13</sup> \* and having default request processing mode kEvent.

<sup>15</sup> static ara::core::Result<RadarServiceSkeleton> Create(

<sup>18</sup> ara::com::MethodCallProcessingMode::kEvent) noexcept;

<sup>16</sup> const ara::core::InstanceIdentifier &instanceID,

• [RegisterGetHandler\(\)](#page-10-24)

• [RegisterSetHandler\(\)](#page-10-9)

<span id="page-63-2"></span><sup>1</sup> class RadarServiceSkeleton {

• [Field::Update\(\)](#page-11-2)

<sup>2</sup> public: <sup>3</sup> /\*\*

<sup>6</sup> \*/

<sup>11</sup> /\*\*

<sup>14</sup> \*/

<sup>20</sup> /\*\*

10

19

 \* default request processing mode kEvent. \* This specifically supports multi-binding.

 ara::com::MethodCallProcessingMode mode = ara::com::MethodCallProcessingMode::kEvent);

ara::com::MethodCallProcessingMode mode =

 ara::com::MethodCallProcessingMode mode = ara::com::MethodCallProcessingMode::kEvent);

ara::com::MethodCallProcessingMode mode =

\* request processing mode kEvent.

\* request processing mode kEvent.

RadarServiceSkeleton(ara::com::InstanceIdentifierContainer instanceIds,

\* Exception-less ctor taking instance identifier container as

\* Ctor taking instance specifier as parameter and having default

RadarServiceSkeleton(ara::core::InstanceSpecifier instanceSpec,

\* Exception-less ctor taking instance specifier as parameter and

RadarServiceSkeleton(const RadarServiceSkeleton& other) = delete;

RadarServiceSkeleton& operator=(const RadarServiceSkeleton& other) =

 \* The Communication Management implementer should care in his dtor \* implementation, that the functionality of StopOfferService() \* is internally triggered in case this service instance has

\* been offered before. This is a convenient cleanup functionality.

65 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* and having default request processing mode kEvent.

 static ara::core::Result<RadarServiceSkeleton> Create( const ara::core::InstanceIdentifierContainer &instanceIDs,

ara::com::MethodCallProcessingMode::kEvent) noexcept;

 static ara::core::Result<RadarServiceSkeleton> Create( const ara::core::InstanceSpecifier &instanceSpec,

ara::com::MethodCallProcessingMode::kEvent) noexcept;

\* skeleton instances are nor copy constructible.

\* skeleton instances are nor copy assignable.

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

delete;

~RadarServiceSkeleton();

\* Offer the service instance.

having default

parameter

\* method is idempotent - could be called repeatedly.

\* method is idempotent - could be called repeatedly.

 \* For all output and non-void return parameters \* an enclosing struct is generated, which contains \* non-void return value and/or out parameters.

 \* For all output and non-void return parameters \* an enclosing struct is generated, which contains \* non-void return value and/or out parameters.

ara::core::Future<bool> ProcessNextMethodCall();

\* \brief Public member for the BrakeEvent

\* \brief Public member for the UpdateRate

 \* If service instance gets destroyed - it is expected that the \* Communication Management implementation calls StopOfferService()

 \* This fetches the next call from the Communication Management \* and executes it. The return value is a ara::core::Future.

\* in the ara::core::Promise from which the ara::core::Future

\* In case of an Application Error, an ara::core::ErrorCode is stored

\* The following methods are pure virtual and have to be implemented

66 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

ara::core::Result<void> OfferService();

\* Stop Offering the service instance.

\*/

/\*\*

\*

\*/

/\*\*

\*/

/\*\*

\*/

};

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

};

\* internally.

void StopOfferService();

 struct CalibrateOutput { bool result;

 struct AdjustOutput { bool success;

Position effective\_position;

 \* is returned to the caller. \* Only available in polling mode.

events::BrakeEvent BrakeEvent;

fields::UpdateRate UpdateRate;

<sup>131</sup> virtual ara::core::Future<CalibrateOutput> Calibrate(

**Listing 5.12: RadarService Skeleton**

As you see in the example code of the RadarServiceSkeleton above, the skeleton class, from which the service implementer has to subclass his service implementation, provides three different [ctor](#page-9-13) variants, which basically differ in the way, how the

Since you could deploy many different instances of the same type (and therefore same skeleton class) it is straightforward, that you have to give an instance identifier upon creation. This identifier has to be unique. In the exception-less creation of a service Skeleton using the named constructor approach, a static member function, Create(), checks if the provided identifier is not unique, or other errors. If an error is discovered, an error code is set in the returned ara::core::Result. Otherwise the created Skeleton

If a new instance shall be created with the same identifier, the existing instance needs

Exactly for this reason the skeleton class (just like the proxy class) does neither support copy construction nor copy assignment! Otherwise two "identical" instances would exist for some time with the same instance identifier and routing of method calls would be

The different variants of [ctor](#page-9-13)s regarding instance identifier definition reflect their dif-

• variant with [ara::com::InstanceIdentifier](#page-9-12): Service instance will be cre-

• variant with [ara::com::InstanceIdentifierContainer](#page-9-15): Service instance will be created with bindings to multiple distinct instance identifiers. This is mentioned as "multi-binding" throughout this document and also explained in more

• variant with [ara::core::InstanceSpecifier](#page-9-14): Service instance will be created with bindings to the instance identifier(s) found after "service manifest" lookup with the given [ara::core::InstanceSpecifier](#page-9-14). Note, that this could also imply a "multi-binding" as the integrator could have mapped the given [ara:-](#page-9-14) [:core::InstanceSpecifier](#page-9-14) to multiple technical/binding specific instance

The second parameter of the [ctor](#page-9-13)s of type ara::com::MethodCallProcessing-

67 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Mode has a default value and is explained in detail in [subsection](#page-68-0) [5.4.5.](#page-68-0)

<sup>133</sup> virtual ara::core::Future<AdjustOutput> Adjust(

<sup>132</sup> std::string configuration) = 0;

<sup>134</sup> const Position& position) = 0; <sup>135</sup> virtual void LogCurrentState() = 0;

<span id="page-66-0"></span>**5.4.3 Instantiation (Constructors)**

instance is returned.

to be destroyed before.

detail in [section](#page-129-0) [7.3](#page-129-0)

non-deterministic.

instance identifier to be used is determined.

ferent natures, which are described in [subsection](#page-21-2) [4.8.1.](#page-21-2)

identifiers within the "service manifest".

ated with exactly one binding specific instance identifier.

<sup>136</sup> };

Note: Directly after creation of an instance of the subclass implementing the skeleton, this instance will not be visible to potential consumers and therefore no method will be called on it. This is only possible after the service instance has been made visible with

The skeleton provides the method [OfferService\(\).](#page-10-0) After you — as application developer for the service provider side — have instantiated your custom service implementation class and initialized/set up your instance to a state, where it is now able to serve requests (method calls) and provide events to subscribing consumers, you will call this

From this point in time, where you call it, method calls might be dispatched to your

If you decide at a certain point (maybe due to some state changes), that you do not want to provide the service anymore, you call [StopOfferService\(\)](#page-10-21) on your instance. The contract here is: After [StopOfferService\(\)](#page-10-21) has returned no further method calls will be

For sanity reasons [ara::com](#page-9-1) has the requirement for the AP vendors implementation of the skeleton [dtor](#page-9-19), that it internally does a [StopOfferService\(\)](#page-10-21) too, if the instance is

So — "stop offer" needs only be called on an instance which lives on, and during its lifetime it switches between states where it is visible and provides its service, and states

<sup>12</sup> RadarServiceImpl myRadarService(InstanceIdentifier(instanceIdStr));

<sup>17</sup> // now service instance is ready -> make it visible/available

<sup>20</sup> // go into some wait state in main thread - waiting for AppExecMgr

68 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

service instance — even if the call to [OfferService\(\)](#page-10-0) has not yet returned.

the OfferService API (see below).

OfferService() method on your instance.

<span id="page-67-0"></span>**5.4.4 Offering Service instance**

dispatched to your service instance.

where it does not provide the service.

<sup>5</sup> \* subclass of RadarServiceSkeleton

<sup>9</sup> int main(int argc, char\*\* argv) { <sup>10</sup> // read instanceId from commandline

<sup>18</sup> myRadarService.OfferService();

<sup>21</sup> // signals or the like ....

<sup>4</sup> \* Our implementation of the RadarService -

<sup>11</sup> ara::core::string\_view instanceIdStr(argv[1]);

<sup>14</sup> // do some service specific initialization here ....

<sup>1</sup> using namespace ara::com;

<sup>7</sup> class RadarServiceImpl;

<sup>15</sup> myRadarService.init();

currently offered.

2 <sup>3</sup> /\*\*

8

13

16

19

22

<sup>6</sup> \*/

**Listing 5.13: Example of RadarService Init and Offer**

Now let's come to the point, where we deliver on the promise to support event-driven and polling behavior also on the service providing side. From the viewpoint of the service providing instance — here our skeleton/skeleton subclass instance — requests (service method or field getter/setter calls) from service consumers may come in at

In a purely event-driven setup, this would mean, that the Communication Management generates corresponding call events and transforms those events to concrete method

• general reaction to a service method call might be fast, since the latency is only

• rate of context switches to the OS process containing the service instance might

As you see — there are pros and cons for an event-driven processing mode at the service provider side. However, we do support such a processing mode with [ara:-](#page-9-1) [:com](#page-9-1). The other bookend we do support, is a pure polling style approach. Here the application developer on the service provider side explicitly calls an [ara::com](#page-9-1)

With this approach we again support the typical RT-application developer. His applica-

When his application is active, it checks event queues in a non-blocking manner and decides explicitly how many of those accumulated (since last activation time) events it is willing to process. Again: Context switches/activations of the application process are only accepted by specific (RT) timers. Asynchronous communication events shall **not**

So how does [ara::com](#page-9-1) allow the application developer to differentiate between those processing modes? The behavior of a skeleton instance is controlled by the second parameter of its [ctor](#page-9-13), which is of type ara::com::MethodCallProcessingMode.

<sup>2</sup> \* Request processing modes for the service implementation side

<sup>5</sup> \* \note Should be provided by platform vendor exactly like this.

<sup>7</sup> enum class MethodCallProcessingMode { kPoll, kEvent, kEventSingleThread };

69 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

restricted by general machine load and intrinsic[IPC](#page-11-0)mechanism latency.

calls to the service methods provided by the service implementation.

be high and non-deterministic, decreasing overall throughput.

<span id="page-68-0"></span>**5.4.5 Polling and event-driven processing modes**

The consequences of this setup are clear:

provided API to process explicitly **one** call event.

lead to an application process activation.

<sup>1</sup> /\*\*

<sup>4</sup> \*

<sup>6</sup> \*/

<sup>3</sup> \* (skeleton).

tion gets typically activated due to a low jitter cyclical alarm.

<sup>23</sup> return 0;

arbitrary points in time.

<sup>24</sup> }

That means the processing mode is set for the entire service instance (i.e. all its provided methods are affected) and is fix for the whole lifetime of the skeleton instance.

If you set it to kPoll, the Communication Management implementation will not call

If you want to process the next (assume that there is a queue behind the scenes, where incoming service method calls are stored) pending service-call, you have to call

We are using the mechanism of [ara::core::Future](#page-9-2) again to return a result, which will be fulfilled in the future. What purpose does this returned [ara::core::Future](#page-9-2) serve? It allows you to get notified, when the "next request" has been processed. That might be helpful to chain service method calls one after the other. A simple use case for a

• it calls ProcessNextMethodCall and registers a callback with ara::core:-

• the callback is invoked after the service method called by the middleware corre-

• in the callback the RT application decides, if there is enough time left for serving a subsequent service method. If so, it calls another ProcessNextMethodCall.

Sure - this simple example assumes, that the RT application knows worst case runtime

The bool value of the returned [ara::core::Future](#page-9-2) is set to true by the Communication Management in case there really was an outstanding request in the queue, which has

This is a somewhat comfortable indicator to the application developer, not to call repeatedly ProcessNextMethodCall although the request queue is empty. So calling ProcessNextMethodCall directly after a previous call returned an [ara::core::Future](#page-9-2) with the result set to false might most likely do nothing (except that incidentally in this

70 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

of its service methods (and its overall time slice), but this is not that unlikely!

The default value in the [ctor](#page-9-13) is set to kEvent, which is explained below.

<sup>2</sup> \* This fetches the next call from the Communication Management

any of the provided service methods asynchronously!

<sup>6</sup> ara::core::Future<bool> ProcessNextMethodCall();

sponding to the outstanding request has finished.

the following method on your service instance:

<sup>4</sup> \* Only available in polling mode.

typical RT application could be:

:Future::then()

• RT application gets scheduled.

been dispatched, otherwise it is set to false.

minimal time frame a new request came in).

<span id="page-69-0"></span>**5.4.5.1 Polling Mode**

<sup>3</sup> \* and executes it.

<sup>1</sup> /\*\*

<sup>5</sup> \*/

Please note polling mode has implications on AP products based on typical operating systems. Ruling out context switches to a process (containing a service implementation) caused by Communication Management events (incoming service method calls) means also: There are constraints for the location of the queue, which has to collect the service method call requests until they are consumed by the polling service imple-

The queue must be realized either outside of the address space of the service provider application or it must be located in a shared memory like location, so that the sending part is able to write directly into the queue. In comparison to a shared memory solution the access from the polling service provider to below queue locations might come with higher costs/latency. Typical solutions of placing the queue outside of the service

• Kernel space: If the binding implementation would use socket or pipe mechanisms, the kernel buffers being the target of the write-call would resemble the queue. Adapting/configuring maximal sizes of those buffers might in typical OS

• User address space of a different binding/Communication Management demonapplication: Buffer space allocation for queues allocated within user space could

If you set the processing mode to kEvent or kEventSingleThread, the Communication Management implementation will dispatch events asynchronously to the service method implementations at the time the service call from the service consumer comes

Opposed to the kPoll mode, here the service consumer implicitly controls/triggers

What is then the difference between kEvent and kEventSingleThread? kEvent means, that the Communication Management implementation may call the service

That means for our example: If — at the same point in time — one call to method Calibrate and two calls to method Adjust arrive from different service consumers, the Communication Management implementation is allowed to take three threads from its internal thread-pool and do those three calls for the two service methods concurrently.

On the contrary the mode kEventSingleThread assures, that on the service instance only one service method at a time will be called by the Communication Man-

That means, Communication Management implementation has to queue incoming service method call events for the same service instance and dispatch them one after the

71 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

mentation.

provider address space would be:

<span id="page-70-0"></span>**5.4.5.2 Event-Driven Mode**

method implementations concurrently.

agement implementation.

in.

other.

mean recompiling the kernel.

typically be done more dynamic/flexible

service provider process activations with their method calls!

Why did we provide those two variants? From a functional viewpoint only kEvent would have been enough! A service implementation, where certain service methods could not run concurrently, because of shared data/consistency needs, could simply

The reason is "efficiency". If you have a service instance implementation, which has extensive synchronization needs, i.e. would synchronize almost all service method calls anyways, it would be a total waste of resources, if the Communication Management would "spend" N threads from its thread-pool resources, which directly after get

For service implementations which lie in between — i.e. some methods can be called concurrently without any sync needs, some methods need at least partially synchronization — the service implementer has to decide, whether he uses kEvent and does synchronization on top on his own (possibly optimizing latency, responsiveness of his service instance) or whether he uses kEventSingleThread, which frees him from

72 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

synchronizing on his own (possibly optimizing ECU overall throughput).

do its synchronization (e.g. via std::mutex) on its own!

a hard sync, sending N-1 of it to sleep.

Service methods on the skeleton side are abstract methods, which have to be overwritten by the service implementation sub-classing the skeleton. Let's have a look at the

**Listing 5.14: Skeleton side Adjust method**

The IN-parameters from the abstract definition of the service method are directly

In this case it's the position argument from type Position, which is — as it is a non-

.

The interesting part of the method signature is the return type. The implementation of

The idea is simple: We do not want to force the service method implementer to signal the finalization of the service method with the simple return of this "entry point" method!

Maybe the service implementer decides to dispatch the real processing of the service call to a central worker-thread pool! This would then be really ugly, when the "entry point" methods return would signal the completion of the service call to the Communi-

Then — in our worker thread pool scenario — we would have to block into some kind of wait point inside the service method and wait for some notification from the worker thread, that he has finished and only then we would return from the service method.

In this scenario we would have a blocked thread inside the service-method! From the

The returned [ara::core::Future](#page-9-2) contains a structure as template parameter, which ag-

The following two code examples show two variants of an implementation of Adjust. In the first variant the service method is directly processed synchronously in the method

<span id="page-72-1"></span><sup>1</sup>The referenced object is provided by the Communication Management implementation until the service method call has set its promise (valid result or error). If the service implementer needs the

73 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

viewpoint of efficient usage of modern multi-core CPUs this is not acceptable.

gregates all the OUT-parameters of the service call.

referenced object beyond that, he has to make a copy.

mapped to method parameters of the skeletons abstract method signature.

the service method has to return our extensively discussed [ara::core::Future.](#page-9-2)

<span id="page-72-0"></span>**5.4.6 Methods**

<sup>6</sup> struct AdjustOutput { <sup>7</sup> bool success;

cation Management.

<sup>1</sup> /\*\*

<sup>5</sup> \*/

<sup>9</sup> }; 10

Adjust method of our service example:

<sup>8</sup> Position effective\_position;

<sup>12</sup> const Position& position) = 0;

primitive type — modeled as a "const ref"[1](#page-72-1)

<sup>2</sup> \* For all output and non-void return parameters <sup>3</sup> \* an enclosing struct is generated, which contains <sup>4</sup> \* non-void return value and/or out parameters.

<sup>11</sup> virtual ara::core::Future<AdjustOutput> Adjust(

body, so that an [ara::core::Future](#page-9-2) with an already set result is returned, while in the second example, the work is dispatched to an asynchronous worker, so that the returned

74 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[ara::core::Future](#page-9-2) may not have a set result at return.

using namespace ara::com;

\* Our implementation of RadarService

 &out.effective\_position); promise.set\_value(out);

return promise.get\_future();

// ... implementation

from the [Promise](#page-9-3) is returned.

class RadarServiceImpl : public RadarServiceSkeleton {

ara::core::Promise<AdjustOutput> promise;

struct AdjustOutput out = doAdjustInternal(

Future<AdjustOutput> Adjust(const Position& position)

// we return a future from an already set promise...

AdjustOutput doAdjustInternal(const Position& position) {

**Listing 5.15: Example of returning Future with already set result**

As you see in the example above: Inside the body of the service method an internal method is called, which does the work synchronously. I.e. after the return of "doAdjustInternal" in out the attributes, which resemble the service methods out-params are set. Then this out value is set at the [ara::core::Promise](#page-9-3) and then the [Future](#page-9-2) created

This has the effect that the caller, who gets this [Future](#page-9-2) as return, can immediately call Future::get(), which would not block, but immediately return the AdjustOutput.

75 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

// calling synchronous internal adjust function, which delivers

 /\*\*

}

 } }

private:

\*/

{

public:

results

position,

Now let's have a look at the asynchronous worker thread variant:

class RadarServiceImpl : public RadarServiceSkeleton {

prom.set\_value(doAdjustInternal(pos));

ara::core::Promise<AdjustOutput> promise;

auto future = promise.get\_future();

Future<AdjustOutput> Adjust(const Position& position)

// asynchronous call to internal adjust function in a new Thread

// we return a future, which might be set or not at this point...

**Listing 5.16: Example of returning Future with possibly unset result**

In this example, "doAdjustInternal" is called within a different asynchronous thread. In this case we wrapped the call to "doAdjustInternal" inside a small lambda, which does

"One-way/fire-and-forget" methods on the server/skeleton side do have (like on the proxy side) a simpler signature compared to normal methods. Since there is no feed-

Whenever on the implementation side of a service method, an ApplicationError — according to the interface description — is detected, the [ErrorCode](#page-9-20) representing

76 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[this] (const Position& pos, ara::core::Promise prom) {

std::cref(position), std::move(promise)).detach();

AdjustOutput doAdjustInternal(const Position& position) {

back possible/needed towards the caller it is a simple void method:

using namespace ara::com;

std::thread t(

return future;

// ... implementation

the job of setting the value to the [Promise.](#page-9-3)

virtual void LogCurrentState() = 0;

<span id="page-75-1"></span>**5.4.6.2 Raising Application Errors**

<span id="page-75-0"></span>**5.4.6.1 One-Way aka Fire-and-Forget Methods**

},

\* Our implementation of the RadarService

 /\*\*

}

 } }

private:

\*/

{

public:

this ApplicationError simply has to be stored into the [Promise,](#page-9-3) from which the

using namespace com::mycompany::division::radarservice;

class RadarServiceImpl : public RadarServiceSkeleton {

promise.SetError(SpecificErrorsErrc::InvalidConfigString);

// we return a future with a potentially set exception

bool checkConfigString(const std::string& config);

Future<CalibrateOutput> Calibrate(const std::string& configuration)

// assume that in ARXMLs we have ErrorDomain with name SpecificErrors

// Note that numeric error code will be casted to ara::core::ErrorCode

**Listing 5.17: Returning Future with possibly set exception**

In this example, the implementation of "Calibrate" detects, that the given configuration

77 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

string argument is invalid and sets the corresponding exception to the [Promise.](#page-9-3)

Our implementation of the RadarService

ara::core::Promise<CalibrateOutput> promise;

// which contains InvalidConfigString error.

auto future = promise.get\_future();

{ // given arg is invalid:

std::string curValidConfig\_;

// implicitly.

return future;

private:

 // we check the given configuration arg if (!checkConfigString(configuration))

[Future](#page-9-2) is returned to the caller:

using namespace ara::com;

{

 } else { ... }

 } 

}

\*/

public:

On the skeleton side the service implementation is in charge of notifying about occurrence of an event. As shown in [5.12](#page-63-2) the skeleton provides a member of an event wrapper class per each provided event. The event wrapper class on the skeleton/event

On the service provider/skeleton side the service specific event wrapper classes are defined within the namespace event directly beneath the namespace skeleton. Let's have a deeper look at the event wrapper for our example event BrakeEvent:

<sup>10</sup> ara::core::Result<ara::com::SampleAllocateePtr<SampleType>> Allocate();

<sup>18</sup> ara::core::Result<void> Send(ara::com::SampleAllocateePtr<SampleType>

**Listing 5.18: Skeleton side of BrakeEvent class**

The using directive — analogue to the Proxy side — just introduces the common name SampleType for the concrete data type of the event. We provide two different variants of a "Send" method, which is used to send out new event data. The first one takes a

This variant is straight forward: The event data has been allocated somewhere by the service application developer and is given via reference to the binding implementation

After the call to send returns, the data might be removed/altered on the caller side. The

The second variant of 'Send' also has a parameter named "data", but this is now of a different type [ara::com::SampleAllocateePtr<SampleType>.](#page-10-25) According to our general approach to only provide abstract interfaces and eventually provide a proposed mapping to existing C++ types (see [section](#page-20-0) [4.6\)](#page-20-0), this pointer type that we introduce here,

78 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

provider side looks obviously different than on the proxy/event consumer side.

<span id="page-77-0"></span>**5.4.7 Events**

<sup>1</sup> class BrakeEvent {

<sup>4</sup> \* Shortcut for the events data type.

<sup>8</sup> ara::core::Result<void> Send(const SampleType &data);

<sup>14</sup> \* the data through the SampleAllocateePtr anymore. <sup>15</sup> \* Implementation of SampleAllocateePtr will be with the

<sup>16</sup> \* semantics of std::unique\_ptr (see types.h)

binding implementation will make a copy in the call.

shall behave like a std::unique\_ptr<T>.

<sup>13</sup> \* After sending data you loose ownership and can't access

<sup>6</sup> using SampleType = RadarObjects;

<sup>2</sup> public: <sup>3</sup> /\*\*

<sup>5</sup> \*/

<sup>12</sup> /\*\*

<sup>17</sup> \*/

<sup>19</sup> };

data);

of [Send\(\).](#page-10-22)

reference to a SampleType.

7

9

11

That roughly means: Only one party can hold the pointer - if the owner wants to give it away, he has to explicitly do it via std::move. So what does this mean here? Why do

To understand the concept, we have to look at the third method within the event wrapper

The event wrapper class provides us here with a method to allocate memory for one sample of event data. It returns a smart pointer [ara::com::SampleAllocateePtr<Sam](#page-10-25)[pleType>,](#page-10-25) which points to the allocated memory, where we then can write an event data sample to. And this returned smart pointer we can then give into an upcoming call to

So — the obvious question would be — why should I let the binding implementation do the memory allocation for event data, which I want to notify/send to potential con-

The following "over-simplified" example makes things clearer: Let's say the event, which we talk about here (of type RadarObjects), could be quite big, i.e. it contains a vector, which can grow very large (say hundreds of kilobytes). In the first variant of "Send", you would allocate the memory for this event on your own on the heap of your

Then — during the call to the first variant of "Send" — the binding implementation has to copy this event data from the (private) process heap to a memory location, where it would be accessible for the consumer. If the event data to copy is very large and the frequency of such event occurrences is high, the sheer runtime of the data copying

The idea of the combination of [Allocate\(\)](#page-10-23) and the second variant to send event data [\(](#page-10-25)

A smart binding implementation might implement the [Allocate\(\)](#page-10-23) in a way, that it allocates memory at a location, where writer (service/event provider) and reader (service/event consumer) can both directly access it! So an [ara::com::SampleAllocateePtr](#page-10-25)

Such locations, where two parties can both have direct access to, are typically called "shared memory". The access to such regions should — for the sake of data consis-

This is the reason, that the [Allocate\(\)](#page-10-23) method returns such a smart pointer with the aspects of single/solely user of the data, which it points to: After the potential writer (service/event provider side) has called [Allocate\(\),](#page-10-23) he can access/write the data pointed to as long as he hands it over to the second send variant, where he explicitly gives away

This is needed, because after the call, the readers will access the data and need a

79 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[Send\(SampleAllocateePtr<SampleType>\)\)](#page-10-25) is to eventually avoid this copy!

[<SampleType>](#page-10-25) is a pointer, which points to memory nearby the receiver.

tency — be synchronized between readers and writers.

sumers? The answer simply is: Possibility for optimization of data copies.

we want to have std::unique\_ptr<T> semantics here?

<sup>1</sup> ara::com::SampleAllocateePtr<SampleType> Allocate();

class first:

the second version of "Send".

own application process.

might hurt.

ownership!

consistent view of it.

<span id="page-79-0"></span>using namespace ara::com;

void BrakeEventHandler() {

 // fill the event data ... curSamplePtr->active = true;

// we've given up ownership!

RadarServiceImpl myRadarService;

\* Handler called at occurrence of a BrakeEvent

myRadarService.BrakeEvent.Allocate();

fillVector(curSamplePtr->objects);

// Now notify event to consumers ...

 // let the binding allocate memory for event data... SampleAllocateePtr<BrakeEvent::SampleType> curSamplePtr =

myRadarService.BrakeEvent.Send(std::move(curSamplePtr));

// Now any access to data via curSamplePtr would fail -

**Listing 5.19: Event Allocate/Send sample**

80 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

// our implementation of RadarService - subclass of RadarServiceSkeleton

 /\*\*

}

\*/

<span id="page-80-0"></span>**5.4.8 Fields**

class UpdateRate {

public:

/\*\*

\*

\*/

/\*\*

\*

\*

\*

\*/

/\*\*

\*

\* in the future.

On the skeleton side the service implementation is in charge of

ously different than on the proxy/field consumer side.

\* transmission of the notify (if configured) to

\* is called whenever a get request is received.

ara::core::Result<void> Update(const FieldType& data);

\* to the request using the last value set by update.

\* initialization of the Service, before the service

\* The get handler shall return a future.

Future<FieldType>()> getHandler);

• serving incoming [Get\(\)](#page-10-7) calls.

• serving incoming [Set\(\)](#page-10-8) calls.

using FieldType = uint32\_t;

\* the subscribed clients.

\* once to set the initial value.

• updating and notifying about changes of the value of a field.

As shown in [5.12](#page-63-2) the skeleton provides a member of a field wrapper class per each provided field. The field wrapper class on the skeleton/field provider side looks obvi-

On the service provider/skeleton side the service specific field wrapper classes are defined within the namespace fields directly beneath the namespace skeleton. Let's have a deeper look at the field wrapper in case of our example event UpdateRate:

\* Update equals the send method of the event. This triggers the

\* In case of a configured Getter, this has to be called at least

\* Registering a GetHandler is optional. If registered the function

\* If no Getter is registered ara::com is responsible for responding

ara::core::Result<void> RegisterGetHandler(std::function<ara::core::

\* Registering a SetHandler is mandatory, if the field supports it.

81 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* This implicitly requires at least one call to update after

\* is offered. This is up to the implementer of the service.

 \* The handler gets the data the sender requested to be set. \* It has to validate the settings and perform an update of its \* internal data. The new value of the field should than be set

<sup>38</sup> \* The returned value is sent to the requester and is sent via

Future<FieldType>(const FieldType& data)> setHandler);

returns, the data might be removed/altered on the caller side.

mentation on an incoming [Get\(\)](#page-10-7) call from any proxy instance.

availability of "field getter" has been configured for the field in the IDL!

sense, if the field is configured with "on-change-notification", too.

<sup>40</sup> ara::core::Result<void> RegisterSetHandler(std::function<ara::core::

duces the common name FieldType for the concrete data type of the field.

The binding implementation will make a (typically serialized) copy in the call.

**Listing 5.20: Skeleton side UpdateRate Class**

The using directive — again as in the Event Class and on the Proxy side — just intro-

We provide an [Update](#page-11-2) method by which the service implementer can update the cur-

It is very similar to the simple/first variant of the [Send](#page-10-22) method of the event class: The field data has been allocated somewhere by the service application developer and is given via reference to the binding implementation of [Update.](#page-11-2) After the call to [Update](#page-11-2)

In case "on-change-notification" is configured for the field, notifications to subscribers of this field will be triggered by the binding implementation in the course of the [Update](#page-11-2)

The [RegisterGetHandler](#page-10-24) method provides the possibility to register a method implementation by the service implementer, which gets then called by the binding imple-

The [RegisterGetHandler](#page-10-24) method in the generated skeleton does **only** exist in case

Registration of such a "GetHandler" is fully optional! Typically there is no need for a service implementer to provide such a handler. The binding implementation always has access to the latest value, which has been set via [Update.](#page-11-2) So any incoming [Get\(\)](#page-10-7) call can be served by the Communication Management implementation standalone.

A theoretical reason for a service implementer to still provide a "GetHandler" could be: Calculating the new/current value of a field is costly/time consuming. Therefore the service implementer/field provider wants to defer this process until there is really need for that value (indicated by a getter call). In this case he could calculate the new field value within its "GetHandler" implementation and give it back via the known [ara::com](#page-9-1)

If you look at the bigger picture, then such a setup with the discussed intention, where the service implementer provides and registers a "GetHandler" will not really make

82 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

notification to all subscribed entities.

<sup>39</sup> \*/

rent value of the field.

<span id="page-81-0"></span>**5.4.8.1 Registering Getters**

promise/future pattern.

<sup>41</sup> };

call.

In this case, new subscribers will get potentially outdated field values on subscription,

You also have to keep in mind: In such a setup, with enabled "on-change-notification" together with a registered "GetHandler" the Communication Management implementation will **not** automatically care for, that the value the developer returns from the "GetHandler" will be synchronized with value, which subscribers get via "on-change-

If the implementation of "GetHandler" does not internally call [Update\(\)](#page-11-2) with the same value, which it will deliver back via [ara::com](#page-9-1) promise, then the field value delivered via "on-change-notification" event will differ from the value returned to the [Get\(\)](#page-10-7) call. I.e. the Communication Management implementation will not automatically/internally

Bottom line: Using [RegisterGetHandler](#page-10-24) is rather an exotic use case and developers

Additionally a user provided "GetHandler", which only returns the current value, which has already been updated by the service implementation via [Update\(\),](#page-11-2) is typically very inefficient! The Communication Management then has to call to user space and to additionally apply field serialization of the returned value at any incoming [Get\(\)](#page-10-7) call.

Both things could be totally "optimized away" if the developer does not register a "GetHandler" and leaves the handling of [Get\(\)](#page-10-7) calls entirely to the Communication Manage-

Opposed to the [RegisterGetHandler](#page-10-24) the [RegisterSetHandler](#page-10-9) API has to be called by the service implementer in case it exists (i.e. field has been configured with setter

The reason, that we decided to make the registration of a "SetHandler" mandatory is simple: We expect, that the server implementation will always need to check the validity

A look at the signature of the "SetHandler" std::function<ara::core::Future<FieldType>(const FieldType& data)> reveals that the registered handler does get the new value as input argument and is expected to return also a value. The semantic behind this is: In case the "SetHandler" always has to return the effective (eventually replaced/corrected) value. This allows the service side implementer to

The effective field value returned by the "SetHandler" is implicitly taken over by the Communication Management implementation as if the service implementer had called [Update\(\)](#page-11-2) explicitly with the effective value on its own. That means: An explicit [Update\(\)](#page-11-2) call within the "SetHandler" is superfluous as the Communication Management would

83 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

update the field value with the returned value of the "SetHandler" anyways.

call [Update\(\)](#page-11-2) with the value the "GetHandler" returned.

of a new/updated field values set by any anonymous client.

validate/overrule the new field value provided by a client.

should be aware of the intrinsic effect.

since updating of the field value is deferred to the explicit call of a "GetHandler".

notification" event!

ment implementation.

support).

<span id="page-82-0"></span>**5.4.8.2 Registering Setters**

<span id="page-83-0"></span>**5.4.8.3 Ensuring existence of "SetHandler"**

<span id="page-83-1"></span>**5.4.8.4 Ensuring existence of valid Field values**

and had not yet called [Update\(\)](#page-11-2) on any field, which

• or has getter enabled but not yet a "GetHandler" registered

element should be considered by the application code calling [Update\(\).](#page-11-2)

<span id="page-83-2"></span>**5.4.8.5 Access to current field value from Get/SetHandler**

[core::Result](#page-9-7).

getter is enabled for the field).

• has notification enabled

tion level.

<span id="page-83-3"></span>**5.4.9 Triggers**

The existence of a registered "SetHandler" is ensured by an [ara::com](#page-9-1) compliant implementation by returning a recoverable error: If a developer calls [OfferService\(\)](#page-10-0) on a skeleton implementation and had not yet registered a "SetHandler" for each of its fields, which has setter enabled, the Communication Management implementation shall return an [Error](#page-9-6) (ComErrc::kSetHandlerNotSet) indicating this error in the [ara::-](#page-9-7)

Since the most basic guarantee of a field is, that it has a valid value at any time, [ara::com](#page-9-1) has to somehow ensure, that a service implementation providing a field has to provide a value **before** the service (and therefore its field) becomes visible to potential consumers, which — after subscription to the field — expect to get initial value notification event (if field is configured with notification) or a valid value on a Get call (if

An [ara::com](#page-9-1) Communication Management implementation needs therefore behave in the following way: If a developer calls [OfferService\(\)](#page-10-0) on a skeleton implementation

the Communication Management implementation shall return an [Error](#page-9-6) (ComErrc::-

Note: The AUTOSAR meta-model supports the definition of such initial values for a field in terms of a so called [FieldSenderComSpec](#page-11-4) of a [PPortPrototype.](#page-11-5) So this model

Since the underlying field value is only known to the middleware, the current field value is not accessible from the "Get/SetHandler" implementation, which are on application level. If the "Get/SetHandler" needs to read the current field value, the skeleton implementation must provide a field value replica accessible from applica-

As in [subsection](#page-62-0) [5.3.8,](#page-62-0) Triggers are based on Events, but without containing any data. Focusing on the difference from Skeleton side, only [Send\(\)](#page-10-22) is different from

84 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

kFieldValueIsNotValid) indicating this error in the [ara::core::Result](#page-9-7).

Events. Other Event APIs aren't necessary as they relate to data which is not present

The following chapter describes the C++ language mapping in [ara::com](#page-9-1) of the [SI](#page-11-1) specific ("user defined") data types. "user defined" here means, that those data types aren't defined/mandated by [ara::com](#page-9-1) API itself like e.g. [InstanceIdentifier,](#page-9-12) Find-ServiceHandle, ServiceHandleContainer or any other data type defined by [ara::com](#page-9-1) in its own namespace, but are specifically provided by the user defined [SI](#page-11-1)

In the AUTOSAR Meta-Model ([\[2\]](#page-7-1)) [CppImplementationDataTypes](#page-11-6) have been intro-

Record elements inside a StructureImplementationDataType can be defined as

This optionality is represented in the [ara::com](#page-9-1) API by the template class [ara::core::-](#page-9-21) [Optional.](#page-9-21) The serialization of such record elements is based on the Tag-Length-Value principle whereas StructureImplementationDataTypes without optional record

The [ara::core::Optional](#page-9-21) template parameter has the ImplementationDataType (also ApplicationDataTypes are possible) of the record element e.g. uint32.

Optional record elements can be used in structures for every [SI](#page-11-1) element (e.g. Fields,

The structure in [5.21](#page-85-0) has the optional declared elements current and health.

The consuming application has to check whether the optional elements contain a value or not during runtime. If an optional element contains a value or not depends on the

The providing application may set the value or not for this specific instance. The feature of optional contained elements provides forward and backward compatibility of the [SI](#page-11-1)

85 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

because new added record elements can just be ignored by old applications.

duced to support the specifics of the C++14 data type system appropriately.

No allocation is necessary due to the fact that Triggers have no data.

<span id="page-84-0"></span>**5.5 Data Types on Service Interface level**

for Triggers.

description (IDL).

<span id="page-84-1"></span>**5.5.1 Optional data elements**

optional inside the meta-model, see [\[2\]](#page-7-1).

elements do not have to make use of tags.

These elements are not mandatory present.

providing application.

Details on how this serialization works is specified in [\[9\]](#page-7-8).

Events and Methods). This optionality is defined on the [SI](#page-11-1) level.

<sup>1</sup> ara::core::Result<void> Send();

This will simply send out a Trigger.

<span id="page-85-0"></span>/\*\*

\*/

};

 struct BatteryState { Voltage\_t voltage;

Temperature\_t temperature;

 ara::core::Optional<Current\_t> current; ara::core::Optional<Health> health;

\* \brief Data structure with optional contained values.

**Listing 5.21: Definition of BatteryState**

86 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The Skeleton implementation in [5.22](#page-86-0) provides the BatteryState structure defined in

The implementation is aware of the optional labeled element current but not of the optional labeled element health due to a new version of the [SI](#page-11-1). Therefore health is

// state.health is not set and therefore it is not transmitted

**Listing 5.22: Handling of optional data elements on Skeleton side**

87 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[5.21.](#page-85-0)

public:

 } }

not set by the Skeleton implementation.

// fill the data structure

promise.set\_value(state);

auto future = promise.get\_future();

 BatteryState state; state.voltage = 14; state.temperature = 35; state.current = 0;

return future;

 Future<BatteryState> GetBatteryState() { // no asynchronous call for simplicity ara::core::Promise<BatteryState> promise;

class BatteryStateImpl : public BatteryStateSkeleton {

<span id="page-86-0"></span>using namespace ara::com;

The Proxy in [5.23](#page-87-2) consumes the BatteryState structure defined in [5.21.](#page-85-0)

<sup>7</sup> Future<BatteryState> stateFuture = bms\_service.GetBatteryState();

<sup>13</sup> //Access the value of the optional element with the optional::operator\*

<sup>21</sup> // Access the value of the optional element with the optional::value()

**Listing 5.23: Handling of optional data elements on Proxy side**

The Adaptive AUTOSAR Communication Management is based on Service Oriented communication. This is good for implementing platform independent and dynamic ap-

For ADAS applications, it is important to be able to transfer raw binary data streams over Ethernet efficiently between applications and sensors, where service oriented communication (e.g. SOME/IP, DDS) either creates unnecessary overhead for efficient communication, or the sensors do not even have the possibility to send anything but

88 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

methods: The operator bool and the has\_value method.

<sup>11</sup> // Check the optional contained elements for presence

<span id="page-87-2"></span><sup>1</sup> using namespace ara::com;

<sup>8</sup> // Receive BatteryState

<sup>12</sup> if(state.current) {

method

<span id="page-87-1"></span>**5.6.1 Introduction**

raw binary data.

<sup>4</sup> // some code to acquire handle

<sup>6</sup> BatteryStateProxy bms\_service(handle);

<sup>9</sup> BatteryState state = stateFuture.get();

<sup>14</sup> if(\*state.current >= MAX\_CURRENT) { <sup>15</sup> // do something with this information

<sup>20</sup> if(state.health.has\_value()){

<sup>19</sup> // Check with optional::has\_value() method

<sup>22</sup> if(state.health.value() >= BAD\_HEALTH) { <sup>23</sup> // do something with this information

<span id="page-87-0"></span>**5.6 Raw Data Streaming Interface**

plications with a service-oriented design.

2

10

<sup>16</sup> } <sup>17</sup> } 18

<sup>24</sup> } <sup>25</sup> } <sup>26</sup> }

<sup>3</sup> int main() {

<sup>5</sup> // ...

The implementation is aware of both optional labeled elements current and health. Before accessing the value of the optional elements the implementation has to check whether there is really a value contained. Therefore the optional API provides two

The Raw Data Binary Stream API provides a way to send and receive Raw Binary Data Streams, which are sequences of bytes, without any data type. They enable efficient communication with external sensors in a vehicle (e.g. sensor delivers video and map data in "Raw data" format). The communication is performed over a network using

From the ara::com architecture point of view, Raw Data Streaming API is static, i.e. its is not generated. It is part of the ara::com namespace, but is independent of the

The Raw Data Binary Stream API can be used in both the client or the server side. The functionality of both client and server allow to send and receive. The only difference is that the server can wait for connections but cannot actively connect to a client. On the other side, the client can connect to a server (that is already waiting for connections)

The usage of the Raw Data Binary Streams API from Adaptive Autosar must follow this

1. Connect: Establishes connection to sensor (not needed for UDP)

1. WaitForConnection: Waits for incoming connections from clients (not

3. Shutdown: Connection is closed and stops waiting for connections.

The class [ara::com::raw](#page-9-22) defines a RawDataStream class for reading and writing binary data streams over a network connection using sockets. The client side is an object of the class [ara::com::raw::RawDataStreamClient](#page-9-23) and the server side is [ara::com::raw::-](#page-9-24)

89 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

2. ReadData/WriteData: Receives or sends data

2. ReadData/WriteData: Receives or sends data

3. Shutdown: Connection is closed.

needed for UDP)

sockets.

sequence:

• As client

• As server

<span id="page-88-1"></span>**5.6.3 Class and Model**

[RawDataStreamServer](#page-9-24)

<span id="page-88-2"></span>**5.6.3.1 Class and signatures**

ara::com middleware services.

<span id="page-88-0"></span>**5.6.2 Functional description**

but the client cannot wait for connections.

The constructor takes as input the instance specifier qualifying the network binding and

Destructor of RawDataStream. If the connection is still open, it will be shut down before destroying the RawDataStream object.Destructor of RawDataStream. If the connection

The manifest defines the parameters of the Raw Data Stream deployment on the net-

The [RawDataStreamMapping](#page-9-25) defines the actual transport that raw data uses in the sub-classes of [EthernetRawDataStreamMapping.](#page-9-26) It also defines which local- and remote network endpoints (IP addresses) and ports to use for the communication, and if

In principle, Raw Data Streaming can use any transport protocol but currently only TCP

The local IP address is defined in the attribute communicationConnector (type EthernetCommunicationConnector), and the protocol and port is defined in the following attributes of the sub-class [EthernetRawDataStreamMapping](#page-9-26) with type Pos-

At least one of the two previous attributes has to be defined. The socketOption attribute allows to specify non-formal socket options that might only be valid for specific platforms. This is defined as an array of strings and the possible values are platform

Remote credentials for the different use cases are defined in attributes RawDataStreamUdpCredentials and RawDataStreamUdpTcpCredentials. See TPS

90 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

is still open, it will be shut down before destroying the RawDataStream object.

RawDataStreamClient(const ara::com::InstanceSpecifier\& instance); RawDataStreamServer(const ara::com::InstanceSpecifier\& instance);

**5.6.3.1.1 Constructor**

<span id="page-89-0"></span>**5.6.3.2 Destructor**

parameters for the instance.

~RawDataStreamClient(); ~RawDataStreamServer();

<span id="page-89-1"></span>**5.6.3.3 Manifest Model**

unicast or multicast is used.

and UDP are supported.

• localTcpPort

• localUdpPort

and vendor specific.

Manifest [\[2\]](#page-7-1) for details.

itiveInteger:

work.

The [EthernetRawDataStreamMapping](#page-9-26) also has an attribute regarding security, where TLS secure communication properties for the Raw Data Stream connection can be

Detailed information about the methods of [ara::com::raw::RawDataStream](#page-9-22) can be

All Connect/WaitForConnection/Read/Write methods of RawDataStream clients and servers have an optional input parameter for the timeout. This argument defines the timeout of the method in milliseconds. The type is std::chrono::milliseconds.

If timeout is specified is > 0 the method call will return a timeout error if the time to

The API methods are synchronous, so they will block until the method returns or until

The server side of the Raw Data Stream is ready to be connected from a client. No connection from clients can be established until this method is called in the server. It is

This method initializes the socket and establishes a connection to the TCP server. In the case of UDP, no connection needs to be established, and the operation will do nothing. Incoming and outgoing packets are restricted to the specified local and remote

91 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

If timeout is 0 or not specified the operation will block until it returns.

This method is available only in the server side of the Raw Data Stream.

This method is available only in the client side of the Raw Data Stream.

only used if TCP is used. For UDP this operation will do nothing.

defined:

• tlsSecureComProps

<span id="page-90-1"></span>**5.6.4.1 Timeout parameter**

<span id="page-90-2"></span>**5.6.4.2 Methods**

timeout is reached.

**5.6.4.2.2 Connect**

addresses.

**5.6.4.2.1 WaitForConnection**

<span id="page-90-0"></span>**5.6.4 Methods of class RawDataStream**

found in chapter Raw Data Stream API of [\[1\]](#page-7-0).

perform the operation exceeds the timeout limit.

The socket configurations are specified in the manifest which is accessed through the

This method shuts down communication. It is available from both client and server

This method reads bytes from the socket connection. The maximum number of bytes

If the operation worked, it returns a struct with a pointer to the memory containing the

In case of an error it retuns an ara::Core::ErrorCode from ara::com::RawEr-

• Stream Not Connected: If the connection is not yet established (TCP only).

This method writes bytes to the socket connection. The data is provided as a buffer with the data parameter. The number of bytes to write is provided in the length parameter.

92 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• Interrupted By Signal: The operation was interrupted by the system.

• Communication Timeout: No data was read until the timeout expiration.

to read is provided with the parameter length. The timeout parameter is optional.

ara::core::Result<ReadDataResult> ReadData(size\_t length);

std::unique\_ptr<ara::core::Byte[]> data;

ara::core::Result<ReadDataResult> ReadData(

read data and the actual number of read bytes.

size\_t numberOfBytes;

An optional timeout parameter can also be used.

std::chrono::milliseconds timeout);

ara::core:Result<void> Connect(std::chrono::milliseconds timeout);

InstanceSpecifer provided in the constructor.

ara::core:Result<void> Connect();

ara::core:Result<void> Shutdown();

size\_t length,

struct ReadDataResult{

}

rorDomain:

**5.6.4.2.5 WriteData**

**5.6.4.2.3 Shutdown**

**5.6.4.2.4 ReadData**

sides of the Raw Data Stream.

ara::core:Result<size\_t> WriteData(

ara::core:Result<size\_t> WriteData(

error, it will return a ara::Core::ErrorCode:

size\_t length);

size\_t length,

<span id="page-92-0"></span>**5.6.5 Security**

<span id="page-92-1"></span>**5.6.6 Safety**

Data Streaming Interface.

the RawDataStream interface.

<span id="page-92-2"></span>**5.6.7 Hints for implementers**

derlying Sockets API (e.g. POSIX Sockets).

std::unique\_ptr<ara::core::Byte[]> data,

std::unique\_ptr<ara::core::Byte[]> data,

If the operation worked, it will return the actual number of bytes written. In case of an

• Stream Not Connected: If the connection is not yet established (TCP only).

• Communication Timeout: No data was written until the timeout expiration.

Raw Data Stream communication can be transported using TCP and UDP. Therefore different security mechanisms have to be available to secure the stream communication. Currently the security protocols TLS, DTLS, IPSec and MACsec are available.

All security functions are configurable in the deployment and mapping model of Raw

If sensor data must fulfill security requirements, security extensions have to be used.

The RawDataStream interface only transmits raw data without any data type information. Therefore Raw Data Stream interface cannot provide any data protection, such as E2E protection. If it is required it must be implemented in the application that uses

Implementation of Raw Data Streaming interface should be independent from the un-

93 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• Interrupted By Signal: The operation was interrupted by the system.

Access control to Raw Data Streams can also be defined by the IAM.

std::chrono::milliseconds timeout);

ApplicationPowerMode

ApplicationPowerMode

Client ID

Client ID

Client ID

ApplicationPowerMode

<span id="page-93-0"></span>**5.7 Communication Groups**

**S M** ApplicationPowerMode

Client IDs

The Communication Group (CG) is a composite service template defined by AUTOSAR. It provides a communciation framework which allows to communicate peer to peer and in broadcast mode between AUTOSAR applications. The Communication Group has one server and multiple clients. The server sends messages to the clients in peer to peer and or in broadcast mode. The clients can response to a message. The server of a Communication Groups knows all clients connected to the Communication Group by any time. Therefore, the server can directly communicate to a certain client.

**COM**

**Figure 5.3: Communication Group Abstract for State Management**

• A dedicated Server ServiceInterface with the category value [COMMUNI-](#page-9-27)

• A dedicated Client ServiceInterface with the category value [COMMUNI-](#page-9-28)

A Communcation Group server connects to the Communcation Group using the Service Proxy of the Server ServiceInterface and a Communcation Group client connects to the Communication Group using the Service Skeleton of the Client Servi-

94 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The Communication Group provides two ServiceInterfaces.

[CATION\\_GROUP\\_SERVER,](#page-9-27) implemented as Skeleton.

[CATION\\_GROUP\\_CLIENT,](#page-9-28) implemented as Proxy.

ceInterface. See also the figure below.

<span id="page-93-1"></span>**5.7.1 Objective**

**cmp Later**

<span id="page-93-2"></span>**5.7.2 Realization**

AUTOSAR AP R22-11

**Activ e Client 1**

**Activ e Client 2**

**Activ e Client 3**

Confidential C

AUTOSAR AP R22-11

Confidential C

**Figure 5.4: Communication Group**

Note: Message types of a Communciation Group are defined with the Communciation

The initial usage of the Communcation Group has been Adaptive State Management applications. The SWS\_StateManagement [\[4\]](#page-7-3) specification has defined two Communication Groups, named: [PowerMode](#page-11-7) and [DiagnosticReset.](#page-11-8) The usage scope of the State Management Communication Groups are applications within a machine only. But from design point of view, a Communication Group supports the connection of local and remote applications (CP and AP). The figure below presents a local and remote

95 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Group meta-model, see also following chapters.

scenarios for Communication Groups.

<span id="page-94-0"></span>**5.7.3 Usage Scope**

AUTOSAR AP R22-11

Confidential C

**Figure 5.5: Communication Group within a Vehicle**

• only one Service Skeleton instantiation of type Communication Group server ( ServiceInterface with the category value [COMMUNICATION\\_GROUP\\_-](#page-9-27)

Note: Today there is the constraint that only one Communication server can con-

• multiple Service Proxy instantiations of type Communication Group client( ServiceInterface with the category value [COMMUNICATION\\_GROUP\\_-](#page-9-28)

Note: The number of Service Proxy instantiations is implementation and use case dependent. The theoretical limit (not considering for memory space requirements) is the available number of Communication client *Client\_IDs*. On the other side there might be Safety requirements which force the design to support

96 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

nect to the Communication Group server ServiceInterface.

a limited known number of Communication Group clients.

<span id="page-95-0"></span>**5.7.4 Special Topics**

<span id="page-95-1"></span>**5.7.4.1 Architecture**

[SERVER\)](#page-9-27).

[CLIENT\)](#page-9-28).

As before described the Communcation Group contains

<span id="page-96-0"></span>**5.7.4.2 Remote Connection**

and Adaptive platforms.

ServiceInterfaces.

<span id="page-96-1"></span>**5.7.4.3 Service Versioning**

As mentioned before the Communication Group server or clients can be remote from the Communication Group instance. This is supported since the Communication Group is designed as composite service. Therefore also no limit in terms of AUTOSAR Classic

Service contract versioning is supported by the Communication Group by the according

97 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

This selection of tutorials shows some minimal examples on how to use the fundamen-

The [ara::com](#page-9-1) model elements related to both design and deployment are included in the Manifest. Since not all the model elements are relevant in all the development

• **Machine Manifest:** Specifies where the Adaptive AUTOSAR Software Stack is running. In the MachineDesign the Communication System structure is specified. This includes CommunicationConnectors and NetworkEndpoints.

• **[SI](#page-11-1) Manifest:** Specifies the events, methods and fields that a Service provides.

• **Execution Manifest:** Specifies the information related to the deployment of the applications. This includes Executables and Processes. The executable refer-

• **RPortPrototypes and PPortPrototypes:** The rootSwComponentPrototype has an Application Type that defines PPortPrototypes and RPortProto-

Assuming that the previously mentioned partitions of the Manifest exist, the following sections describe the deployment of [SI](#page-11-1) and ServiceInstance. Finally the most

The [SI](#page-11-1) Deployment describes how the [SI](#page-11-1) will communicate over the network. The

• Reference to the network binding used in the [SI](#page-11-1) Deployment (e.g. SOME/IP,

• Deployment information for the Events, Methods and Fields. This includes IDs

98 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

and any Network Binding specific information (e.g. Transport Protocol)

**<SHORT-NAME>**MyInterface\_SOMEIP**</SHORT-NAME>**

**<SHORT-NAME>**ServiceInterfaceDeployments**</SHORT-NAME>**

**<SOMEIP-SERVICE-INTERFACE-DEPLOYMENT>**

<span id="page-97-0"></span>**6 Tutorials**

tals and features of ara::com.

<span id="page-97-1"></span>**6.1 Usage of Service Interfaces**

phases, the Manifest can be divided in different partitions:

ences an rootSwComponentPrototype.

<span id="page-97-2"></span>**6.1.1 Service Interface Deployment**

following information must be provided:

DDS)

• [SI](#page-11-1) ID

**<AR-PACKAGE>**

**<ELEMENTS>**

types and they reference the corresponding [SI](#page-11-1)

For all the details about the manifest specification please see the [\[2\]](#page-7-1).

relevant aspects related with the implementation are also introduced.

Identifiable

«enumeration» SerializationTechnologyEnum

+set 0..1

SomeipMethodDeployment

 someip signalBased

+ maximumSegmentLengthRequest: PositiveInteger [0..1] + maximumSegmentLengthResponse: PositiveInteger [0..1]

ServiceMethodDeployment

+ burstSizeRequest: PositiveInteger [0..1] + burstSizeResponse: PositiveInteger [0..1]

SomeipFieldDeployment

+ methodId: PositiveInteger [0..1] + separationTimeRequest: TimeValue [0..1] + separationTimeResponse: TimeValue [0..1] + transportProtocol: TransportLayerProtocolEnum [0..1]

+get 0..1

**<EVENT-DEPLOYMENTS>**

**</EVENT-DEPLOYMENTS>**

**</ELEMENTS>**

UploadablePackageElement ServiceInterfaceDeployment

SomeipServiceInterfaceDeployment + serviceInterfaceId: PositiveInteger [0..1]

+eventDeployment

0..\*

«enumeration» TransportLayerProtocolEnum

<span id="page-98-0"></span>**6.1.2 Service Instance Deployment**

SomeipServiceVersion + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger

Endpoints and to Machine.

**<AR-PACKAGE>**

PortPrototype and Process.

 udp tcp

+serviceInterfaceVersion 0..1

**</AR-PACKAGE>**

**<SERVICE-INTERFACE-VERSION>**

**</SERVICE-INTERFACE-VERSION> </SOMEIP-SERVICE-INTERFACE-DEPLOYMENT>**

[0..1]

[0..1] + transportProtocol:

0..\* +eventGroup

<span id="page-98-1"></span>SomeipEventGroup + eventGroupId: PositiveInteger [0..1]

**<SOMEIP-EVENT-DEPLOYMENT>**

**<EVENT-ID>**1**</EVENT-ID>**

**<MAJOR-VERSION>**1**</MAJOR-VERSION> <MINOR-VERSION>**0**</MINOR-VERSION>**

> Identifiable ServiceEventDeployment

+fieldDeployment

0..\*

SomeipEventDeployment + burstSize: PositiveInteger [0..1] + eventId: PositiveInteger [0..1] + maximumSegmentLength: PositiveInteger

+ separationTime: TimeValue [0..1] + serializer: SerializationTechnologyEnum

TransportLayerProtocolEnum [0..1]

Identifiable

**Figure 6.1: SOME/IP Service Insterface Deployment**

The Service Instance Deployment consists of Service Instance mapping to Application

The mapping to ApplicationEndpoints connects a ServiceInstance to a

99 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**<SHORT-NAME>**ServiceInstanceToPortPrototypeMappings**</SHORT-NAME>**

+event 0..\* +notifier 0..1

**</SOMEIP-EVENT-DEPLOYMENT>**

**<SHORT-NAME>**Counter\_SOMEIP**</SHORT-NAME>**

**<TRANSPORT-PROTOCOL>**UDP**</TRANSPORT-PROTOCOL>**

**<SERVICE-INTERFACE-REF DEST=**"SERVICE-INTERFACE"**>**/myExample/ ServiceInterfaces/myInterface**</SERVICE-INTERFACE-REF>**

**<SERVICE-INTERFACE-ID>**99**</SERVICE-INTERFACE-ID>**

**Listing 6.1: Example Service Interface Deployment**

**<EVENT-REF DEST=**"VARIABLE-DATA-PROTOTYPE"**>**/myExample/ ServiceInterfaces/myInterface/Counter**</EVENT-REF>**

Identifiable

0..\*

+methodDeployment

ServiceFieldDeployment

**<ELEMENTS>**

**</ELEMENTS>**

UploadablePackageElement

ServiceInstanceToPortPrototypeMapping

**</AR-PACKAGE>**

Connector. **<AR-PACKAGE>**

**<ELEMENTS>**

**<SERVICE-INSTANCE-TO-PORT-PROTOTYPE-MAPPING>**

**/TARGET-PORT-PROTOTYPE-REF>**

Processes/myProcess**</PROCESS-REF>**

**</SERVICE-INSTANCE-TO-PORT-PROTOTYPE-MAPPING>**

«atpUriDef»

«instanceRef,atpUriDef»

«atpSplitable»

**<SOMEIP-SERVICE-INSTANCE-TO-MACHINE-MAPPING>**

**COMMUNICATION-CONNECTOR-REF>**

**<SERVICE-INSTANCE-REFS>**

**</SERVICE-INSTANCE-REFS> <UDP-PORT>**33222**</UDP-PORT>**

+processDesign 0..1

+portPrototype

0..1

+process 0..1

**<SHORT-NAME>**ServiceInstanceToMachineMappings**</SHORT-NAME>**

+serviceInstance 0..1

**<PORT-PROTOTYPE-IREF>**

**</PORT-PROTOTYPE-IREF>**

**<SHORT-NAME>**ProvidedServiceInstance\_toPort**</SHORT-NAME>**

PROTOTYPE"**>**/myExample/Executables/myExecutable/

myExample/Machines/myMachine/ServiceInstances/

**<TARGET-PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/apd/

**<PROCESS-REF DEST=**"PROCESS"**>**/apd/Machines/PublisherMachine/

ProvidedSomeipServiceInstance**</SERVICE-INSTANCE-REF>**

**Listing 6.2: Example Service Interface Manifest**

UploadablePackageElement AdaptivePlatformServiceInstance

+ preMapping: Boolean [0..1]

**Figure 6.2: Service Instance to Port Prototype Mapping**

The mapping to a Machine connects the ServiceInstance to a Communication-

**<SHORT-NAME>**ProvidedServiceInstance\_toMachine**</SHORT-NAME>**

myExample/Machines/myMachine/ServiceInstances/

**<COMMUNICATION-CONNECTOR-REF DEST=**"ETHERNET-COMMUNICATION-CONNECTOR "**>**/myExample/MachineDesigns/myMachineDesign/myConnector**</**

**<SERVICE-INSTANCE-REF DEST=**"PROVIDED-SOMEIP-SERVICE-INSTANCE"**>**/

ProvidedSomeipServiceInstance**</SERVICE-INSTANCE-REF>**

100 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**<SERVICE-INSTANCE-REF DEST=**"PROVIDED-SOMEIP-SERVICE-INSTANCE"**>**/

**<CONTEXT-ROOT-SW-COMPONENT-PROTOTYPE-REF DEST=**"ROOT-SW-COMPONENT-

mySwComponentPrototype**</CONTEXT-ROOT-SW-COMPONENT-PROTOTYPE-REF>**

AdaptiveApplicationSwComponentTypes/Publisher/myInterface\_PPort**<**

AtpBlueprintable AtpPrototype

ARElement

Process + functionClusterAffiliation: String [0..1] + numberOfRestartAttempts: PositiveInteger [0..1]

AbstractExecutionContext

+serviceInterfaceDeployment

0..1

PortPrototype

ProcessDesign

+design 0..1

AUTOSAR AP R22-11

UploadablePackageElement ServiceInterfaceDeployment

Identifiable

+serviceInterfaceDeployment

0..1

AtpStructureElement FibexElement

CommunicationConnector

+communicationConnector 0..\*

MachineDesign + accessControl: AccessControlEnum [0..1] + pncPrepareSleepTimer: TimeValue [0..1] + pnResetTimer: TimeValue [0..1]

«atpSplitable»

+ createEcuWakeupSource: Boolean [0..1] + pncFilterArrayMask: PositiveInteger [0..\*] {ordered}

UploadablePackageElement AdaptivePlatformServiceInstance

**Figure 6.3: Service InstanceToMachineMapping**

The CommunicationConnector references a NetworkEndpoint that includes Ad-

**<COMMUNICATION-CONNECTOR-REF DEST=**"ETHERNET-COMMUNICATION-CONNECTOR"**>**/myExample/MachineDesigns/myMachineDesign/

myConnector**</COMMUNICATION-CONNECTOR-REF>**

**<DEFAULT-GATEWAY>**192.168.7.1**</DEFAULT-GATEWAY> <IPV-4-ADDRESS>**192.168.7.2**</IPV-4-ADDRESS> <NETWORK-MASK>**255.255.255.0**</NETWORK-MASK>**

101 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**</SOMEIP-SERVICE-INSTANCE-TO-MACHINE-MAPPING>**

+serviceInstance

+communicationConnector

**<SHORT-NAME>**CommunicationClusters**</SHORT-NAME>**

**<SHORT-NAME>**myChannel**</SHORT-NAME>**

**<FULLY-QUALIFIED-DOMAIN-NAME/> <NETWORK-ENDPOINT-ADDRESSES>**

**</NETWORK-ENDPOINT-ADDRESSES>**

**<IPV-4-CONFIGURATION>**

**</IPV-4-CONFIGURATION>**

**</NETWORK-ENDPOINT> <NETWORK-ENDPOINT>**

**<COMMUNICATION-CONNECTOR-REF-CONDITIONAL>**

**</COMMUNICATION-CONNECTOR-REF-CONDITIONAL>**

**<SHORT-NAME>**myMachineEndpoint**</SHORT-NAME>**

0..\*

0..1

+machineDesign

0..1

ARElement AtpStructureElement

**Listing 6.3: Example Service Instance to Machine Mapping**

**</ELEMENTS>**

Machine + trustedPlatformExecutableLaunchBehavior: TrustedPlatformExecutableLaunchBehaviorEnum

UploadablePackageElement ServiceInstanceToMachineMapping

dress, Network Mask and Gateway.

**<PHYSICAL-CHANNELS>**

**<COMM-CONNECTORS>**

**</COMM-CONNECTORS> <NETWORK-ENDPOINTS> <NETWORK-ENDPOINT>**

**<SHORT-NAME>**myNet**</SHORT-NAME> <ETHERNET-CLUSTER-VARIANTS> <ETHERNET-CLUSTER-CONDITIONAL>**

**<ETHERNET-PHYSICAL-CHANNEL>**

**</AR-PACKAGE>**

[0..1]

**<AR-PACKAGE>**

**<ELEMENTS>**

**<ETHERNET-CLUSTER>**

AUTOSAR AP R22-11

UploadablePackageElement ServiceInterfaceDeployment

**<SHORT-NAME>**mySDEndpoint**</SHORT-NAME>**

**<IPV-4-ADDRESS>**224.244.224.245**</IPV-4-ADDRESS>**

**Listing 6.4: Example Service Interface Manifest**

+communicationConnector

0..\*

FibexElement

«atpSplitable»

Identifiable

Ipv4Configuration + assignmentPriority: PositiveInteger [0..1] + defaultGateway: Ip4AddressString [0..1] + dnsServerAddress: Ip4AddressString [0..\*] + ipAddressKeepBehavior: IpAddressKeepEnum [0..1]

**Figure 6.4: Network Connection**

102 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

+ ipv4Address: Ip4AddressString [0..1] + ipv4AddressSource: Ipv4AddressSourceEnum [0..1] + networkMask: Ip4AddressString [0..1] + ttl: PositiveInteger [0..1]

«atpVariation» CommunicationCluster + baudrate: PositiveUnlimitedInteger [0..1] + protocolName: String [0..1] + protocolVersion: String [0..1]

AtpStructureElement FibexElement

PhysicalChannel

**<FULLY-QUALIFIED-DOMAIN-NAME/> <NETWORK-ENDPOINT-ADDRESSES>**

**</NETWORK-ENDPOINT-ADDRESSES>**

**<IPV-4-CONFIGURATION>**

**</IPV-4-CONFIGURATION>**

**</NETWORK-ENDPOINT> </NETWORK-ENDPOINTS> </ETHERNET-PHYSICAL-CHANNEL>**

**</ETHERNET-CLUSTER-CONDITIONAL> </ETHERNET-CLUSTER-VARIANTS>**

> MachineDesign + accessControl: AccessControlEnum [0..1] + pncPrepareSleepTimer: TimeValue [0..1] + pnResetTimer: TimeValue [0..1]

**</PHYSICAL-CHANNELS>**

**</ETHERNET-CLUSTER>**

**</ELEMENTS> </AR-PACKAGE>**

> ---

-

 -

+physicalChannel 1..\*

«atpVariation,atpSplitable»

AUTOSAR AP R22-11

Identifiable

Identifiable

CommunicationConnector

EthernetCommunicationConnector + maximumTransmissionUnit: PositiveInteger [0..1] + neighborCacheSize: PositiveInteger [0..1] + pathMtuEnabled: Boolean [0..1] + pathMtuTimeout: TimeValue [0..1]

Ipv6Configuration + assignmentPriority: PositiveInteger [0..1] + defaultRouter: Ip6AddressString [0..1] + dnsServerAddress: Ip6AddressString [0..\*] + enableAnycast: Boolean [0..1] + hopCount: PositiveInteger [0..1]

+networkEndpointAddress 1..\*

+ ipAddressKeepBehavior: IpAddressKeepEnum [0..1] + ipAddressPrefixLength: PositiveInteger [0..1] + ipv6Address: Ip6AddressString [0..1]

+ ipv6AddressSource: Ipv6AddressSourceEnum [0..1]

+ createEcuWakeupSource: Boolean [0..1] + pncFilterArrayMask: PositiveInteger [0..\*] {ordered}

NetworkEndpoint

+unicastNetworkEndpoint 0..\*

+ fullyQualifiedDomainName: String [0..1] + priority: PositiveInteger [0..1]

+networkEndpoint 0..\*

«atpSplitable»

EthernetPhysicalChannel NetworkEndpointAddress

Application 2 Service requester

<span id="page-102-0"></span>**6.1.3 Service Implementation**

offer the service:

of elements:

Application 1 Service provider

ara::core::Result<void> OfferService();

<ProxyClassName>::HandleType>>

<ProxyClassName>::HandleType>>

• Empty: No Service Instance was found

• One: A single Service instance was found

• Several: Multiple Service instances were found

offer

call

Services are implemented in an application layer and are also used by the other applications. To enable the communication between both applications the Service Discovery protocol is used.

> Service Registry

**Figure 6.5: Service Discovery**

The Communication Management provides a method in the Service Skeleton class to

After the method OfferService() has been called, the service can be found by the applications. The Communication Management provides in the Service Proxy class a methods to find a service according to the [InstanceIdentifier](#page-9-12) or InstanceSpecifier:

These methods return a ServiceHandleContainer that can have different number

103 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

static ara::core::Result<ara::com::ServiceHandleContainer<

static ara::core::Result<ara::com::ServiceHandleContainer<

FindService(ara::com::InstanceIdentifier instance);

FindService(ara::core::InstanceSpecifier instance);

find

The example in [5.5](#page-47-0) (lines 52 - 60) shows how to create a Service Proxy using

A Service Handler gives access to all the events, methods and fields of the service. For the events, the application has to subscibe to the events using the corresponding

The application code for the Service Proxy and Skeleton is generated according to the [SI](#page-11-1) defined in the Manifest. An example of the generated code for the Proxy

InstanceSpecifier is a core concept defined in [\[3\]](#page-7-2), representing a "/"-separated list of shortNames of model elements conforming an absolute path to an specific model element. In less formal terms, Instance Specifiers bridge Adaptive Platform models and applications, allowing application code to unequivocally reference resource

The instances referenced by Instance Specifiers may be of many different kinds: provided or required service instances, key/value or file stores, or cryptographic resources,

In the C++ language binding of the Adaptive Platform, the InstanceSpecifier class

• It is comparable against StringView and other InstanceSpecifier objects.

Considering these characteristics, the only way to create a new InstanceSpecifier object that's not a copy or a move of an existing one is to do so from a StringView

In practice, the contents of such StringView are syntactically but not semantically checked upon construction. This means that construction succeeds as long as the source StringView object contains a "/"-separated list of names conformed only of valid characters. Whether the path described by such list is actually valid in the model

104 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

See listing [4.2](#page-23-0) in chapter [subsection](#page-21-2) [4.8.1](#page-21-2) for more detailed information.

ara::core:Result<void> Event::Subscribe(size\_t maxSampleCount);

method setting also the size of the cache for this event :

void Event::Unsubscribe();

<span id="page-103-0"></span>**6.2 Usage of InstanceSpecifier**

instances defined by the system model.

• It is **not** default constructible.

• It is explicitly convertible to StringView.

• It is copiable and movable.

to name a few.

object.

has several common traits:

To unsubscribe to an event the Unsubscribe method must be used:

Class can be found in the [5.2](#page-29-2) and for the Skeleton Class in [5.12](#page-63-2)

The example in [5.5](#page-47-0) (lines 62 - 64) shows how to subscribe for an event.

FindService().

from which the application derives, is something that will be checked by the different functional clusters when attempting to access or instantiate resources pointed by the

The following examples show the way in which, according to [\[1\]](#page-7-0), InstanceSpecifiers might be used to instantiate and access services via skeleton and proxy classes.

Instance specifiers point to instances of port prototypes associated with a service. Therefore multiple instance specifiers for each PortPrototype can be created. In the examples below, *SwComponentInstance\_0* and *SwComponentInstance\_1* are 2 instantiations of the the same SwComponentPrototype, containing the RPortPro-

class TireSkeletonImplementation : public ara::com::sample::skeleton::

const ara::core::InstanceSpecifier tire0\_Instance{"/ServerExe/

const ara::core::InstanceSpecifier tire1\_Instance{"/ServerExe/

// Sleep while Skeleton instances run, process requests, etc.

 const ara::core::InstanceSpecifier tire0\_Instance{"/ClientExe/ RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentInstance\_0/RPort\_3"}; const ara::core::InstanceSpecifier tire1\_Instance{"/ClientExe/ RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentInstance\_1/RPort\_3"};

 auto tire0\_handles = Proxy::FindService(tire0\_Instance).ValueOrThrow(); auto tire1\_handles = Proxy::FindService(tire1\_Instance).ValueOrThrow();

105 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentInstance\_0/PPort\_3"};

RootSWCP\_0/Comp\_Lvl1/Comp\_Lvl2/SwComponentInstance\_1/PPort\_3"};

**Listing 6.5: Example Usage of Instance Specifiers with Skeletons**

InstanceSpecifier in question.

 #include "ara/core/instance\_specifier.h" #include "ara/com/sample/tire\_skeleton.h"

using TireSkeleton::TireSkeleton;

// Implement service interface methods, if any

 TireSkeletonImplementation tire0(tire0\_Instance); TireSkeletonImplementation tire1(tire1\_Instance);

using Proxy = ara::com::sample::proxy::TireProxy;

 #include "ara/core/instance\_specifier.h" #include "ara/com/sample/tire\_proxy.h"

totype *RPort\_3*:

TireSkeleton

{

 }; 

{

}

{

int main()

return 0;

int main()

<sup>14</sup> Proxy tire0(tire0\_handles[0]); <sup>15</sup> Proxy tire1(tire1\_handles[0]);

other implementation-specific means.

of the port associated with that service.

<sup>1</sup> #include "ara/core/instance\_specifier.h" <sup>2</sup> #include "ara/com/sample/radar\_proxy.h"

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<EXECUTABLE>**

**<SHORT-NAME>**apd**</SHORT-NAME>**

**<SHORT-NAME>**da**</SHORT-NAME>**

**<SHORT-NAME>**fusionExe**</SHORT-NAME> <CATEGORY>**APPLICATION\_LEVEL**</CATEGORY>**

**<ROOT-SW-COMPONENT-PROTOTYPE>**

<sup>6</sup> using Proxy = ara::com::sample::proxy::radarProxy;

<sup>9</sup> auto res = Proxy::FindService(portSpecifier);

<sup>8</sup> ara::core::InstanceSpecifier portSpecifier{"fusionExe/fusion/

<sup>17</sup> // Call methods, subscribe to events, etc.

**Listing 6.6: Example Usage of Instance Specifiers with Proxies**

In these examples the AUTOSAR Adaptive implementation manages process-specific manifests with isolated contexts. These can be dictated on process startup via e.g. command line arguments, environment variables, working directory contents or any

<span id="page-105-0"></span>**6.2.1 Modeling and configuration/mapping over Manifest from user perspective**

The InstanceSpecifier used for finding a service maps to the particular instance

**Listing 6.7: CPP Example Usage with FindService**

In the Application Design, the Executable node specifies its RootSwComponentPrototype. In turn the SwComponentPrototype defines one or more Port-

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

106 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

16

18

<sup>20</sup> }

3 4

<sup>11</sup> }

<sup>5</sup> int main() {

radar\_RPort"};

<sup>7</sup> // ...

<sup>10</sup> //....

Prototype.

**<AR-PACKAGES> <AR-PACKAGE> <AR-PACKAGE>**

<sup>19</sup> return 0;

**<SHORT-NAME>**fusion**</SHORT-NAME>**

**<ADAPTIVE-APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**fusion**</SHORT-NAME>**

**</ADAPTIVE-APPLICATION-SW-COMPONENT-TYPE>**

**<SOMEIP-SERVICE-INTERFACE-DEPLOYMENT> <SHORT-NAME>**radar\_Someip**</SHORT-NAME>**

**</SOMEIP-SERVICE-INTERFACE-DEPLOYMENT>**

See [Figure](#page-98-1) [6.1](#page-98-1) for the SOME/IP Service Interface Deployment.

ServiceInstanceId, in the example below this value is 19.

**<SHORT-NAME>**apd**</SHORT-NAME>**

**<SHORT-NAME>**da**</SHORT-NAME>**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AR-PACKAGE>**

**<AR-PACKAGE> <ELEMENTS>**

**<AR-PACKAGE>**

**<AR-PACKAGES> <AR-PACKAGE>** **<SHORT-NAME>**radar\_RPort**</SHORT-NAME>**

/radar**</REQUIRED-INTERFACE-TREF>**

**Listing 6.8: Path towards port instance**

The mapping between a RequiredServiceInstance and an InstanceSpecifier is done via the *Service Instance Manifest*. In the Service Instance Manifest the ServiceInstanceToPortPrototypeMapping defines which *Service Instance* is associated with a certain port inside a specific RootSwComponentPrototype. The RequiredServiceInstance specifies the InstanceId as Require-

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

**<SHORT-NAME>**instance**</SHORT-NAME>**

**<SOMEIP-SERVICE-INSTANCE-TO-MACHINE-MAPPING>**

107 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**</ROOT-SW-COMPONENT-PROTOTYPE>**

**<R-PORT-PROTOTYPE>**

**</R-PORT-PROTOTYPE>**

**<!-- ...... -->**

**</EXECUTABLE>**

**<PORTS>**

**</PORTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGE> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**<APPLICATION-TYPE-TREF DEST=**"ADAPTIVE-APPLICATION-SW-

COMPONENT-TYPE"**>**/apd/da/fusion**</APPLICATION-TYPE-TREF>**

**<REQUIRED-INTERFACE-TREF DEST=**"SERVICE-INTERFACE"**>**/apd/da

**<SHORT-NAME>**radar\_RequiredServiceInstance\_toMachine**</**

/fusionCommunicationConnector**</COMMUNICATION-**

COMMUNICATION-CONNECTOR"**>**/apd/da/fusionMachineDesign

**<SERVICE-INSTANCE-REF DEST=**"REQUIRED-SOMEIP-SERVICE-

radar\_RequiredSomeipServiceInstance**</SERVICE-**

**<SHORT-NAME>**radar\_RequiredServiceInstance\_toPort**</SHORT**

**<CONTEXT-ROOT-SW-COMPONENT-PROTOTYPE-REF DEST=**"ROOT-SW-COMPONENT-PROTOTYPE"**>**/apd/da/fusionExe/fusion**</**

**CONTEXT-ROOT-SW-COMPONENT-PROTOTYPE-REF> <TARGET-PORT-PROTOTYPE-REF DEST=**"R-PORT-PROTOTYPE"**>**/ apd/da/fusion/radar\_RPort**</TARGET-PORT-PROTOTYPE-**

**<PROCESS-REF DEST=**"PROCESS"**>**/apd/da/fusion\_instance1**</**

**<SERVICE-INSTANCE-REF DEST=**"REQUIRED-SOMEIP-SERVICE-

radar\_RequiredSomeipServiceInstance**</SERVICE-**

**<SHORT-NAME>**radar\_RequiredSomeipServiceInstance**</SHORT-**

**<SERVICE-INTERFACE-DEPLOYMENT-REF DEST=**"SOMEIP-SERVICE-

radar\_Someip**</SERVICE-INTERFACE-DEPLOYMENT-REF>**

INTERFACE-DEPLOYMENT"**>**/apd/da/deployment/

**<REQUIRED-MINOR-VERSION>**0**</REQUIRED-MINOR-VERSION> <REQUIRED-SERVICE-INSTANCE-ID>**19**</REQUIRED-SERVICE-**

**<COMMUNICATION-CONNECTOR-REF DEST=**"ETHERNET-

INSTANCE"**>**/apd/da/instance/

**</SOMEIP-SERVICE-INSTANCE-TO-MACHINE-MAPPING> <SERVICE-INSTANCE-TO-PORT-PROTOTYPE-MAPPING>**

**SHORT-NAME>**

**CONNECTOR-REF> <SERVICE-INSTANCE-REFS>**

**INSTANCE-REF> </SERVICE-INSTANCE-REFS> <UDP-PORT>**33111**</UDP-PORT>**

**<PORT-PROTOTYPE-IREF>**

**</PORT-PROTOTYPE-IREF>**

INSTANCE"**>**/apd/da/instance/

**<REQUIRED-SOMEIP-SERVICE-INSTANCE>**

**</REQUIRED-SOMEIP-SERVICE-INSTANCE>**

**Listing 6.9: Service Instance Manifest specification of RequiredServiceInstance**

108 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**</SERVICE-INSTANCE-TO-PORT-PROTOTYPE-MAPPING>**

**PROCESS-REF>**

**INSTANCE-REF>**

**NAME>**

**</ELEMENTS> </AR-PACKAGE>**

**</AR-PACKAGE> </AR-PACKAGE>**

**</AR-PACKAGES>**

**</AUTOSAR>**

**<!-- ...... -->**

**INSTANCE-ID>**

**-NAME>**

**REF>**

Referrable

SomeipEventGroup + eventGroupId: PositiveInteger [0..1]

Identifiable

SomeipRequiredEventGroup

ARElement

RequestResponseDelay + maxValue: TimeValue + minValue: TimeValue

+requestResponseDelay 0..1

**Figure 6.6: SOME/IP Required Service Instance Deployment**

**Note**: An executable can be started multiple times. Each of the processes is started with a different Service Instance Manifest, therefore the mapping between an InstanceSpecifier and a RequiredServiceInstance will be different between

The InstanceSpecifier and the [InstanceIdentifier](#page-9-12) can be used to uniquely identify a provided service. This means that clients know which particular service instance they are communicating with. This information is lacking for provided services. Clients can't be uniquely identified with an [InstanceIdentifier,](#page-9-12) therefore the server can't know for sure with which client it communicates with. For most cases this is not a problem, however we envision that for safety this can be a problem. For these cases we recommend using the E2E parameter dataID of the method E2E\_check (see [PRS\_E2E\_00323]

The following section revamps the example shown in [6.2.1,](#page-105-0) depicting how multiple network bindings for a single PPortPrototype can be defined in the Application and Instance Manifests without altering the Adaptive Application's source code. In this case, we will add an additional DDS-based instatiation of the /apd/da/radar [SI](#page-11-1).

109 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

SomeipSdClientEventGroupTimingConfig + subscribeEventgroupRetryDelay: TimeValue [0..1] + subscribeEventgroupRetryMax: PositiveInteger [0..1]

+requiredEventGroup

«enumeration» ServiceVersionAcceptanceKindEnum minimumMinorVersion exactOrAnyMinorVersion

0..\*

+ timeToLive: PositiveInteger

+sdClientConfig 0..1 +eventGroup 0..1 +sdClientEventGroupTimingConfig 0..1

RequiredApServiceInstance

+ key: String

+capabilityRecord 0..\* {ordered}

TagWithOptionalValue

+ sequenceOffset: Integer [0..1] + value: String [0..1]

ARElement

<span id="page-108-0"></span>**6.2.2 Instance IDs only for provided Services**

<span id="page-108-1"></span>**6.3 Usage in context of MultiBinding**

RequiredSomeipServiceInstance + requiredMinorVersion: AnyVersionString [0..1] + requiredServiceInstanceId: AnyServiceInstanceId [0..1]

ServiceVersionAcceptanceKindEnum [0..1]

SomeipSdClientServiceInstanceConfig

InitialSdDelayConfig

+ initialDelayMaxValue: TimeValue + initialDelayMinValue: TimeValue + initialRepetitionsBaseDelay: TimeValue [0..1] + initialRepetitionsMax: PositiveInteger [0..1]

+ versionDrivenFindBehavior:

+blocklistedVersion 0..\*

SomeipServiceVersion + majorVersion: PositiveInteger [0..1] + minorVersion: PositiveInteger

+ priority: PositiveInteger [0..1]

+initialFindBehavior 0..1

the separate processes.

of [\[10\]](#page-7-9)).

To begin with, the Application Manifest is extended with an DdsServiceInterfaceDeployment, named radar\_Dds, portraying DDS-specific deployment ele-

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

ments of the [SI](#page-11-1):

**<AR-PACKAGES> <AR-PACKAGE> <AR-PACKAGE>**

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<EXECUTABLE>**

**</EXECUTABLE>**

**<PORTS>**

**</PORTS>**

**</ELEMENTS> </AR-PACKAGE> </AR-PACKAGE> </AR-PACKAGE> </AR-PACKAGES>**

**</AUTOSAR>**

**<SHORT-NAME>**apd**</SHORT-NAME>**

**<SHORT-NAME>**da**</SHORT-NAME>**

**<SHORT-NAME>**fusionExe**</SHORT-NAME> <CATEGORY>**APPLICATION\_LEVEL**</CATEGORY>**

**<SHORT-NAME>**fusion**</SHORT-NAME>**

**<ADAPTIVE-APPLICATION-SW-COMPONENT-TYPE> <SHORT-NAME>**fusion**</SHORT-NAME>**

**</ADAPTIVE-APPLICATION-SW-COMPONENT-TYPE>**

**<SOMEIP-SERVICE-INTERFACE-DEPLOYMENT> <SHORT-NAME>**radar\_Someip**</SHORT-NAME>**

**</SOMEIP-SERVICE-INTERFACE-DEPLOYMENT>**

**<DDS-SERVICE-INTERFACE-DEPLOYMENT> <SHORT-NAME>**radar\_Dds**</SHORT-NAME>**

**</DDS-SERVICE-INTERFACE-DEPLOYMENT>**

**<SHORT-NAME>**radar\_PPort**</SHORT-NAME>**

/radar**</PROVIDED-INTERFACE-TREF>**

**Listing 6.10: Path towards port instance**

110 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**<APPLICATION-TYPE-TREF DEST=**"ADAPTIVE-APPLICATION-SW-

COMPONENT-TYPE"**>**/apd/da/fusion**</APPLICATION-TYPE-TREF>**

**<PROVIDED-INTERFACE-TREF DEST=**"SERVICE-INTERFACE"**>**/apd/da

**<ROOT-SW-COMPONENT-PROTOTYPE>**

**</ROOT-SW-COMPONENT-PROTOTYPE>**

**<P-PORT-PROTOTYPE>**

**</P-PORT-PROTOTYPE>**

**<!-- ...... -->**

**<!-- ...... -->**

Identifiable

+fieldDeployment

0..\*

ServiceEventDeployment

«enumeration» DdsProtectionKindEnum

0..\*

+eventTopicAccessRule

+eventDeployment

+fieldTopicsAccessRule 0..1 +notifier 0..1

**Figure 6.7: DDS Service Interface Deployment**

In the Instance Manifest, separate sets of ServiceInstanceToMachineMapping, ServiceInstanceToPortPrototypeMapping and ProvidedService-Instance are listed, each defining SOME/IP and DDS-specific deployment param-

**<AUTOSAR xmlns=**"http://autosar.org/schema/r4.0" **xmlns:xsi=**"http://www.w3. org/2001/XMLSchema-instance" **xsi:schemaLocation=**"http://autosar.org/

0..1

See [Figure](#page-98-1) [6.1](#page-98-1) for the SOME/IP Service Interface Deployment.

UploadablePackageElement

0..1 +methodTopicsAccessRule

 none sign encryptAndSign signWithOriginAuthentication encryptAndSignWithOriginAuthentication

UploadablePackageElement ServiceInterfaceDeployment

eters.

**<AR-PACKAGES> <AR-PACKAGE>**

DdsServiceInterfaceDeployment + fieldReplyTopicName: String [0..1] + fieldRequestTopicName: String [0..1] + methodReplyTopicName: String [0..1] + methodRequestTopicName: String [0..1] + serviceInterfaceId: String [0..1] + transportProtocol: String [0..\*]

**<?xml version=**"1.0" **encoding=**"UTF-8"**?>**

schema/r4.0 AUTOSAR\_00049.xsd"**>**

**<AR-PACKAGE>**

**<AR-PACKAGE>**

**<ELEMENTS>**

**<SHORT-NAME>**apd**</SHORT-NAME>**

**<SHORT-NAME>**da**</SHORT-NAME>**

**<!-- For SOME/IP -->**

**SHORT-NAME>**

**CONNECTOR-REF> <SERVICE-INSTANCE-REFS>**

**<SHORT-NAME>**

**<SHORT-NAME>**instance**</SHORT-NAME>**

**<SOMEIP-SERVICE-INSTANCE-TO-MACHINE-MAPPING>**

111 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**<COMMUNICATION-CONNECTOR-REF DEST=**"ETHERNET-

radar\_ProvidedServiceInstance\_toMachine\_Someip**</**

/fusionCommunicationConnector**</COMMUNICATION-**

COMMUNICATION-CONNECTOR"**>**/apd/da/fusionMachineDesign

**<AR-PACKAGE>**

DdsTopicAccessRule + dataProtectionKind: DdsProtectionKindEnum [0..1] + enableDiscoveryProtection: Boolean [0..1] + enableLivelinessProtection: Boolean [0..1] + enableReadAccessControl: Boolean [0..1] + enableWriteAccessControl: Boolean [0..1] + metadataProtectionKind: DdsProtectionKindEnum [0..1] AUTOSAR AP R22-11

Identifiable

ServiceFieldDeployment

DdsFieldDeployment

DdsEventDeployment + topicName: String [0..1] + transportProtocol: String [0..\*]

**<SERVICE-INSTANCE-REF DEST=**"PROVIDED-SOMEIP-SERVICE-

radar\_ProvidedSomeipServiceInstance**</SERVICE-**

**<SHORT-NAME>**radar\_ProvidedServiceInstance\_toPort\_Someip

**<CONTEXT-ROOT-SW-COMPONENT-PROTOTYPE-REF DEST=**"ROOT-SW-COMPONENT-PROTOTYPE"**>**/apd/da/fusionExe/fusion**</**

**CONTEXT-ROOT-SW-COMPONENT-PROTOTYPE-REF> <TARGET-PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/ apd/da/fusion/radar\_PPort**</TARGET-PORT-PROTOTYPE-**

**<PROCESS-REF DEST=**"PROCESS"**>**/apd/da/fusion\_instance1**</**

**<SERVICE-INSTANCE-REF DEST=**"PROVIDED-SOMEIP-SERVICE-

radar\_ProvidedSomeipServiceInstance**</SERVICE-**

**<SHORT-NAME>**radar\_ProvidedSomeipServiceInstance**</SHORT-**

**<SERVICE-INTERFACE-DEPLOYMENT-REF DEST=**"SOMEIP-SERVICE-

radar\_Someip**</SERVICE-INTERFACE-DEPLOYMENT-REF>**

**<SHORT-NAME>**radar\_ProvidedServiceInstance\_toMachine\_Dds

/fusionCommunicationConnector**</COMMUNICATION-**

**<SERVICE-INSTANCE-REF DEST=**"DDS-PROVIDED-SERVICE-

radar\_ProvidedSomeipServiceInstance**</SERVICE-**

**<SHORT-NAME>**radar\_ProvidedServiceInstance\_toPort\_Dds**</**

COMMUNICATION-CONNECTOR"**>**/apd/da/fusionMachineDesign

INTERFACE-DEPLOYMENT"**>**/apd/da/deployment/

**<SERVICE-INSTANCE-ID>**19**</SERVICE-INSTANCE-ID>**

**<COMMUNICATION-CONNECTOR-REF DEST=**"ETHERNET-

INSTANCE"**>**/apd/da/instance/

**</SOMEIP-SERVICE-INSTANCE-TO-MACHINE-MAPPING>**

**<SERVICE-INSTANCE-TO-PORT-PROTOTYPE-MAPPING>**

**INSTANCE-REF> </SERVICE-INSTANCE-REFS> <UDP-PORT>**33111**</UDP-PORT>**

**</SHORT-NAME> <PORT-PROTOTYPE-IREF>**

**REF>**

**</PORT-PROTOTYPE-IREF>**

INSTANCE"**>**/apd/da/instance/

**<SOMEIP-PROVIDED-SERVICE-INSTANCE>**

**</SOMEIP-PROVIDED-SERVICE-INSTANCE>**

**<DDS-SERVICE-INSTANCE-TO-MACHINE-MAPPING>**

INSTANCE"**>**/apd/da/instance/

**</DDS-SERVICE-INSTANCE-TO-MACHINE-MAPPING>**

112 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**<SERVICE-INSTANCE-TO-PORT-PROTOTYPE-MAPPING>**

**</SERVICE-INSTANCE-TO-PORT-PROTOTYPE-MAPPING>**

**PROCESS-REF>**

**INSTANCE-REF>**

**NAME>**

**<!-- For DDS -->**

**<!-- ...... -->**

**</SHORT-NAME>**

**CONNECTOR-REF> <SERVICE-INSTANCE-REFS>**

**INSTANCE-REF> </SERVICE-INSTANCE-REFS>**

**SHORT-NAME>**

**<CONTEXT-ROOT-SW-COMPONENT-PROTOTYPE-REF DEST=**"ROOT-SW-COMPONENT-PROTOTYPE"**>**/apd/da/fusionExe/fusion**</**

**CONTEXT-ROOT-SW-COMPONENT-PROTOTYPE-REF> <TARGET-PORT-PROTOTYPE-REF DEST=**"P-PORT-PROTOTYPE"**>**/ apd/da/fusion/radar\_PPort**</TARGET-PORT-PROTOTYPE-**

**<PROCESS-REF DEST=**"PROCESS"**>**/apd/da/fusion\_instance1**</**

radar\_ProvidedDdsServiceInstance**</SERVICE-INSTANCE-**

INTERFACE-DEPLOYMENT"**>**/apd/da/deployment/radar\_Dds**</**

ARElement

SomeipSdServerEventGroupTimingConfig

+providedEventGroup

0..\*

TagWithOptionalValue

+ sequenceOffset: Integer [0..1] + value: String [0..1]

+requestResponseDelay 0..1

**<SERVICE-INSTANCE-REF DEST=**"PROVIDED-DDS-SERVICE-

**<SHORT-NAME>**radar\_ProvidedDdsServiceInstance**</SHORT-**

**<SERVICE-INTERFACE-DEPLOYMENT-REF DEST=**"DDS-SERVICE-

**<PORT-PROTOTYPE-IREF>**

**</PORT-PROTOTYPE-IREF>**

INSTANCE"**>**/apd/da/instance/

**<DDS-PROVIDED-SERVICE-INSTANCE>**

**</DDS-PROVIDED-SERVICE-INSTANCE>**

ARElement

+sdServerConfig 0..1 +sdServerEventGroupTimingConfig 0..1

+requestResponseDelay 0..1

+capabilityRecord 0..\* {ordered}

**</SERVICE-INSTANCE-TO-PORT-PROTOTYPE-MAPPING>**

**SERVICE-INTERFACE-DEPLOYMENT-REF>**

**Listing 6.11: Service Instance Manifest specification of ProvidedServiceInstance**

+ key: String

RequestResponseDelay

**Figure 6.8: SOME/IP Provided Service Instance Deployment**

113 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

+ maxValue: TimeValue + minValue: TimeValue

**<SERVICE-INSTANCE-ID>**19**</SERVICE-INSTANCE-ID>**

**PROCESS-REF>**

**REF>**

**REF>**

**NAME>**

**</ELEMENTS> </AR-PACKAGE>**

ProvidedApServiceInstance

SomeipSdServerServiceInstanceConfig

**</AR-PACKAGE> </AR-PACKAGE>**

ProvidedSomeipServiceInstance + loadBalancingPriority: PositiveInteger [0..1] + loadBalancingWeight: PositiveInteger [0..1] + priority: PositiveInteger [0..1] + serviceInstanceId: PositiveInteger [0..1]

+ offerCyclicDelay: TimeValue [0..1] + priority: PositiveInteger [0..1] + serviceOfferTimeToLive: PositiveInteger

+ initialDelayMaxValue: TimeValue + initialDelayMinValue: TimeValue + initialRepetitionsBaseDelay: TimeValue [0..1] + initialRepetitionsMax: PositiveInteger [0..1]

+initialOfferBehavior 0..1

InitialSdDelayConfig

**</AR-PACKAGES>**

**</AUTOSAR>**

**<!-- ...... -->**

AUTOSAR AP R22-11

Identifiable

Identifiable

SomeipProvidedEventGroup + eventMulticastUdpPort: PositiveInteger [0..1] + ipv4MulticastIpAddress: Ip4AddressString [0..1] + ipv6MulticastIpAddress: Ip6AddressString [0..1] + multicastThreshold: PositiveInteger [0..1]

> SomeipEventGroup + eventGroupId: PositiveInteger [0..1]

+eventGroup 0..1

UploadablePackageElement

DdsProvidedServiceInstance + discoveryType: DdsServiceInstanceDiscoveryTypeEnum [0..1]

DdsServiceInstanceResourceIdentifierTypeEnum [0..1]

<span id="page-113-0"></span>**6.4 Usage of RawDataStreaming**

DdsServiceInstanceProps

 partition topicPrefix instanceId

«enumeration» DdsServiceInstanceResourceIdentifierTypeEnum

AdaptivePlatformServiceInstance

ProvidedApServiceInstance

+ resourceIdentifierType:

SOME/IP) preference.

Raw Data Streaming of [\[1\]](#page-7-0).

<span id="page-113-1"></span>**6.4.1 Sequence diagrams**

application.

tutorial.

the client side.

+ serviceInstanceId: PositiveInteger [0..1]

AUTOSAR AP R22-11

UploadablePackageElement

Identifiable ServiceEventDeployment

> Identifiable ServiceFieldDeployment

+fieldDeployment 0..\*

ServiceInterfaceDeployment

+eventDeployment 0..\*

+field 0..1

DdsQosProps DdsEventQosProps

topic

0..1

+serviceInterfaceDeployment

+fieldNotifierQosProps

**Figure 6.9: DDS Provided Service Instance Deployment**

Adaptive Applications looking to bind against instances of the /apd/da/radar [SI](#page-11-1) will now have to properly configure ServiceInstanceToMachineMapping, ServiceInstanceToPortPrototypeMapping and ProvidedServiceInstance subclasses in their Instance Manifests, according to their Network Binding (DDS or

This chapter describes how RawDataStreams can be used in an AUTOSAR Adaptive

RawDataStreaming currently supports four use cases regarding configuration of unicast/multicast and UDP/TCP connections. These use cases are described in chapter

The most common use case is "'1:1 TCP unicast"', so that is used as example in this

The diagram [6.10](#page-114-0) shows the sequence when using the Raw Data Streaming API on

114 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

+eventQosProps 0..\*

0..\*

DdsQosProps DdsFieldQosProps

«enumeration» DdsServiceInstanceDiscoveryTypeEnum domainParticipantUserDataQos

> +event 0..1

<span id="page-114-0"></span>**Figure 6.10: Client sequence diagram**

The diagram [6.11](#page-114-1) shows the sequence when using the Raw Data Streaming API on

<span id="page-114-1"></span>**Figure 6.11: Client sequence diagram**

115 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

the server side.

Note that the sequences with a client that sends data and a server that reads data are

Since the Raw Data Streaming provides an API it is required to have the instances of the RawDataStreamServer or RawDataStreamClient and call the methods according

The code [6.12](#page-115-2) shows how to use the RawDataStreamServer for sending and receiving

<span id="page-115-2"></span>// NOTE! For simplicity the example does not use ara::core::Result.

ara::com::raw::RawDataStream::ReadDataResult result;

ara::com::raw::RawDataStreamServer server{instspec};

// Read data from the RawData stream in chunks of 10 bytes

std::cout << "-->" << result.data.get() << std::endl;

std::unique\_ptr<uint8\_t> write\_buf (new uint8\_t[1024] \{....});

116 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

// Write data to the RawData stream in chunks of 16 bytes

rval = server.WriteData(std::move(write\_buf), 16);

also valid.

data.

 int main() { size\_t rval;

{...}

do{

}

 int i=0; do{

++i;

}while (i<1000);

<span id="page-115-0"></span>**6.4.2 Usage**

to the sequences described in [6.4.1](#page-113-1)

<span id="page-115-1"></span>**6.4.2.1 Example of usage as server**

#include "ara/core/instance\_specifier.h"

 // Instance Specifier from model ara::core::InstanceSpecifier instspec

 // Wait for incoming connections server.WaitForConnection();

 result = server.ReadData(10); rval = result.numberOfBytes;

// assumes the data is printable

// Shutdown RawDataStream connection

if (rval > 0) {

} while (rval > 0);

// Create RawDataStream Server instance

#include "raw\_data\_stream.h"

server.Shutdown(); return 0;

<span id="page-116-0"></span>**6.4.2.2 Example of usage as client**

#include "ara/core/instance\_specifier.h"

 // Instance Specifier from model ara::core::InstanceSpecifier instspec

// Connect to RawDataStream Server

 result = client.ReadData(4); rval = result.numberOfBytes;

// assumes the data is printable

// Shutdown RawDataStream connection

client.Shutdown(); return 0;

// Create a RawDataStreamClient instance

#include "raw\_data\_stream.h"

**Listing 6.12: Example of usage as server**

The code [6.13](#page-116-1) shows how to use the RawDataStreamClient for sending and receiving

<span id="page-116-1"></span>// NOTE! For simplicity the example does not use ara::core::Result.

ara::com::raw::RawDataStream::ReadDataResult result;

ara::com::raw::RawDataStreamClient client {instspec};

// Write data to RawData stream in chunks of 40 bytes

rval = client.WriteData(std::move(write\_buf), 40);

// Read data from the RawData stream in chunks of 4 bytes

std::cout << "-->" << result.data.get() << std::endl;

**Listing 6.13: Example of usage as client**

117 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

std::unique\_ptr<uint8\_t> write\_buf (new uint8\_t[1024]{.....});

}

data.

 int main() { size\_t rval;

{...}

 int i=0; do {

++i;

do {

}

client.Connect();

} while (i<1000);

if (rval > 0){

} while (rval > 0);

}

message datatype definition

1

response message definition

<span id="page-117-0"></span>**6.5 Usage of CommunicationGroups**

This section describes the configuration steps to define a Communication Group by using the Communication Group Template (category = COMMUNICA-TION\_GROUP). There are three items which need to be specified to define a Com-

Name of Communication Group

**Figure 6.12: CG Template Service Interface Descritpion, example PowerMode**

To create Communication Group server and client ServiceInterface description files, the Communication Group Template need to be setup (see chapter before). Based on the Communication Group Template the ServiceInterface description files of the Communication Group server and client can be generated. See

118 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• The name of the Communication Group = SHORT-NAME.

• The data type of response message sent by the clients.

The figure below presents the Communication Group Template.

• The data type of messages sent to the clients.

<span id="page-117-2"></span>**6.5.1.1 Service Interface Description Generation**

<span id="page-117-1"></span>**6.5.1 Setup**

munication Group:

figures below.

AUTOSAR AP R22-11

Confidential C

**ServiceInterface** category: **COMMUNICATION\_GROUP\_SERVER**

**ServiceInterface** category: **COMMUNICATION\_GROUP\_CLIENT**

Confidential C

- method broadcast(msg) - method message(clientId, msg) - event response(clientID, responseMsg)

- method listClients()

- method message(msg) - event response(responseMsg)

Note: The Communication Group Template is a ServiceInterface which is only used for generation of Communication Group ServiceInterfaces and it has

<<derive>>

<<derive>>

**Figure 6.13: Communication Group Service Interfaces Relationship**

**Figure 6.14: Communication Group Service Interfaces Generation**

119 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

else no usage.

**ServiceInterface** category: **COMMUNICATION\_GROUP**

*- method message(msg) - event response(responseMsg)*

<span id="page-119-0"></span>**6.5.1.2 Proxy and Skeleton Generation**

2

dard ara::com [SI](#page-11-1) generation flow). See figures below.

Using the ServiceInterface descriptions for the Communication Group server and client the according Proxy and Skeleton Service classes can be genrated (hint: stan-

**Figure 6.15: CG Server Service Interface Description, example PowerMode**

120 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

AUTOSAR AP R22-11

Confidential C

3

<span id="page-120-0"></span>**6.5.2 Example**

+ SHORT-NAME = [PowerMode](#page-11-7)

background info:

template <typename T>

template <typename T>

+ message definition <typename T>

sample CG code for [SWS\_CM\_99001]:

sample CG code for [SWS\_CM\_99002]:

[PowerMode.](#page-11-7)

AUTOSAR AP R22-11

Confidential C

**Figure 6.16: CG Client Service Interface Description, example PowerMode**

The following chapter outlines the steps to define and create the Communication Group

terface description of the Communication Group Template.

ara::core::Future<void> broadcast (const T& msg);

• Define the CG name and add this name as SHORT-NAME into the ServiceIn-

• Define the message data type for peer to peer and broadcast message according to [SWS\_CM\_99001], [SWS\_CM\_99002], [SWS\_CM\_99008] and edit it into the ServiceInterface description of the Communication Group Template.

PowerModeMsg = [On, Off, Suspend] according to [SWS\_SM\_91011]

ara::core::Future<void> message (uint32\_t clientID, const T& msg);

121 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

sample CG code for [SWS\_CM\_99008]:

+ response message definition <typename R>

sample CG code for [SWS\_CM\_99014]:

sample CG code for [SWS\_CM\_99009]:

setup Communication Group Template.

ara::core::Future<void> message (const T& msg);

• Define the response message data type according to [SWS\_CM\_99014], [SWS\_- CM\_99009] and edit it into the ServiceInterface description of the Commu-

PowerModeRspMsg = [Done, Failed, Busy, NotSupported] accord-

• Generate the Server and Client ServiceInterface descriptions out of the

• Generate the Server and Client ServiceInterface Proxy and Skeleton Ser-

• Instatiate the Communication Group Server and Client Proxy and Skeleton Ser-

122 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

vice classes into the application code. See examples below.

template <typename T>

ing to [SWS\_SM\_91012]

template <typename R> struct Response {

template <typename R> const R& responseMsg;

vice class templates.

uint32\_t clientID; const R& responseMsg }

background info:

nication Group Template.

**Figure 6.17: Usage Example Communication Group PowerMode**

**Figure 6.18: Usage Example 2 x Communication Groups diagnosticReset**

123 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

AUTOSAR AP R22-11

Confidential C

Confidential C

**Figure 6.19: Usage Example Communication Group PowerMode and diagnosticReset**

124 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

AUTOSAR AP R22-11

Confidential C

<span id="page-124-0"></span>**7 Appendix**

<span id="page-124-1"></span>**7.1 Serialization**

Serialization (see [\[11\]](#page-7-10)) is the process of transforming certain data structures into a standardized format for exchange between a sender and a (possibly different) receiver. You typically have this notion if you transfer data from one network node to another. When putting data on the wire and reading it back, you have to follow exact, agreed-on rules to be able to correctly interpret the data on the receiver side. For the network communication use case the need for a defined approach to convert an in-process data representation into a wire-format and back is very obvious: The boxes doing the communication might be based on different micro-controllers with different endianness and different data-word sizes (16-bit, 32-bit, 64-bit) and therefore employing totally different alignments. In the AUTOSAR CP serialization typically plays no role for platform internal/node internal communication! Here the internal in-memory data representation can be directly copied from a sender to a receiver. This is possible,

• Alignment of certain data structures is homogeneous among all local SWCs.

The first point is maybe a bit pathological as it is most common, that "internal" communication generally means communication on a single- or multi-core MCU or even a multi-processor system, where endianness is identical everywhere. Only if we look at a system/node composed of CPUs made of different micro-controller families this assumption may be invalid, but then you are already in the discussion, whether this communication is still "internal" in the typical sense. The second assumption is valid/acceptable for CP as here a static image for the entire single address space system is built from sources and/or object files, which demands that compiler settings among the different parts of the image are somewhat aligned anyway. The third one is also assured in CP. It is not allowed/possible to model non contiguous data types, which get

For the AP things look indeed different. Here the loading of executables during runtime, which have been built independently at different times and have been uploaded to an AP ECU at different times, is definitely a supported use case. The chance, that compiler settings for different [ara::com](#page-9-1) applications were different regarding alignment decisions is consequently high. Therefore an AP product (more concrete it[s](#page-11-0) [IPC](#page-11-0)binding implementation) has to use/support serialization of exchanged event/field- /method data. How serialization for AP internal[IPC](#page-11-0)is done (i.e. to what generalized format) is fully up to the AP vendor. Also regarding the 3rd point, the AP is less restrictive. So for example the AP supports exchange of std::map data types or record like datatypes, which contain variable-length members. These datatypes are generally NOT contiguous in-memory (depending on the allocation strategy). So even if the data contained in the map or records is compatible with the receiver layout wise, a deep

125 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

because three assumptions are made in the typical CP product:

• Data structures exchanged are contiguous in memory.

• Endianness is identical among all local SWCs.

used in inter-SWC communication.

copy (meaning collecting contained elements and their references from various memory regions — see [\[12\]](#page-7-11)) must be done during transfer. Of course the product vendor could apply optimization strategies to get rid of the serialization and de-serialization

• Regarding alignment issues, the most simple one could be to allow the integrator of the system to configure, that alignment for certain communication relations can be considered compatible (because he has the needed knowledge about the

• Another approach common to middleware technology is to verify, whether alignment settings on both sides are equal by exchanging a check-pattern as kind of

• The problem regarding need for deep-copying because of non-contiguous memory allocation could be circumvented by providing vector implementations which

One thing which typically is at the top of the list of performance optimizations in IPC/middleware implementations is the avoidance of unnecessary copies between sender and the receiver of data. So the buzzword "zero-copy" is widely used to describe this pattern. When we talk about AP, where we have architectural expectations like applications running in separate processes providing memory protection, the typical communication approach needs at least ONE copy of the data from source address space to target address space. Highly optimizing middleware/IPC implementations could even get rid of this single copy step by setting up shared memory regions between communicating [ara::com](#page-9-1) components. If you look at [5.19,](#page-79-0) you see, that we directly encourage such implementation approaches in the API design. But the not so good news is, that if the product vendor does NOT solve the serialization problem, he barely gets benefit from the shared memory approach: If conversions (aka de/serialization) have to be done between communication partners, copying must be done anyhow — so tricky shared memory approaches to aim for "zero-copy" do not pay.

As laid out in the preceding chapters, [ara::com](#page-9-1) expects the functionality of a service discovery being implemented by the product vendor. As the service discovery functionality is basically defined at the API level with the methods for FindService, OfferService and StopOfferService, the protocol and implementation details

When an AP node (more concretely an AP SWC) offers a service over the network or requires a service from another network node, then service discovery/service registry

126 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

a init-sequence before first [ara::com](#page-9-1) communication call.

<span id="page-125-1"></span>**7.2 Service Discovery Implementation Strategies**

stages within a communication path:

involved components).

care for continuity.

<span id="page-125-0"></span>**7.1.1 Zero-Copy implications**

are partially open.

obviously takes place over the wire. The protocol for service discovery over the wire needs to be completely specified by the used communication protocol. For SOME/IP, this is done in the SOME/IP Service Discovery Protocol Specification [\[13\]](#page-7-12). But if an [ara::com](#page-9-1) application wants to communicate with another [ara::com](#page-9-1) application on the same node within the AP of the same vendor there has to be a local variant of a service discovery available. Here the only difference is, that the protocol implementation

From an abstract perspective a AP product vendor could choose between two approaches: The first one is a centralist approach, where the vendor decides to have one

• maintains a registry of all service instances together with their location informa-

• serves all FindService, OfferService and StopOfferService requests from local [ara::com](#page-9-1) applications, thereby either updating the registry (OfferService, StopOfferService) or querying the registry ( FindSer-

• serves all SOME/IP SD messages from the network either updating its registry (SOME/IP Offer Service received) or querying the registry (SOME/IP Find

• propagates local updates to its registry to the network by sending out SOME/IP

127 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

for service discovery taking place locally is totally up to the AP product vendor.

<span id="page-126-0"></span>**7.2.1 Central vs Distributed approach**

central entity (f.i. a daemon process), which:

The following figure roughly sketches this approach.

tion

vice)

Service received)

SD messages.

ECU with AP/CP product

Service Provider or Consumer App

ECU with AP/CP product

Service Provider or Consumer App

Service Provider or Consumer App

Service Provider or Consumer App

Switch

SOME/IP Service discovery

ara::com App ara::com App ara::com App

ECU with AP product from vendor V1

Middleware Impl.

Impl. Service

Service discovery

this bridge also holds a local registry.

Middleware Impl.

Service discovery

**Figure 7.1: Centralized discovery approach**

A slightly different — more distributed — approach would be, to distribute the service registry information (availability and location information) among the [ara::com](#page-9-1) applications within the node. So for the node local communication use case no prominent discovery demon would be needed. That could be technically reached by having a broadcast-like communication. That means any service offering and finding is propagated to all local [ara::com](#page-9-1) applications, so that each application has a local (in process) view of the service registry. There might be a benefit with this approach as local communication might be more flexible/stable as it is not dependent from a single registry demon. However, for the service discovery communication to/from the network a single responsible instance is needed anyhow. Here the distributed approach is not feasible as SOME/IP SD requires a fixed/defined set of ports, which just can be provided (in typical operating systems / with typical network stacks) by a single application

At the end we also do have a singleton/central instance, with the slight difference, that it is responsible for taking the role as a service discovery protocol bridge between node local discovery protocol and network SOME/IP SD protocol. On top of that — since registry is duplicated/distributed among all [ara::com](#page-9-1) applications within the node —

128 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Registry/ Discovery

Service discovery

ara::com App

Middleware

process.

Middleware Impl.

AUTOSAR AP R22-11

Service Provider or Consumer App

ECU with AP/CP product

Service Provider or Consumer App

ECU with AP/CP product

Service Provider or Consumer App

Service Provider or Consumer App

Service Provider or Consumer App

Switch

SOME/IP Service discovery

ara::com App ara::com App ara::com App

ECU with AP product from vendor V1

Service discovery

Middleware Impl. with SD

Middleware Impl. with SD

Service discovery

**Figure 7.2: Distributed discovery approach**

129 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Discovery Bridge

Service discovery

ara::com App

Middleware Impl. with SD

Middleware Impl. with SD AUTOSAR AP R22-11

Service Provider or Consumer App

<span id="page-129-0"></span>**7.3 Multi-Binding implications**

<span id="page-129-1"></span>**7.3.1 Simple Multi-Binding use case**

anisms because of deployment decisions.

reasons for that:

cess/address space).

As shortly discussed in [subsection](#page-66-0) [5.4.3](#page-66-0) Multi-Binding describes the solution to support setups, where the technical transport/connection between different instances of a certain proxy class/skeleton class are different. There might be various technical

• proxy class uses different transport/IPC to communicate with different skeleton instances. Reason: Different service instances support different transport mech-

• symmetrically it may also be the case, that different proxy instances for the same skeleton instance uses different transport/IPC to communicate with this instance: The skeleton instance supports multiple transport mechanisms to get contacted.

The following figure depicts an obvious and/or rather simple case. In this example, which only deals with node local (inside one AP product/ECU) communication between service consumers (proxy) and service providers (skeleton), there are two instances of the same proxy class on the service consumer side. You see in the picture, that the service consumer application has triggered a "FindService" first, which returned two handles for two different service instances of the searched service type. The service consumer application has instantiated a proxy instance for each of those handles. Now in this example the instance 1 of the service is located inside the same adaptive application (same process/address space) as the service consumer (proxy instance 1), while the service instance 2 is located in a different adaptive application (different pro-

130 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

ara::com App

Client Implementation Service Proxy

ECU with AP product

FindService(ServiceType, AnyInstance)

returns Handle1, Handle2

instance 1 are contained in ONE process.

product!

Service Skeleton

Service Implementation ara::com App

**Instance1 Instance2**

**Figure 7.3: Simple Multi-Binding intra AP example**

The line symbolizing the transport layer between proxies and skeletons are colored differently in this picture: The instance of the proxy class for instance 1 has a red colored transport layer (binding implementation), while the transport layer for instance 2 is colored blue. They are colored differently because the used technology will be different already on the level of the proxy implementation. At least if you expect that the AP product vendor (in the role as[IPC](#page-11-0)binding implementer) strives for a well performing

The communication between proxy instance 1 and the service instance 1 (red) should in this case be optimized to a plain method call, since proxy instance and skeleton

The communication between proxy instance 2 and the service instance 2 (blue) is a real IPC. So the actions taken here are of much higher costs involving most likely a variety of syscalls/kernel context switches to transfer calls/data from process of service consumer application to service application (typically using basic technologies like

So from the service consumer side application developer it is totally transparent: From the vendors ProxyClass::FindService implementation he gets two opaque handles for the two service instances, from which he creates two instances of the same

131 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

pipes, sockets or shared mem with some signaling on top for control).

Service Registry/ Discovery

Service Skeleton

Service Implementation

proxy class. But "by magic" both proxies behave totally different in the way, they contact their respective service instances. So — somehow there must be some information contained inside this handle, from which the proxy class instance knows which technical transport to choose. Although this use case looks simple at the first look it isn't on the second ... The question is: *Who* writes *When* into the handle, that the proxy instance created from it shall use a direct method/function call instead of a more comple[x](#page-11-0)

At the point in time when instance 1 of the service does register itself via SkeletonClass::OfferService at the registry/service discovery, this cannot be decided! Since it depends on the service consumer which uses it later on. So most likely the SkeletonClass::OfferService implementation of the AP vendor takes the needed information from the argument (skeleton generated by the AP vendor) and notifies via AP vendor specific[IPC](#page-11-0)the registry/service discovery implementation of the AP vendor. The many "AP vendor" in the preceding sentence were intentional. Just showing, that all those mechanisms going on here are not standardized and can therefore deliberately designed and optimized by the AP vendors. However, the basic steps will remain. So what typically will be communicated from the service instance side to the registry/discovery in the course of SkeletonClass::OfferService is the technical addressing information, how the instance could be reached via the AP products loca[l](#page-11-0)

Normally there will be only ONE IPC-mechanism used inside one AP product/AP node! If the product vendor already has implemented a highly optimized/efficient loca[l](#page-11-0) [IPC](#page-11-0)implementation between adaptive applications, which will then be generally used. So — in our example let"s say the underlying IPC-mechanism is unix domain sockets — the skeleton instance 1 would get/create some file descriptor to which its socket endpoint is connected and would communicate this descriptor to the registry/service discovery during SkeletonClass::OfferService. Same goes for the skeleton instance 2, just the descriptor is different. When later on the service consumer application part does a ProxyClass::FindService, the registry will send the addressing information for both service instances to the service consumer, where they are visible

So in this example obviously the handles look exactly the same — with the small difference, that the contained filedescriptor values would be different as they reference distinctive unix domain sockets. So in this case it somehow has to be detected inside the proxy for instance 1, that there is the possibility to optimize for direct method/function calls. One possible trivial trick could be, that inside the addressing information, which skeleton instance 1 gives to the registry/discovery, also the ID of the process (pid) is contained; either explicitly or by including it into the socket descriptor filename. So the service consumer side proxy instance 1 could simply check, whether the PID inside the handle denotes the same process as itself and could then use the optimized path. By the way: Detection of process local optimization potential is a triviality, which almost every existing middleware implementation does today — so no further need to

132 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[IPC](#page-11-0)mechanism or vice versa?

[IPC](#page-11-0)implementation.

as two opaque handles.

stress this topic.

Now, if we step back, we have to realize, that our simple example here does NOT fully reflect what Multi-Binding means. It does indeed describe the case, where two instances of the same proxy class use different transport layers to contact the service instance, but as the example shows, this is NOT reflected in the handles denoting the different instances, but is simply an optimization! In our concrete example, the service consumer using the proxy instance 1 to communicate with the service instance 1 could have used also the Unix domain socket transport like the proxy instance 2 without any functional losings — only from a non-functional performance viewpoint it would be obviously bad. Nonetheless this simple scenario was worth being mentioned here as it is a real-world scenario, which is very likely to happen in many deployments and

After we have seen a special variant of Multi-Binding in the preceding section, we now look at a variant, which can also be considered as being a real-world case. Let"s suppose, we have have a setup quite similar to the one of the preceding chapter. The only difference is now, that the instance 2 of the service is located on a different ECU attached to the same Ethernet network as our ECU with the AP product, where the service consumer (with its proxies for instance 1 and 2) resides. As the standard protocol on Ethernet for AP is SOME/IP, it is expected, that the communication between both ECUs is based on SOME/IP. For our concrete example this means, that proxy 1 talks to service 1 via unix domain sockets (which might be optimized for process local communication to direct method calls, if the AP vendor/IPC implementer did his homework), while the proxy 2 talks to service 2 via network sockets in a SOME/IP

*Before someone notes, that this is not true for the typical SOME/IP deployment, because there adaptive SWCs will not directly open network socket connections to remote nodes: We will cover this in more detail here (* [subsection](#page-133-0) [7.3.3](#page-133-0)*), but for now suppose, that this is a realistic scenario. (For other network protocols it might indeed be realistic)*

133 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

therefore must be well supported!

compliant message format.

<span id="page-132-0"></span>**7.3.2 Local/Network Multi-Binding use case**

Service Provider APP

Service Skeleton

Service Implementation

ara::com App

Client Implementation Service Proxy

ECU with AP product

FindService(ServiceType, AnyInstance) returns Handle1, Handle2

Service Skeleton

> Service Registry/ Discovery

**Instance1 Instance2**

**Figure 7.4: Multi-Binding local and network example**

So in this scenario the registry/service discovery demon on our AP ECU has seen a service offer of instance 2 and this offer contained the addressing information on IP network endpoint basis. Regarding the service offer of the instance 1 nothing changed: This offer is still connected with some Unix domain socket name, which is essentially a filename. In this example the two handles for instance 1 and 2 returned from ProxyClass::FindService internally look very different: Handle of instance 1 contains the information, that it is a Unix domain socket and a name, while handle 2 contains the information, that it is a network socket and an IP address and port number. So — in contrast to our first example [\(subsection](#page-129-1) [7.3.1\)](#page-129-1) here we do really have a full blown Multi-Binding, where our proxy class [ctor](#page-9-13) instantiates/creates two completely different transport mechanisms from handle 1 and handle 2! How this dynamic decision, which transport mechanism to use, made during call of the [ctor](#page-9-13), is technically solved is — again — up to the middleware implementer: The generated proxy class implementation could already contain any supported mechanism and the information contained in the handle is just used to switch between different behavior or the needed transport functionality aka binding could be loaded during runtime after a

certain need is detected from the given handle via shared library mechanisms.

In the previous section we briefly mentioned, that in a typical deployment scenario with SOME/IP as network protocol, it is highly unlikely that an adaptive SWC (i.e. the language and network binding which runs in its context) opens socket connections itself to communicate with a remote service. Why is it unlikely? Because SOME/IP was explicitly designed to use as few ports as possible. The reason for that requirement

134 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-133-0"></span>**7.3.3 Typical SOME/IP Multi-Binding use case**

Switch

SOME/IP

Service Implementation

ara::com App

Service Skeleton

Service Implementation

comes from low power/low resources embedded ECUs: Managing a huge amount of IP sockets in parallel means huge costs in terms of memory (and runtime) resources. So somehow our AUTOSAR CP siblings which will be main communication partner in an inside vehicle network demand this approach, which is uncommon, compared to

Typically this requirement leads to an architecture, where the entire SOME/IP traffic of an ECU / network endpoint is routed through one IP port! That means SOME/IP messages originating from/dispatched to many different local applications (service providers or service consumers) are (de)multiplexed to/from one socket connection. In Classic AUTOSAR (CP) this is a straight forward concept, since there is already a shared communication stack through which the entire communication flows. The multiplexing of different upper layer PDUs through one socket is core functionality integrated in CPs SoAd basic software module. For a typical POSIX compatible OS with POSIX socket API, multiplexing SOME/IP communication of many applications to/from one port means the introduction of a separate/central (demon) process, which manages the corresponding port. The task of this process is to bridge between SOME/IP

**Instance1 Instance2**

Switch

SOME/IP

**Figure 7.5: SOME/IP Bridge**

In the above figure you see, that the service proxy within our [ara::com](#page-9-1) enabled application communicates through (green line) a SOME/IP Bridge with the remote service

• we intentionally colored the part of the communication route from app to bridge (green) differently than the part from the bridge to the service instance 2 (blue).

• we intentionally drew a box around the function block service discovery and

135 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

network communication and local communication and vice versa.

SOME/IP Bridge

non-automotive IT usage pattern for ports.

ara::com App

Client Implementation Service Proxy

SOME/IP bridge.

ECU with AP product

Service Skeleton

Service Registry/ Discovery

instance 2. Two points which may pop out in this figure:

Service Implementation

The reason for coloring first part of the route differently from the second one is simple: Both parts use a different transport mechanism. While the first one (green) between the proxy and the bridge uses a fully vendor specific implementation, the second one (blue) has to comply with the SOME/IP specification. "Fully vendor specific" here means, that the vendor not only decides which technology he uses (pipes, sockets, shared mem, ...), but also which serialization format (see [section](#page-124-1) [7.1\)](#page-124-1) he employs on that path. Here we obviously dive into the realm of optimizations: In an optimized AP product, the vendor would not apply a different (proprietary) serialization format for the path denoted with the green line. Otherwise it would lead to an inefficient runtime behavior. First the proxy within the service consumer app would employ a proprietary serialization of the data before transferring it to the bridge node and then the bridge would have to de-serialize and re-serialize it to SOME/IP serialization format! So even if the AP product vendor has a much more efficient/refined serialization approach for local communication, using it here does not pay, since then the bridge is not able to simply copy the data through between internal and external side. The result is, that for our example scenario we eventually do have a Multi-Binding setup. So even if the technical transport (pipes, unix domain sockets, shared mem, ...) for communication to other local [ara::com](#page-9-1) applications and to the bridge node is the same, the serialization

Regarding the second noticeable point in the figure: We drew a box around the service discovery and SOME/IP bridge functionality since in product implementations it is very likely, that it is integrated into one component/running within one (demon) process. Both functionalities are highly related: The discovery/registry part also consists of parts local to the ECU (receiving local registrations/offers and serving local Find-Service requests) and network related functions (SOME/IP service discovery based offers/finds) , where the registry has to arbitrate. This arbitration in its core is also a

Throughout this document we paid attention to explain ara::com API ideas and mechanisms **without** relating to the concrete/specific AP meta-model (the manifest parts of it), which is the basis to formally describe the [SI](#page-11-1) signature (and partially the behavior) from which the ara::com API artifacts like ProxyClass and Skeleton-Class and data types used in the communication are generated/created. In [5.1](#page-26-3) we even introduced an oversimplified/synthetic IDL, just to shield the reader from complexities of the real meta-model/IDL, which wouln't have added any value at that point.

This chapter shall by no means serve as a thorough explanation of the AUTOSAR meta-model, which is fully described in its own document, but it shall shed some light on the relation between [ara::com](#page-9-1) and the meta-model parts described in [\[2\]](#page-7-1). So bear in mind, that the following parts are still somewhat high level and try to give a

136 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-135-0"></span>**7.4 ara::com and AUTOSAR meta-model relationship**

part of the binding differs.

bridging functionality.

basic understanding of the relationship.

<span id="page-136-0"></span>**7.4.1 Connection to AUTOSAR\_TR\_AdaptiveMethodology**

00102] and the Roles performed by OEMs and suppliers.

• Architecture and Design

• Adaptive Software Development

• Integration and Deployment

clusters and Adaptive Applications.

are manifested in the Service Instance Manifest.

defines Software process dependencies.

<span id="page-136-1"></span>**7.4.2 Service Interface**

Major steps involved in the development of Adaptive Software are

Overview of Modeling elements and how they are related to each other: [SI](#page-11-1), Deployment, Actual generation dependant from provided Deployment Information (E.g. also [SI](#page-11-1) Elements that will be generated later and connection to Service Instance Manifest)

AUTOSAR Adaptive Platform methodology explains the process aspects necessary to build an Adaptive AUTOSAR system and how they relate to each other [TR\_AMETH\_- 00100]. It defines activities and work products delivered or consumed [TR\_AMETH\_-

Adaptive applications run on top of ARA layer and exchanges the information using [SI](#page-11-1)s and Ports. Important contribution for [ara::com](#page-9-1) API work performed during the Integration and Deployment step of Adaptive Methodology. It supports the generation of [SI](#page-11-1) Description ARXML file, which aggregates the [SI](#page-11-1)s and ports. [SI](#page-11-1)s for service-oriented communication defined by Events, Methods and Fields [\[](#page-26-3) [5.1\]](#page-26-3). This is done independent

Adaptive Platform supports two types of ports namely Provided and Required. [SI](#page-11-1) along with Provided port details used for the generation of the Service Skeleton class and Required port details used for the generation of Proxy classes [\[Figure](#page-49-0) [5.2\]](#page-49-0). Proxy and Skeleton classes use [ara::com](#page-9-1) API to communicate with other Adaptive Platform

Service instances are configured, notably the binding of the [SI](#page-11-1)s to a chosen transport layer, whether a specific service instance is either Provided or Required and whether there is a mapping to a dedicated Machine. The configurations of the service instance

Executable of an Adaptive Software are instantiated by means of the Execution Manifest. Instantiation here means to bind the executables to the context of specific processes of the operating system. Each process may start with a different start-up configuration depending on a machine mode. Further on, the Execution Manifest also

The most important meta-model element from the [ara::com](#page-9-1) perspective is the [SI.](#page-11-1) Most important, because it defines everything signaturewise of an [ara::com](#page-9-1) proxy or skeleton. The [SI](#page-11-1) describes the methods, fields and the methods a [SI](#page-11-1) consists of and [h](#page-26-3)ow the signatures of those elements (arguments and data types) look like. So the

137 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

of Software components or Transport layer used for underlying communication.

[5.1](#page-26-3) is basically a simplification of meta-model [SI](#page-11-1) and the real meta-model data type

The relationship between the meta-model element [SI](#page-11-1) and [ara::com](#page-9-1) is therefore clear:

With software components, the AUTOSAR methodology defines a higher order element than just interfaces. The idea of a software component is to describe a reusable part of software with well defined interfaces. For this the AUTOSAR manifest specification defines a model element SoftwareComponentType, which is an abstract element with several concrete subtypes, of which the subtype AdaptiveApplicationSwComponentType is the most important one for Adaptive Application software developers. A SoftwareComponentType model element is realized by C++ code. Which [SI](#page-11-1)s such a component "provides to" or "requires from" the outside is expressed by ports. Ports are typed by [SIs](#page-11-1). P-ports express that the [SI,](#page-11-1) which types the port, is provided, while R-ports express, that the [SI,](#page-11-1) which types the port, is required by the

The figure [Figure](#page-138-0) [7.6](#page-138-0) gives a coarse idea, how the model view relates to the code

138 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[ara::com](#page-9-1) proxy and skeleton classes get generated from [SI.](#page-11-1)

system.

<span id="page-137-0"></span>**7.4.3 Software Component**

SoftwareComponentType.

implementation.

SoftwareComponentType B

Implementation of SoftwareComponentType B

RadarService Skeleton instance

P-Port

Name: Radar

generated from

<span id="page-138-0"></span>InstanceId: radarservice InstanceId: Radar

**Figure 7.6: meta-model to Implementation**

For both of the different SoftwareComponentTypes A and B from the example in the upper part (meta-model level) a concrete implementation exists on implementation level (lower part in the figure). The realization/implementation of R-Port of SoftwareComponentType A is based on an instance of [ara::com](#page-9-1) proxy class on implementation level, while the P-Port implementation of SoftwareComponentType B is using an instance of [ara::com](#page-9-1) skeleton class. Proxy and skeleton class are generated from the [SI](#page-11-1) definition [SI,](#page-11-1) which is referenced by the corresponding ports. In this example it is the [SI](#page-11-1) "RadarService", which we already use throughout the document.

Such a code fragment, which realizes a SoftwareComponentType can obviously be re-used. On C++ implementation level an implementation of an AdaptiveApplicationSwComponentType typically boils down to one or several C++ classes. So re-use simply means instantiating this class/those classes in different contexts multiple

• Implicit multiple instantiation by starting/running the same executable multiple

139 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

RadarService Skeleton Class

Implementation of SoftwareComponentType A

meta

Implementation level

times.

model level

SoftwareComponentType A

RadarService Proxy instance

times. Here we can basically distinguish the following cases:

The first case still belongs to the realm of "implementation level".

• Explicit multiple instantiation of the C++ class(es) within Code.

RadarService Proxy Class

generated from

R-Port

Name: radarservice

Service Interface **RadarService**

is of type is of type

Implementation of SoftwareComponentType B

RadarService Skeleton instance

Instance of

Composite Component

A

B

InstanceId: radarservice InstanceId: Radar

B

A

Executable 1 Executable 2

**Figure 7.7: Multiple Instantiation in Implementation Contexts**

The figure above shows an arbitrary example, where the implementations of A and B are instantiated in different contexts. On the lower left side there is an Executable 1, which directly uses two instances of As impl and one instance of Bs impl. Opposed to that, the right side shows an Executable 2, which "directly" (i.e. on its top most level) uses one instance of Bs impl and an instance of a composite software component, which itself "in its body" again instantiates one instance of As and Bs impl. Note: This natural implementation concept of composing software components from other components to a bigger/composite artefact is fully reflected in the AUTOSAR meta-model in the form of a CompositionSwComponentType, which itself is a SoftwareComponentType and allows arbitrary recursive nesting/compositing of software components.

The second case on the other hand belongs to the realm of "deployment level" and

Deployable software units within AP are so called Adaptive Applications (the corresponding meta-model element is AdaptiveAutosarApplication). Such an Adaptive Application consists of 1..n executeables, which are in turn built up by instantiating CompositionSwComponentType (with arbitrary nesting) as described in the previous chapter. Typically integrators then decide, which Adaptive Applications in the form of its 1..n executables they start at all and how many times they start a certain Adaptive

140 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Implementation of SoftwareComponentType A

A

Implementation level

RadarService Proxy instance

B

shall be clarified in the following sub-chapter.

<span id="page-139-0"></span>**7.4.4 Adaptive Application/Executables and Processes**

Instance of

Application/its associated executables. That means for those kind of implicit instantiation no specific code has to be written! Integrators rather have to deal with machine configuration, to configure how many times Applications get started. A started Adaptive Application then turns into 1..n processes (depending on the number of executables it

B

Process 2 Process 3

**Figure 7.8: Instantiation of Adaptive Applications in Deployment**

The figure above shows a simple example, where we have two Adaptive Applications, where each of those exactly consists of one executable. Adaptive Application 1 with Executable 1 is deployed twice, leading to Process 1 and Process 2 after executable start, where Application 2, which consists of Executable 2 is deployed once leading to

<span id="page-140-0"></span>**7.4.5 Usage of meta-model identifiers within ara::com based application code**

The explanations of meta-model/[ara::com](#page-9-1) relation up to this point should help to understand the structure of instance specifiers used in ResolveInstanceIDs described in [4.3.](#page-24-1) As described in the previous chapter and depicted in [Figure](#page-138-0) [7.6](#page-138-0) the instance specifiers relate in a certain way to the corresponding port in the model of the SoftwareComponentType. If you followed the previous chapters the **port name** of the model alone isn't sufficient to clearly identify it in its final instantiation, where the same component implementation might be instantiated multiple times in the code and then eventually started multiple times in different processes. Instance IDs obviously have to be assigned to objects, which finally have a distinct identity in an

141 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

A

Composite Component

B

is made of). We call this then the "deployment level".

B

A

Executable1 Executable 2

A

Process 1

Implementation level

Deployment

 level

Process 3 after start.

deployment.

Implementation level

Deployment

 level B A

B

B\_Inst\_1 B\_Inst\_2 B\_Inst\_1

InstanceId: Radar

Process 2

Composite Component

Comp\_Inst\_1

**Figure 7.9: InstanceIds in Deployment**

The figure above outlines the "problem" with a simple example. Within Executable 2 there are three instantiations of SoftwareComponentType B implementation in different contexts (nesting levels). All instances do provide a specific instance of SI RadarService. The integrator, who applies the Service Instance Manifest for Process 2 has to do the technical mapping on [ara::com](#page-9-1) level. I.e. he has to decide, which technical transport binding is to be used in each of the B instantiations and subsequently also, which technical transport binding specific instance ID. In our example, the integrator wants to provide the SI RadarService via SOME/IP binding and an SOME/IP specific instance ID "1" in the context of the B instantiation, which is nested inside the composite component on the right side, while he decides to provide the SI RadarService via local[IPC](#page-11-0)(Unix domain socket) binding and a Unix domain socket specific instance ID "/tmp/Radar/3" and "/tmp/Radar/4" in the context of the B instantiations on the left side, which are not nested (they are instantiated at "top-level" of the executable). Here it gets obvious, that within the Service Instance Manifest, which allows to specify the mapping of port instantiations within a Process to technical bindings and their concrete instance IDs, the sole usage of the **port name** from the model isn't sufficient to differentiate. To get unique identifiers within an executable (and therefore a process), the nature of nested instantiation and re-use of SoftwareComponentTypes has to be considered. Every time a SoftwareComponentType gets instantiated, its instantiation gets a unique name within its instantiation context. This concept applies to both: C++ implementation level and AUTOSAR meta-model level!

• B instantiations on top level get unique names on their level: "B\_Inst\_1" and

142 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

B InstanceId: Radar

Radar -> SOME/IP InstanceId 1

Radar -> UnixDomainSocket /tmp/Radar/3 Radar -> UnixDomainSocket /tmp/Radar/4

Process specific Service Instance Manifest

Executable 2

In our concrete example this means:

"B\_Inst\_2"

InstanceId: Radar

• B instantiation within the Composite Component Type gets unique name on this

• Composite Component instantiation on top level gets unique name on its level:

• From the perspective of the executable/process, we therefore have unique iden-

For an Adaptive Software Component developer this then means in a nutshell:

If you construct an instance specifier to be transormed via ResolveInstanceIDs() into an [ara::com::InstanceIdentifier](#page-9-12) or used directly with Find-Service() (R-port side from model perspective) or as [ctor](#page-9-13) parameter for a skeleton

Port name is to be taken from the model, which describes the AdaptiveApplicationSwComponentType to be developed. Since you are not necessarily the person who decides where and how often your component gets deployed, you should foresee, that your AdaptiveApplicationSwComponentType implementation can be

• either use directly, when constructing [ara::core::InstanceSpecifier](#page-9-14) to

• "hand over" to other AdaptiveApplicationSwComponentType implementations, which you instantiate from your own AdaptiveApplicationSwCompo-

**Note**: Since AUTOSAR AP does **not** prescribe, how the component model on metamodel level shall be translated to (C++) implementation level, component instantiation (nesting of components) and "handing over" of the <context identifier> is up to the implementer! It might be a "natural" solution, to solve this by a <context identifier> ctor parameter for multi instantiable AdaptiveApplicationSwCompo-

This chapter presents Abstract Protocol Network Bindings expamples using an In-

143 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

instantiate proxies/skeleton, which reflect your own component ports.

nentType implementation (that is creating a new nesting level)

level: "B\_Inst\_1"

"Comp\_Inst\_1"

**–** "B\_Inst\_1"

**–** "B\_Inst\_2"

nentTypes.

stanceSpecifier.

tifiers for all instances of B:

**–** "Comp\_Inst\_1::B\_Inst\_1"

<context identifier>/<port name>

(P-port side from model perspective), it shall look like:

handed over a stringified <context identifier>, which you

<span id="page-142-0"></span>**7.5 Abstract Protocol Network Binding Examples**

**Figure 7.10: Find Service using abstract network binding**

**Figure 7.11: Find Service using abstract network binding - ANY**

**Figure 7.12: Skeleton creation using abstract network bindings**

144 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**Figure 7.13: Multiple usage of the same service instance manifest for an abstract binding**

145 of 145 Document ID 846: AUTOSAR\_EXP\_ARAComAPI