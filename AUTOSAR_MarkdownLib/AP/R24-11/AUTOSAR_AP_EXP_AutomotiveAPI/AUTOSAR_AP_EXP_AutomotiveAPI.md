**Document Title** Explanation of Automotive API

**Document Change History**

1 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1121

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-5-0) 6

[3 Related Documentation](#page-7-0) 8

[4 Solution Strategy](#page-8-0) 9

[5 Use Cases](#page-15-0) 16

[6 Deployment Scenarios](#page-19-0) 20

[7 Security](#page-23-0) 24

3 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

[6.1 Cloud Server requesting VSS data](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20 [6.2 Multiple Automotive API Gateways in a Vehicle](#page-20-0) . . . . . . . . . . . . . . 21 [6.3 In-vehicle application \(non-AUTOSAR platform\) requesting VSS data](#page-21-0) . . 22 [6.4 Cascaded VISS Servers](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[5.1 Remote clients](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 In-vehicle clients](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.3 Interfacing data providers/consumers components](#page-17-0) . . . . . . . . . . . . 18 [5.4 Time criticality](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[2.1 Acronyms and abbreviations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Definition of terms](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8

[4.1 Introduction](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 VSS: The Common Vehicle Data Model](#page-8-2) . . . . . . . . . . . . . . . . . . 9 [4.3 VISS: The Communication Protocol](#page-9-0) . . . . . . . . . . . . . . . . . . . . . 10 [4.4 Components Overview](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.4.1 Introduction](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.4.2 Automotive API Gateway](#page-10-2) . . . . . . . . . . . . . . . . . . . . . 11 [4.4.3 Definition of the VSS Derived Service Interfaces](#page-11-0) . . . . . . . . 12 [4.4.4 The Service Interfaces of the Gateway](#page-11-1) . . . . . . . . . . . . . . 12 [4.4.4.1 Data Exists in Identical Format](#page-12-0) . . . . . . . . . . . . . 13 [4.4.4.2 Data Exists in Compatible Format](#page-12-1) . . . . . . . . . . . . 13 [4.4.4.3 Data Exists in Incompatible Format](#page-13-0) . . . . . . . . . . . 14 [4.4.4.4 Data Exists in Classic Platform](#page-14-0) . . . . . . . . . . . . . 15

[1.1 Background](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Objective](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.3 Definition of the Automotive API](#page-3-3) . . . . . . . . . . . . . . . . . . . . . . . 4

**Contents**

The lifecycles of the Intelligent and Connected Vehicles depend on the ability of diagnosing the vehicle and its functions remotely and updating its software modules to keep the vehicle roadworthy, safe and secure. Vehicle manufacturers also provide the access to vehicle data and functions through their proprietary APIs to selected service

At the same time the users, the customers have adopted a new way of interacting with their connected devices, their digitalized life. This interaction is through applications in their smart devices using cloud services to access and control the connected devices to satisfy the desire for individually configured information, entertainment and comfort. This is increasingly the default user experience standard also for the vehicle customers

The AUTOSAR standard is well equipped for connected software components and automotive applications within the vehicle in the vehicle internal E/E architecture. AU-TOSAR standard also supports the updateability of the vehicle software. Today there is not yet support in the standard for safely and securely exposing the data and functions produced by the AUTOSAR applications to non-AUTOSAR clients, whether on-board or outside of the vehicle system boundaries. The Automotive API is to provide this

The objective of the Automotive API is to establish a standardized access to read and write vehicle data from both on-board and vehicle external applications (e.g., a cloud server), while simultaneously letting the data and services have their project-, [OEM](#page-5-2)specific definitions and representations in the in-vehicle network. Crucially, the new interface is intended to be useable by individuals and organizations that are not members of AUTOSAR. This approach will contribute to the connected vehicle ecosystem, driving innovation, further development and compatibility across all vehicles and appli-

The Automotive API is an interface that allows data-centric communication with the vehicle. It defines how other systems can access selected vehicle data securely and independently of the in-vehicle representation using a standardized interface across vehicle types and manufacturers. The Functional Cluster that enables this communication is the [Automotive API Gateway](#page-6-1). It represents all the required Adaptive

4 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-1"></span>**1.1 Background**

of the IoT era.

support in the standard.

cations using the new interface.

<span id="page-3-3"></span>**1.3 Definition of the Automotive API**

<span id="page-3-2"></span>**1.2 Objective**

providers and to the authorities for sovereign tasks.

Platform functionality for the Automotive API. It is introduced to the Adaptive Platform

**Figure 1.1: Automotive API Gateway as a new Vehicle Service Functional Cluster in the**

5 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

**Adaptive Platform architecture.**

as a new functional cluster in the Vehicle Service Functional Clusters group.

<span id="page-5-0"></span>**2 Definition of terms and acronyms**

<span id="page-5-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-5-16"></span>ASP Automotive Service Provider

<span id="page-5-12"></span>ECF External Concept Framework

<span id="page-5-2"></span>OEM Original Equipment Manufacturer

<span id="page-5-14"></span>SWC Software Component

<span id="page-5-15"></span>IoT Internet of things

<span id="page-5-6"></span>COVESA The Connected Vehicle Systems Alliance

of the Automotive API.

The glossary below includes acronyms and abbreviations relevant to the explanation

<span id="page-5-13"></span>ara::com C++ namespace of the AUTOSAR Adaptive Platform functional cluster

<span id="page-5-4"></span>ARXML Autosar Extensible Markup Language File; Modeling format for AUTOSAR

<span id="page-5-20"></span>DDS Data Distribution Service, a middleware protocol and API standard from the Object Management Group (OMG)

<span id="page-5-9"></span>HTTP Hypertext Transfer Protocol, an application layer protocol in the Internet protocol

<span id="page-5-18"></span><span id="page-5-17"></span>IPsec Internet Protocol security, end-to-end security scheme within third layer of Open Systems Interconnection (OSI) model MACsec Media Access Control security, a common reference to network security standard

<span id="page-5-7"></span>MPL The Mozilla Public License, a free and open-source weak copyleft license for

<span id="page-5-10"></span>MQTT MQ Telemetry Transport, a lightweight, publish-subscribe, machine to machine

<span id="page-5-8"></span>W3C World Wide Web Consortium, the main international standards organization for

version 2 of VISS as defined in [\[3\]](#page-7-4) and [\[4\]](#page-7-5).

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

6 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

<span id="page-5-3"></span>VISS The Vehicle Information Service Specification; This document refers to the

<span id="page-5-11"></span>TLS Transport Layer Security, a cryptographic protocol designed to provide

the World Wide Web

IEEE 802.1AE

<span id="page-5-19"></span>SecOC Security On-board Communication, for details check [\[2\]](#page-7-3)

<span id="page-5-5"></span>VSS Vehicle Signal Specification as defined in [\[5\]](#page-7-6)

Communication Management that abstracts communication within the Adaptive

Platform. It is also used as a shorthand for the functional cluster. [\[1\]](#page-7-2)

suite model for distributed, collaborative, hypermedia information systems

most Mozilla Foundation software such as Firefox and Thunderbird. The MPL license is developed and maintained by Mozilla, as an effort to reconsile the

concerns of both open-source and proprietary developers.

communications security over a computer network.

network protocol for message queue/message queuing service

<span id="page-6-0"></span>**2.2 Definition of terms**

**Terms: Description:**

<span id="page-6-2"></span><span id="page-6-1"></span>Automotive API Gateway The functional cluster that offers the Automotive API and can thus connect [VISS](#page-5-3) clients to vehicle internal data. PassThroughSwConnector See clause 4.3.1 in [\[6\]](#page-7-7). May check also [\[7\]](#page-7-8) for further details in context of

**Table 2.2: Definition of terms in the scope of this Document**

7 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

Adaptive Platform.

<span id="page-7-0"></span>**3 Related Documentation**

AUTOSAR\_AP\_EXP\_ARAComAPI

AUTOSAR\_FO\_PRS\_SecOcProtocol

[download/v2.0/VISSv2\\\_Transport.pdf](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Transport.pdf)

[download/v2.0/VISSv2\\\_Core.pdf](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Core.pdf)

<span id="page-7-4"></span>[3] Vehicle Information Service Specification - Core

<span id="page-7-5"></span>[4] Vehicle Information Service Specification - Transport

[https://covesa.github.io/vehicle\\\_signal\\\_specification/](https://covesa.github.io/vehicle_signal_specification/)

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_AP\_TPS\_ManifestSpecification

Part 3: Upstream process to develop services

<span id="page-7-9"></span>[8] Technical Report on VSS Representation AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-7-2"></span>[1] Explanation of ara::com API

<span id="page-7-6"></span>[5] Vehicle Signal Specification

<span id="page-7-8"></span>[7] Specification of Manifest

<https://www.iso.org>

<span id="page-7-7"></span>[6] Software Component Template

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-3"></span>[2] Specification of Secure Onboard Communication Protocol

[https://github.com/COVESA/vehicle-information-service-specification/releases/](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Core.pdf)

[https://github.com/COVESA/vehicle-information-service-specification/releases/](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Transport.pdf)

<span id="page-7-10"></span>[9] ISO/TS 20077-3:2024 – Road vehicles – Extended vehicle (ExVe) methodology –

8 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

<span id="page-8-0"></span>**4 Solution Strategy**

to all sorts of currently existing sources of data.

<span id="page-8-2"></span>**4.2 VSS: The Common Vehicle Data Model**

[COVESA](#page-5-6) plays a central role by providing this common ground.

This Chapter explains how the vehicle data is described in a standardized, manufacturer- and vehicle-independent way. Then, using this description, it is defined how a user can communicate with the vehicle using the Automotive API to access the

This chapter also gives an introduction to translating incoming requests to Adaptive Platform internal representations, meaning a set of [ARXML](#page-5-4) Service Interface definitions. The definitions are used to describe how to access the required data within the vehicle. Implementors are free to choose how and where the required information is accessed and possibly converted or processed. Such flexibility allows implementors to connect

Finally, this chapter also describes how the connection from incoming requests to in-

The vehicle data model defines syntax and semantics for the data that is accessible through the Automotive API. This model needs to be a common one, to allow unified interaction with the Automotive API across vehicles and manufacturers regardless of the internal representation of the data. The Vehicle Signal Specification ([VSS](#page-5-5)) was chosen as the common vehicle data model. [VSS](#page-5-5) is an initiative by [COVESA](#page-5-6) ([https:](https://covesa.global/) [//covesa.global/](https://covesa.global/)) and licensed under [MPL](#page-5-7)-2.0. It defines a syntax that is used to describe individual signals in a structured way. Using this syntax, a standardized catalog of signals is created within [VSS](#page-5-5). This [VSS](#page-5-5) standard catalog is used as the common vehicle data model for the Automotive API. With that, data inside vehicles can be described in a completely vendor- and vehicle-independent way. The Automotive APIs of two different vehicles are only interoperable to the extent that the catalogs they deploy share a common subset. For that reason, the standard catalog defined by

The [VSS](#page-5-5) standard catalog can be extended and adapted to vendor-specific needs while keeping its core compatible with the standard. This allows flexibility wherever it is

A [VSS](#page-5-5) catalog consists of a collection of defined signals. Individual signals defined by [VSS](#page-5-5) are leaves of a tree structure and can be uniquely identified by their qualified

Figure [4.1](#page-9-1) shows the definition of the signal *Vehicle.Speed* in the [VSS](#page-5-5) standard catalog. The Speed leaf has the type sensor and is a child of the Vehicle branch (not shown here) with the fully qualified name *Vehicle.Speed*. The signals can be further refined by

9 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

ternal representations can be configured efficiently in common scenarios.

<span id="page-8-1"></span>**4.1 Introduction**

desired data.

required.

names.

using additional attributes that [VSS](#page-5-5) provides, like minimum and maximum allowed values or a default value. [VSS](#page-5-5) also offers a wide variety of supported datatypes including

Using the individual signal definitions structured by the branches in a hierarchical tree formation, an extensive standard catalog is defined by the [VSS](#page-5-5). It allows a common

<span id="page-9-1"></span>**Figure 4.1: Example: VSS Signal Vehicle Speed**

To facilitate access to the Automotive API a network interface, a communication protocol is required. The interface is to use the [VSS](#page-5-5) vehicle data model. For that purpose, the Vehicle Information Service Specification version 2 ([VISS](#page-5-3)) was chosen. [VISS](#page-5-3) was

[VISS](#page-5-3) allows users to get, set, and subscribe to data that is defined in a [VSS](#page-5-5) catalog. The [VISS](#page-5-3) specification is split into the CORE [\[3\]](#page-7-4) that describes the messaging API, and the TRANSPORT [\[4\]](#page-7-5) specification that details protocol bindings for WebSocket, [HTTP](#page-5-9), and [MQTT](#page-5-10). This makes [VISS](#page-5-3) flexible regarding the desired protocol as well as

[VISS](#page-5-3) supports secure communication through the [TLS](#page-5-11) v1.2. It is a mandatory requirement for all [VISS](#page-5-3) transports. The access control between a [VISS](#page-5-3) client and a server is another mandatory requirement in VISS. Access control can be provided by an access token-based approach. As an extension of the access control [VISS](#page-5-3) supports (non-normatively) the External Concept Framework ([ECF](#page-5-12)) with the capability of the [VISS](#page-5-3) server to enforce consent results. The consent resolution is delegated to the [ECF](#page-5-12). Both the secure communication and the access control on the [VISS](#page-5-3) interface are essential enablers for safe, secure and legitimate access to data through the Automotive API. How the external interface security & access control are provided for the Automotive API and how they are mapped to the AUTOSAR in-vehicle security are

10 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

vocabulary for these vehicle signals across OEMs and vehicle types.

Further information can be found in the [VSS](#page-5-5) documentation in [\[5\]](#page-7-6).

originally developed by [W3C](#page-5-8) and was then moved to [COVESA](#page-5-6).

enabling future extensions to the list of supported protocols.

outside the current scope of the Automotive API standard.

<span id="page-9-0"></span>**4.3 VISS: The Communication Protocol**

strings, arrays, and structs.

<span id="page-10-0"></span>**4.4 Components Overview**

serve both on- and off-board clients.

of such solutions. (see [Section](#page-11-1) [4.4.4\)](#page-11-1)

<span id="page-10-2"></span>**4.4.2 Automotive API Gateway**

connected to the Gateway is not described in this release.

Users can access the Vehicle using the [VISS](#page-5-3) protocol through the Automotive API Gateway. The Gateway in turn uses [ara::com](#page-5-13) to communicate with the vehicle internals to access the underlying data as requested by the users. In the first release of the Automotive API the focus is on off-board clients. In principle the Automotive API can

Since the data representation in the vehicle is not standardized and since it can be very different between concrete vehicles, the details of the [ara::com](#page-5-13) interface of the source Adaptive Application(s) that provide the actual data cannot be standardized. Instead, specific solutions are required. The concept aims to support the simple creation

**Figure 4.2: Automotive API Gateway.**

The Automotive API Gateway (or just *Gateway* in the following) offers a [VISS](#page-5-3) interface using a specified [VSS](#page-5-5) catalog to the users of the Automotive API. To answer the [VISS](#page-5-3) requests, it uses Service Interfaces that need to be provided within the AUTOSAR Adaptive Platform. How data that resides in systems other than AUTOSAR can be

11 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

<span id="page-10-1"></span>**4.4.1 Introduction**

The Gateway is responsible for implementing a [VISS](#page-5-3) server and offering it to its users. The [VISS](#page-5-3) server is expected to perform access control duties for the requests and offer all required transport protocols. Although the [VISS](#page-5-3) server supports filtering of the

The [VSS](#page-5-5) derived Service Interfaces are a set of Service Interfaces derived from [VSS](#page-5-5) data ("service") described using [ARXML](#page-5-4). The Automotive API Gateway provides an AU-TOSAR compliant interface to provide [VSS](#page-5-5) through [VISS](#page-5-3). Implementors must implement the provided Service Interfaces by either implementing the generated Skeletons

This step should be done by tooling that ensures efficiency in the process and consis-

The [VSS](#page-5-5) derived service interfaces are stable internal interfaces of the Automotive API Gateway as long as there are no changes in the offered [VSS](#page-5-5) catalog. The Gateway

The transformation from the [VSS](#page-5-5) catalog to the [VSS](#page-5-5) derived Service Interfaces is described in such a way that a generator can be created for it. Thus, a complete Gateway

In general, each [VSS](#page-5-5) leaf is represented as a field and a method of the Gateway Interface. VISS requests are then mapped to corresponding actions on the field and

This part of the document introduces [ARXML](#page-5-4) model compliant ways of connecting the [VSS](#page-5-5) derived Service Interfaces of the Gateway to already existing vehicle-internal data.

12 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

requests, there is no support for it in the [ara::com](#page-5-13) service interface.

<span id="page-11-0"></span>**4.4.3 Definition of the VSS Derived Service Interfaces**

tency between the used [VSS](#page-5-5) catalog and the [ARXML](#page-5-4).

executable could be created in four steps:

4. Generation of the Gateway

method.

1. Import of the [VSS](#page-5-5) catalog into [ARXML](#page-5-4)

<span id="page-11-1"></span>**4.4.4 The Service Interfaces of the Gateway**

Some common scenarios are covered.

2. Configuration of the required mapping in [ARXML](#page-5-4)

3. Implementation of mapping that is not modeled in [ARXML](#page-5-4)

It is possible to deploy multiple Automotive API Gateways in one vehicle.

or creating a declarative mapping in the [ARXML](#page-5-4) model. See [\[8\]](#page-7-9) for details.

uses this interface to define the access to the vehicle data for [VISS](#page-5-3) requests.

**Figure 4.3: The Automotive API Gateway Connecting VSS data to in-vehicle services.**

In general, it can be assumed that most, if not all data is already available within the vehicle. That means that there are existing Vehicle Internal Services with [OEM](#page-5-2) proprietary Interface definitions. They have to be connected to the [VSS](#page-5-5) derived Service Interfaces of the Automotive API Gateway. This requires mapping. Since the definitions of the vehicle internal Service Interfaces are proprietary, the mapping can also only be a proprietary solution. However, this concept aims to support the mapping efforts. These approaches can be mixed, so that for each signal the appropriate solution can be chosen. Although in the above figure the mapping is shown as part of the

If a field or method defined by a [VSS](#page-5-5) derived Service Interface is the same as the one defined by a Service Interface that an existing Adaptive Application offers or if a compatible Adaptive Application is created, then the Gateway can be configured to expose an Rport using the identical definition of the field/method. Then a trivial [PassThroughSwConnector](#page-6-2) can be used to connect the two. This way, access to data that is explicitly offered for the Automotive API or that is already present identically within the vehicle can easily be made accessible via the Automotive API. It is currently

Although the AUTOSAR modelling supports this, there is no specification of the semantics of the [PassThroughSwConnector](#page-6-2) in the context of the Automotive API Gateway in this release. This means the situation can be modeled but from that model an automatic code generation is unlikely to be possible. As long as this caveat applies the

Data is likely to exist within the vehicle in a different format. For example, the datatype or unit might not be identical but compatible, or the data might have a different structure

13 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

approach outlined in the first bullet point in [Section](#page-13-0) [4.4.4.3](#page-13-0) should be used.

Gateway Composite [SWC](#page-5-14), it can also be deployed outside of the Gateway.

<span id="page-12-0"></span>**4.4.4.1 Data Exists in Identical Format**

assumed that this will be a rare occasion.

<span id="page-12-1"></span>**4.4.4.2 Data Exists in Compatible Format**

or names. In this case the conversion capabilities of the [PassThroughSwConnector](#page-6-2) can be leveraged. With them it is expected that many of the signals defined by the [VSS](#page-5-5)

The same caveat regarding the [PassThroughSwConnector](#page-6-2) as in [Section](#page-12-0) [4.4.4.1](#page-12-0)

The desired data defined by the [VSS](#page-5-5) derived Service Interface is likely to be available within the current vehicle system. However, it is also anticipated that the data is represented so differently that the capabilities of the [PassThroughSwConnector](#page-6-2) are insufficient. To solve this issue, the data must be converted in another way. Examples for this could be situations where data must be accumulated, distributed, processed,

Since this can get extremely complex, it was decided to solve these conversions in code rather than modelling them in [ARXML](#page-5-4). However, in the future, there might be

This approach could also be used in case the conversion with [PassThroughSwCon-](#page-6-2)

The required adaptations can be implemented in different locations, depending on the

• The conversion can be made as part of the Automotive API Gateway. For that the [VSS](#page-5-5) derived Service Interfaces are used to generate C++ Skeletons that are

This approach can also be used in case the conversion with [PassThrough-](#page-6-2)

• The required conversion can be made part of the Adaptive Application that currently provides access to the unconverted data. That Adaptive Application would then just have to provide an additional field/method in an existing or new Service Interface that it provides. Then, the field/method can be used as outlined in

• One or multiple separate Adaptive Applications with the purpose of converting the data as required can be created. They would require all Interfaces that allow access to the data in its original representation and provide Interfaces offering

14 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

further conversion capabilities added to the modelling if there is demand for that.

catalog can be mapped to already existing [OEM](#page-5-2)-defined interfaces.

<span id="page-13-0"></span>**4.4.4.3 Data Exists in Incompatible Format**

used to implement the desired functionality.

[SwConnector](#page-6-2) is not desired or not (yet) available.

the data as defined by the [VSS](#page-5-5) derived Interfaces.

applies.

filtered, smoothed etc.

[nectors](#page-6-2) is not desired.

[Section](#page-12-0) [4.4.4.1](#page-12-0)

context:

<span id="page-14-0"></span>**4.4.4.4 Data Exists in Classic Platform**

then connected to the Gateway like in the previous scenarios.

Using the signal to service translation capabilities of AUTOSAR, data that is present in a Classic Platform environment can be made accessible to the Adaptive Platform and

15 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

This chapter explains use cases for the Automotive API. We can split them orthogonally

• Types of the clients - in-vehicle, and remote device (it has further impact on the

• Types of the interface for data providers/consumers - AUTOSAR Adaptive Platform (AP), AUTOSAR Classic (CP) and non-AUTOSAR platform as data

• Deployment scenarios - fully in-vehicle, partially in-vehicle with cloud-based front-

In this scenario, Automotive API Gateway deployment depends on the type of the client:

**Connectivity between vehicle and remote devices via short-range communica-**

**Figure 5.1: Connectivity of vehicle and remote devices with short-range communication**

16 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

<span id="page-15-0"></span>**5 Use Cases**

providers,

• Time criticality.

<span id="page-15-1"></span>**5.1 Remote clients**

end,

**tion methods**

**technologies**

addressing following aspects of the concept:

Automotive API Gateway placement),

Connectivity between vehicle and remote devices using short-range communication technologies is is the reality today. For example, connecting the device and the vehicle using Bluetooth or using vehicles as a Wi-Fi access point. Direct access (omitting cloud servers) from smart devices to the vehicle can decrease latencies and improve user experience. Automotive API Gateway provides access to the vehicle signals but hides all specifics of automotive technologies, making it easier to take benefits of such

**Figure 5.2: Vehicle provides data via the Cloud Service**

Connectivity between a vehicle and smart devices or data processors, on long distance requires cloud-based infrastructure. In that case, Automotive API Gateway is partially deployed in-vehicle, which provides data to the [VISS](#page-5-3) server in a cloud (cloud-based

In this scenario Automotive API Gateway is deployed fully in-vehicle. The client of the

• Non-AUTOSAR system in E/E network like Android-based Infotainment system.

17 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

**Vehicle as a connected device provides data through a cloud service**

communication for mobile application developers.

Automotive API Gateway front-end).

<span id="page-16-0"></span>**5.2 In-vehicle clients**

• Adaptive Applications,

data can be:

Modern vehicles are complex systems where different subsystems coexist, e.g., Android and AUTOSAR-based platforms. It might be challenging to connect these ecosystems due to inherent incompatibilities. The Automotive API can be used by other sub-

**Figure 5.3: In-Vehicle Application Requesting [VSS](#page-5-5) Data**

**–** Existing OnBoard Service Interfaces provided through the AUTOSAR

**–** Signal-based communication can be realized with usage of Signal2Service

As this is very generic use case, often involving proprietary protocols, there

**–** This interface can also be used to connect to providers/consumers

18 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

<span id="page-17-0"></span>**5.3 Interfacing data providers/consumers components**

**–** VSS derived Service Interfaces may be utilized OnBoard

Direct networked or memory based communication

is no detail to present in this document.

The following interfaces domains can be distinguished:

Methodology Workflow

• ara::com-based

mapping

• other interfaces

**–** Custom

• raw data stream interface

**–** POSIX Sockets API

systems to get simplified and unified access to AUTOSAR subsystems.

Interaction between the Adaptive Platform and the Classic Platform requires additional adaptation. Adaptive AUTOSAR already defines such adaptation as Sig-

[VISS](#page-5-3) as a text-based protocol is by no means optimized for time critical use case. Even the time stamp, that is a part of the VISS protocol, cannot currently support the original capture time of the value within the vehicle but only the capture time of the VISS network binding. Any time critical use case with VISS should be tested via

19 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

nal2Service translation.

<span id="page-18-0"></span>**5.4 Time criticality**

benchmarking

<span id="page-19-0"></span>**6 Deployment Scenarios**

<span id="page-19-1"></span>**6.1 Cloud Server requesting VSS data**

[OEM](#page-5-2) to access the required vehicle data.

an applicable process.

services.

In any deployment scenario the practical arrangements to make the Automotive API available to customers, for example, non-automotive service providers who want to interact with the vehicles through the Automotive API, are ultimately a task for the OEM and they are not addressed further in this document. For example the customer needs to know how to connect with the API (for example, the FQDN of the Automotive API "point of presence", required credentials, etc.) The network interface is expected to comply with the [VISS](#page-5-3) transport. *ISO TR 20077-3* [\[9\]](#page-7-10) can be used as a reference for

This is a typical "[IoT](#page-5-15) scenario" where the end users access a service in the cloud, and the service itself requires certain vehicle data exposed in the Automotive API. A standardized API for accessing the vehicle data across the model ranges and [OEMs](#page-5-2) provides economies of scale advantage to service providers and supports the development of the service ecosystem. This applies to both automotive and non-automotive service providers. Potential services include aftermarket services for monitoring, tailoring, interacting with the vehicle, fleet management, car insurance, and shared mobility

Although the Automotive API provides a standard based interface for vehicle data, the service provider still needs a business relationship and a contract with the involved [OEMs](#page-5-2) or a data marketplace operator in order to gain access to the vehicle data. *ISO Technical Specification 20077-3 "Road vehicles - Extended vehicle (ExVe) methodology - Part 3: Upstream process to develop services"* [\[9\]](#page-7-10) attempts to formalize the process to initiate and facilitate the communication between a service provider and an

How exactly to arrange the connectivity between the end user and the vehicle application holding the data in question vary and will also depend on the relationship between the service provider and the [OEM](#page-5-2). For certain service scenarios the web services interface of the Extended Vehicle framework of ISO applies [ISO 20078 series of standards]

20 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

while for certain other scenarios a more real time interaction may be required.

**Figure 6.1: A cloud server requesting [VSS](#page-5-5) data through a web services interface**

A vehicle provides different types of data. The data can be grouped to data sets based

The diagnostic station requires much more insights about in-vehicle hardware than telemetric data for data centers. Automotive API integrators can separate data regarding domains, severity and/or function collections and integrate them into several different Automotive API Gateways. In this use-case the Automotive API Service Provider authenticates and authorizes the clients, finally forwarding requests to the concrete in-vehicle endpoint. [VISS](#page-5-3) Proxy Servers can perform additional filtering i.e., due to business model or security some clients have accesses only to limited [VSS](#page-5-5) branches. Another benefit is that this deployment decreases workload of the ECU with Automotive APIs Gateways because filtering and more sophisticated authorization and authentica-

21 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

<span id="page-20-0"></span>**6.2 Multiple Automotive API Gateways in a Vehicle**

on the intended clients and their roles, safety criticality, sensitivity, etc.

tion are performed out of the vehicle.

**Figure 6.2: Multiple Automotive API Gateway deployment**

<span id="page-21-0"></span>**6.3 In-vehicle application (non-AUTOSAR platform) requesting**

Modern vehicles are complex systems where different subsystems coexist, e.g., Android and AUTOSAR-based platforms. It might be challenging to connect these ecosys-

The Automotive API can be used by other subsystems to get simplified and unified

Multiple [VISS](#page-5-3) Servers can be cascaded to form the Automotive API Gateway. E.g., there could be one server in the Automotive Service Provider's ([ASP](#page-5-16)) cloud that an-

Other requests are forwarded to another VISS server that is deployed in the vehicle. That server then again decides where to retrieve the information from. It could be connected to a VISS server that offers data from an Android Automotive system as well as another server that is responsible for offering the data that resides within an AUTOSAR ecosystem within the vehicle. Each subsequent server could then have an accordingly narrowed [VSS](#page-5-5) catalog that it offers. Clients could be made to always connect to the outermost VISS server as shown in figure [6.3.](#page-22-0) Alternatively, some clients could also directly connect to another VISS server. In the case of a mobile device that is in the vehicle this could enable interaction with the Automotive API even if there is

22 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

swers some of the requests directly by using a data source in the [ASP](#page-5-16) cloud.

**VSS data**

tems due to inherent incompatibilities.

access to AUTOSAR subsystems.

<span id="page-21-1"></span>**6.4 Cascaded VISS Servers**

no connection to the internet.

<span id="page-22-0"></span>**Figure 6.3: Example of Cascaded VISS server deployment**

23 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

The Automotive API is an additional entry point to the vehicle. It makes in-vehicle data and capabilities accessible and allows to change their state. Therefore it needs to protect confidentiality, integrity, and authenticity of the communication and control the system performance. The [VISS](#page-5-3) protects confidentiality of the sensitive data requiring [TLS](#page-5-11) v1.2 (but without any specific cipher suites, leaving the decision to the integrators

At this moment Automotive API Gateway has no defined configuration of the TLS as it depends on the Automotive API Gateway implementation. It is possible that an Automotive API Gateway will be implemented on such way that it will use open-source solution for VISS which does not use AUTOSAR Crypto API. Maybe in the next re-

TLS configuration for the in-vehicle network and external interfaces can be different.

the border between the mandatory and the non-mandatory elements:

agement, but it does not specify how it obtains consent status.

AUTOSAR methodology:

• [MACsec](#page-5-17),

• [IPsec](#page-5-18),

• [SecOC](#page-5-19),

The [VISS](#page-5-3) protocol designers propose the infrastructure and message flow for access control in a non-normative section of the documentation. The diagram below presents

**Figure 7.1: The Abstract protocol flow. (Source: [\[3\]](#page-7-4); Colored boxes are added)**

An important aspect of such a systems that is not shown in the diagram is a consent management which controls the lifetime of the user consents for access/change data. The [VISS](#page-5-3) specification proposes the External Consent Framework for consent man-

For tampering protection and for protecting against man-in-the-middle attacks on the in-vehicle communication between the Automotive API Gateway and AUTOSAR applications the following technologies can be used. They are all configurable using

24 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI

<span id="page-23-0"></span>**7 Security**

of such solution) and access control.

leases such configuration will be added.

• [TLS](#page-5-11),

• [DDS](#page-5-20) has built-in security features.

more computational power.

The Automotive API Gateway need to mitigate the risk of overloading the system. For that it can limit e.g., the maximal number of the clients, the requests count and the overall message count. For the cloud interactions the deployment of cascaded [VISS](#page-5-3) servers can simplify this process as the gateway will then interact with only one client who performs load balancing, additional security checks and other actions requiring

25 of 25 Document ID 1121: AUTOSAR\_AP\_EXP\_AutomotiveAPI