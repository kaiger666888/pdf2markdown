**Document Title** Requirements on Vehicle Data Protocol

**Document Change History**

1 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1118

2024-11-27 R24-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-11-0) 12

[6 References](#page-12-0) 13

[A Change history of AUTOSAR traceable items](#page-13-0) 14

3 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

[lease R24-11](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [A.1.1 Added Requirements in R24-11](#page-13-2) . . . . . . . . . . . . . . . . . 14 [A.1.2 Changed Requirements in R24-11](#page-13-3) . . . . . . . . . . . . . . . . 14 [A.1.3 Deleted Requirements in R24-11](#page-13-4) . . . . . . . . . . . . . . . . . 14

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-13-1)

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

<span id="page-3-0"></span>**1 Scope of Document**

requirements are listed in this document.

**HPC and remote ECUs providing data.**

This document specifies the requirements on the Vehicle Data Protocol (VDP).

VDP aims at adressing the need for distributing data collection tasks from a central data collection unit on an HPC to remote ECUs (in particular Classic Platform ECUs) as depicted in figure [1.1.](#page-3-1) The remote ECUs are assumed to have local access to the required data. This distribution requires independent adaptations of used sampling and transmission modes and hence a systematic decoupling of those. This and related

<span id="page-3-1"></span>**Figure 1.1: Representative vehicle architecture with the central data collection unit in an**

4 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

<span id="page-4-1"></span>**2.1 Document Conventions**

([\[1\]](#page-12-1)).

Traceability ([\[1\]](#page-12-1)).

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[2\]](#page-12-2).

VDP Vehicle Data Protocol

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to FO\_RS\_VDP that

Remote ECU A remote ECU is the owner of the data resource wherein a functional cluster can have local access for retrieving this data.

Data point sample A data point sample refers to the value of a data point acquired at a specific point in time (e.g. vehicle speed at 12 am). **Table 3.1: Acronyms and abbreviations used in the scope of this Document**

6 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

aggregates all data from the remote ECUs provided with VDP.

semantic that can be collected (e.g. vehicle speed).

Central ECU A central ECU is the location of a vehicle central data collection unit, which

HPC High performance computer or high performance computing machine Data point A data point refers to a data resource inside the vehicle with a well-defined

The dynamic collection of data from ECUs in the vehicle. Therein it shall support both data following a push semantic (notifications, event-based)

as well as data following a pull semantic (get-APIs); c.f. Table 1. The transmission may happen immediately after sampling, but it may also be delayed until a transmission trigger condition is

fulfilled.

<span id="page-6-0"></span>**4 Requirements Specification**

**UC\_VDP\_00001** Dynamic In-Vehicle

<span id="page-6-2"></span>**4.2 Functional Requirements**

d

c

*Rationale:* – *Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-6-3"></span>**[FO\_RS\_VDP\_00001] Multi-Version Support**

versions.

–

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

<span id="page-6-1"></span>**4.1 Functional Overview**

in the use case below.

This chapter describes all requirements driving the work to define the RS\_VDP.

*ID Name Description*

Data Collection

VDP aims at adressing the need for dynamic adaptation of data sampling and transmission modes and the set of retrieved data after production of vehicles, as summarized

*Description:* VDP shall support multiple protocol versions to distinguish network message

7 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

<span id="page-7-0"></span>**[FO\_RS\_VDP\_00002] VDP Dynamic Configuration of Data Points**

<span id="page-7-1"></span>**[FO\_RS\_VDP\_00003] VDP Different Modes for Data Sampling**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

configured frequency.

specific data retrieval implementation).

request has been received.

VDP shall support dynamic configuration of data points at a remote ECU.

This means in particular that the relevant data can be described by structured information which can be processed by the remote unit. The structured description must be assigned by the protocol to a dynamic identifier.

The aim is to allow for a more flexible selection of data points to be sampled while reducing the process overload of introducing static descriptions into the

VDP shall support different modes for data sampling in context of dynamically

• **On-Change**: The data point shall be sampled when it changed (here, the definition of change depends on the specific data retrieval implementation).

• **Cyclic and On-Change**: The data point shall be sampled cyclically and additionally when it changed (here, the definition of change depends on the

• **On-Request**: The data point shall be sampled only when an external

8 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

configured data points. The sampling modes VDP shall support are: • **Cyclic**: The data point shall be sampled cyclically with a dynamically

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

Additional Information:

remote ECUs.

–

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Rationale:* – *Dependencies:* – *Use Case:* –

–

c

d

*Dependencies:* – *Use Case:* –

<span id="page-8-0"></span>**[FO\_RS\_VDP\_00004] VDP Different Modes for Data Transmission**

transmission modes VDP shall support are:

<span id="page-8-1"></span>**[FO\_RS\_VDP\_00005] Detection of Missing Data on the Central ECU**

*Description:* VDP shall support the detection of missing data point samples in the data provided by the remote ECU on the central ECU.

9 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

detectable by the central ECU.

dynamically configured frequency.

dynamically configurable.

request has been received.

VDP shall support different modes for transmission of the dynamically configured data points independent of the desired sampling mode. The

• **Cyclic**: The sampled data points shall be transmitted cyclically with a

• **On-Sampling**: The sampled data points shall be transmitted when specifically marked data points are sampled. These markings shall be

• **Default / On-Request**: The sampled data points shall be transmitted when a specific default condition is reached (e.g. buffer full) or when an external

Data may be missing because the sampling of the data failed or because the data message was not received by the central ECU. Both cases must be

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c

d

c

*Rationale:* – *Dependencies:* – *Use Case:* –

–

–

<span id="page-9-0"></span>**[FO\_RS\_VDP\_00006] VDP Temporary Interruption of Data Sampling**

sampling at a remote ECU from a central ECU.

situation, the sampling must be resumed.

<span id="page-9-2"></span>**[FO\_RS\_VDP\_00011] VDP Control Sequence Enforcement**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

messages.

–

*Description:* VDP shall support controlling the temporary interruption and resuming of data

*Description:* VDP shall provide means to identify when a control message has been lost.

mean to identify when a control message was lost.

VDP shall use an efficient representation of meta data.

5

10 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

<span id="page-9-1"></span>**[FO\_RS\_VDP\_00009] VDP Efficient Representation of Meta Data**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

Additional Information:

data point sample.

To minimize the impact on the system, VDP must provide means to temporarily interrupt the sampling of the requested data in driving situations which are irrelevant for the data collection use case. When entering a relevant driving

VDP must be a stateful protocol. Therefore, stable and intended use can only be guaranteed when the protocol provides means to identify missing control

Exemplarily, a sequence counter on the control messages would provide a

Meta data such as timestamp and association to identifying properties of the

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

d

c

d

c

d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

–

4

VDP shall allow the central ECU to analyze and mitigate specific error scenarios occurring at the remote ECUs either on a protocol level or during

execution of the sampling or any related tasks in the remote ECUs.

11 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

*Dependencies:* – *Use Case:* –

–

–

<span id="page-10-0"></span>**[FO\_RS\_VDP\_00010] VDP Error Handling**

*Upstream requirements:* [RS\\_Main\\_00260,](#page-11-1) [RS\\_Main\\_00011](#page-11-2)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* – *Use Case:* –

c

d

c

[\[FO\\_RS\\_VDP\\_00003\]](#page-7-1) [\[FO\\_RS\\_VDP\\_00004\]](#page-8-0) [\[FO\\_RS\\_VDP\\_00005\]](#page-8-1) [\[FO\\_RS\\_VDP\\_00006\]](#page-9-0) [\[FO\\_RS\\_VDP\\_00009\]](#page-9-1) [\[FO\\_RS\\_VDP\\_00010\]](#page-10-0)

[\[FO\\_RS\\_VDP\\_00003\]](#page-7-1) [\[FO\\_RS\\_VDP\\_00004\]](#page-8-0) [\[FO\\_RS\\_VDP\\_00005\]](#page-8-1) [\[FO\\_RS\\_VDP\\_00006\]](#page-9-0) [\[FO\\_RS\\_VDP\\_00009\]](#page-9-1) [\[FO\\_RS\\_VDP\\_00010\]](#page-10-0)

[\[FO\\_RS\\_VDP\\_00011\]](#page-9-2)

[\[FO\\_RS\\_VDP\\_00011\]](#page-9-2)

<span id="page-11-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

of these.

The following table references the features specified in [\[3\]](#page-12-3) and links to the fulfillments

<span id="page-11-2"></span>**[RS\_Main\_00011]** Mechanisms for Reliable Systems [\[FO\\_RS\\_VDP\\_00001\]](#page-6-3) [\[FO\\_RS\\_VDP\\_00002\]](#page-7-0)

<span id="page-11-1"></span>**[RS\_Main\_00260]** Runtime Diagnostics Means [\[FO\\_RS\\_VDP\\_00001\]](#page-6-3) [\[FO\\_RS\\_VDP\\_00002\]](#page-7-0)

**Table 5.1: Requirements Tracing**

12 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

<span id="page-12-0"></span>**6 References**

<span id="page-12-2"></span>[2] Glossary

<span id="page-12-1"></span>[1] Standardization Template

<span id="page-12-3"></span>[3] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

13 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP

<span id="page-13-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R24-11**

<span id="page-13-2"></span>**A.1.1 Added Requirements in R24-11**

[\[FO\\_RS\\_VDP\\_00001\]](#page-6-3) Multi-Version Support

[\[FO\\_RS\\_VDP\\_00010\]](#page-10-0) VDP Error Handling

<span id="page-13-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-13-4"></span>**A.1.3 Deleted Requirements in R24-11**

none

none

[\[FO\\_RS\\_VDP\\_00002\]](#page-7-0) VDP Dynamic Configuration of Data Points [\[FO\\_RS\\_VDP\\_00003\]](#page-7-1) VDP Different Modes for Data Sampling [\[FO\\_RS\\_VDP\\_00004\]](#page-8-0) VDP Different Modes for Data Transmission [\[FO\\_RS\\_VDP\\_00005\]](#page-8-1) Detection of Missing Data on the Central ECU [\[FO\\_RS\\_VDP\\_00006\]](#page-9-0) VDP Temporary Interruption of Data Sampling [\[FO\\_RS\\_VDP\\_00009\]](#page-9-1) VDP Efficient Representation of Meta Data

[\[FO\\_RS\\_VDP\\_00011\]](#page-9-2) VDP Control Sequence Enforcement

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-13-1"></span>**A.1 Traceable item history of this document according to AU-**

**Table A.1: Added Requirements in R24-11**

14 of 14 Document ID 1118: AUTOSAR\_FO\_RS\_VDP