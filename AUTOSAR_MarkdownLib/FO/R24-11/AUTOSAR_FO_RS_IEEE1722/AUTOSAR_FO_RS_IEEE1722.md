**Document Title** Requirements on IEEE1722

**Document Change History**

1 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

• No content changes

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1092

2024-11-27 R24-11

2023-11-23 R23-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms, Abbreviations and Definitions](#page-5-0) 6

[4 Requirements Specification](#page-8-0) 9

[5 Requirements Tracing](#page-17-0) 18

[6 References](#page-18-0) 19

[A History of Constraints and Specification Items](#page-19-0) 20

[R24-11](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.1.1 Added Requirements in R24-11](#page-19-2) . . . . . . . . . . . . . . . . . 20 [A.1.2 Changed Requirements in R24-11](#page-19-3) . . . . . . . . . . . . . . . . 20 [A.1.3 Deleted Requirements in R24-11](#page-19-4) . . . . . . . . . . . . . . . . . 20

[R23-11](#page-19-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [A.2.1 Added Requirements in R23-11](#page-19-6) . . . . . . . . . . . . . . . . . 20 [A.2.2 Changed Requirements in R23-11](#page-20-0) . . . . . . . . . . . . . . . . 21 [A.2.3 Deleted Requirements in R23-11](#page-20-1) . . . . . . . . . . . . . . . . . 21

[A.1 Change History of this document according to AUTOSAR Release](#page-19-1)

[A.2 Change History of this document according to AUTOSAR Release](#page-19-5)

3 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

[4.1 Functional Overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.3 Non-Functional Requirements](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Requirements Guidelines](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Acronyms and abbreviations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2 Definitions](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2.1 Ethernet packet](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2.2 Ethernet frame](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2.3 Stream](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2.4 IEEE1722 stream](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2.5 Stream data producer](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2.6 Stream data consumer](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . 7 [3.2.7 AVTP presentation time](#page-6-4) . . . . . . . . . . . . . . . . . . . . . . 7 [3.2.8 Max transit time](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.9 Media clock](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.10 Media clock provider](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2.11 Media clock consumer](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

<span id="page-3-0"></span>**1 Scope of Document**

The purpose of this document is to define functional and non-functional requirements to support the IEEE standardized transport protocol for time-senstive applications in a

4 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

bridged local area network (see [\[1,](#page-18-1) IEEE Std 1722-2016]) in AUTOSAR.

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

<span id="page-4-1"></span>**2.1 Document Conventions**

<span id="page-4-2"></span>**2.2 Requirements Guidelines**

([\[2\]](#page-18-2)).

Traceability ([\[2\]](#page-18-2)).

No guidelines available.

<span id="page-5-0"></span>**3 Acronyms, Abbreviations and Definitions**

FO\_RS\_IEEE1722 that are not included in the AUTOSAR TR Glossary.

TSpec Traffic specification as defined by [\[3,](#page-18-3) IEEE Std 802.1Q-2022]

1722-2016] 61883\_IIDC IEC 61883/IIDC format as defined by [\[1,](#page-18-1) IEEE Std 1722-2016] AAF AVTP Audio Format as defined by [\[1,](#page-18-1) IEEE Std 1722-2016] CRF Control Reference Format as defined by [\[1,](#page-18-1) IEEE Std 1722-2016] TSCF Time Sensitive Control Format as defined by [\[1,](#page-18-1) IEEE Std 1722-2016] NTSCF None Time Sensitive Control Format as defined by [\[1,](#page-18-1) IEEE Std 1722-2016]

ACF AVTP Control Format as defined by [\[1,](#page-18-1) IEEE Std 1722-2016]

ACF\_LIN LIN R message as defined by [\[1,](#page-18-1) IEEE Std 1722-2016] RVF Raw Video Format as defined by [\[1,](#page-18-1) IEEE Std 1722-2016] gPTP generalized Precision Time Protocol [\[4,](#page-18-4) IEEE Std 802.1AS]

AVTP Audio/Video Transport Protocol as defined by [\[1,](#page-18-1) IEEE Std 1722-2016]

AVTPDU Audio/Video Transport Protocol Data Unit as defined by [\[1,](#page-18-1) IEEE Std 1722-2016] IIDC Instrumentation and Industrial Digital Camera as defined by [\[1,](#page-18-1) IEEE Std

ACF\_CAN Controller Area Network (CAN)/CAN with Flexible Data-Rate (CAN FD) message as defined by [\[1,](#page-18-1) IEEE Std 1722-2016] ACF\_CAN\_BRIEF Abbreviated CAN/CAN FD message as defined by [\[1,](#page-18-1) IEEE Std 1722-2016]

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

**Definition:** An "Ethernet packet" is an on wire format defined by [\[5,](#page-18-5) IEEE Std 802.3- 2022] which includes the following parts: Preamble (7 bytes), SFD (start frame delim-

**Definition:** An "Ethernet frame" is on wire format defined [\[5,](#page-18-5) IEEE Std 802.3-2022] which includes the following parts: MAC destination address field (6 bytes), MAC source address field (6 bytes), Type field (2 bytes), MAC client data field (inlcude optional Q-Tag (4 bytes)) (up to 1982 bytes), optional PAD (padding bytes), FCS (frame

6 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

The glossary below includes acronyms and abbreviations relevant to

<span id="page-5-1"></span>**3.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-5-2"></span>**3.2 Definitions**

<span id="page-5-3"></span>**3.2.1 Ethernet packet**

<span id="page-5-4"></span>**3.2.2 Ethernet frame**

check sequence, 4 bytes)

iter, 1 byte), Ethernet frame (up to 2000 bytes)

TSN Time sensitive network

**Definition:** A "stream" represent multiple Ethernet frames which are grouped by

**Definition:** A "IEEE1722 stream" represent multiple Ethernet frames which have EtherType set to AVTP Ethertype (0x22F0) (see [\[1,](#page-18-1) IEEE Std 1722-2016])), carry an IEEE1722 specified AVTP header and an AVTP stream data subtype (e.g. AAF (AVTP

**Definition:** A "stream data producer" represent an end node in an Ethernet network which produces (continously) data. The data is transmitted via a stream and received

**Definition:** A "stream data consumer" represent an end node in an Ethernet network

**Definition:** The "AVTP presentation time" is defined by [\[1,](#page-18-1) IEEE1722-2016] and represents the gPTP time at which designated data within an AVTPDU payload is transferred to a time-sensitive application of an stream data consumer. An AVTPDUheader of header format AVTPDU-common-stream-header carries the presentation time as "avtp\_timestamp" according to [\[1,](#page-18-1) IEEE1722-2016]. AVTP presentation time is calculated as "TavtpPresentationTime" = "TcurrentGlobalTime" + "TmaxTransitTime". Please note: presentation time does not cover format conversion time and processing time of the receiving time-sensitive application (see [\[1,](#page-18-1) IEEE1722-2016] figure 6

7 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

similar frame attributes (e.g. MAC source address)

by 1 or multiple end nodes (stream data consumer).

**Note:** The term "talker" is synonymous with "stream data producer".

which consumes (continously) data. The data is received via a stream. **Note:** The term "listener" is synonymous with "stream data consumer".

<span id="page-6-0"></span>**3.2.3 Stream**

Audio Format))

<span id="page-6-1"></span>**3.2.4 IEEE1722 stream**

<span id="page-6-2"></span>**3.2.5 Stream data producer**

<span id="page-6-3"></span>**3.2.6 Stream data consumer**

<span id="page-6-4"></span>**3.2.7 AVTP presentation time**

"Figure 6 - AVTP Timing Reference Planes").

<span id="page-7-0"></span>**3.2.8 Max transit time**

sensitive application.

<span id="page-7-1"></span>**3.2.9 Media clock**

clock rate.

<span id="page-7-2"></span>**3.2.10 Media clock provider**

<span id="page-7-3"></span>**3.2.11 Media clock consumer**

**Definition:** "Max transit time" is defined by [\[1,](#page-18-1) IEEE1722-2016]) and represents the maximal acceptable delay when data of a stream data producer is added to its egress queue, transfered across the network via an IEEE1722 stream and this data is forwarded from the ingress queue of the receiving stream data consumer to a time-

**Definition:** "Media clock" is defined by [\[1,](#page-18-1) IEEE1722-2016]) and represents an entity which generate a rate (e.g. precise hardware clock with an constant rate (e.g. 48kHz)

**Definition:** A "media clock provider" is an end node in the network which hosts an media clock. The media clock provider transmit an IEEE1722 stream to 1 or multiple media clock consumer. The IEEE1722 stream is of subtype CRF (clock reference format) and contain several presentation timestamps which correlates to the media

**Definition:** A "media clock consumer" is an end node in the network which receive a IEEE1722 stream of subtype CRF (clock reference format) from a media clock provider. The media clock consumer perform a recovery of its media clock (e.g. PLL) based on

8 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

). The media clock is hosted by the media clock provider.

the received encapsulated data from the media clock provider.

<span id="page-8-0"></span>**4 Requirements Specification**

FO\_RS\_IEEE1722.

<span id="page-8-1"></span>**4.1 Functional Overview**

• audio and video streaming

classic and adaptive platform.

*Dependencies:* –

*AppliesTo:* CP

*Supporting Material:*

d

c

<span id="page-8-2"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

*Use Case:* Audio and video streaming

–

IEEE1722 stream across the network

This chapter describes all requirements driving the work to define the

IEEE specify a transport protocol for time-senstive applications in a bridged local area network (see [\[1,](#page-18-1) IEEE Std 1722-2016]). IEEE1722 streams transport data between stream data provider and 1 or multiple stream data consumers. IEEE1722 streams carry among others a so-called "AVTP presentation time". The AVTP presentation time enables the possibilities to handle data synchronously across a local area network at several end nodes which receive the data via an IEEE1722 stream. The IEEE1722 transport protocol support several AVTP subtypes to cover different use cases,e.g. :

• encapsulation of bus frames (e.g. CAN frames, LIN frames) and transport via a

This specification contains requirements to support handling of IEEE1722 streams in

<span id="page-8-3"></span>**[FO\_RS\_IEEE1722\_00001] IEEE1722Tp module APIs for IEEE1722 streams**

*Description:* The IEEE1722Tp module shall provide APIs to handle transmission and

9 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

reception of IEEE1722 streams.

*Rationale:* Provision of APIs which are used by the upper and lower layer

• distribution of a generated clock rate of a so-called media clock

<span id="page-9-0"></span>**[FO\_RS\_IEEE1722\_00002] IEEE1722Tp module handling of IEEE1722 streams**

• payload inspection and unpack of encapsulated payload data • forwarding of received AVTPDU to the corresponding user

*Rationale:* An AUTOSAR stack provides the possibities to transmit and receive data via

<span id="page-9-1"></span>**[FO\_RS\_IEEE1722\_00003] IEEE1722Tp module access to synchronized global**

*Description:* The IEEE1722Tp module shall support the access to the sychronized global

*Rationale:* An AUTOSAR stack shall be able to calculate AVTP presentation time and to double check if received AVTP presentation time is valid.

10 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

The IEEE1722Tp module shall handle IEEE1722 streams at transmission and

• construction of stream headers according the configured AVTP message

• calculation of the AVTP presentation time according the configured max

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

reception side.

subtype

*Use Case:* Audio and video streaming

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

time.

*Use Case:* Audio and video streaming

–

transit time.

IEEE1722 streams.

Additional Information:

• header inspection

Handling of IEEE1722 streams includes:

d

*Description:*

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

*AppliesTo:* CP, AP

*Supporting Material:*

c

**time**

d

c

<span id="page-10-0"></span>**[FO\_RS\_IEEE1722\_00004] IEEE1722Tp module media clock handling**

stream data provider and at stream data consumer side.

The IEEE1722Tp module shall support the interaction with a media clock at

The IEEE1722Tp module shall support the construction of CRF compliant payload packages and to use the CRF compliant payload packages to perform

Media clock of a stream data producer and stream data consumer has to be

Audio data is produced by a stream data producer and forward to a stream data consumer according a given procession clock rate which could be derived from

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

media clock recovery. Additional Information:

[\[1,](#page-18-1) IEEE Std 1722-2016])

synchronized to the same clock rate.

the system wide synchonized media clock rate.

<span id="page-10-1"></span>**[FO\_RS\_IEEE1722\_00005] IEEE1722Tp module stream activation and deactiva-**

*Description:* The IEEE1722Tp module shall provide a possibility to activate and de-activate

11 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

*Use Case:* Activate and de-active IEEE1722 streams in dependency partial network

configured IEEE1722 streams at runtime. *Rationale:* IEEE1722 streams need to follow communication mode of an ECU

d

*Description:*

*Use Case:*

*Supporting Material:*

c

**tion**

d

c

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

requests

[\[1,](#page-18-1) IEEE Std 1722-2016])

<span id="page-11-0"></span>**[FO\_RS\_IEEE1722\_00006] IEEE1722Tp module immediate and deferred trans-**

transmission requests per IEEE1722 stream.

*Rationale:* Low latency IEEE1722 streams need an immediate processing to grant expected arrival time at the stream data consumer.

<span id="page-11-1"></span>**[FO\_RS\_IEEE1722\_00007] IEEE1722Tp module immediate and deferred recep-**

reception indications per IEEE1722 stream.

*Rationale:* Low latency IEEE1722 streams need an immediate processing to grant expected processing time at an stream data consumer.

12 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

The IEEE1722Tp module shall support immediate and deferred processing of

If a transmission request of an IEEE1722 stream is configured to be processed immediate, then the transmission request is immediately forwarded to the lower

If a transmission request of an IEEE1722 stream is configured to be processed deferred, then the transmission request is stored and processed within the

The IEEE1722Tp module shall support immediate and deferred processing of

If a reception indication of an IEEE1722 stream is configured to be processed immediate, then the reception indication is immediately forwarded to the upper

If a reception indication of an IEEE1722 stream is configured to be processed deferred, then the reception indication is stored and processed within the main

**mission request**

*Description:*

*Supporting Material:*

**tion processing**

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Use Case:* Audio streaming

c

d

*Dependencies:* –

*AppliesTo:* CP, AP

*Use Case:* Audio streaming

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

layer.

function.

d

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

layer.

main function.

<span id="page-12-0"></span>**[FO\_RS\_IEEE1722\_00008] IEEE1722Tp module encaspulates bus frames**

encapsulated bus frames via an Ethernet network.

The IEEE1722Tp module shall support the encapsulation of bus frames:

• unpack encapsulate bus frames at stream data consumer side and to forward bus frames to local bus systems and/or local applications.

Zone-based network architectures need inter-zone communication across the communication network, where ECUs of the same bus type interchange

• transport encapsulated bus frames via IEEE1722 streams

<span id="page-12-1"></span>**[FO\_RS\_IEEE1722\_00009] IEEE1722Tp module collecting bus frames for trans-**

*Description:* The IEEE1722Tp module shall support the collection of bus frames which are encapsulated and transported via an IEEE1722 stream.

*Rationale:* Network communication for zone-based network architectures needs measures to balance between low latency and best effort traffic.

13 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

*Dependencies:* [\[FO\\_RS\\_IEEE1722\\_00015\]](#page-16-0) *Use Case:* Inter-zone communication

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

*Use Case:* Inter zone communication

[\[1,](#page-18-1) IEEE Std 1722-2016])

d

*Description:*

*Rationale:*

*Supporting Material:*

c

**port**

d

c

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

<span id="page-13-0"></span>**[FO\_RS\_IEEE1722\_00010] IEEE1722Tp module transmit trigger conditions for**

The IEEE1722Tp module shall support at the stream data provider side the

The IEEE1722Tp module shall support the following transmission trigger

• transmit trigger condition due to a arrival of an bus frame which is configured

The IEEE1722Tp module shall support forwarding of bus frames received via

If the IEEE1722Tp module receives a bus frame before its AVTP presentation time, then the IEEE1722Tp module shall forward the bus frame at its AVTP

If the IEEE1722Tp module receives a bus frame after its AVTP presentation

synchronous forwarding of bus frames across multiple stream data consumer.

time, then the IEEE1722Tp module shall not forward the bus frame.

*Rationale:* Network communication for zone-based network architectures may need a

*Use Case:* Trigger an synchronous event via bus frames transported by an IEEE1722

14 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

stream to multiple stream data consumers.

configuration of transmit trigger conditions for collected bus frames.

• transmit trigger condition due to a timeout event

to always trigger a transmission.

<span id="page-13-1"></span>**[FO\_RS\_IEEE1722\_00011] IEEE1722Tp module bus frame forwarding**

• transmit trigger condition due to a exceeding threshold

*Rationale:* Network communication for zone-based network architectures need measures to balance between low latency and best effort traffic.

**collected bus frames**

*Description:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

c

d

d

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

conditions:

*Use Case:* Inter zone communication

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

an IEEE1722 stream.

presentation time.

<span id="page-14-1"></span>**[FO\_RS\_IEEE1722\_00012] IEEE1722Tp module bus frame filtering**

and stream data consumer side.

The IEEE1722Tp module shall support to filter bus frames which are

stream data consumer, then the IEEE1722Tp module shall support a

*Rationale:* Network communication for zone-based network architectures need measures

<span id="page-14-2"></span>**[FO\_RS\_IEEE1722\_00013] IEEE1722Tp module definition of IEEE1722 streaming**

The IEEE1722Tp module shall support the definition of

referencing the same IEEE1722 stream.

data from the same IEEE1722 stream.

The IEEE1722Tp module shall support multiple stream data producers

Communication relation between stream data consumer and stream data producer need to be defined to design a proper network communication

5

15 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

The IEEE1722Tp module shall support multiple stream consumers to consume

to limit traffic of the inter-zone communication.

configured for transportation via an IEEE1722 stream at stream data provider

If bus frames, which are configured to be transported via an IEEE1722 stream, arrive at a stream data provider, then the IEEE1722Tp module shall support a frame-id-based filter to limit the transport effort for designated bus frames. If a IEEE1722 stream, which carries encapsulated bus frames, arrives at the

frame-id-based filter to limit the forwarding effort to local applications and local

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

buses.

*Use Case:* Inter-zone communication

<span id="page-14-0"></span>**4.3 Non-Functional Requirements**

• IEEE1722 streams • stream data producers • stream data consumers.

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

behavior.

d

*Description:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

c

d

*Description:*

*Rationale:*

4

<span id="page-15-0"></span>**[FO\_RS\_IEEE1722\_00014] IEEE1722Tp module support of IEEE1722 stream**

The IEEE1722Tp module shall support usage of TSpec.

*Rationale:* IEEE1722 stream properties impacting behavior of network communication.

16 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

• IEEE1722 stream properties: e.g. stream id, AVTP subtype

The IEEE1722Tp module shall be able to configure IEEE1722 stream

• TSpec: defined in [\[3,](#page-18-3) IEEE Std 802.1Q-2022] (see ch. 35.2.2.8.4.)

see [\[3,](#page-18-3) IEEE Std 802.1Q-2022] ch. 35.2.2.8.4., [\[1,](#page-18-1) IEEE Std 1722-2016]

• TSpec support: stream properties for communicating traffic, e.g. max transit

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

**properties**

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

c

d

*Use Case:* Audio and video streaming

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

properties.

time

*Use Case:* Audio and video streaming

Additional Information:

<span id="page-16-0"></span>**[FO\_RS\_IEEE1722\_00015] IEEE1722Tp module support of IEEE1722 AVTP**

The IEEE1722Tp module shall support the following ATVP stream data

The IEEE1722Tp module shall support the following ACF message types:

• ACF message types: carried as payload in the AVTP stream data subtype

17 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

**stream data subtypes**

d

*Description:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

c

*Upstream requirements:* [RS\\_Main\\_00280](#page-17-1)

subtypes:

• AAF (0x02) • CRF (0x03) • RVF (0x07) • TSCF (0x05) • NTSCF (0x82)

• 61883\_IIDC (0x00)

• ACF\_CAN (0x01)

• ACF\_LIN (0x03)

Additional Information:

TSCF and NTSCF.

*Use Case:* Audio and video streaming

–

• ACF\_CAN\_BRIEF (0x02)

<span id="page-17-0"></span>**5 Requirements Tracing**

<span id="page-17-1"></span>**[RS\_Main\_00280]** Standardized Automotive

**Requirement Description Satisfied by**

Communication Protocols

of these.

The following table references the features specified in [\[6\]](#page-18-6) and links to the fulfillments

**Table 5.1: Requirements Tracing**

18 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

[\[FO\\_RS\\_IEEE1722\\_00001\]](#page-8-3) [\[FO\\_RS\\_IEEE1722\\_00002\]](#page-9-0) [\[FO\\_RS\\_IEEE1722\\_00003\]](#page-9-1) [\[FO\\_RS\\_IEEE1722\\_00004\]](#page-10-0) [\[FO\\_RS\\_IEEE1722\\_00005\]](#page-10-1) [\[FO\\_RS\\_IEEE1722\\_00006\]](#page-11-0) [\[FO\\_RS\\_IEEE1722\\_00007\]](#page-11-1) [\[FO\\_RS\\_IEEE1722\\_00008\]](#page-12-0) [\[FO\\_RS\\_IEEE1722\\_00009\]](#page-12-1) [\[FO\\_RS\\_IEEE1722\\_00010\]](#page-13-0) [\[FO\\_RS\\_IEEE1722\\_00011\]](#page-13-1) [\[FO\\_RS\\_IEEE1722\\_00012\]](#page-14-1) [\[FO\\_RS\\_IEEE1722\\_00013\]](#page-14-2) [\[FO\\_RS\\_IEEE1722\\_00014\]](#page-15-0) [\[FO\\_RS\\_IEEE1722\\_00015\]](#page-16-0)

<span id="page-18-1"></span>[1] IEEE Standard 1722-2016 - IEEE Standard for a Transport Protocol for Time-

<span id="page-18-3"></span>[3] IEEE 802.1Q-2022 - IEEE Standard for Local and Metropolitan Area Network -

19 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

Sensitive Applications in Bridged Local Area Networks

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-18-0"></span>**6 References**

<span id="page-18-2"></span>[2] Standardization Template

<span id="page-18-5"></span><span id="page-18-4"></span>[4] IEEE Std 802.1AS-2011

<https://www.ieee802.org/3/>

AUTOSAR\_FO\_RS\_Main

[5] IEEE 802.3-2022

<span id="page-18-6"></span>[6] Main Requirements

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

<span id="page-19-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**lease R24-11**

none

none

none

<span id="page-19-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-19-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-19-4"></span>**A.1.3 Deleted Requirements in R24-11**

<span id="page-19-6"></span>**A.2.1 Added Requirements in R23-11**

**lease R23-11**

**Number Heading**

[\[FO\\_RS\\_IEEE1722\\_-](#page-8-3)

[\[FO\\_RS\\_IEEE1722\\_-](#page-9-0)

[\[FO\\_RS\\_IEEE1722\\_-](#page-9-1)

[\[FO\\_RS\\_IEEE1722\\_-](#page-10-0)

[\[FO\\_RS\\_IEEE1722\\_-](#page-10-1)

[00001\]](#page-8-3)

[00002\]](#page-9-0)

[00003\]](#page-9-1)

[00004\]](#page-10-0)

[00005\]](#page-10-1)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-19-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

<span id="page-19-5"></span>**A.2 Change History of this document according to AUTOSAR Re-**

IEEE1722Tp module APIs for IEEE1722 streams

IEEE1722Tp module media clock handling

IEEE1722Tp module handling of IEEE1722 streams

IEEE1722Tp module access to synchronized global time

IEEE1722Tp module stream activation and deactivation

5

20 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

4

IEEE1722Tp module encaspulates bus frames

IEEE1722Tp module bus frame forwarding

IEEE1722Tp module bus frame filtering

IEEE1722Tp module collecting bus frames for transport

IEEE1722Tp module definition of IEEE1722 streaming

**Table A.1: Added Requirements in R23-11**

21 of 21 Document ID 1092: AUTOSAR\_FO\_RS\_IEEE1722

IEEE1722Tp module support of IEEE1722 stream properties

IEEE1722Tp module support of IEEE1722 AVTP stream data subtypes

IEEE1722Tp module immediate and deferred transmission request

IEEE1722Tp module immediate and deferred reception processing

IEEE1722Tp module transmit trigger conditions for collected bus frames

**Number Heading**

[\[FO\\_RS\\_IEEE1722\\_-](#page-11-0)

[\[FO\\_RS\\_IEEE1722\\_-](#page-11-1)

[\[FO\\_RS\\_IEEE1722\\_-](#page-12-0)

[\[FO\\_RS\\_IEEE1722\\_-](#page-12-1)

[\[FO\\_RS\\_IEEE1722\\_-](#page-13-0)

[\[FO\\_RS\\_IEEE1722\\_-](#page-13-1)

[\[FO\\_RS\\_IEEE1722\\_-](#page-14-1)

[\[FO\\_RS\\_IEEE1722\\_-](#page-14-2)

[\[FO\\_RS\\_IEEE1722\\_-](#page-15-0)

[\[FO\\_RS\\_IEEE1722\\_-](#page-16-0)

<span id="page-20-0"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-20-1"></span>**A.2.3 Deleted Requirements in R23-11**

[00006\]](#page-11-0)

[00007\]](#page-11-1)

[00008\]](#page-12-0)

[00009\]](#page-12-1)

[00010\]](#page-13-0)

[00011\]](#page-13-1)

[00012\]](#page-14-1)

[00013\]](#page-14-2)

[00014\]](#page-15-0)

[00015\]](#page-16-0)

none

none