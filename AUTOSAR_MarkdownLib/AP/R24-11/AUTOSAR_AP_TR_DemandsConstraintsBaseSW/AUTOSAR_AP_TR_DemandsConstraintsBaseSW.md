Technical Report on Demands

and Constraints on Base

• Initial Release

Software

**Document Change History**

1 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

**Document Title**

2024-11-27 R24-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1120

Base Software

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Base Software

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-4-0) 5

[3 Related documentation](#page-5-0) 6

[4 Default values for TCP/IP configuration](#page-6-0) 7

[A Mentioned Manifest Elements](#page-13-0) 14

3 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

[4.1 Motivation](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Default value settings](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2.1 Default values for TCP parameters](#page-7-1) . . . . . . . . . . . . . . . . 8 [4.2.2 Default values for UDP parameters](#page-8-0) . . . . . . . . . . . . . . . 9 [4.2.3 Default values for ICMPv4 parameters](#page-8-1) . . . . . . . . . . . . . . 9 [4.2.4 Default values for ICMPv6 parameters](#page-8-2) . . . . . . . . . . . . . . 9 [4.2.5 Default values for ARP parameters](#page-9-0) . . . . . . . . . . . . . . . . 10 [4.2.6 Default values for AutoIP parameters](#page-9-1) . . . . . . . . . . . . . . 10 [4.2.7 Default values for IPv4 fragmentation parameters](#page-9-2) . . . . . . . 10 [4.2.8 Default values for DHCPv6 parameters](#page-10-0) . . . . . . . . . . . . . 11 [4.2.9 Default values for NDP parameters](#page-10-1) . . . . . . . . . . . . . . . 11

**Contents**

Base Software

<span id="page-3-0"></span>**1 Introduction and functional overview**

interface from Adaptive Application perspective.

Base SW are expected to be included in future releases.

SWS documents.

This document describes common aspects of usage of Adaptive Platform functionality towards Base SW, such as the OS or other kinds of "lower layer" SW. For the latter this may include requirements, proposed default settings of configuration parameters, usage constraints and alike. The previously used term 'common' indicates that the usage aspects do not reflect a single functional cluster (FC) perspective but instead addresses Base SW considerations potentially used by several functional clusters. In contrast Base SW aspects related to individual FC usage are covered by the respective

This document's main purpose is to assist different roles for setting up an development AP project such as the integrator. As such the Base SW topics in this document are not necessarily connected on their technical subjects. The focus of the document shall not be mixed with [\[1,](#page-5-1) AUTOSAR OSI interface specification], the latter addresses the

The current version includes default values for TCP/IP parameters. Other aspects for

4 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

Base Software

<span id="page-4-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym Description**

DAD Duplicate Address Detection

MTU Maximum Transmission Unit NDP Neighbor Discovery Protocol

The glossary below includes acronyms and abbreviations relevant to the Specification

ACK Acknowledgement - message type of TCP providing confirmation about receiving the

Base SW Base Software - lower layer software that provides services or notifications to the Adaptive

IETF RFC Internet Engineering Task Force - Request For Comment: is a standard-like specification of

**Table 2.1: Acronyms and abbreviations used in the scope of this document**

5 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

protocols related to TCP/IP protocol suite FIN Finish - message type of TCP to initiate the graceful shutdown of a TCP connection FINWAIT-2 TCP connection state at the communication peer after receiving the acknowledgement message (ACK) for connection termination

SYN Synchronization - message type of TCP to initiate the setup of a TCP connection

request to initiate the graceful shutdown or setup of a TCP connection

Platform, such as the operating system, hardware drivers, virtualization software, ...

of Base Software that are not included in the [\[2,](#page-5-2) AUTOSAR glossary].

Base Software

<span id="page-5-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-5-3"></span>[3] Specification of Manifest

<span id="page-5-4"></span>[4] Specification of TCP/IP Stack AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-5-2"></span>[2] Glossary

<span id="page-5-1"></span>[1] Specification of Operating System Interface

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_SWS\_OperatingSystemInterface

6 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

Base Software

<span id="page-6-0"></span>**4 Default values for TCP/IP configuration**

makes no distinction between design and deployment.

mixture of traffic over diverse type of media.

<span id="page-6-1"></span>**4.1 Motivation**

development project.

Aspects of configuration of Specification of Base Software are described in [\[3\]](#page-5-3). This chapter defines default values and semantic constraints for this configuration model.

This section defines default values where useful for selected configuration parameters (where provision of such default value seems to be straightforward). These are defined in [\[3\]](#page-5-3). The motivation for providing these values is to simplify setting up an adaptive

In other words the default values are meant to guide certain roles (e.g. developer, integrator) which values to choose to quickly get to a working configuration for Adaptive Machines. This document lists default values for parameters, which were proposed by AUTOSAR partners, based on experience from development projects. By intention, it

Some default values are taken over from [\[4\]](#page-5-4). When there is no equivalent note provided, a default value is specified by AUTOSAR partners. It is worth noting that in any case the parameters and their default settings have been chosen for the optimization of in-vehicle communication between a AUTOSAR adaptive or classic platform instance with some vehicle local communication peer. This means optimization of TCP/IP communication for Automotive Ethernet. Hence the default values should work as well for in-vehicle communication including at least one adaptive platform communication peer.

External vehicle communication has not been considered for the definition of default values. Other types of physical media (e.g. for wireless connectivity) may require other TCP/IP values for optimizing communication. For example communication over media with longer round trip times (compared to Ethernet) need larger values for timeout settings. These aspects need to be taken into consideration based on the expected

7 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

Base Software

0.01 maximum time in seconds an acknowledgment is delayed for transmission

1 timeout in seconds to receive a FIN from the

TRUE Keep alive is assumed to be an important

connection status.

5 maximum number of times that a TCP Keep

5 time in seconds between the last data packet

5 maximum number of times that a TCP segment

FALSE specifies whether Nagle algorithm is enabled.

8192 (8 KByte) maximum size of TCP window in byte

retransmitted.

5 maximum number of times that a TCP SYN is

255 time-to-live in number of hops for outgoing TCP

a TCP connection setup.

and the first keepalive probe

1 interval in seconds between subsequent keepalive probes

closed

in the range between

in the range between 0.01 and 0.5

8 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

0.5 and 30

remote node, after the local node has initiated connection termination, i.e. maximum time waiting in FINWAIT-2 state for a connection termination request from the remote TCP.

mechanism to detect potential problems with communication peer. If enabled both peers regularly exchange messages to verify the

Alive is retransmitted before the connection is

sent (simple ACKs are not considered data)

is retransmitted before the TCP connection is closed. This parameter is only valid if [tcpSynMaxRtx](#page-20-2) is configured. Note: This parameter also applies for FIN retransmissions.

maximum segment lifetime in seconds

The algorithm improves efficiency of TCP/IP networks by reducing the number of packets that need to be sent over the network.

timeout in seconds before an unacknowledged TCP segment is sent again. If the timeout is disabled, no TCP segments shall be

retransmitted. SYN message is sent to request

packets. This mechanism prevents undelivered TCP segments to be forwarded between nodes

for an unspecified number of hops.

<span id="page-7-0"></span>**4.2 Default value settings**

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-19-0)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-19-1)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-19-2)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-19-3)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-19-4)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-20-0)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-20-1)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-20-3)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-20-4)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-20-5)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-20-6)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-20-2)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[tcpProps](#page-14-0)[.](#page-20-7)

[tcpDelayedAckTimeout](#page-19-0)

[tcpFinWait2Timeout](#page-19-1)

[tcpKeepAliveEnabled](#page-19-2)

[tcpKeepAliveInterval](#page-19-3)

[tcpKeepAliveProbesMax](#page-19-4)

[tcpKeepAliveTime](#page-20-0)

[tcpNagleEnabled](#page-20-4)

[tcpSynMaxRtx](#page-20-2)

[tcpTtl](#page-20-7)

[tcpReceiveWindowMax](#page-20-5)

[tcpRetransmissionTimeout](#page-20-6)

[tcpMaxRtx](#page-20-1)

[tcpMsl](#page-20-3)

<span id="page-7-1"></span>**4.2.1 Default values for TCP parameters**

**Qualified attribute name Default Value Description**

Base Software

255 time-to-live in number of hops for outgoing

FALSE enables or disables transmission of ICMPv4

TRUE Defines whether the echo reply is only

communication).

transmitted in case that the incoming ICMPv6 Echo Request (Pings) fits the MTU of the respective interface, i.e. can be transmitted without IPv6 fragmentation. Assumption is that fragmentation of ICMP echo request will be no issue inside vehicle

of ICMP echo reply message in case of a

ICMPv6 packets. This mechanism prevents undelivered ICMPv6 packets to be forwarded between nodes for an unspecified number of hops.

message will be sent if a received packet has been dropped due to unknown options or headers that are found in the packet.

network (based on Ethernet

TRUE Parameter enables or disables transmission

ICMP echo reception.

255 time-to-live in number of hops for outgoing

TRUE Parameter enables or disables transmission of ICMP Destination Unreachable

TRUE If enabled an ICMPv6 parameter problem

Messages.

9 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

monitoring.

hops.

UDP packets.This mechanism prevents undelivered UDP segments to be forwarded between nodes for an unspecified number of

messages. Value is taken from classic platform [\[4\]](#page-5-4). Further it is assumed that there are more sophisticated mechanisms for diagnostic

<span id="page-8-0"></span>**4.2.2 Default values for UDP parameters**

<span id="page-8-1"></span>**4.2.3 Default values for ICMPv4 parameters**

<span id="page-8-2"></span>**4.2.4 Default values for ICMPv6 parameters**

[MachineDesign](#page-17-0).[tcpIpIcmpProps](#page-18-1).[icmpV6Props](#page-13-2)[.](#page-19-5) [tcpIpIcmpV6EchoReplyAvoidFragmentation](#page-19-5)

[MachineDesign](#page-17-0).[tcpIpIcmpProps](#page-18-1).[icmpV6Props](#page-13-2)[.](#page-19-6)

[MachineDesign](#page-17-0).[tcpIpIcmpProps](#page-18-1).[icmpV6Props](#page-13-2)[.](#page-19-7)

[MachineDesign](#page-17-0).[tcpIpIcmpProps](#page-18-1).[icmpV6Props](#page-13-2)[.](#page-19-8) [tcpIpIcmpV6MsgDestinationUnreachableEnabled](#page-19-8)

[MachineDesign](#page-17-0).[tcpIpIcmpProps](#page-18-1).[icmpV6Props](#page-13-2)[.](#page-19-9) [tcpIpIcmpV6MsgParameterProblemEnabled](#page-19-9)

[tcpIpIcmpV6EchoReplyEnabled](#page-19-6)

[tcpIpIcmpV6HopLimit](#page-19-7)

[MachineDesign](#page-17-0).[tcpIpProps](#page-18-0).[udpProps](#page-14-1)[.](#page-20-8)

[MachineDesign](#page-17-0).[tcpIpIcmpProps](#page-18-1)[.](#page-13-1)

[tcpIpIcmpV4EchoReplyEnabled](#page-18-2)

[icmpV4Props](#page-13-1)[.](#page-18-2)

[udpTtl](#page-20-8)

**Qualified attribute name Default Value Description**

**Qualified attribute name Default Value Description**

**Qualified attribute name Default Value Description**

Base Software

0 number of gratuitous ARP replies which shall

request message.

1 Timeout in seconds for the validity of ARP

platform [\[4\]](#page-5-4).

0 Specifies the time in seconds Auto-IP waits at

FALSE Enables or disables support for reassembling

setting default values: [tcpIpIpNumFragments](#page-15-4) [tcpIpIpNumReassDgrams](#page-15-5) [tcpIpIpReassTimeout](#page-15-6)

present.

FALSE Enables or disables support of the ARP packet

taken from classic platform [\[4\]](#page-5-4).

be sent on assignment of a new IP address. This is a specific type of ARP response message which was not triggered by an ARP

queue according to IETF RFC 1122. Value is

requests. After the transmission of an ARP request further transmission of ARP requests to the same destination shall be skipped for the specified duration. Value is taken from classic

startup, before beginning with ARP probing. This delay is used to give DHCP time to acquire a lease in case a DHCP server is

of incoming datagrams that are fragmented according to IETF RFC 815 (IP Datagram ReassemblyAlgorithms). At least for in-vehicle communication with nodes connected to MTU of same size, Ethernet fragmentation is not needed. In case this argumentation is followed subsequent fragmentation related parameters, all of them taking the following prefix [MachineDesign](#page-17-0).[ethIpProps](#page-18-3)[.](#page-15-2) [fragmentationProps](#page-15-2). have no role in

<span id="page-9-0"></span>**4.2.5 Default values for ARP parameters**

<span id="page-9-1"></span>**4.2.6 Default values for AutoIP parameters**

**Qualified attribute name Default Value Description**

<span id="page-9-2"></span>**4.2.7 Default values for IPv4 fragmentation parameters**

**Qualified attribute name Default Value Description**

10 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[arpProps](#page-15-0)[.](#page-14-2) [tcpIpArpNumGratuitousArpOnStartup](#page-14-2)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[arpProps](#page-15-0)[.](#page-14-3) [tcpIpArpPacketQueueEnabled](#page-14-3)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[arpProps](#page-15-0)[.](#page-14-4)

[tcpIpArpRequestTimeout](#page-14-4)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3)[.](#page-15-1)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3)[.](#page-15-2) [fragmentationProps](#page-15-2)[.](#page-15-3)

[tcpIpIpFragmentationRxEnabled](#page-15-3)

[autoIpProps](#page-15-1).[tcpIpAutoIpInitTimeout](#page-14-5)

**Qualified attribute name Default Value Description**

Base Software

1 maximum delay in seconds before sending the

0 minimum delay in seconds before the first confirm

1 maximum delay in seconds before sending the

from classic platform [\[4\]](#page-5-4).

1 maximum delay in seconds before sending the

0 minimum delay in seconds before the first solicit

classic platform [\[4\]](#page-5-4).

platform [\[4\]](#page-5-4).

platform [\[4\]](#page-5-4).

120 reachable time for NDP in seconds as

FALSE If enabled the NDP shall only process

5 delay in seconds before sending the first

[\[4\]](#page-5-4).

FALSE If enabled the default hop limit may be

advertisements.

FALSE If enabled allows dynamic reconfiguration of

5 maximum number of entries in the destination

2 size of router list. These entries may be used

classic platform [\[4\]](#page-5-4).

specified by IETF RFC 4861.

specified by IETF RFC 4861.

retransmission timer for NDP in seconds as

to send NDP messages. Value is taken from

Neighbor Advertisements which are received in reaction to a previously transmitted Neighbor Solicitation as well as skipping updates to the Neighbor Cache based on received Neighbor Solicitations. If disabled all Neighbor Advertisements and Solicitations shall be processed as specified in RFC4861.

"Neighbor Unreachable Detection" (NUD) probe. Value is taken from classic platform [\[4\]](#page-5-4).

cache, which contains entries about all hosts on the network, which have already sent packets. Value is taken from classic platform

reconfigured based on received router

link MTU via router advertisements.

0 minimum delay in seconds before sending the first

platform [\[4\]](#page-5-4).

platform [\[4\]](#page-5-4).

first confirm message. Value is taken from classic

message will be sent. Value is taken from classic

first information request message. Value is taken

information request message. Value is taken from

first solicit message. Value is taken from classic

message will be sent. Value is taken from classic

<span id="page-10-0"></span>**4.2.8 Default values for DHCPv6 parameters**

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[dhcpProps](#page-17-1)[.](#page-13-3)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[dhcpProps](#page-17-1)[.](#page-13-4)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[dhcpProps](#page-17-1)[.](#page-13-5)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[dhcpProps](#page-17-1)[.](#page-13-6)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[dhcpProps](#page-17-1)[.](#page-13-7)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[dhcpProps](#page-17-1)[.](#page-13-8)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-15-7) [tcpIpNdpDefaultReachableTime](#page-15-7)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-15-8) [tcpIpNdpDefaultRetransTimer](#page-15-8)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-15-9) [tcpIpNdpDefaultRouterListSize](#page-15-9)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-0) [tcpIpNdpDefensiveProcessing](#page-16-0)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-1) [tcpIpNdpDelayFirstProbeTimeValue](#page-16-1)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-2) [tcpIpNdpDestinationCacheSize](#page-16-2)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-3) [tcpIpNdpDynamicHopLimitEnabled](#page-16-3)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-4) [tcpIpNdpDynamicMtuEnabled](#page-16-4)

<span id="page-10-1"></span>**4.2.9 Default values for NDP parameters**

**Qualified attribute name Default Value Description**

in the range between

5

11 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

0.1 and 1

[tcpIpDhcpV6CnfDelayMax](#page-13-3)

[tcpIpDhcpV6CnfDelayMin](#page-13-4)

[tcpIpDhcpV6InfDelayMax](#page-13-5)

[tcpIpDhcpV6InfDelayMin](#page-13-6)

[tcpIpDhcpV6SolDelayMax](#page-13-7)

[tcpIpDhcpV6SolDelayMin](#page-13-8)

**Qualified attribute name Default Value Description**

Base Software

TRUE If enabled the default reachable time value may

advertisements.

TRUE If enabled the default retransmit timer value

advertisements.

platform [\[4\]](#page-5-4).

1 maximum delay before the first Router

5 minimum random factor used for

[\[4\]](#page-5-4).

platform [\[4\]](#page-5-4).

TRUE If enabled Neighbor Unreachability Detection is

3 maximum number of multicast solicitations that

3 maximum number of unicast solicitations that

classic platform [\[4\]](#page-5-4).

according to IETF RFC 4861.

from classic platform [\[4\]](#page-5-4).

exactly the same time.

TRUE If enabled the first router solicitation will be

4 interval between consecutive Router

5

12 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

classic platform [\[4\]](#page-5-4).

TRUE If enabled the value of ReachableTime will be

TRUE If enabled supports a NDP Packet Queue

5 maximum number of entries in the on-link

classic platform [\[4\]](#page-5-4).

1 maximum number of Router Solicitations that

15 maximum random factor used for

be reconfigured based on received router

randomization. In randomized neighbor discovery, each node transmits at randomly chosen times. Value is taken from classic

Solicitation will be sent after interface initialization in seconds. Value is taken from

will be sent before the first Router Advertisement has been received. Value is

randomization. In randomized neighbor discovery, each node transmits at randomly chosentimes. Value is taken from classic

used to remove unused entries from the neighbor cache. This feature is a basic feature

of NDP and should be turned on.

will be sent when performing address resolution. Value is taken from classic platform

will be sent when performing Neighbor Unreachability Detection. Value is taken from

prefix list. List includes valid address prefixes on the link, which may be used to protect the network from invalid messages. Value is taken

multiplied with a random value between minimum and maximum random factor in order to prevent multiple nodes from transmitting at

delayed randomly between 0 and the maximum router solicitation delay. Otherwise the first router solicitation will be sent after exactly the value of specified maximum router solicitation delay. Value is taken from classic platform [\[4\]](#page-5-4).

Solicitations in seconds. Value is taken from

taken from classic platform [\[4\]](#page-5-4).

may be reconfigured based on received router

4

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-5) [tcpIpNdpDynamicReachableTimeEn-](#page-16-5)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-6) [tcpIpNdpDynamicRetransTimeEnabled](#page-16-6)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-7)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-8) [tcpIpNdpMaxRtrSolicitationDelay](#page-16-8)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-9) [tcpIpNdpMaxRtrSolicitations](#page-16-9)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-10)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-11) [tcpIpNdpNeighborUnreachabilityDe-](#page-16-11)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-12) [tcpIpNdpNumMulticastSolicitations](#page-16-12)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-13) [tcpIpNdpNumUnicastSolicitations](#page-16-13)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-14) [tcpIpNdpPacketQueueEnabled](#page-16-14)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-15)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-16-16) [tcpIpNdpRandomReachableTimeEnabled](#page-16-16)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-17-3) [tcpIpNdpRndRtrSolicitationDelayEn-](#page-17-3)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-17-4) [tcpIpNdpRtrSolicitationInterval](#page-17-4)

[tcpIpNdpPrefixListSize](#page-16-15)

[abled](#page-17-3)

[tcpIpNdpMinRandomFactor](#page-16-10)

[tectionEnabled](#page-16-11)

[tcpIpNdpMaxRandomFactor](#page-16-7)

[abled](#page-16-5)

Base Software

1 number of Neighbor Solicitations that have to

1 maximum value for the address configuration

platform [\[4\]](#page-5-4).

FALSE If enabled transmission of the first DAD

FALSE If enabled it represents Optimistic Duplicate

[\[4\]](#page-5-4).

be unanswered in order to set an

autoconfigured address to "preferred"" (usable) state. Value is taken from classic platform [\[4\]](#page-5-4).

delay seconds. Value is taken from classic

(duplicate address detection). Neighbor Solicitation will be delayed by a random value between 0 and maximum DAD delay.

Address Detection (DAD)according to RFC4429 Value is taken from classic platform

4

13 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-17-5) [tcpIpNdpSlaacDadNumberOfTransmis-](#page-17-5)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-17-6) [tcpIpNdpSlaacDadRetransmissionDe-](#page-17-6)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-17-7) [tcpIpNdpSlaacDelayEnabled](#page-17-7)

[MachineDesign](#page-17-0).[ethIpProps](#page-18-3).[ndpProps](#page-17-2)[.](#page-17-8) [tcpIpNdpSlaacOptimisticDadEnabled](#page-17-8)

[sions](#page-17-5)

[lay](#page-17-6)

Base Software

Confirm message. If this value is bigger than the previous minimum delay value a random delay will be chosen from

Information Request message. If this value is bigger than the previous minimum delay value a random delay will be

message. If this value is bigger than the previous minimum delay value a random delay will be chosen from

<span id="page-13-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

*Base ARObject*

tcpIpDhcp V6CnfDelayMax

tcpIpDhcp V6CnfDelayMin

<span id="page-13-5"></span>tcpIpDhcpV6Inf DelayMax

<span id="page-13-6"></span>tcpIpDhcpV6Inf DelayMin

<span id="page-13-7"></span>tcpIpDhcpV6Sol DelayMax

<span id="page-13-8"></span>tcpIpDhcpV6Sol DelayMin

*Class* **Dhcpv6Props**

*Aggregated by* [Ipv6Props.](#page-17-9)[dhcpProps](#page-17-1)

*Class* **EthTcpIpIcmpProps**

*Aggregated by* ARPackage.element

attributes

directly in the scope of describing specific meta-model semantics.

*Note* This meta-class specifies the configuration options for DHCPv6.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

<span id="page-13-9"></span><span id="page-13-3"></span>TimeValue 0..1 attr Maximum delay in seconds before sending the first

<span id="page-13-4"></span>TimeValue 0..1 attr Minimum delay in seconds before the first Confirm

TimeValue 0..1 attr Maximum delay in seconds before sending the first

TimeValue 0..1 attr Minimum delay (s) before the first Information Request

TimeValue 0..1 attr Maximum delay in seconds before sending the first Solicit

the interval.

TimeValue 0..1 attr Minimum delay (s) before the first Solicit message will be sent.

<span id="page-13-10"></span>**Table A.1: Dhcpv6Props**

*Note* This meta-class is used to configure the Machine specific ICMP (Internet Control Message Protocol)

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

**Table A.2: EthTcpIpIcmpProps**

14 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

**Tags:** atp.recommendedPackage=EthTcpIcmpProps

<span id="page-13-2"></span><span id="page-13-1"></span>icmpV4Props [TcpIpIcmpv4Props](#page-18-4) 0..1 aggr ICMPv4 configuration properties icmpV6Props [TcpIpIcmpv6Props](#page-19-10) 0..1 aggr ICMPv6 configuration properties

*Attribute Type Mult. Kind Note*

the interval.

message will be sent.

chosen from the interval.

message will be sent.

Base Software

replies which shall be sent on assignment of a new IP

validity of ARP requests. After the transmission of an ARP request the TcpIp shall skip the transmission of any further ARP requests to the same destination within a duration of tcpIpArpRequestTimeout seconds. (IETF RFC

support of the ARP Packet Queue according to IETF RFC

at startup, before beginning with ARP probing. This delay is used to give DHCP time to acquire a lease in case a

*Class* **EthTcpIpProps**

*Aggregated by* ARPackage.element

*Class* **Ipv4ArpProps**

*Aggregated by* [Ipv4Props.](#page-15-10)[arpProps](#page-15-0)

*Class* **Ipv4AutoIpProps**

*Aggregated by* [Ipv4Props.](#page-15-10)[autoIpProps](#page-15-1)

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Base ARObject*

tcpIpArpNum GratuitousArp OnStartup

tcpIpArpPacket QueueEnabled

tcpIpArpTable EntryTimeout

<span id="page-14-5"></span>tcpIpAutoIpInit Timeout

<span id="page-14-4"></span>tcpIpArp Request Timeout

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology *Note* This meta-class is used to configure the Machine specific TcpIp Stack attributes.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

<span id="page-14-6"></span>**Table A.3: EthTcpIpProps**

<span id="page-14-2"></span>PositiveInteger 0..1 attr This attribute specifies the number of gratuitous ARP

<span id="page-14-3"></span>Boolean 0..1 attr This attribute enables (TRUE) or disables (FALSE)

TimeValue 0..1 attr This attribute specifies a timeout in seconds for the

TimeValue 0..1 attr This attribute specifies the timeout in seconds after which

TimeValue 0..1 attr This attribute specifies the time in seconds Auto-IP waits

DHCP server is present.

<span id="page-14-7"></span>**Table A.4: Ipv4ArpProps**

**Table A.5: Ipv4AutoIpProps**

15 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology *Note* Specifies the configuration options for Auto-IP (automatic private IP addressing).

address.

1122, section 2.3.2.2.

1122, section 2.3.2.1).

an unused ARP entry is removed.

<span id="page-14-8"></span>**Tags:** atp.recommendedPackage=EthTcpIpProps

<span id="page-14-1"></span><span id="page-14-0"></span>tcpProps [TcpProps](#page-19-11) 0..1 aggr TCP configuration properties udpProps [UdpProps](#page-20-9) 0..1 aggr UDP configuration properties

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology *Note* Specifies the configuration options for the ARP (Address Resolution Protocol).

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

Base Software

<span id="page-15-11"></span>reassembling of incoming datagrams that are fragmented according to IETF RFC 815 (IP Datagram Reassembly

datagrams that can be reassembled in parallel.

*Class* **Ipv4FragmentationProps**

*Aggregated by* [Ipv4Props.](#page-15-10)[fragmentationProps](#page-15-2)

*Attribute Type Mult. Kind Note*

*Base ARObject*

*Class* **Ipv4Props**

*Base ARObject*

*Aggregated by* EthIpProps.ipv4Props

[Props](#page-15-11)

*Class* **Ipv6NdpProps**

*Aggregated by* [Ipv6Props.](#page-17-9)[ndpProps](#page-17-2)

*Base ARObject*

tcpIpNdpDefault ReachableTime

tcpIpNdpDefault RetransTimer

tcpIpNdpDefault RouterListSize

tcpIpIp Fragmentation RxEnabled

tcpIpIpNum Fragments

tcpIpIpNum ReassDgrams

<span id="page-15-6"></span>tcpIpIpReass Timeout

<span id="page-15-2"></span>fragmentation Props

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

<span id="page-15-3"></span>Boolean 0..1 attr Enables (TRUE) or disables (FALSE) support for

<span id="page-15-4"></span>PositiveInteger 0..1 attr Specifies the maximum number of IP fragments per datagram.

<span id="page-15-5"></span>PositiveInteger 0..1 attr Specifies the maximum number of fragmented IP

<span id="page-15-10"></span>**Table A.6: Ipv4FragmentationProps**

<span id="page-15-0"></span>arpProps [Ipv4ArpProps](#page-14-6) 0..1 aggr Configuration properties for the ARP (Address Resolution

<span id="page-15-12"></span>**Table A.7: Ipv4Props**

autoIpProps [Ipv4AutoIpProps](#page-14-7) 0..1 aggr Configuration options for Auto-IP (automatic private IP

Protocol).

addressing).

reassembly.

<span id="page-15-7"></span>TimeValue 0..1 attr Configuration of the ReachableTime (s) specified in

<span id="page-15-8"></span>TimeValue 0..1 attr Configures the default value (s) for the RetransTimer

<span id="page-15-9"></span>PositiveInteger 0..1 attr Maximum number of default router entries.

5

16 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

0..1 aggr Configuration options for IPv4 packet fragmentation/

[RFC4861 6.3.2. Host Variables].

variable specified in [RFC4861 6.3.2. Host Variables].

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Note* This meta-class specifies the configuration options for the Neighbor Discovery Protocol for IPv6.

*Note* This meta-class specifies the configuration options for IPv4.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

<span id="page-15-1"></span>[Ipv4Fragmentation](#page-15-11)

TimeValue 0..1 attr Specifies the timeout in [s] after which an incomplete

datagram gets discarded.

Algorithms).

*Note* Specifies the configuration options for IPv4 packet fragmentation/reassembly.

Base Software

Advertisements which are received in reaction to a previously transmitted Neighbor Solicitation as well as skipping updates to the Neighbor Cache based on received Neighbor Solicitations. If disabled all Neighbor Advertisements and Solicitations shall be processed as

based on received Router Advertisements.

sent after interface initialization in (s).

reconfigured based on received Router Advertisements.

reconfigured based on received Router Advertisements.

before the first Router Advertisement has been received.

unused entries from the neighbor cache. This feature is a

basic feature of NDP and should be turned on.

when performig Neighbor Unreachability Detection.

Packet Queue according to IETF RFC 4861, section

with a random value between MIN\_RANDOM\_FACTOR and MAX\_RANDOM\_FACTOR in order to prevent multiple nodes from transmitting at exactly the same time.

sent when performing address resolution.

4

<span id="page-16-0"></span>Boolean 0..1 attr If enabled the NDP shall only process Neighbor

TimeValue 0..1 attr Delay before sending the first NUD probe in (s).

<span id="page-16-2"></span>PositiveInteger 0..1 attr Maximum number of entries in the destination cache.

<span id="page-16-3"></span>Boolean 0..1 attr If enabled the default hop limit may be reconfigured

Boolean 0..1 attr Allow dynamic reconfiguration of link MTU via Router

Boolean 0..1 attr If enabled the default Reachable Time value may be

Boolean 0..1 attr If enabled the default Retransmit Timer value may be

TimeValue 0..1 attr Maximum delay before the first Router Solicitation will be

<span id="page-16-9"></span>PositiveInteger 0..1 attr Maximum number of Router Solicitations that will be sent

<span id="page-16-7"></span>PositiveInteger 0..1 attr Maximum random factor used for randomization

<span id="page-16-10"></span>PositiveInteger 0..1 attr Minimum random factor used for randomization

Boolean 0..1 attr Neighbor Unreachability Detection is used to remove

<span id="page-16-12"></span>PositiveInteger 0..1 attr Maximum number of multicast solicitations that will be

<span id="page-16-13"></span>PositiveInteger 0..1 attr Maximum number of unicast solicitations that will be sent

<span id="page-16-14"></span>Boolean 0..1 attr Enables (TRUE) or disables (FALSE) support of a NDP

7.2.2.

PositiveInteger 0..1 attr Maximum number of entries in the on-link prefix list.

5

17 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

Boolean 0..1 attr If enabled the value of ReachableTime will be multiplied

Advertisements.

specified in RFC4861.

*Class* **Ipv6NdpProps**

tcpIpNdp Defensive Processing

<span id="page-16-1"></span>tcpIpNdpDelay FirstProbeTime Value

tcpIpNdp Destination CacheSize

tcpIpNdp DynamicHop LimitEnabled

<span id="page-16-4"></span>tcpIpNdp DynamicMtu Enabled

tcpIpNdp Dynamic ReachableTime Enabled

<span id="page-16-5"></span>tcpIpNdp Dynamic RetransTime Enabled

<span id="page-16-6"></span>tcpIpNdpMax RandomFactor

<span id="page-16-8"></span>tcpIpNdpMaxRtr Solicitation Delay

tcpIpNdpMaxRtr Solicitations

tcpIpNdpMin RandomFactor

<span id="page-16-11"></span>tcpIpNdpNum Multicast Solicitations

tcpIpNdpNum Unicast Solicitations

tcpIpNdpPacket QueueEnabled

<span id="page-16-15"></span>tcpIpNdpPrefix ListSize

<span id="page-16-16"></span>tcpIpNdp Random ReachableTime Enabled

tcpIpNdp Neighbor Unreachability Detection Enabled

Base Software

randomly from [0...MAX\_RTR\_SOLICITATION\_DELAY]. Otherwise the first router solicitation will be sent after exactly MAX\_RTR\_SOLICITATION\_DELAY milliseconds.

unanswered in order to set an autoconfigurated address

Solicitation will be delayed by a random value from

to PREFERRED (usable) state.

[0...MAX\_DAD\_DELAY].

according to RFC4429.

0..1 aggr Configuration properties for IPv6 packet fragmentation/

4

<span id="page-17-3"></span>Boolean 0..1 attr If enabled the first router solicitation will be delayed

TimeValue 0..1 attr Interval between consecutive Router Solicitations in (s).

TimeValue 0..1 attr Sets the maximum value for the address configuration delay (s).

<span id="page-17-5"></span>PositiveInteger 0..1 attr Number of Neighbor Solicitations that have to be

<span id="page-17-7"></span>Boolean 0..1 attr If enabled transmission of the first DAD Neighbor

<span id="page-17-9"></span>**Table A.8: Ipv6NdpProps**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

<span id="page-17-1"></span>dhcpProps [Dhcpv6Props](#page-13-9) 0..1 aggr Configuration properties for DHCPv6.

<span id="page-17-2"></span>ndpProps [Ipv6NdpProps](#page-15-12) 0..1 aggr Configuration properties for the Neighbor Discovery

<span id="page-17-0"></span>**Table A.9: Ipv6Props**

*Note* This meta-class represents the ability to define requirements on a Machine in the context of designing a

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *Fibex*

accessControl AccessControlEnum 0..1 attr This attribute defines how the access restriction to the

5

18 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

*Element*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDesign*

Service Instance is defined.

*Note* This meta-class specifies the configuration options for IPv6.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SystemDesign

*Element*, *UploadablePackageElement*

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=MachineDesigns

*Attribute Type Mult. Kind Note*

Ipv6Fragmentation

Boolean 0..1 attr Enable Optimistic Duplicate Address Detection (DAD)

reassembly.

Protocol for IPv6.

*Class* **Ipv6NdpProps**

tcpIpNdpRndRtr Solicitation DelayEnabled

<span id="page-17-4"></span>tcpIpNdpRtr Solicitation Interval

tcpIpNdpSlaac DadNumberOf Transmissions

tcpIpNdpSlaac

<span id="page-17-6"></span>Retransmission Delay

tcpIpNdpSlaac DelayEnabled

<span id="page-17-8"></span>tcpIpNdpSlaac OptimisticDad Enabled

fragmentation Props

*Class* **Ipv6Props**

*Base ARObject*

*Aggregated by* EthIpProps.ipv6Props

Props

system.

*Class* **MachineDesign**

Dad

Base Software

\* aggr This aggregation defines the network connection of the

\* aggr CommunicationControllers of the Machine that are used for description of 10-Base-T1S topologies

**Tags:** atp.Splitkey=communicationConnector.shortName

**Tags:** atp.Splitkey=communicationController.shortName

slot design is created in the context of the enclosing

**Tags:** atp.Splitkey=cryptoKeySlot.shortName

reset time is valid for the reset of PN requests.

**Tags:** atp.Splitkey=serviceDiscoveryConfig

defined on the machine for individual Communication

echo reply message in case of a ICMP echo reception.

Control Message Protocol) is used. It specifies the default

Time-to-live value of outgoing ICMP packets.

\* aggr Configuration settings for Functional Clusters on the

\* aggr Set of service discovery configuration settings that are

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable

machine design level.

PNC\_PREPARE\_SLEEP.

**Stereotypes:** atpSplitable

Protocol) attributes

TimeValue 0..1 attr Time in seconds the PNC state machine shall wait in

Connectors.

Boolean 0..1 attr This attribute enables or disables transmission of ICMP

machine design.

4

cryptoKeySlot CryptoKeySlotDesign \* aggr This aggregation represents the key slots for which a key

pnResetTimer TimeValue 0..1 attr Specifies the runtime of the reset timer in seconds. This

tcpIpIcmpProps [EthTcpIpIcmpProps](#page-13-10) \* ref Machine specific ICMP (Internet Control Message

<span id="page-18-4"></span>**Table A.10: MachineDesign**

*Note* This meta-class specifies the configuration options for ICMPv4 (Internet Control Message Protocol).

tcpIpIcmpV4Ttl PositiveInteger 0..1 attr This attribute is only relevant in case that ICMP (Internet

**Table A.11: TcpIpIcmpv4Props**

19 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

<span id="page-18-0"></span>tcpIpProps [EthTcpIpProps](#page-14-8) \* ref Machine specific TcpIp Stack attributes.

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

ethIpProps EthIpProps \* ref Machine specific IP attributes.

machine.

*Class* **MachineDesign**

Communication Connector

Communication Controller

<span id="page-18-3"></span>AbstractFunctional ClusterDesign

<span id="page-18-1"></span>ServiceDiscovery Configuration

*Class* **TcpIpIcmpv4Props**

*Aggregated by* [EthTcpIpIcmpProps.](#page-13-10)[icmpV4Props](#page-13-1)

*Attribute Type Mult. Kind Note*

*Base ARObject*

<span id="page-18-2"></span>tcpIpIcmp V4EchoReply Enabled

communication Connector

communication Controller

functional ClusterDesign

pncPrepare SleepTimer

service Discovery Config

Base Software

transmitted in case that the incoming ICMPv6 Echo Request (Pings) fits the MTU of the respective interface, i.e. can be transmitted without IPv6 fragmentation.

echo reply message in case of a ICMP echo reception.

be sent if a received packet has been dropped due to unknown options or headers that are found in the packet.

congestion avoidance algorithm according to IETF RFC

(after this node has initiated connection termination), i.e. maximum time waiting in FINWAIT-2 for a connection

Probes according to IETF RFC 1122 chapter 4.2.3.6.

Destination Unreachable Messages.

*Class* **TcpIpIcmpv6Props**

*Aggregated by* [EthTcpIpIcmpProps.](#page-13-10)[icmpV6Props](#page-13-2)

*Attribute Type Mult. Kind Note*

*Base ARObject*

tcpIpIcmp V6EchoReply Avoid Fragmentation

<span id="page-19-6"></span>tcpIpIcmp V6EchoReply Enabled

tcpIpIcmp V6HopLimit

tcpIpIcmp V6Msg Destination Unreachable Enabled

<span id="page-19-9"></span><span id="page-19-8"></span>tcpIpIcmp V6Msg Parameter Problem Enabled

*Class* **TcpProps**

*Base ARObject*

tcpCongestion Avoidance Enabled

<span id="page-19-0"></span>tcpDelayedAck Timeout

tcpFast Recovery Enabled

tcpFast Retransmit Enabled

tcpFin Wait2Timeout

<span id="page-19-2"></span>tcpKeepAlive Enabled

<span id="page-19-3"></span>tcpKeepAlive Interval

tcpKeepAlive ProbesMax

*Aggregated by* [EthTcpIpProps.](#page-14-8)[tcpProps](#page-14-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology

*Note* This meta-class specifies the configuration options for ICMPv6 (Internet Control Message Protocol).

<span id="page-19-10"></span>Boolean 0..1 attr This attribute defines whether the echo reply is only

<span id="page-19-5"></span>Boolean 0..1 attr This attribute enables or disables transmission of ICMP

<span id="page-19-7"></span>PositiveInteger 0..1 attr Default Hop-Limit value of outgoing ICMPv6 packets.

Boolean 0..1 attr This attribute Enables/Disables the transmission of

Boolean 0..1 attr If enabled an ICMPv6 parameter problem message will

Boolean 0..1 attr Enables (TRUE) or disables (FALSE) support of TCP

5681.

TimeValue 0..1 attr The maximal time an acknowledgement is delayed for

Boolean 0..1 attr Enables (TRUE) or disables (FALSE) support of TCP Fast

Boolean 0..1 attr Enables (TRUE) or disables (FALSE) support of TCP Fast

<span id="page-19-1"></span>TimeValue 0..1 attr Timeout in [s] to receive a FIN from the remote node

Boolean 0..1 attr Enables (TRUE) or disables (FALSE) TCP Keep Alive

TimeValue 0..1 attr Specifies the interval in seconds between subsequent

<span id="page-19-4"></span>PositiveInteger 0..1 attr Maximum number of times that a TCP Keep Alive is

5

20 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

keepalive probes.

transmission in seconds.

Recovery according to IETF RFC 5681.

Retransmission according to IETF RFC 5681.

termination request from the remote TCP.

retransmitted before the connection is closed.

<span id="page-19-11"></span>**Table A.12: TcpIpIcmpv6Props**

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology *Note* This meta-class specifies the configuration options for TCP (Transmission Control Protocol).

Base Software

(simple ACKs are not considered data) and the first

retransmitted before the TCP connection is closed. This parameter is only valid if tcpRetransmissionTimeout is configured. Note: This parameter also applies for FIN

algorithm according to IETF RFC 1122 (chapter 4.2.3.4 When to Send Data). If enabled the Nagle's algorithm is activated per default for all TCP sockets, but can be deactivated per Socket (with the attribute TcpTp.nagle

is sent again. If the timeout is disabled, no TCP segments

slow start algorithm according to IETF RFC 5681.

connection establishment, i.e. maximum time waiting in SYN-RECEIVED for a confirming connection request acknowledgement after having both received and sent a

4

<span id="page-20-1"></span>tcpMaxRtx PositiveInteger 0..1 attr Maximum number of times that a TCP segment is

tcpSynMaxRtx PositiveInteger 0..1 attr Maximum number of times that a TCP SYN is

<span id="page-20-7"></span>tcpTtl PositiveInteger 0..1 attr Default Time-to-live value of outgoing TCP packets.

<span id="page-20-8"></span>udpTtl PositiveInteger 0..1 attr Default Time-to-live value of outgoing UDP packets.

**Table A.14: UdpProps**

21 of 21 Document ID 1120: AUTOSAR\_AP\_TR\_DemandsConstraintsBaseSW

*Package* M2::AUTOSARTemplates::SystemTemplate::Fibex::Fibex4Ethernet::EthernetTopology *Note* This meta-class specifies the configuration options for UDP (User Datagram Protocol).

<span id="page-20-9"></span>**Table A.13: TcpProps**

<span id="page-20-3"></span>tcpMsl TimeValue 0..1 attr Maximum segment lifetime in [s].

TimeValue 0..1 attr Specifies the time in [s] between the last data packet sent

keepalive probe.

retransmissions.

Boolean 0..1 attr Enables (TRUE) or disables (FALSE) support of Nagle's

Algorithm).

TimeValue 0..1 attr Timeout in [s] before an unacknowledged TCP segment

<span id="page-20-2"></span>Boolean 0..1 attr Enables (TRUE) or disables (FALSE) support of TCP

TimeValue 0..1 attr Timeout in [s] to complete a remotely initiated TCP

retransmitted.

connection request.

shall be retransmitted.

<span id="page-20-5"></span>PositiveInteger 0..1 attr Default value of maximum receive window in bytes.

*Class* **TcpProps**

<span id="page-20-0"></span>tcpKeepAlive Time

<span id="page-20-4"></span>tcpNagle Enabled

tcpReceive WindowMax

<span id="page-20-6"></span>Retransmission Timeout

tcpSynReceived Timeout

*Class* **UdpProps**

*Base ARObject*

*Aggregated by* [EthTcpIpProps.](#page-14-8)[udpProps](#page-14-1)

*Attribute Type Mult. Kind Note*

tcpSlowStart Enabled

tcp

Base Software