**Document Title** Requirements on AUTOSAR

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

**Document Identification No** 927

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

Network Management

• No content changes

document

• Editorial changes/clarifications

• Editorial changes/clarifications

has been incorporated into this

• Nm handling has been reworked

• Editorial changes/clarifications

• Dynamic PNC Mapping added

• Editorial changes/clarifications

• Use Cases added

published

5

1 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

• Node detection bit has been replaced with Repeat Message Request bit

• Synchronized PNC shutdown added

• Changed Document Status from Final to

• Refined Partial Network Cluster handling

• AUTOSAR\_SRS\_Network-Management

Management

4

2 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

• No content changes

• Initial release

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 1.5.1

2018-10-31 1.5.0

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Management

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Use Cases](#page-8-0) 9

[5 Requirements Specification](#page-9-0) 10

[6 Requirements Tracing](#page-39-0) 40

[7 References](#page-40-0) 41

[A Change history of AUTOSAR traceable items](#page-41-0) 42

[lease R22-11](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [A.1.1 Added Requirements in R22-11](#page-41-2) . . . . . . . . . . . . . . . . . 42 [A.1.2 Changed Requirements in R22-11](#page-41-3) . . . . . . . . . . . . . . . . 42 [A.1.3 Deleted Requirements in R22-11](#page-43-0) . . . . . . . . . . . . . . . . . 44 [A.1.4 Added Constraints in R22-11](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [A.1.5 Changed Constraints in R22-11](#page-43-2) . . . . . . . . . . . . . . . . . 44 [A.1.6 Deleted Constraints in R22-11](#page-44-0) . . . . . . . . . . . . . . . . . . 45

[lease R23-11](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [A.2.1 Added Requirements in R23-11](#page-44-2) . . . . . . . . . . . . . . . . . 45 [A.2.2 Changed Requirements in R23-11](#page-44-3) . . . . . . . . . . . . . . . . 45 [A.2.3 Deleted Requirements in R23-11](#page-44-4) . . . . . . . . . . . . . . . . . 45 [A.2.4 Added Constraints in R23-11](#page-44-5) . . . . . . . . . . . . . . . . . . . 45 [A.2.5 Changed Constraints in R23-11](#page-44-6) . . . . . . . . . . . . . . . . . 45 [A.2.6 Deleted Constraints in R23-11](#page-44-7) . . . . . . . . . . . . . . . . . . 45

[lease R24-11](#page-44-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-41-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-44-1)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-44-8)

4 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

[5.1 Functional Requirements](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Configuration](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.2 Initialization](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.3 Normal Operation](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.4 Fault Operation](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.5 Nm Coordination](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.1.6 Partial Networking](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2 Non-Functional Requirements](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [5.2.1 Layout Requirements](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [5.2.2 Timing Requirements](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [5.2.3 Resource Usage](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [5.2.4 Hardware independency](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38

**Contents**

Management

[A.3.1 Added Requirements in R24-11](#page-44-9) . . . . . . . . . . . . . . . . . 45 [A.3.2 Changed Requirements in R24-11](#page-45-0) . . . . . . . . . . . . . . . . 46 [A.3.3 Deleted Requirements in R24-11](#page-45-1) . . . . . . . . . . . . . . . . . 46

5 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

Management

<span id="page-5-0"></span>**1 Scope of Document**

and/or application.

The requirements apply on following functional entities:

• Network Management coordinating a particular Nm-cluster.

• Network Management bus specifics for a particular bus.

This document specifies requirements on the AUTOSAR Network Management.

• Gateway and Interoperability of Network Management between Nm-clusters.

The communication system where Nm is applicable has to support a "bus sleep" mode. That means that the transceiver of the communication system can switch to a low power mode and can be switched again to full power mode by (specific) bus traffic

6 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

Management

<span id="page-6-0"></span>**2 Conventions to be used**

([\[1\]](#page-40-1)).

Traceability ([\[1\]](#page-40-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

Management

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

Nm Network Management PN Partial Network

PNI Partial Network Information

Nm Message Refers to the payload transmitted on the bus. It contains the User

Nm Node A ECU (electornic controll unit) which is connected to one or more

Nm cluster Set of Nm nodes coordinated with the use of the Nm algorithm. Nm instance A Nm instance represents the current status of one Nm cluster in-

The acronyms/abbreviations and terms not provided in tables above are included in the

8 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

Node Identifier.

side one Nm node

Nm clusters

Data as well as the Control Bit Vector and may contain the Source

**Abbreviation / Acronym Description**

**Term Description**

AUTOSAR Glossary [\[2\]](#page-40-2).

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

9 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

specification can be used.

<span id="page-8-0"></span>**4 Use Cases**

0001 Synchronous Shutdown

0002 Sub-networks

0003 Keep Nm Cluster Awake

0006 Partial Network Gateway

AUTOSAR Glossary [\[2\]](#page-40-2).

Synchronous Shutdown

**ID Name Description**

Management

<span id="page-9-0"></span>**5 Requirements Specification**

<span id="page-9-3"></span>**[RS\_Nm\_00150] Specific features of the Network Management shall be config-**

• Detection of present nodes – [\[RS\\_Nm\\_00153\]](#page-16-0)

• Nm Coordination support – [\[RS\\_Nm\\_02514\]](#page-21-1)

• Bus load reduction – [\[RS\\_Nm\\_00142\]](#page-35-1)

• Immediate Transmission Confirmation

• Sending node identifier – [\[RS\\_Nm\\_02505\]](#page-17-0) • Receiving node identifier – [\[RS\\_Nm\\_02506\]](#page-18-0)

• Bus Keep Awake Services – [\[RS\\_Nm\\_00047\]](#page-13-0) • Partial Networking extensions – [\[RS\\_Nm\\_02517\]](#page-24-0)

• Dynamic PNC Mapping – [\[RS\\_Nm\\_02547\]](#page-27-0)

• Synchronized PNC shutdown – [\[RS\\_Nm\\_02548\]](#page-27-1)

10 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

• User data support – [\[RS\\_Nm\\_02503\]](#page-16-1), [\[RS\\_Nm\\_02504\]](#page-16-2)

• Configurable Role In Cluster Shutdown – [\[RS\\_Nm\\_02511\]](#page-18-1)

The following features of the Network Management shall be configurable:

• Notification that all other ECUs are (no more) ready to sleep (i.e. Remote Sleep Indication (Cancellation)) – [\[RS\\_Nm\\_00052\]](#page-15-0), [\[RS\\_Nm\\_02509\]](#page-15-1)

<span id="page-9-1"></span>**5.1 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

<span id="page-9-2"></span>**5.1.1 Configuration**

**urable**

*Description:*

*Rationale:* Scalability

*AppliesTo:* AP, CP

*Use Case:* Configuration of ECU SW

–

*Dependencies:* –

*Supporting Material:*

c

d

Management

<span id="page-10-2"></span>**[RS\_Nm\_00151] The Network Management algorithm shall allow any node to**

*Description:* The Network Management algorithm shall allow any node to integrate into an

<span id="page-10-1"></span>**[RS\_Nm\_00043] Nm shall not prohibit bus traffic with Nm not being initialized**

*Rationale:* Initialization delays or errors of Nm shall not prohibit the communication of

11 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

It shall be possible that software modules are enabled to access the

communication system, independent of the presence of Nm (Nm initialized or

• Nodes that have been connected to a running vehicle network (e.g. by

• Nodes that have recovered from fault state

<span id="page-10-0"></span>**5.1.2 Initialization**

d

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* AP, CP

c

d

c

*Dependencies:* –

*Use Case:* See rationale *AppliesTo:* AP, CP

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

not).

–

application software.

*Use Case:* ECU without Nm or Nm starts later (see rationale)

**integrate into an already running Nm cluster**

Integration of • Late nodes

service)

already running Nm cluster.

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

Management

<span id="page-11-2"></span>**[RS\_Nm\_00044] The Nm shall be applicable to different types of communication systems which are in the scope of AUTOSAR and support a bus sleep mode.**

> Network management mechanisms for each supported protocol shall be realized using a limited number of predefined Nm states and Nm transitions. The events triggering the transitions between states and the actions taken on

these transitions may be protocol specific. A bus sleep mode shall be supported for each protocol. Nm shall be executable on asynchronous

<span id="page-11-1"></span>**[RS\_Nm\_02515] Nm shall offer a generic possibility to run other Nms than the**

on a single network shall be done the same way.

*Use Case:* Running ISO 17356-5: Nm Specification or another Legacy-Nm on one of the

5

12 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

which are in the scope of AUTOSAR.

state definitions.

*Use Case:* ECU with CAN and FlexRay, Ethernet

communication systems (e.g. CAN) as well as on synchronous communication systems (e.g. FlexRay), and also on any other types of communication systems

In today's cars, multiple different communication systems are implemented. For energy consumption, all ECUs have to be able to switch into a low power mode. Therefore, network management is necessary for all communication systems. To facilitate understanding, Nm shall be constructed from a common set of

Support for managing a non AUTOSAR-Nm based network shall be done either

by extending/modifying an existing bus-specific Nm or by introducing a Complex Device Driver (CDD) which uses the generic interfaces of the Nm. Support for running both one of the AUTOSAR-Nm and a non AUTOSAR-Nm

The actual extensions for bus-specific Nms or CDDs are not specified by

<span id="page-11-0"></span>**5.1.3 Normal Operation**

d

*Description:*

*Rationale:*

*Supporting Material:*

**AUTOSAR-Nms**

*Description:*

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP

c

d

*Dependencies:* –

*AppliesTo:* AP, CP

–

*Upstream requirements:* [RS\\_Main\\_00190](#page-39-2)

AUTOSAR.

networks.

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

Management

4

<span id="page-12-0"></span>**[RS\_Nm\_00045] Nm shall provide services to coordinate shutdown of Nm-**

<span id="page-12-1"></span>**[RS\_Nm\_02513] Nm shall provide functionality which enables upper layers to**

*Description:* Nm shall provide an interface which enable upper layers to coordinate the

different Nm modes (especially sleep and wake-up/keep awake).

Enable the Nm Coordinator to control multiple bus-specific Nms.

13 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

In today's cars, multiple different communication systems are implemented. Therefore, ECUs might be connected to multiple communication channels (e.g. 2 CAN clusters, 1 FlexRay cluster, etc.). Not in all cases all channels have to be in full power mode. Because of that, each channel has to be able to be started

*Description:* Nm has to provide services to coordinate shutdown of Nm-clusters

independently of each other.

up or shut down separately.

*Rationale:* Enable control of Nm from the upper layers.

Related requirement [\[RS\\_Nm\\_02512\]](#page-19-0)

Nm Coordinator

*Use Case:* Gateways with more than one bus

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*AppliesTo:* AP, CP

**control the sleep mode.**

*Dependencies:* –

*Supporting Material:*

*Use Case:* Control of Nm

*AppliesTo:* AP, CP

c

d

–

**clusters independently of each other** *Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

Management

<span id="page-13-1"></span>**[RS\_Nm\_00046] It shall be possible to trigger the startup of all Nodes at any Point**

At a specific point in time all nodes connected to Nm-cluster have to be started-up (e.g. if the car is started). Because of that Nm has to provide services to start up Nm of all nodes connected to a Nm-cluster at any point in time. The point in time can not be calculated offline, therefore this service has

Note regarding FlexRay networks: Under certain circumstances, a shutdown may be required before a startup can occur. In this situation substantial delays

All nodes means all nodes connected to clamp 30 (nodes permanently connected to power supply). ECUs connected to clamp 15 (nodes power supplied through some power relay) have to be treated separately, due to the fact that they cannot be started-up at any point in time. Note: "Passive Nodes" are not able to initiate a start-up of a Nm-cluster, but they are able to be woken

up if any other node initiates a start-up. Please refer [\[RS\\_Nm\\_02511\]](#page-18-1)

<span id="page-13-0"></span>**[RS\_Nm\_00047] Nm shall provide a service to request to keep the bus awake and**

The application implemented on one ECU must be enabled to signal at any point in time after the Nm has been initialized, that it requests to keep the bus

These bus keep awake services shall not be available for nodes configured to

awake and at any other point in time want to cancel this request.

14 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

not contribute to the cluster shutdown decision, refer [\[RS\\_Nm\\_02511\]](#page-18-1)

**in Time**

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* AP, CP

c

d

*Dependencies:* –

*AppliesTo:* AP, CP

–

**a service to cancel this request.**

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Rationale:* Basic Nm functionality

–

*Use Case:* See Rationale

d

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

may occur.

to be accessible at any time.

*Use Case:* Driver enters the car and wants to start the engine.

Management

<span id="page-14-0"></span>**[RS\_Nm\_00048] Nm shall put the communication controller into sleep mode if**

*Description:* If no Application/ECU connected to a Nm-cluster requires bus communication,

*Description:* The Nm shall provide an interface to retrieve information about the current state

*Rationale:* The application shall be able to get Nm state information by accessing specific interfaces of Nm. The Nm state reflects the state of the bus.

<span id="page-14-2"></span>**[RS\_Nm\_00051] Nm shall inform application when Nm state changes occur.**

*Description:* Nm shall provide an interface, which can be used by applications to get informed when specific Nm state changes occur.

*Use Case:* Especially the transition to sleep state to switch off transceiver is interesting.

5

15 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

*Rationale:* Applications shall be enabled to react on state changes.

<span id="page-14-1"></span>**[RS\_Nm\_00050] The Nm shall provide the current state of Nm**

Nm shall indicate to put the communication controller into sleep mode.

**there is no bus communication**

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Rationale:* Basic Nm functionality *Dependencies:* [\[RS\\_Nm\\_00047\]](#page-13-0) *Use Case:* See Rationale

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

of Nm.

*AppliesTo:* AP, CP

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* AP, CP

*Supporting Material:*

*AppliesTo:* AP, CP

*Use Case:* See Rationale

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Supporting Material:*

Management

4

<span id="page-15-0"></span>**[RS\_Nm\_00052] The Nm interface shall signal to the application that all other**

*Description:* Nm shall provide an interface, which signals to an application that all other

*Use Case:* Internal check in the application if ECU unintentionally keeps the bus awake.

<span id="page-15-1"></span>**[RS\_Nm\_02509] The Nm interface shall signal to the application that at least one**

*Description:* Nm shall provide an interface, which signals to an application that at least one other applications/ECUs is not ready for sleep anymore.

External network management gateway coordination.

16 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

*Rationale:* Notification that a bus is kept awake if necessary.

*Use Case:* Identification of the last node that keeps the bus awake.

applications/ECUs are ready for sleep.

External network management coordination.

*Rationale:* Prohibition of unintentional keep awake.

*Supporting Material:*

c

d

c

d

c

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Dependencies:* [\[RS\\_Nm\\_02509\]](#page-15-1)

–

**ECU is not ready to sleep anymore.** *Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Dependencies:* [\[RS\\_Nm\\_00052\]](#page-15-0)

–

*AppliesTo:* CP

*Supporting Material:*

*AppliesTo:* CP

*Supporting Material:*

**ECUs are ready to sleep.**

Management

<span id="page-16-1"></span>**[RS\_Nm\_02503] The Nm API shall optionally give the possibility to send user**

Nm shall guarantee data consistency for the write operation.

<span id="page-16-2"></span>**[RS\_Nm\_02504] The Nm API shall optionally give the possibility to get user data**

Nm shall guarantee data consistency for the read operation.

<span id="page-16-0"></span>**[RS\_Nm\_00153] The Network Management shall optionally provide a possibility**

5

17 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

attached to every Nm message sent on the bus.

*Rationale:* Exchange of system relevant information within the network.

included in a received Nm message.

request, send their Nm-related data.

body controller, ...)

*Use Case:* Distribution of wakeup-reason in the network.

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Distribution of wakeup-reason in the network.

The Nm API shall optionally give the possibility to set the user data that may be

The Nm API shall optionally give the possibility to get the user data that may be

The Network Management shall optionally provide a possibility to detect nodes

This feature is statically configurable(available or not)(see [\[RS\\_Nm\\_00150\]](#page-9-3)). Comment: This function is only needed in master ECUs (e.g. head unit, central

that are currently present on the bus. It shall be possible that nodes, on

**data**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*AppliesTo:* CP

**to detect present nodes**

*Dependencies:* –

*AppliesTo:* CP

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

Management

4

<span id="page-17-1"></span>**[RS\_Nm\_02508] Every node shall have a node identifier associated with it that is**

*Description:* Every node shall have associated with it a node identifier that is unique in the

<span id="page-17-0"></span>**[RS\_Nm\_02505] The Nm shall optionally set the local node identifier to the Nm-**

*Description:* The Nm shall optionally set the local node identifier to the Nm-message. See

18 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

*Use Case:* The Vehicle State Management can use this information to check the

*Rationale:* For diagnostics purposes and configuration checks.

completeness of the network.

*Dependencies:* –

*AppliesTo:* CP

**unique in the Nm-cluster.**

*Dependencies:* –

*Supporting Material:*

**message**

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

–

also [\[RS\\_Nm\\_00150\]](#page-9-3).

Nm-cluster. *Rationale:* Avoidance of node misidentification.

*Supporting Material:*

c

d

c

d

c

Management

<span id="page-18-0"></span>**[RS\_Nm\_02506] The Nm API shall give the possibility to read the source node**

<span id="page-18-1"></span>**[RS\_Nm\_02511] It shall be possible to configure the Network Management of a**

It shall be possible to configure the Network Management of a node so that it

Specifically, it shall be possible to configure some nodes of a cluster so that they are not able to broadcast the information used by other nodes to trigger shutdown, i.e., they have no Nm-related communication defined for the node. Such nodes shall not be capable of keeping the bus awake, but they are required to shut down in a manner consistent with the others. See also

Eliminating unnecessary communication reduces bus and buffer overhead. Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility that only fault tolerant nodes control shutdown. However, these

In a dual channel FlexRay cluster with some single channel nodes, the cluster can be configured so that only dual channel nodes influence the shutdown. This ensures that all shutdown votes are replicated on across channels even though some nodes are only connected to one channel, thus making the

nodes shall be otherwise capable of normal communication.

decision process robust against the loss of a channel.

19 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

**node so that it does not contribute to the cluster shutdown decision.**

does not contribute to the cluster shutdown decision.

consistency for the read operation.

identifier. See also [\[RS\\_Nm\\_00150\]](#page-9-3). *Rationale:* Exchange of system relevant information within the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

The Nm API shall give the possibility to read the source node identifier of the sender from the most recently received Nm message. Nm shall guarantee data

Note: This Nm API is optional, since it is optional to send the source node

**identifier of the sender**

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP

–

c

d

*Dependencies:* –

*AppliesTo:* CP

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

[\[RS\\_Nm\\_00150\]](#page-9-3).

Management

<span id="page-19-1"></span>**[RS\_Nm\_02536] Nm shall provide functionality to start-up without requesting the**

*Description:* Nm shall provide an interface which triggers the transition to the Network Mode

<span id="page-19-0"></span>**[RS\_Nm\_02512] The Nm shall give the possibility to enable or disable the network management related communication configured for an active Nm node**

related communication configured for an active Nm node.

*Rationale:* Conformance to ISO 14229 CommunicationControl (28 hex) service

<span id="page-19-2"></span>**[RS\_Nm\_02573] <Bus>Nm shall handle retransmission of NM-PDUs**

accepted or not confirmed by the lower layer.

*Rationale:* Retry transmission requests of the <Bus>Nm should cover error cases, where the lower layer cannot transmit the Nm messages.

5

20 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

The Nm shall give the possibility to enable or disable the network management

By default network management related communication shall be enabled.

<Bus>Nm has to perform a retry transmission handling for NM-PDU in the context of the main function calls, if transmission of this NM-PDU was not

*Rationale:* A node has to participate to the network management without actively

without keeping the network awake.

requesting communication.

**network.**

*Dependencies:* –

*AppliesTo:* CP

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Use Case:* A bus wake-up occurs.

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Dependencies:* [\[RS\\_Nm\\_02511\]](#page-18-1) *Use Case:* Diagnostics

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*AppliesTo:* CP

Management

4

<span id="page-20-1"></span>**[RS\_Nm\_00137] Nm shall perform communication system error handling for er-**

behavior, the error handling must be performed by Nm.

21 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

Focus: bus errors, not protocol errors. Example: loss of Nm message is handled.

If bus errors of a specific bus on which Nm is running have impact on the Nm

*Use Case:* Cover error cases if the lower layer is not able to transmit NM-PDUs.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02550\]](#page-24-1), [\[RS\\_Nm\\_02546\]](#page-25-0)

*AppliesTo:* CP

<span id="page-20-0"></span>**5.1.4 Fault Operation**

–

**rors that have impact on the Nm behavior.**

*Upstream requirements:* [RS\\_Main\\_00011](#page-39-3)

*Rationale:* Error handling

*Use Case:* Communication loss

–

*Supporting Material:*

c

d

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP

Management

<span id="page-21-1"></span>**[RS\_Nm\_02514] It shall be possible to group networks into** *Nm Coordination*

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

<span id="page-21-2"></span>**[RS\_Nm\_02516] All AUTOSAR Nm instances shall support the Nm Coordinator**

5

22 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

All AUTOSAR Nm instances shall support the Nm Coordinator functionality of the Generic Nm Interface including Bus synchronization on demand. Bus Synchronization on demand allows for synchronization of an Nm-cluster at an arbitrary point in time, meaning the Nm-Timeout Timers in all nodes of the

<span id="page-21-0"></span>**5.1.5 Nm Coordination**

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Cluster*.

networks.

synchronization algorithm.

**functionality including Bus synchronization on demand**

Nm-cluster are restarted simultaneously.

multiple Nm clusters independently.

*Clusters*

*Description:*

*Dependencies:* –

*AppliesTo:* CP

*nate* are available in [\[2\]](#page-40-2).

*Supporting Material:*

c

d

*Description:*

Note:

*Use Case:* Nm Coordinator

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

d

Management

4

<span id="page-22-0"></span>**[RS\_Nm\_02535] The Nm coordination shall support the coordination of nested**

Nm-cluster are restarted.

Bus synchronization on demand allows synchronization of a Nm-cluster for an

The Nm coordination algorithm shall support coordination of a second level of bus hierarchy, when shutting down coordinated buses. There is no limitation of

The network management stack allows to have a coordinated shutdown of more than one bus if an ECU exists which is connected to the buses which are to be coordinated. The functionality is included in the NmIf module. However,

1. If a sub-bus exists on a coordinated bus, which is connected by a gateway, this sub-bus can currently not be added to the list of coordinated buses, because the algorithm only handles one level. As a result, a coordinated bus

2. The functionality is not reliable, because, if the coordinating ECU fails, the buses will no longer be coordinated and act on their own; that is, they will – if no node is active – shut down independently. This concept intent to fix these

may shut down, but connected sub buses may still be active.

23 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

arbitrary point of time; in result, Nm-Timeout Timers in all nodes of the

*Rationale:*

*Supporting Material:*

**sub-buses**

*Description:*

*Rationale:*

*Dependencies:* –

*AppliesTo:* CP

*Supporting Material:*

c

*Use Case:* Nested Gateways

–

c

d

*Dependencies:* –

*AppliesTo:* CP

*Use Case:* Nm Coordinator

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

hierarchy levels.

shortcomings.

there are currently two limitations

Management

<span id="page-23-1"></span>**[RS\_Nm\_02537] The Nm Coordinator shall be able to abort the coordinated shut-**

*Use Case:* Internal or external communication request during coordinated shutdown of

As long as the coordinated shutdown is not completed, a network request on one of the coordinated buses shall be forwarded to other buses of this

**down**

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

<span id="page-23-0"></span>**5.1.6 Partial Networking**

**sage Request (optional)**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

reception.

–

*Dependencies:* [\[RS\\_Nm\\_00153\]](#page-16-0), [\[RS\\_Nm\\_02547\]](#page-27-0) *Use Case:* Node detection, Dynamic PNC Mapping

d

c

Note:

d

*Description:*

*Supporting Material:*

c

*Rationale:* –

*AppliesTo:* CP

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

buses.

–

Coordination cluster.

*Rationale:* The state of all coordinated buses shall be the same

The definitions of *Partial Networking* is available in more details in [\[3\]](#page-40-3).

<span id="page-23-2"></span>**[RS\_Nm\_02549] Nm shall offer interfaces to Request and indicate Repeat Mes-**

receiving nodes to enter NmRepeatMessage state.

This feature shall be statically configurable (available or not).

24 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

One bit in the Nm Control Bit Vector shall be used to propagate the need for

There shall be an interface to set the value of this bit in the <Bus>Nm and the Repeat Message Request bit and one to indicate the change of this bit during

Management

<span id="page-24-0"></span>**[RS\_Nm\_02517] CanNm shall support Partial Networking on CAN**

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

• Shutting down of Electric Park Brake (EPB)

<span id="page-24-1"></span>**[RS\_Nm\_02550] FrNm shall support Partial Networking on FlexRay**

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

• Shutting down of Electric Park Brake (EPB)

25 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

*Description:* FrNm shall support Partial Networking on FlexRay.

It is necessary to implement complete partial network support on the bus protocol CAN, to reduce the power consumption of CAN communication

It is necessary to implement complete partial network support on the bus protocol FlexRay, to reduce the power consumption of FlexRay communication

*Description:* CanNm shall support Partial Networking on CAN.

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

domains.

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

domains.

–

• Hazard flashers

• Hazard flashers

d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP

c

d

*Dependencies:* –

*AppliesTo:* CP

Management

<span id="page-25-0"></span>**[RS\_Nm\_02546] UdpNm shall support Partial Networking on Ethernet**

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

• Shutting down of Electric Park Brake (EPB)

<span id="page-25-1"></span>**[RS\_Nm\_02519] The Nm Control Bit Vector shall contain a PNI (Partial Network**

0: Nm message does not contain PN request information 1: Nm message contains PN request information (PNI)

The Nm Control Bit Vector shall contain a PNI (Partial Network Information) bit

This is required to assure the compatibility between carry over parts from current vehicle platforms and valid ECUs with Partial Networking. Current

ECUs may not send Nm messages with PN request information.

26 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

It is necessary to implement complete partial network support on the bus protocol Ethernet, to reduce the power consumption of Ethernet communication

*Description:* UdpNm shall support Partial Networking on Ethernet.

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

domains.

• Hazard flashers

with the following meaning:

d

*Rationale:*

*Use Case:*

*Supporting Material:*

**Information) bit.**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Use Case:* – *AppliesTo:* AP, CP

c

d

*Dependencies:* –

*AppliesTo:* AP, CP

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0)

–

Management

<span id="page-26-0"></span>**[RS\_Nm\_02527] Nm shall implement a filter algorithm dropping all Nm messages**

<span id="page-26-1"></span>**[RS\_Nm\_02528] Nm shall provide a service which allows for instantaneous send-**

*Rationale:* A PN request originating from the ECU needs to be sent out as fast as possible

27 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

*Description:* In case of a change of requested PNs Nm Message(s) shall be sent

information included with Nm and <Bus>Nm.

Nm shall implement a filter algorithm dropping all Nm messages that are not

relevant for the ECU. The algorithm uses the Partial Network request

**that are not relevant for the ECU**

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0)

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0)

–

spontaneously.

to avoid long latency

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* –

*Use Case:* – *AppliesTo:* AP, CP

**ing of Nm messages.**

*Use Case:* – *AppliesTo:* AP, CP

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

Management

<span id="page-27-0"></span>**[RS\_Nm\_02547] <Bus>Nm shall be able to propagate and evaluate the need for**

One bit in the Nm Control Bit Vector shall be used to propagate the need for

There shall be an interface to set the value of this bit in the <Bus>Nm and the Repeat Message Request bit and one to indicate the change of this bit during

• request Nm PDU, where the bit for partial networking learning and Repeat

• response Nm PDU, where only the bit for partial networking learning is set

This feature shall be statically configurable (available or not) (see

**Partial Networking Learning (optional)**

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

reception.

*Use Case:* Dynamic PNC Mapping

**mediate PNC coordinator (optional)**

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Status:* DRAFT

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0)

*AppliesTo:* CP

[\[RS\\_Nm\\_00150\]](#page-9-3))

Partial Networking Learning.

Partial Network learning differs between:

Message Request bit are both set,

synchronized PNC shutdown.

PNC leaf node ignores this bit.

(but Repeat Message Request bit stays unset).

<span id="page-27-1"></span>**[RS\_Nm\_02548] <Bus>Nm shall be able to propagate and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or inter-**

One bit in the Nm Control Bit Vector shall be used to propagate the

to indicate the set bit during reception. This feature shall be statically

configurable (available or not)(see [\[RS\\_Nm\\_00150\]](#page-9-3)).

*Use Case:* Synchronized PNC shutdown of the PNC within the network, to reduce the

propagation time to release the PNC across all affected ECUs.

5

28 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

There shall be an interface to set the value of this bit in the <Bus>Nm and one

This bit is used to indicate that a top-level PNC coordinator released at least one PNC. This bit is evaluated only by an intermediate PNC coordinator. A

*Status:* DRAFT

d

*Description:*

*Supporting Material:*

c

d

*Description:*

*Rationale:*

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP

Management

4

<span id="page-28-0"></span>**[RS\_Nm\_02540] The Nm Control Bit Vector shall contain a PN shutdown request**

• request Nm PDU, where the bit for partial networking and PN shutdown request bit are both set as ECU in role of an top-level PNC coordinator, • forward Nm PDU, where the bit for partial networking and PN shutdown request bit are both set as ECU in role of an intermediate PNC coordinator.

The Nm Control Bit Vector shall contain a PN shutdown request bit with the

• 0: Nm message does not contain synchronized Partial Network shutdown

This bit is used to indicate that a top-level PNC coordinator release at least one PNC. This bit is evaluated only by an intermediate PNC coordinator. A PNC

• 1: Nm message does contain synchronized Partial Network shutdown

Synchronized PNC shutdown differs between:

*Supporting Material:*

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

following meaning:

request for at least one PNC

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02550\]](#page-24-1), [\[RS\\_Nm\\_02546\]](#page-25-0)

*Use Case:* Synchronized PNC shutdown of the PNC within the network

<span id="page-28-1"></span>**[RS\_Nm\_02542] The <Bus>Nm of the top-level PNC coordinator shall set the PN**

The <Bus>Nm of a top-level PNC coordinator shall transmit a PN shutdown message if at least one PNC was released. A PN shutdown message set the PN shutdown request bit and the PNC bit of the released PNCs to 1. Thus, only

the released PNCs are considered in the PN shutdown message. The

5

29 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

leaf node ignore this bit.

**shutdown request bit if a least one PNC is released**

remaining PNC bits are set to 0.

request

c

**bit.**

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

c

d

*AppliesTo:* CP

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

Management

4

intermediate PNC coordinator or PNC leaf node.

<span id="page-29-0"></span>**[RS\_Nm\_02571] Nm shall handle requests for synchronized PNC shutdown**

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02550\]](#page-24-1), [\[RS\\_Nm\\_02546\]](#page-25-0)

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

c

*AppliesTo:* CP

–

c

d

*AppliesTo:* CP

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

transmit a NM-PDU.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02550\]](#page-24-1), [\[RS\\_Nm\\_02546\]](#page-25-0)

*Use Case:* Synchronized PNC shutdown of the PNC within the network.

30 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

Management

<span id="page-30-0"></span>**[RS\_Nm\_02544] Nm shall forward the indication of a PN shutdown message**

*Use Case:* Forwarding of a synchronized PNC shutdown request to support a PNC

<span id="page-30-1"></span>**[RS\_Nm\_02572] <Bus>Nm shall transmit requests for synchronized PNC shut-**

The Nm of an ECU in role a top-level PNC coordinator or intermediate PNC coordinator handle requests for a synchronized PNC shutdown. Therefore NM indicate to start or stop a PNC shutdown process. If a PNC shutdown process has been started for a particular NM-Channel, then the <Bus>Nm fetch the aggregated requests for a synchronized PNC shutdown as PNC bit vector and

transmit the NM-PDU as PN shutdown message on the corresponding NM-Channel. The <Bus>Nm indicate a successfully transmission to the Nm.

<Bus>Nm shall handle the transmission of NM-PDUs as PN shutdown message as fast as possible, to minimize the delay for propagation of PN

Otherwise a re-transmission shall be performed if configured.

31 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

shutdown messages across the PN topology.

*Use Case:* Synchronized PNC shutdown of the PNC within the network.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02550\]](#page-24-1), [\[RS\\_Nm\\_02546\]](#page-25-0)

shutdown almost in the same point in time

The Nm of an ECU in role of an intermediate PNC coordinator shall immediately forward an indication of a received PN shutdown messages to

Requests for synchronized PNC shutdown shall be immediately forwarded to the ComM, to minimize the delay for propagation of PN shutdown messages

*Status:* DRAFT

d

*Description:*

*Rationale:*

*Supporting Material:*

c

d

*AppliesTo:* CP

**down as NM-PDU**

*Description:*

*Rationale:*

*Supporting Material:*

c

*AppliesTo:* CP

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

ComM

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

within the PNC network

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02550\]](#page-24-1), [\[RS\\_Nm\\_02546\]](#page-25-0)

Management

<span id="page-31-0"></span>**[RS\_Nm\_02561] Nm shall support Partial Networking**

*Rationale:* Nm maintain the PNC timer handling and indicate changes regarding internal

Nm stores the latest IRA (internal request array) which represents the internal PNC requests as PNC bit vector. The IRA is stored per given Nm-channel and

Nm shall calculate the combined partial network request status EIRA (External and Internal Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting EIRA

provided to <Bus>Nm to be transmitted within the Nm message.

<span id="page-31-2"></span>**[RS\_Nm\_02563] Nm shall calculate the combined partial network request status**

32 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

and external PNC request to the upper layer

<span id="page-31-1"></span>**[RS\_Nm\_02562] Nm shall support channel-specific storage of IRA** d

*Description:* Nm shall support channel-specific storage of IRA

*Description:* Nm shall support Partial Networking

*Use Case:* The power consumption reduction

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0)

–

requests.

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02561\]](#page-31-0)

*Status:* DRAFT

*Dependencies:* –

*AppliesTo:* CP

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

**EIRA** d

*Description:*

*Supporting Material:*

c

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Use Case:* – *AppliesTo:* CP

d

c

Management

<span id="page-32-0"></span>**[RS\_Nm\_02564] Nm shall calculate the status of the external partial network**

<span id="page-32-1"></span>**[RS\_Nm\_02565] <Bus>Nm shall communicate EIRA and ERA requests to the**

<span id="page-32-2"></span>**[RS\_Nm\_02566] Nm shall support channel-specific configuration for ERA** d

33 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

*Description:* Nm shall support channel-specific configuration for ERA

Nm shall communicate EIRA and ERA requests to the upper layers using dedicated APIs (not contained in the System Description but generated during

Nm shall calculate the status of the external partial network requests ERA (External Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting ERA

**requests ERA** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

c

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Supporting Material:*

c

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

requests.

–

**upper layers using dedicated APIs** d

–

–

Ecu configuration)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02561\]](#page-31-0)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02561\]](#page-31-0)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02561\]](#page-31-0)

Management

<span id="page-33-4"></span>**[RS\_Nm\_02567] Nm shall support a global configuration for EIRA over all chan-**

<span id="page-33-3"></span>**[RS\_Nm\_02574] Nm shall provide a confirmation API to indicate the transmission**

*Description:* The Nm shall provide a confirmation API to indicated the transmission state of

*Rationale:* The confirmation indicate is needed to update the internal PNC processing.

*Use Case:* Synchronized PNC shutdown of the PNC within the network, re-start of PN

<span id="page-33-2"></span>**[RS\_Nm\_02541] Nm shall define a common layout of Nm messages.**

the communication system used.

Nm protocol specifies the Nm message format to have a common

5

34 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

understanding of the protocol, independently of the underlying physical layer of

a PNC bit vector per NM-Channel.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02550\]](#page-24-1), [\[RS\\_Nm\\_02546\]](#page-25-0)

*Description:* Nm shall support a global configuration for EIRA over all channels

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-24-0), [\[RS\\_Nm\\_02561\]](#page-31-0)

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

reset timer.

<span id="page-33-0"></span>**5.2 Non-Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

–

<span id="page-33-1"></span>**5.2.1 Layout Requirements**

**nels** d

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

**state PNC bit vector**

*AppliesTo:* CP

*Supporting Material:*

*Supporting Material:*

c

d

c

d

*Description:*

Management

4

<span id="page-34-1"></span>**[RS\_Nm\_00054] There shall be a deterministic time from the point where all**

*Rationale:* Determinism of network behavior, guarantee of synchronized sleep-mode.

35 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

The time required from the point in time when the Nm of each ECU agree on shutting down a communication system and the point in time when the communication system is really shutting down, has to be deterministic

(guarantee of min time and max time). This time must be statically configurable

**nodes agree to go to bus sleep to the point where bus is switched off.**

*Rationale:* Compatibility, interoperability, interpretation and creation of Nm messages.

*Dependencies:* – *Use Case:* – *AppliesTo:* AP, CP

–

<span id="page-34-0"></span>**5.2.2 Timing Requirements**

*Upstream requirements:* [RS\\_Main\\_00340](#page-39-4)

per cluster.

*Supporting Material:*

c

d

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* AP, CP

*Use Case:* See Rationale

–

Management

<span id="page-35-0"></span>**5.2.3 Resource Usage**

d

c

d

c

d

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

*Upstream requirements:* [RS\\_Main\\_00200](#page-39-5)

*Rationale:* Determinism

specified.

wakeup

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

Nm.

–

**predefined number of Nm messages** *Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

described in the specification.

*Rationale:* Flexibility

*AppliesTo:* AP, CP

*Use Case:* See Rationale

*Dependencies:* –

*Supporting Material:*

*Description:*

<span id="page-35-1"></span>**[RS\_Nm\_00142] Nm shall provide a mechanism to limit its bus load.**

Example: 3% in normal operation, 6% Bus load peak.

*Use Case:* Avoid solution like in ISO 17356-5: Nm Specification: alive messages after bus

<span id="page-35-2"></span>**[RS\_Nm\_00144] Nm shall support communication clusters of up to 64 ECUs**

*Description:* Communication clusters of up to 64 ECUs / controllers shall be supported by

<span id="page-35-3"></span>**[RS\_Nm\_00145] On a properly configured node, Nm shall tolerate a loss of a**

5

36 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

On a properly configured node, Nm shall tolerate a loss of a predefined number of Nm messages. The limitations of the number of message losses have to be

Nm shall not exceed a specified upper limit of bus load. This bus load has to be

Management

4

<span id="page-36-0"></span>**[RS\_Nm\_00146] The Nm shall tolerate a time jitter of Nm messages in one or**

*Description:* The Nm shall tolerate a time jitter of Nm messages in one or more ECUs.

<span id="page-36-1"></span>**[RS\_Nm\_00152] The specification and implementation shall be split-up into a communication system independent and communication system dependent**

*Use Case:* Usage of different bus systems (e.g. CAN, FlexRay, Ethernet) without implementing common logic more than once.

5

37 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

The specification and implementation shall be split-up into a communication system independent and communication system dependent parts (the

communication system dependent parts shall be based on the communication

The limitations of the jitter have to be described in the specification.

Robustness: There shall be no need for Nm to receive every Nm message. A loss of one message (in case of bursts) shall have no impact on the Nm

*Rationale:*

*Supporting Material:*

**more ECUs**

c

d

c

d

**parts.**

*Description:*

*Rationale:* Re-use *Dependencies:* –

*AppliesTo:* AP, CP

*Dependencies:* –

*AppliesTo:* AP, CP

behaviour.

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

*Rationale:* Robustness

*Dependencies:* –

*Supporting Material:*

*AppliesTo:* AP, CP

*Use Case:* Loss of Nm-message(s) must be tolerated

*Use Case:* Jitter of Nm-message(s) must be tolerated

system abstraction).

Management

4

All timing parameters of the Nm shall be configurable. This includes timings defining sending of Nm messages, minimum send repetitions, staying awake

• Time until network is shut down after all nodes have indicated that they are

• Time interval between two consecutive status indications of a node, whether

• Determination of timing depending on the configurable number of nodes.

<span id="page-37-1"></span>**[RS\_Nm\_00154] The Network Management API shall be independent from the**

*Description:* The Network Management API shall be independent from the communication

*Use Case:* Usage of Nm on different types of bus; only one interface independent of the

5

38 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

bus i.e. equal for CAN and FlexRay.

*Rationale:* Common, standardized interface to upper layers.

underlying bus architecture.

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c

d

*Rationale:* Flexibility

*AppliesTo:* AP, CP

–

<span id="page-37-0"></span>**5.2.4 Hardware independency**

*Upstream requirements:* [RS\\_Main\\_00150](#page-39-6)

**communication bus**

*Dependencies:* –

*AppliesTo:* AP, CP

*Dependencies:* –

c

d

–

*Upstream requirements:* [RS\\_Main\\_00420](#page-39-1)

<span id="page-37-2"></span>**[RS\_Nm\_00149] The timing of Nm shall be configurable.**

until common shutdown etc.

it is ready to sleep or not.

ready to sleep.

Management

4

39 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

*Supporting Material:*

c

–

Management

[\[RS\\_Nm\\_00043\]](#page-10-1) [\[RS\\_Nm\\_00044\]](#page-11-2) [\[RS\\_Nm\\_00045\]](#page-12-0) [\[RS\\_Nm\\_00046\]](#page-13-1) [\[RS\\_Nm\\_00047\]](#page-13-0) [\[RS\\_Nm\\_00048\]](#page-14-0) [\[RS\\_Nm\\_00050\]](#page-14-1) [\[RS\\_Nm\\_00051\]](#page-14-2) [\[RS\\_Nm\\_00052\]](#page-15-0) [\[RS\\_Nm\\_00144\]](#page-35-2) [\[RS\\_Nm\\_00145\]](#page-35-3) [\[RS\\_Nm\\_00146\]](#page-36-0) [\[RS\\_Nm\\_00149\]](#page-37-2) [\[RS\\_Nm\\_00150\]](#page-9-3) [\[RS\\_Nm\\_00151\]](#page-10-2) [\[RS\\_Nm\\_00152\]](#page-36-1) [\[RS\\_Nm\\_00153\]](#page-16-0) [\[RS\\_Nm\\_02503\]](#page-16-1) [\[RS\\_Nm\\_02504\]](#page-16-2) [\[RS\\_Nm\\_02505\]](#page-17-0) [\[RS\\_Nm\\_02506\]](#page-18-0) [\[RS\\_Nm\\_02508\]](#page-17-1) [\[RS\\_Nm\\_02509\]](#page-15-1) [\[RS\\_Nm\\_02511\]](#page-18-1) [\[RS\\_Nm\\_02512\]](#page-19-0) [\[RS\\_Nm\\_02513\]](#page-12-1) [\[RS\\_Nm\\_02514\]](#page-21-1) [\[RS\\_Nm\\_02516\]](#page-21-2) [\[RS\\_Nm\\_02517\]](#page-24-0) [\[RS\\_Nm\\_02519\]](#page-25-1) [\[RS\\_Nm\\_02527\]](#page-26-0) [\[RS\\_Nm\\_02528\]](#page-26-1) [\[RS\\_Nm\\_02535\]](#page-22-0) [\[RS\\_Nm\\_02536\]](#page-19-1) [\[RS\\_Nm\\_02537\]](#page-23-1) [\[RS\\_Nm\\_02540\]](#page-28-0) [\[RS\\_Nm\\_02541\]](#page-33-2) [\[RS\\_Nm\\_02542\]](#page-28-1) [\[RS\\_Nm\\_02544\]](#page-30-0) [\[RS\\_Nm\\_02546\]](#page-25-0) [\[RS\\_Nm\\_02547\]](#page-27-0) [\[RS\\_Nm\\_02548\]](#page-27-1) [\[RS\\_Nm\\_02549\]](#page-23-2) [\[RS\\_Nm\\_02550\]](#page-24-1) [\[RS\\_Nm\\_02571\]](#page-29-0) [\[RS\\_Nm\\_02572\]](#page-30-1) [\[RS\\_Nm\\_02573\]](#page-19-2) [\[RS\\_Nm\\_02574\]](#page-33-3)

[\[RS\\_Nm\\_00154\]](#page-37-1)

[\[RS\\_Nm\\_00054\]](#page-34-1)

<span id="page-39-0"></span>**6 Requirements Tracing**

<span id="page-39-6"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-39-4"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

analysis

functionality

<span id="page-39-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established

<span id="page-39-3"></span>**Requirement Description Satisfied by [RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_Nm\\_00137\]](#page-20-1)

> deployment and reallocation of AUTOSAR Application Software

<span id="page-39-5"></span><span id="page-39-2"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_Nm\\_02515\]](#page-11-1) **[RS\_Main\_00200]** Resource Efficiency [\[RS\\_Nm\\_00142\]](#page-35-1)

continuous timing requirement

software standards and consolidate de-facto standards for basic software

**Table 6.1: Requirements Tracing**

40 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

Management

<span id="page-40-0"></span>**7 References**

<span id="page-40-2"></span>[2] Glossary

<span id="page-40-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-40-3"></span>[3] Layered Software Architecture

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

41 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

Management

<span id="page-41-0"></span>**A Change history of AUTOSAR traceable items**

[\[RS\\_Nm\\_02571\]](#page-29-0) Nm shall handle requests for synchronized PNC shutdown

[\[RS\\_Nm\\_00043\]](#page-10-1) Nm shall not prohibit bus traffic with Nm not being initialized

[\[RS\\_Nm\\_00046\]](#page-13-1) It shall be possible to trigger the startup of all Nodes at any Point in Time

go to bus sleep to the point where bus is switched off. 5

42 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

independently of each other

[\[RS\\_Nm\\_00051\]](#page-14-2) Nm shall inform application when Nm state changes occur.

to cancel this request.

communication [\[RS\\_Nm\\_00050\]](#page-14-1) The Nm shall provide the current state of Nm

to sleep.

[\[RS\\_Nm\\_02573\]](#page-19-2) <Bus>Nm shall handle retransmission of NM-PDUs

links in the document.

**AUTOSAR Release R22-11**

NM-PDU

bit vector

<span id="page-41-3"></span>**A.1.2 Changed Requirements in R22-11**

<span id="page-41-2"></span>**A.1.1 Added Requirements in R22-11**

**Number Heading**

**Number Heading**

[\[RS\\_Nm\\_02572\]](#page-30-1)

[\[RS\\_Nm\\_02574\]](#page-33-3)

[\[RS\\_Nm\\_00044\]](#page-11-2)

[\[RS\\_Nm\\_00045\]](#page-12-0)

[\[RS\\_Nm\\_00047\]](#page-13-0)

[\[RS\\_Nm\\_00048\]](#page-14-0)

[\[RS\\_Nm\\_00052\]](#page-15-0)

[\[RS\\_Nm\\_00054\]](#page-34-1)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-41-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Added Requirements in R22-11**

<Bus>Nm shall transmit requests for synchronized PNC shutdown as

Nm shall provide a confirmation API to indicate the transmission state PNC

The Nm shall be applicable to different types of communication systems which are in the scope of Autosar and support a bus sleep mode.

Nm shall provide a service to request to keep the bus awake and a service

Nm shall put the communication controller into sleep mode if there is no bus

The Nm interface shall signal to the application that all other ECUs are ready

There shall be a deterministic time from the point where all nodes agree to

Nm shall provide services to coordinate shutdown of Nm-clusters

Management

4

[\[RS\\_Nm\\_00146\]](#page-36-0) The Nm shall tolerate a time jitter of Nm messages in one or more ECUs

[\[RS\\_Nm\\_00150\]](#page-9-3) Specific features of the Network Management shall be configurable

[\[RS\\_Nm\\_02503\]](#page-16-1) The Nm API shall optionally give the possibility to send user data [\[RS\\_Nm\\_02504\]](#page-16-2) The Nm API shall optionally give the possibility to get user data

[\[RS\\_Nm\\_02505\]](#page-17-0) The Nm shall optionally set the local node identifier to the Nm-message

does not contribute to the cluster shutdown decision.

[\[RS\\_Nm\\_02514\]](#page-21-1) It shall be possible to group networks into *Nm Coordination Clusters*

including Bus synchronization on demand

[\[RS\\_Nm\\_02535\]](#page-22-0) The Nm coordination shall support the coordination of nested sub-buses [\[RS\\_Nm\\_02536\]](#page-19-1) Nm shall provide functionality to start-up without requesting the network. 5

43 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

The Nm shall give the possibility to enable or disable the network management related communication configured for an active Nm node

Nm shall offer a generic possibility to run other Nms than the

Nm shall provide functionality which enables upper layers to control the

All AUTOSAR Nm instances shall support the Nm Coordinator functionality

The Nm Control Bit Vector shall contain a PNI (Partial Network Information)

Nm shall implement a filter algorithm dropping all Nm messages that are not

Nm shall provide a service which allows for instantaneous sending of Nm

impact on the Nm behavior. [\[RS\\_Nm\\_00142\]](#page-35-1) Nm shall provide a mechanism to limit its bus load.

number of Nm messages

an already running Nm cluster

[\[RS\\_Nm\\_00149\]](#page-37-2) The timing of Nm shall be configurable.

present nodes

sender

the Nm-cluster.

sleep mode.

AUTOSAR-Nms

relevant for the ECU

messages.

bit.

ready to sleep anymore.

communication bus

[\[RS\\_Nm\\_00144\]](#page-35-2) Nm shall support communication clusters of up to 64 ECUs

Nm shall perform communication system error handling for errors that have

On a properly configured node, Nm shall tolerate a loss of a predefined

The Network Management algorithm shall allow any node to integrate into

The Network Management shall optionally provide a possibility to detect

The Nm API shall give the possibility to read the source node identifier of the

Every node shall have a node identifier associated with it that is unique in

The Nm interface shall signal to the application that at least one ECU is not

It shall be possible to configure the Network Management of a node so that it

The Network Management API shall be independent from the

**Number Heading**

[\[RS\\_Nm\\_00137\]](#page-20-1)

[\[RS\\_Nm\\_00145\]](#page-35-3)

[\[RS\\_Nm\\_00151\]](#page-10-2)

[\[RS\\_Nm\\_00153\]](#page-16-0)

[\[RS\\_Nm\\_00154\]](#page-37-1)

[\[RS\\_Nm\\_02506\]](#page-18-0)

[\[RS\\_Nm\\_02508\]](#page-17-1)

[\[RS\\_Nm\\_02509\]](#page-15-1)

[\[RS\\_Nm\\_02511\]](#page-18-1)

[\[RS\\_Nm\\_02512\]](#page-19-0)

[\[RS\\_Nm\\_02513\]](#page-12-1)

[\[RS\\_Nm\\_02515\]](#page-11-1)

[\[RS\\_Nm\\_02516\]](#page-21-2)

[\[RS\\_Nm\\_02519\]](#page-25-1)

[\[RS\\_Nm\\_02527\]](#page-26-0)

[\[RS\\_Nm\\_02528\]](#page-26-1)

Management

4

The <Bus>Nm of the top-level PNC coordinator shall set the PN shutdown

<Bus>Nm shall be able to propagate and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator or intermediate

Nm shall offer interfaces to Request and indicate Repeat Message Request

<Bus>Nm shall communicate EIRA and ERA requests to the upper layers

<Bus>Nm shall be able to propagate and evaluate the need for Partial

[\[RS\\_Nm\\_02537\]](#page-23-1) The Nm Coordinator shall be able to abort the coordinated shutdown [\[RS\\_Nm\\_02540\]](#page-28-0) The Nm Control Bit Vector shall contain a PN shutdown request bit.

request bit if a least one PNC is released

[\[RS\\_Nm\\_02563\]](#page-31-2) Nm shall calculate the combined partial network request status EIRA [\[RS\\_Nm\\_02564\]](#page-32-0) Nm shall calculate the status of the external partial network requests ERA

[\[RS\\_Nm\\_02567\]](#page-33-4) Nm shall support a global configuration for EIRA over all channels

**Table A.2: Changed Requirements in R22-11**

**Table A.3: Deleted Requirements in R22-11**

44 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

[\[RS\\_Nm\\_02544\]](#page-30-0) Nm shall forward the indication of a PN shutdown message

Networking Learning (optional)

PNC coordinator (optional)

[\[RS\\_Nm\\_02562\]](#page-31-1) Nm shall support channel-specific storage of IRA

using dedicated APIs

[\[RS\\_Nm\\_02566\]](#page-32-2) Nm shall support channel-specific configuration for ERA

[RS\_Nm\_02543] NM shall forward requests for synchronized PNC shutdown

[RS\_Nm\_02545] <Bus>NM shall handle requests for synchronized PNC shutdown

(optional)

<span id="page-43-0"></span>**A.1.3 Deleted Requirements in R22-11**

<span id="page-43-1"></span>**A.1.4 Added Constraints in R22-11**

<span id="page-43-2"></span>**A.1.5 Changed Constraints in R22-11**

**Number Heading**

[\[RS\\_Nm\\_02541\]](#page-33-2) Nm shall define a common layout of Nm messages.

**Number Heading**

[\[RS\\_Nm\\_02542\]](#page-28-1)

[\[RS\\_Nm\\_02547\]](#page-27-0)

[\[RS\\_Nm\\_02548\]](#page-27-1)

[\[RS\\_Nm\\_02549\]](#page-23-2)

[\[RS\\_Nm\\_02565\]](#page-32-1)

none

none

Management

<span id="page-44-0"></span>**A.1.6 Deleted Constraints in R22-11**

**AUTOSAR Release R23-11**

<span id="page-44-2"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-44-3"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-44-4"></span>**A.2.3 Deleted Requirements in R23-11**

<span id="page-44-5"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-44-6"></span>**A.2.5 Changed Constraints in R23-11**

<span id="page-44-7"></span>**A.2.6 Deleted Constraints in R23-11**

**AUTOSAR Release R24-11**

<span id="page-44-9"></span>**A.3.1 Added Requirements in R24-11**

<span id="page-44-1"></span>**A.2 Traceable item history of this document according to**

<span id="page-44-8"></span>**A.3 Traceable item history of this document according to**

45 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

none

none

none

none

none

none

none

none

Management

<span id="page-45-0"></span>**A.3.2 Changed Requirements in R24-11**

<span id="page-45-1"></span>**A.3.3 Deleted Requirements in R24-11**

46 of 46 Document ID 927: AUTOSAR\_FO\_RS\_NetworkManagement

none

none

Management