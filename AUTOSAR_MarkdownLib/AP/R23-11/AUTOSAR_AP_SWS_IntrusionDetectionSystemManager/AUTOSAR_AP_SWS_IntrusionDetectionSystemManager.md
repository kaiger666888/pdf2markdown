Specification of Intrusion

Adaptive Platform

**Document Change History**

1 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

Detection System Manager for

• Introduce ContextDataProvider.

• Introduce TimestampProvider.

between PortPrototype and

SecurityEventType.

• No content changes

• No content changes

• initial release

• Clarifications regarding event ordering, interaction with DM, and the relationship

**Document Title**

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 978

Manager for Adaptive Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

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

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-20-0) 21

3 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

[8.1 API Reference](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.1 Types and Error Codes](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.2 EventReporter](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[7.1 Functional cluster life-cycle](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 Event Generation](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.3 Reporting Mode](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.4 Context Data Modification](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.5 Filter Chain](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.5.1 Machine State Filter](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.5.2 Sampling Filter](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.5.3 Aggregation Filter](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.5.4 Threshold Filter](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.5 Qualification](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.6 Timestamp](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.7 Propagation of QSEvs](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.8 Authenticity of Transmitted QSevs](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [7.9 Rate & Traffic Limitation](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.10 Access Control](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.11 Diagnostic Access](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.11.1 Access to Persisted Events](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [7.11.2 Reconfiguration of Reporting Mode](#page-18-2) . . . . . . . . . . . . . . . 19 [7.12 IdsM Provided SEvs](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[2.1 Acronyms](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Abbreviations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Further Applicable Specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Known limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 Provided Interfaces](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.2 Required Interfaces](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.3 Protocol layer dependencies](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

Manager for Adaptive Platform

[8.1.3 ContextDataProvider](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.1.4 TimestampProvider](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28

[9 Service Interfaces](#page-31-0) 32

[A Mentioned Manifest Elements](#page-32-0) 33

[B Interfaces to other Functional Clusters \(informative\)](#page-44-0) 45

[C History of Constraints and Specification Items](#page-45-0) 46

[C.1 Constraint and Specification Item History of this document according](#page-45-1)

[C.2 Constraint and Specification Item History of this document according](#page-45-5)

4 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

[B.1 Overview](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [B.2 Interface Tables](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[to AUTOSAR Release R22-11](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . 46 [C.1.1 Added Specification Items in R22-11](#page-45-2) . . . . . . . . . . . . . . . 46 [C.1.2 Changed Specification Items in R22-11](#page-45-3) . . . . . . . . . . . . . 46 [C.1.3 Deleted Specification Items in R22-11](#page-45-4) . . . . . . . . . . . . . . 46

[to AUTOSAR Release R23-11](#page-45-5) . . . . . . . . . . . . . . . . . . . . . . . . 46 [C.2.1 Added Specification Items in R23-11](#page-45-6) . . . . . . . . . . . . . . . 46 [C.2.2 Changed Specification Items in R23-11](#page-45-7) . . . . . . . . . . . . . 46 [C.2.3 Deleted Specification Items in R23-11](#page-46-0) . . . . . . . . . . . . . . 47

Manager for Adaptive Platform

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Adaptive Functional Cluster IdsM.

This specification describes the functionality, API and the configuration for the

5 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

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

6 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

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

**IDS) [\[1\]](#page-6-3):** Specifies IDS system requirements.

<span id="page-6-3"></span>[1] Requirements on Intrusion Detection System

AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-6-7"></span>[5] Explanation of Adaptive Platform Software Architecture

<span id="page-6-9"></span>[7] Specification of Intrusion Detection System Manager

AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

AUTOSAR provides a core specification [\[4\]](#page-6-6) which is also applicable for [Intrusion](#page-5-3) [Detection System Manager](#page-5-3). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required spec-

7 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

ification for implementation of [Intrusion Detection System Manager](#page-5-3).

<span id="page-6-6"></span>[4] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-6-2"></span>**3.2 Further Applicable Specification**

AUTOSAR\_AP\_SWS\_Core

<span id="page-6-8"></span>[6] Specification of Cryptography

<span id="page-6-4"></span>[2] Specification of Intrusion Detection System Protocol AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

• **Security Extract Template [\[3\]](#page-6-5):** Specifies the Security Extract.

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

This document is part of the AUTOSAR IDS specification and covers the software specification for the Adaptive Platform. For other aspects of the IDS specification,

• **System Requirements Specification of Intrusion Detection System (RS**

• **Protocol Requirements on transmission of qualified security events (PRS IDS) [\[2\]](#page-6-4):** Specifies the communication protocol between for the transmission of

Manager for Adaptive Platform

<span id="page-7-0"></span>**4 Constraints and assumptions**

There are no known constraints and assumptions.

8 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

<span id="page-7-1"></span>**4.1 Known limitations**

There are no known limitations.

Manager for Adaptive Platform

<span id="page-8-0"></span>**5 Dependencies to other Functional Clusters**

Detection System Mananger.

<span id="page-8-1"></span>**5.1 Provided Interfaces**

<span id="page-8-2"></span>daemon-based

<span id="page-8-3"></span>*Interface Functional Cluster Purpose*

the AUTOSAR Adaptive Platform.

+ ReportEvent()

«aapFunctionalClust... Firewall daemon-based

provided in [\[5\]](#page-6-7).

**tional Clusters**

[EventReporter](#page-21-1)

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-8-1) ["Provided Interfaces"](#page-8-1) lists the interfaces provided by Intrusion Detection System Mananger to other Functional Clusters. Section [5.2](#page-9-0) ["Required Interfaces"](#page-9-0) lists the interfaces required by Intrusion

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

«aapFunctionalCluster» Intrusion Detection System Manager

**Figure 5.1: Interfaces provided by Intrusion Detection System Mananger to other Func-**

Figure [5.1](#page-8-2) shows interfaces provided by Intrusion Detection System Mananger to other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-8-3) [5.1](#page-8-3) provides a complete list of interfaces provided to other Functional Clusters within

**Table 5.1: Interfaces provided to other Functional Clusters**

9 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

Communication Management Communication Management may use this interface to report security events. Diagnostic Management Diagnostic Management uses this interface to report

Firewall The Firewall uses this interface to report standardized security events.

standardized security events.

«aapPortInterface,aapAPI» EventReporter

«use» «use» «use»

«aapFunctionalClust... Communication Management daemon-based

«aapFunctionalClust... Diagnostic Management daemon-based

Manager for Adaptive Platform

«aapAPI,aapNativeInterf... CryptoStack

«use» «use»

«aapFunctionalClust... Cryptography daemon-based

uses this interface to sign security events.

shall use this interface to log standardized messages.

shall use this interface to determine timestamps of security

«aapFunctionalCluster» Intrusion Detection System Manager

> «aapAPI,aapNativeInterf... Logger

«aapFunctionalClust... Log and Trace

**Figure 5.2: Interfaces required by Intrusion Detection System Mananger from other**

Figure [5.2](#page-9-2) shows interfaces required by Intrusion Detection System Mananger from other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-9-3) [5.2](#page-9-3) provides a complete list of required interfaces from other Functional Clusters within

Cryptography CryptoStack Adaptive Intrusion Detection System Manager

Log and Trace Logger Adaptive Intrusion Detection System Manager

Time Synchronization SynchronizedTimeBaseConsumer Adaptive Intrusion Detection System Manager

**Table 5.2: Interfaces required from other Functional Clusters**

Security events generated via the IdsM API can be transmitted to the IdsR using the

10 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

events.

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

<span id="page-9-0"></span>**5.2 Required Interfaces**

daemon-based

+ GetCurrentTime() + GetRateDeviation()

<span id="page-9-2"></span>daemon-based

the AUTOSAR Adaptive Platform.

**Functional Clusters**

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

«aapAPI,aapPortInterface» SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

<span id="page-9-3"></span>*Functional Cluster Interface Purpose*

<span id="page-9-1"></span>**5.3 Protocol layer dependencies**

protocol specified in PRS IDS [\[2\]](#page-6-4).

Manager for Adaptive Platform

[\[SWS\\_AIDSM\\_01501\]](#page-12-3) [\[SWS\\_AIDSM\\_01502\]](#page-12-4) [\[SWS\\_AIDSM\\_10501\]](#page-24-0) [\[SWS\\_AIDSM\\_10502\]](#page-25-0) [\[SWS\\_AIDSM\\_10503\]](#page-24-1) [\[SWS\\_AIDSM\\_10504\]](#page-24-2) [\[SWS\\_AIDSM\\_10505\]](#page-26-0) [\[SWS\\_AIDSM\\_10506\]](#page-26-1) [\[SWS\\_AIDSM\\_10507\]](#page-25-1) [\[SWS\\_AIDSM\\_10508\]](#page-26-2)

[\[SWS\\_AIDSM\\_00301\]](#page-13-2) [\[SWS\\_AIDSM\\_00303\]](#page-13-3) [\[SWS\\_AIDSM\\_00304\]](#page-13-4) [\[SWS\\_AIDSM\\_00305\]](#page-13-5)

[\[SWS\\_AIDSM\\_00101\]](#page-11-5) [\[SWS\\_AIDSM\\_00201\]](#page-12-5)

[\[SWS\\_AIDSM\\_00602\]](#page-14-4) [\[SWS\\_AIDSM\\_00603\]](#page-14-5) [\[SWS\\_AIDSM\\_00604\]](#page-14-6) [\[SWS\\_AIDSM\\_00605\]](#page-14-7) [\[SWS\\_AIDSM\\_00606\]](#page-14-8) [\[SWS\\_AIDSM\\_00607\]](#page-15-3)

[\[SWS\\_AIDSM\\_00804\]](#page-16-3) [\[SWS\\_AIDSM\\_00805\]](#page-16-4) [\[SWS\\_AIDSM\\_00806\]](#page-16-5) [\[SWS\\_AIDSM\\_01202\]](#page-18-6) [\[SWS\\_AIDSM\\_10401\]](#page-28-0) [\[SWS\\_AIDSM\\_10402\]](#page-27-1) [\[SWS\\_AIDSM\\_10403\]](#page-29-0) [\[SWS\\_AIDSM\\_10404\]](#page-29-1) [\[SWS\\_AIDSM\\_10405\]](#page-29-2) [\[SWS\\_AIDSM\\_10406\]](#page-29-3) [\[SWS\\_AIDSM\\_10407\]](#page-27-2) [\[SWS\\_AIDSM\\_10408\]](#page-28-1)

[\[SWS\\_AIDSM\\_00901\]](#page-16-6) [\[SWS\\_AIDSM\\_00902\]](#page-16-7)

[\[SWS\\_AIDSM\\_10509\]](#page-25-2)

[\[SWS\\_AIDSM\\_00306\]](#page-13-6)

[\[SWS\\_AIDSM\\_00202\]](#page-12-6)

[\[SWS\\_AIDSM\\_10409\]](#page-28-2)

[\[SWS\\_AIDSM\\_01104\]](#page-17-7)

[\[SWS\\_AIDSM\\_00302\]](#page-13-9)

[\[SWS\\_AIDSM\\_01403\]](#page-19-4)

<span id="page-10-0"></span>**6 Requirements Tracing**

means that this requirement is not fulfilled by this document.

<span id="page-10-5"></span>**[RS\_Ids\_00301]** Provide multiple filter chains [\[SWS\\_AIDSM\\_00301\]](#page-13-2)

<span id="page-10-7"></span>**[RS\_Ids\_00320]** Support machine state filter [\[SWS\\_AIDSM\\_00401\]](#page-13-7)

<span id="page-10-16"></span><span id="page-10-11"></span>**[RS\_Ids\_00400]** Persist QSEv records [\[SWS\\_AIDSM\\_01301\]](#page-18-5) **[RS\_Ids\_00502]** Event Timestamps [\[SWS\\_AIDSM\\_00801\]](#page-15-6)

Security Event Type and IdsM

**Requirement Description Satisfied by**

<span id="page-10-4"></span>**[RS\_Ids\_00300]** Provide configurable filter chains for qualifying SEv

instance

<span id="page-10-2"></span>**[RS\_Ids\_00310]** Configure reporting mode per

<span id="page-10-13"></span>**[RS\_Ids\_00510]** The IdsM shall allow to transmit

<span id="page-10-6"></span>**[RS\_Ids\_00610]** Configuration of qualification filters for SEv

QSEv to the IdsR

The following tables reference the requirements specified in System Requirements Specification of Intrusion Detection System (RS IDS) [\[1\]](#page-6-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this

<span id="page-10-3"></span><span id="page-10-1"></span>**[RS\_Ids\_00100]** Initialization of the IdsM [\[SWS\\_AIDSM\\_00001\]](#page-11-3) [\[SWS\\_AIDSM\\_00002\]](#page-11-4) **[RS\_Ids\_00200]** Provide Interface for reporting SEv [\[SWS\\_AIDSM\\_01201\]](#page-18-3) [\[SWS\\_AIDSM\\_01203\]](#page-18-4)

<span id="page-10-9"></span><span id="page-10-8"></span>**[RS\_Ids\_00330]** Support sampling filter [\[SWS\\_AIDSM\\_00501\]](#page-13-8) [\[SWS\\_AIDSM\\_00502\]](#page-14-1) **[RS\_Ids\_00340]** Support Aggregation filter [\[SWS\\_AIDSM\\_00600\]](#page-14-2) [\[SWS\\_AIDSM\\_00601\]](#page-14-3)

<span id="page-10-10"></span>**[RS\_Ids\_00350]** Support Threshold filter [\[SWS\\_AIDSM\\_00701\]](#page-15-4) [\[SWS\\_AIDSM\\_00702\]](#page-15-5)

<span id="page-10-12"></span>**[RS\_Ids\_00503]** Timestamp Sources [\[SWS\\_AIDSM\\_00802\]](#page-16-1) [\[SWS\\_AIDSM\\_00803\]](#page-16-2)

<span id="page-10-14"></span>**[RS\_Ids\_00505]** Authenticity of QSEvs [\[SWS\\_AIDSM\\_01001\]](#page-17-3) [\[SWS\\_AIDSM\\_01002\]](#page-17-4)

<span id="page-10-15"></span>**[RS\_Ids\_00511]** Limit event rate and traffic [\[SWS\\_AIDSM\\_01101\]](#page-17-5) [\[SWS\\_AIDSM\\_01103\]](#page-17-6)

<span id="page-10-18"></span><span id="page-10-17"></span>**[RS\_Ids\_00700]** Reconfiguration during run-time [\[SWS\\_AIDSM\\_01302\]](#page-18-7) [\[SWS\\_AIDSM\\_01303\]](#page-19-1) **[RS\_Ids\_00820]** IdsM Security Events [\[SWS\\_AIDSM\\_01401\]](#page-19-2) [\[SWS\\_AIDSM\\_01402\]](#page-19-3)

**Table 6.1: RequirementsTracing**

11 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

Manager for Adaptive Platform

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-1"></span>**7.1 Functional cluster life-cycle**

tion can initialize and deinitialize its ara::idsm library.

tialize or after ara::core::Deinitialize.

[ara::idsm::EventReporter](#page-21-1) object.

<span id="page-11-2"></span>**7.2 Event Generation**

Specifier.

*[Ids\\_00310\)](#page-10-2)*

process (if there is any) or other resource required by the IdsM.

Prototype of the SWCL. Generating new events involves three steps:

can optionally provide a timestamp, a counter, and/or context data.

PortPrototype referencing the event type as the parameter.

This chapter specifies the function behavior of the IdsM for the Adaptive Platform.

Using ara::core::Intitialize and ara::core::Deinitialize, the applica-

<span id="page-11-3"></span>**[SWS\_AIDSM\_00001]**{DRAFT} dWhen ara::core::Intitialize is called, IdsM shall read in the manifest information and prepare the access structures necessary to generate events from the application.c*[\(RS\\_Ids\\_00100\)](#page-10-1)* Access structures may encompass the communication channel between the application process and the stack

<span id="page-11-4"></span>**[SWS\_AIDSM\_00002]**{DRAFT} dWhen ara::core::Deinitialize is called, the IdsM shall close all accquired handles and free all access structures.c*[\(RS\\_Ids\\_00100\)](#page-10-1)*

The application is expected not to call any API of IdsM before ara::core::Inti-

[SWCL](#page-5-4)s and [FC](#page-5-5)s can generate new security events using the [IdsM](#page-5-6) API. All event types that can be generated by a [SWCL](#page-5-4) are configured in the manifest and linked to a Port-

1. Construct an InstanceSpecifier object using the shortName path of the

2. Construct an [ara::idsm::EventReporter](#page-21-1) object by passing the Instance-

3. Call the [ara::idsm::EventReporter::ReportEvent](#page-22-0) function on the

Using the [ara::idsm::EventReporter::ReportEvent](#page-22-0) function, an application

<span id="page-11-5"></span>**[SWS\_AIDSM\_00101] Security Event Type** dEach [Security Event Type](#page-5-7) is represented by one [SecurityEventDefinition](#page-41-0) object in the model and shall be uniquely identified by the model parameter [SecurityEventDefinition](#page-41-0).[id](#page-41-1).c*[\(RS\\_-](#page-10-2)*

12 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

Manager for Adaptive Platform

[IdsM](#page-5-6) shall shall discard the context data from further

processing, transmission, and storage.

transmission or persisting of the [QSEv](#page-5-10).

[IdsM](#page-5-6) shall keep the context data for potential

data without further application of any filter chain.

[IdsM](#page-5-6) shall report or persist the [SEv](#page-5-8) with context data (if provided by the sensor) without further application of

<span id="page-12-5"></span>**[SWS\_AIDSM\_00201] Reporting Mode** d[IdsM](#page-5-6) shall determine the default reporting mode of every reported [SEv](#page-5-8) from the [SecXT](#page-5-9) model parameter [SecurityEventCon-](#page-40-0)

OFF [IdsM](#page-5-6) shall discard the [SEv](#page-5-8) without further processing. BRIEF If the [SEv](#page-5-8) has been reported including context data,

DETAILED If the [SEv](#page-5-8) has been reported including context data,

BRIEF\_BYPASSING\_FILTERS [IdsM](#page-5-6) shall report or persist the [SEv](#page-5-8) without context

any filter chain.

**Table 7.1: Reporting Mode Filter Values**

<span id="page-12-3"></span>**[SWS\_AIDSM\_01501]**{DRAFT} dIf [IdsmContextProviderMapping](#page-34-0) exists and an application registered a [ara::idsm::ContextDataProvider](#page-24-3) via a call to [ara::](#page-25-3) [idsm::ContextDataProvider::Offer](#page-25-3), then [IdsM](#page-5-6) shall call the function [ara::](#page-25-4) [idsm::ContextDataProvider::ModifyContextData](#page-25-4) and use the modified con-

<span id="page-12-4"></span>**[SWS\_AIDSM\_01502]**{DRAFT} dIdsM shall treat a call to the constructor of the class [ara::idsm::ContextDataProvider](#page-24-3) with the parameter originalContext-DataOffset being larger than the parameter additionalBytes as a violation using the ara::core::Abort option with a standardized log message "Invalid parameters additionalBytes and originalContextDataOffset passed to ctor >ctor.shortname[ with

Filter chains are configured using the [SecXT](#page-5-9) model element [SecurityEventFil-](#page-42-0)

13 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

[textProps](#page-40-0).[defaultReportingMode](#page-41-2).c*[\(RS\\_Ids\\_00310\)](#page-10-2)*

<span id="page-12-6"></span>**[SWS\_AIDSM\_00202] Reporting Mode Options** d

*Reporting Mode Level Related Behavior*

<span id="page-12-0"></span>**7.3 Reporting Mode**

TAILED\_BYPASSING\_FILTERS

<span id="page-12-1"></span>**7.4 Context Data Modification**

text data for further processing of the SEv.c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

InstanceSpecifer ]passed InstanceSpecifier<".\*/c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

DE-

c*[\(RS\\_Ids\\_00310\)](#page-10-2)*

<span id="page-12-2"></span>**7.5 Filter Chain**

[terChain](#page-42-0).

Manager for Adaptive Platform

<span id="page-13-2"></span>**[SWS\_AIDSM\_00301] Filter chain selection** dWhen a [SEv](#page-5-8) is reported, the [IdsM](#page-5-6) shall apply the filter chain that is mapped to the [SecurityEventDefinition](#page-41-0) of the reported [SEv](#page-5-8) via the [SecurityEventContextMapping](#page-39-0).c*[\(RS\\_Ids\\_00300,](#page-10-4) [RS\\_Ids\\_-](#page-10-5)*

<span id="page-13-9"></span>**[SWS\_AIDSM\_00302] Filter chain evaluation** d[IdsM](#page-5-6) shall evaluate the filter chain

<span id="page-13-3"></span>**[SWS\_AIDSM\_00303] Possible Filters** dEach filter chain may consist of the following

<span id="page-13-4"></span>**[SWS\_AIDSM\_00304] Filter chain configuration** dEach filter can be activated by aggregating the respective Filter object at the [SecurityEventFilterChain](#page-42-0) object

<span id="page-13-5"></span>**[SWS\_AIDSM\_00305] Filter chain order** d[IdsM](#page-5-6) shall evaluate all activated filter in the order MachineState Filter, Forward-Every-nth Filter, Aggregation Filter, Threshold

<span id="page-13-6"></span>**[SWS\_AIDSM\_00306] Dropping of SEvs** dIf the evaluation of one filter leads to drop-

After successful evaluation of the configured filter chain, we define the security event

<span id="page-13-7"></span>**[SWS\_AIDSM\_00401] Machine State Filter** dIf [IdsM](#page-5-6) evaluates the Machine State Filter and the current machine state equals one of the states referenced by [Securi](#page-42-1)[tyEventStateFilter](#page-42-1).[blockIfStateActiveAp](#page-43-0), then [IdsM](#page-5-6) shall drop the [SEv](#page-5-8).c

<span id="page-13-8"></span>**[SWS\_AIDSM\_00501] Sampling Filter** dIf [IdsM](#page-5-6) evaluates the sampling filter for a [SEv](#page-5-8), [IdsM](#page-5-6) shall drop all the [SEv](#page-5-8)s but every *n-th* per [SecurityEventDefinition](#page-41-0),

14 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

where n is defined by [SecurityEventOneEveryNFilter](#page-42-2).[n](#page-42-3).c*[\(RS\\_Ids\\_00330\)](#page-10-8)*

ping the [SEv](#page-5-8), [IdsM](#page-5-6) shall not evaluate any additional filter.c*[\(RS\\_Ids\\_00300\)](#page-10-4)*

after evaluating the reporting mode.c*[\(RS\\_Ids\\_00610\)](#page-10-6)*

*[00301\)](#page-10-5)*

filters:

• MachineState Filter

• Aggregation Filter

in the model.c*[\(RS\\_Ids\\_00300\)](#page-10-4)*

• Threshold Filter

Filter.c*[\(RS\\_Ids\\_00300\)](#page-10-4)*

as qualified ([QSEv](#page-5-10)).

*[\(RS\\_Ids\\_00320\)](#page-10-7)*

<span id="page-13-1"></span>**7.5.2 Sampling Filter**

<span id="page-13-0"></span>**7.5.1 Machine State Filter**

c*[\(RS\\_Ids\\_00300\)](#page-10-4)*

• Forward-Every-nth Filter

Manager for Adaptive Platform

An implementation will typically maintain one counter per [SecurityEventDefini](#page-41-0)[tion](#page-41-0) that will be incremented when an [SEv](#page-5-8) of given type is evaluated by the sampling filter. If the counter equals n the [SEv](#page-5-8) is not dropped and the counter is reset to 0.

<span id="page-14-1"></span>**[SWS\_AIDSM\_00502] Sampling Filter Initialization** d[IdsM](#page-5-6) shall initialize the sampling filter for a [SEv](#page-5-8) so that the first received [SEv](#page-5-8) per [SecurityEventDefinition](#page-41-0) is forwarded.c*[\(RS\\_Ids\\_00330\)](#page-10-8)* Example: [SecurityEventOneEveryNFilter](#page-42-2).[n](#page-42-3) is set to 3 for a certain event type, then [SEv](#page-5-8)s 1, 4, 7, ... will be forwarded by the [IdsM](#page-5-6) (1

All [SEv](#page-5-8) of a given type occurring within a configured time interval are aggregated into one [SEv](#page-5-8) with an additional counter information attached that indicates how often the

<span id="page-14-2"></span>**[SWS\_AIDSM\_00600] Configuration of Aggregation Filter** dThe integrator shall configure the parameter [SecurityEventAggregationFilter](#page-39-1).aggregationIntervalLength to be the duration of the interval during which [SEv](#page-5-8)s of the given type shall

<span id="page-14-3"></span>**[SWS\_AIDSM\_00601] No Event Forwarding During Interval** dThe aggregation filter shall not forward (i.e., to the next filter) any incoming [SEv](#page-5-8) during the aggregation

At the end of each aggregation interval, the aggregation filter shall implement the fol-

<span id="page-14-4"></span>**[SWS\_AIDSM\_00602] End of Interval: No Event** dIf no [SEv](#page-5-8) of the same event type has been received by the aggregation filter in the past aggregation interval, no action

<span id="page-14-5"></span>**[SWS\_AIDSM\_00603] End of Interval: One or More Events** dIf one or more [SEv](#page-5-8) of the same event type have been received by the aggregation filter in the past aggregation interval, a [SEv](#page-5-8) shall be forwarded to the next filter in the chain.c*[\(RS\\_Ids\\_00340\)](#page-10-9)*

<span id="page-14-6"></span>**[SWS\_AIDSM\_00604] End of Interval: Count** dIf the [SEv](#page-5-8) is forwarded to the next filter in the filter chain, the count parameter of the [SEv](#page-5-8) shall equal the sum of all count parameters of all [SEv](#page-5-8)s of given event type processed by the aggregation filter in the

<span id="page-14-7"></span>**[SWS\_AIDSM\_00605] End of Interval: First Context Data** dIf the [SEv](#page-5-8) is forwarded to the next filter in the filter chain and if [SecurityEventAggregationFilter](#page-39-1).[con](#page-39-2)[textDataSource](#page-39-2) equals IDSM\_FILTERS\_CTX\_USE\_FIRST, then the context data shall equal the first context data of an [SEv](#page-5-8) of given type that has been received at the

<span id="page-14-8"></span>**[SWS\_AIDSM\_00606] End of Interval: Last Context Data** dIf the [SEv](#page-5-8) is forwarded to [t](#page-39-2)he next filter in the filter chain and if [SecurityEventAggregationFilter](#page-39-1).[con-](#page-39-2)

15 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

describing the first [SEv](#page-5-8) reported after reset).

<span id="page-14-0"></span>**7.5.3 Aggregation Filter**

event occurred in the time interval.

be aggregated.c*[\(RS\\_Ids\\_00340\)](#page-10-9)*

shall be taken.c*[\(RS\\_Ids\\_00340\)](#page-10-9)*

past time interval.c*[\(RS\\_Ids\\_00340\)](#page-10-9)*

aggregation filter in the past time interval.c*[\(RS\\_Ids\\_00340\)](#page-10-9)*

lowing logic for each [Security Event Type](#page-5-7):

interval.c*[\(RS\\_Ids\\_00340\)](#page-10-9)*

Manager for Adaptive Platform

[textDataSource](#page-39-2) equals IDSM\_FILTERS\_CTX\_USE\_LAST, then the context data shall equal the last context data of an [SEv](#page-5-8) of given type that has been received at

<span id="page-15-3"></span>**[SWS\_AIDSM\_00607] End of Interval: Timestamp** dIf the [SEv](#page-5-8) is forwarded to the next filter in the filter chain, the timestamp shall be taken from the same [SEv](#page-5-8) from which the context data comes from (configured via [SecurityEventAggregationFilter](#page-39-1)[.](#page-39-2)

Please note that if [SecurityEventAggregationFilter](#page-39-1).[contextDataSource](#page-39-2) equals IDSM\_FILTERS\_CTX\_USE\_LAST, then the reported or stored [QSEv](#page-5-10) will contain the context data of the *last* [SEv](#page-5-8) created in the configured time interval but the

<span id="page-15-4"></span>**[SWS\_AIDSM\_00701] Event Dropping Below Threshold** dThe threshold filter shall drop an [SEv](#page-5-8) of given type if the sum of count parameters of all [SEv](#page-5-8)s of given type that were processed by the threshold filter in the current threshold interval is smaller than the configured parameter [SecurityEventThresholdFilter](#page-43-1).[threshold-](#page-43-2)

<span id="page-15-5"></span>**[SWS\_AIDSM\_00702] Event Forwarding Above Threshold** dThe threshold filter shall forward an [SEv](#page-5-8) of given type if the sum of count parameters of all [SEv](#page-5-8)s of given type that were processed by the threshold filter in the current threshold interval is equal to or greater than the configured parameter [SecurityEventThresholdFil-](#page-43-1)

After a [SEv](#page-5-8) has successfully passed the last configured filter of the filter chain, it is considered a [QSEv](#page-5-10). Depending on the configuration, the [QSEv](#page-5-10) can be transmitted to

<span id="page-15-6"></span>**[SWS\_AIDSM\_00801]**{DRAFT} **Timestamps are optional** dIf [IdsmInstance](#page-35-0)[.](#page-36-0) [timestampFormat](#page-36-0) is not set, [IdsM](#page-5-6) shall not add a timestamp to a [QSEv](#page-5-10) and shall ignore timestamps provided via the timestamp parameter of the event reporting inter-

16 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

Timestamps are optional and can be provided to the [IdsM](#page-5-6) in different ways.

the aggregation filter in the past time interval.c*[\(RS\\_Ids\\_00340\)](#page-10-9)*

timestamp of the *first* [SEv](#page-5-8) created in the configured time interval.

[contextDataSource](#page-39-2)).c*[\(RS\\_Ids\\_00340\)](#page-10-9)*

[ter](#page-43-1).[thresholdNumber](#page-43-2).c*[\(RS\\_Ids\\_00350\)](#page-10-10)*

<span id="page-15-0"></span>**7.5.4 Threshold Filter**

[Number](#page-43-2).c*[\(RS\\_Ids\\_00350\)](#page-10-10)*

<span id="page-15-1"></span>**7.5.5 Qualification**

<span id="page-15-2"></span>**7.6 Timestamp**

face.c*[\(RS\\_Ids\\_00502\)](#page-10-11)*

the IdsR and/or persisted locally.

Manager for Adaptive Platform

<span id="page-16-1"></span>**[SWS\_AIDSM\_00802]**{DRAFT} **Timestamps provided by the stack** dIf [IdsmIn](#page-35-0)[stance](#page-35-0).[timestampFormat](#page-36-0) equals "'AUTOSAR"' and the [ara::idsm::EventRe](#page-22-0)[porter::ReportEvent](#page-22-0) function is called without a timestamp parameter, then Idsm shall add a timestamp from the TimeSync::TimeBaseResource referenced as [Id](#page-34-1)[sPlatformInstantiation](#page-34-1).[timeBase](#page-34-2) to stored and transmitted [QSEv](#page-5-10)s.c*[\(RS\\_Ids\\_-](#page-10-12)*

<span id="page-16-2"></span>**[SWS\_AIDSM\_00803]**{DRAFT} **Timestamp provided via event reporting interface** dIf [IdsmInstance](#page-35-0).[timestampFormat](#page-36-0) is set and the [ara::idsm::EventRe](#page-22-1)[porter::ReportEvent](#page-22-1) function is called with a timestamp parameter, then Idsm shall use this provided timestamp parameter for transmission or storage of the [QSEv](#page-5-10).c

<span id="page-16-3"></span>**[SWS\_AIDSM\_00804]**{DRAFT} **Timestamp provided via application software** dIf [IdsmInstance](#page-35-0).[timestampFormat](#page-36-0) does not equal "AUTOSAR"' and the [ara::](#page-22-0) [idsm::EventReporter::ReportEvent](#page-22-0) function is called without a timestamp parameter, then [IdsM](#page-5-6) shall add a timestamp that is provided by a application software through the [ara::idsm::TimestampProvider::GetTimestamp](#page-27-3) callback to the

<span id="page-16-4"></span>**[SWS\_AIDSM\_00805]**{DRAFT} **Timestamp configured but not provided** dIf [IdsmInstance](#page-35-0).[timestampFormat](#page-36-0) does not equal "'AUTOSAR"', but the [ara::](#page-22-0) [idsm::EventReporter::ReportEvent](#page-22-0) function is called without a timestamp parameter and no TimestampProvider has been registered, then [IdsM](#page-5-6) shall not add

<span id="page-16-5"></span>**[SWS\_AIDSM\_00806]**{DRAFT} **Truncation of timestamp parameter** dIf the [ara::](#page-23-1) [idsm::EventReporter::ReportEvent](#page-23-1) function is called with a timestamp parameter, then [IdsM](#page-5-6) shall truncate this value by the 2 most-significant bits, i.e., only keep

It is possible that the report event function is called in an order that does not match with the timestamp provided, i.e., the later call contains an older timestamp. This means that the persisted and transmitted events may contain timestamps that are not necessarily

<span id="page-16-6"></span>**[SWS\_AIDSM\_00901]**{DRAFT} **QSEv transmission** dIf a [PlatformModuleEther](#page-38-0)[netEndpointConfiguration](#page-38-0) is aggregated at the [IdsPlatformInstantiation](#page-34-1) in the role [networkInterface](#page-34-3), [IdsM](#page-5-6) shall transmit [QSEv](#page-5-10)s using the IDS protocol defined in [\[2\]](#page-6-4) to the endpoint configured via the [PlatformModuleEthernetEnd-](#page-38-0)

<span id="page-16-7"></span>**[SWS\_AIDSM\_00902]**{DRAFT} **Message ID** d[IdsM](#page-5-6) shall set the Message ID field of

17 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

the IDS Message Separation Header to all zero (0x00000000).c*[\(RS\\_Ids\\_00510\)](#page-10-13)*

The format of the timestamp to be added is specified in [\[2\]](#page-6-4).

*[00503\)](#page-10-12)*

*[\(RS\\_Ids\\_00503\)](#page-10-12)*

[QSEv](#page-5-10).c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

ordered.

a timestamp to the [QSEv](#page-5-10).c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

<span id="page-16-0"></span>**7.7 Propagation of QSEvs**

[pointConfiguration](#page-38-0).c*[\(RS\\_Ids\\_00510\)](#page-10-13)*

the 62 least-significant bits for further use.c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

Manager for Adaptive Platform

<span id="page-17-0"></span>**7.8 Authenticity of Transmitted QSevs**

[SupportAp](#page-36-1) in the role [keySlot](#page-37-1).c*[\(RS\\_Ids\\_00505\)](#page-10-14)*

locally persisted [QSEv](#page-5-10).c*[\(RS\\_Ids\\_00505\)](#page-10-14)*

[tureSupportAp](#page-36-1) model element:

<span id="page-17-1"></span>**7.9 Rate & Traffic Limitation**

[EventsInInterval](#page-36-4).c*[\(RS\\_Ids\\_00511\)](#page-10-15)*

[maxBytesInInterval](#page-38-2).c*[\(RS\\_Ids\\_00511\)](#page-10-15)*

<span id="page-17-2"></span>**7.10 Access Control**

form these tasks.

[QSEv](#page-5-10).c*[\(RS\\_Ids\\_00511\)](#page-10-15)*

signatures.

tography [\[6\]](#page-6-8).

[IdsM](#page-5-6) can optionally protect the authenticity of transmitted [QSEv](#page-5-10)s using cryptographic

<span id="page-17-3"></span>**[SWS\_AIDSM\_01001]**{DRAFT} **Signing QSEv** dIf an [IdsmSignatureSupportAp](#page-36-1) is aggregated at the [IdsmInstance](#page-35-0) in the role [signatureSupportAp](#page-35-1), then [IdsM](#page-5-6) shall attach a cryptographic signature to each [QSEv](#page-5-10) transmitted to the IdsR and to each

Over which data the signature shall be computed and how the signature shall be included in the message transmitted to the [IdsR](#page-5-11) is specified in [\[2\]](#page-6-4). Which signature primitive and which key shall be used can be configured in using the [IdsmSigna-](#page-36-1)

<span id="page-17-4"></span>**[SWS\_AIDSM\_01002]**{DRAFT} **Primitive and Key** d[IdsM](#page-5-6) shall use the signing algorithm specified in the parameter [IdsmSignatureSupportAp](#page-36-1).[cryptoPrimitive](#page-37-0) and the key identified by the [CryptoKeySlot](#page-32-1) that is referenced by [IdsmSignature-](#page-36-1)

The naming scheme for the signature algorithm to be used is specified in SWS Cryp-

<span id="page-17-5"></span>**[SWS\_AIDSM\_01101]**{DRAFT} **Rate and Traffic Limitation** dBefore sending a [QSEv](#page-5-10) to the IdsR, [IdsM](#page-5-6) shall apply rate and traffic limitation that can lead to dropping the

<span id="page-17-6"></span>**[SWS\_AIDSM\_01103]**{DRAFT} **Rate Limitation** d[IdsM](#page-5-6) shall drop an [QSEv](#page-5-10) from transmission, if its transmission would cause the number of [QSEv](#page-5-10)s transmitted in the current interval, which is specified in [IdsmRateLimitation](#page-36-2).[timeInterval](#page-36-3), to exceed the maximum number of transmission configured as [IdsmRateLimitation](#page-36-2).[max-](#page-36-4)

<span id="page-17-7"></span>**[SWS\_AIDSM\_01104]**{DRAFT} **Traffic Limitation** d[IdsM](#page-5-6) shall drop an [QSEv](#page-5-10) from transmission, if its transmission would cause the number of bytes transmitted in the current interval, which is specified in [IdsmTrafficLimitation](#page-37-2).[timeInterval](#page-38-1), to exceed the maximum number of bytes configured as [IdsmTrafficLimitation](#page-37-2)[.](#page-38-2)

The generation of security events, modification of context data, and provision of timestamps is subject to access control, i.e., it can be restricted which processes can per-

18 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

Manager for Adaptive Platform

<span id="page-18-3"></span>**[SWS\_AIDSM\_01201]**{DRAFT} d[IdsM](#page-5-6) shall restrict the event types a [Process](#page-38-3) can generate to those [SecurityEventDefinition](#page-41-0)s referenced by the [Process](#page-38-3) in the

<span id="page-18-6"></span>**[SWS\_AIDSM\_01202]**{DRAFT} d[IdsM](#page-5-6) shall restrict the processes that can provide timestamps via the TimestampProvider interface to those [Process](#page-38-3)es referenced by an [IdsmTimestampProviderMapping](#page-37-3) in the role [process](#page-37-4).c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

<span id="page-18-4"></span>**[SWS\_AIDSM\_01203]**{DRAFT} d[IdsM](#page-5-6) shall restrict the processes that can modify context data via the ContextDataProvider interface to those [Process](#page-38-3)es referenced by an [IdsmContextProviderMapping](#page-34-0) in the role [process](#page-35-2).c*[\(RS\\_Ids\\_-](#page-10-3)*

[IdsM](#page-5-6) allows diagnostic access to support two use-cases: First, persisted events can be read via diagnostic access. Second, a reconfiguration of the reporting mode via

Each security event references a diagnostic event, which in turn references a [DTC](#page-5-12).

<span id="page-18-5"></span>**[SWS\_AIDSM\_01301]**{DRAFT} **Access to Persisted Events** dIf a [QSEv](#page-5-10) has been successfully qualified and the [QSEv](#page-5-10) is configured to be persisted (i.e., [Securi](#page-40-0)[tyEventContextProps](#page-40-0).[persistentStorage](#page-41-3) == True) and mapped to a [Di](#page-33-0)[agnosticEvent](#page-33-0) via [DiagnosticEventToSecurityEventMapping](#page-34-4), then [IdsM](#page-5-6) shall report the status of the referenced [DiagnosticEvent](#page-33-0) to kFailed and, if the ReportingMode is DETAILED or DETAILED\_BYPASSING\_FILTERS, additionally store the provided context data and timestamp in the [DiagnosticEvent](#page-33-0)'s snapshot

[IdsM](#page-5-6) standardizes a [DID](#page-5-13) for reading and changing the reporting mode of events during

<span id="page-18-7"></span>**[SWS\_AIDSM\_01302]**{DRAFT} **Get current reporting mode** d[IdsM](#page-5-6) shall provide a diagnostic service GetReportingMode(SecurityEventDefinition.id) that returns the current reporting mode of the queried [SecurityEventDefinition](#page-41-0).c*[\(RS\\_-](#page-10-17)*

19 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

role [securityEvent](#page-39-3) in the manifest.c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

*[00200\)](#page-10-3)*

<span id="page-18-0"></span>**7.11 Diagnostic Access**

diagnostic access is possible.

record.c*[\(RS\\_Ids\\_00400\)](#page-10-16)*

runtime.

*[Ids\\_00700\)](#page-10-17)*

<span id="page-18-1"></span>**7.11.1 Access to Persisted Events**

<span id="page-18-2"></span>**7.11.2 Reconfiguration of Reporting Mode**

Manager for Adaptive Platform

<span id="page-19-1"></span>**[SWS\_AIDSM\_01303]**{DRAFT} **Set current reporting mode** d[IdsM](#page-5-6) shall provide a diagnostic service SetReportingMode(SecurityEventDefinition.id, ReportingMode) that sets the reporting mode of the given [SecurityEventDefini-](#page-41-0)

<span id="page-19-2"></span>**[SWS\_AIDSM\_01401]**{DRAFT} **IdsM Provided SEvs** dThe security events reported

Please note that the term buffer refers to the memory in which event and context

<span id="page-19-3"></span>**[SWS\_AIDSM\_01402]**{DRAFT} **Buffer availability** d[IdsM](#page-5-6) shall ensure that [IdsM](#page-5-6) internal events can be processed even though no buffers are available.c*[\(RS\\_Ids\\_00820\)](#page-10-18)* An implementation could achieve this by, e.g., pre-allocating memory buffers for [IdsM](#page-5-6)

<span id="page-19-4"></span>**[SWS\_AIDSM\_01403]**{DRAFT} **Bypass limitation filter** d[IdsM](#page-5-6) internal [SEv](#page-5-8)s shall not

20 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

by [IdsM](#page-5-6) module are listed in [SWS\_IdsM\_91015] in [\[7\]](#page-6-9).c*[\(RS\\_Ids\\_00820\)](#page-10-18)*

[tion](#page-41-0).c*[\(RS\\_Ids\\_00700\)](#page-10-17)*

provided events.

<span id="page-19-0"></span>**7.12 IdsM Provided SEvs**

[IdsM](#page-5-6) itself can also be used as a Security Event sensor.

data is stored, independent of the concrete implementation.

be filtered by rate and traffic limitation filter.c*[\(RS\\_Ids\\_00820\)](#page-10-18)*

Manager for Adaptive Platform

<span id="page-20-6"></span>**[SWS\_AIDSM\_10201]**{DRAFT} **Definition of API type ara::idsm::ContextDataType**

<span id="page-20-4"></span>*Syntax:* using ContextDataType = ara::core::Span<std::uint8\_t>;

<span id="page-20-7"></span>**[SWS\_AIDSM\_10203]**{DRAFT} **Definition of API type ara::idsm::CountType** d

<span id="page-20-9"></span>**[SWS\_AIDSM\_10205]**{DRAFT} **Definition of API type ara::idsm::EventIdType** d

<span id="page-20-8"></span>**[SWS\_AIDSM\_10204]**{DRAFT} **Definition of API enum ara::idsm::IdsmErrc** d

5

21 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

*Description:* CountType used for setting optional count for events pre-qualified by sensors .

*Description:* ContextDataType used for sending context data to the IdsM .

<span id="page-20-0"></span>**8 API specification**

<span id="page-20-2"></span>**8.1.1 Types and Error Codes**

*Kind:* type alias

*Kind:* type alias

<span id="page-20-3"></span>*Symbol:* CountType

*Kind:* type alias

<span id="page-20-5"></span>*Symbol:* EventIdType

*Kind:* enumeration

*Symbol:* IdsmErrc

*Header file:* #include "ara/idsm/common.h" *Scope:* namespace ara::idsm *Symbol:* ContextDataType

*Header file:* #include "ara/idsm/common.h" *Scope:* namespace ara::idsm

*Header file:* #include "ara/idsm/common.h" *Scope:* namespace ara::idsm

*Description:* EventIdType for an event .

*Header file:* #include "ara/idsm/common.h" *Forwarding header file:* #include "ara/idsm/idsm\_fwd.h"

*Scope:* namespace ara::idsm

*Syntax:* using CountType = std::uint16\_t;

*Syntax:* using EventIdType = std::uint16\_t;

<span id="page-20-1"></span>**8.1 API Reference**

d

c*()*

c*()*

c*()*

Manager for Adaptive Platform

4

daemon.

<span id="page-21-4"></span>**[SWS\_AIDSM\_10202]**{DRAFT} **Definition of API type ara::idsm::TimestampType** d

*Notes:* Only 62 least-significant bits are used as timestamp value and stored or transmitted, respectively

<span id="page-21-3"></span>**[SWS\_AIDSM\_10101]**{DRAFT} **Definition of API class ara::idsm::EventReporter** d

<span id="page-21-5"></span>**[SWS\_AIDSM\_10301]**{DRAFT} **Definition of API function ara::idsm::EventRe-**

*Syntax:* EventReporter (const ara::core::InstanceSpecifier &instanceSpecifier)

5

22 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

kInternalError= 1 Service could not be offered due to failure of communication with

<span id="page-21-2"></span>kAlreadyOffered= 2 Service could not be offered because it has already been offered.

*Syntax:* enum class IdsmErrc : ara::core::ErrorDomain::CodeType {...};

*Description:* TimestampType used for setting optional sensor-specific timestamp for events.

*Underlying type:* ara::core::ErrorDomain::CodeType

*Header file:* #include "ara/idsm/common.h" *Scope:* namespace ara::idsm *Symbol:* TimestampType

*Header file:* #include "ara/idsm/event\_reporter.h" *Forwarding header file:* #include "ara/idsm/idsm\_fwd.h"

*Syntax:* class EventReporter {...};

*Header file:* #include "ara/idsm/event\_reporter.h" *Scope:* [class ara::idsm::EventReporter](#page-21-1)

noexcept;

*Symbol:* EventReporter(const ara::core::InstanceSpecifier &instanceSpecifier)

*Description:* Class for reporting security events to the IdsM .

<span id="page-21-1"></span>*Scope:* namespace ara::idsm *Symbol:* EventReporter

*Kind:* type alias

<span id="page-21-0"></span>**8.1.2 EventReporter**

*Kind:* class

**porter::EventReporter** d

*Kind:* function

*Description:* Defines an enumeration class for the IdsM error codes.

*Syntax:* using TimestampType = std::uint64\_t;

*Values:*

c*()*

c*()*

c*()*

Manager for Adaptive Platform

ReportInterface that is mapped to the SecurityEventDefinition by means of the SecurityEventMapping (in case an Application reports the security event) or InstanceSpecifier of the FunctionalClusterTo SecurityEventDefinitionMapping that maps a module instantiation to the SecurityEventDefinition (in case a module instantiation

4 *Parameters (in):* instanceSpecifier InstanceSpecifier of the RPortPrototype of type SecurityEvent

*Description:* Construct a new Event Reporter object. Called by the sensor for each event type using the

<span id="page-22-2"></span>**[SWS\_AIDSM\_10302]**{DRAFT} **Definition of API function ara::idsm::EventRe-**

*Parameters (in):* count optional application provided number of event occurences to be reported

<span id="page-22-3"></span>**[SWS\_AIDSM\_10303]**{DRAFT} **Definition of API function ara::idsm::EventRe-**

instance specified of the event type .

*Syntax:* void ReportEvent (const [CountType](#page-20-3) count=1) noexcept;

*Symbol:* ReportEvent(const TimestampType timestamp, const CountType count=1)

*Description:* Create a new security event with a sensor-provided timestamp at the IdsM. .

*Syntax:* void ReportEvent (const [TimestampType](#page-21-2) timestamp, const [CountType](#page-20-3)

<span id="page-22-1"></span>reported

23 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

count optional application provided number of event occurences to be

*Exception Safety:* noexcept

**porter::ReportEvent** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

**porter::ReportEvent** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

*Header file:* #include "ara/idsm/event\_reporter.h" *Scope:* [class ara::idsm::EventReporter](#page-21-1)

*Symbol:* ReportEvent(const CountType count=1)

*Description:* Create a new security event at the IdsM. .

*Header file:* #include "ara/idsm/event\_reporter.h" *Scope:* [class ara::idsm::EventReporter](#page-21-1)

count=1) noexcept; *Parameters (in):* timestamp application provided timestamp

c*()*

c*()*

c*()*

<span id="page-22-0"></span>reports the security event).

Manager for Adaptive Platform

<span id="page-23-2"></span>**[SWS\_AIDSM\_10304]**{DRAFT} **Definition of API function ara::idsm::EventRe-**

*Syntax:* void ReportEvent (const [ContextDataType](#page-20-4) &contextData, const [CountType](#page-20-3)

reported

<span id="page-23-3"></span>**[SWS\_AIDSM\_10305]**{DRAFT} **Definition of API function ara::idsm::EventRe-**

*Symbol:* ReportEvent(const ContextDataType &contextData, const TimestampType timestamp, const

*Syntax:* void ReportEvent (const [ContextDataType](#page-20-4) &contextData, const [Timestamp](#page-21-2) [Type](#page-21-2) timestamp, const [CountType](#page-20-3) count=1) noexcept;

reported

<span id="page-23-4"></span>**[SWS\_AIDSM\_10500]**{DRAFT} **Definition of API class ara::idsm::ContextData**

5

24 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

timestamp application provided timestamp

*Description:* Create a new security event with sensor-provided context data and with a sensor-provided

count optional application provided number of event occurences to be

count optional application provided number of event occurences to be

*Symbol:* ReportEvent(const ContextDataType &contextData, const CountType count=1)

*Description:* Create a new security event with sensor-provided context data at the IdsM. .

**porter::ReportEvent** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

**porter::ReportEvent** d

*Parameters (in):*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

<span id="page-23-0"></span>**8.1.3 ContextDataProvider**

*Kind:* class

c*()*

c*()*

**Provider** d

*Header file:* #include "ara/idsm/event\_reporter.h" *Scope:* [class ara::idsm::EventReporter](#page-21-1)

*Parameters (in):* contextData context data

*Header file:* #include "ara/idsm/event\_reporter.h" *Scope:* [class ara::idsm::EventReporter](#page-21-1)

<span id="page-23-1"></span>CountType count=1)

timestamp at the IdsM. .

*Header file:* #include "ara/idsm/context\_data\_provider.h"

*Forwarding header file:* #include "ara/idsm/idsm\_fwd.h"

*Scope:* namespace ara::idsm

contextData context data

count=1) noexcept;

Manager for Adaptive Platform

<span id="page-24-3"></span>4

<span id="page-24-0"></span>**[SWS\_AIDSM\_10501]**{DRAFT} **Definition of API function ara::idsm::ContextData**

*Symbol:* ContextDataProvider(const ara::core::InstanceSpecifier &instance, std::size\_t additionalBytes,

&instance, std::size\_t additionalBytes, std::size\_t originalContext

DataProviderInterface

context data buffer.

<span id="page-24-1"></span>**[SWS\_AIDSM\_10503]**{DRAFT} **Definition of API function ara::idsm::ContextData**

<span id="page-24-2"></span>**[SWS\_AIDSM\_10504]**{DRAFT} **Definition of API function ara::idsm::ContextData**

5

25 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

instance instance specifier identifying the PPortPrototype of a IdsmContext

additionalBytes The number of bytes to be additionally allocated by IdsM for the

The offset of the original context data in the context data buffer.

*Syntax:* explicit ContextDataProvider (const ara::core::InstanceSpecifier

*Symbol:* ContextDataProvider

**Provider::ContextDataProvider** d

*Kind:* function

*Parameters (in):*

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

c*()*

*Syntax:* class ContextDataProvider {...}; *Description:* Class for providing context data to the IdsM .

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3)

DataOffset);

originalContextData

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3)

*Description:* Move constructor for ContextDataProvider.

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3)

*Symbol:* ContextDataProvider(const ContextDataProvider &)

*Symbol:* ContextDataProvider(ContextDataProvider &&ra)

*Syntax:* ContextDataProvider (ContextDataProvider &&ra) noexcept; *Parameters (in):* ra The ContextDataProvider object to be moved.

Offset

*Description:* Creation of a ContextDataProvider.

*Exception Safety:* not exception safe

**Provider::ContextDataProvider** d

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

**Provider::ContextDataProvider** d

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

std::size\_t originalContextDataOffset)

Manager for Adaptive Platform

4

<span id="page-25-0"></span>**[SWS\_AIDSM\_10502]**{DRAFT} **Definition of API function ara::idsm::ContextData**

<span id="page-25-2"></span>**[SWS\_AIDSM\_10509]**{DRAFT} **Definition of API function ara::idsm::ContextData**

*Parameters (inout):* contextData Span to the context data buffer to be modified by application with a

<span id="page-25-1"></span>**[SWS\_AIDSM\_10507]**{DRAFT} **Definition of API function ara::idsm::ContextData**

<span id="page-25-3"></span>5

26 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

(ara::core::Span< std::uint8\_t > contextData, [EventIdType](#page-20-5) event)=0;

Size of modified context data.

IdsM will place the original context data according to the parameter originalContextDataOffset passed at the Offer() function. The application that implements this function may modify the

<span id="page-25-4"></span>size of the original context data plus additionalBytes.

*Symbol:* ModifyContextData(ara::core::Span< std::uint8\_t > contextData, EventIdType event) *Syntax:* virtual ara::core::Result< std::size\_t > ModifyContextData

*Syntax:* ContextDataProvider (const ContextDataProvider &)=delete;

*Description:* The copy constructor for ContextDataProvider shall not be used.

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

**Provider::Offer** d

*Kind:* function

*Symbol:* Offer()

**Provider::~ContextDataProvider** d

*Symbol:* ~ContextDataProvider()

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3)

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3)

*Parameters (in):* event Event ID of the QSEv

std::size\_t >

*Description:* ModifyContextData to be invoked by IdsM.

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3)

*Syntax:* ara::core::Result< void > Offer ();

context data arbitrarily.

*Description:* Destructor for ContextDataProvider.

*Syntax:* virtual ~ContextDataProvider () noexcept;

*Kind:* function

*Exception Safety:* noexcept

**Provider::ModifyContextData** d

*Return value:* ara::core::Result<

*Exception Safety:* not exception safe

*Kind:* function

Manager for Adaptive Platform

4 *Return value:* ara::core::Result< void > A Result, being either empty or containing any of the errors defined below.

<span id="page-26-2"></span>**[SWS\_AIDSM\_10508]**{DRAFT} **Definition of API function ara::idsm::ContextData**

<span id="page-26-0"></span>**[SWS\_AIDSM\_10505]**{DRAFT} **Definition of API function ara::idsm::ContextData**

*Syntax:* [ContextDataProvider](#page-24-3) & operator= [\(ContextDataProvider](#page-24-3) &&ra) noexcept;

<span id="page-26-1"></span>**[SWS\_AIDSM\_10506]**{DRAFT} **Definition of API function ara::idsm::ContextData**

*Syntax:* [ContextDataProvider](#page-24-3) & operator= (const [ContextDataProvider](#page-24-3) &)=delete;

27 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

*Description:* The copy assignment operator for ContextDataProvider shall not be used.

*Parameters (in):* ra The ContextDataProvider object to be moved. *Return value:* ContextDataProvider & The moved ContextDataProvider object.

IdsmErrc::kInternalError Returned if service could not be offered due to failure of communication with daemon.

Returned if a ContextDataProvider is already registered.

*Exception Safety:* not exception safe

IdsmErrc::kAlready

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3)

*Description:* Disables invocations of ModifyContextData.

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3) *Symbol:* operator=(ContextDataProvider &&ra)

*Description:* Move assignment operator for ContextDataProvider.

*Header file:* #include "ara/idsm/context\_data\_provider.h" *Scope:* [class ara::idsm::ContextDataProvider](#page-24-3) *Symbol:* operator=(const ContextDataProvider &)

*Description:* Enables potential invocations of ModifyContextData by IdsM.

Offered

*Errors:*

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

**Provider::StopOffer** d

*Kind:* function

*Symbol:* StopOffer()

*Return value:* None

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

**Provider::operator=** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

c*[\(RS\\_Ids\\_00200\)](#page-10-3)*

**Provider::operator=** d

*Kind:* function

*Syntax:* void StopOffer ();

*Exception Safety:* not exception safe

Manager for Adaptive Platform

<span id="page-27-5"></span>**[SWS\_AIDSM\_10400]**{DRAFT} **Definition of API class ara::idsm::Timestamp**

<span id="page-27-1"></span>**[SWS\_AIDSM\_10402]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

<span id="page-27-2"></span>**[SWS\_AIDSM\_10407]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

The invocation needs to be enabled before by a call of TimestampProvider::Offer.

28 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

<span id="page-27-0"></span>**8.1.4 TimestampProvider**

*Kind:* class

*Header file:* #include "ara/idsm/timestamp\_provider.h"

*Syntax:* class TimestampProvider {...}; *Description:* Class for providing timestamps to the IdsM .

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4)

*Description:* Destructor for TimestampProvider.

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4)

*Syntax:* virtual [TimestampType](#page-21-2) GetTimestamp ()=0;

<span id="page-27-3"></span>void –

*Syntax:* virtual ~TimestampProvider () noexcept;

*Forwarding header file:* #include "ara/idsm/idsm\_fwd.h"

<span id="page-27-4"></span>*Scope:* namespace ara::idsm *Symbol:* TimestampProvider

**Provider::~TimestampProvider** d

*Symbol:* ~TimestampProvider()

*Kind:* function

*Exception Safety:* noexcept

**Provider::GetTimestamp** d

*Kind:* function

*Symbol:* GetTimestamp()

*Exception Safety:* not exception safe

*Return value:* TimestampType –

*Description:* GetTimestamp to be invoked by IdsM.

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

*DIRECTION NOT DEFINED*

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

**Provider** d

c*()*

Manager for Adaptive Platform

<span id="page-28-1"></span>**[SWS\_AIDSM\_10408]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

*Return value:* ara::core::Result< void > A Result, being either empty or containing any of the errors defined below.

<span id="page-28-2"></span>**[SWS\_AIDSM\_10409]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

<span id="page-28-0"></span>**[SWS\_AIDSM\_10401]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

IdsmErrc::kInternalError Returned if service could not be offered due to failure of communication with daemon.

Returned if a TimestampProvider is already registered.

**Provider::Offer** d

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

**Provider::StopOffer** d

*Kind:* function

*Symbol:* StopOffer()

*Return value:* None

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

*Syntax:* void StopOffer ();

*Exception Safety:* not exception safe

**Provider::TimestampProvider** d

*Exception Safety:* not exception safe

*Kind:* function

*Errors:*

*Kind:* function

*Symbol:* Offer()

*Exception Safety:* not exception safe

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4)

*Syntax:* ara::core::Result< void > Offer ();

IdsmErrc::kAlready

*Description:* Enables potential invocations of GetTimestamp by IdsM.

Offered

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4)

*Description:* Disables invocations of GetTimestamp.

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4)

&instance);

*Description:* Creation of an TimestampProvider.

*Symbol:* TimestampProvider(const ara::core::InstanceSpecifier &instance)

*Syntax:* explicit TimestampProvider (const ara::core::InstanceSpecifier

*Parameters (in):* instance instance specifier to the PPortPrototype of a IdsmTimestamp

ProviderInterface

29 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

Manager for Adaptive Platform

<span id="page-29-0"></span>**[SWS\_AIDSM\_10403]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

<span id="page-29-1"></span>**[SWS\_AIDSM\_10404]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

<span id="page-29-2"></span>**[SWS\_AIDSM\_10405]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

*Syntax:* [TimestampProvider](#page-27-4) & operator= [\(TimestampProvider](#page-27-4) &&ra) noexcept;

<span id="page-29-3"></span>**[SWS\_AIDSM\_10406]**{DRAFT} **Definition of API function ara::idsm::Timestamp**

5

30 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

*Parameters (in):* ra The TimestampProvider object to be moved. *Return value:* TimestampProvider & The moved TimestampProvider object.

**Provider::TimestampProvider** d

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4)

*Description:* Move constructor for TimestampProvider.

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4)

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4) *Symbol:* operator=(TimestampProvider &&ra)

*Description:* Move assignment operator for TimestampProvider.

*Header file:* #include "ara/idsm/timestamp\_provider.h" *Scope:* [class ara::idsm::TimestampProvider](#page-27-4) *Symbol:* operator=(const TimestampProvider &)

*Symbol:* TimestampProvider(const TimestampProvider &)

*Symbol:* TimestampProvider(TimestampProvider &&ra)

*Syntax:* TimestampProvider (TimestampProvider &&ra) noexcept; *Parameters (in):* ra The TimestampProvider object to be moved.

*Syntax:* TimestampProvider (const TimestampProvider &)=delete;

*Description:* The copy constructor for TimestampProvider shall not be used.

*Kind:* function

*Exception Safety:* noexcept

**Provider::TimestampProvider** d

*Kind:* function

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

**Provider::operator=** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

**Provider::operator=** d

*Kind:* function

Manager for Adaptive Platform

4

31 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

*Syntax:* [TimestampProvider](#page-27-4) & operator= (const [TimestampProvider](#page-27-4) &)=delete;

*Description:* The copy assignment operator for TimestampProvider shall not be used.

c*[\(RS\\_Ids\\_00503\)](#page-10-12)*

Manager for Adaptive Platform

<span id="page-31-0"></span>**9 Service Interfaces**

IdsM does not provide any service interfaces.

32 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

Manager for Adaptive Platform

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

provided and larger then 0. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:** atp.Status=candidate

Type and cryptoAlgId.

**Tags:** atp.Status=candidate

contains "Undefined" then mSlotCapacity must be

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

<span id="page-32-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

allocateShadow

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

Copy

*Class* **CryptoKeySlot**

*Aggregated by* CryptoProvider.keySlot

directly in the scope of describing specific meta-model semantics.

**Tags:** atp.ManifestKind=MachineManifest *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

slotType CryptoKeySlotType Enum

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-32-1"></span>Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

**Table A.1: CryptoKeySlot**

33 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

Manager for Adaptive Platform

associated with the enclosing DiagnosticEvent and allows to identify it when placed into a snapshot record or

This value can be reported as internal data element in

related event, which shall not be cleared according to the

a failed result before a confirmed DTC is set to 1. The semantic of this attribute is a by "1" increased value compared to the confirmation threshold of the "trip counter" mentioned in ISO 14229-1 in figure D.4. A value of "1" defines the immediate confirmation of the DTC along with the first reported failed. This is also sometimes called "zero trip DTC". A value of "2" defines a DTC confirmation in the operation cycle after the first occurred failed. A value of "2" is typically used in the US for OBD

snapshot records or extended data records.

0..1 attr This attribute defines the resulting UDS status byte for the

*Class* **DiagnosticEvent**

*Aggregated by* ARPackage.element

associated Event Identification

clearEvent Allowed Behavior

confirmation Threshold

connected Indicator

prestorage FreezeFrame

prestored Freezeframe StoredInNvm

recoverableIn SameOperation

Cycle

*Package* M2::AUTOSARTemplates::DiagnosticExtract::Dem::DiagnosticEvent

*Referrable*, *PackageableElement*, *Referrable*

<span id="page-33-0"></span>**Tags:** atp.recommendedPackage=DiagnosticEvents

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *Identifiable*, *Multilanguage*

PositiveInteger 0..1 attr This attribute represents the identification number that is

PositiveInteger 0..1 attr This attribute defines the number of operation cycles with

DTC confirmation.

**Stereotypes:** atpVariation

\* aggr Event specific description of Indicators.

**Tags:**

Boolean 0..1 attr This attribute describes whether the Prestorage of Freeze

Boolean 0..1 attr If the Event uses a prestored freeze-frame (using the

Boolean 0..1 attr If the attribute is set to true then reporting PASSED will

**Table A.2: DiagnosticEvent**

34 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

indication of a failed test.

**Tags:** vh.latestBindingTime=preCompileTime

atp.Splitkey=connectedIndicator.shortName, connected

Frames is supported by the assigned event or not. true: Prestorage of FreezeFrames is supported fFalse: Prestorage of FreezeFrames is not supported

operations PrestoreFreezeFrame and ClearPrestored FreezeFrame of the service interface DiagnosticMonitor) this attribute indicates if the Event requires the data to be stored in non-volatile memory. TRUE = Dem shall store the prestored data in non-volatile memory, FALSE = Data

reset the indication of a failed test in the current operation cycle. If the attribute is set to false then reporting PASSED will be ignored and not lead to a reset of the

can be lost at shutdown (not stored in Nvm)

**Stereotypes:** atpSplitable; atpVariation

Indicator.variationPoint.shortLabel vh.latestBindingTime=postBuild

extended data record storage.

ClearEventAllowed callback

*Note* This element is used to configure DiagnosticEvents.

*Attribute Type Mult. Kind Note*

DiagnosticClearEvent AllowedBehaviorEnum

DiagnosticConnected

Indicator

Manager for Adaptive Platform

*Class* **DiagnosticEventToSecurityEventMapping**

atp.Status=candidate

*Class IdsPlatformInstantiation* (abstract)

detection system.

[PlatformModule](#page-38-0) [EthernetEndpoint](#page-38-0) [Configuration](#page-38-0)

*Class* **IdsmContextProviderMapping**

*Aggregated by* ARPackage.element

idsPlatform Instantiation

*Subclasses* IdsmModuleInstantiation

<span id="page-34-3"></span>network Interface **Tags:** atp.Status=candidate

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::DiagnosticExtract::DiagnosticMapping

atp.recommendedPackage=DiagnosticMappings

*Note* This meta-class represents the ability to map a security event that is defined in the context of the Security Extract to a diagnostic event defined on the context of the DiagnosticExtract.

<span id="page-34-1"></span>**Table A.3: DiagnosticEventToSecurityEventMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IntrusionDetectionSystem *Note* This meta-class acts as an abstract base class for platform modules that implement the intrusion

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *Identifiable*,

<span id="page-34-2"></span>timeBase TimeBaseResource 0..1 ref This reference identifies the applicable time base

<span id="page-34-0"></span>**Table A.4: IdsPlatformInstantiation**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IntrusionDetectionSystem *Note* This meta-class represents the ability to define a mapping between an IdsMInstance and a Process on deployment level to a given PortPrototype that is typed by a IdsmContextProviderInterface.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

[IdsPlatformInstantiation](#page-34-1) 0..1 ref This represents the IdsM functional cluster.

5

35 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

**Tags:** atp.recommendedPackage=IdsmProviderMappings

*Attribute Type Mult. Kind Note*

\* ref This association contains the network configuration that shall be applied to an instance of an IDS entity.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

atp.Splitkey=timeBase.timeBaseResource, time

**Tags:** atp.Status=candidate

Base.variationPoint.shortLabel atp.Status=candidate

**Tags:** atp.Status=candidate

resource.

**Tags:**

*MultilanguageReferrable*, *NonOsModuleInstantiation*, *Referrable*

*Base ARElement*, *ARObject*, *CollectableElement*, *DiagnosticCommonElement*, *DiagnosticMapping*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

<span id="page-34-4"></span>Manager for Adaptive Platform

**InstanceRef implemented by:** PPortPrototypeIn

the context of reporting security events..

0..1 ref This reference identifies the meta-class that defines the

atp.Splitkey=idsmModuleInstantiation

**Stereotypes:** atpSplitable; atpVariation

LimitationFilter.variationPoint.shortLabel

vh.latestBindingTime=preCompileTime

0..1 aggr The existence of this aggregation specifies that the IdsM

attributes for the IdsM configuration on a specific

for all security events on the related EcuInstance.

atp.Splitkey=rateLimitationFilter.idsmRateLimitation, rate

shall add a signature to the QSEv messages it sends onto the network. The cryptographic algorithm and key to be used for this signature is further specified by the aggregated meta-class specifically for the Adaptive

**Tags:** atp.Status=candidate

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Status=candidate

**Stereotypes:** atpSplitable

atp.Status=candidate

atp.Splitkey=signatureSupportAp

machine.

[IdsmRateLimitation](#page-36-2) 0..1 ref This reference identifies the applicable rate limitation filter

**Tags:**

**Tags:**

Platform.

**Tags:**

5

36 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

4

<span id="page-35-2"></span>process [Process](#page-38-3) 0..1 ref This reference identifies the process in which the

<span id="page-35-0"></span>**Table A.5: IdsmContextProviderMapping**

*Note* This meta-class provides the ability to create a relation between an EcuInstance and a specific class of

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *IdsCommonElement*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

idsmInstanceId PositiveInteger 0..1 attr This attribute is used to provide a source identification in

atp.recommendedPackage=IdsmInstanceToEcuInstanceMappings

filters for security events that apply for all security events reported on the referenced EcuInstance.

PPortPrototype 0..1 iref This reference identifies the mapped PortPrototype in the

application software. **Stereotypes:** atpUriDef

ExecutableInstanceRef

application runs.

*Class* **IdsmContextProviderMapping**

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Class* **IdsmInstance**

**Tags:**

*Aggregated by* ARPackage.element

IdsmModule Instantiation

[IdsmSignatureSupport](#page-36-1)

<span id="page-35-1"></span>[Ap](#page-36-1)

idsmModule Instantiation

rateLimitation Filter

signature SupportAp

pPortPrototype InExecutable

Manager for Adaptive Platform

add a timestamp to the QSEv messages it sends onto the network. I.e., if this attribute does not exist, no timestamp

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

4

String 0..1 attr The existence of this attribute specifies that the IdsM shall

avoid collisions.

[IdsmTrafficLimitation](#page-37-2) 0..1 ref This reference identifies the applicable traffic limitation

**Tags:**

security events are dropped if the number of events (of any type) processed within a configurable time

PositiveInteger 1 attr This attribute configures the threshold for dropping

interval.

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

<span id="page-36-2"></span>**Table A.6: IdsmInstance**

*Note* This meta-class represents the configuration of a rate limitation filter for security events. This means that

<span id="page-36-3"></span>timeInterval Float 1 attr This attribute configures the length of the time interval in

<span id="page-36-1"></span>**Table A.7: IdsmRateLimitation**

*Note* This meta-class defines, for the Adaptive Platform, the cryptographic algorithm and key to be used by the

5

37 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

IdsM instance for providing signature information in QSEv messages.

*Base ARObject*, *AbstractSecurityIdsmInstanceFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

**Tags:** atp.Status=candidate

atp.Status=candidate

*Class* **IdsmInstance**

*Class* **IdsmRateLimitation**

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Aggregated by* IdsmProperties.rateLimitationFilter

*Class* **IdsmSignatureSupportAp**

window is greater than a configurable threshold.

<span id="page-36-0"></span>timestamp Format

trafficLimitation

<span id="page-36-4"></span>maxEventsIn Interval

Filter

Manager for Adaptive Platform

used for providing authentication information in QSEv messages. The content of this attribute shall comply to the "Cryptographic Primitives Naming Convention".

by the cryptographic algorithm for providing authentication information in QSEv messages.

**Tags:** atp.Status=candidate

<span id="page-37-3"></span>**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**InstanceRef implemented by:** PPortPrototypeIn

application software. **Stereotypes:** atpUriDef

ExecutableInstanceRef

application runs.

4

<span id="page-37-0"></span>cryptoPrimitive String 1 attr This attribute defines the cryptographic algorithm to be

<span id="page-37-1"></span>keySlot [CryptoKeySlot](#page-32-1) 0..1 ref This reference denotes the cryptographic key to be used

**Table A.8: IdsmSignatureSupportAp**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::IntrusionDetectionSystem *Note* This meta-class represents the ability to define a mapping between an IdsMInstance and a Process on

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

<span id="page-37-4"></span>process [Process](#page-38-3) 0..1 ref This reference identifies the process in which the

<span id="page-37-2"></span>**Table A.9: IdsmTimestampProviderMapping**

*Note* This meta-class represents the configuration of a traffic limitation filter for Security Events. This means

*Base ARObject*, *AbstractSecurityIdsmInstanceFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

processed within a configurable time window is greater than a configurable threshold.

5

38 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

that security events are dropped if the size (in terms of bandwidth) of security events (of any type)

**Tags:** atp.recommendedPackage=IdsmProviderMappings

deployment level to a given PortPrototype that is typed by a IdsmTimestampProviderInterface.

[IdsPlatformInstantiation](#page-34-1) 0..1 ref This represents the IdsM functional cluster.

PPortPrototype 0..1 iref This reference identifies the mapped PortPrototype in the

*Class* **IdsmSignatureSupportAp**

*Aggregated by* [IdsmInstance](#page-35-0)[.signatureSupportAp](#page-35-1)

*Class* **IdsmTimestampProviderMapping**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Aggregated by* IdsmProperties.trafficLimitationFilter

*Aggregated by* ARPackage.element

*Class* **IdsmTrafficLimitation**

idsPlatform Instantiation

pPortPrototype InExecutable

*Attribute Type Mult. Kind Note*

*Base ARObject*

Manager for Adaptive Platform

security events if the size of all processed security events exceeds the threshold in the respective time interval.

seconds for dropping security events if the size of all processed security events exceeds the configurable threshold within the respective time interval.

4

<span id="page-38-1"></span>timeInterval Float 0..1 attr This attribute configures the length of the time interval in

**Table A.10: IdsmTrafficLimitation**

*Note* This meta-class defines the attributes for the configuration of a port, protocol type and IP address of the

Ip4AddressString 0..1 attr Multicast IPv4 Address to which the message will be transmitted.

Ip6AddressString 0..1 attr Multicast IPv6 Address to which the message will be transmitted.

SecureComProps 0..1 ref Reference to communication security configuration

SecureComProps 0..1 ref Reference to communication security configuration

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *Uploadable*

tcpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a tcp port number. udpPort ApApplicationEndpoint 0..1 ref This reference allows to configure a udp port number. **Table A.11: PlatformModuleEthernetEndpointConfiguration**

*Note* This meta-class provides information required to execute the referenced Executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

5

39 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

**Tags:** atp.recommendedPackage=PlatformModuleEndpointConfigurations *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Element*, *PlatformModuleEndpointConfiguration*, *Referrable*

PositiveInteger 0..1 attr This attribute configures the threshold for dropping

**Tags:** atp.Status=candidate

<span id="page-38-0"></span>**Tags:** atp.Status=candidate

0..1 ref Reference to the CommunicationConnector (VLAN) for which the network configuration is defined.

EthernetEndpointConfiguration.

EthernetEndpointConfiguration.

settings that are valid for the tcp unicast endpoint (Tcp Port + unicast IP Address) defined by the PlatformModule

settings that are valid for the udp unicast endpoint (Udp Port + unicast IP Address) defined by the PlatformModule

*Class* **IdsmTrafficLimitation**

*Class* **PlatformModuleEthernetEndpointConfiguration**

communication on a VLAN.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-38-3"></span>**Tags:** atp.recommendedPackage=Processes

*PackageElement*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

EthernetCommunication

Implementation

*Aggregated by* ARPackage.element

Connector

communication Connector

ipv4MulticastIp Address

ipv6MulticastIp Address

secureCom PropsForTcp

secureCom PropsForUdp

*Class* **Process**

<span id="page-38-2"></span>maxBytesIn Interval

Manager for Adaptive Platform

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

4

executable Executable \* ref Reference to executable that is executed in the process.

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

that can be reported by the Process. **Stereotypes:** atpSplitable; atpUriDef

0..1 attr This attributes defines whether the context data of the first

the resulting qualified security event.

<span id="page-39-0"></span>**Tags:** atp.Status=candidate

TimeValue 0..1 attr This attribute represents the configuration of the minimum

IdsM instance which handles the security events and the filter chains applicable to the security events.

or last time-aggregated security event shall be used for

time window in seconds for the aggregation filter.

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent [SecurityEventDefinition](#page-41-0) \* ref The reference identifies the collection of SecurityEvents

<span id="page-39-1"></span>**Table A.12: Process**

*Note* This meta-class represents the aggregation filter that aggregates all security events occurring within a

**Table A.13: SecurityEventAggregationFilter**

*Note* This meta-class represents the ability to create an association between a collection of security events, an

5

40 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

configured time frame into one (i.e. the last reported) security event.

*Base ARObject*, *AbstractSecurityEventFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

<span id="page-39-2"></span>contextData Source

minimum IntervalLength ModeDeclarationGroup

StateDependentStartup

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

<span id="page-39-3"></span>Prototype

Config

*Class* **SecurityEventAggregationFilter**

*Aggregated by* [SecurityEventFilterChain.](#page-42-0)[aggregation](#page-42-4)

SecurityEventContext DataSourceEnum

*Class SecurityEventContextMapping* (abstract) *Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

Manager for Adaptive Platform

4

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*, *Uploadable*

**Tags:**

**Tags:**

**Tags:**

<span id="page-40-0"></span>**Table A.14: SecurityEventContextMapping**

mapping-dependent properties of this security event valid only for this specific mapping.

5

41 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

**Tags:**

Point.shortLabel atp.Status=candidate

*Note* This meta-class specifies the SecurityEventDefinition to be mapped to an IdsmInstance and adds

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

0..1 aggr This aggregation represents the definition of optional context data for security events. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=contextData, contextData.variation

vh.latestBindingTime=systemDesignTime

Instance.variationPoint.shortLabel

atp.Splitkey=idsmInstance.idsmInstance, idsm

the SecurityEventDefinitions to be mapped to an Idsm Instance with additional mapping-dependent properties.

atp.Splitkey=mappedSecurityEvent.shortName, mapped

reporting mode).

atp.Status=candidate

atp.Status=candidate

atp.Status=candidate

each of the referenced security events (depending on the

atp.Splitkey=filterChain.securityEventFilterChain, filter

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *IdsCommonElement*, *IdsMapping*,

*Subclasses* SecurityEventContextMappingApplication, SecurityEventContextMappingCommConnector, Security

idsmInstance [IdsmInstance](#page-35-0) 0..1 ref This reference defines the IdsmInstance onto which the

*Class SecurityEventContextMapping* (abstract)

EventContextMappingFunctionalCluster

*Attribute Type Mult. Kind Note*

[SecurityEventContext](#page-40-0)

[Props](#page-40-0)

*Class* **SecurityEventContextProps**

contextData SecurityEventContext Data

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable Aggregated by [SecurityEventContextMapping](#page-39-0)*[.mappedSecurityEvent](#page-40-1) *Attribute Type Mult. Kind Note*

*PackageElement*

*Aggregated by* ARPackage.element

filterChain [SecurityEventFilter](#page-42-0) [Chain](#page-42-0)

mappedSecurity

<span id="page-40-1"></span>Event

Manager for Adaptive Platform

referenced security event shall be stored persistently by

and enriched by SecurityEventMappingProps with

atp.Splitkey=securityEvent.securityEventDefinition,

security event is. Please note that currently, the severity level meanings of specific integer values is not specified by AUTOSAR but left to the party responsible for the IDS

Name for the SecurityEventDefinition in case there is a

the defined security event. The identification shall be

atp.Splitkey=eventSymbolName.shortName

unique within the scope of the IDS. **Tags:** atp.Status=candidate

0..1 attr This attribute defines the default reporting mode for the

the mapped IdsmInstance or not. **Tags:** atp.Status=candidate

mapping dependent properties.

atp.Status=candidate

**Stereotypes:** atpSplitable; atpVariation

securityEvent.variationPoint.shortLabel

detects the referenced security event.

**Tags:** atp.Status=candidate

system design (e.g. the OEM). **Tags:** atp.Status=candidate

vh.latestBindingTime=systemDesignTime

referenced security event. **Tags:** atp.Status=candidate

Boolean 0..1 attr This attribute controls whether qualified reportings of the

**Tags:**

PositiveInteger 0..1 attr This attribute defines the ID of the security sensor that

4

securityEvent [SecurityEventDefinition](#page-41-0) 0..1 ref This reference defines the security event that is mapped

severity PositiveInteger 0..1 attr This attribute defines how critical/severe the referenced

<span id="page-41-0"></span>**Table A.15: SecurityEventContextProps**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *IdsCommonElement*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-41-1"></span>id PositiveInteger 0..1 attr This attribute represents the numerical identification of

**Table A.16: SecurityEventDefinition**

42 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

SymbolProps 0..1 aggr This aggregation defines optionally an alternative Event

**Tags:**

collision of shortNames. **Stereotypes:** atpSplitable

atp.Status=candidate

*Note* This meta-class defines a security-related event as part of the intrusion detection system.

atp.recommendedPackage=SecurityEventDefinitions

*Class* **SecurityEventContextProps**

<span id="page-41-2"></span>ModeEnum

*Class* **SecurityEventDefinition**

**Tags:**

*Aggregated by* ARPackage.element

eventSymbol Name

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

atp.Status=candidate

SecurityEventReporting

default ReportingMode

<span id="page-41-3"></span>persistent Storage

sensorInstance

Id

Manager for Adaptive Platform

*Class* **SecurityEventFilterChain**

**Tags:**

*Aggregated by* ARPackage.element

<span id="page-42-5"></span>oneEveryN [SecurityEventOneEvery](#page-42-2) [NFilter](#page-42-2)

<span id="page-42-7"></span>threshold [SecurityEventThreshold](#page-43-1) [Filter](#page-43-1)

*Class* **SecurityEventOneEveryNFilter**

security events.

*Aggregated by* [SecurityEventFilterChain.](#page-42-0)[oneEveryN](#page-42-5)

*Class* **SecurityEventStateFilter**

Platform).

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

aggregation [SecurityEvent](#page-39-1)

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=SecurityFilterChains

atp.Status=candidate

<span id="page-42-4"></span>[AggregationFilter](#page-39-1)

*Note* This meta-class represents a configurable chain of filters used to qualify security events. The different

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *IdsCommonElement*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-42-6"></span>state [SecurityEventStateFilter](#page-42-1) 0..1 aggr This aggregation represents the state filter in the event

<span id="page-42-2"></span>**Table A.17: SecurityEventFilterChain**

*Note* This meta-class represents the configuration of a sampling (i.e. every n-th event is sampled) filter for

<span id="page-42-3"></span>n PositiveInteger 0..1 attr This attribute represents the configuration of the sampling

<span id="page-42-1"></span>**Table A.18: SecurityEventOneEveryNFilter**

*Note* This meta-class represents the configuration of a state filter for security events. The referenced states

5

43 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

*Base ARObject*, *AbstractSecurityEventFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

represent a block list, i.e. the security events are dropped if the referenced state is the active state in the relevant state machine (which depends on whether the IdsM instance runs on the Classic or the Adaptive

*Base ARObject*, *AbstractSecurityEventFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

NFilter, SecurityEventAggregationFilter, SecurityEventThresholdFilter.

<span id="page-42-0"></span>filters of this filter chain are applied in the follow order: SecurityEventStateFilter, SecurityEventOneEvery

filter chain.

chain.

chain.

chain.

0..1 aggr This aggregation represents the aggregation filter in the

0..1 aggr This aggregation represents the sampling filter in the filter

0..1 aggr This aggregation represents the threshold filter in the filter

filter, i.e. it configures the parameter "n" that controls how many events (n-1) shall be dropped after a sampled event

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

until a new sample is created. **Tags:** atp.Status=candidate

Manager for Adaptive Platform

the block list. That means, if a security event (mapped to the filter chain to which the SecurityEventStateFilter belongs to) is reported when the machine is in one of the block listed states, the IdsM shall discard the reported

**InstanceRef implemented by:** FunctionGroupStateIn

many security events in the configured time frame are dropped before subsequent events start to pass the filter.

4

<span id="page-43-1"></span>**Table A.19: SecurityEventStateFilter**

*Note* This meta-class represents the threshold filter that drops (repeatedly at each beginning of a configurable

intervalLength TimeValue 0..1 attr This attribute configures the time interval in seconds for

**Table A.20: SecurityEventThresholdFilter**

44 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

*Base ARObject*, *AbstractSecurityEventFilter*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

ModeDeclaration \* iref For the AP, this reference defines the machine states of

security event.

time interval) a configurable number of security events . All subsequently arriving security events (within

PositiveInteger 0..1 attr This attribute configures the threshold number, i.e. how

**Tags:** atp.Status=candidate

FunctionGroupSetInstanceRef

one threshold filter operation. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

*Class* **SecurityEventStateFilter** *Aggregated by* [SecurityEventFilterChain.](#page-42-0)[state](#page-42-6)

*Class* **SecurityEventThresholdFilter**

*Aggregated by* [SecurityEventFilterChain.](#page-42-0)[threshold](#page-42-7)

<span id="page-43-0"></span>blockIfState ActiveAp

<span id="page-43-2"></span>threshold Number

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SecurityExtractTemplate

**Tags:** atp.Status=candidate

*Attribute Type Mult. Kind Note*

the configured time interval) pass the filter.

Manager for Adaptive Platform

<span id="page-44-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between Functional Clusters (on platform-level only), to allow efficient implementations, which

This chapter provides informative guidelines how the interaction between Functional Clusters looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-20-0) and [9\)](#page-31-0) can also be

The goal is to provide a clear understanding of Functional Cluster boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different Functional Clusters and supports parallel implementation of different Functional Clusters. Details of the interfaces are up to the platform

45 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

provider. Additional interfaces, parameters and return values can be added.

<span id="page-44-1"></span>**B.1 Overview**

<span id="page-44-2"></span>**B.2 Interface Tables**

might depend e.g. on the used Operating System.

used for interaction between Functional Clusters.

Manager for Adaptive Platform

<span id="page-45-0"></span>**C History of Constraints and Specification Items**

**according to AUTOSAR Release R22-11**

<span id="page-45-2"></span>**C.1.1 Added Specification Items in R22-11**

<span id="page-45-3"></span>**C.1.2 Changed Specification Items in R22-11**

<span id="page-45-4"></span>**C.1.3 Deleted Specification Items in R22-11**

<span id="page-45-6"></span>**C.2.1 Added Specification Items in R23-11**

<span id="page-45-7"></span>**C.2.2 Changed Specification Items in R23-11**

none

[SWS\_IdsM\_91015]

[10509\]](#page-25-2)

<span id="page-45-1"></span>**C.1 Constraint and Specification Item History of this document**

[\[SWS\\_AIDSM\\_01401\]](#page-19-2) [\[SWS\\_AIDSM\\_10101\]](#page-21-3) [\[SWS\\_AIDSM\\_10201\]](#page-20-6) [\[SWS\\_AIDSM\\_-](#page-21-4) [10202\]](#page-21-4) [\[SWS\\_AIDSM\\_10203\]](#page-20-7) [\[SWS\\_AIDSM\\_10301\]](#page-21-5) [\[SWS\\_AIDSM\\_10302\]](#page-22-2) [\[SWS\\_-](#page-22-3) [AIDSM\\_10303\]](#page-22-3) [\[SWS\\_AIDSM\\_10304\]](#page-23-2) [\[SWS\\_AIDSM\\_10305\]](#page-23-3) [SWS\_AIDSM\_20101]

<span id="page-45-5"></span>**C.2 Constraint and Specification Item History of this document**

[\[SWS\\_AIDSM\\_01202\]](#page-18-6) [\[SWS\\_AIDSM\\_01203\]](#page-18-4) [\[SWS\\_AIDSM\\_01501\]](#page-12-3) [\[SWS\\_AIDSM\\_-](#page-12-4) [01502\]](#page-12-4) [\[SWS\\_AIDSM\\_10204\]](#page-20-8) [\[SWS\\_AIDSM\\_10205\]](#page-20-9) [\[SWS\\_AIDSM\\_10400\]](#page-27-5) [\[SWS\\_-](#page-28-0) [AIDSM\\_10401\]](#page-28-0) [\[SWS\\_AIDSM\\_10402\]](#page-27-1) [\[SWS\\_AIDSM\\_10403\]](#page-29-0) [\[SWS\\_AIDSM\\_10404\]](#page-29-1) [\[SWS\\_AIDSM\\_10405\]](#page-29-2) [\[SWS\\_AIDSM\\_10406\]](#page-29-3) [\[SWS\\_AIDSM\\_10407\]](#page-27-2) [\[SWS\\_AIDSM\\_-](#page-28-1) [10408\]](#page-28-1) [\[SWS\\_AIDSM\\_10409\]](#page-28-2) [\[SWS\\_AIDSM\\_10500\]](#page-23-4) [\[SWS\\_AIDSM\\_10501\]](#page-24-0) [\[SWS\\_-](#page-25-0) [AIDSM\\_10502\]](#page-25-0) [\[SWS\\_AIDSM\\_10503\]](#page-24-1) [\[SWS\\_AIDSM\\_10504\]](#page-24-2) [\[SWS\\_AIDSM\\_10505\]](#page-26-0) [\[SWS\\_AIDSM\\_10506\]](#page-26-1) [\[SWS\\_AIDSM\\_10507\]](#page-25-1) [\[SWS\\_AIDSM\\_10508\]](#page-26-2) [\[SWS\\_AIDSM\\_-](#page-25-2)

[\[SWS\\_AIDSM\\_00101\]](#page-11-5) [\[SWS\\_AIDSM\\_00201\]](#page-12-5) [\[SWS\\_AIDSM\\_00202\]](#page-12-6) [\[SWS\\_AIDSM\\_-](#page-13-2) [00301\]](#page-13-2) [\[SWS\\_AIDSM\\_00302\]](#page-13-9) [\[SWS\\_AIDSM\\_00303\]](#page-13-3) [\[SWS\\_AIDSM\\_00304\]](#page-13-4) [\[SWS\\_-](#page-13-5) [AIDSM\\_00305\]](#page-13-5) [\[SWS\\_AIDSM\\_00306\]](#page-13-6) [\[SWS\\_AIDSM\\_00401\]](#page-13-7) [\[SWS\\_AIDSM\\_00501\]](#page-13-8)

46 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

**according to AUTOSAR Release R23-11**

Manager for Adaptive Platform

[\[SWS\\_AIDSM\\_00502\]](#page-14-1) [\[SWS\\_AIDSM\\_00600\]](#page-14-2) [\[SWS\\_AIDSM\\_00601\]](#page-14-3) [\[SWS\\_AIDSM\\_-](#page-14-4) [00602\]](#page-14-4) [\[SWS\\_AIDSM\\_00603\]](#page-14-5) [\[SWS\\_AIDSM\\_00604\]](#page-14-6) [\[SWS\\_AIDSM\\_00605\]](#page-14-7) [\[SWS\\_-](#page-14-8) [AIDSM\\_00606\]](#page-14-8) [\[SWS\\_AIDSM\\_00607\]](#page-15-3) [\[SWS\\_AIDSM\\_00701\]](#page-15-4) [\[SWS\\_AIDSM\\_00702\]](#page-15-5) [\[SWS\\_AIDSM\\_00804\]](#page-16-3) [\[SWS\\_AIDSM\\_01301\]](#page-18-5) [\[SWS\\_AIDSM\\_10101\]](#page-21-3) [\[SWS\\_AIDSM\\_-](#page-20-6)

47 of 47 Document ID 978: AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

[10201\]](#page-20-6) [\[SWS\\_AIDSM\\_10202\]](#page-21-4) [\[SWS\\_AIDSM\\_10203\]](#page-20-7)

<span id="page-46-0"></span>**C.2.3 Deleted Specification Items in R23-11**

[SWS\_AIDSM\_00807] [SWS\_AIDSM\_20101]

Manager for Adaptive Platform