**Document Title** Requirements on Intrusion

**Document Change History**

1 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

• no content change

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Identification No** 976

Detection System

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-5-2) 6

[4 Requirements Specification](#page-6-0) 7

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[3.1 Acronyms](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2 Abbreviations](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[4.1 Functional Requirements](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1 Initialization](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.2 Reporting of SEv](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.3 Buffering of reported Sev](#page-8-1) . . . . . . . . . . . . . . . . . . . . 9 [4.1.4 Qualification of SEv](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.4.1 Reporting Mode](#page-8-3) . . . . . . . . . . . . . . . . . . . . 9 [4.1.4.2 Filter Chains](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.4.3 Machine State Filter](#page-10-0) . . . . . . . . . . . . . . . . . . 11 [4.1.4.4 Sampling Filter](#page-10-1) . . . . . . . . . . . . . . . . . . . . . 11 [4.1.4.5 Aggregation Filter](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [4.1.4.6 Threshold Filter](#page-11-1) . . . . . . . . . . . . . . . . . . . . . 12 [4.1.5 Timestamping of Events](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13 [4.1.6 Propagation of QSEv to the IdsR](#page-12-1) . . . . . . . . . . . . . . . . 13 [4.1.7 Persisting of QSEv](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.1.8 Configuration](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.9 Re-Configuration](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.10 Update of IdsM Configuration](#page-15-1) . . . . . . . . . . . . . . . . . . 16 [4.1.11 Security related requirements](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [4.1.11.1 Basic Software Security Event Types](#page-16-1) . . . . . . . . . 17 [4.1.11.2 IdsM Security Event Types](#page-16-2) . . . . . . . . . . . . . . . 17 [4.1.11.3 End2End Authenticity of transmitted QSEvs](#page-16-3) . . . . . 17 [4.1.11.4 Authenticity of stored QSEv records](#page-17-0) . . . . . . . . . 18 [4.1.11.5 Availability](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18

[4.2 Non-Functional Requirements \(Qualities\)](#page-18-0) . . . . . . . . . . . . . . . . . 19

[5 Requirements Tracing](#page-18-1) 19

[6 References](#page-18-2) 19

3 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

[1.1 General Architecture of a distributed onboard IDS](#page-3-1) . . . . . . . . . . . . 4 [1.2 Security Sensors and Security Events](#page-4-0) . . . . . . . . . . . . . . . . . . 5 [1.3 Intrusion Detection System Manager](#page-4-1) . . . . . . . . . . . . . . . . . . . 5 [1.4 Intrusion Detection System Reporter](#page-4-2) . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

This document specifies requirements for the AUTOSAR **[Intrusion Detection](#page-5-5) [System](#page-5-5)** (**[IDS](#page-6-1)**) . The following section gives an overview of the elements of the IDS

An onboard IDS according to the AUTOSAR standard consists of the following ele-

<span id="page-3-2"></span>**Figure 1.1: Architecture of a distributed onboard IDS**

4 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

The elements of the onboard IDS are briefly described in the following sections.

and in which AUTOSAR document the element is described.

• Intrusion Detection System Manager (IdsM)

• Intrusion Detection System Reporter (IdsR)

• Security Event Memory (Sem)

<span id="page-3-1"></span>**1.1 General Architecture of a distributed onboard IDS**

[Figure](#page-3-2) [1.1](#page-3-2) shows the principle architecture of the distributed onboard IDS.

<span id="page-3-0"></span>**1 Scope of Document**

ments:

• Security Sensors

<span id="page-4-0"></span>**1.2 Security Sensors and Security Events**

is available via the General Definition Security Events [\[2\]](#page-18-4).

<span id="page-4-1"></span>**1.3 Intrusion Detection System Manager**

• and/or serialize the QSEv and transmit it to the IdsR.

<span id="page-4-2"></span>**1.4 Intrusion Detection System Reporter**

Depending on the configuration the IdsM can

module as described in SWS BSW General [\[1\]](#page-18-3).

[\[3\]](#page-18-5) .

**[Events](#page-5-11)** (**[QSEv](#page-6-5)**).

ECU.

AUTOSAR BSW modules, CDD and SWC can act as **[Security Sensors](#page-5-6)**. Security sensors report **[Security Events](#page-5-7)** (**[SEv](#page-6-2)**) to the IdsM. AUTOSAR standardizes a subset of **[Security Event Type](#page-5-8)s** which can be reported by the AUTOSAR BSW. Each BSW SWS lists the **[Security Event Type](#page-5-8)s** which are reported by the respective

An overview of the **[Security Event Type](#page-5-8)s** which are standardized by AUTOSAR

SWC and CDD can also report custom **[Security Event Type](#page-5-8)s** which are not standardized in AUTOSAR. The properties of **[Security Event Type](#page-5-8)s** which are reported by specific ECUs can be specified by using the **[Security Extract](#page-5-9)** (**[SecXT](#page-6-3)**)

The **[IdsM](#page-6-4)** buffers the reported security events. Furthermore the IdsM applies a set of consecutive filters to the reported SEv. A set of consecutive filters is called a **[Filter](#page-5-10) [Chain](#page-5-10)**. If SEv pass their Filter Chain they are regarded as **[Qualified Security](#page-5-11)**

• pass the QSEv to a **[Security Event Memory](#page-5-12)** (**[Sem](#page-6-6)**) to persist it on the local

In this document the system requirements of the IdsM are specified. The SWS IdsM CP [\[4\]](#page-18-6) specifies the software requirements for the Classic Platform IdsM. The SWS

The **[Intrusion Detection System Reporter](#page-5-13)** (**[IdsR](#page-6-7)**) receives the QSEv from the IdsM instances of the different ECUs. The communication protocol between the IdsM instances and the IdsR is specified in the IdsM protocol specification [\[6\]](#page-19-0). The IdsR should typically further enrich the received data e.g. with geo-position. Depending on the needs of the OEM the data can be propagated to a **[SOC](#page-6-8)** for further analysis in a **[SIEM](#page-6-9)** solution. A specification of the IdsR is not provided by AUTOSAR.

5 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

IdsM AP [\[5\]](#page-18-7) specifies the software requirements for the Adaptive Platform IdsM.

<span id="page-5-0"></span>**2 Conventions to be used**

<span id="page-5-2"></span>**3 Acronyms and abbreviations**

**Acronym Description:**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

<span id="page-5-10"></span><span id="page-5-5"></span>Filter Chain A set of consecutive filters which is applied to Security Events-Intrusion Detection System An Intrusion Detection System is a security control which detects and processes security events.

reported by security sensors.

<span id="page-5-9"></span>Security Extract The Security Extract specifies which security events are handled

<span id="page-5-8"></span>Security Event Type A security event type can be identified by its security event type

<span id="page-5-7"></span>Security Events Onboard Security Events are instances of security event types

<span id="page-5-12"></span>Security Event Memory A user defined diagnostic event memory which is independent

<span id="page-5-11"></span>Qualified Security Events Security events which pass their filter chain are regarded as Qualified Security Events.

Security Operation Centre Organization of security and domain experts who are analyzing

**Table 3.1: Acronyms**

6 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

<span id="page-5-6"></span>Security Sensors BSW or SWC which report security events to the Idsm.

rity events received from Idsm instances.

and share the same security event type ID.

from the primary diagnostic event memory.

which are reported by BSW or SWC to the IdsM.

Process for handling a confirmed security incident

security events and contributing to mitigation of threats.

The Intrusion Detection System Manager handles security events

The Intrusion Detection System Reporter handles qualified secu-

ID. Instances of security event types are called security events

by IdsM instances and their configuration parameters.

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[7\]](#page-19-1)).

Traceability ([\[7\]](#page-19-1)).

<span id="page-5-3"></span>**3.1 Acronyms**

Manager

porter

Intrusion Detection System

<span id="page-5-13"></span>Intrusion Detection System Re-

Security Incident and Event

<span id="page-5-4"></span>**3.2 Abbreviations**

Management

**Abbreviation Description:**

<span id="page-6-3"></span><span id="page-6-2"></span>SecXT Security Extract SEv Security Event

<span id="page-6-1"></span>IDS Intrusion Detection System

<span id="page-6-6"></span><span id="page-6-5"></span>QSEv Qualified Security Event Sem Security Event Memory

<span id="page-6-8"></span>SOC Security Operation Centre

• UC1: Collect data about security events (SEv)

• UC4: Forward QSEv to ECU with **[SOC](#page-6-8)** connection

• UC5: Provide access to locally stored QSEv records

• UC6: Re-configure qualification parameters during operation

The use case IDs are referenced from the following requirements.

<span id="page-6-0"></span>**4 Requirements Specification**

• UC3: Locally store QSEv records

• UC7: Update IdsM configuration

• UC8: Protect IdsM configuration

• UC9: Protect IdsM data in transit and in rest

<span id="page-6-7"></span><span id="page-6-4"></span>IdsM Intrusion Detection System Manager IdsR Intrusion Detection System Reporter

<span id="page-6-9"></span>SIEM Security Incident and Event Management

The following use cases drive the requirements for the onboard **[IDS](#page-6-1)**.

**Table 3.2: Abbreviations**

• UC2: Filter qualified onboard security events (QSEv) from security event data

[Figure](#page-7-2) [4.1](#page-7-2) shows an abstract functional architecture of the IDS. The principal allocation of the functional elements refers to both the CP and AP altough the actual technical architecture differs as outlined in the respective SWS. The figure shows the overall functional elements of the IDS and which functional elements are covered by the IdsM.

7 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

<span id="page-7-2"></span>**Figure 4.1: Abstract functional elements of the IdsM**

8 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

The IdsM needs configuration information to perform its operation. Therefore, this information shall get recovered from NVM and initialized before it starts its

<span id="page-7-0"></span>**4.1 Functional Requirements**

–

<span id="page-7-3"></span>**[RS\_Ids\_00100]**{DRAFT} **Initialization of the IdsM** d

processing operation.

*Description:* The IdsM qualification rules shall get initialized at start-up

<span id="page-7-1"></span>**4.1.1 Initialization**

*Dependencies:* – *Use Case:* UC8 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Rationale:*

*Supporting Material:*

The IdsM shall provide interfaces for reporting SEv. The interfaces shall allow

• Context data: Optional data which can be used to analyze the security

• Security event type: Uniquely identifies the security event type

• Timestamp: Optional timestamp provided by the sensor.

• Count: Optional count provided by the sensor. *Rationale:* Security events can be reported by basic software, complex device drivers and

<span id="page-8-0"></span>**4.1.2 Reporting of SEv**

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

**IdsM instance** d

<span id="page-8-2"></span>**4.1.4 Qualification of SEv**

<span id="page-8-3"></span>**4.1.4.1 Reporting Mode**

*Supporting Material:*

–

<span id="page-8-1"></span>**4.1.3 Buffering of reported Sev**

–

<span id="page-8-4"></span>**[RS\_Ids\_00200]**{DRAFT} **Provide Interface for reporting SEv** d

to report the following SEv properties:

event in the SOC.

application software to the IdsM.

<span id="page-8-5"></span>**[RS\_Ids\_00210]**{DRAFT} **IdsM shall buffer reported SEv for callers** d

data is completely processed by the IdsM.

*Rationale:* The IdsM shall buffer the SEv and context data for the SEv sensors until the

<span id="page-8-6"></span>**[RS\_Ids\_00310]**{DRAFT} **Configure reporting mode per Security Event Type and**

9 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

*Description:* The IdsM shall buffer reported SEv for callers

The IdsM shall support to configure the reporting mode for each **[Security](#page-5-8) [Event Type](#page-5-8)** handled by an IdsM instance. The reporting mode shall include options to (a) turn off processing of SEvs, (b) discard context data, and (c)

*Rationale:* The reporting mode allows to control whether the event is of interest at all and

OFF IdsM shall discard the SEv without further processing. BRIEF If the **[SEv](#page-6-2)** has been reported including context data,

DETAILED If the **[SEv](#page-6-2)** has been reported including context data,

BRIEF\_BYPASSING\_FILTERS IdsM shall report or persist the **[SEv](#page-6-2)** without context

any filter chain.

**Table 4.1: Reporting Mode Filter Values**

<span id="page-9-1"></span>**[RS\_Ids\_00300]**{DRAFT} **Provide configurable filter chains for qualifying SEv** d

5

10 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

IdsM shall shall discard the context data from further

processing, transmission, and storage.

The IdsM shall support the qualification of **[SEv](#page-6-2)** by applying a configurable chain of filters to the reported SEv. One configured sequence of filters is called

Not always a single SEv shall be directly handled as a qualified security event. Depending on project specific security analysis one or more filters can be applied to the reported SEv.If an SEv passes all filters of the applied filter chain, the event is qualified (i.e., it is a **[QSEv](#page-6-5)**). The event will then be transmitted

IdsM shall keep the context data for potential transmission or persisting of the **[QSEv](#page-6-5)**.

data without further application of any filter chain.

IdsM shall report or persist the **[SEv](#page-6-2)** with context data (if provided by the sensor) without further application of

bypass subsequent filters.

*Reporting Mode Level Related Behavior*

**[Filter Chain](#page-5-10)**.

and/or persisted.

whether it should be further processed.

*Description:*

*Supporting Material:*

DE-

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

–

TAILED\_BYPASSING\_FILTERS

<span id="page-9-0"></span>**4.1.4.2 Filter Chains**

*Description:*

*Rationale:*

4

The IdsM shall support the creation of multiple [Filter Chain](#page-5-10)s and the individual assignment of each SEv of a given **[Security Event Type](#page-5-8)s** to a

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

<span id="page-10-1"></span>**4.1.4.4 Sampling Filter**

*Supporting Material:*

–

–

<span id="page-10-0"></span>**4.1.4.3 Machine State Filter**

–

<span id="page-10-2"></span>**[RS\_Ids\_00301]**{DRAFT} **Provide multiple filter chains** d

<span id="page-10-3"></span>**[RS\_Ids\_00320]**{DRAFT} **Support machine state filter** d

ignored in other states.

<span id="page-10-4"></span>**[RS\_Ids\_00330]**{DRAFT} **Support sampling filter** d

specific filter chain per IdsM instance.

*Rationale:* Different Security Event definitions may require different filter chains.

*Description:* The IdsM shall support the ECU/machine state depended handling of SEvs. *Rationale:* Certain event definitions may be relevant only in certain states and should be

11 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:* The IdsM shall support the sampling of SEvs.

<span id="page-11-2"></span>**[RS\_Ids\_00340]**{DRAFT} **Support Aggregation filter** d

occurrences.

<span id="page-11-3"></span>**[RS\_Ids\_00350]**{DRAFT} **Support Threshold filter** d

incident that should be reported.

–

*Description:* The IdsM shall support to aggregate multiple SEvs into one QSEv that indicates how often the aggregated SEv occured.

*Description:* The IdsM shall support to forward SEvs only, if they occurred more frequently than a configurable threshold within a configurable interval.

5

12 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

Aggregation of events can reduce resource consumption for SEvs occurring at a high frequency, while maintaining information on the total number of event

SEvs may be triggered on a regular basis by normal operation which should not be reported, however, a deviation from the normal frequency might indicate an

be reduced.

–

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

<span id="page-11-0"></span>**4.1.4.5 Aggregation Filter**

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

<span id="page-11-1"></span>**4.1.4.6 Threshold Filter**

*Rationale:* The data rate for security events that can occur with a very high frequency can

4

*Supporting Material:*

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Supporting Material:*

*Supporting Material:*

–

<span id="page-12-0"></span>**4.1.5 Timestamping of Events**

–

–

<span id="page-12-1"></span>**4.1.6 Propagation of QSEv to the IdsR**

<span id="page-12-2"></span>**[RS\_Ids\_00502]**{DRAFT} **Event Timestamps** d

<span id="page-12-3"></span>**[RS\_Ids\_00503]**{DRAFT} **Timestamp Sources** d

timestamps.

*Description:* IdsM shall provide mechanisms to add timestamps to SEvs *Rationale:* Analysis of events may require the time of occurrence of events.

*Description:* IdsM shall provide mechanisms to let application or sensor software provide

<span id="page-12-4"></span>**[RS\_Ids\_00510]**{DRAFT} **The IdsM shall allow to transmit QSEv to the IdsR** d

*Description:* IdsM shall allow to transmit the **[QSEv](#page-6-5)** and context data by using an IDS protocol [\[6\]](#page-19-0) which is independent from the underlying bus technology. 5

13 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

*Rationale:* Project specific applications or sensors may provide more accurate timestamps

4

QSEv are reported by ECUs which can be connected to the rest of the E/E-Architecture with a variety of bus systems. The **[IdsR](#page-6-7)** can relay events to

The IdsM shall be able to locally persist QSEvs via a user defined diagnostic memory. The user defined diagnostic memory shall be separate from the main diagnostic memory to allow separate access control and protection of the NVM block which is used to store the QSEv records. (Such a user defined diagnostic memory is also called a **[Security Event Memory](#page-5-12)**) The following properties

• IDS Protocol header which indicates the protocol version and the used

• Counter which indicates how often the SEv was reported before it was

• Time stamp (optional) which indicates the point in time when the SEv

• Context data (optional) which provides additional information which can be evaluated in the an SOC, by a diagnostic tester, or by any other

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Supporting Material:*

*Use Case:* UC3, UC5 *AppliesTo:* CP, AP

–

*Dependencies:* – *Use Case:* UC4 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

<span id="page-13-0"></span>**4.1.7 Persisting of QSEv**

the SOC.

<span id="page-13-1"></span>**[RS\_Ids\_00400]**{DRAFT} **Persist QSEv records** d

of a **[QSEv](#page-6-5)** shall be persisted:

protocol options

qualified

was qualified

authenticity

relying on, e.g., network connectivity.

• Identifier for the instance of the IdsM

• Identifier for the SEv which was qualified

• Identifier for the instance of the sensor module

security analysis instance which has access rights.

*Rationale:* Persisted QSEvs can be accessed at a later point in time for analysis without

14 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

• Signature (optional) which supports IdsM to **[SOC](#page-6-8)** integrity and

–

<span id="page-14-0"></span>**4.1.8 Configuration**

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* UC3 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

–

IdsM

–

–

*Rationale:*

*Supporting Material:*

<span id="page-14-1"></span>**[RS\_Ids\_00600]**{DRAFT} **Configuration of SEv** d

*Description:* It shall be configurable which SEv are reported to the IdsM.

configurable per security event type per IdsM instance.

<span id="page-14-2"></span>**[RS\_Ids\_00610]**{DRAFT} **Configuration of qualification filters for SEv** d

*Description:* It shall be configurable which qualification filters are applied to a SEv by the

*Rationale:* Depending on a project specific security analysis different qualification filters need to be applied to qualify different SEv types.

<span id="page-14-3"></span>**[RS\_Ids\_00620]**{DRAFT} **Configuration of persistency handling for QSEv** d

properties (e.g. sizes of buffers) need to be configurable.

<span id="page-14-4"></span>**[RS\_Ids\_00630]**{DRAFT} **Configuration of propagation handling for QSEv** d

15 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

Depending on a project specific security analysis and the available ressources (e.g. NVM) decisions about persisting QSEv will be taken. The respective

*Description:* It shall be configurable if QSEv shall be locally persisted

Depending on a project specific security analysis some **[SEv](#page-6-2)** are regarded as relevant while other SEv are not regarded as relevant. In order to avoid unnecessary calls to the IdsM by the sensor modules this property shall be

*Description:* It shall be configurable if QSEv shall be propagated to a IdsR

Depending on a project specific security analysis and the available resources (e.g. onboard band with) decisions about propagation of QSEv will be taken. The respective properties (e.g. I-PDU for QSEv) need to be configurable.

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC6 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* – *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC7 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

<span id="page-15-0"></span>**4.1.9 Re-Configuration**

–

–

<span id="page-15-1"></span>**4.1.10 Update of IdsM Configuration**

chain configurations

performed by FBL or OTA.

<span id="page-15-2"></span>**[RS\_Ids\_00700] Reconfiguration during run-time** d

*Description:* Support re-configuration of reporting mode during runtime

*Rationale:* It shall be possible to change the reporting mode of SEv during runtime. The

<span id="page-15-3"></span>**[RS\_Ids\_00710] Replacement of complete filter chain configurations** d

*Description:* The IdsM shall allow to replace complete filter chain configurations.

IdsM shall provide an interface which can be used e.g. by diagnostic routines.

In situations like end of line programming, ECU initialization in a workshop, or rollout of new updates via OTA it shall be possible to replace complete filter

The actual replacement/update can be a standard SW update of a logical block

16 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

<span id="page-16-0"></span>**4.1.11 Security related requirements**

–

<span id="page-16-2"></span>**4.1.11.2 IdsM Security Event Types**

–

<span id="page-16-3"></span>**4.1.11.3 End2End Authenticity of transmitted QSEvs**

<span id="page-16-4"></span>**[RS\_Ids\_00505]**{DRAFT} **Authenticity of QSEvs** d

<span id="page-16-6"></span>**[RS\_Ids\_00820] IdsM Security Events** d

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

<span id="page-16-1"></span>**4.1.11.1 Basic Software Security Event Types**

security events to the IdsM.

*Description:* Basic software modules which are regarded as security relevant, shall report

Whether basic software modules are regarded as security relevant is discussed and decided by a dedicated AUTOSAR working group. Specification of security event types is done based on the needs of the involved AUTOSAR members.

The IdsM shall report IdsM specific security events in the following situations:

• If the IdsM traffic limitation was exceeded • If the IdsM context buffers are exhausted • If the IdsM event buffers are exhausted *Rationale:* The IdsM shall provide means to support his own security events

17 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

<span id="page-16-5"></span>**[RS\_Ids\_00810] Basic SW security events** d

*Description:* IdsM shall support signing QSEvs including all optional data (e.g., context data,

<span id="page-17-2"></span>**[RS\_Ids\_00430]**{DRAFT} **Support detection of manipulation of QSEv records** d

*Rationale:* Depending on the security analysis of the OEM it may be required to detect

*Description:* IdsM shall support limiting the rate of QSEvs transmitted to the **[IdsR](#page-6-7)** and the

18 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

bandwidth consumed by these transmissions.

The memory stack shall be able to optionally detect manipulation of persisted QSEv records. If a manipulation of QSEv records was detected, the memory

timestamp).

–

–

–

*Dependencies:* – *Use Case:* UC9 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC7 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

<span id="page-17-1"></span>**4.1.11.5 Availability**

*Dependencies:* – *Use Case:* UC9 *AppliesTo:* CP, AP

c*[\(RS\\_BRF\\_02038\)](#page-18-8)*

*Supporting Material:*

*Rationale:* Authenticity of events can be ensured.

<span id="page-17-0"></span>**4.1.11.4 Authenticity of stored QSEv records**

stack shall raise a security event.

manipulation of QSEv records.

<span id="page-17-3"></span>**[RS\_Ids\_00511]**{DRAFT} **Limit event rate and traffic** d

*Rationale:* Limit network bus load caused by IDS.

<span id="page-18-0"></span>**4.2 Non-Functional Requirements (Qualities)**

<span id="page-18-8"></span>**[RS\_BRF\_02038]** AUTOSAR shall support Intrusion Detection

<span id="page-18-3"></span>[1] General Specification of Basic Software Modules

<span id="page-18-4"></span>[2] Standardized M1 Models used for the Definition of AUTOSAR

<span id="page-18-7"></span>[5] Specification of Intrusion Detection System Manager for Adaptive Platform

19 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

AUTOSAR\_SWS\_AdaptiveIntrusionDetectionSystemManager

AUTOSAR\_SWS\_BSWGeneral

<span id="page-18-5"></span>[3] Security Extract Template

AUTOSAR\_MOD\_GeneralDefinitions

AUTOSAR\_TPS\_SecurityExtractTemplate

<span id="page-18-6"></span>[4] Specification of Intrusion Detection System Manager AUTOSAR\_SWS\_IntrusionDetectionSystemManager

System (IDS) security controls

The following table references the features specified in [\[8\]](#page-19-2) and links to the fulfillments

**Feature Description Satisfied by**

<span id="page-18-1"></span>**5 Requirements Tracing**

of these.

<span id="page-18-2"></span>**6 References**

AUTOSAR FO R21-11

[\[RS\\_Ids\\_00100\]](#page-7-3) [\[](#page-8-4) [RS\\_Ids\\_00200\]](#page-8-4) [\[](#page-8-5) [RS\\_Ids\\_00210\]](#page-8-5) [\[RS\\_Ids\\_00300\]](#page-9-1) [\[RS\\_Ids\\_00301\]](#page-10-2) [\[RS\\_Ids\\_00310\]](#page-8-6) [\[RS\\_Ids\\_00320\]](#page-10-3) [\[RS\\_Ids\\_00330\]](#page-10-4) [\[RS\\_Ids\\_00340\]](#page-11-2) [\[RS\\_Ids\\_00350\]](#page-11-3) [\[RS\\_Ids\\_00400\]](#page-13-1) [\[RS\\_Ids\\_00430\]](#page-17-2) [\[RS\\_Ids\\_00502\]](#page-12-2) [\[RS\\_Ids\\_00503\]](#page-12-3) [\[RS\\_Ids\\_00505\]](#page-16-4) [\[RS\\_Ids\\_00510\]](#page-12-4) [\[RS\\_Ids\\_00511\]](#page-17-3) [\[RS\\_Ids\\_00600\]](#page-14-1) [\[RS\\_Ids\\_00610\]](#page-14-2) [\[RS\\_Ids\\_00620\]](#page-14-3) [\[RS\\_Ids\\_00630\]](#page-14-4) [\[RS\\_Ids\\_00700\]](#page-15-2) [\[RS\\_Ids\\_00710\]](#page-15-3) [\[RS\\_Ids\\_00810\]](#page-16-5) [\[RS\\_Ids\\_00820\]](#page-16-6)

<span id="page-19-0"></span>[6] Specification of Intrusion Detection System Protocol AUTOSAR\_PRS\_IntrusionDetectionSystem

20 of 20 Document ID 976: AUTOSAR\_RS\_IntrusionDetectionSystem

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-19-2"></span>[8] Requirements on AUTOSAR Features

<span id="page-19-1"></span>[7] Standardization Template

AUTOSAR\_RS\_Features