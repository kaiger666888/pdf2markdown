**Document Title** Specification of Automotive API Gateway

**Document Change History**

1 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1116

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other Functional Clusters](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-25-0) 26

[9 Service Interfaces](#page-26-0) 27

[10 Configuration](#page-27-0) 28

3 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

[7.1 VISS Interface](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 VISS Features](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.2 VISS Errors](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 VSS](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 VISS Binding](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.1 VISS Read](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.2 VISS Update](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3.3 VISS Subscription](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 C++ Binding](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.1 Field Read](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.2 ClientServerOperation Execution](#page-21-0) . . . . . . . . . . . . . . . . . 22 [7.4.3 Subscription](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5 Declarative Mapping](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6 Functional cluster life-cycle](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.1 Startup](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.6.2 Shutdown](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7 Reporting](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.1 Security Events](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.2 Log Messages](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.3 Violation Messages](#page-24-4) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7.4 Production Errors](#page-24-5) . . . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Further applicable specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Known limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Provided Interfaces](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Required Interfaces](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[A Mentioned Manifest Elements](#page-28-0) 29

[B Demands and constraints on Base Software \(normative\)](#page-31-0) 32

[C Platform Extension Interfaces \(normative\)](#page-32-0) 33

[D Not implemented requirements](#page-33-0) 34

[E History of Constraints and Specification Items](#page-34-0) 35

4 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

[lease R23-11 and R24-11](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [E.1.1 Added Specification Items in R24-11](#page-34-2) . . . . . . . . . . . . . . . 35 [E.1.2 Changed Specification Items in R24-11](#page-36-0) . . . . . . . . . . . . . 37 [E.1.3 Deleted Specification Items in R24-11](#page-36-1) . . . . . . . . . . . . . . 37

[E.1 Constraint and Specification Item Changes between AUTOSAR Re-](#page-34-1)

<span id="page-4-0"></span>**1 Introduction and functional overview**

using a data-centric approach via the VISS protocol.

<span id="page-4-1"></span>This specification describes the functionality, API and the configuration for the vehicle service functional cluster , which provide access to a vehicle for non-AUTOSAR clients

5 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

able in the [\[1,](#page-6-3) AUTOSAR glossary].

<span id="page-5-2"></span>Associated

ClientServerOperation

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations that are only relevant to the [Automotive API Gateway](#page-4-1). A general list of acronyms and abbreviations is avail-

<span id="page-5-3"></span>VISS The Vehicle Information Service Specification; This document refers to the

<span id="page-5-1"></span>Associated Field The [Field](#page-28-1) that was created for the VSS leaf according to [\[4\]](#page-6-6)

[\[4\]](#page-6-6).

version 2 of VISS as defined in [\[2\]](#page-6-4) and [\[3\]](#page-6-5))

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

6 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

The [ClientServerOperation](#page-28-2) that was created for the VSS leaf according to

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

[download/v2.0/VISSv2\\\_Core.pdf](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Core.pdf)

[download/v2.0/VISSv2\\\_Transport.pdf](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Transport.pdf)

<span id="page-6-6"></span>[4] Technical Report on VSS Representation AUTOSAR\_AP\_TR\_VSSRepresentation

<span id="page-6-7"></span>[5] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-6-10"></span>[8] Requirements on Automotive API Gateway AUTOSAR\_AP\_RS\_AutomotiveAPIGateway

<span id="page-6-12"></span>[10] Specification of Communication Management

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-6-2"></span>**3.2 Further applicable specification**

implementing the [Automotive API Gateway](#page-4-1).

<span id="page-6-13"></span>[11] Vehicle Information Service Specification

AUTOSAR\_AP\_SWS\_Core

AUTOSAR\_AP\_RS\_General

[tag/v2.0](https://github.com/COVESA/vehicle-information-service-specification/releases/tag/v2.0)

<span id="page-6-14"></span>[12] Specification of Manifest

<span id="page-6-8"></span>[6] Vehicle Signal Specification

<span id="page-6-4"></span>[2] Vehicle Information Service Specification - Core

<span id="page-6-5"></span>[3] Vehicle Information Service Specification - Transport

[https://covesa.github.io/vehicle\\\_signal\\\_specification/](https://covesa.github.io/vehicle_signal_specification/)

<span id="page-6-9"></span>[7] Explanation of Adaptive Platform Software Architecture

<span id="page-6-11"></span>[9] General Requirements specific to Adaptive Platform

AUTOSAR\_AP\_SWS\_CommunicationManagement

<span id="page-6-3"></span>[1] Glossary

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

[https://github.com/COVESA/vehicle-information-service-specification/releases/](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Core.pdf)

[https://github.com/COVESA/vehicle-information-service-specification/releases/](https://github.com/COVESA/vehicle-information-service-specification/releases/download/v2.0/VISSv2_Transport.pdf)

[https://github.com/COVESA/vehicle-information-service-specification/releases/](https://github.com/COVESA/vehicle-information-service-specification/releases/tag/v2.0)

AUTOSAR provides a core specification [\[5\]](#page-6-7) which is also applicable for the [Automo](#page-4-1)[tive API Gateway](#page-4-1). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered an additional and required specification for

7 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-7-0"></span>**4 Constraints and assumptions**

VSS *aggregates* are not considered by the [Automotive API Gateway](#page-4-1). It treats

The [Automotive API Gateway](#page-4-1) rejects update and subscribe requests that address

There is currently no standardized mechanism for the [Automotive API Gateway](#page-4-1) to know the original capture time of a value. The time that the VISS network binding receives the value is used as a less-precise surrogate timestamp. It is still suitable to

The declarative mapping possibilities are currently not sufficiently elaborated. Although the specification allows for their use it is expected that the declarative style does not

8 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

VSS catalogs as though that parameter did not exist. (see also [\[6\]](#page-6-8))

make limited assessments about the freshness of the value.

<span id="page-7-1"></span>**4.1 Known limitations**

yet support all requirements.

a VSS branch ([\[AP\\_SWS\\_AAG\\_03322\]](#page-12-1)).

<span id="page-8-0"></span>**5 Dependencies to other Functional Clusters**

of the overall AUTOSAR Adaptive Platform is provided in [\[7\]](#page-6-9).

There is no interfaces which will be usable for other functional clusters.

The [Automotive API Gateway](#page-4-1) requires interfaces from Communication Man-

9 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-8-1"></span>**5.1 Provided Interfaces**

<span id="page-8-2"></span>**5.2 Required Interfaces**

agement and Log and Trace.

This chapter defines the dependencies of this functional cluster to other functional clusters. AUTOSAR decided not to standardize interfaces which are exclusively used between functional clusters (on platform-level only), to allow efficient implementations, which might depend e.g., on the used operating system. The goal of this chapter is to provide an informative guideline for the interactions, without specifying syntactical details. This ensures compatibility between documents specifying different functional clusters and supports parallel implementation of different functional clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters and return values can be added. A detailed technical architecture documentation

<span id="page-9-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-9-15"></span><span id="page-9-14"></span>**[AP\_RS\_AAG\_00032]** Association to Concrete Instance of a Service Interface

**Requirement Description Satisfied by**

<span id="page-9-9"></span><span id="page-9-8"></span>**[AP\_RS\_AAG\_00010]** Datatype Mapping [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1) **[AP\_RS\_AAG\_00011]** Unit Mapping [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1)

<span id="page-9-11"></span>**[AP\_RS\_AAG\_00021]** Mapping to Event [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1)

<span id="page-9-18"></span><span id="page-9-13"></span>**[AP\_RS\_AAG\_00023]** Mapping to Structured Datatype [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1) **[AP\_RS\_AAG\_00024]** Mapping of Structured Datatype [\[AP\\_SWS\\_AAG\\_02401\]](#page-23-2) **[AP\_RS\_AAG\_00031]** Possible Mapping Targets [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1)

<span id="page-9-17"></span>**[AP\_RS\_AAG\_00050]** VISS Read of Multiple Leaves [\[AP\\_SWS\\_AAG\\_03311\]](#page-16-2)

The following tables reference the requirements specified in AUTOSAR RS Automotive API Gateway [\[8\]](#page-6-10) and the AUTOSAR RS General [\[9\]](#page-6-11) , and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

<span id="page-9-5"></span>**[AP\_RS\_AAG\_00001]** Enforcement of Datatype Restrictions [\[AP\\_SWS\\_AAG\\_00101\]](#page-15-1) [\[AP\\_SWS\\_AAG\\_00102\]](#page-12-2)

<span id="page-9-10"></span>**[AP\_RS\_AAG\_00020]** Mapping to Field [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1) [\[AP\\_SWS\\_AAG\\_09003\]](#page-20-2)

<span id="page-9-12"></span>**[AP\_RS\_AAG\_00022]** Mapping to Methods [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1) [\[AP\\_SWS\\_AAG\\_09004\]](#page-21-3)

<span id="page-9-4"></span>**[AP\_RS\_AAG\_00033]** Mapping of Functionality [\[AP\\_SWS\\_AAG\\_03301\]](#page-22-1) [\[AP\\_SWS\\_AAG\\_03302\]](#page-23-3)

<span id="page-9-16"></span>**[AP\_RS\_AAG\_00034]** Mapping of Errors [\[AP\\_SWS\\_AAG\\_03401\]](#page-16-3) [\[AP\\_SWS\\_AAG\\_03403\]](#page-15-3)

<span id="page-9-1"></span>**[AP\_RS\_AAG\_00040]** VISS interface [\[AP\\_SWS\\_AAG\\_20001\]](#page-11-3) [\[AP\\_SWS\\_AAG\\_20003\]](#page-11-4)

<span id="page-9-7"></span>**[AP\_RS\_AAG\_00051]** VISS Subscriptions [\[AP\\_SWS\\_AAG\\_03320\]](#page-17-2) [\[AP\\_SWS\\_AAG\\_03323\]](#page-18-1)

<span id="page-9-6"></span>**[AP\_RS\_AAG\_00052]** Ignore VSS Aggregates [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1) [\[AP\\_SWS\\_AAG\\_20010\]](#page-12-4)

<span id="page-9-2"></span>**[AP\_RS\_AAG\_00060]** VISS Change Filter [\[AP\\_SWS\\_AAG\\_20001\]](#page-11-3) [\[AP\\_SWS\\_AAG\\_20005\]](#page-11-5)

<span id="page-9-3"></span>**[AP\_RS\_AAG\_00061]** VISS Timebased filter [\[AP\\_SWS\\_AAG\\_03381\]](#page-17-5) [\[AP\\_SWS\\_AAG\\_03382\]](#page-18-3)

5

10 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

[\[AP\\_SWS\\_AAG\\_00103\]](#page-12-3)

[\[AP\\_SWS\\_AAG\\_09005\]](#page-21-2)

[\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1)

[\[AP\\_SWS\\_AAG\\_09005\]](#page-21-2)

[\[AP\\_SWS\\_AAG\\_03452\]](#page-23-4)

[\[AP\\_SWS\\_AAG\\_20005\]](#page-11-5)

[\[AP\\_SWS\\_AAG\\_20014\]](#page-13-2)

[\[AP\\_SWS\\_AAG\\_20015\]](#page-12-5)

[\[AP\\_SWS\\_AAG\\_20023\]](#page-14-2)

[\[AP\\_SWS\\_AAG\\_03310\]](#page-16-1) [\[AP\\_SWS\\_AAG\\_03311\]](#page-16-2) [\[AP\\_SWS\\_AAG\\_03319\]](#page-18-0) [\[AP\\_SWS\\_AAG\\_03320\]](#page-17-2) [\[AP\\_SWS\\_AAG\\_03321\]](#page-17-3) [\[AP\\_SWS\\_AAG\\_03322\]](#page-12-1) [\[AP\\_SWS\\_AAG\\_03323\]](#page-18-1) [\[AP\\_SWS\\_AAG\\_03324\]](#page-15-2) [\[AP\\_SWS\\_AAG\\_03331\]](#page-17-4) [\[AP\\_SWS\\_AAG\\_03332\]](#page-18-2) [\[AP\\_SWS\\_AAG\\_03381\]](#page-17-5) [\[AP\\_SWS\\_AAG\\_03382\]](#page-18-3) [\[AP\\_SWS\\_AAG\\_03383\]](#page-19-0) [\[AP\\_SWS\\_AAG\\_09001\]](#page-20-3) [\[AP\\_SWS\\_AAG\\_09003\]](#page-20-2) [\[AP\\_SWS\\_AAG\\_09004\]](#page-21-3)

[\[AP\\_SWS\\_AAG\\_03404\]](#page-17-6) [\[AP\\_SWS\\_AAG\\_03444\]](#page-19-1) [\[AP\\_SWS\\_AAG\\_03450\]](#page-22-2) [\[AP\\_SWS\\_AAG\\_03451\]](#page-22-3)

[\[AP\\_SWS\\_AAG\\_03324\]](#page-15-2) [\[AP\\_SWS\\_AAG\\_03331\]](#page-17-4) [\[AP\\_SWS\\_AAG\\_03332\]](#page-18-2) [\[AP\\_SWS\\_AAG\\_03381\]](#page-17-5) [\[AP\\_SWS\\_AAG\\_03382\]](#page-18-3) [\[AP\\_SWS\\_AAG\\_03383\]](#page-19-0) [\[AP\\_SWS\\_AAG\\_03403\]](#page-15-3) [\[AP\\_SWS\\_AAG\\_03444\]](#page-19-1) [\[AP\\_SWS\\_AAG\\_07001\]](#page-19-2) [\[AP\\_SWS\\_AAG\\_20011\]](#page-13-0) [\[AP\\_SWS\\_AAG\\_20012\]](#page-18-4) [\[AP\\_SWS\\_AAG\\_20013\]](#page-13-1)

[\[AP\\_SWS\\_AAG\\_20017\]](#page-13-3) [\[AP\\_SWS\\_AAG\\_20018\]](#page-13-4)

[\[AP\\_SWS\\_AAG\\_03383\]](#page-19-0) [\[AP\\_SWS\\_AAG\\_20001\]](#page-11-3) [\[AP\\_SWS\\_AAG\\_20005\]](#page-11-5) [\[AP\\_SWS\\_AAG\\_20017\]](#page-13-3)

[\[AP\\_SWS\\_AAG\\_20025\]](#page-14-3)

4

**Table 6.1: Requirements Tracing**

11 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-10-0"></span>**[AP\_RS\_AAG\_00062]** VISS Server Capabilities [\[AP\\_SWS\\_AAG\\_04002\]](#page-11-6) [\[AP\\_SWS\\_AAG\\_20005\]](#page-11-5)

**Requirement Description Satisfied by**

<span id="page-10-3"></span><span id="page-10-2"></span><span id="page-10-1"></span>**[AP\_RS\_AAG\_00063]** Signal Freshness [\[AP\\_SWS\\_AAG\\_03324\]](#page-15-2) **[AP\_RS\_AAG\_00070]** Protection from Overloads [\[AP\\_SWS\\_AAG\\_07001\]](#page-19-2) **[AP\_RS\_AAG\_00081]** Signal to Service Capability [\[AP\\_SWS\\_AAG\\_01001\]](#page-14-1)

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-3"></span>**[AP\_SWS\_AAG\_20001] VISS Definition**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00062](#page-10-0)

<span id="page-11-4"></span>**[AP\_SWS\_AAG\_20003] Authorization**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00040](#page-9-1)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00040,](#page-9-1) [AP\\_RS\\_AAG\\_00060,](#page-9-2) [AP\\_RS\\_AAG\\_00061](#page-9-3)

<span id="page-11-6"></span>**[AP\_SWS\_AAG\_04002] Support VISS Server Capabilities**

<span id="page-11-5"></span>**[AP\_SWS\_AAG\_20005] Rejection of Unsupported Filters**

[RS\\_AAG\\_00062](#page-10-0)

the associated Error Code and Message according to [\[3\]](#page-6-5).c

dThe [Automotive API Gateway](#page-4-1) shall offer a VISS service according to specifica-

dThe [Automotive API Gateway](#page-4-1) shall support the dynamic-metadata filter with

dThe [Automotive API Gateway](#page-4-1) shall ensure authorization of requests. See chap-

*Upstream requirements:* [AP\\_RS\\_AAG\\_00040,](#page-9-1) [AP\\_RS\\_AAG\\_00060,](#page-9-2) [AP\\_RS\\_AAG\\_00061,](#page-9-3) [AP\\_-](#page-10-0)

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS

The Error Response in this case shall have the Error Reason *forbidden\_request* and

12 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

• dynamic-metadata with *parameter* set to server\_capabilities.

*parameter* set to server\_capabilities according to the specification [\[2\]](#page-6-4).c

<span id="page-11-1"></span>**7.1 VISS Interface**

tions [\[2\]](#page-6-4) and [\[3\]](#page-6-5).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

ter *Access Control Model* of [\[2\]](#page-6-4).c

*Status:* DRAFT

request in case it contains a filter other than

<span id="page-11-2"></span>**7.1.1 VISS Features**

• timebased,

• change, or

<span id="page-12-1"></span>**[AP\_SWS\_AAG\_03322] Cannot Update or Subscribe to VSS Branches**

Message "Update and Subscribe to Branches is not supported".c

d[Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS Update or Subscribe request in case it address a VSS branch. The Error Response in this case shall have the Error Reason *not\_implemented*, the Error Code 501, and Error

<span id="page-12-2"></span>**[AP\_SWS\_AAG\_00102] Reject Update Requests Violating Datatype Restrictions**

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS Update request in case the given value violates VSS datatype restrictions as defined in [\[AP\\_SWS\\_AAG\\_00101\]](#page-15-1). The Error Response in this case shall have the Error Reason

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Response to a VISS Read request in case at least one of the response values violates VSS datatype restrictions as defined in [\[AP\\_SWS\\_AAG\\_00101\]](#page-15-1). The Error Response in this case shall have the Error Reason *bad\_gateway*, the Error Code 502, and the Error Message "The

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Response to a VISS Subscribe request in case the request does not contain a filter. The Error Response in this case shall have the Error Reason *missing\_trigger*, the Error Code 400, and the

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Response to a VISS Subscribe request in case the request contains an invalid filter. The Error Response

13 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

*invalid\_data* and the associated Error Code and Message according to [\[3\]](#page-6-5).c

<span id="page-12-3"></span>**[AP\_SWS\_AAG\_00103] Read Values Violating Datatype Restrictions**

<span id="page-12-4"></span>**[AP\_SWS\_AAG\_20010] Malformed Subscription Request**

Error Message "Subscription requests require a triggering filter".c

<span id="page-12-5"></span>**[AP\_SWS\_AAG\_20015] Malformed Subscription Request**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [AP\\_RS\\_AAG\\_00001](#page-9-5)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00001](#page-9-5)

upstream server response was invalid".c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00052](#page-9-6)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00052](#page-9-6)

<span id="page-12-0"></span>**7.1.2 VISS Errors**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033](#page-9-4)

in this case shall have the Error Reason *invalid\_trigger*, the Error Code 400, and the

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS Subscribe request in case the given VSS path is not available for the subscriber. The Error Response in this case shall have the Error Reason *forbidden\_request* and the

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS Unsubscribe request in case the given subscriptionId is not a currently valid subscription identifier. The Error Response in this case shall have the Error Reason *un-*

<span id="page-13-1"></span>**[AP\_SWS\_AAG\_20013] Subscription Removal of the Invalid Subscription**

*available\_data* and the associated Error Code and Message according to [\[3\]](#page-6-5).c

<span id="page-13-2"></span>**[AP\_SWS\_AAG\_20014] Reject Requests Addressing Non-Existent VSS Nodes**

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS request in case it addresses at least one non-existent VSS node. The Error Response in this case shall have the Error Reason *unavailable\_data* and the associated Error

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS Read request in case it contains a change filter of time-based filter. The Error Response in this case shall have the Error Reason *bad\_request* and the associated Error

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS request in case it contains a filter with invalid logical operators or missing diff field. The Error Response in this case shall have the Error Reason *bad\_request* and the

14 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

Error Message "Subscription requests require a valid triggering filter".c

<span id="page-13-0"></span>**[AP\_SWS\_AAG\_20011] Denied Subscription**

associated Error Code and Message according to [\[3\]](#page-6-5).c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00051](#page-9-7)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00051](#page-9-7)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00051](#page-9-7)

<span id="page-13-3"></span>**[AP\_SWS\_AAG\_20017] Read Request with Filters**

<span id="page-13-4"></span>**[AP\_SWS\_AAG\_20018] Change Filter Requests**

associated Error Code and Message according to [\[3\]](#page-6-5).c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00060,](#page-9-2) [AP\\_RS\\_AAG\\_00061](#page-9-3)

Code and Message according to [\[3\]](#page-6-5).c

Code and Message according to [\[3\]](#page-6-5).c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00060](#page-9-2)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

400 *bad\_request*

<span id="page-14-2"></span>**[AP\_SWS\_AAG\_20023] Malformed Time-based Filter Request**

<span id="page-14-3"></span>**[AP\_SWS\_AAG\_20025] Invalid Dynamic-filter Request**

The Error Response in this case shall follow this table:

<span id="page-14-1"></span>**[AP\_SWS\_AAG\_01001] Model Import of the VSS Catalog**

dThe [Automotive API Gateway](#page-4-1) shall be modeled according to [\[4\]](#page-6-6).c

[00081](#page-10-1)

dThe [Automotive API Gateway](#page-4-1) shall respond with an Error Message to a VISS request in case it contains a time-based filter without a time period. The Error Response in this case shall have the Error Reason *bad\_request* and the associated Error Code

dThe [Automotive API Gateway](#page-4-1) respond with an Error Message to a VISS request

**Use case Error code Error reason** dynamic-filter combined with path-filter 403 *forbidden*

dynamic-filter without parameter field 400 *bad\_request*

*Upstream requirements:* [AP\\_RS\\_AAG\\_00010,](#page-9-8) [AP\\_RS\\_AAG\\_00011,](#page-9-9) [AP\\_RS\\_AAG\\_00020,](#page-9-10) [AP\\_-](#page-9-11)

By using the modeling as specified in [\[4\]](#page-6-6) many model elements including [Servi](#page-29-0)[ceInterface](#page-29-0) are created. This can then be used to either generate a Skeleton and implement the possibilities required in code or to use existing Metamodel mapping capabilities like the [PassThroughSwConnector](#page-29-1) to make the required connections. Either way, this mapping fulfills or helps to fulfill the multiple mapping requirements that

15 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

[RS\\_AAG\\_00021,](#page-9-11) [AP\\_RS\\_AAG\\_00022,](#page-9-12) [AP\\_RS\\_AAG\\_00052,](#page-9-6) [AP\\_RS\\_-](#page-9-13) [AAG\\_00023,](#page-9-13) [AP\\_RS\\_AAG\\_00031,](#page-9-14) [AP\\_RS\\_AAG\\_00032,](#page-9-15) [AP\\_RS\\_AAG\\_-](#page-10-1)

*Status:* DRAFT

and Message according to [\[3\]](#page-6-5).c

*Status:* DRAFT

[Automotive API Gateway](#page-4-1)

*Status:* DRAFT

this specification item traces up to.

<span id="page-14-0"></span>**7.2 VSS**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00061](#page-9-3)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00062](#page-10-0)

in case it contains an invalid dynamic-filter.c

dynamic-filter combined with filters supported by

<span id="page-15-1"></span>**[AP\_SWS\_AAG\_00101] VSS Datatype Restrictions**

VSS datatype restrictions if one of the conditions is true:

that are not part of the unicode character set

value contains an array of a different size

<span id="page-15-3"></span>**[AP\_SWS\_AAG\_03403] Request to a Service that is not Offered**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00034,](#page-9-16) [AP\\_RS\\_AAG\\_00051](#page-9-7)

dThe [Automotive API Gateway](#page-4-1) shall consider a value of a VSS leaf as violating

• The value is not in the defined range of the defined VSS datatype according to

• For the leaf the *min* attribute is set and the value of the request is smaller than

• For the leaf the *max* attribute is set and the value of the request is bigger than

• The leaf has the datatype string and the value of the request contains characters

• For the leaf the *allowed* attribute is set and the value is not part of the specified

• For the leaf the datatype is an array type and the *arraysize* attribute is set and the

dWhen a client requests to read, update, or subscribe to a VSS leaf and the ServiceInterface of the [Associated Field](#page-5-1) / [Associated ClientServerOperation](#page-5-2) is currently not offered, the [Automotive API Gateway](#page-4-1) shall respond with an Error Message with the Error Reason *unavailable\_data* and the associated Error Number

<span id="page-15-2"></span>**[AP\_SWS\_AAG\_03324] Timestamp of a VISS Read Response and Subscription**

dThe [Automotive API Gateway](#page-4-1) shall set the timestamp of the data point within the VISS read success response and subscription event message to be the timestamp of

16 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00051,](#page-9-7) [AP\\_RS\\_AAG\\_00063](#page-10-2)

*Status:* DRAFT

[\[6\]](#page-6-8)

c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00001](#page-9-5)

the value of the *min* attribute

the value of the *max* attribute

allowed values

<span id="page-15-0"></span>**7.3 VISS Binding**

*Status:* DRAFT

and Message according to [\[3\]](#page-6-5).c

*Status:* DRAFT

when the network binding captured the value.c

**Event Message**

*Note: It is planned in a future release to add facilities for a more precise capture time.*

dFor the [Automotive API Gateway](#page-4-1) a client read request to a VSS leaf shall corre-

dIn case getting the value of an [Associated Field](#page-5-1) results in an error the value can not be retrieved. In this case the [Automotive API Gateway](#page-4-1) shall respond to the client that requested the read with a VISS Error Message with the Error Reason *service\_unavailable* and the associated Error Number and Message according to [\[3\]](#page-6-5).c

dFor the [Automotive API Gateway](#page-4-1) a client read request to a VSS branch shall

• If the value of leaves can not be retrieved they shall not be part of the response.

• If the value of no leaf can be retrieved an error response according to one of the

*Note: That together with* [\[AP\\_SWS\\_AAG\\_03310\]](#page-16-1) *this means it corresponds to reads*

*Note: The value of single leaves might not be retrievable e.g., because the associated ServiceInterface is not currently offered, because the client doesn't have the required authorization, or because the retrieval failed with an error. Still, all leaves that could*

17 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

*successfully be accessed are intended to be part of the response.*

<span id="page-16-2"></span>**[AP\_SWS\_AAG\_03311] VSS Branch Read Correponds to Single Reads**

*Currently it is not supported to have the original capture time of the value.*

<span id="page-16-1"></span>**[AP\_SWS\_AAG\_03310] VSS Leaf Read Corresponds To Field Get**

spond with getting the value of the [Associated Field](#page-5-1).c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00050](#page-9-17)

correspond with read requests to all leaves of that branch.

leaf errors shall be returned to the client.

<span id="page-16-0"></span>**7.3.1 VISS Read**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*of the associated fields of all leaves.*

**Additional information:**

c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033](#page-9-4)

<span id="page-16-3"></span>**[AP\_SWS\_AAG\_03401] Field Get Error**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00034](#page-9-16)

<span id="page-17-0"></span>**7.3.2 VISS Update**

*Status:* DRAFT

*Status:* DRAFT

<span id="page-17-1"></span>**7.3.3 VISS Subscription**

[Field](#page-5-1).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[Associated Field](#page-5-1).c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033](#page-9-4)

set to the *value* of the update request.c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00034](#page-9-16)

<span id="page-17-3"></span>**[AP\_SWS\_AAG\_03321] Mapping of an Update Request**

dA client update request to a VSS leaf of the [Automotive API Gateway](#page-4-1) shall correspond with a call of the [Associated ClientServerOperation](#page-5-2) with the argument

dIf a [ClientServerOperation](#page-28-2) that corresponds to a client update request returns an error the [Automotive API Gateway](#page-4-1) shall answer the associated VISS request with a VISS Error Message with the Error Reason *bad\_gateway*, the Error Number

dA successful client subscription without the *timebased* filter to a VSS leaf of the [Automotive API Gateway](#page-4-1) shall correspond with a subscription to the [Associated](#page-5-1)

<span id="page-17-5"></span>**[AP\_SWS\_AAG\_03381] Mapping of a Timebased Subscription Request**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00051,](#page-9-7) [AP\\_RS\\_AAG\\_00061](#page-9-3)

dA successful client subscription with the *timebased* filter to a VSS leaf of the [Au](#page-4-1)[tomotive API Gateway](#page-4-1) shall correspond with periodically getting the value of the

dA successful client unsubscribe request for a subscription to the [Automotive](#page-4-1) [API Gateway](#page-4-1) shall correspond to the termination of the subscription according to

18 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-17-6"></span>**[AP\_SWS\_AAG\_03404] Reaction to an Update Request Function Error**

502, and the Error Message "The upstream server response was an error.".c

<span id="page-17-2"></span>**[AP\_SWS\_AAG\_03320] Mapping of a Subscription Request**

<span id="page-17-4"></span>**[AP\_SWS\_AAG\_03331] Mapping of an Unsubscribe Request**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00051](#page-9-7)

[\[AP\\_SWS\\_AAG\\_03332\]](#page-18-2) or [\[AP\\_SWS\\_AAG\\_03382\]](#page-18-3).c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00051](#page-9-7)

<span id="page-18-2"></span>**[AP\_SWS\_AAG\_03332] Mapping of the Termination of a Subscription**

dThe termination of a subscription without the *timebased* filter to a VSS leaf offered by the [Automotive API Gateway](#page-4-1) shall correspond to an unsubscribe from the [Asso-](#page-5-1)

<span id="page-18-3"></span>**[AP\_SWS\_AAG\_03382] Mapping of the Termination of a Timebased Subscription**

dThe termination of a subscription with the *timebased* filter to a VSS leaf offered by the [Automotive API Gateway](#page-4-1) shall correspond to stopping the periodic getting of the value of the [Associated Field](#page-5-1) and stopping to send subscription update events to

dIf the authorization token has a expiration time the [Automotive API Gateway](#page-4-1) shall

dWhen a client successfully subscribes to a VSS leaf the [Automotive API Gateway](#page-4-1) shall send a subscription event to that client using the current value of the [Associated](#page-5-1)

*Note: This is not mandated by the VISS standard but is considered useful behavior of*

<span id="page-18-1"></span>**[AP\_SWS\_AAG\_03323] Conditions for Sending a VISS Subscription Event Mes-**

dThe [Automotive API Gateway](#page-4-1) shall send a VISS subscription event message to

• The updated value does not violate VSS datatype restrictions

19 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

• The Client is subscribed without the *timebased* filter to a VSS leaf

• The [Associated Field](#page-5-1) of that leaf receives an update

terminate active subscriptions when the clients authorization token expires.c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00051,](#page-9-7) [AP\\_RS\\_AAG\\_00061](#page-9-3)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00051](#page-9-7)

<span id="page-18-4"></span>**[AP\_SWS\_AAG\_20012] Subscription after Token Expiriation**

<span id="page-18-0"></span>**[AP\_SWS\_AAG\_03319] Initial Value of a Subscription**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00051](#page-9-7)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*the* [Automotive API Gateway](#page-4-1)*.*

*Status:* DRAFT

a Client under the following conditions:

([\[AP\\_SWS\\_AAG\\_00101\]](#page-15-1))

*Upstream requirements:* [AP\\_RS\\_AAG\\_00051](#page-9-7)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033](#page-9-4)

[ciated Field](#page-5-1).c

the client.c

[Field](#page-5-1).c

**sage**

• No change filter for the subscription applies

**sage for a Timebased subscription**

a Client under the following conditions:

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

c

c

*Skeleton.*

or the updated value satisfies the conditions of the change filter according to [\[2\]](#page-6-4)

<span id="page-19-0"></span>**[AP\_SWS\_AAG\_03383] Conditions for Sending a VISS Subscription Event Mes-**

dThe [Automotive API Gateway](#page-4-1) shall send a VISS subscription event message to

• Since the last VISS subscription event message that was sent for this subscription

• The value that the [Automotive API Gateway](#page-4-1) gets of the [Associated](#page-5-1) [Field](#page-5-1) does not violate VSS datatype restrictions ([\[AP\\_SWS\\_AAG\\_00101\]](#page-15-1))

or the value satisfies the conditions of the change filter according to [\[2\]](#page-6-4)

<span id="page-19-1"></span>**[AP\_SWS\_AAG\_03444] Reaction to Subscribed Fields Becoming Unavailable**

dIf a Service Interface becomes unavailable the [Automotive API Gateway](#page-4-1) shall send a VISS Error Message to the clients of all active subscriptions that contain at least one VSS leaf with a mapping to that service and terminate the subscriptions. In this case the Error Message shall contain the Error Reason "unavailable\_data" and the

*Note: The ServiceInterface can become unavailable e.g. if StopOffer is called in the*

dThe [Automotive API Gateway](#page-4-1) shall terminate active subscriptions after an implementation defined time after a successful VISS Subscribe request. The [Automotive](#page-4-1) [API Gateway](#page-4-1) shall send a VISS Error Message to the client of this subscription. In this case the Error Message shall contain the Error Reason *request\_timeout*, the Error

20 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033,](#page-9-4) [AP\\_RS\\_AAG\\_00051,](#page-9-7) [AP\\_RS\\_AAG\\_00061](#page-9-3)

• The Client is subscribed with the *timebased* filter to a VSS leaf

the *period* given in the *timebased* filter expired

*Upstream requirements:* [AP\\_RS\\_AAG\\_00034,](#page-9-16) [AP\\_RS\\_AAG\\_00051](#page-9-7)

associated Error Number and Message according to [\[3\]](#page-6-5).c

*Upstream requirements:* [AP\\_RS\\_AAG\\_00051,](#page-9-7) [AP\\_RS\\_AAG\\_00070](#page-10-3)

Number 408, and the Error Message "Subscription timed out.".c

<span id="page-19-2"></span>**[AP\_SWS\_AAG\_07001] Subscription Timeout**

• No change filter for the subscription applies

<span id="page-20-0"></span>**7.4 C++ Binding**

[tive API Gateway](#page-4-1).c

<span id="page-20-1"></span>**7.4.1 Field Read**

<span id="page-20-3"></span>**[AP\_SWS\_AAG\_09001] C++ Binding**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033](#page-9-4)

<span id="page-20-2"></span>**[AP\_SWS\_AAG\_09003] Binding of a Field Read**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00020,](#page-9-10) [AP\\_RS\\_AAG\\_00033](#page-9-4)

[SWS\_CM\_00199]) of the Service Skeleton class.

The value of the [Field](#page-28-1) shall be the returned value of the get handler.

dThe [Automotive API Gateway](#page-4-1) shall use the C++ binding as defined in [\[10,](#page-6-12) SWS Communication Management]. In case of conflicting specifications this specification shall take precedent over [\[10,](#page-6-12) SWS Communication Management] for the [Automo-](#page-4-1)

dThe getting of the value of a [Field](#page-28-1) of a [ServiceInterface](#page-29-0) with VISS deployment shall invoke the registered get handler (see [SWS\_CM\_00114]) of the Field class.

• In case a MethodCallProcessingMode of kPoll has been passed to the constructor of the Service Skeleton class (see [SWS\_CM\_00130]), the get handler shall only be executed upon a call to the ProcessNextMethodCall method (see

• In case a MethodCallProcessingMode of kEventSingleThread has been passed to the constructor of the Service Skeleton class (see [SWS\_CM\_00130]), the get handler shall only be executed upon completion of all previous calls to get

*Note: The specification regarding the MethodCallProcessingMode is similar to [SWS\_-*

21 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

*Status:* DRAFT

*Status:* DRAFT

handlers of that Skeleton.

*CM\_10338], [SWS\_CM\_10339].*

**Additional Information:**

c

<span id="page-21-0"></span>**7.4.2 ClientServerOperation Execution**

to get handlers of that skeleton.

*CM\_10306], [SWS\_CM\_10307].*

*Status:* DRAFT

[\[AP\\_SWS\\_AAG\\_03323\]](#page-18-1).

*a connected field.*

<span id="page-21-1"></span>**7.4.3 Subscription**

*Note: The return can either be a value or an error.*

<span id="page-21-2"></span>**[AP\_SWS\_AAG\_09005] Binding of Field Update**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00020,](#page-9-10) [AP\\_RS\\_AAG\\_00033](#page-9-4)

00119] is called successfully on the respective Field class.c

*Status:* DRAFT

**Additional Information:**

c

<span id="page-21-3"></span>**[AP\_SWS\_AAG\_09004] Binding of a ClientServerOperation Execution**

method (see [SWS\_CM\_00199]) of the Service Skeleton class.

dAn execution of a [ClientServerOperation](#page-28-2) in the role method of a [ServiceIn](#page-29-0)[terface](#page-29-0) with VISS deployment shall correspond to the execution of the service method (see [SWS\_CM\_00191]) that was generated for this [ClientServerOper](#page-28-2)[ation](#page-28-2). The content of the resolved Future returned by the service method shall cor-

• In case a MethodCallProcessingMode of kPoll has been passed to the constructor of the Service Skeleton class (see [SWS\_CM\_00130]), the service method shall only be executed upon a call to the ProcessNextMethodCall

• In case a MethodCallProcessingMode of kEventSingleThread has been passed to the constructor of the Service Skeleton class (see [SWS\_CM\_00130]), the service method shall only be executed upon completion of all previous calls

*Note: The specification regarding the MethodCallProcessingMode is similar to [SWS\_-*

dIn the context of the [Automotive API Gateway](#page-4-1) an [Associated Field](#page-5-1) shall be considered to receive an update when the Update function according to [SWS\_CM\_-

*Note: This will trigger required subscription event messages according to*

*Note: This specification is relevant for the programmed solution using a Skeleton. For the declarative approach the update of a field is expressed in relation to the update of*

22 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

*Upstream requirements:* [AP\\_RS\\_AAG\\_00022,](#page-9-12) [AP\\_RS\\_AAG\\_00033](#page-9-4)

respond to the return of the [ClientServerOperation](#page-28-2).

This chapter contains specification items that are only relevant in the declarative map-

dIf a [providedInterface](#page-29-2) of a [PPortPrototype](#page-29-3) of an [Automotive API Gate](#page-4-1)[way](#page-4-1) is referenced by the [providedOuterPort](#page-29-4) of a [PassThroughSwConnector](#page-29-1) the [Automotive API Gateway](#page-4-1) shall behave according to the semantics of that

*Note: In future releases closer elaborations are planned to better describe how the modelling can be used to create a declarative mapping to other ServiceInterfaces.*

*Note: In this situation it might still be desired to generate Skeletons*. *This is allowed but not mandated by the standard so that implementations of the declarative mapping*

dIf during the required interaction with the Service Interfaces due to a VISS request, the [Automotive API Gateway](#page-4-1) receives a ComErrc::kNetworkBindingFailure it shall reject the VISS request with an Error Message with the Error Reason *bad\_gateway*, the Error Number 502, and the Error Message "The upstream server response was

<span id="page-22-3"></span>**[AP\_SWS\_AAG\_03451] Network Binding Failure Reaction for Subscriptions**

dIf during the required interaction with the Service Interfaces due to active VISS subscriptions, the [Automotive API Gateway](#page-4-1) receives a Com-Errc::kNetworkBindingFailure it shall send a VISS Error Message to the clients of these subscriptions and terminate the subscriptions. In this case the Error Message shall contain the Error Reason *bad\_gateway*, the Error Number 502, and the Error Message

23 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-22-0"></span>**7.5 Declarative Mapping**

*Status:* DRAFT

[PassThroughSwConnector](#page-29-1).c

*Status:* DRAFT

*Status:* DRAFT

invalid.".c

<span id="page-22-1"></span>**[AP\_SWS\_AAG\_03301] Declarative Mapping**

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033](#page-9-4)

*have full freedom for their implementation.*

*Upstream requirements:* [AP\\_RS\\_AAG\\_00034](#page-9-16)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00034](#page-9-16)

"The upstream server response was invalid.".c

<span id="page-22-2"></span>**[AP\_SWS\_AAG\_03450] Network Binding Failure Reaction**

ping case.

<span id="page-23-4"></span>**[AP\_SWS\_AAG\_03452] Update Request with Invalid Data**

<span id="page-23-2"></span>**[AP\_SWS\_AAG\_02401] Reject Splitting of VSS Struct**

dIf a VISS Update request contains a value that after transformation is not valid according to the Service Interface that the VSS leaf is mapped to, the [Automotive API](#page-4-1) [Gateway](#page-4-1) shall reject the VISS request with an Error Message with the Error Reason *invalid\_data*, the Error Number 502, and the Error Message "The upstream server re-

dThe [Automotive API Gateway](#page-4-1) shall reject configurations where a single structured datatype on the VSS side is mapped to multiple types of other ServiceInterfaces.c

*Note: This still allows to do this mapping in code, it just excludes the declarative solu-*

*Note: This is currently not allowed because VSS leaves with struct type require atomic reading and writing of the leafs data and this can not be represented with the current configuration. Allowing this could therefore break the semantics of the VSS struct.*

dInvalid or unauthorized VISS requests shall not result in any interaction with the Ser-

This section defines behavior of this functional cluster during its life-cycle. Please note that there is a general behavior for ara::core::Initialize and ara::core::Deinitialize

In this first release of the [Automotive API Gateway](#page-4-1) the startup of the functional

24 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-23-3"></span>**[AP\_SWS\_AAG\_03302] Invalid and Unauthorized VISS Requests**

defined in [\[5\]](#page-6-7) by [SWS\_CORE\_90021] and [SWS\_CORE\_90022].

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-23-1"></span>**7.6.1 Startup**

cluster is not yet standardized.

*Upstream requirements:* [AP\\_RS\\_AAG\\_00033](#page-9-4)

<span id="page-23-0"></span>**7.6 Functional cluster life-cycle**

vice Interfaces of the [Automotive API Gateway](#page-4-1).c

sponse was invalid.".c

*tion.*

*Upstream requirements:* [AP\\_RS\\_AAG\\_00034](#page-9-16)

*Upstream requirements:* [AP\\_RS\\_AAG\\_00024](#page-9-18)

In this first release of the [Automotive API Gateway](#page-4-1) the shutdown of the functional

In this first release of the [Automotive API Gateway](#page-4-1) the reporting is not yet stan-

This functional cluster does not define any non-verbose log messages (i.e., modelled

This functional cluster does not define any violation messages (i.e., DLT messages

This functional cluster does not define any production errors (i.e., Diagnostic Events).

25 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

This functional cluster does not define any security events.

logged for Violations according to [SWS\_CORE\_00021]).

<span id="page-24-0"></span>**7.6.2 Shutdown**

<span id="page-24-1"></span>**7.7 Reporting**

<span id="page-24-2"></span>**7.7.1 Security Events**

<span id="page-24-3"></span>**7.7.2 Log Messages**

<span id="page-24-4"></span>**7.7.3 Violation Messages**

<span id="page-24-5"></span>**7.7.4 Production Errors**

DLT messages).

dardized.

cluster is not yet standardized.

This functional cluster does not define any C++ APIs for AUTOSAR Adaptive Applications. However, it offers an API for VISS clients as defined by the [VISS](#page-5-3) specification.

The [VISS](#page-5-3) client-server interactions are fully described in [VISS](#page-5-3) specification [\[11\]](#page-6-13). As transport protocols it can use HTTP, WebSocket and MQTT which interaction models

26 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-25-0"></span>**8 API specification**

are publically known.

The [Automotive API Gateway](#page-4-1) provides service interfaces which specification is

Service Interface the [Automotive API Gateway](#page-4-1) requires and provides are modeled

VISS Service Interfaces can be recognized by their VISS deployment and are offered as a VISS service to VISS clients. They are created according to [\[4\]](#page-6-6).

The ara::com Service Interfaces are used by the Gateway to interact with the

27 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

The [Automotive API Gateway](#page-4-1) has two kinds of Service Interfaces:

<span id="page-26-0"></span>**9 Service Interfaces**

out of the scope of standarization.

• ara::com Service Interfaces

vehicle internals.

• VISS Service Interfaces (only provided)

in ARXML as defined in [\[12\]](#page-6-14).

The [Automotive API Gateway](#page-4-1) at this moment does not specify any configuration.

28 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-27-0"></span>**10 Configuration**

<span id="page-28-0"></span>**A Mentioned Manifest Elements**

This chapter is generated.

argument (ordered)

possibleApError

*Class* **Field**

Set

*Class* **ClientServerOperation**

<span id="page-28-2"></span>*Referrable*

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface *Note* An operation declared within the scope of a client/server interface.

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

*Aggregated by* ApplicationInterface.command, *AtpClassifier*.atpFeature, ClientServerInterface.operation, Diagnostic

Interface.stop, PhmRecoveryActionInterface.recovery, [ServiceInterface](#page-29-0)[.method](#page-30-0)

ArgumentDataPrototype \* aggr An argument of this ClientServerOperation

fireAndForget Boolean 0..1 attr This attribute defines whether this method is a fire&forget

**Table A.1: ClientServerOperation**

*Note* This meta-class represents the ability to define a piece of data that can be accessed with read and/or

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

hasGetter Boolean 0..1 attr This attribute controls whether read access is foreseen to

hasNotifier Boolean 0..1 attr This attribute controls whether a notification semantics is

hasSetter Boolean 0..1 attr This attribute controls whether write access is foreseen to

**Table A.2: Field**

29 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-28-1"></span>write semantics. It is also possible to generate a notification if the value of the data changes.

this field.

this field.

foreseen to this field.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by* ApplicationInterface.attribute, *AtpClassifier*.atpFeature, [ServiceInterface](#page-29-0)[.field](#page-30-1)

*Referrable*, *Referrable*

*Attribute Type Mult. Kind Note*

possibleApError ApApplicationError \* ref This reference identifies AdaptivePlatformApplication

DataElementInterface.read, DiagnosticDataIdentifierInterface.read, DiagnosticDataIdentifierInterface. write, DiagnosticRoutineInterface.requestResult, DiagnosticRoutineInterface.start, DiagnosticRoutine

**Tags:**

Point.shortLabel

ServerOperation.

ApApplicationErrorSet \* ref This reference represents the ability to refer to an entire

method (true) or not (false).

ApplicationErrors separately.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=argument.shortName, argument.variation

Errors as a possible error raised by the enclosing Client

group of ApApplicationErrors as one model element instead of having to refer to all the represented Ap

vh.latestBindingTime=blueprintDerivationTime

*Class* **PPortPrototype**

*Class* **PassThroughSwConnector**

<span id="page-29-2"></span>provided Interface

providedOuter

requiredOuter Port

serviceInterface Element Mapping

<span id="page-29-4"></span>Port

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Composition

*Aggregated by AtpClassifier*.atpFeature, CompositionSwComponentType.connector

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

<span id="page-29-3"></span>*MultilanguageReferrable*, *PortPrototype*, *Referrable*

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-29-1"></span>**Table A.3: PPortPrototype**

*Note* This kind of SwConnector can be used inside a CompositionSwComponentType to connect two

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*, *MultilanguageReferrable*,

<span id="page-29-0"></span>**Table A.4: PassThroughSwConnector**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *Referrable*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

5

30 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

**Tags:**

Label

**Stereotypes:** isOfType

0..1 ref This represents the provided outer delegation Port

0..1 ref This represents the required outer delegation Port

\* ref Reference to a ServiceInterfaceElementMapping

PassThroughSwConnector.

context of a ServiceInterface.

xml.sequenceOffset=30

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

Prototype of the PassThroughSwConnector.

Prototype of the PassThroughSwConnector.

specifying the mapping of unequal named Service Interface elements of the two different ServiceInterfaces typing the two PortPrototypes which are referenced by the

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

delegation PortPrototypes.

*Referrable*, *SwConnector*

AbstractProvidedPort

AbstractRequiredPort

methods, events and fields.

*Attribute Type Mult. Kind Note*

ServiceInterface ElementMapping

Prototype

Prototype

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Attribute Type Mult. Kind Note*

context of a ServiceInterface.

xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=field.shortName, field.variationPoint.short

vh.latestBindingTime=blueprintDerivationTime

4

**Tags:**

Label

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

<span id="page-30-1"></span>field [Field](#page-28-1) \* aggr This represents the collection of fields defined in the

<span id="page-30-0"></span>method [ClientServerOperation](#page-28-2) \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

**Table A.5: ServiceInterface**

31 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Class* **ServiceInterface**

<span id="page-31-0"></span>**B Demands and constraints on Base Software**

This functional cluster defines no demands or constraints for the Base Software on which the AUTOSAR Adaptive Platform is running on (usually a POSIX-compatible

32 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

**(normative)**

operating system).

<span id="page-32-0"></span>**C Platform Extension Interfaces (normative)**

This functional cluster does not specify any Platform Extension Interfaces.

33 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-33-0"></span>**D Not implemented requirements**

sponding requirement specifications.

This functional cluster implements all functional requirements specified in the corre-

34 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

<span id="page-34-0"></span>**E History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

VSS Datatype Restrictions

**TOSAR Release R23-11 and R24-11**

<span id="page-34-2"></span>**E.1.1 Added Specification Items in R24-11**

**Number Heading**

[\[AP\\_SWS\\_AAG\\_-](#page-15-1)

[\[AP\\_SWS\\_AAG\\_-](#page-12-2)

[\[AP\\_SWS\\_AAG\\_-](#page-12-3)

[\[AP\\_SWS\\_AAG\\_-](#page-14-1)

[\[AP\\_SWS\\_AAG\\_-](#page-23-2)

[\[AP\\_SWS\\_AAG\\_-](#page-22-1)

[\[AP\\_SWS\\_AAG\\_-](#page-23-3)

[\[AP\\_SWS\\_AAG\\_-](#page-16-1)

[\[AP\\_SWS\\_AAG\\_-](#page-16-2)

[\[AP\\_SWS\\_AAG\\_-](#page-18-0)

[\[AP\\_SWS\\_AAG\\_-](#page-17-2)

[\[AP\\_SWS\\_AAG\\_-](#page-17-3)

[\[AP\\_SWS\\_AAG\\_-](#page-12-1)

[\[AP\\_SWS\\_AAG\\_-](#page-18-1)

[\[AP\\_SWS\\_AAG\\_-](#page-15-2)

[00101\]](#page-15-1)

[00102\]](#page-12-2)

[00103\]](#page-12-3)

[01001\]](#page-14-1)

[02401\]](#page-23-2)

[03301\]](#page-22-1)

[03302\]](#page-23-3)

[03310\]](#page-16-1)

[03311\]](#page-16-2)

[03319\]](#page-18-0)

[03320\]](#page-17-2)

[03321\]](#page-17-3)

[03322\]](#page-12-1)

[03323\]](#page-18-1)

[03324\]](#page-15-2)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-34-1"></span>**E.1 Constraint and Specification Item Changes between AU-**

Reject Update Requests Violating Datatype Restrictions

Read Values Violating Datatype Restrictions

Invalid and Unauthorized VISS Requests

VSS Leaf Read Corresponds To Field Get

VSS Branch Read Correponds to Single Reads

Cannot Update or Subscribe to VSS Branches

5

35 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

Conditions for Sending a VISS Subscription Event Message

Timestamp of a VISS Read Response and Subscription Event Message

Model Import of the VSS Catalog

Reject Splitting of VSS Struct

Initial Value of a Subscription

Mapping of a Subscription Request

Mapping of an Update Request

Declarative Mapping

4

Mapping of an Unsubscribe Request

subscription

Field Get Error

Mapping of the Termination of a Subscription

Mapping of a Timebased Subscription Request

Request to a Service that is not Offered

Network Binding Failure Reaction

Update Request with Invalid Data

Support VISS Server Capabilities

Subscription Timeout

Binding of a Field Read

Binding of Field Update

Rejection of Unsupported Filters

Malformed Subscription Request

5

36 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

VISS Definition

Authorization

C++ Binding

Reaction to an Update Request Function Error

Reaction to Subscribed Fields Becoming Unavailable

Network Binding Failure Reaction for Subscriptions

Binding of a ClientServerOperation Execution

Mapping of the Termination of a Timebased Subscription

Conditions for Sending a VISS Subscription Event Message for a Timebased

**Number Heading**

[\[AP\\_SWS\\_AAG\\_-](#page-17-4)

[\[AP\\_SWS\\_AAG\\_-](#page-18-2)

[\[AP\\_SWS\\_AAG\\_-](#page-17-5)

[\[AP\\_SWS\\_AAG\\_-](#page-18-3)

[\[AP\\_SWS\\_AAG\\_-](#page-19-0)

[\[AP\\_SWS\\_AAG\\_-](#page-16-3)

[\[AP\\_SWS\\_AAG\\_-](#page-15-3)

[\[AP\\_SWS\\_AAG\\_-](#page-17-6)

[\[AP\\_SWS\\_AAG\\_-](#page-19-1)

[\[AP\\_SWS\\_AAG\\_-](#page-22-2)

[\[AP\\_SWS\\_AAG\\_-](#page-22-3)

[\[AP\\_SWS\\_AAG\\_-](#page-23-4)

[\[AP\\_SWS\\_AAG\\_-](#page-11-6)

[\[AP\\_SWS\\_AAG\\_-](#page-19-2)

[\[AP\\_SWS\\_AAG\\_-](#page-20-3)

[\[AP\\_SWS\\_AAG\\_-](#page-20-2)

[\[AP\\_SWS\\_AAG\\_-](#page-21-3)

[\[AP\\_SWS\\_AAG\\_-](#page-21-2)

[\[AP\\_SWS\\_AAG\\_-](#page-11-3)

[\[AP\\_SWS\\_AAG\\_-](#page-11-4)

[\[AP\\_SWS\\_AAG\\_-](#page-11-5)

[\[AP\\_SWS\\_AAG\\_-](#page-12-4)

[03331\]](#page-17-4)

[03332\]](#page-18-2)

[03381\]](#page-17-5)

[03382\]](#page-18-3)

[03383\]](#page-19-0)

[03401\]](#page-16-3)

[03403\]](#page-15-3)

[03404\]](#page-17-6)

[03444\]](#page-19-1)

[03450\]](#page-22-2)

[03451\]](#page-22-3)

[03452\]](#page-23-4)

[04002\]](#page-11-6)

[07001\]](#page-19-2)

[09001\]](#page-20-3)

[09003\]](#page-20-2)

[09004\]](#page-21-3)

[09005\]](#page-21-2)

[20001\]](#page-11-3)

[20003\]](#page-11-4)

[20005\]](#page-11-5)

[20010\]](#page-12-4)

4

Subscription Removal of the Invalid Subscription

Reject Requests Addressing Non-Existent VSS Nodes

Denied Subscription

Subscription after Token Expiriation

Malformed Subscription Request

Malformed Time-based Filter Request

**Table E.1: Added Specification Items in R24-11**

37 of 37 Document ID 1116: AUTOSAR\_AP\_SWS\_AutomotiveAPIGateway

Invalid Dynamic-filter Request

Read Request with Filters

Change Filter Requests

<span id="page-36-0"></span>**E.1.2 Changed Specification Items in R24-11**

<span id="page-36-1"></span>**E.1.3 Deleted Specification Items in R24-11**

**Number Heading**

[\[AP\\_SWS\\_AAG\\_-](#page-13-0)

[\[AP\\_SWS\\_AAG\\_-](#page-18-4)

[\[AP\\_SWS\\_AAG\\_-](#page-13-1)

[\[AP\\_SWS\\_AAG\\_-](#page-13-2)

[\[AP\\_SWS\\_AAG\\_-](#page-12-5)

[\[AP\\_SWS\\_AAG\\_-](#page-13-3)

[\[AP\\_SWS\\_AAG\\_-](#page-13-4)

[\[AP\\_SWS\\_AAG\\_-](#page-14-2)

[\[AP\\_SWS\\_AAG\\_-](#page-14-3)

[20011\]](#page-13-0)

[20012\]](#page-18-4)

[20013\]](#page-13-1)

[20014\]](#page-13-2)

[20015\]](#page-12-5)

[20017\]](#page-13-3)

[20018\]](#page-13-4)

[20023\]](#page-14-2)

[20025\]](#page-14-3)

none

none