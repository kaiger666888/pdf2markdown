**Document Title** Explanation of Service-Oriented

**Document Change History**

1 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1064

Vehicle Diagnostics

• No content changes

• Initial release

• Update for R23-11 with alignment to

supported SOVD use case

Diagnostics

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Diagnostics

[1 Introduction](#page-3-0) 4

[2 SOVD Reference Architecture](#page-5-0) 6

[3 SOVD use cases](#page-7-0) 8

[4 Acronyms and Abbreviations](#page-10-0) 11

[5 Related documentation](#page-12-0) 13

3 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

[5.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . . 13

[3.1 Common use cases in SOVD and UDS](#page-7-1) . . . . . . . . . . . . . . . . . . . 8 [3.2 SOVD-specific use cases](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2.1 Access Permissions](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2.1.1 Proximity Challenge](#page-8-2) . . . . . . . . . . . . . . . . . . . 9 [3.2.2 Software Update](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2.3 Logging](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2.4 Bulk Data](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2.5 Configuration](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[1.1 A Brief summary of](#page-3-1) ASAM SOVD . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 SOVD Gateway](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Diagnostic Manager](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.3 SOVD to UDS Translation](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.4 Backend Connectivity](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[1.1.1 Motivation](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

**Contents**

Diagnostics

In 2022 [ASAM](#page-10-1) released the first version of the new Diagnostic [SOVD](#page-10-2) Standard [\[1\]](#page-12-2). This document explains how [SOVD](#page-10-2) is being realized by AUTOSAR and aims on giving usecase centric guidance. This document explicitly aims on going beyond the scope of the Functional Cluster ara::diag and wants to provide a more general picture to properly

The realization of [SOVD](#page-10-2) seems only feasable on [HPC](#page-10-3) machines due to the required technolgies such as [HTTPS](#page-10-4). Still the [SOVD](#page-10-2) protocol is specified on vehicle level and therefore also raises the question how microcontrollers (typically diagnosed with [UDS](#page-10-5)) can be included. Chapter [2](#page-5-0) introduces a [SOVD](#page-10-2) reference architecture, that will tackle these challenges. While incorporation of [UDS](#page-10-5) within the [SOVD](#page-10-2) [API](#page-10-6) is a fundamental concept of the standard, [SOVD](#page-10-2) also introduces new methods for diagnosing [HPC](#page-10-3) machines. The native realization of these new methods by AUTOSAR Adaptive will be

Since [SOVD](#page-10-2) is a rather new Standard this section aims on giving a brief summary on the motivation for introducing a new standard as well as a short technical summary on the standard. This section will be on a general protocol level and therefore not focus

As of today (year 2023) the prevailing Diagnostic protocol of the automotive industry is [UDS](#page-10-5). [UDS](#page-10-5) was initially standardized in 2006 as ISO 14229 and mainly focuses on diagnosing microcontrollers with hard ROM and RAM requirements. Since the protocol focuses on effiency, the interpretation of the data is handled on client side using [ODX](#page-10-7) files. This raises challenges for the client technology stack and also means a hard

[SOVD](#page-10-2) tackles these two challenges. The protocol is self-explaining, meaning it does not rely and has no dependency to an external [ODX](#page-10-7) data description. Further [SOVD](#page-10-2) is a "State-of-the-Art diagnostic API using current information technologies" [\[1\]](#page-12-2). This allows the client to rely on existing technology for the underlying protocols such as

Looking at todays vehicle architectures, [HPC](#page-10-3) machines take over central functionality and allow to handle the increasing number of requirements on vehicle side. Also with the increasing software complexity new requirements on diagnostics methods are

4 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

dependency between client [ODX](#page-10-7) file and the present Diagnostic implementation.

<span id="page-3-0"></span>**1 Introduction**

covered in chapter [3.](#page-7-0)

<span id="page-3-2"></span>**1.1.1 Motivation**

[HTTPS](#page-10-4).

raised.

address the holistic character of [SOVD](#page-10-2).

<span id="page-3-1"></span>**1.1 A Brief summary of [ASAM](#page-10-1) [SOVD](#page-10-2)**

on AUTOSAR specific realization.

Diagnostics

In summary [ASAM](#page-10-1) [SOVD](#page-10-2) has the following key properties:

• Support of remote, proximity and in-vehicle diagnostics use-cases

5 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

• Self-explaining protocol (no need for [ODX](#page-10-7) based interpretation)

• Central edge node communication

• [UDS](#page-10-5) as a subset

• Support for [HPC](#page-10-3) use-cases

• Usage of state-of-the-art technologies

Diagnostics

<span id="page-5-0"></span>**2 SOVD Reference Architecture**

Main components of this reference architecture are:

• SOVD Gateway

<span id="page-5-1"></span>**2.1 SOVD Gateway**

SOVD gateway acts as HTTP reverse proxy.

• Diagnostic Manager

• SOVD to UDS Translation

Providing a central SOVD edge node in a distributed system does require some infrastructural components. To achieve this a reference architecture that clusters functions into several blocks has been introduced. This architecture is displayed in Figure [2.1\)](#page-5-2).

<span id="page-5-2"></span>**Figure 2.1: SOVD Reference architecture**

Upon request from a SOVD client the SOVD Gateway acts as SOVD edge node and routes the requests to respective internal SOVD endpoints. The routing takes place based on the entity part in the URI of the SOVD request. The SOVD Gateway must extract this part of the URI and route towards the corresponding endpoint. The setup of potential internal SOVD endpoints can be statically configured or dynamically discovered using mDNS. The forwarding itself takes place on application layer, i. e. the

For the configuration of the SOVD Gateway the SOVDGatewayInstantiation has been introduced in the TPS\_Manifest. This manifest allows to configure the external SOVD

6 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

connection towards SOVD clients as well as the internal forwarding targets.

Diagnostics

Before the introduction of SOVD the Diagnostic Manager's main purpose was to handle diagnostic services and fault memory according to ISO 14229-1. With the introduction of SOVD the Diagnostic Manager also aims on natively supporting SOVD and therefore acts as an SOVD server. One of the main guiding principles for the introduction of SOVD was to reuse as much of existing functionality of UDS as suitable while not limiting the native support of SOVD. On structural level the Diagnostic manager does allow multiple Diagnostic Server Instances. This aims on keeping individual Software Clusters independent. Each Diagnostic Contribution Set in the DEXT represents one Diagnostic Server Instance with an individual Diagnostic Address. This addressing principle was adapted by SOVD. The Diagnostic Manager itself represents a SOVD component, whereas each Diagnostic Server Instance is represented by an SOVD subcomponent. Still the Diagnostic Manager acts as an SOVD server and routing towards each subcomponent is handled within the Diagnostic Manager. For the configuration of this SOVD server the SOVDServerInstance has been introduced in the TPS\_Manifest. The internal behavior of the Diagnostic Manager does depend on the SOVD use case

This functional block allows the translation of SOVD commands to UDS requests, based on predefined ODX definition of SOVD to UDS mapping. The details of this SOVD to UDS translation are defined by ASAM. This functional block shall be treated as an on-board test client and will send UDS requests to the target diagnostic address and send translated UDS responses to SOVD clients. The complexity of this functional block from implementation point of view is high. But since ASAM has defined these

SOVD aims on supporting proximity, remote and in-vehicle diagnostics. SOVD has standardized proximity and in-vehicle access rather precisely by introducing mDNS. Standardizing remote access is rather difficult since many dependencies towards the backend infrastructure exist. This degree of freedom is kept open by AUTOSAR. Nonetheless a rather straightforward solution is possible by abstracting the backend connection by some backend connectivity functional block, which routes the SOVD requests towards the SOVD Gateway. Discovery of the SOVD Gateway by the Backend Connectivity function block can be accomplished by using mDNS, while routing can be

7 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

<span id="page-6-0"></span>**2.2 Diagnostic Manager**

and will be discussed in detail in SWS\_Diagnostics.

details, AUTOSAR will just refer to ASAM standard at this point.

<span id="page-6-1"></span>**2.3 SOVD to UDS Translation**

<span id="page-6-2"></span>**2.4 Backend Connectivity**

realized by HTTP forwarding.

Diagnostics

This chapter describes how SOVD use cases are designed and achieved on level of a

A big portion of the SOVD use cases can be mapped in a straightforward fashion to existing UDS use cases. How this mapping has been done in the context of the Diagnostic manager is displayed in SWS Diagnostics. For cases matching UDS (ISO 14229-1) one of the main principles was introduced: Reuse of the same port instance as used for the corresponding UDS service. This is especially convenient for designing applications since no further ports need to be integrated with redundant functionality. Also, for these kinds of implementations the same rules regarding reentrancy and parallel execution as for UDS apply. SOVD handling of some use-cases may be sufficiently different from their UDS counterparts requiring differentiated requirements and mechanisms. Also, in terms of methodology these SOVD methods are adopting the existing configuration mechanism by using DEXT and only extending the DEXT at

certain needed places. This matching has been done in the following way:

Besides these configurable methods also two standardized modes have been introduced which match the existing ISO 14229-1 services 0x28 CommunicationControl and 0x85 ControlDTCSettings. The static meta data needed for SOVD are derived from semantically corresponding DEXT and Manifest attributes. Details of this mapping are listed in the SWS\_Diagnostics and in the TPS\_Manifest. For the dynamic data which is passed from application to the Diagnostic Manager an interpretation must be done by the Diagnostic Manager. This is a big contradiction to the UDS (ISO 14229-1) solution, where the Diagnostic Manager could simply pass the data towards the tester, which in return was parameterized. These dynamic data are expressed in the DEXT by DiagnosticDataElements. For expressing the data interpretation the compuMethod within the SwDataDefProps of the DiagnosticDataElement is used. The Diagnostic Manager must then use this compuMethods to convert the byte stream from the application to valid SOVD JSON for the SOVD client and vice versa. Details on how this conversion

8 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

• SOVD configuration is derived from DiagnosticDataIdentifier

• SOVD data is derived from DiagnosticDataIdentifier

• SOVD operation is derived from DiagnosticRoutine

shall be done is expressed in SWS\_Diagnostics.

• SOVD fault is derived from DiagnosticTroubleCodeUDS

<span id="page-7-0"></span>**3 SOVD use cases**

Diagnostic Server Instance.

<span id="page-7-1"></span>**3.1 Common use cases in SOVD and UDS**

Diagnostics

<span id="page-8-0"></span>**3.2 SOVD-specific use cases**

<span id="page-8-1"></span>**3.2.1 Access Permissions**

<span id="page-8-2"></span>**3.2.1.1 Proximity Challenge**

<span id="page-8-3"></span>**3.2.2 Software Update**

Use cases that are exclusively for SOVD and find no match in ISO 14229-1 are also supported by the Diagnostic Manager. For these use cases new interfaces are introduced to the Diagnostic Manager that are exclusively used by SOVD. Currently two new interfaces have been introduced for Authorization and Proximity Challenge. Additionally, the SOVD use case data-lists is handled by the Diagnostic Manager natively.

Authorization in SOVD is handled using OAuth tokens that are part of the request header. When a request with OAuth token is received, the Diagnostic Manager uses the interface SovdAuthorization to request the encoded authorization role from the application. With this authorization role the Diagnostic Manager can determine whether the SOVD Client is authorized to perform the requested SOVD. The existing DEXT model for Service 0x29 of ISO 14229-1 is utilized for the underlying roles, including the DiagnosticAuthRoles and the relationship between DiagnosticAccessPermission and the individual SOVD methods. This mapping is based on the existing services described in the SOVD section of the Diagnostic Manager, ensuring the proper association between DiagnosticAccessPermission and the corresponding SOVD methods.

SOVD proximity challenge is used by the SOVD server to challenge the client for prove of proximity before executing a SOVD operation. For this challenge, the new interface SovdProximityChallenge was introduced that hands the challenge procedure to the application and informs the Diagnostic Manager about the result. Based on the result the Diagnostic Manager will then perform the operation. The configuration whether a SOVD operation does require a proximity challenge or not is also done by DEXT using

The software update functionality is mainly realized through using the AUTOSAR Update and Configuration Management (UCM) framework as well as the Diagnostic Manager. The software update use case is divided into two categories: "vehicle update" and "component update." In the case of an Vehicle Update the SOVD Gateway routes the request intiated by any SOVD Client towards an SOVD interface of an OTA client, which handles the updates independently, without involving the Diagnostic Manager. However, in the case of component update, the Diagnostic Manager plays a crucial role. The Diagnostic Manager provides a standardized interface, ara::diag, which is mapped to the ara::ucm::PackageManagement API. The Diagnostic Manager can con-

9 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

a special data group (SDG). For details of this SDG see SWS\_Diagnostics

Further SOVD specific use cases will be added in further releases.

Diagnostics

trol the forwarding of request messages related to software updates. These functions allow the registration and deregistration of the update service, respectively. The integration between ara::diag and ara::ucm ensures seamless handling of component

The logging functionality within the system is not standardized by ara::log, and as a result, the specifics of logging file retrieval and management are handled in a platform vendor-specific manner. This means that the connection between ara::diag and ara::log, particularly for reading out logging files, is implemented based on the platform

The Diagnostic Manager, through its ara::diag interface, is responsible for managing the various aspects of bulk data operations. These operations are facilitated by the Adaptive application, which can utilize persistence mechanisms and cryptographic functionalities such as signature generation and hash verification. By leveraging these capabilities, the Adaptive application can handle the storage, retrieval, and deletion of

The handling of configurations as understood by ASAM involves two methods: Reading and writing configurations as parameters, and reading and writing configurations as bulk-data. Support for configurations as bulk-data is achieved through the introduction of a new interface called ara::diag::GenericConfiguration. This interface encompasses all the methods defined in the ASAM SOVD standard. The ara::diag::GenericConfiguration interface enables the Diagnostic Manager to perform multiple operations, based on the granted access control. These operations can be carried out by Adaptive applications using persistence and cryptographic operations. By leveraging the ara::diag::GenericConfiguration interface, the handling of configurations as bulk-data is streamlined, conforming to the ASAM SOVD standard and providing

10 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

flexibility for configuration management in automotive systems.

updates in the AUTOSAR Adaptive Platform.

vendor's guidelines and requirements.

bulk data in a secure and controlled manner.

<span id="page-9-0"></span>**3.2.3 Logging**

<span id="page-9-1"></span>**3.2.4 Bulk Data**

<span id="page-9-2"></span>**3.2.5 Configuration**

Diagnostics

<span id="page-10-0"></span>**4 Acronyms and Abbreviations**

AA AUTOSAR Adaptive Application AP AUTOSAR Adaptive Platform API Application Programming Interface

Systems

<span id="page-10-8"></span>DM AUTOSAR Adaptive Diagnostic Management

ration of an ECU

<span id="page-10-9"></span>DTC Diagnostic Trouble Code according to ISO 14229-1[\[3\]](#page-12-4)

**Abbreviation / Acronym: Description:**

BSW Basic Software

DNS Domain Name System

<span id="page-10-3"></span>ECU Electronic control unit EDR [Extended Data Record](#page-11-0) HPC High Performance Computing HTTP Hypertext Transfer Protocol

IP Internet Protocol

<span id="page-10-4"></span>HTTPS Hypertext Transfer Protocol Secure

JSON JavaScript Object Notation

REST Representational State Transfer

<span id="page-10-2"></span>SOVD Service-Oriented Vehicle Diagnostics

SDG Special Data Group

**Terms: Description:**

<span id="page-10-5"></span>TLS Transport Layer Security UDS Unified Diagnostic Services URI Uniform Resource Identifier URL Uniform Resource Locator

The glossary below includes acronyms and abbreviations relevant for this document:

<span id="page-10-6"></span><span id="page-10-1"></span>ASAM Association for Standardization of Automation and Measuring

DEXT AUTOSAR Diagnostic Extract[\[2\]](#page-12-3), describing diagnostic configu-

DID Data Identifier according to ISO 14229-1[\[3\]](#page-12-4). This 16 bit value

DoIP Diagnostics over Internet Protocol (Communication protocol of

MetaInfo Meta-Information in the form of a key-value map, which is given

NRC Negative Response Code used by UDS in the diagnostic re-

<span id="page-10-7"></span>ODX Open Diagnostic Data Exchange (Standardized diagnostic data description format as of ISO-22901)

SID Service Identifier, identifying a diagnostic service according to

Diagnostic Server instance Diagnostic Server ([DM](#page-10-8)) is intended to support an own Diagnostic

11 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

and processing of diagnostic services.

from DM to external service processors.

and the diagnostic request was not processed.

UDS, such as 0x14 ClearDiagnosticInformation

uniquely defines one ore more data elements (parameters) that

sponse to indicate the tester that a certain failure has occurred

Server instance per installed *SoftwareCluster*, see section [2.2](#page-6-0) for a detailed description. Each of those Server instances has and manages its own resources and is responsible for dispatching

can are used in diagnostics to read, write or control data.

automotive electronics according to ISO-13400-2[\[4\]](#page-12-5))

Diagnostics

**Terms: Description:**

<span id="page-11-0"></span>Extended Data Records Contains statistical data for a DTC. Extended data records are

Snapshot Record Snapshots (sometimes referred to as freeze frames ) are spe-

SoftwareCluster A SoftwareCluster groups all AUTOSAR artifacts which are rele-

Non-volatile Memory In the context of DM, Non-volatile Memory refers to the persistent

12 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

diagnostic addresses.

depend on HW details.

process.

SOVD lock [SOVD](#page-10-2) locking mechanism as defined by [\[1\]](#page-12-2)

UDS service A diagnostic service as defined in ISO 14229-1[\[3\]](#page-12-4).

SOVD entity Entity in context of [SOVD](#page-10-2)[\[1\]](#page-12-2)

assigned to DTCs and maintained and stored by the DM.

cific data records associated with a [DTC](#page-10-9) and stored in the fault memory at a certain point of time during fault detection. The [DTC](#page-10-9) specific data-parameters are intended to ease the fault isolation

vant to deploy software on a machine. This includes the definition of applications, i.e. their executables, application manifests, communication and diagnostics. In the context of diagnostics a SoftwareCluster can be addressed individually by its own set of

information over the shutdown of the DM process. This does not

Diagnostics

<span id="page-12-0"></span>**5 Related documentation**

<http://www.asam.net>

(Release 2020-02) <https://www.iso.org>

lease 2019-12)

<span id="page-12-3"></span>[2] Diagnostic Extract Template

<span id="page-12-1"></span>**5.1 Input documents & related standards and norms**

AUTOSAR\_CP\_TPS\_DiagnosticExtractTemplate

<https://www.iso.org/standard/74785.html>

<span id="page-12-2"></span>[1] ASAM SOVD Service-Oriented Vehicle Diagnostics - API Specification V1.0.0

<span id="page-12-4"></span>[3] ISO 14229-1(2020) – Unified diagnostic services (UDS) – Part 1: Application layer

<span id="page-12-5"></span>[4] ISO 13400-2:2019 – Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Network and transport layer requirements and services (Re-

13 of 13 Document ID 1064: AUTOSAR\_AP\_EXP\_SOVD

Diagnostics