Network Management Protocol

• Updated default positions for CBV

• Changed Document Status from

**Document Title** Specification of the AUTOSAR

**Document Change History**

— AUTOSAR CONFIDENTIAL —

and NID

Final to published

• No content changes

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

1 of 18

**Document Identification No** 928

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 18

writing from the publisher.

[1 Introduction and overview](#page-3-0) 4

[2 Use Cases](#page-5-0) 6

[3 Protocol Requirements](#page-6-0) 7

[4 Definition of terms and acronyms](#page-7-0) 8

[5 Protocol specification](#page-8-0) 9

[6 Configuration parameters](#page-16-0) 17

[7 Protocol usage and guidelines](#page-17-0) 18

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

[6.1 NM Message Layout](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [6.2 Timeout Parameters](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[3.1 Requirements Traceability](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Acronyms and abbreviations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Definition of terms](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[5.1 NM message format](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.1.1 Source Node Identifier](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9 [5.1.2 Control Bit Vector](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.1.3 User Data](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2 Partial Networking](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.2.1 Handling of Rx NM messages](#page-10-0) . . . . . . . . . . . . . . . . . 11 [5.2.2 Handling of Tx NM messages](#page-10-1) . . . . . . . . . . . . . . . . . 11 [5.3 Timing behavior](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.3.1 Sending NM message](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . 12 [5.3.2 Transition to Bus-Sleep Mode](#page-11-2) . . . . . . . . . . . . . . . . . . 12 [5.4 Networks specifics](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4.1 CAN and Ethernet](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4.2 FlexRay](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 Sequences](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.5.1 Communication request](#page-14-1) . . . . . . . . . . . . . . . . . . . . . 15 [5.5.2 Communication release](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16

[1.1 Protocol purpose and objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Applicability of the protocol](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-1) . . . . . . . . . . . . . . . . . . 5 [1.2.2 Limitations](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3.1 Dependencies to other protocol layers](#page-4-4) . . . . . . . . . . . . . 5 [1.3.2 Dependencies to other standards and norms](#page-4-5) . . . . . . . . . 5 [1.3.3 Dependencies to the Application Layer](#page-4-6) . . . . . . . . . . . . 5

**Table of Contents**

3 of 18

<span id="page-3-0"></span>**1 Introduction and overview**

tions refer to chapter [1.2.2\)](#page-4-2).

(bus) layer.

4 of 18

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

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

If any node in the NM cluster requires bus-communication, it can keep the NM cluster

1. One NM instance is associated with only one NM cluster in one network. One

2. The maximum size of the NM message is limited by the used communication bus.

NM algorithm uses services of the underlying communication stack modules to send

Upper layer (e.g. application) uses NM services to request or release a network i.e. to

In addition, the upper layer/module may use the possibility to get informed about

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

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

5 of 18

If there is no communication need in a NM cluster, the NM protocol ensures that all NM nodes synchronously

communication, the NM protocol ensures that all required

communication/function domains to allow for turning off network communication across multiple ECUs in case their provided functions are not required under certain conditions. Other ECUs can continue to communicate on the same bus channels. Additionally use NM messages to communicate the request/release information of a partial network cluster between the participating ECUs.

initiate a start-up of a NM cluster, however is able to be woken up if any other node initiates a start-up. This eliminates unnecessary communication and reduces bus and buffer overhead. Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

that only fault tolerant nodes control shutdown.

If at least one NM node in a NM cluster needs

Support of partial network by defining

This chapter describes the use cases which can be realized by an environment of an

enter sleep mode.

**0004** Passive mode NM node configured as Passive node is not able to

— AUTOSAR CONFIDENTIAL —

NM nodes remain awake.

ECU which implements the Network Management Protocol.

*ID Name Description*

cluster awake

shutdown

network

<span id="page-5-0"></span>**2 Use Cases**

**0001** Synchronous

**0002** Keep NM

**0003** Partial

6 of 18

[\[PRS\\_Nm\\_00103\]](#page-11-4) [\[PRS\\_Nm\\_00115\]](#page-12-3)

[\[PRS\\_Nm\\_00103\]](#page-11-4) [\[PRS\\_Nm\\_00115\]](#page-12-3)

[\[PRS\\_Nm\\_00013\]](#page-8-4) [\[PRS\\_Nm\\_00045\]](#page-8-5) [\[PRS\\_Nm\\_00074\]](#page-8-6) [\[PRS\\_Nm\\_00075\]](#page-8-7) [\[PRS\\_Nm\\_00158\]](#page-9-2) [\[PRS\\_Nm\\_00328\]](#page-10-2)

[\[PRS\\_Nm\\_00013\]](#page-8-4) [\[PRS\\_Nm\\_00074\]](#page-8-6)

[\[PRS\\_Nm\\_00328\]](#page-10-2) [\[PRS\\_Nm\\_00332\]](#page-10-3) [\[PRS\\_Nm\\_00333\]](#page-10-4) [\[PRS\\_Nm\\_00341\]](#page-10-5)

[\[PRS\\_Nm\\_00331\]](#page-10-7) [\[PRS\\_Nm\\_00340\]](#page-10-8)

[\[PRS\\_Nm\\_00329\]](#page-10-6) [\[PRS\\_Nm\\_00331\]](#page-10-7) [\[PRS\\_Nm\\_00335\]](#page-9-4) [\[PRS\\_Nm\\_00337\]](#page-10-9) [\[PRS\\_Nm\\_00338\]](#page-10-10) [\[PRS\\_Nm\\_00339\]](#page-10-11)

[\[PRS\\_Nm\\_00332\]](#page-10-3) [\[PRS\\_Nm\\_00333\]](#page-10-4)

[\[PRS\\_Nm\\_00237\]](#page-11-3)

[\[PRS\\_Nm\\_00405\]](#page-9-3)

[\[PRS\\_Nm\\_00340\]](#page-10-8)

[\[PRS\\_Nm\\_00341\]](#page-10-5)

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-6-0"></span>**3 Protocol Requirements**

<span id="page-6-1"></span>**3.1 Requirements Traceability**

<span id="page-6-8"></span>**[RS\_Nm\_00047]** NM shall provide a service to

request.

<span id="page-6-9"></span>**[RS\_Nm\_00048]** NM shall put the communication

<span id="page-6-10"></span>**[RS\_Nm\_00054]** There shall be a deterministic

switched off.

configurable

NM-message

and Ethernet

<span id="page-6-4"></span>**[RS\_Nm\_02520]** <Bus>Nm shall evaluate the PNI

<span id="page-6-7"></span>**[RS\_Nm\_02521]** <Bus>Nm shall set the PNI bit to

7 of 18

Management shall be

local node identifier to the

bit in the NM message

indicate availability of Partial Network request information

Networking on CAN, FlexRay

<span id="page-6-6"></span>**[RS\_Nm\_02518]** No description [\[PRS\\_Nm\\_00328\]](#page-10-2) [\[PRS\\_Nm\\_00329\]](#page-10-6)

— AUTOSAR CONFIDENTIAL —

<span id="page-6-2"></span>**[RS\_Nm\_00150]** Specific functions of the Network

<span id="page-6-3"></span>**[RS\_Nm\_02505]** The NM shall optionally set the

<span id="page-6-5"></span>**[RS\_Nm\_02517]** <Bus>Nm shall support Partial

**Requirement Description Satisfied by**

request to keep the bus awake and a service to cancel this

controller into sleep mode if there is no bus communication

time from the point where all nodes agree to go to bus sleep to the point where bus is

<span id="page-7-0"></span>**4 Definition of terms and acronyms**

<span id="page-7-1"></span>**4.1 Acronyms and abbreviations**

**Abbreviation / Acronym Description**

FR FlexRay

<span id="page-7-2"></span>**4.2 Definition of terms**

8 of 18

**Term Description**

CAN Controller Area Network CBV Control Bit Vector

PNC Partial Network Cluster PNI Partial Network Information UDP User Datagram Protocol UDPNM UDP Network Management

MTU Maximum Transmission Unit NM Network Management PN Partial Network

Bus-Sleep Mode In this state no NM message is sent

FlexRay communication cycle Part of FlexRay communication schedule consisting of time slots

NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM Message Refers to the payload transmitted on the bus. It contains the User

Normal Operation In this state the node is sending periodic NM messages in order to keep a NM cluster awake Repeat Message State This state ensures that transition, through a repetitive transmission

Repeat Message Request Request (received internally or externally via an NM message) to

NM Node A ECU (electornic controll unit) which is connected to one or more

NM instance A NM instance represents the current status of one NM cluster in-

Internal Request Communication request via a NM node internal (request by appli-

— AUTOSAR CONFIDENTIAL —

transition back to the Repeat Message State

Node Identifier.

the bus

Passive wakeup A wakeup triggered by an external request Active wakeup A wakeup triggered by an internal request

NM clusters

side one NM node External Request Communication request via received NM message

cation / uppler layer)

cific time slot in one communication cycle.

(static or dynamic). Each FlexRay message is assigned to a spe-

Data as well as the Control Bit Vector and may contain the Source

of NM messages, to normal operation is visible for other nodes on

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 5.1: NM message layout**

**[PRS\_Nm\_00076]** dThe length of a NM message shall not exceed the MTU of the

**[PRS\_Nm\_00077]** dThe length (in bytes) of the user data in a NM message shall be

<span id="page-8-6"></span>**[PRS\_Nm\_00074]** dThe location of the source node identifier shall be configurable to position Byte 0 or Byte 1 or Off (default: Byte 1). For FlexRay the source node identifier shall only be configurable to position Byte 1 or Off (default: Byte 1).c*[\(RS\\_Nm\\_00150,](#page-6-2)*

<span id="page-8-4"></span>**[PRS\_Nm\_00013]** dThe source node identifier shall be available (set to a configurable value) unless the location of the source node identifier is set to Off.c*[\(RS\\_Nm\\_00150,](#page-6-2)*

<span id="page-8-7"></span>**[PRS\_Nm\_00075]** dThe location of the Control Bit Vector shall be configurable to position Byte 0 or Byte 1 or Off (default: Byte 0). For FlexRay the Control Bit Vector shall

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

be non-configurable and always be set to position Byte 0.c*[\(RS\\_Nm\\_00150\)](#page-6-2)*

<span id="page-8-5"></span>**[PRS\_Nm\_00045]** dThe Control Bit Vector shall consist of:

0: Repeat Message State not requested

1: Repeat Message State requested

• Bit 0: Repeat Message Request

<span id="page-8-0"></span>**5 Protocol specification**

underlying physical transport layer.c*()*

configured by [UserDataLength].c*()*

<span id="page-8-2"></span>**5.1.1 Source Node Identifier**

*[RS\\_Nm\\_02505\)](#page-6-3)*

*[RS\\_Nm\\_02505\)](#page-6-3)*

9 of 18

<span id="page-8-3"></span>**5.1.2 Control Bit Vector**

**Byte 0** Control Bit Vector (default) **Byte 1** Source Node Identifier (default)

**Byte 2** User data 0 **Byte 3** User data 1 **Byte 4** User data 2 **Byte 5** User data 3 **...** ... **Byte n** User data n-2

<span id="page-8-1"></span>**5.1 NM message format**

• Bit 3: NM Coordinator Sleep Ready Bit

• Bit 6: Partial Network Information Bit (PNI)

• Bits 1,2,5,7 are reserved for future extensions

0: Disabled/Reserved for future usage

**Byte 0/1** Reserved PNI Reserved Active

data (NM user data is optional).c*[\(RS\\_Nm\\_00150\)](#page-6-2)*

mation within the NM message.c*[\(RS\\_Nm\\_02520\)](#page-6-4)*

• Bit 4: Active Wakeup Bit

c*[\(RS\\_Nm\\_00150\)](#page-6-2)*

<span id="page-9-0"></span>**5.1.3 User Data**

<span id="page-9-1"></span>**5.2 Partial Networking**

is optional).c*[\(RS\\_Nm\\_00150\)](#page-6-2)*

10 of 18

0: Start of synchronized shutdown is not requested by main coordinator

1: Start of synchronized shutdown is requested by main coordinator

0: NM message contains no Partial Network request information

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Wakeup

**Table 5.2: CBV layout**

<span id="page-9-2"></span>**[PRS\_Nm\_00158]** dIt shall be possible to enable or disable the support of NM user

<span id="page-9-3"></span>**[PRS\_Nm\_00405]** dIt shall be possible to enable or disable the PN support (PN feature

<span id="page-9-4"></span>**[PRS\_Nm\_00335]** dNodes participating in the communication of partial networking shall be pre-configured with the offset and range (in bytes) of the Partial Network Infor-

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

Note: For FlexRay bit 7 is used as the Vote bit in certain schedule variants.

User Data is considered all data not being part of CBV and NID.

1: NM message contains Partial Network request information

0: Node has not woken up the network (passive wakeup)

1: Node has woken up the network (active wakeup)

Management Protocol AUTOSAR FO R19-11

Reserved Reserved Repeat

Message Request

Note: every bit of the PN Info Range represents one Partial Network. If the bit is set to 1 the Partial Network is requested. If the bit is set to 0 there is no request for this PN.

<span id="page-10-9"></span>**[PRS\_Nm\_00337]** dIf configured to do so the NM algorithm shall only process messages containing PN request information if they contain at least one bit set to 1 that

Note: Relevance means all PNC where the ECU is interested in (e.g. configured

**[PRS\_Nm\_00338]** dIf a message containing a PNC bit set to 1 is received, that PNC

<span id="page-10-11"></span>**[PRS\_Nm\_00339]** dIf one or more applications are requesting a PNC this PNC shall

<span id="page-10-2"></span>**[PRS\_Nm\_00328]** dIf PN support is disabled on a specific node, then its NM shall ignore any partial networking information contained in the received message.c*[\(RS\\_-](#page-6-2)*

**[PRS\_Nm\_00329]** dIf the PN support is enabled on a specific node and the PNI bit in the received NM message is 0, the node's NM shall ignore the partial networking

**[PRS\_Nm\_00331]** dIf the PN support is enabled and the PNI bit in the received NM message is 1, NM shall process the Partial Networking Information of the NM mes-

<span id="page-10-8"></span>**[PRS\_Nm\_00340]** dIf one PNC is not requested again (relevant PNC bit is not set to 1 again) within [PnResetTime] this PN shall be considered as "not requested".c*[\(RS\\_-](#page-6-6)*

<span id="page-10-3"></span>**[PRS\_Nm\_00332]** dIf the PN support is enabled in a node, its NM shall set the value

<span id="page-10-4"></span>**[PRS\_Nm\_00333]** dIf the PN support is disabled in a node, its NM shall set the value

<span id="page-10-5"></span>**[PRS\_Nm\_00341]** dFor PNCs that are "internally requested" the corresponding bit in the PN request information shall be set to 1 before sending the NM message.c*[\(RS\\_-](#page-6-5)*

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

of the transmitted PNI bit in the CBV to 1.c*[\(RS\\_Nm\\_02517,](#page-6-5) [RS\\_Nm\\_02521\)](#page-6-7)*

of the transmitted PNI bit in the CBV to 0.c*[\(RS\\_Nm\\_02517,](#page-6-5) [RS\\_Nm\\_02521\)](#page-6-7)*

<span id="page-10-7"></span>information bytes of the message.c*[\(RS\\_Nm\\_02518,](#page-6-6) [RS\\_Nm\\_02520\)](#page-6-4)*

corresponds to a PNC which is relevant for the ECU.c*[\(RS\\_Nm\\_02520\)](#page-6-4)*

shall be considered "externally requested".c*[\(RS\\_Nm\\_02520\)](#page-6-4)*

be considered "internally requested".c*[\(RS\\_Nm\\_02520\)](#page-6-4)*

<span id="page-10-0"></span>**5.2.1 Handling of Rx NM messages**

<span id="page-10-6"></span>*[Nm\\_00150,](#page-6-2) [RS\\_Nm\\_02517,](#page-6-5) [RS\\_Nm\\_02518\)](#page-6-6)*

sage.c*[\(RS\\_Nm\\_02518,](#page-6-6) [RS\\_Nm\\_02520\)](#page-6-4)*

<span id="page-10-1"></span>**5.2.2 Handling of Tx NM messages**

*[Nm\\_02518,](#page-6-6) [RS\\_Nm\\_02520\)](#page-6-4)*

*[Nm\\_02517,](#page-6-5) [RS\\_Nm\\_02521\)](#page-6-7)*

11 of 18

<span id="page-10-10"></span>PNCs).

Constraint: The usage of the CBV is mandatory in case Partial Networking is used.

If communication on the bus is needed i.e. requested, NM messages are sent out. If

**[PRS\_Nm\_00237]** dNM messages shall be sent periodically in states "Repeat Message" and "Normal Operation" using configured NM Message Cycle Time (NmMsgCy-

**[PRS\_Nm\_00334]** dWhen the "Repeat Message" state is entered because of network request or repeat message request and configured number of immediate NM transmissions is greater than zero (see NmImmediateNmTransmissions), these immediate NM messages shall be transmitted using Immediate NM Cycle Time (see NmImmediateN-

**[PRS\_Nm\_00102]** dThe NM messages shall be sent in the "Repeat Message" state for a configurable amount of time determined by the NM Repeat Message Time (see NmRepeatMessageTime). After this time has expired, the "Repeat Message" state

When a NM node does not need the communication on a bus, it will not immediately shut down i.e. switch to Bus-Sleep Mode. Instead, it will first change to the so called Ready Sleep state. This state ensures that any NM node in the NM cluster waits to transition to the Bus-Sleep Mode as long as any other node keeps the NM cluster

**[PRS\_Nm\_00103]** dIf bus communication is released, the NM algorithm shall perform transition to the Bus-Sleep Mode after a configurable amount of Ready Sleep Time has expired and no new communication request occurs in between and no NM Message

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

Note: The Ready Sleep Time depends on the used network, refer to [5.4.](#page-12-0)

<span id="page-11-3"></span>no communication is needed i.e. released, sending of NM messages is stopped.

This must be ensured by configuration in the respective platform.

<span id="page-11-0"></span>**5.3 Timing behavior**

cleTime).c*[\(RS\\_Nm\\_00047\)](#page-6-8)*

<span id="page-11-2"></span>**5.3.2 Transition to Bus-Sleep Mode**

has been received.c*[\(RS\\_Nm\\_00048,](#page-6-9) [RS\\_Nm\\_00054\)](#page-6-10)*

mCycleTime).c*()*

shall be left.c*()*

<span id="page-11-4"></span>awake.

12 of 18

<span id="page-11-1"></span>**5.3.1 Sending NM message**

On the transition path from Network to Bus-Sleep Mode, CAN NM and UDP NM introduce Prepare Bus Sleep Mode. The purpose of this state is to ensure that all nodes

<span id="page-12-3"></span>**[PRS\_Nm\_00115]** dThe NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the Wait Bus-Sleep Time. After this time has expired, the Prepare Bus-Sleep Mode shall be left, and the Bus-Sleep Mode shall be entered.c*[\(RS\\_Nm\\_-](#page-6-9)*

Note: Thus the Ready Sleep Time is extended by Wait Bus-Sleep Time (NmWaitBus-SleepTime). The Ready Sleep Time on CAN and Ethernet starts when bus communication is released and it ends NM Timeout Time (NmTimeoutTime) after last NM

In addition to NM message containing data (see Figure 5.1), the FlexRay NM specifies

In fact, the FlexRay NM algorithm is based on periodic NM-Vote messages received by all nodes in the cluster. Reception of a NM-Vote message indicates that the sending

**[PRS\_Nm\_00116]** dThe NM-Vote message format shall contain a Voting Bit (Vote) with

**[PRS\_Nm\_00117]** dThe FlexRay NM shall be able to separately transmit NM-Data and NM-Vote, or to combine them within one NM message (in either static or dynamic slot).

When the NM-Vote and NM-Data are combined (by Bit OR-ing) within one NM message, the content of the NM-Vote will be combined with the content of the Control Bit

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 5.3: NM-Vote message layout**

have time to stop their network activity before the Bus Sleep state is entered.

<span id="page-12-0"></span>**5.4 Networks specifics**

<span id="page-12-1"></span>**5.4.1 CAN and Ethernet**

*[00048,](#page-6-9) [RS\\_Nm\\_00054\)](#page-6-10)*

<span id="page-12-2"></span>**5.4.2 FlexRay**

so-called NM-Vote messages.

the following meaning:

c*()*

Vector Byte.

13 of 18

node wants to keep the NM cluster awake.

0 - vote against keeping awake

1 - vote for keeping awake

**Byte 0** Vote Set to "0"

Transmission format shall be configurable (Schedule Variant).c*()*

messages was transmitted or received on the bus.

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Wakeup

**Table 5.4: Combined NM-Vote and CBV**

Each ECU, which participates in the FlexRay NM, is synchronized to a global time based on periodic repetition of the FlexRay communication cycle. To assure synchronous behaviour of all ECUs in a NM cluster, the FlexRay NM aligns the state changes to a NM Repetition Cycle, which is aligned to a FlexRay communication cycle.

Every transition is bound to repetition cycles (refer to configuration parameter NmRepetitionCycle). Therefore the Ready Sleep Time is defined as the time that starts when a new repetition cycle starts after bus communication has been released and ends

**[PRS\_Nm\_00118]** dThe FlexRay NM shall specify the following cycle configuration

Voting Cycle - number of cycles needed to transmit NM-Vote of every node at

Data Cycle - number of cycles needed to transmit the NM-Data of every node at

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Byte 0** Vote PNI Reserved Active

NmReadySleepCnt+1 repetition cycles without any NM-Vote.

Repetition Cycle - number of repetitions of Voting Cycle

parameters:

c*()*

14 of 18

least once

least once

Management Protocol AUTOSAR FO R19-11

Reserved Reserved Repeat

Message Request

<span id="page-14-0"></span>**5.5 Sequences**

15 of 18

<span id="page-14-1"></span>**5.5.1 Communication request**

**Figure 5.1: Communication request**

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

**Figure 5.2: Communication release**

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

<span id="page-15-0"></span>**5.5.2 Communication release**

16 of 18

<span id="page-16-0"></span>**6 Configuration parameters**

**Parameter Description**

<span id="page-16-1"></span>**6.1 NM Message Layout**

<span id="page-16-2"></span>**6.2 Timeout Parameters**

17 of 18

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

— AUTOSAR CONFIDENTIAL —

and NM-Data

ceived

NmMsgCycleTime The transmission periodicity of an NM message by a node NmRepeatMessageTime The time for a node to remain in Repeat Message State

sage keeping it awake to the transition to Bus Sleep

in Repeat Message state (CAN NM, UDP NM only)

in Repeat Message state (CAN NM, UDP NM only)

onds how long the NM shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode (CAN NM, UDP NM only).

cles without any NM-Vote, NM enters Bus-Sleep (FR NM only).

sage containing the corresponding bit set to one has been re-

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol

the NM message

NM message

NM message PnEnabled Enables/disables support of partial networking

PnInfoOffset Offset of the PN request information in the NM message PnInfoLength Length of the PN request information in the NM message

<span id="page-17-0"></span>**7 Protocol usage and guidelines**

18 of 18

No additional guidelines or How-To instructions for implementer. All relevant information already provided in previous chapters.

— AUTOSAR CONFIDENTIAL —

Document ID 928: AUTOSAR\_PRS\_NetworkManagementProtocol