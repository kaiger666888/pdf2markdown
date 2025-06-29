**Document Title** Explanation of Service-Oriented

**Document Change History**

1 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1064

Vehicle Diagnostics

Diagnostics

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Diagnostics

[1 Introduction](#page-3-0) 4

[2 SOVD reference architecture](#page-4-0) 5

[3 SOVD use cases](#page-7-0) 8

[4 Example](#page-10-0) 11

3 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

[3.1 SOVD use cases](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 SOVD differentiation and new use-cases](#page-7-2) . . . . . . . . . . . . . . . . . 8 [3.2.1 SOVD specific use cases](#page-8-0) . . . . . . . . . . . . . . . . . . . . 9 [3.2.2 Authorization](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.3 Proximity Challenge](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.4 Limitations](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.5 Unsupported use cases](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 SOVD Gateway](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Diagnostic Manager](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.3 SOVD to UDS Translation](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.4 Backend Connectivity](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

Diagnostics

This document contains explanation and description how to use the SOVD extensions in AUTOSAR Adaptive. In contrast to the AUTOSAR\_SWS\_Diagnostics this document does aim on providing a more general overview on the usage of SOVD inclduing a reference architecture, whereas the AUTOSAR\_SWS\_Diagnostics focuses describes

SOVD is a modern API standardized by ASAM with the intent of accessing diagnostic

the behavior of one individual SOVD server within this architecture.

information of a vehicle. The main motivation and principles of SOVD are:

• Support of remote, proximity and in-vehicle diagnostics use case

Diagnostic Manager and how SOVD coexists besides UDS (ISO 14229-1).

• Independence from diagnostic data interpretation files such as ODX files

These principles lead to many new challenges that need to be addressed. Since SOVD clients shall only communicate with one central edge node, the entire vehicle must be abstracted by the SOVD API. For distributed E/E systems this leads to different requirements on different levels of the E/E architecture. Chapter 2 covers the challenges on bringing together one SOVD API in a distributes system. Therefore, a reference architecture will be presented with several functional blocks. Besides infrastructural challenges SOVD also introduces new use cases and defines APIs for existing use cases. AUTOSAR Adaptive aims to provide a native SOVD support by the Diagnostic Manager. Chapter 3 summarizes how different SOVD use cases are realized by the

4 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

<span id="page-3-0"></span>**1 Introduction**

• Central edge node

• Usage of state-of-the-art technologies

• Encapsulation of UDS (ISO 14229-1)

• Support of HPC use-cases

Diagnostics

<span id="page-4-0"></span>**2 SOVD reference architecture**

Main components of this reference architecture are:

• SOVD Gateway

<span id="page-4-1"></span>**2.1 SOVD Gateway**

SOVD gateway acts as HTTP reverse proxy.

• Diagnostic Manager

• SOVD to UDS Translation

Providing a central SOVD edge node in a distributed system does require some infrastructural components. To achieve this a reference architecture that clusters functions into several blocks has been introduced. This architecture is displayed in Figure 1.

**Figure 2.1: SOVD Reference architecture**

Upon request from a SOVD client the SOVD Gateway acts as SOVD edge node and routes the requests to respective internal SOVD endpoints. The routing takes place based on the entity part in the URI of the SOVD request. The SOVD Gateway must extract this part of the URI and route towards the corresponding endpoint. The setup of potential internal SOVD endpoints can be statically configured or dynamically discovered using mDNS. The forwarding itself takes place on application layer, i. e. the

For the configuration of the SOVD Gateway the SOVDGatewayInstantiation has been introduced in the TPS\_Manifest. This manifest allows to configure the external SOVD

5 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

connection towards SOVD clients as well as the internal forwarding targets.

Diagnostics

Before the introduction of SOVD the Diagnostic Manager's main purpose was to handle diagnostic services and fault memory according to ISO 14229-1. With the introduction of SOVD the Diagnostic Manager also aims on natively supporting SOVD and therefore

One of the main guiding principles for the introduction of SOVD was to reuse as much of existing functionality of UDS as suitable while not limiting the native support of SOVD.

On structural level the Diagnostic manager does allow multiple Diagnostic Server Instances. This aims on keeping individual Software Clusters independent. Each Diagnostic Contribution Set in the DEXT represents one Diagnostic Server Instance with an individual Diagnostic Address. This addressing principle was adapted by SOVD. The Diagnostic Manager itself represents a SOVD component, whereas each Diagnostic

Still the Diagnostic Manager acts as SOVD server and routing towards each subcomponent is handled within the Diagnostic Manager. For the configuration of this SOVD server the SOVDServerInstance has been introduced in the TPS\_Manifest. The internal behavior of the Diagnostic Manager does depend on the SOVD use case and will

This functional block allows the translation of SOVD commands to UDS requests, based on predefined ODX definition of SOVD to UDS mapping. The details of this SOVD to UDS translation is defined by ASAM. This functional block shall be treated as an on-board test client and will send UDS requests to the target diagnostic address

The complexity of this functional block from implementation point of view is high. But since ASAM has defined these details, AUTOSAR will just refer to ASAM standard at

SOVD aims on supporting proximity, remote and in-vehicle diagnostics. SOVD has standardized proximity and in-vehicle access rather precisely by introducing mDNS. Standardizing remote access is rather difficult since many dependencies towards the

Nonetheless a rather straightforward solution is possible by abstracting the backend connection by some backend connectivity functional block, which routes the SOVD requests towards the SOVD Gateway. Discovery of the SOVD Gateway by the Backend

6 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

backend infrastructure exist. This degree of freedom kept open by AUTOSAR.

Server Instance is represented by a SOVD subcomponent.

be discussed in detail in SWS Diagnostic.

<span id="page-5-1"></span>**2.3 SOVD to UDS Translation**

<span id="page-5-2"></span>**2.4 Backend Connectivity**

this point.

and send translated UDS responses to SOVD clients.

<span id="page-5-0"></span>**2.2 Diagnostic Manager**

acts as SOVD server.

Diagnostics

Connectivity function block can be accomplished by using mDNS, while routing can be

7 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

realized by HTTP forwarding.

Diagnostics

This chapter focuses on describing how SOVD use cases on level of a Diagnostic

A big portion of the SOVD use cases can be mapped in a straightforward fashion to existing UDS use cases. How this mapping has been done in the context of the

For cases matching UDS (ISO 14229-1) one of the main principles was introduced: Reuse of the same port instance as used for the corresponding UDS service. This is especially convenient for designing applications since no further ports need to be integrated with redundant functionality. Also, for these kinds of implementations the

SOVD handling of some use-cases may be sufficiently different from their UDS coun-

Also, in terms of methodology these SOVD methods are adopting the existing configuration mechanism by using DEXT and only extending the DEXT at certain needed

Since DiagnosticDataIdentifier are used for both SOVD data and configuration the standardized categories SOVD\_CONFIGURATION and SOVD\_DATA were introduced.

Besides these configurable methods also two standardized modes have been introduced which match the existing ISO 14229-1 services 0x28 CommunicationControl

The static meta data needed for SOVD are derived from semantically corresponding DEXT and Manifest attributes. Details of this mapping is listed in the SWS\_Diagnostics

For the dynamic data which is passed from application to the Diagnostic Master an interpretation must be done by the Diagnostic Master. This is a big contradiction to the UDS (ISO 14229-1) solution, where the Diagnostic Manager could simply pass the data towards the tester, which in return was parameterized. These dynamic data are

8 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

same rules regarding reentrancy and parallel execution as for UDS apply.

terparts requiring differentiated requirements and mechanisms.

place. This matching has been done in the following way:

• SOVD data are derived from DiagnosticDataIdentifier

• SOVD operation are derived from DiagnosticRoutine

and 0x85 ControlDTCSettings.

and in the TPS\_Manifest.

• SOVD fault are derived from DiagnosticTroubleCodeUDS

• SOVD configuration are derived from DiagnosticDataIdentifier

<span id="page-7-0"></span>**3 SOVD use cases**

<span id="page-7-1"></span>**3.1 SOVD use cases**

Server Instance are designed and achieved.

<span id="page-7-2"></span>**3.2 SOVD differentiation and new use-cases**

Diagnostic manager is displayed in SWS Diagnostics.

Diagnostics

expressed in the DEXT by DiagnosticDataElements. For expressing the data interpretation the compuMethod within the SwDataDefProps of the DiagnosticDataElement is used. The Diagnostic Manager must then use this compuMethods to convert the byte stream from the application to valid SOVD JSON for the SOVD client and vice versa.

Use cases that are exclusively for SOVD and find no match in ISO 14229-1 are also supported by the Diagnostic Manager. For these use cases new interfaces are introduced to the Diagnostic Manager that are exclusively used by SOVD. Currently two

Additionally, the SOVD use case data-lists is handled by the Diagnostic Manager na-

Authorization in SOVD is handled using OAuth tokens that are part of the request header. When a request with OAuth token is received, the Diagnostic Manager uses the interface SovdAuthorization to request the encoded authorization role from the application. With this authorization role the Diagnostic Manager can determine whether

For the underlying roles, the existing DEXT model for Service 0x29 of ISO 14229-1 is used. Meaning the DiagnosticAuthRoles as well as the relation between Diagnostic AccessPermission and the individual SOVD methods (which have been mapped to the

SOVD proximity challenge is used by the SOVD server to challenge the client for prove of proximity before executing a SOVD operation. For this challenge, the new interface SovdProximityChallenge was introduced that hands the challenge procedure to the application and informs the Diagnostic Manager about the result. Based on the result

The configuration whether a SOVD operation does require a proximity challenge or not is also done by DEXT using a special data group (SDG). For details of this SDG see

9 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

existing services as described in the SOVD section of the Diagnostic Manager).

Details on how this conversion shall be done is expressed in SWS\_Diagnostics.

new interfaces have been introduced for Authorization and Proximity Challenge.

tively. Further SOVD specific use cases will be added in further releases.

the SOVD Client is authorized to perform the requested SOVD.

the Diagnostic Manager will then perform the operation.

<span id="page-8-0"></span>**3.2.1 SOVD specific use cases**

<span id="page-8-1"></span>**3.2.2 Authorization**

<span id="page-8-2"></span>**3.3 Proximity Challenge**

SWS\_Diagnostics

<span id="page-8-3"></span>**3.4 Limitations**

Diagnostics

• Identification of SW Clusters associated to SOVD entities.

between a UDS service deployment and a SOVD resource).

<span id="page-9-0"></span>**3.5 Unsupported use cases**

added in R23-11.

• Deployment of routine and data elements deployed for UDS identified and associated to SOVD resources (SOVD/ASAM recommends but does not require that for elements exposed in SOVD and UDS that there should be a 1:1 mapping

With step I of the implementation of SOVD in AUTOSAR Adaptive, the mandatory SOVD features will be supported. In step 2, the optional use cases are planned to be

10 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

Diagnostics

As an example, providing all fault memory entries of a single ECU could be mentioned

11 of 11 Document ID 1064: AUTOSAR\_EXP\_SOVD

or even the fault memory entries of the entire vehicle.

<span id="page-10-0"></span>**4 Example**

Diagnostics