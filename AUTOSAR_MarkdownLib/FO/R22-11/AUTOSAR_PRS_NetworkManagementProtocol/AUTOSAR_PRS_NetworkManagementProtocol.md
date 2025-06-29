Network Management Protocol

• Added definitions for network states • Added definitions and clarifications for Partial Networking NM protocol

NetworkManagement harmonization

• Moved Use Cases chapter to FO RS

• Added Partial Network Learning

• Added PN Shutdown Request Bit

• Updated default positions for CBV

• Changed Document Status from

• Updates for the rework of PNC related ComM and NM handling

• Updates for AP and CP

NetworkManagement

(PNL) bit in CBV

(PNSR) bit in CBV

Final to published

• No content changes

• Initial release

1 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

and NID

**Document Title** Specification of the AUTOSAR

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

**Document Identification No** 928

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-3-0) 4

[2 Protocol Requirements](#page-5-0) 6

[3 Definition of terms and acronyms](#page-6-0) 7

[4 Protocol specification](#page-9-0) 10

[5 Configuration parameters](#page-19-0) 20

[6 Protocol usage and guidelines](#page-21-0) 22

[7 References](#page-22-0) 23

3 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

[5.1 NM Message Layout](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2 Timeout Parameters](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.3 NM local configuration](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[2.1 Requirements Traceability](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6

[3.1 Acronyms and abbreviations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Definition of terms](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 NM message format](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.1 Source Node Identifier](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . 10 [4.1.2 Control Bit Vector](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.3 User Data](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Partial Networking](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2.1 Handling of Rx NM messages](#page-12-0) . . . . . . . . . . . . . . . . . 13 [4.2.2 Handling of Tx NM messages](#page-13-0) . . . . . . . . . . . . . . . . . 14 [4.3 Timing behavior](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3.1 Sending NM message](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . 15 [4.3.2 Transition to Bus-Sleep Mode](#page-14-2) . . . . . . . . . . . . . . . . . . 15 [4.4 Networks specifics](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.4.1 CAN and Ethernet](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.4.2 FlexRay](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.5 Sequences](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.5.1 Communication request](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [4.5.2 Communication release](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19

[1.1 Protocol purpose and objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Applicability of the protocol](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-1) . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3.1 Dependencies to other protocol layers](#page-4-4) . . . . . . . . . . . . . 5 [1.3.2 Dependencies to other standards and norms](#page-4-5) . . . . . . . . . 5 [1.3.3 Dependencies to the Application Layer](#page-4-6) . . . . . . . . . . . . 5

**Contents**

<span id="page-3-0"></span>**1 Introduction and overview**

tions refer to chapter [1.2.2\)](#page-4-2).

(bus) layer.

the AUTOSAR Network Management (NM) protocol.

<span id="page-3-1"></span>**1.1 Protocol purpose and objectives**

up and shutdown their communication stack synchronously.

node initiate the shutdown of the corresponding network.

of the physical layer of the communication system used.

This protocol specification specifies the format, message sequences and semantics of

NM is intended to work together with an underlying communication stack, independent

The AUTOSAR Network Management is a hardware independent protocol (for limita-

The following figure shows how the NM interfaces with an upper (see [1.3.3\)](#page-4-6) and a lower

**Figure 1.1: NM interfaces**

Main purpose of the NM protocol is to coordinate one or more groups of ECUs to wake

The NM algorithm is based on periodic NM messages, which are received by all nodes in a NM cluster. Reception of NM messages indicates that sending nodes want to keep NM cluster awake. If any node does not need communication any more, it stops sending NM messages, but if NM messages from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM messages are received anymore, every node initiates transition to the sleep mode, the NM

4 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

If any node in the NM cluster requires bus-communication, it can keep the NM cluster

1. One NM instance is associated with only one NM cluster in one network. One

2. The maximum size of the NM message is limited by the used communication bus.

NM algorithm uses services of the underlying communication stack modules to send

Upper layer (e.g. application) uses NM services to request or release a network i.e. to

In addition, the upper layer/module may use the possibility to get informed about

5 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

NM cluster can have only one instance of Nm in one node.

awake by transmitting NM messages.

<span id="page-4-0"></span>**1.2 Applicability of the protocol**

<span id="page-4-4"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-4-5"></span>**1.3.2 Dependencies to other standards and norms**

<span id="page-4-6"></span>**1.3.3 Dependencies to the Application Layer**

activate or deactivate sending of NM messages.

changes of the NM operational modes.

<span id="page-4-1"></span>**1.2.1 Constraints and assumptions**

<span id="page-4-2"></span>**1.2.2 Limitations**

<span id="page-4-3"></span>**1.3 Dependencies**

and receive NM messages.

N/A

[\[PRS\\_Nm\\_00237\]](#page-14-3) [\[PRS\\_Nm\\_00504\]](#page-15-3)

[\[PRS\\_Nm\\_00103\]](#page-14-4) [\[PRS\\_Nm\\_00115\]](#page-15-4)

[\[PRS\\_Nm\\_00103\]](#page-14-4) [\[PRS\\_Nm\\_00115\]](#page-15-4)

[\[PRS\\_Nm\\_00013\]](#page-10-1) [\[PRS\\_Nm\\_00045\]](#page-10-2) [\[PRS\\_Nm\\_00074\]](#page-9-3) [\[PRS\\_Nm\\_00075\]](#page-10-3) [\[PRS\\_Nm\\_00158\]](#page-11-2) [\[PRS\\_Nm\\_00328\]](#page-12-1) [\[PRS\\_Nm\\_00405\]](#page-11-3) [\[PRS\\_Nm\\_00406\]](#page-11-4)

[\[PRS\\_Nm\\_00013\]](#page-10-1) [\[PRS\\_Nm\\_00074\]](#page-9-3)

[\[PRS\\_Nm\\_00328\]](#page-12-1) [\[PRS\\_Nm\\_00332\]](#page-13-1) [\[PRS\\_Nm\\_00333\]](#page-13-2) [\[PRS\\_Nm\\_00341\]](#page-13-3) [\[PRS\\_Nm\\_00412\]](#page-13-4) [\[PRS\\_Nm\\_00413\]](#page-14-5)

[\[PRS\\_Nm\\_00328\]](#page-12-1) [\[PRS\\_Nm\\_00329\]](#page-12-2) [\[PRS\\_Nm\\_00331\]](#page-12-3) [\[PRS\\_Nm\\_00340\]](#page-13-5) [\[PRS\\_Nm\\_00409\]](#page-12-4) [\[PRS\\_Nm\\_00410\]](#page-13-6)

[\[PRS\\_Nm\\_00077\]](#page-9-4) [\[PRS\\_Nm\\_00501\]](#page-9-5)

[\[PRS\\_Nm\\_00406\]](#page-11-4) [\[PRS\\_Nm\\_00409\]](#page-12-4) [\[PRS\\_Nm\\_00411\]](#page-13-7) [\[PRS\\_Nm\\_00412\]](#page-13-4)

[\[PRS\\_Nm\\_00158\]](#page-11-2)

[\[PRS\\_Nm\\_00158\]](#page-11-2)

[\[PRS\\_Nm\\_00411\]](#page-13-7)

[\[PRS\\_Nm\\_00502\]](#page-9-6)

[\[PRS\\_Nm\\_00413\]](#page-14-5)

<span id="page-5-0"></span>**2 Protocol Requirements**

<span id="page-5-1"></span>**2.1 Requirements Traceability**

<span id="page-5-10"></span>**[RS\_Nm\_00047]** Nm shall provide a service to

request.

<span id="page-5-11"></span>**[RS\_Nm\_00048]** Nm shall put the communication

<span id="page-5-12"></span>**[RS\_Nm\_00054]** There shall be a deterministic

switched off.

configurable

Management shall be

<span id="page-5-3"></span>**[RS\_Nm\_00150]** Specific features of the Network

<span id="page-5-5"></span>**[RS\_Nm\_02503]** The Nm API shall optionally give

<span id="page-5-6"></span>**[RS\_Nm\_02504]** The Nm API shall optionally give

<span id="page-5-4"></span>**[RS\_Nm\_02505]** The Nm shall optionally set the

<span id="page-5-8"></span>**[RS\_Nm\_02517]** CanNm shall support Partial

<span id="page-5-9"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

<span id="page-5-2"></span>**[RS\_Nm\_02541]** Nm shall define a common

<span id="page-5-7"></span>**[RS\_Nm\_02548]** <Bus>Nm shall be able to

(optional)

Nm-message

Networking on CAN

Information) bit.

**Requirement Description Satisfied by**

request to keep the bus awake and a service to cancel this

controller into sleep mode if there is no bus communication

time from the point where all nodes agree to go to bus sleep to the point where bus is

the possibility to send user data

the possibility to get user data

contain a PNI (Partial Network

layout of Nm messages.

propagate and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate PNC coordinator

6 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

local node identifier to the

<span id="page-6-0"></span>**3 Definition of terms and acronyms**

The glossary below includes acronyms and abbreviations relevant to the Network Man-

agement specification that are not included in the [\[1,](#page-22-1) AUTOSAR glossary].

Network Mode In this state the network is requested or active. Prepare Bus-Sleep Mode In this state the network is released or inactive.

message is sent

Node Identifier.

the bus

Passive wakeup A wakeup triggered by an external request Active wakeup A wakeup triggered by an internal request

NM clusters

side one NM node External Request Communication request via received NM message

cation / uppler layer)

PNC Bit Vector Represent the Partial Network information in a NM frame PNC Bit Vector Length Represent the length of a Partial Network information in bytes PNC bit One bit with represent a particular Partial Network in the Partial Network Bit Vector Length

Bus-Sleep Mode In this state the network is released or inactive. In this state no NM

FlexRay communication cycle Part of FlexRay communication schedule consisting of time slots

NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM Message Refers to the payload transmitted on the bus. It contains the User

Normal Operation In this state the node is sending periodic NM messages in order to keep a NM cluster awake Repeat Message State This state ensures that transition, through a repetitive transmission

Repeat Message Request Request (received internally or externally via an NM message) to

NM Node A ECU (electornic controll unit) which is connected to one or more

NM instance A NM instance represents the current status of one NM cluster in-

Internal Request Communication request via a NM node internal (request by appli-

7 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

transition back to the Repeat Message State

cific time slot in one communication cycle.

(static or dynamic). Each FlexRay message is assigned to a spe-

Data as well as the Control Bit Vector and may contain the Source

of NM messages, to normal operation is visible for other nodes on

<span id="page-6-1"></span>**3.1 Acronyms and abbreviations**

**Abbreviation / Acronym Description** CBV Control Bit Vector

**Term Description**

NM Network Management PN Partial Network

PNC Partial Network Cluster PNI Partial Network Information PNL Partial Network Learning

FR FlexRay

<span id="page-6-2"></span>**3.2 Definition of terms**

are actively coordinated on all assigned channels. This ECU has the PNC gateway functionality enabled. The top-level PNC coordinator triggers for those PNCs a synchronized PNC shutdown, if no other ECU in the network requests them and if the synchronized PNC shutdown is enabled. Note: For different PNCs it is possible to have different top-level PNC coordinators. But for the same PNC

which are passively coordinated on at least one channel. This ECU has the PNC gateway functionality enabled. The intermediate PNC coordinator forwards a synchronized PNC shutdown to active coordinated channels for PNCs which are passively coordinated, if the

dinator nor as an intermediate PNC coordinator. It act as an ECU without a PNC gateway in the network and process PN shutdown

to indicate a synchronized PNC shutdown across the PN topology. A PN shutdown message is an NM message where the PNSR bit (resides in the control bit vector) and all PNC bits (reside in the PNC Bit Vector) which are indicated for a synchronized shutdown

An intermediate PNC coordinator which receives a PN shutdown message forwards the PNC Bit Vector as a PN shutdown message

Note: An intermediate PNC coordinator has to forward the PNC Bit Vector of a received PN shutdown message as fast as possible to ensure a synchronized shutdown of the affected PNCs

across bus/communication channel boundaries, "gatewaying" PNC requests from one bus/network to the others. Therefore, a PNC gateway needs to be connected to multiple physical communication channels. The PNC gateway collects PNC requests from all of

The PNC gateway sends the aggregated PNC state in the network to all its active channels, which causes all nodes to have the same view on the global PNC request state as the gateway. If the PNC gateway is not the topmost PNC gateway in the network hierarchy, the PNC gateway will also send the aggregated PNC request state of all subordinate nodes, plus its own internal request state, to its superior PNC coordinator, which is connected via the so-called

ordinated regarding the PNC requests. A PNC gateway collects PNC requests from all of its active coordinated channels, aggregates them and forwards it to all channels (independent if active or passive coordinated). Active coordinated channels are actively

across the PN topology at nearly the same point in time.

its multiple so-called "active" coordinated channels.

**Term Description**

Top-level PNC coordinator An ECU acts as top-level PNC coordinator for those PNCs which

Intermediate PNC coordinator An ECU acts as intermediate PNC coordinator for those PNCs

PNC leaf node A PNC leaf node is an ECU that act neither as top-level PNC coor-

message as usual NM messages. PN shutdown message A top-level PNC coordinator transmits the PN shutdown messages

on the affected channels.

PNC Gateway A PNC Gateway is used to span (logical) partial network clusters

"passive" coordinated channel. Active coordinated channel A PNC gateway has communication channels which must be co-

kept awake by this PNC gateway.

8 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

set to '1'.

only one top-level coordinator is supported.

synchronized PNC shutdown is enabled.

ordinated regarding the PNC requests. A PNC gateway collects PNC requests from all of its passive coordinated channels, aggregates them and forwards it to all active coordinated channels. Passive coordinated channels are remotely kept awake by another PNC gateway, which is connected to the same channel and actively

**Term Description**

Passive coordinated channel A PNC gateway has communication channels which must be co-

coordinates this channel.

9 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-9-0"></span>**4 Protocol specification**

<span id="page-9-5"></span>**[PRS\_Nm\_00501]**{DRAFT} **Contents of an Nm Message** dAn Nm Message shall

• User Data of n Bytes (optional, may include PN Request Vector of n Bytes)

<span id="page-9-6"></span>**[PRS\_Nm\_00502]**{DRAFT} **Format of an Nm Message** dUser Data and/or PN Re-

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 4.1: NM message layout example**

Note: The length of an NM message shall not exceed the MTU of the underlying

<span id="page-9-4"></span>**[PRS\_Nm\_00077]** dThe length (in bytes) of the NM message shall be configured by

Note: The length of the user data can be calculated from the NmMessageLength -

<span id="page-9-3"></span>**[PRS\_Nm\_00074]** dThe location of the source node identifier shall be configurable to position Byte 0 or Byte 1 or Off (default: Byte 1). For FlexRay the source node identifier

10 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-9-1"></span>**4.1 NM message format**

consist of the following elements:

c*[\(RS\\_Nm\\_02541\)](#page-5-2)*

physical transport layer.

[NmMessageLength].c*[\(RS\\_Nm\\_02541\)](#page-5-2)*

(amount of used system bytes).

<span id="page-9-2"></span>**4.1.1 Source Node Identifier**

• Control Bit Vector (CBV) of 1 Byte (optional)

quest Vector shall be located after CBV/SNIc*[\(RS\\_Nm\\_02541\)](#page-5-2)*

The following table shows an example layout of an NM message:

**Byte 0** Control Bit Vector (default) **Byte 1** Source Node Identifier (default)

**Byte 2** User data 0 **Byte 3** User data 1 **Byte 4** User data 2 **Byte 5** User data 3 **...** ... **Byte n** User data n-2

Note: UserData and PN Request Vector may overlap.

• Source Node ID (SNI) of 1 Byte (optional)

shall only be configurable to position Byte 1 or Off (default: Byte 1).c*[\(RS\\_Nm\\_00150,](#page-5-3)*

<span id="page-10-1"></span>**[PRS\_Nm\_00013]** dThe source node identifier shall be available (set to a configurable value) unless the location of the source node identifier is set to Off.c*[\(RS\\_Nm\\_00150,](#page-5-3)*

<span id="page-10-3"></span>**[PRS\_Nm\_00075]** dThe location of the Control Bit Vector shall be configurable to position Byte 0 or Byte 1 or Off (default: Byte 0). For FlexRay the Control Bit Vector shall

0: NM message does not contain synchronized Partial Network shutdown

1: NM message does contain synchronized Partial Network shutdown re-

0: Start of synchronized shutdown is not requested by main coordinator

1: Start of synchronized shutdown is requested by main coordinator

0: NM message contains no Partial Network request information

11 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

1: NM message contains Partial Network request information

0: Node has not woken up the network (passive wakeup)

1: Node has woken up the network (active wakeup)

be non-configurable and always be set to position Byte 0.c*[\(RS\\_Nm\\_00150\)](#page-5-3)*

<span id="page-10-2"></span>**[PRS\_Nm\_00045]** dThe Control Bit Vector shall consist of:

0: Repeat Message State not requested

1: Repeat Message State requested

• Bit 1: PN Shutdown Request Bit (PNSR)

• Bit 0: Repeat Message Request

quest for at least one PNC

• Bit 4: Active Wakeup Bit

• Bit 3: NM Coordinator Sleep Ready Bit

• Bit 5: Partial Network Learning Bit (PNL)

0: PNC learning is not requested

• Bit 6: Partial Network Information Bit (PNI)

• Bits 2,7 are reserved for future extensions

1: PNC learning is requested

*[RS\\_Nm\\_02505\)](#page-5-4)*

*[RS\\_Nm\\_02505\)](#page-5-4)*

<span id="page-10-0"></span>**4.1.2 Control Bit Vector**

request

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Active Wakeup

**Table 4.2: CBV layout**

<span id="page-11-2"></span>**[PRS\_Nm\_00158]** dIt shall be possible to enable or disable the support of NM user data (NM user data is optional).c*[\(RS\\_Nm\\_00150,](#page-5-3) [RS\\_Nm\\_02503,](#page-5-5) [RS\\_Nm\\_02504\)](#page-5-6)*

<span id="page-11-3"></span>**[PRS\_Nm\_00405]** dIt shall be possible to enable or disable the PN support (PN feature

<span id="page-11-4"></span>**[PRS\_Nm\_00406]** dIt shall be possible to enable or disable the handling of synchronized PNC shutdown (handling is optional). If handling is enabled, then also PN sup-

**[PRS\_Nm\_00335]** dIf PN Support is enabled, the layout of the PNC Bit Vector within the NM message shall be pre-configured with PnInfoOffset and PnInfoLength (in

Every bit (PNC bit) of the PNC Bit Vector Length represents one Partial Network. The

requested. If the bit is set to 0 there is no request for this PN.

• PNI bit ="'1"' and PNSR = "'0"': If the PNC bit is set to 1 the Partial Network is

• PNI bit ="'1"' and PNSR = "'1"' (received by a top-level PNC coordinator): ignore the PNSR bit and handle the message as a usual NM message. A top-level PNC coordinator should never receive a PN shutdown request. This is an error case, where an intermediate PNC coordinator or PNC leaf node sets the PNSR

12 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

0: Disabled/Reserved for future usage

Partial Network Learning

Note: For FlexRay bit 7 is used as the Vote bit in certain schedule variants.

Note: Bit 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

User Data is considered all data not being part of CBV and NID.

port shall be enabled.c*[\(RS\\_Nm\\_00150,](#page-5-3) [RS\\_Nm\\_02548\)](#page-5-7)*

following interpretation has to be considered:

bit within the Nm message by accident.

Network Information

c*[\(RS\\_Nm\\_00150\)](#page-5-3)*

<span id="page-11-0"></span>**4.1.3 User Data**

<span id="page-11-1"></span>**4.2 Partial Networking**

is optional).c*[\(RS\\_Nm\\_00150\)](#page-5-3)*

bytes).c*()*

Note:

**Byte 0/1** Reserved Partial

Management Protocol AUTOSAR FO R22-11

Reserved PN Shut-

down Request Bit

Repeat Message Request

• PNI bit ="'1"' and PNSR = "'1"' (received by an intermediate PNC coordinator): All the Partial Network were the corresponding PNC bits in the PNC Bit Vector are set to 1 are indicated to be released. The remaining Partial Network (the

• PNI bit ="'1"' and PNSR = "'1"' (received by a PNC leaf node): same as if PNI bit

**[PRS\_Nm\_00338]** dIf the PN Support is enabled, and if a message containing a PNC bit set to 1 is received, and the ECU is interested in this PNC, that PNC shall be

**[PRS\_Nm\_00407]** dIf the PN Support is enabled, and if a message containing a PNC bit set to 0 is received, and the ECU is interested in this PNC, that PNC shall be

**[PRS\_Nm\_00339]** dIf the PN Support is enabled, and if one or more applications are requesting a PNC, and the ECU is interested in this PNC, this PNC shall be considered

**[PRS\_Nm\_00408]** dIf the PN Support is enabled, and if no application of an ECU is requesting a PNC anymore, then this PNC shall be considered as "internally released".c

<span id="page-12-1"></span>**[PRS\_Nm\_00328]** dIf PN support is disabled, then its NM shall ignore any partial networking information contained in the received message.c*[\(RS\\_Nm\\_00150,](#page-5-3) [RS\\_Nm\\_-](#page-5-8)*

<span id="page-12-2"></span>**[PRS\_Nm\_00329]** dIf the PN support is enabled, and the PNI bit in the received NM message is 0, the node's NM shall ignore the partial networking information bytes of

<span id="page-12-3"></span>**[PRS\_Nm\_00331]** dIf the PN support is enabled, the PNI bit is set to 1 and the PNSR bit is set to 0 in the received NM message, NM shall process the Partial Networking

<span id="page-12-4"></span>**[PRS\_Nm\_00409]** dIf synchronized PNC shutdown is enabled, a NM message is received in the role of a top-level PNC/intermediate PNC coordinator on an active coordinated channel and PNI bit and PNSR bit are set to 1, then NM shall ignore the PNSR bit and handle the message as a usual NM message.c*[\(RS\\_Nm\\_02519,](#page-5-9) [RS\\_Nm\\_02548\)](#page-5-7)*

Note: A PN shutdown message (PNI bit = 1 and PNSR bit = 1) should never be received by a top-level/intermediate PNC coordinator on an active coordinated channel, because only a top-level PNC coordinator of a dedicated PNC could initiate a PN shutdown message. This is an error case where an intermediate PNC coordinator transmits a PN shutdown message by accident on an active coordinated channel. A receiving top-level/intermediate PNC coordinator should handle this message as a

13 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

corresponding PNC bits are set to 0) are not affected.

="'1"' and PNSR = "'0"'

considered "externally requested".c*()*

considered "externally released".c*()*

<span id="page-12-0"></span>**4.2.1 Handling of Rx NM messages**

"internally requested".c*()*

*[02517,](#page-5-8) [RS\\_Nm\\_02519\)](#page-5-9)*

the message.c*[\(RS\\_Nm\\_02519\)](#page-5-9)*

Information of the NM message.c*[\(RS\\_Nm\\_02519\)](#page-5-9)*

*()*

<span id="page-13-6"></span>**[PRS\_Nm\_00410]** dIf the PN synchronized shutdown error reaction is enabled and the received NM message is discarded due to [\[PRS\\_Nm\\_00409\]](#page-12-4), then the top-level PNC coordinator shall immediately transmit an NM message with all "'internally requested"' and "'externally requested"' PNCs as Partial Network Information.c*[\(RS\\_Nm\\_02519\)](#page-5-9)*

<span id="page-13-7"></span>**[PRS\_Nm\_00411]** dIf synchronized PNC shutdown is enabled, an NM message is received in the role of an intermediate PNC coordinator on a passive coordinated channel and PNI bit and PNSR bit are set to 1, then NM shall release the indicated PNCs (PNC bits which are set to 1 within the PNC bit vector), reset the PN reset timer and forward the received NM message with PNI bit and PNSR bit set to 1 and the according PNCs

• An intermediate PNC coordinator has to forward the received NM message to all

• Subordinated ECUs could be either further intermediate PNC coordinators and/or

• A PNC leaf node has no special handling upon reception of a PN shutdown message. It just handles the received NM message as specified in [\[PRS\\_Nm\\_00331\]](#page-12-3).

<span id="page-13-5"></span>**[PRS\_Nm\_00340]** dIf the PN support is enabled, and if one PNC is not requested again (relevant PNC bit is not set to 1 again) within [PnResetTime] this PN shall be

<span id="page-13-1"></span>**[PRS\_Nm\_00332]** dIf the PN support is enabled, its NM shall set the value of the

<span id="page-13-2"></span>**[PRS\_Nm\_00333]** dIf the PN support is disabled, its NM shall set the value of the

<span id="page-13-3"></span>**[PRS\_Nm\_00341]** dIf the PN support is enabled, for PNCs that are "internally requested" the corresponding bit in the PNC Request Bit Vector shall be set to 1 before

Constraint: The usage of the CBV is mandatory in case Partial Networking is used.

<span id="page-13-4"></span>**[PRS\_Nm\_00412]** dIf the PN support is enabled, for PNCs that are "'internally requested"' or "'externally requested"' the corresponding bit in the PNC Request Bit Vec-

14 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

Note: PnResetTime is configured to a value greater than NmMsgCycleTime.

set to 1 to all subordinated ECUs.c*[\(RS\\_Nm\\_02519,](#page-5-9) [RS\\_Nm\\_02548\)](#page-5-7)*

remaining communication channels.

considered as "not requested".c*[\(RS\\_Nm\\_02519\)](#page-5-9)*

transmitted PNI bit in the CBV to 1.c*[\(RS\\_Nm\\_02517\)](#page-5-8)*

transmitted PNI bit in the CBV to 0.c*[\(RS\\_Nm\\_02517\)](#page-5-8)*

This must be ensured by configuration in the respective platform.

sending the NM message.c*[\(RS\\_Nm\\_02517\)](#page-5-8)*

<span id="page-13-0"></span>**4.2.2 Handling of Tx NM messages**

PNC leaf nodes.

usual NM message.

Note:

tor shall be set to 1 before sending the NM message in the role of a top-level PNC coordinator or an intermediate PNC coordinator.c*[\(RS\\_Nm\\_02517,](#page-5-8) [RS\\_Nm\\_02548\)](#page-5-7)*

<span id="page-14-5"></span>**[PRS\_Nm\_00413]** dIf synchronized PNC shutdown is enabled and NM detect an transition of PNCs from "'requested"' to "'released"' (independent if externally or internally requested), the corresponding bit of those released PNCs shall be set to 1, the remaining shall be set 0 and the PNSR bit in CBV shall be set to 1 before sending the PN

If communication on the bus is needed i.e. requested, NM messages are sent out. If

<span id="page-14-3"></span>**[PRS\_Nm\_00237]** dNM messages shall be sent periodically in states "Repeat Message" and "Normal Operation" using configured NM Message Cycle Time (NmMsgCy-

**[PRS\_Nm\_00334]** dWhen the "Repeat Message" state is entered because of network request or repeat message request and configured number of immediate NM transmissions is greater than zero (see NmImmediateNmTransmissions), these immediate NM messages shall be transmitted using Immediate NM Cycle Time (see NmImmediateN-

When a NM node does not need the communication on a bus, it will not immediately shut down i.e. switch to Bus-Sleep Mode. Instead, it will first change to the so called Ready Sleep state. This state ensures that any NM node in the NM cluster waits to transition to the Bus-Sleep Mode as long as any other node keeps the NM cluster

<span id="page-14-4"></span>**[PRS\_Nm\_00103]** dIf bus communication is released, the NM algorithm shall perform transition to the Bus-Sleep Mode after a configurable amount of Ready Sleep Time has expired and no new communication request occurs in between and no NM Message

15 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

Note: The Ready Sleep Time depends on the used network, refer to [4.4.](#page-15-0)

no communication is needed i.e. released, sending of NM messages is stopped.

shutdown message.c*[\(RS\\_Nm\\_02517,](#page-5-8) [RS\\_Nm\\_02548\)](#page-5-7)*

<span id="page-14-0"></span>**4.3 Timing behavior**

cleTime).c*[\(RS\\_Nm\\_00047\)](#page-5-10)*

<span id="page-14-2"></span>**4.3.2 Transition to Bus-Sleep Mode**

has been received.c*[\(RS\\_Nm\\_00048,](#page-5-11) [RS\\_Nm\\_00054\)](#page-5-12)*

mCycleTime).c*()*

awake.

<span id="page-14-1"></span>**4.3.1 Sending NM message**

On the transition path from Network to Bus-Sleep Mode, CAN NM and UDP NM introduce Prepare Bus Sleep Mode. The purpose of this state is to ensure that all nodes

<span id="page-15-4"></span>**[PRS\_Nm\_00115]** dThe NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the Wait Bus-Sleep Time. After this time has expired, the Prepare Bus-Sleep Mode shall be left, and the Bus-Sleep Mode shall be entered.c*[\(RS\\_Nm\\_-](#page-5-11)*

Note: Thus the Ready Sleep Time is extended by Wait Bus-Sleep Time (NmWaitBus-SleepTime). The Ready Sleep Time on CAN and Ethernet starts when bus communication is released and it ends NM Timeout Time (NmTimeoutTime) after last NM

<span id="page-15-3"></span>**[PRS\_Nm\_00504]**{DRAFT} dWhen in Prepare Bus-Sleep Mode, and an NM message is received, or the NM is requested for communication, than NM shall enter Network

The following requirements concerns early shutdown. It does only apply to CAN and Ethernet, since on FlexRay always all messages have to be considered (FlexRay can-

**[PRS\_Nm\_00503]**{DRAFT} dIt shall be possible to enable or disable All Nm Messages

**[PRS\_Nm\_00337]** dIf PN support is enabled, and All Nm Messages Keep Awake functionality is disabled, the NM algorithm shall only process messages if they contain at least one bit set to 1 in the PNC Request Bit Vector, that corresponds to a PNC which

In addition to NM message containing data (see Figure 5.1), the FlexRay NM specifies

In fact, the FlexRay NM algorithm is based on periodic NM-Vote messages received by all nodes in the cluster. Reception of a NM-Vote message indicates that the sending

16 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 4.3: NM-Vote message layout**

have time to stop their network activity before the Bus Sleep state is entered.

<span id="page-15-0"></span>**4.4 Networks specifics**

<span id="page-15-1"></span>**4.4.1 CAN and Ethernet**

*[00048,](#page-5-11) [RS\\_Nm\\_00054\)](#page-5-12)*

Mode.c*[\(RS\\_Nm\\_00047\)](#page-5-10)*

not shutdown earlier nodes):

Keep Awake functionality.c*()*

is relevant for the ECU.c*()*

so-called NM-Vote messages.

node wants to keep the NM cluster awake.

**Byte 0** Vote Set to "0"

<span id="page-15-2"></span>**4.4.2 FlexRay**

messages was transmitted or received on the bus.

**[PRS\_Nm\_00116]** dThe NM-Vote message format shall contain a Voting Bit (Vote) with

**[PRS\_Nm\_00117]** dThe FlexRay NM shall be able to separately transmit NM-Data and NM-Vote, or to combine them within one NM message (in either static or dynamic slot).

When the NM-Vote and NM-Data are combined (by Bit OR-ing) within one NM message, the content of the NM-Vote will be combined with the content of the Control Bit

> Active Wakeup

**Table 4.4: Combined NM-Vote and CBV**

Each ECU, which participates in the FlexRay NM, is synchronized to a global time based on periodic repetition of the FlexRay communication cycle. To assure synchronous behaviour of all ECUs in a NM cluster, the FlexRay NM aligns the state changes to a NM Repetition Cycle, which is aligned to a FlexRay communication cycle.

Every transition is bound to repetition cycles (refer to configuration parameter NmRepetitionCycle). Therefore the Ready Sleep Time is defined as the time that starts when a new repetition cycle starts after bus communication has been released and ends

**[PRS\_Nm\_00118]** dThe FlexRay NM shall specify the following cycle configuration

Voting Cycle - number of cycles needed to transmit NM-Vote of every node at

Data Cycle - number of cycles needed to transmit the NM-Data of every node at

Note: Further details can be found in the AUTOSAR SWS FlexRay specifications.

17 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Transmission format shall be configurable (Schedule Variant).c*()*

Partial Network Learning

Network Information

NmReadySleepCnt+1 repetition cycles without any NM-Vote.

Repetition Cycle - number of repetitions of Voting Cycle

the following meaning:

c*()*

Vector Byte.

parameters:

c*()*

least once

least once

**Byte 0** Vote Partial

0 - vote against keeping awake

1 - vote for keeping awake

Management Protocol AUTOSAR FO R22-11

Reserved Reserved Repeat

Message Request

<span id="page-17-0"></span>**4.5 Sequences**

<span id="page-17-1"></span>**4.5.1 Communication request**

**Figure 4.1: Communication request**

18 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Figure 4.2: Communication release**

19 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-18-0"></span>**4.5.2 Communication release**

<span id="page-19-0"></span>**5 Configuration parameters**

**Parameter Description**

<span id="page-19-1"></span>**5.1 NM Message Layout**

<span id="page-19-2"></span>**5.2 Timeout Parameters**

<span id="page-19-3"></span>**5.3 NM local configuration**

**Parameter Description**

This chapter lists all parameters the NM protocol uses.

NodeId Node identifier of local node

UserDataEnabled Enables/disables user data support

NmNidPosition Defines the position of the source node identifier (if used) within

NmCbvPosition Defines the position of the Control Bit Vector (if used) within the

NmTimeOutTime The time for a node between the reception of the last NM mes-

NmWaitBusSleepTime Timeout for bus calm down phase. It denotes the time in sec-

NmReadySleepCnt Ready sleep counter. After NmReadySleepCnt+1 repetition cy-

NmImmediateNmCycleTime Defines the immediate NM message cycle time in seconds used

NmImmediateNmTransmissions Number of immediate NM messages which shall be transmitted

NmDataCycle Number of FlexRay Schedule Cycles needed to transmit NM-Data of all ECUs (FR NM only) NmVotingCycle Number of FlexRay Schedule Cycles needed to transmit NM-Vote of all ECUs (FR NM only) NmRepetitionCycle Number of NM voting cycles where no change of voting behavior is possible (FR NM only) NmScheduleVariant Defines the transmission scheduling variant for sending NM-Vote

PnResetTime Time a PNC is considered reqested externally after the last mes-

20 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

and NM-Data

ceived

NmMsgCycleTime The transmission periodicity of an NM message by a node NmRepeatMessageTime The time for a node to remain in Repeat Message State

sage keeping it awake to the transition to Bus Sleep

in Repeat Message state (CAN NM, UDP NM only)

in Repeat Message state (CAN NM, UDP NM only)

onds how long the NM shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode (CAN NM, UDP NM only).

cles without any NM-Vote, NM enters Bus-Sleep (FR NM only).

sage containing the corresponding bit set to one has been re-

the NM message

NM message

NmMessageLength Specifies the length (in bytes) of the NM message PnEnabled Enables/disables support of partial networking

PnInfoOffset Offset of the PN request information in the NM message PnInfoLength Length of the PN request information in the NM message

**Parameter Description**

SynchronizedPncShutdownEnabled Enable/Disable a synchronized PNC shutdown

21 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-21-0"></span>**6 Protocol usage and guidelines**

No additional guidelines or How-To instructions for implementer. All relevant information already provided in previous chapters.

22 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-22-0"></span>**7 References**

AUTOSAR\_TR\_Glossary

23 of 23 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**References**

<span id="page-22-1"></span>[1] Glossary