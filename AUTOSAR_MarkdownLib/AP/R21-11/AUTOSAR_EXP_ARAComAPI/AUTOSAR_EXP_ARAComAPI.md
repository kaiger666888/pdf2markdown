• No changes. Fully reworked version of this document is going to be

Exception" by proper formulations • Clarified the usage and transferation

"AUTOSAR\_RS\_CPP14Guidelines"

• Added access to current field value

• Changed Document Status from

• Changed explanation of Event

reception due to new ara::com API

released in R22-11.

of "Instance Specifier" • Removed the reference to

from Get/SetHandler

Final to published

• Replaced term "(Un)Checked

**Document Title** Explanation of ara::com API

**Document Change History**

1 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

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

2 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

3 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Preface](#page-8-0) 9

[2 Introduction](#page-9-0) 10

[3 Acronyms and Abbreviations](#page-11-0) 12

[4 API Design Visions and Guidelines](#page-12-0) 13

[5 High Level API Structure](#page-13-0) 14

[6 API Elements](#page-16-0) 17

[6.1 Instance Identifiers](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.1.1 When to use InstanceIdentifier versus InstanceSpecifier](#page-21-0) . . . 22 [6.1.1.1 Transfer of an InstanceIdentifier](#page-22-0) . . . . . . . . . . . . 23

[6.2 Proxy Class](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [6.2.1 Constructor and Handle Concept](#page-26-0) . . . . . . . . . . . . . . . . 27 [6.2.2 Finding Services](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [6.2.2.1 Auto Update Proxy instance](#page-30-0) . . . . . . . . . . . . . . 31 [6.2.3 Events](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [6.2.3.1 Event Subscription and Local Cache](#page-38-0) . . . . . . . . . 39 [6.2.3.2 Monitoring Event Subscription](#page-38-1) . . . . . . . . . . . . . 39 [6.2.3.3 Accessing Event Data — aka Samples](#page-42-0) . . . . . . . . 43 [6.2.3.4 Event Sample Management via](#page-43-0) SamplePtrs . . . . 44 [6.2.3.5 Event-Driven vs Polling-Based access](#page-45-0) . . . . . . . . 46 [6.2.3.6 Buffering Strategies](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [6.2.4 Methods](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [6.2.4.1 One-Way aka Fire-and-Forget Methods](#page-53-0) . . . . . . . 54 [6.2.4.2 Event-Driven vs Polling access to method results](#page-54-0) . . 55 [6.2.4.3 Canceling Method Result](#page-60-0) . . . . . . . . . . . . . . . 61 [6.2.5 Fields](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [6.3 Skeleton Class](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [6.3.1 Instantiation](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [6.3.2 Offering Service instance](#page-67-0) . . . . . . . . . . . . . . . . . . . . 68 [6.3.3 Polling and event-driven processing modes](#page-68-0) . . . . . . . . . . 69 [6.3.3.1 Polling Mode](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [6.3.3.2 Event-Driven Mode](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [6.3.4 Methods](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [6.3.4.1 One-Way aka Fire-and-Forget Methods](#page-76-0) . . . . . . . 77

5 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[5.1 Proxy/Skeleton Architecture](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Runtime Interface](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 Data Type Abstractions](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.4 Error Notification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.4.1 Checked Errors/Exceptions](#page-15-1) . . . . . . . . . . . . . . . . . . . 16 [5.4.2 Unchecked Errors/Exceptions](#page-15-2) . . . . . . . . . . . . . . . . . 16

[6.3.4.2 Raising Application Errors](#page-76-1) . . . . . . . . . . . . . . . 77 [6.3.5 Events](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [6.3.6 Fields](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [6.3.6.1 Registering Getters](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 [6.3.6.2 Registering Setters](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [6.3.6.3 Ensuring existence of "SetHandler"](#page-85-0) . . . . . . . . . . 86 [6.3.6.4 Ensuring existence of valid Field values](#page-85-1) . . . . . . . 86 [6.3.6.5 Access to current field value from Get/SetHandler](#page-85-2) . . 86

[6.4 Runtime](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

[7.1 Optional data elements](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[8.1 Introduction](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.1.1 Functional description](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . 92 [8.2 Class and Model](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.2.1 Class and signatures](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . 93 [8.2.1.1 Constructor](#page-92-2) . . . . . . . . . . . . . . . . . . . . . . . 93 [8.2.1.2 Destructor](#page-92-3) . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.2.2 Manifest Model](#page-92-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.3 Methods of class RawDataStream](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [8.3.1 Timeout parameter](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . 94 [8.3.2 Methods](#page-93-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.3.2.1 WaitForConnection](#page-93-3) . . . . . . . . . . . . . . . . . . . 94 [8.3.2.2 Connect](#page-93-4) . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.3.2.3 Shutdown](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.3.2.4 ReadData](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.3.2.5 WriteData](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . 96

[8.4 Overview](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [8.4.1 Sequence diagrams](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . . 96 [8.4.2 Usage](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.4.2.1 Example of usage as server](#page-97-1) . . . . . . . . . . . . . . 98 [8.4.2.2 Example of usage as client](#page-98-0) . . . . . . . . . . . . . . 99 [8.4.3 Security](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.4.4 Safety](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.4.5 Hints for implementers](#page-99-2) . . . . . . . . . . . . . . . . . . . . . 100

[9 Appendix](#page-100-0) 101

6 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[9.1 Serialization](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [9.1.1 Zero-Copy implications](#page-101-0) . . . . . . . . . . . . . . . . . . . . . 102 [9.2 Service Discovery Implementation Strategies](#page-102-0) . . . . . . . . . . . . . . 103 [9.2.1 Central vs Distributed approach](#page-102-1) . . . . . . . . . . . . . . . . 103 [9.3 Multi-Binding implications](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . 106 [9.3.1 Simple Multi-Binding use case](#page-105-1) . . . . . . . . . . . . . . . . . 106 [9.3.2 Local/Network Multi-Binding use case](#page-108-0) . . . . . . . . . . . . . 109 [9.3.3 Typical SOME/IP Multi-Binding use case](#page-109-0) . . . . . . . . . . . 110

[7 Data Types on Service Interface level](#page-87-0) 88

[8 Raw Data Streaming Interface](#page-91-0) 92

9.4 ara::com [and AUTOSAR meta-model relationship](#page-111-0) . . . . . . . . . . . 112

[9.4.4 Usage of meta-model identifiers within](#page-115-0) ara::com based ap-

[9.5 Abstract Protocol Network Binding Examples](#page-117-0) . . . . . . . . . . . . . . 118

7 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[9.4.1 Service Interface](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . 113 [9.4.2 Software Component](#page-112-1) . . . . . . . . . . . . . . . . . . . . . . 113 [9.4.3 Adaptive Application/Executables and Processes](#page-114-0) . . . . . . . 115

[plication code](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 116

**References**

<span id="page-7-0"></span>[1] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-7-4"></span>[5] Specification of Manifest

<span id="page-7-5"></span>[6] SOME/IP Protocol Specification

<span id="page-7-6"></span>[7] Serialization and Unserialization

<span id="page-7-1"></span>[2] Middleware for Real-time and Embedded Systems <http://doi.acm.org/10.1145/508448.508472>

<http://dl.acm.org/citation.cfm?id=776816.776917>

<span id="page-7-3"></span>[4] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_PRS\_SOMEIPProtocol

<https://isocpp.org/wiki/faq/serialization>

<span id="page-7-7"></span>[8] Copying and Comparing: Problems and Solutions [http://dx.doi.org/10.1007/3-540-45102-1\\_11](http://dx.doi.org/10.1007/3-540-45102-1_11)

<span id="page-7-8"></span>[9] SOME/IP Service Discovery Protocol Specification

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

8 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-7-2"></span>[3] Patterns, Frameworks, and Middleware: Their Synergistic Relationships

Typically, reading formal specifications isn't the easiest way to learn and understand a certain technology. This especially holds true for the Communication Management API

Therefore this document shall serve as an entry point not only for the developer of software components for the Adaptive Platform, who will use the ara::com API to interact with other application or service components, but also for Adaptive Platform product vendors, who are going to implement an optimized IPC binding for the ara:-

We strongly encourage both groups of readers to read this document at hand before

Since we do address two different groups, it is obvious that parts of the content is more intended for the user of the API (application software developer), while other parts are rather intended for the IPC binding implementer (Adaptive Platform product vendor).

We address this by explicitly marking explanations, which are intended for the IPC binding implementer. So our basic assumption is, that everything which is of interest to the user of the API is also informative/relevant for the IPC binding implementer, while parts explicitly marked as "detailed information for the IPC binding implementer" like

**Table 1.1: AUTOSAR Binding Implementer Hint - introduction**

are no mandatory knowledge for the user for ara::com API. Nevertheless, the interested API user might also benefit from these more detailed explanations, as it will help

9 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

him to get a good understanding of architectural implications.

<span id="page-8-0"></span>**1 Preface**

:com API on their platform.

*AUTOSAR Binding Implementer Hint*

Some very detailed technical information

this:

(ara::com) in the AUTOSAR Adaptive Platform.

going into the formal details of the related SWS.

Why did AUTOSAR invent yet another communication middleware API/technology, while there are dozens on the market — the more so as one of the guidelines of Adap-

Before coming up with a new middleware design, we did evaluate existing technologies,

The final decision to come up with a new and AUTOSAR-specific Communication Management API was made due to the fact, that not all of our key requirements were met

• We need a Communication Management, which is NOT bound to a concrete network communication protocol. It has to support the SOME/IP protocol but

• The AUTOSAR service model, which defines services as a collection of provided

• The API shall support an event-driven and a polling model to get access to communicated data equally well. The latter one is typically needed by real-time applications to avoid unnecessary context switches, while the former one is much

• Possibility for seamless integration of end-to-end protection to fulfill ASIL require-

• Support for static (preconfigured) and dynamic (runtime) selection of service in-

So in the final ara::com API specification, the reader will find concepts (which we will describe in-depth in the upcoming chapters), which might be familiar for him from

• Proxy (or Stub)/Skeleton approach (CORBA, Ice, CommonAPI, Java RMI, ...)

• Queued communication with configurable receiver-side caches (DDS, DADDY,

• Zero-copy capable API with possibility to shift memory management to the mid-

10 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

methods, events and fields shall be supported naturally/straight forward.

more convenient for applications without real-time requirements.

technologies, we have evaluated or even from the existing Classic Platform:

• Protocol independent API (CommonAPI, Java RMI)

which — at first glance — seemed to be valid candidates. Among those were:

tive Platform was to reuse existing and field proven technology?

there has to be flexibility to exchange that.

<span id="page-9-0"></span>**2 Introduction**

• ROS API

• DDS API

by existing solutions:

ments.

stances to communicate with.

Classic Platform)

dleware (DADDY)

• CommonAPI (GENIVI)

• DADDY API (Bosch)

• Data reception filtering (DDS, DADDY)

details of the API in the following chapters.

should be explicitly pointed out here again:

Rte\_Receive, Rte\_Call, Rte\_Result.

Now that we have established the introduction of a new middleware API, we go into the

The following statement is the basis for basically all AUTOSAR AP specifications, but

**ara::com only defines the API signatures and its behavior visible to the application developer. Providing an implementation of those APIs and the underlying middleware transport layer is the responsibility of the AUTOSAR AP vendor.**

For a rough parallel with the AUTOSAR Classic Platform, ara::com can be seen as fulfilling functional requirements in the Adaptive Platform similar to those covered in the Classic Platform by the RTE APIs [\[1\]](#page-7-0) such as Rte\_Write, Rte\_Read, Rte\_Send,

11 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-11-0"></span>**3 Acronyms and Abbreviations**

IPC Inter Process Communication

WET Worst Case Execution Time

<span id="page-11-1"></span>**Abbreviation / Acronym: Description:** ctor C++ constructor dtor C++ destructor

RT Realtime

<span id="page-11-3"></span>SI Service Interface

**Terms: Description:**

of ara::com API.

The glossary below includes acronyms and abbreviations relevant to the explanation

Binding This typically describes the realization of some abstract concept

<span id="page-11-2"></span>Callable In the context of C++ a Callable is defined as: A Callable type is a

12 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

(since C++17)

with a specific implementation or technology.

interface model described in the methodology.

we do have a C++ language binding.

In AUTOSAR, for instance, we have an abstract data type and

Mapping it to a concrete programming language is called *language binding*. In the AUTOSAR Adaptive Platform for instance

In this explanatory document we typically use the tech term *binding* to refer to the implementation of the abstract (technology independent) ara::com API to a concrete communication transport technology like for instance sockets, pipes, shared memory, ...

type for which the INVOKE operation (used by, e.g., std::function, std::bind, and std::thread::thread) is applicable. This operation may be performed explicitly using the library function std::invoke.

<span id="page-12-0"></span>**4 API Design Visions and Guidelines**

tion on service consumer and service provider implementation side.

*efficiently, we provide the solution as part of* ara::com *API layer."*

it hard or almost impossible to implement a well performing binding.

support polling and event-driven programming paradigms equally well.

nent description of the respective application.

communication relation.

supported.

context switches are most critical.

good fit for the ara::com API design.

chronous operations and reasonable operator overloading.

standardized to support typical collaboration models.

One goal of the API design was to have it as lean as possible. Meaning, that it should only provide the minimal set of functionality needed to support the service based communication paradigm consisting of the basic mechanisms: methods, events and fields.

Our definition of the notion "as lean as possible" in this context means: Essentially the API shall only deal with the functionality to handle method, field and event communica-

If we decided to provide a bit more than just that, then the reason generally was *"If solving a certain communication-related problem ABOVE our API could not be done*

Consequently, ara::com does not provide any kind of component model or framework, which would take care of things like component life cycle, management of program flow or simply setting up ara::com API objects according to the formal compo-

All this could be easily built on top of the basic ara::com API and needs not be

During the design phase of the API we constantly challenged each part of our drafts, whether it would allow for efficient IPC implementations from AP vendors, since we were aware, that you could easily break it already on the API abstraction level, making

One of the central design points was — as already stated in the introduction — to

So you will see in the later chapters, that the application developer, when using ara:- :com is free to chose the approach, which fits best to his application design, independent whether he implements the service consumer or service provider side of a

This allows for support of strictly real-time scheduled applications, where the application requires total control of what (amount) is done when and where unnecessary

On the other hand the more relaxed event based applications, which simply want to get notified whenever the communication layer has data available for them is also fully

The decision within AUTOSAR to genuinely support C++11/C++14 for AP was a very

For enhanced usability, comfort and a breeze of elegance ara::com API exploits C++ features like smart pointers, template functions and classes, proven concepts for asyn-

13 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Service Implementation

Service Skeleton

<span id="page-13-0"></span>**5 High Level API Structure**

<span id="page-13-1"></span>**5.1 Proxy/Skeleton Architecture**

pattern and also name it accordingly.

Service Consumer Implementation

Service Proxy

are generated:

on code level.

and back.

proach".

If you've ever had contact with middleware technology from a programmer's perspective, then the approach of a Proxy/Skeleton architecture might be well known to you.

Looking at the number of middleware technologies using the Proxy/Skeleton (sometimes even called Stub/Skeleton) paradigm, it is reasonable to call it the "classic ap-

So with ara::com we also decided to use this classical Proxy/Skeleton architectural

Service Interface Definition

generated from generated from Client Application Service Application

Middleware Transport Layer

**Figure 5.1: Proxy Skeleton Pattern**

The basic idea of this pattern is, that from a formal service definition two code artifacts

• Service Proxy: This code is - from the perspective of the service consumer, which wants to use a possibly remote service - the facade that represents this service

In an object-oriented language binding, this typically is an instance of a generated class, which provides methods for all functionalities the service provides. So the service consumer side application code interacts with this local facade, which then knows how to propagate these calls to the remote service implementation

• Service Skeleton: This code is - from the perspective of the service implementation, which provides functionalities according to the service definition - the code, which allows to connect the service implementation to the Communication Man-

14 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

agement transport layer, so that the service implementation can be contacted by

In an object-oriented language binding, this typically is an instance of a generated class. Usually the service implementation from the application developer is

So the service side application code interacts with this middleware adapter either by implementing abstract methods of the generated class or by calling methods

Further details regarding the structure of ara::com Proxies and Skeletons are shown in section [section](#page-23-0) [6.2](#page-23-0) and [section](#page-64-0) [6.3.](#page-64-0) Regarding this design pattern in general and its

Beside the APIs provided by proxies and skeletons, the ara::com API contains functionality, which is about crosscutting concerns and therefore cannot really be assigned

The approach in ara::com is to assign this kind of functionality to a Runtime singleton

ara::com API introduces specific data types, which are used throughout its various

• Types for async operation result management: ara::com relies on AUTOSAR AP specific data types (see [\[4\]](#page-7-3)), which are specific versions of C++ std::fu-

• Function wrappers: for various application side callback or handler functions to

ara::com defines signature and expected behavior of those types, but does not provide an implementation. The idea of this approach is, that platform vendors could easily

This is obvious for collection and pointer types as one of the major jobs of an IPC implementation has to deal with memory allocation for the data which is exchanged

15 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

interfaces. They can roughly be divided into the following classes:

come up with their own optimized implementation of those types.

• Pointer types: for pointers to data transmitted via middleware

• Collection types: for collections of data transmitted via middleware

connected with this generated class via a subclass relationship.

distributed service consumers.

of that generated class.

<span id="page-14-0"></span>**5.2 Runtime Interface**

to proxy/skeleton domain.

<span id="page-14-1"></span>**5.3 Data Type Abstractions**

ture/std::promise

between middleware users.

be called by the middleware

class (see [6.4\)](#page-86-0).

role in middleware implementations, see [\[2\]](#page-7-1) and [\[3\]](#page-7-2).

Being able to provide their own implementations allows to optimize for their chosen

For most of the types ara::com provides a default mapping to existing C++ types in ara/com/types.h. This default mapping decision could be reused by an AP product

The default mapping provided by ara::com even has a real benefit for a product vendor, who wants to implement its own variant: He can validate the functional behavior

ara::com API follows the concepts of error handling described in chapter "Error handling" in [\[4\]](#page-7-3). Checked Errors will be returned via ara::core::ErrorCode directly or an ara::core::ErrorCode embedded into a ara::core::Result, which ei-

The functionality provided with ara::core::Result and ara::core::Future (details, see [subsubsection](#page-54-0) [6.2.4.2\)](#page-54-0) allow the user of ara::com to chose between excep-

Checked Errors within ara::com API can only occur in the context of a call of a service interface method and is therefore fully covered in [subsection](#page-51-0) [6.2.4](#page-51-0) and

Unchecked Errors within ara::com API can occur in the context of **any** ara::com

The ara::com API does not throw any Execption. The only way to have exceptions is calling the get method of ara::core::Future, if the user decides to use this

16 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

of his own implementation against the implementation of the default mapping.

ther holds a valid return value or the ara::core::ErrorCode.

tion based or return code based error handling to some degree.

memory model.

<span id="page-15-0"></span>**5.4 Error Notification**

<span id="page-15-1"></span>**5.4.1 Checked Errors/Exceptions**

<span id="page-15-2"></span>**5.4.2 Unchecked Errors/Exceptions**

[subsection](#page-73-0) [6.3.4.](#page-73-0)

API call.

approach.

vendor.

<span id="page-16-0"></span>**6 API Elements**

some uniformity in our examples.

ARXML service description:

 type RadarObjects { active : bool objects : array { elementtype: uint8 size: variable

// types used within service

// events provided by service

// fields provided by service

error CalibrationFailed {

failureText : string

error InvalidConfigString {

 invalidConfig : string currentValidConfig : string

<span id="page-16-1"></span>RadarService {

 type Position { x: uint32 y: uint32 z: uint32

 event BrakeEvent { type:RadarObjects

 field UpdateRate { type:uint32 get: true set: true

 errorCode : 1 errorContext {

 errorCode : 2 errorContext {

 } } 

 } 

 } 

 } 

 } } 

 } }

The following subchapters will guide through the different API elements, which ara:: com defines. Since we will give code examples for various artifacts and provide sample code how to use those APIs from a developer perspective, it is a good idea to have

So we will use a virtual service (interface) called "RadarService". The following is a kind of a semi-formal description, which should give you an impression of what this "RadarService" provides/does and might be easier to read than a formal AUTOSAR

17 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

}

}

 } } 

}

}

 } } 

load).

}

raises {

// methods provided by service

 method Calibrate { param configuration {

 type: string direction: in

 param result { type: bool direction: out

method Adjust {

 type: Position direction: in

 param success { type: bool direction: out

 type: Position direction: out

"InvalidConfigString".

 CalibrationFailed InvalidConfigString

param target\_position {

param effective\_position {

oneway method LogCurrentState {}

calls and finally it provides three methods.

the final (maybe deviating) effective position.

**Listing 6.1: RadarService Definition**

So the example service RadarService provides an event "BrakeEvent", which consists of a structure containing a flag and a variable length array of uint8 (as extra pay-

Then it provides a field "UpdateRate", which is of uint32 type and supports get and set

Method "Adjust", to position the radar, which contains a target position as in-parameter and two out-parameters. One to signal the success of the positioning and one to report

The method "Calibrate" to calibrate the radar, getting an configuration string as inparameter and returning a success indicator as out-parameter. This method may raise two different application errors, in case the calibration failed: "CalibrationFailed" and

18 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The method "LogCurrentState" is a one way method, which means, that no feedback is returned to the caller, if the method is executed at all and with which outcome. It instructs the service RadarService to output its current state into its local log files.

Instance identifiers, which get used at proxy and as well at skeleton side, are such a central concept, that their explanation is drawn here — before the detailed description

Instance identifiers are used within ara::com, on client/proxy side, when a specific instance of a service shall be searched for or — at the server/skeleton side — when a

At ara::com API level the instance identifier is generally a technical binding specific

Therefore the concrete content/structure of which such an instance identifier consists, is totally technology specific: So f.i. SOME/IP is using 16 bit unsigned integer identifiers to distinguish different instances of the same service type, while DDS (DDS-RPC) uses

Independant of the binding technology the abstract facade of any concrete instance identifier shall apply to this signature at ara::com API level in namespace ara::-

**Listing 6.2: InstanceIdentifier class**

As you can see the instance identifier interface ara::com::InstanceIdentifier provides a ctor taking a string, which means it can be constructed from a string representation and it does provide a toString() method, which allows to get a stringified

This pair of ctor taking a string representation and the possibility to write out the string representation makes the ara::com::InstanceIdentifier "serializable". This allows it to be transferred, persisted, later re-used, ... (more on potential use

Introspection into this string (trying to interpret the content) makes no sense for the user of ara::com. As mentioned: The content will be highly middleware product/binding

19 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

representation of the technology specific ara::com::InstanceIdentifier.

<sup>4</sup> explicit InstanceIdentifier(const ara::core:string\_view value);

<sup>8</sup> InstanceIdentifier& operator=(const InstanceIdentifier& other);

<sup>6</sup> bool operator==(const InstanceIdentifier& other) const; <sup>7</sup> bool operator<(const InstanceIdentifier& other) const;

of ara::com proxies and skeletons in upcoming chapters.

<span id="page-18-0"></span>**6.1 Instance Identifiers**

identifier.

com:

3

<sup>9</sup> };

<sup>2</sup> public:

cases later).

specific!

specific instance of a service is created.

*string<256>* as service\_instance\_name.

<sup>5</sup> const ara::core:string\_view toString() const;

<sup>1</sup> class InstanceIdentifier {

Since it is a core feature, that the technical binding used by an ara::com based application is defined/specified by the integrator during deployment any expectations from an ara::com software developer regarding its content/structure are typically invalid. Logging it/tracing it out to a log channel might be helpful for debug analysis however.

Then, where does the software-developer get such a highly binding specific ara::-

The answer is: By an ara:com provided functionality, which translates a logical local name used typically by the software developer in his realm into the technology/binding specific ara::com::InstanceIdentifier. This indirection masters both chal-

• developer using ara::com does not need to know anything about bindings and

The local name from which the ara::com::InstanceIdentifier is constructed comes basically from AUTOSAR meta-model, describing your software component

The requirement for this local name — we will call it "instance specifier" from now on

The C++ representation of such an "instance specifier" is the class ara::core::InstanceSpecifier. Structurally it looks similar to the ara::com::InstanceIden-

**Listing 6.3: InstanceSpecifier class**

If the unambiguousness is ensured, the integrator/deployer can assign a dedicated technical binding with its specific instance IDs to those "instance specifier" via a "manifest file", which is specifically used for a distinct instantiation/execution of the exe-

This explicitly allows, to start the same executable N times, each time with a different manifest, which maps the same ara::core::InstanceSpecifier differently.

Details about the ara::com relation to the meta-model and the nature of nested con-

20 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

— is, that it is unambiguous within an executable. It has basically the form:

<context 0>/<context 1>/.../<context N>/<port name>

<sup>3</sup> // ctor to build specifier from AUTOSAR short name identifier

<sup>5</sup> explicit InstanceSpecifier(const ara::core:string\_view value);

<sup>9</sup> InstanceSpecifier& operator=(const InstanceSpecifier& other);

<sup>7</sup> bool operator==(const InstanceSpecifier& other) const; <sup>8</sup> bool operator<(const InstanceSpecifier& other) const;

com::InstanceIdentifier to be used in ara::com API calls?

• Integrators can adapt bindings in deployments

<sup>4</sup> // with '/' as separator between package names

<sup>6</sup> const ara::core:string\_view toString() const;

texts can be read more detailed in [section](#page-111-0) [9.4.](#page-111-0)

lenges:

model.

tifier:

<sup>2</sup> public:

<sup>10</sup> };

cutable.

their specifics

<sup>1</sup> class InstanceSpecifier {

The API ara:com provides the following function, to do the translation from the ara:- :core::InstanceSpecifier (local name in the software developers realm) to the

21 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

technical ara::com::InstanceIdentifier:

<sup>4</sup> ara::com::InstanceIdentifierContainer ara::com::runtime::ResolveInstanceIDs

**Listing 6.4: InstanceSpecifier Resolution**

Why this API does return an InstanceIdentifierContainer, which represents a collection of ara::com::InstanceIdentifier is in need of explanation: AUTOSAR supports, that the integrator may configure multiple technical bindings be-

This feature is called multi-binding and referred to at different parts in this document

Using multi-binding on the skeleton/server side is a common use case, since it simply

Contrary using multi-binding on the proxy/client side is a rather exotic one. E.g. it could be used to support some fail-over approaches (if binding A does not work, fall back on

• empty list: The integrator failed to provide a mapping for the abstract identifier.

• list with one element: The common case. Mapping to one concrete instance id of

• list with more than one element: Mapping to multiple technical instances with

Technically the middleware implementation of ResolveInstanceIDs() does a lookup of the ara::core::InstanceSpecifier from the service instance

Therefore the ara::core::InstanceSpecifier must be unambiguous within the

According to the previous explanations, the impression may have arisen that a software developer always has to resolve ara::core::InstanceSpecifier to ara:- :com::InstanceIdentifier manually (by a call to ResolveInstanceIDs())

22 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

first, before using ara:com APIs, which need instance identifier information.

allows different clients to use their preferred binding, when contacting the server.

hind one abstract identifier visible to the software component developer.

So the possible returns for a call of ResolveInstanceIDs() are:

<span id="page-21-0"></span>**6.1.1 When to use InstanceIdentifier versus InstanceSpecifier**

(ara::core::InstanceSpecifier modelName);

(you find a more detailed explanation in [section](#page-105-0) [9.3\)](#page-105-0).

This most likely is a configuration error.

one concrete technical binding.

manifest bundled within the process.

bundled service instance manifest.

possibly multiple technical bindings.

<span id="page-21-1"></span><sup>1</sup> namespace ara { <sup>2</sup> namespace com { <sup>3</sup> namespace runtime {

binding B).

<sup>5</sup> } <sup>6</sup> } <sup>7</sup> }

This would be indeed a bit awkward as we already mentioned, that the "typical" approach for a software developer, which implements an Adaptive AUTOSAR SWC, is to use abstract "instance specifiers" from the realm of the software component model.

As you will see in the upcoming chapters, which detail the APIs on the proxy and skeleton side, ara::com provides typically function overloads, which either take ara:: com::InstanceIdentifier OR ara::core::InstanceSpecifier, freeing the developer in the most common use cases, where he simply uses ara::core::In-

This means, that the direct use of ara::com::InstanceIdentifier and manual resolution of ara::core::InstanceSpecifier is intended more for power users with rather specific/exotic use cases. Some examples will be given in the chapters, where the corresponding ara::com API overrides at proxy/skeleton side are dis-

The fundamental difference between the two variants is this: An ara::com::InstanceIdentifier can be exchanged more easily between Adaptive Application-

As they already exactly contain all the technology specific information and do not need any further resolution via content of a service instance manifest such a serialized ara::com::InstanceIdentifier can be reconstructed within a different process and be used as long as his process has access to the same binding technol-

As discussed before the ara::com::InstanceIdentifier should only be used for "power users" since its format is stack vendor dependent and it contains technology binding information. The transfer or the storage of an ara::com::InstanceIdentifier may be very risky, therefore. As the transfer binding may not exist anymore after the transfer or re-storing or the ara::com::InstanceIdentifier of stack

23 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

vendor A may be interpreted by an application using the stack of vendor B.

stanceSpecifier from explicitly calling ResolveInstanceIDs().

ogy the ara::com::InstanceIdentifier is based upon.

<span id="page-22-0"></span>**6.1.1.1 Transfer of an InstanceIdentifier**

cussed.

s/processes!

The Proxy class is generated from the service interface description of the AUTOSAR

ara::com does standardize the interface of the generated Proxy class.The toolchain of an AP product vendor will generate a Proxy implementation class exactly implement-

Note: Since the interfaces the Proxy class has to provide are defined by ara::com, a generic (product independent) generator could generate an abstract class or a mock class against which the application developer could implement his service consumer application. This perfectly suits the platform vendor independent development of Adap-

ara::com expects proxy related artifacts inside a namespace "proxy". This namespace is typically included in a namespace hierarchy deduced from the service defini-

\* A HandleType must contain the information that is needed to create

\* Since the platform vendor is responsible for creation of handles,

\* ctor signature is not given as it is not of interest to the user.

\* \brief Two ServiceHandles are considered equal if they represent

\* StartFindService does not need an explicit version parameter as this

24 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* \param handler this handler gets called any time the service

 inline bool operator==(const HandleType &other) const; const ara::com::InstanceIdentifier &GetInstanceId() const;

\* That means only compatible services are returned.

\* availability of the services matching the given

 \* instance criteria changes. If you use this variant of \* FindService, the Communication Management has to

\* \brief Implementation is platform vendor specific

\* This information shall be hidden.

\* the same service instance.

\* is internally available in ProxyClass.

<span id="page-23-0"></span>**6.2 Proxy Class**

meta model.

ing this interface.

tive AUTOSAR SWCs.

tion and its context.

\* a proxy.

class HandleType {

\* \param other

\* \return bool

the

/\*\*

\*

\*

\*/

};

/\*\*

\*

 public: /\*\*

\*

\*

\*/

<span id="page-23-1"></span>class RadarServiceProxy {

\* continuously monitor the availability of the services

static ara::com::FindServiceHandle StartFindService(

static ara::com::FindServiceHandle StartFindService(

\* using all available/configured technical bindings.

static ara::com::FindServiceHandle StartFindService(

\* Method to stop finding service request (see above)

\* is a "one-shot" find request, which is:

\* instances currently exist)

\* by T shall be searched/found.

\* \param instanceId which instance of the service type defined

 \* \return a handle for this search/find request, which shall \* be used to stop the availability monitoring and related \* firing of the given handler. (\see StopFindService())

 \* This is an overload of the StartFindService method using an \* instance specifier, which gets resolved via service instance

ara::com::FindServiceHandler<RadarServiceProxy::HandleType> handler,

ara::com::FindServiceHandler<RadarServiceProxy::HandleType> handler,

\* This is an overload of the StartFindService method using neither

\* Semantics is, that ALL instances of the service shall be found, by

ara::com::FindServiceHandler<RadarServiceProxy::HandleType> handler);

static void StopFindService(ara::com::FindServiceHandle handle);

\* Opposed to StartFindService(handler, instance) this version

\* - synchronous, i.e. it returns after the find has been done

 \* - does reflect the availability at the time of the method \* call. No further (background) checks of availability are

\* \param instanceId which instance of the service type defined

static ara::com::ServiceHandleContainer<RadarServiceProxy::HandleType>

25 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

 \* and a result list of matching service instances is \* available. (list may be empty, if no matching service

\* and call the handler on any change.

ara::com::InstanceIdentifier instanceId);

\* \param instanceSpec instance specifier

ara::core::InstanceSpecifier instanceSpec);

\* instance specifier nor instance identifier.

\* by T shall be searched/found.

\*

\*

\*/

/\*\*

\*/

/\*\*

 \* \*/

/\*\*

\*/

/\*\*

\* done.

FindService(

\*

 \* \*/

\* manifest.

ara::com::InstanceIdentifier instanceId);

ara::core::InstanceSpecifier instanceSpec);

\* instance specifier nor instance identifier.

\* handle which identifies a service.

\* ProxyClass::FindService method.

\* proxy should represent.

\* deployment or it can be obtained using the

explicit RadarServiceProxy(HandleType &handle);

\* proxy instances are not copy constructible.

\* proxy instances are not copy assignable

\* \brief Public member for the BrakeEvent

\* \brief Public member for the Calibrate method

\* \brief Public Field for UpdateRate

events::BrakeEvent BrakeEvent;

fields::UpdateRate UpdateRate;

\* using all available/configured technical bindings.

\* \brief The proxy can only be created using a specific

\* This handle can be a known value which is defined at

\* \param handle The identification of the service the

RadarServiceProxy(RadarServiceProxy &other) = delete;

\* This is an overload of the FindService method using an

\* instance specifier, which gets resolved via service instance

static ara::com::ServiceHandleContainer<RadarServiceProxy::HandleType>

\* This is an overload of the StartFindService method using neither

\* Semantics is, that ALL instances of the service shall be found, by

static ara::com::ServiceHandleContainer<RadarServiceProxy::HandleType>

RadarServiceProxy& operator=(const RadarServiceProxy &other) = delete;

26 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

/\*\*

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

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

\* manifest.

FindService(

FindService();

<sup>144</sup> methods::Calibrate Calibrate;

<sup>149</sup> methods::Adjust Adjust;

<sup>147</sup> \* \brief Public member for the Adjust method

<sup>154</sup> methods::LogCurrentState LogCurrentState;

<span id="page-26-0"></span>**6.2.1 Constructor and Handle Concept**

to communicate with a possibly remote service.

*is this handle and how to create it/where to get it from?"*

binding implementation is able to contact the service.

plementation/technical transport layer!

service instances, which returns such handles.

really backed by an existing service instance.

Management independent.

<sup>152</sup> \* \brief Public member for the LogCurrentState fire-and-forget method

**Listing 6.5: RadarService Proxy**

As you can see in the figure [6.5](#page-23-1) ara::com prescribes the Proxy class to provide a constructor. This means, that the developer is responsible for creating a proxy instance

The [ctor](#page-11-1) takes a parameter of type RadarServiceProxy::HandleType — an inner class of the generated proxy class. Probably the immediate question then is: *"What*

What it is, should be straightforward: After the call to the [ctor](#page-11-1) you have a proxy instance, which allows you to communicate with the service, therefore the handle has to contain the needed addressing information, so that the Communication Management

What exactly this address information contains is totally dependent on the binding im-

That already partly answers the question *"how to create/where to get it"*: Really creating is not possible for an application developer as he is — according to AUTOSAR core concepts — implementing his application AP product and therefore Communication

The solution is, that ara::com provides the application developer with an API to find

This part of the API is described in detail here: [subsection](#page-28-0) [6.2.2.](#page-28-0) The co-benefit from this approach — that proxy instances can only be created from handles, which are the result of a "FindService" API — is, that you are only able to create proxies, which are

27 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

145

150

<sup>146</sup> /\*\*

<sup>148</sup> \*/

<sup>151</sup> /\*\*

<sup>153</sup> \*/

<sup>155</sup> };

<span id="page-27-0"></span>*AUTOSAR Binding Implementer Hint*

ProxyClass::FindService:

one on a remote ECU.

transport bindings.

the same AP infrastructure)

implementation.

When implementing an ara::com compliant binding, you have to decide what information

To get the bigger picture you have to look at the handle-type in the context of the Service Discovery mechanism (see [section](#page-102-0) [9.2\)](#page-102-0) and to understand what Multi-Binding means (see [section](#page-105-0) [9.3\)](#page-105-0). When you have implemented the Service Discovery

functionality within your AP product and therefore the functionality of [subsection](#page-28-0) [6.2.2](#page-28-0) you may most likely encounter those typical scenarios, when an ara::com application calls

• the found service is located within a different application on the same node (within

The possible combinations could increase complexity: For an existing service type any of

applications talks to is locally in the same process (this is not that strange if you think of large application with much code re-use), one on the same ECU in a different process and

ara::com user. By the way: this functionality is called Multi-Binding as you have a service abstraction in the form of a proxy class, which is bound to multiple different

In all cases the application developer using ara::com interacts with instances of the same

*In a nutshell*: What the AP product vendor has to provide, is a Proxy class implementation, which is able to delegate to completely different transport layer implementations depending

**Table 6.1: AUTOSAR Binding Implementer Hint - handle class**

28 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The somewhat obvious expectation from an AP product is now, that it provides ways to

Meaning that if the developer uses a proxy instance constructed from an instance of HandleType, which denotes the instance of the service local to the proxy user, then the Proxy implementation should use a different technical solution (in this case for instance a simple local function call / local in address space copies) than in the case of a proxy constructed from an instance of HandleType denoting a remote service instance.

on the information contained in the instance of HandleType given in the [ctor](#page-11-1).

those cases may apply at the same time — one instance of the service which the

We (ara::com design team) require that such a setup works seamlessly for the

• the found service is located on a different node on the network

• the found service is located within the same process

Proxy class, where you provided the implementation.

communicate in those different cases efficiently.

you embed into the implementation of your handle class and how you react in your implementation of the proxy class [ctor](#page-11-1) on the information embedded into your handle

So the question which probably might come up here: Why this indirection, that an application developer first has to call some ara::com provided functionality, to get a handle, which I then have to use in a [ctor](#page-11-1) call? ara::com could have given back

The reason for that could be better understood, after reading how ara::com handles the access to events [\(subsection](#page-35-0) [6.2.3\)](#page-35-0). But what is sufficient to say at this point is,

And because of this there are use cases, where the application developer wants to use

So if you just accept, that there are such cases, the decision for this indirection via handles becomes clear: ara::com cannot know, whether an application developer wants always the same proxy instance (explicitly sharing state) or always a new instance each time he triggers some "FindService" functionality, which returns a proxy for exactly the

So by providing this indirection/decoupling the decision is in the hands of the ara::-

Instances of the Proxy class on the other hand are neither copy constructible nor copy assignable! This is an explicit design decision, which complements the idea of forcing

The instances of a proxy class might be very resource intensive because of owning event/field caches, registered handlers, complex state,... and so on. Thus, when allowing copy construction/copy assignment, there is a risk that such copies are done

So — in a nutshell — forcing the user to go the route via HandleType for Proxy

The Proxy class provides class (static) methods to find service instances, which are

Since the availability of service instances is dynamic by nature, as they have a life cycle, ara::com provides two different ways to do a "FindService" for convenience in

• StartFindService is a class method, which starts a continuous "FindService" activity in the background, which notifies the caller via a given callback anytime

• FindService is a one-off call, which returns available instances at the point in

29 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

creation shall sensitize him, that this decision shall be well thought out.

the availability of instances of the service changes.

directly a proxy instance instead of a handle from "FindService" functionality.

different instances of a proxy, all "connected" to the same service instance.

that a proxy instance contains certain state.

same service instance.

the construction via HandleType.

com user.

unintended.

general:

<span id="page-28-0"></span>**6.2.2 Finding Services**

time of the call.

compatible with the Proxy class.

Both of those methods come in three different overrides, depending on the instance

The semantics of no-argument variant is simple: Find all services of the given type, irrespective of their binding and binding specific instance identifier. Note, that only technical bindings will be used for finding/searching, which are configured for the corresponding service interface within the service instance manifest in the form of a Ser-

Note that only technical bindings will be used for finding/searching, which are configured for the corresponding service interface within the service instance manifest in the

The synchronous one-off variant FindService returns a container of handles (see [subsection](#page-26-0) [6.2.1\)](#page-26-0) for the matching service instances, which might also be empty, if no

Opposed to that, the StartFindService returns a FindServiceHandle, which can be used to stop the ongoing background activity of monitoring service instance

The first (and specific for this variant) parameter to StartFindService is a user

Any time the binding detects, that the availability of service instances matching the given instance criteria in the call to StartFindService has changed, it will call the user provided handler with an updated list of handles of the now available service

Right after being called, StartFindService behaves similar to FindService in the sense, that it will fire the user provided handler function with the currently available

After that initial callback, it will call the provided handler again in case of changes of

*Note*, that it is explicitly allowed, that the ara::com user/developer does call

For this purpose, the handler explicitly gets the FindServiceHandle argument. The handler needs not to be re-entrant. This means, that the binding implementer has to

30 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>1</sup> using FindServiceHandler = std::function<void(ServiceHandleContainer<T

identifier approach taken (see [section](#page-18-0) [6.1\)](#page-18-0):

• one taking NO argument.

viceInterfaceDeployment.

form of a service interface deployment.

matching service instance is currently available.

provided handler function with the following signature:

service instances, which might be also an empty handle list.

care for serializing calls to the user provided handler function.

StopFindService within the user provided handler.

availability via call to StopFindService.

>, FindServiceHandle)>;

this initial service availability.

instances.

• one taking an ara::com::InstanceIdentifier

• one taking an ara::core::InstanceSpecifier

*Note*, that ServiceHandleContainer can be implemented as an allocating or nonallocating container, when used either as a return value of FindService or as a parameter to FindServiceHandler, as long as it fulfils general and sequence con-

Regardless whether you use the one-off FindService or the StartFindService variant, in both cases you get a handle identifying the — possibly remote — service

But what happens if the service instance goes down and later comes up again e.g. due to some life cycle state changes? Can the existing proxy instance at the service consumer side still be re-used later, when the service instance gets available again?

The good news is: The ara::com design team decided to require this re-use possibility from the binding implementation as it eases the typical task of implementing service

In the service based communication universe it is expected, that during the life time of the entire system (e.g. vehicle) service provider and consumer instances are starting

To deal with that, there is the service discovery infrastructure, where the life cycle of service providers and consumers is monitored in terms of service offerings and service

If a service consumer application has instantiated a service proxy instance from a handle returned from some of the Find Service variants, the sequence which might

31 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

up and going down again due to their own life cycle concepts frequently.

tainer requirements of the C++ programming language.

instance, from which you then create your proxy instance.

<span id="page-30-0"></span>**6.2.2.1 Auto Update Proxy instance**

possibly occur is shown in the figure below.

consumers.

(re)subscriptions!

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

ara::com App

T0

T1

T2

T3

T4

Explanation of figure [6.1:](#page-31-0)

ara::com App

ara::com App

ara::com App

ara::com App

scribed according to [6.2.3.2\)](#page-38-1).

(kSubscribed) before.

consumer from either:

Proxy

Proxy

Proxy

Proxy

Proxy

callMethod : success

callMethod : failed

<span id="page-31-0"></span>callMethod : success

**Figure 6.1: Auto Updating of Proxy Instance**

• **T0**: The service consumer may successfully call a service method of that proxy (and GetSubscriptionState() on subscribed events will return kSub-

• **T2**: A call of a service method on that proxy will lead to a checked exception (ara::com::ServiceNotAvailableException), since the targeted service instance of the call does not exist anymore. Correspondingly GetSubscriptionState() on any subscribed event will return kSubscriptionPending (see also [6.2.3.2\)](#page-38-1) at this point even if the event has been successfully subscribed

• **T3**: The service instance comes up again, notified via service discovery infrastructure. The Communication Management at the proxy side will be notified and will silently update the proxy object instance with a possibly changed transport layer addressing information. This is illustrated in the figure with transport layer part of the proxy, which changed the color from blue to rose. The *Binding imple-*

• **T4**: Consequently service method calls on that proxy instance will succeed again and GetSubscriptionState() on events which the service consumer had

This convenience behavior of a proxy instance saves the implementer of a service

32 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

*menter hint* part below discusses this topic more detailed.

subscribed before, will return kSubscribed again.

• **T1**: The service instance goes down, correctly notified via service discovery.

Auto Update Proxy Instance

• polling via GetSubscriptionState() on events, which indicates that service

• registering a FindServiceHandler, which gets called in case service instance

and then to recreate a proxy instance from the new handle (and redo needed event

33 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• re-triggering a one-off FindService to get a new handle.

instance has gone down

gets down or up with a new handle.

or:

subscribe calls).

*Note*, in case you have registered a FindServiceHandler, then the binding implementation must assure, that it does the "auto updating" of existing proxy instances

The reason for this is: It shall be supported, that the application developer can interact successfully with an existing proxy instance within the FindServiceHandler, when the handle of the proxy instance is given in the call, signaling, that the service instance

RadarServiceProxy::HandleType> curHandles, FindServiceHandle handle) {

**Listing 6.6: Access to proxy instance within FindService handler**

34 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**before** it calls the registered FindServiceHandler!

This expectation is shown in the following code snippet:

<sup>7</sup> void radarServiceAvailabilityHandler(ServiceHandleContainer<

<sup>8</sup> for (RadarServiceProxy::HandleType handle : curHandles) { <sup>9</sup> if (handle.GetInstanceId() == myRadarProxy->GetHandle().

<sup>11</sup> \* This call on the proxy instance shall NOT lead to an

<sup>12</sup> \* regarding service instance not reachable, since proxy

<sup>13</sup> \* should be already auto updated at this point in time.

<sup>15</sup> ara::core::Future<Calibrate::Output> out =

<sup>16</sup> myRadarProxy->Calibrate("test");

<sup>18</sup> // ... do something with out.

<sup>2</sup> \* Reference to radar instance, we work with,

<sup>3</sup> \* initialized during startup

GetInstanceId()) {

<sup>10</sup> /\*\*

exception,

instance

<sup>14</sup> \*/

<sup>19</sup> } <sup>20</sup> } <sup>21</sup> }

<sup>5</sup> RadarServiceProxy \*myRadarProxy;

is up again.

<sup>1</sup> /\*\*

<sup>4</sup> \*/

6

17

*AUTOSAR Binding Implementer Hint*

the service instance.

be done first.

formerly constructed!

returned handle somewhere persistently.

For the binding implementer it is important to understand, that this "auto updating" of existing proxy instances shall also work, when the low level transport level addressing of

implementation! For instance, if we have a SOME/IP network binding in place between the proxy instance and the service instance implementation, after a service instance restart, the port number under which the service instance can be reached, might indeed have changed. Nevertheless the "auto updating" of the proxy instance shall seamlessly work!

If you recall the discussion (see [Table](#page-27-0) [6.2.1](#page-27-0) and [section](#page-105-0) [9.3\)](#page-105-0), where we gave some hints, what a binding implementer could/would embed into the proxy handle instance, then the

At the point in time the handle is generated by the binding/discovery implementation AP product, most likely the initial transport layer addressing information of the service instance will be encoded into the handle, so that the proxy instance created from it, is able to contact

*Note*, that this could be also a performance optimization for setups, where the transport layer addressing information of the service instance remains constant throughout life cycles! In this case you could do a service lookup once in the life time and store the

Anytime the service consumer starts up again — instead of triggering one of the Find Service variants — it could directly re-use the persisted handle to create the proxy

In case the proxy instance gets "auto updated" behind the scenes as required by

is now invalid). Here two different cases have to be distinguished:

information, calls to the service instance may fail.

instance. The optimization lies in the fact, that no — eventually costly — discovery needs to

ara::com, when the service instance gets re-offered, it might be the case — as we did lay out above — that the transport layer addressing information has changed. This would obviously mean, that the proxy instance after an update uses a different transport layer addressing information than was contained in the handle from which the instance has been

On the other hand this also means, that the user is allowed to create a proxy instance from an outdated handle (outdated in the sense, that the transport layer addressing information

• at the time of construction of the proxy instance with this outdated handle, the binding implementation is NOT aware of the new transport layer address. This would have the effect, that directly AFTER the construction of the proxy with outdated addressing

But at the time the service instance gets (re)offered and the new transport layer addressing information of the instance is visible/known to the binding implementation 5 5

35 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Whether this might happen at all, fully depends on the transport layer binding

question might come up, how it interferes with the "auto updating" in place?

the service instance has changed after it went down and up again!

4 4 of the AP product it shall apply the "auto update" to the proxy instance (updating with

• at the time of construction of the proxy instance with this outdated handle, the binding implementation is already aware of the new transport layer address and uses this

The "auto update" mechanism even has to work, if the service instance is changing

**Table 6.2: AUTOSAR Binding Implementer Hint - auto update**

For each event the remote service provides, the proxy class contains a member of a event specific wrapper class. In our example the member has the name BrakeEvent

As you see in [6.5](#page-23-1) all the event classes needed for the proxy class are generated inside a specific namespace events, which is contained inside the proxy namespace.

The member in the proxy is used to access events/event data, which are sent by the service instance our proxy is connected to. Let's have a look at the generated event

<sup>8</sup> \* \brief The application expects the CM to subscribe the event.

<sup>10</sup> \* The Communication Management shall try to subscribe and resubscribe

<sup>12</sup> \* The error handling shall be kept within the Communication Management

<sup>14</sup> \* The function returns immediately. If the user wants to get notified, <sup>15</sup> \* when subscription has succeeded, he needs to register a handler <sup>16</sup> \* via \see SetSubscriptionStateChangeHandler(). This handler gets

<sup>19</sup> \* \param maxSampleCount maximum number of samples, which can be held.

36 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

new transport layer address).

transport layer mechanism completely.

and is of type events::BrakeEvent.

<sup>5</sup> using SampleType = RadarObjects;

<sup>3</sup> \* \brief Shortcut for the events data type.

<sup>11</sup> \* until \see Unsubscribe() is called explicitly.

<sup>17</sup> \* then called after subscription was successful.

<sup>21</sup> void Subscribe(size\_t maxSampleCount);

<sup>24</sup> \* \brief Query current subscription state.

one instead.

<span id="page-35-0"></span>**6.2.3 Events**

class for our example: <sup>1</sup> class BrakeEvent {

<sup>2</sup> /\*\*

<sup>4</sup> \*/

<sup>7</sup> /\*\*

<sup>9</sup> \*

. <sup>13</sup> \*

<sup>18</sup> \*

<sup>20</sup> \*/

<sup>23</sup> /\*\*

22

6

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

\*

\*/

/\*\*

\*/

/\*\*

\*

void Unsubscribe();

\* \return Current state of the subscription.

\* \brief Unsubscribe from the service.

\* implementation to use event style mode.

\* Remove handler set by SetReceiveHandler()

void UnsetReceiveHandler();

ara::com::SubscriptionState GetSubscriptionState() const;

\* \brief Get the number of currently free/available sample slots.

\* already exceeds the max number given in Subscribe().

ara::core::Result<size\_t> GetFreeSampleCount() const noexcept;

\* Setting a receive handler signals the Communication Management

 \* I.e. the registered handler gets called asynchronously by the \* Communication Management as soon as new event data arrives for \* that event. If the user wants to have strict polling behavior, \* where no handler is called, NO handler should be registered.

 \* Communication Management implementation has to serialize calls \* to the handler: Handler gets called once by the MW, when new

 \* receive handler, MW must - in case new events arrived in the \* meantime - defer next call to receive handler until after \* the previous call to receive handler has been completed.

void SetReceiveHandler(ara::com::EventReceiveHandler handler);

 \* Setting a subscription state change handler, which shall get \* called by the Communication Management implementation as soon

\* Communication Management implementation will serialize calls

37 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* as the subscription state of this event has changed.

 \* to the registered handler. If multiple changes of the \* subscription state take place during the runtime of a \* previous call to a handler, the Communication Management \* aggregates all changes to one call with the last/effective

\* When application calls GetNewSamples() again in the context of the

\* Handler may be overwritten anytime during runtime.

\* Provided Handler needs not to be re-entrant since the

\* events arrived since the last call to GetNewSamples().

 \* \return number from 0 - N (N = count given in call to Subscribe()) \* or an ErrorCode in case of number of currently held samples

\* state.

\* Handler may be overwritten during runtime.

void UnsetSubscriptionStateChangeHandler();

ara::com::SubscriptionStateChangeHandler handler);

\* Remove handler set by SetSubscriptionStateChangeHandler()

\* \brief Get new data from the Communication Management

 \* \pre BrakeEvent::Subscribe has been called before \* (and not be withdrawn by BrakeEvent::Unsubscribe)

\* callback, which shall be called with new sample.

\* are fetched as long as there are free sample slots.

\* \return Result, which contains the number of samples,

to the concrete type, which is then used throughout the interface.

 \* This callable has to fulfill signature \* void(ara::com::SamplePtr<SampleType const>)

ara::core::Result<size\_t> GetNewSamples(

\* buffers and provide it in callbacks to the given callable f.

\* upper bound of samples to be fetched from middleware buffers.

\* Default value means "no restriction", i.e. all newly arrived samples

 \* which have been fetched and presented to user via calls to f or an \* ErrorCode in case of error (e.g. precondition not fullfilled)

size\_t maxNumberOfSamples = std::numeric\_limits<size\_t>::max());

**Listing 6.7: Proxy side BrakeEvent Class**

The data type of the event data in our example event is RadarObjects (see [6.1\)](#page-16-1). The first you encounter is the using-directive which assigns the generic name SampleType

38 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

void SetSubscriptionStateChangeHandler(

\*

\*/

/\*\*

\*/

/\*\*

\*

\*

\*

\*

\*

\*/

};

F&& f,

 \* \param f \* \parblock

\* \parblockend

\* \parblockend

template <typename F>

\* \parblock

\* \param maxNumberOfSamples

<span id="page-38-0"></span>**6.2.3.1 Event Subscription and Local Cache**

ment, that you are now interested in receiving events.

<sup>8</sup> void Subscribe(size\_t maxSampleCount);

<span id="page-38-1"></span>**6.2.3.2 Monitoring Event Subscription**

event wrapper instance with the given maxSampleCount.

How that works in detail is described in [subsubsection](#page-42-0) [6.2.3.3\)](#page-42-0).

Management has accepted the order to care for subscription.

get feedback about the success of the subscription, he might call:

for setting up the subscription might take some time.

<sup>2</sup> \* \brief query current subscription state.

<sup>4</sup> \* \return current state of the subscription.

service instance.

<sup>1</sup> /\*\*

<sup>3</sup> \* <sup>4</sup> \* .... <sup>5</sup> \*

<sup>7</sup> \*/

<sup>1</sup> /\*\*

<sup>3</sup> \*

The mere fact, that there exists a member of the event wrapper class inside the proxy instance does not mean, that the user gets instant access to events raised/sent out by

First you have to "subscribe" for the event, in order to tell the Communication Manage-

For that purpose the event wrapper class of ara::com provides the method

<sup>2</sup> \* \brief The application expects the CM to subscribe the event.

<sup>6</sup> \* \param maxSampleCount maximum number of samples, which can be held.

This method expects a parameter maxSampleCount, which basically informs Communication Management implementation, how many event samples the application intends to hold at maximum. Therefore — with calling this method, you not only tell the Communication Management, that you now are interested in receiving event updates, but you are at the same time setting up a "local cache" for those events bound to the

This cache is allocated and filled by the Communication Management implementation, which hands out smartpointers to the application for accessing the event sample data.

The call to the Subscribe method is asynchronous by nature. This means that at the point in time Subscribe returns, it is just the indication, that the Communication

The subscription process itself may (most likely, but depends on the underlying IPC implementation) involve the event provider side. Contacting the possibly remote service

So the binding implementation of the subscribe is allowed to return immediately after accepting the subscribe, even if for instance the remote service instance has not yet acknowledged the subscription (in case the underlying IPC would support mechanism like acknowledgment at all). If the user — after having called Subscribe — wants to

39 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>5</sup> \*/

edge has not yet arrived.

per instance:

<sup>1</sup> /\*\*

<sup>5</sup> \*

<sup>7</sup> \*/

ture:

by

subscription

• Polling via GetSubscriptionState

<sup>4</sup> \* state of this event has changed.

kSubscriptionPending };

**before** the first call to Subscribe.

SubscriptionState)>;

<sup>6</sup> \* Handler may be overwritten during runtime.

<sup>8</sup> void SetSubscriptionStateChangeHandler(ara::com:: SubscriptionStateChangeHandler handler);

<sup>6</sup> ara::com::SubscriptionState GetSubscriptionState() const;

In the case the underlying IPC implementation uses some mechanism like a subscription acknowledge from the service side, then an immediate call to GetSubscriptionState after Subscribe may return kSubscriptionPending, if the acknowl-

Otherwise — in case the underlying IPC implementation gets instant feedback, which is very likely for local communication — the call might also already return kSubscribed.

• Registering a handler, which gets called, when the subscription state changes

The first possibility by using GetSubscriptionState we have already described above. The second possibility relies on using the following method on the event wrap-

<sup>2</sup> \* Setting a subscription state change handler, which shall get called

Here the user may register a handler function, which has to fulfill the following signa-

Anytime the subscription state changes, the Communication Management implementation calls the registered handler. A typical usage pattern for an application developer, who wants to get notified about latest subscription state, would be to register a handler

After having accepted the "subscribe order" the Communication Management implementation will call the handler first with argument SubscriptionState.kSubscriptionPending and later — as it gets acknowledgment from the service side —

Again the note: If the underlying implementation does not support a subscribe acknowledgment from the service side, the implementation could also skip the first call

40 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

it will call the handler with argument SubscriptionState.kSubscribed.

<sup>3</sup> \* the Communication Management implementation as soon as the

<sup>1</sup> enum class SubscriptionState { kSubscribed, kNotSubscribed,

<sup>2</sup> using SubscriptionStateChangeHandler = std::function<void(

If the user needs to monitor the subscription state, he has two possibilities:

to the handler with argument SubscriptionState.kSubscriptionPending and

Calls to the registered "subscription state change" handler are done fully asynchronous. That means, they can even happen, while the call to Subscribe has not

Once the user has registered such a "subscription state change" handler for a certain event, he may receive multiple calls to this handler. Not only initially, when the state changes from SubscriptionState.kNotSubscribed to Subscription-State.kSubscribed (eventually via an intermediate step SubscriptionState. kSubscriptionPending), but also anytime later as the service providing this event

The service might therefore toggle between availability and (temporarily) unavailability or it might even unexpectedly crash and restart. Those changes of the availability of the service instance providing the event may be visible to the proxy side Communication

The Communication Management therefore will fire the registered "subscription state change" handler, whenever it detects such changes, which have influence on the event

Additionally (and maybe even more important) — the Communication Management implementation takes care of renewing/updating event subscriptions done by the user,

This mechanism is closely coupled with the "Auto Update Proxy instance" mechanism already described above [\(6.2.2.1\)](#page-30-0): Since the Communication Management implementation monitors the availability of the service instances, the service proxies are con-

The mechanism does not only "auto-update" its proxies if needed, but also "silently" re-subscribes any event subscription already done by the user, after it has updated a

This can be roughly seen as a very useful comfort feature — without this "re-subscribe

With registration of a "subscription state change" handler, the user has now another possibility to monitor the current availability of a service! Beside the possibility to register a FindServiceHandler as described in [6.2.2,](#page-28-0) the user, who has registered a "subscription state change" handler, can monitor the service availability indirectly by

In case the service instance, the proxy is connected to, goes down, the Communication Management calls the handler with argument SubscriptionState.kSubscriptionPending. As soon as the "re-subscribe after update" was successful, the Communication Management calls the handler with argument Subscription-

41 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

after update", the "auto-update" alone seemed to be a halfhearted approach.

**directly** call it with argument SubscriptionState.kSubscribed.

may have a certain life-cycle (maybe bound to certain vehicle modes).

yet returned. The user has to be aware of this!

nected to it automatically once the service is available.

Management implementation.

subscription state.

whenever needed.

proxy instance.

calls to his handler.

State.kSubscribed.

An ara::com compliant Communication Management implementation has to serialize calls to the user registered handler. I.e.: If a new subscription state change happens, while the user provided handler from a previous call of a state change is still running, the Communication Management implementation has to postpone the next call until

Several subscription state changes, which happen during the runtime of a user registered state change handler, shall be aggregated to one call to the user registered

Depending on the used IPC or transport layer technology the lifetime/availability of the service as a whole (represented by the proxy instance) and the availability of its subparts

With SOME/IP f.i., there is the contract, that the service availability as a whole is notified and the expectation/contract is, that then automatically all subparts are available as well.

The mechanism of registering the "subscription state change" handler with the expectation to steadily monitor state changes in the background is similar or related to the mechanism of Proxy::FindService (see [subsection](#page-28-0) [6.2.2\)](#page-28-0), where the user can also register a

So from implementation view point — depending on the used transport layer technology —

**Table 6.3: AUTOSAR Binding Implementer Hint - availability of service**

42 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Here in ara::com we do not require this tight coupling! So generally it would be supported/allowed, that a service instance could be found (see [subsection](#page-28-0) [6.2.2\)](#page-28-0) and methods could be called on it (via the proxy), but the "subscription state" switches to SubscriptionState.kNotSubscribed, because the service has withdrawn just the

the previous has returned.

handler with the effective/last state.

*AUTOSAR Binding Implementer Hint*

event, which the user has subscribed to.

implementation-wise.

(e.g. events, fields methods) may be distinguishable or not.

handler to monitor availability changes of service instances.

those mechanisms may depend on each other or may be tightly coupled

<span id="page-42-0"></span>**6.2.3.3 Accessing Event Data — aka Samples**

<sup>8</sup> ara::core::Result<size\_t> GetNewSamples(

• there aren't any new samples in the buffers

<sup>2</sup> \* \brief Get new data from the Communication Management

<sup>3</sup> \* buffers and provide it in callbacks to the given callable f.

<sup>10</sup> size\_t maxNumberOfSamples = std::numeric\_limits<size\_t>::max());

requirement: void(ara::com::SamplePtr<SampleType const>).

As you can see, the API is a function template, due to the fact, that the first parameter f is a very flexible user provided [Callable](#page-11-2), which has to fulfill the following singnature

The second argument of type size\_t controls the maximum number of event samples, that shall be fetched/deserialized from the middleware buffers and then presented to

On a call to GetNewSamples(), the ara::com implementation checks first, whether the number of event samples held by the application already exceeds the maximum number, which it had committed in the previous call to Subscribe(). If so, an ara::core::ErrorCode is returned. Otherwise ara::com implementation checks, whether underlying buffers contain a new event sample and — if it's the case — deserializes it into a sample slot and then calls the application provided f with a SamplePtr pointing to this new event sample. This processing (checking for further samples in the buffer and calling back the application provided callback f) is repeated until either:

• there are further samples in the buffers, but the application provided maxNumberOfSamples argument in call to GetNewSamples() has been reached.

• there are further samples in the buffers, but the application already exceeds its

Within the implementation of callback f, which the application/user provides, it can be decided, what to do with the passed SamplePtr argument (i.e. by eventually doing a deep inspection of the event data): Shall the new sample be "thrown away", because it is not of interest or shall it be kept for later. To get an idea, what keeping/throwing away

43 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

maxSampleCount, which it had committed in Subscribe().

NewSamples.

<sup>9</sup> F&& f,

<sup>7</sup> template <typename F>

the application in form of a call to f.

<sup>1</sup> /\*\*

<sup>4</sup> \* <sup>5</sup> \* .... <sup>6</sup> \*/

So, after you successfully subscribed to an event according to the previous chapters, how is the access to received event data samples achieved? The event data, which is sent from the event emitter (service provider) to subscribing proxy instances is in typical IPC implementations — accumulated/queued in some buffers (e.g. kernel buffers, special IPC implementation controlled shared memory regions, ...). So there has to be taken an **explicit** action, to get/fetch those event samples from those buffers, eventually deserialze it and and then put them into the event wrapper class instance specific cache in form of a correct SampleType. The API to trigger this action is Get-

of event samples means, the semantics of the SamplePtr, which is the access/entry

The returned ara::core::Result contains either an ErrorCode or — in the success case — the number of calls to f, which have been done in the context of the

A SamplePtr, which is handed over from the ara::com implementation to application/user layer is — from a semantical perspective — a unique-pointer (very similar to a std::unique\_ptr): When the ara::com implementation hands it over an ownership transfer takes place. From now on the application/user is responsible for the lifetime management of the underlying sample. As long as the user doesn't free the sample by destroying the SamplePtr or by calling explicit assignment-ops/modifiers on the SamplePtr instance, the ara::com implementation can not reclaim the mem-

Those memory-slots, in which the event sample data reside, are allocated by the ara::com implementation. This typically takes place in the context of the call to Subscribe(), where the user/application defines by parameter maxSampleCount, what maximum number of event data samples it wants to have concurrently accessible. Within later GetNewSamples() calls, the ara::com implementation then populates/ fills such a "sample slot" (if one is free) and passes a SamplePtr pointing to it in the

In the callback implementation the user/application decides then, what to do with this passed in SamplePtr. If it wants to keep the sample for later access (i.e. after the return of the callback, it will make a copy at some outer scope location, where it fits in its software component architecture. The decission, whether to copy it (i.e. keep it) might simply depend on the properties/values of the event sample data. In this case the callback implementation is basically applying a "filter" on the received event samples. Since we stated, that the SamplePtr behaves like a std::unique\_ptr), the above statement has to be slightly corrected: The implementation — when deciding to keep that event sample — is obviously not copying that passed in SamplePtr, but moving

The small example in [6.8](#page-46-0) shows — beside other things — in method handleBrakeEventReception() how such a callback implementation could realize simple filtering and moving of samples to a global storage with a "LastN" semantic for later

44 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

point to the event sample data has to be fully understood.

<span id="page-43-0"></span>**6.2.3.4 Event Sample Management via SamplePtrs**

The following chapter shall clarify this.

ory slot occupied by this sample.

user/application callback f.

it to a outer scope location.

use/processing.

GetNewSamples call.

*AUTOSAR Binding Implementer Hint*

As laid out in the previous chapters, the memory allocation for samples in the process space of the event receiving proxy instance is the job of the binding implementation. It should be done in the context of the <event>::Subscribe call as there might be resource critical applications (like ASIL qualified ones), which explicitly shift their calls to Subscribe to an initialization phase, where memory allocation from kernel is allowed. So - a binding implementation, which shifts real memory allocation to a later phase (after execution of the Subscribe call), should keep in mind, that there might be applications, which could not live with such an implementation decission as then the application has no

control anymore, when memory is allocated from OS/kernel (e.g. via mmap or brk).

slot" on top of the number anounced by the application in Subscribe! For a typical application, which uses a LastN strategy, when working with samples, it will — in the

exceeds the number of samples it had committed in Subscribe.

Also — in the previous chapters, we talked about the fact, that an application could exceed its number of occupied samples, which it had committed in the call to Subscribe. This could basically happen as a typical binding implementation will allocate an aditional "spare

course of GetNewSamples() replace an existing/held SamplePtr with a new one. To allow this essential semantics, the binding implementation needs an additional spare slot to serialize event data into, before providing it to the application in the callback. If now the application doesn't behave well and also decides to hold this new sample WITHOUT freeing another one, also the "spare slot" is blocked by the application and it now really

**Table 6.4: AUTOSAR Binding Implementer Hint - memory allocation**

45 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-45-0"></span>**6.2.3.5 Event-Driven vs Polling-Based access**

not want to process that new data as it is not time for it.

do support this flavor with the following API mechanism:

is a bit off and vastly inefficient.

uled.

As already promised, we fully support event-driven and polling approaches to access new data. For the polling approach no other APIs are needed than those, which we have discussed up to this point. The typical use case is, that you have an application, which is cyclically triggered to do some processing and provide its output to certain deadlines. This is the typical pattern of a regulator/control algorithm — the cyclic activation might additionally be driven by a real-time timer, which assures a minimal jitter.

In such a setup you call GetNewSamples() in each activation cycle and then use those updated cache data as input for the current processing iteration. Here it is fully sufficient to get the latest data to process at the time the processing algorithm is sched-

It would be counterproductive, if the Communication Management would notify your application anytime new data is available: This would just mean unnecessary context switches to your application process, since at the time you get the notification you do

However, there are other use cases as well. If your application does not have such a cyclical, deadline driven approach, but shall simply react in case certain events occur, then setting up cyclical alarms and poll for new events via calls to GetNewSamples()

In this case you explicitly want the Communication Management to notify your application thereby issuing asynchronous context switches to your application process. We

This API allows you to register a user defined callback, which the Communication Management has to call in case new event data is available since the last call to Get-NewSamples(). The registered function needs NOT to be re-entrant as the Commu-

It is explicitly allowed to call GetNewSamples() from within the registered callback!

46 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>1</sup> void SetReceiveHandler(ara::com::EventReceiveHandler handler);

nication Management has to serialize calls to the registered callback.

*AUTOSAR Binding Implementer Hint*

the receive handler until the running call ends.

and in case just issues the next call to receive handler.

this example we are using the "Event-Driven" approach.

<sup>5</sup> using namespace com::mycompany::division::radarservice;

<sup>9</sup> \* our radar proxy - initially the unique ptr is invalid.

<sup>16</sup> std::deque<SamplePtr<const proxy::events::BrakeEvent::SampleType>>

47 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>11</sup> std::unique\_ptr<proxy::RadarServiceProxy> myRadarProxy;

<sup>14</sup> \* a storage for BrakeEvent samples in fifo style

<span id="page-46-0"></span><sup>1</sup> #include "RadarServiceProxy.hpp"

<sup>6</sup> using namespace ara::com;

lastNActiveSamples;

to keep.

4

7 <sup>8</sup> /\*\*

12 <sup>13</sup> /\*\*

17 <sup>18</sup> /\*\*

<sup>10</sup> \*/

<sup>15</sup> \*/

<sup>2</sup> #include <memory> <sup>3</sup> #include <deque>

In case the binding implementation calls the registered user function and during the execution of this function new events arrive, but application has not yet again called

GetNewSamples() from within the running user function, no new callback has to be fired!

So the intuitive binding implementation would be to set a flag, when new event data arrives and the user defined receive handler is currently running. When the user receive handler ends, the Communication Management implementation just checks, whether the flag is set

**Table 6.5: AUTOSAR Binding Implementer Hint - calling registered user function**

Note, that the user can alter the behavior between event-driven and polling style anytime as he also has the possibility to withdraw the user specific "receive handler" with

The following short code snippet is a simple example of how to work with events on proxy/client side. In this sample a proxy instance of type RadarService is created within main and a reception handler is registered, which gets called by the ara::com implementation any time new BrakeEvent events get received. This means, that in

In our sample receive handler, we update our local cache with newly received events, thereby filtering out all BrakeEvent events, which do not fulfill a certain property. Afterwards we call a processing function, which processes the samples, we have decided

the UnsetReceiveHandler() method provided by the event wrapper.

But the newly arrived data must be visible to the next call to GetNewSamples() by the application. If during the execution of this function the user calls GetNewSamples() and during or after this GetNewSamples() still inside the registered receive handler new event data arrive, the Communication Management implementation has to delay the next call to

\* \brief application function, which processes current set of BrakeEvent

std::deque<SamplePtr<const proxy::events::BrakeEvent::SampleType>>&

\* \brief event reception handler for BrakeEvent events, which we register

\* So this few lines basically implement filtering and a LastN policy.

 \* we get newly arrived BrakeEvent events into our process space. \* For each sample we get passed in, we check for a certain property \* "active" and if it fulfills the check, we move it into our Last10-

[](SamplePtr<proxy::events::BrakeEvent::SampleType> samplePtr) {

lastNActiveSamples.push\_back(std::move(samplePtr));

// do whatever with those BrakeEvent samples ...

to get informed about new events.

myRadarProxy->BrakeEvent.GetNewSamples(

// ... now process those samples ...

here and take the first one to

register a callback for it!

int main(int argc, char\*\* argv) {

if (!handles.empty()) {

\* create our proxy \*/

processLastBrakeEvents(lastNActiveSamples);

myRadarProxy->BrakeEvent.Subscribe(10);

instead of an event, it would be crucial, to

auto handles = proxy::RadarServiceProxy::FindService();

subscribe for it. We want to access up to 10 events, \* since our sample algo averages over at most 10.\*/

/\* we have at least one valid handle - we are not very particular

myRadarProxy = std::make\_unique<proxy::RadarServiceProxy>(handles

/\* we are interested in receiving the event "BrakeEvent" - so we

/\* whenever new BrakeEvent events come in, we want be called, so we

48 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* Note: If the entity we would subscribe to, would be a field

 if (lastNActiveSamples.size() > 10) lastNActiveSamples.pop\_front();

void handleBrakeEventReception() {

if(samplePtr->active) {

samples. \* \param samples

samples) {

storage.

 } });

[0]);

void processLastBrakeEvents(

\*/

 } /\*\*

\*/

/\*\*

\*/

 } 

<sup>65</sup> \* register our reception handler BEFORE subscribing, to avoid race

<sup>66</sup> \* would get instantly so called "initial events" and to be sure

<sup>71</sup> // ... wait for application shutdown trigger by application exec mgmt.

**Listing 6.8: Sample Code how to access Events**

At this point it surely makes sense to talk about reasonable buffering strategies for binding

**Table 6.6: AUTOSAR Binding Implementer Hint - buffering strategies**

The following figure sketches a simple deployment, where we have a service providing an event, for which two different local adaptive SWCs have subscribed through their

As you can see in the picture both proxies have a local event cache. This is the cache, which gets filled via GetNewSamples(). What this picture also depicts is, that the service implementation sends its event data to a Communication Management buffer, which is apparently outside the process space of the service implementation — the picture here assumes, that this buffer is owned by kernel or it is realized as a shared memory between communicating proxies and skeleton or owned by a separate binding

49 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

implementations. So this entire subsection is mainly of interest for an AP product

conditions. After a field subscription, you

handleBrakeEventReception);

<span id="page-48-0"></span>**6.2.3.6 Buffering Strategies**

vendor/binding implementer.

*AUTOSAR Binding Implementer Hint*

respective ara::com proxies/event wrappers.

implementation specific "demon" process.

<sup>69</sup> }

70

<sup>72</sup> }

not to miss them, you should care for that your <sup>67</sup> \* reception handler is registered before.\*/ <sup>68</sup> myRadarProxy->BrakeEvent.SetReceiveHandler(

ara::com App Skeleton

Event.Send()

Skeleton

Middleware controlled Event Buffers

**Figure 6.2: Event Buffering Approaches**

The background of those assumptions made in the figure is the following: Adaptive applications are realized as processes with separated/protected memory/address

Event Data sent out by the service implementation (via the skeleton) cannot be buffered inside the service/skeleton process private address space: If that would be the case, event data access by the proxies would typically lead to context switches to the service

Something, which we want to have total control over on service side via the Method-CallProcessingMode (see [subsection](#page-68-0) [6.3.3\)](#page-68-0) and should therefore not be triggered by the communication behavior of arbitrary service consumers. Now let's have a rough look at the three different places, where the buffer, which is target for the "send event"

• Kernel Space: Data is sent to a memory region not mapped directly to an application process. This is typically the case, when binding implementation uses IPC primitives like pipes or sockets, where data written to such a primitive ends up in

• Shared Memory: Data is sent to a memory region, which is also directly readable from receivers/proxies. Writing/reading between different parties is synchronized

• IPC-Daemon Space: Data is sent to an explicit non-application process, which acts as a kind of demon for the IPC/binding implementation. Note, that technically this approach might be built on an IPC primitive like communication via kernel space or shared memory to get the data from service process to demon process.

50 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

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

kernel buffer space.

Proxy

Each of those approaches might have different pros and cons regarding flexibility/size of buffer space, efficiency in terms of access speed/overhead and protection against malicious access/writing of buffers. Therefore consideration of different constraints in

What shall be emphasized here in this example, is, that the AP product vendor is explicitly encouraged to use a reference based approach to access event data: The ara:- :com API of event wrapper intentionally models the access via SamplePtr, which are

In those rather typical scenarios of 1:N event communication, this would allow to have inside the "Local Event Cache" not the event data values itself but pointers/references to the data contained in a central Communication Management buffer. Updating the local cache via GetNewSamples() could then be implemented not as a value copy

To be honest: This is obviously a coarse grained picture of optimization possibilities regarding buffer usage! As hinted here [\(section](#page-100-1) [9.1\)](#page-100-1) data transferred to application

Since de-serialization has to be specific to the alignment of the consuming application the central sharing of an already de-serialized representation might be tricky. But at least you get the point, that the API design for event data access on the proxy/service

51 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

processes must typically be de-serialized latest before first application access.

consumer side gives room to apply event data sharing among consumers.

an AP product and its use might lead to different solutions.

passed to the callbacks and not the value!

but as reference updates.

For each method the remote service provides, the proxy class contains a member of a

In our example, we have three methods and the corresponding members have the name Calibrate (of type methods::Calibrate), Adjust (of type methods::- Adjust) and LogCurrentState (of type methods::LogCurrentState). Just like the event classes the needed method classes of the proxy class are generated inside a specific namespace methods, which is contained inside the proxy namespace.

The method member in the proxy is used to call a method provided by the possibly

Let's have a look at the generated method class for our example — we pick out the

<sup>16</sup> \* Using the operator the call will be made by the Communication <sup>17</sup> \* Management and a future returned, which allows the caller to

<sup>24</sup> ara::core::Future<Output> operator()(const Position &target\_position);

**Listing 6.9: Proxy side Adjust Method Class**

So the method wrapper class is not that complex. It just consists of two parts: An inner structure definition, which aggregates all OUT-/INOUT-parameters of the method, and

The operator contains all of the service methods IN-/INOUT-parameters as INparameters. That means INOUT-parameters in the abstract service method description

52 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>20</sup> \* \param[in] target\_position See service description.

a bracket operator, which is used to call the service method.

are split in a pair of IN and OUT parameters in the ara::com API.

<span id="page-51-0"></span>**6.2.4 Methods**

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

The return value of a call to a service method, which is **not** a "one-way method" is an ara::core::Future, where the template parameter is of the type of the inner struct, which aggregates all OUT-parameters of the method. More about this ara:-

53 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

:core::Future in the following subsection.

<span id="page-53-0"></span>**6.2.4.1 One-Way aka Fire-and-Forget Methods**

server/callee has processed a "one-way" call or not.

<sup>4</sup> \* \brief Operation will call the method.

simpler, than that from a regular method:

<sup>1</sup> class LogCurrentState {

<sup>7</sup> \* Management.

<sup>12</sup> void operator()();

*AUTOSAR Binding Implementer Hint*

as much as possible in an asynchronous context.

<sup>10</sup> \* is given.

<sup>2</sup> public: <sup>3</sup> /\*\*

<sup>5</sup> \*

<sup>8</sup> \*

<sup>11</sup> \*/

<sup>13</sup> };

Before proceeding with the functionalities provided for "normal" methods, we briefly introduce "one-way methods" here as we already referred to this term in the previous section. ara::com supports a special flavor of a method, which we call "one-way" or "fire-and-forget". Technically this is a method with only IN-params — no OUT-params and no raising of errors allowed. There is also no hand-shaking/synchronisation possible with the server! The client/caller therefore gets no feedback at all, whether the

There are communication patterns, where such a best-effort approach is fully sufficient. In this case such a "one-way/fire-and-forget" semantics is very light-weight from a resource perspective. If we look at the signature of such a method, we see, that it is

<sup>6</sup> \* Using the operator the call will be made by the Communication

<sup>9</sup> \* It is a one-way method, so no feedback (return value/out-parameter)

**Listing 6.10: Proxy side LogCurrentState Method Class**

To support the notion of a "one-way/fire-and-forget" method perfectly, implementation of such a call should be very asynchronously by nature. I.e. blocking the caller for some time

"one-way/fire-and-forget" method! Since he isn't even prepared for any error handling in this case, it is explicitly encouraged to do minimal processing in the callers context and shift

**Table 6.7: AUTOSAR Binding Implementer Hint - fire-and-forget**

54 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

to do a lot of housekeeping/setting up the call, is not expected by the caller of a

<span id="page-54-0"></span>**6.2.4.2 Event-Driven vs Polling access to method results**

cessing the results of a service method call.

<sup>1</sup> enum class future\_status : uint8\_t

timeout has passed

<sup>11</sup> Future() noexcept = default;

<sup>14</sup> Future(Future const&) = delete;

<sup>17</sup> Future(Future&& other) noexcept;

<sup>21</sup> \* @brief Get the value.

<sup>25</sup> \* @returns value of type T

function.

<sup>3</sup> ready, ///< the shared state is ready

<sup>7</sup> template <typename T, typename E = ErrorCode>

<sup>15</sup> Future& operator=(Future const&) = delete;

<sup>18</sup> Future& operator=(Future&& other) noexcept;

corresponding Promise via Promise::SetError

<sup>2</sup> {

<sup>5</sup> }; 6

10

13

16

19

<sup>20</sup> /\*\*

<sup>22</sup> \*

<sup>24</sup> \*

<sup>27</sup> \* <sup>28</sup> \*/ <sup>29</sup> T get();

<sup>31</sup> /\*\*

30

<sup>8</sup> class Future { <sup>9</sup> public:

<sup>12</sup> ~Future();

C++11/C++14 std::future class; see [\[4\]](#page-7-3) for details.

ment implementation as soon as the method call result has arrived.

Similar to the access to event data described in the previous section [\(subsection](#page-35-0) [6.2.3\)](#page-35-0), we provide API support for an event-driven and polling-based approach also for ac-

The magic of differentiation between both approaches lies in the returned ara:- :core::Future: ara::core::Future is basically an extended version of the

Like in the event data access, event-driven here means, that the caller of the method (the application with the proxy instance) gets notified by the Communication Manage-

For a Communication Management implementation of ara::com this means, it has to setup some kind of waiting mechanism (WaitEvent) behind the scene, which gets woken up as soon as the method result becomes available, to notify the ara::com user. So how do the different usage patterns of the ara::core::Future work then?

Let's have a deeper look at our ara::core::Future and the interfaces it provides:

<sup>4</sup> timeout, ///< the shared state did not become ready before the specified

<sup>23</sup> \* This function shall behave the same as the corresponding std::future

55 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>26</sup> \* @error Domain:error the error that has been put into the

\* @brief Get the result.

available.

function.

function.

available.

function.

is available

available.

function.

value is available

timeoutDuration) const;

void wait() const;

\* Similar to get(), this call blocks until the value or an error is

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

56 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* However, this call will never throw an exception.

\* @returns a Result with either a value or an error

corresponding Promise via Promise::SetError

Result<T, E> GetResult() noexcept;

bool valid() const noexcept;

\* @error Domain:error the error that has been put into the

\* @returns true if the Future is usable, false otherwise

\* @brief Wait for a value or an error to be available.

\* @param timeoutDuration maximal duration to wait for

template <typename Rep, typename Period>

\* @param deadline latest point in time to wait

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

\*/

method:

};

otherwise

bool is\_ready() const;

using namespace ara::com;

ready.

& deadline) const;

will not block.

of Promise::set\_value()

aka continuation).

unwrapping.

template <typename F>

template <typename Clock, typename Duration>

\* or Promise::SetError() or somewhere else.

std::decay\_t<F>(ara::core::Future<T,E>)>).

\* @param func a callable to register

auto then(F&& func) -> SEE\_COMMENT\_ABOVE;

are guaranteed not to block.

the error handling approaches in AP.

return type of @a then is ara::core::Future<T2,E2>,

future\_status wait\_until(std::chrono::time\_point<Clock, Duration> const

\* @brief Register a callable that gets called when the Future becomes

\* When @a func is called, it is guaranteed that get() and GetResult()

\* @a func may be called in the context of this call or in the context

\* The return type of @a then depends on the return type of @a func (

\* Let U be the return type of the continuation (i.e. std::result\_of\_t<

\* If U is ara::core::Future<T2,E2> for some types T2, E2, then the

\* otherwise it is ara::core::Future<U>. This is known as implicit

\* @returns a new Future instance for the result of the continuation

\* @brief Return whether the asynchronous operation has finished.

\* @returns true if the Future contains a value or an error, false

returns the corresponding future and throws exceptions if necessary.

\* If this function returns true, get(), GetResult() and the wait calls

**Listing 6.11: ara::core::Future Class**

GetResult() returns a Result or an Error and throws no exception. Using get()

See [\[4\]](#page-7-3) chapter "Error handling in the Adaptive Platform" for detailed documentation of

Below is the sample of using "exception-based" approach to synchronously call a

57 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

2

8

17

<sup>20</sup> }

<sup>3</sup> int main() {

<sup>5</sup> // ...

<sup>9</sup> /\*\*

<sup>12</sup> \*

<sup>15</sup> \*/

<sup>19</sup> return 0;

<sup>4</sup> // some code to acquire a handle

myConfigString);

<sup>6</sup> RadarServiceProxy service(handle);

<sup>11</sup> \* (valid or exception) is received.

blocking get() call on the returned future.

execution from a blocking call to get():

std::future; see [\[4\]](#page-7-3) for details.

— i.e. blocks till the future has a valid result (value or exception).

ture\_status to allow distinction between those cases.

fulfillment of the future.

<sup>16</sup> Calibrate::Output callOutput = callFuture.get();

<sup>14</sup> \* it would be thrown by get()

<sup>18</sup> // process callOutput ...

<sup>7</sup> Future<Calibrate::Output> callFuture = service.Calibrate(

<sup>10</sup> \* Now we do a blocking get(), which will return in case the result

<sup>13</sup> \* If Calibrate could throw an exception and the service has set one,

**Listing 6.12: Synchronous method call sample**

In a nutshell: A synchronous call (from the viewpoint of the application developer) to a service method, simply consists of the ()-operator call-syntax with a subsequent

There are other ways for the user to get a notification from the Communication Management implementation as soon as the method result is available beside resuming

• The variants of "wait" , which the ara::core::Future has taken over from std::future. They basically provide the functionality of a blocking wait for the

• Registering a callback method via then(). This is one of the extensions to the

The plain parameterless wait() variant has the same blocking semantics like get()

The variants of "wait", where you either give a duration (wait\_for()) or a target point in time (wait\_until()) will return either if the future has a valid result or in case the timeout/deadline restriction has been met — therefore they both return fu-

58 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The last possibility to get notification of the result of the future (valid or exception) is by registering a callback method via then(). This is one of the extensions to the

As you can see, all the possibilities to get access to the future's method result we have discussed (and partly showed in examples) up to now — blocking "get", all "wait" variants and "then" — are **event-driven**. I.e. the event of the arrival of the method result (or an error) leads to either resuming of a blocked user thread or call to a user

59 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

ara::core::Future over std::future.

provided function!

*AUTOSAR Binding Implementer Hint*

or an error during call is detected, respectively.

**event-driven** here.

descriptor.

costs.

waiting in a select/poll call.

also cyclically check for data.

mechanism provides.

In case get() or one of the variants of wait() or then() is called on a future, there is always the contract with the user of the future, that he gets notified as soon as the method

In all of those cases it means, that the binding implementer has to setup a mechanism, which assures that the users callback registered via Future::then is called or the

blocking wait()/get() call is resumed immediately after the service method result is available

The notion of "immediately" is obviously a bit fuzzy! The general approach, the ara::com

Let's say the underlying transport mechanism used is based on Unix domain sockets (or a comparable fd based I/O). At the point in time the method result is ready, the skeleton side

On the receiving side of the domain socket the proxy instance would have a corresponding descriptor and waiting on it via select or poll. I.e. writing to the socket on the service side would "immediately" wake up the proxy side Communication Management code

On the other hand we would not/could not rule out a low level implementation, which favors a polling based mechanism! So instead of propagating OS signals from service instance to proxy instance, which leads to resuming thread execution, the proxy implementation could

acceptable latency from the pov of the user calling the service method! Such an approach might not make much sense if the underlying transport mechanism is something like file

But in the realms of shared memory based implementation or async I/O support which allows submitting multiple I/O operations per syscall this might be a valid use case! If you have have an adaptive application with extreme communication load, such a polling based solution on Communication Management implementation level even to fulfill **event-driven** application behavior might make sense, if your platform/chosen transport mechanism provides effective bulk operations, which you can apply with just some acceptable latency

**Table 6.8: AUTOSAR Binding Implementer Hint - event-driven implementation**

There are of course cases, where the ara::com users does not want his application (process) getting activated by some method-call return event at all! Think for a typical RT (real time) application, which must be in total control of its execution. We discussed this RT/polling use case already in the context of event data access already

60 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

implementation of the service method would write it into a corresponding socket file

As you see "immediately" depends on machine load and latency the used low level

If the polling frequency is high enough, this could lead to a rather low and therefore

descriptor based read/write I/O, where you then issue reads per descriptor.

( [subsubsection](#page-42-0) [6.2.3.3\)](#page-42-0). For method calls the same approach applies!

result (valid result or exception) is available (see above). This is our definition of

design team had in mind, can be best explained with a simple example:

So we did foresee the following usage pattern with regards to ara::core::Future: After you have called the service method via the ()-operator, you just use ara:: core::Future::is\_ready() to poll, whether the method call has been finished. This call is defined to be **non-blocking**. Sure, it might involve some syscall/contextswitch (for instance to look into some kernel buffers), which is not for free, but it does

After ara::core::Future::is\_ready() has returned true, it is guaranteed that the next call to ara::core::Future::get() will NOT block, but immediately return

There may be cases, where you already have called a service method via the () operator, which returned you an ara::core::Future, but you are not interested

It could even be the case, that you already have registered a callback via ara:: core::Future::then() for it. Instead of just let things go and "ignore" the callback,

This might free resources and avoid unnecessary processing load on the binding implementation level. Telling that you are not interested in the method call result anymore is simply done by letting the ara::core::Future go out of scope, so that its destructor

Call of the dtor of the ara::core::Future is a signal to the binding implementation, that any registered callback for this future shall not be called anymore, reserved/allocated memory for the method call result might be freed and event waiting mechanisms

61 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

either the valid value or throw an exception in case of error.

you should tell the Communication Management explicitly.

<span id="page-60-0"></span>**6.2.4.3 Canceling Method Result**

for the method result shall be stopped.

in the result anymore.

gets called.

not block!

*AUTOSAR Binding Implementer Hint*

totally out of scope!

transport is used.

scope.

<sup>5</sup> int main() {

<sup>7</sup> // ...

<sup>11</sup> /\*\* ....

<sup>14</sup> \*

2

4

10

work to be done for that method call entirely.

cancellation from the proxy to the skeleton.

instance as is shown in the example below:

<sup>3</sup> Future<Calibrate::Output> calibrateFuture;

<sup>6</sup> // some code to acquire handle

<sup>13</sup> \* result superfluous ...

<sup>8</sup> RadarServiceProxy service(handle);

<sup>9</sup> calibrateFuture = service.Calibrate(myConfigString);

<sup>12</sup> \* Some state changes happened, which render the calibrate method

62 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>1</sup> using namespace ara::com;

If the user signals, that he is not interested in the service method call result anymore by triggering the dtor of the ara::core::Future, it obviously makes sense to skip the

At the extreme this would mean to propagate the cancellation of the method call up to the service side, which implements the service method. We do intentionally NOT require this, as it might have great influence on the application level implementation side! If we would require/foresee, that an application level service method could be aborted anytime, we would be in the realms of high level application protocols (something like transactional systems) and would put a lot of burden to the service side application developer. This is

But a binding implementer is free to propagate the cancellation up to the service side skeleton, so that the returned method call result from the application level method

implementation might directly be discarded on the service/skeleton side! Of course such an efficient implementation would need a proper control channel/protocol to propagate the

SOME/IP protocol f.i. does **not** provide such a mechanism protocol-wise , therefore the method result cannot be discarded already on the skeleton side, in case SOME/IP

Whether this does really hurt is questionable anyways. The cancellation notification would

**Table 6.9: AUTOSAR Binding Implementer Hint - cancellation of method call**

To trigger the call to the dtor you could obviously let the future go out of scope. Depending on the application architecture this might not be feasible, as you already might have assigned the returned ara::core::Future to some variable with greater

To solve this, the ara::core::Future is default-constructible. Therefore you simply overwrite the returned ara::core::Future in the variable with a default constructed

impose additional network traffic, which would only pay measurably if the saved transmission from skeleton to proxy would have been much more resource intensive.

<sup>15</sup> \* We force deletion by resetting our variable to a new default

**Listing 6.13: Example of discarding a future**

Conceptually a field has — unlike an event — a certain value at any time. That results

back to the subscriber in an event-like notification pattern.

example field (see below), we have all three mechanisms configured.

sentation as a combination of ara:com event and method.

Consequently the field member in the proxy is used to

• if a subscription to a field has been done, "immediately" initial values are sent

• the current field value can be queried via a call to a Get() method or could be

Note, that all the features a field provides are optionally: In the configuration (IDL) of your field, you decide, whether it has "on-change-notification", Get() or Set(). In our

For each field the remote service provides, the proxy class contains a member of a field specific wrapper class. In our example the member has the name UpdateRate

Just like the event and method classes the needed field classes of the proxy class are generated inside a specific namespace fields, which is contained inside the proxy

The explanation of fields has been intentionally put after the explanation of events and methods, since the field concept is roughly an aggregation of an event with correlated get()/set() methods. Therefore technically we also implement the ara:com field repre-

• call Get() or Set() methods of the field with exactly the same mechanism as

• access field update notifications in the form of events/event data, which are sent by the service instance our proxy is connected to with exactly the same mecha-

63 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>18</sup> calibrateFuture = Future<Calibrate::Output>();

in the following additions compared to an event:

updated via a Set() method.

(of type fields::UpdateRate).

regular methods

nism as regular events

<sup>16</sup> \* constructed Future.

<sup>20</sup> // go on doing something ...

<sup>17</sup> \*/

<sup>21</sup> return 0;

<span id="page-62-0"></span>**6.2.5 Fields**

namespace.

19

<sup>22</sup> }

Let's have a look at the generated field class for our example UpdateRate field here:

\* \brief See Events for details, as a field contains the possibility

\* notifications the details of the interfaces described there.

 ara::core::Result<size\_t> GetFreeSampleCount() const noexcept; ara::com::SubscriptionState GetSubscriptionState() const;

void SetReceiveHandler(ara::com::EventReceiveHandler handler);

size\_t maxNumberOfSamples = std::numeric\_limits<size\_t>::max());

\* The getter allows to request the actual value of the service

\* The setter allows to request the setting of a new value.

ara::core::Future<FieldType> Set(const FieldType& value);

\* It is up to the Service Provider ro accept the request or modify it.

**Listing 6.14: Proxy side UpdateRate Field Class**

There is nothing more to be described here. For documentation of the mechanisms of event-like part of the field have a look at [subsection](#page-35-0) [6.2.3](#page-35-0) and for documentation of the

64 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* The new value shall be sent back to the requester as response.

 void SetSubscriptionStateChangeHandler(ara::com:: SubscriptionStateChangeHandler handler); void UnsetSubscriptionStateChangeHandler();

\* For a description of the future, see the method.

\* For a description of the future, see the method.

method-like part of the field have a look at [subsection](#page-51-0) [6.2.4.](#page-51-0)

class UpdateRate {

void Unsubscribe();

template <typename F>

F&& f,

provider.

void UnsetReceiveHandler();

using FieldType = uint32\_t;

\* \brief Shortcut for the events data type.

void Subscribe(size\_t maxSampleCount);

ara::core::Result<size\_t> GetNewSamples(

\* It should behave like a Method.

ara::core::Future<FieldType> Get();

\* It should behave like a Method.

/\*\*

\*/

/\*\*

\*/

for

/\*\*

\*

\*/

/\*\*

\*

\*/

};

<span id="page-64-0"></span>**6.3 Skeleton Class**

definition and its context.

 public: /\*\*

\*/

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

<span id="page-64-1"></span>class RadarServiceSkeleton {

class exactly implementing this interface.

development of Adaptive AUTOSAR SWCs.

\* request processing mode kEvent.

 ara::com::MethodCallProcessingMode mode = ara::com::MethodCallProcessingMode::kEvent);

 \* default request processing mode kEvent. \* This specifically supports multi-binding.

 ara::com::MethodCallProcessingMode mode = ara::com::MethodCallProcessingMode::kEvent);

 ara::com::MethodCallProcessingMode mode = ara::com::MethodCallProcessingMode::kEvent);

\* skeleton instances are nor copy constructible.

\* request processing mode kEvent.

The Skeleton class is generated from the service interface description of the AUTOSAR meta model. ara::com does standardize the interface of the generated Skeleton class. The toolchain of an AP product vendor will generate a Skeleton implementation

The generated Skeleton class is an abstract class. It cannot be instantiated directly, because it does not contain implementations of the service methods, which the service shall provide. Therefore the service implementer has to subclass the skeleton and

Note: Equal to the Proxy class the interfaces the Skeleton class has to provide are defined by ara::com, a generic (product independent) generator could generate an abstract class or a mock class against which the application developer could implement his service provider application. This perfectly suits the platform vendor independent

ara::com expects skeleton related artifacts inside a namespace "skeleton". This namespace is typically included in a namespace hierarchy deduced from the service

\* Ctor taking instance identifier as parameter and having default

\* Ctor taking instance identifier container as parameter and having

RadarServiceSkeleton(ara::com::InstanceIdentifierContainer instanceIds,

\* Ctor taking instance specifier as parameter and having default

RadarServiceSkeleton(ara::core::InstanceSpecifier instanceSpec,

RadarServiceSkeleton(const RadarServiceSkeleton& other) = delete;

65 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

RadarServiceSkeleton(ara::com::InstanceIdentifier instanceId,

provide the service method implementation within the subclass.

/\*\*

\*/

/\*\*

\*/

/\*\*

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

};

delete;

~RadarServiceSkeleton();

void OfferService();

\* internally.

void StopOfferService();

 struct CalibrateOutput { bool result;

 struct AdjustOutput { bool success;

Position effective\_position;

 \* is returned to the caller. \* Only available in polling mode.

\* Offer the service instance.

\* Stop Offering the service instance.

\* skeleton instances are nor copy assignable.

RadarServiceSkeleton& operator=(const RadarServiceSkeleton& other) =

 \* The Communication Management implementer should care in his dtor \* implementation, that the functionality of StopOfferService() \* is internally triggered in case this service instance has

\* been offered before. This is a convenient cleanup functionality.

\* method is idempotent - could be called repeatedly.

\* method is idempotent - could be called repeatedly.

 \* For all output and non-void return parameters \* an enclosing struct is generated, which contains \* non-void return value and/or out parameters.

 \* For all output and non-void return parameters \* an enclosing struct is generated, which contains \* non-void return value and/or out parameters.

 \* If service instance gets destroyed - it is expected that the \* Communication Management implementation calls StopOfferService()

 \* This fetches the next call from the Communication Management \* and executes it. The return value is a ara::core::Future.

\* in the ara::core::Promise from which the ara::core::Future

\* In case of an Application Error, an ara::core::ErrorCode is stored

66 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>88</sup> \*/

<sup>91</sup> /\*\*

<sup>93</sup> \*/

<sup>96</sup> /\*\*

<sup>98</sup> \*/

<sup>101</sup> /\*\*

<sup>103</sup> \*/

<sup>109</sup> };

90

95

100

<sup>89</sup> ara::core::Future<bool> ProcessNextMethodCall();

<sup>92</sup> \* \brief Public member for the BrakeEvent

<sup>97</sup> \* \brief Public member for the UpdateRate

<sup>104</sup> virtual ara::core::Future<CalibrateOutput> Calibrate(

was unique. Otherwise it returns ara::core:.ErrorCode.

ferent natures, which are described in [section](#page-18-0) [6.1.](#page-18-0)

<sup>106</sup> virtual ara::core::Future<AdjustOutput> Adjust(

<sup>102</sup> \* The following methods are pure virtual and have to be implemented

**Listing 6.15: RadarService Skeleton**

As you see in the example code of the RadarServiceSkeleton above, the skeleton class, from which the service implementer has to subclass his service implementation, provides three different ctor variants, which basically differ in the way, how the

Since you could deploy many different instances of the same type (and therefore same skeleton class) it is straightforward, that you have to give an instance identifier upon creation. This identifier has to be unique. In the exception-less creation of a service skeleton a static member function Preconstruct checks the provided identifier. The construction token is embedded in the returned ara::core::Result if the identifier

If a new instance shall be created with the same identifier, the existing instance needs

Exactly for this reason the skeleton class (just like the proxy class) does neither support copy construction nor copy assignment! Otherwise two "identical" instances would exist for some time with the same instance identifier and routing of method calls would be

The different variants of ctors regarding instance identifier definition reflect their dif-

67 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>94</sup> events::BrakeEvent BrakeEvent;

<sup>99</sup> fields::UpdateRate UpdateRate;

<sup>105</sup> std::string configuration) = 0;

<sup>107</sup> const Position& position) = 0; <sup>108</sup> virtual void LogCurrentState() = 0;

instance identifier to be used is determined.

<span id="page-66-0"></span>**6.3.1 Instantiation**

to be destroyed before.

non-deterministic.

• variant with ara::com::InstanceIdentifier: Service instance will be cre-

• variant with ara::com::InstanceIdentifierContainer: Service instance will be created with bindings to multiple distinct instance identifiers. This is mentioned as "multi-binding" throughout this document and also explained in more

• variant with ara::core::InstanceSpecifier: Service instance will be created with bindings to the instance identifier(s) found after "service manifest" lookup with the given ara::core::InstanceSpecifier. Note, that this could also imply a "multi-binding" as the integrator could have mapped the given ara:- :core::InstanceSpecifier to multiple technical/binding specific instance

The second parameter of the ctors of type ara::com::MethodCallProcessing-

Note: Directly after creation of an instance of the subclass implementing the skeleton, this instance will not be visible to potential consumers and therefore no method will be called on it. This is only possible after the service instance has been made visible with

The skeleton provides the method OfferService(). After you — as application developer for the service provider side — have instantiated your custom service implementation class and initialized/set up your instance to a state, where it is now able to serve requests (method calls) and provide events to subscribing consumers, you will

From this point in time, where you call it, method calls might be dispatched to your

If you decide at a certain point (maybe due to some state changes), that you do not want to provide the service anymore, you call StopOfferService() on your instance. The contract here is: After StopOfferService() has returned no further

For sanity reasons ara::com has the requirement for the AP vendors implementation of the skeleton dtor, that it internally does a StopOfferService() too, if the

So — "stop offer" needs only be called on an instance which lives on and during its lifetime it switches between states, where it is visible and provides its service, and

68 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

service instance — even if the call to OfferService() has not yet returned.

Mode has a default value and is explained in detail in [subsection](#page-68-0) [6.3.3.](#page-68-0)

ated with exactly one binding specific instance identifier.

detail in [section](#page-105-0) [9.3](#page-105-0)

identifiers within the "service manifest".

call this OfferService() method on your instance.

method calls will be dispatched to your service instance.

states, where it does not provide the service.

the OfferService API (see below).

<span id="page-67-0"></span>**6.3.2 Offering Service instance**

instance is currently offered.

<sup>1</sup> using namespace ara::com;

2 <sup>3</sup> /\*\*

<sup>4</sup> \* Our implementation of the RadarService -

<sup>11</sup> ara::core::string\_view instanceIdStr(argv[1]);

<span id="page-68-0"></span>**6.3.3 Polling and event-driven processing modes**

The consequences of this setup are clear:

provided API to process explicitly **one** call event.

tion gets typically activated due to a low jitter cyclical alarm.

<sup>14</sup> // do some service specific initialization here ....

<sup>12</sup> RadarServiceImpl myRadarService(InstanceIdentifier(instanceIdStr));

<sup>17</sup> // now service instance is ready -> make it visible/available

<sup>20</sup> // go into some wait state in main thread - waiting for AppExecMgr

**Listing 6.16: Example of RadarService Init and Offer**

Now let's come to the point, where we deliver on the promise to support event-driven and polling behavior also on the service providing side. From the viewpoint of the service providing instance — here our skeleton/skeleton subclass instance — requests (service method or field getter/setter calls) from service consumers may come in at

In a purely event-driven setup, this would mean, that the Communication Management generates corresponding call events and transforms those events to concrete method

• general reaction to a service method call might be fast, since the latency is only

• rate of context switches to the OS process containing the service instance might

As you see — there are pros and cons for an event-driven processing mode at the service provider side. However, we do support such a processing mode with ara:- :com. The other bookend we do support, is a pure polling style approach. Here the application developer on the service provider side explicitly calls an ara::com

With this approach we again support the typical RT-application developer. His applica-

69 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

restricted by general machine load and intrinsic IPC mechanism latency.

calls to the service methods provided by the service implementation.

be high and non-deterministic, decreasing overall throughput.

<sup>5</sup> \* subclass of RadarServiceSkeleton

<sup>9</sup> int main(int argc, char\*\* argv) { <sup>10</sup> // read instanceId from commandline

<sup>18</sup> myRadarService.OfferService();

<sup>21</sup> // signals or the like ....

<sup>7</sup> class RadarServiceImpl;

<sup>15</sup> myRadarService.init();

<sup>6</sup> \*/

8

13

16

19

22

<sup>24</sup> }

<sup>23</sup> return 0;

arbitrary points in time.

When his application is active, it checks event queues in a non-blocking manner and decides explicitly how many of those accumulated (since last activation time) events it is willing to process. Again: Context switches/activations of the application process are only accepted by specific (RT) timers. Asynchronous communication events shall **not**

So how does ara::com allow the application developer to differentiate between those processing modes? The behavior of a skeleton instance is controlled by the second parameter of its ctor, which is of type ara::com::MethodCallProcessingMode.

<sup>2</sup> \* Request processing modes for the service implementation side

<sup>5</sup> \* \note Should be provided by platform vendor exactly like this.

The default value in the ctor is set to kEvent, which is explained below.

<sup>2</sup> \* This fetches the next call from the Communication Management <sup>3</sup> \* and executes it. The return value is a ara::core::Future.

<sup>5</sup> \* in the ara::core::Promise from which the ara::core::Future

<sup>4</sup> \* In case of an Application Error, an ara::core::ErrorCode is stored

any of the provided service methods asynchronously!

<sup>9</sup> ara::core::Future<bool> ProcessNextMethodCall();

the following method on your service instance:

<sup>6</sup> \* is returned to the caller. <sup>7</sup> \* Only available in polling mode.

for a typical RT application could be:

:Future::then()

• RT application gets scheduled.

<sup>7</sup> enum class MethodCallProcessingMode { kPoll, kEvent, kEventSingleThread };

That means the processing mode is set for the entire service instance (i.e. all its provided methods are affected) and is fix for the whole lifetime of the skeleton instance.

If you set it to kPoll, the Communication Management implementation will not call

If you want to process the next (assume that there is a queue behind the scenes, where incoming service method calls are stored) pending service-call, you have to call

We are using the mechanism of ara::core::Future again to return a result, which will be fulfilled in the future. What purpose does this returned ara::core::Future serve? It allows you to get notified, when the "next request" has been processed. That might be helpful to chain service method calls one after the other. A simple use case

• it calls ProcessNextMethodCall and registers a callback with ara::core:-

70 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

lead to an application process activation.

<sup>1</sup> /\*\*

<sup>4</sup> \*

<sup>6</sup> \*/

<sup>1</sup> /\*\*

<sup>8</sup> \*/

<sup>3</sup> \* (skeleton).

<span id="page-69-0"></span>**6.3.3.1 Polling Mode**

• the callback is invoked after the service method called by the middleware corre-

• in the callback the RT application decides, if there is enough time left for serving a subsequent service method. If so, it calls another ProcessNextMethodCall.

Sure - this simple example assumes, that the RT application knows worst case runtime

The bool value of the returned ara::core::Future is set to true by the Communication Management in case there really was an outstanding request in the queue,

This is a somewhat comfortable indicator to the application developer, not to call repeatedly ProcessNextMethodCall although the request queue is empty. So calling ProcessNextMethodCall directly after a previous call returned an ara::core::- Future with the result set to false might most likely do nothing (except that inciden-

Note that the binding implementation is free to decide, whether it dispatches the method call event to your service method implementation within the thread context in which you called ProcessNextMethodCall, or whether it does spawn a separate

71 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

of its service methods (and its overall time slice), but this is not that unlikely!

sponding to the outstanding request has finished.

which has been dispatched, otherwise it is set to false.

tally in this minimal time frame a new request came in).

thread for this method call.

*AUTOSAR Binding Implementer Hint*

service provider address space would be

recompiling the kernel.

<span id="page-71-0"></span>**6.3.3.2 Event-Driven Mode**

method implementations concurrently.

in.

implementation!

The explanation up to this point regarding the request processing mode

MethodCallProcessingMode.kPoll will have a huge impact on the binding

method calls) has some consequences for AP products based on typical operating systems: There are constraints for the location of the queue, which has to collect the

• User address space of a different binding/Communication Management

could typically be done more dynamic/flexible.

those queue location might come with higher costs/latency.

service provider process activations with their method calls!

The fundamental idea of this mode to rule out context switches to a process containing a service implementation caused by Communication Management events (incoming service

service method call requests until they are consumed by the polling service implementation.

• Kernel space. If the binding implementation would use socket or pipe mechanisms, the kernel buffers being the target of the write-call would resemble the queue. Adapting/configuring maximal sizes of those buffers might in typical OS mean

demon-application. Buffer space allocation for queues allocated within user space

In comparison to a shared memory solution the access from the polling service provider to

**Table 6.10: AUTOSAR Binding Implementer Hint - service method call queue**

If you set the processing mode to kEvent or kEventSingleThread, the Communication Management implementation will dispatch events asynchronously to the service method implementations at the time the service call from the service consumer comes

Opposed to the kPoll mode, here the service consumer implicitly controls/triggers

What is then the difference between kEvent and kEventSingleThread? kEvent means, that the Communication Management implementation may call the service

That means for our example: If — at the same point in time — one call to method Calibrate and two calls to method Adjust arrive from different service consumers, the Communication Management implementation is allowed to take three threads from its internal thread-pool and do those three calls for the two service methods concurrently.

72 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The queue must be realized either outside of the address space of the service provider application or it must be located in a shared memory like location, so that the sending part is able to write directly into the queue. Typical solutions of placing the queue outside of the

On the contrary the mode kEventSingleThread assures, that on the service instance only one service method at a time will be called by the Communication Man-

That means, Communication Management implementation has to queue incoming service method call events for the same service instance and dispatch them one after the

Why did we provide those two variants? From a functional viewpoint only kEvent would have been enough! A service implementation, where certain service methods could not run concurrently, because of shared data/consistency needs, could simply

The reason is "efficiency". If you have a service instance implementation, which has extensive synchronization needs, i.e. would synchronize almost all service method calls anyways, it would be a total waste of resources, if the Communication Management would "spend" N threads from its thread-pool resources, which directly after get

For service implementations which lie in between — i.e. some methods can be called concurrently without any sync needs, some methods need at least partially synchronization — the service implementer has to decide, whether he uses kEvent and does synchronization on top on his own (possibly optimizing latency, responsiveness of his service instance) or whether he uses kEventSingleThread, which frees him from

73 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

synchronizing on his own (possibly optimizing ECU overall throughput).

do its synchronization (e.g. via std::mutex) on its own!

a hard sync, sending N-1 of it to sleep.

agement implementation.

other.

Service methods on the skeleton side are abstract methods, which have to be overwritten by the service implementation sub-classing the skeleton. Let's have a look at the

**Listing 6.17: Skeleton side Adjust method**

The IN-parameters from the abstract definition of the service method are directly

In this case it's the position argument from type Position, which is — as it is a non-

.

The interesting part of the method signature is the return type. The implementation of the service method has to return our extensively discussed ara::core::Future.

The idea is simple: We do not want to force the service method implementer to signal the finalization of the service method with the simple return of this "entry point" method!

Maybe the service implementer decides to dispatch the real processing of the service call to a central worker-thread pool! This would then be really ugly, when the "entry point" methods return would signal the completion of the service call to the Communi-

Then — in our worker thread pool scenario — we would have to block into some kind of wait point inside the service method and wait for some notification from the worker thread, that he has finished and only then we would return from the service method.

In this scenario we would have a blocked thread inside the service-method! From the

The returned ara::core::Future contains a structure as template parameter,

The following two code examples show two variants of an implementation of Adjust. In the first variant the service method is directly processed synchronously in the method

<span id="page-73-1"></span><sup>1</sup>The referenced object is provided by the Communication Management implementation until the service method call has set its promise (valid result or error). If the service implementer needs the

74 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

viewpoint of efficient usage of modern multi-core CPUs this is not acceptable.

which aggregates all the OUT-parameters of the service call.

referenced object beyond that, he has to make a copy.

mapped to method parameters of the skeletons abstract method signature.

<span id="page-73-0"></span>**6.3.4 Methods**

<sup>6</sup> struct AdjustOutput { <sup>7</sup> bool success;

cation Management.

<sup>1</sup> /\*\*

<sup>5</sup> \*/

<sup>9</sup> }; 10

Adjust method of our service example:

<sup>8</sup> Position effective\_position;

<sup>12</sup> const Position& position) = 0;

primitive type — modeled as a "const ref"[1](#page-73-1)

<sup>2</sup> \* For all output and non-void return parameters <sup>3</sup> \* an enclosing struct is generated, which contains <sup>4</sup> \* non-void return value and/or out parameters.

<sup>11</sup> virtual ara::core::Future<AdjustOutput> Adjust(

body, so that an ara::core::Future with an already set result is returned, while in the second example, the work is dispatched to an asynchronous worker, so that the

75 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

returned ara::core::Future may not have a set result at return.

using namespace ara::com;

\* Our implementation of RadarService

 &out.effective\_position); promise.set\_value(out);

return promise.get\_future();

created from the Promise is returned.

// ... implementation

class RadarServiceImpl : public RadarServiceSkeleton {

ara::core::Promise<AdjustOutput> promise;

struct AdjustOutput out = doAdjustInternal(

Future<AdjustOutput> Adjust(const Position& position)

// we return a future from an already set promise...

AdjustOutput doAdjustInternal(const Position& position) {

**Listing 6.18: Example of returning Future with already set result**

As you see in the example above: Inside the body of the service method an internal method is called, which does the work synchronously. I.e. after the return of "doAdjustInternal" in out the attributes, which resemble the service methods out-params are set. Then this out value is set at the ara::core::Promise and then the Future

This has the effect that the caller, who gets this Future as return, can immediately call Future::get(), which would not block, but immediately return the AdjustOutput.

76 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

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

**Listing 6.19: Example of returning Future with possibly unset result**

In this example, "doAdjustInternal" is called within a different asynchronous thread. In this case we wrapped the call to "doAdjustInternal" inside a small lambda, which does

"One-way/fire-and-forget" methods on the server/skeleton side do have (like on the proxy side) a simpler signature compared to normal methods. Since there is no feed-

Whenever on the implementation side of a service method, an ApplicationError — according to the interface description — is detected, the Checked Exception

77 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[this] (const Position& pos, ara::core::Promise prom) {

std::cref(position), std::move(promise)).detach();

AdjustOutput doAdjustInternal(const Position& position) {

back possible/needed towards the caller it is a simple void method:

using namespace ara::com;

std::thread t(

return future;

// ... implementation

the job of setting the value to the Promise.

virtual void LogCurrentState() = 0;

<span id="page-76-1"></span>**6.3.4.2 Raising Application Errors**

<span id="page-76-0"></span>**6.3.4.1 One-Way aka Fire-and-Forget Methods**

},

\* Our implementation of the RadarService

 /\*\*

}

 } }

private:

\*/

{

public:

representing this ApplicationError simply has to be stored into the Promise, from

which the Future is returned to the caller:

Our implementation of the RadarService

ara::core::Promise<CalibrateOutput> promise;

auto future = promise.get\_future();

 // we check the given configuration arg if (!checkConfigString(configuration))

using namespace com::mycompany::division::radarservice;

class RadarServiceImpl : public RadarServiceSkeleton {

// we return a future with a potentially set exception

bool checkConfigString(const std::string& config);

Future<CalibrateOutput> Calibrate(const std::string& configuration)

{ // given arg is invalid: // assume that in ARXMLs we have ErrorDomain

with name SpecificErrors // which contains InvalidConfigString error. // Note that numeric error code will be casted to ara::core::ErrorCode // implicitly. promise.SetError(SpecificErrorsErrc::InvalidConfigString); }

**Listing 6.20: Returning Future with possibly set exception**

In this example, the implementation of "Calibrate" detects, that the given configuration

78 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

string argument is invalid and sets the corresponding exception to the Promise.

using namespace ara::com;

{

 else { ... }

 } 

}

return future;

std::string curValidConfig\_;

private:

\*/

public:

On the skeleton side the service implementation is in charge of notifying about occurrence of an event. As shown in [6.15](#page-64-1) the skeleton provides a member of an event wrapper class per each provided event. The event wrapper class on the skeleton/event

On the service provider/skeleton side the service specific event wrapper classes are defined within the namespace event directly beneath the namespace skeleton. Let's have a deeper look at the event wrapper in case of our example event Bra-

provider side looks obviously different than on the proxy/event consumer side.

<span id="page-78-0"></span>**6.3.5 Events**

keEvent:

<sup>2</sup> public: <sup>3</sup> /\*\*

<sup>5</sup> \*/

<sup>12</sup> /\*\*

<sup>17</sup> \*/

of Send().

<sup>19</sup> };

7

9

11

<sup>1</sup> class BrakeEvent {

<sup>4</sup> \* Shortcut for the events data type.

<sup>6</sup> using SampleType = RadarObjects;

reference to a SampleType.

<sup>8</sup> void Send(const SampleType &data);

<sup>10</sup> ara::com::SampleAllocateePtr<SampleType> Allocate();

<sup>14</sup> \* the data through the SampleAllocateePtr anymore. <sup>15</sup> \* Implementation of SampleAllocateePtr will be with the

<sup>16</sup> \* semantics of std::unique\_ptr (see types.h)

binding implementation will make a copy in the call.

shall behave like a std::unique\_ptr<T>.

<sup>13</sup> \* After sending data you loose ownership and can't access

<sup>18</sup> void Send(ara::com::SampleAllocateePtr<SampleType> data);

**Listing 6.21: Skeleton side of BrakeEvent class**

The using directive — analogue to the Proxy side — just introduces the common name SampleType for the concrete data type of the event. We provide two different variants of a "Send" method, which is used to send out new event data. The first one takes a

This variant is straight forward: The event data has been allocated somewhere by the service application developer and is given via reference to the binding implementation

After the call to send returns, the data might be removed/altered on the caller side. The

The second variant of 'Send' also has a parameter named "data", but this is now of a different type ara::com::SampleAllocateePtr<SampleType>. According to our general approach to only provide abstract interfaces and eventually provide a proposed mapping to existing C++ types (see [section](#page-14-1) [5.3\)](#page-14-1) this pointer type, we introduced here,

79 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

That roughly means: Only one party can hold the pointer - if the owner wants to give it away, he has to explicitly do it via std::move. So what does this mean here? Why do

To understand the concept, we have to look at the third method within the event wrapper

The event wrapper class provides us here with a method to allocate memory for one sample of event data. It returns a smart pointer ara::com::SampleAllocateePtr <SampleType>, which points to the allocated memory, where we then can write an event data sample to. And this returned smart pointer we can then give into an upcom-

So — the obvious question would be — why should I let the binding implementation do the memory allocation for event data, which I want to notify/send to potential con-

The following "over-simplified" example makes things clearer: Let's say the event, which we talk about here (of type RadarObjects), could be quite big, i.e. it contains a vector, which can grow very large (say hundreds of kilobytes). In the first variant of "Send", you would allocate the memory for this event on your own on the heap of your

Then — during the call to the first variant of "Send" — the binding implementation has to copy this event data from the (private) process heap to a memory location, where it would be accessible for the consumer. If the event data to copy is very large and the frequency of such event occurrences is high, the sheer runtime of the data copying

The idea of the combination of Allocate() and the second variant to send event data (Send(SampleAllocateePtr<SampleType> data)) is to eventually avoid

A smart binding implementation might implement the Allocate() in a way, that it allocates memory at a location, where writer (service/event provider) and reader (service/event consumer) can both directly access it! So an ara::com::SampleAllocateePtr<SampleType> is a pointer, which points to memory nearby the receiver.

Such locations, where two parties can both have direct access to, are typically called "shared memory". The access to such regions should — for the sake of data consis-

This is the reason, that the Allocate() method returns such a smart pointer with the aspects of single/solely user of the data, which it points to: After the potential writer (service/event provider side) has called Allocate(), he can access/write the data pointed to as long as he hands it over to the second send variant, where he explicitly

80 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

tency — be synchronized between readers and writers.

sumers? The answer simply is: Possibility for optimization of data copies.

we want to have std::unique\_ptr<T> semantics here?

<sup>1</sup> ara::com::SampleAllocateePtr<SampleType> Allocate();

ing call to the second version of "Send".

own application process.

gives away ownership!

might hurt.

this copy!

class first:

This is needed, because after the call, the readers will access the data and need a

81 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

consistent view of it.

<span id="page-81-0"></span><sup>1</sup> using namespace ara::com;

<sup>9</sup> void BrakeEventHandler() {

<sup>15</sup> // fill the event data ... <sup>16</sup> curSamplePtr->active = true;

<sup>23</sup> // we've given up ownership!

*AUTOSAR Binding Implementer Hint*

concepts anyway.

not needed.

greatly driven by the "zero-copy" buzzword.

<sup>4</sup> RadarServiceImpl myRadarService;

<sup>7</sup> \* Handler called at occurrence of a BrakeEvent

<sup>13</sup> myRadarService.BrakeEvent.Allocate();

<sup>17</sup> fillVector(curSamplePtr->objects);

<sup>19</sup> // Now notify event to consumers ...

<sup>11</sup> // let the binding allocate memory for event data... <sup>12</sup> SampleAllocateePtr<BrakeEvent::SampleType> curSamplePtr =

<sup>20</sup> myRadarService.BrakeEvent.Send(std::move(curSamplePtr));

<sup>22</sup> // Now any access to data via curSamplePtr would fail -

**Listing 6.22: Event Allocate/Send sample**

The idea behind the concept of providing a binding specific "Allocate" functionality was

Having a shared memory based IPC transport mechanism the "zero-copy" axiom might be easily fulfill-able at first glance. The ara::com::SampleAllocateePtr<SampleType> mechanism foresees/assumes a hard synchronization between readers/writers anyway, so the challenge in implementation isn't that big, if the platform provides shared memory

But in reality you have to be aware of serialization needs [\(section](#page-100-1) [9.1\)](#page-100-1), which can ruin any

**Table 6.11: AUTOSAR Binding Implementer Hint - zero copy**

82 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The work-around would be to either rule out serialization needs between ara::com communication partners in an deployment by prescribing compile settings in a way, that exchanged data types are binary compatible or at least to implement some smart checking logic to detect, between which ara::com communication partners in fact serialization is

"zero-copy" attempts, which we did also hint at explicitly in [subsection](#page-101-0) [9.1.1.](#page-101-0)

<sup>3</sup> // our implementation of RadarService - subclass of RadarServiceSkeleton

2

5 <sup>6</sup> /\*\*

10

14

18

21

<sup>24</sup> }

<sup>8</sup> \*/

<span id="page-82-0"></span>**6.3.6 Fields**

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

getHandler);

\* in the future.

On the skeleton side the service implementation is in charge of

• serving incoming Get() calls.

• serving incoming Set() calls.

using FieldType = uint32\_t;

\* the subscribed clients.

\* once to set the initial value.

void Update(const FieldType& data);

ously different than on the proxy/field consumer side.

\* transmission of the notify (if configured) to

\* is called whenever a get request is received.

\* to the request using the last value set by update.

\* initialization of the Service, before the service

\* The get handler shall return a future.

• updating and notifying about changes of the value of a field.

As shown in [6.15](#page-64-1) the skeleton provides a member of a field wrapper class per each provided field. The field wrapper class on the skeleton/field provider side looks obvi-

On the service provider/skeleton side the service specific field wrapper classes are defined within the namespace fields directly beneath the namespace skeleton. Let's have a deeper look at the field wrapper in case of our example event UpdateRate:

\* Update equals the send method of the event. This triggers the

\* In case of a configured Getter, this has to be called at least

\* Registering a GetHandler is optional. If registered the function

\* If no Getter is registered ara::com is responsible for responding

void RegisterGetHandler(std::function<ara::core::Future<FieldType>()>

\* Registering a SetHandler is mandatory, if the field supports it.

83 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* This implicitly requires at least one call to update after

\* is offered. This is up to the implementer of the service.

 \* The handler gets the data the sender requested to be set. \* It has to validate the settings and perform an update of its \* internal data. The new value of the field should than be set

<sup>38</sup> \* The returned value is sent to the requester and is sent via

<sup>40</sup> void RegisterSetHandler(std::function<ara::core::Future<FieldType>(

duces the common name FieldType for the concrete data type of the field.

The binding implementation will make a (typically serialized) copy in the call.

returns, the data might be removed/altered on the caller side.

mentation on an incoming Get() call from any proxy instance.

sense, if the field is configured with "on-change-notification", too.

availability of "field getter" has been configured for the field in the IDL!

**Listing 6.23: Skeleton side UpdateRate Class**

The using directive — again as in the Event Class and on the Proxy side — just intro-

We provide an Update method by which the service implementer can update the cur-

It is very similar to the simple/first variant of the Send method of the event class: The field data has been allocated somewhere by the service application developer and is given via reference to the binding implementation of Update. After the call to Update

In case "on-change-notification" is configured for the field, notifications to subscribers of this field will be triggered by the binding implementation in the course of the Update

The RegisterGetHandler method provides the possibility to register a method implementation by the service implementer, which gets then called by the binding imple-

The RegisterGetHandler method in the generated skeleton does **only** exist in case

Registration of such a "GetHandler" is fully optional! Typically there is no need for a service implementer to provide such a handler. The binding implementation always has access to the latest value, which has been set via Update. So any incoming Get () call can be served by the Communication Management implementation standalone.

A theoretical reason for a service implementer to still provide a "GetHandler" could be: Calculating the new/current value of a field is costly/time consuming. Therefore the service implementer/field provider wants to defer this process until there is really need for that value (indicated by a getter call). In this case he could calculate the new field value within its "GetHandler" implementation and give it back via the known ara:com

If you look at the bigger picture, then such a setup with the discussed intention, where the service implementer provides and registers a "GetHandler" will not really make

84 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

notification to all subscribed entities.

const FieldType& data)> setHandler);

<sup>39</sup> \*/

rent value of the field.

<span id="page-83-0"></span>**6.3.6.1 Registering Getters**

promise/future pattern.

<sup>41</sup> };

call.

In this case, new subscribers will get potentially outdated field values on subscription,

You also have to keep in mind: In such a setup, with enabled "on-change-notification" together with a registered "GetHandler" the Communication Management implementation will **not** automatically care for, that the value the developer returns from the "GetHandler" will be synchronized with value, which subscribers get via "on-change-

If the implementation of "GetHandler" does not internally call Update() with the same value, which it will deliver back via ara:com promise, then the field value delivered via "on-change-notification" event will differ from the value returned to the Get() call. I.e. the Communication Management implementation will not automatically/internally call

Bottom line: Using RegisterGetHandler is rather an exotic use case and develop-

Additionally a user provided "GetHandler", which only returns the current value, which has already been updated by the service implementation via Update(), is typically very inefficient! The Communication Management then has to call to user space and to additionally apply field serialization of the returned value at any incoming Get() call.

Both things could be totally "optimized away" if the developer does not register a "GetHandler" and leaves the handling of Get() calls entirely to the Communication Manage-

Opposed to the RegisterGetHandler the RegisterSetHandler API has to be called by the service implementer in case it exists (i.e. field has been configured with

The reason, that we decided to make the registration of a "GetHandler" mandatory is simple: We expect, that the server implementation will always need to check the validity

A look at the signature of the "SetHandler" std::function<ara::core::Future<FieldType>(const FieldType& data)> reveals that the registered handler does get the new value as input argument and is expected to return also a value. The semantic behind this is: In case the "SetHandler" always has to return the effective (eventually replaced/corrected) value. This allows the service side implementer to

The effective field value returned by the "SetHandler" is implicitly taken over by the Communication Management implementation as if the service implementer had called Update() explicitly with the effective value on its own. That means: An explicit Update() call within the "SetHandler" is superfluous as the Communication Management would update the field value with the returned value of the "SetHandler" anyways.

85 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

of a new/updated field values set by any anonymous client.

validate/overrule the new field value provided by a client.

Update() with the value the "GetHandler" returned.

ers should be aware of the intrinsic effect.

since updating of the field value is deferred to the explicit call of a "GetHandler".

notification" event!

ment implementation.

setter support).

<span id="page-84-0"></span>**6.3.6.2 Registering Setters**

<span id="page-85-0"></span>**6.3.6.3 Ensuring existence of "SetHandler"**

<span id="page-85-1"></span>**6.3.6.4 Ensuring existence of valid Field values**

tation and had not yet called Update() on any field, which

• or has getter enabled but not yet a "GetHandler" registered

<span id="page-85-2"></span>**6.3.6.5 Access to current field value from Get/SetHandler**

is enabled for the field).

• has notification enabled

cating this programming error.

tion level.

shall return an unchecked error indicating this programming error.

The existence of a registered "SetHandler" is ensured by an ara:com compliant implementation by returning an unchecked error: If a developer calls OfferService() on a skeleton implementation and had not yet registered a "SetHandler" for each of its fields, which has setter enabled, the Communication Management implementation

Since the most basic guarantee of a field is, that it has a valid value at any time, ara: com has to somehow ensure, that a service implementation providing a field has to provide a value **before** the service (and therefore its field) becomes visible to potential consumers, which — after subscription to the field — expect to get initial value notification event (if field is configured with notification) or a valid value on a Get call (if getter

An ara::com Communication Management implementation needs therefore behave in the following way: If a developer calls OfferService() on a skeleton implemen-

the Communication Management implementation shall return an unchecked error indi-

Note: The AUTOSAR meta-model supports the definition of such initial values for a field in terms of a so called FieldSenderComSpec of a PPortPrototype. So this

Since the underlying field value is only known to the middleware, the current field value is not accessible from the "Get/SetHandler" implementation, which are on application level. If the "Get/SetHandler" needs to read the current field value, the skeleton implementation must provide a field value replica accessible from applica-

86 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

model element should be considered by the application code calling Update().

Note: A singleton called Runtime may be needed to collect cross-cutting functionalities. Currently there are no requirements for such functionalities, so this chapter is

87 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-86-0"></span>**6.4 Runtime**

empty. This might change until the 1st release.

<span id="page-87-0"></span>**7 Data Types on Service Interface level**

out optional record elements do not have to make use of tags.

<sup>2</sup> \* \brief Data structure with optional contained values.

Details on how this serialization works is specified in [\[6\]](#page-7-5).

the user defined service interface description (IDL).

<span id="page-87-1"></span>**7.1 Optional data elements**

optional inside the meta-model, see [\[5\]](#page-7-4).

elements are not mandatory present.

providing application.

<sup>4</sup> struct BatteryState { <sup>5</sup> Voltage\_t voltage;

<sup>6</sup> Temperature\_t temperature;

applications.

<span id="page-87-2"></span><sup>1</sup> /\*\*

<sup>3</sup> \*/

uint32.

level.

The following chapter describes the C++ language mapping in ara::com of the service interface specific ("user defined") data types. "user defined" here means, that those data types aren't defined/mandated by ara::com API itself like e.g. InstanceIdentifier, FindServiceHandle, ServiceHandleContainer or any other data type defined by ara::com in its own namespace, but are specifically provided by

In the AUTOSAR Meta-Model ([\[5\]](#page-7-4)) CppImplementationDataTypes have been in-

Record elements inside a StructureImplementationDataType can be defined as

This optionality is represented in the ara::com API by the template class ara:- :core::Optional. The serialization of such record elements is based on the Tag-Length-Value principle whereas StructureImplementationDataTypes with-

The ara::core::Optional template parameter has the Implementation-DataType (also ApplicationDataTypes are possible) of the record element e.g.

Optional record elements can be used in structures for every service interface element (e.g. Fields, Events and Methods). This optionality is defined on the service interface

The structure in [7.1](#page-87-2) has the optional declared elements current and health. These

The consuming application has to check whether the optional elements contain a value or not during runtime. If an optional element contains a value or not depends on the

The providing application may set the value or not for this specific instance. The feature of optional contained elements provides forward and backward compatibility of the service interface because new added record elements can just be ignored by old

88 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

troduced to support the specifics of the C++14 data type system appropriately.

<sup>7</sup> ara::core::Optional<Current\_t> current; <sup>8</sup> ara::core::Optional<Health> health;

**Listing 7.1: Definition of BatteryState**

89 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>9</sup> };

The Skeleton implementation in [7.2](#page-89-0) provides the BatteryState structure defined in

The implementation is aware of the optional labeled element current but not of the optional labeled element health due to a new version of the service interface. There-

// state.health is not set and therefore it is not transmitted

**Listing 7.2: Handling of optional data elements on Skeleton side**

90 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

fore health is not set by the Skeleton implementation.

class BatteryStateImpl : public BatteryStateSkeleton {

 Future<BatteryState> GetBatteryState() { // no asynchronous call for simplicity ara::core::Promise<BatteryState> promise;

// fill the data structure

promise.set\_value(state);

auto future = promise.get\_future();

 BatteryState state; state.voltage = 14; state.temperature = 35; state.current = 0;

return future;

[7.1.](#page-87-2)

public:

 } }

<span id="page-89-0"></span>using namespace ara::com;

The Proxy in [7.3](#page-90-0) consumes the BatteryState structure defined in [7.1.](#page-87-2)

Future<BatteryState> stateFuture = bms\_service.GetBatteryState();

//Access the value of the optional element with the optional::operator\*

// Access the value of the optional element with the optional::value()

**Listing 7.3: Handling of optional data elements on Proxy side**

91 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

methods: The operator bool and the has\_value method.

// Check the optional contained elements for presence

<span id="page-90-0"></span>using namespace ara::com;

// Receive BatteryState

if(state.current) {

method

// some code to acquire handle

BatteryStateProxy bms\_service(handle);

BatteryState state = stateFuture.get();

 if(\*state.current >= MAX\_CURRENT) { // do something with this information

if(state.health.has\_value()){

// Check with optional::has\_value() method

 if(state.health.value() >= BAD\_HEALTH) { // do something with this information

 } } 

 } } }

int main() {

// ...

The implementation is aware of both optional labeled elements current and health. Before accessing the value of the optional elements the implementation has to check whether there is really a value contained. Therefore the optional API provides two

<span id="page-91-0"></span>**8 Raw Data Streaming Interface**

plications with a service-oriented design.

The Adaptive AUTOSAR Communication Management is based on Service Oriented communication. This is good for implementing platform independent and dynamic ap-

For ADAS applications, it is important to be able to transfer raw binary data streams over Ethernet efficiently between applications and sensors, where service oriented communication (e.g. SOME/IP, DDS) either creates unnecessary overhead for efficient communication, or the sensors do not even have the possibility to send anything but

The Raw Data Binary Stream API provides a way to send and receive Raw Binary Data Streams, which are sequences of bytes, without any data type. They enable efficient communication with external sensors in a vehicle (e.g. sensor delivers video and map data in "Raw data" format). The communication is performed over a network using

From the ara::com architecture point of view, Raw Data Streaming API is static, i.e. its is not generated. It is part of the ara::com namespace, but is independent of the

The Raw Data Binary Stream API can be used in both the client or the server side. The functionality of both client and server allow to send and receive. The only difference is that the server can wait for connections but cannot actively connect to a client. On the other side, the client can connect to a server (that is already waiting for connections)

The usage of the Raw Data Binary Streams API from Adaptive Autosar must follow this

1. WaitForConnection: Waits for incoming connections from clients

3. Shutdown: Connection is closed and stops waiting for connections.

92 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-91-1"></span>**8.1 Introduction**

raw binary data.

ara::com middleware services.

<span id="page-91-2"></span>**8.1.1 Functional description**

but the client cannot wait for connections.

1. Connect: Establishes connection to sensor

3. Shutdown: Connection is closed.

2. ReadData/WriteData: Receives or sends data

2. ReadData/WriteData: Receives or sends data

sockets.

sequence:

• As client

• As server

<span id="page-92-0"></span>**8.2 Class and Model**

<span id="page-92-1"></span>**8.2.1 Class and signatures**

<span id="page-92-2"></span>**8.2.1.1 Constructor**

<span id="page-92-3"></span>**8.2.1.2 Destructor**

parameters for the instance.

~RawDataStreamClient(); ~RawDataStreamServer();

<span id="page-92-4"></span>**8.2.2 Manifest Model**

CommunicationConnector).

be valid for specific platforms.

• multicastUdpPort

• tcpPort

side is ara::com::raw::RawDataStreamServer

The class ara::com::raw defines a RawDataStream class for reading and writing binary data streams over a network connection using sockets. The client side is an object of the class class ara::com::raw::RawDataStreamClient and the server

The constructor takes as input the instance specifier qualifying the network binding and

Destructor of RawDataStream. If the connection is still open, it will be shut down before destroying the RawDataStream object.Destructor of RawDataStream. If the connection

The RawDataStreamMapping defines the actual transport that raw data uses in the

The IP address is defined in the attribute communicationConnector (type Ethernet-

The socketOption attribute allows to specify non-formal socket options that might only

In principle, Raw Data Streaming can use any transport layer but currently only TCP and UDP are supported. The following attributes of the sub-class EthernetRawDataS-

93 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

is still open, it will be shut down before destroying the RawDataStream object.

The manifest defines the parameters of the Raw Data Stream deployment.

sub-classes of EthernetRawDataStreamMapping.

treamMapping with type PositiveInteger allow choosing it:

RawDataStreamClient(const ara::com::InstanceSpecifier\& instance); RawDataStreamServer(const ara::com::InstanceSpecifier\& instance);

• udpPort

• tlsSecureComProps

Raw Data Stream API

<span id="page-93-1"></span>**8.3.1 Timeout parameter**

chrono::milliseconds.

<span id="page-93-2"></span>**8.3.2 Methods**

timeout is reached.

<span id="page-93-4"></span>**8.3.2.2 Connect**

<span id="page-93-3"></span>**8.3.2.1 WaitForConnection**

At least one of the three previous attributes has to be defined.

<span id="page-93-0"></span>**8.3 Methods of class RawDataStream**

perform the operation exceeds the timeout limit.

The EthernetRawDataStreamMapping also has an attribute regarding security:

Detailed information about the methods of ara::com::raw::RawDataStream can be found in document Specification of Communication Management chapter 8.1.3.19

All the methods of RawDataStream have an optional input parameter for the timeout. This argument defines the timeout of the method in milliseconds. The type is std::-

If timeout is specified is > 0 the method call will return a timeout error if the time to

The API methods are synchronous, so they will block until the method returns or until

The server side of the Raw Data Stream is ready to be connected from a client. No connection from clients can be established until this method is called in the server.

94 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

If timeout is 0 or not specified the operation will block until it returns.

This method is available only in the server side of the Raw Data Stream.

This method is available only in the client side of the Raw Data Stream.

This method initializes the socket and establishes a connection to the TCP server. In the case of UDP, no connection is established. Incoming and outgoing packets are

The sockets are specified in the manifest which is accessed through the Instance-

This method shuts down communication. It is available from both client and server

ara::core:Result<void> Shutdown(std::chrono::milliseconds timeout);

This method reads bytes from the socket connection. The maximum number of bytes

If the operation worked, it returns a struct with a pointer to the memory containing the

In case of an error it retuns an ara::core::ErrorCode from ara::com::RawEr-

95 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

to read is provided with the parameter length. The timeout parameter is optional.

ara::core::Result<ReadDataResult> ReadData(size\_t length);

• Stream Not Connected: If the connection is not yet established

• Communication Timeout: No data was read until the timeout expiration.

ara::core::Result<ReadDataResult> ReadData(

read data and the actual number of read bytes.

size\_t numberOfBytes;

std::chrono::milliseconds timeout);

ara::com::SamplePtr<uint8\_t> data;

ara::core:Result<void> Connect(std::chrono::milliseconds timeout);

restricted to the specified address.

Specifer provided in the constructor.

<span id="page-94-0"></span>**8.3.2.3 Shutdown**

<span id="page-94-1"></span>**8.3.2.4 ReadData**

sides of the Raw Data Stream.

ara::core:Result<void> Connect();

ara::core:Result<void> Shutdown();

size\_t length,

struct ReadDataResult{

}

rorDomain:

This method writes bytes to the socket connection. The data is provided as a buffer with the data parameter. The number of bytes to write is provided in the length parameter.

If the operation worked, it will return the actual number of bytes written. In case of an

• Communication Timeout: No data was written until the timeout expiration.

The diagram [8.1](#page-96-0) shows the sequence when using the Raw Data Streaming API on the

96 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-95-0"></span>**8.3.2.5 WriteData**

<span id="page-95-1"></span>**8.4 Overview**

client side.

<span id="page-95-2"></span>**8.4.1 Sequence diagrams**

An optional timeout parameter can also be used.

ara::com::SamplePtr<uint8\_t> data,

ara::com::SamplePtr<uint8\_t> data,

std::chrono::milliseconds timeout);

• Stream Not Connected: If the connection is not yet established.

ara::core:Result<size\_t> WriteData(

ara::core:Result<size\_t> WriteData(

error, it will return a ara::core::ErrorCode:

size\_t length);

size\_t length,

<span id="page-96-0"></span>**Figure 8.1: Client sequence diagram**

The diagram [8.2](#page-96-1) shows the sequence when using the Raw Data Streaming API on the

<span id="page-96-1"></span>**Figure 8.2: Client sequence diagram**

97 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

server side.

Note that the sequences with a client that sends data and a server that reads data are

Since the Raw Data Streaming provides an API it is required to have the instances of the RawDataStreamServer or RawDataStreamClient and call the methods according

The code [8.1](#page-97-2) shows how to use the RawDataStreamServer for sending and receiving

<span id="page-97-2"></span>// NOTE! For simplicity the example does not use ara::core::Result.

ara::com::raw::RawDataStream::ReadDataResult result;

ara::com::raw::RawDataStreamServer server{instspec};

// Read data from the RawData stream in chunks of 10 bytes

std::cout << "-->" << result.data.get() << std::endl;

std::unique\_ptr<uint8\_t> write\_buf (new uint8\_t[1024] \{....});

98 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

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

<span id="page-97-0"></span>**8.4.2 Usage**

to the sequences described in [8.4.1](#page-95-2)

<span id="page-97-1"></span>**8.4.2.1 Example of usage as server**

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

<span id="page-98-0"></span>**8.4.2.2 Example of usage as client**

#include "ara/core/instance\_specifier.h"

 // Instance Specifier from model ara::core::InstanceSpecifier instspec

// Connect to RawDataStream Server

 result = client.ReadData(4); rval = result.numberOfBytes;

// assumes the data is printable

// Shutdown RawDataStream connection

client.Shutdown(); return 0;

// Create a RawDataStreamClient instance

#include "raw\_data\_stream.h"

**Listing 8.1: Example of usage as server**

The code [8.2](#page-98-1) shows how to use the RawDataStreamClient for sending and receiving

<span id="page-98-1"></span>// NOTE! For simplicity the example does not use ara::core::Result.

ara::com::raw::RawDataStream::ReadDataResult result;

ara::com::raw::RawDataStreamClient client {instspec};

// Write data to RawData stream in chunks of 40 bytes

rval = client.WriteData(std::move(write\_buf), 40);

// Read data from the RawData stream in chunks of 4 bytes

std::cout << "-->" << result.data.get() << std::endl;

**Listing 8.2: Example of usage as client**

99 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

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

Raw Data Stream communication can be transported using TCP and UDP. Therefore different security mechanisms have to be available to secure the stream communica-

All security functions are configurable in the deployment and mapping model of Raw

If sensor data must fulfil security requirements, security extensions have to be used.

The RawDataStream interface only transmits raw data without any data type information. Therefore Raw Data Stream interface cannot provide any data protection, such as E2E protection. If it is required it must be implemented in the application that uses

Implementation of Raw Data Streaming interface should be independent from the un-

100 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

tion. Currently the security protocols TLS, DTLS and IPSec are available.

Access control to Raw Data Streams can also be defined by the IAM.

<span id="page-99-0"></span>**8.4.3 Security**

<span id="page-99-1"></span>**8.4.4 Safety**

Data Streaming Interface.

the RawDataStream interface.

<span id="page-99-2"></span>**8.4.5 Hints for implementers**

derlying Sockets API (e.g. POSIX Sockets).

<span id="page-100-0"></span>**9 Appendix**

<span id="page-100-1"></span>**9.1 Serialization**

*AUTOSAR Binding Implementer Hint*

This whole section is mainly intended for ara::com binding implementers respectively AP product vendors. So instead of enclosing everything in a box, we state it in a preceding comment. However, ara::com API users are of course welcomed reading this section, too. **Table 9.1: AUTOSAR Binding Implementer Hint - AP product vendors section**

Serialization (see [\[7\]](#page-7-6)) is the process of transforming certain data structures into a standardized format for exchange between a sender and a (possibly different) receiver. You typically have this notion if you transfer data from one network node to another. When putting data on the wire and reading it back, you have to follow exact, agreed-on rules to be able to correctly interpret the data on the receiver side. For the network communication use case the need for a defined approach to convert an in-process data representation into a wire-format and back is very obvious: The boxes doing the communication might be based on different micro-controllers with different endianness and different data-word sizes (16-bit, 32-bit, 64-bit) and therefore employing totally different alignments. In the AUTOSAR CP serialization typically plays no role for platform internal/node internal communication! Here the internal in-memory data representation can be directly copied from a sender to a receiver. This is possible,

• Alignment of certain data structures is homogeneous among all local SWCs.

The first point is maybe a bit pathological as it is most common, that "internal" communication generally means communication on a single- or multi-core MCU or even a multi-processor system, where endianness is identical everywhere. Only if we look at a system/node composed of CPUs made of different micro-controller families this assumption may be invalid, but then you are already in the discussion, whether this communication is still "internal" in the typical sense. The second assumption is valid/acceptable for CP as here a static image for the entire single address space system is built from sources and/or object files, which demands that compiler settings among the different parts of the image are somewhat aligned anyway. The third one is also assured in CP. It is not allowed/possible to model non contiguous data types, which get

For the AP things look indeed different. Here the loading of executables during runtime, which have been built independently at different times and have been uploaded to an AP ECU at different times, is definitely a supported use case. The chance, that compiler settings for different ara::com applications were different regarding alignment

101 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

because three assumptions are made in the typical CP product:

• Data structures exchanged are contiguous in memory.

• Endianness is identical among all local SWCs.

used in inter-SWC communication.

decisions is consequently high. Therefore an AP product (more concrete its IPC binding implementation) has to use/support serialization of exchanged event/field/method data. How serialization for AP internal IPC is done (i.e. to what generalized format) is fully up to the AP vendor. Also regarding the 3rd point, the AP is less restrictive. So for example the AP supports exchange of std::map data types or record like datatypes, which contain variable-length members. These datatypes are generally NOT contiguous in-memory (depending on the allocation strategy). So even if the data contained in the map or records is compatible with the receiver layout wise, a deep copy (meaning collecting contained elements and their references from various memory regions — see [\[8\]](#page-7-7)) must be done during transfer. Of course the product vendor could apply optimization strategies to get rid of the serialization and de-serialization stages within

• Regarding alignment issues, the most simple one could be to allow the integrator of the system to configure, that alignment for certain communication relations can be considered compatible (because he has the needed knowledge about the

• Another approach common to middleware technology is to verify, whether alignment settings on both sides are equal by exchanging a check-pattern as kind of

• The problem regarding need for deep-copying because of non-contiguous memory allocation could be circumvented by providing vector implementations which

One thing which typically is at the top of the list of performance optimizations in IPC/middleware implementations is the avoidance of unnecessary copies between sender and the receiver of data. So the buzzword "zero-copy" is widely used to describe this pattern. When we talk about AP, where we have architectural expectations like applications running in separate processes providing memory protection, the typical communication approach needs at least ONE copy of the data from source address space to target address space. Highly optimizing middleware/IPC implementations could even get rid of this single copy step by setting up shared memory regions between communicating ara::com components. If you look at [6.22,](#page-81-0) you see, that we directly encourage such implementation approaches in the API design. But the not so good news is, that if the product vendor does NOT solve the serialization problem, he barely gets benefit from the shared memory approach: If conversions (aka de/serialization) have to be done between communication partners, copying must be done anyhow — so tricky shared memory approaches to aim for "zero-copy" do not pay.

102 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

a init-sequence before first ara::com communication call.

a communication path:

involved components).

care for continuity.

<span id="page-101-0"></span>**9.1.1 Zero-Copy implications**

<span id="page-102-0"></span>**9.2 Service Discovery Implementation Strategies**

This whole section is intended for ara::com binding implementers respectively AP product

**Table 9.2: AUTOSAR Binding Implementer Hint - AP product vendors section**

As laid out in the preceding chapters, ara::com expects the functionality of a service discovery being implemented by the product vendor. As the service discovery functionality is basically defined at the API level (see [section](#page-86-0) [6.4\)](#page-86-0) with the methods for FindService, OfferService and StopOfferService, the protocol and im-

When an AP node (more concretely an AP SWC) offers a service over the network or requires a service from another network node, then service discovery/service registry obviously takes place over the wire. The protocol for service discovery over the wire needs to be completely specified by the used communication protocol. For SOME/IP, this is done in the SOME/IP Service Discovery Protocol Specification [\[9\]](#page-7-8). But if an ara::com application wants to communicate with another ara::com application on the same node within the AP of the same vendor there has to be a local variant of a service discovery available. Here the only difference is, that the protocol implementation

for service discovery taking place locally is totally up to the AP product vendor.

From an abstract perspective a AP product vendor could choose between two approaches: The first one is a centralist approach, where the vendor decides to have one

• maintains a registry of all service instances together with their location informa-

• serves all FindService, OfferService and StopOfferService requests from local ara::com applications, thereby either updating the registry (OfferService, StopOfferService) or querying the registry ( FindSer-

• serves all SOME/IP SD messages from the network either updating its registry (SOME/IP Offer Service received) or querying the registry (SOME/IP Find

• propagates local updates to its registry to the network by sending out SOME/IP

103 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

*AUTOSAR Binding Implementer Hint*

plementation details are partially open.

<span id="page-102-1"></span>**9.2.1 Central vs Distributed approach**

central entity (f.i. a daemon process), which:

The following figure roughly sketches this approach.

tion

vice)

Service received)

SD messages.

vendors.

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

**Figure 9.1: Centralized discovery approach**

A slightly different — more distributed — approach would be, to distribute the service registry information (availability and location information) among the ara::com applications within the node. So for the node local communication use case no prominent discovery demon would be needed. That could be technically reached by having a broadcast-like communication. That means any service offering and finding is propagated to all local ara::com applications, so that each application has a local (in process) view of the service registry. There might be a benefit with this approach as local communication might be more flexible/stable as it is not dependent from a single registry demon. However, for the service discovery communication to/from the network a single responsible instance is needed anyhow. Here the distributed approach is not feasible as SOME/IP SD requires a fixed/defined set of ports, which just can be provided (in typical operating systems / with typical network stacks) by a single application

At the end we also do have a singleton/central instance, with the slight difference, that it is responsible for taking the role as a service discovery protocol bridge between node local discovery protocol and network SOME/IP SD protocol. On top of that — since registry is duplicated/distributed among all ara::com applications within the node —

104 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Registry/ Discovery

Service discovery

ara::com App

Middleware

process.

Middleware Impl.

AUTOSAR AP R21-11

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

**Figure 9.2: Distributed discovery approach**

105 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Discovery Bridge

Service discovery

ara::com App

Middleware Impl. with SD

Middleware Impl. with SD AUTOSAR AP R21-11

Service Provider or Consumer App

<span id="page-105-0"></span>**9.3 Multi-Binding implications**

<span id="page-105-1"></span>**9.3.1 Simple Multi-Binding use case**

anisms because of deployment decisions.

reasons for that:

cess/address space).

As shortly discussed in [subsection](#page-26-0) [6.2.1](#page-26-0) Multi-Binding describes the solution to support setups, where the technical transport/connection between different instances of a certain proxy class/skeleton class are different. There might be various technical

• proxy class uses different transport/IPC to communicate with different skeleton instances. Reason: Different service instances support different transport mech-

• symmetrically it may also be the case, that different proxy instances for the same skeleton instance uses different transport/IPC to communicate with this instance: The skeleton instance supports multiple transport mechanisms to get contacted.

The following figure depicts an obvious and/or rather simple case. In this example, which only deals with node local (inside one AP product/ECU) communication between service consumers (proxy) and service providers (skeleton), there are two instances of the same proxy class on the service consumer side. You see in the picture, that the service consumer application has triggered a "FindService" first, which returned two handles for two different service instances of the searched service type. The service consumer application has instantiated a proxy instance for each of those handles. Now in this example the instance 1 of the service is located inside the same adaptive application (same process/address space) as the service consumer (proxy instance 1), while the service instance 2 is located in a different adaptive application (different pro-

106 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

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

**Figure 9.3: Simple Multi-Binding intra AP example**

The line symbolizing the transport layer between proxies and skeletons are colored differently in this picture: The instance of the proxy class for instance 1 has a red colored transport layer (binding implementation), while the transport layer for instance 2 is colored blue. They are colored differently because the used technology will be different already on the level of the proxy implementation. At least if you expect that the AP product vendor (in the role as IPC binding implementer) strives for a well performing

The communication between proxy instance 1 and the service instance 1 (red) should in this case be optimized to a plain method call, since proxy instance and skeleton

The communication between proxy instance 2 and the service instance 2 (blue) is a real IPC. So the actions taken here are of much higher costs involving most likely a variety of syscalls/kernel context switches to transfer calls/data from process of service consumer application to service application (typically using basic technologies like

So from the service consumer side application developer it is totally transparent: From the vendors ProxyClass::FindService implementation he gets two opaque handles for the two service instances, from which he creates two instances of the same proxy class. But "by magic" both proxies behave totally different in the way, they con-

107 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

pipes, sockets or shared mem with some signaling on top for control).

Service Registry/ Discovery

Service Skeleton

Service Implementation

tact their respective service instances. So — somehow there must be some information contained inside this handle, from which the proxy class instance knows which technical transport to choose. Although this use case looks simple at the first look it isn't on the second ... The question is: *Who* writes *When* into the handle, that the proxy instance created from it shall use a direct method/function call instead of a more complex

At the point in time when instance 1 of the service does register itself via SkeletonClass::OfferService at the registry/service discovery, this cannot be decided! Since it depends on the service consumer which uses it later on. So most likely the SkeletonClass::OfferService implementation of the AP vendor takes the needed information from the argument (skeleton generated by the AP vendor) and notifies via AP vendor specific IPC the registry/service discovery implementation of the AP vendor. The many "AP vendor" in the preceding sentence were intentional. Just showing, that all those mechanisms going on here are not standardized and can therefore deliberately designed and optimized by the AP vendors. However, the basic steps will remain. So what typically will be communicated from the service instance side to the registry/discovery in the course of SkeletonClass::OfferService is the technical addressing information, how the instance could be reached via the AP products

Normally there will be only ONE IPC-mechanism used inside one AP product/AP node! If the product vendor already has implemented a highly optimized/efficient local IPC implementation between adaptive applications, which will then be generally used. So in our example let"s say the underlying IPC-mechanism is unix domain sockets — the skeleton instance 1 would get/create some file descriptor to which its socket endpoint is connected and would communicate this descriptor to the registry/service discovery during SkeletonClass::OfferService. Same goes for the skeleton instance 2, just the descriptor is different. When later on the service consumer application part does a ProxyClass::FindService, the registry will send the addressing information for both service instances to the service consumer, where they are visible as two

So in this example obviously the handles look exactly the same — with the small difference, that the contained filedescriptor values would be different as they reference distinctive unix domain sockets. So in this case it somehow has to be detected inside the proxy for instance 1, that there is the possibility to optimize for direct method/function calls. One possible trivial trick could be, that inside the addressing information, which skeleton instance 1 gives to the registry/discovery, also the ID of the process (pid) is contained; either explicitly or by including it into the socket descriptor filename. So the service consumer side proxy instance 1 could simply check, whether the PID inside the handle denotes the same process as itself and could then use the optimized path. By the way: Detection of process local optimization potential is a triviality, which almost every existing middleware implementation does today — so no further need to

Now, if we step back, we have to realize, that our simple example here does NOT fully reflect what Multi-Binding means. It does indeed describe the case, where two

108 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

IPC mechanism or vice versa?

local IPC implementation.

opaque handles.

stress this topic.

instances of the same proxy class use different transport layers to contact the service instance, but as the example shows, this is NOT reflected in the handles denoting the different instances, but is simply an optimization! In our concrete example, the service consumer using the proxy instance 1 to communicate with the service instance 1 could have used also the Unix domain socket transport like the proxy instance 2 without any functional losings — only from a non-functional performance viewpoint it would be obviously bad. Nonetheless this simple scenario was worth being mentioned here as it is a real-world scenario, which is very likely to happen in many deployments and

After we have seen a special variant of Multi-Binding in the preceding section, we now look at a variant, which can also be considered as being a real-world case. Let"s suppose, we have have a setup quite similar to the one of the preceding chapter. The only difference is now, that the instance 2 of the service is located on a different ECU attached to the same Ethernet network as our ECU with the AP product, where the service consumer (with its proxies for instance 1 and 2) resides. As the standard protocol on Ethernet for AP is SOME/IP, it is expected, that the communication between both ECUs is based on SOME/IP. For our concrete example this means, that proxy 1 talks to service 1 via unix domain sockets (which might be optimized for process local communication to direct method calls, if the AP vendor/IPC implementer did his homework), while the proxy 2 talks to service 2 via network sockets in a SOME/IP

*Before someone notes, that this is not true for the typical SOME/IP deployment, because there adaptive SWCs will not directly open network socket connections to remote nodes: We will cover this in more detail here (* [subsection](#page-109-0) [9.3.3](#page-109-0)*), but for now suppose, that this is a realistic scenario. (For other network protocols it might indeed be realistic)*

109 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

therefore must be well supported!

compliant message format.

<span id="page-108-0"></span>**9.3.2 Local/Network Multi-Binding use case**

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

**Figure 9.4: Multi-Binding local and network example**

So in this scenario the registry/service discovery demon on our AP ECU has seen a service offer of instance 2 and this offer contained the addressing information on IP network endpoint basis. Regarding the service offer of the instance 1 nothing changed: This offer is still connected with some Unix domain socket name, which is essentially a filename. In this example the two handles for instance 1 and 2 returned from ProxyClass::FindService internally look very different: Handle of instance 1 contains the information, that it is a Unix domain socket and a name, while handle 2 contains the information, that it is a network socket and an IP address and port number. So — in contrast to our first example [\(subsection](#page-105-1) [9.3.1\)](#page-105-1) here we do really have a full blown Multi-Binding, where our proxy class ctor instantiates/creates two completely different transport mechanisms from handle 1 and handle 2! How this dynamic decision, which transport mechanism to use, made during call of the ctor, is technically solved is — again — up to the middleware implementer: The generated proxy class implementation could already contain any supported mechanism and the information contained in the handle is just used to switch between different behavior or the needed transport functionality aka binding could be loaded during runtime after a

certain need is detected from the given handle via shared library mechanisms.

In the previous section we briefly mentioned, that in a typical deployment scenario with SOME/IP as network protocol, it is highly unlikely that an adaptive SWC (i.e. the language and network binding which runs in its context) opens socket connections itself to communicate with a remote service. Why is it unlikely? Because SOME/IP was explicitly designed to use as few ports as possible. The reason for that requirement

110 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-109-0"></span>**9.3.3 Typical SOME/IP Multi-Binding use case**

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

**Figure 9.5: SOME/IP Bridge**

In the above figure you see, that the service proxy within our ara::com enabled application communicates through (green line) a SOME/IP Bridge with the remote service

• we intentionally colored the part of the communication route from app to bridge (green) differently than the part from the bridge to the service instance 2 (blue).

• we intentionally drew a box around the function block service discovery and

111 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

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

The reason for coloring first part of the route differently from the second one is simple: Both parts use a different transport mechanism. While the first one (green) between the proxy and the bridge uses a fully vendor specific implementation, the second one (blue) has to comply with the SOME/IP specification. "Fully vendor specific" here means, that the vendor not only decides which technology he uses (pipes, sockets, shared mem, ...), but also which serialization format (see [section](#page-100-1) [9.1\)](#page-100-1) he employs on that path. Here we obviously dive into the realm of optimizations: In an optimized AP product, the vendor would not apply a different (proprietary) serialization format for the path denoted with the green line. Otherwise it would lead to an inefficient runtime behavior. First the proxy within the service consumer app would employ a proprietary serialization of the data before transferring it to the bridge node and then the bridge would have to de-serialize and re-serialize it to SOME/IP serialization format! So even if the AP product vendor has a much more efficient/refined serialization approach for local communication, using it here does not pay, since then the bridge is not able to simply copy the data through between internal and external side. The result is, that for our example scenario we eventually do have a Multi-Binding setup. So even if the technical transport (pipes, unix domain sockets, shared mem, ...) for communication to other local ara::com applications and to the bridge node is the same, the serialization

Regarding the second noticeable point in the figure: We drew a box around the service discovery and SOME/IP bridge functionality since in product implementations it is very likely, that it is integrated into one component/running within one (demon) process. Both functionalities are highly related: The discovery/registry part also consists of parts local to the ECU (receiving local registrations/offers and serving local Find-Service requests) and network related functions (SOME/IP service discovery based offers/finds) , where the registry has to arbitrate. This arbitration in its core is also a

Throughout this document we paid attention to explain ara::com API ideas and mechanisms **without** relating to the concrete/specific AP meta-model (the manifest parts of it), which is the basis to formally describe the [SI](#page-11-3) signature (and partially the behavior) from which the ara::com API artifacts like ProxyClass and Skeleton-Class and data types used in the communication are generated/created. In [6.1](#page-16-1) we even introduced an oversimplified/synthetic IDL, just to shield the reader from complexities of the real meta-model/IDL, which wouln't have added any value at that point.

This chapter shall by no means serve as a thorough explanation of the AUTOSAR meta-model, which is fully described in its own document, but it shall shed some light on the relation between ara::com and the meta-model parts described in [\[5\]](#page-7-4). So bear in mind, that the following parts are still somewhat high level and try to give a

112 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-111-0"></span>**9.4 ara::com and AUTOSAR meta-model relationship**

part of the binding differs.

bridging functionality.

basic understanding of the relationship.

<span id="page-112-0"></span>**9.4.1 Service Interface**

ServiceInterface.

wareComponentType.

implementation.

<span id="page-112-1"></span>**9.4.2 Software Component**

The most important meta-model element from the ara::com perspective is the ServiceInterface. Most important, because it defines everything signaturewise of an ara::com proxy or skeleton. The ServiceInterface describes the methods, fields and the methods a service interface consists of and how the signatures of those elements (arguments and data types) look like. So the [6.1](#page-16-1) is basically a simplification of

The relationship between the meta-model element ServiceInterface and ara:- :com is therefore clear: ara::com proxy and skeleton classes get generated from

With software components, the AUTOSAR methodology defines a higher order element than just interfaces. The idea of a software component is to describe a reusable part of software with well defined interfaces. For this the AUTOSAR manifest specification defines a model element SoftwareComponentType, which is an abstract element with several concrete subtypes, of which the subtype AdaptiveApplicationSwComponentType is the most important one for Adaptive Application software developers. A SoftwareComponentType model element is realized by C++ code. Which service interfaces such a component "provides to" or "requires from" the outside is expressed by ports. Ports are typed by ServiceInterfaces. P-ports express that the ServiceInterface, which types the port, is provided, while R-ports express, that the ServiceInterface, which types the port, is required by the Soft-

The figure [Figure](#page-113-0) [9.6](#page-113-0) gives a coarse idea, how the model view relates to the code

113 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

meta-model ServiceInterface and the real meta-model data type system.

SoftwareComponentType B

Implementation of SoftwareComponentType B

RadarService Skeleton instance

P-Port

Name: Radar

generated from

<span id="page-113-0"></span>InstanceId: radarservice InstanceId: Radar

**Figure 9.6: meta-model to Implementation**

For both of the different SoftwareComponentTypes A and B from the example in the upper part (meta-model level) a concrete implementation exists on implementation level (lower part in the figure). The realization/implementation of R-Port of SoftwareComponentType A is based on an instance of ara::com proxy class on implementation level, while the P-Port implementation of SoftwareComponentType B is using an instance of ara::com skeleton class. Proxy and skeleton class are generated from the service interface definition ServiceInterface, which is referenced by the corresponding ports. In this example it is the ServiceInterface "RadarService",

Such a code fragment, which realizes a SoftwareComponentType can obviously be re-used. On C++ implementation level an implementation of an AdaptiveApplicationSwComponentType typically boils down to one or several C++ classes. So re-use simply means instantiating this class/those classes in different contexts multiple

• Implicit multiple instantiation by starting/running the same executable multiple

114 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

RadarService Skeleton Class

Implementation of SoftwareComponentType A

meta

Implementation level

times.

model level

SoftwareComponentType A

RadarService Proxy instance

which we already use throughout the document.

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

**Figure 9.7: Multiple Instantiation in Implementation Contexts**

The figure above shows an arbitrary example, where the implementations of A and B are instantiated in different contexts. On the lower left side there is an Executable 1, which directly uses two instances of As impl and one instance of Bs impl. Opposed to that, the right side shows an Executable 2, which "directly" (i.e. on its top most level) uses one instance of Bs impl and an instance of a composite software component, which itself "in its body" again instantiates one instance of As and Bs impl. Note: This natural implementation concept of composing software components from other components to a bigger/composite artefact is fully reflected in the AUTOSAR meta-model in the form of a CompositionSwComponentType, which itself is a SoftwareComponentType and allows arbitrary recursive nesting/compositing of software components.

The second case on the other hand belongs to the realm of "deployment level" and

Deployable software units within AP are so called Adaptive Applications (the corresponding meta-model element is AdaptiveAutosarApplication). Such an Adaptive Application consists of 1..n executeables, which are in turn built up by instantiating CompositionSwComponentType (with arbitrary nesting) as described in the previous chapter. Typically integrators then decide, which Adaptive Applications in the form of its 1..n executables they start at all and how many times they start a certain Adaptive

115 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Implementation of SoftwareComponentType A

A

Implementation level

RadarService Proxy instance

B

shall be clarified in the following sub-chapter.

<span id="page-114-0"></span>**9.4.3 Adaptive Application/Executables and Processes**

Instance of

Application/its associated executables. That means for those kind of implicit instantiation no specific code has to be written! Integrators rather have to deal with machine configuration, to configure how many times Applications get started. A started Adaptive Application then turns into 1..n processes (depending on the number of executables it

B

Process 2 Process 3

**Figure 9.8: Instantiation of Adaptive Applications in Deployment**

The figure above shows a simple example, where we have two Adaptive Applications, where each of those exactly consists of one executable. Adaptive Application 1 with Executable 1 is deployed twice, leading to Process 1 and Process 2 after executable start, where Application 2, which consists of Executable 2 is deployed once leading to

<span id="page-115-0"></span>**9.4.4 Usage of meta-model identifiers within ara::com based application code**

The explanations of meta-model/ara::com relation up to this point should help to understand the structure of instance specifiers used in ResolveInstanceIDs described in [6.4.](#page-21-1) As described in the previous chapter and depicted in [Figure](#page-113-0) [9.6](#page-113-0) the instance specifiers relate in a certain way to the corresponding port in the model of the SoftwareComponentType. If you followed the previous chapters the **port name** of the model alone isn't sufficient to clearly identify it in its final instantiation, where the same component implementation might be instantiated multiple times in the code and then eventually started multiple times in different processes. Instance IDs obviously have to be assigned to objects, which finally have a distinct identity in an

116 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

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

 level

example this means:

"B\_Inst\_2"

B A

B

B\_Inst\_1 B\_Inst\_2 B\_Inst\_1

InstanceId: Radar

Process 2

Composite Component

Comp\_Inst\_1

**Figure 9.9: InstanceIds in Deployment**

The figure above outlines the "problem" with a simple example. Within Executable 2 there are three instantiations of SoftwareComponentType B implementation in different contexts (nesting levels). All instances do provide a specific instance of SI RadarService. The integrator, who applies the Service Instance Manifest for Process 2 has to do the technical mapping on ara::com level. I.e. he has to decide, which technical transport binding is to be used in each of the B instantiations and subsequently also, which technical transport binding specific instance ID. In our example, the integrator wants to provide the SI RadarService via SOME/IP binding and an SOME/IP specific instance ID "1" in the context of the B instantiation, which is nested inside the composite component on the right side, while he decides to provide the SI RadarService via local IPC (Unix domain socket) binding and a Unix domain socket specific instance ID "/tmp/Radar/3" and "/tmp/Radar/4" in the context of the B instantiations on the left side, which are not nested (they are instantiated at "top-level" of the executable). Here it gets obvious, that within the Service Instance Manifest, which allows to specify the mapping of port instantiations within a Process to technical bindings and their concrete instance IDs, the sole usage of the **port name** from the model isn't sufficient to differentiate. To get unique identifiers within an executable (and therefore a process), the nature of nested instantiation and re-use of SoftwareComponentTypes has to be considered. Every time a SoftwareComponentType gets instantiated, its instantiation gets a unique name within its instantiation context. This concept applies to both: C++ implementation level and AUTOSAR meta-model level! In our concrete

• B instantiations on top level get unique names on their level: "B\_Inst\_1" and

117 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

B InstanceId: Radar

Radar -> SOME/IP InstanceId 1

Radar -> UnixDomainSocket /tmp/Radar/3 Radar -> UnixDomainSocket /tmp/Radar/4

Process specific Service Instance Manifest

Executable 2

InstanceId: Radar

• B instantiation within the Composite Component Type gets unique name on this

• Composite Component instantiation on top level gets unique name on its level:

• From the perspective of the executable/process, we therefore have unique iden-

For an Adaptive Software Component developer this then means in a nutshell:

If you construct an instance specifier to be transormed via ResolveInstanceIDs() into an ara::com::InstanceIdentifier or used directly with Find-Service() (R-port side from model perspective) or as ctor parameter for a skeleton

Port name is to be taken from the model, which describes the AdaptiveApplicationSwComponentType to be developed. Since you are not necessarily the person who decides where and how often your component gets deployed, you should foresee, that your AdaptiveApplicationSwComponentType implementation can be

• either use directly, when constructing ara::core::InstanceSpecifier to

• "hand over" to other AdaptiveApplicationSwComponentType implementations, which you instantiate from your own AdaptiveApplicationSwCompo-

**Note**: Since AUTOSAR AP does **not** prescribe, how the component model on metamodel level shall be translated to (C++) implementation level, component instantiation (nesting of components) and "handing over" of the <context identifier> is up to the implementer! It might be a "natural" solution, to solve this by a <context identifier> ctor parameter for multi instantiable AdaptiveApplicationSwCompo-

This chapter presents Abstract Protocol Network Bindings expamples using an In-

118 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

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

<span id="page-117-0"></span>**9.5 Abstract Protocol Network Binding Examples**

**Figure 9.10: Find Service using abstract network binding**

**Figure 9.11: Find Service using abstract network binding - ANY**

**Figure 9.12: Skeleton creation using abstract network bindings**

119 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI

**Figure 9.13: Multiple usage of the same service instance manifest for an abstract binding**

120 of 120 Document ID 846: AUTOSAR\_EXP\_ARAComAPI