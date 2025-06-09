• Added support for Data Distribution

Service (DDS)

• No content changes

• No content changes

• No content changes

Final to published

• Editorial changes

• Editorial changes

• Editorial changes

Gateway

added

1 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

• Changed Document Status from

• FIFO shall be enabled for TP

• Support of multi-frame TP fanout

**Document Title** Requirements on Gateway

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-10-31 4.1.2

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

**Document Identification No** 6

• Multicast Semantics added

BSWAndRTE\_Features

• Added SRS\_PduR\_06120, SRS\_PduR\_06121, SRS\_PduR\_06122 • Legal disclaimer revised

• Document meta information

• "Advice for users" revised • "Revision Information" added

• FIFO for PduRouter added

• Signal router added

• Small layout adaptations made

• [\[1,](#page-30-0) TPS\_STDT\_0078]

• Traceability of

routing

Administration • Legal disclaimer revised

Administration • Legal disclaimer revised

Administration • Initial release

2 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

extended

extension

• Single Frame runtime optimization

• Added transparent non-TP PDU

• Added support of partial networking

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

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

[5 Requirements Tracing](#page-12-0) 13

[6 Requirements Specification](#page-13-0) 14

[7 References](#page-30-1) 31

4 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

[7.1 Deliverables of AUTOSAR](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.2 Related standards and norms](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . 31

[6.1 Functional Requirements](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.1.1 General Gateway](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.1.2 Signal Gateway](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.3 PDU Router](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [6.2 Non-Functional Requirements](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [6.2.1 Signal Gateway](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [6.2.2 PDU Router](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[4.1 PDU Router](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Signal Gateway](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Conventions used](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.2 Requirements structure](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

which is integral part of COM.

Scope of this document is the definition of the functional and non-functional requirements for the AUTOSAR PDU Router module and the AUTOSAR Signal Gateway

Other modules relevant for data communication in the AUTOSAR architecture, such as COM, DCM, driver and interface layers for CAN, LIN and FlexRay, and other modules

5 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

irrelevant for data communication, are not in the scope of this document.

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

6 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

• In requirements, the following specific semantics are used.

MUST be prepared to interoperate with another implementation, which does not

include the option (except, of course, for the feature the option provides.)

7 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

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

8 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

Gw Abbreviation of signal based gateway.

AUTOSAR glossary.

**Abbreviation/Acronym Description**

The following glossary defines acronyms and terms that are not defined by the

<span id="page-8-1"></span>Routing Configuration Configuration data that controls the operation of the PDU Router and Sig-

<span id="page-8-2"></span>Gatewaying-on-the-fly PDU Gateway capability; routing between two TP modules where for-

9 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

all data have been received.

nal Gateway. The configuration data defines the destination for each PDU of the PDU Router and each Signal of the signal gateway. The routing configuration should be encapsulated in a way that allows an update.

warding of data is started (when a specified threshold is reached) before

<span id="page-9-0"></span>**4 Functional overview**

PDU Router module

tiplexer.

architecture.

The AUTOSAR Gateway functionality consists of two parts:

nal Gateway, which is integral part of COM.

• Gateway functionality on PDU level (pdu-based gateway), provided by the

• Gateway functionality on signal level (signal-based gateway), provided by the Sig-

In addition to the gateway functionality on PDU level, the PDU Router also provides routing of PDUs up and down the communication stack, (e.g. between COM and communication interface modules (CAN, LIN, FlexRay), and similarly between DCM and transport protocol modules (CAN, LIN, FlexRay)) in addition connection to I-PDU mul-

[Figure](#page-10-0) [4.1](#page-10-0) shows an overview of the AUTOSAR communication architecture and the interaction of PDU Router and Signal Gateway with other components of the AUTOSAR

10 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

<span id="page-10-0"></span>**Figure 4.1: Interaction of gateway components with other modules of the AUTOSAR communication structure. Signal gateway is integral part of COM (only present if re-**

11 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

**quired).**

<span id="page-11-0"></span>**4.1 PDU Router**

DDS.

module.

<span id="page-11-1"></span>**4.2 Signal Gateway**

by a signal routing trigger.

mechanisms of COM.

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

12 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

• Signal routing trigger is generated by COM core functionality.

(down to zero size if e.g. no PDU level gateway functionality is needed).

[\[SRS\\_GTW\\_06123\]](#page-28-0)

[\[SRS\\_GTW\\_06120\]](#page-24-2)

[\[SRS\\_GTW\\_06002\]](#page-13-3) [\[SRS\\_GTW\\_06097\]](#page-13-4)

[\[SRS\\_GTW\\_06001\]](#page-13-5) [\[SRS\\_GTW\\_06003\]](#page-14-1) [\[SRS\\_GTW\\_06004\]](#page-14-2) [\[SRS\\_GTW\\_06055\]](#page-14-3) [\[SRS\\_GTW\\_06056\]](#page-15-0) [\[SRS\\_GTW\\_06061\]](#page-15-1) [\[SRS\\_GTW\\_06064\]](#page-24-3) [\[SRS\\_GTW\\_06077\]](#page-17-1) [\[SRS\\_GTW\\_06089\]](#page-25-1) [\[SRS\\_GTW\\_06098\]](#page-16-0) [\[SRS\\_GTW\\_06099\]](#page-16-1)

[\[SRS\\_GTW\\_06001\]](#page-13-5) [\[SRS\\_GTW\\_06003\]](#page-14-1) [\[SRS\\_GTW\\_06004\]](#page-14-2) [\[SRS\\_GTW\\_06012\]](#page-17-2) [\[SRS\\_GTW\\_06020\]](#page-25-2) [\[SRS\\_GTW\\_06026\]](#page-18-0) [\[SRS\\_GTW\\_06029\]](#page-18-1) [\[SRS\\_GTW\\_06030\]](#page-19-0) [\[SRS\\_GTW\\_06032\]](#page-20-0) [\[SRS\\_GTW\\_06049\]](#page-21-0) [\[SRS\\_GTW\\_06103\]](#page-21-1) [\[SRS\\_GTW\\_06104\]](#page-22-0) [\[SRS\\_GTW\\_06105\]](#page-23-0) [\[SRS\\_GTW\\_06106\]](#page-23-1) [\[SRS\\_GTW\\_06114\]](#page-26-0) [\[SRS\\_GTW\\_06115\]](#page-26-1) [\[SRS\\_GTW\\_06116\]](#page-26-2) [\[SRS\\_GTW\\_06117\]](#page-27-0) [\[SRS\\_GTW\\_06119\]](#page-23-2) [\[SRS\\_GTW\\_06120\]](#page-24-2) [\[SRS\\_GTW\\_06121\]](#page-27-1) [\[SRS\\_GTW\\_06122\]](#page-27-2) [\[SRS\\_GTW\\_06123\]](#page-28-0) [\[SRS\\_GTW\\_06124\]](#page-21-2) [\[SRS\\_GTW\\_06125\]](#page-19-1) [\[SRS\\_GTW\\_06126\]](#page-19-2) [\[SRS\\_GTW\\_06127\]](#page-20-1) [\[SRS\\_GTW\\_06130\]](#page-28-1)

[\[SRS\\_GTW\\_06049\]](#page-21-0) [\[SRS\\_GTW\\_06056\]](#page-15-0)

[\[SRS\\_GTW\\_06121\]](#page-27-1)

<span id="page-12-0"></span>**5 Requirements Tracing**

needs

gateway

gateway

**Feature Description Satisfied by**

express high level application communication

BSW data resolved after system start-up

<span id="page-12-7"></span>**[RS\_BRF\_01088]** AUTOSAR shall offer interfaces which allow to

<span id="page-12-5"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of configured

<span id="page-12-1"></span>**[RS\_BRF\_01576]** AUTOSAR communication shall support a signal

<span id="page-12-2"></span>**[RS\_BRF\_01584]** AUTOSAR communication shall support an IPDU

<span id="page-12-4"></span>**[RS\_BRF\_01632]** AUTOSAR communication shall support data

<span id="page-12-6"></span>**[RS\_BRF\_01728]** AUTOSAR communication shall support J1939 transport protocol

consistency of groups of signals

13 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

<span id="page-12-3"></span>**[RS\_BRF\_01152]** AUTOSAR shall support limited dynamic reconfiguration

<span id="page-13-0"></span>**6 Requirements Specification**

**tion table to be reconfigured is not in use** d

shall not be possible.

*Rationale:* Changes during normal operation are regarded as safety risk.

case of minimal routing changes.

*Use Case:* A PDU has to be routed to an additional path.

number shall be accessible. *Rationale:* Diagnostic device shall read the present configuration.

*Rationale:* Changes during normal operation are regarded as safety risk.

<span id="page-13-5"></span>**[SRS\_GTW\_06001] Gateway shall be only be reconfigured while the configura-**

<span id="page-13-3"></span>**[SRS\_GTW\_06002] The [Routing Configuration](#page-8-1) shall be updateable at post-build**

*Description:* The goal is to avoid re-compiling and re-loading of huge application binaries in

<span id="page-13-4"></span>**[SRS\_GTW\_06097] A [Routing Configuration](#page-8-1) shall be identified by an unique ID**

14 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

*Description:* <sup>A</sup> [Routing Configuration](#page-8-1) shall be identified by an unique ID number. This

Gateway can only be reconfigured while the configuration table to be reconfigured is not in use (e.g. during programming mode). Reconfiguration during normal operation (application running and configuration table is in use)

<span id="page-13-1"></span>**6.1 Functional Requirements**

<span id="page-13-2"></span>**6.1.1 General Gateway**

*Description:*

*Supporting Material:*

*Supporting Material:*

**number** d

*Supporting Material:*

c*[\(RS\\_BRF\\_01152\)](#page-12-3)*

*Use Case:* –

c*[\(RS\\_BRF\\_01152\)](#page-12-3)*

**time** d

*Use Case:* –

*Dependencies:* [\[SRS\\_GTW\\_06002\]](#page-13-3)

–

c*[\(RS\\_BRF\\_01576,](#page-12-1) [RS\\_BRF\\_01584\)](#page-12-2)*

*Dependencies:* [\[SRS\\_GTW\\_06001\]](#page-13-5)

*Dependencies:* [\[SRS\\_GTW\\_06002\]](#page-13-3)

–

–

<span id="page-14-1"></span>**[SRS\_GTW\_06003] Static [Routing Configuration](#page-8-1) shall be defined for gateways** d

*Description:* The gateway does not support dynamic [Routing Configuration.](#page-8-1) All routing paths

<span id="page-14-2"></span>**[SRS\_GTW\_06004] The chronological order of different instances shall be pre-**

equal PDUs or equal signals sent on different buses. *Rationale:* No reordering of PDU instances and signal instances shall take place.

This chapter contains the requirements of the signal gateway. The signal gateway is an integral part of COM and not a separate module. The APIs are specified in the COM

<span id="page-14-3"></span>**[SRS\_GTW\_06055] The signal gateway shall provide a mechanism to route indi-**

5

15 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

*Description:* The signal gateway shall provide a mechanism to route individual signals

*Rationale:* Reduction of complexity, realization of deterministic gateways.

*Use Case:* – *Dependencies:* –

–

c*[\(RS\\_BRF\\_01576,](#page-12-1) [RS\\_BRF\\_01584\)](#page-12-2)*

–

c*[\(RS\\_BRF\\_01576,](#page-12-1) [RS\\_BRF\\_01584\)](#page-12-2)*

actions.

**vidual signals between I-PDUs in a 1:n fashion** d

*Rationale:* Routing of AUTOSAR signals.

between I-PDUs in a 1:n fashion.

execute by an ECU.

*Supporting Material:*

**served** d

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

<span id="page-14-0"></span>**6.1.2 Signal Gateway**

SWS document.

are statically defined, and do not depend on the content of a PDU or signal.

The chronological order of different instances of the same PDU or of different instances of the same signal has to be preserved. The loss of some instances of a PDU or signal does not break this rule. The Gateway does not have to preserve the order of different PDUs or different signals on the same bus, or of

• The sequence of PDUs and signals may reflect the sequence of user

• The sequence of PDUs and signals reflects a sequence of commands to

4

source I-PDUs with few transmission signals).

*Description:* The gateway shall provide a mechanism to route signal groups. The routing

• Allow distribution of signal groups between buses.

*Description:* The functionality of the router is mapping of signals — not changing the

*Use Case:* Examples: No shift from an 8 bit signal to a 6 bit signal; no merging of two

signals into one signal. Such changes belongs to application SW.

5

16 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

has to be atomic to keep the data consistent.

cluster).

<span id="page-15-0"></span>**[SRS\_GTW\_06056] Signal Groups shall be routed** d

cluster).

<span id="page-15-1"></span>**[SRS\_GTW\_06061] Routers shall map only signals** d

*Rationale:* The signal gateway shall router only.

contents or types of signals.

• A received signal can be forwarded to different buses.

• A received signal can be forwarded to one bus and to RTE. • A TX signal from RTE can be forwarded to different buses.

• Combine signals of ECUs (e.g. error signals or display signals) to reduce the amount of received I-PDUs of an ECU (e.g. instrument panel

• Reduce the number of gateway sending I-PDUs (e.g. in case of multiple

• Adaptation of different payload length of the connected buses.

Routing of AUTOSAR signal groups. Individual signal information of a signal group needs to be kept consistent within the group during routing the signal

• Combine signal groups of ECUs (e.g. error signals or display signals) to reduce the amount of received PDUs of an ECU (e.g. instrument panel

• Reduce the number of sending-PDUs sent by gateway (e.g. in case of

multiple source PDUs with few transmission signal groups). • Adaptation of different payload length of the connected buses.

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-12-1)*

–

group.

–

c*[\(RS\\_BRF\\_01632,](#page-12-4) [RS\\_BRF\\_01576\)](#page-12-1)*

4

<span id="page-16-0"></span>**[SRS\_GTW\_06098] Signal Gateway Error shall be handled with signal routing** d

The Signal Gateway shall provide the following error handling for *Single signal*: 1. Receive signal request returns with "unknown signal ID" (configuration

2. Send signal request reports "unknown signal ID" (configuration error)

The Signal Gateway shall provide the following error handling for *Single Group*: 1. One of the receive signal requests returns with "unknown signal ID"

2. One of the send signal requests returns with "unknown signal ID"

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-12-1)*

*Supporting Material:*

**ing** d

c*[\(RS\\_BRF\\_01576\)](#page-12-1)*

c*[\(RS\\_BRF\\_01576\)](#page-12-1)*

–

*Dependencies:* [\[2,](#page-30-4) SRS BSW General]

–

error)

Handling: Report to DET.

Handling: Report to DET.

(configuration error) Handling: Report to DET.

(configuration error) Handling: Report to DET.

[\[2,](#page-30-4) SRS BSW General]

Development errors have to be reported to DET.

A configuration error is e.g. a signal ID which is out of range. *Rationale:* Signal gateway can only detect some configuration errors but no runtime errors. *Use Case:* It is impossible to forward a signal to be routed because of a configuration error.

17 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

Development errors have to be reported to DET.

A configuration error is e.g. a signal ID which is out of range. *Rationale:* Signal gateway can only detect some configuration errors but no runtime errors. *Use Case:* It is impossible to forward a signal to be routed because of a configuration error.

<span id="page-16-1"></span>**[SRS\_GTW\_06099] Signal Gateway Error shall be handled with signal group rout-**

<span id="page-17-1"></span>**[SRS\_GTW\_06077] Multiple signals of the same PDU shall be routed** d

the same ECU.

the gateway ECU.

signals of the related source PDU have been copied.

together only one instance of the target PDU is produced.

*Use Case:* Some signals of one received PDU have to be copied into one transmit PDU by

There are two approaches to fulfill this requirement:

be separated by other signals between.

<span id="page-17-2"></span>**[SRS\_GTW\_06012] PDU router shall route non-TP PDUs with transparency be-**

actual received length.

routed.

greater length, the PDU shall be cut.

PDU with a smaller or bigger length.

5

18 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

PDU router shall route PDUs without any payload or rate modifications between

• If the communication bus is able to handle PDU's which are bigger or smaller then statically configured, the PDU shall be routed with the

• If the communication bus or routing software is not able to handle a

• If the bus is not able to handle smaller length the PDU shall not be

• A local receiver of the PDU (e.g. COM) shall always be able to handle a

local communication interface layers and local upper software layers.

The transmission of the target PDU(s) has to be triggered if and only if all

Example: Two signals A and B are received by COM in the same source PDU. Both signals shall be routed to the same target bus using the Signal gateway. Both signals are configured to be transmitted on the target bus in the same PDU. Then it shall be avoided that each signal triggers the transmission of one instance of the same target PDU. It shall be ensured, that for both signals

To keep bandwidth usage small, it is necessary to put different signals (with the same periodicity) into one PDU. It is not reasonable to define a signal group for signals of different source applications, even if these applications are located at

1. Treat this requirement as an implementation requirement for COM. The consequence would be that access from RTE to COM would be

done using the blocking mechanism — even if not required! 2. Treat this requirement as a requirement for the configuration tool. The configuration tool can define a "local" signal group for the router. The COM of the gateway ECU will then use the mechanism which are used for signal groups. Keep in mind that according to actual COM SRS (see COM SRS glossary) a signal group must be continuous and cannot

*Description:*

*Rationale:*

*Supporting Material:*

c*[\(RS\\_BRF\\_01576\)](#page-12-1)*

<span id="page-17-0"></span>**6.1.3 PDU Router**

**tween layers** d

*Description:*

*Dependencies:* –

4

The payload is not modified in any way.

<span id="page-18-0"></span>**[SRS\_GTW\_06026] Data buffers for TP shall be provided on request** d

forwarding TP data on request.

*Rationale:* Save buffer memory and reduce latency of forwarding TP data.

**independent from the source to more than one destinations** d

FrTp, and it's own DCM. *Rationale:* Gateway ECU should support multicast.

*Use Case:* TesterPresent to maintain diagnostic on all ECUs.

and receiving TP data on request.

<span id="page-18-1"></span>**[SRS\_GTW\_06029] The PDU Router shall be able to support routing of TP PDUs**

5

19 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

vice versa.

This layer allows the construction of a PDU based router and handles the distribution of PDUs between the communication interface layers and COM.

• Direct routing of PDUs without modification from any bus to COM and

• Direct routing of PDUs without modification from one communication

• Use an old ECU (which send a smaller DLC) in a new network cluster.

interface bus to another communication interface bus.

• Use 2 new ECU's (have a larger DLC) with an old gateway.

• **In the gateway case**: The PDU router provides data buffers for

• **In the non-gateway case**: DCM provides data buffers for transmitting

Furthermore the PDU Router manages the [on-the-fly gatewaying](#page-8-2) of these data

• Diagnostic tester communicates with an ECU connected to a different

The PDU Router shall be able to support routing of TP PDUs independent from the source (bus interface or DCM) to more than one destinations, e.g.CanTp,

• Diagnostic tester communicates with the (this PDU Router) hosting ECU

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

–

buffers.

–

bus.

itself.

4

<span id="page-19-0"></span>**[SRS\_GTW\_06030] Routing of non-TP PDUs to more than one destination inde-**

<span id="page-19-1"></span>**[SRS\_GTW\_06125] Multicast implementation in PduR shall behave such that the source module does not need to know that there is more than one destination**

case when the cancellation is successful on all destinations.

<span id="page-19-2"></span>**[SRS\_GTW\_06126] Routing of non-TP PDUs from more than one source to one**

5

20 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

Routing of non-TP PDUs to more than one destination (e.g. multiple

communication buses, local COM) independent from the source (bus interface

Multicast implementation in PduR shall behave such that the source module does not need to know that there is more than one destination module

It suffices that a transmission is successful on one of the destinations for the

The PduR should implement the multicast transparently and robustly. If the source module needs individual feedback from all destination modules, it shall

Cancellation, however, is only successful if nothing has been sent, which is the

Routing of non-TP PDUs from more than one source to one destination using a FIFO shall be supported by the PDU Router. Incoming data from more than one source shall be buffered in a FIFO. The PduR shall forward the received data according to the chronological order. If the source modules need a feedback from the destination module, it shall use separate I-PDUs.

**pendent from the source shall be supported by the PDU Router** d

*Rationale:* Sending or routing of multicast non-TP PDUs.

or COM) shall be supported by the PDU Router.

*Use Case:* Broadcast, e.g. keyPosition: send out key information to all ECUs.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

**module configured** d

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

–

*Dependencies:* [\[SRS\\_GTW\\_06012\]](#page-17-2)

–

configured.

*Use Case:* Multicast transmissions.

–

whole operation to be successful.

*Dependencies:* [\[SRS\\_GTW\\_06029\]](#page-18-1), [\[SRS\\_GTW\\_06030\]](#page-19-0), [\[SRS\\_GTW\\_06119\]](#page-23-2)

**destination using a FIFO shall be supported by the PDU Router** d

use separate I-PDUs.

4

<span id="page-20-1"></span>**[SRS\_GTW\_06127] Routing of TP PDUs from more than one source to one desti-**

<span id="page-20-0"></span>**[SRS\_GTW\_06032] The non-TP transmit buffering strategy shall be configured**

value shall be forwarded to interface;

A PDU can also be configured to have no buffer.

*Rationale:* It can be necessary to handle a sequence of instances of the same PDU in a way, that no instance is lost and their order has to be preserved. 5

21 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

• **Buffer size**: number of buffers for each PDU can vary from 1 to n, if n >

• **Buffer Overwrite**: If buffer is full, the buffer shall be flushed and the new

• **TriggerTransmit in case of empty buffe**: If interface requests a value but PDU Router Buffer is empty the most recent value shall be provided, if there has been no transmission before, the most recent value shall be

The strategy shall be configured for each PDU to be routed by the PDU Router. Only teh youngest PDUs are transmitted (buffer size equals 1) or up to n received PDUs are to be processed and routed without any data leakage.

If the received PDU is bigger than the configured PDU length, the PDU Router shall cut the message and only the part of the message can be stored in the

Routing of TP PDUs from more than one source to one destination using a FIFO shall be supported by the PDU Router. Incoming data from more than one source shall be buffered in a FIFO. The PduR shall forward the received data according to the chronological order. If the source modules need a feedback from the destination module, it shall use separate I-PDUs.

*Rationale:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Use Case:* Fan-in of PDUs.

–

*Use Case:* Fan-in of PDUs.

–

*Dependencies:* [\[SRS\\_GTW\\_06030\]](#page-19-0), [\[SRS\\_GTW\\_06119\]](#page-23-2)

*Dependencies:* [\[SRS\\_GTW\\_06030\]](#page-19-0), [\[SRS\\_GTW\\_06119\]](#page-23-2)

**for each PDU to be routed by the PDU Router** d

buffer.

PDU buffering strategy elements:

1 Buffer is a FIFO;

the default value.

**nation using a FIFO shall be supported by the PDU Router** d

4

<span id="page-21-2"></span>**[SRS\_GTW\_06124] The TP transmit buffering strategy shall be configured for**

*Use Case:* OBD requests must adhere to strict timing constraints, which are easily broken

<span id="page-21-0"></span>**[SRS\_GTW\_06049] PDU buffer content shall be consistent during the time**

*Description:* In case the PDU Router stores PDUs in PDU buffers it shall be guaranteed that

16-byte-long variable, another task may not read the data.

<span id="page-21-1"></span>**[SRS\_GTW\_06103] PDU Router error shall be provided for unknown PDU-ID** d

PDU Router shall ignore the error and report to DET.

The PDU Router shall provide the following error handling:

5

22 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

*Use Case:* Avoidance of inconsistent data. Guarantee that during writing e.g. a

the stored data is kept consistent during the time needed to read this data.

In case a PDU Router is called with an unknown PDU-ID (out of range), the

which are dynamically allocated from a buffer pool.

TP PDUs shall be buffered depending on their size. Single frame PDUs shall be stored in dedicated buffers, while multi frame PDUs can be stored in buffers

Single frame PDUs, especially functional diagnostic requests and OBD requests, have a higher priority than multi frame PDUs. While a delay caused by dynamic buffer allocation is acceptable for large PDUs, it is not for OBD

• Usage of cycle counter information in normal PDUs. • Usage of other transport protocols (e.g. MCNet).

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Dependencies:* –

*Supporting Material:*

*Description:*

**needed to read this data** d

*Rationale:* Data consistency.

–

c*[\(RS\\_BRF\\_01632,](#page-12-4) [RS\\_BRF\\_01584\)](#page-12-2)*

*Rationale:* Handle development and runtime errors.

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

–

**each PDU to be routed by the PDU Router** d

requests.

–

by dynamic buffer allocation.

4

<span id="page-22-0"></span>**[SRS\_GTW\_06104] PDU Router error shall be provided for local reception or**

2. Receiving TP module reports an error

returned to DCM.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-30-4) SRS BSW General]

Handling: Return error to upper layer (DCM).

4. Transmission request to TP module returns with error

least one error indication is received from a TP module.

23 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

3. Receiving interface module reports an error Handling: Return error to upper layer (COM).

5. Transmitting TP module reports an error

The PDU Router shall provide the following error handling for local reception or

Handling: Return error to upper layer (COM). In case all transmit requests returned with error, then multicast error is returned to COM.

Handling: Return error to upper layer (DCM). In case all transmit requests returned with error, then multicast of a single-frame TP error is

Handling: Forward error indication to upper layer (DCM). In case of multicast transmission, an indication with error is forwarded to DCM if at

1. Transmission request to interface module returns with error

*Use Case:* Handle development and runtime errors.

[\[2,](#page-30-4) SRS BSW General]

transmission:

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

**transmission** d

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Supporting Material:*

*Supporting Material:*

<span id="page-23-0"></span>**[SRS\_GTW\_06105] PDU Router error shall be provided in gateway case** d

2. Transmitting interface reports an error

3. Receiving TP module reports an error

Handling: Do not continue TP reception. 5. Transmitting TP module reports an error

<span id="page-23-1"></span>**[SRS\_GTW\_06106] PDU Router error shall be provided for FIFO handling** d

Handling: Ignore that error.

the FIFO case.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-30-4) SRS BSW General]

PDU Router.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

[\[2,](#page-30-4) SRS BSW General]

<span id="page-23-2"></span>**[SRS\_GTW\_06119] Confirmation in case of multicast** d

Forwarding can be disabled by configuration.

problem if they are expecting transmit confirmation.

5

24 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

(when using the function call to lower layer)

The PDU Router shall provide the following error handling in gateway case:

Handling: Ignore that error in the non-FIFO case, send next element in

1. Transmission request to interface module returns with error

(in case of notification "asynchronous call" by lower layer)

4. Transmission request to TP module returns with error

Handling: Release TP buffer. Do not continue TP transmission.

Handling: Release TP buffer. Do not continue TP reception.

The PDU Router shall provide the following error handling for FIFO handling: PDU Router shall report a loss of a PDU instance to DEM if and only if it is configured to store this PDU instances in a FIFO (of size 2 or more) within the

In case of communication interface multicast transmission, the PDU Router shall forward the first transmit confirmation received from a lower layer.

Transparent behavior of PDU Router in view of the upper layer. Since the upper layer local module is not aware if it is a multicast or not, it may become a

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

4

<span id="page-24-2"></span>**[SRS\_GTW\_06120] A predefined set of PDUs shall be enabled and disabled if**

<span id="page-24-3"></span>**[SRS\_GTW\_06064] The signal gateway shall be scalable to zero size and zero**

This layer is important for some ECU structures, but in other ECUs, no additional overhead shall be introduced. To achieve this without any software implementation changing, the software (the signal gateway) shall be scalable.

*Description:* The signal gateway shall be scalable to zero size and zero resource usage

*Use Case:* It is required for ECUs with no gateway functionality (but the same software).

25 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

PDU-routing of a predefined set of PDUs can be enabled and disabled.

According to ISO 14229-1(Service \$28) it shall be possible to disable normal communication and at the same time keep a predefined set of PDUs active, including diagnostic communication. In that case a PDU Gateway is only

*Description:* It shall be possible to configure the PDU Gateway in such a way, that

allowed to transmit a predefined set of PDUs.

*Use Case:* Multicast communication interface transmission.

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Rationale:* –

*Dependencies:* –

<span id="page-24-1"></span>**6.2.1 Signal Gateway**

–

–

c*[\(RS\\_BRF\\_01136,](#page-12-5) [RS\\_BRF\\_01584\)](#page-12-2)*

<span id="page-24-0"></span>**6.2 Non-Functional Requirements**

**resource usage when signal routing is not required** d

when signal routing is not required.

*Supporting Material:*

**required** d

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-12-1)*

–

<span id="page-25-1"></span>**[SRS\_GTW\_06089] The timeout of a deadline monitored signal shall be ignored**

*Use Case:* In case of general signal routing, the ECU behind the gateway must be able to

If the PDU Router is used to route PDUs between two communication interface modules, without incorporation of COM, the minimum send interval for transmission on a

<span id="page-25-2"></span>**[SRS\_GTW\_06020] The PDU Router resource usage shall be scalable to zero in**

*Rationale:* This layer is necessary for some ECU structures, but in ECUs with no gateway functionality no additional overhead shall be introduced.

26 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

The PDU Router resource usage (memory and runtime) shall be scalable to zero in case no PDU gateway, no I-PDUM and no multicast functionality is

Timeout indication informs a receiver that the signals are not up-to-date because of a missing message (or a cleared update bit) on the source bus of the gateway. If the update bit is not handled during a timeout, it will remain cleared and the receiving node will inform the application with the help of

The timeout of a signal, which is deadline monitored and to be routed, shall be ignored by the Signal Gateway. Only the related transmit signals, which are to be deadline monitored, and which are not of types n-times or direct, shall be configured to have update bits. (Behaviour of COM: After transmission of a signal equipped with an update bit, the update bit will be cleared by COM

**by the Signal Gateway** d

automatically.)

deadline monitoring.

*Rationale:* Timeout indication of the source signal for receiver.

detect that a timeout occurred.

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01576\)](#page-12-1)*

<span id="page-25-0"></span>**6.2.2 PDU Router**

**case no PDU gateway** d

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

CAN target bus can not be guaranteed.

needed.

–

*Use Case:* It is required for ECUs with no gateway functionality.

<span id="page-26-0"></span>**[SRS\_GTW\_06114] The PDU Router provides an interface (API) for usage by**

<span id="page-26-1"></span>**[SRS\_GTW\_06115] The PDU Router provides an interface (API) for usage by**

<span id="page-26-2"></span>**[SRS\_GTW\_06116] The PDU Router provides an interface (API) for usage by Ip-**

The PDU Router provides an interface for usage by IpduM, to use the

• IpduM sends a non-TP PDU to be forwarded to a bus interface.

• IpduM notifies the reception of a received non-TP PDU.

27 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

The PDU Router provides an interface for usage by DCM, to use the PDU Router functionality. This API provides an interface for sending of TP

*Rationale:* An API is required, to use the functionality of the PDU Router. *Use Case:* COM sends a non TP-PDU to be forwarded to an bus interface.

*Rationale:* An API is required, to use the functionality of the PDU Router. *Use Case:* DCM sends a TP-PDU to be forwarded to a bus TP module.

The PDU Router provides an interface for usage by COM, to use the

PDU Router functionality. This API provides an interface for sending of non-TP

**COM, to use the PDU Router functionality** d

**DCM, to use the PDU Router functionality** d

PDUs.

–

**duM, to use the PDU Router functionality** d

PDU Router functionality.

This API provides an interface for: • Sending of non-TP PDUs

> • Reception Indication of non-TP PDUs • Transmit Confirmation for non-TP PDUs • TriggerTransmit call for non-TP PDUs

*Rationale:* An API is required, to use the functionality of the PDU Router.

PDUs.

–

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

–

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

<span id="page-27-0"></span>**[SRS\_GTW\_06117] The PDU Router provides an interface (API) for usage by bus**

• Reception Indication of non-TP or TP PDUs • Transmit Confirmation for non-TP or TP PDUs

• Request a TP receive buffer or TP transmit buffer

• TriggerTransmit call for non-TP PDUs

The PDU Router provided bus interfaces are:

*Rationale:* An API is required, to use the functionality of the PDU Router.

*Use Case:* • CAN-Interface notifies the reception of a received non-TP PDU.

*Description:* By configuration the PDU Router shall support J1939 TP or CAN TP

<span id="page-27-1"></span>**[SRS\_GTW\_06121] J1939 TP as an alternative to CAN TP (ISO 15765-2) shall be**

(ISO 15765-2) for the handling of long I-PDUs over CAN.

<span id="page-27-2"></span>**[SRS\_GTW\_06122] The PDU Router shall provide a method that enables COM**

*Description:* The PDU Router shall provide a method that enables COM layer to request

5

28 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

The PDU Router provides an interface for usage by bus interfaces, to use the

**interfaces, to use the PDU Router functionality** d

• CAN • FlexRay

• LIN

–

*Rationale:* Support of SAE 1939.

–

c*[\(RS\\_BRF\\_01728,](#page-12-6) [RS\\_BRF\\_01584\)](#page-12-2)*

**layer to request cancellation of I-PDU transmission** d

*Rationale:* Needed to free buffers in the FlexRay interface.

*Use Case:* Cancellation of an outdated I-PDU.

cancellation of I-PDU transmission.

PDU Router functionality.

This API provides an interface for:

*Description:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

*Use Case:* – *Dependencies:* –

*Dependencies:* –

*Supporting Material:*

**supported** d

*Supporting Material:*

4

<span id="page-28-0"></span>**[SRS\_GTW\_06123] The PDU Router shall provide an interface (API) for usage by bus network management, to use the PDU Router functionality for partial net-**

to use the PDU Router functionality for partial networking.

This API provides an interface for:

• CAN • FlexRay • UDP

• Reception Indication of NM PDUs • Transmit Confirmation for NM PDUs • TriggerTransmit call for NM PDUs

The PDU Router provided bus interfaces are:

*Rationale:* An API is required, to use the PDU Router for the partial networking

functionality in the connected Modules.

Network request information.

transmission of a NM PDU.

• Sending of non-TP PDUs

*Rationale:* An API is required, to use the functionality of the PDU Router.

• Reception Indication of non-TP PDUs • Transmit Confirmation for non-TP PDUs • TriggerTransmit call for non-TP PDUs

The PDU Router provides an interface for usage by bus network management,

• CAN/Flexray/UDP network management notify the change of the Partial

• CAN/Flexray/UDP network management confirm the successful

<span id="page-28-1"></span>**[SRS\_GTW\_06130]**{DRAFT}**The PDU Router provides an interface (API) for usage**

5

29 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

The PDU Router provides an interface for usage by Dds, to use the PDU Router functionality. This API provides an interface for:

• CAN/Flexray/UDP network management request for NM User Data.

*Supporting Material:*

**working** d

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

–

c*[\(RS\\_BRF\\_01088,](#page-12-7) [RS\\_BRF\\_01584\)](#page-12-2)*

**by Dds, to use the PDU Router functionality** d

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

–

4

30 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

• **Dds** a non-TP PDU to be forwarded to a bus interface.

• **Dds** sends a non-TP PDU to be forwarded to a bus interface.

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_BRF\\_01584\)](#page-12-2)*

–

<span id="page-30-1"></span>**7 References**

<span id="page-30-2"></span>**7.1 Deliverables of AUTOSAR**

AUTOSAR\_SRS\_BSWGeneral

<span id="page-30-3"></span>**7.2 Related standards and norms**

AUTOSAR\_TPS\_StandardizationTemplate

ISO transport protocol specification http://www.iso.org

31 of 31 Document ID 6: AUTOSAR\_SRS\_Gateway

<span id="page-30-4"></span>[2] General Requirements on Basic Software Modules

<span id="page-30-0"></span>[1] Standardization Template