• Clarification for Linklayer Sdu Routing

• Added support for Linklayer Sdu Routing

• Added support for Data Distribution

• Changed Document Status from Final to

• FIFO shall be enabled for TP Gateway

Module related items

• Editorial changes

• Editorial changes

Service (DDS)

• No content changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

published

Module

**Document Title** Requirements on Gateway

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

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

1 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

**Document Identification No** 6

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

• Support of multi-frame TP fanout added

• Editorial changes

• Multicast Semantics added

• [\[1,](#page-39-0) TPS\_STDT\_0078]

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

4

AUTOSAR Release Management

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

2 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

2014-10-31 4.2.1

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

3 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 How to read this document](#page-6-0) 7

[3 Acronyms and abbreviations](#page-9-0) 10

[4 Functional overview](#page-10-0) 11

[5 Requirements Tracing](#page-14-0) 15

[6 Requirements Specification](#page-15-0) 16

[7 References](#page-39-1) 40

[A Change history of AUTOSAR traceable items](#page-40-0) 41

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-40-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-41-0)

4 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

[7.1 Deliverables of AUTOSAR](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.2 Related standards and norms](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . . 40

[lease R22-11](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [A.1.1 Added Requirements in R22-11](#page-40-2) . . . . . . . . . . . . . . . . . 41 [A.1.2 Changed Requirements in R22-11](#page-40-3) . . . . . . . . . . . . . . . . 41 [A.1.3 Deleted Requirements in R22-11](#page-40-4) . . . . . . . . . . . . . . . . . 41 [A.1.4 Added Constraints in R22-11](#page-40-5) . . . . . . . . . . . . . . . . . . . 41 [A.1.5 Changed Constraints in R22-11](#page-40-6) . . . . . . . . . . . . . . . . . 41 [A.1.6 Deleted Constraints in R22-11](#page-40-7) . . . . . . . . . . . . . . . . . . 41

[lease R23-11](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [A.2.1 Added Requirements in R23-11](#page-41-1) . . . . . . . . . . . . . . . . . 42 [A.2.2 Changed Requirements in R23-11](#page-41-2) . . . . . . . . . . . . . . . . 42 [A.2.3 Deleted Requirements in R23-11](#page-41-3) . . . . . . . . . . . . . . . . . 42

[6.1 Functional Requirements](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.1.1 General Gateway](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.1.2 Signal Gateway](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [6.1.3 PDU Router](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [6.1.4 L-SDU Router](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [6.2 Non-Functional Requirements](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [6.2.1 Signal Gateway](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [6.2.2 PDU Router](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [6.2.3 L-SDU Router](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

[4.1 PDU Router](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Signal Gateway](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3 L-SDU Router](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[2.1 Conventions used](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Requirements structure](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-41-4)

5 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

[lease R24-11](#page-41-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [A.3.1 Added Requirements in R24-11](#page-41-5) . . . . . . . . . . . . . . . . . 42 [A.3.2 Changed Requirements in R24-11](#page-42-0) . . . . . . . . . . . . . . . . 43 [A.3.3 Deleted Requirements in R24-11](#page-42-1) . . . . . . . . . . . . . . . . . 43

<span id="page-5-0"></span>**1 Scope of Document**

Scope of this document is the definition of the functional and non-functional requirements for the AUTOSAR PDU Router module, the AUTOSAR L-SDU Router module

Other modules relevant for data communication in the AUTOSAR architecture, such as COM, DCM, driver and interface layers for CAN, LIN, FlexRay, Ethernet and other modules irrelevant for data communication, are not in the scope of this document.

6 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

and the AUTOSAR Signal Gateway which is integral part of COM.

<span id="page-6-0"></span>**2 How to read this document**

unique ID rather than chapter or page numbers!

specified in [TPS\_STDT\_00078].

they are used modifies the force of these words.

is an absolute requirement of the specification.

is an absolute prohibition of the specification.

<span id="page-6-1"></span>**2.1 Conventions used**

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

7 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

• In requirements, the following specific semantics are used.

MUST be prepared to interoperate with another implementation, which does not

include the option (except, of course, for the feature the option provides.)

8 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

All requirements tables comply with the template TPS\_StdT\_00077.

<span id="page-8-0"></span>**2.2 Requirements structure**

Functional Requirements:

• Normal Operation

• Fault Operation

• . . .

• Shutdown Operation

Non-Functional Requirements:

• Timing Requirements

• Resource Usage

• Usability

• . . .

• Initialization

the following headlines (where applicable):

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped under

• Configuration (which elements of the module need to be configurable)

• Output for other WPs (e.g. Description Templates, Tooling, . . .

9 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

<span id="page-9-0"></span>**3 Acronyms and abbreviations**

Gw Abbreviation of signal based gateway.

AUTOSAR glossary.

**Abbreviation/Acronym Description**

The following glossary defines acronyms and terms that are not defined by the

<span id="page-9-1"></span>Routing Configuration Configuration data that controls the operation of the PDU Router, the L-

<span id="page-9-2"></span>Gatewaying-on-the-fly PDU Gateway capability; routing between two TP modules where for-

10 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

all data have been received.

should be encapsulated in a way that allows an update.

SDU Router and Signal Gateway. The configuration data defines the destination for each PDU of the PDU Router, for each L-SDU of the L-SDU Router and each Signal of the signal gateway. The routing configuration

warding of data is started (when a specified threshold is reached) before

<span id="page-10-0"></span>**4 Functional overview**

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

[Figure](#page-11-0) [4.1](#page-11-0) shows an overview of the AUTOSAR communication architecture and the interaction of PDU Router and Signal Gateway with other components of the AUTOSAR architecture. **Please note:** L-SDU Router is not depicted in the figure and will be added

11 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

<span id="page-11-0"></span>**Figure 4.1: Interaction of gateway components with other modules of the AUTOSAR communication structure. Signal gateway is integral part of COM (only present if re-**

12 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

**quired).**

<span id="page-12-0"></span>**4.1 PDU Router**

DDS.

module.

<span id="page-12-1"></span>**4.2 Signal Gateway**

by a signal routing trigger.

mechanisms of COM.

• Provides transport of L-SDUs between

initiated by a L-SDU routing trigger.

<span id="page-12-2"></span>**4.3 L-SDU Router**

• Provides transport of PDUs between

**–** different TP modules

initiated by a PDU routing trigger.

**–** TP modules and upper service layers;

**–** different communication interface layers;

**–** communication interface layers, upper service layers, IPDUM and DDS;

• PDU routing trigger may be generated by the CAN, LIN, or FlexRay interfaces, the corresponding TP modules, the service layers COM and DCM, IPDUM and

• The size of the [Routing Configuration](#page-9-1) is ECU specific, and statically configurable (down to zero size if e.g. no PDU level gateway functionality is needed).

• Provides TP routing on-the-fly. This means that transfer of TP data is started before full TP data is buffered. The gateway therefore provides a buffer to the receiving TP module which is smaller than the overall data length. When this buffer is filled, the gateway starts transmitting these data on the destination bus. In parallel, the receiving TP module get another buffer. Then data are received on the receiving TP module and in parallel transmitted by the transmitting TP

• Provides mapping of signals or groups of signals (Complex Data Types), initiated

• Signal Gateway uses packing/unpacking mechanisms and timeout handling

• L-SDU routing trigger may be generated by Ethernet interface or by IEEE1722Tp.

13 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

• Signal routing trigger is generated by COM core functionality.

**–** Ethernet communication interface layer and IEEE1722Tp;

• The size of the [Routing Configuration](#page-9-1) is ECU specific, and statically configurable (down to zero size if e.g. no L-SDU level gateway functionality is needed).

14 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

[\[SRS\\_GTW\\_06004\]](#page-16-1) [\[SRS\\_GTW\\_06012\]](#page-21-1) [\[SRS\\_GTW\\_06020\]](#page-32-1) [\[SRS\\_GTW\\_06026\]](#page-21-2) [\[SRS\\_GTW\\_06029\]](#page-22-0) [\[SRS\\_GTW\\_06030\]](#page-22-1) [\[SRS\\_GTW\\_06032\]](#page-24-0) [\[SRS\\_GTW\\_06049\]](#page-25-0) [\[SRS\\_GTW\\_06055\]](#page-17-1) [\[SRS\\_GTW\\_06056\]](#page-18-0) [\[SRS\\_GTW\\_06061\]](#page-18-1) [\[SRS\\_GTW\\_06064\]](#page-31-2) [\[SRS\\_GTW\\_06077\]](#page-20-0) [\[SRS\\_GTW\\_06089\]](#page-31-3) [\[SRS\\_GTW\\_06098\]](#page-19-0) [\[SRS\\_GTW\\_06099\]](#page-19-1) [\[SRS\\_GTW\\_06103\]](#page-26-0) [\[SRS\\_GTW\\_06104\]](#page-26-1) [\[SRS\\_GTW\\_06105\]](#page-27-0) [\[SRS\\_GTW\\_06106\]](#page-27-1) [\[SRS\\_GTW\\_06114\]](#page-32-2) [\[SRS\\_GTW\\_06115\]](#page-33-0) [\[SRS\\_GTW\\_06116\]](#page-33-1) [\[SRS\\_GTW\\_06117\]](#page-34-0) [\[SRS\\_GTW\\_06119\]](#page-28-0) [\[SRS\\_GTW\\_06120\]](#page-28-1) [\[SRS\\_GTW\\_06121\]](#page-34-1) [\[SRS\\_GTW\\_06122\]](#page-35-1) [\[SRS\\_GTW\\_06123\]](#page-35-0) [\[SRS\\_GTW\\_06124\]](#page-25-1) [\[SRS\\_GTW\\_06125\]](#page-23-0) [\[SRS\\_GTW\\_06126\]](#page-23-1) [\[SRS\\_GTW\\_06127\]](#page-24-1) [\[SRS\\_GTW\\_06130\]](#page-36-1) [\[SRS\\_GTW\\_06141\]](#page-29-1) [\[SRS\\_GTW\\_06142\]](#page-30-0) [\[SRS\\_GTW\\_06143\]](#page-30-1) [\[SRS\\_GTW\\_06144\]](#page-37-0) [\[SRS\\_GTW\\_06145\]](#page-37-1) [\[SRS\\_GTW\\_06146\]](#page-36-2)

[\[SRS\\_GTW\\_06147\]](#page-29-2)

[\[SRS\\_GTW\\_06120\]](#page-28-1)

[\[SRS\\_GTW\\_06147\]](#page-29-2)

[\[SRS\\_GTW\\_06123\]](#page-35-0)

[\[SRS\\_GTW\\_06001\]](#page-15-3) [\[SRS\\_GTW\\_06003\]](#page-16-0) [\[SRS\\_GTW\\_06004\]](#page-16-1) [\[SRS\\_GTW\\_06012\]](#page-21-1) [\[SRS\\_GTW\\_06020\]](#page-32-1) [\[SRS\\_GTW\\_06026\]](#page-21-2) [\[SRS\\_GTW\\_06029\]](#page-22-0) [\[SRS\\_GTW\\_06030\]](#page-22-1) [\[SRS\\_GTW\\_06032\]](#page-24-0) [\[SRS\\_GTW\\_06049\]](#page-25-0) [\[SRS\\_GTW\\_06055\]](#page-17-1) [\[SRS\\_GTW\\_06056\]](#page-18-0) [\[SRS\\_GTW\\_06061\]](#page-18-1) [\[SRS\\_GTW\\_06064\]](#page-31-2) [\[SRS\\_GTW\\_06077\]](#page-20-0) [\[SRS\\_GTW\\_06089\]](#page-31-3) [\[SRS\\_GTW\\_06098\]](#page-19-0) [\[SRS\\_GTW\\_06099\]](#page-19-1) [\[SRS\\_GTW\\_06103\]](#page-26-0) [\[SRS\\_GTW\\_06104\]](#page-26-1) [\[SRS\\_GTW\\_06105\]](#page-27-0) [\[SRS\\_GTW\\_06106\]](#page-27-1) [\[SRS\\_GTW\\_06114\]](#page-32-2) [\[SRS\\_GTW\\_06115\]](#page-33-0) [\[SRS\\_GTW\\_06116\]](#page-33-1) [\[SRS\\_GTW\\_06117\]](#page-34-0) [\[SRS\\_GTW\\_06119\]](#page-28-0) [\[SRS\\_GTW\\_06120\]](#page-28-1) [\[SRS\\_GTW\\_06121\]](#page-34-1) [\[SRS\\_GTW\\_06122\]](#page-35-1) [\[SRS\\_GTW\\_06123\]](#page-35-0) [\[SRS\\_GTW\\_06124\]](#page-25-1) [\[SRS\\_GTW\\_06125\]](#page-23-0) [\[SRS\\_GTW\\_06126\]](#page-23-1) [\[SRS\\_GTW\\_06127\]](#page-24-1) [\[SRS\\_GTW\\_06130\]](#page-36-1) [\[SRS\\_GTW\\_06141\]](#page-29-1) [\[SRS\\_GTW\\_06142\]](#page-30-0) [\[SRS\\_GTW\\_06143\]](#page-30-1) [\[SRS\\_GTW\\_06144\]](#page-37-0) [\[SRS\\_GTW\\_06145\]](#page-37-1) [\[SRS\\_GTW\\_06146\]](#page-36-2)

<span id="page-14-0"></span>**5 Requirements Tracing**

<span id="page-14-2"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

<span id="page-14-5"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

to organize mode management on Application, ECU and System level

**Table 5.1: Requirements Tracing**

15 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

<span id="page-14-4"></span>**Requirement Description Satisfied by [RS\_Main\_00200]** Resource Efficiency [\[SRS\\_GTW\\_06123\]](#page-35-0)

<span id="page-14-1"></span>**[RS\_Main\_00230]** Network Technology Support [\[SRS\\_GTW\\_06001\]](#page-15-3) [\[SRS\\_GTW\\_06003\]](#page-16-0)

<span id="page-14-3"></span>**[RS\_Main\_00360]** Variant Management Support [\[SRS\\_GTW\\_06002\]](#page-15-4) [\[SRS\\_GTW\\_06097\]](#page-16-2)

automotive communication standards

<span id="page-15-0"></span>**6 Requirements Specification**

<span id="page-15-3"></span>**[SRS\_GTW\_06001] Gateway shall be only be reconfigured while the configura-**

<span id="page-15-4"></span>**[SRS\_GTW\_06002] The [Routing Configuration](#page-9-1) shall be updateable at post-**

*Description:* The goal is to avoid re-compiling and re-loading of huge application binaries in

16 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

case of minimal routing changes.

*Use Case:* A PDU has to be routed to an additional path.

*Rationale:* Changes during normal operation are regarded as safety risk.

Gateway can only be reconfigured while the configuration table to be reconfigured is not in use (e.g. during programming mode). Reconfiguration during normal operation (application running and configuration table is in use)

<span id="page-15-1"></span>**6.1 Functional Requirements**

**tion table to be reconfigured is not in use**

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

shall not be possible.

*Rationale:* Changes during normal operation are regarded as safety risk.

<span id="page-15-2"></span>**6.1.1 General Gateway**

d

c

d

c

*Description:*

*Supporting Material:*

**build time**

*Supporting Material:*

*Use Case:* –

*Dependencies:* [\[SRS\\_GTW\\_06002\]](#page-15-4)

–

*Upstream requirements:* [RS\\_Main\\_00360](#page-14-3)

*Dependencies:* [\[SRS\\_GTW\\_06001\]](#page-15-3)

–

<span id="page-16-2"></span>**[SRS\_GTW\_06097] A [Routing Configuration](#page-9-1) shall be identified by an unique**

*Description:* <sup>A</sup> [Routing Configuration](#page-9-1) shall be identified by an unique ID number. This

<span id="page-16-0"></span>**[SRS\_GTW\_06003] Static [Routing Configuration](#page-9-1) shall be defined for gate-**

<span id="page-16-1"></span>**[SRS\_GTW\_06004] The chronological order of different instances shall be pre-**

The chronological order of different instances of the same PDU, L-SDU or of different instances of the same signal has to be preserved. The loss of some instances of a PDU, L-SDU or signal does not break this rule. The Gateway does not have to preserve the order of different PDUs , different L-SDUs or different signals on the same bus, or of equal PDUs, equal L-SDUs or equal

The gateway does not support dynamic [Routing Configuration](#page-9-1). All routing paths are statically defined, and do not depend on the content of a

**ID number**

*Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

d

c

d

c

d

**served**

*Description:*

**ways**

*Upstream requirements:* [RS\\_Main\\_00360](#page-14-3)

*Dependencies:* [\[SRS\\_GTW\\_06002\]](#page-15-4)

–

–

number shall be accessible. *Rationale:* Diagnostic device shall read the present configuration.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

PDU, L-SDU or signal.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

signals sent on different buses.

*Rationale:* No reordering of PDU instances and signal instances shall take place.

5

17 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

*Rationale:* Reduction of complexity, realization of deterministic gateways.

4

This chapter contains the requirements of the signal gateway. The signal gateway is an integral part of COM and not a separate module. The APIs are specified in the COM

<span id="page-17-1"></span>**[SRS\_GTW\_06055] The signal gateway shall provide a mechanism to route indi-**

*Description:* The signal gateway shall provide a mechanism to route individual signals

source I-PDUs with few transmission signals).

• A received signal can be forwarded to different buses.

• A received signal can be forwarded to one bus and to RTE. • A TX signal from RTE can be forwarded to different buses.

• Adaptation of different payload length of the connected buses.

18 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

• Combine signals of ECUs (e.g. error signals or display signals) to reduce the amount of received I-PDUs of an ECU (e.g. instrument panel cluster). • Reduce the number of gateway sending I-PDUs (e.g. in case of multiple

user actions.

**vidual signals between I-PDUs in a 1:n fashion**

*Rationale:* Routing of AUTOSAR signals.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

between I-PDUs in a 1:n fashion.

commands to execute by an ECU.

• The sequence of PDUs, L-SDUs and signals may reflect the sequence of

• The sequence of PDUs, L-SDUs and signals reflects a sequence of

*Use Case:*

*Supporting Material:*

c

d

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

*Dependencies:* –

<span id="page-17-0"></span>**6.1.2 Signal Gateway**

SWS document.

–

<span id="page-18-0"></span>**[SRS\_GTW\_06056] Signal Groups shall be routed** *Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

group.

–

cluster).

<span id="page-18-1"></span>**[SRS\_GTW\_06061] Routers shall map only signals** *Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

contents or types of signals.

*Rationale:* The signal gateway shall router only.

–

*Description:* The gateway shall provide a mechanism to route signal groups. The routing

• Allow distribution of signal groups between buses.

*Description:* The functionality of the router is mapping of signals — not changing the

*Use Case:* Examples: No shift from an 8 bit signal to a 6 bit signal; no merging of two

signals into one signal. Such changes belongs to application SW.

19 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

Routing of AUTOSAR signal groups. Individual signal information of a signal group needs to be kept consistent within the group during routing the signal

• Combine signal groups of ECUs (e.g. error signals or display signals) to reduce the amount of received PDUs of an ECU (e.g. instrument panel

• Reduce the number of sending-PDUs sent by gateway (e.g. in case of

multiple source PDUs with few transmission signal groups). • Adaptation of different payload length of the connected buses.

has to be atomic to keep the data consistent.

d

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

<span id="page-19-0"></span>**[SRS\_GTW\_06098] Signal Gateway Error shall be handled with signal routing**

The Signal Gateway shall provide the following error handling for *Single signal*: 1. Receive signal request returns with "unknown signal ID" (configuration error)

2. Send signal request reports "unknown signal ID" (configuration error)

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

Handling: Report to DET.

Handling: Report to DET.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

(configuration error) Handling: Report to DET.

(configuration error) Handling: Report to DET.

[\[2,](#page-39-4) RS BSW General]

*Dependencies:* [\[2,](#page-39-4) RS BSW General]

–

Development errors have to be reported to DET.

A configuration error is e.g. a signal ID which is out of range. *Rationale:* Signal gateway can only detect some configuration errors but no runtime errors. *Use Case:* It is impossible to forward a signal to be routed because of a configuration error.

<span id="page-19-1"></span>**[SRS\_GTW\_06099] Signal Gateway Error shall be handled with signal group rout-**

The Signal Gateway shall provide the following error handling for *Single Group*:

1. One of the receive signal requests returns with "unknown signal ID"

2. One of the send signal requests returns with "unknown signal ID"

A configuration error is e.g. a signal ID which is out of range. *Rationale:* Signal gateway can only detect some configuration errors but no runtime errors. *Use Case:* It is impossible to forward a signal to be routed because of a configuration error.

20 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

Development errors have to be reported to DET.

d

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

c

**ing**

d

<span id="page-20-0"></span>**[SRS\_GTW\_06077] Multiple signals of the same PDU shall be routed**

signals of the related source PDU have been copied.

together only one instance of the target PDU is produced.

*Use Case:* Some signals of one received PDU have to be copied into one transmit PDU by

using the blocking mechanism — even if not required!

21 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

1. Treat this requirement as an implementation requirement for COM.

2. Treat this requirement as a requirement for the configuration tool.

The consequence would be that access from RTE to COM would be done

The configuration tool can define a "local" signal group for the router. The COM of the gateway ECU will then use the mechanism which are used for signal groups. Keep in mind that according to actual COM SRS (see COM SRS glossary) a signal group must be continuous and cannot be separated

There are two approaches to fulfill this requirement:

The transmission of the target PDU(s) has to be triggered if and only if all

Example: Two signals A and B are received by COM in the same source PDU. Both signals shall be routed to the same target bus using the Signal gateway. Both signals are configured to be transmitted on the target bus in the same PDU. Then it shall be avoided that each signal triggers the transmission of one instance of the same target PDU. It shall be ensured, that for both signals

To keep bandwidth usage small, it is necessary to put different signals (with the same periodicity) into one PDU. It is not reasonable to define a signal group for signals of different source applications, even if these applications are located at

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

the same ECU.

the gateway ECU.

by other signals between.

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-21-1"></span>**[SRS\_GTW\_06012] PDU router shall route non-TP PDUs with transparency be-**

PDU router shall route PDUs without any payload or rate modifications between

• If the communication bus is able to handle PDU's which are bigger or smaller then statically configured, the PDU shall be routed with the actual received

• If the communication bus or routing software is not able to handle a greater

• If the bus is not able to handle smaller length the PDU shall not be routed. • A local receiver of the PDU (e.g. COM) shall always be able to handle a PDU

This layer allows the construction of a PDU based router and handles the distribution of PDUs between the communication interface layers and COM.

• Direct routing of PDUs without modification from one communication

• Use an old ECU (which send a smaller DLC) in a new network cluster.

• **In the gateway case**: The PDU router provides data buffers for forwarding

• **In the non-gateway case**: DCM provides data buffers for transmitting and

Furthermore the PDU Router manages the [on-the-fly gatewaying](#page-9-2) of

5

22 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

interface bus to another communication interface bus.

• Use 2 new ECU's (have a larger DLC) with an old gateway.

• Direct routing of PDUs without modification from any bus to COM and vice

local communication interface layers and local upper software layers.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

length, the PDU shall be cut.

with a smaller or bigger length.

The payload is not modified in any way.

<span id="page-21-2"></span>**[SRS\_GTW\_06026] Data buffers for TP shall be provided on request**

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

TP data on request.

these data buffers.

receiving TP data on request.

length.

versa.

–

<span id="page-21-0"></span>**6.1.3 PDU Router**

**tween layers**

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

d

4

<span id="page-22-0"></span>**[SRS\_GTW\_06029] The PDU Router shall be able to support routing of TP PDUs**

<span id="page-22-1"></span>**[SRS\_GTW\_06030] Routing of non-TP PDUs to more than one destination inde-**

23 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

Routing of non-TP PDUs to more than one destination (e.g. multiple

communication buses, local COM) independent from the source (bus interface

• Diagnostic tester communicates with an ECU connected to a different bus. • Diagnostic tester communicates with the (this PDU Router) hosting ECU

The PDU Router shall be able to support routing of TP PDUs independent from the source (bus interface or DCM) to more than one destinations, e.g.CanTp,

*Rationale:* Save buffer memory and reduce latency of forwarding TP data.

**independent from the source to more than one destinations**

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

FrTp, and it's own DCM. *Rationale:* Gateway ECU should support multicast.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Rationale:* Sending or routing of multicast non-TP PDUs.

*Use Case:* TesterPresent to maintain diagnostic on all ECUs.

**pendent from the source shall be supported by the PDU Router**

or COM) shall be supported by the PDU Router.

*Use Case:* Broadcast, e.g. keyPosition: send out key information to all ECUs.

itself.

–

–

*Dependencies:* [\[SRS\\_GTW\\_06012\]](#page-21-1)

–

*Use Case:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

d

c

*Dependencies:* –

<span id="page-23-0"></span>**[SRS\_GTW\_06125] Multicast implementation in PduR shall behave such that the source module does not need to know that there is more than one destination**

case when the cancellation is successful on all destinations.

<span id="page-23-1"></span>**[SRS\_GTW\_06126] Routing of non-TP PDUs from more than one source to one**

24 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

Multicast implementation in PduR shall behave such that the source module does not need to know that there is more than one destination module

It suffices that a transmission is successful on one of the destinations for the

The PduR should implement the multicast transparently and robustly. If the source module needs individual feedback from all destination modules, it shall

Cancellation, however, is only successful if nothing has been sent, which is the

Routing of non-TP PDUs from more than one source to one destination using a FIFO shall be supported by the PDU Router. Incoming data from more than one source shall be buffered in a FIFO. The PduR shall forward the received data according to the chronological order. If the source modules need a feedback from the destination module, it shall use separate I-PDUs.

**module configured**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* –

*Use Case:* Fan-in of PDUs.

–

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

use separate I-PDUs.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Dependencies:* [\[SRS\\_GTW\\_06030\]](#page-22-1), [\[SRS\\_GTW\\_06119\]](#page-28-0)

whole operation to be successful.

*Dependencies:* [\[SRS\\_GTW\\_06029\]](#page-22-0), [\[SRS\\_GTW\\_06030\]](#page-22-1), [\[SRS\\_GTW\\_06119\]](#page-28-0)

**destination using a FIFO shall be supported by the PDU Router**

configured.

*Use Case:* Multicast transmissions.

–

<span id="page-24-1"></span>**[SRS\_GTW\_06127] Routing of TP PDUs from more than one source to one desti-**

<span id="page-24-0"></span>**[SRS\_GTW\_06032] The non-TP transmit buffering strategy shall be configured**

• **Buffer size**: number of buffers for each PDU can vary from 1 to n, if n > 1

• **Buffer Overwrite**: If buffer is full, the buffer shall be flushed and the new

• **TriggerTransmit in case of empty buffe**: If interface requests a value but PDU Router Buffer is empty the most recent value shall be provided, if there has been no transmission before, the most recent value shall be the default

The strategy shall be configured for each PDU to be routed by the PDU Router. Only teh youngest PDUs are transmitted (buffer size equals 1) or up to n received PDUs are to be processed and routed without any data leakage.

If the received PDU is bigger than the configured PDU length, the PDU Router shall cut the message and only the part of the message can be stored in the

Routing of TP PDUs from more than one source to one destination using a FIFO shall be supported by the PDU Router. Incoming data from more than one source shall be buffered in a FIFO. The PduR shall forward the received data according to the chronological order. If the source modules need a feedback from the destination module, it shall use separate I-PDUs.

**nation using a FIFO shall be supported by the PDU Router**

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Dependencies:* [\[SRS\\_GTW\\_06030\]](#page-22-1), [\[SRS\\_GTW\\_06119\]](#page-28-0)

**for each PDU to be routed by the PDU Router**

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

Buffer is a FIFO;

value.

buffer.

PDU buffering strategy elements:

value shall be forwarded to interface;

A PDU can also be configured to have no buffer.

*Rationale:* It can be necessary to handle a sequence of instances of the same PDU in a way, that no instance is lost and their order has to be preserved.

> • Usage of cycle counter information in normal PDUs. • Usage of other transport protocols (e.g. MCNet).

> > 5

25 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Dependencies:* –

*Rationale:* –

*Use Case:* Fan-in of PDUs.

–

4

<span id="page-25-1"></span>**[SRS\_GTW\_06124] The TP transmit buffering strategy shall be configured for**

which are dynamically allocated from a buffer pool.

*Use Case:* OBD requests must adhere to strict timing constraints, which are easily broken

<span id="page-25-0"></span>**[SRS\_GTW\_06049] PDU buffer content shall be consistent during the time**

*Description:* In case the PDU Router stores PDUs in PDU buffers it shall be guaranteed that

16-byte-long variable, another task may not read the data.

26 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

*Use Case:* Avoidance of inconsistent data. Guarantee that during writing e.g. a

the stored data is kept consistent during the time needed to read this data.

TP PDUs shall be buffered depending on their size. Single frame PDUs shall be stored in dedicated buffers, while multi frame PDUs can be stored in buffers

Single frame PDUs, especially functional diagnostic requests and OBD requests, have a higher priority than multi frame PDUs. While a delay caused by dynamic buffer allocation is acceptable for large PDUs, it is not for OBD

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

d

c

*Dependencies:* –

**needed to read this data**

*Dependencies:* –

*Supporting Material:*

*Rationale:* Data consistency.

–

c

d

–

**each PDU to be routed by the PDU Router**

requests.

–

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

by dynamic buffer allocation.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

<span id="page-26-0"></span>**[SRS\_GTW\_06103] PDU Router error shall be provided for unknown PDU-ID**

The PDU Router shall provide the following error handling:

<span id="page-26-1"></span>**[SRS\_GTW\_06104] PDU Router error shall be provided for local reception or**

1. Transmission request to interface module returns with error

2. Receiving TP module reports an error

5. Transmitting TP module reports an error

error indication is received from a TP module.

27 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

Handling: Return error to upper layer (DCM). 3. Receiving interface module reports an error Handling: Return error to upper layer (COM).

4. Transmission request to TP module returns with error

returned with error, then multicast error is returned to COM.

In case PDU Router is called with an unknown PDU-ID (out of range), the PDU Router shall ignore the call. If Development Error Detection is enabled, the

The PDU Router shall provide the following error handling for local reception or

Handling: Return error to upper layer (COM). In case all transmit requests

Handling: Return error to upper layer (DCM). In case all transmit requests returned with error, then multicast of a single-frame TP error is returned to

Handling: Forward error indication to upper layer (DCM). In case of multicast transmission, an indication with error is forwarded to DCM if at least one

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-39-4) RS BSW General]

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

transmission:

DCM.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-39-4) RS BSW General]

error shall be reported to DET.

d

c

d

*Description:*

*Supporting Material:*

**transmission**

*Description:*

*Dependencies:* –

*Supporting Material:*

c

*Dependencies:* –

<span id="page-27-0"></span>**[SRS\_GTW\_06105] PDU Router error shall be provided in gateway case**

(when using the function call to lower layer)

2. Transmitting interface reports an error

3. Receiving TP module reports an error

Handling: Do not continue TP reception. 5. Transmitting TP module reports an error

<span id="page-27-1"></span>**[SRS\_GTW\_06106] PDU Router error shall be provided for FIFO handling**

28 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

Handling: Ignore that error.

The PDU Router shall provide the following error handling in gateway case:

Handling: Ignore that error in the non-FIFO case, send next element in the

1. Transmission request to interface module returns with error

(in case of notification "asynchronous call" by lower layer)

4. Transmission request to TP module returns with error

Handling: Release TP buffer. Do not continue TP transmission.

Handling: Release TP buffer. Do not continue TP reception.

The PDU Router shall provide the following error handling for FIFO handling: PDU Router shall report a loss of a PDU instance to DEM if and only if it is configured to store this PDU instances in a FIFO (of size 2 or more) within the

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

FIFO case.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-39-4) RS BSW General]

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

PDU Router.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-39-4) RS BSW General]

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c

d

c

<span id="page-28-0"></span>**[SRS\_GTW\_06119] Confirmation in case of multicast** *Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Use Case:* Multicast communication interface transmission.

Forwarding can be disabled by configuration.

*Upstream requirements:* [RS\\_Main\\_00360,](#page-14-3) [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Description:* It shall be possible to configure the PDU Gateway in such a way, that

allowed to transmit a predefined set of PDUs.

problem if they are expecting transmit confirmation.

<span id="page-28-1"></span>**[SRS\_GTW\_06120] A predefined set of PDUs shall be enabled and disabled if**

29 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

PDU-routing of a predefined set of PDUs can be enabled and disabled.

According to ISO 14229-1(Service \$28) it shall be possible to disable normal communication and at the same time keep a predefined set of PDUs active, including diagnostic communication. In that case a PDU Gateway is only

In case of communication interface multicast transmission, the PDU Router shall forward the first transmit confirmation received from a lower layer.

Transparent behavior of PDU Router in view of the upper layer. Since the upper layer local module is not aware if it is a multicast or not, it may become a

d

c

d

c

*Description:*

*Rationale:*

*Supporting Material:*

**required**

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

–

*Use Case:*

*Supporting Material:*

–

<span id="page-29-0"></span>**6.1.4 L-SDU Router**

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

<span id="page-29-1"></span>**[SRS\_GTW\_06141] L-SDU Router transparent routing** *Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

Additional Information:

upper layers and vice versa.

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Rationale:* Routing of multicast L-SDUs.

way.

–

*Status:* DRAFT

L-SDU with the actually received length.

L-SDU Router shall not route the L-SDU.

length, then the L-SDU Router shall cut the L-SDU.

handle a L-SDU with a smaller or greater length.

*Use Case:* Direct routing of L-SDU's without modification from any bus to all direct linked

<span id="page-29-2"></span>**[SRS\_GTW\_06147] L-SDU Router routing to more than one destination**

independent from the source. Additional Information:

• source: bus interface or upper layer module

*Use Case:* Broadcast, e.g. keyPosition: send out key information to all ECUs.

The L-SDU Router shall route L-SDUs to more than one destination

• more than one destination: e.g. IEEE1722Tp and local CDD

5

30 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

The L-SDU Router shall route L-SDUs without any payload or rate modifications between local communication interface layers and local upper software layers. • If the communication bus is able to handle L-SDUs which are greater or smaller than statically configured, then the L-SDU Router shall route the

• If the communication bus or routing software is not able to handle a greater

• If the communication bus is not able to handle smaller length, then the

• A local receiver of the L-SDU (e.g. IEEE1722Tp) shall always be able to

This layer allows the construction of a L-SDU based router and handles the distribution of L-SDUs between the communication interface layers and all direct linked upper layer modules (e.g. TcpIp, PDU router, <Bus>Nm's, <Bus>TSyn, <Bus>Xcp, <Bus>Tp, CDD). The payload is not modified in any

4

<span id="page-30-1"></span>**[SRS\_GTW\_06143] L-SDU Router error handling for local reception or transmis-**

Router shall return the error to the upper layer.

• upper layer: e.g. IEEE1722Tp module

Router shall return a multicast error to the upper layer.

then the L-SDU Router shall foward that error to the upper layer.

31 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

When the L-SDU Router forwards a transmission request to the interface module and that transmission request returns with an error, then the L-SDU

If the L-SDU Router forwards several transmission requests to the interface module and all transmission requests return with an error, then the L-SDU

When the L-SDU Router receives an error from the receiving interface module,

If the L-SDU Router is called with an unknown PDU-ID and development error detection is enabled, then the L-SDU Router shall report the error to DET.

If the L-SDU Router is called with an unknown PDU-ID and development error detection is disabled, then the L-SDU Router shall not report the error to DET.

<span id="page-30-0"></span>**[SRS\_GTW\_06142] L-SDU Router error handling for unknown PDU-ID**

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Rationale:* Handle development and runtime errors.

[\[2,](#page-39-4) RS BSW General]

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

Additional Information:

*Rationale:* Handle development and runtime errors.

[\[2,](#page-39-4) RS BSW General]

*Dependencies:* [\[SRS\\_GTW\\_06141\]](#page-29-1)

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

*Use Case:* – *Dependencies:* –

c

d

c

**sion**

d

<span id="page-31-0"></span>**6.2 Non-Functional Requirements**

**resource usage when signal routing is not required** *Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

automatically.)

deadline monitoring.

*Rationale:* Timeout indication of the source signal for receiver.

detect that a timeout occurred.

when signal routing is not required.

<span id="page-31-2"></span>**[SRS\_GTW\_06064] The signal gateway shall be scalable to zero size and zero**

*Description:* The signal gateway shall be scalable to zero size and zero resource usage

*Use Case:* It is required for ECUs with no gateway functionality (but the same software).

<span id="page-31-3"></span>**[SRS\_GTW\_06089] The timeout of a deadline monitored signal shall be ignored**

*Use Case:* In case of general signal routing, the ECU behind the gateway must be able to

32 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

Timeout indication informs a receiver that the signals are not up-to-date because of a missing message (or a cleared update bit) on the source bus of the gateway. If the update bit is not handled during a timeout, it will remain cleared and the receiving node will inform the application with the help of

The timeout of a signal, which is deadline monitored and to be routed, shall be ignored by the Signal Gateway. Only the related transmit signals, which are to be deadline monitored, and which are not of types n-times or direct, shall be configured to have update bits. (Behaviour of COM: After transmission of a signal equipped with an update bit, the update bit will be cleared by COM

This layer is important for some ECU structures, but in other ECUs, no additional overhead shall be introduced. To achieve this without any software implementation changing, the software (the signal gateway) shall be scalable.

<span id="page-31-1"></span>**6.2.1 Signal Gateway**

d

c

d

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

**by the Signal Gateway**

–

If the PDU Router is used to route PDUs between two communication interface modules, without incorporation of COM, the minimum send interval for transmission on a

<span id="page-32-1"></span>**[SRS\_GTW\_06020] The PDU Router resource usage shall be scalable to zero in**

*Rationale:* This layer is necessary for some ECU structures, but in ECUs with no gateway functionality no additional overhead shall be introduced.

<span id="page-32-2"></span>**[SRS\_GTW\_06114] The PDU Router provides an interface (API) for usage by**

33 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

The PDU Router provides an interface for usage by COM, to use the

PDU Router functionality. This API provides an interface for sending of non-TP

The PDU Router resource usage (memory and runtime) shall be scalable to zero in case no PDU gateway, no I-PDUM and no multicast functionality is

<span id="page-32-0"></span>**6.2.2 PDU Router**

**case no PDU gateway**

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

CAN target bus can not be guaranteed.

needed.

**COM, to use the PDU Router functionality**

PDUs.

–

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Rationale:* An API is required, to use the functionality of the PDU Router. *Use Case:* COM sends a non TP-PDU to be forwarded to an bus interface.

–

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Use Case:* It is required for ECUs with no gateway functionality.

<span id="page-33-0"></span>**[SRS\_GTW\_06115] The PDU Router provides an interface (API) for usage by**

<span id="page-33-1"></span>**[SRS\_GTW\_06116] The PDU Router provides an interface (API) for usage by Ip-**

The PDU Router provides an interface for usage by IpduM, to use the

• IpduM sends a non-TP PDU to be forwarded to a bus interface.

• IpduM notifies the reception of a received non-TP PDU.

34 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

The PDU Router provides an interface for usage by DCM, to use the PDU Router functionality. This API provides an interface for sending of TP

**DCM, to use the PDU Router functionality**

PDUs.

–

**duM, to use the PDU Router functionality**

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

PDU Router functionality.

This API provides an interface for: • Sending of non-TP PDUs

• Reception Indication of non-TP PDUs • Transmit Confirmation for non-TP PDUs • TriggerTransmit call for non-TP PDUs *Rationale:* An API is required, to use the functionality of the PDU Router.

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

*Rationale:* An API is required, to use the functionality of the PDU Router. *Use Case:* DCM sends a TP-PDU to be forwarded to a bus TP module.

<span id="page-34-0"></span>**[SRS\_GTW\_06117] The PDU Router provides an interface (API) for usage by bus**

The PDU Router provides an interface for usage by bus interfaces, to use the

**interfaces, to use the PDU Router functionality** *Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

> • CAN • FlexRay

• LIN

–

*Rationale:* Support of SAE 1939.

–

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

PDU Router functionality.

This API provides an interface for:

• Reception Indication of non-TP or TP PDUs • Transmit Confirmation for non-TP or TP PDUs

• Request a TP receive buffer or TP transmit buffer

<span id="page-34-1"></span>**[SRS\_GTW\_06121] J1939 TP as an alternative to CAN TP (ISO 15765-2) shall be**

*Description:* By configuration the PDU Router shall support J1939 TP or CAN TP

(ISO 15765-2) for the handling of long I-PDUs over CAN.

35 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

• TriggerTransmit call for non-TP PDUs

The PDU Router provided bus interfaces are:

*Rationale:* An API is required, to use the functionality of the PDU Router. *Use Case:* • CAN-Interface notifies the reception of a received non-TP PDU.

d

*Description:*

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**supported**

c

d

c

<span id="page-35-1"></span>**[SRS\_GTW\_06122] The PDU Router shall provide a method that enables COM**

*Description:* The PDU Router shall provide a method that enables COM layer to request

<span id="page-35-0"></span>**[SRS\_GTW\_06123] The PDU Router shall provide an interface (API) for usage by bus network management, to use the PDU Router functionality for partial net-**

*Upstream requirements:* [RS\\_Main\\_00200,](#page-14-4) [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430,](#page-14-2) [RS\\_Main\\_00460](#page-14-5)

to use the PDU Router functionality for partial networking.

The PDU Router provides an interface for usage by bus network management,

• CAN/Flexray/UDP network management notify the change of the Partial

• CAN/Flexray/UDP network management request for NM User Data.

36 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

• CAN/Flexray/UDP network management confirm the successful transmission

**layer to request cancellation of I-PDU transmission** *Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

cancellation of I-PDU transmission.

This API provides an interface for: • Reception Indication of NM PDUs • Transmit Confirmation for NM PDUs • TriggerTransmit call for NM PDUs

The PDU Router provided bus interfaces are:

*Rationale:* An API is required, to use the PDU Router for the partial networking

functionality in the connected Modules.

Network request information.

of a NM PDU.

*Rationale:* Needed to free buffers in the FlexRay interface.

*Use Case:* Cancellation of an outdated I-PDU.

–

• CAN • FlexRay • UDP

d

c

d

*Dependencies:* –

*Supporting Material:*

**working**

*Description:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

<span id="page-36-1"></span>**[SRS\_GTW\_06130] The PDU Router provides an interface (API) for usage by Dds,**

• **Dds** a non-TP PDU to be forwarded to a bus interface.

<span id="page-36-2"></span>**[SRS\_GTW\_06146] L-SDU Router resource usage shall be scalable to zero**

gateway and no multicast functionality is needed.

*Rationale:* The L-SDU Router is necessary for some ECU structures, but in ECUs with no gateway functionality no additional overhead shall be introduced.

37 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

• resource usage: memory and runtime

The L-SDU Router resource usage shall be scalable to zero in case no L-SDU

• **Dds** sends a non-TP PDU to be forwarded to a bus interface.

The PDU Router provides an interface for usage by Dds, to use the PDU Router functionality. This API provides an interface for:

**to use the PDU Router functionality**

–

d

*Description:*

*Use Case:*

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

–

*Dependencies:* –

<span id="page-36-0"></span>**6.2.3 L-SDU Router**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

Additional Information:

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

• Sending of non-TP PDUs

• Reception Indication of non-TP PDUs • Transmit Confirmation for non-TP PDUs • TriggerTransmit call for non-TP PDUs *Rationale:* An API is required, to use the functionality of the PDU Router.

<span id="page-37-1"></span>**[SRS\_GTW\_06145] L-SDU Router interface (API) for bus and network interfaces**

The API provided by the L-SDU Router shall support:

• ReleaseRxBuffer indication call for L-SDUs

*Rationale:* An API is required, to use the functionality of the L-SDU Router. *Use Case:* • Ethernet interface notifies the reception of a received L-SDU.

<span id="page-37-0"></span>**[SRS\_GTW\_06144] L-SDU Router interface (API) for IEEE1722Tp**

The L-SDU Router provided bus and network interfaces are:

The L-SDU Router shall provide an interface for usage by IEEE1722Tp.

The API provided by the L-SDU Router shall support:

• ReleaseRxBuffer indication call for L-SDUs

5

38 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

The L-SDU Router shall provide an interface for usage by bus and network

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

• Transmission of L-SDUs

Additional Information:

*Upstream requirements:* [RS\\_Main\\_00230,](#page-14-1) [RS\\_Main\\_00430](#page-14-2)

• Transmission of L-SDUs

• Reception Indication of L-SDUs • Transmit Confirmation for L-SDUs • TriggerTransmit call for L-SDUs • ProvideTxBuffer call for L-SDUs • ImmediateTransmit call for L-SDUs

• Ethernet

–

• Reception Indication of L-SDUs • Transmit Confirmation for L-SDUs • TriggerTransmit call for L-SDUs • ProvideTxBuffer call for L-SDUs • ImmediateTransmit call for L-SDUs

interfaces.

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Description:*

c

d

4

39 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

• **IEEE1722Tp** sends L-SDUs to be forwarded to Ethernet interface. • **EthIf** receive L-SDUs to be forwarded to IEEE1722Tp module.

*Rationale:* An API is required, to use the functionality of the L-SDU Router.

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

–

<span id="page-39-1"></span>**7 References**

<span id="page-39-2"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-39-3"></span>**7.2 Related standards and norms**

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-39-4"></span>[2] General Requirements on Basic Software Modules

ISO transport protocol specification http://www.iso.org

40 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

<span id="page-39-0"></span>[1] Standardization Template

<span id="page-40-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R22-11**

PDU Router functionality

<span id="page-40-2"></span>**A.1.1 Added Requirements in R22-11**

<span id="page-40-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-40-4"></span>**A.1.3 Deleted Requirements in R22-11**

<span id="page-40-5"></span>**A.1.4 Added Constraints in R22-11**

<span id="page-40-6"></span>**A.1.5 Changed Constraints in R22-11**

<span id="page-40-7"></span>**A.1.6 Deleted Constraints in R22-11**

**Number Heading**

[\[SRS\\_GTW\\_06130\]](#page-36-1)

none

none

none

none

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-40-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Added Requirements in R22-11**

41 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

The PDU Router provides an interface (API) for usage by Dds, to use the

<span id="page-41-0"></span>**A.2 Traceable item history of this document according to**

**AUTOSAR Release R23-11**

[\[SRS\\_GTW\\_06141\]](#page-29-1) L-SDU Router transparent routing

[\[SRS\\_GTW\\_06142\]](#page-30-0) L-SDU Router error handling for unknown PDU-ID

[\[SRS\\_GTW\\_06144\]](#page-37-0) L-SDU Router interface (API) for IEEE1722Tp

[\[SRS\\_GTW\\_06143\]](#page-30-1) L-SDU Router error handling for local reception or transmission

[\[SRS\\_GTW\\_06003\]](#page-16-0) Static [Routing Configuration](#page-9-1) shall be defined for gateways [\[SRS\\_GTW\\_06004\]](#page-16-1) The chronological order of different instances shall be preserved

**Table A.2: Added Requirements in R23-11**

**Table A.3: Changed Requirements in R23-11**

<span id="page-41-4"></span>**A.3 Traceable item history of this document according to**

42 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

[\[SRS\\_GTW\\_06145\]](#page-37-1) L-SDU Router interface (API) for bus and network interfaces [\[SRS\\_GTW\\_06146\]](#page-36-2) L-SDU Router resource usage shall be scalable to zero [\[SRS\\_GTW\\_06147\]](#page-29-2) L-SDU Router routing to more than one destination

<span id="page-41-1"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-41-2"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-41-3"></span>**A.2.3 Deleted Requirements in R23-11**

**AUTOSAR Release R24-11**

<span id="page-41-5"></span>**A.3.1 Added Requirements in R24-11**

**Number Heading**

none

none

**Number Heading**

<span id="page-42-0"></span>**A.3.2 Changed Requirements in R24-11**

<span id="page-42-1"></span>**A.3.3 Deleted Requirements in R24-11**

none

[\[SRS\\_GTW\\_06098\]](#page-19-0) Signal Gateway Error shall be handled with signal routing

[\[SRS\\_GTW\\_06105\]](#page-27-0) PDU Router error shall be provided in gateway case [\[SRS\\_GTW\\_06106\]](#page-27-1) PDU Router error shall be provided for FIFO handling [\[SRS\\_GTW\\_06142\]](#page-30-0) L-SDU Router error handling for unknown PDU-ID

[\[SRS\\_GTW\\_06099\]](#page-19-1) Signal Gateway Error shall be handled with signal group routing

[\[SRS\\_GTW\\_06143\]](#page-30-1) L-SDU Router error handling for local reception or transmission

[\[SRS\\_GTW\\_06104\]](#page-26-1) PDU Router error shall be provided for local reception or transmission

**Table A.4: Changed Requirements in R24-11**

43 of 43 Document ID 6: AUTOSAR\_CP\_RS\_Gateway

**Number Heading**