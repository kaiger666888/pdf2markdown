Specification of Intrusion

Adaptive Platform

**Document Change History**

1 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Detection System Manager for

• No content changes

• No content changes

• initial release

**Document Title**

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 978

Manager for Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Manager for Adaptive Platform

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other Functional Clusters](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-20-0) 21

[9 Service Interfaces](#page-24-0) 25

3 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

[8.1 API Common Data Types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 API Reference](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.1 EventReporter](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.2 TimestampProvider](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24

[7.1 Functional cluster life-cycle](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Event Generation](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.3 Reporting Mode](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.4 Filter Chain](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.4.1 Machine State Filter](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4.2 Sampling Filter](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4.3 Aggregation Filter](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.4 Threshold Filter](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.5 Qualification](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5 Timestamp](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.6 Propagation of QSEvs](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.7 Authenticity of Transmitted QSevs](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [7.8 Rate & Traffic Limitation](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.9 Access Control](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.10 Diagnostic Access](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.10.1 Access to Persisted Events](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [7.10.2 Reconfiguration of Reporting Mode](#page-18-2) . . . . . . . . . . . . . . 19 [7.11 IdsM Provided SEvs](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[2.1 Acronyms](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Abbreviations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . 7 [3.2 Further Applicable Specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Known limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Protocol layer dependencies](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

Manager for Adaptive Platform

[A Mentioned Manifest Elements](#page-25-0) 26

[B Interfaces to other Functional Clusters \(informative\)](#page-34-0) 35

4 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

[B.1 Overview](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [B.2 Interface Tables](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

Manager for Adaptive Platform

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Adaptive Functional Cluster IdsM.

This specification describes the functionality, API and the configuration for the

5 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Manager for Adaptive Platform

The Intrusion Detection System Manager handles security events

The Intrusion Detection System Reporter handles qualified secu-

ID. Instances of security event types are called security events

by IdsM instances and their configuration parameters.

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

Filter Chain A set of consecutive filters which is applied to Security Events-Intrusion Detection System An Intrusion Detection System is a security control which detects and processes security events.

reported by security sensors.

Security Extract The Security Extract specifies which security events are handled

<span id="page-5-7"></span>Security Event Type A security event type can be identified by its security event type

Security Events Onboard Security Events are instances of security event types

Security Event Memory A user defined diagnostic event memory which is independent

Qualified Security Events Security events which pass their filter chain are regarded as Qualified Security Events.

Security Operation Centre Organization of security and domain experts who are analyzing

**Table 2.1: Acronyms**

**Table 2.2: Abbreviations**

6 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

<span id="page-5-13"></span>DID Data Identifier according to Unified Diagnostic Services

Security Sensors BSW or SWC which report security events to the Idsm.

rity events received from Idsm instances.

and share the same security event type ID.

from the primary diagnostic event memory.

which are reported by BSW or SWC to the IdsM.

Process for handling a confirmed security incident

security events and contributing to mitigation of threats.

**Acronym Description:**

<span id="page-5-1"></span>**2.1 Acronyms**

Manager

porter

<span id="page-5-3"></span>Intrusion Detection System

Intrusion Detection System Re-

Security Incident and Event

<span id="page-5-2"></span>**2.2 Abbreviations**

**Abbreviation Description:**

<span id="page-5-5"></span>FC Functional Cluster

<span id="page-5-9"></span><span id="page-5-8"></span>SecXT Security Extract SEv Security Event

<span id="page-5-4"></span>SWCL Software Cluster

<span id="page-5-12"></span>DTC Diagnostics Trouble Code

IDS Intrusion Detection System

<span id="page-5-10"></span>QSEv Qualified Security Event Sem Security Event Memory

SOC Security Operation Centre

<span id="page-5-11"></span><span id="page-5-6"></span>IdsM Intrusion Detection System Manager IdsR Intrusion Detection System Reporter

SIEM Security Incident and Event Management

Management

Manager for Adaptive Platform

<span id="page-6-0"></span>**3 Related documentation**

please refer to the following documents:

security events.

<span id="page-6-5"></span>[3] Security Extract Template

<span id="page-6-7"></span>[5] Specification of Cryptography

AUTOSAR\_SWS\_Cryptography

<span id="page-6-2"></span>**3.2 Further Applicable Specification**

**IDS) [\[1\]](#page-6-3):** Specifies IDS system requirements.

<span id="page-6-3"></span>[1] Requirements on Intrusion Detection System AUTOSAR\_RS\_IntrusionDetectionSystem

AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-6-6"></span>[4] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

<span id="page-6-4"></span>[2] Specification of Intrusion Detection System Protocol AUTOSAR\_PRS\_IntrusionDetectionSystem

<span id="page-6-8"></span>[6] Specification of Intrusion Detection System Manager AUTOSAR\_SWS\_IntrusionDetectionSystemManager

AUTOSAR provides a core specification [\[4\]](#page-6-6) which is also applicable for [Intrusion](#page-5-3) [Detection System Manager](#page-5-3). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required spec-

7 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

ification for implementation of [Intrusion Detection System Manager](#page-5-3).

• **Security Extract Template [\[3\]](#page-6-5):** Specifies the Security Extract.

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

This document is part of the AUTOSAR IDS specification and covers the software specification for the Adaptive Platform. For other aspects of the IDS specification,

• **System Requirements Specification of Intrusion Detection System (RS**

• **Protocol Requirements on transmission of qualified security events (PRS IDS) [\[2\]](#page-6-4):** Specifies the communication protocol between for the transmission of

Manager for Adaptive Platform

<span id="page-7-0"></span>**4 Constraints and assumptions**

There are no known constraints and assumptions.

8 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

<span id="page-7-1"></span>**4.1 Known limitations**

There are no known limitations.

Manager for Adaptive Platform

<span id="page-8-0"></span>**5 Dependencies to other Functional Clusters**

<span id="page-8-1"></span>**5.1 Protocol layer dependencies**

protocol specified in PRS IDS [\[2\]](#page-6-4).

Crypto.

Security events generated via the IdsM API can be accessed using diagnostic services. Security events sent to the IdsR can be signed using a key modeled in FC

Security events generated via the IdsM API can be transmitted to the IdsR using the

9 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Manager for Adaptive Platform

[\[SWS\\_AIDSM\\_00002\]](#page-11-4)

[\[SWS\\_AIDSM\\_01201\]](#page-17-2)

[\[SWS\\_AIDSM\\_00301\]](#page-12-2) [\[SWS\\_AIDSM\\_00303\]](#page-12-3) [\[SWS\\_AIDSM\\_00304\]](#page-13-2) [\[SWS\\_AIDSM\\_00305\]](#page-13-3) [\[SWS\\_AIDSM\\_00306\]](#page-13-4)

[\[SWS\\_AIDSM\\_00101\]](#page-11-5) [\[SWS\\_AIDSM\\_00201\]](#page-12-4) [\[SWS\\_AIDSM\\_00202\]](#page-12-5)

[\[SWS\\_AIDSM\\_00502\]](#page-13-7)

[\[SWS\\_AIDSM\\_00601\]](#page-14-2) [\[SWS\\_AIDSM\\_00602\]](#page-14-3) [\[SWS\\_AIDSM\\_00603\]](#page-14-4) [\[SWS\\_AIDSM\\_00604\]](#page-14-5) [\[SWS\\_AIDSM\\_00605\]](#page-14-6) [\[SWS\\_AIDSM\\_00606\]](#page-14-7) [\[SWS\\_AIDSM\\_00607\]](#page-14-8)

[\[SWS\\_AIDSM\\_00702\]](#page-15-4)

[\[SWS\\_AIDSM\\_00803\]](#page-15-7) [\[SWS\\_AIDSM\\_00804\]](#page-16-2) [\[SWS\\_AIDSM\\_00805\]](#page-16-3) [\[SWS\\_AIDSM\\_00806\]](#page-16-4) [\[SWS\\_AIDSM\\_00807\]](#page-16-5)

[\[SWS\\_AIDSM\\_01002\]](#page-17-3)

[\[SWS\\_AIDSM\\_00901\]](#page-16-7) [\[SWS\\_AIDSM\\_00902\]](#page-16-8)

[\[SWS\\_AIDSM\\_01103\]](#page-17-5) [\[SWS\\_AIDSM\\_01104\]](#page-17-6)

[\[SWS\\_AIDSM\\_00302\]](#page-12-6)

[\[SWS\\_AIDSM\\_01303\]](#page-18-6)

<span id="page-9-0"></span>**6 Requirements Tracing**

means that this requirement is not fulfilled by this document.

<span id="page-9-15"></span>**[RS\_Ids\_00200]** Provide Interface for reporting SEv

<span id="page-9-2"></span>**[RS\_Ids\_00310]** Configure reporting mode per

instance

<span id="page-9-12"></span>**[RS\_Ids\_00510]** The IdsM shall allow to transmit

<span id="page-9-5"></span>**[RS\_Ids\_00610]** Configuration of qualification

filters for SEv

QSEv to the IdsR

<span id="page-9-3"></span>**[RS\_Ids\_00300]** Provide configurable filter chains

for qualifying SEv

**Requirement Description Satisfied by**

<span id="page-9-1"></span>**[RS\_Ids\_00100]** Initialization of the IdsM [\[SWS\\_AIDSM\\_00001\]](#page-11-3)

<span id="page-9-4"></span>**[RS\_Ids\_00301]** Provide multiple filter chains [\[SWS\\_AIDSM\\_00301\]](#page-12-2)

<span id="page-9-7"></span><span id="page-9-6"></span>**[RS\_Ids\_00320]** Support machine state filter [\[SWS\\_AIDSM\\_00401\]](#page-13-5) **[RS\_Ids\_00330]** Support sampling filter [\[SWS\\_AIDSM\\_00501\]](#page-13-6)

<span id="page-9-8"></span>**[RS\_Ids\_00340]** Support Aggregation filter [\[SWS\\_AIDSM\\_00600\]](#page-14-1)

<span id="page-9-9"></span>**[RS\_Ids\_00350]** Support Threshold filter [\[SWS\\_AIDSM\\_00701\]](#page-15-3)

<span id="page-9-16"></span><span id="page-9-11"></span><span id="page-9-10"></span>**[RS\_Ids\_00400]** Persist QSEv records [\[SWS\\_AIDSM\\_01301\]](#page-18-4) **[RS\_Ids\_00502]** Event Timestamps [\[SWS\\_AIDSM\\_00801\]](#page-15-5) **[RS\_Ids\_00503]** Timestamp Sources [\[SWS\\_AIDSM\\_00802\]](#page-15-6)

<span id="page-9-13"></span>**[RS\_Ids\_00505]** Authenticity of QSEvs [\[SWS\\_AIDSM\\_01001\]](#page-16-6)

<span id="page-9-14"></span>**[RS\_Ids\_00511]** Limit event rate and traffic [\[SWS\\_AIDSM\\_01101\]](#page-17-4)

<span id="page-9-17"></span>**[RS\_Ids\_00700]** Reconfiguration during run-time [\[SWS\\_AIDSM\\_01302\]](#page-18-5)

10 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Security Event Type and IdsM

The following tables reference the requirements specified in System Requirements Specification of Intrusion Detection System (RS IDS) [\[1\]](#page-6-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this

Manager for Adaptive Platform

[\[SWS\\_AIDSM\\_01402\]](#page-19-0) [\[SWS\\_AIDSM\\_01403\]](#page-19-1)

**Requirement Description Satisfied by**

<span id="page-10-0"></span>**[RS\_Ids\_00820]** IdsM Security Events [\[SWS\\_AIDSM\\_01401\]](#page-18-7)

11 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Manager for Adaptive Platform

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-1"></span>**7.1 Functional cluster life-cycle**

tion can initialize and deinitialize its ara::idsm library.

tialize or after ara::core::Deinitialize.

[ara::idsm::EventReporter](#page-21-2) object.

<span id="page-11-2"></span>**7.2 Event Generation**

Specifier.

[id](#page-32-0).c*[\(RS\\_Ids\\_00310\)](#page-9-2)*

process (if there is any) or other resource required by the IdsM.

Prototype of the SWCL. Generating new events involves three steps:

can optionally provide a timestamp, a counter, and/or context data.

PortPrototype referencing the event type as the parameter.

This chapter specifies the function behavior of the IdsM for the Adaptive Platform.

Using ara::core::Intitialize and ara::core::Deinitialize, the applica-

<span id="page-11-3"></span>**[SWS\_AIDSM\_00001]**{DRAFT} dWhen ara::core::Intitialize is called, IdsM shall read in the manifest information and prepare the access structures necessary to generate events from the application.c*[\(RS\\_Ids\\_00100\)](#page-9-1)* Access structures may encompass the communication channel between the application process and the stack

<span id="page-11-4"></span>**[SWS\_AIDSM\_00002]**{DRAFT} dWhen ara::core::Deinitialize is called, the IdsM shall close all accquired handles and free all access structures.c*[\(RS\\_Ids\\_00100\)](#page-9-1)*

The application is expected not to call any API of IdsM before ara::core::Inti-

[SWCL](#page-5-4)s and [FC](#page-5-5)s can generate new security events using the [IdsM](#page-5-6) API. All event types that can be generated by a [SWCL](#page-5-4) are configured in the manifest and linked to a Port-

1. Construct an InstanceSpecifier object using the shortName path of the

2. Construct an [ara::idsm::EventReporter](#page-21-2) object by passing the Instance-

3. Call the [ara::idsm::EventReporter::ReportEvent](#page-21-3) function on the

Using the [ara::idsm::EventReporter::ReportEvent](#page-21-3) function, an application

<span id="page-11-5"></span>**[SWS\_AIDSM\_00101]**{DRAFT} **Security Event Type** dEach [Security Event](#page-5-7) [Type](#page-5-7) is represented by one [SecurityEventDefinition](#page-31-0) object in the model and shall be uniquely identified by the model parameter [SecurityEventDefinition](#page-31-0)[.](#page-32-0)

12 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Manager for Adaptive Platform

[IdsM](#page-5-6) shall shall discard the context data from further

processing, transmission, and storage.

transmission or persisting of the [QSEv](#page-5-10).

[IdsM](#page-5-6) shall keep the context data for potential

data without further application of any filter chain.

[IdsM](#page-5-6) shall report or persist the [SEv](#page-5-8) with context data (if provided by the sensor) without further application of

<span id="page-12-4"></span>**[SWS\_AIDSM\_00201]**{DRAFT} **Reporting Mode** d[IdsM](#page-5-6) shall determine the default reporting mode of every reported [SEv](#page-5-8) from the [SecXT](#page-5-9) model parameter [Securi-](#page-31-1)

<span id="page-12-5"></span>**[SWS\_AIDSM\_00202]**{DRAFT} **Reporting Mode Options** d[IdsM](#page-5-6) shall handle reported [SEv](#page-5-8) depending on its reporting mode according to Table [Table](#page-12-7) [7.1.](#page-12-7)c*[\(RS\\_Ids\\_-](#page-9-2)*

OFF [IdsM](#page-5-6) shall discard the [SEv](#page-5-8) without further processing. BRIEF If the [SEv](#page-5-8) has been reported including context data,

DETAILED If the [SEv](#page-5-8) has been reported including context data,

BRIEF\_BYPASSING\_FILTERS [IdsM](#page-5-6) shall report or persist the [SEv](#page-5-8) without context

any filter chain.

**Table 7.1: Reporting Mode Filter Values**

Filter chains are configured using the [SecXT](#page-5-9) model element [SecurityEventFil-](#page-32-1)

<span id="page-12-2"></span>**[SWS\_AIDSM\_00301]**{DRAFT} **Filter chain selection** dWhen a [SEv](#page-5-8) is reported, the [IdsM](#page-5-6) shall apply the filter chain that is mapped to the [SecurityEventDefinition](#page-31-0) of the reported [SEv](#page-5-8) via the [SecurityEventContextMapping](#page-30-0).c*[\(RS\\_Ids\\_00300,](#page-9-3) [RS\\_-](#page-9-4)*

<span id="page-12-6"></span>**[SWS\_AIDSM\_00302]**{DRAFT} **Filter chain evaluation** d[IdsM](#page-5-6) shall evaluate the filter

<span id="page-12-3"></span>**[SWS\_AIDSM\_00303]**{DRAFT} **Possible Filters** dEach filter chain may consist of the

13 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

chain after evaluating the reporting mode.c*[\(RS\\_Ids\\_00610\)](#page-9-5)*

[tyEventContextProps](#page-31-1).[defaultReportingMode](#page-31-2).c*[\(RS\\_Ids\\_00310\)](#page-9-2)*

<span id="page-12-7"></span>*Reporting Mode Level Related Behavior*

<span id="page-12-0"></span>**7.3 Reporting Mode**

*[00310\)](#page-9-2)*

DE-

TAILED\_BYPASSING\_FILTERS

<span id="page-12-1"></span>**7.4 Filter Chain**

[terChain](#page-32-1).

*[Ids\\_00301\)](#page-9-4)*

following filters:

• MachineState Filter

• Aggregation Filter

• Forward-Every-nth Filter

Manager for Adaptive Platform

<span id="page-13-2"></span>**[SWS\_AIDSM\_00304]**{DRAFT} **Filter chain configuration** dEach filter can be activated by aggregating the respective Filter object at the [SecurityEventFilter-](#page-32-1)

<span id="page-13-3"></span>**[SWS\_AIDSM\_00305]**{DRAFT} **Filter chain order** d[IdsM](#page-5-6) shall evaluate all activated filter in the order MachineState Filter, Forward-Every-nth Filter, Aggregation Filter,

<span id="page-13-4"></span>**[SWS\_AIDSM\_00306]**{DRAFT} **Dropping of SEvs** dIf the evaluation of one filter leads to dropping the [SEv](#page-5-8), [IdsM](#page-5-6) shall not evaluate any additional filter.c*[\(RS\\_Ids\\_00300\)](#page-9-3)*

After successful evaluation of the configured filter chain, we define the security event

<span id="page-13-5"></span>**[SWS\_AIDSM\_00401]**{DRAFT} **Machine State Filter** dIf [IdsM](#page-5-6) evaluates the Machine State Filter and the current machine state equals one of the states referenced by [SecurityEventStateFilter](#page-33-0).[blockIfStateActiveAp](#page-33-1), then [IdsM](#page-5-6) shall drop the

<span id="page-13-6"></span>**[SWS\_AIDSM\_00501]**{DRAFT} **Sampling Filter** dIf [IdsM](#page-5-6) evaluates the sampling filter for a [SEv](#page-5-8), [IdsM](#page-5-6) shall drop all the [SEv](#page-5-8)s but every *n-th* per [SecurityEventDef](#page-31-0)[inition](#page-31-0), where n is defined by [SecurityEventOneEveryNFilter](#page-32-2).[n](#page-33-2).c*[\(RS\\_Ids\\_-](#page-9-7)*

An implementation will typically maintain one counter per [SecurityEventDefini](#page-31-0)[tion](#page-31-0) that will be incremented when an [SEv](#page-5-8) of given type is evaluated by the sampling filter. If the counter equals n the [SEv](#page-5-8) is not dropped and the counter is reset to 0.

<span id="page-13-7"></span>**[SWS\_AIDSM\_00502]**{DRAFT} **Sampling Filter Initialization** d[IdsM](#page-5-6) shall initialize the sampling filter for a [SEv](#page-5-8) so that the first received [SEv](#page-5-8) per [SecurityEventDefi](#page-31-0)[nition](#page-31-0) is forwarded.c*[\(RS\\_Ids\\_00330\)](#page-9-7)* Example: [SecurityEventOneEveryNFil](#page-32-2)[ter](#page-32-2).[n](#page-33-2) is set to 3 for a certain event type, then [SEv](#page-5-8)s 1, 4, 7, ... will be forwarded by the

14 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

[IdsM](#page-5-6) (1 describing the first [SEv](#page-5-8) reported after reset).

• Threshold Filter

[Chain](#page-32-1) object in the model.c*[\(RS\\_Ids\\_00300\)](#page-9-3)*

Threshold Filter.c*[\(RS\\_Ids\\_00300\)](#page-9-3)*

c*[\(RS\\_Ids\\_00300\)](#page-9-3)*

as qualified ([QSEv](#page-5-10)).

[SEv](#page-5-8).c*[\(RS\\_Ids\\_00320\)](#page-9-6)*

<span id="page-13-1"></span>**7.4.2 Sampling Filter**

*[00330\)](#page-9-7)*

<span id="page-13-0"></span>**7.4.1 Machine State Filter**

Manager for Adaptive Platform

All [SEv](#page-5-8) of a given type occurring within a configured time interval are aggregated into one [SEv](#page-5-8) with an additional counter information attached that indicates how often the

<span id="page-14-1"></span>**[SWS\_AIDSM\_00600]**{DRAFT} **Configuration of Aggregation Filter** dThe integrator shall configure the parameter [SecurityEventAggregationFilter](#page-30-1).aggregationIntervalLength to be the duration of the interval during which [SEv](#page-5-8)s of the

<span id="page-14-2"></span>**[SWS\_AIDSM\_00601]**{DRAFT} **No Event Forwarding During Interval** dThe aggregation filter shall not forward (i.e., to the next filter) any incoming [SEv](#page-5-8) during the aggre-

At the end of each aggregation interval, the aggregation filter shall implement the fol-

<span id="page-14-3"></span>**[SWS\_AIDSM\_00602]**{DRAFT} **End of Interval: No Event** dIf no [SEv](#page-5-8) of the same event type has been received by the aggregation filter in the past aggregation interval,

<span id="page-14-4"></span>**[SWS\_AIDSM\_00603]**{DRAFT} **End of Interval: One or More Events** dIf one or more [SEv](#page-5-8) of the same event type have been received by the aggregation filter in the past aggregation interval, a [SEv](#page-5-8) shall be forwarded to the next filter in the chain.c*[\(RS\\_Ids\\_-](#page-9-8)*

<span id="page-14-5"></span>**[SWS\_AIDSM\_00604]**{DRAFT} **End of Interval: Count** dIf the [SEv](#page-5-8) is forwarded to the next filter in the filter chain, the count parameter of the [SEv](#page-5-8) shall equal the sum of all count parameters of all [SEv](#page-5-8)s of given event type processed by the aggregation filter in

<span id="page-14-6"></span>**[SWS\_AIDSM\_00605]**{DRAFT} **End of Interval: First Context Data** dIf the [SEv](#page-5-8) is forwarded to the next filter in the filter chain and if [SecurityEventAggregation-](#page-30-1)[Filter](#page-30-1).[contextDataSource](#page-30-2) equals IDSM\_FILTERS\_CTX\_USE\_FIRST, then the context data shall equal the first context data of an [SEv](#page-5-8) of given type that has been

<span id="page-14-7"></span>**[SWS\_AIDSM\_00606]**{DRAFT} **End of Interval: Last Context Data** dIf the [SEv](#page-5-8) is forwarded to the next filter in the filter chain and if [SecurityEventAggregationFil](#page-30-1)[ter](#page-30-1).[contextDataSource](#page-30-2) equals IDSM\_FILTERS\_CTX\_USE\_LAST, then the context data shall equal the last context data of an [SEv](#page-5-8) of given type that has been received

<span id="page-14-8"></span>**[SWS\_AIDSM\_00607]**{DRAFT} **End of Interval: Timestamp** dIf the [SEv](#page-5-8) is forwarded to the next filter in the filter chain, the timestamp shall be taken from the same [SEv](#page-5-8) from which the context data comes from (configured via [SecurityEventAggrega-](#page-30-1)

Please note that if [SecurityEventAggregationFilter](#page-30-1).[contextDataSource](#page-30-2) equals IDSM\_FILTERS\_CTX\_USE\_LAST, then the reported or stored [QSEv](#page-5-10) will con-

15 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

received at the aggregation filter in the past time interval.c*[\(RS\\_Ids\\_00340\)](#page-9-8)*

at the aggregation filter in the past time interval.c*[\(RS\\_Ids\\_00340\)](#page-9-8)*

[tionFilter](#page-30-1).[contextDataSource](#page-30-2)).c*[\(RS\\_Ids\\_00340\)](#page-9-8)*

<span id="page-14-0"></span>**7.4.3 Aggregation Filter**

event occurred in the time interval.

gation interval.c*[\(RS\\_Ids\\_00340\)](#page-9-8)*

*[00340\)](#page-9-8)*

given type shall be aggregated.c*[\(RS\\_Ids\\_00340\)](#page-9-8)*

lowing logic for each [Security Event Type](#page-5-7):

no action shall be taken.c*[\(RS\\_Ids\\_00340\)](#page-9-8)*

the past time interval.c*[\(RS\\_Ids\\_00340\)](#page-9-8)*

Manager for Adaptive Platform

tain the context data of the *last* [SEv](#page-5-8) created in the configured time interval but the

<span id="page-15-3"></span>**[SWS\_AIDSM\_00701]**{DRAFT} **Event Dropping Below Threshold** dThe threshold filter shall drop an [SEv](#page-5-8) of given type if the sum of count parameters of all [SEv](#page-5-8)s of given type that were processed by the threshold filter in the current threshold interval is smaller than the configured parameter [SecurityEventThresholdFilter](#page-33-3)[.](#page-33-4)

<span id="page-15-4"></span>**[SWS\_AIDSM\_00702]**{DRAFT} **Event Forwarding Above Threshold** dThe threshold filter shall forward an [SEv](#page-5-8) of given type if the sum of count parameters of all [SEv](#page-5-8)s of given type that were processed by the threshold filter in the current threshold interval is equal to or greater than the configured parameter [SecurityEventThresholdFil-](#page-33-3)

After a [SEv](#page-5-8) has successfully passed the last configured filter of the filter chain, it is considered a [QSEv](#page-5-10). Depending on the configuration, the [QSEv](#page-5-10) can be transmitted to

<span id="page-15-5"></span>**[SWS\_AIDSM\_00801]**{DRAFT} **Timestamps are optional** dIf [IdsmInstance](#page-26-0)[.](#page-27-0) [timestampFormat](#page-27-0) is not set, [IdsM](#page-5-6) shall not add a timestamp to a [QSEv](#page-5-10) and shall ignore timestamps provided via the timestamp parameter of the event reporting inter-

<span id="page-15-6"></span>**[SWS\_AIDSM\_00802]**{DRAFT} **Timestamps provided by the stack** dIf [IdsmIn](#page-26-0)[stance](#page-26-0).[timestampFormat](#page-27-0) equals "'AUTOSAR"' and the [ara::idsm::EventRe](#page-21-3)[porter::ReportEvent](#page-21-3) function is called without a timestamp parameter, then Idsm shall add a timestamp from the TimeSync::TimeBaseResource referenced as [Id](#page-26-1)[sPlatformInstantiation](#page-26-1).[timeBase](#page-26-2) to stored and transmitted [QSEv](#page-5-10)s.c*[\(RS\\_Ids\\_-](#page-9-11)*

<span id="page-15-7"></span>**[SWS\_AIDSM\_00803]**{DRAFT} **Timestamp provided via event reporting interface** dIf [IdsmInstance](#page-26-0).[timestampFormat](#page-27-0) is set and the [ara::idsm::EventRe](#page-22-0)[porter::ReportEvent](#page-22-0) function is called with a timestamp parameter, then Idsm

16 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Timestamps are optional and can be provided to the [IdsM](#page-5-6) in different ways.

The format of the timestamp to be added is specified in [\[2\]](#page-6-4).

timestamp of the *first* [SEv](#page-5-8) created in the configured time interval.

<span id="page-15-0"></span>**7.4.4 Threshold Filter**

<span id="page-15-1"></span>**7.4.5 Qualification**

<span id="page-15-2"></span>**7.5 Timestamp**

face.c*[\(RS\\_Ids\\_00502\)](#page-9-10)*

*[00503\)](#page-9-11)*

the IdsR and/or persisted locally.

[thresholdNumber](#page-33-4).c*[\(RS\\_Ids\\_00350\)](#page-9-9)*

[ter](#page-33-3).[thresholdNumber](#page-33-4).c*[\(RS\\_Ids\\_00350\)](#page-9-9)*

Manager for Adaptive Platform

shall use this provided timestamp parameter for transmission or storage of the [QSEv](#page-5-10).c

<span id="page-16-2"></span>**[SWS\_AIDSM\_00804]**{DRAFT} **Timestamp provided via application software** dIf [IdsmInstance](#page-26-0).[timestampFormat](#page-27-0) does not equal "'AUTOSAR"' and the [ara::](#page-21-3) [idsm::EventReporter::ReportEvent](#page-21-3) function is called without a timestamp parameter, then [IdsM](#page-5-6) shall add a timestamp that is provided by a application software

<span id="page-16-3"></span>**[SWS\_AIDSM\_00805]**{DRAFT} **Timestamp configured but not provided** dIf [IdsmInstance](#page-26-0).[timestampFormat](#page-27-0) does not equal "'AUTOSAR"', but the [ara::](#page-21-3) [idsm::EventReporter::ReportEvent](#page-21-3) function is called without a timestamp parameter and no TimestampProvider has been registered, then [IdsM](#page-5-6) shall not add

<span id="page-16-4"></span>**[SWS\_AIDSM\_00806]**{DRAFT} **Truncation of timestamp parameter** dIf the [ara::](#page-22-1) [idsm::EventReporter::ReportEvent](#page-22-1) function is called with a timestamp parameter, then [IdsM](#page-5-6) shall truncate this value by the 2 most-significant bits, i.e., only keep

<span id="page-16-5"></span>**[SWS\_AIDSM\_00807]**{DRAFT} **Timestamp Provider** dThe TimestampProvider SWCL shall register a callback using the function [ara::idsm::RegisterTimes-](#page-23-1)

Please note that while the TimestampProvider API is specified, the integration and

<span id="page-16-7"></span>**[SWS\_AIDSM\_00901]**{DRAFT} **QSEv transmission** dIf a [PlatformModuleEther](#page-28-0)[netEndpointConfiguration](#page-28-0) is aggregated at the [IdsPlatformInstantiation](#page-26-1) in the role [networkInterface](#page-26-3), [IdsM](#page-5-6) shall transmit [QSEv](#page-5-10)s using the IDS protocol defined in [\[2\]](#page-6-4) to the endpoint configured via the [PlatformModuleEthernetEnd-](#page-28-0)

<span id="page-16-8"></span>**[SWS\_AIDSM\_00902]**{DRAFT} **Message ID** d[IdsM](#page-5-6) shall set the Message ID field of

[IdsM](#page-5-6) can optionally protect the authenticity of transmitted [QSEv](#page-5-10)s using cryptographic

<span id="page-16-6"></span>**[SWS\_AIDSM\_01001]**{DRAFT} **Signing QSEv** dIf an [IdsmSignatureSupportAp](#page-28-1) is aggregated at the [IdsmInstance](#page-26-0) in the role [signatureSupportAp](#page-27-1), then [IdsM](#page-5-6)

17 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

the IDS Message Separation Header to all zero (0x00000000).c*[\(RS\\_Ids\\_00510\)](#page-9-12)*

[tampProvider](#page-23-1). The callback shall return a timestamp.c*[\(RS\\_Ids\\_00503\)](#page-9-11)*

configuration of the TimestampProvider remains stack-vendor specific.

through the TimestampProvider callback to the [QSEv](#page-5-10).c*[\(RS\\_Ids\\_00503\)](#page-9-11)*

a timestamp to the [QSEv](#page-5-10).c*[\(RS\\_Ids\\_00503\)](#page-9-11)*

<span id="page-16-0"></span>**7.6 Propagation of QSEvs**

signatures.

[pointConfiguration](#page-28-0).c*[\(RS\\_Ids\\_00510\)](#page-9-12)*

<span id="page-16-1"></span>**7.7 Authenticity of Transmitted QSevs**

the 62 least-significant bits for further use.c*[\(RS\\_Ids\\_00503\)](#page-9-11)*

*[\(RS\\_Ids\\_00503\)](#page-9-11)*

Manager for Adaptive Platform

shall attach a cryptographic signature to each [QSEv](#page-5-10) transmitted to the IdsR and to each

Over which data the signature shall be computed and how the signature shall be included in the message transmitted to the [IdsR](#page-5-11) is specified in [\[2\]](#page-6-4). Which signature primitive and which key shall be used can be configured in using the [IdsmSigna-](#page-28-1)

<span id="page-17-3"></span>**[SWS\_AIDSM\_01002]**{DRAFT} **Primitive and Key** d[IdsM](#page-5-6) shall use the signing algorithm specified in the parameter [IdsmSignatureSupportAp](#page-28-1).[cryptoPrimitive](#page-28-2) and the key identified by the [CryptoKeySlot](#page-25-1) that is referenced by [IdsmSignature-](#page-28-1)

The naming scheme for the signature algorithm to be used is specified in SWS Cryp-

<span id="page-17-4"></span>**[SWS\_AIDSM\_01101]**{DRAFT} **Rate and Traffic Limitation** dBefore sending a [QSEv](#page-5-10) to the IdsR, [IdsM](#page-5-6) shall apply rate and traffic limitation that can lead to dropping the

<span id="page-17-5"></span>**[SWS\_AIDSM\_01103]**{DRAFT} **Rate Limitation** d[IdsM](#page-5-6) shall drop an [QSEv](#page-5-10) from transmission, if its transmission would cause the number of [QSEv](#page-5-10)s transmitted in the current interval, which is specified in [IdsmRateLimitation](#page-27-2).[timeInterval](#page-27-3), to exceed the maximum number of transmission configured as [IdsmRateLimitation](#page-27-2).[max-](#page-27-4)

<span id="page-17-6"></span>**[SWS\_AIDSM\_01104]**{DRAFT} **Traffic Limitation** d[IdsM](#page-5-6) shall drop an [QSEv](#page-5-10) from transmission, if its transmission would cause the number of bytes transmitted in the current interval, which is specified in [IdsmTrafficLimitation](#page-28-4).[timeInterval](#page-28-5), to exceed the maximum number of bytes configured as [IdsmTrafficLimitation](#page-28-4)[.](#page-28-6)

The generation of security events is subject to access control, i.e., which event types can be generated by a specific [SWCL](#page-5-4) can be limited through configuration. Access

<span id="page-17-2"></span>**[SWS\_AIDSM\_01201]**{DRAFT} d[IdsM](#page-5-6) shall restrict the event types a [Process](#page-29-0) can generate to those [SecurityEventDefinition](#page-31-0)s referenced by the [Process](#page-29-0) in the

The TimestampProvider interface also needs to be subject to access control in order to prevent malicious or compromised applications from providing wrong timestamps

18 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

locally persisted [QSEv](#page-5-10).c*[\(RS\\_Ids\\_00505\)](#page-9-13)*

[SupportAp](#page-28-1) in the role [keySlot](#page-28-3).c*[\(RS\\_Ids\\_00505\)](#page-9-13)*

[tureSupportAp](#page-28-1) model element:

<span id="page-17-0"></span>**7.8 Rate & Traffic Limitation**

[EventsInInterval](#page-27-4).c*[\(RS\\_Ids\\_00511\)](#page-9-14)*

[maxBytesInInterval](#page-28-6).c*[\(RS\\_Ids\\_00511\)](#page-9-14)*

Control is enforced by IAM on the Adaptive Platform.

role [securityEvent](#page-29-1) in the manifest.c*[\(RS\\_Ids\\_00200\)](#page-9-15)*

[QSEv](#page-5-10).c*[\(RS\\_Ids\\_00511\)](#page-9-14)*

<span id="page-17-1"></span>**7.9 Access Control**

tography [\[5\]](#page-6-7).

Manager for Adaptive Platform

to the [IdsM](#page-5-6) In order to support project specific TimestampProvider (e.g., hardware or driver-based), access control to the TimestampProvider is out of scope of this

[IdsM](#page-5-6) allows diagnostic access to support two use-cases: First, persisted events can be read via diagnostic access. Second, a reconfiguration of the reporting mode via

Each security event references a diagnostic event, which in turn references a [DTC](#page-5-12).

<span id="page-18-4"></span>**[SWS\_AIDSM\_01301]**{DRAFT} **Access to Persisted Events** dIf an event has been successfully qualified and the event is configured to be persisted (i.e., [Securi](#page-31-1)[tyEventContextProps](#page-31-1).[persistentStorage](#page-31-3) == 1), then [IdsM](#page-5-6) shall qualify the [DTC](#page-5-12) referenced by the event and add the event data as a snapshot record to it.c*[\(RS\\_-](#page-9-16)*

[IdsM](#page-5-6) standardizes a [DID](#page-5-13) for reading and changing the reporting mode of events during

<span id="page-18-5"></span>**[SWS\_AIDSM\_01302]**{DRAFT} **Get current reporting mode** d[IdsM](#page-5-6) shall provide a diagnostic service GetReportingMode(SecurityEventDefinition.id) that returns the current reporting mode of the queried [SecurityEventDefinition](#page-31-0).c*[\(RS\\_-](#page-9-17)*

<span id="page-18-6"></span>**[SWS\_AIDSM\_01303]**{DRAFT} **Set current reporting mode** d[IdsM](#page-5-6) shall provide a diagnostic service SetReportingMode(SecurityEventDefinition.id, ReportingMode) that sets the reporting mode of the given [SecurityEventDefini-](#page-31-0)

<span id="page-18-7"></span>**[SWS\_AIDSM\_01401]**{DRAFT} **IdsM Provided SEvs** dThe security events reported

19 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

by [IdsM](#page-5-6) module are listed in [SWS\_IdsM\_91015] in [\[6\]](#page-6-8).c*[\(RS\\_Ids\\_00820\)](#page-10-0)*

specification and has to be enforced in a project-specific way.

<span id="page-18-0"></span>**7.10 Diagnostic Access**

diagnostic access is possible.

*[Ids\\_00400\)](#page-9-16)*

runtime.

*[Ids\\_00700\)](#page-9-17)*

[tion](#page-31-0).c*[\(RS\\_Ids\\_00700\)](#page-9-17)*

<span id="page-18-3"></span>**7.11 IdsM Provided SEvs**

[IdsM](#page-5-6) itself can also be used as a Security Event sensor.

<span id="page-18-1"></span>**7.10.1 Access to Persisted Events**

<span id="page-18-2"></span>**7.10.2 Reconfiguration of Reporting Mode**

Manager for Adaptive Platform

Please note that the term buffer refers to the memory in which event and context

<span id="page-19-0"></span>**[SWS\_AIDSM\_01402]**{DRAFT} **Buffer availability** d[IdsM](#page-5-6) shall ensure that [IdsM](#page-5-6) internal events can be processed even though no buffers are available.c*[\(RS\\_Ids\\_00820\)](#page-10-0)* An implementation could achieve this by, e.g., pre-allocating memory buffers for [IdsM](#page-5-6)

<span id="page-19-1"></span>**[SWS\_AIDSM\_01403]**{DRAFT} **Bypass limitation filter** d[IdsM](#page-5-6) internal [SEv](#page-5-8)s shall not

20 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

data is stored, independent of the concrete implementation.

be filtered by rate and traffic limitation filter.c*[\(RS\\_Ids\\_00820\)](#page-10-0)*

provided events.

Manager for Adaptive Platform

<span id="page-20-0"></span>**8 API specification**

**[SWS\_AIDSM\_10201]**{DRAFT} d

**[SWS\_AIDSM\_10202]**{DRAFT} d

*Kind:* type alias *Symbol:* TimestampType *Scope:* namespace ara::idsm

*Derived from:* std::uint64\_t

**[SWS\_AIDSM\_10203]**{DRAFT} d

*Scope:* namespace ara::idsm

*Header file:* #include "ara/idsm/common.h"

*Kind:* type alias *Symbol:* CountType

*Derived from:* std::uint16\_t

<span id="page-20-3"></span>*Kind:* type alias *Symbol:* ContextDataType *Scope:* namespace ara::idsm *Derived from:* ara::core::Span<std::uint8\_t>

c*()*

c*()*

c*()*

<span id="page-20-1"></span>**8.1 API Common Data Types**

*Header file:* #include "ara/idsm/common.h"

*Header file:* #include "ara/idsm/common.h"

<span id="page-20-2"></span>respectively

*Syntax:* using ara::idsm::ContextDataType = ara::core::Span<std::uint8\_t>;

*Description:* ContextDataType used for sending context data to the IdsM .

*Syntax:* using ara::idsm::TimestampType = std::uint64\_t;

*Syntax:* using ara::idsm::CountType = std::uint16\_t;

*Description:* TimestampType used for setting optional sensor-specific timestamp for events. *Notes:* Only 62 least-significant bits are used as timestamp value and stored or transmitted,

*Description:* CountType used for setting optional count for events pre-qualified by sensors .

21 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Manager for Adaptive Platform

reported by this EventReporter object

<span id="page-21-0"></span>**8.2 API Reference**

<span id="page-21-1"></span>**8.2.1 EventReporter**

*Kind:* class

c*()*

c*()*

c*()*

**[SWS\_AIDSM\_10101]**{DRAFT} d

<span id="page-21-2"></span>*Symbol:* EventReporter *Scope:* namespace ara::idsm

**[SWS\_AIDSM\_10301]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

**[SWS\_AIDSM\_10302]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*DIRECTION NOT DEFINED*

*Syntax:* class ara::idsm::EventReporter {...};

*Description:* Class for reporting security events to the IdsM .

*Symbol:* EventReporter(const ara::core::InstanceSpecifier &eventType)

Specifier &eventType) noexcept;

instance specified of the event type .

*Syntax:* ara::idsm::EventReporter::EventReporter (const ara::core::Instance

*Parameters (in):* eventType InstanceSpecifier of the EventDefinition to be

*Description:* Construct a new Event Reporter object. Called by the sensor for each event type using the

*Syntax:* void ara::idsm::EventReporter::ReportEvent (const CountType=1)

22 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

CountType –

*Header file:* #include "ara/idsm/event\_reporter.h"

*Scope:* [class ara::idsm::EventReporter](#page-21-2)

*Header file:* #include "ara/idsm/event\_reporter.h"

*Symbol:* ReportEvent(const CountType=1) *Scope:* [class ara::idsm::EventReporter](#page-21-2)

<span id="page-21-3"></span>noexcept;

*Header file:* #include "ara/idsm/event\_reporter.h" *Description:* Create a new security event at the IdsM. . Manager for Adaptive Platform

**[SWS\_AIDSM\_10303]**{DRAFT} d

*Scope:* [class ara::idsm::EventReporter](#page-21-2)

*Header file:* #include "ara/idsm/event\_reporter.h"

*Scope:* [class ara::idsm::EventReporter](#page-21-2)

*Header file:* #include "ara/idsm/event\_reporter.h"

<span id="page-22-1"></span>CountType=1)

noexcept;

*Header file:* #include "ara/idsm/event\_reporter.h"

*Parameters (in):* contextData context data

timestamp at the IdsM. .

*Scope:* [class ara::idsm::EventReporter](#page-21-2)

*Symbol:* ReportEvent(const TimestampType timestamp, const CountType=1)

*Parameters (in):* timestamp application provided timestamp

CountType –

*Description:* Create a new security event with a sensor-provided timestamp at the IdsM. .

*Symbol:* ReportEvent(const ContextDataType &contextData, const CountType=1)

CountType –

*Description:* Create a new security event with sensor-provided context data at the IdsM. .

*Parameters (in):* contextData context data

*Syntax:* void ara::idsm::EventReporter::ReportEvent (const [ContextDataType](#page-20-3) &contextData, const CountType=1) noexcept;

*Symbol:* ReportEvent(const ContextDataType &contextData, const TimestampType timestamp, const

*Syntax:* void ara::idsm::EventReporter::ReportEvent (const [ContextDataType](#page-20-3)

*Description:* Create a new security event with sensor-provided context data and with a sensor-provided

23 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

CountType –

&contextData, const [TimestampType](#page-20-2) timestamp, const CountType=1)

timestamp application provided timestamp

*Syntax:* void ara::idsm::EventReporter::ReportEvent (const [TimestampType](#page-20-2) timestamp, const CountType=1) noexcept;

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

**[SWS\_AIDSM\_10304]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

**[SWS\_AIDSM\_10305]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*DIRECTION NOT DEFINED*

*DIRECTION NOT DEFINED*

*DIRECTION NOT DEFINED*

c*()*

c*()*

c*()*

<span id="page-22-0"></span>Manager for Adaptive Platform

<span id="page-23-0"></span>**8.2.2 TimestampProvider**

*Kind:* function

*Return value:* None

c*()*

**[SWS\_AIDSM\_20101]**{DRAFT} d

*Scope:* namespace ara::idsm

*Symbol:* RegisterTimestampProvider(std::function< TimestampType()> callback)

[Type\(](#page-20-2))> callback);

*Description:* Register a callback for providing timestamps to the IdsM .

*Header file:* #include "ara/idsm/timestamp\_provider.h"

*Syntax:* void ara::idsm::RegisterTimestampProvider (std::function< [Timestamp](#page-20-2)

*Parameters (in):* callback std::function callback that provides a timestamp to

24 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

<span id="page-23-1"></span>the IdsM

Manager for Adaptive Platform

<span id="page-24-0"></span>**9 Service Interfaces**

IdsM does not provide any service interfaces.

25 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

Manager for Adaptive Platform

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

provided and larger then 0. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

Type and cryptoAlgId.

**Tags:**atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=candidate

contains "Undefined" then mSlotCapacity must be

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

<span id="page-25-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

allocateShadow

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

Copy

*Class* **CryptoKeySlot**

*Aggregated by* CryptoProvider.keySlot

directly in the scope of describing specific meta-model semantics.

**Tags:**atp.ManifestKind=MachineManifest *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

slotType CryptoKeySlotType Enum

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-25-1"></span>Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

**Table A.1: CryptoKeySlot**

26 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

Manager for Adaptive Platform

\* ref This association contains the network configuration that shall be applied to an instance of an IDS entity.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

the context of reporting security events..

0..1 ref This reference identifies the meta-class that defines the

atp.Splitkey=idsmModuleInstantiation

**Stereotypes:** atpSplitable; atpVariation

LimitationFilter.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

attributes for the IdsM configuration on a specific

for all security events on the related EcuInstance.

atp.Splitkey=rateLimitationFilter.idsmRateLimitation, rate

**Tags:**atp.Status=candidate

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Status=candidate

machine.

[IdsmRateLimitation](#page-27-2) 0..1 ref This reference identifies the applicable rate limitation filter

**Tags:**

**Tags:**

5

27 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

atp.Splitkey=timeBase.timeBaseResource, time

**Tags:**atp.Status=candidate

Base.variationPoint.shortLabel atp.Status=candidate

resource.

**Tags:**

*Class IdsPlatformInstantiation* (abstract)

<span id="page-26-1"></span>detection system.

[PlatformModule](#page-28-0) [EthernetEndpoint](#page-28-0) [Configuration](#page-28-0)

*Subclasses* IdsmModuleInstantiation

*Class* **IdsmInstance**

**Tags:**

*Aggregated by* ARPackage.element

IdsmModule Instantiation

idsmModule Instantiation

rateLimitation Filter

<span id="page-26-3"></span>network Interface **Tags:**atp.Status=candidate

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IntrusionDetectionSystem *Note* This meta-class acts as an abstract base class for platform modules that implement the intrusion

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

<span id="page-26-2"></span>timeBase TimeBaseResource 0..1 ref This reference identifies the applicable time base

<span id="page-26-0"></span>**Table A.2: IdsPlatformInstantiation**

*Note* This meta-class provides the ability to create a relation between an EcuInstance and a specific class of

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *IdsCommonElement*, *MultilanguageReferrable*,

idsmInstanceId PositiveInteger 0..1 attr This attribute is used to provide a source identification in

atp.recommendedPackage=IdsmInstanceToEcuInstanceMappings

filters for security events that apply for all security events reported on the referenced EcuInstance.

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *Referrable*

Manager for Adaptive Platform

shall add a signature to the QSEv messages it sends onto the network. The cryptographic algorithm and key to be used for this signature is further specified by the aggregated meta-class specifically for the Adaptive

add a timestamp to the QSEv messages it sends onto the network. I.e., if this attribute does not exist, no timestamp

0..1 aggr The existence of this aggregation specifies that the IdsM

4

Platform.

String 0..1 attr The existence of this attribute specifies that the IdsM shall

avoid collisions.

[IdsmTrafficLimitation](#page-28-4) 0..1 ref This reference identifies the applicable traffic limitation

**Tags:**

security events are dropped if the number of events (of any type) processed within a configurable time

PositiveInteger 1 attr This attribute configures the threshold for dropping

interval.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

<span id="page-27-2"></span>**Table A.3: IdsmInstance**

*Note* This meta-class represents the configuration of a rate limitation filter for security events. This means that

<span id="page-27-3"></span>timeInterval Float 1 attr This attribute configures the length of the time interval in

**Table A.4: IdsmRateLimitation**

28 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

*Base ARObject*, *AbstractSecurityIdsmInstanceFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

**Tags:**atp.Status=candidate

atp.Status=candidate

**Tags:**

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Splitkey=signatureSupportAp

shall be added to the QSEv messages.

defines a proprietary timestamp format.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The content of this attribute further specifies the timestamp format as follows: - "AUTOSAR" defines AUTOSAR standardized timestamp format according to the Synchronized Time-Base Manager - Any other string

Note: A string defining a proprietary timestamp format shall be prefixed by a company-specific name fragment to

filter for all security events on the related EcuInstance.

atp.Splitkey=trafficLimitationFilter.idsmTrafficLimitation, trafficLimitationFilter.variationPoint.shortLabel

security events if the number of all processed security events exceeds the threshold in the respective time

seconds for dropping security events if the number of all processed security events exceeds the configurable threshold within the respective time interval.

*Class* **IdsmInstance**

[Ap](#page-28-1)

<span id="page-27-1"></span>[IdsmSignatureSupport](#page-28-1)

signature SupportAp

<span id="page-27-0"></span>timestamp Format

trafficLimitation

<span id="page-27-4"></span>maxEventsIn Interval

*Class* **IdsmRateLimitation**

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* IdsmProperties.rateLimitationFilter

window is greater than a configurable threshold.

Filter

Manager for Adaptive Platform

used for providing authentication information in QSEv messages. The content of this attribute shall comply to the "Cryptographic Primitives Naming Convention".

security events if the size of all processed security events exceeds the threshold in the respective time interval.

seconds for dropping security events if the size of all processed security events exceeds the configurable threshold within the respective time interval.

by the cryptographic algorithm for providing authentication information in QSEv messages.

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

<span id="page-28-0"></span>**Tags:**atp.Status=candidate

*Class* **IdsmSignatureSupportAp**

*Aggregated by* [IdsmInstance](#page-26-0)[.signatureSupportAp](#page-27-1)

*Class* **IdsmTrafficLimitation**

<span id="page-28-6"></span>maxBytesIn Interval

*Base ARObject*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Class* **PlatformModuleEthernetEndpointConfiguration**

communication on a VLAN.

*Attribute Type Mult. Kind Note*

Implementation

*Aggregated by* ARPackage.element

*Aggregated by* IdsmProperties.trafficLimitationFilter

*Note* This meta-class defines, for the Adaptive Platform, the cryptographic algorithm and key to be used by the

<span id="page-28-2"></span>cryptoPrimitive String 1 attr This attribute defines the cryptographic algorithm to be

<span id="page-28-3"></span>keySlot [CryptoKeySlot](#page-25-1) 0..1 ref This reference denotes the cryptographic key to be used

<span id="page-28-4"></span>**Table A.5: IdsmSignatureSupportAp**

*Note* This meta-class represents the configuration of a traffic limitation filter for Security Events. This means

*Base ARObject*, *AbstractSecurityIdsmInstanceFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

processed within a configurable time window is greater than a configurable threshold.

<span id="page-28-5"></span>timeInterval Float 0..1 attr This attribute configures the length of the time interval in

**Table A.6: IdsmTrafficLimitation**

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address of the

5

29 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

**Tags:**atp.recommendedPackage=PlatformModuleEndpointConfigurations *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Element*, *PlatformModuleEndpointConfiguration*, *Referrable*

that security events are dropped if the size (in terms of bandwidth) of security events (of any type)

PositiveInteger 0..1 attr This attribute configures the threshold for dropping

<span id="page-28-1"></span>IdsM instance for providing signature information in QSEv messages.

Manager for Adaptive Platform

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

4

tcpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a tcp port number. udpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a udp port number. **Table A.7: PlatformModuleEthernetEndpointConfiguration**

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent [SecurityEventDefinition](#page-31-0) \* ref The reference identifies the collection of SecurityEvents

**Table A.8: Process**

30 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

executable Executable \* ref Reference to executable that is executed in the process.

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Stereotypes:** atpUriDef

process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

Ip4AddressString 0..1 attr Multicast IPv4 Address to which the message will be transmitted.

Ip6AddressString 0..1 attr Multicast IPv6 Address to which the message will be transmitted.

*Class* **PlatformModuleEthernetEndpointConfiguration**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-29-0"></span>**Tags:**atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

<span id="page-29-1"></span>Prototype

Config

*Note* This meta-class provides information required to execute the referenced executable.

EthernetCommunication

Connector

communication Connector

ipv4MulticastIp Address

ipv6MulticastIp Address

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

*Class* **Process**

*Aggregated by* ARPackage.element

Manager for Adaptive Platform

0..1 attr This attributes defines whether the context data of the first

the resulting qualified security event.

0..1 ref This reference defines the filter chain to be applied to

Chain.variationPoint.shortLabel

security events are mapped.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

\* aggr This aggregation represents (through further references)

**Stereotypes:** atpSplitable; atpVariation

SecurityEvent.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

Instance.variationPoint.shortLabel

atp.Splitkey=idsmInstance.idsmInstance, idsm

the SecurityEventDefinitions to be mapped to an Idsm Instance with additional mapping-dependent properties.

atp.Splitkey=mappedSecurityEvent.shortName, mapped

reporting mode).

atp.Status=candidate

atp.Status=candidate

atp.Status=candidate

**Tags:**

**Tags:**

**Tags:**

**Table A.10: SecurityEventContextMapping**

31 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

each of the referenced security events (depending on the

atp.Splitkey=filterChain.securityEventFilterChain, filter

<span id="page-30-0"></span>**Tags:**atp.Status=candidate

TimeValue 0..1 attr This attribute represents the configuration of the minimum

IdsM instance which handles the security events and the filter chains applicable to the security events.

or last time-aggregated security event shall be used for

time window in seconds for the aggregation filter.

*Class* **SecurityEventAggregationFilter**

*Aggregated by* [SecurityEventFilterChain.](#page-32-1)[aggregation](#page-32-3)

SecurityEventContext DataSourceEnum

*Class SecurityEventContextMapping* (abstract) *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Aggregated by* ARPackage.element

filterChain [SecurityEventFilter](#page-32-1) [Chain](#page-32-1)

mappedSecurity

<span id="page-30-3"></span>Event

EventContextMappingFunctionalCluster

*Attribute Type Mult. Kind Note*

[SecurityEventContext](#page-31-1)

[Props](#page-31-1)

<span id="page-30-2"></span>contextData Source

minimum IntervalLength

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Note* This meta-class represents the aggregation filter that aggregates all security events occurring within a

**Table A.9: SecurityEventAggregationFilter**

*Note* This meta-class represents the ability to create an association between a collection of security events, an

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *IdsCommonElement*, *IdsMapping*,

*Subclasses* SecurityEventContextMappingApplication, SecurityEventContextMappingCommConnector, Security

idsmInstance [IdsmInstance](#page-26-0) 0..1 ref This reference defines the IdsmInstance onto which the

*MultilanguageReferrable*, *PackageableElement*, *Referrable*

configured time frame into one (i.e. the last reported) security event.

*Base ARObject*, *AbstractSecurityEventFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

<span id="page-30-1"></span>Manager for Adaptive Platform

<span id="page-31-1"></span>0..1 aggr This aggregation represents the definition of optional context data for security events. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=contextData, contextData.variation

referenced security event shall be stored persistently by

and enriched by SecurityEventMappingProps with

atp.Splitkey=securityEvent.securityEventDefinition,

security event is. Please note that currently, the severity level meanings of specific integer values is not specified by AUTOSAR but left to the party responsible for the IDS

vh.latestBindingTime=systemDesignTime

0..1 attr This attribute defines the default reporting mode for the

the mapped IdsmInstance or not. **Tags:**atp.Status=candidate

mapping dependent properties.

atp.Status=candidate

**Tags:**atp.Status=candidate

system design (e.g. the OEM). **Tags:**atp.Status=candidate

**Stereotypes:** atpSplitable; atpVariation

securityEvent.variationPoint.shortLabel

detects the referenced security event.

vh.latestBindingTime=systemDesignTime

referenced security event. **Tags:**atp.Status=candidate

*Class* **SecurityEventContextProps**

contextData SecurityEventContext Data

default ReportingMode

<span id="page-31-3"></span>persistent Storage

sensorInstance

Id

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

SecurityEventReporting

<span id="page-31-2"></span>ModeEnum

*Class* **SecurityEventDefinition**

**Tags:**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Aggregated by [SecurityEventContextMapping](#page-30-0)*[.mappedSecurityEvent](#page-30-3) *Attribute Type Mult. Kind Note*

*Note* This meta-class specifies the SecurityEventDefinition to be mapped to an IdsmInstance and adds

mapping-dependent properties of this security event valid only for this specific mapping.

**Tags:**

Boolean 0..1 attr This attribute controls whether qualified reportings of the

**Tags:**

PositiveInteger 0..1 attr This attribute defines the ID of the security sensor that

securityEvent [SecurityEventDefinition](#page-31-0) 0..1 ref This reference defines the security event that is mapped

severity PositiveInteger 0..1 attr This attribute defines how critical/severe the referenced

<span id="page-31-0"></span>**Table A.11: SecurityEventContextProps**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *IdsCommonElement*, *MultilanguageReferrable*,

5

32 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

*Note* This meta-class defines a security-related event as part of the intrusion detection system.

atp.recommendedPackage=SecurityEventDefinitions

Point.shortLabel atp.Status=candidate

Manager for Adaptive Platform

Name for the SecurityEventDefinition in case there is a

the defined security event. The identification shall be

atp.Splitkey=eventSymbolName.shortName

unique within the scope of the IDS. **Tags:**atp.Status=candidate

0..1 aggr This aggregation represents the aggregation filter in the

0..1 aggr This aggregation represents the sampling filter in the filter

0..1 aggr This aggregation represents the threshold filter in the filter

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

4

<span id="page-32-0"></span>id PositiveInteger 0..1 attr This attribute represents the numerical identification of

<span id="page-32-1"></span>**Table A.12: SecurityEventDefinition**

*Note* This meta-class represents a configurable chain of filters used to qualify security events. The different

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *IdsCommonElement*, *MultilanguageReferrable*,

<span id="page-32-5"></span>state [SecurityEventStateFilter](#page-33-0) 0..1 aggr This aggregation represents the state filter in the event

<span id="page-32-2"></span>**Table A.13: SecurityEventFilterChain**

*Note* This meta-class represents the configuration of a sampling (i.e. every n-th event is sampled) filter for

5

33 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

*Base ARObject*, *AbstractSecurityEventFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

NFilter, SecurityEventAggregationFilter, SecurityEventThresholdFilter.

SymbolProps 0..1 aggr This aggregation defines optionally an alternative Event

**Tags:**

filters of this filter chain are applied in the follow order: SecurityEventStateFilter, SecurityEventOneEvery

filter chain.

chain.

chain.

chain.

collision of shortNames. **Stereotypes:** atpSplitable

atp.Status=candidate

*Class* **SecurityEventDefinition**

*Class* **SecurityEventFilterChain**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-32-4"></span>oneEveryN [SecurityEventOneEvery](#page-32-2) [NFilter](#page-32-2)

<span id="page-32-6"></span>threshold [SecurityEventThreshold](#page-33-3) [Filter](#page-33-3)

*Class* **SecurityEventOneEveryNFilter**

security events.

*Aggregated by* [SecurityEventFilterChain.](#page-32-1)[oneEveryN](#page-32-4)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

aggregation [SecurityEvent](#page-30-1)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*PackageableElement*, *Referrable*

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=SecurityFilterChains

atp.Status=candidate

<span id="page-32-3"></span>[AggregationFilter](#page-30-1)

eventSymbol Name

Manager for Adaptive Platform

filter, i.e. it configures the parameter "n" that controls how many events (n-1) shall be dropped after a sampled event

the block list. That means, if a security event (mapped to the filter chain to which the SecurityEventStateFilter belongs to) is reported when the machine is in one of the block listed states, the IdsM shall discard the reported

**InstanceRef implemented by:**FunctionGroupStateIn

many security events in the configured time frame are dropped before subsequent events start to pass the filter.

until a new sample is created. **Tags:**atp.Status=candidate

4

<span id="page-33-2"></span>n PositiveInteger 0..1 attr This attribute represents the configuration of the sampling

<span id="page-33-0"></span>**Table A.14: SecurityEventOneEveryNFilter**

*Note* This meta-class represents the configuration of a state filter for security events. The referenced states

<span id="page-33-3"></span>**Table A.15: SecurityEventStateFilter**

*Note* This meta-class represents the threshold filter that drops (repeatedly at each beginning of a configurable

intervalLength TimeValue 0..1 attr This attribute configures the time interval in seconds for

**Table A.16: SecurityEventThresholdFilter**

34 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

*Base ARObject*, *AbstractSecurityEventFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Base ARObject*, *AbstractSecurityEventFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

represent a block list, i.e. the security events are dropped if the referenced state is the active state in the relevant state machine (which depends on whether the IdsM instance runs on the Classic or the Adaptive

ModeDeclaration \* iref For the AP, this reference defines the machine states of

security event.

time interval) a configurable number of security events . All subsequently arriving security events (within

PositiveInteger 0..1 attr This attribute configures the threshold number, i.e. how

**Tags:**atp.Status=candidate

FunctionGroupSetInstanceRef

one threshold filter operation. **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

*Class* **SecurityEventOneEveryNFilter**

*Class* **SecurityEventStateFilter**

Platform).

*Aggregated by* [SecurityEventFilterChain.](#page-32-1)[state](#page-32-5)

*Class* **SecurityEventThresholdFilter**

*Aggregated by* [SecurityEventFilterChain.](#page-32-1)[threshold](#page-32-6)

<span id="page-33-1"></span>blockIfState ActiveAp

<span id="page-33-4"></span>threshold Number

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:**atp.Status=candidate

*Attribute Type Mult. Kind Note*

the configured time interval) pass the filter.

Manager for Adaptive Platform

<span id="page-34-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-20-0) and [9\)](#page-24-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

35 of 35 Document ID 978: AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

provider. Additional interfaces, parameters and return values can be added.

<span id="page-34-1"></span>**B.1 Overview**

<span id="page-34-2"></span>**B.2 Interface Tables**

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

Manager for Adaptive Platform