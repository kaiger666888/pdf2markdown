• Refined Partial Network Cluster

• Editorial changes/clarifications

• Nm handling has been reworked • Node detection bit has been replaced with Repeat Message Request bit

• Editorial changes/clarifications

• Dynamic PNC Mapping added

• Editorial changes/clarifications • Changed Document Status from

• Synchronized PNC shutdown added

Management has been incorporated

• AUTOSAR\_SRS\_Network-

into this document

• Use Cases added

Final to published

• No content changes

• Initial release

1 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

**Document Title** Requirements on AUTOSAR

**Document Change History**

handling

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

**Document Identification No** 927

Network Management

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Use Cases](#page-6-0) 7

[5 Requirements Specification](#page-7-0) 8

[6 Requirements Tracing](#page-32-0) 33

[7 References](#page-34-0) 35

3 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

[5.1 Functional Requirements](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.1.1 Configuration](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.1.2 Initialization](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.1.3 Normal Operation](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.4 Fault Operation](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.5 Nm Coordination](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.6 Partial Networking](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2 Non-Functional Requirements](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [5.2.1 Layout Requirements](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . 29 [5.2.2 Timing Requirements](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . 29 [5.2.3 Resource Usage](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [5.2.4 Hardware independency](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

Management

<span id="page-3-0"></span>**1 Scope of Document**

and/or application.

The requirements apply on following functional entities:

• Network Management coordinating a particular Nm-cluster.

• Network Management bus specifics for a particular bus.

This document specifies requirements on the AUTOSAR Network Management.

• Gateway and Interoperability of Network Management between Nm-clusters.

The communication system where Nm is applicable has to support a "bus sleep" mode. That means that the transceiver of the communication system can switch to a low power mode and can be switched again to full power mode by (specific) bus traffic

4 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Management

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

<span id="page-4-1"></span>**2.1 Document Conventions**

([\[1\]](#page-34-1)).

Traceability ([\[1\]](#page-34-1)).

Management

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

Nm Network Management PN Partial Network

PNI Partial Network Information

Nm Message Refers to the payload transmitted on the bus. It contains the User

Nm Node A ECU (electornic controll unit) which is connected to one or more

Nm cluster Set of Nm nodes coordinated with the use of the Nm algorithm. Nm instance A Nm instance represents the current status of one Nm cluster in-

The acronyms/abbreviations and terms not provided in tables above are included in the

6 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Node Identifier.

side one Nm node

Nm clusters

Data as well as the Control Bit Vector and may contain the Source

**Abbreviation / Acronym Description**

**Term Description**

AUTOSAR Glossary [\[2\]](#page-34-2).

Management

If there is no communication need in a Nm cluster, the Nm protocol ensures

Support the coordinated shutdown of multiple sub-networks. This can be considered as an extension of the synchronous shutdown use case with the

If at least one Nm node in a Nm cluster needs communication, the Nm pro-

low for turning off network communication across multiple ECUs in case their provided functions are not required under certain conditions. Other ECUs can continue to communicate on the same bus channels. Additionally use Nm messages to communicate the request/release information of a partial

cluster, however is able to be woken up if any other node initiates a startup. This eliminates unnecessary communication and reduces bus and buffer overhead. Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility that only fault tolerant nodes control shutdown.

Since partial networks span over multiple buses, the network management protocol defines how the partial network information shall be gateway-ed between these buses, i.e. it shall be possible to forward request/release information to sub-networks thereby allowing gateway ECUs to act "on-behalf" of

support. The network management protocol shall support alternatives for the FlexRay bus where the Network Management Vector of the FlexRay protocol

that all Nm nodes synchronously enter sleep mode.

objective of synchronously shutting down multiple Nm clusters.

tocol ensures that all required Nm nodes remain awake.

0004 Partial Network Support of partial network by defining communication/function domains to al-

network cluster between the participating ECUs. 0005 Passive Mode Nm node configured as Passive node is not able to initiate a start-up of a Nm

the original partial network requestor ECU. 0007 FlexRay Nm Support the specific characteristics of the FlexRay bus and its HW Nm vector

**Table 4.1: Use Cases of Network Management**

The acronyms/abbreviations and terms not provided in tables above are included in the

7 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

specification can be used.

<span id="page-6-0"></span>**4 Use Cases**

0001 Synchronous Shutdown

0002 Sub-networks

0003 Keep Nm Cluster Awake

0006 Partial Network Gateway

AUTOSAR Glossary [\[2\]](#page-34-2).

Synchronous Shutdown

**ID Name Description**

Management

<span id="page-7-0"></span>**5 Requirements Specification**

<span id="page-7-3"></span>**[RS\_Nm\_00150] Specific features of the Network Management shall be config-**

- Detection of present nodes – [\[RS\\_Nm\\_00153\]](#page-14-0)

- Nm Coordination support – [\[RS\\_Nm\\_02514\]](#page-17-2)

- Bus load reduction – [\[RS\\_Nm\\_00142\]](#page-29-1)

- Immediate Transmission Confirmation

- Sending node identifier – [\[RS\\_Nm\\_02505\]](#page-14-1) - Receiving node identifier – [\[RS\\_Nm\\_02506\]](#page-15-0)

- Bus Keep Awake Services – [\[RS\\_Nm\\_00047\]](#page-11-0) - Partial Networking extensions – [\[RS\\_Nm\\_02517\]](#page-20-0)

- Dynamic PNC Mapping – [\[RS\\_Nm\\_02547\]](#page-22-0)

- Synchronized PNC shutdown – [\[RS\\_Nm\\_02548\]](#page-22-1)

8 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

- User data support – [\[RS\\_Nm\\_02503\]](#page-13-1), [\[RS\\_Nm\\_02504\]](#page-13-2)

- Configurable Role In Cluster Shutdown – [\[RS\\_Nm\\_02511\]](#page-15-1)

The following features of the Network Management shall be configurable:

- Notification that all other ECUs are (no more) ready to sleep (i.e. Remote Sleep Indication (Cancellation)) – [\[RS\\_Nm\\_00052\]](#page-12-0), [\[RS\\_Nm\\_02509\]](#page-13-0)

<span id="page-7-1"></span>**5.1 Functional Requirements**

<span id="page-7-2"></span>**5.1.1 Configuration**

**urable** d

*Description:*

*Rationale:* Scalability

*AppliesTo:* AP, CP

*Use Case:* Configuration of ECU SW

–

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

Management

<span id="page-8-2"></span>**[RS\_Nm\_00151] The Network Management algorithm shall allow any node to**

*Description:* The Network Management algorithm shall allow any node to integrate into an

b) nodes that have recovered from fault state

<span id="page-8-1"></span>**[RS\_Nm\_00043] Nm shall not prohibit bus traffic with Nm not being initialized** d

*Rationale:* Initialization delays or errors of Nm shall not prohibit the communication of

9 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

It shall be possible that software modules are enabled to access the

communication system, independent of the presence of Nm (Nm initialized or

c) nodes that have been connected to a running vehicle network (e.g. by

<span id="page-8-0"></span>**5.1.2 Initialization**

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*AppliesTo:* AP, CP

*Use Case:* See rationale *AppliesTo:* AP, CP

–

not).

–

application software.

*Use Case:* ECU without Nm or Nm starts later (see rationale)

**integrate into an already running Nm cluster** d

Integration of

already running Nm cluster.

a) Late nodes

service)

Management

<span id="page-9-2"></span>**[RS\_Nm\_00044] The Nm shall be applicable to different types of communication systems which are in the scope of Autosar and support a bus sleep mode.** d

<span id="page-9-1"></span>**[RS\_Nm\_02515] Nm shall offer a generic possibility to run other Nms than the**

on a single network shall be done the same way.

*Use Case:* Running ISO 17356-5: Nm Specification or another Legacy-Nm on one of the

10 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

which are in the scope of Autosar.

state definitions.

*Use Case:* ECU with CAN and FlexRay, Ethernet

AUTOSAR.

networks.

–

Network management mechanisms for each supported protocol shall be realized using a limited number of predefined Nm states and Nm transitions. The events triggering the transitions between states and the actions taken on

these transitions may be protocol specific. A bus sleep mode shall be supported for each protocol. Nm shall be executable on asynchronous

communication systems (e.g. CAN) as well as on synchronous communication systems (e.g. FlexRay), and also on any other types of communication systems

In today's cars, multiple different communication systems are implemented. For energy consumption, all ECUs have to be able to switch into a low power mode. Therefore, network management is necessary for all communication systems. To facilitate understanding, Nm shall be constructed from a common set of

Support for managing a non AUTOSAR-Nm based network shall be done either

by extending/modifying an existing bus-specific Nm or by introducing a Complex Device Driver (CDD) which uses the generic interfaces of the Nm. Support for running both one of the AUTOSAR-Nm and a non AUTOSAR-Nm

The actual extensions for bus-specific Nms or CDDs are not specified by

<span id="page-9-0"></span>**5.1.3 Normal Operation**

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

**AUTOSAR-Nms** d

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00190\)](#page-32-2)*

*Description:*

*Supporting Material:*

*AppliesTo:* AP, CP

–

Management

<span id="page-10-0"></span>**[RS\_Nm\_00045] Nm shall provide services to coordinate shutdown of Nm-**

<span id="page-10-2"></span>**[RS\_Nm\_02513] Nm shall provide functionality which enables upper layers to**

different Nm modes (especially sleep and wake-up/keep awake).

Enable the Nm Coordinator to control multiple bus-specific Nms.

<span id="page-10-1"></span>**[RS\_Nm\_00046] It shall be possible to trigger the startup of all Nodes at any Point**

5

11 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

At a specific point in time all nodes connected to Nm-cluster have to be started-up (e.g. if the car is started). Because of that Nm has to provide services to start up Nm of all nodes connected to a Nm-cluster at any point in time. The point in time can not be calculated offline, therefore this service has

Note regarding FlexRay networks: Under certain circumstances, a shutdown may be required before a startup can occur. In this situation substantial delays

*Description:* Nm shall provide an interface which enable upper layers to coordinate the

In today's cars, multiple different communication systems are implemented. Therefore, ECUs might be connected to multiple communication channels (e.g. 2 CAN clusters, 1 FlexRay cluster, etc.). Not in all cases all channels have to be in full power mode. Because of that, each channel has to be able to be started

*Description:* Nm has to provide services to coordinate shutdown of Nm-clusters

independently of each other.

up or shut down separately.

*Rationale:* Enable control of Nm from the upper layers.

Related requirement [\[RS\\_Nm\\_02512\]](#page-16-0)

to be accessible at any time.

may occur.

Nm Coordinator

*Use Case:* Gateways with more than one bus

–

**clusters independently of each other** d

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

**in Time** d

*Description:*

*AppliesTo:* AP, CP

**control the sleep mode.** d

*Use Case:* Control of Nm

*AppliesTo:* AP, CP

Management

4

<span id="page-11-0"></span>**[RS\_Nm\_00047] Nm shall provide a service to request to keep the bus awake and**

awake and at any other point in time want to cancel this request.

<span id="page-11-1"></span>**[RS\_Nm\_00048] Nm shall put the communication controller into sleep mode if**

*Description:* If no Application/ECU connected to a Nm-cluster requires bus communication,

12 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Nm shall indicate to put the communication controller into sleep mode.

not contribute to the cluster shutdown decision, refer [\[RS\\_Nm\\_02511\]](#page-15-1)

The application implemented on one ECU must be enabled to signal at any point in time after the Nm has been initialized, that it requests to keep the bus

These bus keep awake services shall not be available for nodes configured to

*Use Case:* Driver enters the car and wants to start the engine.

All nodes means all nodes connected to clamp 30 (nodes permanently connected to power supply). ECUs connected to clamp 15 (nodes power supplied through some power relay) have to be treated separately, due to the fact that they cannot be started-up at any point in time. Note: "Passive Nodes" are not able to initiate a start-up of a Nm-cluster, but they are able to be woken

up if any other node initiates a start-up. Please refer [\[RS\\_Nm\\_02511\]](#page-15-1)

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*AppliesTo:* AP, CP

–

**a service to cancel this request.** d

*Rationale:* Basic Nm functionality

–

**there is no bus communication** d

*Rationale:* Basic Nm functionality *Dependencies:* [\[RS\\_Nm\\_00047\]](#page-11-0) *Use Case:* See Rationale

–

*Use Case:* See Rationale

Management

<span id="page-12-1"></span>**[RS\_Nm\_00050] The Nm shall provide the current state of Nm** d

of Nm.

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

*Supporting Material:*

*AppliesTo:* AP, CP

**ECUs are ready to sleep.** d

*Dependencies:* [\[RS\\_Nm\\_02509\]](#page-13-0)

–

–

*Supporting Material:*

*AppliesTo:* AP, CP

*Use Case:* See Rationale

–

*Description:* The Nm shall provide an interface to retrieve information about the current state

*Rationale:* The application shall be able to get Nm state information by accessing specific interfaces of Nm. The Nm state reflects the state of the bus.

<span id="page-12-2"></span>**[RS\_Nm\_00051] Nm shall inform application when Nm state changes occur.** d

*Use Case:* Especially the transition to sleep state to switch off transceiver is interesting.

<span id="page-12-0"></span>**[RS\_Nm\_00052] The Nm interface shall signal to the application that all other**

*Description:* Nm shall provide an interface, which signals to an application that all other

*Use Case:* Internal check in the application if ECU unintentionally keeps the bus awake.

13 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

applications/ECUs are ready for sleep.

External network management coordination.

*Rationale:* Prohibition of unintentional keep awake.

*Description:* Nm shall provide an interface, which can be used by applications to get informed when specific Nm state changes occur.

*Rationale:* Applications shall be enabled to react on state changes.

Management

<span id="page-13-0"></span>**[RS\_Nm\_02509] The Nm interface shall signal to the application that at least one**

*Description:* Nm shall provide an interface, which signals to an application that at least one other applications/ECUs is not ready for sleep anymore.

External network management gateway coordination.

<span id="page-13-1"></span>**[RS\_Nm\_02503] The Nm API shall optionally give the possibility to send user**

Nm shall guarantee data consistency for the write operation.

<span id="page-13-2"></span>**[RS\_Nm\_02504] The Nm API shall optionally give the possibility to get user data**

Nm shall guarantee data consistency for the read operation.

14 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

attached to every Nm message sent on the bus.

*Rationale:* Exchange of system relevant information within the network.

included in a received Nm message.

*Use Case:* Distribution of wakeup-reason in the network.

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Distribution of wakeup-reason in the network.

The Nm API shall optionally give the possibility to set the user data that may be

The Nm API shall optionally give the possibility to get the user data that may be

**ECU is not ready to sleep anymore.** d

*Dependencies:* [\[RS\\_Nm\\_00052\]](#page-12-0)

–

–

–

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

d

**data** d

*Rationale:* Notification that a bus is kept awake if necessary.

*Use Case:* Identification of the last node that keeps the bus awake.

Management

<span id="page-14-0"></span>**[RS\_Nm\_00153] The Network Management shall optionally provide a possibility**

request, send their Nm-related data.

*Use Case:* The Vehicle State Management can use this information to check the

<span id="page-14-2"></span>**[RS\_Nm\_02508] Every node shall have a node identifier associated with it that is**

*Description:* Every node shall have associated with it a node identifier that is unique in the

<span id="page-14-1"></span>**[RS\_Nm\_02505] The Nm shall optionally set the local node identifier to the Nm-**

*Description:* The Nm shall optionally set the local node identifier to the Nm-message. See

15 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

*Rationale:* For diagnostics purposes and configuration checks.

completeness of the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

also [\[RS\\_Nm\\_00150\]](#page-7-3).

body controller, ...)

The Network Management shall optionally provide a possibility to detect nodes

This feature is statically configurable(available or not)(see [\[RS\\_Nm\\_00150\]](#page-7-3)). Comment: This function is only needed in master ECUs (e.g. head unit, central

that are currently present on the bus. It shall be possible that nodes, on

**to detect present nodes** d

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*AppliesTo:* AP, CP

–

*Supporting Material:*

**message** d

*Supporting Material:*

*AppliesTo:* AP, CP

–

**unique in the Nm-cluster.** d

–

Nm-cluster. *Rationale:* Avoidance of node misidentification. Management

<span id="page-15-0"></span>**[RS\_Nm\_02506] The Nm API shall give the possibility to read the source node**

<span id="page-15-1"></span>**[RS\_Nm\_02511] It shall be possible to configure the Network Management of a**

nodes shall be otherwise capable of normal communication.

decision process robust against the loss of a channel.

16 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

It shall be possible to configure the Network Management of a node so that it

Specifically, it shall be possible to configure some nodes of a cluster so that they are not able to broadcast the information used by other nodes to trigger shutdown, i.e., they have no Nm-related communication defined for the node. Such nodes shall not be capable of keeping the bus awake, but they are required to shut down in a manner consistent with the others. See also

Eliminating unnecessary communication reduces bus and buffer overhead. Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility that only fault tolerant nodes control shutdown. However, these

In a dual channel FlexRay cluster with some single channel nodes, the cluster can be configured so that only dual channel nodes influence the shutdown. This ensures that all shutdown votes are replicated on across channels even though some nodes are only connected to one channel, thus making the

**node so that it does not contribute to the cluster shutdown decision.** d

does not contribute to the cluster shutdown decision.

consistency for the read operation.

identifier. See also [\[RS\\_Nm\\_00150\]](#page-7-3). *Rationale:* Exchange of system relevant information within the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

The Nm API shall give the possibility to read the source node identifier of the sender from the most recently received Nm message. Nm shall guarantee data

Note: This Nm API is optional, since it is optional to send the source node

**identifier of the sender** d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

–

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

–

[\[RS\\_Nm\\_00150\]](#page-7-3).

Management

<span id="page-16-1"></span>**[RS\_Nm\_02536] Nm shall provide functionality to start-up without requesting the**

*Description:* Nm shall provide an interface which triggers the transition to the Network Mode

<span id="page-16-0"></span>**[RS\_Nm\_02512] The Nm shall give the possibility to enable or disable the network management related communication configured for an active Nm node** d

related communication configured for an active Nm node.

*Rationale:* Conformance to ISO 14229 CommunicationControl (28 hex) service

<span id="page-16-2"></span>**[RS\_Nm\_02573] <Bus>Nm shall handle retransmission of NM-PDUs** d

accepted or not confirmed by the lower layer.

*Use Case:* Cover error cases if the lower layer is not able to transmit NM-PDUs.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02550\]](#page-20-1), [\[RS\\_Nm\\_02546\]](#page-20-2)

*Rationale:* Retry transmission requests of the <Bus>Nm should cover error cases, where the lower layer cannot transmit the Nm messages.

17 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

The Nm shall give the possibility to enable or disable the network management

By default network management related communication shall be enabled.

<Bus>Nm has to perform a retry transmission handling for NM-PDU in the context of the main function calls, if transmission of this NM-PDU was not

*Rationale:* A node has to participate to the network management without actively

without keeping the network awake.

requesting communication.

**network.** d

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* A bus wake-up occurs.

–

*Dependencies:* [\[RS\\_Nm\\_02511\]](#page-15-1) *Use Case:* Diagnostics

–

–

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

Management

<span id="page-17-3"></span>**[RS\_Nm\_00137] Nm shall perform communication system error handling for er-**

behavior, the error handling must be performed by Nm.

<span id="page-17-2"></span>**[RS\_Nm\_02514] It shall be possible to group networks into** *Nm Coordination*

It shall be possible to group networks into *Nm Coordination Clusters*.

modes (especially sleep and keep awake) on all networks in an *Nm*

Each bus specific Nm shall, by configuration, be part of 0 or 1 *Nm Coordination*

Nm shall provide functionality (*Nm Coordination*) to coordinate the different Nm

*Coordination Cluster*, by performing a synchronized shutdown on all included

The level of synchronization is determined by the configuration of the shutdown

Specifically, it shall be possible to perform *Nm Coordination* for each *Nm*

*Coordination Cluster* separately and independently.

*Rationale:* It shall be possible to perform coordinated and/or synchronized shutdown of

The definitions of *Nm Coordination Cluster, Nm Coordinator, Synchronize* and *Coordi-*

18 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Focus: bus errors, not protocol errors. Example: loss of Nm message is handled.

If bus errors of a specific bus on which Nm is running have impact on the Nm

<span id="page-17-0"></span>**5.1.4 Fault Operation**

*Rationale:* Error handling

*Use Case:* Communication loss

–

*Cluster*.

networks.

synchronization algorithm.

multiple Nm clusters independently.

*Description:*

*Supporting Material:*

*Clusters* d

*Description:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*nate* are available in [\[2\]](#page-34-2).

*Supporting Material:*

Note:

*Use Case:* Nm Coordinator

–

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00011\)](#page-32-3)*

<span id="page-17-1"></span>**5.1.5 Nm Coordination**

**rors that have impact on the Nm behavior.** d

Management

<span id="page-18-0"></span>**[RS\_Nm\_02516] All AUTOSAR Nm instances shall support the Nm Coordinator**

<span id="page-18-1"></span>**[RS\_Nm\_02535] The Nm coordination shall support the coordination of nested**

may shut down, but connected sub buses may still be active.

19 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

All AUTOSAR Nm instances shall support the Nm Coordinator functionality of the Generic Nm Interface including Bus synchronization on demand. Bus Synchronization on demand allows for synchronization of an Nm-cluster at an arbitrary point in time, meaning the Nm-Timeout Timers in all nodes of the

Bus synchronization on demand allows synchronization of a Nm-cluster for an

The Nm coordination algorithm shall support coordination of a second level of bus hierarchy, when shutting down coordinated buses. There is no limitation of

The network management stack allows to have a coordinated shutdown of more than one bus if an ECU exists which is connected to the buses which are to be coordinated. The functionality is included in the NmIf module. However,

1. If a sub-bus exists on a coordinated bus, which is connected by a gateway, this sub-bus can currently not be added to the list of coordinated buses, because the algorithm only handles one level. As a result, a coordinated bus

2. The functionality is not reliable, because, if the coordinating ECU fails, the buses will no longer be coordinated and act on their own; that is, they will – if no node is active – shut down independently. This concept intent to fix these

arbitrary point of time; in result, Nm-Timeout Timers in all nodes of the

**functionality including Bus synchronization on demand** d

Nm-cluster are restarted.

hierarchy levels.

shortcomings.

there are currently two limitations

Nm-cluster are restarted simultaneously.

*Description:*

*Rationale:*

*Supporting Material:*

**sub-buses** d

*Description:*

*Rationale:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

*Use Case:* Nested Gateways

–

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Use Case:* Nm Coordinator

–

Management

<span id="page-19-1"></span>**[RS\_Nm\_02537] The Nm Coordinator shall be able to abort the coordinated shut-**

*Use Case:* Internal or external communication request during coordinated shutdown of

Coordination cluster.

buses.

–

**peat Message Request (optional)** d

–

reception.

*Dependencies:* [\[RS\\_Nm\\_00153\]](#page-14-0), [\[RS\\_Nm\\_02547\]](#page-22-0) *Use Case:* Node detection, Dynamic PNC Mapping

*Rationale:* The state of all coordinated buses shall be the same

The definitions of *Partial Networking* is available in more details in [\[3\]](#page-34-3).

<span id="page-19-2"></span>**[RS\_Nm\_02549]**{DRAFT} **Nm shall offer interfaces to Request and indicate Re-**

This feature shall be statically configurable (available or not).

20 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

receiving nodes to enter NmRepeatMessage state.

One bit in the Nm Control Bit Vector shall be used to propagate the need for

There shall be an interface to set the value of this bit in the <Bus>Nm and the Repeat Message Request bit and one to indicate the change of this bit during

As long as the coordinated shutdown is not completed, a network request on one of the coordinated buses shall be forwarded to other buses of this

**down** d

*Description:*

*Supporting Material:*

Note:

*Description:*

*Supporting Material:*

*Rationale:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

<span id="page-19-0"></span>**5.1.6 Partial Networking**

Management

<span id="page-20-0"></span>**[RS\_Nm\_02517] CanNm shall support Partial Networking on CAN** d

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

<span id="page-20-1"></span>**[RS\_Nm\_02550] FrNm shall support Partial Networking on FlexRay** d

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

• Shutting down of Electric Park Brake (EPB)

<span id="page-20-2"></span>**[RS\_Nm\_02546] UdpNm shall support Partial Networking on Ethernet** d

*Description:* UdpNm shall support Partial Networking on Ethernet.

• Shutting down of Electric Park Brake (EPB)

It is necessary to implement complete partial network support on the bus protocol CAN, to reduce the power consumption of CAN communication

It is necessary to implement complete partial network support on the bus protocol FlexRay, to reduce the power consumption of FlexRay communication

It is necessary to implement complete partial network support on the bus protocol Ethernet, to reduce the power consumption of Ethernet communication

5

21 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Description:* CanNm shall support Partial Networking on CAN.

• Hazard flashers

*Description:* FrNm shall support Partial Networking on FlexRay.

• Hazard flashers

domains.

–

domains.

–

domains.

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

Management

4

• Shutting down of Electric Park Brake (EPB)

<span id="page-21-0"></span>**[RS\_Nm\_02519] The Nm Control Bit Vector shall contain a PNI (Partial Network**

0: Nm message does not contain PN request information 1: Nm message contains PN request information (PNI)

The Nm Control Bit Vector shall contain a PNI (Partial Network Information) bit

This is required to assure the compatibility between carry over parts from current vehicle platforms and valid ECUs with Partial Networking. Current

Nm shall implement a filter algorithm dropping all Nm messages that are not

relevant for the ECU. The algorithm uses the Partial Network request

ECUs may not send Nm messages with PN request information.

<span id="page-21-1"></span>**[RS\_Nm\_02527] Nm shall implement a filter algorithm dropping all Nm messages**

22 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

information included with Nm and <Bus>Nm.

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

• Hazard flashers

with the following meaning:

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

**Information) bit.** d

*Use Case:* – *AppliesTo:* AP, CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Rationale:* –

*Use Case:* – *AppliesTo:* AP, CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* AP, CP

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0)

–

**that are not relevant for the ECU** d

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0)

–

Management

<span id="page-22-2"></span>**[RS\_Nm\_02528] Nm shall provide a service which allows for instantaneous send-**

*Rationale:* A PN request originating from the ECU needs to be sent out as fast as possible

<span id="page-22-0"></span>**[RS\_Nm\_02547]**{DRAFT} **<Bus>Nm shall be able to propagate and evaluate the**

This feature shall be statically configurable (available or not) (see

One bit in the Nm Control Bit Vector shall be used to propagate the need for

There shall be an interface to set the value of this bit in the <Bus>Nm and the Repeat Message Request bit and one to indicate the change of this bit during

• request Nm PDU, where the bit for partial networking learning and

• response Nm PDU, where only the bit for partial networking learning is

*Description:* In case of a change of requested PNs Nm Message(s) shall be sent

**ing of Nm messages.** d

*Use Case:* – *AppliesTo:* AP, CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0)

–

spontaneously.

to avoid long latency

**need for Partial Networking Learning (optional)** d

reception.

*Use Case:* Dynamic PNC Mapping

[\[RS\\_Nm\\_00150\]](#page-7-3))

**or intermediate PNC coordinator (optional)** d

synchronized PNC shutdown.

Partial Networking Learning.

Partial Network learning differs between:

Repeat Message Request bit are both set,

set (but Repeat Message Request bit stays unset).

<span id="page-22-1"></span>**[RS\_Nm\_02548]**{DRAFT} **<Bus>Nm shall be able to propagate and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator**

> configurable (available or not)(see [\[RS\\_Nm\\_00150\]](#page-7-3)). 5

23 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

One bit in the Nm Control Bit Vector shall be used to propagate the

to indicate the set bit during reception. This feature shall be statically

There shall be an interface to set the value of this bit in the <Bus>Nm and one

Management

4

*Use Case:* Synchronized PNC shutdown of the PNC within the network, to reduce the

Synchronized PNC shutdown differs between:

propagation time to release the PNC across all affected ECUs.

<span id="page-23-0"></span>**[RS\_Nm\_02540]**{DRAFT} **The Nm Control Bit Vector shall contain a PN shutdown**

<span id="page-23-1"></span>**[RS\_Nm\_02542]**{DRAFT} **The <Bus>Nm of the top-level PNC coordinator shall set**

5

24 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

The <Bus>Nm of a top-level PNC coordinator shall transmit a PN shutdown message if at least one PNC was released. A PN shutdown message set the PN shutdown request bit and the PNC bit of the released PNCs to 1. Thus, only

the released PNCs are considered in the PN shutdown message. The

The Nm Control Bit Vector shall contain a PN shutdown request bit with the

• 0: Nm message does not contain synchronized Partial Network

• 1: Nm message does contain synchronized Partial Network shutdown

This bit is used to indicate that a top-level PNC coordinator release at least one PNC. This bit is evaluated only by an intermediate PNC coordinator. A PNC

PNC leaf node ignores this bit.

coordinator.

following meaning:

shutdown request

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02550\]](#page-20-1), [\[RS\\_Nm\\_02546\]](#page-20-2)

**the PN shutdown request bit if a least one PNC is released** d

remaining PNC bits are set to 0.

*Use Case:* Synchronized PNC shutdown of the PNC within the network

leaf node ignore this bit.

request for at least one PNC

This bit is used to indicate that a top-level PNC coordinator released at least one PNC. This bit is evaluated only by an intermediate PNC coordinator. A

• request Nm PDU, where the bit for partial networking and PN shutdown request bit are both set as ECU in role of an top-level PNC coordinator, • forward Nm PDU, where the bit for partial networking and PN shutdown request bit are both set as ECU in role of an intermediate PNC

*Rationale:*

*Supporting Material:*

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0)

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

**request bit.** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

–

Management

4

intermediate PNC coordinator or PNC leaf node.

<span id="page-24-1"></span>**[RS\_Nm\_02571] Nm shall handle requests for synchronized PNC shutdown** d

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02550\]](#page-20-1), [\[RS\\_Nm\\_02546\]](#page-20-2)

transmit a NM-PDU.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02550\]](#page-20-1), [\[RS\\_Nm\\_02546\]](#page-20-2)

*Use Case:* Synchronized PNC shutdown of the PNC within the network.

<span id="page-24-0"></span>**[RS\_Nm\_02544]**{DRAFT} **Nm shall forward the indication of a PN shutdown mes-**

5

25 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

The Nm of an ECU in role of an intermediate PNC coordinator shall immediately forward an indication of a received PN shutdown messages to

Requests for synchronized PNC shutdown shall be immediately forwarded to the ComM, to minimize the delay for propagation of PN shutdown messages

*Use Case:* Synchronized PNC shutdown of the PNC within the network

The PN shutdown request bit is used to indicate that a top-level PNC

coordinator release at least one PNC. Therefore, a top-level PNC coordinator transmit a PN shutdown message by setting the PN shutdown bit and all PNC bits of the released PNCs to 1. Additionally, the top-level PNC coordinator reset the according PN reset timer of the released PNCs once more. The receiving nodes shall react immediately in dependency of the PNC network role either

The Nm of an ECU in role a top-level PNC coordinator or intermediate PNC coordinator shall handle requests for a synchronized PNC shutdown indicated by ComM. Therefore, all information of indicated PNCs which has to be released shall be stored per NM-Channel. The stored request for a

synchronized PNC shutdown are transformed to a byte array, where each bit represents a particular PNC (PNC bit vector). This PNC bit vector shall be provided per NM-Channel, if the <Bus>Nm indicate to fetch and transmit the NM-PDU as PN shutdown message on the corresponding Nm-Channel.

Requests for synchronized PNC shutdown shall be aggregated and provided as PNC bit vector to all affected NM-Channels, if the <Bus>Nm indicate to

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

**sage** d

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

–

ComM

within the PNC network

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02550\]](#page-20-1), [\[RS\\_Nm\\_02546\]](#page-20-2)

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

–

Management

4

<span id="page-25-1"></span>**[RS\_Nm\_02572] <Bus>Nm shall transmit requests for synchronized PNC shut-**

The Nm of an ECU in role a top-level PNC coordinator or intermediate PNC coordinator handle requests for a synchronized PNC shutdown. Therefore NM indicate to start or stop a PNC shutdown process. If a PNC shutdown process has been started for a particular NM-Channel, then the <Bus>Nm fetch the aggregated requests for a synchronized PNC shutdown as PNC bit vector and

transmit the NM-PDU as PN shutdown message on the corresponding NM-Channel. The <Bus>Nm indicate a successfully transmission to the Nm.

<Bus>Nm shall handle the transmission of NM-PDUs as PN shutdown message as fast as possible, to minimize the delay for propagation of PN

Otherwise a re-transmission shall be performed if configured.

*Rationale:* Nm maintain the PNC timer handling and indicate changes regarding internal

26 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

shutdown messages across the PN topology.

*Use Case:* Synchronized PNC shutdown of the PNC within the network.

<span id="page-25-0"></span>**[RS\_Nm\_02561]**{DRAFT} **Nm shall support Partial Networking** d

and external PNC request to the upper layer

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02550\]](#page-20-1), [\[RS\\_Nm\\_02546\]](#page-20-2)

*Use Case:* Forwarding of a synchronized PNC shutdown request to support a PNC

shutdown almost in the same point in time

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

**down as NM-PDU** d

–

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Dependencies:* –

*AppliesTo:* CP

*Supporting Material:*

c*()*

–

*Description:* Nm shall support Partial Networking

*Use Case:* The power consumption reduction

–

Management

**[RS\_Nm\_02562] Nm shall support channel-specific storage of IRA** d

Nm stores the latest IRA (internal request array) which represents the internal PNC requests as PNC bit vector. The IRA is stored per given Nm-channel and

Nm shall calculate the combined partial network request status EIRA (External and Internal Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting EIRA

provided to <Bus>Nm to be transmitted within the Nm message.

**[RS\_Nm\_02563] Nm shall calculate the combined partial network request status**

**[RS\_Nm\_02564] Nm shall calculate the status of the external partial network**

27 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Nm shall calculate the status of the external partial network requests ERA (External Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting ERA

*Description:* Nm shall support channel-specific storage of IRA

*Rationale:*

*Supporting Material:*

c*()*

**EIRA** d

*Description:*

*Supporting Material:*

**requests ERA** d

*Description:*

*Supporting Material:*

c*()*

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

c*()*

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Use Case:* – *AppliesTo:* CP

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0)

–

requests.

requests.

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

Management

**[RS\_Nm\_02565] <Bus>Nm shall communicate EIRA and ERA requests to the**

**[RS\_Nm\_02566] Nm shall support channel-specific configuration for ERA** d

**[RS\_Nm\_02567] Nm shall support a global configuration for EIRA over all chan-**

<span id="page-27-0"></span>**[RS\_Nm\_02574] Nm shall provide a confirmation API to indicate the transmission**

*Description:* The Nm shall provide a confirmation API to indicated the transmission state of

5

28 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Rationale:* The confirmation indicate is needed to update the internal PNC processing.

a PNC bit vector per NM-Channel.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02550\]](#page-20-1), [\[RS\\_Nm\\_02546\]](#page-20-2)

*Description:* Nm shall support a global configuration for EIRA over all channels

*Description:* Nm shall support channel-specific configuration for ERA

Nm shall communicate EIRA and ERA requests to the upper layers using dedicated APIs (not contained in the System Description but generated during

**upper layers using dedicated APIs** d

–

–

–

Ecu configuration)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-20-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

*Description:*

*Supporting Material:*

c*()*

c*()*

**nels** d

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

**state PNC bit vector** d

*Supporting Material:*

c*()*

*Supporting Material:*

Management

4

*Use Case:* Synchronized PNC shutdown of the PNC within the network, re-start of PN

<span id="page-28-4"></span>**[RS\_Nm\_02541] Nm shall define a common layout of Nm messages.** d

*Rationale:* Compatibility, interoperability, interpretation and creation of Nm messages.

<span id="page-28-3"></span>**[RS\_Nm\_00054] There shall be a deterministic time from the point where all**

The time required from the point in time when the Nm of each ECU agree on shutting down a communication system and the point in time when the communication system is really shutting down, has to be deterministic

(guarantee of min time and max time). This time must be statically configurable

**nodes agree to go to bus sleep to the point where bus is switched off.** d

*Rationale:* Determinism of network behavior, guarantee of synchronized sleep-mode.

29 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

the communication system used.

Nm protocol specifies the Nm message format to have a common

understanding of the protocol, independently of the underlying physical layer of

reset timer.

<span id="page-28-0"></span>**5.2 Non-Functional Requirements**

–

<span id="page-28-1"></span>**5.2.1 Layout Requirements**

–

per cluster.

<span id="page-28-2"></span>**5.2.2 Timing Requirements**

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-32-4)*

*AppliesTo:* AP, CP

*Use Case:* See Rationale

–

*Dependencies:* – *Use Case:* – *AppliesTo:* AP, CP

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

Management

<span id="page-29-0"></span>**5.2.3 Resource Usage**

*Rationale:* Determinism

specified.

wakeup

–

Nm.

–

**predefined number of Nm messages** d

behaviour.

–

*Use Case:* Loss of Nm-message(s) must be tolerated

described in the specification.

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00200\)](#page-32-5)*

*Rationale:* Flexibility

*AppliesTo:* AP, CP

*Use Case:* See Rationale

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*AppliesTo:* AP, CP

<span id="page-29-1"></span>**[RS\_Nm\_00142] Nm shall provide a mechanism to limit its bus load.** d

Example: 3% in normal operation, 6% Bus load peak.

*Use Case:* Avoid solution like in ISO 17356-5: Nm Specification: alive messages after bus

<span id="page-29-2"></span>**[RS\_Nm\_00144] Nm shall support communication clusters of up to 64 ECUs** d

*Description:* Communication clusters of up to 64 ECUs / controllers shall be supported by

<span id="page-29-3"></span>**[RS\_Nm\_00145] On a properly configured node, Nm shall tolerate a loss of a**

30 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

On a properly configured node, Nm shall tolerate a loss of a predefined number of Nm messages. The limitations of the number of message losses have to be

Robustness: There shall be no need for Nm to receive every Nm message. A loss of one message (in case of bursts) shall have no impact on the Nm

Nm shall not exceed a specified upper limit of bus load. This bus load has to be

Management

<span id="page-30-0"></span>**[RS\_Nm\_00146] The Nm shall tolerate a time jitter of Nm messages in one or**

<span id="page-30-2"></span>**[RS\_Nm\_00152] The specification and implementation shall be split-up into a communication system independent and communication system dependent**

*Use Case:* Usage of different bus systems (e.g. CAN, FlexRay, Ethernet) without implementing common logic more than once.

The specification and implementation shall be split-up into a communication system independent and communication system dependent parts (the

All timing parameters of the Nm shall be configurable. This includes timings defining sending of Nm messages, minimum send repetitions, staying awake

• Time until network is shut down after all nodes have indicated that they

• Determination of timing depending on the configurable number of nodes.

• Time interval between two consecutive status indications of a node,

communication system dependent parts shall be based on the communication

The limitations of the jitter have to be described in the specification.

*Description:* The Nm shall tolerate a time jitter of Nm messages in one or more ECUs.

**more ECUs** d

*Supporting Material:*

**parts.** d

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*Rationale:* Robustness

–

*Use Case:* Jitter of Nm-message(s) must be tolerated

system abstraction).

<span id="page-30-1"></span>**[RS\_Nm\_00149] The timing of Nm shall be configurable.** d

until common shutdown etc.

are ready to sleep.

whether it is ready to sleep or not.

31 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-32-1)*

*AppliesTo:* AP, CP

*Rationale:* Re-use *Dependencies:* –

*AppliesTo:* AP, CP

*Rationale:* Flexibility

*AppliesTo:* AP, CP

–

*Dependencies:* –

–

Management

<span id="page-31-0"></span>**5.2.4 Hardware independency**

**communication bus** d

*Dependencies:* –

c*[\(RS\\_Main\\_00150\)](#page-32-6)*

*Supporting Material:*

*AppliesTo:* AP, CP

–

<span id="page-31-1"></span>**[RS\_Nm\_00154] The Network Management API shall be independent from the**

*Description:* The Network Management API shall be independent from the communication

*Use Case:* Usage of Nm on different types of bus; only one interface independent of the

32 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

bus i.e. equal for CAN and FlexRay.

*Rationale:* Common, standardized interface to upper layers.

underlying bus architecture.

Management

<span id="page-32-0"></span>**6 Requirements Tracing**

<span id="page-32-3"></span>**Feature Description Satisfied by [RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_Nm\\_00137\]](#page-17-3)

reallocation of AUTOSAR Application Software

<span id="page-32-5"></span><span id="page-32-2"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_Nm\\_02515\]](#page-9-1) **[RS\_Main\_00200]** Resource Efficiency [\[RS\\_Nm\\_00142\]](#page-29-1)

standards and consolidate de-facto standards for

33 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

<span id="page-32-6"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-32-4"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

basic software functionality

<span id="page-32-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

Management

AUTOSAR FO R22-11

[\[RS\\_Nm\\_00154\]](#page-31-1)

[\[RS\\_Nm\\_00054\]](#page-28-3)

[\[RS\\_Nm\\_00043\]](#page-8-1) [\[RS\\_Nm\\_00044\]](#page-9-2) [\[RS\\_Nm\\_00045\]](#page-10-0) [\[RS\\_Nm\\_00046\]](#page-10-1) [\[RS\\_Nm\\_00047\]](#page-11-0) [\[RS\\_Nm\\_00048\]](#page-11-1) [\[RS\\_Nm\\_00050\]](#page-12-1) [\[RS\\_Nm\\_00051\]](#page-12-2) [\[RS\\_Nm\\_00052\]](#page-12-0) [\[RS\\_Nm\\_00144\]](#page-29-2) [\[RS\\_Nm\\_00145\]](#page-29-3) [\[RS\\_Nm\\_00146\]](#page-30-0) [\[RS\\_Nm\\_00149\]](#page-30-1) [\[RS\\_Nm\\_00150\]](#page-7-3) [\[RS\\_Nm\\_00151\]](#page-8-2) [\[RS\\_Nm\\_00152\]](#page-30-2) [\[RS\\_Nm\\_00153\]](#page-14-0) [\[RS\\_Nm\\_02503\]](#page-13-1) [\[RS\\_Nm\\_02504\]](#page-13-2) [\[RS\\_Nm\\_02505\]](#page-14-1) [\[RS\\_Nm\\_02506\]](#page-15-0) [\[RS\\_Nm\\_02508\]](#page-14-2) [\[RS\\_Nm\\_02509\]](#page-13-0) [\[RS\\_Nm\\_02511\]](#page-15-1)

34 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Management

AUTOSAR FO R22-11

[\[RS\\_Nm\\_02512\]](#page-16-0) [\[RS\\_Nm\\_02513\]](#page-10-2) [\[RS\\_Nm\\_02514\]](#page-17-2) [\[RS\\_Nm\\_02516\]](#page-18-0) [\[RS\\_Nm\\_02517\]](#page-20-0) [\[RS\\_Nm\\_02519\]](#page-21-0) [\[RS\\_Nm\\_02527\]](#page-21-1) [\[RS\\_Nm\\_02528\]](#page-22-2) [\[RS\\_Nm\\_02535\]](#page-18-1) [\[RS\\_Nm\\_02536\]](#page-16-1) [\[RS\\_Nm\\_02537\]](#page-19-1) [\[RS\\_Nm\\_02540\]](#page-23-0) [\[RS\\_Nm\\_02541\]](#page-28-4) [\[RS\\_Nm\\_02542\]](#page-23-1) [\[RS\\_Nm\\_02544\]](#page-24-0) [\[RS\\_Nm\\_02546\]](#page-20-2) [\[RS\\_Nm\\_02547\]](#page-22-0) [\[RS\\_Nm\\_02548\]](#page-22-1) [\[RS\\_Nm\\_02549\]](#page-19-2) [\[RS\\_Nm\\_02550\]](#page-20-1) [\[RS\\_Nm\\_02571\]](#page-24-1) [\[RS\\_Nm\\_02572\]](#page-25-1) [\[RS\\_Nm\\_02573\]](#page-16-2) [\[RS\\_Nm\\_02574\]](#page-27-0)

<span id="page-34-0"></span>**7 References**

<span id="page-34-2"></span>[2] Glossary

<span id="page-34-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-34-3"></span>[3] Layered Software Architecture

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

35 of 35 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Management