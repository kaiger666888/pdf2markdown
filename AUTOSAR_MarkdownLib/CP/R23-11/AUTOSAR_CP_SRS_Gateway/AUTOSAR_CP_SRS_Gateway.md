• Added support for Linklayer Sdu Routing

• Added support for Data Distribution

• Changed Document Status from Final to

• FIFO shall be enabled for TP Gateway

• Support of multi-frame TP fanout added

**Document Title** Requirements on Gateway

**Document Change History**

Module

• Editorial changes

Service (DDS)

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

published

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

**Document Identification No** 6

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2014-10-31 4.2.1

4

• Editorial changes

• Multicast Semantics added

• [\[1,](#page-34-0) TPS\_STDT\_0078]

extension

• Single Frame runtime optimization

• Traceability of BSWAndRTE\_Features

• Added support of partial networking

• Added SRS\_PduR\_06120,

• Legal disclaimer revised

• Legal disclaimer revised

• "Advice for users" revised

• Legal disclaimer revised

• FIFO for PduRouter added

• Signal router added

• Added transparent non-TP PDU routing

SRS\_PduR\_06121, SRS\_PduR\_06122

• Document meta information extended

• Small layout adaptations made

• "Revision Information" added

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration • Initial release

2 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Functional overview](#page-9-0) 10

[5 Requirements Tracing](#page-13-0) 14

[6 Requirements Specification](#page-14-0) 15

[7 References](#page-34-1) 35

[A Change history of AUTOSAR traceable items](#page-35-0) 36

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-35-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-36-0)

4 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

[7.1 Deliverables of AUTOSAR](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.2 Related standards and norms](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . 35

[lease R22-11](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [A.1.1 Added Requirements in R22-11](#page-35-2) . . . . . . . . . . . . . . . . . 36 [A.1.2 Changed Requirements in R22-11](#page-35-3) . . . . . . . . . . . . . . . . 36 [A.1.3 Deleted Requirements in R22-11](#page-35-4) . . . . . . . . . . . . . . . . . 36 [A.1.4 Added Constraints in R22-11](#page-35-5) . . . . . . . . . . . . . . . . . . . 36 [A.1.5 Changed Constraints in R22-11](#page-35-6) . . . . . . . . . . . . . . . . . 36 [A.1.6 Deleted Constraints in R22-11](#page-35-7) . . . . . . . . . . . . . . . . . . 36

[lease R23-11](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [A.2.1 Added Requirements in R23-11](#page-36-1) . . . . . . . . . . . . . . . . . 37 [A.2.2 Changed Requirements in R23-11](#page-36-2) . . . . . . . . . . . . . . . . 37 [A.2.3 Deleted Requirements in R23-11](#page-36-3) . . . . . . . . . . . . . . . . . 37

[6.1 Functional Requirements](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.1 General Gateway](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.2 Signal Gateway](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.1.3 PDU Router](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [6.1.4 L-SDU Router](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.2 Non-Functional Requirements](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.2.1 Signal Gateway](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.2.2 PDU Router](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [6.2.3 L-SDU Router](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[4.1 PDU Router](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Signal Gateway](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 L-SDU Router](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Conventions used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

Scope of this document is the definition of the functional and non-functional requirements for the AUTOSAR PDU Router module, the AUTOSAR L-SDU Router module

Other modules relevant for data communication in the AUTOSAR architecture, such as COM, DCM, driver and interface layers for CAN, LIN, FlexRay, Ethernet and other modules irrelevant for data communication, are not in the scope of this document.

5 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

and the AUTOSAR Signal Gateway which is integral part of COM.

<span id="page-5-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

specified in [TPS\_STDT\_00078].

they are used modifies the force of these words.

is an absolute requirement of the specification.

is an absolute prohibition of the specification.

<span id="page-5-1"></span>**2.1 Conventions used**

specification.

the specification.

different course.

this label.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

• The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in which

• SHALL: This word means that the definition is an absolute requirement of the

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the definition

• MUST NOT: This phrase, or the phrase "SHALL NOT", means that the definition

• SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option,

6 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

• In requirements, the following specific semantics are used.

MUST be prepared to interoperate with another implementation, which does not

include the option (except, of course, for the feature the option provides.)

7 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

All requirements tables comply with the template TPS\_StdT\_00077.

<span id="page-7-0"></span>**2.2 Requirements structure**

Functional Requirements:

- Normal Operation

- Fault Operation

- . . .

- Shutdown Operation

Non-Functional Requirements:

- Timing Requirements

- Resource Usage

- Usability

- . . .

- Initialization

the following headlines (where applicable):

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling, . . .

8 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

Gw Abbreviation of signal based gateway.

AUTOSAR glossary.

**Abbreviation/Acronym Description**

The following glossary defines acronyms and terms that are not defined by the

<span id="page-8-1"></span>Routing Configuration Configuration data that controls the operation of the PDU Router, the L-

<span id="page-8-2"></span>Gatewaying-on-the-fly PDU Gateway capability; routing between two TP modules where for-

9 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

all data have been received.

should be encapsulated in a way that allows an update.

SDU Router and Signal Gateway. The configuration data defines the destination for each PDU of the PDU Router, for each L-SDU of the L-SDU Router and each Signal of the signal gateway. The routing configuration

warding of data is started (when a specified threshold is reached) before

<span id="page-9-0"></span>**4 Functional overview**

tiplexer.

XCPon<Bus>

after R23-11.

The AUTOSAR Gateway functionality consists of two parts:

way), provided by the L-SDU Router

nal Gateway, which is integral part of COM.

• Gateway functionality on PDU level (pdu-based gateway), provided by the PDU Router module and gateway functionality on L-SDU level (LSdu-based gate-

• Gateway functionality on signal level (signal-based gateway), provided by the Sig-

In addition to the gateway functionality on PDU level, the PDU Router also provides routing of PDUs up and down the communication stack, (e.g. between COM and communication interface modules (CAN, LIN, FlexRay), and similarly between DCM and transport protocol modules (CAN, LIN, FlexRay)) in addition connection to I-PDU mul-

**Please note:** The L-SDU Router act as pass-through module between the Ethernet Interface and the IEEE1722Tp module. After R23-11 the L-SDU Router will be extended to act as mandatory upper layer of all communication interface modules and as mandatory lower layer of all direct linked modules: PduR, <Bus>Nm, <Bus>Tp, <Bus>TSyn,

[Figure](#page-10-0) [4.1](#page-10-0) shows an overview of the AUTOSAR communication architecture and the interaction of PDU Router and Signal Gateway with other components of the AUTOSAR architecture. **Please note:** L-SDU Router is not depicted in the figure and will be added

10 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

<span id="page-10-0"></span>**Figure 4.1: Interaction of gateway components with other modules of the AUTOSAR communication structure. Signal gateway is integral part of COM (only present if re-**

11 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

**quired).**

<span id="page-11-0"></span>**4.1 PDU Router**

DDS.

module.

<span id="page-11-1"></span>**4.2 Signal Gateway**

by a signal routing trigger.

mechanisms of COM.

• Provides transport of L-SDUs between

initiated by a L-SDU routing trigger.

<span id="page-11-2"></span>**4.3 L-SDU Router**

• Provides transport of PDUs between

**–** different TP modules

initiated by a PDU routing trigger.

**–** TP modules and upper service layers;

**–** different communication interface layers;

**–** communication interface layers, upper service layers, IPDUM and DDS;

• PDU routing trigger may be generated by the CAN, LIN, or FlexRay interfaces, the corresponding TP modules, the service layers COM and DCM, IPDUM and

• The size of the [Routing Configuration](#page-8-1) is ECU specific, and statically configurable

• Provides TP routing on-the-fly. This means that transfer of TP data is started before full TP data is buffered. The gateway therefore provides a buffer to the receiving TP module which is smaller than the overall data length. When this buffer is filled, the gateway starts transmitting these data on the destination bus. In parallel, the receiving TP module get another buffer. Then data are received on the receiving TP module and in parallel transmitted by the transmitting TP

• Provides mapping of signals or groups of signals (Complex Data Types), initiated

• Signal Gateway uses packing/unpacking mechanisms and timeout handling

• L-SDU routing trigger may be generated by Ethernet interface or by IEEE1722Tp.

12 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

• Signal routing trigger is generated by COM core functionality.

**–** Ethernet communication interface layer and IEEE1722Tp;

(down to zero size if e.g. no PDU level gateway functionality is needed).

• The size of the [Routing Configuration](#page-8-1) is ECU specific, and statically configurable (down to zero size if e.g. no L-SDU level gateway functionality is needed).

13 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

[\[SRS\\_GTW\\_06123\]](#page-30-0)

[\[SRS\\_GTW\\_06120\]](#page-24-0)

[\[SRS\\_GTW\\_06099\]](#page-17-1)

[\[SRS\\_GTW\\_06147\]](#page-25-2)

[\[SRS\\_GTW\\_06121\]](#page-30-1)

[\[SRS\\_GTW\\_06002\]](#page-14-3) [\[SRS\\_GTW\\_06097\]](#page-14-4)

[\[SRS\\_GTW\\_06001\]](#page-14-5) [\[SRS\\_GTW\\_06003\]](#page-15-1) [\[SRS\\_GTW\\_06004\]](#page-15-2) [\[SRS\\_GTW\\_06055\]](#page-15-3) [\[SRS\\_GTW\\_06056\]](#page-16-0) [\[SRS\\_GTW\\_06061\]](#page-16-1) [\[SRS\\_GTW\\_06064\]](#page-27-3) [\[SRS\\_GTW\\_06077\]](#page-18-1) [\[SRS\\_GTW\\_06089\]](#page-27-4) [\[SRS\\_GTW\\_06098\]](#page-17-0)

[\[SRS\\_GTW\\_06001\]](#page-14-5) [\[SRS\\_GTW\\_06003\]](#page-15-1) [\[SRS\\_GTW\\_06004\]](#page-15-2) [\[SRS\\_GTW\\_06012\]](#page-18-2) [\[SRS\\_GTW\\_06020\]](#page-28-0) [\[SRS\\_GTW\\_06026\]](#page-19-0) [\[SRS\\_GTW\\_06029\]](#page-19-1) [\[SRS\\_GTW\\_06030\]](#page-20-0) [\[SRS\\_GTW\\_06032\]](#page-21-0) [\[SRS\\_GTW\\_06049\]](#page-22-0) [\[SRS\\_GTW\\_06103\]](#page-22-1) [\[SRS\\_GTW\\_06104\]](#page-23-0) [\[SRS\\_GTW\\_06105\]](#page-23-1) [\[SRS\\_GTW\\_06106\]](#page-24-1) [\[SRS\\_GTW\\_06114\]](#page-28-1) [\[SRS\\_GTW\\_06115\]](#page-28-2) [\[SRS\\_GTW\\_06116\]](#page-29-0) [\[SRS\\_GTW\\_06117\]](#page-29-1) [\[SRS\\_GTW\\_06119\]](#page-24-2) [\[SRS\\_GTW\\_06120\]](#page-24-0) [\[SRS\\_GTW\\_06121\]](#page-30-1) [\[SRS\\_GTW\\_06122\]](#page-30-2) [\[SRS\\_GTW\\_06123\]](#page-30-0) [\[SRS\\_GTW\\_06124\]](#page-22-2) [\[SRS\\_GTW\\_06125\]](#page-20-1) [\[SRS\\_GTW\\_06126\]](#page-20-2) [\[SRS\\_GTW\\_06127\]](#page-21-1) [\[SRS\\_GTW\\_06130\]](#page-31-1) [\[SRS\\_GTW\\_06141\]](#page-25-1) [\[SRS\\_GTW\\_06142\]](#page-26-0) [\[SRS\\_GTW\\_06143\]](#page-26-1) [\[SRS\\_GTW\\_06144\]](#page-32-0) [\[SRS\\_GTW\\_06145\]](#page-32-1) [\[SRS\\_GTW\\_06146\]](#page-31-2)

[\[SRS\\_GTW\\_06049\]](#page-22-0) [\[SRS\\_GTW\\_06056\]](#page-16-0)

<span id="page-13-0"></span>**5 Requirements Tracing**

<span id="page-13-7"></span>**[RS\_BRF\_01088]** AUTOSAR shall offer interfaces

<span id="page-13-5"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-13-3"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited

<span id="page-13-1"></span>**[RS\_BRF\_01576]** AUTOSAR communication shall

<span id="page-13-2"></span>**[RS\_BRF\_01584]** AUTOSAR communication shall

<span id="page-13-4"></span>**[RS\_BRF\_01632]** AUTOSAR communication shall

<span id="page-13-6"></span>**[RS\_BRF\_01728]** AUTOSAR communication shall

signals

system start-up

dynamic reconfiguration

support a signal gateway

support an IPDU gateway

support data consistency of groups of

**Table 5.1: RequirementsTracing**

14 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

support J1939 transport protocol

**Requirement Description Satisfied by**

which allow to express high level application communication needs

configured BSW data resolved after

<span id="page-14-0"></span>**6 Requirements Specification**

**tion table to be reconfigured is not in use** d

shall not be possible.

*Rationale:* Changes during normal operation are regarded as safety risk.

case of minimal routing changes.

*Use Case:* A PDU has to be routed to an additional path.

number shall be accessible. *Rationale:* Diagnostic device shall read the present configuration.

*Rationale:* Changes during normal operation are regarded as safety risk.

<span id="page-14-5"></span>**[SRS\_GTW\_06001] Gateway shall be only be reconfigured while the configura-**

<span id="page-14-3"></span>**[SRS\_GTW\_06002] The [Routing Configuration](#page-8-1) shall be updateable at post-build**

*Description:* The goal is to avoid re-compiling and re-loading of huge application binaries in

<span id="page-14-4"></span>**[SRS\_GTW\_06097] A [Routing Configuration](#page-8-1) shall be identified by an unique ID**

15 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

*Description:* <sup>A</sup> [Routing Configuration](#page-8-1) shall be identified by an unique ID number. This

Gateway can only be reconfigured while the configuration table to be reconfigured is not in use (e.g. during programming mode). Reconfiguration during normal operation (application running and configuration table is in use)

<span id="page-14-1"></span>**6.1 Functional Requirements**

<span id="page-14-2"></span>**6.1.1 General Gateway**

*Description:*

*Supporting Material:*

*Supporting Material:*

**number** d

*Supporting Material:*

c*[\(RS\\_BRF\\_01152\)](#page-13-3)*

*Use Case:* –

c*[\(RS\\_BRF\\_01152\)](#page-13-3)*

**time** d

*Use Case:* –

*Dependencies:* [\[SRS\\_GTW\\_06002\]](#page-14-3)

–

c*[\(RS\\_BRF\\_01576,](#page-13-1) [RS\\_BRF\\_01584\)](#page-13-2)*

*Dependencies:* [\[SRS\\_GTW\\_06001\]](#page-14-5)

*Dependencies:* [\[SRS\\_GTW\\_06002\]](#page-14-3)

–

–

<span id="page-15-1"></span>**[SRS\_GTW\_06003] Static [Routing Configuration](#page-8-1) shall be defined for gateways** d

<span id="page-15-2"></span>**[SRS\_GTW\_06004] The chronological order of different instances shall be pre-**

*Rationale:* Reduction of complexity, realization of deterministic gateways.

signals sent on different buses.

commands to execute by an ECU.

user actions.

**vidual signals between I-PDUs in a 1:n fashion** d

*Rationale:* Routing of AUTOSAR signals.

between I-PDUs in a 1:n fashion.

*Rationale:* No reordering of PDU instances and signal instances shall take place.

The gateway does not support dynamic [Routing Configuration.](#page-8-1) All routing paths are statically defined, and do not depend on the content of a PDU, L-SDU or

The chronological order of different instances of the same PDU, L-SDU or of different instances of the same signal has to be preserved. The loss of some instances of a PDU, L-SDU or signal does not break this rule. The Gateway does not have to preserve the order of different PDUs , different L-SDUs or different signals on the same bus, or of equal PDUs, equal L-SDUs or equal

• The sequence of PDUs, L-SDUs and signals may reflect the sequence of

• The sequence of PDUs, L-SDUs and signals reflects a sequence of

This chapter contains the requirements of the signal gateway. The signal gateway is an integral part of COM and not a separate module. The APIs are specified in the COM

<span id="page-15-3"></span>**[SRS\_GTW\_06055] The signal gateway shall provide a mechanism to route indi-**

5

16 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

*Description:* The signal gateway shall provide a mechanism to route individual signals

*Description:*

*Supporting Material:*

**served** d

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

<span id="page-15-0"></span>**6.1.2 Signal Gateway**

SWS document.

*Use Case:* – *Dependencies:* –

signal.

–

c*[\(RS\\_BRF\\_01576,](#page-13-1) [RS\\_BRF\\_01584\)](#page-13-2)*

–

c*[\(RS\\_BRF\\_01576,](#page-13-1) [RS\\_BRF\\_01584\)](#page-13-2)*

4

• A received signal can be forwarded to one bus and to RTE. • A TX signal from RTE can be forwarded to different buses.

• Adaptation of different payload length of the connected buses.

• Combine signals of ECUs (e.g. error signals or display signals) to reduce the amount of received I-PDUs of an ECU (e.g. instrument panel cluster). • Reduce the number of gateway sending I-PDUs (e.g. in case of multiple

Routing of AUTOSAR signal groups. Individual signal information of a signal group needs to be kept consistent within the group during routing the signal

• Combine signal groups of ECUs (e.g. error signals or display signals) to reduce the amount of received PDUs of an ECU (e.g. instrument panel

• Reduce the number of sending-PDUs sent by gateway (e.g. in case of

multiple source PDUs with few transmission signal groups). • Adaptation of different payload length of the connected buses.

• A received signal can be forwarded to different buses.

source I-PDUs with few transmission signals).

*Description:* The gateway shall provide a mechanism to route signal groups. The routing

• Allow distribution of signal groups between buses.

*Description:* The functionality of the router is mapping of signals — not changing the

*Use Case:* Examples: No shift from an 8 bit signal to a 6 bit signal; no merging of two

signals into one signal. Such changes belongs to application SW.

17 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

has to be atomic to keep the data consistent.

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-13-1)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-13-1)*

–

group.

–

c*[\(RS\\_BRF\\_01632,](#page-13-4) [RS\\_BRF\\_01576\)](#page-13-1)*

–

cluster).

<span id="page-16-1"></span>**[SRS\_GTW\_06061] Routers shall map only signals** d

*Rationale:* The signal gateway shall router only.

contents or types of signals.

<span id="page-16-0"></span>**[SRS\_GTW\_06056] Signal Groups shall be routed** d

<span id="page-17-0"></span>**[SRS\_GTW\_06098] Signal Gateway Error shall be handled with signal routing** d

Development errors have to be reported to DET.

A configuration error is e.g. a signal ID which is out of range. *Rationale:* Signal gateway can only detect some configuration errors but no runtime errors. *Use Case:* It is impossible to forward a signal to be routed because of a configuration error.

<span id="page-17-1"></span>**[SRS\_GTW\_06099] Signal Gateway Error shall be handled with signal group rout-**

The Signal Gateway shall provide the following error handling for *Single Group*:

1. One of the receive signal requests returns with "unknown signal ID"

2. One of the send signal requests returns with "unknown signal ID"

A configuration error is e.g. a signal ID which is out of range. *Rationale:* Signal gateway can only detect some configuration errors but no runtime errors. *Use Case:* It is impossible to forward a signal to be routed because of a configuration error.

18 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

Development errors have to be reported to DET.

Handling: Report to DET.

Handling: Report to DET.

(configuration error) Handling: Report to DET.

(configuration error) Handling: Report to DET.

[\[2,](#page-34-4) SRS BSW General]

*Dependencies:* [\[2,](#page-34-4) SRS BSW General]

–

The Signal Gateway shall provide the following error handling for *Single signal*: 1. Receive signal request returns with "unknown signal ID" (configuration error)

2. Send signal request reports "unknown signal ID" (configuration error)

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-13-1)*

*Supporting Material:*

**ing** d

c*[\(RS\\_BRF\\_01576\)](#page-13-1)*

<span id="page-18-1"></span>**[SRS\_GTW\_06077] Multiple signals of the same PDU shall be routed** d

the same ECU.

the gateway ECU.

by other signals between.

length, the PDU shall be cut.

with a smaller or bigger length.

length.

signals of the related source PDU have been copied.

together only one instance of the target PDU is produced.

*Use Case:* Some signals of one received PDU have to be copied into one transmit PDU by

using the blocking mechanism — even if not required!

<span id="page-18-2"></span>**[SRS\_GTW\_06012] PDU router shall route non-TP PDUs with transparency be-**

5

19 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

1. Treat this requirement as an implementation requirement for COM.

2. Treat this requirement as a requirement for the configuration tool.

The consequence would be that access from RTE to COM would be done

The configuration tool can define a "local" signal group for the router. The COM of the gateway ECU will then use the mechanism which are used for signal groups. Keep in mind that according to actual COM SRS (see COM SRS glossary) a signal group must be continuous and cannot be separated

PDU router shall route PDUs without any payload or rate modifications between

• If the communication bus is able to handle PDU's which are bigger or smaller then statically configured, the PDU shall be routed with the actual received

• If the communication bus or routing software is not able to handle a greater

• If the bus is not able to handle smaller length the PDU shall not be routed. • A local receiver of the PDU (e.g. COM) shall always be able to handle a PDU

local communication interface layers and local upper software layers.

There are two approaches to fulfill this requirement:

The transmission of the target PDU(s) has to be triggered if and only if all

Example: Two signals A and B are received by COM in the same source PDU. Both signals shall be routed to the same target bus using the Signal gateway. Both signals are configured to be transmitted on the target bus in the same PDU. Then it shall be avoided that each signal triggers the transmission of one instance of the same target PDU. It shall be ensured, that for both signals

To keep bandwidth usage small, it is necessary to put different signals (with the same periodicity) into one PDU. It is not reasonable to define a signal group for signals of different source applications, even if these applications are located at

*Description:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01576\)](#page-13-1)*

<span id="page-18-0"></span>**6.1.3 PDU Router**

**tween layers** d

*Description:*

*Dependencies:* –

4

interface bus to another communication interface bus.

• Use 2 new ECU's (have a larger DLC) with an old gateway.

The payload is not modified in any way.

<span id="page-19-0"></span>**[SRS\_GTW\_06026] Data buffers for TP shall be provided on request** d

TP data on request.

receiving TP data on request.

**independent from the source to more than one destinations** d

FrTp, and it's own DCM. *Rationale:* Gateway ECU should support multicast.

*Use Case:* TesterPresent to maintain diagnostic on all ECUs.

*Rationale:* Save buffer memory and reduce latency of forwarding TP data.

versa.

–

buffers.

itself.

–

–

This layer allows the construction of a PDU based router and handles the distribution of PDUs between the communication interface layers and COM.

• Direct routing of PDUs without modification from one communication

• Use an old ECU (which send a smaller DLC) in a new network cluster.

• **In the gateway case**: The PDU router provides data buffers for forwarding

• **In the non-gateway case**: DCM provides data buffers for transmitting and

Furthermore the PDU Router manages the [on-the-fly gatewaying](#page-8-2) of these data

• Diagnostic tester communicates with an ECU connected to a different bus. • Diagnostic tester communicates with the (this PDU Router) hosting ECU

The PDU Router shall be able to support routing of TP PDUs independent from the source (bus interface or DCM) to more than one destinations, e.g.CanTp,

<span id="page-19-1"></span>**[SRS\_GTW\_06029] The PDU Router shall be able to support routing of TP PDUs**

20 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

• Direct routing of PDUs without modification from any bus to COM and vice

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

<span id="page-20-0"></span>**[SRS\_GTW\_06030] Routing of non-TP PDUs to more than one destination inde-**

<span id="page-20-1"></span>**[SRS\_GTW\_06125] Multicast implementation in PduR shall behave such that the source module does not need to know that there is more than one destination**

case when the cancellation is successful on all destinations.

<span id="page-20-2"></span>**[SRS\_GTW\_06126] Routing of non-TP PDUs from more than one source to one**

21 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

Routing of non-TP PDUs to more than one destination (e.g. multiple

communication buses, local COM) independent from the source (bus interface

Multicast implementation in PduR shall behave such that the source module does not need to know that there is more than one destination module

It suffices that a transmission is successful on one of the destinations for the

The PduR should implement the multicast transparently and robustly. If the source module needs individual feedback from all destination modules, it shall

Cancellation, however, is only successful if nothing has been sent, which is the

Routing of non-TP PDUs from more than one source to one destination using a FIFO shall be supported by the PDU Router. Incoming data from more than one source shall be buffered in a FIFO. The PduR shall forward the received data according to the chronological order. If the source modules need a feedback from the destination module, it shall use separate I-PDUs.

**pendent from the source shall be supported by the PDU Router** d

*Rationale:* Sending or routing of multicast non-TP PDUs.

*Dependencies:* [\[SRS\\_GTW\\_06012\]](#page-18-2)

–

configured.

*Use Case:* Multicast transmissions.

–

whole operation to be successful.

*Dependencies:* [\[SRS\\_GTW\\_06029\]](#page-19-1), [\[SRS\\_GTW\\_06030\]](#page-20-0), [\[SRS\\_GTW\\_06119\]](#page-24-2)

**destination using a FIFO shall be supported by the PDU Router** d

use separate I-PDUs.

*Dependencies:* [\[SRS\\_GTW\\_06030\]](#page-20-0), [\[SRS\\_GTW\\_06119\]](#page-24-2)

or COM) shall be supported by the PDU Router.

*Use Case:* Broadcast, e.g. keyPosition: send out key information to all ECUs.

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Use Case:* Fan-in of PDUs.

–

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

**module configured** d

<span id="page-21-1"></span>**[SRS\_GTW\_06127] Routing of TP PDUs from more than one source to one desti-**

<span id="page-21-0"></span>**[SRS\_GTW\_06032] The non-TP transmit buffering strategy shall be configured**

• **Buffer size**: number of buffers for each PDU can vary from 1 to n, if n > 1

• **Buffer Overwrite**: If buffer is full, the buffer shall be flushed and the new

• **TriggerTransmit in case of empty buffe**: If interface requests a value but PDU Router Buffer is empty the most recent value shall be provided, if there has been no transmission before, the most recent value shall be the default

The strategy shall be configured for each PDU to be routed by the PDU Router. Only teh youngest PDUs are transmitted (buffer size equals 1) or up to n received PDUs are to be processed and routed without any data leakage.

If the received PDU is bigger than the configured PDU length, the PDU Router shall cut the message and only the part of the message can be stored in the

Routing of TP PDUs from more than one source to one destination using a FIFO shall be supported by the PDU Router. Incoming data from more than one source shall be buffered in a FIFO. The PduR shall forward the received data according to the chronological order. If the source modules need a feedback from the destination module, it shall use separate I-PDUs.

**nation using a FIFO shall be supported by the PDU Router** d

*Dependencies:* [\[SRS\\_GTW\\_06030\]](#page-20-0), [\[SRS\\_GTW\\_06119\]](#page-24-2)

**for each PDU to be routed by the PDU Router** d

value.

buffer.

–

Buffer is a FIFO;

PDU buffering strategy elements:

value shall be forwarded to interface;

A PDU can also be configured to have no buffer.

*Rationale:* It can be necessary to handle a sequence of instances of the same PDU in a way, that no instance is lost and their order has to be preserved.

> • Usage of cycle counter information in normal PDUs. • Usage of other transport protocols (e.g. MCNet).

22 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Rationale:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Use Case:* Fan-in of PDUs.

–

<span id="page-22-2"></span>**[SRS\_GTW\_06124] The TP transmit buffering strategy shall be configured for**

*Use Case:* OBD requests must adhere to strict timing constraints, which are easily broken

<span id="page-22-0"></span>**[SRS\_GTW\_06049] PDU buffer content shall be consistent during the time**

*Description:* In case the PDU Router stores PDUs in PDU buffers it shall be guaranteed that

16-byte-long variable, another task may not read the data.

<span id="page-22-1"></span>**[SRS\_GTW\_06103] PDU Router error shall be provided for unknown PDU-ID** d

PDU Router shall ignore the error and report to DET.

The PDU Router shall provide the following error handling:

23 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

*Use Case:* Avoidance of inconsistent data. Guarantee that during writing e.g. a

the stored data is kept consistent during the time needed to read this data.

In case a PDU Router is called with an unknown PDU-ID (out of range), the

which are dynamically allocated from a buffer pool.

TP PDUs shall be buffered depending on their size. Single frame PDUs shall be stored in dedicated buffers, while multi frame PDUs can be stored in buffers

Single frame PDUs, especially functional diagnostic requests and OBD requests, have a higher priority than multi frame PDUs. While a delay caused by dynamic buffer allocation is acceptable for large PDUs, it is not for OBD

**each PDU to be routed by the PDU Router** d

requests.

–

by dynamic buffer allocation.

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

**needed to read this data** d

*Rationale:* Data consistency.

–

c*[\(RS\\_BRF\\_01632,](#page-13-4) [RS\\_BRF\\_01584\)](#page-13-2)*

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-34-4) SRS BSW General]

<span id="page-23-0"></span>**[SRS\_GTW\_06104] PDU Router error shall be provided for local reception or**

1. Transmission request to interface module returns with error

2. Receiving TP module reports an error

5. Transmitting TP module reports an error

error indication is received from a TP module.

<span id="page-23-1"></span>**[SRS\_GTW\_06105] PDU Router error shall be provided in gateway case** d

(when using the function call to lower layer)

2. Transmitting interface reports an error

3. Receiving TP module reports an error

Handling: Do not continue TP reception. 5. Transmitting TP module reports an error

Handling: Ignore that error.

1. Transmission request to interface module returns with error

(in case of notification "asynchronous call" by lower layer)

4. Transmission request to TP module returns with error

Handling: Release TP buffer. Do not continue TP transmission.

Handling: Release TP buffer. Do not continue TP reception.

5

24 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

Handling: Return error to upper layer (DCM). 3. Receiving interface module reports an error Handling: Return error to upper layer (COM).

4. Transmission request to TP module returns with error

returned with error, then multicast error is returned to COM.

The PDU Router shall provide the following error handling for local reception or

Handling: Return error to upper layer (COM). In case all transmit requests

Handling: Return error to upper layer (DCM). In case all transmit requests returned with error, then multicast of a single-frame TP error is returned to

Handling: Forward error indication to upper layer (DCM). In case of multicast transmission, an indication with error is forwarded to DCM if at least one

The PDU Router shall provide the following error handling in gateway case:

Handling: Ignore that error in the non-FIFO case, send next element in the

**transmission** d

transmission:

DCM.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-34-4) SRS BSW General]

FIFO case.

*Rationale:* Handle development and runtime errors.

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Supporting Material:*

*Description:*

4

<span id="page-24-1"></span>**[SRS\_GTW\_06106] PDU Router error shall be provided for FIFO handling** d

The PDU Router shall provide the following error handling for FIFO handling: PDU Router shall report a loss of a PDU instance to DEM if and only if it is configured to store this PDU instances in a FIFO (of size 2 or more) within the

In case of communication interface multicast transmission, the PDU Router shall forward the first transmit confirmation received from a lower layer.

Transparent behavior of PDU Router in view of the upper layer. Since the upper layer local module is not aware if it is a multicast or not, it may become a

*Use Case:* Handle development and runtime errors.

[\[2,](#page-34-4) SRS BSW General]

PDU Router.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-34-4) SRS BSW General]

<span id="page-24-2"></span>**[SRS\_GTW\_06119] Confirmation in case of multicast** d

*Use Case:* Multicast communication interface transmission.

Forwarding can be disabled by configuration.

problem if they are expecting transmit confirmation.

<span id="page-24-0"></span>**[SRS\_GTW\_06120] A predefined set of PDUs shall be enabled and disabled if**

5

25 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

PDU-routing of a predefined set of PDUs can be enabled and disabled.

According to ISO 14229-1(Service \$28) it shall be possible to disable normal communication and at the same time keep a predefined set of PDUs active, including diagnostic communication. In that case a PDU Gateway is only

*Description:* It shall be possible to configure the PDU Gateway in such a way, that

allowed to transmit a predefined set of PDUs.

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**required** d

*Use Case:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Rationale:* –

*Dependencies:* –

–

4

The L-SDU Router shall route L-SDUs without any payload or rate modifications between local communication interface layers and local upper software layers. • If the communication bus is able to handle L-SDUs which are greater or smaller than statically configured, then the L-SDU Router shall route the

• If the communication bus or routing software is not able to handle a greater

• If the communication bus is not able to handle smaller length, then the

• A local receiver of the L-SDU (e.g. IEEE1722Tp) shall always be able to

This layer allows the construction of a L-SDU based router and handles the distribution of L-SDUs between the communication interface layers and all direct linked upper layer modules (e.g. TcpIp, PDU router, <Bus>Nm's, <Bus>TSyn, <Bus>Xcp, <Bus>Tp, CDD). The payload is not modified in any

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

d

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

<span id="page-25-0"></span>**6.1.4 L-SDU Router**

–

c*[\(RS\\_BRF\\_01136,](#page-13-5) [RS\\_BRF\\_01584\)](#page-13-2)*

<span id="page-25-1"></span>**[SRS\_GTW\_06141] L-SDU Router transparent routing** d

Additional Information:

upper layers and vice versa.

way.

–

*Rationale:* Routing of multicast L-SDUs.

L-SDU with the actually received length.

L-SDU Router shall not route the L-SDU.

length, then the L-SDU Router shall cut the L-SDU.

handle a L-SDU with a smaller or greater length.

*Use Case:* Direct routing of L-SDU's without modification from any bus to all direct linked

<span id="page-25-2"></span>**[SRS\_GTW\_06147]**{DRAFT} **L-SDU Router routing to more than one destination**

independent from the source. Additional Information:

• source: bus interface or upper layer module

*Use Case:* Broadcast, e.g. keyPosition: send out key information to all ECUs.

The L-SDU Router shall route L-SDUs to more than one destination

• more than one destination: e.g. IEEE1722Tp and local CDD

5

26 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

4

<span id="page-26-1"></span>**[SRS\_GTW\_06143] L-SDU Router error handling for local reception or transmis-**

Router shall return the error to the upper layer.

• upper layer: e.g. IEEE1722Tp module

Router shall return a multicast error to the upper layer.

then the L-SDU Router shall foward that error to the upper layer.

27 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

When the L-SDU Router forwards a transmission request to the interface module and that transmission request returns with an error, then the L-SDU

If the L-SDU Router forwards several transmission requests to the interface module and all transmission requests return with an error, then the L-SDU

When the L-SDU Router receives an error from the receiving interface module,

If the L-SDU Router is called with an unknown PDU-ID and development error detection is enabled, then the L-SDU Router shall report the error to DET.

If the L-SDU Router is called with an unknown PDU-ID and development error detection is disabled, then the L-SDU Router shall not report the error to DET.

<span id="page-26-0"></span>**[SRS\_GTW\_06142] L-SDU Router error handling for unknown PDU-ID** d

*Dependencies:* [\[SRS\\_GTW\\_06141\]](#page-25-1)

–

*Rationale:* Handle development and runtime errors.

[\[2,](#page-34-4) SRS BSW General]

Additional Information:

*Rationale:* Handle development and runtime errors.

[\[2,](#page-34-4) SRS BSW General]

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Supporting Material:*

**sion** d

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Use Case:* – *Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

<span id="page-27-0"></span>**6.2 Non-Functional Requirements**

**resource usage when signal routing is not required** d

when signal routing is not required.

<span id="page-27-3"></span>**[SRS\_GTW\_06064] The signal gateway shall be scalable to zero size and zero**

This layer is important for some ECU structures, but in other ECUs, no additional overhead shall be introduced. To achieve this without any software implementation changing, the software (the signal gateway) shall be scalable.

*Description:* The signal gateway shall be scalable to zero size and zero resource usage

*Use Case:* It is required for ECUs with no gateway functionality (but the same software).

<span id="page-27-4"></span>**[SRS\_GTW\_06089] The timeout of a deadline monitored signal shall be ignored**

*Use Case:* In case of general signal routing, the ECU behind the gateway must be able to

If the PDU Router is used to route PDUs between two communication interface modules, without incorporation of COM, the minimum send interval for transmission on a

28 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

Timeout indication informs a receiver that the signals are not up-to-date because of a missing message (or a cleared update bit) on the source bus of the gateway. If the update bit is not handled during a timeout, it will remain cleared and the receiving node will inform the application with the help of

The timeout of a signal, which is deadline monitored and to be routed, shall be ignored by the Signal Gateway. Only the related transmit signals, which are to be deadline monitored, and which are not of types n-times or direct, shall be configured to have update bits. (Behaviour of COM: After transmission of a signal equipped with an update bit, the update bit will be cleared by COM

<span id="page-27-1"></span>**6.2.1 Signal Gateway**

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-13-1)*

<span id="page-27-2"></span>**6.2.2 PDU Router**

CAN target bus can not be guaranteed.

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-13-1)*

**by the Signal Gateway** d

–

automatically.)

deadline monitoring.

*Rationale:* Timeout indication of the source signal for receiver.

detect that a timeout occurred.

<span id="page-28-0"></span>**[SRS\_GTW\_06020] The PDU Router resource usage shall be scalable to zero in**

*Rationale:* This layer is necessary for some ECU structures, but in ECUs with no gateway functionality no additional overhead shall be introduced.

<span id="page-28-1"></span>**[SRS\_GTW\_06114] The PDU Router provides an interface (API) for usage by**

<span id="page-28-2"></span>**[SRS\_GTW\_06115] The PDU Router provides an interface (API) for usage by**

29 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

The PDU Router provides an interface for usage by DCM, to use the PDU Router functionality. This API provides an interface for sending of TP

The PDU Router provides an interface for usage by COM, to use the

PDU Router functionality. This API provides an interface for sending of non-TP

The PDU Router resource usage (memory and runtime) shall be scalable to zero in case no PDU gateway, no I-PDUM and no multicast functionality is

**case no PDU gateway** d

needed.

**COM, to use the PDU Router functionality** d

**DCM, to use the PDU Router functionality** d

PDUs.

–

PDUs.

–

–

*Use Case:* It is required for ECUs with no gateway functionality.

*Rationale:* An API is required, to use the functionality of the PDU Router. *Use Case:* COM sends a non TP-PDU to be forwarded to an bus interface.

*Rationale:* An API is required, to use the functionality of the PDU Router. *Use Case:* DCM sends a TP-PDU to be forwarded to a bus TP module.

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

<span id="page-29-0"></span>**[SRS\_GTW\_06116] The PDU Router provides an interface (API) for usage by Ip-**

The PDU Router provides an interface for usage by IpduM, to use the

• IpduM sends a non-TP PDU to be forwarded to a bus interface.

• IpduM notifies the reception of a received non-TP PDU.

<span id="page-29-1"></span>**[SRS\_GTW\_06117] The PDU Router provides an interface (API) for usage by bus**

The PDU Router provides an interface for usage by bus interfaces, to use the

**duM, to use the PDU Router functionality** d

PDU Router functionality.

This API provides an interface for: • Sending of non-TP PDUs

• Reception Indication of non-TP PDUs • Transmit Confirmation for non-TP PDUs • TriggerTransmit call for non-TP PDUs *Rationale:* An API is required, to use the functionality of the PDU Router.

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

–

**interfaces, to use the PDU Router functionality** d

• CAN • FlexRay

• LIN

–

PDU Router functionality.

This API provides an interface for:

• Reception Indication of non-TP or TP PDUs • Transmit Confirmation for non-TP or TP PDUs

• Request a TP receive buffer or TP transmit buffer

30 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

• TriggerTransmit call for non-TP PDUs

The PDU Router provided bus interfaces are:

*Rationale:* An API is required, to use the functionality of the PDU Router. *Use Case:* • CAN-Interface notifies the reception of a received non-TP PDU.

<span id="page-30-1"></span>**[SRS\_GTW\_06121] J1939 TP as an alternative to CAN TP (ISO 15765-2) shall be**

(ISO 15765-2) for the handling of long I-PDUs over CAN.

<span id="page-30-2"></span>**[SRS\_GTW\_06122] The PDU Router shall provide a method that enables COM**

<span id="page-30-0"></span>**[SRS\_GTW\_06123] The PDU Router shall provide an interface (API) for usage by bus network management, to use the PDU Router functionality for partial net-**

to use the PDU Router functionality for partial networking.

The PDU Router provides an interface for usage by bus network management,

*Description:* The PDU Router shall provide a method that enables COM layer to request

*Description:* By configuration the PDU Router shall support J1939 TP or CAN TP

**supported** d

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Supporting Material:*

**working** d

*Description:*

*Rationale:* Support of SAE 1939.

–

c*[\(RS\\_BRF\\_01728,](#page-13-6) [RS\\_BRF\\_01584\)](#page-13-2)*

–

• CAN • FlexRay • UDP

**layer to request cancellation of I-PDU transmission** d

*Rationale:* Needed to free buffers in the FlexRay interface.

*Use Case:* Cancellation of an outdated I-PDU.

cancellation of I-PDU transmission.

This API provides an interface for: • Reception Indication of NM PDUs • Transmit Confirmation for NM PDUs • TriggerTransmit call for NM PDUs

The PDU Router provided bus interfaces are:

*Rationale:* An API is required, to use the PDU Router for the partial networking

5

31 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

functionality in the connected Modules.

4

<span id="page-31-1"></span>**[SRS\_GTW\_06130]**{DRAFT}**The PDU Router provides an interface (API) for usage**

• **Dds** a non-TP PDU to be forwarded to a bus interface.

<span id="page-31-2"></span>**[SRS\_GTW\_06146]**{DRAFT} **L-SDU Router resource usage shall be scalable to**

*Rationale:* The L-SDU Router is necessary for some ECU structures, but in ECUs with no gateway functionality no additional overhead shall be introduced.

5

32 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

gateway and no multicast functionality is needed.

• resource usage: memory and runtime

Additional Information:

The L-SDU Router resource usage shall be scalable to zero in case no L-SDU

• **Dds** sends a non-TP PDU to be forwarded to a bus interface.

The PDU Router provides an interface for usage by Dds, to use the PDU Router functionality. This API provides an interface for:

Network request information.

of a NM PDU.

**by Dds, to use the PDU Router functionality** d

• Sending of non-TP PDUs

• Reception Indication of non-TP PDUs • Transmit Confirmation for non-TP PDUs • TriggerTransmit call for non-TP PDUs *Rationale:* An API is required, to use the functionality of the PDU Router.

• CAN/Flexray/UDP network management notify the change of the Partial

• CAN/Flexray/UDP network management request for NM User Data.

• CAN/Flexray/UDP network management confirm the successful transmission

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

**zero** d

*Description:*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

<span id="page-31-0"></span>**6.2.3 L-SDU Router**

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01088,](#page-13-7) [RS\\_BRF\\_01584\)](#page-13-2)*

–

4

<span id="page-32-1"></span>**[SRS\_GTW\_06145] L-SDU Router interface (API) for bus and network interfaces**

The API provided by the L-SDU Router shall support:

• ReleaseRxBuffer indication call for L-SDUs

*Rationale:* An API is required, to use the functionality of the L-SDU Router. *Use Case:* • Ethernet interface notifies the reception of a received L-SDU.

<span id="page-32-0"></span>**[SRS\_GTW\_06144] L-SDU Router interface (API) for IEEE1722Tp** d

• Transmission of L-SDUs

• Reception Indication of L-SDUs • Transmit Confirmation for L-SDUs • TriggerTransmit call for L-SDUs • ProvideTxBuffer call for L-SDUs • ImmediateTransmit call for L-SDUs

The API provided by the L-SDU Router shall support:

• ReleaseRxBuffer indication call for L-SDUs

5

33 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

The L-SDU Router provided bus and network interfaces are:

The L-SDU Router shall provide an interface for usage by IEEE1722Tp.

The L-SDU Router shall provide an interface for usage by bus and network

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

*Supporting Material:*

*Description:*

d

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

–

interfaces.

• Transmission of L-SDUs

Additional Information:

• Ethernet

–

• Reception Indication of L-SDUs • Transmit Confirmation for L-SDUs • TriggerTransmit call for L-SDUs • ProvideTxBuffer call for L-SDUs • ImmediateTransmit call for L-SDUs

4

34 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

• **IEEE1722Tp** sends L-SDUs to be forwarded to Ethernet interface. • **EthIf** receive L-SDUs to be forwarded to IEEE1722Tp module.

*Rationale:* An API is required, to use the functionality of the L-SDU Router.

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-13-2)*

–

<span id="page-34-1"></span>**7 References**

<span id="page-34-2"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-34-3"></span>**7.2 Related standards and norms**

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-34-4"></span>[2] General Requirements on Basic Software Modules

ISO transport protocol specification http://www.iso.org

35 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

<span id="page-34-0"></span>[1] Standardization Template

<span id="page-35-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R22-11**

PDU Router functionality

<span id="page-35-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-35-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-35-4"></span>**A.1.3 Deleted Requirements in R22-11**

<span id="page-35-5"></span>**A.1.4 Added Constraints in R22-11**

<span id="page-35-6"></span>**A.1.5 Changed Constraints in R22-11**

<span id="page-35-7"></span>**A.1.6 Deleted Constraints in R22-11**

**Number Heading**

[\[SRS\\_GTW\\_06130\]](#page-31-1)

none

none

none

none

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-35-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Added Requirements in R22-11**

36 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

The PDU Router provides an interface (API) for usage by Dds, to use the

<span id="page-36-0"></span>**A.2 Traceable item history of this document according to**

**AUTOSAR Release R23-11**

[\[SRS\\_GTW\\_06141\]](#page-25-1) L-SDU Router transparent routing

[\[SRS\\_GTW\\_06142\]](#page-26-0) L-SDU Router error handling for unknown PDU-ID

[\[SRS\\_GTW\\_06144\]](#page-32-0) L-SDU Router interface (API) for IEEE1722Tp

[\[SRS\\_GTW\\_06143\]](#page-26-1) L-SDU Router error handling for local reception or transmission

**Table A.2: Added Requirements in R23-11**

**Table A.3: Changed Requirements in R23-11**

37 of 37 Document ID 6: AUTOSAR\_CP\_SRS\_Gateway

[\[SRS\\_GTW\\_06145\]](#page-32-1) L-SDU Router interface (API) for bus and network interfaces [\[SRS\\_GTW\\_06146\]](#page-31-2) L-SDU Router resource usage shall be scalable to zero [\[SRS\\_GTW\\_06147\]](#page-25-2) L-SDU Router routing to more than one destination

[\[SRS\\_GTW\\_06003\]](#page-15-1) Static [Routing Configuration](#page-8-1) shall be defined for gateways

[\[SRS\\_GTW\\_06004\]](#page-15-2) The chronological order of different instances shall be preserved

<span id="page-36-1"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-36-2"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-36-3"></span>**A.2.3 Deleted Requirements in R23-11**

**Number Heading**

none

**Number Heading**