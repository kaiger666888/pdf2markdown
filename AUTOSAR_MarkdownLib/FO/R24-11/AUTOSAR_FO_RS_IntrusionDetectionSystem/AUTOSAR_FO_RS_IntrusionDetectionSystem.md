**Document Title** Requirements on Intrusion

**Document Change History**

1 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

• No content changes

• No content changes

• No content changes

• no content change

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 976

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

Detection System

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[3.1 Acronyms](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Abbreviations](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Functional Requirements](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 Initialization](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.2 Reporting of SEv](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.3 Buffering of reported Sev](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [4.1.4 Qualification of SEv](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.1.4.1 Reporting Mode](#page-11-2) . . . . . . . . . . . . . . . . . . . . . 12 [4.1.4.2 Filter Chains](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [4.1.4.3 Machine State Filter](#page-13-0) . . . . . . . . . . . . . . . . . . . 14 [4.1.4.4 Sampling Filter](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.4.5 Aggregation Filter](#page-14-1) . . . . . . . . . . . . . . . . . . . . . 15 [4.1.4.6 Threshold Filter](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.5 Timestamping of Events](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . 16 [4.1.6 Propagation of QSEv to the IdsR](#page-16-0) . . . . . . . . . . . . . . . . . 17 [4.1.7 Persisting of QSEv](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.8 Configuration](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.1.9 Re-Configuration](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.10 Update of IdsM Configuration](#page-20-1) . . . . . . . . . . . . . . . . . . . 21 [4.1.11 Security related requirements](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [4.1.11.1 Basic Software Security Event Types](#page-21-1) . . . . . . . . . . 22 [4.1.11.2 IdsM Security Event Types](#page-21-2) . . . . . . . . . . . . . . . . 22 [4.1.11.3 End2End Authenticity of transmitted QSEvs](#page-22-0) . . . . . . 23 [4.1.11.4 Authenticity of stored QSEv records](#page-22-1) . . . . . . . . . . 23 [4.1.11.5 Availability](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24

[4.2 Non-Functional Requirements \(Qualities\)](#page-23-1) . . . . . . . . . . . . . . . . . . 24

[5 Requirements Tracing](#page-24-0) 25

[6 References](#page-25-0) 26

[A Change history of AUTOSAR traceable items](#page-26-0) 27

3 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

[lease R23-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-26-1)

[1.1 General Architecture of a distributed onboard IDS](#page-4-1) . . . . . . . . . . . . . 5 [1.2 Security Sensors and Security Events](#page-5-0) . . . . . . . . . . . . . . . . . . . 6 [1.3 Intrusion Detection System Manager](#page-5-1) . . . . . . . . . . . . . . . . . . . . 6 [1.4 Intrusion Detection System Reporter](#page-5-2) . . . . . . . . . . . . . . . . . . . . 6

**Contents**

[A.1.1 Added Requirements in R24-11](#page-26-2) . . . . . . . . . . . . . . . . . 27 [A.1.2 Changed Requirements in R24-11](#page-26-3) . . . . . . . . . . . . . . . . 27 [A.1.3 Deleted Requirements in R24-11](#page-26-4) . . . . . . . . . . . . . . . . . 27

4 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

This document specifies requirements for the AUTOSAR **[Intrusion Detection](#page-7-3) [System](#page-7-3)** (**[IDS](#page-7-4)**) . The following section gives an overview of the elements of the IDS

An onboard IDS according to the AUTOSAR standard consists of the following ele-

<span id="page-4-2"></span>**Figure 1.1: Architecture of a distributed onboard IDS**

5 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

The elements of the onboard IDS are briefly described in the following sections.

and in which AUTOSAR document the element is described.

• Intrusion Detection System Manager (IdsM)

• Intrusion Detection System Reporter (IdsR)

• Security Event Memory (Sem)

<span id="page-4-1"></span>**1.1 General Architecture of a distributed onboard IDS**

[Figure](#page-4-2) [1.1](#page-4-2) shows the principle architecture of the distributed onboard IDS.

<span id="page-4-0"></span>**1 Scope of Document**

ments:

• Security Sensors

<span id="page-5-0"></span>**1.2 Security Sensors and Security Events**

is available via the General Definition Security Events [\[2\]](#page-25-2).

<span id="page-5-1"></span>**1.3 Intrusion Detection System Manager**

• and/or serialize the QSEv and transmit it to the IdsR.

<span id="page-5-2"></span>**1.4 Intrusion Detection System Reporter**

Depending on the configuration the IdsM can

module as described in SWS BSW General [\[1\]](#page-25-1).

[\[3\]](#page-25-3) .

**[Events](#page-7-13)** (**[QSEv](#page-7-14)**).

ECU.

AUTOSAR BSW modules, CDD and SWC can act as **[Security Sensors](#page-7-5)**. Security sensors report **[Security Events](#page-7-6)** (**[SEv](#page-7-7)**) to the IdsM. AUTOSAR standardizes a subset of **[Security Event Type](#page-7-8)s** which can be reported by the AUTOSAR BSW. Each BSW SWS lists the **[Security Event Type](#page-7-8)s** which are reported by the respective

An overview of the **[Security Event Type](#page-7-8)s** which are standardized by AUTOSAR

SWC and CDD can also report custom **[Security Event Type](#page-7-8)s** which are not standardized in AUTOSAR. The properties of **[Security Event Type](#page-7-8)s** which are reported by specific ECUs can be specified by using the **[Security Extract](#page-7-9)** (**[SecXT](#page-7-10)**)

The **[IdsM](#page-7-11)** buffers the reported security events. Furthermore the IdsM applies a set of consecutive filters to the reported SEv. A set of consecutive filters is called a **[Filter](#page-7-12) [Chain](#page-7-12)**. If SEv pass their Filter Chain they are regarded as **[Qualified Security](#page-7-13)**

• pass the QSEv to a **[Security Event Memory](#page-7-15)** (**[Sem](#page-7-16)**) to persist it on the local

In this document the system requirements of the IdsM are specified. The SWS IdsM CP [\[4\]](#page-25-4) specifies the software requirements for the Classic Platform IdsM. The SWS

The **[Intrusion Detection System Reporter](#page-7-17)** (**[IdsR](#page-7-18)**) receives the QSEv from the IdsM instances of the different ECUs. The communication protocol between the IdsM instances and the IdsR is specified in the IdsM protocol specification [\[6\]](#page-25-6). The IdsR should typically further enrich the received data e.g. with geo-position. Depending on the needs of the OEM the data can be propagated to a **[SOC](#page-7-19)** for further analysis in a **[SIEM](#page-7-20)** solution. A specification of the IdsR is not provided by AUTOSAR.

6 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

IdsM AP [\[5\]](#page-25-5) specifies the software requirements for the Adaptive Platform IdsM.

<span id="page-6-0"></span>**2 Conventions to be used**

([\[7\]](#page-25-7)).

Traceability ([\[7\]](#page-25-7)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

The Intrusion Detection System Manager handles security events

The Intrusion Detection System Reporter handles qualified secu-

ID. Instances of security event types are called security events

by IdsM instances and their configuration parameters.

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

<span id="page-7-12"></span><span id="page-7-3"></span>Filter Chain A set of consecutive filters which is applied to Security Events-Intrusion Detection System An Intrusion Detection System is a security control which detects and processes security events.

reported by security sensors.

<span id="page-7-9"></span>Security Extract The Security Extract specifies which security events are handled

<span id="page-7-8"></span>Security Event Type A security event type can be identified by its security event type

<span id="page-7-6"></span>Security Events Onboard Security Events are instances of security event types

<span id="page-7-15"></span>Security Event Memory A user defined diagnostic event memory which is independent

<span id="page-7-13"></span>Qualified Security Events Security events which pass their filter chain are regarded as Qualified Security Events.

Security Operation Centre Organization of security and domain experts who are analyzing

**Table 3.1: Acronyms**

**Table 3.2: Abbreviations**

8 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

<span id="page-7-5"></span>Security Sensors BSW or SWC which report security events to the Idsm.

rity events received from Idsm instances.

and share the same security event type ID.

from the primary diagnostic event memory.

which are reported by BSW or SWC to the IdsM.

Process for handling a confirmed security incident

security events and contributing to mitigation of threats.

**Acronym Description:**

<span id="page-7-1"></span>**3.1 Acronyms**

Manager

porter

Intrusion Detection System

<span id="page-7-17"></span>Intrusion Detection System Re-

Security Incident and Event

<span id="page-7-2"></span>**3.2 Abbreviations**

**Abbreviation Description:**

<span id="page-7-10"></span><span id="page-7-7"></span>SecXT Security Extract SEv Security Event

<span id="page-7-4"></span>IDS Intrusion Detection System

<span id="page-7-16"></span><span id="page-7-14"></span>QSEv Qualified Security Event Sem Security Event Memory

<span id="page-7-19"></span>SOC Security Operation Centre

<span id="page-7-18"></span><span id="page-7-11"></span>IdsM Intrusion Detection System Manager IdsR Intrusion Detection System Reporter

<span id="page-7-20"></span>SIEM Security Incident and Event Management

Management

<span id="page-8-0"></span>**4 Requirements Specification**

• UC3: Locally store QSEv records

• UC7: Update IdsM configuration

• UC8: Protect IdsM configuration

• UC9: Protect IdsM data in transit and in rest

• UC1: Collect data about security events (SEv)

• UC4: Forward QSEv to ECU with **[SOC](#page-7-19)** connection

• UC5: Provide access to locally stored QSEv records

• UC6: Re-configure qualification parameters during operation

The use case IDs are referenced from the following requirements.

The following use cases drive the requirements for the onboard **[IDS](#page-7-4)**.

• UC2: Filter qualified onboard security events (QSEv) from security event data

[Figure](#page-9-2) [4.1](#page-9-2) shows an abstract functional architecture of the IDS. The principal allocation of the functional elements refers to both the CP and AP altough the actual technical architecture differs as outlined in the respective SWS. The figure shows the overall functional elements of the IDS and which functional elements are covered by the IdsM.

9 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

<span id="page-9-2"></span>**Figure 4.1: Abstract functional elements of the IdsM**

The IdsM needs configuration information to perform its operation. Therefore, this information shall get recovered from NVM and initialized before it starts its

5

10 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

<span id="page-9-0"></span>**4.1 Functional Requirements**

<span id="page-9-3"></span>**[RS\_Ids\_00100] Initialization of the IdsM**

*Description:* The IdsM qualification rules shall get initialized at start-up

processing operation.

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

*Status:* DRAFT

<span id="page-9-1"></span>**4.1.1 Initialization**

d

*Rationale:*

*Dependencies:* – *Use Case:* UC8 *AppliesTo:* CP, AP

4

The IdsM shall provide interfaces for reporting SEv. The interfaces shall allow

• Context data: Optional data which can be used to analyze the security event

• Security event type: Uniquely identifies the security event type

• Timestamp: Optional timestamp provided by the sensor.

*Rationale:* Security events can be reported by basic software, complex device drivers and

11 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

• Count: Optional count provided by the sensor.

*Supporting Material:*

c

d

*Description:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

–

<span id="page-10-1"></span>**[RS\_Ids\_00200] Provide Interface for reporting SEv**

in the SOC.

to report the following SEv properties:

application software to the IdsM.

<span id="page-10-0"></span>**4.1.2 Reporting of SEv**

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-11-0"></span>**4.1.3 Buffering of reported Sev**

*Status:* DRAFT

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

*Supporting Material:*

**instance**

*Description:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

d

d

c

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-11-1"></span>**4.1.4 Qualification of SEv**

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

bypass subsequent filters.

whether it should be further processed.

<span id="page-11-2"></span>**4.1.4.1 Reporting Mode**

<span id="page-11-3"></span>**[RS\_Ids\_00210] IdsM shall buffer reported SEv for callers**

*Description:* The IdsM shall buffer reported SEv for callers

*Rationale:* The IdsM shall buffer the SEv and context data for the SEv sensors until the

<span id="page-11-4"></span>**[RS\_Ids\_00310] Configure reporting mode per Security Event Type and IdsM**

*Rationale:* The reporting mode allows to control whether the event is of interest at all and

12 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

The IdsM shall support to configure the reporting mode for each **[Security](#page-7-8) [Event Type](#page-7-8)** handled by an IdsM instance. The reporting mode shall include options to (a) turn off processing of SEvs, (b) discard context data, and (c)

data is completely processed by the IdsM.

IdsM shall shall discard the context data from further

processing, transmission, and storage.

The IdsM shall support the qualification of **[SEv](#page-7-7)** by applying a configurable chain of filters to the reported SEv. One configured sequence of filters is called

Not always a single SEv shall be directly handled as a qualified security event. Depending on project specific security analysis one or more filters can be applied to the reported SEv.If an SEv passes all filters of the applied filter chain, the event is qualified (i.e., it is a **[QSEv](#page-7-14)**). The event will then be transmitted

13 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

IdsM shall keep the context data for potential transmission or persisting of the **[QSEv](#page-7-14)**.

data without further application of any filter chain.

IdsM shall report or persist the **[SEv](#page-7-7)** with context data (if provided by the sensor) without further application of

*Reporting Mode Level Related Behavior*

DE-

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

TAILED\_BYPASSING\_FILTERS

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

**[Filter Chain](#page-7-12)**.

and/or persisted.

<span id="page-12-0"></span>**4.1.4.2 Filter Chains**

OFF IdsM shall discard the SEv without further processing. BRIEF If the **[SEv](#page-7-7)** has been reported including context data,

DETAILED If the **[SEv](#page-7-7)** has been reported including context data,

BRIEF\_BYPASSING\_FILTERS IdsM shall report or persist the **[SEv](#page-7-7)** without context

any filter chain.

<span id="page-12-1"></span>**[RS\_Ids\_00300] Provide configurable filter chains for qualifying SEv**

**Table 4.1: Reporting Mode Filter Values**

The IdsM shall support the creation of multiple [Filter Chain](#page-7-12)s and the individual assignment of each SEv of a given **[Security Event Type](#page-7-8)s** to a

<span id="page-13-1"></span>**[RS\_Ids\_00301] Provide multiple filter chains**

specific filter chain per IdsM instance.

*Rationale:* Different Security Event definitions may require different filter chains.

*Description:* The IdsM shall support the ECU/machine state depended handling of SEvs. *Rationale:* Certain event definitions may be relevant only in certain states and should be

14 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

*Status:* DRAFT

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-13-0"></span>**4.1.4.3 Machine State Filter**

*Status:* DRAFT

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

*Supporting Material:*

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-13-2"></span>**[RS\_Ids\_00320] Support machine state filter**

ignored in other states.

<span id="page-14-0"></span>**4.1.4.4 Sampling Filter**

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

*Supporting Material:*

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

*Status:* DRAFT

<span id="page-14-2"></span>**[RS\_Ids\_00330] Support sampling filter**

be reduced.

<span id="page-14-3"></span>**[RS\_Ids\_00340] Support Aggregation filter**

occurrences.

*Description:* The IdsM shall support the sampling of SEvs.

*Rationale:* The data rate for security events that can occur with a very high frequency can

*Description:* The IdsM shall support to aggregate multiple SEvs into one QSEv that indicates how often the aggregated SEv occured.

15 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

Aggregation of events can reduce resource consumption for SEvs occurring at a high frequency, while maintaining information on the total number of event

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-14-1"></span>**4.1.4.5 Aggregation Filter**

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-15-0"></span>**4.1.4.6 Threshold Filter**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

*Status:* DRAFT

<span id="page-15-2"></span>**[RS\_Ids\_00350] Support Threshold filter**

*Description:* The IdsM shall support to forward SEvs only, if they occurred more frequently than a configurable threshold within a configurable interval.

incident that should be reported.

*Description:* IdsM shall provide mechanisms to add timestamps to SEvs *Rationale:* Analysis of events may require the time of occurrence of events.

16 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

SEvs may be triggered on a regular basis by normal operation which should not be reported, however, a deviation from the normal frequency might indicate an

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-15-1"></span>**4.1.5 Timestamping of Events**

*Status:* DRAFT

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

*Supporting Material:*

<span id="page-15-3"></span>**[RS\_Ids\_00502] Event Timestamps**

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-16-1"></span>**[RS\_Ids\_00503] Timestamp Sources**

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-16-0"></span>**4.1.6 Propagation of QSEv to the IdsR**

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

the SOC.

–

timestamps.

*Description:* IdsM shall provide mechanisms to let application or sensor software provide

<span id="page-16-2"></span>**[RS\_Ids\_00510] The IdsM shall allow to transmit QSEv to the IdsR**

*Description:* IdsM shall allow to transmit the **[QSEv](#page-7-14)** and context data by using an IDS protocol [\[6\]](#page-25-6) which is independent from the underlying bus technology.

17 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

QSEv are reported by ECUs which can be connected to the rest of the E/E-Architecture with a variety of bus systems. The **[IdsR](#page-7-18)** can relay events to

*Rationale:* Project specific applications or sensors may provide more accurate timestamps

*Status:* DRAFT

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

*Supporting Material:*

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC4 *AppliesTo:* CP, AP

The IdsM shall be able to locally persist QSEvs via a user defined diagnostic memory. The user defined diagnostic memory shall be separate from the main diagnostic memory to allow separate access control and protection of the NVM block which is used to store the QSEv records. (Such a user defined diagnostic memory is also called a **[Security Event Memory](#page-7-15)**) The following properties

• IDS Protocol header which indicates the protocol version and the used

• Counter which indicates how often the SEv was reported before it was

• Time stamp (optional) which indicates the point in time when the SEv was

• Context data (optional) which provides additional information which can be evaluated in the an SOC, by a diagnostic tester, or by any other security

• Signature (optional) which supports IdsM to **[SOC](#page-7-19)** integrity and authenticity

<span id="page-17-0"></span>**4.1.7 Persisting of QSEv**

*Status:* DRAFT

d

*Description:*

*Dependencies:* –

*Supporting Material:*

c

*Use Case:* UC3, UC5 *AppliesTo:* CP, AP

–

<span id="page-17-1"></span>**[RS\_Ids\_00400] Persist QSEv records**

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

of a **[QSEv](#page-7-14)** shall be persisted:

• Identifier for the instance of the IdsM

• Identifier for the SEv which was qualified

analysis instance which has access rights.

relying on, e.g., network connectivity.

*Rationale:* Persisted QSEvs can be accessed at a later point in time for analysis without

18 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

• Identifier for the instance of the sensor module

protocol options

qualified

qualified

<span id="page-18-0"></span>**4.1.8 Configuration**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

*Supporting Material:*

<span id="page-18-1"></span>**[RS\_Ids\_00600] Configuration of SEv**

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

IdsM

–

*Description:* It shall be configurable which SEv are reported to the IdsM.

<span id="page-18-2"></span>**[RS\_Ids\_00610] Configuration of qualification filters for SEv**

configurable per security event type per IdsM instance.

*Description:* It shall be configurable which qualification filters are applied to a SEv by the

*Rationale:* Depending on a project specific security analysis different qualification filters need to be applied to qualify different SEv types.

19 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

Depending on a project specific security analysis some **[SEv](#page-7-7)** are regarded as relevant while other SEv are not regarded as relevant. In order to avoid unnecessary calls to the IdsM by the sensor modules this property shall be

*Status:* DRAFT

Depending on a project specific security analysis and the available ressources (e.g. NVM) decisions about persisting QSEv will be taken. The respective

Depending on a project specific security analysis and the available resources (e.g. onboard band with) decisions about propagation of QSEv will be taken. The respective properties (e.g. I-PDU for QSEv) need to be configurable.

20 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

properties (e.g. sizes of buffers) need to be configurable.

<span id="page-19-0"></span>**[RS\_Ids\_00620] Configuration of persistency handling for QSEv**

*Description:* It shall be configurable if QSEv shall be locally persisted

<span id="page-19-1"></span>**[RS\_Ids\_00630] Configuration of propagation handling for QSEv**

*Description:* It shall be configurable if QSEv shall be propagated to a IdsR

*Status:* DRAFT

d

c

d

c

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC6 *AppliesTo:* CP, AP

*Dependencies:* – *Use Case:* UC3 *AppliesTo:* CP, AP

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-20-0"></span>**4.1.9 Re-Configuration**

*Dependencies:* – *Use Case:* – *AppliesTo:* CP, AP

*Supporting Material:*

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC7 *AppliesTo:* CP, AP

<span id="page-20-2"></span>**[RS\_Ids\_00700] Reconfiguration during run-time**

*Description:* Support re-configuration of reporting mode during runtime

<span id="page-20-3"></span>**[RS\_Ids\_00710] Replacement of complete filter chain configurations**

*Description:* The IdsM shall allow to replace complete filter chain configurations.

*Rationale:* It shall be possible to change the reporting mode of SEv during runtime. The

IdsM shall provide an interface which can be used e.g. by diagnostic routines.

In situations like end of line programming, ECU initialization in a workshop, or rollout of new updates via OTA it shall be possible to replace complete filter

The actual replacement/update can be a standard SW update of a logical block

21 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-20-1"></span>**4.1.10 Update of IdsM Configuration**

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

chain configurations

performed by FBL or OTA.

<span id="page-21-0"></span>**4.1.11 Security related requirements**

<span id="page-21-1"></span>**4.1.11.1 Basic Software Security Event Types**

security events to the IdsM.

*Description:* Basic software modules which are regarded as security relevant, shall report

Whether basic software modules are regarded as security relevant is discussed and decided by a dedicated AUTOSAR working group. Specification of security event types is done based on the needs of the involved AUTOSAR members.

The IdsM shall report IdsM specific security events in the following situations:

• If the IdsM traffic limitation was exceeded • If the IdsM context buffers are exhausted • If the IdsM event buffers are exhausted *Rationale:* The IdsM shall provide means to support his own security events

22 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

<span id="page-21-3"></span>**[RS\_Ids\_00810] Basic SW security events**

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-21-2"></span>**4.1.11.2 IdsM Security Event Types**

<span id="page-21-4"></span>**[RS\_Ids\_00820] IdsM Security Events** *Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

d

c

d

*Description:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

<span id="page-22-0"></span>**4.1.11.3 End2End Authenticity of transmitted QSEvs**

*Description:* IdsM shall support signing QSEvs including all optional data (e.g., context data,

<span id="page-22-3"></span>**[RS\_Ids\_00505] Authenticity of QSEvs**

timestamp).

*Rationale:* Authenticity of events can be ensured.

<span id="page-22-1"></span>**4.1.11.4 Authenticity of stored QSEv records**

<span id="page-22-2"></span>**[RS\_Ids\_00430] Support detection of manipulation of QSEv records**

*Rationale:* Depending on the security analysis of the OEM it may be required to detect

23 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

stack shall raise a security event.

manipulation of QSEv records.

The memory stack shall be able to optionally detect manipulation of persisted QSEv records. If a manipulation of QSEv records was detected, the memory

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

*Status:* DRAFT

*Dependencies:* – *Use Case:* UC9 *AppliesTo:* CP, AP

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC7 *AppliesTo:* CP, AP

<span id="page-23-0"></span>**4.1.11.5 Availability**

*Dependencies:* – *Use Case:* UC9 *AppliesTo:* CP, AP

*Supporting Material:*

No content

d

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_BRF\\_02038](#page-24-1)

–

<span id="page-23-2"></span>**[RS\_Ids\_00511] Limit event rate and traffic**

*Rationale:* Limit network bus load caused by IDS.

<span id="page-23-1"></span>**4.2 Non-Functional Requirements (Qualities)**

*Description:* IdsM shall support limiting the rate of QSEvs transmitted to the **[IdsR](#page-7-18)** and the

24 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

bandwidth consumed by these transmissions.

[\[RS\\_Ids\\_00100\]](#page-9-3) [\[RS\\_Ids\\_00200\]](#page-10-1) [\[RS\\_Ids\\_00210\]](#page-11-3) [\[RS\\_Ids\\_00300\]](#page-12-1) [\[RS\\_Ids\\_00301\]](#page-13-1) [\[RS\\_Ids\\_00310\]](#page-11-4) [\[RS\\_Ids\\_00320\]](#page-13-2) [\[RS\\_Ids\\_00330\]](#page-14-2) [\[RS\\_Ids\\_00340\]](#page-14-3) [\[RS\\_Ids\\_00350\]](#page-15-2) [\[RS\\_Ids\\_00400\]](#page-17-1) [\[RS\\_Ids\\_00430\]](#page-22-2) [\[RS\\_Ids\\_00502\]](#page-15-3) [\[RS\\_Ids\\_00503\]](#page-16-1) [\[RS\\_Ids\\_00505\]](#page-22-3) [\[RS\\_Ids\\_00510\]](#page-16-2) [\[RS\\_Ids\\_00511\]](#page-23-2) [\[RS\\_Ids\\_00600\]](#page-18-1) [\[RS\\_Ids\\_00610\]](#page-18-2) [\[RS\\_Ids\\_00620\]](#page-19-0) [\[RS\\_Ids\\_00630\]](#page-19-1) [\[RS\\_Ids\\_00700\]](#page-20-2) [\[RS\\_Ids\\_00710\]](#page-20-3) [\[RS\\_Ids\\_00810\]](#page-21-3)

[\[RS\\_Ids\\_00820\]](#page-21-4)

The following table references the features specified in [\[8\]](#page-25-8) and links to the fulfillments

**Table 5.1: Requirements Tracing**

25 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

<span id="page-24-0"></span>**5 Requirements Tracing**

<span id="page-24-1"></span>**[RS\_BRF\_02038]** AUTOSAR shall support Intrusion

controls

**Requirement Description Satisfied by**

Detection System (IDS) security

of these.

<span id="page-25-0"></span>**6 References**

<span id="page-25-3"></span>[3] Security Extract Template

<span id="page-25-7"></span>[7] Standardization Template

<span id="page-25-1"></span>[1] General Specification of Basic Software Modules

AUTOSAR\_FO\_MOD\_GeneralDefinitions

AUTOSAR\_FO\_TPS\_SecurityExtractTemplate

<span id="page-25-4"></span>[4] Specification of Intrusion Detection System Manager

<span id="page-25-6"></span>[6] Specification of Intrusion Detection System Protocol AUTOSAR\_FO\_PRS\_IntrusionDetectionSystem

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-25-8"></span>[8] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-25-2"></span>[2] Standardized M1 Models used for the Definition of AUTOSAR

AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

AUTOSAR\_AP\_SWS\_IntrusionDetectionSystemManager

<span id="page-25-5"></span>[5] Specification of Intrusion Detection System Manager for Adaptive Platform

26 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-26-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**AUTOSAR Release R23-11**

<span id="page-26-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-26-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-26-4"></span>**A.1.3 Deleted Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-26-1"></span>**A.1 Traceable item history of this document according to**

27 of 27 Document ID 976: AUTOSAR\_FO\_RS\_IntrusionDetectionSystem