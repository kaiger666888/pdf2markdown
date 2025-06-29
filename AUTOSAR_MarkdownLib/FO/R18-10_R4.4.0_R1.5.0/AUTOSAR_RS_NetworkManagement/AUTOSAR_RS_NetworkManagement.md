**Document Title** Requirements on AUTOSAR

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 927

**Document Status** Final

**Part of Standard Release** 1.5.0

2018-10-31 1.5.0

1 of 30

Network Management

• Initial release

AUTOSAR FO Release 1.5.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 30

writing from the publisher.

AUTOSAR FO Release 1.5.0

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[5 Requirements Tracing](#page-27-0) 28

[6 References](#page-29-0) 30

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

[4.1 Functional Requirements](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.1 Configuration](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.2 Initialization](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.3 Normal Operation](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.4 Fault Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.5 Gateway Operation](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.6 Partial Networking](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.2 Non-Functional Requirements \(Qualities\)](#page-23-0) . . . . . . . . . . . . . . . . . 24 [4.2.1 Timing Requirements](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . 24 [4.2.2 Resource Usage](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.2.3 Hardware independency](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27

**Table of Contents**

3 of 30

AUTOSAR FO Release 1.5.0

<span id="page-3-0"></span>**1 Scope of Document**

and/or application.

4 of 30

The requirements apply on following functional entities:

• Network Management coordinating a particular NM-cluster.

• Network Management bus specifics for a particular bus.

This document specifies requirements on the AUTOSAR Network Management.

• Gateway and Interoperability of Network Management between NM-clusters.

The communication system where NM is applicable has to support a "bus sleep" mode. That means that the transceiver of the communication system can switch to a low power mode and can be switched again to full power mode by (specific) bus traffic

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

AUTOSAR FO Release 1.5.0

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 30

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-29-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-29-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

AUTOSAR FO Release 1.5.0

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

NM Network Management PN Partial Network

EIRA External and Internal Requests Aggregated

Node Identifier.

side one NM node

NM clusters

NM Message Refers to the payload transmitted on the bus. It contains the User

NM Node A ECU (electornic controll unit) which is connected to one or more

NM cluster Set of NM nodes coordinated with the use of the NM algorithm. NM instance A NM instance represents the current status of one NM cluster in-

The acronyms/abbreviations and terms not provided in tables above are included in the

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

Data as well as the Control Bit Vector and may contain the Source

ERA External Requests Aggregated

PNI Partial Network Information

**Abbreviation / Acronym Description**

**Term Description**

AUTOSAR Glossary [\[2\]](#page-29-2).

6 of 30

AUTOSAR FO Release 1.5.0

<span id="page-6-0"></span>**4 Requirements Specification**

[\[RS\\_Nm\\_02509\]](#page-11-1)

<span id="page-6-4"></span>**[RS\_Nm\_00150] Specific functions of the Network Management shall be config-**

The following functions of the Network Management shall be configurable:

- Notification that all other ECUs are (no more) ready to sleep (i.e. Remote Sleep Indication (Cancellation)) (on/off) – [\[RS\\_Nm\\_00052\]](#page-11-0),

- User data support (on/off) – [\[RS\\_Nm\\_02503\]](#page-12-1), [\[RS\\_Nm\\_02504\]](#page-12-2)

- Configurable Role In Cluster Shutdown (on/off) – [\[RS\\_Nm\\_02511\]](#page-14-1)

- EIRA (External and Internal Requests Aggregated) reset timer timeout –

- Detection of present nodes (on/off) – [\[RS\\_Nm\\_00153\]](#page-12-0)

- NM Coordination support (on/off) – [\[RS\\_Nm\\_02514\]](#page-17-1)

- Bus load reduction (on/off) – [\[RS\\_Nm\\_00142\]](#page-24-1)

- Immediate Transmission Confirmation (on/off)

[\[RS\\_Nm\\_02525\]](#page-23-2) and [\[RS\\_Nm\\_02526\]](#page-23-3)

<span id="page-6-5"></span>**[RS\_Nm\_00151] The Network Management algorithm shall allow any node to in-**

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

- Sending node identifier (on/off) – [\[RS\\_Nm\\_02505\]](#page-13-0) - Receiving node identifier (on/off) – [\[RS\\_Nm\\_02506\]](#page-14-0)

- Bus Keep Awake Services (on/off) – [\[RS\\_Nm\\_00047\]](#page-10-0) - Partial Networking extensions (on/off) – [\[RS\\_Nm\\_02517\]](#page-19-1)

<span id="page-6-1"></span>**4.1 Functional Requirements**

<span id="page-6-2"></span>**4.1.1 Configuration**

*Type:* valid

**urable** d

*Description:*

*Rationale:* Scalability

*AppliesTo:* AP, CP

*Use Case:* Configuration of ECU SW

**tegrate into an already running NM cluster** d

–

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

<span id="page-6-3"></span>**4.1.2 Initialization**

*Supporting Material:*

7 of 30

AUTOSAR FO Release 1.5.0

*Description:* The Network Management algorithm shall allow any node to integrate into an

b) nodes that have recovered from fault state

<span id="page-7-1"></span>**[RS\_Nm\_00043] NM shall not prohibit bus traffic with NM not being initialized** d

*Rationale:* Initialization delays or errors of NM shall not prohibit the communication of

<span id="page-7-2"></span>**[RS\_Nm\_00044] The NM shall be applicable to different types of communication systems which are in the scope of Autosar and support a bus sleep mode.** d

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

It shall be possible that software modules are enabled to access the

communication system, independent of the presence of NM (NM initialized or

c) nodes that have been connected to a running vehicle network (e.g. by

already running NM cluster.

a) Late nodes

service)

Integration of

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

<span id="page-7-0"></span>**4.1.3 Normal Operation**

*Use Case:* See rationale *AppliesTo:* AP, CP

–

not).

–

application software.

*Use Case:* ECU without NM or NM starts later (see rationale)

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

8 of 30

AUTOSAR FO Release 1.5.0

Network management mechanisms for each supported protocol shall be realized using a limited number of predefined NM states and NM transitions. The events triggering the transitions between states and the actions taken on

these transitions may be protocol specific. A bus sleep mode shall be supported for each protocol. NM shall be executable on asynchronous

<span id="page-8-0"></span>**[RS\_Nm\_02515] NM shall offer a generic possibility to run other NMs than the**

on a single network shall be done the same way.

*Use Case:* Running OSEK-NM or another Legacy-NM on one of the networks.

<span id="page-8-1"></span>**[RS\_Nm\_00045] NM shall provide services to coordinate shutdown of NM-**

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

which are in the scope of Autosar.

state definitions.

*Use Case:* ECU with CAN and FlexRay, Ethernet

AUTOSAR.

–

**clusters independently of each other** d

communication systems (e.g. CAN) as well as on synchronous communication systems (e.g. FlexRay), and also on any other types of communication systems

In today's cars, multiple different communication systems are implemented. For energy consumption, all ECUs have to be able to switch into a low power mode. Therefore, network management is necessary for all communication systems. To facilitate understanding, NM shall be constructed from a common set of

Support for managing a non AUTOSAR-NM based network shall be done either

by extending/modifying an existing bus-specific NM or by introducing a Complex Device Driver (CDD) which uses the generic interfaces of the NM. Support for running both one of the AUTOSAR-NM and a non AUTOSAR-NM

The actual extensions for bus-specific NMs or CDDs are not specified by

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

**AUTOSAR-NMs** d

*Description:*

*Supporting Material:*

9 of 30

*Type:* valid

*Rationale:* – *Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00190\)](#page-27-2)*

*AppliesTo:* AP, CP

–

AUTOSAR FO Release 1.5.0

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

**control the sleep mode.** d

*Type:* valid

*Dependencies:* –

<span id="page-9-0"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Supporting Material:*

**in Time** d

*Description:*

10 of 30

*Use Case:* Control of NM

*AppliesTo:* AP, CP

*Rationale:*

*Supporting Material:*

*Description:* NM has to provide services to coordinate shutdown of NM-clusters

<span id="page-9-1"></span>**[RS\_Nm\_02513] NM shall provide functionality which enables upper layers to**

different NM modes (especially sleep and wake-up/keep awake).

Enable the NM Coordinator to control multiple bus-specific NMs.

**[RS\_Nm\_00046] It shall be possible to trigger the startup of all Nodes at any Point**

5

— AUTOSAR CONFIDENTIAL —

At a specific point in time all nodes connected to NM-cluster have to be started-up (e.g. if the car is started). Because of that NM has to provide services to start up NM of all nodes connected to a NM-cluster at any point in time. The point in time can not be calculated offline, therefore this service has

Note regarding FlexRay networks: Under certain circumstances, a shutdown may be required before a startup can occur. In this situation substantial delays

Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Description:* NM shall provide an interface which enable upper layers to coordinate the

In today's cars, multiple different communication systems are implemented. Therefore, ECUs might be connected to multiple communication channels (e.g. 2 CAN clusters, 1 FlexRay cluster, etc.). Not in all cases all channels have to be in full power mode. Because of that, each channel has to be able to be started

independently of each other.

up or shut down separately.

*Rationale:* Enable control of NM from the upper layers.

Related requirement [\[RS\\_Nm\\_02512\]](#page-15-0)

to be accessible at any time.

may occur.

NM Coordinator

*Use Case:* Gateways with more than one bus

–

AUTOSAR FO Release 1.5.0

4

**[RS\_Nm\_00047] NM shall provide a service to request to keep the bus awake and**

awake and at any other point in time want to cancel this request.

**[RS\_Nm\_00048] NM shall put the communication controller into sleep mode if**

*Description:* If no Application/ECU connected to a NM-cluster requires bus communication,

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

NM shall indicate to put the communication controller into sleep mode.

not contribute to the cluster shutdown decision, refer [\[RS\\_Nm\\_02511\]](#page-14-1)

The application implemented on one ECU must be enabled to signal at any point in time after the NM has been initialized, that it requests to keep the bus

These bus keep awake services shall not be available for nodes configured to

*Use Case:* Driver enters the car and wants to start the engine.

All nodes means all nodes connected to clamp 30 (nodes permanently connected to power supply). ECUs connected to clamp 15 (nodes power supplied through some power relay) have to be treated separately, due to the fact that they cannot be started-up at any point in time. Note: "Passive Nodes" are not able to initiate a start-up of a NM-cluster, but they are able to be woken

up if any other node initiates a start-up. Please refer [\[RS\\_Nm\\_02511\]](#page-14-1)

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-10-0"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

<span id="page-10-1"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*AppliesTo:* AP, CP

*Supporting Material:*

11 of 30

<span id="page-10-2"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

–

**a service to cancel this request.** d

*Rationale:* Basic NM functionality

–

**there is no bus communication** d

*Rationale:* Basic NM functionality *Dependencies:* [\[RS\\_Nm\\_00047\]](#page-10-0) *Use Case:* See Rationale

–

*Use Case:* See Rationale

*AppliesTo:* AP, CP

AUTOSAR FO Release 1.5.0

**[RS\_Nm\_00050] The NM shall provide the current state of NM** d

*Description:* The NM shall provide an interface to retrieve information about the current state

*Rationale:* The application shall be able to get NM state information by accessing specific interfaces of NM. The NM state reflects the state of the bus.

<span id="page-11-2"></span>**[RS\_Nm\_00051] NM shall inform application when NM state changes occur.** d

*Use Case:* Especially the transition to sleep state to switch off transceiver is interesting.

<span id="page-11-0"></span>**[RS\_Nm\_00052] The NM interface shall signal to the application that all other**

*Description:* NM shall provide an interface, which signals to an application that all other

*Use Case:* Internal check in the application if ECU unintentionally keeps the bus awake.

**[RS\_Nm\_02509] The NM interface shall signal to the application that at least one**

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

applications/ECUs are ready for sleep.

External network management coordination.

*Rationale:* Prohibition of unintentional keep awake.

*Description:* NM shall provide an interface, which can be used by applications to get informed when specific NM state changes occur.

*Rationale:* Applications shall be enabled to react on state changes.

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Supporting Material:*

*AppliesTo:* AP, CP

**ECUs are ready to sleep.** d

*Dependencies:* [\[RS\\_Nm\\_02509\]](#page-11-1)

–

**ECU is not ready to sleep anymore.** d

*Type:* valid

*AppliesTo:* AP, CP

*Supporting Material:*

12 of 30

<span id="page-11-1"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

–

*Supporting Material:*

*Use Case:* See Rationale

–

*AppliesTo:* AP, CP

of NM.

AUTOSAR FO Release 1.5.0

*Description:* NM shall provide an interface, which signals to an application that at least one other applications/ECUs is not ready for sleep anymore.

External network management gateway coordination.

**[RS\_Nm\_02503] The NM API shall optionally give the possibility to send user**

NM shall guarantee data consistency for the write operation.

**[RS\_Nm\_02504] The NM API shall optionally give the possibility to get user data**

NM shall guarantee data consistency for the read operation.

— AUTOSAR CONFIDENTIAL —

attached to every NM message sent on the bus.

*Rationale:* Exchange of system relevant information within the network.

included in a received NM message.

*Use Case:* Distribution of wakeup-reason in the network.

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Distribution of wakeup-reason in the network.

The NM API shall optionally give the possibility to set the user data that may be

The NM API shall optionally give the possibility to get the user data that may be

Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Rationale:* Notification that a bus is kept awake if necessary.

*Use Case:* Identification of the last node that keeps the bus awake.

*Type:* valid

*AppliesTo:* AP, CP

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

13 of 30

d

**data** d

<span id="page-12-1"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

<span id="page-12-2"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

<span id="page-12-0"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

–

*AppliesTo:* AP, CP

–

*Dependencies:* [\[RS\\_Nm\\_00052\]](#page-11-0)

–

AUTOSAR FO Release 1.5.0

**[RS\_Nm\_00153] The Network Management shall optionally provide a possibility**

request, send their NM-related data.

*Use Case:* The Vehicle State Management can use this information to check the

**[RS\_Nm\_02508] Every node shall have associated with it a node identifier that is**

*Description:* Every node shall have associated with it a node identifier that is unique in the

**[RS\_Nm\_02505] The NM shall optionally set the local node identifier to the NM-**

5

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Description:* The NM shall optionally set the local node identifier to the NM-message.

*Rationale:* Exchange of system relevant information within the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

*Rationale:* For diagnostics purposes and configuration checks.

completeness of the network.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

body controller, ...)

The Network Management shall optionally provide a possibility to detect nodes

This feature is statically configurable(available or not)(see [\[RS\\_Nm\\_00150\]](#page-6-4)). Comment: This function is only needed in master ECUs (e.g. head unit, central

that are currently present on the bus. It shall be possible that nodes, on

**to detect present nodes** d

*Type:* valid

*Dependencies:* –

<span id="page-13-1"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

**unique in the NM-cluster** d

*Type:* valid

*Dependencies:* –

<span id="page-13-0"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

*Supporting Material:*

**message** d

14 of 30

*AppliesTo:* AP, CP

–

–

NM-cluster. *Rationale:* Avoidance of node misidentification.

*Description:*

*Supporting Material:*

AUTOSAR FO Release 1.5.0

4

**[RS\_Nm\_02506] The NM API shall give the possibility to read the source node**

<span id="page-14-1"></span>**[RS\_Nm\_02511] It shall be possible to configure the Network Management of a**

required to shut down in a manner consistent with the others.

nodes shall be otherwise capable of normal communication.

5

— AUTOSAR CONFIDENTIAL —

does not contribute to the cluster shutdown decision.

It shall be possible to configure the Network Management of a node so that it

Specifically, it shall be possible to configure some nodes of a cluster so that they are not able to broadcast the information used by other nodes to trigger shutdown, i.e., they have no NM-related communication defined for the node. Such nodes shall not be capable of keeping the bus awake, but they are

Eliminating unnecessary communication reduces bus and buffer overhead. Allowing shutdown to be controlled by a subset of the cluster's nodes enables the possibility that only fault tolerant nodes control shutdown. However, these

Document ID 927: AUTOSAR\_RS\_NetworkManagement

consistency for the read operation.

*Use Case:* Identification of the last node that keeps the bus awake. Detection of present nodes.

*Rationale:* Exchange of system relevant information within the network.

The NM API shall give the possibility to read the source node identifier of the sender from the most recently received NM message. NM shall guarantee data

Note: This NM API is optional, since it is optional to send the source node

*AppliesTo:* AP, CP

**identifier of the sender** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

**node in Cluster Shutdown** d

*Type:* valid

–

identifier.

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

15 of 30

*Dependencies:* –

<span id="page-14-0"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

AUTOSAR FO Release 1.5.0

4

decision process robust against the loss of a channel.

<span id="page-15-1"></span>**[RS\_Nm\_02536] NM shall provide an interface which triggers the transition to the**

*Description:* NM shall provide an interface which triggers the transition to the Network Mode

<span id="page-15-0"></span>**[RS\_Nm\_02512] The NM shall give the possibility to enable or disable the network management related communication configured for an active NM node** d

related communication configured for an active NM node.

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

*Rationale:* Conformance to ISO 14229 CommunicationControl (28 hex) service

The NM shall give the possibility to enable or disable the network management

By default network management related communication shall be enabled.

*Rationale:* A node has to participate to the network management without actively

In a dual channel FlexRay cluster with some single channel nodes, the cluster can be configured so that only dual channel nodes influence the shutdown. This ensures that all shutdown votes are replicated on across channels even though some nodes are only connected to one channel, thus making the

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* [\[RS\\_Nm\\_02511\]](#page-14-1) *Use Case:* Diagnostics *AppliesTo:* AP, CP

–

*Supporting Material:*

*Description:*

*Supporting Material:*

16 of 30

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

–

*Use Case:* A bus wake-up occurs.

–

**Network Mode without keeping the network awake** d

without keeping the network awake.

requesting communication.

AUTOSAR FO Release 1.5.0

<span id="page-16-1"></span>**[RS\_Nm\_00053] NM on a node which is or become bus unavailable shall have a**

shall not enter bus sleep mode by itself.

the NM shall enter bus sleep mode by itself.

*Rationale:* Faults (transient and/or permanent) shall not cause non deterministic behavior.

The four rules in the description of [\[RS\\_Nm\\_00053\]](#page-16-1) will make sure that the NM of a node that is currently not in *bus sleep mode* will never enter *bus sleep mode* while the node itself is not ready to sleep. If the node itself is ready to sleep, the NM shall enter

[\[RS\\_Nm\\_00053\]](#page-16-1) does not apply for a node that is already in *bus sleep mode*. In addition, bus unavailability may be hard to check at that time since the bus is not used

<span id="page-16-2"></span>**[RS\_Nm\_00137] NM shall perform communication system error handling for er-**

5

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

shall enter bus sleep mode by itself.

*Use Case:* Bus unavailability (Bus Off), Loss of NM messages

NM on a node which is or become bus unavailable shall react such that:

• If a bus becomes unavailable and the node is not ready to sleep, the NM

• If a bus becomes unavailable and the node is ready to sleep, the NM

• If a bus is unavailable and the node changes its state to ready to sleep,

• If a bus is unavailable and the node changes its state to not ready to

sleep, the NM shall not enter bus sleep mode by itself.

<span id="page-16-0"></span>**4.1.4 Fault Operation**

**deterministic Behavior** d *Type:* valid

*Description:*

*Supporting Material:*

Note:

17 of 30

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-27-3)*

*AppliesTo:* AP, CP

*bus sleep mode* on its own.

*Type:* valid

to communicate in bus sleep mode.

**rors that have impact on the NM behavior.** d

–

AUTOSAR FO Release 1.5.0

4

<span id="page-17-1"></span>**[RS\_Nm\_02514] It shall be possible to group networks into** *NM Coordination*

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

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

behavior, the error handling must be performed by NM.

Focus: bus errors, not protocol errors. Example: loss of NM message is handled.

If bus errors of a specific bus on which NM is running have impact on the NM

*Description:*

*Supporting Material:*

*Clusters* d

*Description:*

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

<span id="page-17-2"></span>*nate* are available in [\[2\]](#page-29-2).

*Supporting Material:*

Note:

18 of 30

*Use Case:* NM Coordinator

–

*Dependencies:* –

c*[\(RS\\_Main\\_00011\)](#page-27-3)*

*AppliesTo:* AP, CP

<span id="page-17-0"></span>**4.1.5 Gateway Operation**

*Type:* valid

*Rationale:* Error handling

*Use Case:* Communication loss

–

*Cluster*.

networks.

synchronization algorithm.

multiple NM clusters independently.

AUTOSAR FO Release 1.5.0

**[RS\_Nm\_02516] All AUTOSAR NM instances shall support the NM Coordinator**

All AUTOSAR NM instances shall support the NM Coordinator functionality of the Generic NM Interface including Bus synchronization on demand. Bus Synchronization on demand allows for synchronization of an NM-cluster at an arbitrary point in time, meaning the NM-Timeout Timers in all nodes of the

Bus synchronization on demand allows synchronization of a NM-cluster for an

The NM coordination algorithm shall support coordination of a second level of bus hierarchy, when shutting down coordinated buses. There is no limitation of

The network management stack allows to have a coordinated shutdown of more than one bus if an ECU exists which is connected to the buses which are to be coordinated. The functionality is included in the NmIf module. However,

1. If a sub-bus exists on a coordinated bus, which is connected by a gateway, this sub-bus can currently not be added to the list of coordinated buses, because the algorithm only handles one level. As a result, a coordinated bus

2. The functionality is not reliable, because, if the coordinating ECU fails, the buses will no longer be coordinated and act on their own; that is, they will – if no node is active – shut down independently. This concept intent to fix these

arbitrary point of time; in result, NM-Timeout Timers in all nodes of the

**[RS\_Nm\_02535] The NM coordination shall support the coordination of nested**

may shut down, but connected sub buses may still be active.

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

**functionality including Bus synchronization on demand** d

NM-cluster are restarted.

hierarchy levels.

shortcomings.

there are currently two limitations

NM-cluster are restarted simultaneously.

*Type:* valid

*Description:*

*Rationale:*

*Supporting Material:*

**sub-buses** d

*Description:*

*Rationale:*

*Dependencies:* –

*AppliesTo:* CP

<span id="page-18-1"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Supporting Material:*

19 of 30

*Use Case:* Nested Gateways

–

*Dependencies:* –

*AppliesTo:* CP

<span id="page-18-0"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Use Case:* NM Coordinator

–

AUTOSAR FO Release 1.5.0

**[RS\_Nm\_02537] The NM Coordinator shall be able to abort the coordinated shut-**

*Use Case:* Internal or external communication request during coordinated shutdown of

<span id="page-19-1"></span>**[RS\_Nm\_02517] <Bus>Nm shall support Partial Networking on CAN, FlexRay and**

*Description:* <Bus>Nm shall support Partial Networking on CAN, FlexRay and Ethernet.

The power consumption can be reduced by e.g

The definitions of *Partial Networking* is available in more details in [\[3\]](#page-29-3).

• Shutting down of seat control functions • Shutting down of park assistant functions

• Shutting down of Electric Park Brake (EPB)

<span id="page-19-2"></span>**[RS\_Nm\_02518] <Bus>Nm shall be able to distinguish between NM Messages** d

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

It is necessary to implement complete partial network support on the bus protocol <Bus>, to reduce the power consumption of <Bus> communication

As long as the coordinated shutdown is not completed, a network request on one of the coordinated buses shall be forwarded to other buses of this

**down** d

*Description:*

*Supporting Material:*

**Ethernet** d

*Rationale:*

*Use Case:*

*Supporting Material:*

Note:

20 of 30

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

*AppliesTo:* CP

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

<span id="page-19-0"></span>**4.1.6 Partial Networking**

*Type:* valid

*Dependencies:* –

*AppliesTo:* AP, CP

–

Coordination cluster.

buses.

domains.

• Hazard flashers

–

*Rationale:* The state of all coordinated buses shall be the same

AUTOSAR FO Release 1.5.0

<Bus>Nm shall be able to distinguish between an NM message without PN request information and an NM message with PN request information

This is required to assure the compatibility between carry over parts from current vehicle platforms and valid ECUs with Partial Networking. Current

ECUs may not send NM messages with PN request information

<span id="page-20-0"></span>**[RS\_Nm\_02519] The NM Control Bit Vector shall contain a PNI (Partial Network**

0: NM message does not contain PN request information 1: NM message contains PN request information (PNI)

<span id="page-20-1"></span>**[RS\_Nm\_02520] <Bus>Nm shall evaluate the PNI bit in the NM message** d

*Description:* NM shall evaluate the PNI bit in the NM message; If PNI bit is Set, the partial networking information shall be evaluated from the message.

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

The NM Control Bit Vector shall contain a PNI (Partial Network Information) bit

contained in the NM user data.

with the following meaning:

*Type:* valid

*Use Case:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

**Information) bit.** d

*Description:*

*Supporting Material:*

*Type:* valid

*Rationale:* –

*Use Case:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Rationale:* –

*Use Case:* –

<span id="page-20-2"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Supporting Material:*

21 of 30

*AppliesTo:* AP, CP

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

*AppliesTo:* AP, CP

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

*AppliesTo:* AP, CP

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

*Description:*

*Rationale:*

*Supporting Material:*

AUTOSAR FO Release 1.5.0

**[RS\_Nm\_02521] <Bus>Nm shall set the PNI bit to indicate availability of Partial**

**[RS\_Nm\_02527] <Bus>Nm shall implement a filter algorithm dropping all NM**

**[RS\_Nm\_02528] <Bus>Nm shall provide a service which allows for spontaneous**

*Description:* <Bus>Nm shall provide a service which allows for spontaneous sending of NM

*Rationale:* A PN request originating from the ECU needs to be sent out as fast as possible

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

<Bus>Nm shall implement a filter algorithm dropping all NM messages that are not relevant for the ECU. The algorithm uses the Partial Network request

*Description:* While sending NM message, NM will set the PNI bit to indicate that NM message contains Partial Network request information.

**Network request information** d

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

**messages that are not relevant for the ECU** d

information included with <Bus>Nm.

*Type:* valid

*Rationale:* –

*Use Case:* –

<span id="page-21-1"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Rationale:* –

*Use Case:* –

<span id="page-21-2"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

**sending of NM messages.** d

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

*Type:* valid

*Use Case:* –

<span id="page-21-0"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Supporting Material:*

22 of 30

*AppliesTo:* AP, CP

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

messages.

to avoid long latency

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* AP, CP

AUTOSAR FO Release 1.5.0

**[RS\_Nm\_02522] <Bus>Nm shall calculate the combined partial network request**

**[RS\_Nm\_02523] <Bus>Nm shall calculate the status of the external partial net-**

**[RS\_Nm\_02524] <Bus>Nm shall communicate EIRA and ERA requests to the up-**

*Description:* <Bus>NM shall communicate calculated EIRA and ERA requests to the upper

5

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

<Bus>Nm shall calculate the status of the external partial network requests ERA (External Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting ERA

NM shall calculate the combined partial network request status EIRA (External and Internal Requests Aggregated) for each partial network relevant to the ECU. The calculation shall use a configurable time constant for resetting EIRA

**status EIRA** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**per layers** d

23 of 30

*Type:* valid

*Rationale:* –

*Use Case:* –

<span id="page-22-0"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

**work requests ERA** d

*Type:* valid

*Rationale:* –

*Use Case:* –

<span id="page-22-1"></span>c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Rationale:* –

*Use Case:* –

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

requests

requests.

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

layers

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

AUTOSAR FO Release 1.5.0

4

<span id="page-23-2"></span>**[RS\_Nm\_02525] <Bus>Nm shall support channel-specific configuration for ERA**

<span id="page-23-3"></span>**[RS\_Nm\_02526] <Bus>Nm shall support a global configuration for EIRA over all**

*Description:* <Bus>Nm shall support a global configuration for EIRA over all <Bus>channels

<span id="page-23-4"></span>**[RS\_Nm\_00054] There shall be a deterministic time from the point where all**

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

**nodes agree to go to bus sleep to the point where bus is switched off.** d

*Description:* <Bus>Nm shall support channel-specific configuration for ERA

*Supporting Material:*

d

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

*Rationale:* –

*Use Case:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

**<Bus>channels** d

*Type:* valid

*Dependencies:* [\[RS\\_Nm\\_02517\]](#page-19-1)

–

<span id="page-23-0"></span>**4.2 Non-Functional Requirements (Qualities)**

*Rationale:* –

*Use Case:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Supporting Material:*

24 of 30

*AppliesTo:* AP, CP

<span id="page-23-1"></span>**4.2.1 Timing Requirements**

*Supporting Material:*

*AppliesTo:* AP, CP

–

AUTOSAR FO Release 1.5.0

The time required from the point in time when the NM of each ECU agree on shutting down a communication system and the point in time when the communication system is really shutting down, has to be deterministic

(guarantee of min time and max time). This time must be statically configurable

NM shall not exceed a specified upper limit of bus load. This bus load has to be

The bus load caused by NM shall be predictable. The bus load for normal operation (no error occurred) has to be specified or calculable (dependent on

Document ID 927: AUTOSAR\_RS\_NetworkManagement

5

— AUTOSAR CONFIDENTIAL —

*Rationale:* Determinism of network behavior, guarantee of synchronized sleep-mode.

<span id="page-24-1"></span>**[RS\_Nm\_00142] NM shall guarantee an upper limit for the bus load generated by**

Example: 3% in normal operation, 6% Bus load peak.

*Use Case:* Avoid solution like in OSEK NM 2.5.3: alive messages after bus wakeup

<span id="page-24-2"></span>**[RS\_Nm\_00143] The bus load caused by NM shall be predictable.** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00340\)](#page-27-4)*

*Use Case:* See Rationale

–

*AppliesTo:* AP, CP

<span id="page-24-0"></span>**4.2.2 Resource Usage**

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00200\)](#page-27-5)*

*Type:* valid

*Dependencies:* –

*Rationale:* Predictability

*AppliesTo:* AP, CP

*Rationale:* Determinism

–

per cluster.

specified.

the timing).

*Description:*

*Supporting Material:*

**NM itself.** d

*Description:*

*Supporting Material:*

*Description:*

25 of 30

AUTOSAR FO Release 1.5.0

4

<span id="page-25-0"></span>**[RS\_Nm\_00144] NM shall support communication clusters of up to 64 ECUs** d

*Description:* Communication clusters of up to 64 ECUs / controllers shall be supported by

<span id="page-25-1"></span>**[RS\_Nm\_00145] On a properly configured node, NM shall tolerate a loss of a**

<span id="page-25-2"></span>**[RS\_Nm\_00146] The NM shall tolerate a time jitter of NM messages in one or**

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

On a properly configured node, NM shall tolerate a loss of a predefined number of NM messages. The limitations of the number of message losses have to be

Robustness: There shall be no need for NM to receive every NM message. A loss of one message (in case of bursts) shall have no impact on the NM

*Use Case:* Prediction of bus load for NM on the specific bus

*AppliesTo:* AP, CP

–

NM.

–

**predefined number of NM messages** d

behaviour.

–

*Use Case:* Loss of NM-message(s) must be tolerated

described in the specification.

*Supporting Material:*

c*[\(RS\\_Main\\_00200\)](#page-27-5)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*AppliesTo:* AP, CP

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**more ECUs** d

26 of 30

*Rationale:* Flexibility

*AppliesTo:* AP, CP

*Use Case:* See Rationale

AUTOSAR FO Release 1.5.0

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00420\)](#page-27-1)*

*Type:* valid

*Rationale:* Re-use *Dependencies:* –

*AppliesTo:* AP, CP

–

<span id="page-26-0"></span>**4.2.3 Hardware independency**

*Supporting Material:*

c*[\(RS\\_Main\\_00130\)](#page-27-6)*

**communication bus** d

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-27-7)*

*Supporting Material:*

27 of 30

*AppliesTo:* AP, CP

–

*Supporting Material:*

*AppliesTo:* AP, CP

*Rationale:* Robustness

–

*Use Case:* Jitter of NM-message(s) must be tolerated

*Description:* The NM shall tolerate a time jitter of NM messages in one or more ECUs.

<span id="page-26-1"></span>**[RS\_Nm\_00147] The NM algorithm shall be processor independent.** d

be realizable on every processor architecture.

*Use Case:* Usage of NM on different processor architectures

*Description:* The algorithm of NM shall not rely on processor specific mechanisms. It shall

<span id="page-26-2"></span>**[RS\_Nm\_00154] The Network Management API shall be independent from the**

*Description:* The Network Management API shall be independent from the communication

*Use Case:* Usage of NM on different types of bus; only one interface independent of the

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

bus i.e. equal for CAN and FlexRay.

*Rationale:* Common, standardized interface to upper layers.

underlying bus architecture.

The limitations of the jitter have to be described in the specification.

AUTOSAR FO Release 1.5.0

<span id="page-27-0"></span>**5 Requirements Tracing**

28 of 30

**Feature Description Satisfied by**

communication mechanisms for applications

interoperability with non-AUTOSAR software

standards and consolidate de-facto standards for

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

<span id="page-27-3"></span>**[RS\_Main\_00011]** AUTOSAR shall support the development of reliable systems

<span id="page-27-6"></span>**[RS\_Main\_00130]** AUTOSAR shall provide an abstraction from

<span id="page-27-7"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-27-5"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

<span id="page-27-4"></span>**[RS\_Main\_00340]** AUTOSAR shall support the continuous timing requirement analysis

basic software functionality

<span id="page-27-1"></span>**[RS\_Main\_00420]** AUTOSAR shall use established software

hardware

<span id="page-27-2"></span>**[RS\_Main\_00190]** AUTOSAR shall support standardized

AUTOSAR FO Release 1.5.0

[\[RS\\_Nm\\_00053\]](#page-16-1) [\[RS\\_Nm\\_00137\]](#page-16-2)

[\[RS\\_Nm\\_00147\]](#page-26-1)

[\[RS\\_Nm\\_00154\]](#page-26-2)

[\[RS\\_Nm\\_02515\]](#page-8-0)

[\[RS\\_Nm\\_00142\]](#page-24-1) [\[RS\\_Nm\\_00143\]](#page-24-2)

[\[RS\\_Nm\\_00054\]](#page-23-4)

[\[RS\\_Nm\\_00043\]](#page-7-1) [\[RS\\_Nm\\_00044\]](#page-7-2) [\[RS\\_Nm\\_00045\]](#page-8-1) [\[RS\\_Nm\\_00046\]](#page-9-0) [\[RS\\_Nm\\_00047\]](#page-10-0) [\[RS\\_Nm\\_00048\]](#page-10-1) [\[RS\\_Nm\\_00050\]](#page-10-2) [\[RS\\_Nm\\_00051\]](#page-11-2) [\[RS\\_Nm\\_00052\]](#page-11-0) [\[RS\\_Nm\\_00144\]](#page-25-0) [\[RS\\_Nm\\_00145\]](#page-25-1) [\[RS\\_Nm\\_00146\]](#page-25-2) [\[RS\\_Nm\\_00150\]](#page-6-4) [\[RS\\_Nm\\_00151\]](#page-6-5) [\[RS\\_Nm\\_00153\]](#page-12-0) [\[RS\\_Nm\\_02503\]](#page-12-1) [\[RS\\_Nm\\_02504\]](#page-12-2) [\[RS\\_Nm\\_02505\]](#page-13-0) [\[RS\\_Nm\\_02506\]](#page-14-0) [\[RS\\_Nm\\_02508\]](#page-13-1) [\[RS\\_Nm\\_02509\]](#page-11-1) [\[RS\\_Nm\\_02511\]](#page-14-1) [\[RS\\_Nm\\_02512\]](#page-15-0) [\[RS\\_Nm\\_02513\]](#page-9-1)

29 of 30

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

AUTOSAR FO Release 1.5.0

[\[RS\\_Nm\\_02514\]](#page-17-1) [\[RS\\_Nm\\_02516\]](#page-17-2) [\[RS\\_Nm\\_02517\]](#page-19-1) [\[RS\\_Nm\\_02518\]](#page-19-2) [\[RS\\_Nm\\_02519\]](#page-20-0) [\[RS\\_Nm\\_02520\]](#page-20-1) [\[RS\\_Nm\\_02521\]](#page-20-2) [\[RS\\_Nm\\_02522\]](#page-21-0) [\[RS\\_Nm\\_02523\]](#page-22-0) [\[RS\\_Nm\\_02524\]](#page-22-1) [\[RS\\_Nm\\_02525\]](#page-23-2) [\[RS\\_Nm\\_02526\]](#page-23-3) [\[RS\\_Nm\\_02527\]](#page-21-1) [\[RS\\_Nm\\_02528\]](#page-21-2) [\[RS\\_Nm\\_02535\]](#page-18-0) [\[RS\\_Nm\\_02536\]](#page-15-1) [\[RS\\_Nm\\_02537\]](#page-18-1)

<span id="page-29-0"></span>**6 References**

<span id="page-29-1"></span>[1] System Template

<span id="page-29-2"></span>[2] Glossary

30 of 30

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

— AUTOSAR CONFIDENTIAL —

Document ID 927: AUTOSAR\_RS\_NetworkManagement

AUTOSAR\_TR\_Glossary

<span id="page-29-3"></span>[3] Layered Software Architecture

AUTOSAR FO Release 1.5.0