**Document Title** Requirements on AUTOSAR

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

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

**Document Identification No** 927

Network Management

• AUTOSAR\_SRS\_Network-

into this document

• Use Cases added

Final to published

• No content changes

• Initial release

1 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Management has been incorporated

• NM handling has been reworked • Node detection bit has been replaced with Repeat Message Request bit

• Editorial changes/clarifications

• Dynamic PNC Mapping added

• Editorial changes/clarifications • Changed Document Status from

• Synchronized PNC shutdown added

Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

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

[6 Requirements Tracing](#page-30-1) 31

[7 References](#page-32-0) 33

3 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

[5.1 Functional Requirements](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.1.1 Configuration](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.1.2 Initialization](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [5.1.3 Normal Operation](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . 9 [5.1.4 Fault Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.5 NM Coordination](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.6 Partial Networking](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2 Non-Functional Requirements](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . 28 [5.2.1 Layout Requirements](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28 [5.2.2 Timing Requirements](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . 28 [5.2.3 Resource Usage](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [5.2.4 Hardware independency](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

Management

<span id="page-3-0"></span>**1 Scope of Document**

and/or application.

The requirements apply on following functional entities:

• Network Management coordinating a particular NM-cluster.

• Network Management bus specifics for a particular bus.

This document specifies requirements on the AUTOSAR Network Management.

• Gateway and Interoperability of Network Management between NM-clusters.

The communication system where NM is applicable has to support a "bus sleep" mode. That means that the transceiver of the communication system can switch to a low power mode and can be switched again to full power mode by (specific) bus traffic

4 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Management

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

<span id="page-4-1"></span>**2.1 Document Conventions**

([\[1\]](#page-32-1)).

Traceability ([\[1\]](#page-32-1)).

Management

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

NM Network Management PN Partial Network

PNI Partial Network Information

NM Message Refers to the payload transmitted on the bus. It contains the User

NM Node A ECU (electornic controll unit) which is connected to one or more

NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM instance A NM instance represents the current status of one NM cluster in-

The acronyms/abbreviations and terms not provided in tables above are included in the

6 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Node Identifier.

side one NM node

NM clusters

Data as well as the Control Bit Vector and may contain the Source

**Abbreviation / Acronym Description**

**Term Description**

AUTOSAR Glossary [\[2\]](#page-32-2).

Management

If there is no communication need in a NM cluster, the NM protocol ensures

Support the coordinated shutdown of multiple sub-networks. This can be considered as an extension of the synchronous shutdown use case with the

If at least one NM node in a NM cluster needs communication, the NM pro-

low for turning off network communication across multiple ECUs in case their provided functions are not required under certain conditions. Other ECUs can continue to communicate on the same bus channels. Additionally use NM messages to communicate the request/release information of a partial

cluster, however is able to be woken up if any other node initiates a startup. This eliminates unnecessary communication and reduces bus and buffer overhead. Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility that only fault tolerant nodes control shutdown.

Since partial networks span over multiple buses, the network management protocol defines how the partial network information shall be gateway-ed between these buses, i.e. it shall be possible to forward request/release information to sub-networks thereby allowing gateway ECUs to act "on-behalf" of

support. The network management protocol shall support alternatives for the FlexRay bus where the Network Management Vector of the FlexRay protocol

that all NM nodes synchronously enter sleep mode.

objective of synchronously shutting down multiple NM clusters.

tocol ensures that all required NM nodes remain awake.

0004 Partial Network Support of partial network by defining communication/function domains to al-

network cluster between the participating ECUs. 0005 Passive Mode NM node configured as Passive node is not able to initiate a start-up of a NM

the original partial network requestor ECU. 0007 FlexRay NM Support the specific characteristics of the FlexRay bus and its HW NM vector

**Table 4.1: Use Cases of Network Management**

The acronyms/abbreviations and terms not provided in tables above are included in the

7 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

specification can be used.

<span id="page-6-0"></span>**4 Use Cases**

0001 Synchronous Shutdown

0002 Sub-networks

0003 Keep NM Cluster Awake

0006 Partial Network Gateway

AUTOSAR Glossary [\[2\]](#page-32-2).

Synchronous Shutdown

**ID Name Description**

Management

<span id="page-7-0"></span>**5 Requirements Specification**

<span id="page-7-4"></span>**[RS\_Nm\_00150] Specific features of the Network Management shall be config-**

- Detection of present nodes – [\[RS\\_Nm\\_00153\]](#page-13-0)

- NM Coordination support – [\[RS\\_Nm\\_02514\]](#page-16-2)

- Bus load reduction – [\[RS\\_Nm\\_00142\]](#page-28-1)

- Immediate Transmission Confirmation

- Sending node identifier – [\[RS\\_Nm\\_02505\]](#page-14-0) - Receiving node identifier – [\[RS\\_Nm\\_02506\]](#page-14-1)

- Bus Keep Awake Services – [\[RS\\_Nm\\_00047\]](#page-11-0) - Partial Networking extensions – [\[RS\\_Nm\\_02517\]](#page-19-0)

- Dynamic PNC Mapping – [\[RS\\_Nm\\_02547\]](#page-21-0)

- Synchronized PNC shutdown – [\[RS\\_Nm\\_02548\]](#page-22-0)

<span id="page-7-5"></span>**[RS\_Nm\_00151] The Network Management algorithm shall allow any node to in-**

8 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

- User data support – [\[RS\\_Nm\\_02503\]](#page-12-2), [\[RS\\_Nm\\_02504\]](#page-13-1)

- Configurable Role In Cluster Shutdown – [\[RS\\_Nm\\_02511\]](#page-15-0)

The following features of the Network Management shall be configurable:

- Notification that all other ECUs are (no more) ready to sleep (i.e. Remote Sleep Indication (Cancellation)) – [\[RS\\_Nm\\_00052\]](#page-12-0), [\[RS\\_Nm\\_02509\]](#page-12-1)

<span id="page-7-1"></span>**5.1 Functional Requirements**

<span id="page-7-2"></span>**5.1.1 Configuration**

**urable** d

*Description:*

*Rationale:* Scalability

*AppliesTo:* AP, CP

*Use Case:* Configuration of ECU SW

**tegrate into an already running NM cluster** d

–

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

<span id="page-7-3"></span>**5.1.2 Initialization**

*Supporting Material:*

Management

*Description:* The Network Management algorithm shall allow any node to integrate into an

b) nodes that have recovered from fault state

<span id="page-8-1"></span>**[RS\_Nm\_00043] NM shall not prohibit bus traffic with NM not being initialized** d

*Rationale:* Initialization delays or errors of NM shall not prohibit the communication of

<span id="page-8-2"></span>**[RS\_Nm\_00044] The NM shall be applicable to different types of communication systems which are in the scope of Autosar and support a bus sleep mode.** d

5

9 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Network management mechanisms for each supported protocol shall be realized using a limited number of predefined NM states and NM transitions. The events triggering the transitions between states and the actions taken on

these transitions may be protocol specific. A bus sleep mode shall be supported for each protocol. NM shall be executable on asynchronous

communication systems (e.g. CAN) as well as on synchronous communication systems (e.g. FlexRay), and also on any other types of communication systems

It shall be possible that software modules are enabled to access the

communication system, independent of the presence of NM (NM initialized or

c) nodes that have been connected to a running vehicle network (e.g. by

already running NM cluster.

a) Late nodes

service)

Integration of

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*AppliesTo:* AP, CP

<span id="page-8-0"></span>**5.1.3 Normal Operation**

*Use Case:* See rationale *AppliesTo:* AP, CP

–

not).

–

application software.

*Use Case:* ECU without NM or NM starts later (see rationale)

which are in the scope of Autosar.

Management

4

<span id="page-9-0"></span>**[RS\_Nm\_02515] NM shall offer a generic possibility to run other NMs than the**

on a single network shall be done the same way.

*Use Case:* Running ISO 17356-5: NM Specification or another Legacy-NM on one of the

<span id="page-9-1"></span>**[RS\_Nm\_00045] NM shall provide services to coordinate shutdown of NM-**

5

10 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

In today's cars, multiple different communication systems are implemented. Therefore, ECUs might be connected to multiple communication channels (e.g. 2 CAN clusters, 1 FlexRay cluster, etc.). Not in all cases all channels have to be in full power mode. Because of that, each channel has to be able to be started

*Description:* NM has to provide services to coordinate shutdown of NM-clusters

independently of each other.

up or shut down separately.

*Use Case:* Gateways with more than one bus

In today's cars, multiple different communication systems are implemented. For energy consumption, all ECUs have to be able to switch into a low power mode. Therefore, network management is necessary for all communication systems. To facilitate understanding, NM shall be constructed from a common set of

Support for managing a non AUTOSAR-NM based network shall be done either

by extending/modifying an existing bus-specific NM or by introducing a Complex Device Driver (CDD) which uses the generic interfaces of the NM. Support for running both one of the AUTOSAR-NM and a non AUTOSAR-NM

The actual extensions for bus-specific NMs or CDDs are not specified by

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

**AUTOSAR-NMs** d

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00190\)](#page-30-2)*

*Description:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*AppliesTo:* AP, CP

–

state definitions.

*Use Case:* ECU with CAN and FlexRay, Ethernet

AUTOSAR.

networks.

–

**clusters independently of each other** d

Management

4

<span id="page-10-1"></span>**[RS\_Nm\_02513] NM shall provide functionality which enables upper layers to**

different NM modes (especially sleep and wake-up/keep awake).

Enable the NM Coordinator to control multiple bus-specific NMs.

<span id="page-10-0"></span>**[RS\_Nm\_00046] It shall be possible to trigger the startup of all Nodes at any Point**

At a specific point in time all nodes connected to NM-cluster have to be started-up (e.g. if the car is started). Because of that NM has to provide services to start up NM of all nodes connected to a NM-cluster at any point in time. The point in time can not be calculated offline, therefore this service has

Note regarding FlexRay networks: Under certain circumstances, a shutdown may be required before a startup can occur. In this situation substantial delays

All nodes means all nodes connected to clamp 30 (nodes permanently connected to power supply). ECUs connected to clamp 15 (nodes power supplied through some power relay) have to be treated separately, due to the fact that they cannot be started-up at any point in time. Note: "Passive Nodes" are not able to initiate a start-up of a NM-cluster, but they are able to be woken

up if any other node initiates a start-up. Please refer [\[RS\\_Nm\\_02511\]](#page-15-0)

11 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Description:* NM shall provide an interface which enable upper layers to coordinate the

*Rationale:* Enable control of NM from the upper layers.

Related requirement [\[RS\\_Nm\\_02512\]](#page-15-1)

to be accessible at any time.

*Use Case:* Driver enters the car and wants to start the engine.

may occur.

NM Coordinator

*AppliesTo:* AP, CP

**control the sleep mode.** d

*Use Case:* Control of NM

*AppliesTo:* AP, CP

–

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Supporting Material:*

**in Time** d

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*AppliesTo:* AP, CP

–

Management

<span id="page-11-0"></span>**[RS\_Nm\_00047] NM shall provide a service to request to keep the bus awake and**

awake and at any other point in time want to cancel this request.

<span id="page-11-1"></span>**[RS\_Nm\_00048] NM shall put the communication controller into sleep mode if**

*Description:* If no Application/ECU connected to a NM-cluster requires bus communication,

*Description:* The NM shall provide an interface to retrieve information about the current state

*Rationale:* The application shall be able to get NM state information by accessing specific interfaces of NM. The NM state reflects the state of the bus.

<span id="page-11-3"></span>**[RS\_Nm\_00051] NM shall inform application when NM state changes occur.** d

12 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

<span id="page-11-2"></span>**[RS\_Nm\_00050] The NM shall provide the current state of NM** d

NM shall indicate to put the communication controller into sleep mode.

not contribute to the cluster shutdown decision, refer [\[RS\\_Nm\\_02511\]](#page-15-0)

The application implemented on one ECU must be enabled to signal at any point in time after the NM has been initialized, that it requests to keep the bus

These bus keep awake services shall not be available for nodes configured to

**a service to cancel this request.** d

*Rationale:* Basic NM functionality

–

**there is no bus communication** d

*Rationale:* Basic NM functionality *Dependencies:* [\[RS\\_Nm\\_00047\]](#page-11-0) *Use Case:* See Rationale

–

of NM.

*Use Case:* See Rationale

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Supporting Material:*

*AppliesTo:* AP, CP

*Use Case:* See Rationale

–

Management

*Description:* NM shall provide an interface, which can be used by applications to get informed when specific NM state changes occur.

*Use Case:* Especially the transition to sleep state to switch off transceiver is interesting.

<span id="page-12-0"></span>**[RS\_Nm\_00052] The NM interface shall signal to the application that all other**

*Description:* NM shall provide an interface, which signals to an application that all other

*Use Case:* Internal check in the application if ECU unintentionally keeps the bus awake.

<span id="page-12-1"></span>**[RS\_Nm\_02509] The NM interface shall signal to the application that at least one**

*Description:* NM shall provide an interface, which signals to an application that at least one other applications/ECUs is not ready for sleep anymore.

External network management gateway coordination.

<span id="page-12-2"></span>**[RS\_Nm\_02503] The NM API shall optionally give the possibility to send user**

13 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

applications/ECUs are ready for sleep.

External network management coordination.

*Rationale:* Prohibition of unintentional keep awake.

*Rationale:* Notification that a bus is kept awake if necessary.

*Use Case:* Identification of the last node that keeps the bus awake.

*Rationale:* Applications shall be enabled to react on state changes.

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Supporting Material:*

**data** d

*Supporting Material:*

*Supporting Material:*

*AppliesTo:* AP, CP

**ECUs are ready to sleep.** d

*Dependencies:* [\[RS\\_Nm\\_02509\]](#page-12-1)

–

**ECU is not ready to sleep anymore.** d

*Dependencies:* [\[RS\\_Nm\\_00052\]](#page-12-0)

–

–

Management

The NM API shall optionally give the possibility to set the user data that may be

The NM API shall optionally give the possibility to get the user data that may be

The Network Management shall optionally provide a possibility to detect nodes

This feature is statically configurable(available or not)(see [\[RS\\_Nm\\_00150\]](#page-7-4)). Comment: This function is only needed in master ECUs (e.g. head unit, central

that are currently present on the bus. It shall be possible that nodes, on

attached to every NM message sent on the bus.

*Rationale:* Exchange of system relevant information within the network.

included in a received NM message.

request, send their NM-related data.

*Use Case:* The Vehicle State Management can use this information to check the

14 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Rationale:* For diagnostics purposes and configuration checks.

completeness of the network.

body controller, ...)

*Use Case:* Distribution of wakeup-reason in the network.

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Distribution of wakeup-reason in the network.

NM shall guarantee data consistency for the write operation.

<span id="page-13-1"></span>**[RS\_Nm\_02504] The NM API shall optionally give the possibility to get user data**

NM shall guarantee data consistency for the read operation.

<span id="page-13-0"></span>**[RS\_Nm\_00153] The Network Management shall optionally provide a possibility**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

–

d

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

**to detect present nodes** d

–

–

Management

<span id="page-14-2"></span>**[RS\_Nm\_02508] Every node shall have a node identifier associated with it that is**

*Description:* Every node shall have associated with it a node identifier that is unique in the

<span id="page-14-0"></span>**[RS\_Nm\_02505] The NM shall optionally set the local node identifier to the NM-**

*Description:* The NM shall optionally set the local node identifier to the NM-message. See

<span id="page-14-1"></span>**[RS\_Nm\_02506] The NM API shall give the possibility to read the source node**

15 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

The NM API shall give the possibility to read the source node identifier of the sender from the most recently received NM message. NM shall guarantee data

Note: This NM API is optional, since it is optional to send the source node

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

consistency for the read operation.

identifier. See also [\[RS\\_Nm\\_00150\]](#page-7-4). *Rationale:* Exchange of system relevant information within the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

also [\[RS\\_Nm\\_00150\]](#page-7-4).

**unique in the NM-cluster.** d

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*AppliesTo:* AP, CP

**identifier of the sender** d

–

*Supporting Material:*

**message** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

–

*AppliesTo:* AP, CP

–

NM-cluster. *Rationale:* Avoidance of node misidentification. Management

<span id="page-15-0"></span>**[RS\_Nm\_02511] It shall be possible to configure the Network Management of a**

nodes shall be otherwise capable of normal communication.

decision process robust against the loss of a channel.

<span id="page-15-2"></span>**[RS\_Nm\_02536] NM shall provide functionality to start-up without requesting the**

*Description:* NM shall provide an interface which triggers the transition to the Network Mode

<span id="page-15-1"></span>**[RS\_Nm\_02512] The NM shall give the possibility to enable or disable the network management related communication configured for an active NM node** d

16 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Rationale:* A node has to participate to the network management without actively

without keeping the network awake.

requesting communication.

It shall be possible to configure the Network Management of a node so that it

Specifically, it shall be possible to configure some nodes of a cluster so that they are not able to broadcast the information used by other nodes to trigger shutdown, i.e., they have no NM-related communication defined for the node. Such nodes shall not be capable of keeping the bus awake, but they are required to shut down in a manner consistent with the others. See also

Eliminating unnecessary communication reduces bus and buffer overhead. Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility that only fault tolerant nodes control shutdown. However, these

In a dual channel FlexRay cluster with some single channel nodes, the cluster can be configured so that only dual channel nodes influence the shutdown. This ensures that all shutdown votes are replicated on across channels even though some nodes are only connected to one channel, thus making the

**node so that it does not contribute to the cluster shutdown decision.** d

[\[RS\\_Nm\\_00150\]](#page-7-4).

does not contribute to the cluster shutdown decision.

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**network.** d

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Supporting Material:*

–

*Use Case:* A bus wake-up occurs.

–

Management

The NM shall give the possibility to enable or disable the network management

By default network management related communication shall be enabled.

related communication configured for an active NM node.

<span id="page-16-3"></span>**[RS\_Nm\_00137] NM shall perform communication system error handling for er-**

behavior, the error handling must be performed by NM.

<span id="page-16-2"></span>**[RS\_Nm\_02514] It shall be possible to group networks into** *NM Coordination*

17 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Focus: bus errors, not protocol errors. Example: loss of NM message is handled.

If bus errors of a specific bus on which NM is running have impact on the NM

*Rationale:* Conformance to ISO 14229 CommunicationControl (28 hex) service

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Clusters* d

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00011\)](#page-30-3)*

<span id="page-16-1"></span>**5.1.5 NM Coordination**

*Dependencies:* [\[RS\\_Nm\\_02511\]](#page-15-0) *Use Case:* Diagnostics

–

**rors that have impact on the NM behavior.** d

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

<span id="page-16-0"></span>**5.1.4 Fault Operation**

*Rationale:* Error handling

*Use Case:* Communication loss

–

Management

It shall be possible to group networks into *NM Coordination Clusters*.

modes (especially sleep and keep awake) on all networks in an *NM*

Each bus specific NM shall, by configuration, be part of 0 or 1 *NM Coordination*

NM shall provide functionality (*NM Coordination*) to coordinate the different NM

*Coordination Cluster*, by performing a synchronized shutdown on all included

The level of synchronization is determined by the configuration of the shutdown

Specifically, it shall be possible to perform *NM Coordination* for each *NM*

*Coordination Cluster* separately and independently.

*Rationale:* It shall be possible to perform coordinated and/or synchronized shutdown of

The definitions of *NM Coordination Cluster, NM Coordinator, Synchronize* and *Coordi-*

<span id="page-17-0"></span>**[RS\_Nm\_02516] All AUTOSAR NM instances shall support the NM Coordinator**

<span id="page-17-1"></span>**[RS\_Nm\_02535] The NM coordination shall support the coordination of nested**

18 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

All AUTOSAR NM instances shall support the NM Coordinator functionality of the Generic NM Interface including Bus synchronization on demand. Bus Synchronization on demand allows for synchronization of an NM-cluster at an arbitrary point in time, meaning the NM-Timeout Timers in all nodes of the

Bus synchronization on demand allows synchronization of a NM-cluster for an

arbitrary point of time; in result, NM-Timeout Timers in all nodes of the

*Description:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*nate* are available in [\[2\]](#page-32-2).

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**sub-buses** d

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Use Case:* NM Coordinator

–

Note:

*Use Case:* NM Coordinator

–

*Cluster*.

networks.

synchronization algorithm.

multiple NM clusters independently.

**functionality including Bus synchronization on demand** d

NM-cluster are restarted.

NM-cluster are restarted simultaneously.

Management

The NM coordination algorithm shall support coordination of a second level of bus hierarchy, when shutting down coordinated buses. There is no limitation of

The network management stack allows to have a coordinated shutdown of more than one bus if an ECU exists which is connected to the buses which are to be coordinated. The functionality is included in the NmIf module. However,

1. If a sub-bus exists on a coordinated bus, which is connected by a gateway, this sub-bus can currently not be added to the list of coordinated buses, because the algorithm only handles one level. As a result, a coordinated bus

2. The functionality is not reliable, because, if the coordinating ECU fails, the buses will no longer be coordinated and act on their own; that is, they will – if no node is active – shut down independently. This concept intent to fix these

As long as the coordinated shutdown is not completed, a network request on one of the coordinated buses shall be forwarded to other buses of this

may shut down, but connected sub buses may still be active.

<span id="page-18-1"></span>**[RS\_Nm\_02537] The NM Coordinator shall be able to abort the coordinated shut-**

*Use Case:* Internal or external communication request during coordinated shutdown of

*Description:*

*Rationale:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

<span id="page-18-0"></span>**5.1.6 Partial Networking**

*Supporting Material:*

**down** d

*Description:*

*Supporting Material:*

Note:

*Use Case:* Nested Gateways

–

hierarchy levels.

shortcomings.

Coordination cluster.

buses.

–

*Rationale:* The state of all coordinated buses shall be the same

The definitions of *Partial Networking* is available in more details in [\[3\]](#page-32-3).

19 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

there are currently two limitations

Management

<span id="page-19-2"></span>**[RS\_Nm\_02549]**{DRAFT} **Nm shall offer interfaces to Request and indicate Re-**

This feature shall be statically configurable (available or not).

receiving nodes to enter NmRepeatMessage state.

<span id="page-19-0"></span>**[RS\_Nm\_02517] CanNm shall support Partial Networking on CAN** d

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

<span id="page-19-1"></span>**[RS\_Nm\_02550] FrNm shall support Partial Networking on FlexRay** d

*Description:* FrNm shall support Partial Networking on FlexRay.

• Shutting down of Electric Park Brake (EPB)

*Description:* CanNm shall support Partial Networking on CAN.

• Hazard flashers

One bit in the NM Control Bit Vector shall be used to propagate the need for

There shall be an interface to set the value of this bit in the <Bus>Nm and the Repeat Message Request bit and one to indicate the change of this bit during

It is necessary to implement complete partial network support on the bus protocol CAN, to reduce the power consumption of CAN communication

It is necessary to implement complete partial network support on the bus protocol FlexRay, to reduce the power consumption of FlexRay communication

5

20 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

**peat Message Request (optional)** d

–

domains.

–

domains.

reception.

*Dependencies:* [\[RS\\_Nm\\_00153\]](#page-13-0), [\[RS\\_Nm\\_02547\]](#page-21-0) *Use Case:* Node detection, Dynamic PNC Mapping

*Description:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Rationale:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

Management

4

• Shutting down of Electric Park Brake (EPB)

<span id="page-20-0"></span>**[RS\_Nm\_02546] UdpNm shall support Partial Networking on Ethernet** d

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

• Shutting down of Electric Park Brake (EPB)

<span id="page-20-1"></span>**[RS\_Nm\_02519] The NM Control Bit Vector shall contain a PNI (Partial Network**

0: NM message does not contain PN request information 1: NM message contains PN request information (PNI)

The NM Control Bit Vector shall contain a PNI (Partial Network Information) bit

This is required to assure the compatibility between carry over parts from current vehicle platforms and valid ECUs with Partial Networking. Current

ECUs may not send NM messages with PN request information.

5

21 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

It is necessary to implement complete partial network support on the bus protocol Ethernet, to reduce the power consumption of Ethernet communication

*Description:* UdpNm shall support Partial Networking on Ethernet.

• Hazard flashers

with the following meaning:

The power consumption can be reduced by e.g • Shutting down of seat control functions • Shutting down of park assistant functions

• Hazard flashers

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

**Information) bit.** d

*Use Case:* – *AppliesTo:* AP, CP

*Description:*

*Rationale:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

*AppliesTo:* AP, CP

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0)

–

domains.

Management

4

<span id="page-21-1"></span>**[RS\_Nm\_02527] Nm shall implement a filter algorithm dropping all NM messages**

<span id="page-21-2"></span>**[RS\_Nm\_02528] Nm shall provide a service which allows for instantaneous send-**

*Rationale:* A PN request originating from the ECU needs to be sent out as fast as possible

<span id="page-21-0"></span>**[RS\_Nm\_02547]**{DRAFT} **<Bus>Nm shall be able to propagate and evaluate the**

22 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Description:* In case of a change of requested PNs Nm Message(s) shall be sent

information included with Nm and <Bus>Nm.

Nm shall implement a filter algorithm dropping all NM messages that are not

relevant for the ECU. The algorithm uses the Partial Network request

*Supporting Material:*

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Rationale:* –

*Use Case:* – *AppliesTo:* AP, CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Use Case:* – *AppliesTo:* AP, CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Supporting Material:*

**ing of NM messages.** d

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0)

–

–

**that are not relevant for the ECU** d

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0)

–

spontaneously.

to avoid long latency

**need for Partial Networking Learning (optional)** d

Management

One bit in the NM Control Bit Vector shall be used to propagate the need for

There shall be an interface to set the value of this bit in the <Bus>Nm and the Repeat Message Request bit and one to indicate the change of this bit during

• request NM PDU, where the bit for partial networking learning and

• response NM PDU, where only the bit for partial networking learning is

This feature shall be statically configurable (available or not) (see

Partial Networking Learning.

Partial Network learning differs between:

Repeat Message Request bit are both set,

set (but Repeat Message Request bit stays unset).

<span id="page-22-0"></span>**[RS\_Nm\_02548]**{DRAFT} **<Bus>Nm shall be able to propagate and evaluate the need for synchronized PNC shutdown in the role of a top-level PNC coordinator**

configurable (available or not)(see [\[RS\\_Nm\\_00150\]](#page-7-4)).

*Use Case:* Synchronized PNC shutdown of the PNC within the network, to reduce the

Synchronized PNC shutdown differs between:

propagation time to release the PNC across all affected ECUs.

<span id="page-22-1"></span>**[RS\_Nm\_02540]**{DRAFT} **The NM Control Bit Vector shall contain a PN shutdown**

23 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

One bit in the NM Control Bit Vector shall be used to propagate the

to indicate the set bit during reception. This feature shall be statically

There shall be an interface to set the value of this bit in the <Bus>Nm and one

This bit is used to indicate that a top-level PNC coordinator released at least one PNC. This bit is evaluated only by an intermediate PNC coordinator. A

• request NM PDU, where the bit for partial networking and PN shutdown request bit are both set as ECU in role of an top-level PNC coordinator, • forward NM PDU, where the bit for partial networking and PN shutdown request bit are both set as ECU in role of an intermediate PNC

reception.

*Use Case:* Dynamic PNC Mapping

[\[RS\\_Nm\\_00150\]](#page-7-4))

**or intermediate PNC coordinator (optional)** d

synchronized PNC shutdown.

PNC leaf node ignores this bit.

coordinator.

*Description:*

*Supporting Material:*

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0)

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

**request bit.** d

Management

The NM Control Bit Vector shall contain a PN shutdown request bit with the

• 0: NM message does not contain synchronized Partial Network

• 1: NM message does contain synchronized Partial Network shutdown

This bit is used to indicate that a top-level PNC coordinator release at least one PNC. This bit is evaluated only by an intermediate PNC coordinator. A PNC

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**down** d

*Description:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

–

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

–

following meaning:

shutdown request

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02550\]](#page-19-1), [\[RS\\_Nm\\_02546\]](#page-20-0)

*Use Case:* Synchronized PNC shutdown of the PNC within the network

**set the PN shutdown request bit if a least one PNC is released** d

remaining PNC bits are set to 0.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02550\]](#page-19-1), [\[RS\\_Nm\\_02546\]](#page-20-0)

*Use Case:* Synchronized PNC shutdown of the PNC within the network

intermediate PNC coordinator or PNC leaf node.

<span id="page-23-1"></span>**[RS\_Nm\_02543]**{DRAFT} **NM shall forward requests for synchronized PNC shut-**

shutdown from the ComM to the affected <Bus>Nm's. 5

24 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

The NM of an ECU in role a top-level PNC coordinator or intermediate PNC coordinator shall immediately forward requests for a synchronized PNC

<span id="page-23-0"></span>**[RS\_Nm\_02542]**{DRAFT} **The <Bus>NM of the top-level PNC coordinator shall**

The <Bus>NM of a top-level PNC coordinator shall transmit a PN shutdown message if at least one PNC was released. A PN shutdown message set the PN shutdown request bit and the PNC bit of the released PNCs to 1. Thus, only

coordinator release at least one PNC. Therefore, a top-level PNC coordinator transmit a PN shutdown message by setting the PN shutdown bit and all PNC bits of the released PNCs to 1. Additionally, the top-level PNC coordinator reset the according PN reset timer of the released PNCs once more. The receiving nodes shall react immediately in dependency of the PNC network role either

the released PNCs are considered in the PN shutdown message. The

The PN shutdown request bit is used to indicate that a top-level PNC

leaf node ignore this bit.

request for at least one PNC

Management

4

<span id="page-24-0"></span>**[RS\_Nm\_02544]**{DRAFT} **NM shall forward the indication of a PN shutdown mes-**

The NM of an ECU in role of an intermediate PNC coordinator shall immediately forward an indication of a received PN shutdown messages to

Requests for synchronized PNC shutdown shall be immediately forwarded to Requests for synchronized PNC shutdown shall be immediately forwarded to the ComM, to minimize the delay for propagation of PN shutdown messages

The <Bus>NM of an ECU in role a top-level PNC coordinator or intermediate PNC coordinator shall handle requests for a synchronized PNC shutdown. Therefore, all information of indicated PNCs which has to be released shall be transformed to a byte array, where each bit represents a particular PNC. This PN information shall be created and transmitted per affected <Bus>NM

the <Bus>Nm, to minimize the delay for propagation of PN shutdown messages

*Rationale:* Requests for synchronized PNC shutdown shall be immediately forwarded to

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02550\]](#page-19-1), [\[RS\\_Nm\\_02546\]](#page-20-0)

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

–

ComM

–

channel.

–

within the PNC network

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02550\]](#page-19-1), [\[RS\\_Nm\\_02546\]](#page-20-0)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02550\]](#page-19-1), [\[RS\\_Nm\\_02546\]](#page-20-0)

*Use Case:* Synchronized PNC shutdown of the PNC within the network

*Use Case:* Forwarding of a synchronized PNC shutdown request to support a PNC

<span id="page-24-1"></span>**[RS\_Nm\_02545]**{DRAFT} **<Bus>NM shall handle requests for synchronized PNC**

*Rationale:* Requests for synchronized PNC shutdown shall be merged and forwarded as PN information to all affected <Bus>Nm channels

25 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

shutdown almost in the same point in time

*Supporting Material:*

**sage** d

*Description:*

*Rationale:*

*Supporting Material:*

**shutdown** d

*Description:*

*Supporting Material:*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Use Case:* Synchronized PNC shutdown of the PNC within the network

Management

<span id="page-25-0"></span>**[RS\_Nm\_02561]**{DRAFT} **Nm shall support Partial Networking** d

and external PNC request to the upper layer

*Rationale:* Nm maintain the PNC timer handling and indicate changes regarding internal

**[RS\_Nm\_02562]**{DRAFT} **Nm shall support channel-specific storage of IRA** d

provided to <Bus>Nm to be transmitted within the NM message.

**[RS\_Nm\_02563]**{DRAFT} **Nm shall calculate the combined partial network re-**

**[RS\_Nm\_02564]**{DRAFT} **Nm shall calculate the status of the external partial net-**

26 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Nm stores the latest IRA (internal request array) which represents the internal PNC requests as PNC bit vector. The IRA is stored per given NM-channel and

Nm shall calculate the combined partial network request status EIRA (External and Internal Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting EIRA

*Description:* Nm shall support Partial Networking

*Use Case:* The power consumption reduction

*Description:* Nm shall support channel-specific storage of IRA

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0)

–

requests.

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

*Dependencies:* –

*AppliesTo:* CP

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

c*()*

*Use Case:* – *AppliesTo:* CP

**quest status EIRA** d

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

**work requests ERA** d

c*()*

Management

Nm shall calculate the status of the external partial network requests ERA (External Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting ERA

**[RS\_Nm\_02565]**{DRAFT} **<Bus>Nm shall communicate EIRA and ERA requests**

**[RS\_Nm\_02566]**{DRAFT} **Nm shall support channel-specific configuration for**

**[RS\_Nm\_02567]**{DRAFT} **Nm shall support a global configuration for EIRA over**

27 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Description:* Nm shall support channel-specific configuration for ERA

Nm shall communicate EIRA and ERA requests to the upper layers using dedicated APIs (not contained in the System Description but generated during

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c*()*

**ERA** d

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Supporting Material:*

**all channels** d

c*()*

c*()*

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

requests.

–

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

**to the upper layers using dedicated APIs** d

Ecu configuration)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

–

–

Management

*Description:* Nm shall support a global configuration for EIRA over all channels

<span id="page-27-4"></span>**[RS\_Nm\_02541] NM shall define a common layout of NM messages.** d

*Rationale:* Compatibility, interoperability, interpretation and creation of NM messages.

<span id="page-27-3"></span>**[RS\_Nm\_00054] There shall be a deterministic time from the point where all**

The time required from the point in time when the NM of each ECU agree on shutting down a communication system and the point in time when the communication system is really shutting down, has to be deterministic

(guarantee of min time and max time). This time must be statically configurable

**nodes agree to go to bus sleep to the point where bus is switched off.** d

*Rationale:* Determinism of network behavior, guarantee of synchronized sleep-mode.

5

28 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

the communication system used.

NM protocol specifies the NM message format to have a common

understanding of the protocol, independently of the underlying physical layer of

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-0), [\[RS\\_Nm\\_02561\]](#page-25-0)

<span id="page-27-0"></span>**5.2 Non-Functional Requirements**

–

<span id="page-27-1"></span>**5.2.1 Layout Requirements**

–

<span id="page-27-2"></span>**5.2.2 Timing Requirements**

per cluster.

*Rationale:* –

*Use Case:* – *AppliesTo:* CP

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* – *Use Case:* – *AppliesTo:* AP, CP

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

c*()*

Management

4

<span id="page-28-1"></span>**[RS\_Nm\_00142] NM shall provide a mechanism to limit its bus load.** d

Example: 3% in normal operation, 6% Bus load peak.

*Use Case:* Avoid solution like in ISO 17356-5: NM Specification: alive messages after bus

<span id="page-28-2"></span>**[RS\_Nm\_00144] NM shall support communication clusters of up to 64 ECUs** d

*Description:* Communication clusters of up to 64 ECUs / controllers shall be supported by

<span id="page-28-3"></span>**[RS\_Nm\_00145] On a properly configured node, NM shall tolerate a loss of a**

29 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

NM shall not exceed a specified upper limit of bus load. This bus load has to be

*Use Case:* See Rationale

–

specified.

wakeup

–

NM.

–

**predefined number of NM messages** d

*AppliesTo:* AP, CP

<span id="page-28-0"></span>**5.2.3 Resource Usage**

*Rationale:* Determinism

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00200\)](#page-30-5)*

*Rationale:* Flexibility

*AppliesTo:* AP, CP

*Use Case:* See Rationale

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Supporting Material:*

c*[\(RS\\_Main\\_00340\)](#page-30-4)*

Management

On a properly configured node, NM shall tolerate a loss of a predefined number of NM messages. The limitations of the number of message losses have to be

Robustness: There shall be no need for NM to receive every NM message. A loss of one message (in case of bursts) shall have no impact on the NM

<span id="page-29-0"></span>**[RS\_Nm\_00146] The NM shall tolerate a time jitter of NM messages in one or**

<span id="page-29-2"></span>**[RS\_Nm\_00152] The specification and implementation shall be split-up into a communication system independent and communication system dependent**

*Use Case:* Usage of different bus systems (e.g. CAN, FlexRay, Ethernet) without implementing common logic more than once.

30 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

The specification and implementation shall be split-up into a communication system independent and communication system dependent parts (the

communication system dependent parts shall be based on the communication

The limitations of the jitter have to be described in the specification.

*Description:* The NM shall tolerate a time jitter of NM messages in one or more ECUs.

described in the specification.

behaviour.

–

*Use Case:* Loss of NM-message(s) must be tolerated

*Use Case:* Jitter of NM-message(s) must be tolerated

system abstraction).

<span id="page-29-1"></span>**[RS\_Nm\_00149] The timing of NM shall be configurable.** d

*Description:*

*Rationale:*

*Supporting Material:*

**more ECUs** d

*Supporting Material:*

**parts.** d

*Description:*

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Rationale:* Re-use *Dependencies:* –

*AppliesTo:* AP, CP

–

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

*Rationale:* Robustness

–

Management

All timing parameters of the NM shall be configurable. This includes timings defining sending of NM messages, minimum send repetitions, staying awake

• Time until network is shut down after all nodes have indicated that they

• Determination of timing depending on the configurable number of nodes.

• Time interval between two consecutive status indications of a node,

until common shutdown etc.

are ready to sleep.

whether it is ready to sleep or not.

<span id="page-30-7"></span>**[RS\_Nm\_00154] The Network Management API shall be independent from the**

*Description:* The Network Management API shall be independent from the communication

*Use Case:* Usage of NM on different types of bus; only one interface independent of the

<span id="page-30-3"></span>**Feature Description Satisfied by [RS\_Main\_00011]** Mechanisms for Reliable Systems [\[RS\\_Nm\\_00137\]](#page-16-3)

communication mechanisms for applications

<span id="page-30-5"></span><span id="page-30-2"></span>**[RS\_Main\_00190]** Non-AUTOSAR Software Integration [\[RS\\_Nm\\_02515\]](#page-9-0) **[RS\_Main\_00200]** Resource Efficiency [\[RS\\_Nm\\_00142\]](#page-28-1)

31 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

bus i.e. equal for CAN and FlexRay.

*Rationale:* Common, standardized interface to upper layers.

underlying bus architecture.

<span id="page-30-6"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-30-4"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

*Description:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-31-0)*

**communication bus** d

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-30-6)*

*Supporting Material:*

*AppliesTo:* AP, CP

–

<span id="page-30-1"></span>**6 Requirements Tracing**

*Rationale:* Flexibility

*AppliesTo:* AP, CP

–

<span id="page-30-0"></span>**5.2.4 Hardware independency**

*Dependencies:* –

Management

AUTOSAR FO R21-11

[\[RS\\_Nm\\_00154\]](#page-30-7)

[\[RS\\_Nm\\_00054\]](#page-27-3)

<span id="page-31-0"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

basic software functionality

standards and consolidate de-facto standards for

32 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Management

AUTOSAR FO R21-11

[\[RS\\_Nm\\_00043\]](#page-8-1) [\[RS\\_Nm\\_00044\]](#page-8-2) [\[RS\\_Nm\\_00045\]](#page-9-1) [\[RS\\_Nm\\_00046\]](#page-10-0) [\[RS\\_Nm\\_00047\]](#page-11-0) [\[RS\\_Nm\\_00048\]](#page-11-1) [\[RS\\_Nm\\_00050\]](#page-11-2) [\[RS\\_Nm\\_00051\]](#page-11-3) [\[RS\\_Nm\\_00052\]](#page-12-0) [\[RS\\_Nm\\_00144\]](#page-28-2) [\[RS\\_Nm\\_00145\]](#page-28-3) [\[RS\\_Nm\\_00146\]](#page-29-0) [\[RS\\_Nm\\_00149\]](#page-29-1) [\[RS\\_Nm\\_00150\]](#page-7-4) [\[RS\\_Nm\\_00151\]](#page-7-5) [\[RS\\_Nm\\_00152\]](#page-29-2) [\[RS\\_Nm\\_00153\]](#page-13-0) [\[RS\\_Nm\\_02503\]](#page-12-2) [\[RS\\_Nm\\_02504\]](#page-13-1) [\[RS\\_Nm\\_02505\]](#page-14-0) [\[RS\\_Nm\\_02506\]](#page-14-1) [\[RS\\_Nm\\_02508\]](#page-14-2) [\[RS\\_Nm\\_02509\]](#page-12-1) [\[RS\\_Nm\\_02511\]](#page-15-0) [\[RS\\_Nm\\_02512\]](#page-15-1) [\[RS\\_Nm\\_02513\]](#page-10-1) [\[RS\\_Nm\\_02514\]](#page-16-2) [\[RS\\_Nm\\_02516\]](#page-17-0) [\[RS\\_Nm\\_02517\]](#page-19-0) [\[RS\\_Nm\\_02519\]](#page-20-1) [\[RS\\_Nm\\_02527\]](#page-21-1) [\[RS\\_Nm\\_02528\]](#page-21-2) [\[RS\\_Nm\\_02535\]](#page-17-1) [\[RS\\_Nm\\_02536\]](#page-15-2) [\[RS\\_Nm\\_02537\]](#page-18-1) [\[RS\\_Nm\\_02540\]](#page-22-1) [\[RS\\_Nm\\_02541\]](#page-27-4) [\[RS\\_Nm\\_02542\]](#page-23-0) [\[RS\\_Nm\\_02543\]](#page-23-1) [\[RS\\_Nm\\_02544\]](#page-24-0) [\[RS\\_Nm\\_02545\]](#page-24-1) [\[RS\\_Nm\\_02546\]](#page-20-0) [\[RS\\_Nm\\_02547\]](#page-21-0) [\[RS\\_Nm\\_02548\]](#page-22-0) [\[RS\\_Nm\\_02549\]](#page-19-2) [\[RS\\_Nm\\_02550\]](#page-19-1)

<span id="page-32-0"></span>**7 References**

<span id="page-32-2"></span>[2] Glossary

<span id="page-32-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-32-3"></span>[3] Layered Software Architecture

AUTOSAR\_TPS\_StandardizationTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

33 of 33 Document ID 927: AUTOSAR\_RS\_NetworkManagement

Management