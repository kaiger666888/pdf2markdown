**Document Title** Explanation of ara::com API

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Added Fire&Forget Methods • Minor changes and bugfixes

• Added explanation of TLV • Minor changes and bugfixes

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 846

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

2 of 90

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 90

writing from the publisher.

**Table of Contents**

4 of 90

[1 Preface](#page-6-0) 7

[2 Introduction](#page-7-0) 8

[3 Acronyms and Abbreviations](#page-9-0) 10

[4 API Design Visions and Guidelines](#page-10-0) 11

[5 High Level API Structure](#page-11-0) 12

[6 API Elements](#page-14-0) 15

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

[6.1 Common Types](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [6.1.1 Optional data elements](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [6.1.2 Instance Identifier](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.2 Proxy Class](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [6.2.1 Constructor and Handle Concept](#page-23-0) . . . . . . . . . . . . . . . . 24 [6.2.2 Finding Services](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.2.2.1 Auto Update Proxy instance](#page-26-0) . . . . . . . . . . . . . . 27 [6.2.3 Events](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.2.3.1 Event Subscription and Cache Semantics](#page-33-0) . . . . . . 34 [6.2.3.2 Monitoring Event Subscription](#page-35-0) . . . . . . . . . . . . . 36 [6.2.3.3 Event-Driven vs Polling-Based access](#page-37-0) . . . . . . . . 38 [6.2.3.4 Buffering Strategies](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [6.2.4 Methods](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [6.2.4.1 One-Way aka Fire-and-Forget Methods](#page-43-0) . . . . . . . 44 [6.2.4.2 Event-Driven vs Polling access to method results](#page-44-0) . . 45 [6.2.4.3 Canceling Method Result](#page-49-0) . . . . . . . . . . . . . . . 50 [6.2.4.4 Checked Exception Handling](#page-50-0) . . . . . . . . . . . . . 51 [6.2.5 Fields](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [6.3 Skeleton Class](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [6.3.1 Instantiation](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [6.3.2 Offering Service instance](#page-56-1) . . . . . . . . . . . . . . . . . . . . 57 [6.3.3 Polling and event-driven processing modes](#page-57-0) . . . . . . . . . . 58 [6.3.3.1 Polling Mode](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [6.3.3.2 Event-Driven Mode](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [6.3.4 Methods](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [6.3.4.1 One-Way aka Fire-and-Forget Methods](#page-63-0) . . . . . . . 64 [6.3.4.2 Raising Application Errors](#page-63-1) . . . . . . . . . . . . . . . 64

[5.1 Proxy/Skeleton Architecture](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2 Runtime Interface](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.3 Datatype Abstractions](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 Error Notification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.4.1 Checked Exceptions](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.4.2 Unchecked Exceptions](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14

[6.3.5 Events](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [6.3.6 Fields](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [6.3.6.1 Registering Getters](#page-68-0) . . . . . . . . . . . . . . . . . . . 69 [6.3.6.2 Registering Setters](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [6.3.6.3 Ensuring existence of "SetHandler"](#page-69-1) . . . . . . . . . . 70 [6.3.6.4 Ensuring existence of valid Field values](#page-69-2) . . . . . . . 70

[6.4 Runtime](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

[7.1 Serialization](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.1.1 Zero-Copy implications](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 [7.2 Service Discovery Implementation Strategies](#page-74-0) . . . . . . . . . . . . . . 75 [7.2.1 Central vs Distributed approach](#page-74-1) . . . . . . . . . . . . . . . . 75 [7.3 Multi-Binding implications](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.3.1 Simple Multi-Binding use case](#page-77-1) . . . . . . . . . . . . . . . . . 78 [7.3.2 Local/Network Multi-Binding use case](#page-80-0) . . . . . . . . . . . . . 81 [7.3.3 Typical SOME/IP Multi-Binding use case](#page-81-0) . . . . . . . . . . . 82 7.4 ara::com [and AUTOSAR meta-model relationship](#page-83-0) . . . . . . . . . . . 84

[7.4.1 Service Interface](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [7.4.2 Software Component](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . 85 [7.4.3 Adaptive Application/Executables and Processes](#page-86-0) . . . . . . . 87

[plication code](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[7.4.4 Usage of meta-model identifiers within](#page-87-0) ara::com based ap-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

5 of 90

[7 Appendix](#page-72-0) 73

**Bibliography**

<span id="page-5-1"></span>[2] Glossary

tems

6 of 90

<span id="page-5-0"></span>[1] Specification of RTE Software AUTOSAR\_SWS\_RTE

AUTOSAR\_TR\_Glossary

<span id="page-5-2"></span>[3] Middleware for Real-time and Embedded Systems <http://doi.acm.org/10.1145/508448.508472>

<http://dl.acm.org/citation.cfm?id=776816.776917>

<span id="page-5-7"></span>[8] N3857: Improvements to std:: future< T> and Related APIs

AUTOSAR\_RS\_CPP14Guidelines

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_TPS\_ManifestSpecification

<https://isocpp.org/files/papers/N3857.pdf>

<https://isocpp.org/wiki/faq/serialization>

<span id="page-5-9"></span>[10] Copying and Comparing: Problems and Solutions [http://dx.doi.org/10.1007/3-540-45102-1\\_11](http://dx.doi.org/10.1007/3-540-45102-1_11)

<span id="page-5-10"></span>[11] SOME/IP Service Discovery Protocol Specification

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-5-5"></span>[6] Specification of Manifest

<span id="page-5-6"></span>[7] SOME/IP Protocol Specification

<span id="page-5-8"></span>[9] Serialization and Unserialization

<span id="page-5-3"></span>[4] Patterns, Frameworks, and Middleware: Their Synergistic Relationships

<span id="page-5-4"></span>[5] Guidelines for the use of the C++14 language in critical and safety-related sys-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Typically, reading formal specifications isn't the easiest way to learn and understand a certain technology. This especially holds true for the Communication Management API (ara::com) in the AUTOSAR Adaptive Platform. Therefore this document shall serve as an entry point not only for the developer of software components for the Adaptive Platform, who will use the ara::com API to interact with other application or service components, but also for Adaptive Platform product vendors, who are going to

We strongly encourage both groups of readers to read this document at hand before

Since we do address two different groups, it is obvious that parts of the content is more intended for the user of the API (application software developer), while parts are rather intended for the IPC binding implementer (Adaptive Platform product vendor). We address this by explicitly marking explanations, which are intended for the IPC binding implementer. So our basic assumption is, that everything which is of interest to the user of the API is also informative/relevant for the IPC binding implementer, while parts explicitly marked as "detailed information for the IPC binding implementer" like

are no mandatory knowledge for the user for ara::com API. Nevertheless, the interested API user might also benefit from these more detailed explanations, as it will help

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

implement an optimized IPC binding for the ara::com API on their platform.

going into the formal details of the related SWS.

Some very detailed technical information ...

him to get a good understanding of architectural implications.

<span id="page-6-0"></span>**1 Preface**

this:

7 of 90

*Binding implementer hint*

Why did AUTOSAR invent yet another communication middleware API/technology, while there are dozens on the market — the more so as one of the guidelines of Adap-

To fight the impression that it was just one instance of the not-invented-here-syndrome, we have to point out, that existing technologies have been evaluated. Among those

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

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

— AUTOSAR CONFIDENTIAL —

methods, events and fields shall be supported naturally/straight forward.

more convenient for applications without real-time requirements.

technologies, we have evaluated or even from the existing Classic Platform:

• Protocol independent API (CommonAPI, Java RMI)

tive Platform was to reuse existing and field proven technology?

there has to be flexibility to exchange that.

<span id="page-7-0"></span>**2 Introduction**

were:

• ROS API

• DDS API

by existing solutions:

ments.

stances to communicate with.

Classic Platform)

dleware (DADDY)

8 of 90

• CommonAPI (GENIVI)

• DADDY API (Bosch)

• Data reception filtering (DDS, DADDY)

Rte\_Receive, Rte\_Call, Rte\_Result.

Just to point it out (again):

9 of 90

we go into the details of the API in the upcoming chapters.

Now, that we have justified the introduction of a new API to the readers (and ourselves),

**ara::com only defines the API signatures and its behaviour visible to the application developer. Providing an implementation of those APIs and the underlying middleware transport layer is the responsibility of the AUTOSAR AP vendor.**

For a rough parallel with the AUTOSAR Classic Platform, ara::com can be seen as fulfilling functional requirements in the Adaptive Platform similar to those covered in the Classic Platform by the RTE APIs [\[1\]](#page-5-0) such as Rte\_Write, Rte\_Receive, Rte\_Send,

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-9-0"></span>**3 Acronyms and Abbreviations**

IPC Inter Process Communication

WET Worst Case Execution Time

...

<span id="page-9-2"></span>**Abbreviation / Acronym: Description:** ctor C++ constructor dtor C++ destructor

RT Realtime

<span id="page-9-1"></span>SI Service Interface

**Terms: Description:**

10 of 90

The glossary below includes acronyms and abbreviations relevant to the explanation

Binding This typically describes the realization of some abstract concept

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

with a specific implementation or technology. In AUTOSAR for instance we have an abstract datatype and interface model described in the methodology. Mapping it to a concrete programming language is called *language binding*. In the AUTOSAR Adaptive Platform for instance we do have a C++ language binding. In this explanatory document we typically use the tech term *binding* to refer to the implementation of the abstract (technology independent) ara::com API to a concrete communication transport technology like for instance sockets, pipes, shared memory,

of ara::com API that are not included in the [\[2,](#page-5-1) AUTOSAR glossary].

<span id="page-10-0"></span>**4 API Design Visions and Guidelines**

*layer."*

models.

them is also fully supported.

overloading.

11 of 90

One goal of the API design was to have it as lean as possible. Meaning, that it should only provide the minimal set of functionality needed to support the service based communication paradigm consisting of the basic mechanisms: methods, events and fields. The reader might (correctly) object that the notion "as lean as possible" is slightly fuzzy, so this needs some explanation, what our — admittedly rather subjective — understanding of this term means: Essentially the API shall only deal with the functionality to handle method, field and event communication on service consumer and service provider implementation side. If we decided to provide a bit more than just that, then the reason generally was *"If solving a certain communication-related problem ABOVE our API could not be done efficiently, we provide the solution as part of* ara::com *API*

Consequently, ara::com does not provide any kind of component model or framework, which would take care of things like component life cycle, management of program flow or simply setting up ara::com API objects according to the formal component description of the respective application. All this could be easily built on top of the basic ara::com API and needs not be standardized to support typical collaboration

During the design phase of the API we constantly challenged each part of our drafts, whether it would allow for efficient IPC implementations from AP vendors, since we were aware, that you could easily break it already on the API abstraction level, making it hard or almost impossible to implement a well performing binding. One of the central design points was — as already stated in the introduction — to support polling and event-driven programming paradigms equally well. So you will see in the later chapters, that the application developer, when using ara::com is free to chose the approach, which fits best to his application design, independent whether he implements the service consumer or service provider side of a communication relation. This allows for support of strictly real-time scheduled applications, where the application wants to be in total control of what (amount) is done when and where unnecessary context switches are most critical. On the other hand the more relaxed event based applications, which simply want to get notified whenever the communication layer has data available for

The decision within AUTOSAR to genuinely support C++11/C++14 for AP was a very good fit for the ara::com API design. For enhanced usability, comfort and a breeze of elegance ara::com API exploits C++ features like smart pointers, template functions and classes, proven concepts for asynchronous operations and reasonable operator

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

> Service Implementation

> Service Skeleton

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-11-0"></span>**5 High Level API Structure**

<span id="page-11-1"></span>**5.1 Proxy/Skeleton Architecture**

chitectural pattern and also name it accordingly.

Client Implementation

Service Proxy

implementation and back.

are generated:

12 of 90

If you've ever had contact with middleware technology from a programmer's perspective, then the approach of a Proxy/Skeleton architecture might be well known to you. Looking at the number of middleware technologies using the Proxy/Skeleton (sometimes even called Stub/Skeleton) paradigm, it is reasonable to call it the "classic approach". So with ara::com we also decided to use this classical Proxy/Skeleton ar-

> Service Interface Definition

generated from generated from Client Application Service Application

Middleware Transport Layer

**Figure 5.1: Proxy Skeleton Pattern**

The basic idea of this pattern is, that from a formal service definition two code artifacts

• Service Proxy: This code is - from the perspective of the service consumer, which wants to use a possibly remote service - the facade that represents this service on code level. In an object-oriented language binding, this typically is an instance of a generated class, which provides methods for all functionalities the service provides. So the service consumer side application code interacts with this local facade, which then knows how to propagate these calls to the remote service

• Service Skeleton: This code is - from the perspective of the service implementation, which provides functionalities according to the service definition - the code, which allows to connect the service implementation to the Communication Management transport layer, so that the service implementation can be contacted by distributed service consumers. In an object-oriented language binding, this typically is an instance of a generated class. Usually the service implementation from

— AUTOSAR CONFIDENTIAL —

the application developer is connected with this generated class via a subclass relationship. So the service side application code interacts with this middleware adapter either by implementing abstract methods of the generated class or by

More interesting details regarding the structure of ara::com Proxies and Skeletons are shown in section [section](#page-21-0) [6.2](#page-21-0) and [section](#page-54-0) [6.3.](#page-54-0) Regarding this design pattern in

Beside the APIs provided by proxies and skeletons, the ara::com API contains functionality, which is about crosscutting concerns and therefore can not really be assigned to proxy/skeleton domain. The approach in ara::com is to assign this kind of func-

ara::com API introduces specific datatypes, which are used throughout its various

• Types for async operation result management: ara::com specific versions of

• Function wrappers: for various application side callback or handler functions to

ara::com defines signature and expected behaviour of those types, but does not provide an implementation. The idea of this approach is, that platform vendors could easily come up with their own optimized implementation of those types. This is obvious for collection and pointer types as one of the major jobs of an IPC implementation has to deal with memory allocation for the data which is exchanged between middleware users. Being able to provide their own implementations allows to optimize for their chosen memory model. For most of the types ara::com provides a default mapping to existing C++ types in ara/com/types.hpp. This default mapping decision could be reused by an AP product vendor. The default mapping provided by ara::com even has a real benefit for an product vendor, who wants to implement its own variant: He can validate the functional behaviour of his own implementation against the implemen-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

calling methods of that generated class.

tionality to a Runtime singleton class (see [6.4\)](#page-71-0).

C++ std::future/std::promise

be called by the middleware

tation of the default mapping.

13 of 90

<span id="page-12-0"></span>**5.2 Runtime Interface**

<span id="page-12-1"></span>**5.3 Datatype Abstractions**

general and its role in middleware implementations, see [\[3,](#page-5-2) [4\]](#page-5-3).

interfaces. They can roughly be divided into the following classes:

• Pointer types: for pointers to data transmitted via middleware

• Collection types: for collections of data transmitted via middleware

<span id="page-13-0"></span>**5.4 Error Notification**

<span id="page-13-1"></span>**5.4.1 Checked Exceptions**

<span id="page-13-2"></span>**5.4.2 Unchecked Exceptions**

[tion](#page-60-0) [6.3.4.](#page-60-0)

recoverable error.

14 of 90

*Binding implementer hint*

ara::com API uses C++ exceptions to notify the user of the API about any errors occurred. ara::com API does hereby strictly follow [\[5,](#page-5-4) AUTOSAR CPP14 guidelines] regarding exception usage. I.e. there is a clean seperation of exception types into

Checked Exceptions within ara::com API can only occur in the context of a call of a service interface method and is therefore fully covered in [subsection](#page-42-0) [6.2.4](#page-42-0) and [subsec-](#page-60-0)

Unchecked Exceptions within ara::com API can basically occur in the context of **any** ara::com API call and are fully ara::com implementation specific! A property of unchecked exceptions is, that programs/program artifacts hitting such an exception can typically not recover from it. This regularly leads to a pattern of handling such exceptions on top level/outermost context of an application (i.e. catch(...) in main()) by typically shutting down/fully reinitializing the application, which is hitting such a non

As laid out in [\[5,](#page-5-4) AUTOSAR AUTOSAR CPP14 guidelines], C++ exception handling generally puts a bit of a burden to compiler implementations and might also lead — compiler implementation dependant — to a certain impact regarding WET. While we generally expect for the AP, that platform implementations and used compiler toolchains can cope with the requirements from exception handling easily, there is also the natural possibility to work "exception free", when only using a sub-set of ara::com API. Since checked exceptions are only defined for method communication APIs, an application restricting itself to just using event-communication paradigms does not really need to cope with exceptions. Whenever the typical reaction of an application to the occurence of an unchecked exception would be to handle it uniformly at a central location, it could be easily replaced from an ara::com implementation by a call to a user-registered error handler function. Since during development of the ara::com API, there was some feedback from parties, which would greatly appreciate such an "exception free" functional subset (when dealing with unchecked exceptions), implementers of ara::com should be prepared to offer a solution to call

a user-defined error handler instead of raising an unchecked exception.

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

"checked" and "unchecked" exceptions, which ara::com API builds upon.

<span id="page-14-0"></span>**6 API Elements**

Rada rSe rvice {

} }

}

}

}

} }

} }

15 of 90

/ / t ype s used w i t h i n s e r v i c e

/ / events p ro vided by s e r v i c e

/ / f i e l d s p ro vided by s e r v i c e

e r r o r C a l i b r a t i o n F a i l e d {

f a i l u r e T e x t : s t r i n g

e r r o r I n v a l i d C o n f i g S t r i n g {

i n v a l i d C o n f i g : s t r i n g c u r r e nt V a l i d C o nf i g : s t r i n g

/ / methods p ro vided by s e r v i c e

t ype Rada rObjects { a c t i v e : bool o b j e ct s : a r r a y { elementtype : u i n t 8 s i z e : v a r i a b l e

t ype P o s i t i o n { x : u i nt 3 2 y : u i nt 3 2 z : u i nt 3 2

event BrakeEvent { t ype : RadarObjects

f i e l d UpdateRate { t ype : u i nt 3 2 get : t r u e s et : t r u e

> e r ro rCode : 1 e r r o r C o nt e xt {

> e r ro rCode : 2 e r r o r C o nt e xt {

The following subchapters will guide through the different API elements, which ara::com defines. Since we will give code examples for various artifacts and provide sample code how to use those APIs from a developer perspective, it is a good idea to have some uniformity in our examples. So we will use a virtual service (interface) called "RadarService". The following is a kind of a semi-formal description, which should give you an impression of what this "RadarService" provides/does and might be

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

easier to read than a formal AUTOSAR ARXML service description:

method C a l i b r a t e {

param r e s u l t { t ype : bool d i r e c t i o n : out

}

}

} }

}

}

} }

}

16 of 90

r a i s e s {

method A d j u st {

param success { t ype : bool d i r e c t i o n : out

> t ype : P o s it i o n d i r e c t i o n : out

param c o n f i g u r a t i o n { t ype : s t r i n g d i r e c t i o n : i n

> C a l i b r a t i o n F a i l e d I n v a l i d C o n f i g S t r i n g

param t a r g e t \_ p o s i t i o n { t ype : P o s it i o n d i r e c t i o n : i n

param e f f e c t i v e \_ p o s i t i o n {

oneway method LogCu r rentState { }

and set calls and finally it provides three methods.

<span id="page-15-0"></span>**Figure 6.1: RadarService Definition**

So the example service RadarService provides an event "BrakeEvent", which consists of a structure containing a flag and a variable length array of uint8 (as extra payload). Then it provides a field "UpdateRate", which is of uint32 type and supports get

Method "Adjust", to position the radar, which contains a target position as in-parameter and two out-parameters. One to signal the success of the positioning and one to report the final (maybe deviating) effective position. The method "Calibrate" to calibrate the radar, getting an configuration string as in-parameter and returning a success indicator as out-parameter. This method may raise two different application errors, in case the calibration failed: "CalibrationFailed" and "InvalidConfigString". The method "LogCurrentState" is a one way method, which means, that no feedback is returned to the caller, if the method is executed at all and with which outcome. It instructs the

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

service RadarService to output its current state into its local log files.

<span id="page-16-0"></span>**6.1 Common Types**

<span id="page-16-1"></span>**6.1.1 Optional data elements**

service interface level.

will skip that unknown tags.

<sup>4</sup> struct BatteryState { <sup>5</sup> Voltage\_t voltage;

<sup>6</sup> Temperature\_t temperature;

<sup>7</sup> ara::com::optional<Current\_t> current; <sup>8</sup> ara::com::optional<Health> health;

<sup>1</sup> /\*\*

<sup>3</sup> \*/

<sup>9</sup> };

17 of 90

[6.2\)](#page-21-0) and the Skeleton class [\(section](#page-54-0) [6.3\)](#page-54-0).

The following chapter describes common types used inside the Proxy class [\(section](#page-21-0)

Record elements inside a StructureImplementationDataType can be defined as optional inside the meta-model, see [\[6\]](#page-5-5). This optionality is represented in the ara::com API by the template class ara::com::optional. The serialization of such record elements is based on the Tag-Length-Value principle whereas StructureImplementationDataTypes without optional record elements do not have to

The ara::com::optional template parameter has the Implementation-DataType (also ApplicationDataTypes are possible) of the record element e.g. uint32. Optional record elements can be used in structures for every service interface element (e.g. Fields, Events and Methods). This optionality is defined on the

The structure in [Figure](#page-16-2) [6.2](#page-16-2) has the optional declared elements current and health. These elements are not mandatory present. The consuming application has to check whether the optional elements contain a value or not during runtime. If an optional element contains a value or not depends on the providing application. The providing application may set the value or not for this specific instance. The feature of optional contained elements provides forward and backward compatibility of the service interface because new added record elements can just be ignored by old applications.

Note: Please note that the tlvDataId and the wire type (which form the tag) shall be synchronized between the proxy and skeleton instances. Otherwise the serializer

<span id="page-16-2"></span>**Figure 6.2: Definition of BatteryState**

The Skeleton implementation in [Figure](#page-17-0) [6.3](#page-17-0) provides the BatteryState structure defined in [Figure](#page-16-2) [6.2.](#page-16-2) The implementation is aware of the optional labeled element current but not of the optional labeled element health due to a new version of the service interface. Therefore health is not set by the Skeleton implementation.

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>2</sup> \* \brief Data structure with optional contained values.

make use of tags. Details on how this serialization works is specified in [\[7\]](#page-5-6).

using namespace ara::com;

 BatteryState state; state.voltage = 14; state.temperature = 35; state.current = 0;

return future;

using namespace ara::com;

// Receice BatteryState

if(state.current) {

method

18 of 90

// some code to acquire handle

BatteryStateProxy bms\_service(handle);

BatteryState state = stateFuture.get();

 if(\*state.current >= MAX\_CURRENT) { // do something with this information

if(state.health.has\_value()){

// Check with optional::has\_value() method

 if(state.health.value() >= BAD\_HEALTH) { // do something with this information

class BatteryStateImpl : public BatteryStateSkeleton {

methods: The operator bool and the has\_value method.

// Check the optional contained elements for presence

Future<BatteryState> stateFuture = bms\_service.GetBatteryState();

//Access the value of the optional element with the optional::operator\*

// Access the value of the optional element with the optional::value()

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

// state.health is not set and therefore it is not transmitted

<span id="page-17-0"></span>**Figure 6.3: Handling of optional data elements on Skeleton side**

The Proxy in [Figure](#page-18-1) [6.4](#page-18-1) consumes the BatteryState structure defined in [Figure](#page-16-2) [6.2.](#page-16-2) The implementation is aware of both optional labeled elements current and health. Before accessing the value of the optional elements the implementation has to check whether there is really a value contained. Therefore the optional API provides two

 Future<BatteryState> GetBatteryState() { // no asynchronous call for simplicity

Promise<BatteryState> promise;

// fill the data structure

promise.set\_value(state);

auto future = promise.get\_future();

 } } 

int main() {

// ...

 } }

public:

<span id="page-18-1"></span>**Figure 6.4: Handling of optional data elements on Proxy side**

Instance identifiers are used within ara::com, on client/proxy side, when a specific instance of a service shall be searched for or at the server/skeleton side, when a specific instance of a service is created. At ara::com API level the instance identifier is a technical binding specific identifier. Therefore the concrete content/structure of which such a technology/binding specific instance identifier consists is totally technology specific: So f.i. SOME/IP is using 16 bit unsigned integer identifiers to distinguish different instances of the same service type, while DDS (DDS-RPC) uses string<256> as service\_instance\_name. Independant of the binding technology the abstract facade of any concrete instance identifier shall apply to this signature at ara::com API

<sup>24</sup> } <sup>25</sup> } <sup>26</sup> }

<span id="page-18-0"></span>**6.1.2 Instance Identifier**

level in namespace ara::com:

<sup>6</sup> std::string toString() const;

<sup>3</sup> static const InstanceIdentifier Any;

<sup>5</sup> explicit InstanceIdentifier(std::string value);

<sup>7</sup> bool operator==(const InstanceIdentifier& other) const; <sup>8</sup> bool operator<(const InstanceIdentifier& other) const;

<sup>9</sup> InstanceIdentifier& operator=(const InstanceIdentifier& other);

**Figure 6.5: InstanceIdentifier class**

As you can see the instance identifier interface ara::com::InstanceIdentifier provides a ctor taking a string, which means it can be constructed from a string representation and it does provide a toString() method, which allows to get a stringified representation of the technology specific ara::com::InstanceIdentifier. So this pair of ctor taking a string representation and the possibility to read out the string representation makes the ara::com::InstanceIdentifier serializable, so that it can be transferred, persisted, later be re-used, whatever. Later more on potential use cases. Introspection into this string (trying to interpret the content) makes no sense for the user of ara::com. As mentioned: The content will be highly middleware product/binding specific! Since it is a core feature, that the technical binding used by an ara::com based application is defined/specified by the integrator during deployment any expectations from an ara::com software developer regarding its content/structure are typically invalid. Logging it out to a log channel might be helpful for error analysis

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>1</sup> class InstanceIdentifier {

<sup>2</sup> public:

however.

19 of 90

4

<sup>10</sup> };

Then, where does the software-developer get such a highly binding specific ara::com::InstanceIdentifier to be used in ara::com API calls? The answer is: By an ara:com provided functionality, which translates a logical local name used by the software developer in his realm into the technology/binding specific

• developer using ara::com does not need to know anything about bindings and

The local name from which the ara::com::InstanceIdentifier is constructed comes basically from AUTOSAR meta-model, describing your software component model. The requirement for this local name — we will call it abstract identifier from now on — is, that it is unambiguous within an executable. It has basically the form:

If the unambiguousness is ensured, the integrator/deployer can assign a dedicated technical binding with its specific instance ids to those abstract identifiers via a "manifest file", which is specifically used for a distinct instantiation/execution of the executable. This explicitly allows, to start the same executable N times, each time with a different manifest, which maps the same abstract identifier differently. Details about the ara::com relation to the meta-model and the nature of nested contexts can be

The API ara:com provides, to do the translation from the abstract identifier (local name in the software developers realm) to the technical

<span id="page-19-0"></span>**Figure 6.6: InstanceIdentifier Resolution**

Why this API does return a list of ara::com::InstanceIdentifier is in need of explanation: AUTOSAR supports, that the integrator may configure multiple technical bindings behind one abstract identifier visible to the software component developer. This feature is called multi-binding and referred to at different parts in this document (you find a more detailed explanation in [section](#page-77-0) [7.3\)](#page-77-0). Using multi-binding on the skeleton/server side is a common use case, since it simply allows different clients to use their preferred binding, when contacting the server. Contrary using multi-binding on the proxy/client side is a rather exotic one. E.g. it could be used to support some failover approaches (if binding A does not work, fall back on binding B). So the possible

• empty list: The integrator failed to provide a mapping for the abstract identifier.

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>2</sup> std::vector<InstanceIdentifier> ResolveInstanceIdentifiers(ara::meta::

ara::com::InstanceIdentifier. This indirection solves both challenges:

<context 0>::<context 1>::...::<context N>::<port name>

• Integrators can adapt bindings in deployments

ara::com::InstanceIdentifier, is the following:

returns for a call of ResolveInstanceIdentifiers() are:

This most likely is a configuration error.

their specifics

read more detailed in [section](#page-83-0) [7.4.](#page-83-0)

ModelIdentifier modelName);

1

• list with one element: The common case. No multi-binding.

Technically the middleware implementation of ResolveInstanceIdentifiers() does a lookup of the abstract abstract identifier from the service instance manifest bundled within the process. Therefore the abstract identifier must be unambigous

Note: If a shortened string is already unambiguous in the context of the executable, it is sufficient! Let's say already the last name component <port name> is unambigous within the entire code base making up the executable, the lookup will still succeed.

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• list with more than one element: Multi-binding.

within the bundled service instance manifest.

The Proxy class is generated from the service interface description of the AUTOSAR

ara::com does standardize the interface of the generated Proxy class.The toolchain of an AP product vendor will generate a Proxy implementation class exactly implementing this interface. Note: Since the interfaces the Proxy class has to provide are defined by ara::com, a generic (product independent) generator could generate an abstract class or a mock class against which the application developer could implement his service consumer application. This perfectly suits the platform vendor independent

ara::com expects proxy related artifacts inside a namespace "proxy". This namespace is typically included in a namespace hierarchy deduced from the service defini-

<sup>6</sup> \* A HandleType must contain the information that is needed to create a

<sup>8</sup> \* Since the platform vendor is responsible for creation of handles, the <sup>9</sup> \* ctor signature is not given as it is not of interest to the user.

<sup>13</sup> \* \brief Two ServiceHandles are considered equal if they represent the

<sup>24</sup> \* StartFindService does not need an explicit version parameter as this

<sup>28</sup> \* instance criteria changes. If you use this variant of FindService,

<sup>29</sup> \* continuously monitor the availability of the services and call the

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>27</sup> \* \param handler this handler gets called any time the service

<span id="page-21-0"></span>**6.2 Proxy Class**

tion and its context.

<sup>2</sup> public: <sup>3</sup> /\*\*

proxy.

<sup>11</sup> class HandleType {

<sup>15</sup> \* \param other

<sup>17</sup> \* \return

<sup>5</sup> \*

<sup>10</sup> \*/

<sup>12</sup> /\*\*

<sup>14</sup> \*

<sup>16</sup> \*

<sup>18</sup> \*/

<sup>21</sup> }; 22

<sup>23</sup> /\*\*

<sup>26</sup> \*

<sup>30</sup> \*

22 of 90

<sup>1</sup> class RadarServiceProxy {

development of Adaptive AUTOSAR SWCs.

<sup>7</sup> \* This information shall be hidden.

same service instance.

<sup>4</sup> \* \brief Implementation is platform vendor specific

<sup>19</sup> inline bool operator==(const HandleType &other) const; <sup>20</sup> const ara::com::InstanceIdentifier &GetInstanceId() const;

<sup>25</sup> \* That means only compatible services are returned.

availability of the services matching the given

is internally available in ProxyClass

the Communication Management has to

handler on any change.

meta model.

\* \param instance which instance of the service type defined by T shall

\* \return a handle for this search/find request, which shall be used to

ara::com::FindServiceHandler<RadarServiceProxy::HandleType> handler,

\* Opposed to StartFindService(handler, instance) this version is a "one-

\* - synchronous, i.e. it returns after the find has been done and a

\* - does reflect the availability at the time of the method call. No

\* \param instance which instance of the service type defined by T shall

static ara::com::ServiceHandleContainer<RadarServiceProxy::HandleType>

\* \brief The proxy can only be created using a specific handle which

\* This handle can be a known value which is defined at deployment or it

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

can be obtained using the ProxyClass::FindService method.

\* \param handle The identification of the service the proxy should

\* available. (list may be empty, if no matching service instances

be searched/found. Wildcards may be given.

stop the availability monitoring and related \* firing of the given handler. (\see StopFindService())

static ara::com::FindServiceHandle StartFindService(

\* Method to stop finding service request (see above)

result list of matching service instances is

further (background) checks of availability

be searched/found. Wildcards may be given.

 ara::com::InstanceIdentifier instance = ara::com::InstanceIdentifier::Any);

explicit RadarServiceProxy(HandleType &handle);

\* \brief Public member for the BrakeEvent

static void StopFindService(ara::com::FindServiceHandle handle);

 ara::com::InstanceIdentifier instance = ara::com::InstanceIdentifier::Any);

shot" find request, which is

currently exist)

FindService(

represent.

\* Default value is wildcard.

identifies a service.

events::BrakeEvent BrakeEvent;

\* are done.

\* Default value is wildcard.

\*

\*\*/

/\*\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*

\*/

/\*\*

\*/

/\*\*

23 of 90

<sup>76</sup> \* \brief Public Field for UpdateRate

<sup>81</sup> \* \brief Public member for the Calibrate method

<sup>86</sup> \* \brief Public member for the Adjust method

<sup>93</sup> methods::LogCurrentState LogCurrentState;

<span id="page-23-0"></span>**6.2.1 Constructor and Handle Concept**

<sup>91</sup> \* \brief Public member for the LogCurrentState fire-and-forget method

<span id="page-23-1"></span>**Figure 6.7: RadarService Proxy**

As you can see in the figure [Figure](#page-23-1) [6.7](#page-23-1) ara::com prescribes the Proxy class to provide a constructor. This means, that the developer is responsible for creating a proxy instance to communicate with a possibly remote service. The ctor takes a parameter of type RadarServiceProxy::HandleType — an inner class of the generated proxy class. Probably the immediate question then is: *"What is this handle and how to create it/where to get it from?"* What it is, should be straightforward: After the call to the ctor you have a proxy instance, which allows you to communicate with the service, therefore the handle has to contain the needed addressing information, so that the Communication Management binding implementation is able to contact the service. What exactly this address information contains is totally dependent on the binding implementation/technical transport layer! That already partly answers the question *"how to create/where to get it"*: Really creating is not possible for an application developer as he is — according to AUTOSAR core concepts — implementing his application AP product and therefore Communication Management independent. The solution is, that ara::com provides the application developer with an API to find service instances, which returns such handles. This part of the API is described in detail here: [sub](#page-25-0)[section](#page-25-0) [6.2.2.](#page-25-0) The co-benefit from this approach — that proxy instances can only be created from handles, which are the result of a "FindService" API — is, that you are only able to create proxies, which are really backed by an existing service instance.

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>78</sup> fields::UpdateRate UpdateRate;

<sup>83</sup> methods::Calibrate Calibrate;

<sup>88</sup> methods::Adjust Adjust;

<sup>77</sup> \*/

<sup>80</sup> /\*\*

<sup>82</sup> \*/

<sup>85</sup> /\*\*

<sup>87</sup> \*/

<sup>90</sup> /\*\*

<sup>92</sup> \*/

24 of 90

<sup>94</sup> };

79

84

89

When implementing an ara::com compliant binding, you have to decide what information you embed into the implementation of your handle class and how you react in your implementation of the proxy class ctor on the information embedded into your handle implementation. To get the bigger picture you have to look at the handle-type in the context of the Service Discovery mechanism (see [section](#page-74-0) [7.2\)](#page-74-0) and to understand what Multi-Binding means (see [section](#page-77-0) [7.3\)](#page-77-0). When you have implemented the Service Discovery functionality within your AP product and therefore the functionality of [subsection](#page-25-0) [6.2.2](#page-25-0) you may most likely encounter those typical scenarios, when an ara::com application calls ProxyClass::FindService:

• the found service is located within a different application on the same node (within

To make matters worse: For an existing service type any of those cases may apply at the same time — one instance of the service which the applications talks to is locally in the same process (this is not that strange if you think of large application with much code re-use), one on the same ECU in a different process and one on a remote ECU. We (ara::com design team) require that such a setup works seamlessly for the ara::com user. By the way: this functionality is calledMulti-Binding as you have a service abstraction in the form of a proxy class, which is bound to multiple different

In all cases the application developer using ara::com interacts with instances of the same Proxy class, where you provided the implementation. The somewhat obvious expectation from an AP product is now, that it provides ways to communicate in those different cases efficiently. Meaning that if the developer uses an proxy instance constructed from an instance of HandleType, which denotes the instance of the service local to the proxy user, then the Proxy implementation should use a different technical solution (in this case for instance a simple local function call / local in address space copies) than in the case of an proxy constructed from an instance of HandleType

*In a nutshell*: What the AP product vendor has to provide, is a Proxy class implementation, which is able to delegate to completely different transport layer implementations depending on the information contained in the instance of HandleType given in the

So the question which probably might come up here: Why this indirection, that me as an application developer first have to call some ara::com provided functionality, to get a handle, which I then have to use in a ctor call? ara::com could have given back directly a proxy instance instead of a handle from "FindService" functionality. The reason for that could be better understood, after reading how ara::com handles the access to events [\(subsection](#page-30-0) [6.2.3\)](#page-30-0). But what is sufficient to say at this point is, that a proxy instance contains certain state. And because of this there are use cases, where the application developer wants to use different instances of a proxy, all "connected" to

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• the found service is located on a different node on the network

• the found service is located within the same process

*Binding implementer hint*

transport bindings.

ctor.

25 of 90

the same AP infrastructure)

denoting a remote service instance.

the same service instance. So if you just accept, that there are such cases, the decision for this indirection via handles becomes clear: ara::com can not know, whether you — in the role as application developer — want always the same proxy instance (explicitly sharing state) or always a new instance each time you trigger some "Find-Service" functionality, which returns a proxy for exactly the same service instance. So by providing this indirection/decoupling the decision is in the hands of the ara::com

The Proxy class provides class (static) methods to find service instances, which are

Since the availability of service instances is dynamic by nature, as they have a life cycle, ara::com provides two different ways to do a 'FindService' for convenience:

the availability of instances of the service changes.

• StartFindService is a class method, which starts a continuous 'FindService' activity in the background, which notifies the caller via a given callback anytime

• FindService is a one-off call, which returns available instances at the point in

Both of those methods have the instance parameter in common, which allows to either search for an explicit instance of the service or any instance (which is the default parameter value). The synchronous one-off variant FindService returns a container of handles (see [subsection](#page-23-0) [6.2.1\)](#page-23-0) for the matching service instances, which might also be empty, if no matching service instance is currently available. Opposed to that, the StartFindService returns a FindServiceHandle, which can be used to stop the ongoing background activity of monitoring service instance availability via call to StopFindService. The first (and specific for this variant) parameter to StartFind-

Service is a user provided handler function with the following signature:

<sup>1</sup> using FindServiceHandler = std::function<void(ServiceHandleContainer<T>)>;

Any time the binding detects, that the availability of service instances matching the given instance criteria in the call to StartFindService has changed, it will call the user provided handler with an updated list of handles of the now available service instances. *Note*, that it is explicitly allowed, that the ara::com user/developer does call StopFindService within the user provided handler. The handler needs not to be re-entrant. This means, that the binding implementer has to care for serializing calls to

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

user.

<span id="page-25-0"></span>**6.2.2 Finding Services**

time of the call.

the user provided handler function.

26 of 90

compatible with the Proxy class.

<span id="page-26-0"></span>**6.2.2.1 Auto Update Proxy instance**

sequence might possibly occur:

T0

T1

T2

T3

T4

Explanation of figure [6.8:](#page-26-1)

scribed.

27 of 90

ara::com App

ara::com App

ara::com App

ara::com App

ara::com App

Proxy

Proxy

Proxy

Proxy

Proxy

Regardless whether you use the one-off FindService or the StartFindService variant, in both cases you get a handle identifying the — possibly remote — service instance, from which you then create your proxy instance. But what happens if the service instance goes down and later comes up again e.g. due to some life cycle state changes? Can the existing proxy instance at the service consumer side still be re-used later, when the service instance gets available again? The good news is: The ara::com design team decided to require this re-use possibility from the binding

implementation as it eases the typical task of implementing service consumers:

callMethod : success

callMethod : failed

<span id="page-26-1"></span>callMethod : success

**Figure 6.8: Auto Updating of Proxy Instance**

• **T0**: The service consumer may successfully call a service method of that proxy and GetSubscriptionState() on subscribed events will return kSub-

• **T1**: The service instance goes down, correctly notified via service discovery.

— AUTOSAR CONFIDENTIAL —

Auto Update Proxy Instance

In the service based communication universe it is expected, that during the life time of the entire system (e.g. vehicle) service provider and consumer instances are starting up and going down again due to their own life cycle concepts frequently. To deal with that, there is the service discovery infrastructure, where the life cycle of service providers and consumers is monitored in terms of service offerings and service (re)subscriptions! If a service consumer application has instantiated a service proxy instance from a handle returned from some of the Find Service variants, the following

Service Instance

Service Instance

down

Service Instance

Service Instance

down

Service Instance

up

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

up

up

• **T2**: A call of a service method on that proxy will lead to an exception, since the targeted service instance of the call does not exist anymore. Correspondingly GetSubscriptionState() on any subscribed event will return kSubscriptionPending (see also [6.2.3.2\)](#page-35-0) at this point even if the event has been suc-

• **T3**: The service instance comes up again, notified via service discovery infrastructure. The communication Communication Management at the proxy side will be notified and will silently update the proxy object instance with a possibly changed transport layer addressing information. This is illustrated in the figure with transport layer part of the proxy, which changed the color from blue to rose. The *Binding implementer hint* part below discusses this topic more detailed.

• **T4**: Consequently service method calls on that proxy instance will succeed again and GetSubscriptionState() on events which the service consumer had

This convenience behavior of a proxy instance saves the implementer of a service

• checking for Runtime exceptions of service method calls and/or polling via Get-SubscriptionState() on events, which indicates that service instance has

• registering a FindServiceHandler, which gets called in case service instance

and then to recreate a proxy instance from the new handle (and redo needed event

*Note*, in case you have registered a FindServiceHandler, then the binding implementation must assure, that it does the 'auto updating' of existing proxy instances **before** it calls the registered FindServiceHandler! The reason for this is: It shall be supported, that the application developer can interact successfully with an existing proxy instance within the FindServiceHandler, when the handle of the proxy instance is given in the call, signaling, that the service instance is up again. This ex-

<sup>1</sup> /\*\* reference to radar instance, we work with, initialized during startup

<sup>6</sup> if (handle.GetInstanceId() == myRadarProxy->GetHandle().GetInstanceId

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>4</sup> void radarServiceAvailabilityHandler(ServiceHandleContainer<

<sup>5</sup> for( RadarServiceProxy::HandleType handle : curHandles) {

RadarServiceProxy::HandleType> curHandles) {

cessfully subscribed (kSubscribed) before.

subscribed before, will return kSubscribed again.

• re-triggering a one-off FindService to get a new handle.

gets down or up with a new handle.

pectation is shown in the following code snippet:

<sup>2</sup> RadarServiceProxy \*myRadarProxy;

consumer from either:

gone down

subscribe calls).

\*/

()) { <sup>7</sup> /\*\*

28 of 90

3

or:

<sup>8</sup> \* This call on the proxy instance shall NOT lead to an exception,

<sup>9</sup> \* service instance not reachable, since proxy instance should be

<sup>12</sup> ara::com::Future<Calibrate::Output> out = myRadarProxy->Calibrate(

**Figure 6.9: Access to proxy instance within FindService handler**

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>10</sup> \* auto updated at this point in time.

<sup>13</sup> // ... do something with out.

regarding

already

"test");

<sup>11</sup> \*/

<sup>14</sup> } <sup>15</sup> } <sup>16</sup> }

For the binding implementer it is important to understand, that this 'auto updating' of existing proxy instances shall also work, when the low level transport level addressing of the service instance has changed after it went down and up again! Whether this might happen at all, fully depends on the transport layer binding implementation! For instance, if we have a SOME/IP network binding in place between the proxy instance and the service instance implementation, after a service instance restart, the port number under which the service instance can be reached, might indeed have changed. Nevertheless the 'auto updating' of the proxy instance shall seamlessly work! If you recall the discussion (see [subsection](#page-23-0) [6.2.1](#page-23-0) and [section](#page-77-0) [7.3\)](#page-77-0), where we gave some hints, what a binding implementer could/would embed into the proxy handle instance, then the question might come up, how it interferes with the 'auto updating' in place? At the point in time the handle is generated by the binding/discovery implementation AP product, most likely the initial transport layer addressing information of the service instance will be encoded into the handle, so that

the proxy instance created from it, is able to contact the service instance.

fact, that no — eventually costly — discovery needs to be done first.

(updating with new transport layer address).

*Note*, that this could be also a performance optimization for setups, where the transport layer addressing information of the service instance remains constant throughout life cycles! In this case you could do a service lookup once in the life time and store the returned handle somewhere persistently. Anytime the service consumer starts up again — instead of triggering one of the Find Service variants — it could directly re-use the persisted handle to create the proxy instance. The optimization lies in the

In case the proxy instance gets 'auto updated' behind the scenes as required by ara::com, when the service instance gets re-offered, it might be the case — as we did lay out above — that the transport layer addressing information has changed. This would obviously mean, that the proxy instance after an update uses a different transport layer addressing information than was contained in the handle from which the instance has been formerly constructed! On the other hand this also means, that the user is allowed to create a proxy instance from an outdated handle (outdated in the sense, that the transport layer addressing information is now invalid). Here two different cases

• at the time of construction of the proxy instance with this outdated handle, the binding implementation is NOT aware of the new transport layer address. This would have the effect, that directly AFTER the construction of the proxy with outdated addressing information, calls to the service instance may fail with exceptions. But at the time the service instance gets (re)offered and the new transport layer addressing information of the instance is visible/known to the binding implementation of the AP product it shall apply the 'auto update' to the proxy instance

• at the time of construction of the proxy instance with this outdated handle, the binding implementation is already aware of the new transport layer address and

The 'auto update' mechanism even has to work, if the service instance is changing

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

*Binding implementer hint*

have to be distinguished:

uses this one instead.

30 of 90

transport layer mechanism completely.

For each event the remote service provides, the proxy class contains a member of a event specific wrapper class. In our example the member has the name BrakeEvent and is of type events::BrakeEvent. As you see all the event classes needed for the proxy class are generated inside a specific namespace events, which is contained inside the proxy namespace. The member in the proxy is used to access events/event data, which are sent by the service instance our proxy is connected to. Let's have a

\* \brief The application expects the Communication Management to

\* The Communication Management shall try to subscribe and resubscribe

\* The error handling shall be kept within the Communication Management.

\* The function return immediately. If the user wants to get notified,

\* to register a handler via \see SetSubscriptionStateChangeHandler().

\* \param policy Defines the update policy for the application local

\* \param cacheSize Defines the size of the application local cache.

void Subscribe(ara::com::EventCacheUpdatePolicy policy, size\_t cacheSize)

look at the generated event class for our example:

\* \brief Shortcut for the events data type.

using SampleType = RadarObjects;

\* Unsubscribe() is called explicitly.

when subscription has succeeded, he needs

This handler gets then called after

\* \brief query current subscription state.

\* \return current state of the subscription.

implementation to use event style mode.

\* \brief Unsubscribe from the service.

ara::com::SubscriptionState GetSubscriptionState() const;

\* Setting a receive handler signals the Communication Management

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* subscription was successful.

subscribe the event.

<span id="page-30-0"></span>**6.2.3 Events**

class BrakeEvent {

until \see

/\*\*

\*/

/\*\*

\*

\*

\*

 \* \*/

/\*\*

\*

\*/

/\*\*

\*/

/\*\*

31 of 90

void Unsubscribe();

;

cache.

\* I.e. the registered handler gets called asynchronously by the

\* arrives for that event. If user wants to have strict polling behaviour

\* Provided Handler needs not to be re-entrant since the Communication

\* to the handler: Handler gets called once by the MW, when new events

\* When application calls Update() again in the context of the receive

\* in the meantime - defer next call to receive handler until after the

\* Setting a subscription state change handler, which shall get called by

\* implementation as soon as the subscription state of this event has

\* Communication Management implementation will serialize calls to the

\* changes of the subscription state take place during the runtime of a

\* Communication Management aggregates all changes to one call with the

\* \brief Fetch data from the Communication Management buffers and apply

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

void SetReceiveHandler(ara::com::EventReceiveHandler handler);

Communication Management as soon as new event data

 \* new data via Update() he should NOT register a handler. \* Handler may be overwritten anytime during runtime.

Management implementation has to serialize calls

handler, MW must - in case new events arrived

arrived since the last call to Update().

previous call to receive handler has been

\* Remove handler set by SetReceiveHandler()

the Communication Management

registered handler. If multiple

previous call to a handler, the

SubscriptionStateChangeHandler

\* Handler may be overwritten during runtime.

SetSubscriptionStateChangeHandler(ara::com::

handler);

void UnsetSubscriptionStateChangeHandler();

withdrawn by BrakeEvent::Unsubscribe)

\* writing the samples into the cache.

\* Remove handler set by SetSubscriptionStateChangeHandler()

\* \pre BrakeEvent::Subscribe has been called before (and not be

void UnsetReceiveHandler();

last/effective state.

, where you decide when to check for

\*

 \* \*\*/

/\*\*

\*\*/

/\*\*

 \* \*\*/ void

/\*\*

\*\*/

/\*\*

\*

32 of 90

filter before

\* completed.

changed.

\*

\*

\*

\*

\*/

/\*\*

\*

\*

\*/

/\*\*

\*

\*/

33 of 90

};

the

has been \* set to kNewestN!

void Cleanup();

 \* \param filter \* \parblock

context of

filtered out,

unchecked exception \* (e.g. NotSubscribed).

by the last call

\* \return Container of SamplePtr

GetCachedSamples() const;

\* Communication Management.

\* of \see update.

update is \* called again.

added to \* the cache. \* \parblockend

\* else false.

\* FilterFunction for the samples.

\* This filter will be applied to the deserialized data within the

\* the update this function should return true if the sample shall be

\* \return True if new values received and those values are NOT ALL

bool Update(ara::com::FilterFunction<SampleType> filter = {});

\* The container and referenced data is expected to be stable until

\* \brief Explicitly clean the application local cache.

\* \note If precondition is not fulfilled, middleware impl might raise an

\* \brief Get the container of the samples in the cache that was updated

const ara::com::SampleContainer<ara::com::SamplePtr<const SampleType>> &

\* This should free the references to the data samples which are owned by

\* This method only has an effect if policy in the call to \see Subscribe

**Figure 6.10: BrakeEvent Class**

The data-type of the event data in our example event is RadarObjects (see [Fig](#page-15-0)[ure](#page-15-0) [6.1\)](#page-15-0). The first you encounter is the using-directive which assigns the generic name

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

SampleType to the concrete type, which is then used throughout the interface.

<span id="page-33-0"></span>**6.2.3.1 Event Subscription and Cache Semantics**

<sup>1</sup> /\*\*

<sup>3</sup> \* <sup>4</sup> \* .... <sup>5</sup> \*

<sup>8</sup> \* <sup>9</sup> \*/

;

cache.

possible uses are:

• rate adoption

• stability

34 of 90

subscribe the event.

purpose the event wrapper class of ara::com provides the method

• interpolation/averaging between a number of events

of the last N values and using it in its computation.

change, which would lead to inconsistencies.

most prominent ones we had in mind here, are:

<sup>2</sup> \* \brief The application expects the Communication Management to

<sup>6</sup> \* \param policy Defines the update policy for the application local

<sup>7</sup> \* \param cacheSize Defines the size of the application local cache.

<sup>10</sup> void Subscribe(ara::com::EventCacheUpdatePolicy policy, size\_t cacheSize)

This method expects two parameters, policy and cacheSize. Let's start with the explanation of the concept with the latter one first: With calling the method, you not only tell the Communication Management, that you now are interested in receiving event updates, but you are at the same time setting up a local cache for those events bound to the event wrapper instance with the given cacheSize. The idea is simple (and also related to the AUTOSAR CP concept of queued S/R communication) and

Stability is realized with this concept by having an explicit method (see below) to update event data inside the cache. So this local cache decouples the event-wrapper instance from the Communication Management buffers into which the service instance may send its event updates! Updates of the cache status/content is only done explicitly by the user by calling Update. This stability assurance shields the application from situations, where during the processing/computing on event data, suddenly the values

The support for (arbitrary) sizes of this local cache stems from various use cases. The

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

• Application, which needs a certain history of events, e.g. for building an average

The mere fact, that there exists a member of the event wrapper class inside the proxy instance does not mean, that the user gets instant access to events raised/sent out by service instance. First you have to 'subscribe' for the event, in order to tell the Communication Management, that you are now interested in receiving events. For that

• Application, which is scheduled in a — compared to event emitter — much lower frequency. At the point in time it gets active, it processes all events, arrived in the

Now let's look at the first parameter policy. With this parameter you control how the cache is updated if you call the Update method (see below). Currently we support two

• EventCacheUpdatePolicy.kLastN: With this policy new available events are put in the cache by each call of Update. If they do not fit in the cache, older entries (oldest first) are displaced. With this policy the following applies: If the cache has been filled with a certain amount of events, the amount can only remain constant (if no new event has arrived) or get bigger with upcoming Update calls

• EventCacheUpdatePolicy.kNewestN: With this policy in each update the cache gets cleared and then filled with the newest arrived events. Even if NO event has arrived since the last call to Update, the cache gets cleared/emptied.

Let us go through an example to clarify the different policy behavior: The cache size has been set to 3 and the cache contains (E1, E2, E3) after the last call of Update. Now a new event E4 arrives. After the next call of Update, the cache contains (E2, E3, E4) in case of EventCacheUpdatePolicy.kLastN and just (E4) in case of

Both policies will behave identical if the number of new arrived events is equal or greater

In the case the choosen policy is EventCacheUpdatePolicy.kNewestN for an event, there is an additional functionality available in the form of the Cleanup() method. When you call Cleanup() on a given event with policy EventCacheUpdatePolicy.kNewestN, the local sample cache gets cleaned up thereby potentially freeing the allocated memory resources, when no other client is currently referencing those samples. A typical use case for this API is trivial: If the application has consumed/processed the kNewestN samples and decides, that it has no further use for it and the occupied memory is large, it can free those memory resources instantly. Otherwise the resources would get released not until the next call to Update. Depending on the application architecture this might be still a long period, if the processing cycle frequency is low. The effect/impact of this call to Cleanup() depends on middleware implementation and application setup. If there are other clients/consumer of the same samples, the Cleanup() might only remove some sample-pointers, but not the

Note: If you call Cleanup() on an event with EventCacheUpdatePolicy.kLastN nothing happens. The reason is, that on an event with this policy, this method call makes no sense. With the next call to Update, you will get most likely the "cleaned

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

samples itself, if the middleware applies a shared memory solution.

meantime.

than the cache size.

up" samples again!

35 of 90

(if new events have been arrived).

EventCacheUpdatePolicy.kNewestN.

policies:

<span id="page-35-0"></span>**6.2.3.2 Monitoring Event Subscription**

<sup>2</sup> \* \brief query current subscription state.

<sup>4</sup> \* \return current state of the subscription.

• Polling via GetSubscriptionState

<sup>4</sup> \* Handler may be overwritten during runtime.

<sup>8</sup> SetSubscriptionStateChangeHandler(ara::com::

<sup>9</sup> handler);

SubscriptionStateChangeHandler

already return kSubscribed.

<sup>6</sup> ara::com::SubscriptionState GetSubscriptionState() const;

might call:

per instance:

<sup>1</sup> /\*\*

<sup>5</sup> \* <sup>6</sup> \*\*/ <sup>7</sup> void

ture:

36 of 90

<sup>1</sup> /\*\*

<sup>3</sup> \*

<sup>5</sup> \*/

The call to the Subscribe method is asynchronous by nature. This means that at the point in time Subscribe returns, it is just the indication, that the Communication Management has accepted the order to care for subscription. The subscription process itself may (most likely, but depends on the underlying IPC implementation) involve the event provider side. Contacting the possibly remote service for setting up the subscription might take some time. So the binding implementation of the subscribe is allowed to return immediately after accepting the subscribe, even if for instance the remote service instance has not yet acknowledged the subscription (in case the underlying IPC would support mechanism like acknowledgment at all). If the user — after having called Subscribe — wants to get feedback about the success of the subscription, he

In the case the underlying IPC implementation uses some mechanism like a subscription acknowledge from the service side, then an immediate call to GetSubscriptionState after Subscribe may return kSubscriptionPending, if the acknowledge has not yet arrived. Otherwise — in case the underlying IPC implementation gets instant feedback, which is very likely for local communication — the call might also

• Registering a handler, which gets called, when the subscription state changes

The first possibility by using GetSubscriptionState we have already described above. The second possibility relies on using the following method on the event wrap-

<sup>2</sup> \* Setting a subscription state change handler, which shall get called by

Here the user may register a handler function, which has to fulfill the following signa-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

the Communication Management implementation as soon <sup>3</sup> \* as the subscription state of this event has changed.

If the user needs to monitor the subscription state, he has two possibilities:

<sup>1</sup> enum class SubscriptionState { kSubscribed, kNotSubscribed,

<sup>2</sup> using SubscriptionStateChangeHandler = std::function<void(SubscriptionState

Anytime the subscription state changes, the Communication Management implementation calls the registered handler. A typical usage pattern for an application developer, who wants to get notified about latest subscription state, would be to register a handler **before** the first call to Subscribe. After having accepted the 'subscribe order' the Communication Management implementation will call the handler first with argument SubscriptionState.kSubscriptionPending and later — as it gets acknowledgment from the service side — it will call the handler with argument Sub-

Again the note: If the underlying implementation does not support a subscribe acknowledgment from the service side, the implementation could also skip the first call to the handler with argument SubscriptionState.kSubscriptionPending and **directly** call it with argument SubscriptionState.kSubscribed. Calls to the registered 'subscription state change' handler are done fully asynchronous. That means, they can even happen, while the call to Subscribe has not yet returned. The user

Once the user has registered such a 'subscription state change' handler for a certain event, he may receive multiple calls to this handler. Not only initially, when the state changes from SubscriptionState.kNotSubscribed to SubscriptionState.kSubscribed (eventually via an intermediate step Subscription-State.kSubscriptionPending), but also anytime later as the service providing this event may have a certain life-cycle (maybe bound to certain vehicle modes). The service might therefore toggle between availability and (temporarily) unavailability or it might even unexpectedly crash and restart. Those changes of the availability of the service instance providing the event may be visible to the proxy side Communication Management implementation. The Communication Management therefore will fire the registered 'subscription state change' handler, whenever it detects such changes, which have influence on the event subscription state. Additionally (and maybe even more important) — the Communication Management implementation takes care of re-

newing/updating event subscriptions done by the user, whenever needed.

This mechanism is closely coupled with the 'Auto Update Proxy instance' mechanism already described above [\(6.2.2.1\)](#page-26-0): Since the Communication Management implementation monitors the availability of the service instances its proxies are connected to anyways, it does not only 'auto-update' its proxies if needed, but also 'silently' resubscribes any event subscription already done by the user, after it has updated a proxy instance. This can be roughly seen as a very useful comfort feature — without this 're-subscribe after update', the 'auto-update' alone seemed to be a halfhearted

With registration of a 'subscription state change' handler, the user has now another possibility to monitor the current availability of a service! Beside the possibility to reg-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

kSubscriptionPending };

scriptionState.kSubscribed.

has to be aware of this!

approach.

37 of 90

)>;

ister a FindServiceHandler as described in [6.2.2,](#page-25-0) the user, who has registered a 'subscription state change' handler, can monitor the service availability indirectly by calls to his handler. In case the service instance, the proxy is connected to, goes down, the Communication Management calls the handler with argument Subscription-State.kSubscriptionPending. As soon as the 're-subscribe after update' was successful, the Communication Management calls the handler with argument Sub-

An ara::com compliant Communication Management implementation has to serialize calls to the user registered handler. I.e.: If a new subscription state change happens, while the user provided handler from a previous call of a state change is still running, the Communication Management implementation has to postpone the next call until the previous has returned. Several subscription state changes, which happen during the runtime of a user registered state change handler, shall be aggregated to one call

Depending on the used IPC or transport layer technology the lifetime/availability of the service as a whole (represented by the proxy instance) and the availability of its subparts (e.g. events, fields methods) may be distinguishable or not. With SOME/IP f.i., there is the contract, that the service availability as a whole is notified and the expectation/contract is, that then automatically all subparts are available as well. Here in ara::com we do not require this tight coupling! So generally it would be supported/allowed, that a service instance could be found (see [subsection](#page-25-0) [6.2.2\)](#page-25-0) and methods could be called on it (via the proxy), but the 'subscription state' switches to SubscriptionState.kNotSubscribed, because the service has withdrawn just

The mechanism of registering the 'subscription state change' handler with the expectation to steadily monitor state changes in the background is similar or related to the mechanism of Proxy::FindService (see [subsection](#page-25-0) [6.2.2\)](#page-25-0), where the user can also register a handler to monitor availability changes of service instances. So from implementation view point — depending on the used transport layer technology — those mechanisms may depend on each other or may be tightly coupled implementation-

As already stated in the previous chapter, there is an explicit interaction needed with

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

ara::com API by calling Update to fill the local event wrapper specific cache:

<sup>5</sup> \* \pre BrakeEvent::Subscribe has been called before (and not be

<sup>2</sup> \* \brief Fetch data from the Communication Management buffers and apply

scriptionState.kSubscribed.

*Binding implementer hint*

wise.

<sup>1</sup> /\*\*

<sup>4</sup> \*

38 of 90

filter before

to the user registered handler with the effective/last state.

the event, which the user has subscribed to.

<span id="page-37-0"></span>**6.2.3.3 Event-Driven vs Polling-Based access**

<sup>3</sup> \* writing the samples into the cache.

withdrawn by BrakeEvent::Unsubscribe)

<sup>6</sup> \*

<sup>10</sup> \*

<sup>15</sup> \*

<sup>18</sup> \*

<sup>21</sup> \*/

<sup>7</sup> \* \param filter <sup>8</sup> \* \parblock

context of

filtered out,

should be reentrant.

39 of 90

*Binding implementer hint*

unchecked exception <sup>20</sup> \* (e.g. NotSubscribed).

added to <sup>13</sup> \* the cache. <sup>14</sup> \* \parblockend

<sup>17</sup> \* else false.

<sup>9</sup> \* FilterFunction for the samples.

<sup>11</sup> \* This filter will be applied to the deserialized data within the

<sup>12</sup> \* the update this function should return true if the sample shall be

<sup>16</sup> \* \return True if new values received and those values are NOT ALL

<sup>22</sup> bool Update(ara::com::FilterFunction<SampleType> filter = {});

<sup>1</sup> using FilterFunction = std::function<bool(const S& sample)>;

<sup>19</sup> \* \note If precondition is not fulfilled, middleware impl might raise an

Just some notes to the method signature: The method takes an optional parameter of a user defined filter function. The filter function has a simple signature — default type

So in essence, the user provided filter function gets an event (sample) and has to return true after checking, if he wants the sample to be put into the local cache. During Update(), the Communication Management calls the filter function for each event, which has arrived since the last call to Update(). The user provided filter function may or may NOT be called in the same context/thread as the Update() call and it

There are some (optimization) variants, which might be used/considered by the binding implementer: If a lot of newly arrived events exist, which have to be transferred to local cache, binding implementation might decide to spawn multiple threads to check samples with user filter calls in parallel. This might be straightforward as implementation might use thread pools inside receiver process anyway. In case the job of checking 50 new events could be split between two different worker threads and this would speed up things, it is allowed to do. The other most trivial (and expected) optimization is, that no events shall be checked via calls to user provided filter, if the binding implementation will later decide due to configured combination of EventCacheUpdatePolicy and cacheSize, that it will rule it out anyway. So the user defined filter check shall be the last step before putting event into local cache.

Update returns true in case new events have been placed into the local cache by the call, false otherwise. Note: In case we have the event wrapper configured to

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

mapping of ara::com realizes FilterFunction with std::function wrapper:

EventCacheUpdatePolicy.kNewestN and the cache does contain some entries and then Update() is called, which deletes the cache and does in this case NOT add any new events, as none have been received in the meantime, the return would be false! I.e. the cache content has been changed (deletion) but nothing new has been added — so the returned flag really does not indicate cache-changes but only new

After you have filled your event specific local cache with event-data via Update you

<sup>2</sup> \* \brief Get the container of the samples in the cache that was updated

<sup>5</sup> \* The container and referenced data is expected to be stable until

<sup>10</sup> const ara::com::SampleContainer<ara::com::SamplePtr<const SampleType>> &

You can call this method as many times as you want — as long as you do not call Update() in between, the returned collection will always be the same/stable, even if

As already promised, we fully support event-driven and polling approaches to access new data. For the polling approach no other APIs are needed than those, which we have discussed up to this point. The typical use case is, that you have an application, which is cyclically triggered to do some processing and provide its output to certain deadlines. This is the typical pattern of a regulator/control algorithm — the cyclic activation might additionally be driven by a real-time timer, which assures a minimal jitter. In such a setup you call Update() in each activation cycle and then use those updated cache data as input for the current processing iteration. Here it is fully sufficient to get the latest data to process at the time the processing algorithm is scheduled. It would be counterproductive, if the Communication Management would notify your application anytime new data is available: This would just mean unnecessary context switches to your application process, since at the time you get the notification you do not want to

However, there are other use cases as well. If your application does not have such a cyclical, deadline driven approach, but shall simply react in case certain events occur, then setting up cyclical alarms and poll for new events via calls to Update() is a bit off and vastly inefficient. In this case you explicitly want the Communication Management to notify you application thereby issuing asynchronous context switches to your application process. We do support this flavor with the following API mechanism:

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>1</sup> void SetReceiveHandler(ara::com::EventReceiveHandler handler);

typically want access those events. This is done with the following API:

additions to the cache!

by the last call

<sup>8</sup> \* \return Container of SamplePtr

GetCachedSamples() const;

the service side has send out several new events.

process that new data as it is not time for it.

<sup>3</sup> \* of \see update.

update is <sup>6</sup> \* called again.

<sup>1</sup> /\*\*

<sup>4</sup> \*

<sup>7</sup> \*

<sup>9</sup> \*/

This API allows you to register a user defined callback, which the Communication Management has to call in case new event data is available since the last call to Update(). The registered function needs NOT to be re-entrant as the Communication Management has to serialize calls to the registered callback. It is explicitly allowed to call

In case the binding implementation calls the registered user function and during the execution of this function new events arrive, but application has not yet again called Update() from within the running user function, no new callback has to be fired! But the newly arrived data must be visible to the next call to Update() by the application. If during the execution of this function the user calls Update() and during or after this Update() still inside the registered receive handler new event data arrive, the Communication Management implementation has to delay the next call to the receive handler until the running call ends. So the intuitive binding implementation would be to set a flag, when new event data arrives and the user defined receive handler is currently running. When the user receive handler ends, the Communication Management implementation just checks, whether the flag is set and in case just

Note, that the user can alter the behavior between event-driven and polling style anytime as he also has the possibility to withdraw the user specific 'receive handler' with

At this point it surely makes sense to talk about reasonable buffering strategies for binding implementations. So this entire subsection is mainly of interest for an AP

The following figure sketches a simple deployment, where we have a service providing an event, for which two different local adaptive SWCs have subscribed through their respective ara::com proxies/event wrappers. As you can see in the picture both proxies have a local event cache. This is the cache, which gets filled via Update(). What this picture also depicts is, that the service implementation sends its event data to a Communication Management buffer, which is apparently outside the process space of the service implementation — the picture here assumes, that this buffer is owned by kernel or it is realized as a shared memory between communicating proxies and skeleton or owned by a separate binding implementation specific 'demon' process.

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

the UnsetReceiveHandler() method provided by the event wrapper.

Update() from within the registered callback!

issues the next call to receive handler.

<span id="page-40-0"></span>**6.2.3.4 Buffering Strategies**

product vendor/binding implementer.

*Binding implementer hint*

41 of 90

*Binding implementer hint*

ara::com App Skeleton

Event.Send()

Skeleton

Middleware controlled Event Buffers

**Figure 6.11: Event Buffering Approaches**

The background of those assumptions made in the figure is the following: Adaptive applications are realized as processes with separated/protected memory/address spaces. Event Data sent out by the service implementation (via the skeleton) can not be buffered inside the service/skeleton process private address space: If that would be the case, event data access by the proxies would typically lead to context switches to the service application process. Something, which we want to have total control over on service side via the MethodCallProcessingMode (see [subsection](#page-57-0) [6.3.3\)](#page-57-0) and should therefore not be triggered by the communication behavior of arbitrary service consumers. Now let's have a rough look at the three different places, where the buffer,

• Kernel Space: Data is sent to a memory region not mapped directly to an application process. This is typically the case, when binding implementation uses IPC primitives like pipes or sockets, where data written to such a primitive ends up in

• Shared Memory: Data is sent to a memory region, which is also directly readable from receivers/proxies. Writing/reading between different parties is synchronized

• IPC-Demon Space: Data is sent to an explicit non-application process, which acts as a kind of demon for the IPC/binding implementation. Note, that technically this approach might be built on an IPC primitive like communication via kernel space

or shared memory to get the data from service process to demon process.

Each of those approaches might have different pros and cons regarding flexibility/size of buffer space, efficiency in terms of access speed/overhead and protection against malicious access/writing of buffers. Therefore consideration of different constraints in

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

specifically (lightweight with mem barriers or with explicit mutexes).

Kernel Space? Shared Mem? IPC Demon Space?

Event.Update()

Event.Update()

ara::com App Proxy

ECU with AP product

Local Event Cache

Proxy

ara::com App Proxy

Local Event Cache

which is target for the 'send event' might be located:

kernel buffer space.

42 of 90

Proxy

an AP product and its use might lead to different solutions. What shall be emphasized here in this example, is, that the AP product vendor is explicitly encouraged to use a reference based approach to access event data: The ara::com API of event wrapper intentionally models the access (GetCachedSamples()) to return a pointer to event data and not the value! In those rather typical scenarios of 1:N event communication, this would allow to have inside the 'Local Event Cache' not the event data values itself but pointers/references to the data contained in a central Communication Management buffer. Updating the local cache via Update() could then be implemented not as a value copy but as reference updates. To be honest: This is obviously a coarse grained picture of optimization possibilities regarding buffer usage! As hinted here [\(section](#page-72-1) [7.1\)](#page-72-1) data transfered to application processes must typically be de-serialized latest before first application access. Since de-serialization has to be specific to the alignment of the consuming application the central sharing of an already de-serialized representation might be tricky. But at least you get the point, that the API design for event data access on the proxy/service consumer side gives room to apply event data sharing among

For each method the remote service provides, the proxy class contains a member of a method specific wrapper class. In our example, we have three methods and the corresponding members have the name Calibrate (of type methods::Calibrate), Adjust (of type methods::Adjust) and LogCurrentState (of type methods::LogCurrentState). Just like the event classes the needed method classes of the proxy class are generated inside a specific namespace methods, which is contained inside the proxy namespace. The method member in the proxy is used to call a method provided by the possibly remote service instance our proxy is connected to. Let's have a look at the generated method class for our example — we pick out the

consumers.

<span id="page-42-0"></span>**6.2.4 Methods**

Adjust method here:

<sup>5</sup> \* For all output and non-void return parameters <sup>6</sup> \* an enclosing struct is generated, which contains <sup>7</sup> \* non-void return value and/or out parameters.

<sup>16</sup> \* Using the operator the call will be made by the Communication

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>1</sup> class Adjust {

<sup>9</sup> struct Output { <sup>10</sup> bool success;

<sup>11</sup> Position effective\_position;

Management and a

<sup>14</sup> \* \brief Operation will call the method.

<sup>2</sup> public:

<sup>4</sup> /\*\*

<sup>8</sup> \*/

<sup>12</sup> }; <sup>13</sup> /\*\*

<sup>15</sup> \*

43 of 90

3

<sup>17</sup> \* future returned, which allows the caller to get access to the method

<sup>21</sup> \* \return A future with out-params success(bool) and effective\_position(

**Figure 6.12: Adjust Method Class**

So the method wrapper class is not that complex. It just consists of two parts: An inner structure definition, which aggregates all OUT-/INOUT-parameters of the method, and a bracket operator, which is used to call the service method. The operator contains all of the service methods IN-/INOUT-parameters as IN-parameters. That means INOUTparameters in the abstract service method description are split in a pair of IN and OUT parameters in the ara::com API. The return value of a call to a service method, which is **not** a "one-way method" is an ara::com::Future, where the template parameter is of the type of the inner struct, which aggregates all OUT-parameters of the method.

Before proceeding with the functionalities provided for "normal" methods, we briefly introduce "one-way methods" here as we already referred to this term in the previous section. ara::com supports a special flavor of a method, which we call "one-way" or "fire-and-forget". Technically this is a method with only IN-params — no OUT-params and no raising of errors allowed. There is also no hand-shaking/synchronisation possible with the server! The client/caller therefore gets no feedback at all, whether the server/callee has processed a "one-way" call or not. There are communication patterns, where such a best-effort approach is fully sufficient. In this case such a "one-way/fire-and-forget" semantics is very light-weight from a resource perspective. If we look at the signature of such a method, we see, that it is simpler, than that from a

<sup>23</sup> ara::com::Future<Output> operator()(const Position &target\_position);

<sup>19</sup> \* \param[in] target\_position See service description.

More about this ara::com::Future in the following subsection.

<span id="page-43-0"></span>**6.2.4.1 One-Way aka Fire-and-Forget Methods**

<sup>4</sup> \* \brief Operation will call the method.

<sup>6</sup> \* Using the operator the call will be made by the Communication

<sup>7</sup> \* It is a one-way method, so no feedback (return value/out-parameter) is

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

result.

Position).

regular method:

<sup>2</sup> public: <sup>3</sup> /\*\*

<sup>5</sup> \*

<sup>8</sup> \*/

44 of 90

<sup>1</sup> class LogCurrentState {

Management.

given.

<sup>18</sup> \*

<sup>20</sup> \*

<sup>22</sup> \*/

<sup>24</sup> };

**Figure 6.13: LogCurrentState Method Class**

If you think about the intention of a "one-way/fire-and-forget" being best-effort/very lightweight, there is also no checked exception error handling in place like in normal

To support the notion of a "one-way/fire-and-forget" method perfectly, implementation of such a call should be very asynchronously by nature. I.e. blocking the caller for some time to do a lot of housekeeping/setting up the call, is not expected by the caller of a "one-way/fire-and-forget" method! Since he isn't even prepared for any error handling in this case, it is explicitly encouraged to do minimal processing in the callers

Similar to the access to event data described in the previous section [\(subsection](#page-30-0) [6.2.3\)](#page-30-0), we provide API support for a event-driven and polling-based approach also for accessing the results of a service method call. The magic of differentiation between both approaches lies in the returned ara::com::Future: It is basically an extended version of the C++11/C++14 std::future with some extensions borrowed from the C++ proposal N3857 (see [\[8\]](#page-5-7)). Like in the event data access, event-driven here means, that the caller of the method (the application with the proxy instance) gets notified by the Communication Management implementation as soon as the method call result has arrived. For a Communication Management implementation of ara::com this means, it has to setup some kind of waiting mechanism (WaitEvent) behind the scene, which gets woken up as soon as the method result becomes available, to notify the ara::com user. So how do the different usage patterns of the ara::com::Future work then? Let's have a deeper look at our ara::com::Future and the interfaces it

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

context and shift as much as possible in an asynchronous context.

<span id="page-44-0"></span>**6.2.4.2 Event-Driven vs Polling access to method results**

<sup>9</sup> void operator()();

*Binding implementer hint*

provides:

<sup>2</sup> ready, <sup>3</sup> timeout

45 of 90

<sup>4</sup> }; 5

10

<sup>1</sup> enum class FutureStatus {

<sup>6</sup> template<typename T>

<sup>11</sup> /\*\* not copyable \*/

<sup>7</sup> class Future { <sup>8</sup> Future(); <sup>9</sup> ~Future();

methods (see [subsubsection](#page-50-0) [6.2.4.4\)](#page-50-0)!

<sup>10</sup> };

Future(const Future&) = delete;

Future(Future&&) noexcept;

identically ...

abs\_time) const;

semantics...

template <typename F>

bool is\_ready() const;

 bool valid() const; void wait() const;

/\*\*

\*/

/\*\*

\*

\*

\*

\*/

like this:

46 of 90

 

 };

/\*\*

 \*/ T get();

/\*\* movable \*/

Future& operator=(const Future&) = delete;

\* Following methods are taken from std::future and shall behave

FutureStatus wait\_for(const std::chrono::duration<Rep,Period>&

FutureStatus wait\_until(const std::chrono::time\_point<Clock,Duration>&

\* those methods are borrowed from C++ proposal N3857 and have same

\* Gives the ability to register a function, which gets called in case

\* func may be called in the context of this call or in the context of

**Figure 6.14: Future**

The standard result-access functions of the future is get(), which is blocking as per definition of std::future::get. If you as the application developer want to call a service method in a synchronous fashion you simply use the ara::com::Future

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Future& operator=(Future&&) noexcept;

template< class Rep, class Period >

template <class Clock, class Duration>

\* the future has a valid result (or exception).

\* When func is called, get() will not block.

\* The function func will get \*this future as parameter.

\* Promise::set\_value or set\_exception or somewhere else.

auto then(F&& func) -> Future<decltype(func(\*this))>;

/\*\* True when the result (or exception) is ready. \*/

timeout\_duration) const;

1

3

9

13

<sup>16</sup> }

1

3

47 of 90

<sup>4</sup> int main() {

<sup>6</sup> // ...

);

<sup>15</sup> return 0;

<sup>2</sup> using namespace ara::com;

<sup>5</sup> // some code to acquire handle

<sup>7</sup> RadarServiceProxy service(handle);

valid or exception) is received.

<sup>12</sup> Calibrate::Output callOutput = callFuture.get();

it would be thrown by get() \*/

blocking get() call on the returned future.

execution from a blocking call to get():

the fulfillment of the future.

allow distinction between those cases.

<sup>2</sup> using namespace ara::com;

std::future according to proposal N3857.

<sup>14</sup> // process callOutput ...

<sup>8</sup> Future<Calibrate::Output> callFuture = service.Calibrate(myConfigString

<sup>10</sup> /\* now we do a blocking get(), which will return in case the result (

<sup>11</sup> if Calibrate could throw an exception and the service has set one,

**Figure 6.15: Synchronous method call sample**

In a nutshell: A synchronous call (from the viewpoint of the application developer) to a service method, simply consists of the ()-operator call-syntax with a subsequent

There are other ways for the user to get a notification from the Communication Management implementation as soon as the method result is available beside resuming

• The variants of 'wait' , which the ara::com::Future has taken over from std::future. They basically provide the functionality of a blocking wait for

• Registering a callback method via then(). This is one of the extensions to the

The plain parameterless wait() variant has the same blocking semantics like get() — i.e. blocks till the future has a valid result (value or exception). The variants of 'wait', where you either give a duration (wait\_for()) or a target point in time (wait\_until()) will return either if the future has a valid result or in case the timeout/deadline restriction has been met — therefore they both return FutureStatus to

The last possibility to get notification of the result of the future (valid or exception) is by registering a callback method via then(). This is one of the extensions to the std::future according to proposal N3857, which is shown in the following example:

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

void myCalibrateOKHandler(Calibrate::Output out) {

Future<Calibrate::Output> callFuture = service.Calibrate(myConfigString

**Figure 6.16: Future::then() usage sample**

As you can see, all the possibilities to get access to the future's method result we have discussed (and partly showed in examples) up to now — blocking 'get', all 'wait' variants and 'then' — are **event-driven**. I.e. the event of the arrival of the method result (or an error) leads to either resuming of a blocked user thread or call to a user

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

/\* now we register a lambda, which calls our OK or Error handler,

 outcome of the Calibrate service method call. \*/ callFuture.then([] (Future<Calibrate::Output> f) {

// get() is NOT blocking here as per definition!

// ... do something

// ... do something

depending on the

} catch (... ) {

void myCalibrateErrorHandler() {

// some code to acquire handle

RadarServiceProxy service(handle);

myCalibrateOKHandler(f.get());

// go on doing something in parallel ...

myCalibrateErrorHandler();

 } 

 } 

}

int main() {

// ...

);

try{

});

return 0;

provided function!

In case get() or one of the variants of wait() or then() is called on a future, there is always the contract with the user of the future, that he gets notified as soon as the method result (valid result or exception) is available (see above). This is our definition of **event-driven** here. In all of those cases it means, that the binding implementer has to setup a mechanism, which assures that the users callback registered via Future::then is called or the blocking wait()/get() call is resumed immediately after the service method result is available or an error during call is detected, respectively. The notion of 'immediately' is obviously a bit fuzzy! The general approach, the ara::com design team had in mind, can be best explained with a

Let's say the underlying transport mechanism used is based on Unix domain sockets (or a comparable fd based I/O). At the point in time the method result is ready, the skeleton side implementation of the service method would write it into a corresponding socket file descriptor. On the receiving side of the domain socket the proxy instance would have a corresponding descriptor and waiting on it via select or poll. I.e. writing to the socket on the service side would 'immediately' wake up the proxy side Communication Management code waiting in a select/poll call. As you see 'immediately' depends on machine load and latency the used low level mechanism provides. On the other hand we would not/could not rule out a low level implementation, which favors a polling based mechanism! So instead of propagating OS signals from service instance to proxy instance, which leads to resuming thread execution, the proxy implementation could also cyclically check for data. If the polling frequency is high enough, this could lead to a rather low and therefore acceptable latency from the pov of the user calling the service method! Such an approach might not make much sense if the underlying transport mechanism is something like file descriptor based read/write I/O, where you then issue reads per descriptor. But in the realms of shared memory based implementation or async I/O support which allows submitting multiple I/O operations per syscall this might be a valid use case! If you have have an adaptive application with extreme communication load, such a polling based solution on Communication Management implementation level even to fulfill **event-driven** application behavior might make sense, if your platform/chosen transport mechanism provides effective bulk operations, which you can apply with just some acceptable latency costs.

There are of course cases, where the ara::com users does not want his application (process) getting activated by some asynchronous method-call return event at all! Think for a typical RT (real time) application, which must be in total control of its execution. We discussed this RT/polling use case already in the context of event data access already ( [subsubsection](#page-37-0) [6.2.3.3\)](#page-37-0). For method calls the same approach applies! So we did foresee the following usage pattern with regards to ara::com::Future: After you have called the service method via the ()-operator, you just use ara::com::Future::is\_ready() to poll, whether the method call has been finished. This call is defined to be **non-blocking**. Sure, it might involve some syscall/context-switch (for instance to look into some kernel buffers), which is not for free, but it does not block! After ara::com::Future::is\_ready() has returned true, it is guaranteed that the next call to ara::com::Future::get() will NOT

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

*Binding implementer hint*

simple example:

block, but immediately return either the valid value or throw an exception in case of

There may be cases, where you already have called a service method via the () operator, which returned you an ara::com::Future, but you are not interested in the result anymore. It could even be the case, that you already have registered a callback via ara::com::Future::then() for it. Instead of just let things go and 'ignore' the callback, you should tell the Communication Management explicitly. This might free resources and avoid unnecessary processing load on the binding implementation level. Telling that you are not interested in the method call result anymore is simply done by letting the ara::com::Future go out of scope, so that its destructor gets called. Call of the dtor of the ara::com::Future is a signal to the binding implementation, that any registered callback for this future shall not be called anymore, reserved/allocated memory for the method call result might be freed and event waiting mechanisms for

If the user signals, that he is not interested in the service method call result anymore by triggering the dtor of the ara::com::Future, it obviously makes sense to skip the work to be done for that method call entirely. At the extreme this would mean to propagate the cancellation of the method call up to the service side, which implements the service method. We do intentionally NOT require this, as it might have great influence on the application level implementation side! If we would require/foresee, that an application level service method could be aborted anytime, we would be in the realms of high level application protocols (something like transactional systems) and would put a lot of burden to the service side application developer. This is totally out of scope! But a binding implementer is free to propagate the cancellation up to the service side skeleton, so that the returned method call result from the application level method implementation might directly be discarded on the service/skeleton side! Of course such an efficient implementation would need a proper control channel/protocol to propagate the cancellation from the proxy to the skeleton.

SOME/IP protocol f.i. does **not** provide such a mechanism protocol-wise , therefore the method result can not be discarded already on the skeleton side, in case SOME/IP transport is used. Whether this does really hurt is questionable anyways. The cancellation notification would impose additional network traffic, which would only pay measurably if the saved transmission from skeleton to proxy would have been much

To trigger the call to the dtor you could obviously let the future go out of scope. Depending on the application architecture this might not be feasible, as you already might have assigned the returned ara::com::Future to some variable with greater scope. To solve this, the ara::com::Future is default-constructible. Therefore you simply

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

error.

<span id="page-49-0"></span>**6.2.4.3 Canceling Method Result**

the method result shall be stopped.

*Binding implementer hint*

more resource intensive.

overwrite the returned ara::com::Future in the variable with a default constructed

**Figure 6.17: Example of discarding a future**

As laid out in [section](#page-13-0) [5.4](#page-13-0) Unchecked Exceptions might be thrown by **any** ara::com API call, whereas Checked Exceptions might be thrown **only** in the context of **non** "one-way/fire-and-forget" service interface method calls — therefore they get detailed here. There are two types of Checked Exceptions, which might

• ara::com::ServiceNotAvailableException: This is a direct subclass of std::exception and shall be thrown by the middleware implementation, when it detects during processing of a method call, that the providing service instance

• Subclasses of ara::com::ApplicationErrorException, which are defined on meta-model level for a specific service interface method as ApplicationError and which are created at the application level service provider

If one of those Checked Exception types happens, it will always be thrown in the context of the ara::com::Future::Get() call. The following code snippet shows an example of exception handling, when calling the service method Calibrate and [a](#page-15-0)ccessing the result. If you take a look at the service definition meta-model in [Fig-](#page-15-0)

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

be thrown in the course of a service method call on the proxy side:

(skeleton) side and transported to the caller (proxy) side.

has already stopped offering the service.

instance as is shown in the example below:

<sup>4</sup> Future<Calibrate::Output> calibrateFuture;

<sup>10</sup> calibrateFuture = service.Calibrate(myConfigString);

<sup>15</sup> We force deletion by resetting our variable to a

<sup>13</sup> Some state changes happened, which render the

<sup>14</sup> calibrate method result superfluous ...

<sup>18</sup> calibrateFuture = Future<Calibrate::Output>();

<sup>16</sup> new default constructed Future. \*/

<sup>7</sup> // some code to acquire handle

<sup>20</sup> // go on doing something ...

<span id="page-50-0"></span>**6.2.4.4 Checked Exception Handling**

<sup>9</sup> RadarServiceProxy service(handle);

<sup>2</sup> using namespace ara::com;

1

3

5

11

17

19

<sup>22</sup> }

<sup>6</sup> int main() {

<sup>8</sup> // ...

<sup>12</sup> /\* ....

<sup>21</sup> return 0;

[ure](#page-15-0) [6.1,](#page-15-0) you see that the Calibrate method may raise the two application errors CalibrationFailed and InvalidConfigString, which get transformed to subclasses of ara::com::ApplicationErrorException on ara::com API level:

using namespace com::mycompany::division::radarservice;

calibrateFuture = service.Calibrate(myConfigString);

} catch (const ServiceNotAvailableException& e) {

cout << "RadarService not available anymore" << endl;

 // react on Application Error 'CalibrationFailed' ... cout << "RadarService calibration failed because: " << e.

// react on Application Error 'InvalidConfigString' ...

cout << "Oops, we called RadarService.Calibrate with invalid config

cout << "Current (valid) config is: " << e.getCurrentValidConfig() <<

**Figure 6.18: Example of handling checked exceptions**

The sample code above shows you two additional things: First, the exception classes covering the service interface specific application errors are located in the same C++ namespace as the service interface, where they have been defined. Second, there is some application error specific context available, which can be retrieved via getter calls from the exception object. In our specific case, the "CalibrationFailed" application error

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

 Now we access the future (with potentially blocking) Get() and directly handle the 3 different checked exceptions, which

Future<Calibrate::Output> calibrateFuture;

// some code to acquire handle

RadarServiceProxy service(handle);

// react on service shut down ...

} catch (const CalibrationFailed& e) {

} catch (const InvalidConfigString& e) {

string: " << e.getInvalidConfig() << endl;

getFailureText() << endl;

// go on doing something ...

int main() {

// ...

/\* ....

try {

...

...

 ... } 

return 0;

52 of 90

}

endl;

using namespace ara::com;

might be raised. \*/

calibrateFuture.Get();

provides a "FailureText" of datatype string and the "InvalidConfigString" application error provides a "InvalidConfig" of datatype string and a "CurrentValidConfig" of datatype string as error context information. Note, that an ApplicationError might have 0 to N different error context members, which might be of arbitrary ara::com supported

Conceptually a field has — unlike an event — a certain value at any time. That results

back to the subscriber in an event-like notification pattern.

example field (see below), we have all three mechanisms configured.

• if a subscribtion to a field has been done, "immediately" initial values are sent

• the current field value can be queried via a call to a Get() method or could be

Note, that all the features a field provides are optionally: In the configuration (IDL) of your field, you decide, whether it has "on-change-notification", Get() or Set(). In our

For each field the remote service provides, the proxy class contains a member of a field specific wrapper class. In our example the member has the name UpdateRate (of type fields::UpdateRate). Just like the event and method classes the needed field classes of the proxy class are generated inside a specific namespace fields, which is contained inside the proxy namespace. The explanation of fields has been intentionally put after the explanation of events and methods, since the field concept is roughly an aggregation of an event with correlated get()/set() methods. Therefore technically we also implement the ara:com field representation as a combination of ara:com event and method. Consequently the field member in the proxy is used to

• call Get() or Set() methods of the field with exactly the same mechanism as

• access field update notifications in the form of events/event data, which are sent by the service instance our proxy is connected to with exactly the same mecha-

Let's have a look at the generated field class for our example UpdateRate field here:

<sup>8</sup> \* \brief See Events for details, as a field contains the possibility

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

datatype.

<span id="page-52-0"></span>**6.2.5 Fields**

in the following additions compared to an event:

updated via a Set() method.

regular methods

<sup>1</sup> class UpdateRate {

<sup>2</sup> /\*\*

<sup>4</sup> \*/

<sup>7</sup> /\*\*

53 of 90

6

nism as regular events

<sup>5</sup> using FieldType = uint32\_t;

for notifications

<sup>3</sup> \* \brief Shortcut for the events data type.

<sup>9</sup> \* the details of the interfaces described there.

void Subscribe(ara::com::EventCacheUpdatePolicy policy, size\_t cacheSize)

const ara::com::SampleContainer<ara::com::SamplePtr<const FieldType>> &

\* The getter allows to request the actual value of the service provider.

\* It is up to the Service Provider ro accept the request or modify it.

**Figure 6.19: UpdateRate Field Class**

There is nothing more to be described here. For documentation of the mechanisms of event-like part of the field have a look at [subsection](#page-30-0) [6.2.3](#page-30-0) and for documentation of the

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\* The new value shall be sent back to the requester as response.

ara::com::SubscriptionState GetSubscriptionState() const;

 void SetSubscriptionStateChangeHandler(ara::com:: SubscriptionStateChangeHandler handler); void UnsetSubscriptionStateChangeHandler();

\* For a description of the future, see the method.

\* For a description of the future, see the method.

ara::com::Future<FieldType> Set(const FieldType& value);

method-like part of the field have a look at [subsection](#page-42-0) [6.2.4.](#page-42-0)

void SetReceiveHandler(ara::com::EventReceiveHandler handler);

bool Update(ara::com::FilterFunction<FieldType> filter = {});

\* The setter allows to request the setting of a new value.

 \* \*/

;

void Unsubscribe();

void Cleanup();

/\*\*

\*

\*/

/\*\*

\*

\*/

54 of 90

};

void UnsetReceiveHandler();

GetCachedSamples() const;

\* It should behave like a Method.

ara::com::Future<FieldType> Get();

\* It should behave like a Method.

<span id="page-54-0"></span>**6.3 Skeleton Class**

within the subclass.

definition and its context.

<sup>2</sup> public:

<sup>4</sup> /\*\*

<sup>6</sup> \*/

<sup>15</sup> \*\*/

<sup>18</sup> /\*\*

<sup>21</sup> \*\*/

<sup>24</sup> /\*\*

<sup>27</sup> \*

55 of 90

3

9 <sup>10</sup> /\*\*

17

23

<sup>1</sup> class RadarServiceSkeleton {

<sup>16</sup> ~RadarServiceSkeleton();

<sup>22</sup> void OfferService();

<sup>19</sup> \* Offer the service instance.

<sup>25</sup> \* Stop Offering the service instance.

<sup>29</sup> \* calls StopOfferService() internally.

development of Adaptive AUTOSAR SWCs.

request processing mode kEvent.

MethodCallProcessingMode::kEvent);

The Skeleton class is generated from the service interface description of the AUTOSAR meta model. ara::com does standardize the interface of the generated Skeleton class. The toolchain of an AP product vendor will generate a Skeleton implementation class exactly implementing this interface. The generated Skeleton class is an abstract class. It cannot be instantiated directly, because it does not contain implementations of the service methods, which the service shall provide. Therefore the service implementer has to subclass the skeleton and provide the service method implementation

Note: Equal to the Proxy class the interfaces the Skeleton class has to provide are defined by ara::com, a generic (product independent) generator could generate an abstract class or a mock class against which the application developer could implement his service provider application. This perfectly suits the platform vendor independent

ara::com expects skeleton related artifacts inside a namespace "skeleton". This namespace is typically included in a namespace hierarchy deduced from the service

<sup>5</sup> \* Ctor taking instance identifier as parameter and having default

<sup>11</sup> \* The Communication Management implementer should care in his dtor <sup>12</sup> \* implementation, that the functionality of StopOfferService() <sup>13</sup> \* is internally triggered in case this service instance has

<sup>14</sup> \* been offered before. This is a convenient cleanup functionality.

<sup>8</sup> ara::com::MethodCallProcessingMode mode = ara::com::

<sup>7</sup> RadarServiceSkeleton(ara::com::InstanceIdentifier instance,

<sup>20</sup> \* method is idempotent - could be called repeatedly.

<sup>26</sup> \* method is idempotent - could be called repeatedly.

Communication Management implementation

<sup>28</sup> \* if service instance gets destroyed - it is expected that the

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

\*\*/

/\*\*

\*/

 }; /\*\*

\*/

 }; 

/\*\*

\*/

/\*\*

\*/

/\*\*

\*/

};

56 of 90

void StopOfferService();

struct CalibrateOutput {

struct AdjustOutput {

executes it.

exception.

Position effective\_position;

events::BrakeEvent BrakeEvent;

fields::UpdateRate UpdateRate;

std::string configuration) = 0;

 const Position& position) = 0; virtual void LogCurrentState() = 0;

bool success;

bool result;

 \* For all output and non-void return parameters \* an enclosing struct is generated, which contains \* non-void return value and/or out parameters.

 \* For all output and non-void return parameters \* an enclosing struct is generated, which contains \* non-void return value and/or out parameters.

ara::com::Future<bool> ProcessNextMethodCall();

\* \brief Public member for the BrakeEvent

\* \brief Public member for the UpdateRate

// All methods are pure virtual and have to be implemented

<span id="page-55-0"></span>**Figure 6.20: RadarService Skeleton**

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

virtual ara::com::Future<CalibrateOutput> Calibrate(

virtual ara::com::Future<AdjustOutput> Adjust(

\* This fetches the next call from the Communication Management and

\* Only available in polling mode. In event mode it shall throw an

As you see in the example code of the RadarServiceSkeleton above, the skeleton class from which the service implementer has to subclass his service implementation provides a ctor with a parameter of type ara::com::InstanceIdentifier. Since you could deploy many different instances of the same type (and therefore same skeleton class) this is straightforward, that you have to give an instance identifier upon creation. This identifier has to be unique — creating two instances in a way that they would exist at the same time with the same instance identifier will raise an exception. If a new instance shall be created with the same identifier, the existing instance needs

The second parameter of the ctor of type ara::com::MethodCallProcessingMode

Note: Directly after creation of an instance of the subclass implementing the skeleton, this instance will not be visible to potential consumers and therefore no method will be called on it. This is only possible after the service instance has been made visible with

The skeleton provides the method OfferService(). After you — as application developer for the service provider side — have instantiated your custom service implementation class and initialized/set up your instance to a state, where it is now able to serve requests (method calls) and provide events to subscribing consumers, you will call this OfferService() method on your instance. From this point in time, where you call it, method calls might be dispatched to your service instance — even if the call

If you decide at a certain point (maybe due to some state changes), that you do not want to provide the service anymore, you call StopOfferService() on your instance. The contract here is: After StopOfferService() has returned no further

For sanity reasons ara::com has the requirement for the AP vendors implementation of the skeleton dtor, that it internally does a StopOfferService() too, if the instance is currently offered. So — 'stop offer' needs only be called on an instance which lives on and during its lifetime it switches between states, where it is visible and

has a default value and is explained in detail in [subsection](#page-57-0) [6.3.3.](#page-57-0)

<span id="page-56-0"></span>**6.3.1 Instantiation**

to be destroyed before.

the OfferService API (see below).

to OfferService() has not yet returned.

<sup>1</sup> using namespace ara::com;

<sup>4</sup> class RadarServiceImpl;

<sup>6</sup> int main(int argc, char\*\* argv) { <sup>7</sup> // read instanceId from commandline

2

5

57 of 90

method calls will be dispatched to your service instance.

provides its service, and states, where it does not provide the service.

<sup>3</sup> // our implementation of RadarService - subclass of RadarServiceSkeleton

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-56-1"></span>**6.3.2 Offering Service instance**

<sup>8</sup> std::string instanceIdStr(argv[1]);

<sup>12</sup> myRadarService.init();

<sup>15</sup> myRadarService.OfferService();

<sup>18</sup> // signals or the like ....

10

13

16

19

<sup>21</sup> }

<sup>20</sup> return 0;

58 of 90

<sup>9</sup> RadarServiceImpl myRadarService(InstanceIdentifier(instanceIdStr));

<sup>14</sup> // now service instance is ready -> make it visible/available

<sup>17</sup> // go into some wait state in main thread - waiting for AppExecMgr

**Figure 6.21: RadarService Init and Offer sample**

Now let's come to the point, where we deliver on the promise to support event-driven and polling behavior also on the service providing side. From the viewpoint of the service providing instance — here our skeleton/skeleton subclass instance — requests (service method or field getter/setter calls) from service consumers may come in at arbitrary points in time. In a purely event-driven setup, this would mean, that the Communication Management generates corresponding call events and transforms those events to concrete method calls to the service methods provided by the service imple-

• general reaction to a service method call might be fast, since the latency is only

• rate of context switches to the OS process containing the service instance might

As you see — there are pros and cons for a event-driven processing mode at the service provider side. However, we do support such a processing mode with ara::com. The other bookend we do support, is a pure polling style approach. Here the application developer on the service provider side explicitly calls an ara::com provided API to process explicitly **one** call event. With this approach we again support the typical RT-application developer. His application gets typically activated due to a low jitter cyclical alarm. When his application is active, it checks event queues in a non-blocking manner and decides explicitly how many of those accumulated (since last activation time) events it is willing to process. Again: Context switches/activations of the application process are only accepted by specific (RT) timers. Asynchronous communication

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

restricted by general machine load and intrinsic IPC mechanism latency.

be high and non-deterministic, decreasing overall throughput.

<sup>11</sup> // do some service specific initialization here ....

<span id="page-57-0"></span>**6.3.3 Polling and event-driven processing modes**

mentation. The consequences of this setup are clear:

events shall **not** lead to an application process activation.

So how does ara::com allow the application developer to differentiate between those processing modes? The behavior of a skeleton instance is controlled by the second parameter of its ctor, which is of type ara::com::MethodCallProcessingMode.

<sup>2</sup> \* Request processing modes for the service implementation side

<sup>5</sup> \* \note Should be provided by platform vendor exactly like this.

The default value in the ctor is set to kEvent, which is explained below.

<sup>2</sup> \* This fetches the next call from the Communication Management and

<sup>3</sup> \* Only available in polling mode. In event mode it shall throw an

<sup>5</sup> ara::com::Future<bool> ProcessNextMethodCall();

for a typical RT application could be:

• RT application gets scheduled.

ara::com::Future::then()

sponding to the outstanding request has finished.

<sup>7</sup> enum class MethodCallProcessingMode { kPoll, kEvent, kEventSingleThread };

That means the processing mode is set for the entire service instance (i.e. all its provided methods are affected) and is fix for the whole lifetime of the skeleton instance.

If you set it to kPoll, the Communication Management implementation will not call any of the provided service methods asynchronously! If you want to process the next (assume that there is a queue behind the scenes, where incoming service method calls are stored) pending service-call, you have to call the following method on your service

We are using the mechanism of ara::com::Future again to return a result, which will be fulfilled in the future. What purpose does this returned ara::com::Future serve? It allows you to get notified, when the 'next request' has been processed. That might be helpful to 'chain service method calls one after the other. A simple use case

• it calls ProcessNextMethodCall and registers a callback with

• the callback is invoked after the service method called by the midleware corre-

• in the callback the RT application decides, if there is enough time left for serving a subsequent service method. If so, it calls another ProcessNextMethodCall.

Sure - this simple example assumes, that the RT application knows worst case runtime of its service methods (and its overall time slice), but this is not that unlikely! The

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>1</sup> /\*\*

<sup>4</sup> \*

<sup>6</sup> \*/

<sup>3</sup> \* (skeleton).

<span id="page-58-0"></span>**6.3.3.1 Polling Mode**

executes it.

exception.

instance:

<sup>1</sup> /\*\*

<sup>4</sup> \*/

bool value of the returned ara::com::Future is set to true by the Communication Management in case there really was an outstanding request in the queue, which has been dispatched, otherwise it is set to false. This is a somewhat comfortable indicator to the application developer, not to call repeatedly ProcessNextMethodCall although the request queue is empty. So calling ProcessNextMethodCall directly after a previous call returned an ara::com::Future with the result set to false might most likely do nothing (except that incidentally in this minimal time frame a new

Note that the binding implementation is free to decide, whether it dispatches the method call event to your service method implementation within the thread context in which you called ProcessNextMethodCall, or whether it does spawn a separate

The explanation up to this point regarding the request processing mode MethodCall-ProcessingMode.kPoll will have a huge impact on the binding implementation! The fundamental idea of this mode to rule out context switches to a process containing a service implementation caused by Communication Management events (incoming service method calls) has some consequences for AP products based on typical operating systems: There are constraints for the location of the queue, which has to collect the service method call requests until they are consumed by the polling service implementation. The queue must be realized either outside of the address space of the service provider application or it must be located in a shared memory like location, so that the sending part is able to write directly into the queue. Typical solutions of

• Kernel space. If the binding implementation would use socket or pipe mechanisms, the kernel buffers being the target of the write-call would resemble the queue. Adapting/configuring maximal sizes of those buffers might in typical OS

• User address space of a different binding/Communication Management demonapplication. Buffer space allocation for queues allocated within user space could

In comparison to a shared memory solution the access from the polling service provider

If you set the processing mode to kEvent or kEventSingleThread, the Communication Management implementation will dispatch events asynchronously to the service method implementations at the time the service call from the service consumer comes in. Opposed to the kPoll mode, here the service consumer implicitly controls/triggers service provider process activations with their method calls! What is then the difference between kEvent and kEventSingleThread? kEvent means, that the Communication Management implementation may call the service method implemen-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

placing the queue outside of the service provider address space would be

request came in).

thread for this method call.

mean recompiling the kernel.

<span id="page-59-0"></span>**6.3.3.2 Event-Driven Mode**

60 of 90

typically be done more dynamic/flexible.

to those queue location might come with higher costs/latency.

*Binding implementer hint*

tations concurrently. That means for our example: If — at the same point in time — one call to method Calibrate and two calls to method Adjust arrive from different service consumers, the Communication Management implementation is allowed to take three threads from its internal thread-pool and do those three calls for the two service

On the contrary the mode kEventSingleThread assures, that on the service instance only one service method at a time will be called by the Communication Management implementation. That means, Communication Management implementation has to queue incoming service method call events for the same service instance and

Why did we provide those two variants? From a functional viewpoint only kEvent would have been enough! A service implementation, where certain service methods could not run concurrently, because of shared data/consistency needs, could simply do its synchronization (e.g. via std::mutex) on its own! The reason is 'efficiency'. If you have a service instance implementation, which has extensive synchronization needs, i.e. would synchronize almost all service method calls anyways, it would be a total waste of resources, if the Communication Management would 'spend' N threads from its thread-pool resources, which directly after get a hard sync, sending N-1 of it to

For service implementations which lie in between — i.e. some methods can be called concurrently without any sync needs, some methods need at least partially synchronization — the service implementer has to decide, whether he uses kEvent and does synchronization on top on his own (possibly optimizing latency, responsiveness of his service instance) or whether he uses kEventSingleThread, which frees him from

Service methods on the skeleton side are abstract methods, which have to be overwritten by the service implementation sub-classing the skeleton. Let's have a look at the

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

synchronizing on his own (possibly optimizing ECU overall throughput).

methods concurrently.

sleep.

<span id="page-60-0"></span>**6.3.4 Methods**

<sup>6</sup> struct AdjustOutput { <sup>7</sup> bool success;

<sup>1</sup> /\*\*

<sup>5</sup> \*/

<sup>9</sup> };

61 of 90

10

Adjust method of our service example:

<sup>8</sup> Position effective\_position;

<sup>12</sup> const Position& position) = 0;

<sup>2</sup> \* For all output and non-void return parameters <sup>3</sup> \* an enclosing struct is generated, which contains <sup>4</sup> \* non-void return value and/or out parameters.

<sup>11</sup> virtual ara::com::Future<AdjustOutput> Adjust(

dispatch them one after the other.

. The interesting part of the method signature is the

The IN-parameters from the abstract definition of the service method are directly mapped to method parameters of the skeletons abstract method signature. In this case it's the position argument from type Position, which is — as it is a non-primitive

return type. The implementation of the service method has to return our extensively discussed ara::com::Future. The idea is simple: We do not want to force the service method implementer to signal the finalization of the service method with the simple return of this 'entry point' method! Maybe the service implementer decides to dispatch the real processing of the service call to a central worker-thread pool! This would then be really ugly, when the 'entry point' methods return would signal the completion of the service call to the Communication Management. Then — in our worker thread pool scenario — we would have to block into some kind of wait point inside the service method and wait for some notification from the worker thread, that he has finished and only then we would return from the service method. In this scenario we would have a blocked thread inside the service-method! From the viewpoint of efficient usage of

The returned ara::com::Future contains a structure as template parameter, which

The following two code examples show two variants of an implementation of Adjust. In the first variant the service method is directly processed synchronously in the method body, so that an ara::com::Future with an already set result is returned, while in the second example, the work is dispatched to an asynchronous worker, so that the

type — modeled as a 'const ref'[1](#page-61-0)

<sup>1</sup> using namespace ara::com;

<sup>3</sup> // our implementation of RadarService

<sup>9</sup> Promise<AdjustOutput> promise;

effective\_position); <sup>12</sup> promise.set\_value(out);

<sup>19</sup> // ... implementation

<sup>14</sup> return promise.get\_future();

referenced object beyond that, he has to make a copy.

2

5

<sup>6</sup> public:

results

<sup>8</sup> {

<sup>15</sup> } 16

<sup>20</sup> } 21

<sup>17</sup> private:

62 of 90

modern multi-core CPUs this is not acceptable.

aggregates all the OUT-parameters of the service call.

returned ara::com::Future may not have a set result at return.

<sup>4</sup> class RadarServiceImpl : public RadarServiceSkeleton {

<sup>7</sup> Future<AdjustOutput> Adjust(const Position& position)

<sup>13</sup> //we return a future from an already set promise...

<sup>18</sup> AdjustOutput doAdjustInternal(const Position& position) {

<sup>10</sup> // calling synchronous internal adjust function, which delivers

<span id="page-61-0"></span><sup>1</sup>The referenced object is provided by the Communication Management implementation until the service method call has set its promise (valid result or error). If the service implementer needs the

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>11</sup> struct AdjustOutput out = doAdjustInternal(position, &out.

**Figure 6.22: Returning Future with already set result**

As you see in the example above: Inside the body of the service method an internal method is called, which does the work synchronously. I.e. after the return of 'doAdjustInternal' in out the attributes, which resemble the service methods out-params are set. Then this out value is set at the Promise and then the Future created from the Promise is returned. This has the effect that the caller, who gets this Future as return, can immediately call Future::get(), which would not block, but immediately

Now let's have a look at the asynchronous worker thread variant:

<sup>4</sup> class RadarServiceImpl : public RadarServiceSkeleton {

<sup>7</sup> Future<AdjustOutput> Adjust(const Position& position)

<sup>12</sup> // asynchronous call to internal adjust function in a new Thread

<sup>17</sup> //we return a future, which might be set or not at this point...

**Figure 6.23: Returning Future with possibly unset result**

In this example, 'doAdjustInternal' is called within a different asynchronous thread. In this case we wrapped the call to 'doAdjustInternal' inside a small lambda, which does

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>22</sup> AdjustOutput doAdjustInternal(const Position& position) {

<sup>14</sup> [this] (const Position& pos, Promise prom) { prom.set\_value(

<sup>22</sup> }

2

5

11

16

<sup>19</sup> } 20

<sup>24</sup> } <sup>25</sup> }

<sup>21</sup> private:

63 of 90

<sup>6</sup> public:

<sup>13</sup> std::thread t(

<sup>18</sup> return future;

<sup>23</sup> // ... implementation

<sup>8</sup> {

return the AdjustOutput.

<sup>1</sup> using namespace ara::com;

<sup>3</sup> // our implementation of RadarService

<sup>9</sup> Promise<AdjustOutput> promise; <sup>10</sup> auto future = promise.get\_future();

doAdjustInternal(pos));},

<sup>15</sup> std::cref(position), std::move(promise));

the job of setting the value to the Promise.

<span id="page-63-0"></span>**6.3.4.1 One-Way aka Fire-and-Forget Methods**

virtual void LogCurrentState() = 0;

<span id="page-63-1"></span>**6.3.4.2 Raising Application Errors**

which the Future is returned to the caller:

// our implementation of RadarService

 Promise<CalibrateOutput> promise; auto future = promise.get\_future();

// given arg is invalid:

std::string curValidConfig\_;

 // we check the given configuration arg if (!checkConfigString(configuration)) {

using namespace com::mycompany::division::radarservice;

class RadarServiceImpl : public RadarServiceSkeleton {

Future<CalibrateOutput> Calibrate(const std::string& configuration)

InvalidConfigString myError(configuration, this->curValidConfig\_));

**Figure 6.24: Returning Future with possibly set exception**

In this example, the implementation of 'Calibrate' detects, that the given configuration

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

string argument is invalid and sets the corresponding exception to the Promise.

promise.set\_exception(std::make\_exception\_ptr(myError));

//we return a future with a potentially set exception

bool checkConfigString(const std::string& config);

using namespace ara::com;

 } 

}

private:

64 of 90

public:

 } else { ... }

return future;

{

back possible/needed towards the caller it is a simple void method:

"One-way/fire-and-forget" methods on the server/skeleton side do have (like on the proxy side) a simpler signature compared to normal methods. Since there is no feed-

Whenever on the implementation side of a service method, an ApplicationError — according to the interface description — is detected, the Checked Exception representing this ApplicationError simply has to be stored into the Promise, from

On the skeleton side the service implementation is in charge of notifying about occurrence of an event. As shown in [Figure](#page-55-0) [6.20](#page-55-0) the skeleton provides a member of an event wrapper class per each provided event. The event wrapper class on the skeleton/event provider side looks obviously different than on the proxy/event consumer side. On the service provider/skeleton side the service specific event wrapper classes are defined within the namespace event directly beneath the namespace skeleton. Let's have

a deeper look at the event wrapper in case of our example event BrakeEvent:

<sup>5</sup> \* \brief Shortcut for the events data type.

<sup>12</sup> ara::com::SampleAllocateePtr<SampleType> Allocate();

<sup>15</sup> \* the data through the SampleAllocateePtr anymore. <sup>16</sup> \* Implementation of SampleAllocateePtr will be with the

<sup>17</sup> \* semantics of std::unique\_ptr (see types.h)

<sup>14</sup> \* After sending data you loose ownership and can't access

<sup>19</sup> void Send(ara::com::SampleAllocateePtr<SampleType> data);

caller side. The binding implementation will make a copy in the call.

**Figure 6.25: BrakeEvent Class**

The using directive — analogue to the Proxy side — just introduces the common name SampleType for the concrete data type of the event. We provide two different variants of a 'Send' method, which is used to send out new event data. The first one takes a

This variant is straight forward: The event data has been allocated somewhere by the service application developer and is given via reference to the binding implementation of Send(). After the call to send returns, the data might be removed/altered on the

The second variant of 'Send' also has a parameter named 'data', but this is now of a different type ara::com::SampleAllocateePtr<SampleType>. According to our general approach to only provide abstract interfaces and eventually provide a proposed mapping to existing C++ types (see [section](#page-12-1) [5.3\)](#page-12-1) this pointer type, we introduced here, shall behave like a std::unique\_ptr<T>. That roughly means: Only one party can hold the pointer - if the owner wants to give it away, he has to explic-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<sup>7</sup> using SampleType = RadarObjects;

reference to a SampleType.

<sup>9</sup> void Send(const SampleType &data);

<span id="page-64-0"></span>**6.3.5 Events**

<sup>1</sup> class BrakeEvent {

<sup>2</sup> public:

<sup>4</sup> /\*\*

<sup>6</sup> \*/

<sup>13</sup> /\*\*

<sup>18</sup> \*\*/

65 of 90

3

8

10 11

20 <sup>21</sup> };

itly do it via std::move. So what does this mean here? Why do we want to have

To understand the concept, we have to look at the third method within the event wrapper

The event wrapper class provides us here with a method to allocate memory for one sample of event data. It returns a smart pointer ara::com::SampleAllocateePtr<SampleType>, which points to the allocated memory, where we then can write an event data sample to. And this returned smart pointer we can then give into an upcoming call to the second version of 'Send'. So — the obvious question would be — why should I let the binding implementation do the memory allocation for event data, which I want to notify/send to potential

The following 'over-simplified' example makes things clearer: Let's say the event, which we talk about here (of type RadarObjects), could be quite big, i.e. it contains a vector, which can grow very large (say hundreds of kilobytes). In the first variant of 'Send', you would allocate the memory for this event on your own on the heap of your own application process. Then — during the call to the first variant of 'Send' — the binding implementation has to copy this event data from the (private) process heap to a memory location, where it would be accessible for the consumer. If the event data to copy is very large and the frequency of such event occurrences is high, the sheer runtime of the data copying might hurt. The idea of the combination of Allocate() and the second variant to send event data (Send(SampleAllocateePtr<SampleType> data)) is to eventually avoid this copy! A smart binding implementation might implement the Allocate() in a way, that it allocates memory at a location, where writer (service/event provider) and reader (service/event consumer) can both directly access

Such locations, where two parties can both have direct access to, are typically called 'shared memory'. The access to such regions should — for the sake of data consistency — be synchronized between readers and writers. This is the reason, that the Allocate() method returns such a smart pointer with the aspects of single/solely user of the data, which it points to: After the potential writer (service/event provider side) has called Allocate(), he can access/write the data pointed to as long as he hands it over to the second send variant, where he explicitly gives away ownership! This is needed, because after the call, the readers will access the data and need a

<sup>3</sup> // our implementation of RadarService - subclass of RadarServiceSkeleton

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

consumers? The answer simply is: Possibility for optimization of data copies.

std::unique\_ptr<T> semantics here?

<sup>1</sup> ara::com::SampleAllocateePtr<SampleType> Allocate();

class first:

it!

2

5 <sup>6</sup> /\*\*

66 of 90

consistent view of it.

<sup>1</sup> using namespace ara::com;

<sup>4</sup> RadarServiceImpl myRadarService;

<sup>7</sup> \* handler called at occurrence of a BrakeEvent

<sup>8</sup> \*\*/

10

16

19

21 <sup>22</sup> }

<sup>9</sup> void BrakeEventHandler() {

ownership!

*Binding implementer hint*

concepts anyway.

<span id="page-66-0"></span>**6.3.6 Fields**

67 of 90

serialization is not needed.

• serving incoming Get() calls.

• serving incoming Set() calls.

BrakeEvent.Allocate(); <sup>13</sup> // fill the event data ... <sup>14</sup> curSamplePtr->active = true;

<sup>15</sup> fillVector(curSamplePtr->objects);

<sup>17</sup> // Now notify event to consumers ...

<sup>11</sup> // let the binding allocate memory for event data...

<sup>18</sup> myRadarService.BrakeEvent.Send(std::move(curSamplePtr));

On the skeleton side the service implementation is in charge of

• updating and notifying about changes of the value of a field.

<sup>12</sup> SampleAllocateePtr<BrakeEvent::SampleType> curSamplePtr = myRadarService.

<sup>20</sup> // Now any access to data via curSamplePtr would fail - we've given up

<span id="page-66-1"></span>**Figure 6.26: Event Allocate/Send sample**

The idea behind the concept of providing a binding specific 'Allocate' functionality was greatly driven by the 'zero-copy' buzzword. Having a shared memory based IPC transport mechanism the 'zero-copy' axiom might be easily fulfill-able at first glance. The ara::com::SampleAllocateePtr<SampleType> mechanism foresees/assumes a hard synchronization between readers/writers anyway, so the challenge in implementation isn't that big, if the platform provides shared memory

But in reality you have to be aware of serialization needs [\(section](#page-72-1) [7.1\)](#page-72-1), which can ruin any 'zero-copy' attempts, which we did also hint at explicitly in [subsection](#page-73-0) [7.1.1.](#page-73-0) The work-around would be to either rule out serialization needs between ara::com communication partners in an deployment by prescribing compile settings in a way, that exchanged data types are binary compatible or at least to implement some smart checking logic to detect, between which ara::com communication partners in fact

As shown in [Figure](#page-55-0) [6.20](#page-55-0) the skeleton provides a member of a field wrapper class per each provided field. The field wrapper class on the skeleton/field provider side looks ob-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

viously different than on the proxy/field consumer side. On the service provider/skeleton side the service specific field wrapper classes are defined within the namespace fields directly beneath the namespace skeleton. Let's have a deeper look at the

field wrapper in case of our example event UpdateRate:

<sup>7</sup> \* Update equals the send method of the event. This triggers the

<sup>10</sup> \* In case of a configured Getter, this has to be called at least once to

<sup>14</sup> \* Registering a GetHandler is optional. If registered the function is

<sup>16</sup> \* If no Getter is registered ara::com is responsible for responding to

initialization of the Service, before the service is offered.

<sup>22</sup> void RegisterGetHandler(std::function<ara::com::Future<FieldType>()>

<sup>24</sup> \* Registering a SetHandler is mandatory, if the field supports it. <sup>25</sup> \* The handler gets the data the sender requested to be set. It has to

<sup>29</sup> \* The returned value is sent to the requester and is sent via

<sup>26</sup> \* an update of its internal data. The new value of the field should than

<sup>31</sup> void RegisterSetHandler(std::function<ara::com::Future<FieldType>(const

**Figure 6.27: UpdateRate Class**

The using directive — again as in the Event Class and on the Proxy side — just introduces the common name FieldType for the concrete data type of the field. We provide an Update method by which the service implementer can update the current

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

transmission of the notify (if configured) to the

called whenever a get request is received.

<sup>18</sup> \* This is up to the implementer of the service.

<sup>20</sup> \* The get handler shall return a future.

validate the settings and perform

FieldType& data)> setHandler);

notification to all subscribed entities.

be set in the future.

the request using the last value set by update.

<sup>17</sup> \* This implicitly requires at least one call to update after

<sup>1</sup> class UpdateRate {

<sup>4</sup> using FieldType = uint32\_t;

set the initial value.

<sup>12</sup> void Update(const FieldType& data);

<sup>8</sup> \* subscribed clients.

<sup>2</sup> public:

3

5

<sup>6</sup> /\*\*

<sup>9</sup> \*

<sup>11</sup> \*/

<sup>13</sup> /\*\*

<sup>15</sup> \*

<sup>19</sup> \*

<sup>21</sup> \*/

<sup>23</sup> /\*\*

<sup>27</sup> \* <sup>28</sup> \*

<sup>30</sup> \*/

68 of 90

<sup>32</sup> };

getHandler);

value of the field. It is very similar to the simple/first variant of the Send method of the event class: The field data has been allocated somewhere by the service application developer and is given via reference to the binding implementation of Update. After the call to Update returns, the data might be removed/altered on the caller side. The

In case "on-change-notification" is configured for the field, notifications to subscribers of this field will be triggered by the binding implementation in the course of the Update

The RegisterGetHandler method provides the possibility to register a method implementation by the service implementer, which gets then called by the binding implementation on an incoming Get() call from any proxy instance. The RegisterGetHandler method in the generated skeleton does **only** exist in case availability of "field getter" has been configured for the field in the IDL! Registration of such a "GetHandler" is fully optional! Typically there is no need for a service implementer to provide such a handler. The binding implementation always has access to the latest value, which has been set via Update. So any incoming Get() call can be served by the Communication Management implementation standalone. A theoretical reason for a service implementer to still provide a "GetHandler" could be: Calculating the new/current value of a field is costly/time consuming. Therefore the service implementer/field provider wants to defer this process until there is really need for that value (indicated by a getter call). In this case he could calculate the new field value within its "GetHandler" implementation and give it back via the known ara:com promise/future pattern. If you look at the bigger picture, then such a setup with the discussed intention, where the service implementer provides and registers a "GetHandler" will not really make sense, if the field is configured with "on-change-notification", too. In this case, new subscribers will get potentially outdated field values on subscription, since updating of the field value is deferred to the explicit call of a "GetHandler". You also have to keep in mind: In such a setup, with enabled "on-change-notification" together with a registered "GetHandler" the Communication Management implementation will **not** automatically care for, that the value the developer returns from the "GetHandler" will be synchronized with value, which subscribers get via "on-change-notification" event! If the implementation of "GetHandler" does not internally call Update() with the same value, which it will deliver back via ara:com promise, then the field value delivered via "on-change-notification" event will differ from the value returned to the Get() call. I.e. the Communication Management implementation will not automatically/internally call

Bottom line: Using RegisterGetHandler is rather an exotic use case and developers should be aware of the intrinsic effect. Additionally a user provided "GetHandler", which only returns the current value, which has already been updated by the service implementation via Update(), is typically very inefficient! The Communication Management then has to call to user space and to additionally apply field serialization of

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

binding implementation will make a (typically serialized) copy in the call.

call.

69 of 90

<span id="page-68-0"></span>**6.3.6.1 Registering Getters**

Update() with the value the "GetHandler" returned.

the returned value at any incoming Get() call. Both things could be totally "optimzized away" if the developer does not register a "GetHandler" and leaves the handling

Opposed to the RegisterGetHandler the RegisterSetHandler API has to be called by the service implementer in case it exists (i.e. field has been configured with setter support). The reason, that we decided to make the registration of a "GetHandler" mandatory is simple: We expect, that the server implementation will always need to check the validity of a new/updated field values set by any anonymous client. A look at the signature of the "SetHandler" std::function<ara::com::Future<FieldType>(const FieldType& data)> revelas, that the registered handler does get the new value as input argument and is expected to return also a value. The semantic behind this is: In case the "SetHandler" always has to return the effective (eventually replaced/ corrected) value. This allows the service side implementer to validate/overrule the new field value provided by a client. The effective field value returned by the "SetHandler" is implicitly taken over by the Communication Management implementation as if the service implementer had called Update() explicitly with the effective value on its own. That means: An explicit Update() call within the "SetHandler" is superflous as the Communication Management would update the field value with the returned value of

The existence of a registered "SetHandler" is ensured by an ara:com compliant implementation by raising an unchecked excepetion: If a developer calls OfferService() on a skeleton implementation and had not yet registered a "SetHandler" for any of its fields, which have setter enabled, the Communication Management implementatión

Since the most basic guarantee of a field is, that it has a valid value at any time, ara:com has to somehow ensure, that a service implementation providing a field has to provide a value **before** the service (and therefore its field) becomes visible to potential consumers, which — after subscription to the field — expect to get initial value notification event (if field is configured with notification) or a valid value on a Get call (if getter is enabled for the field). An ara:com Communication Management implementation needs therefore behave in the following way: If a developer calls OfferService() on a skeleton implementation and had not yet called Update() on any field,

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

shall throw an unchecked excepetion indicating this programming error.

of Get() calls entirely to the Communication Management implementation.

<span id="page-69-0"></span>**6.3.6.2 Registering Setters**

the "SetHandler" anyways.

which

70 of 90

<span id="page-69-1"></span>**6.3.6.3 Ensuring existence of "SetHandler"**

<span id="page-69-2"></span>**6.3.6.4 Ensuring existence of valid Field values**

• has notification enabled

indicating this programming error.

71 of 90

• or has getter enabled but not yet a "GetHandler" registered

the Communication Management implementation shall throw an unchecked excepetion

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Note: A singleton called Runtime may be needed to collect cross-cutting functionalities. Currently there are no requirements for such functionalities, so this chapter is

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-71-0"></span>**6.4 Runtime**

72 of 90

empty. This might change until the 1st release.

<span id="page-72-0"></span>**7 Appendix**

*Binding implementer hint*

reading this section, too.

<span id="page-72-1"></span>**7.1 Serialization**

This whole section is mainly intended for ara::com binding implementers respectively AP product vendors. So instead of enclosing everything in a box, we state it in a preceding comment. However, ara::com API users are of course welcomed

Serialization (see [\[9\]](#page-5-8)) is the process of transforming certain data structures into a standardized format for exchange between a sender and a (possibly different) receiver. You typically have this notion if you transfer data from one network node to another. When putting data on the wire and reading it back, you have to follow exact, agreed-on rules to be able to correctly interpret the data on the receiver side. For the network communication use case the need for a defined approach to convert an in-process data representation into a wire-format and back is very obvious: The boxes doing the communication might be based on different micro-controllers with different endianness and different data-word sizes (16-bit, 32-bit, 64-bit) and therefore employing totally different alignments. In the AUTOSAR CP serialization typically plays no role for platform internal/node internal communication! Here the internal in-memory data representation can be directly copied from a sender to a receiver. This is possible,

• Alignment of certain data structures is homogeneous among all local SWCs.

The first point is maybe a bit pathological as it is most common, that 'internal' communication generally means communication on a single- or multi-core MCU or even a multi-processor system, where endianness is identical everywhere. Only if we look at a system/node composed of CPUs made of different micro-controller families this assumption may be invalid, but then you are already in the discussion, whether this communication is still 'internal' in the typical sense. The second assumption is valid/acceptable for CP as here a static image for the entire single address space system is built from sources and/or object files, which demands that compiler settings among the different parts of the image are somewhat aligned anyway. The third one is also assured in CP. It is not allowed/possible to model non contiguous data-types, which get

For the AP things look indeed different. Here the loading of executables during runtime, which have been built independently at different times and have been uploaded to an AP ECU at different times, is definitely a supported use case. The chance, that com-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

because three assumptions are made in the typical CP product:

• Data structures exchanged are contiguous in memory.

• Endianness is identical among all local SWCs.

used in inter-SWC communication.

piler settings for different ara::com applications were different regarding alignment decisions is consequently high. Therefore an AP product (more concrete its IPC binding implementation) has to use/support serialization of exchanged event/field/method data. How serialization for AP internal IPC is done (i.e. to what generalized format) is fully up to the AP vendor. Also regarding the 3rd point, the AP is less restrictive. So for example the AP supports exchange of std::vector data-types, which are generally NOT contiguous in-memory (depending on the allocation strategy). So even if the data contained in the vector is compatible with the receiver layout wise, a deep copy (meaning collecting contained elements and their references from various memory regions — see [\[10\]](#page-5-9)) must be done during transfer. Of course the product vendor could apply optimization strategies to get rid of the serialization and de-serialization stages within

• Regarding alignment issues, the most simple one could be to allow the integrator of the system to configure, that alignment for certain communication relations can be considered compatible (because he has the needed knowledge about the

• Another approach common to middleware technology is to verify, whether alignment settings on both sides are equal by exchanging a check-pattern as kind of

• The problem regarding need for deep-copying because of non-contiguous memory allocation could be circumvented by providing vector implementations which

One thing which typically is at the top of the list of performance optimizations in IPC/middleware implementations is the avoidance of unnecessary copies between sender and the receiver of data. So the buzzword 'zero-copy' is widely used to describe this pattern. When we talk about AP, where we have architectural expectations like applications running in separate processes providing memory protection, the typical communication approach needs at least ONE copy of the data from source address space to target address space. Highly optimizing middleware/IPC implementations could even get rid of this single copy step by setting up shared memory regions between communicating ara::com components. If you look at [Figure](#page-66-1) [6.26,](#page-66-1) you see, that we directly encourage such implementation approaches in the API design. But the not so good news is, that if the product vendor does NOT solve the serialization problem, he barely gets benefit from the shared memory approach: If conversions (aka de/serialization) have to be done between communication partners, copying must be done anyhow — so tricky shared memory approaches to aim for 'zero-copy' do not pay.

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

a init-sequence before first ara::com communication call.

a communication path:

involved components).

care for continuity.

<span id="page-73-0"></span>**7.1.1 Zero-Copy implications**

<span id="page-74-0"></span>**7.2 Service Discovery Implementation Strategies**

This whole section is intended for ara::com binding implementers respectively

As laid out in the preceding chapters, ara::com expects the functionality of a service discovery being implemented by the product vendor. As the service discovery functionality is basically defined at the API level (see [section](#page-71-0) [6.4\)](#page-71-0) with the methods for FindService, OfferService and StopOfferService, the protocol and im-

When an AP node (more concretely an AP SWC) offers a service over the network or requires a service from another network node, then service discovery/service registry obviously takes place over the wire. The protocol for service discovery over the wire needs to be completely specified by the used communication protocol. For SOME/IP, this is done in the SOME/IP Service Discovery Protocol Specification [\[11\]](#page-5-10). But if an ara::com application wants to communicate with another ara::com application on the same node within the AP of the same vendor there has to be a local variant of a service discovery available. Here the only difference is, that the protocol implementation

for service discovery taking place locally is totally up to the AP product vendor.

From an abstract perspective a AP product vendor could choose between two approaches: The first one is a centralist approach, where the vendor decides to have one

• maintains a registry of all service instances together with their location informa-

• serves all FindService, OfferService and StopOfferService requests from local ara::com applications, thereby either updating the registry (OfferService, StopOfferService) or querying the registry ( FindSer-

• serves all SOME/IP SD messages from the network either updating its registry (SOME/IP Offer Service received) or querying the registry (SOME/IP Find

• propagates local updates to its registry to the network by sending out SOME/IP

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

*Binding implementer hint*

AP product vendors.

plementation details are partially open.

<span id="page-74-1"></span>**7.2.1 Central vs Distributed approach**

central entity (f.i. a demon process), which:

The following figure roughly sketches this approach.

tion

vice)

75 of 90

Service received)

SD messages.

Service Provider or Consumer APP

> Service Provider or Consumer APP

ECU with AP/CP product

Service Provider or Consumer APP

Service Provider or Consumer APP

ECU with AP/CP product

Service Provider or Consumer APP

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

ara::com App ara::com App ara::com App

ECU with AP product from vendor V1

Middleware Impl.

Impl. Service

the node — this bridge also holds a local registry.

76 of 90

Service discovery

Middleware Impl.

Middleware

ara::com App Switch

Service discovery

Registry/ Discovery

Middleware Impl.

Service discovery

SOME/IP Service discovery

**Figure 7.1: Centralized discovery approach**

A slightly different — more distributed — approach would be, to distribute the service registry information (availability and location information) among the ara::com applications within the node. So for the node local communication use case no prominent discovery demon would be needed. That could be technically reached by having a broadcast-like communication. That means any service offering and finding is propagated to all local ara::com applications, so that each application has a local (in process) view of the service registry. There might be a benefit with this approach as local communication might be more flexible/stable as it is not dependent from a single registry demon. However, for the service discovery communication to/from the network a single responsible instance is needed anyhow. Here the distributed approach is not feasible as SOME/IP SD requires a fixed/defined set of ports, which just can be provided (in typical operating systems / with typical network stacks) by a single application process. At the end we also do have a singleton/central instance, with the slight difference, that it is responsible for taking the role as a service discovery protocol bridge between node local discovery protocol and network SOME/IP SD protocol. On top of that — since registry is duplicated/distributed among all ara::com applications within

— AUTOSAR CONFIDENTIAL —

Service Provider or Consumer APP

> Service Provider or Consumer APP

ECU with AP/CP product

Service Provider or Consumer APP

Service Provider or Consumer APP

ECU with AP/CP product

Service Provider or Consumer APP

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

ara::com App ara::com App ara::com App

ECU with AP product from vendor V1

Middleware Impl. with SD

Service discovery

Middleware Impl. with SD

Middleware Impl. with SD

77 of 90

ara::com App Switch

Service discovery

Discovery Bridge

Middleware Impl. with SD

Service discovery

SOME/IP Service discovery

**Figure 7.2: Distributed discovery approach**

— AUTOSAR CONFIDENTIAL —

<span id="page-77-0"></span>**7.3 Multi-Binding implications**

<span id="page-77-1"></span>**7.3.1 Simple Multi-Binding use case**

anisms because of deployment decisions.

reasons for that:

cess/address space).

78 of 90

As shortly discussed in [subsection](#page-23-0) [6.2.1](#page-23-0) Multi-Binding describes the solution to support setups, where the technical transport/connection between different instances of a certain proxy class/skeleton class are different. There might be various technical

• proxy class uses different transport/IPC to communicate with different skeleton instances. Reason: Different service instances support different transport mech-

• symmetrically it may also be the case, that different proxy instances for the same skeleton instance uses different transport/IPC to communicate with this instance: The skeleton instance supports multiple transport mechanisms to get contacted.

The following figure depicts an obvious and/or rather simple case. In this example, which only deals with node local (inside one AP product/ECU) communication between service consumers (proxy) and service providers (skeleton), there are two instances of the same proxy class on the service consumer side. You see in the picture, that the service consumer application has triggered a 'FindService' first, which returned two handles for two different service instances of the searched service type. The service consumer application has instantiated a proxy instance for each of those handles. Now in this example the instance 1 of the service is located inside the same adaptive application (same process/address space) as the service consumer (proxy instance 1), while the service instance 2 is located in a different adaptive application (different pro-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

ara::com App

Client Implementation Service Proxy

ECU with AP product

FindService(ServiceType, AnyInstance)

returns Handle1, Handle2

79 of 90

Service Skeleton

Service Implementation ara::com App

**Instance1 Instance2**

**Figure 7.3: Simple Multi-Binding intra AP example**

The line symbolizing the transport layer between proxies and skeletons are colored differently in this picture: The instance of the proxy class for instance 1 has a red colored transport layer (binding implementation), while the transport layer for instance 2 is colored blue. They are colored differently because the used technology will be different already on the level of the proxy implementation. At least if you expect that the AP product vendor (in the role as IPC binding implementer) strives for a well performing product! The communication between proxy instance 1 and the service instance 1 (red) should in this case be optimized to a plain method call, since proxy instance and skeleton instance 1 are contained in ONE process. The communication between proxy instance 2 and the service instance 2 (blue) is a real IPC. So the actions taken here are of much higher costs involving most likely a variety of syscalls/kernel context switches to transfer calls/data from process of service consumer application to service application (typically using basic technologies like pipes, sockets or shared mem with some signaling on top for control). So from the service consumer side application developer it is totally transparent: From the vendors ProxyClass::FindService implementation he gets two opaque handles for the two service instances, from which he creates two instances of the same proxy class. But 'by magic' both proxies behave totally different in the way, they contact their respective service instances. So — somehow there must be some information contained inside this handle, from which the proxy class instance knows which technical transport to choose. Although this use case looks simple at the first look it isn't on the second ... The question is: *Who*

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Service Registry/ Discovery

Service Skeleton

Service Implementation

writes *When* into the handle, that the proxy instance created from it shall use a direct method/function call instead of a more complex IPC mechanism or vice versa? At the point in time when instance 1 of the service does register itself via Skeleton-Class::OfferService at the registry/service discovery, this can not be decided! Since it depends on the service consumer which uses it later on. So most likely the SkeletonClass::OfferService implementation of the AP vendor takes the needed information from the argument (skeleton generated by the AP vendor) and notifies via AP vendor specific IPC the registry/service discovery implementation of the AP vendor. The many 'AP vendor' in the preceding sentence were intentional. Just showing, that all those mechanisms going on here are not standardized and can therefore deliberately designed and optimized by the AP vendors. However, the basic steps will remain. So what typically will be communicated from the service instance side to the registry/discovery in the course of SkeletonClass::OfferService is the technical addressing information, how the instance could be reached via the AP products local IPC implementation. Normally there will be only ONE IPC-mechanism used inside one AP product/AP node! If the product vendor already has implemented a highly optimized/efficient local IPC implementation between adaptive applications, which will then be generally used. So — in our example let's say the underlying IPC-mechanism is unix domain sockets — the skeleton instance 1 would get/create some file descriptor to which its socket endpoint is connected and would communicate this descriptor to the registry/service discovery during SkeletonClass::OfferService. Same goes for the skeleton instance 2, just the descriptor is different. When later on the service consumer application part does a ProxyClass::FindService, the registry will send the addressing information for both service instances to the service consumer, where

So in this example obviously the handles look exactly the same — with the small difference, that the contained filedescriptor values would be different as they reference distinctive unix domain sockets. So in this case it somehow has to be detected inside the proxy for instance 1, that there is the possibility to optimize for direct method/function calls. One possible trivial trick could be, that inside the addressing information, which skeleton instance 1 gives to the registry/discovery, also the ID of the process (pid) is contained; either explicitly or by including it into the socket descriptor filename. So the service consumer side proxy instance 1 could simply check, whether the PID inside the handle denotes the same process as itself and could then use the optimized path. By the way: Detection of process local optimization potential is a triviality, which almost every existing middleware implementation does today — so no further need to

Now, if we step back, we have to realize, that our simple example here does NOT fully reflect what Multi-Binding means. It does indeed describe the case, where two instances of the same proxy class use different transport layers to contact the service instance, but as the example shows, this is NOT reflected in the handles denoting the different instances, but is simply an optimization! In our concrete example, the service consumer using the proxy instance 1 to communicate with the service instance 1 could have used also the Unix domain socket transport like the proxy instance 2 without any functional losings — only from a non-functional performance viewpoint it would

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

they are visible as two opaque handles.

stress this topic.

Service Provider APP

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Service Skeleton

Service Implementation

be obviously bad. Nonetheless this simple scenario was worth being mentioned here as it is a real-world scenario, which is very likely to happen in many deployments and

After we have seen a special variant of Multi-Binding in the preceding section, we now look at a variant, which can also be considered as being a real-world case. Let's suppose, we have have a setup quite similar to the one of the preceding chapter. The only difference is now, that the instance 2 of the service is located on a different ECU attached to the same Ethernet network as our ECU with the AP product, where the service consumer (with its proxies for instance 1 and 2) resides. As the standard protocol on Ethernet for AP is SOME/IP, it is expected, that the communication between both ECUs is based on SOME/IP. For our concrete example this means, that proxy 1 talks to service 1 via unix domain sockets (which might be optimized for process local communication to direct method calls, if the AP vendor/IPC implementer did his homework), while the proxy 2 talks to service 2 via network sockets in a SOME/IP

*Before someone cries out, that this is not true for the typical SOME/IP deployment, because there adaptive SWCs will not directly open network socket connections to remote nodes: We will cover this in more detail here (* [subsection](#page-81-0) [7.3.3](#page-81-0)*), but for now suppose, that this is a realistic scenario. (For other network protocols it might indeed*

**Instance1 Instance2**

**Figure 7.4: Multi-Binding local and network example**

— AUTOSAR CONFIDENTIAL —

Switch

SOME/IP

therefore must be well supported!

compliant message format.

ara::com App

Client Implementation Service Proxy

ECU with AP product

FindService(ServiceType, AnyInstance) returns Handle1, Handle2

Service Skeleton

> Service Registry/ Discovery

Service Implementation

*be realistic)*

81 of 90

<span id="page-80-0"></span>**7.3.2 Local/Network Multi-Binding use case**

So in this scenario the registry/service discovery demon on our AP ECU has seen a service offer of instance 2 and this offer contained the addressing information on IP network endpoint basis. Regarding the service offer of the instance 1 nothing changed: This offer is still connected with some Unix domain socket name, which is essentially a filename. In this example the two handles for instance 1 and 2 returned from ProxyClass::FindService internally look very different: Handle of instance 1 contains the information, that it is a Unix domain socket and a name, while handle 2 contains the information, that it is a network socket and an IP address and port number. So in contrast to our first example [\(subsection](#page-77-1) [7.3.1\)](#page-77-1) here we do really have a full blown Multi-Binding, where our proxy class ctor instantiates/creates two completely different transport mechanisms from handle 1 and handle 2! How this dynamic decision, which transport mechanism to use, made during call of the ctor, is technically solved is — again — up to the middleware implementer: The generated proxy class implementation could already contain any supported mechanism and the information contained in the handle is just used to switch between different behavior or the needed transport functionality aka binding could be loaded during runtime after a certain need is

In the previous section we briefly mentioned, that in a typical deployment scenario with SOME/IP as network protocol, it is highly unlikely that an adaptive SWC (i.e. the language and network binding which runs in its context) opens socket connections itself to communicate with a remote service. Why is it unlikely? Because SOME/IP was explicitly designed to use as few ports as possible. The reason for that requirement comes from low power/low resources embedded ECUs: Managing a huge amount of IP sockets in parallel means huge costs in terms of memory (and runtime) resources. So somehow our AUTOSAR CP siblings which will be main communication partner in an inside vehicle network demand this approach, which is uncommon, compared to

Typically this requirement leads to an architecture, where the entire SOME/IP traffic of an ECU / network endpoint is routed through one IP port! That means SOME/IP messages originating from/dispatched to many different local applications (service providers or service consumers) are (de)multiplexed to/from one socket connection. In Classic AUTOSAR (CP) this is a straight forward concept, since there is already a shared communication stack through which the entire communication flows. The multiplexing of different upper layer PDUs through one socket is core functionality integrated in CPs SoAd basic software module. For a typical POSIX compatible OS with POSIX socket API, multiplexing SOME/IP communication of many applications to/from one port means the introduction of a separate/central (demon) process, which manages the corresponding port. The task of this process is to bridge between SOME/IP

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

detected from the given handle via shared library mechanisms.

network communication and local communication and vice versa.

<span id="page-81-0"></span>**7.3.3 Typical SOME/IP Multi-Binding use case**

non-automotive IT usage pattern for ports.

ara::com App

**Instance1 Instance2**

Switch

SOME/IP

**Figure 7.5: SOME/IP Bridge**

In the above figure you see, that the service proxy within our ara::com enabled application communicates through (green line) a SOME/IP Bridge with the remote service

• we intentionally colored the part of the communication route from app to bridge (green) differently than the part from the bridge to the service instance 2 (blue).

• we intentionally drew a box around the function block service discovery and

The reason for coloring first part of the route differently from the second one is simple: Both parts use a different transport mechanism. While the first one (green) between the proxy and the bridge uses a fully vendor specific implementation, the second one (blue) has to comply with the SOME/IP specification. 'Fully vendor specific' here means, that the vendor not only decides which technology he uses (pipes, sockets, shared mem, ...), but also which serialization format (see [section](#page-72-1) [7.1\)](#page-72-1) he employs on that path. Here we obviously dive into the realm of optimizations: In an optimized AP product, the vendor would not apply a different (proprietary) serialization format for the path denoted with the green line. Otherwise it would lead to an inefficient runtime behavior. First the proxy within the service consumer app would employ a proprietary serialization of the data before transferring it to the bridge node and then the bridge would have to de-serialize and re-serialize it to SOME/IP serialization format! So even if the AP product vendor has a much more efficient/refined serialization approach for local communication, using it here does not pay, since then the bridge is not able to simply copy the data through between internal and external side. The result is, that for our example scenario we eventually do have a Multi-Binding setup. So even if the technical transport (pipes, unix domain sockets, shared mem, ...) for communication to

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Service Skeleton

Service Implementation

ara::com App

Client Implementation Service Proxy

SOME/IP bridge.

83 of 90

ECU with AP product

Service Skeleton

Service Registry/ Discovery

instance 2. Two points which may pop out in this figure:

SOME/IP Bridge

Service Implementation

other local ara::com applications and to the bridge node is the same, the serialization

Regarding the second noticeable point in the figure: We drew a box around the service discovery and SOME/IP bridge functionality since in product implementations it is very likely, that it is integrated into one component/running within one (demon) process. Both functionalities are highly related: The discovery/registry part also consists of parts local to the ECU (receiving local registrations/offers and serving local Find-Service requests) and network related functions (SOME/IP service discovery based offers/finds) , where the registry has to arbitrate. This arbitration in its core is also a

Throughout this document we paid attention to explain ara::com API ideas and mechanisms **without** relating to the concrete/specific AP meta-model (the manifest parts of it), which is the basis to formally describe the [SI](#page-9-1) signature (and partially the behavior) from which the ara::com API artifacts like ProxyClass and Skeleton-Class and datatypes used in the communication are generated/created. In chapter [Figure](#page-15-0) [6.1](#page-15-0) we even introduced an oversimplified/synthetic IDL, just to shield the reader from complexities of the real meta-model/IDL, which wouln't have added any value at

This chapter shall by no means serve as a thorough explanation of the AUTOSAR meta-model, which is fully described in its own document, but it shall shed some light on the relation between ara::com and the meta-model parts described in [\[6\]](#page-5-5). So bear in mind, that the following parts are still somewhat high level and try to give a

The most important meta-model element from the ara::com perspective is the ServiceInterface. Most important, because it defines everything signaturewise of an ara::com proxy or skeleton. The ServiceInterface describes the methods, fields and the methods a service interface consists of and how the signatures of those elements (arguments and data types) look like. So the [Figure](#page-15-0) [6.1](#page-15-0) is basically a simplification of meta-model ServiceInterface and the real meta-model datatype system.

The relationship between the meta-model element ServiceInterface and ara::com is therefore clear: ara::com proxy and skeleton classes get generated

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

<span id="page-83-0"></span>**7.4 ara::com and AUTOSAR meta-model relationship**

part of the binding differs.

bridging functionality.

that point.

basic understanding of the relationship.

<span id="page-83-1"></span>**7.4.1 Service Interface**

from ServiceInterface.

<span id="page-84-0"></span>**7.4.2 Software Component**

wareComponentType.

Implementation of SoftwareComponentType A

SoftwareComponentType A

RadarService Proxy instance

implementation.

meta

Implementation level

85 of 90

model level

With software components, the AUTOSAR methodology defines a higher order element than just interfaces. The idea of a software component is to describe a reusable part of software with well defined interfaces. For this the AUTOSAR manifest specification defines a model element SoftwareComponentType, which is an abstract element with several concrete subtypes, of which the subtype AdaptiveApplicationSwComponentType is the most important one for Adaptive Application software developers. A SoftwareComponentType model element is realized by C++ code. Which service interfaces such a component "provides to" or "requires from" the outside is expressed by ports. Ports are typed by ServiceInterfaces. P-ports express that the ServiceInterface, which types the port, is provided, while R-ports express, that the ServiceInterface, which types the port, is required by the Soft-

The figure [Figure](#page-84-1) [7.6](#page-84-1) gives a coarse idea, how the model view relates to the code

Service Interface **RadarService**

is of type is of type

<span id="page-84-1"></span>InstanceId: radarservice InstanceId: Radar

**Figure 7.6: meta-model to Implementation**

For both of the different SoftwareComponentTypes A and B from the example in the upper part (meta-model level) a concrete implementation exists on implementation level (lower part in the figure). The realization/implementation of R-Port of SoftwareComponentType A is based on an instance of ara::com proxy class on imple-

— AUTOSAR CONFIDENTIAL —

RadarService Skeleton Class

RadarService Proxy Class

generated from

R-Port

Name: radarservice

Implementation of SoftwareComponentType B

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

SoftwareComponentType B

RadarService Skeleton instance

P-Port

Name: Radar

generated from

> Implementation of SoftwareComponentType B

RadarService Skeleton instance

Instance of

Composite Component

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

A

B

mentation level, while the P-Port implementation of SoftwareComponentType B is using an instance of ara::com skeleton class. Proxy and skeleton class are generated from the service interface definition ServiceInterface, which is referenced by the corresponding ports. In this example it is the ServiceInterface "RadarService",

Such a code fragment, which realizes a SoftwareComponentType can obviously be re-used. On C++ implementation level an implementation of an AdaptiveApplicationSwComponentType typically boils down to one or several C++ classes. So re-use simply means instantiating this class/those classes in different contexts multiple

• Implicit multiple instantiation by starting/running the same executable multiple

InstanceId: radarservice InstanceId: Radar

B

which we already use throughout the document.

times.

Implementation level

86 of 90

Implementation of SoftwareComponentType A

A

times. Here we can basically distinguish the following cases:

The first case still belongs to the realm of "implementation level".

RadarService Proxy instance

B

Instance of

• Explicit multiple instantiation of the C++ class(es) within Code.

A

Executable 1 Executable 2

**Figure 7.7: Multiple Instantiation in Implementation Contexts**

The figure above shows an arbitrary example, where the implementations of A and B are instantiated in different contexts. On the lower left side there is an Executable 1, which directly uses two instances of As impl and one instance of Bs impl. Opposed to that, the right side shows an Executable 2, which "directly" (i.e. on its top most level) uses one instance of Bs impl and an instance of a composite software component, which itself "in its body" again instantiates one instance of As and Bs impl. Note: This natural implementation concept of composing software components from other compo-

— AUTOSAR CONFIDENTIAL —

nents to a bigger/composite artefact is fully reflected in the AUTOSAR meta-model in the form of a CompositionSwComponentType, which itself is a SoftwareComponentType and allows arbitrary recursive nesting/compositing of software components.

The second case on the other hand belongs to the realm of "deployment level" and

Deployable software units within AP are so called Adaptive Applications (the corresponding meta-model element is AdaptiveAutosarApplication). Such an Adaptive Application consists of 1..n executeables, which are in turn built up by instantiating CompositionSwComponentType (with arbitrary nesting) as described in the previous chapter. Typically integrators then decide, which Adaptive Applications in the form of its 1..n executables they start at all and how many times they start a certain Adaptive Application/its associated executables. That means for those kind of implicit instantiation no specific code has to be written! Integrators rather have to deal with machine configuration, to configure how many times Applications get started. A started Adaptive Application then turns into 1..n processes (depending on the number of executables it

shall be clarified in the following sub-chapter.

<span id="page-86-0"></span>**7.4.3 Adaptive Application/Executables and Processes**

is made of). We call this then the "deployment level".

B

A

Executable1 Executable 2

A

Composite Component

B

Process 2 Process 3

**Figure 7.8: Instantiation of Addaptive Applications in Deployment**

The figure above shows a simple example, where we have two Adaptive Applications, where each of those exactly consists of one executable. Adaptive Application 1 with Executable 1 is deployed twice, leading to Process 1 and Process 2 after executable start, where Application 2, which consists of Executable 2 is deployed once leading to

— AUTOSAR CONFIDENTIAL —

B

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

A

Process 1

Implementation level

Deployment

 level

87 of 90

Process 3 after start.

<span id="page-87-0"></span>**7.4.4 Usage of meta-model identifiers within ara::com based application code**

The explanations of meta-model/ara::com relation up to this point should help to understand the structure of abstract instance identifiers used in ResolveInstanceIdentifiers described in [Figure](#page-19-0) [6.6.](#page-19-0) As described in the previous chapter and depicted in [Figure](#page-84-1) [7.6](#page-84-1) the abstract identifiers relate in a certain way to the corresponding port in the model of the SoftwareComponentType. If you followed the previous chapters the **port name** of the model alone isn't sufficient to clearly identify it in its final instantiation, where the same component implementation might be instantiated multiple times in the code and then eventually started multiple times in different processes. Instance IDs obviously have to be assigned to objects, which finally have a

Composite Component

Comp\_Inst\_1

**Figure 7.9: InstanceIds in Deployment**

The figure above outlines the "problem" with a simple example. Within Executable 2 there are three instantiations of SoftwareComponentType B implementation in different contexts (nesting levels). All instances do provide a specific instance of SI RadarService. The integrator, who applies the Service Instance Manifest for Process 2 has to do the technical mapping on ara::com level. I.e. he has to decide, which technical transport binding is to be used in each of the B instantiations and subsequently also, which technical transport binding specific instance ID. In our example, the integrator wants to provide the SI RadarService via SOME/IP binding and an SOME/IP specific instance ID "1" in the context of the B instantiation, which is nested inside the composite component on the right side, while he decides to provide the SI RadarService via local IPC (Unix domain socket) binding and a Unix domain socket specific instance ID "/tmp/Radar/3" and "/tmp/Radar/4" in the context of the B instanti-

— AUTOSAR CONFIDENTIAL —

B InstanceId: Radar

Radar -> SOME/IP InstanceId 1

Radar -> UnixDomainSocket /tmp/Radar/3 Radar -> UnixDomainSocket /tmp/Radar/4

Process specific Service Instance Manifest

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

distinct identity in an deployment.

InstanceId: Radar

Executable 2

B A

B

B\_Inst\_1 B\_Inst\_2 B\_Inst\_1

InstanceId: Radar

Process 2

Implementation level

Deployment

88 of 90

 level

ations on the left side, which are not nested (they are instantiated at "top-level" of the executable). Here it gets obvious, that within the Service Instance Manifest, which allows to specify the mapping of port instantiations within a Process to technical bindings and their concrete instance IDs, the sole usage of the **port name** from the model isn't sufficient to differentiate. To get unique identifiers within an executable (and therefore a process), the nature of nested instantiation and re-use of SoftwareComponentTypes has to be considered. Every time a SoftwareComponentType gets instantiated, its instantiation gets a unique name within its instantiation context. This concept applies to both: C++ implementation level and AUTOSAR meta-model level! In our concrete

• B instantiations on top level get unique names on their level: "B\_Inst\_1" and

• B instantiation within the Composite Component Type gets unique name on this

• Composite Component instantiation on top level gets unique name on its level:

• From the perspective of the executable/process, we therefore have unique iden-

For an Adaptive Software Component developer this then means in a nutshell:

skeleton (P-port side from model perspective), it shall look like:

handed over a stringified <context identifier>, which you

If you construct an abstract identifier to be transormed via ResolveInstanceIdentifiers() into an ara::com::InstanceIdentifier for usage with FindService() (R-port side from model perspective) or as [ctor](#page-9-2) parameter for a

Port name is to be taken from the model, which describes the AdaptiveApplicationSwComponentType to be developed. Since you are not necessarily the person who decides where and how often your component gets deployed, you should foresee, that your AdaptiveApplicationSwComponentType implementation can be

• either use directly, when constructing ara::com::InstanceIdentifier to

• "hand over" to other AdaptiveApplicationSwComponentType implementations, which you instantiate from your own AdaptiveApplicationSwCompo-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

instantiate proxies/skeleton, which reflect your own component ports.

nentType implementation (that is creating a new nesting level)

example this means:

"B\_Inst\_2"

level: "B\_Inst\_1"

"Comp\_Inst\_1"

**–** "B\_Inst\_1"

**–** "B\_Inst\_2"

89 of 90

tifiers for all instances of B:

**–** "Comp\_Inst\_1::B\_Inst\_1"

<context identifier>::<port name>

**Note**: Since AUTOSAR AP does **not** prescribe, how the component model on metamodel level shall be translated to (C++) implementation level, component instantiation (nesting of components) and "handing over" of the <context identifier> is up to the implementer! It might be a "natural" solution, to solve this by a <context identifier> ctor parameter for multi instantiable AdaptiveApplicationSwCompo-

— AUTOSAR CONFIDENTIAL —

Document ID 846: AUTOSAR\_EXP\_ARAComAPI

Semantic Gaps between Meta-Model terminology and ara::com

nentTypes.