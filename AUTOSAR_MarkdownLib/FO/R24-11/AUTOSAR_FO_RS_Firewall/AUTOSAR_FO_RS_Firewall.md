**Document Title** Requirements on Firewall

**Document Change History**

1 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

• Editorial changes

• Initial release

• Added requirement for support for hardware-accelerated filtering

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1062

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[1.1 Overview of Automotive Ethernet Firewall](#page-4-1) . . . . . . . . . . . . . . . . . 5 [1.1.1 Stateless packet inspection firewall](#page-4-2) . . . . . . . . . . . . . . . 5 [1.1.2 Stateful packet inspection firewall](#page-4-3) . . . . . . . . . . . . . . . . 5 [1.1.3 Deep Packet Inspection firewall](#page-5-0) . . . . . . . . . . . . . . . . . . 6 [1.2 Deployment of Firewall](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Host-Based Firewall in Classic AUTOSAR ECUs](#page-6-0) . . . . . . . . 7

[1.2.2 Host-Based and network Firewall in Adaptive AUTOSAR](#page-6-1)

[2 Conventions to be used](#page-7-0) 8

[3 Acronyms and abbreviations](#page-8-0) 9

[4 Requirements specification](#page-9-0) 10

[5 Requirements Tracing](#page-20-0) 21

[6 References](#page-21-0) 22

[A Change history of AUTOSAR traceable items](#page-22-0) 23

3 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

[lease R24-11](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.1.1 Added Requirements in R24-11](#page-22-2) . . . . . . . . . . . . . . . . . 23

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-22-1)

[4.1 Functional overview](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Network packet inspection](#page-10-1) . . . . . . . . . . . . . . . . . . . . 11 [4.1.2 Firewall rule enforcement](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [4.1.3 Firewall configuration update](#page-12-0) . . . . . . . . . . . . . . . . . . . 13 [4.1.3.1 Manifest deployment](#page-12-1) . . . . . . . . . . . . . . . . . . . 13 [4.1.3.2 Runtime control by a dedicated API](#page-12-2) . . . . . . . . . . . 13 [4.1.4 Firewall as sensor for IDS](#page-12-3) . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Functional Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.1 Initialization of the Firewall](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [4.2.2 Stateless filtering of network traffic](#page-14-0) . . . . . . . . . . . . . . . . 15 [4.2.3 Stateful filtering of network traffic](#page-14-1) . . . . . . . . . . . . . . . . . 15 [4.2.4 Deep Packet Inspection of network traffic](#page-15-0) . . . . . . . . . . . . 16 [4.2.5 Rule-Based filtering of network traffic](#page-15-1) . . . . . . . . . . . . . . 16 [4.2.6 Allow list and block list configuration](#page-16-0) . . . . . . . . . . . . . . . 17 [4.2.7 Rate Limiting](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.8 State-dependent Filtering](#page-17-1) . . . . . . . . . . . . . . . . . . . . . 18 [4.2.9 Raising of security Alerts](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [4.2.10 Firewall filter rule \(de-\)activation during runtime](#page-18-1) . . . . . . . . . 19 [4.2.11 Support for hardware-accelerated filtering](#page-19-0) . . . . . . . . . . . . 20

[1.2.3 Network-Based Firewall on Ethernet Switches](#page-6-2) . . . . . . . . . 7 [1.3 Scope of Firewall Requirement Specification](#page-6-3) . . . . . . . . . . . . . . . . 7

[based Vehicle Computer and Domain Controller ECUs](#page-6-1) . . . . 7

**Contents**

[A.1.2 Changed Requirements in R24-11](#page-22-3) . . . . . . . . . . . . . . . . 23 [A.1.3 Deleted Requirements in R24-11](#page-22-4) . . . . . . . . . . . . . . . . . 23

[lease R23-11](#page-22-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [A.2.1 Added Requirements in R23-11](#page-22-6) . . . . . . . . . . . . . . . . . 23 [A.2.2 Changed Requirements in R23-11](#page-23-0) . . . . . . . . . . . . . . . . 24 [A.2.3 Deleted Requirements in R23-11](#page-23-1) . . . . . . . . . . . . . . . . . 24

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-22-5)

<span id="page-4-0"></span>**1 Scope of Document**

basic overview of **[Firewall](#page-8-1)**.

This document specifies requirements on Automotive Ethernet **[Firewall](#page-8-1)** that can integrated in Adaptive Autosar and Classic Autosar. The following chapter gives a

An automotive Ethernet firewall is a network security device that monitors incoming and outgoing network traffic and grants or rejects network access between two or more Electronic Control Units (ECU) or between network zones (e.g. vehicle domain (ADAS, infotainment, diagnostics etc), trusted/non-trusted zones). All the network traffic between two network zones can only flow through a firewall. A control model is used to define the access control mechanism which states that only the traffic defined in the security policy of the firewall is allowed onto the network and all other traffic must be silently dropped. These security policies or firewall rules are called Access Control List (ACL). These ACLs define essential rules that determine whether network access

This type of network firewall is called a packet filter. It acts by inspecting packets transferred between two network zones. When a packet does not match a set of filtering rules in the packet filters, the packet filter either drops (silently discards) the packet, or rejects the packet (discards it and generates a notification for the sender) else it is allowed to pass. Packets may be filtered based on Ethernet header, IPv4/v6 header,

A stateful firewall can grant or reject access to packets not only based on port and protocol, but also based on multiple packet attributes (also known as the state of connection) which are stored in memory as a state table. These state tables may include details like IP addresses, protocol ports, sequence numbers of the packets traversing the connection, and TCP Flags like SYN, ACK and FIN, etc. This cumulative data is evaluated so that filtering decisions would not only be based on access control list rules but also on context that has been built by previous connections as well as previ-

5 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

The automotive network firewalls are categorized into three major types:

TCP/UDP source/destination ports, and ICMP v4/v6 Type/Code, etc.

<span id="page-4-1"></span>**1.1 Overview of Automotive Ethernet Firewall**

should be granted or rejected for network traffic.

<span id="page-4-2"></span>**1.1.1 Stateless packet inspection firewall**

<span id="page-4-3"></span>**1.1.2 Stateful packet inspection firewall**

ous packets belonging to the same connection.

<span id="page-5-0"></span>**1.1.3 Deep Packet Inspection firewall**

etc. to prevent advanced attacks.

<span id="page-5-1"></span>**1.2 Deployment of Firewall**

scenarios.

This kind of firewall evolves beyond simple stateless packet filtering and stateful inspection. It involves deep inspection of packets at the very application layer and is specifically designed for different protocols like Diagnostic Over IP (DoIP), Data Distribution Service (DDS) and Scalable Service-Oriented MiddlewarE over IP (SOME/IP)

Cross-domain centralized E/E architectures, unlike domain-specific E/E architectures, use only a few very powerful vehicle computers instead of many individual control units. The reduced number of control units leads to reduction in cost and system complexity. It also means that an ECU could participate in more than one domain or cater to more than one functionality. These vehicle computers will be connected to the remaining embedded control units as well as the sensors and actuators via zone ECUs. The zone ECUs send the data via high-speed Ethernet to the connected vehicle computers.

From a network security perspective, having a firewall centrally in a central gateway is not enough and more instances of firewall would be required that are distributed around small ECUs, vehicle computers and Ethernet switches to strengthen the security of the EE-architecture. Depending on the use-case and EE-architecture, few or all of the below mentioned deployment scenarios can be utilized to fulfill firewall requirements.

[Figure](#page-5-2) [1.1](#page-5-2) shows an example of a zonal architecture including firewall deployment

<span id="page-5-2"></span>**Figure 1.1: Example zonal E/E architecture including firewall**

<span id="page-6-0"></span>**1.2.1 Host-Based Firewall in Classic AUTOSAR ECUs**

**Computer and Domain Controller ECUs**

<span id="page-6-2"></span>**1.2.3 Network-Based Firewall on Ethernet Switches**

<span id="page-6-3"></span>**1.3 Scope of Firewall Requirement Specification**

inspection could be applied.

inspection could be applied.

is mainly on host-based firewalls.

network firewall functionality out of scope.

A firewall on small end ECU would typically cater to very specific use-case like providing access control for selective network traffic e.g. Electric Vehicle Charging ECU.

<span id="page-6-1"></span>**1.2.2 Host-Based and network Firewall in Adaptive AUTOSAR based Vehicle**

A firewall here has a multitude of complexity and functions to cater to, like providing network separation, access control, firewalling cross-domain traffic, filtering end-to-end encrypted communication and many others. A high performance ECU can be utilized for multiple applications and can have one or multiple Ethernet ports. If it has just one Ethernet port then the requirements of an end-point firewall would be applicable, but if more than one port is available then the requirements of an end-point firewall as well as a gateway (inter-zone, inter-port communication) can be applicable. Also based on the security threats, a combination of stateless firewall, stateful firewall and deep packet

For smart Ethernet switches, the firewall requirements are complex as well as performance intensive due to the amount of network traffic a switch caters to. Typically, the firewall is paired together with a router in switches and performs network separation, access control for other ECUs and firewalls cross-domain traffic. Also based on security threats, a combination of stateless firewall, stateful firewall and deep packet

The main focus of this RS document is to describe the requirements for the functionality of a firewall that can be realized within Adaptive and Classic AUTOSAR and the focus

Firewall functionality can be implemented on Host ECUs and on switches (as network firewalls). Both variants are valid and used in vehicles, and both can be combined to secure the in-vehicle network. Although it is generally possible to run a stripped-down instance of Classic AUTOSAR on a switch, the main purpose of AUTOSAR is to run on ECUs. Hence, this document focuses on host firewall functionality and leaves the

It is however possible to use the AUTOSAR methodology to model a switch in terms of an ECU and configure the firewall on the switch using the filter rules defined within this

7 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

concept. More details can be found in the respective metamodel specifications.

<span id="page-7-0"></span>**2 Conventions to be used**

([\[1\]](#page-21-1)).

Traceability ([\[1\]](#page-21-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

<span id="page-8-0"></span>**3 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

wall that are not included in the AUTOSAR Glossary [\[2\]](#page-21-2).

SPI Stateful Packet Inspection DPI Deep Packet Inspection

The glossary below includes acronyms and abbreviations relevant to Autosar RS Fire-

<span id="page-8-1"></span>Firewall An automotive Ethernet firewall is a network security

zones).

<span id="page-8-4"></span>SOC Security Operations Center or Vehicle Security

Operations Center IDS Intrusion Detection System. An Intrusion Detection

<span id="page-8-3"></span>IdsM Intrusion Detection System - Manager. The Intrusion

IDPS Intrusion Detection and Prevention System. An

<span id="page-8-2"></span>IDS sensor. SEv Security Events. Security Events are instances of

Events.

<span id="page-8-5"></span>QSEv Qualified Security Events. Security events which pass

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

9 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

generates security events.

generated by security sensors.

SWC to the AUTOSAR IdsM

device that monitors incoming and outgoing network traffic and grants or rejects network access between two or more Electronic Control Units (ECU) or between

network zones (e.g. vehicle domain (ADAS, infotainment, diagnostics etc), trusted/non-trusted

System is a security sensor which detects and

Detection System Manager handles security events

security event types which are reported by BSW or

their filter chain are regarded as Qualified Security

Intrusion Detection and Prevention System is a security control which takes predefined preventive measures for the qualified security events detected and reported by

<span id="page-9-0"></span>**4 Requirements specification**

• Allow list: Allow only specified communication

• Block list: Block only specified communication

• Stateless packet filter - layer specific and static:

• Stateful packet Inspection (SPI) - multilayer and dynamic:

on the configuration:

This is achieved via

information theft.

ACK storm.

functionality and performance.

preventive actions against intruders.

• UC 1: Stateless filtering

The following use cases drive the requirements for the firewall.

A firewall operates by inspecting incoming network packets (both ingress and egress traffic) and checking if it matches predefined patterns and then take an action based

A firewall establishes and preserves communication in all layers of the ISO OSI model.

A simple stateless packet filter just analyzes the header fields of the protocols on layer 2-4, such as MAC addresses, IP addresses and port numbers. This type of firewall is able to block unauthorized traffic and possible malicious data from reaching its destination. It can also detect attacks obtaining network control (by installing or corrupting a device on the network to control the operation of other devices), denial of service (DoS) attacks against the network and snooping or

A stateless packet filter can only perform network access control based on headers whereas stateful packet filters have the additional capability of tracking a connection state by working with a state table. In the case of TCP, incoming packets would be analyzed for their flags in the TCP header and this information would be used to identify that packet as part of an existing or the beginning of a new connection. This firewall can detect some DoS attacks such as SYN/ACK flooding or

Deep packet inspection is a stateful application layer firewall and additionally analyzes layers 5-7 in the OSI model whereas the rest just supports up to layer 4. DPI is very effective as not only the packet headers, but the payload is analyzed as well. The more sophisticated a firewall gets, it comes at the expense of performance, leading to the problem of finding a sufficient trade-off between

In addition to this, the firewall can generate security attack alerts called security events (**[SEv](#page-8-2)s**) and raise them to the **[IdsM](#page-8-3)** module which can forward them for further analysis to the **[SOC](#page-8-4)**. The **[SOC](#page-8-4)** can then adapt the firewall rules based on the (**[SEv](#page-8-2)s**) by deploying a configuration update via a FOTA update of the firewall module and/or even take

10 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

• Deep packet inspection (DPI) - application specific and possibly stateful:

• UC 2: Stateful filtering

<span id="page-10-0"></span>**4.1 Functional overview**

• Network packet inspection

• Firewall rule enforcement

• Firewall configuration update

<span id="page-10-1"></span>**4.1.1 Network packet inspection**

• Firewall as sensor for the **[IdsM](#page-8-3)**

• UC 3: Deep packet inspection

• UC 5: Updatable configuration

• UC 4: Standardization of filter rules

• UC 6: Reporting of Security Events

The functional elements of a firewall are described in this chapter in detail.

The design of filter rules is very critical as this is the only input for a firewall to perform network packet inspection. Filters specify the patterns to look for in the network traffic. Firewall filters are protocol specific, and [Figure](#page-10-2) [4.1](#page-10-2) represents the different Ethernet relevant protocols in the ISO OSI layers that are existing in the automotive domain.

<span id="page-10-2"></span>**Figure 4.1: Protocols related to Ethernet in ISO/OSI layers**

The firewall does not filter on the protocol itself, but on specific information that is defined within the protocol. In most cases, this information can be found in protocol headers, where specific fields are defined that the firewall can use to compare the actual values against expected ones. See [Figure](#page-11-1) [4.2](#page-11-1) for examples of filtered fields.

For every network packet that passes the communication stack, the firewall performs pattern matching based on the expected values for fields in each filter rule. The firewall checks the ordered list of firewall rules sequentially and the first matching rule is

A firewall rule can be individually configured with an action to allow or block the network packets. A default action shall be configured for all the remaining network packets that are not part of any of the configured filter rules. In addition to the generic configuration

• Security alert: If enabled, the firewall raises an SEv to the IdsM in case of a firewall match. Additionally, the firewall raises an SEv in the case of a no-match

• Reference to vehicle states: The network traffic is depending on the vehicle state and is usually different when the car is in diagnostic mode compared to when it is driving, for instance. Hence, each firewall filter rule can be bound to projectspecific vehicle states and is only active when the vehicle is in one of these spe-

• Rate limiting: The firewall can limit the rate of messages to protect against DoS attacks. To this end, each firewall filter rule can be configured with a rate limit, i.e., after a configured number of matches in a given time interval, matching network

<span id="page-11-1"></span>**Figure 4.2: Firewall Filter Rules including configuration options**

12 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

option allow/block, the following options can be configured per rule:

See [Figure](#page-11-1) [4.2](#page-11-1) for firewall filter rule with configuration options included.

<span id="page-11-0"></span>**4.1.2 Firewall rule enforcement**

enforced.

cific states.

packets are dropped.

<span id="page-12-0"></span>**4.1.3 Firewall configuration update**

• Runtime control by a dedicated API

respective manifests, for instance by an OTA update.

<span id="page-12-2"></span>**4.1.3.2 Runtime control by a dedicated API**

• Manifest deployment

<span id="page-12-1"></span>**4.1.3.1 Manifest deployment**

<span id="page-12-3"></span>**4.1.4 Firewall as sensor for IDS**

ured for this rule

default action.

criteria. The firewall can raise SEvs when

mechanisms of updating the firewall filter rules by means of

Cyber security attacks are getting stronger day by day. Since a firewall is a rule-based security system, a means to update the configuration needs to be established in order to stay secured during the entire lifetime of the ECU/vehicle. The firewall supports two

The firewall filter rules will be modeled in the AUTOSAR meta-model, which means that the firewall filter configuration can be included in the respective manifests and ARXMLs. This also means, that the firewall configuration can also be updated by updating the

The firewall also provides an interface to update firewall rules during runtime. The interface offers only the functionality to activate/deactivate pre-defined firewall filter rules during runtime. Generation of completely new firewall filter rules is not possible via this

This interface can be used by an Intrusion Prevention System, for instance to deactivate filter rules in an allow-list firewall to block malicious traffic or to switch to a more restrictive set of filter rules. Furthermore, this interface can also be used to allow

The firewall can act as an IDS sensor to generate Security Events (**[SEv](#page-8-2)**) using the interfaces provided by IdsM. The IdsM module receives these SEvs and further processes them to generate Qualified Security Events (**[QSEv](#page-8-5)**), if the SEv meets the configured

• The firewall identifies a match for a firewall filter rule and security alert is config-

• The firewall identifies a no-match and the network packet is dropped due to the

13 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

[Figure](#page-13-2) [4.3](#page-13-2) shows a sample implementation of firewall as an IDS Sensor.

interface. Completely new rules can only be added using manifest deployment.

service-communication only after successful service discovery.

<span id="page-13-2"></span>**Figure 4.3: Sample Implementation of Firewall as IDS Sensor**

It can be deployed in both Adaptive and Classic AUTOSAR by using the interfaces provided by IdsM module. Depending on the security model requirements, it can be

• sent to the backend Security Operation Centre SOC via an IDS Reporter (IdsR) for further processing (e.g. performing an application update or deploy preventive

• stored in the memory for later use such as providing raw data for analysis on

*Rationale:* Network packet filtering has to be directly active after start-up to ensure a

5

14 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

decided whether the generated QSEv shall be

request (e.g. for forensic analysis).

<span id="page-13-3"></span>**[FO\_RS\_Fw\_00010] Initialization of the Firewall**

*Description:* The firewall shall be initialized at start-up

secure system at all times.

<span id="page-13-0"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

<span id="page-13-1"></span>**4.2.1 Initialization of the Firewall**

actions

*Dependencies:* –

*Use Case:* UC1, UC2, UC3

and/or

d

4

*Description:* The firewall shall filter ingress/egress network traffic, based on stateless inspection of network protocol header fields

*Description:* The firewall shall filter ingress/egress network traffic, based on the state of the

5

15 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

*Rationale:* Protection against attacks targeting stateful protocols (e.g. SYN flood, SYN-ACK flood, Reset attack, ACK storm)

*AppliesTo:* CP, AP

–

<span id="page-14-0"></span>**4.2.2 Stateless filtering of network traffic**

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

*Rationale:* Network access control

–

<span id="page-14-1"></span>**4.2.3 Stateful filtering of network traffic**

connection.

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

<span id="page-14-3"></span>**[FO\_RS\_Fw\_00002] Stateful filtering of network traffic**

*Dependencies:* – *Use Case:* UC1 *AppliesTo:* CP, AP

*Dependencies:* – *Use Case:* UC2 *AppliesTo:* CP, AP

*Supporting Material:*

<span id="page-14-2"></span>**[FO\_RS\_Fw\_00001] Stateless filtering of network traffic**

*Supporting Material:*

c

d

c

d

4

*Description:* The firewall shall filter ingress/egress network traffic by inspecting headers and

*Description:* The firewall shall standardize a format for firewall filter rules, which can be used

5

16 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

to perform pattern matching of network packets to implement access control

As more OEMs include Firewalls in their EE architecture, there are many customized developments based on the complexity and diversity of ethernet protocols with different firewall rules, configuration, and integration options. There arises the necessity for standardization of format of filter rules.

Deep packet inspection is specifically designed for different protocols like Diagnostic Over IP (DoIP), Data Distribution Service (DDS) and Scalable Service-Oriented MiddlewarE over IP (SOME/IP) etc. to prevent advanced

<span id="page-15-0"></span>**4.2.4 Deep Packet Inspection of network traffic**

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

attacks

<span id="page-15-1"></span>**4.2.5 Rule-Based filtering of network traffic**

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

<span id="page-15-3"></span>**[FO\_RS\_Fw\_00005] Rule-Based filtering of network traffic**

<span id="page-15-2"></span>**[FO\_RS\_Fw\_00003] Deep Packet Inspection of network traffic**

payload of application layer protocols.

*Supporting Material:*

c

d

c

d

*Rationale:*

*Dependencies:* –

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC3 *AppliesTo:* CP, AP

4

The firewall shall support the configuration of two filter behaviors: • Allow list: Filter rules that define which network packets are allowed • Block list: Filter rules that define which network packets to block

The firewall shall also support a default behavior for messages that are not

*Use Case:* UC4 *AppliesTo:* CP, AP

<span id="page-16-0"></span>**4.2.6 Allow list and block list configuration**

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

<span id="page-16-1"></span>**[FO\_RS\_Fw\_00004] Allow list and block list configuration**

matching a filter rule (allow/block).

predefined configuration.

*Rationale:* A standard filter generally can allow or block network packets based on

17 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

*Supporting Material:*

c

d

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Use Case:* UC1, UC2, UC3

–

<span id="page-17-0"></span>**4.2.7 Rate Limiting**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC4 *AppliesTo:* CP, AP

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC4 *AppliesTo:* CP, AP

<span id="page-17-2"></span>**[FO\_RS\_Fw\_00006] Rate Limiting** *Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

–

<span id="page-17-1"></span>**4.2.8 State-dependent Filtering**

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

rules

–

<span id="page-17-3"></span>**[FO\_RS\_Fw\_00007] State-dependent Filtering**

*Description:* The firewall shall limit the rate of messages to protect against DoS attacks

*Description:* The firewall shall include state-dependent activation or deactivation of filter

The network traffic is depending on the vehicle state and is usually different when the car is in diagnostic mode compared to when it is driving, for instance. Hence, each firewall filter rule can be bound to project-specific vehicle states

and is only active when the vehicle is in one of these specific states

18 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

packets (in an allow list firewall) are dropped

The firewall can limit the rate of messages to protect against DoS attacks. To this end, each firewall filter rule can be configured with a rate limit, i.e., after a configured number of matches in a given time interval, matching network

<span id="page-18-0"></span>**4.2.9 Raising of security Alerts**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* UC5 *AppliesTo:* CP, AP

*Description:*

*Supporting Material:*

*Use Case:* UC6 *AppliesTo:* CP, AP

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

<span id="page-18-2"></span>**[FO\_RS\_Fw\_00008] Raising of security Alerts**

*Dependencies:* Generation of security events for IDS

IDSM Concept.

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

runtime

–

which cases a SEv is raised.

<span id="page-18-1"></span>**4.2.10 Firewall filter rule (de-)activation during runtime**

<span id="page-18-3"></span>**[FO\_RS\_Fw\_00009] Firewall filter rule (de-)activation during runtime**

*Description:* It shall be possible to activate/deactivate individual firewall filter rules during

update, i.e. no explicit firewall functionality is required.

prevention and service communication after service discovery.

19 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

Dynamic firewall filter rule (de-)activation is needed by use-cases like intrusion

Adding/Changing/Deleting firewall filter rules can be performed by a software

*Rationale:* It shall be configurable, in which cases a SEv is raised to facilitate the

The Firewall shall support the overall IDPS strategy by raising SEVs to the IdsM in the case of observed security incidents. It shall be configurable, in

standardization of IDS Security Events that can be raised by a firewall.

<span id="page-19-0"></span>**4.2.11 Support for hardware-accelerated filtering**

*Upstream requirements:* [RS\\_Main\\_00131](#page-20-1)

–

d

c

*Rationale:* – *Dependencies:* – *Use Case:* – *AppliesTo:* CP, AP

*Supporting Material:*

<span id="page-19-1"></span>**[FO\_RS\_Fw\_00011] Hardware-Accelerated Filtering Support**

*Description:* If hardware accelerated filtering mechanisms are available then the Firewall

20 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

shall support to use them. Additional Information: e.g. based on (T)CAM rules.

[\[FO\\_RS\\_Fw\\_00003\]](#page-15-2) [\[FO\\_RS\\_Fw\\_00004\]](#page-16-1) [\[FO\\_RS\\_Fw\\_00005\]](#page-15-3) [\[FO\\_RS\\_Fw\\_00006\]](#page-17-2) [\[FO\\_RS\\_Fw\\_00007\]](#page-17-3) [\[FO\\_RS\\_Fw\\_00008\]](#page-18-2) [\[FO\\_RS\\_Fw\\_00009\]](#page-18-3) [\[FO\\_RS\\_Fw\\_00010\]](#page-13-3)

[\[FO\\_RS\\_Fw\\_00011\]](#page-19-1)

<span id="page-20-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

of these.

The following table references the features specified in [\[3\]](#page-21-3) and links to the fulfillments

**Table 5.1: Requirements Tracing**

21 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

<span id="page-20-1"></span>**[RS\_Main\_00131]** Communication filtering mechanisms [\[FO\\_RS\\_Fw\\_00001\]](#page-14-2) [\[FO\\_RS\\_Fw\\_00002\]](#page-14-3)

<span id="page-21-0"></span>**6 References**

<span id="page-21-2"></span>[2] Glossary

<span id="page-21-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-21-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-22-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-22-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-22-4"></span>**A.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

[\[FO\\_RS\\_Fw\\_00011\]](#page-19-1) Hardware-Accelerated Filtering Support

<span id="page-22-6"></span>**A.2.1 Added Requirements in R23-11**

**Number Heading**

<span id="page-22-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-22-1"></span>**A.1 Traceable item history of this document according to AU-**

<span id="page-22-5"></span>**A.2 Traceable item history of this document according to AU-**

**Table A.1: Added Requirements in R23-11**

<span id="page-23-0"></span>**A.2.2 Changed Requirements in R23-11**

[\[FO\\_RS\\_Fw\\_00001\]](#page-14-2) Stateless filtering of network traffic [\[FO\\_RS\\_Fw\\_00002\]](#page-14-3) Stateful filtering of network traffic

[\[FO\\_RS\\_Fw\\_00003\]](#page-15-2) Deep Packet Inspection of network traffic [\[FO\\_RS\\_Fw\\_00004\]](#page-16-1) Allow list and block list configuration [\[FO\\_RS\\_Fw\\_00005\]](#page-15-3) Rule-Based filtering of network traffic

[\[FO\\_RS\\_Fw\\_00009\]](#page-18-3) Firewall filter rule (de-)activation during runtime

**Table A.2: Changed Requirements in R23-11**

24 of 24 Document ID 1062: AUTOSAR\_FO\_RS\_Firewall

**Number Heading**

[\[FO\\_RS\\_Fw\\_00006\]](#page-17-2) Rate Limiting

[\[FO\\_RS\\_Fw\\_00007\]](#page-17-3) State-dependent Filtering [\[FO\\_RS\\_Fw\\_00008\]](#page-18-2) Raising of security Alerts

[\[FO\\_RS\\_Fw\\_00010\]](#page-13-3) Initialization of the Firewall

<span id="page-23-1"></span>**A.2.3 Deleted Requirements in R23-11**

none