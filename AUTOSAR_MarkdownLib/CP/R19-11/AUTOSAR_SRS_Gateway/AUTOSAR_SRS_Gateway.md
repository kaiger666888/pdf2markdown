1 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on Gateway

No content changes

Final to published

Editorial changes

Editorial changes

Gateway

added

Editorial changes

Traceability of

routing

extension

Multicast Semantics added

TPS\_STDT\_0078 formatting

BSWAndRTE\_Features

 Added SRS\_PduR\_06120, SRS\_PduR\_06121, SRS\_PduR\_06122 Legal disclaimer revised

Single Frame runtime optimization

Added transparent non-TP PDU

Added support of partial networking

Changed Document Status from

FIFO shall be enabled for TP

Support of multi-frame TP fanout

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 6

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

Legal disclaimer revised

extended

Document meta information

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

FIFO for PDURRouter added

signal router added

Initial release

Small layout adaptations made

2 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

5 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Scope of this document**

Gateway which is integral part of COM.

Scope of this document is the definition of the functional and non-functional requirements for the AUTOSAR PDU Router module and the AUTOSAR Signal

Other modules relevant for data communication in the AUTOSAR architecture, such as COM, DCM, driver and interface layers for CAN, LIN and FlexRay, and other modules irrelevant for data communication, are not in the scope of this document.

6 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

All requirements tables comply with the template TPS\_StdT\_00077.

<span id="page-5-0"></span>**2 How to read this document**

specified in [TPS\_STDT\_00078].

<span id="page-5-1"></span>**2.1 Conventions used**

specification.

of the specification.

choosing a different course.

feature the option provides.)

any behavior described with this label.

unique ID rather than chapter or page numbers!

In requirements, the following specific semantics are used

which they are used modifies the force of these words.

Each requirement has its unique identifier starting with the prefix "BSW" (for "Basic Software"). For any review annotations, remarks or questions, please refer to this

The representation of requirements in AUTOSAR documents follows the table

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted . Note that the requirement level of the document in

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word, or the terms "REQUIRED" or "SHALL", mean that the

MUST NOT: This phrase, or the phrase "SHALL NOT", means that the

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

definition is an absolute requirement of the specification.

definition is an absolute prohibition of the specification.

7 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

Each module specific chapter contains a short functional description of the Basic Software Module. Requirements of the same kind within each chapter are grouped

- Configuration (which elements of the module need to be configurable)

- Output for other WPs (e.g. Description Templates, Tooling,...)

<span id="page-6-0"></span>**2.2 Requirements structure**

Functional Requirements:

Non-Functional Requirements:

- Timing Requirements - Resource Usage

- Initialization

- ...

- ...

- Usability

- Normal Operation - Shutdown Operation - Fault Operation

under the following headlines (where applicable):

8 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Acronyms and abbrevations**

Gw abbreviation of signal based gateway

AUTOSAR glossary.

Routing Configuration

*Acronym: Description:*

The following glossary defines acronyms and terms that are not defined by the

PDURouter and each Signal of the signal gateway.

Configuration data that controls the operation of the PDU Router and Signal Gateway. The configuration data defines the destination for each PDU of the

The routing configuration should be encapsulated in a way that allows an update.

9 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Functional Overview**

PDU Router module

LIN, FlexRay)),

AUTOSAR architecture.

The AUTOSAR Gateway functionality consists of two parts:

Signal Gateway, which is integral part of COM.

between TP modules (for CAN, LIN, and FlexRay),

between communication interface layers,

connection to I-PDU multiplexer.

Gateway functionality on PDU level (frame-based gateway), provided by the

Gateway functionality on signal level (signal-based gateway), provided by the

 routing of PDUs up and down the communication stack (between COM and interfaces (CAN, LIN, FlexRay), and between DCM and TP modules (CAN,

In addition to the gateway functionality on PDU level, the PDU Router also provides:

[Figure 1](#page-9-1) shows an overview of the AUTOSAR communication architecture and the interaction of PDU Router and Signal Gateway with other components of the

NM Data

Generic NM

Generic NM Generic NM

Communi cation Manager

NM Module

NM Module NM Module

(incl. LIN TP)

10 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

<span id="page-9-1"></span>**Figure 1: Interaction of gateway components with other modules of the AUTOSAR communication structure. Signal gateway is integral part of COM (only present if required).**

Communication HW Abstraction FlexRay Interface CAN Interface LIN Interface

N-PDU

Communication Drivers

FlexRay Driver CAN Driver LIN Low Level Driver

L-PDU L-PDU L-PDU

PDU Router

I-PDU

Í-PDU I-PDU I-PDU

CAN TP

I-PDU

DCM Diagnostic Communication Manager

**RTE**

Signal s

I-PDU

o communication interface layers, upper service layers and IPDUM,

<span id="page-9-0"></span>**4.1 PDU Router**

Signal based Gateway

IPDUM

N-PDU

FlexRay TP

I-PDU

I-PDU

Signals / COM signal group

Provides transport of PDUs between

o different TP modules.

initiated by a PDU routing trigger.

o TP modules and upper service layers, o different communication interface layers,

11 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

 PDU routing trigger may be generated by the CAN, LIN, or FlexRay interfaces, the corresponding TP modules, the service layers COM and DCM or IPDUM.

Size of the routing layer is ECU specific, and statically configurable (down to

 Provides TP routing on-the-fly. This means that transfer of TP data is started before full TP data is buffered. The gateway therefore provides a buffer to the receiving TP module which is smaller than the overall data length. When this buffer is filled, the gateway starts transmitting these data on the destination bus. In parallel, the receiving TP module get another buffer. Then data are received on the receiving TP module and in parallel transmitted by the

Provides mapping of signals or groups of signals (Complex Data Types),

Signal Gateway uses packing/unpacking mechanisms and timeout handling

zero size if e.g. no PDU level gateway functionality is needed)

Signal routing trigger is generated by COM core functionality.

transmitting TP module.

mechanisms of COM.

initiated by a signal routing trigger.

<span id="page-10-0"></span>**4.2 Signal Gateway**

12 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Requirements Tracing**

RS\_BRF\_01088 AUTOSAR shall offer

RS\_BRF\_01136 AUTOSAR shall support

RS\_BRF\_01152 AUTOSAR shall support

gateway

gateway

RS\_BRF\_01576 AUTOSAR

RS\_BRF\_01584 AUTOSAR

RS\_BRF\_01632 AUTOSAR

RS\_BRF\_01728 AUTOSAR

interfaces which allow to express high level application

communication needs

variants of configured BSW data resolved after

system start-up

limited dynamic reconfiguration

communication shall support a signal

communication shall support an IPDU

communication shall

communication shall support J1939 transport

standardized diagnostic services for external

consistency of groups of

support data

signals

protocol

shall provide

RS\_BRF\_02144 AUTOSAR diagnostic

testers

**Requirement Description Satisfied by**

SRS\_PduR\_06123

SRS\_PduR\_06120

SRS\_PduR\_06099

SRS\_PduR\_06125

SRS\_PduR\_06121

SRS\_PduR\_06115

SRS\_PduR\_06002, SRS\_PduR\_06097

SRS\_PduR\_06001, SRS\_PduR\_06003, SRS\_PduR\_06004, SRS\_PduR\_06055, SRS\_PduR\_06056, SRS\_PduR\_06061, SRS\_PduR\_06064, SRS\_PduR\_06077, SRS\_PduR\_06089, SRS\_PduR\_06098,

SRS\_PduR\_06001, SRS\_PduR\_06003, SRS\_PduR\_06004, SRS\_PduR\_06012, SRS\_PduR\_06020, SRS\_PduR\_06026, SRS\_PduR\_06029, SRS\_PduR\_06030, SRS\_PduR\_06032, SRS\_PduR\_06049, SRS\_PduR\_06103, SRS\_PduR\_06104, SRS\_PduR\_06105, SRS\_PduR\_06106, SRS\_PduR\_06114, SRS\_PduR\_06115, SRS\_PduR\_06116, SRS\_PduR\_06117, SRS\_PduR\_06119, SRS\_PduR\_06120, SRS\_PduR\_06121, SRS\_PduR\_06122, SRS\_PduR\_06123, SRS\_PduR\_06124,

SRS\_PduR\_06049, SRS\_PduR\_06056

13 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

*Description:* The gateway does not support dynamic routing rules. All routing paths are

**6.1.1.4 [SRS\_PduR\_06003] Static Routing Rules shall be defined for gateways**

<span id="page-12-1"></span><span id="page-12-0"></span>**6 Requirement Specification**

**6.1.1.1 [SRS\_PduR\_06001] Gateway shall be only be reconfigured while the** 

*Description:* Gateway can only be reconfigured while the configuration table to be

**6.1.1.2 [SRS\_PduR\_06002] The routing configuration shall be updateable at** 

*Rationale:* The goal is to avoid re-compiling and re-loading of huge application binaries

**6.1.1.3 [SRS\_PduR\_06097] A configuration shall be identified by an unique ID** 

*Description:* A configuration shall be identified by an unique ID number. This number

*Description:* The routing configuration shall be updateable at post-build time.

in case of minimal routing changes.

*Use Case:* A PDU has to be routed to an additional path.

shall be accessible. *Rationale:* Diagnostic device shall read the present configuration.

reconfigured is not in use (e.g. during programming mode). Reconfiguration during normal operation (application running and configuration table is in

**configuration table to be reconfigured is not in use**

use) shall not be possible.

*Rationale:* Changes during normal operation are regarded as safety risk.

<span id="page-12-2"></span>**6.1 Functional Requirements**

**6.1.1 General Gateway**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Dependencies:* SRS\_PduR\_06002

*Dependencies:* SRS\_PduR\_06001

*Dependencies:* SRS\_PduR\_06002

⌋(RS\_BRF\_01576, RS\_BRF\_01584)

**post-build time**

*Type:* Valid

*Supporting Material:* --

**number**

*Type:* Valid

*Use Case:* --

*Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01152)

⌋(RS\_BRF\_01152)

⌈

⌈

⌈

⌈

statically defined, and do not depend on the content of a PDU or signal.

different instances of the same signal has to be preserved. The loss of some instances of a PDU or signal does not break this rule. The Gateway does not have to preserve the order of different PDUs or different signals on the same

The sequence of PDUs and signals reflects a sequence of commands to

bus, or of equal PDUs or equal signals sent on different busses.

*Rationale:* Reduction of complexity, realization of deterministic gateways.

**6.1.1.5 [SRS\_PduR\_06004] The Chronological Order of different instances** 

*Description:* The chronological order of different instances of the same PDU or of

*Rationale:* No reordering of PDU instances and signal instances shall take place. *Use Case:* The sequence of PDUs and signals may reflect the sequence of user

This chapter contains the requirements of the signal gateway. The signal gateway is integral part of COM and no separate module. The APIs are specified in the COM

**6.1.2.1 [SRS\_PduR\_06055] The signal gateway shall provide a mechanism to** 

*Description:* The signal gateway shall provide a mechanism to route individual signals

 A received signal can be forwarded to one bus and to RTE. A TX signal from RTE can be forwarded to different busses.

Adaptation of different payload length of the connected busses.

 Combine signals of ECUs (e.g. error signals or display signals) to reduce the amount of received I-PDUs of an ECU (e.g. instrument panel

Reduce the number of gateway sending I-PDUs (e.g. in case of multiple

**route individual signals between I-PDUs in a 1:n fashion**

between I-PDUs in a 1:n fashion.

*Use Case:* A received signal can be forwarded to different busses.

actions.

execute by an ECU

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌈

⌋( RS\_BRF\_01576,RS\_BRF\_01584)

**shall be preserved**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

<span id="page-13-0"></span>**6.1.2 Signal Gateway**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01576)

*Rationale:* Routing of AUTOSAR signals.

cluster).

SWS document.

⌈

⌋( RS\_BRF\_01576, RS\_BRF\_01584)

14 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

source I-PDUs with few transmission signals).

15 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

Development errors have to be reported to DET.

*Rationale:* Signal gateway can only detect some configuration errors but no runtime

*Use Case:* It is impossible to forward a signal to be routed because of a configuration

A configuration error is e.g. a signal ID which is out of range.

**6.1.2.2 [SRS\_PduR\_06056] Signal Groups shall be routed**

*Use Case:* Allow distribution of signal groups between busses.

*Rationale:* Routing of AUTOSAR signal groups.

cluster).

**6.1.2.3 [SRS\_PduR\_06061] Routers shall map only signals**

*Rationale:* The signal gateway shall be router only.

Single signal:

error)

errors.

error.

contents or types of signals.

*Description:* The gateway shall provide a mechanism to route signal groups. The routing has to be atomic to keep the data consistent.

within the group during routing the signal group.

*Description:* The functionality of the router is mapping of signals – not changing the

*Use Case:* Examples: No shift from an 8 bit signal to a 6 bit signal; no merging of two

**6.1.2.4 [SRS\_PduR\_06098] Signal Gateway Error shall be handled with signal** 

*Description:* The Signal Gateway shall provide the following error handling:

Handling: report to DET

Handling: report to DET

Individual signal information of a signal group needs to be kept consistent

 combine signal groups of ECUs (e.g. error signals or display signals) to reduce the amount of received PDUs of an ECU (e.g. instrument panel

Reduce the number of sending-PDUs sent by gateway (e.g. in case of

multiple source PDUs with few transmission signal groups). Adaptation of different payload length of the connected busses.

signals into one signal. Such changes belongs to application SW.

1) Receive signal request returns with "unknown signal ID" (configuration

2) Send signal request reports "unknown signal ID" (configuration error)

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**routing**

*Type:* Valid

*Dependencies:* --

⌋(RS\_BRF\_01576)

⌋( RS\_BRF\_01632, RS\_BRF\_01576)

16 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

*Supporting Material:* DOC\_GENERAL\_SRS

**6.1.2.5 [SRS\_PduR\_06099] Signal Gateway Error shall be handled with signal** 

Development errors have to be reported to DET.

*Rationale:* Signal gateway can only detect some configuration errors but no runtime

*Use Case:* It is impossible to forward a signal to be routed because of a configuration

**6.1.2.6 [SRS\_PduR\_06077] Multiple signals of the same PDU shall be routed**

*Description:* The transmission of the target PDU(s) has to be triggered if and only if all signals of the related source PDU have been copied.

*Rationale:* To keep bandwidth usage small, it is necessary to stuff different signals (with

*Use Case:* Some signals of one received PDU have to be copied into one transmit PDU

are located at the same ECU.

by the gateway ECU.

*Supporting Material:* There are two approaches to fulfill this requirement:

Example: Two signals A and B are received by COM in the same source PDU. Both signals shall be routed to the same target bus using the Signal gateway. Both signals are configured to be transmitted on the target bus in the same PDU. Then it shall be avoided that each signal triggers the transmission of one instance of the same target PDU. It shall be ensured, that for both signals together only one instance of the target PDU is

the same periodicity) into one PDU. It is not reasonable to define a signal group for signals of different source applications, even if these applications

1) Treat this requirement as an implementation requirement for COM. The consequence would be that access from RTE to COM would be

The configuration tool can define a "local" signal group for the router. The COM of the gateway ECU will then use the mechanism which are used for signal groups. Keep in mind that according to actual COM SRS (see COM SRS glossary of COM SRS V1.4.0) a signal

done using the blocking mechanism – even if not required! 2) Treat this requirement as a requirement for the configuration tool.

(configuration error) Handling: report to DET

(configuration error) Handling: report to DET

errors.

error.

produced.

*Supporting Material:* DOC\_GENERAL\_SRS

1) One of the receive signal requests returns with "unknown signal ID"

2) One of the send signal requests returns with "unknown signal ID"

A configuration error is e.g. a signal ID which is out of range.

⌋( RS\_BRF\_01576)

⌈

⌈

**group routing**

*Description:* Signal Group:

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01576)

group must be continuous and cannot be separated by other signals

between.

**6.1.3.1 [SRS\_PduR\_06012] PDU router shall route non-TP PDUs with** 

*Description:* PDU router shall route PDUs without any payload or rate modifications

*Rationale:* This layer allows the construction of a PDU based gateway and handles the

The payload is not modified in any way. *Use Case:* Direct routing of PDUs without modification from any bus to COM and

**6.1.3.2 [SRS\_PduR\_06026] Data buffers for TP shall be provided on request**

*Description:* In the gateway case: The PDU router provides data buffers for forwarding TP

between local communication interface layers and local upper software

If the communication bus is able to handle PDU's which are bigger or smaller then statically configured, the PDU shall be routed with the actual received length. If the communication bus or routing software is not able to handle a greater length, the PDU shall be cut. If the bus is not able to handle smaller length the PDU shall not be routed. A local receiver of the PDU (e.g. COM) shall always be able to handle a PDU with a smaller or bigger length..

distribution of PDUs between the communication interface layers and COM.

 Direct routing of PDUs without modification from one bus to another bus Use an old ECU (which send a smaller DLC) in a new network cluster

In the non gateway case: DCM provides data buffers for transmitting and

Furthermore the PDU router manages the on the fly routing of these data buffers from TP modules to DCM or TP modules and from DCM to TP

Diagnostic tester communicates with the (this PDU router) hosting ECU

Use 2 new ECU's (have a larger DLC) with an old gateway

**transparency between layers**

layers.

vice versa

data on request.

modules.

bus.

itself.

receiving TP data on request.

*Rationale:* Save buffer memory and reduce latency of forwarding TP data.

⌋( RS\_BRF\_01576)

<span id="page-16-0"></span>**6.1.3 PDU Router**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01584)

⌈

⌈

17 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

*Use Case:* Diagnostic tester communicates with an ECU connected to a different

18 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

**6.1.3.3 [SRS\_PduR\_06029] The PDU Router shall be able to support routing of TP PDUs independent from the source to more than one destinations**

*Description:* The PDU Router shall be able to support routing of TP PDUs independent

CanTp, FrTp, and it's own DCM.

**6.1.3.4 [SRS\_PduR\_06030] Routing of non TP PDUs to more than one** 

*Description:* Routing of non TP PDUs to more than one destination (e.g. multiple

*Use Case:* Broadcast, e.g. keyPosition: send out key information to all ECUs.

**6.1.3.5 [SRS\_PduR\_06125] Multicast implementation in PduR shall behave** 

**destination independent from the source shall be supported by the PDU** 

interface or COM) shall be supported by the PDU Router.

**such that the source module does not need to know that there is more** 

*Description:* Multicast implementation in PduR shall behave such that the source module

cancellation is successful on all destinations. *Rationale:* The PduR should implement the multicast transparently and robustly. If the

shall use separate I-PDUs.

*Dependencies:* SRS\_PduR\_06029, SRS\_PduR\_06030, SRS\_PduR\_06119

communication buses, local COM) independent from the source (bus

does not need to know that there is more than one destination module configured. It suffices that a transmission is successful on one of the

destinations for the whole operation to be successful. Cancellation, however, is only successful if nothing has been sent, which is the case when the

source module needs individual feedback from all destination modules, it

*Rationale:* Gateway ECU should support multicast.

*Rationale:* Sending or routing of multicast PDUs.

**than one destination module configured**

*Dependencies:* [SRS\_PduR\_06012]

*Use Case:* Multicast transmissions

*Use Case:* TesterPresent to maintain diagnostic on all ECUs.

from the source (bus interface or DCM) to more than one destinations, e.g.

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**Router**

*Type:* Valid

*Supporting Material:* --

*Type:* Valid

*Supporting Material:* --

⌋( RS\_BRF\_01584)

⌋( RS\_BRF\_01584)

⌋( RS\_BRF\_01584)

⌈

⌈

⌈

19 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

- **TriggerTransmit in case of Empty Buffer**

**6.1.3.6 [SRS\_PduR\_06126] Routing of non TP PDUs from more than one** 

*Description:* Routing of non TP PDUs from more than one source to one destination

**6.1.3.7 [SRS\_PduR\_06127] Routing of TP PDUs from more than one source to one destination using a FIFO shall be supported by the PDU Router**

*Description:* Routing of TP PDUs from more than one source to one destination using a

**6.1.3.8 [SRS\_PduR\_06032] The non-TP transmit buffering strategy shall be configured for each PDU to be routed by the PDU Router**

> 1 Buffer is a FIFO - **Buffer Overwrite**:

> > forwarded to interface.

**source to one destination using a FIFO shall be supported by the PDU** 

using a FIFO shall be supported by the PDU Router. Incoming data from more than one source shall be buffered in a FIFO. The PduR shall forward the received data according to the chronological order. If the source modules need a feedback from the destination module, it shall use separate I-PDUs.

FIFO shall be supported by the PDU Router. Incoming data from more than one source shall be buffered in a FIFO. The PduR shall forward the received data according to the chronological order. If the source modules need a feedback from the destination module, it shall use separate I-PDUs.

- **Buffer size**: number of buffers for each PDU can vary from 1 to n, if n >

- If buffer is full, the buffer shall be flushed and the new value shall be

- If interface requests a value but PduRouter Buffer is empty the most recent value shall be provided, if there has been no transmission

The strategy shall be configured for each PDU to be routed by the PDU

before, the most recent value shall be the default value

⌋( RS\_BRF\_01584)

**Router**

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

*Rationale:* --

*Supporting Material:* --

*Type:* Valid

*Use Case:* fan-in of the PduR

*Use Case:* fan-in of the PduR

*Dependencies:* SRS\_PduR\_06030, SRS\_PduR\_06119

*Dependencies:* SRS\_PduR\_06030, SRS\_PduR\_06119

*Description:* PDU buffering strategy elements:

⌈

⌋()

⌈

⌋()

⌈

Only youngest PDUs are transmitted (buffer size equals 1) or up to n received PDUs are to be processed and routed without any data leakage.

PduRouter shall cut the message and only the part of the message can be

If the received PDU is bigger than the configured PDU length, the

way, that no instance is lost and their order has to be preserved.

be stored in dedicated buffers, while multi frame PDUs can be stored in

requests, have a higher priority than multi frame PDUs. While a delay

caused by dynamic buffer allocation is acceptable for large PDUs, it is not for

that the stored data is kept consistent during the time needed to read this

A PDU can also be configured to have no buffer.

*Rationale:* It can be necessary to handle a sequence of instances of the same PDU in a

Usage of other transport protocols (e.g. MCNet)

*Description:* TP PDUs shall be buffered depending on their size. Single frame PDUs shall

*Rationale:* Single frame PDUs, especially functional diagnostic requests and OBD

*Use Case:* OBD requests must adhere to strict timing constraints, which are easily broken by dynamic buffer allocation.

**6.1.3.10 [SRS\_PduR\_06049] PDU Buffer Content shall be consistent during** 

*Description:* In case the PDU Router stores PDUs in PDU buffers it shall be guaranteed

*Use Case:* Avoidance of inconsistent data. Guarantee that during writing e.g. a 16byte variable, another task may not read the data.

buffers which are dynamically allocated from a buffer pool.

20 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

**6.1.3.11 [SRS\_PduR\_06103] PDU Router Error shall be provided for** 

Router.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Rationale:* Data consistency

⌋( RS\_BRF\_01632,RS\_BRF\_01584)

**unknown PDU-ID**

⌋( RS\_BRF\_01584)

⌋( RS\_BRF\_01584)

⌈

⌈

⌈

stored in the buffer..

*Use Case:* Usage of cycle counter information in normal PDUs

OBD requests.

**the time needed to read this data.**

data.

**6.1.3.9 [SRS\_PduR\_06124] The TP transmit buffering strategy shall be configured for each PDU to be routed by the PDU Router**

21 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

3) Receiving TP module reports an ERROR

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

**gateway case** 

*Type:* Valid

⌋( RS\_BRF\_01584)

⌈

⌋( RS\_BRF\_01584)

⌈

*Description:* The PDU Router shall provide the following error handling:

*Description:* The PDU Router shall provide the following error handling:

Local reception or transmission:

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

with ERROR.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

*Supporting Material:* DOC\_GENERAL\_SRS

*Supporting Material:* DOC\_GENERAL\_SRS

**reception or transmission**

In case a PDU Router is called with an unknown PDU-ID (out of range), the

1) Transmission request to interface module returns with ERROR Handling: Return ERROR to upper layer (COM). In case of multicast ERROR is returned to COM if all transmit requests returned with ERROR.

4) Transmission request to TP module returns with ERROR

Handling: Return ERROR to upper layer (DCM). In case of multicast of single-frame TP ERROR is returned to DCM if all transmit requests returned

Handling: Forward ERROR indication to upper layer (DCM). In case of multicast an indication with ERROR is forwarded to DCM if at least one

1) Transmission request to interface module returns with ERROR (when

2) Transmitting interface reports an ERROR (in case of notification

Handling: Ignore that error in the non-FIFO case, send next element in the

PDU Router shall ignore the error and report to DET.

**6.1.3.12 [SRS\_PduR\_06104] PDU Router Error shall be provided for local** 

2) Receiving TP module reports an ERROR Handling: Return ERROR to upper layer (DCM) 3) receiving interface module reports an ERROR Handling: Return ERROR to upper layer (COM)

5) Transmitting TP module reports an ERROR

ERROR indication is received from a TP module.

**6.1.3.13 [SRS\_PduR\_06105] PDU Router Error shall be provided in** 

*Description:* The PDU Router shall provide the following error handling:

using the function call to lower layer)

"asynchronous call" by lower layer)

Handling: Ignore that error

Gateway case:

FIFO case.

Handling: Release TP buffer. Do not continue TP transmission. 4) Transmission request to TP module returns with ERROR

Handling: Release TP buffer. Do not continue TP reception.

PDU Router shall report a loss of a PDU instance to DEM if and only if it is configured to store this PDU instances in a FIFO (of size 2 or more) within

shall forward the first transmit confirmation received from a lower layer.

upper layer local module is not aware if it is a multicast or not, it may become a problem if they are expecting transmit confirmation.

routing of a predefined set of PDUs can be enabled and disabled.

communication and at the same time keep a predefined set of PDUs active,

Handling: Do not continue TP reception. 5) Transmitting TP module reports an ERROR

**6.1.3.14 [SRS\_PduR\_06106] PDU Router Error shall be provided for FIFO**

*Description:* The PDU Router shall provide the following error handling:

**6.1.3.15 [SRS\_PduR\_06119] Confirmation in case of multicast**

*Use Case:* Multicast communication interface transmission.

*Description:* In case of communication interface multicast transmission, the PDURouter

Forwarding can be disabled by configuration. *Rationale:* Transperant behavior of PDURouter in view of the upper layer. Since the

**6.1.3.16 [SRS\_PduR\_06120] A predefined set of PDUs shall be enabled** 

FIFO handling:

the PDU Router. *Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

*Rationale:* Handle development and runtime errors. *Use Case:* Handle development and runtime errors.

*Supporting Material:* DOC\_GENERAL\_SRS

*Dependencies:* SRS\_PduR\_06032 *Supporting Material:* DOC\_GENERAL\_SRS

**and disabled if required**

*Dependencies:* --

**handling**

*Type:* Valid

⌋( RS\_BRF\_01584)

⌋( RS\_BRF\_01584)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_01584)

⌈

⌈

⌈

*Rationale:*

22 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

including diagnostic communication.

*Description:* It shall be possible to configure the PDU-gateway in such a way, that PDU-

*Use Case:* According to ISO 14229-1(Service \$28) it shall be possible to disable normal

In that case a PDU-gateway is only allowed to transmit a predefined set of

**6.2.1.1 [SRS\_PduR\_06064] The signal gateway shall be scalable to zero size and zero resource usage when signal routing is not required**

*Description:* The signal gateway shall be scalable to zero size and zero resource usage

*Use Case:* Is required for ECUs with no gateway functionality (but the same software).

**6.2.1.2 [SRS\_PduR\_06089] The timeout of a deadline monitored signal shall be** 

*Description:* The timeout of a signal, which is deadline monitored and to be routed, shall

*Use Case:* In case of general signal routing, the ECU behind the gateway must be able

*Supporting Material:* Timeout indication informs a receiver that the signals are not up-to-date

be ignored by the SigG.

*Rationale:* Timeout indication of the source signal for receiver.

deadline monitoring.

on a CAN target bus can not be guaranteed.

to detect that a timeout occurred.

additional overhead shall be introduced. To achieve this without any software implementation changing, the software (the signal gateway) shall

Only the related transmit signals, which are to be deadline monitored, and which are not of types n-times or direct, shall be configured to have update bits. (Behaviour of COM: After transmission of a signal equipped with an

because of a missing message (or a cleared update bit) on the source bus of the gateway. If the update bit is not handled during a timeout, it will remain cleared and the receiving node will inform the application with the help of

update bit, the update bit will be cleared by COM automatically.)

*Rationale:* This layer is important for some ECU structures, but in other ECUs, no

when signal routing is not required.

be scalable.

PDUs.

*Dependencies:* -- *Supporting Material:* --

<span id="page-22-1"></span>**6.2.1 Signal Gateway**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋( RS\_BRF\_01576)

<span id="page-22-2"></span>**6.2.2 PDU Router**

**ignored by the SigG**

⌋( RS\_BRF\_01576)

⌈

⌈

<span id="page-22-0"></span>⌋(RS\_BRF\_01136,RS\_BRF\_01584)

**6.2 Non-Functional Requirements**

23 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

If the PDU Router is used to route PDUs between two communication interface modules, without incorporation of COM, the minimum send interval for transmission

24 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

**6.2.2.4 [SRS\_PduR\_06116] The PDU Router provides an interface (API) for** 

**6.2.2.1 [SRS\_PduR\_06020] The PDU Router resource usage shall be scalable** 

*Description:* The PDU Router resource usage (memory and runtime) shall be scalable to

*Rationale:* This layer is necessary for some ECU structures, but in ECUs with no

**6.2.2.2 [SRS\_PduR\_06114] The PDU Router provides an interface (API) for** 

*Description:* The PDU Router provides an interface for usage by COM, to use the PDU

**6.2.2.3 [SRS\_PduR\_06115] The PDU Router provides an interface (API) for** 

*Description:* The PDU Router provides an interface for usage by DCM, to use the PDU

This API provides an interface for sending of TP PDUs.

This API provides an interface for sending of non-TP PDUs.

**usage by COM, to use the PDU router functionality**

*Rationale:* An API is required, to use the functionality of the PDU router. *Use Case:* COM sends a non TP-PDU to be forwarded to an bus interface.

**usage by DCM, to use the PDU router functionality**

*Rationale:* An API is required, to use the functionality of the PDU router. *Use Case:* DCM sends a TP PDU to be forwarded to a bus TP module.

**usage by IPDUM, to use the PDU router functionality**

router functionality.

router functionality.

zero in case no PDU gateway, no I-PDUM and no multicast functionality is

gateway functionality no additional overhead shall be introduced.

**to zero in case no PDU gateway**

needed.

*Use Case:* Is required for ECUs with no gateway functionality.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_02144, RS\_BRF\_01584)

⌋( RS\_BRF\_01584)

⌋( RS\_BRF\_01584)

⌈

⌈

⌈

⌈

25 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

**enables COM layer to request cancellation of I-PDU transmission**

**6.2.2.7 [SRS\_PduR\_06122] The PDU Router shall provide a method that** 

*Description:* The PDU Router provides an interface for usage by IPDUM, to use the PDU

 Reception Indication of non-TP PDUs Transmit Confirmation for non-TP PDUs TriggerTransmit call for non-TP PDUs

IPDUM notifies the reception of a received non-TP PDU

router functionality.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**shall be supported**

*Rationale:* Support of JAE 1939

⌋( RS\_BRF\_01728, RS\_BRF\_01584)

⌋( RS\_BRF\_01584)

⌋(RS\_BRF\_01584)

⌈

⌈

This API provides an interface for: Sending of non-TP PDUs

*Rationale:* An API is required, to use the functionality auf the PDU router. *Use Case:* IPDUM sends a non-TP PDU to be forwarded to a bus interface.

**6.2.2.5 [SRS\_PduR\_06117] The PDU Router provides an interface (API) for usage by bus interfaces, to use the PDU router functionality**

*Description:* The PDU Router provides an interface for usage by bus interfaces, to use

 Reception Indication of non-TP or TP PDUs Transmit Confirmation for non-TP or TP PDUs

Request a TP receive buffer or TP transmit buffer

TriggerTransmit call for non-TP PDUs

The PDU router provided bus interfaces are:

**6.2.2.6 [SRS\_PduR\_06121] J1939 TP as an alternative to CAN TP (ISO 15765-2)**

*Description:* By configuration the PDU Router shall support J1939 TP or CAN TP (ISO 15765-2) for the handling of long IPDUs over CAN.

*Rationale:* An API is required, to use the functionality auf the PDU router. *Use Case:* CAN-Interface notifies the reception of a received non-TP PDU

the PDU router functionality. This API provides an interface for:

> CAN FlexRay LIN

26 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

*Description:* The PDU Router shall provide a method that enables COM layer to request

**6.2.2.8 [SRS\_PduR\_06123] The PDU Router shall provide an interface (API) for** 

 Reception Indication of NM PDUs Transmit Confirmation for NM PDUs TriggerTransmit call for NM PDUs

The PDU router provided bus NM interfaces are:

*Use Case:* CAN network management or Flexray network management notify the

succesful transmission of a NM PDU

change of the Partial Network request information

*Rationale:* An API is required, to use the PDU router for the partial networking functionality in the connected Modules.

*Description:* The PDU Router provides an interface for usage by bus network

This API provides an interface for:

 CAN FlexRay

NM User Data

**usage by bus network management, to use the PDU router functionality** 

management, to use the PDU router functionality for partial networking.

CAN network management or Flexray network management confirm the

CAN network management or Flexray network management request for

cancellation of I-PDU transmission.

*Rationale:* Needed to free buffers in the FlexRay interface.

*Use Case:* Cancellation of an outdated I-PDU.

**for partial networking**

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01088, RS\_BRF\_01584)

⌋( RS\_BRF\_01584)

27 of 27 Document ID 6: AUTOSAR\_SRS\_Gateway - AUTOSAR confidential -

<span id="page-26-0"></span>**7 References**

AUTOSAR\_SRS\_COM.pdf

[http://www.iso.org](http://www.iso.org/)

**[DOC\_ GLOSSARY]** Glossary, AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-26-1"></span>**7.1 Deliverables of AUTOSAR**

**[DOC\_LAYERED\_ARCH]** Layered Software Architecture,

**[DOC\_COMSTACK\_TYPES]** Specification of Communication Stack Types,

**[DOC\_GENERAL\_SRS]** General Requirements on Basic Software Modules,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

**[DOC\_COM\_SRS]** Requirements on Communication,

**[TPS\_STDT\_0078]** Software Standardization Template

**[DOC\_ISO\_TP]** ISO transport protocol specification,

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-26-2"></span>**7.2 Related standards and norms**