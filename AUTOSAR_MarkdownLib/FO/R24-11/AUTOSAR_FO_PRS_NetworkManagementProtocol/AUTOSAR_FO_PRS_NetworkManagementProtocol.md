Network Management Protocol

• No content changes

• Updates for AP and CP

ComM and NM handling

• Updates for AP and CP

NetworkManagement

(PNSR) bit in CBV

bit in CBV

NID

5

1 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

published

NetworkManagement harmonization

• Reintroduced Use Cases chapter

• Added definitions for network states

• Added definitions and clarifications for Partial Networking NM protocol

• Updates for the rework of PNC related

NetworkManagement harmonization

• Added Partial Network Learning (PNL)

• Updated default positions for CBV and

• Changed Document Status from Final to

• Added PN Shutdown Request Bit

• Moved Use Cases chapter to FO RS

**Document Title** Specification of the AUTOSAR

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 928

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

4

2 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

• No content changes

• Initial release

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 1.5.1

2018-10-31 1.5.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-5-0) 6

[2 Use Cases](#page-7-0) 8

[3 Protocol Requirements](#page-8-0) 9

[4 Definition of terms and acronyms](#page-9-0) 10

[5 Protocol specification](#page-12-0) 13

[6 Configuration parameters](#page-25-0) 26

[7 Protocol usage and guidelines](#page-27-0) 28

[8 References](#page-28-0) 29

4 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

[6.1 NM Message Layout](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.2 Timeout Parameters](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [6.3 NM local configuration](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[3.1 Requirements Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Acronyms and abbreviations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Definition of terms](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 NM message format](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Source Node Identifier](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Control Bit Vector](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.3 User Data](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 Partial Networking](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2.1 Handling of Rx NM messages](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [5.2.2 Handling of Tx NM messages](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [5.3 Timing behavior](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.3.1 Sending NM message](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [5.3.2 Transition to Bus-Sleep Mode](#page-19-2) . . . . . . . . . . . . . . . . . . . 20 [5.4 Networks specifics](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.4.1 CAN and Ethernet](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.4.2 FlexRay](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.5 Sequences](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.5.1 Communication request](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [5.5.2 Communication release](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25

[1.1 Protocol purpose and objectives](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Applicability of the protocol](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2.1 Constraints and assumptions](#page-6-1) . . . . . . . . . . . . . . . . . . . 7 [1.2.2 Limitations](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3 Dependencies](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Dependencies to other protocol layers](#page-6-4) . . . . . . . . . . . . . . 7 [1.3.2 Dependencies to other standards and norms](#page-6-5) . . . . . . . . . . 7 [1.3.3 Dependencies to the Application Layer](#page-6-6) . . . . . . . . . . . . . 7

**Contents**

[A Change history of AUTOSAR traceable items](#page-29-0) 30

[lease R24-11](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [A.1.1 Added Specification Items in R24-11](#page-29-2) . . . . . . . . . . . . . . . 30 [A.1.2 Changed Specification Items in R24-11](#page-29-3) . . . . . . . . . . . . . 30 [A.1.3 Deleted Specification Items in R24-11](#page-29-4) . . . . . . . . . . . . . . 30

[lease R23-11](#page-29-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [A.2.1 Added Specification Items in R23-11](#page-29-6) . . . . . . . . . . . . . . . 30 [A.2.2 Changed Specification Items in R23-11](#page-30-0) . . . . . . . . . . . . . 31 [A.2.3 Deleted Specification Items in R23-11](#page-30-1) . . . . . . . . . . . . . . 31

[lease R22-11](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [A.3.1 Added Specification Items in R22-11](#page-30-3) . . . . . . . . . . . . . . . 31 [A.3.2 Changed Specification Items in R22-11](#page-30-4) . . . . . . . . . . . . . 31 [A.3.3 Deleted Specification Items in R22-11](#page-31-0) . . . . . . . . . . . . . . 32

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-29-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-29-5)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-30-2)

5 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-5-0"></span>**1 Introduction and overview**

tions refer to chapter [1.2.2\)](#page-6-2).

(bus) layer.

the AUTOSAR Network Management (NM) protocol.

<span id="page-5-1"></span>**1.1 Protocol purpose and objectives**

up and shutdown their communication stack synchronously.

node initiate the shutdown of the corresponding network.

of the physical layer of the communication system used.

This protocol specification specifies the format, message sequences and semantics of

NM is intended to work together with an underlying communication stack, independent

The AUTOSAR Network Management is a hardware independent protocol (for limita-

The following figure shows how the NM interfaces with an upper (see [1.3.3\)](#page-6-6) and a lower

**Figure 1.1: NM interfaces**

Main purpose of the NM protocol is to coordinate one or more groups of ECUs to wake

The NM algorithm is based on periodic NM messages, which are received by all nodes in a NM cluster. Reception of NM messages indicates that sending nodes want to keep NM cluster awake. If any node does not need communication any more, it stops sending NM messages, but if NM messages from other nodes are received, it postpones transition to sleep mode. Finally, if a dedicated timer elapses because no NM messages are received anymore, every node initiates transition to the sleep mode, the NM

6 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

If any node in the NM cluster requires bus-communication, it can keep the NM cluster

There may exist NM nodes in the network which follow the protocol without ever actively

1. One NM instance is associated with only one NM cluster in one network. One

2. The maximum size of the NM message is limited by the used communication bus.

3. The NM Coordinator is only used in the AUTOSAR Classic Platform. Details can

NM algorithm uses services of the underlying communication stack modules to send

Upper layer (e.g. application) uses NM services to request or release a network i.e. to

In addition, the upper layer/module may use the possibility to get informed about

7 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

NM cluster can have only one instance of Nm in one node.

awake by transmitting NM messages.

<span id="page-6-0"></span>**1.2 Applicability of the protocol**

sending NM messages (called NM passive nodes).

<span id="page-6-4"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-6-5"></span>**1.3.2 Dependencies to other standards and norms**

<span id="page-6-6"></span>**1.3.3 Dependencies to the Application Layer**

activate or deactivate sending of NM messages.

changes of the NM operational modes.

<span id="page-6-1"></span>**1.2.1 Constraints and assumptions**

<span id="page-6-2"></span>**1.2.2 Limitations**

be found in [\[1\]](#page-28-1).

<span id="page-6-3"></span>**1.3 Dependencies**

and receive NM messages.

N/A

The Use Cases for PRS Network Management Protocol are listed and described in the

8 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

chapter "Use Cases" of RS Adaptive Network Management [\[2\]](#page-28-2)

<span id="page-7-0"></span>**2 Use Cases**

[\[PRS\\_Nm\\_00237\]](#page-19-3) [\[PRS\\_Nm\\_00504\]](#page-21-1)

[\[PRS\\_Nm\\_00103\]](#page-20-2) [\[PRS\\_Nm\\_00115\]](#page-20-3)

[\[PRS\\_Nm\\_00103\]](#page-20-2) [\[PRS\\_Nm\\_00115\]](#page-20-3)

[\[PRS\\_Nm\\_00013\]](#page-13-2) [\[PRS\\_Nm\\_00045\]](#page-14-0) [\[PRS\\_Nm\\_00074\]](#page-13-3) [\[PRS\\_Nm\\_00075\]](#page-13-4) [\[PRS\\_Nm\\_00158\]](#page-15-2) [\[PRS\\_Nm\\_00328\]](#page-16-1) [\[PRS\\_Nm\\_00405\]](#page-15-3) [\[PRS\\_Nm\\_00406\]](#page-15-4)

[\[PRS\\_Nm\\_00013\]](#page-13-2) [\[PRS\\_Nm\\_00074\]](#page-13-3)

[\[PRS\\_Nm\\_00328\]](#page-16-1) [\[PRS\\_Nm\\_00332\]](#page-18-1) [\[PRS\\_Nm\\_00333\]](#page-18-2) [\[PRS\\_Nm\\_00341\]](#page-18-3) [\[PRS\\_Nm\\_00412\]](#page-18-4) [\[PRS\\_Nm\\_00413\]](#page-19-4)

[\[PRS\\_Nm\\_00328\]](#page-16-1) [\[PRS\\_Nm\\_00329\]](#page-16-2) [\[PRS\\_Nm\\_00331\]](#page-17-0) [\[PRS\\_Nm\\_00340\]](#page-18-5) [\[PRS\\_Nm\\_00409\]](#page-17-1) [\[PRS\\_Nm\\_00410\]](#page-17-2)

[\[PRS\\_Nm\\_00077\]](#page-13-5) [\[PRS\\_Nm\\_00501\]](#page-12-2) [\[PRS\\_Nm\\_00502\]](#page-12-3) [\[PRS\\_Nm\\_00505\]](#page-13-6)

[\[PRS\\_Nm\\_00406\]](#page-15-4) [\[PRS\\_Nm\\_00409\]](#page-17-1) [\[PRS\\_Nm\\_00411\]](#page-17-3) [\[PRS\\_Nm\\_00412\]](#page-18-4)

[\[PRS\\_Nm\\_00158\]](#page-15-2)

[\[PRS\\_Nm\\_00158\]](#page-15-2)

[\[PRS\\_Nm\\_00411\]](#page-17-3)

[\[PRS\\_Nm\\_00413\]](#page-19-4)

**Table 3.1: Requirements Tracing**

9 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-8-0"></span>**3 Protocol Requirements**

<span id="page-8-1"></span>**3.1 Requirements Traceability**

<span id="page-8-10"></span>**[RS\_Nm\_00047]** Nm shall provide a service to request

<span id="page-8-11"></span>**[RS\_Nm\_00048]** Nm shall put the communication

<span id="page-8-12"></span>**[RS\_Nm\_00054]** There shall be a deterministic time

<span id="page-8-3"></span>**[RS\_Nm\_00150]** Specific features of the Network

<span id="page-8-5"></span>**[RS\_Nm\_02503]** The Nm API shall optionally give the

<span id="page-8-6"></span>**[RS\_Nm\_02504]** The Nm API shall optionally give the

<span id="page-8-4"></span>**[RS\_Nm\_02505]** The Nm shall optionally set the local

<span id="page-8-8"></span>**[RS\_Nm\_02517]** CanNm shall support Partial

<span id="page-8-9"></span>**[RS\_Nm\_02519]** The Nm Control Bit Vector shall

<span id="page-8-2"></span>**[RS\_Nm\_02541]** Nm shall define a common layout of Nm messages.

<span id="page-8-7"></span>**[RS\_Nm\_02548]** <Bus>Nm shall be able to propagate

(optional)

**Requirement Description Satisfied by**

to cancel this request.

no bus communication

bus is switched off.

to keep the bus awake and a service

controller into sleep mode if there is

from the point where all nodes agree to go to bus sleep to the point where

Management shall be configurable

node identifier to the Nm-message

contain a PNI (Partial Network

and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate PNC coordinator

possibility to send user data

possibility to get user data

Networking on CAN

Information) bit.

<span id="page-9-0"></span>**4 Definition of terms and acronyms**

The glossary below includes acronyms and abbreviations relevant to the Network Man-

agement specification that are not included in the [\[3,](#page-28-3) AUTOSAR glossary].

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

10 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

transition back to the Repeat Message State

cific time slot in one communication cycle.

(static or dynamic). Each FlexRay message is assigned to a spe-

Data as well as the Control Bit Vector and may contain the Source

of NM messages, to normal operation is visible for other nodes on

<span id="page-9-1"></span>**4.1 Acronyms and abbreviations**

**Abbreviation / Acronym Description** CBV Control Bit Vector

**Term Description**

NM Network Management PN Partial Network

PNC Partial Network Cluster PNI Partial Network Information PNL Partial Network Learning

FR FlexRay

<span id="page-9-2"></span>**4.2 Definition of terms**

are actively coordinated on all assigned channels. This ECU has the PNC gateway functionality enabled. The top-level PNC coordinator triggers for those PNCs a synchronized PNC shutdown, if no other ECU in the network requests them and if the synchronized PNC shutdown is enabled. Note: For different PNCs it is possible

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

11 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

set to '1'.

to have different top-level PNC coordinators.

synchronized PNC shutdown is enabled.

ordinated regarding the PNC requests. A PNC gateway collects PNC requests from all of its passive coordinated channels, aggregates them and forwards it to all active coordinated channels. Passive coordinated channels are remotely kept awake by another PNC gateway, which is connected to the same channel and actively

**Term Description**

Passive coordinated channel A PNC gateway has communication channels which must be co-

coordinates this channel.

12 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-12-0"></span>**5 Protocol specification**

<span id="page-12-2"></span>**[PRS\_Nm\_00501] Contents of an Nm Message**

dAn Nm Message shall consist of the following elements:

Note: There is an additional option to have a "Car Wakeup" bit.

dUser Data and/or PN Request Vector shall be located after CBV/SNIc

The following table shows an example layout of an NM message:

**Byte 0** Control Bit Vector (default) **Byte 1** Source Node Identifier (default)

**Byte 2** User data 0 **Byte 3** User data 1 **Byte 4** User data 2 **Byte 5** User data 3 **...** ... **Byte n** User data n-2

• User Data of n Bytes (optional, may include PN Request Vector of n Bytes)

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 5.1: NM message layout example**

13 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

• Control Bit Vector (CBV) of 1 Byte (optional)

• Source Node ID (SNI) of 1 Byte (optional)

<span id="page-12-3"></span>**[PRS\_Nm\_00502] Format of an Nm Message**

Note: UserData and PN Request Vector may overlap.

<span id="page-12-1"></span>**5.1 NM message format**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_Nm\\_02541](#page-8-2)

c

*Upstream requirements:* [RS\\_Nm\\_02541](#page-8-2)

<span id="page-13-6"></span>**[PRS\_Nm\_00505]**

transport layer.

<span id="page-13-5"></span>**[PRS\_Nm\_00077]**

<span id="page-13-3"></span>**[PRS\_Nm\_00074]**

<span id="page-13-2"></span>**[PRS\_Nm\_00013]**

<span id="page-13-1"></span>**5.1.2 Control Bit Vector**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-8-3)

and always be set to position Byte 0.c

<span id="page-13-4"></span>**[PRS\_Nm\_00075]**

[Length](#page-25-3)].c

c

*Upstream requirements:* [RS\\_Nm\\_02541](#page-8-2)

*Upstream requirements:* [RS\\_Nm\\_02541](#page-8-2)

(amount of used system bytes).

<span id="page-13-0"></span>**5.1.1 Source Node Identifier**

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-8-3) [RS\\_Nm\\_02505](#page-8-4)

configurable to position Byte 1 or Off (default: Byte 1).c

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-8-3) [RS\\_Nm\\_02505](#page-8-4)

location of the source node identifier is set to Off.c

dThe length of an NM message shall not exceed the MTU of the underlying physical

dThe length (in bytes) of the NM message shall be configured by [[NmMessage-](#page-25-3)

Note: The length of the user data can be calculated from the [NmMessageLength](#page-25-3) -

dThe location of the source node identifier shall be configurable to position Byte 0 or Byte 1 or Off (default: Byte 1). For FlexRay the source node identifier shall only be

dThe source node identifier shall be available (set to a configurable value) unless the

dThe location of the Control Bit Vector shall be configurable to position Byte 0 or Byte 1 or Off (default: Byte 0). For FlexRay the Control Bit Vector shall be non-configurable

14 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-14-0"></span>**[PRS\_Nm\_00045]**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-8-3)

request

dThe Control Bit Vector shall consist of:

• Bit 0: Repeat Message Request

quest for at least one PNC

• Bit 4: Active Wakeup Bit

c

**Byte 0/1** Reserved Partial

• Bit 3: NM Coordinator Sleep Ready Bit

• Bit 5: Partial Network Learning Bit (PNL)

0: PNC learning is not requested

• Bit 6: Partial Network Information Bit (PNI)

• Bits 2,7 are reserved for future extensions

Network Information

0: Disabled/Reserved for future usage

Partial Network Learning

1: PNC learning is requested

0: Repeat Message State not requested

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

**Table 5.2: CBV layout**

15 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

1: NM message contains Partial Network request information

0: Node has not woken up the network (passive wakeup)

1: Node has woken up the network (active wakeup)

1: Repeat Message State requested

• Bit 1: PN Shutdown Request Bit (PNSR)

Note: For FlexRay bit 7 is used as the Vote bit in certain schedule variants.

Note: Bit 1 and 2 were used in R3.2 as NM Coordinator ID (Low Bit)

User Data is considered all data not being part of CBV and NID.

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-8-3) [RS\\_Nm\\_02503,](#page-8-5) [RS\\_Nm\\_02504](#page-8-6)

dIt shall be possible to enable or disable the support of NM user data (NM user data is

dIt shall be possible to enable or disable the PN support (PN feature is optional).c

dIt shall be possible to enable or disable the handling of synchronized PNC shutdown (handling is optional). If handling is enabled, then also PN support shall be enabled.c

<span id="page-15-5"></span>**[PRS\_Nm\_00335]** dIf PN Support is enabled, the layout of the PNC Bit Vector within the NM message shall be pre-configured with [PnInfoOffset](#page-25-4) and [PnInfoLength](#page-25-5) (in

Every bit (PNC bit) of the PNC Bit Vector Length represents one Partial Network. The

requested. If the bit is set to 0 there is no request for this PN.

• PNI bit ="'1"' and PNSR = "'0"': If the PNC bit is set to 1 the Partial Network is

• PNI bit ="'1"' and PNSR = "'1"' (received by a top-level PNC coordinator): ignore the PNSR bit and handle the message as a usual NM message. A top-level PNC coordinator should never receive a PN shutdown request. This is an error case, where an intermediate PNC coordinator or PNC leaf node sets the PNSR

16 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-15-0"></span>**5.1.3 User Data**

<span id="page-15-2"></span>**[PRS\_Nm\_00158]**

<span id="page-15-3"></span>**[PRS\_Nm\_00405]**

<span id="page-15-4"></span>**[PRS\_Nm\_00406]**

bytes).c

Note:

<span id="page-15-1"></span>**5.2 Partial Networking**

*Upstream requirements:* [RS\\_Nm\\_00150](#page-8-3)

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-8-3) [RS\\_Nm\\_02548](#page-8-7)

following interpretation has to be considered:

bit within the Nm message by accident.

optional).c

• PNI bit ="'1"' and PNSR = "'1"' (received by an intermediate PNC coordinator): All the Partial Network were the corresponding PNC bits in the PNC Bit Vector are set to 1 are indicated to be released. The remaining Partial Network (the

• PNI bit ="'1"' and PNSR = "'1"' (received by a PNC leaf node): same as if PNI bit

Note: Each bit (PNC bit) of the PNC Bit Vector represent a particular PNC. The byteIndex and bitIndex within the PNC Bit Vector of a PNC bit can be determined as

**[PRS\_Nm\_00338]** dIf the PN Support is enabled, and if a message containing a PNC bit set to 1 is received, and the ECU is interested in this PNC, that PNC shall be

<span id="page-16-3"></span>**[PRS\_Nm\_00407]** dIf the PN Support is enabled, and if a message containing a PNC bit set to 0 is received, and the ECU is interested in this PNC, that PNC shall be

**[PRS\_Nm\_00339]** dIf the PN Support is enabled, and if one or more applications are requesting a PNC, and the ECU is interested in this PNC, this PNC shall be considered

<span id="page-16-4"></span>**[PRS\_Nm\_00408]** dIf the PN Support is enabled, and if no application of an ECU is requesting a PNC anymore, then this PNC shall be considered as "internally released".c

dIf PN support is disabled, then its NM shall ignore any partial networking information

dIf the PN support is enabled, and the PNI bit in the received NM message is 0, the node's NM shall ignore the partial networking information bytes of the message.c

17 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

*Upstream requirements:* [RS\\_Nm\\_00150,](#page-8-3) [RS\\_Nm\\_02517,](#page-8-8) [RS\\_Nm\\_02519](#page-8-9)

corresponding PNC bits are set to 0) are not affected.

follows: byteIndex = (PncId div 8); bitIndex = (PncId mod 8).

="'1"' and PNSR = "'0"'

considered "externally requested".c

considered "externally released".c

<span id="page-16-0"></span>**5.2.1 Handling of Rx NM messages**

contained in the received message.c

*Upstream requirements:* [RS\\_Nm\\_02519](#page-8-9)

"internally requested".c

<span id="page-16-1"></span>**[PRS\_Nm\_00328]**

<span id="page-16-2"></span>**[PRS\_Nm\_00329]**

<span id="page-17-0"></span>**[PRS\_Nm\_00331]**

<span id="page-17-1"></span>**[PRS\_Nm\_00409]**

usual NM message.

<span id="page-17-2"></span>**[PRS\_Nm\_00410]**

<span id="page-17-3"></span>**[PRS\_Nm\_00411]**

subordinated ECUs.c

Note:

message.c

*Upstream requirements:* [RS\\_Nm\\_02519](#page-8-9)

message as a usual NM message.c

*Upstream requirements:* [RS\\_Nm\\_02519](#page-8-9)

requested"' PNCs as Partial Network Information.c

*Upstream requirements:* [RS\\_Nm\\_02519,](#page-8-9) [RS\\_Nm\\_02548](#page-8-7)

remaining communication channels.

*Upstream requirements:* [RS\\_Nm\\_02519,](#page-8-9) [RS\\_Nm\\_02548](#page-8-7)

dIf the PN support is enabled, the PNI bit is set to 1 and the PNSR bit is set to 0 in the received NM message, NM shall process the Partial Networking Information of the NM

dIf synchronized PNC shutdown is enabled, a NM message is received in the role of a top-level PNC/intermediate PNC coordinator on an active coordinated channel and PNI bit and PNSR bit are set to 1, then NM shall ignore the PNSR bit and handle the

Note: A PN shutdown message (PNI bit = 1 and PNSR bit = 1) should never be received by a top-level/intermediate PNC coordinator on an active coordinated channel, because only a top-level PNC coordinator of a dedicated PNC could initiate a PN shutdown message. This is an error case where an intermediate PNC coordinator transmits a PN shutdown message by accident on an active coordinated channel. A receiving top-level/intermediate PNC coordinator should handle this message as a

dIf the PN synchronized shutdown error reaction is enabled and the received NM message is discarded due to [\[PRS\\_Nm\\_00409\]](#page-17-1), then the top-level PNC coordinator shall immediately transmit an NM message with all "'internally requested"' and "'externally

dIf synchronized PNC shutdown is enabled, an NM message is received in the role of an intermediate PNC coordinator on a passive coordinated channel and PNI bit and PNSR bit are set to 1, then NM shall release the indicated PNCs (PNC bits which are set to 1 within the PNC bit vector), reset the PN reset timer and forward the received NM message with PNI bit and PNSR bit set to 1 and the according PNCs set to 1 to all

• An intermediate PNC coordinator has to forward the received NM message to all

18 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

• Subordinated ECUs could be either further intermediate PNC coordinators and/or

• A PNC leaf node has no special handling upon reception of a PN shutdown message. It just handles the received NM message as specified in [\[PRS\\_Nm\\_00331\]](#page-17-0).

dIf the PN support is enabled, and if one PNC is not requested again (relevant PNC bit is not set to 1 again) within [[PnResetTime](#page-25-6)] this PN shall be considered as "not

dIf the PN support is enabled, its NM shall set the value of the transmitted PNI bit in

dIf the PN support is disabled, its NM shall set the value of the transmitted PNI bit in

dIf the PN support is enabled, for PNCs that are "internally requested" the corresponding bit in the PNC Request Bit Vector shall be set to 1 before sending the NM mes-

Constraint: The usage of the CBV is mandatory in case Partial Networking is used.

dIf the PN support is enabled, for PNCs that are "'internally requested"' or "'externally requested"' the corresponding bit in the PNC Request Bit Vector shall be set to 1 before

19 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

This must be ensured by configuration in the respective platform.

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-8-8) [RS\\_Nm\\_02548](#page-8-7)

Note: [PnResetTime](#page-25-6) is configured to a value greater than [NmMsgCycleTime](#page-25-7).

PNC leaf nodes.

*Upstream requirements:* [RS\\_Nm\\_02519](#page-8-9)

<span id="page-18-0"></span>**5.2.2 Handling of Tx NM messages**

*Upstream requirements:* [RS\\_Nm\\_02517](#page-8-8)

*Upstream requirements:* [RS\\_Nm\\_02517](#page-8-8)

*Upstream requirements:* [RS\\_Nm\\_02517](#page-8-8)

<span id="page-18-5"></span>**[PRS\_Nm\_00340]**

<span id="page-18-1"></span>**[PRS\_Nm\_00332]**

<span id="page-18-2"></span>**[PRS\_Nm\_00333]**

<span id="page-18-3"></span>**[PRS\_Nm\_00341]**

<span id="page-18-4"></span>**[PRS\_Nm\_00412]**

the CBV to 1.c

the CBV to 0.c

sage.c

requested".c

sending the NM message in the role of a top-level PNC coordinator or an intermediate

dIf synchronized PNC shutdown is enabled and NM detect an transition of PNCs from "'requested"' to "'released"' (independent if externally or internally requested), the corresponding bit of those released PNCs shall be set to 1, the remaining shall be set 0 and the PNSR bit in CBV shall be set to 1 before sending the PN shutdown message.c

If communication on the bus is needed i.e. requested, NM messages are sent out. If

dNM messages shall be sent periodically in states "Repeat Message" and "Normal

<span id="page-19-5"></span>**[PRS\_Nm\_00005]** dIf the "Repeat Message" state is not entered beacuse of network request OR NM transmissions is zero (see [NmImmediateNmTransmissions](#page-25-8)) the transmission of NM messages shall be delayed by NM Cycle Offset (see [NmMsgCy-](#page-25-9)

<span id="page-19-6"></span>**[PRS\_Nm\_00334]** dWhen the "Repeat Message" state is entered because of network request or repeat message request and configured number of immediate NM transmissions is greater than zero (see [NmImmediateNmTransmissions](#page-25-8)), these immediate NM messages shall be transmitted using Immediate NM Cycle Time (see [NmImmedi](#page-25-10)[ateNmCycleTime](#page-25-10)). NM Cycle Offset (see [NmMsgCycleOffset](#page-25-9)) shall not be applied

When a NM node does not need the communication on a bus, it will not immediately shut down i.e. switch to Bus-Sleep Mode. Instead, it will first change to the so called Ready Sleep state. This state ensures that any NM node in the NM cluster waits to

20 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

no communication is needed i.e. released, sending of NM messages is stopped.

Operation" using configured NM Message Cycle Time ([NmMsgCycleTime](#page-25-7)).c

[cleOffset](#page-25-9)) after entering the "Repeat Message" state.c

PNC coordinator.c

<span id="page-19-4"></span>**[PRS\_Nm\_00413]**

<span id="page-19-0"></span>**5.3 Timing behavior**

<span id="page-19-3"></span>**[PRS\_Nm\_00237]**

in this case.c

<span id="page-19-1"></span>**5.3.1 Sending NM message**

*Upstream requirements:* [RS\\_Nm\\_00047](#page-8-10)

<span id="page-19-2"></span>**5.3.2 Transition to Bus-Sleep Mode**

*Upstream requirements:* [RS\\_Nm\\_02517,](#page-8-8) [RS\\_Nm\\_02548](#page-8-7)

transition to the Bus-Sleep Mode as long as any other node keeps the NM cluster

dIf bus communication is released, the NM algorithm shall perform transition to the Bus-Sleep Mode after a configurable amount of Ready Sleep Time has expired and no new communication request occurs in between and no NM Message has been received.c

On the transition path from Network to Bus-Sleep Mode, CAN NM and UDP NM introduce Prepare Bus Sleep Mode. The purpose of this state is to ensure that all nodes

dIf [NmStayInPbsEnabled](#page-26-1) is disabled and bus communication in a NM cluster is released, and there are no Network Management PDUs on the bus for a configurable amount of time determined by NM Timeout Time ([NmTimeOutTime](#page-25-11)) + Wait Bus-Sleep Time ([NmWaitBusSleepTime](#page-25-12)) transition into the BusSleep Mode shall be per-

dIf [NmStayInPbsEnabled](#page-26-1) is disabled the NM shall stay in the Prepare Bus-Sleep Mode for an amount of time determined by the Wait Bus-Sleep Time. After this time has expired, the Prepare Bus-Sleep Mode shall be left, and the Bus-Sleep Mode shall

Note: Thus the Ready Sleep Time is extended by Wait Bus-Sleep Time ([NmWaitBus-](#page-25-12)[SleepTime](#page-25-12)). The Ready Sleep Time on CAN and Ethernet starts when bus communication is released and it ends NM Timeout Time ([NmTimeOutTime](#page-25-11)) after last NM

21 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

have time to stop their network activity before the Bus Sleep state is entered.

Note: The Ready Sleep Time depends on the used network, refer to [5.4.](#page-20-0)

awake.

<span id="page-20-2"></span>**[PRS\_Nm\_00103]**

<span id="page-20-0"></span>**5.4 Networks specifics**

<span id="page-20-1"></span>**5.4.1 CAN and Ethernet**

<span id="page-20-4"></span>**[PRS\_Nm\_00506]** *Status:* DRAFT

<span id="page-20-3"></span>**[PRS\_Nm\_00115]**

be entered.c

formed.c

*Upstream requirements:* [RS\\_Nm\\_00048,](#page-8-11) [RS\\_Nm\\_00054](#page-8-12)

*Upstream requirements:* [RS\\_Nm\\_00048,](#page-8-11) [RS\\_Nm\\_00054](#page-8-12)

messages was transmitted or received on the bus.

<span id="page-21-1"></span>**[PRS\_Nm\_00504]**

**[PRS\_Nm\_00503]** *Status:* DRAFT

is relevant for the ECU.c

so-called NM-Vote messages.

the following meaning:

c

node wants to keep the NM cluster awake.

0 - vote against keeping awake

1 - vote for keeping awake

**Byte 0** Vote Set to "0"

<span id="page-21-0"></span>**5.4.2 FlexRay**

*Status:* DRAFT

not shutdown earlier nodes):

*Upstream requirements:* [RS\\_Nm\\_00047](#page-8-10)

dWhen in Prepare Bus-Sleep Mode, and an NM message is received, or the NM is

The following requirements concerns early shutdown. It does only apply to CAN and Ethernet, since on FlexRay always all messages have to be considered (FlexRay can-

dIt shall be possible to enable or disable All Nm Messages Keep Awake functionality.c

<span id="page-21-2"></span>**[PRS\_Nm\_00337]** dIf PN support is enabled, and All Nm Messages Keep Awake functionality is disabled, the NM algorithm shall only process messages if they contain at least one bit set to 1 in the PNC Request Bit Vector, that corresponds to a PNC which

In addition to NM message containing data (see Figure 5.1), the FlexRay NM specifies

In fact, the FlexRay NM algorithm is based on periodic NM-Vote messages received by all nodes in the cluster. Reception of a NM-Vote message indicates that the sending

**[PRS\_Nm\_00116]** dThe NM-Vote message format shall contain a Voting Bit (Vote) with

22 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 5.3: NM-Vote message layout**

requested for communication, than NM shall enter Network Mode.c

**[PRS\_Nm\_00117]** dThe FlexRay NM shall be able to separately transmit NM-Data and NM-Vote, or to combine them within one NM message (in either static or dynamic slot).

When the NM-Vote and NM-Data are combined (by Bit OR-ing) within one NM message, the content of the NM-Vote will be combined with the content of the Control Bit

> Active Wakeup

**Table 5.4: Combined NM-Vote and CBV**

Each ECU, which participates in the FlexRay NM, is synchronized to a global time based on periodic repetition of the FlexRay communication cycle. To assure synchronous behaviour of all ECUs in a NM cluster, the FlexRay NM aligns the state changes to a NM Repetition Cycle, which is aligned to a FlexRay communication cycle.

Every transition is bound to repetition cycles (refer to configuration parameter NmRepetitionCycle). Therefore the Ready Sleep Time is defined as the time that starts when a new repetition cycle starts after bus communication has been released and ends

**[PRS\_Nm\_00118]** dThe FlexRay NM shall specify the following cycle configuration

Voting Cycle - number of cycles needed to transmit NM-Vote of every node at

Data Cycle - number of cycles needed to transmit the NM-Data of every node at

Note: Further details can be found in the AUTOSAR SWS FlexRay specifications.

23 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

**Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

NM Coordinator Sleep Ready

Transmission format shall be configurable (Schedule Variant).c

Partial Network Learning

[NmReadySleepCnt](#page-25-13)+1 repetition cycles without any NM-Vote.

Repetition Cycle - number of repetitions of Voting Cycle

Network Information

Vector Byte.

parameters:

c

least once

least once

**Byte 0** Vote Partial

Management Protocol AUTOSAR FO R24-11

Reserved Reserved Repeat

Message Request

<span id="page-23-0"></span>**5.5 Sequences**

<span id="page-23-1"></span>**5.5.1 Communication request**

**Figure 5.1: Communication request**

24 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

**Figure 5.2: Communication release**

25 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-24-0"></span>**5.5.2 Communication release**

<span id="page-25-0"></span>**6 Configuration parameters**

**Parameter Description**

<span id="page-25-1"></span>**6.1 NM Message Layout**

<span id="page-25-2"></span>**6.2 Timeout Parameters**

**Parameter Description**

This chapter lists all parameters the NM protocol uses.

NodeId Node identifier of local node

UserDataEnabled Enables/disables user data support

NmNidPosition Defines the position of the source node identifier (if used) within

NmCbvPosition Defines the position of the Control Bit Vector (if used) within the

<span id="page-25-4"></span>PnInfoOffset Offset of the PN request information in the NM message. The

<span id="page-25-11"></span>NmTimeOutTime The time for a node between the reception of the last NM mes-

<span id="page-25-12"></span>NmWaitBusSleepTime Timeout for bus calm down phase. It denotes the time in sec-

<span id="page-25-13"></span>NmReadySleepCnt Ready sleep counter. After NmReadySleepCnt+1 repetition cy-

<span id="page-25-10"></span>NmImmediateNmCycleTime Defines the immediate NM message cycle time in seconds used

<span id="page-25-8"></span>NmImmediateNmTransmissions Number of immediate NM messages which shall be transmitted

NmDataCycle Number of FlexRay Schedule Cycles needed to transmit NM-Data of all ECUs (FR NM only) NmVotingCycle Number of FlexRay Schedule Cycles needed to transmit NM-Vote of all ECUs (FR NM only) NmRepetitionCycle Number of NM voting cycles where no change of voting behavior is possible (FR NM only) NmScheduleVariant Defines the transmission scheduling variant for sending NM-Vote

<span id="page-25-6"></span>PnResetTime Time a PNC is considered reqested externally after the last mes-

26 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-25-9"></span><span id="page-25-7"></span>NmMsgCycleTime The transmission periodicity of an NM message by a node NmMsgCycleOffset The start delay of a transmission of Nm messages in Repeat

Message State NmRepeatMessageTime The time for a node to remain in Repeat Message State

and NM-Data

ceived

<span id="page-25-5"></span>PnInfoLength Length of the PN request information in the NM message

after the system bytes or after the user data.

sage keeping it awake to the transition to Bus Sleep

in Repeat Message state (CAN NM, UDP NM only)

in Repeat Message state (CAN NM, UDP NM only)

offset to the PNC data can only be configured to either be directly

onds how long the NM shall stay in the Prepare Bus-Sleep Mode before transition into Bus-Sleep Mode (CAN NM, UDP NM only).

cles without any NM-Vote, NM enters Bus-Sleep (FR NM only).

sage containing the corresponding bit set to one has been re-

the NM message

NM message

<span id="page-25-3"></span>NmMessageLength Specifies the length (in bytes) of the NM message PnEnabled Enables/disables support of partial networking

left after NmWaitBusSleep Time. If this parameter is enabled Prepare Bus-Sleep Mode can only be left if ECU is

powered off or any restart reason applies.

<span id="page-26-0"></span>**6.3 NM local configuration**

**Parameter Description**

SynchronizedPncShutdownEnabled Enable/Disable a synchronized PNC shutdown

<span id="page-26-1"></span>NmStayInPbsEnabled If this parameter is disabled Prepare Bus-Sleep Mode is

27 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-27-0"></span>**7 Protocol usage and guidelines**

No additional guidelines or How-To instructions for implementer. All relevant information already provided in previous chapters.

28 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-28-0"></span>**8 References**

<span id="page-28-3"></span>[3] Glossary

<span id="page-28-1"></span>[1] Specification of Network Management Interface

AUTOSAR\_FO\_RS\_NetworkManagement

AUTOSAR\_FO\_TR\_Glossary

<span id="page-28-2"></span>[2] Requirements on AUTOSAR Network Management

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

29 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-29-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-29-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-29-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-29-4"></span>**A.1.3 Deleted Specification Items in R24-11**

**TOSAR Release R23-11**

**Number Heading**

[\[PRS\\_Nm\\_00005\]](#page-19-5) [\[PRS\\_Nm\\_00505\]](#page-13-6) [\[PRS\\_Nm\\_00506\]](#page-20-4)

<span id="page-29-6"></span>**A.2.1 Added Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-29-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-29-5"></span>**A.2 Traceable item history of this document according to AU-**

**Table A.1: Added Specification Items in R23-11**

30 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

<span id="page-30-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-30-1"></span>**A.2.3 Deleted Specification Items in R23-11**

**TOSAR Release R22-11**

<span id="page-30-3"></span>**A.3.1 Added Specification Items in R22-11**

<span id="page-30-4"></span>**A.3.2 Changed Specification Items in R22-11**

**Number Heading**

[\[PRS\\_Nm\\_00335\]](#page-15-5) [\[PRS\\_Nm\\_00337\]](#page-21-2) [\[PRS\\_Nm\\_00341\]](#page-18-3) [\[PRS\\_Nm\\_00406\]](#page-15-4) [\[PRS\\_Nm\\_00407\]](#page-16-3) [\[PRS\\_Nm\\_00408\]](#page-16-4) [\[PRS\\_Nm\\_00409\]](#page-17-1) [\[PRS\\_Nm\\_00410\]](#page-17-2) [\[PRS\\_Nm\\_00411\]](#page-17-3) [\[PRS\\_Nm\\_00412\]](#page-18-4) [\[PRS\\_Nm\\_00413\]](#page-19-4) **Table A.2: Changed Specification Items in R23-11**

<span id="page-30-2"></span>**A.3 Traceable item history of this document according to AU-**

**Table A.3: Changed Specification Items in R22-11**

31 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

**Number Heading**

[\[PRS\\_Nm\\_00115\]](#page-20-3) [\[PRS\\_Nm\\_00334\]](#page-19-6)

none

none

<span id="page-31-0"></span>**A.3.3 Deleted Specification Items in R22-11**

**Table A.4: Deleted Specification Items in R22-11**

32 of 32 Document ID 928: AUTOSAR\_FO\_PRS\_NetworkManagementProtocol

**Number Heading**

[PRS\_Nm\_00102]