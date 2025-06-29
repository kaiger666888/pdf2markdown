• Moved Use Cases chapter to FO RS

• Added Partial Network Learning

• Added PN Shutdown Request Bit

• Updated default positions for CBV

• Changed Document Status from

NetworkManagement

(PNL) bit in CBV

(PNSR) bit in CBV

Final to published

• No content changes

• Initial release

1 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

and NID

Network Management Protocol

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

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

**Document Identification No** 928

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-3-0) 4

[2 Protocol Requirements](#page-5-0) 6

[3 Definition of terms and acronyms](#page-6-0) 7

[4 Protocol specification](#page-8-0) 9

[5 Configuration parameters](#page-18-0) 19

[6 Protocol usage and guidelines](#page-20-0) 21

3 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

[5.1 NM Message Layout](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2 Timeout Parameters](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.3 NM local configuration](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[2.1 Requirements Traceability](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6

[3.1 Acronyms and abbreviations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.2 Definition of terms](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 NM message format](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1 Source Node Identifier](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.2 Control Bit Vector](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.3 User Data](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Partial Networking](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.1 Handling of Rx NM messages](#page-11-0) . . . . . . . . . . . . . . . . . 12 [4.2.2 Handling of Tx NM messages](#page-12-0) . . . . . . . . . . . . . . . . . 13 [4.3 Timing behavior](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3.1 Sending NM message](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . 13 [4.3.2 Transition to Bus-Sleep Mode](#page-13-0) . . . . . . . . . . . . . . . . . . 14 [4.4 Networks specifics](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.4.1 CAN and Ethernet](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.4.2 FlexRay](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.5 Sequences](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.5.1 Communication request](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [4.5.2 Communication release](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18

[1.1 Protocol purpose and objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Applicability of the protocol](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-1) . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3.1 Dependencies to other protocol layers](#page-4-4) . . . . . . . . . . . . . 5 [1.3.2 Dependencies to other standards and norms](#page-4-5) . . . . . . . . . 5 [1.3.3 Dependencies to the Application Layer](#page-4-6) . . . . . . . . . . . . 5

**Table of Contents**

<span id="page-3-0"></span>**1 Introduction and overview**

tions refer to chapter [1.2.2\)](#page-4-2).

(bus) layer.

the AUTOSAR Network Management (NM) protocol.

<span id="page-3-1"></span>**1.1 Protocol purpose and objectives**

up and shutdown their communication stack synchronously.

node initiate the shutdown of the corresponding (partial) network.

of the physical layer of the communication system used.

This protocol specification specifies the format, message sequences and semantics of

NM is intended to work together with an underlying communication stack, independent

The AUTOSAR Network Management is a hardware independent protocol (for limita-

The following figure shows how the NM interfaces with an upper (see [1.3.3\)](#page-4-6) and a lower

**Figure 1.1: NM interfaces**

Main purpose of the NM protocol is to coordinate one or more groups of ECUs to wake

The NM algorithm is based on periodic NM messages, which are received by all nodes in a NM cluster. Reception of NM messages indicates that sending nodes want to keep NM cluster awake. If any node does not need communication any more, it stops sending NM messages, but if NM messages from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM messages are received anymore, every node initiates transition to the sleep mode, the NM

4 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

If any node in the NM cluster requires bus-communication, it can keep the NM cluster

1. One NM instance is associated with only one NM cluster in one network. One

2. The maximum size of the NM message is limited by the used communication bus.

NM algorithm uses services of the underlying communication stack modules to send

Upper layer (e.g. application) uses NM services to request or release a network i.e. to

In addition, the upper layer/module may use the possibility to get informed about

5 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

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

[\[PRS\\_Nm\\_00103\]](#page-13-4) [\[PRS\\_Nm\\_00115\]](#page-13-5)

[\[PRS\\_Nm\\_00103\]](#page-13-4) [\[PRS\\_Nm\\_00115\]](#page-13-5)

[\[PRS\\_Nm\\_00013\]](#page-8-4) [\[PRS\\_Nm\\_00045\]](#page-8-5) [\[PRS\\_Nm\\_00074\]](#page-8-6) [\[PRS\\_Nm\\_00075\]](#page-8-7) [\[PRS\\_Nm\\_00158\]](#page-10-1) [\[PRS\\_Nm\\_00328\]](#page-11-1) [\[PRS\\_Nm\\_00405\]](#page-10-2) [\[PRS\\_Nm\\_00406\]](#page-10-3)

[\[PRS\\_Nm\\_00013\]](#page-8-4) [\[PRS\\_Nm\\_00074\]](#page-8-6)

[\[PRS\\_Nm\\_00328\]](#page-11-1) [\[PRS\\_Nm\\_00332\]](#page-12-3) [\[PRS\\_Nm\\_00333\]](#page-12-4) [\[PRS\\_Nm\\_00341\]](#page-12-5) [\[PRS\\_Nm\\_00412\]](#page-12-6) [\[PRS\\_Nm\\_00413\]](#page-12-7)

[\[PRS\\_Nm\\_00331\]](#page-11-3) [\[PRS\\_Nm\\_00340\]](#page-12-8) [\[PRS\\_Nm\\_00409\]](#page-11-4) [\[PRS\\_Nm\\_00410\]](#page-11-5)

[\[PRS\\_Nm\\_00329\]](#page-11-2) [\[PRS\\_Nm\\_00331\]](#page-11-3) [\[PRS\\_Nm\\_00335\]](#page-10-4) [\[PRS\\_Nm\\_00337\]](#page-10-5) [\[PRS\\_Nm\\_00338\]](#page-10-6) [\[PRS\\_Nm\\_00339\]](#page-11-7) [\[PRS\\_Nm\\_00340\]](#page-12-8) [\[PRS\\_Nm\\_00407\]](#page-10-7) [\[PRS\\_Nm\\_00408\]](#page-11-8) [\[PRS\\_Nm\\_00409\]](#page-11-4) [\[PRS\\_Nm\\_00410\]](#page-11-5) [\[PRS\\_Nm\\_00411\]](#page-11-6)

[\[PRS\\_Nm\\_00332\]](#page-12-3) [\[PRS\\_Nm\\_00333\]](#page-12-4) [\[PRS\\_Nm\\_00341\]](#page-12-5) [\[PRS\\_Nm\\_00412\]](#page-12-6)

[\[PRS\\_Nm\\_00406\]](#page-10-3) [\[PRS\\_Nm\\_00409\]](#page-11-4) [\[PRS\\_Nm\\_00411\]](#page-11-6) [\[PRS\\_Nm\\_00412\]](#page-12-6)

[\[PRS\\_Nm\\_00411\]](#page-11-6)

[\[PRS\\_Nm\\_00413\]](#page-12-7)

[\[PRS\\_Nm\\_00413\]](#page-12-7)

[\[PRS\\_Nm\\_00237\]](#page-13-3)

<span id="page-5-0"></span>**2 Protocol Requirements**

<span id="page-5-1"></span>**2.1 Requirements Traceability**

<span id="page-5-9"></span>**[RS\_Nm\_00047]** NM shall provide a service to

request.

<span id="page-5-10"></span>**[RS\_Nm\_00048]** NM shall put the communication

<span id="page-5-11"></span>**[RS\_Nm\_00054]** There shall be a deterministic

switched off.

configurable

NM-message

and Ethernet

<span id="page-5-5"></span>**[RS\_Nm\_02520]** <Bus>Nm shall evaluate the PNI

<span id="page-5-8"></span>**[RS\_Nm\_02521]** <Bus>Nm shall set the PNI bit to

(optional)

<span id="page-5-4"></span>**[RS\_Nm\_02531]** <Bus>Nm shall be able to

Management shall be

local node identifier to the

bit in the NM message

indicate availability of Partial Network request information

propagate and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate PNC coordinator

Networking on CAN, FlexRay

<span id="page-5-7"></span>**[RS\_Nm\_02518]** No description [\[PRS\\_Nm\\_00328\]](#page-11-1) [\[PRS\\_Nm\\_00329\]](#page-11-2)

6 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-5-2"></span>**[RS\_Nm\_00150]** Specific functions of the Network

<span id="page-5-3"></span>**[RS\_Nm\_02505]** The NM shall optionally set the

<span id="page-5-6"></span>**[RS\_Nm\_02517]** <Bus>Nm shall support Partial

**Requirement Description Satisfied by**

request to keep the bus awake and a service to cancel this

controller into sleep mode if there is no bus communication

time from the point where all nodes agree to go to bus sleep to the point where bus is

<span id="page-6-0"></span>**3 Definition of terms and acronyms**

<span id="page-6-1"></span>**3.1 Acronyms and abbreviations**

**Abbreviation / Acronym Description**

FR FlexRay

<span id="page-6-2"></span>**3.2 Definition of terms**

**Term Description**

CAN Controller Area Network CBV Control Bit Vector

PNC Partial Network Cluster PNI Partial Network Information PNL Partial Network Learning UDP User Datagram Protocol UDPNM UDP Network Management

MTU Maximum Transmission Unit NM Network Management PN Partial Network

Bus-Sleep Mode In this state no NM message is sent

FlexRay communication cycle Part of FlexRay communication schedule consisting of time slots

NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM Message Refers to the payload transmitted on the bus. It contains the User

Normal Operation In this state the node is sending periodic NM messages in order to keep a NM cluster awake Repeat Message State This state ensures that transition, through a repetitive transmission

Repeat Message Request Request (received internally or externally via an NM message) to

NM Node A ECU (electornic controll unit) which is connected to one or more

NM instance A NM instance represents the current status of one NM cluster in-

Internal Request Communication request via a NM node internal (request by appli-

7 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

transition back to the Repeat Message State

Node Identifier.

the bus

Passive wakeup A wakeup triggered by an external request Active wakeup A wakeup triggered by an internal request

NM clusters

side one NM node External Request Communication request via received NM message

cation / uppler layer)

PN info Represent the Partial Network information in a NM frame PN info range Represent the length of a Partial Network information in bytes PN bit One bit with represent a particular Partial Network in the Partial

Network Info Range

cific time slot in one communication cycle.

(static or dynamic). Each FlexRay message is assigned to a spe-

Data as well as the Control Bit Vector and may contain the Source

of NM messages, to normal operation is visible for other nodes on

way in the network and that handles at least one PNC as actively coordinated on all assigned channels. If synchronized PNC shutdown is enabled, the top-level PNC coordinator triggers for these PNCs the shutdown, if no other ECU in the network request them.

way in the network and that handles at least one PNC as passively coordinated on at least one assigned channel. If synchronized PNC shutdown is enabled, it forwards received shutdown requests for these PNCs to the corresponding actively coordinated channels

PNC coordinator nor as an intermediate PNC coordinator. It act as an ECU without a PNC gateway in the network and process PN

indicate a synchronized PNC shutdown across the PN topology. A PN shutdown message is an NM message which has PNSR bit in the control bit vector and all PNCs which are indicated for a

An intermediate PNC coordinator which receive a PN shutdown message and forward the PN information as PN shutdown mes-

Note: An intermediate PNC coordinator has to forward the PN information of received PN shutdown message as fast as possible to ensure a nearly synchronized shutdown of the affected

**Term Description**

Top-level PNC coordinator The top-level PNC coordinator is an ECU that acts as PNC gate-

Intermediate PNC coordinator An intermediate PNC coordinator is an ECU that acts as PNC gate-

PN shutdown message A top-level PNC coordinator transmit PN shutdown messages to

synchronized shutdown set to '1'.

sage on the affected channels.

PNCs across the PN topology.

8 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

and starts their shutdown accordingly. Subordinated PNC node A subordinated PNC node is an ECU that act neither as top-level

shutdown message as usual NM messages.

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 4.1: NM message layout**

**[PRS\_Nm\_00076]** dThe length of a NM message shall not exceed the MTU of the

**[PRS\_Nm\_00077]** dThe length (in bytes) of the user data in a NM message shall be

<span id="page-8-6"></span>**[PRS\_Nm\_00074]** dThe location of the source node identifier shall be configurable to position Byte 0 or Byte 1 or Off (default: Byte 1). For FlexRay the source node identifier shall only be configurable to position Byte 1 or Off (default: Byte 1).c*[\(RS\\_Nm\\_00150,](#page-5-2)*

<span id="page-8-4"></span>**[PRS\_Nm\_00013]** dThe source node identifier shall be available (set to a configurable value) unless the location of the source node identifier is set to Off.c*[\(RS\\_Nm\\_00150,](#page-5-2)*

<span id="page-8-7"></span>**[PRS\_Nm\_00075]** dThe location of the Control Bit Vector shall be configurable to position Byte 0 or Byte 1 or Off (default: Byte 0). For FlexRay the Control Bit Vector shall

9 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

be non-configurable and always be set to position Byte 0.c*[\(RS\\_Nm\\_00150\)](#page-5-2)*

<span id="page-8-5"></span>**[PRS\_Nm\_00045]** dThe Control Bit Vector shall consist of:

0: Repeat Message State not requested

1: Repeat Message State requested

• Bit 0: Repeat Message Request

<span id="page-8-0"></span>**4 Protocol specification**

underlying physical transport layer.c*()*

configured by [UserDataLength].c*()*

<span id="page-8-2"></span>**4.1.1 Source Node Identifier**

*[RS\\_Nm\\_02505\)](#page-5-3)*

*[RS\\_Nm\\_02505\)](#page-5-3)*

<span id="page-8-3"></span>**4.1.2 Control Bit Vector**

**Byte 0** Control Bit Vector (default) **Byte 1** Source Node Identifier (default)

**Byte 2** User data 0 **Byte 3** User data 1 **Byte 4** User data 2 **Byte 5** User data 3 **...** ... **Byte n** User data n-2

<span id="page-8-1"></span>**4.1 NM message format**

0: NM message does not contain synchronized Partial Network shutdown

1: NM message does contain synchronized Partial Network shutdown re-

0: Start of synchronized shutdown is not requested by main coordinator

1: Start of synchronized shutdown is requested by main coordinator

0: NM message contains no Partial Network request information

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Reserved PN Shut-

down Request Bit

Repeat Message Request

Active Wakeup

**Table 4.2: CBV layout**

10 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

1: NM message contains Partial Network request information

0: Node has not woken up the network (passive wakeup)

1: Node has woken up the network (active wakeup)

• Bit 1: PN Shutdown Request Bit (PNSR)

quest for at least one PNC

• Bit 4: Active Wakeup Bit

c*[\(RS\\_Nm\\_00150\)](#page-5-2)*

<span id="page-9-0"></span>**4.1.3 User Data**

**Byte 0/1** Reserved Partial

• Bit 3: NM Coordinator Sleep Ready Bit

• Bit 5: Partial Network Learning Bit (PNL)

0: PNC learning is not requested

• Bit 6: Partial Network Information Bit (PNI)

• Bits 2,7 are reserved for future extensions

Network Information

0: Disabled/Reserved for future usage

Partial Network Learning

Note: For FlexRay bit 7 is used as the Vote bit in certain schedule variants.

Note: Bit 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

User Data is considered all data not being part of CBV and NID.

1: PNC learning is requested

request

<span id="page-10-1"></span>**[PRS\_Nm\_00158]** dIt shall be possible to enable or disable the support of NM user

<span id="page-10-2"></span>**[PRS\_Nm\_00405]** dIt shall be possible to enable or disable the PN support (PN feature

<span id="page-10-3"></span>**[PRS\_Nm\_00406]**{DRAFT} dIt shall be possible to enable or disable the handling of synchronized PNC shutdown (handling is optional). If handling is enabled, then also

<span id="page-10-4"></span>**[PRS\_Nm\_00335]** dNodes participating in the communication of partial networking shall be pre-configured with the offset and range (in bytes) of the Partial Network Infor-

Every bit (PN bit) of the PN Info Range represents one Partial Network. The following

requested. If the bit is set to 0 there is no request for this PN.

• PNI bit ="'1"' and PNSR = "'0"': If the PN bit is set to 1 the Partial Network is

• PNI bit ="'1"' and PNSR = "'1"' (received by a top-level PNC coordinator): discard the PN information, because a top-level PNC coordinator should never receive a PN shutdown request. This is an error case, were an intermediate PNC coordinator or subordinated PNC node set the PNSR bit within the Nm message by

• PNI bit ="'1"' and PNSR = "'1"' (received by an intermediate PNC coordinator): All the Partial Network were the corresponding PN bits in PN info are set to 1 are indicated to be released. The remaining Partial Network (the corresponding PN

• PNI bit ="'1"' and PNSR = "'1"' (received by a subordinated PNC node): same as

<span id="page-10-5"></span>**[PRS\_Nm\_00337]** dIf PN support is enabled, the NM algorithm shall only process messages containing PN request information if they contain at least one bit set to 1 that

Note: Relevance means all PNC where the ECU is interested in (e.g. configured

<span id="page-10-6"></span>**[PRS\_Nm\_00338]** dIf a message containing a PNC bit set to 1 is received, that PNC

<span id="page-10-7"></span>**[PRS\_Nm\_00407]**{DRAFT} dIf a message containing a PNC bit set to 0 is received,

11 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

corresponds to a PNC which is relevant for the ECU.c*[\(RS\\_Nm\\_02520\)](#page-5-5)*

that PNC shall be considered "externally released".c*[\(RS\\_Nm\\_02520\)](#page-5-5)*

shall be considered "externally requested".c*[\(RS\\_Nm\\_02520\)](#page-5-5)*

PN support shall be enabled.c*[\(RS\\_Nm\\_00150,](#page-5-2) [RS\\_Nm\\_02531\)](#page-5-4)*

data (NM user data is optional).c*[\(RS\\_Nm\\_00150\)](#page-5-2)*

mation within the NM message.c*[\(RS\\_Nm\\_02520\)](#page-5-5)*

<span id="page-10-0"></span>**4.2 Partial Networking**

is optional).c*[\(RS\\_Nm\\_00150\)](#page-5-2)*

interpretation has to be considered:

bits are set to 0) are not affected.

if PNI bit ="'1"' and PNSR = "'0"'

accident.

PNCs).

Note:

<span id="page-11-7"></span>**[PRS\_Nm\_00339]** dIf one or more applications are requesting a PNC this PNC shall

<span id="page-11-8"></span>**[PRS\_Nm\_00408]**{DRAFT} dIf no application of an ECU requesting a PNC anymore,

<span id="page-11-1"></span>**[PRS\_Nm\_00328]** dIf PN support is disabled on a specific node, then its NM shall ignore any partial networking information contained in the received message.c*[\(RS\\_-](#page-5-2)*

<span id="page-11-2"></span>**[PRS\_Nm\_00329]** dIf the PN support is enabled on a specific node and the PNI bit in the received NM message is 0, the node's NM shall ignore the partial networking

<span id="page-11-3"></span>**[PRS\_Nm\_00331]** dIf the PN support is enabled, the PNI bit is set to 1 and the PNSR bit is set to 0 in the received NM message, NM shall process the Partial Networking

<span id="page-11-4"></span>**[PRS\_Nm\_00409]**{DRAFT} dIf synchronized PNC shutdown is enabled, a NM message is received in the role of a top-level PNC coordinator and PNI bit and PNSR bit are set to 1, then NM shall discard the NM message.c*[\(RS\\_Nm\\_02518,](#page-5-7) [RS\\_Nm\\_02520,](#page-5-5)*

Note: A PN shutdown message (PNI bit = 1 and PNSR bit = 1) should never be received by a top-level PNC coordinator, because only the top-level PNC coordinator could initiate a PN shutdown message. This is an error case were an intermediate PNC coordinator or a subordinated PNC transmit a PN shutdown message by accident to top-level PNC coordinator. Therefore the top-level PNC coordinator shall discard

<span id="page-11-5"></span>**[PRS\_Nm\_00410]**{DRAFT} dIf the PN synchronized shutdown error reaction is enabled and the received NM message is discarded due to [\[PRS\\_Nm\\_00409\]](#page-11-4), then the top-level PNC coordinator shall immediately transmit an NM message with all "'internally requested"' and "'externally requested"' PNCs as Partial Network Information.c

<span id="page-11-6"></span>**[PRS\_Nm\_00411]**{DRAFT} dIf synchronized PNC shutdown is enabled, a NM message is received in the role of an intermediate PNC coordinator and PNI bit and PNSR bit are set to 1, then NM shall release the indicated PNCs (PN bits which are set to 1 within the PN info), reset the PN reset timer and forward the received NM message with PNI bit and PNSR bit set to 1 and the according PNCs set to 1 to all subordinated

12 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

information bytes of the message.c*[\(RS\\_Nm\\_02518,](#page-5-7) [RS\\_Nm\\_02520\)](#page-5-5)*

Information of the NM message.c*[\(RS\\_Nm\\_02518,](#page-5-7) [RS\\_Nm\\_02520\)](#page-5-5)*

then this PNC shall be considered as "internally released".c*[\(RS\\_Nm\\_02520\)](#page-5-5)*

be considered "internally requested".c*[\(RS\\_Nm\\_02520\)](#page-5-5)*

<span id="page-11-0"></span>**4.2.1 Handling of Rx NM messages**

*[RS\\_Nm\\_02531\)](#page-5-4)*

the NM message.

Note:

*[\(RS\\_Nm\\_02518,](#page-5-7) [RS\\_Nm\\_02520\)](#page-5-5)*

ECUs.c*[\(RS\\_Nm\\_02518,](#page-5-7) [RS\\_Nm\\_02520,](#page-5-5) [RS\\_Nm\\_02531\)](#page-5-4)*

*[Nm\\_00150,](#page-5-2) [RS\\_Nm\\_02517,](#page-5-6) [RS\\_Nm\\_02518\)](#page-5-7)*

• An intermediate PNC coordinator has to forward the received NM message to all

• Subordinated ECUs could be either further intermediate PNC coordinators and/or

• A subordinated PNC node has no special handling upon reception of a PN shutdown message. It just handle the received NM message as specified in

<span id="page-12-8"></span>**[PRS\_Nm\_00340]** dIf one PNC is not requested again (relevant PNC bit is not set to 1 again) within [PnResetTime] this PN shall be considered as "not requested".c*[\(RS\\_-](#page-5-7)*

<span id="page-12-3"></span>**[PRS\_Nm\_00332]** dIf the PN support is enabled in a node, its NM shall set the value

<span id="page-12-4"></span>**[PRS\_Nm\_00333]** dIf the PN support is disabled in a node, its NM shall set the value

<span id="page-12-5"></span>**[PRS\_Nm\_00341]** dFor PNCs that are "internally requested" the corresponding bit in the PN request information shall be set to 1 before sending the NM message.c*[\(RS\\_-](#page-5-6)*

Constraint: The usage of the CBV is mandatory in case Partial Networking is used.

<span id="page-12-6"></span>**[PRS\_Nm\_00412]**{DRAFT} dFor PNCs that are "'internally requested"' or "'externally requested"' the corresponding bit in the PN request information shall be set to 1 before sending the NM message in the role of a top-level PNC coordinator or an intermediate

<span id="page-12-7"></span>**[PRS\_Nm\_00413]**{DRAFT} dIf synchronized PNC shutdown is enabled and NM detect an transition of PNCs from "'requested"' to "'released"' (independent if externally or internally requested), the corresponding bit of those released PNCs shall be set to 1, the remaining shall be set 0 and the PNSR bit in CBV shall be set to 1 before sending

If communication on the bus is needed i.e. requested, NM messages are sent out. If

13 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

no communication is needed i.e. released, sending of NM messages is stopped.

the PN shutdown message.c*[\(RS\\_Nm\\_02517,](#page-5-6) [RS\\_Nm\\_02521,](#page-5-8) [RS\\_Nm\\_02531\)](#page-5-4)*

of the transmitted PNI bit in the CBV to 1.c*[\(RS\\_Nm\\_02517,](#page-5-6) [RS\\_Nm\\_02521\)](#page-5-8)*

of the transmitted PNI bit in the CBV to 0.c*[\(RS\\_Nm\\_02517,](#page-5-6) [RS\\_Nm\\_02521\)](#page-5-8)*

This must be ensured by configuration in the respective platform.

PNC coordinator.c*[\(RS\\_Nm\\_02517,](#page-5-6) [RS\\_Nm\\_02521,](#page-5-8) [RS\\_Nm\\_02531\)](#page-5-4)*

remaining communication channels.

subordinated PNC nodes.

<span id="page-12-0"></span>**4.2.2 Handling of Tx NM messages**

[\[PRS\\_Nm\\_00331\]](#page-11-3).

*[Nm\\_02518,](#page-5-7) [RS\\_Nm\\_02520\)](#page-5-5)*

*[Nm\\_02517,](#page-5-6) [RS\\_Nm\\_02521\)](#page-5-8)*

<span id="page-12-1"></span>**4.3 Timing behavior**

<span id="page-12-2"></span>**4.3.1 Sending NM message**

<span id="page-13-3"></span>**[PRS\_Nm\_00237]** dNM messages shall be sent periodically in states "Repeat Message" and "Normal Operation" using configured NM Message Cycle Time (NmMsgCy-

**[PRS\_Nm\_00334]** dWhen the "Repeat Message" state is entered because of network request or repeat message request and configured number of immediate NM transmissions is greater than zero (see NmImmediateNmTransmissions), these immediate NM messages shall be transmitted using Immediate NM Cycle Time (see NmImmediateN-

**[PRS\_Nm\_00102]** dThe NM messages shall be sent in the "Repeat Message" state for a configurable amount of time determined by the NM Repeat Message Time (see NmRepeatMessageTime). After this time has expired, the "Repeat Message" state

When a NM node does not need the communication on a bus, it will not immediately shut down i.e. switch to Bus-Sleep Mode. Instead, it will first change to the so called Ready Sleep state. This state ensures that any NM node in the NM cluster waits to transition to the Bus-Sleep Mode as long as any other node keeps the NM cluster

<span id="page-13-4"></span>**[PRS\_Nm\_00103]** dIf bus communication is released, the NM algorithm shall perform transition to the Bus-Sleep Mode after a configurable amount of Ready Sleep Time has expired and no new communication request occurs in between and no NM Message

On the transition path from Network to Bus-Sleep Mode, CAN NM and UDP NM introduce Prepare Bus Sleep Mode. The purpose of this state is to ensure that all nodes

<span id="page-13-5"></span>**[PRS\_Nm\_00115]** dThe NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the Wait Bus-Sleep Time. After this time has expired, the Prepare Bus-Sleep Mode shall be left, and the Bus-Sleep Mode shall be entered.c*[\(RS\\_Nm\\_-](#page-5-10)*

Note: Thus the Ready Sleep Time is extended by Wait Bus-Sleep Time (NmWaitBus-SleepTime). The Ready Sleep Time on CAN and Ethernet starts when bus commu-

14 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

have time to stop their network activity before the Bus Sleep state is entered.

Note: The Ready Sleep Time depends on the used network, refer to [4.4.](#page-13-1)

cleTime).c*[\(RS\\_Nm\\_00047\)](#page-5-9)*

<span id="page-13-0"></span>**4.3.2 Transition to Bus-Sleep Mode**

<span id="page-13-1"></span>**4.4 Networks specifics**

<span id="page-13-2"></span>**4.4.1 CAN and Ethernet**

*[00048,](#page-5-10) [RS\\_Nm\\_00054\)](#page-5-11)*

has been received.c*[\(RS\\_Nm\\_00048,](#page-5-10) [RS\\_Nm\\_00054\)](#page-5-11)*

mCycleTime).c*()*

shall be left.c*()*

awake.

nication is released and it ends NM Timeout Time (NmTimeoutTime) after last NM

In addition to NM message containing data (see Figure 5.1), the FlexRay NM specifies

In fact, the FlexRay NM algorithm is based on periodic NM-Vote messages received by all nodes in the cluster. Reception of a NM-Vote message indicates that the sending

**[PRS\_Nm\_00116]** dThe NM-Vote message format shall contain a Voting Bit (Vote) with

**[PRS\_Nm\_00117]** dThe FlexRay NM shall be able to separately transmit NM-Data and NM-Vote, or to combine them within one NM message (in either static or dynamic slot).

When the NM-Vote and NM-Data are combined (by Bit OR-ing) within one NM message, the content of the NM-Vote will be combined with the content of the Control Bit

> Active Wakeup

**Table 4.4: Combined NM-Vote and CBV**

Each ECU, which participates in the FlexRay NM, is synchronized to a global time based on periodic repetition of the FlexRay communication cycle. To assure synchronous behaviour of all ECUs in a NM cluster, the FlexRay NM aligns the state changes to a NM Repetition Cycle, which is aligned to a FlexRay communication cycle.

Every transition is bound to repetition cycles (refer to configuration parameter NmRepetitionCycle). Therefore the Ready Sleep Time is defined as the time that starts when

15 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Reserved Reserved Repeat

Message Request

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 4.3: NM-Vote message layout**

messages was transmitted or received on the bus.

<span id="page-14-0"></span>**4.4.2 FlexRay**

so-called NM-Vote messages.

the following meaning:

c*()*

Vector Byte.

**Byte 0** Vote Partial

node wants to keep the NM cluster awake.

0 - vote against keeping awake

1 - vote for keeping awake

**Byte 0** Vote Set to "0"

Transmission format shall be configurable (Schedule Variant).c*()*

Partial Network Learning

Network Information

a new repetition cycle starts after bus communication has been released and ends

**[PRS\_Nm\_00118]** dThe FlexRay NM shall specify the following cycle configuration

Voting Cycle - number of cycles needed to transmit NM-Vote of every node at

Data Cycle - number of cycles needed to transmit the NM-Data of every node at

16 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

NmReadySleepCnt+1 repetition cycles without any NM-Vote.

Repetition Cycle - number of repetitions of Voting Cycle

parameters:

c*()*

least once

least once

<span id="page-16-0"></span>**4.5 Sequences**

<span id="page-16-1"></span>**4.5.1 Communication request**

**Figure 4.1: Communication request**

17 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Figure 4.2: Communication release**

18 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-17-0"></span>**4.5.2 Communication release**

<span id="page-18-0"></span>**5 Configuration parameters**

**Parameter Description**

<span id="page-18-1"></span>**5.1 NM Message Layout**

<span id="page-18-2"></span>**5.2 Timeout Parameters**

**Parameter Description**

This chapter lists all parameters the NM protocol uses.

NodeId Node identifier of local node

UserDataEnabled Enables/disables user data support

NmNidPosition Defines the position of the source node identifier (if used) within

NmCbvPosition Defines the position of the Control Bit Vector (if used) within the

UserDataLength Specifies the length (in bytes) of the user data information in the

NmTimeOutTime The time for a node between the reception of the last NM mes-

NmWaitBusSleepTime Timeout for bus calm down phase. It denotes the time in sec-

NmReadySleepCnt Ready sleep counter. After NmReadySleepCnt+1 repetition cy-

NmImmediateNmCycleTime Defines the immediate NM message cycle time in seconds used

NmImmediateNmTransmissions Number of immediate NM messages which shall be transmitted

NmDataCycle Number of FlexRay Schedule Cycles needed to transmit NM-Data of all ECUs (FR NM only) NmVotingCycle Number of FlexRay Schedule Cycles needed to transmit NM-Vote of all ECUs (FR NM only) NmRepetitionCycle Number of NM voting cycles where no change of voting behavior is possible (FR NM only) NmScheduleVariant Defines the transmission scheduling variant for sending NM-Vote

PnResetTime Time a PNC is considered reqested externally after the last mes-

19 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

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

NM message PnEnabled Enables/disables support of partial networking

PnInfoOffset Offset of the PN request information in the NM message PnInfoLength Length of the PN request information in the NM message

<span id="page-19-0"></span>**5.3 NM local configuration**

**Parameter Description**

PnSyncShutdownErrorReactionEnabled Enable/Disable the reaction of a top-level PNC coordinator

20 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

SynchronizedPncShutdownEnabled Enable/Disable a synchronized PNC shutdown

upon a received PN shutdown message

<span id="page-20-0"></span>**6 Protocol usage and guidelines**

No additional guidelines or How-To instructions for implementer. All relevant information already provided in previous chapters.

21 of 21 Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol