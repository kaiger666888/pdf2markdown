Clarifications and corrections of

Improvements for robustness

Support for transmission of

fragmented IPv4/IPv6 frames Clarifications and corrections of

Introduction of IPv6 for in-vehicle

Control/Configuration, Semi-Static

requirements and sequence charts

TcpIp generic upper layer support

Clarifications and corrections of

Clarifications and corrections of

 Added control functions for ARP Clarifications and corrections of

Removed chapter(s) on change

 Introduction of diagnostic features Clarifications and corrections of

requirements Editorial changes

requirements Editorial changes

requirements Editorial changes

communication Support for Switch

Auto-Configuration

(CDD)

requirements Editorial changes

requirements Editorial changes

documentation

1 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of TCP/IP Stack

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 617

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**Document Change History**

Initial Release

**Date Release Changed by Change Description**

Administration

2013-03-15 4.1.1 AUTOSAR

3 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

10.2.19 TcpIpIcmpConfig [.............................................................................](#page-107-0) 108 10.2.20 [TcpIpIcmpMsgHandler.....................................................................](#page-108-0) 109 10.2.21 TcpIpIpFragmentationConfig [...........................................................](#page-109-0) 110 10.2.22 [TcpIpIpV6Config..............................................................................](#page-112-0) 113 10.2.23 [TcpIpDhcpV6Config.........................................................................](#page-114-0) 115 10.2.24 TcpIpIcmpV6Config [.........................................................................](#page-116-0) 117 10.2.25 TcpIpIcmpV6MsgHandler [................................................................](#page-118-0) 119 10.2.26 [TcpIpIpV6ConfigExtHeaderFilter.....................................................](#page-119-0) 120 10.2.27 [TcpIpIpV6FragmentationConfig.......................................................](#page-120-0) 121 10.2.28 [TcpIpNdpConfig...............................................................................](#page-124-0) 125 10.2.29 [TcpIpNdpArNudConfig.....................................................................](#page-127-0) 128 10.2.30 [TcpIpNdpPrefixRouterDiscoveryConfig](#page-131-0) ........................................... 132 10.2.31 TcpIpNdpPrefixList [..........................................................................](#page-135-0) 136 10.2.32 TcpIpNdpPrefixListEntry [..................................................................](#page-135-1) 136 10.2.33 [TcpIpNdpSlaacConfig......................................................................](#page-137-0) 138 10.2.34 TcpIpLocalAddr [...............................................................................](#page-140-0) 141 10.2.35 TcpIpAddrAssignment [.....................................................................](#page-141-0) 142 10.2.36 TcpIpStaticIpAddressConfig [............................................................](#page-143-0) 144 10.2.37 TcpIpNvmBlock [...............................................................................](#page-145-0) 146 10.2.38 [TcpIpPhysAddrConfig......................................................................](#page-145-1) 146 10.2.39 [TcpIpPhysAddrChgHandler.............................................................](#page-146-0) 147 10.2.40 [TcpIpSocketOwnerConfig................................................................](#page-148-0) 149 10.2.41 TcpIpSocketOwner [..........................................................................](#page-148-1) 149 10.2.42 TcpIpTcpConfig [...............................................................................](#page-153-0) 154 10.2.43 [TcpIpTcpConfigOptionFilter.............................................................](#page-158-0) 159 10.2.44 [TcpIpUdpConfig...............................................................................](#page-159-0) 160 10.3 [Published Information.............................................................................](#page-159-1) 160

6 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

7 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**Figure 1: Extended AUTOSAR Communication Stack.**

<span id="page-6-0"></span>**1 Introduction and functional overview**

Protocol data.

Ethernet Interface (EthIf) modules.

The AUTOSAR TCP/IP module offers functionality to send and receive Internet

The TCP/IP Stack (TCPIP) is located between the Socket Adaptor (SoAd) and the

8 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

DHCP Dynamic Host Configuration Protocol

IANA Internet Assigned Numbers Authority ICMP Internet Control Message Protocol

IETF Internet Engineering Task Force

TCP Transmission Control Protocol

IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 MTU Maximum Transmission Unit NDP Neighbor Discovery Protocol

DHCPv4 Dynamic Host Configuration Protocol for Internet Protocol Version 4 DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol Version 6

ICMPv4 Internet Control Message Protocol for Internet Protocol Version 4 ICMPv6 Internet Control Message Protocol for Internet Protocol Version 6

TCP/IP A family of communication protocols used in computer networks

ARP Address Resolution Protocol DAD Duplicate Address Detection DEM Diagnostic Event Manager DET Default Error Tracer

ECU Electronic Control Unit EthIf Ethernet Interface EthSM Ethernet State Manager HTTP HyperText Transfer Protocol

IP Internet Protocol

SoAd Socket Adaptor

TP Transport Protocol UDP User Datagram Protocol

*Abbreviation / Acronym:*

9 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

[2] AUTOSAR Basis Software Mode Manager [AUTOSAR\\_SWS\\_BSWModeManager.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/01_Standard/AUTOSAR_SWS_BSWModeManager.pdf)

[AUTOSAR\\_EXP\\_LayeredSoftwareArchitecture.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/02_Auxiliary/AUTOSAR_EXP_LayeredSoftwareArchitecture.pdf)

[6] AUTOSAR General Specification for Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

[3] AUTOSAR Socket Adaptor

[5] AUTOSAR SRS Ethernet [AUTOSAR\\_SRS\\_Ethernet.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/02_Auxiliary/AUTOSAR_SRS_Ethernet.pdf)

[AUTOSAR\\_SWS\\_SocketAdaptor.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/01_Standard/AUTOSAR_SWS_SocketAdaptor.pdf)

[4] AUTOSAR SRS BSW General [AUTOSAR\\_SRS\\_BSWGeneral.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/01_Standard/AUTOSAR_SRS_BSWGeneral.pdf)

AUTOSAR\_SWS\_BSWGeneral.pdf

[8] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<http://tools.ietf.org/html/rfc3927>

<http://tools.ietf.org/html/rfc1122>

<http://tools.ietf.org/html/rfc826>

<http://tools.ietf.org/html/rfc894>

<http://tools.ietf.org/html/rfc791>

[9] IETF RFC 3927

[10] IETF RFC 1122

[11] IETF RFC 826

[12] IETF RFC 894

[13] IETF RFC 791

[7] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

10 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[14] IETF RFC 815

[15] IETF RFC 4632

[16] IETF RFC 1112

[17] IETF RFC 792

[18] IETF RFC 1191

[19] IETF RFC 2131

[20] IETF RFC 768

[21] IETF RFC 793

[22] IETF RFC 813

[23] IETF RFC 896

[24] IETF RFC 5681

[25] IETF RFC 2460

[26] IETF RFC 4291

[27] IETF RFC 2464

[28] IETF RFC 6724

[29] IETF RFC 5722

[30] IETF RFC 5095

<http://tools.ietf.org/html/rfc815>

<http://tools.ietf.org/html/rfc4632>

<http://tools.ietf.org/html/rfc1112>

<http://tools.ietf.org/html/rfc792>

<http://tools.ietf.org/html/rfc1191>

<http://tools.ietf.org/html/rfc2131>

<http://tools.ietf.org/html/rfc768>

<http://tools.ietf.org/html/rfc793>

<http://tools.ietf.org/html/rfc813>

<http://tools.ietf.org/html/rfc896>

<http://tools.ietf.org/html/rfc5681>

<http://tools.ietf.org/html/rfc2460>

http://tools.ietf.org/html/rfc4291

http://tools.ietf.org/html/rfc2464

http://tools.ietf.org/html/rfc6724

http://tools.ietf.org/html/rfc5722

http://tools.ietf.org/html/rfc5095

11 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[31] IETF RFC 4862

[32] IETF RFC 1981

[33] IETF RFC 4429

[34] IETF RFC 4443

[35] IETF RFC 4861

[36] IETF RFC 3315

[37] IETF RFC 4702

[38] IETF RFC 4704

[39] IETF RFC 6582

[40] IETF RFC 2132

[41] IETF RFC 5942

[42] IETF RFC 6437

[43] IETF RFC 2474

http://tools.ietf.org/html/rfc4862

http://tools.ietf.org/html/rfc1981

http://tools.ietf.org/html/rfc4429

http://tools.ietf.org/html/rfc4443

http://tools.ietf.org/html/rfc4861

http://tools.ietf.org/html/rfc3315

http://tools.ietf.org/html/rfc4702

http://tools.ietf.org/html/rfc4704

http://tools.ietf.org/html/rfc6582

<http://tools.ietf.org/html/rfc2132>

<https://tools.ietf.org/html/rfc5942>

https://tools.ietf.org/html/rfc6437

https://tools.ietf.org/html/rfc2474

12 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-11-0"></span>**4 Constraints and assumptions**

responsible for managing the used port numbers.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementer's responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

Although a CDD interface is specified, allowing additional upper layer modules, a fanout of one socket to multiple upper layer modules is not intended to be supported.

This specification does not prescribe a certain physical layer or data rate.

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions.

13 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-3"></span>EthSM about communication mode changes.

<span id="page-12-2"></span>The Ethernet Interface is the lower layer module of the TcpIp module.

The Socket Adaptor is the upper layer module of the TcpIp module.

The Ethernet State Manager controls the communication mode of the TcpIp module by requesting communication modes from the TcpIp module. TcpIp notifies the

<span id="page-12-1"></span>**5.1 EthIf**

**5.2 EthSM**

**5.3 Socket Adaptor**

ComStack\_Types.h

includes

Std\_Types.h

TcpIp.h includes

includes

Det.h

includes

14 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

This chapter shall contain the h –files especially the h-files which are necessary for

configuration. The configuration c-file shall have a naming convention

SchM\_Com.h

includes

<span id="page-13-0"></span>**5.4 File structure**

<span id="page-13-1"></span>**5.4.1 Code file structure**

<span id="page-13-2"></span>**5.4.2 Header file structure**

SoAd\_Cbk.h

TcpIp\_Cfg.h

EthSM\_Cbk.h

SoAd.h

<span id="page-13-3"></span>**5.5 Version check**

includes

includes Com.c

includes

includes

TcpIp.c

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

MemMap.h

includes

TcpIp\_Cfg.h.

15 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

SRS\_Eth\_00088 DHCP Server SWS\_TCPIP\_00058, SWS\_TCPIP\_00200

<span id="page-14-0"></span>**6 Requirements traceability**

Software Modules shall check passed API parameters for validity

implemented according to

requirement specified in IETF RFC 1122 shall be

address assignment

to read any received

to fill DHCP field

IETF RFC 792

implemented

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00452 Classification of runtime errors

SRS\_Eth\_00019 TCP and UDP related

SRS\_Eth\_00045 TCPIP automatic IP

SRS\_Eth\_00065 An API shall be available

SRS\_Eth\_00066 An API shall be available

SRS\_Eth\_00087 Semi-Static Auto-

SRS\_Eth\_00090 The Neighbor Discovery

SRS\_Eth\_00091 The Optimistic Duplicate

SRS\_Eth\_00092 The IPv6 Addressing

SRS\_Eth\_00097 The Path MTU Discovery

DHCP field

Configuration

Protocol shall be

IETF RFC 4861

for IPv6 shall be

IETF RFC 4429

IETF RFC 4291

for IPv6 shall be

Architecture shall be implemented according to

implemented according to

Address Detection (DAD)

implemented according to

implemented according to

SRS\_Eth\_00016 ICMPv4 shall be

**Requirement Description Satisfied by**

SWS\_TCPIP\_00147

SWS\_TCPIP\_00254

SWS\_TCPIP\_00282, SWS\_TCPIP\_00283

SWS\_TCPIP\_00277, SWS\_TCPIP\_00297

SWS\_TCPIP\_00279, SWS\_TCPIP\_00280

SWS\_TCPIP\_00020, SWS\_TCPIP\_00190, SWS\_TCPIP\_00243, SWS\_TCPIP\_00244, SWS\_TCPIP\_00245, SWS\_TCPIP\_00246, SWS\_TCPIP\_00247, SWS\_TCPIP\_00248, SWS\_TCPIP\_00249, SWS\_TCPIP\_00250, SWS\_TCPIP\_00251, SWS\_TCPIP\_00252

SWS\_TCPIP\_00040, SWS\_TCPIP\_00189, SWS\_TCPIP\_00233, SWS\_TCPIP\_00234, SWS\_TCPIP\_00235, SWS\_TCPIP\_00236, SWS\_TCPIP\_00237, SWS\_TCPIP\_00238, SWS\_TCPIP\_00239, SWS\_TCPIP\_00240, SWS\_TCPIP\_00241, SWS\_TCPIP\_00242

SWS\_TCPIP\_00058, SWS\_TCPIP\_00201, SWS\_TCPIP\_00216, SWS\_TCPIP\_00217, SWS\_TCPIP\_00218, SWS\_TCPIP\_00219

SWS\_TCPIP\_00164, SWS\_TCPIP\_00263, SWS\_TCPIP\_00264, SWS\_TCPIP\_00281

SWS\_TCPIP\_00282, SWS\_TCPIP\_00283

SWS\_TCPIP\_00162, SWS\_TCPIP\_00269

SWS\_TCPIP\_00267, SWS\_TCPIP\_00268

SWS\_TCPIP\_00278, SWS\_TCPIP\_00298

SWS\_TCPIP\_00018, SWS\_TCPIP\_00220, SWS\_TCPIP\_00221, SWS\_TCPIP\_00222, SWS\_TCPIP\_00223, SWS\_TCPIP\_00224, SWS\_TCPIP\_00225, SWS\_TCPIP\_00226, SWS\_TCPIP\_00227, SWS\_TCPIP\_00228,

SWS\_TCPIP\_00260, SWS\_TCPIP\_00261, SWS\_TCPIP\_00262, SWS\_TCPIP\_00266

SWS\_TCPIP\_00255, SWS\_TCPIP\_00256, SWS\_TCPIP\_00257, SWS\_TCPIP\_00258,

SWS\_TCPIP\_00284, SWS\_TCPIP\_00285, SWS\_TCPIP\_00286, SWS\_TCPIP\_00287, SWS\_TCPIP\_00288, SWS\_TCPIP\_00289, SWS\_TCPIP\_00290, SWS\_TCPIP\_00291, SWS\_TCPIP\_00292, SWS\_TCPIP\_00293, SWS\_TCPIP\_00294, SWS\_TCPIP\_00295,

SWS\_TCPIP\_00229

SWS\_TCPIP\_00063

SWS\_TCPIP\_00265

SWS\_TCPIP\_00259

SWS\_TCPIP\_00296

16 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

IETF RFC 1981

IETF RFC 4443

generic upper layers

implemented according to

Nagle algorithm according

Links and Subnet Prefixes shall be considered according to IETF RFC

communication patterns

access to measurement

counter values

modules shall report relevant runtime errors from the used protocols

to IETF RFC 896

SRS\_Eth\_00098 ICMPv6 shall be

SRS\_Eth\_00103 TcpIp shall support

SRS\_Eth\_00109 TCP shall support the

SRS\_Eth\_00110 The Relationship between

5942

unexpected

SRS\_Eth\_00111 Robustness against

SRS\_Eth\_00112 Ethernet-related BSW

SRS\_Eth\_00129 The TCPIP shall support

KSF

17 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**Figure 2: TCP/IP Architecture Overview**

<span id="page-16-3"></span>[SWS\_TCPIP\_00052]⌈ The TCP/IP stack shall consist of sub modules implementing specific functionalities defined in the subchapters below. ⌋ ()

The TcpIp module supports a variety of different use case, not all of them are

Scalability Class 3: IPv4 and IPv6 (Dual Stack) – In-Vehicle and Diagnostic

The following protocols shall be available in the respective Scalability Class:

Scalability Class 1: IPv4 – In-Vehicle and Diagnostic Communication Scalability Class 2: IPv6 – In-Vehicle and Diagnostic Communication

be grouped according to the following scalability classes:

required by each user. In order to achieve a scalable TcpIp Stack the protocols shall

<span id="page-16-0"></span>**7 Functional specification**

<span id="page-16-1"></span>**7.1 System Scalability**

Communication

<span id="page-16-2"></span>**7.1.1 Background & Rationale**

[Figure 2](#page-16-3) provides an architecture overview of the AUTOSAR TCP/IP stack. The TCP/IP stack consists of the sub modules within the red box. Furthermore the interaction with other AUTOSAR modules (beside Dem and Det) is shown.

18 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00148]⌈ The TcpIp module for IPv4 – In-Vehicle and Diagnostic Communication (Scalability class 1) shall support the features listed in [Figure 3:](#page-17-1) 

Feature

**IPv4-Global Communication Feature Group**:

**IPv6-Global Communication Feature Group:**

Path MTU Discovery

 Path MTU Discovery IPv6 Anycasts Addresses NDP Redirect Messages

**Special Features Group:**

<span id="page-17-0"></span>DHCP Server

**7.1.2 Requirements**

*The following features are available for Scalability Classes 1 and 3.*

*The following features are available for Scalability Classes 2 and 3.*

*The following features are available for Scalability Classes 1, 2 and 3.*

[TcpIp Scalability Classes,](#page-17-1) column Scalability Class 1.⌋ ()

Scalability

IPv4 ARP ICMPv4 DHCPv4 Auto-IP UDP TCP IPv6 NDP ICMPv6 DHCPv6

**Figure 3: TcpIp Scalability Classes**

<span id="page-17-1"></span>In addition to the scalability classes, the following Feature Groups allow a more finegrained selection of optional features to address the specific needs of certain ECUs.

Class 1

Scalability

Class 2

Scalability

Class 3

19 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00149]⌈ The TcpIp module for IPv6 – In-Vehicle and Diagnostic Communication (Scalability class 2) shall support the features listed in [Figure 3:](#page-17-1) 

[SWS\_TCPIP\_00150]⌈ The TcpIp module for IPv4 and IPv6 (Dual Stack) – In-

listed in [Figure 3: TcpIp Scalability Classes,](#page-17-1) column Scalability Class 3.⌋ ()

underlying physical network interface, is an unreliable, best-effort, and

Vehicle and Diagnostic Communication (Scalability class 3) shall support the features

The Internet Protocol (IP) is the main protocol of the TCP/IP stack and is responsible for delivering datagrams from a source host identified by the source address to one or multiple destination hosts identified by the destination address. IP hides the

[SWS\_TCPIP\_00053]⌈ The TcpIp shall implement the Internet Protocol as defined

[SWS\_TCPIP\_00095]⌈ The TcpIp shall encapsulate IP packets in Ethernet frames

[SWS\_TCPIP\_00096]⌈ The TcpIp shall support the identification of the network an IP address belongs to, by using a network mask (prefix) in addition to the IP address

requirements specified by IETF RFC 1122, section 3.2.1.1 (Version number), 3.2.1.2

[SWS\_TCPIP\_00097]⌈ The TcpIp shall be able to transmit IP datagrams to a group of hosts identified by a single IP destination address (multicast address) according to

[SWS\_TCPIP\_00098]⌈ The TcpIp shall be able to receive multicast IP datagrams identified by a single IP destination address (multicast address) according to IETF

[SWS\_TCPIP\_00054]⌈ The TcpIp shall be able to reassemble incoming datagrams

RFC 1112, section 4 and 7.2 (excluding the requirement for IGMP).⌋ ()

that are fragmented according to IETF RFC 815 (IP Datagram Reassembly

[SWS\_TCPIP\_00102]⌈ The TcpIp shall fulfill the Internet Protocol related

(Checksum), 3.2.1.3 (Addressing), 3.2.1.7 (TTL), and 3.3.2 (Reassembly).⌋ ()

[TcpIp Scalability Classes,](#page-17-1) column Scalability Class 2.⌋ ()

<span id="page-18-0"></span>**7.2 Internet Protocol Version 4**

connectionless packet delivery protocol.

in IETF RFC 791 (Internet Protocol of version 4).⌋ ()

according to IETF RFC 4632, section 3.1.⌋ ()

IETF RFC 1112, section 4, 6.2, and 6.4.⌋ ()

Algorithms).⌋ ()

<span id="page-18-1"></span>**7.2.1 Internet Protocol (IPv4)**

according to IETF RFC 894.⌋ ()

20 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00059]⌈ The TcpIp shall support the transmission and reception of Internet Control Message Protocol (ICMPv4) messages as defined in IETF RFC 792

[SWS\_TCPIP\_00231]⌈ The TcpIp shall fragment oversized IPv4 frames before transmission according to the description in IETF 791 Section Fragmentation and

[SWS\_TCPIP\_00055]⌈ The TcpIp shall discover the maximum transmission unit

[SWS\_TCPIP\_00056]⌈ The TcpIp shall implement the Address Resolution Protocol

[SWS\_TCPIP\_00090]⌈ The TcpIp shall limit the number of ARP table (address resolution cache) entries to the number specified by the configuration parameter

[SWS\_TCPIP\_00091]⌈ The TcpIp shall remove entries of the ARP table if they are

[SWS\_TCPIP\_00092]⌈ The TcpIp shall use the information from each received IP

[SWS\_TCPIP\_00142]⌈ The TcpIp shall call <Up\_PhysAddrTableChg>() directly

(a) If TcpIp adds a new entry or updates an existing one, the parameter valid shall be set to TRUE and the parameters IpAddrPtr and PhysAddrPtr shall be set

(b) In case TcpIp removes an entry, valid shall be set to FALSE and the parameters IpAddrPtr and PhysAddrPtr shall be set according to the removed entry.⌋ ()

[SWS\_TCPIP\_00093]⌈ On assignment of a new IP address the TcpIp shall send a configurable number (TcpIpArpNumGratuitousARPonStartup) of gratuitous ARP

[SWS\_TCPIP\_00057]⌈ The TcpIp shall support the dynamic configuration of IPv4 Link Local addresses as defined in IETF RFC 3927 (Dynamic Configuration of IPv4

not used for the timeout specified by the configuration parameter

packet to update the ARP table in addition to received ARP packets.⌋ ()

<span id="page-19-1"></span>replies according to IETF RFC 2002, section 4.6, second indent.⌋ ()

**7.2.4 Internet Control Message Protocol (ICMPv4)**

(Internet Control Message Protocol in version 4).⌋ ()

**7.2.3 Dynamic Configuration of IPv4 Link-Local Addresses (Auto-IP)**

<span id="page-19-0"></span>(MTU) for a path as defined in IETF RFC 1191 (Path MTU Discovery).⌋ ()

**7.2.2 Address Resolution Protocol (ARP)**

(ARP) as defined in IETF RFC 826.⌋ ()

TcpIpArpTableSizeMax.⌋ ()

TcpIpArpTableEntryTimeout.⌋ ()

after each ARP table change:

<span id="page-19-2"></span>Link-Local Addresses).⌋ ()

according to the new or updated entry.

Reassembly.⌋ ()

21 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00277]⌈ The TcpIp shall only reply to ICMPv4 Echo Request Messages if they are valid and TcpIpIcmpEchoReplyEnabled is set to TRUE.⌋

handled by the TcpIp directly.⌋ (SRS\_Eth\_00016)

**7.3 Internet Protocol Version 6**

in light of this security concern.⌋ ()

Autoconfiguration).⌋ ()

**7.3.1 Internet Protocol (IPv6)**

<span id="page-20-1"></span>⌋ ()

<span id="page-20-0"></span><Up>\_IcmpMsgHandler() is not called for this message.

(Transmission of IPv6 Packets over Ethernet Networks).⌋ ()

*Note:* For example, if the TcpIp replies to an ICMP echo request

[SWS\_TCPIP\_00297]⌈ If a TcpIpIcmpMsgHandler is configured, the TcpIp shall call the respective <Up>\_IcmpMsgHandler() if an ICMPv4 message is received and not

[SWS\_TCPIP\_00153]⌈ The TcpIp shall support the frame format for transmission of IPv6 packets and the method of forming IPv6 link-local addresses and statelessly autoconfigured addresses on Ethernet networks as defined in IETF RFC 2464

[SWS\_TCPIP\_00156]⌈ The TcpIp shall support the IETF RFC 5095 (Deprecation of

[SWS\_TCPIP\_00157]⌈ The TcpIp shall support the section 5.1. Node Configuration

[SWS\_TCPIP\_00158]⌈ The TcpIp shall support the Path MTU Discovery for IPv6 as defined in IETF RFC 1981 (Path MTU Discovery for IP version 6). If the max. MTU is

[SWS\_TCPIP\_00159]⌈ The TcpIp shall support the Duplicate Address Detection as defined in IETF RFC 4429 (Optimistic Duplicate Address Detection (DAD) for IPv6).

Variables, section 5.3. Creation of Link-Local Addresses, section 5.4, Duplicate Address Detection, section 5.5 Creation of Global Addresses and section 5.6 Configuration Consistency of the IETF RFC 4862 (IPv6 Stateless Address

used, the Path MTU Discovery shall not try to increase the value.⌋ ()

[SWS\_TCPIP\_00154]⌈ The TcpIp shall support the source address selection algorithm as defined in IETF RFC 6724 (Default Address Selection for Internet Protocol Version 6 (IPv6)). Only section 5 Source Address Selection shall be

Type 0 Routing Headers in IPv6). The functionality provided by IPv6's Type 0 Routing Header can be exploited in order to achieve traffic amplification over a remote path for the purposes of generating denial-of-service traffic. This document updates the IPv6 specification to deprecate the use of IPv6 Type 0 Routing Headers,

(SRS\_Eth\_00016)

supported.⌋ ()

22 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00164]⌈ The TcpIp shall support the Neighbor Discovery protocol for

IP Version 6 as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6

[SWS\_TCPIP\_00160]⌈ The TcpIp shall support the basic IPv6 header and the initially defined IPv6 extension headers and options as defined in IETF RFC 2460

[SWS\_TCPIP\_00161]⌈ The TcpIp shall support the reception and reassembly of fragmented IPv6 frames according to IETF 2460 Section 4.5 Fragment Header.⌋ ()

[SWS\_TCPIP\_00155]⌈ The TcpIp shall support the section 4, first paragraph of the IETF RFC 5722 (Handling of Overlapping IPv6 Fragments). The IETF RFC 5722 demonstrates the security issues associated with allowing overlapping fragments and updates the IPv6 specification to explicitly forbid overlapping fragments (transmission

[SWS\_TCPIP\_00232]⌈ The TcpIp shall fragment oversized IPv6 frames before

[SWS\_TCPIP\_00162]⌈ The TcpIp shall support the section 2, IPv6 Addressing of IETF RFC 4291 (IP Version 6 Addressing Architecture) excluding Section 2.6.

Anycast Addresses. Section 2.8 A Node's Required Addresses shall be limited to the

[SWS\_TCPIP\_00269]⌈ The TcpIp shall support the Section 2.6. Anycast Addresses

<span id="page-21-0"></span>of IETF RFC 4291 (IP Version 6 Addressing Architecture).⌋ (SRS\_Eth\_00092)

[SWS\_TCPIP\_00163]⌈ The TcpIp shall support the Internet Control Message

[SWS\_TCPIP\_00278]⌈ The TcpIp shall only reply to ICMPv6 Echo Request Messages if they are valid and TcpIpIcmpV6EchoReplyEnabled is set to TRUE.⌋

(ICMPv6) for the Internet Protocol Version 6 (IPv6) Specification).⌋ ()

*Note:* For example, if the TcpIp replies to an ICMPv6 echo request

Protocol Version 6 as defined in IETF RFC 4443 (Internet Control Message Protocol

[SWS\_TCPIP\_00298]⌈ If a TcpIpIcmpV6MsgHandler is configured, the TcpIp shall call the respective <Up>\_IcmpMsgHandler() if an ICMPv6 message is received and

transmission according to IETF 2460 Section 4.5 Fragment Header.⌋ ()

(Internet Protocol, Version 6 (IPv6) Specification).⌋ ()

node requirements for host only.⌋ (SRS\_Eth\_00092)

**7.3.2 Internet Control Message Protocol (ICMPv6)**

not handled by the TcpIp directly.⌋ (SRS\_Eth\_00098)

<span id="page-21-1"></span><Up>\_IcmpMsgHandler() is not called for this message.

**7.3.3 Neighbor Discovery Protocol (NDP)**

and reception).⌋ ()

(SRS\_Eth\_00098)

23 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

(IPv6)) except the sections 4.5 Redirect Message Format, 6.2. Router Specification, 7.2.8. Proxy Neighbor Advertisements and 8. Redirect Function.⌋ (SRS\_Eth\_00090)

[SWS\_TCPIP\_00281]⌈ The TcpIp shall support the handling of redirect messages as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6)) Section

[SWS\_TCPIP\_00261]⌈ If TcpIpNdpDefensiveProcessing is set to TRUE, the NDP shall silently discard all received Neighbor Advertisements that have not been requested by a previously transmitted Neighbor Solicitation. ⌋ *(SRS\_Eth\_00111)*

[SWS\_TCPIP\_00262]⌈ If TcpIpNdpDefensiveProcessing is set to TRUE, the NDP shall skip the update of the Neighbor Cache upon processing received Neighbor

[SWS\_TCPIP\_00263]⌈ The TcpIp shall limit the number of neighbor cache entries

TcpIpNdpMaxNeighborCacheSize ([**[ECUC\\_TcpIp\\_00129 :](#page-128-0)** ])⌋ *(SRS\_Eth\_00090)*

[SWS\_TCPIP\_00264]⌈ In case the neighbor cache is full and a new entry shall be

[SWS\_TCPIP\_00265]⌈ The TcpIp shall adhere to the rules defined in IETF RFC 5942 - Section 4 "Host Rules" and shall use the updated definition of "on-link"

[SWS\_TCPIP\_00165]⌈ If a packet shall be transmitted to a remote host and the link

layer address does not exist in the Neighbor Cache, the TcpIp shall queue this packet according to IETF RFC 4861, section 7.2.2. Sending Neighbor Solicitations, 5th paragraph and transmit the packet when the address has been resolved.⌋ ()

[SWS\_TCPIP\_00099]⌈ The TcpIp shall maintain a table of local IP addresses, which can be assigned to an EthIf controller during runtime according to the configuration container TcpIpLocalAddr (including its subcontainers).⌋ ()

Note: Each entry of the local IP address table is uniquely identified by the

added, the TcpIp shall drop the oldest entry to be able to add the new entry⌋

according to IETF RFC 5942 - Section 6 "Updates to RFC 4861".⌋

8.3. Host Specification.⌋ (SRS\_Eth\_00090)

to the number specified by the configuration parameter

Solicitations.⌋ *(SRS\_Eth\_00111)*

*(SRS\_Eth\_00090)*

*(SRS\_Eth\_00110)*

<span id="page-22-0"></span>**7.4 IP Based Protocols**

<span id="page-22-1"></span>**7.4.1 Local Address Table**

configuration parameter TcpIpAddrId.

24 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00063]⌈ The TcpIp shall implement the Nagle Algorithm as defined in IETF RFC 896 (Congestion Control in IP/TCP Internetworks).⌋ *(SRS\_Eth\_00109)*

[SWS\_TCPIP\_00100]⌈ In case no TcpIpStaticAddressConfig is provided, the TcpIp

[SWS\_TCPIP\_00219]⌈ If a TcpIpAddrAssignment configured with TCPIP\_STORE is started, TcpIp shall check the NvMBlock (*see* **[ECUC\\_TcpIp\\_00184 :](#page-145-2)** ) for a valid IP address. If a valid address is present, TcpIp shall assign this address as if it was a static address. If no valid address is present, TcpIp shall start the respective IP address assignment method related to the TcpIpAddrAssignment. Once the procedure is complete, TcpIp shall store the new address in the NvMBlock.⌋

[SWS\_TCPIP\_00130]⌈ The Local IP address used for a socket is specified via

[SWS\_TCPIP\_00060]⌈ The TcpIp shall implement the User Datagram Protocol

specified by IETF RFC 1122, section 4.1.3.1 (Ports), 4.1.3.4 (UDP Checksums), and

[SWS\_TCPIP\_00104]⌈ The TcpIp shall fulfill the TCP related requirements specified by IETF RFC 1122, section 4.2.2.3 (Window Size), 4.2.2.5 (TCP Options), 4.2.2.6 (MSS), 4.2.2.7 (Checksum), 4.2.2.9 (Initial sequence number selection), 4.2.2.10 (Simultaneous Open Attempts), 4.2.2.11 (Recovery from Old Duplicate SYN), 4.2.2.13 (Closing a Connection, excluding "half-duplex close"), 4.2.2.15

(Retransmission Timeout), 4.2.2.16 (Managing the Window), 4.2.2.17 (Probing Zero Windows), 4.2.2.18 (Passive OPEN Calls), 4.2.2.19 (TTL), 4.2.3.2 (delayed ACK),

[SWS\_TCPIP\_00062]⌈ The TcpIp shall support the Window and Acknowledgment

4.2.3.6 (TCP Keep Alive), and 4.2.3.10 (Remote Address Validation).⌋ ()

[SWS\_TCPIP\_00103]⌈ The TcpIp shall fulfill the UDP related requirements

[SWS\_TCPIP\_00061]⌈ The TcpIp shall implement the Transmission Control Protocol (TCP) as defined in IETF RFC 793 (Transmission Control Protocol)⌋ ()

(UDP) as defined in IETF RFC 768 (User Datagram Protocol).⌋ ()

shall enable to specify a multicast IP address during runtime via

TcpIp\_RequestIpAddrAssignment(). ⌋ ()

**7.4.2 User Datagram Protocol (UDP)**

<span id="page-23-1"></span>**7.4.3 Transmission Control Protocol (TCP)**

Strategy in TCP as defined in IETF RFC 813.⌋ ()

4.1.3.6 (Invalid Addresses).⌋ ()

TcpIp\_Bind().⌋ ()

<span id="page-23-0"></span>(*SRS\_Eth\_00087*)

25 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00166]⌈ The TcpIp shall support the client part of the Dynamic Host Configuration Protocol for IPv6 (DHCPv6) which enables DHCP servers to pass configuration parameters such as IPv6 network addresses to IPv6 nodes as defined in IETF RFC 3315 (Dynamic Host Configuration Protocol for IPv6 (DHCPv6)).Due to the fact that only the client functionality shall be supported, the following sections

[SWS\_TCPIP\_00064]⌈ The TcpIp shall implement the congestion control strategies slow-start, congestion avoidance, fast retransmit and fast recovery as defined in IETF

[SWS\_TCPIP\_00168]⌈ The TcpIp shall support the specific algorithm for responding

Modification to TCP's Fast Recovery Algorithm).The modification shall only be used if

[SWS\_TCPIP\_00200]⌈ The server part of the Dynamic Host Configuration Protocol

[SWS\_TCPIP\_00201]⌈ The server part of the Dynamic Host Configuration Protocol shall respond to client requests by assigning an available IP address according to the

[SWS\_TCPIP\_00218]⌈ If the configuration contains TcpIpDhcpAddressAssignments that refer to specific ports of an Ethernet Switch, DHCP server shall identify the port the request was received from, by calling EthIf\_GetPortMacAddr() with the MAC

[SWS\_TCPIP\_00058] ⌈ The TcpIp shall implement the client and the server part of the Dynamic Host Configuration Protocol (DHCPv4) for the dynamic configuration of IPv4 addresses as defined in IETF RFC 2131 (Dynamic Host Configuration Protocol).

[SWS\_TCPIP\_00152]⌈ The TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv4 Client requirements as defined in IETF RFC 4702 (The Dynamic Host Configuration Protocol for IPv4 (DHCPv4) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 2 The Client FQDN Option and section 3 DHCP Client Behavior shall be supported. Sub-Section 3.2, 3.3, 3.5 shall not be supported.⌋ ()

shall be pre compile time configurable ON/OFF by the configuration parameter TcpIpDhcpServerEnabled (*see* **[ECUC\\_TcpIp\\_00183 :](#page-82-1)** )⌋ (*SRS\_Eth\_00088*)

DHCP server configuration for the related TcpIpCtrl.⌋ (*SRS\_Eth\_00087*)

address of the DHCP client and choose an available IP address of the

**7.4.4.1 Dynamic Host Configuration Protocol (DHCPv4)**

**7.4.4.2 Dynamic Host Configuration Protocol (DHCPv6)**

⌋ (*SRS\_Eth\_00087, SRS\_Eth\_00088*)

shall not be supported:

• Server Behavior

• Relay Agent Behavior

TcpIpDhcpAddressAssignment related to the same port.⌋ (*SRS\_Eth\_00087*)

to partial acknowledgments as defined in IETF RFC 6582 (The NewReno

the Fast Recovery strategy of IETF RFC 5681 is enabled.⌋ ()

<span id="page-24-0"></span>**7.4.4 Dynamic Host Configuration Protocol**

RFC 5681.⌋ ()

26 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00170]⌈ The TcpIp UDP-layer shall map received UDP datagrams to sockets based on the destination port as contained in the UDP protocol header and the local address (TcpIpAddrId). The local address (TcpIpAddrId) matches if ANY of

• Section 12. Management of Temporary Addresses • Section 21. Authentication of DHCP Messages

• Section 22.11. Authentication Option • Section 22.14. Rapid Commit Option

<span id="page-25-0"></span>**7.5 Message Reception**

table entry (EthIfCtrl).

processed. ⌋ *(SRS\_Eth\_00111)*

the following conditions is fulfilled:

be silently discarded.

entry in the local address table (TcpIpAddrId).

⌋ ()

⌋ ()

fulfilled:

⌋ ()

• Section 22.5. Identity Association for Temporary Addresses Option

[SWS\_TCPIP\_00167]⌈ The TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv6 Client requirements as defined in IETF RFC 4704 (The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 4 DHCPv6 Client FQDN Option and section 5 DHCPv6 Client Behavior shall be supported. Sub-Section 5.1, 5.2, 5.4 shall not be supported.

[SWS\_TCPIP\_00169]⌈ The TcpIp IP-layer shall map received IP datagrams to an

The local address table mapping is successfully if ALL of the following conditions are

a) The receiving interface matches the interface assigned to the local address

b) The destination IP address contained in the IP header matches the currently

All IP datagrams which cannot be mapped to an entry in the local address table shall

All successfully mapped IP datagrams shall be forwarded to the upper layer protocol.

[SWS\_TCPIP\_00260]⌈ All IP datagrams mapped to an IPv6 entry in the local address table, configured with the optional TcpIpLocalAddrIPv6ExtHeaderFilterRef (**[ECUC\\_TcpIp\\_00200 :](#page-141-1)** ), that contains at least one IPv6 extension header not listed in the referenced TcpIpIpV6ConfigExtHeaderFilter (**[ECUC\\_TcpIp\\_00198 :](#page-119-1)** ) shall be silently discarded. If the Ipv6 entry in the local address table is not configured with the optional TcpIpLocalAddrIPv6ExtHeaderFilterRef, then this frame shall be

assigned IP address of the local address table entry.

a) The socket is bound to the local address (TcpIpAddrId)

27 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00203]⌈ For receptions the TcpIp Module shall ignore the protocol

a) for IPv4 frames if IPv4 checksum verification in hardware is enabled, i.e.

checksum fields of frames with respect to the configuration of the Ethernet Controller according to the following list:

EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

b) The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl is

identical to the EthIfCtrl used in the local address (TcpIpAddrId)

The socket is bound to a local address and the EthIfCtrl is identical to the EthIfCtrl used in the local address (TcpIpAddrId) and the received local address (TcpIpAddrId)

[SWS\_TCPIP\_00171]⌈ For received UDP datagrams where the local address

Note: A socket may either be explicitly bound to a local IP address by using TcpIp\_Bind() or implicitly as part of TcpIp\_UdpTransmit() (if it is called without a

a) The socket is bound to a unicast local address (TcpIpAddrId)

c) The socket is bound to TCPIP\_LOCALADDRID\_ANY

identical to the EthIfCtrl used in the local address (TcpIpAddrId)

[SWS\_TCPIP\_00173]⌈ Sockets with established TCP connections shall match source port, source IP address, destination port and destination IP address as contained in the protocol headers additionally to the generic TCP mapping criteria

[SWS\_TCPIP\_00174]⌈ Received TCP datagrams where the local address

(TcpIpAddrId) is a broadcast or multicast address, shall be silently discarded.⌋ ()

[SWS\_TCPIP\_00266]⌈ If the filtering of TCP options has been enabled on a socket via TcpIp\_ChangeParameter(), the TcpIp shall check received segments against the allowed list of options (**[ECUC\\_TcpIp\\_00202 :](#page-158-1)** TcpIpTcpConfigOptionFilter) and if it contains at least one TCP option not listed the segment shall be silently discarded.⌋

(TcpIpAddrId) is a broadcast or multicast address, all matching sockets shall receive

<span id="page-26-0"></span>[SWS\_TCPIP\_00172]⌈ The TcpIp TCP-layer shall map received TCP datagrams to sockets based on the destination port as contained in the TCP protocol header and the local address (TcpIpAddrId). The local address (TcpIpAddrId) matches if ANY of

b) The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl is

c) The socket is bound to TCPIP\_LOCALADDRID\_ANY

is a broadcast address.⌋ ()

the incoming message.⌋ ()

previous call of TcpIp\_Bind()).

the following conditions is fulfilled:

described in [\[SWS\\_TCPIP\\_00172\].](#page-26-0)⌋ ()

⌋ ()

(SRS\_Eth\_00111)

28 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00179]⌈ If data is transmitted using an IPv4 UDP socket which is bound to a local address (TcpIpAddrId) of type Broadcast, then the TcpIp shall use

b) for ICMP frames if ICMP checksum verification in hardware is enabled, i.e.

c) for TCP frames if TCP checksum verification in hardware is enabled, i.e.

d) for UDP frames if UDP checksum verification in hardware is enabled, i.e.

In all other cases, the TcpIp module shall treat frames with mismatching checksums

datagrams containing a zero checksum only on sockets that have been configured

TcpIpGetAndResetMeasurementDataApi), TcpIp shall increment the corresponding measurement data whenever a received datagram is discarded.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00175]⌈ If data is transmitted using a socket which is bound to an

assigned to the local address (TcpIpAddrId) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address

[SWS\_TCPIP\_00176]⌈ If data is transmitted using an IPv4 socket which is bound to a local address (TcpIpAddrId) using the wildcard "ANY", then the TcpIp shall use the

[SWS\_TCPIP\_00177]⌈ If data is transmitted using an IPv4 socket which is bound to

configured local address (TcpIpAddrId), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast

[SWS\_TCPIP\_00178]⌈ If data is transmitted using an IPv4 UDP socket which is bound to a local address (TcpIpAddrId) of type Multicast, then the TcpIp shall use the

IP address of the configured local address (TcpIpAddrId), which is of type IPv4

Unicast and assigned to the same EthIfCtrl, as the bound local address (TcpIpAddrId) as source IP address in the IP datagram header.⌋ ()

IP address of the configured local address (TcpIpAddrId), which is of type IPv4

TCPIP\_LOCALADDRID\_ANY, then the TcpIp shall use the IP address of the

Unicast and assigned to the same EthIfCtrl, as the bound local address (TcpIpAddrId) as source IP address in the IP datagram header.⌋ ()

local address (TcpIpAddrId) of EthIfCtrl = 0 is selected.⌋ ()

IPv4 Unicast local address (TcpIpAddrId) the TcpIp shall use the IP address

[SWS\_TCPIP\_00279]⌈ For receptions the TcpIp Module shall accept UDP

TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).⌋ (SRS\_Eth\_00019)

EthCtrlEnableOffloadChecksumICMP is set to TRUE

EthCtrlEnableOffloadChecksumTCP is set to TRUE

EthCtrlEnableOffloadChecksumUDP is set to TRUE.

accordingly (i.e. TcpIp\_ChangeParameter() has been called with

[SWS\_TCPIP\_00296] ⌈ If the measurement data is enabled (see

according the related protocol specification.⌋ ()

<span id="page-27-0"></span>**7.6 Message Transmission**

(TcpIpAddrId) is mapped to.⌋ ()

29 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00185]⌈ If data is transmitted using an IPv6 UDP socket which is not bound, the TcpIp shall select the interface that has a local address (TcpIpAddrId) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6).⌋ ()

the IP address of the configured local address (TcpIpAddrId), which is of type IPv4

[SWS\_TCPIP\_00180]⌈ If data is transmitted using an IPv4 UDP socket which is not

(TcpIpAddrId), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast local address (TcpIpAddrId)

[SWS\_TCPIP\_00181]⌈ If data is transmitted using a socket which is bound to an

[SWS\_TCPIP\_00182]⌈ If data is transmitted using an IPv6 socket which is bound to a local address (TcpIpAddrId) using the wildcard "ANY", the TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses (TcpIpAddrId)

[SWS\_TCPIP\_00183]⌈ If data is transmitted using an IPv6 socket which is bound to TCPIP\_LOCALADDRID\_ANY, the TcpIp shall select the interface that has a local address (TcpIpAddrId) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address

[SWS\_TCPIP\_00184]⌈ If data is transmitted using an IPv6 UDP socket which is bound to a local address (TcpIpAddrId) of type Multicast, the TcpIp - shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses (TcpIpAddrId)

on the same EthIfCtrl as the bound local address (TcpIpAddrId) only.⌋ ()

IPv6 Unicast local address (TcpIpAddrId) the TcpIp shall use the IP address assigned to local address (TcpIpAddrId) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address

on the same EthIfCtrl as the bound local address (TcpIpAddrId) only.⌋ ()

Unicast and assigned to the same EthIfCtrl, as the bound local address (TcpIpAddrId) as source IP address in the IP datagram header.⌋ ()

bound, then the TcpIp uses the IP address of the configured local address

of EthIfCtrl = 0 is selected.⌋ ()

(TcpIpAddrId) is mapped to.⌋ ()

Selection for IPv6).⌋ ()

30 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00101]⌈ The TcpIp shall choose the correct next hop for each datagram it sends according to IETF RFC 1122, section 3.3.1.1. (IPv4) and IETF

[SWS\_TCPIP\_00131]⌈ TcpIp shall always call EthIf\_Transmit() with parameter

[SWS\_TCPIP\_00191]⌈ If the parameter TcpIpArpPacketQueueEnabled is set to TRUE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 1122, section 2.3.2.2.⌋ ()

[SWS\_TCPIP\_00192]⌈ If the parameter TcpIpArpPacketQueueEnabled is set to FALSE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address

[SWS\_TCPIP\_00193]⌈ If the parameter TcpIpNdpPacketQueueEnabled is set to TRUE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 4861, section 7.2.2.⌋ ()

[SWS\_TCPIP\_00194]⌈ If the parameter TcpIpNdpPacketQueueEnabled is set to FALSE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address

TcpIpTcpRetransmissionTimeout shall be restarted the last time before the TCP

[SWS\_TCPIP\_00204]⌈ For transmissions the TcpIp Module shall skip the

value 0 for frames with respect to the configuration of the Ethernet Controller

enabled, EthCtrlEnableOffloadChecksumICMP is set to TRUE c) for TCP frames if TCP checksum calculation in hardware is enabled,

enabled, EthCtrlEnableOffloadChecksumUDP is set to TRUE. In all other cases, the TcpIp module shall calculate the checksum according the

a) for IPv4 frames if IPv4 checksum calculation in hardware is enabled, i.e.

b) for not fragmented ICMP frames if ICMP checksum calculation in hardware is

d) for not fragmented UDP frames if UDP checksum calculation in hardware is

RFC4861 section 5.2. Conceptual Sending Algorithm (IPv6).⌋ ()

resolution but reject the transmission request with E\_NOT\_OK.⌋ ()

resolution but reject the transmission request with E\_NOT\_OK.⌋ ()

<span id="page-29-0"></span>[SWS\_TCPIP\_00202]⌈ After the maximum retries configured via

ECUC\_TcpIp\_00069 are transmitted, the timer according to

calculation of the protocol checksums and fill the field with the

EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

EthCtrlEnableOffloadChecksumTCP is set to TRUE

TxConfirmation set to FALSE.⌋ ()

connection is closed.⌋ ()

according the following list:

related protocol specification.⌋ ()

31 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

configured and a new address from an assignment method with a higher priority (1 is highest) becomes available, TcpIp shall use the new IP address and release the IP address previously assigned by an assignment method with a lower priority.⌋ ()

[SWS\_TCPIP\_00280]⌈ For transmissions the TcpIp Module shall skip the

called with TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).⌋

be determined by the Path MTU discovery.⌋ (SRS\_Eth\_00097)

<span id="page-30-0"></span>determined by the static configuration.⌋ (SRS\_Eth\_00097)

**7.7 TCP/IP Stack state handling**

and TCPIP\_STATE\_SHUTDOWN.⌋ ()

the TcpIp module shall

layer enabled) and

(SRS\_Eth\_00019)

calculation of the UDP protocol checksum and use the value zero instead, on sockets that have been configured accordingly (i.e. TcpIp\_ChangeParameter() has been

[SWS\_TCPIP\_00267]⌈ Per default or if TcpIp\_ChangeParameter() with ParameterId set to TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to TRUE has been called for a socket, the maximum size for outbound datagrams from this socket shall

TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to FALSE has been called

[SWS\_TCPIP\_00083]⌈ The TcpIp module shall maintain a separate state for each

TCPIP\_STATE\_STARTUP, TCPIP\_STATE\_ONLINE, TCPIP\_STATE\_ONHOLD,

[SWS\_TCPIP\_00136]⌈ The TcpIp module shall initiate according actions to achieve

[SWS\_TCPIP\_00084]⌈ After each transition the TcpIp module shall report the new

controller and the current state is TCPIP\_STATE\_OFFLINE for that EthIf controller,

(a) enable all IP address assignments according to the configured assignment

that EthIf controller. (Note: If the assignment trigger is configured to

(b) enter the state TCPIP\_STATE\_STARTUP for the EthIf controller.⌋ ()

[SWS\_TCPIP\_00127]⌈ In case multiple IP address assignment methods are

methods (TcpIpAssignmentMethod) and triggers (TcpIpAssignmentTrigger) for

TCPIP\_MANUAL no assignment is actually performed but initiation by the upper

[SWS\_TCPIP\_00075]⌈ If TCPIP\_STATE\_ONLINE is requested for an EthIf

EthIf controller used by the TcpIp module, store the latest state request and

distinguish at least the following states: TCPIP\_STATE\_OFFLINE,

the requested state if the stored state request is not the active state.⌋ ()

state to EthSM via EthSM\_TcpIpModeIndication().⌋ ()

[SWS\_TCPIP\_00268]⌈ If TcpIp\_ChangeParameter() with ParameterId set to

for a socket, the maximum size for outbound datagrams from this socket is be

32 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

(d) in case the no EthIf controller is assigned any more, all unbound sockets shall

[SWS\_TCPIP\_00088]⌈ If TCPIP\_STATE\_OFFLINE is requested for an EthIf

(a) abort all ongoing IP address assignment actions appropriate and (b) enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.⌋ ()

the TcpIp module shall

EthIf controller.⌋ ()

the TcpIp module shall

controller, and

the TcpIp module shall

controller,

TcpIp module shall

controller,

unassigned,

TCPIP\_IPADDR\_STATE\_ASSIGNED.

related EthIf controller, and

related EthIf controller, and

related EthIf controller,

be released as well, and

controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller,

[SWS\_TCPIP\_00085]⌈ If at least one IP address has been successfully assigned to an EthIf controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller, the TcpIp module shall enter the state TCPIP\_STATE\_ONLINE for the

Note: After successfully assignment of an IP address to the EthIf controller the upper layer module will be notified via Up\_LocalIpAddrAssignmentChg() with State

(a) notify the upper layer via Up\_LocalIpAddrAssignmentChg() with State TCPIP\_IPADDR\_STATE\_ONHOLD for all assigned IP addresses of the

(b) deactivate the communication within the TcpIp module for the related EthIf

controller and the current state is TCPIP\_STATE\_ONHOLD for that EthIf controller,

TCPIP\_IPADDR\_STATE\_ASSIGNED for all assigned IP addresses of the

[SWS\_TCPIP\_00077]⌈ If TCPIP\_STATE\_OFFLINE is requested or all assigned IP

TCPIP\_STATE\_ONLINE or TCPIP\_STATE\_ONHOLD for that EthIf controller, the

(b) deactivate the communication within the TcpIp module for the related EthIf

(c) release related resources, i.e. any socket using the EthIf controller shall be closed and thereafter any IP address assigned to the EthIf controller shall be

TCPIP\_IPADDR\_STATE\_UNASSIGNED for all assigned IP addresses of the

(a) reactivate the communication within the TcpIp module for the related EthIf

[SWS\_TCPIP\_00076]⌈ If TCPIP\_STATE\_ONHOLD is requested for an EthIf controller and the current state is TCPIP\_STATE\_ONLINE for that EthIf controller,

(c) enter the state TCPIP\_STATE\_ONHOLD for the EthIf controller.⌋ ()

[SWS\_TCPIP\_00086]⌈ If TCPIP\_STATE\_ONLINE is requested for an EthIf

(c) enter the state TCPIP\_STATE\_ONLINE for the EthIf controller.⌋ ()

address have been released for an EthIf controller and the current state is

(b) call Up\_LocalIpAddrAssignmentChg() with State

(a) call Up\_LocalIpAddrAssignmentChg() with State

33 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

(e) enter the state TCPIP\_STATE\_SHUTDOWN for the EthIf controller.⌋ ()

TCPIP\_STATE\_SHUTDOWN and all related resources have been released, the TcpIp module shall enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.

[SWS\_TCPIP\_00094]⌈ The TcpIp module shall only accept new TCP connections if

[SWS\_TCPIP\_00144]⌈ The TcpIp module shall indicate events related to sockets to the upper layer module by using the Up\_TcpIpEvent API and the following events: TCPIP\_TCP\_RESET, TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_FIN\_RECEIVED and

This section describes how the TcpIp module has to manage the error classes that

[SWS\_TCPIP\_00042]⌈ The following table lists development errors that shall be

Invalid argument Development TCPIP\_E\_INV\_ARG 0x03 No buffer space available Development TCPIP\_E\_NOBUFS 0x04 Message too long Development TCPIP\_E\_MSGSIZE 0x07

Address already in use Development TCPIP\_E\_ADDRINUSE 0x09

Socket is not connected Development TCPIP\_E\_NOTCONN 0x0C Protocol not available Development TCPIP\_E\_NOPROTOOPT 0x0D

*Type or error Relevance Related error code Value [hex]*

Development TCPIP\_E\_UNINIT 0x01

Development TCPIP\_E\_PARAM\_POINTER 0x02

Development TCPIP\_E\_PROTOTYPE 0x08

Development TCPIP\_E\_ADDRNOTAVAIL 0x0A

Development TCPIP\_E\_ISCONN 0x0B

Development TCPIP\_E\_AFNOSUPPORT 0x0E

Development TCPIP\_E\_INIT\_FAILED 0x0F

[SWS\_TCPIP\_00087]⌈ If the current state of an EthIf controller is

the related EthIf controller is in state TCPIP\_STATE\_ONLINE.⌋ ()

may occur during the life cycle of this basic software.

⌋ ()

<span id="page-32-0"></span>TCPIP\_UDP\_CLOSED.⌋ ()

**7.8 Error classification**

<span id="page-32-1"></span>**7.8.1 Development Errors**

API service called before initializing the module

API service called with

Protocol wrong type for

Can't assign requested

Socket is already

Address family not supported by protocol

Invalid configuration set

NULL pointer

socket

address

family

selection

connected

distinguished by the TcpIp module:

34 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

a) An ICMP message Destination Unreachable/ Fragmentation needed but DF bit set is received because the network can't forward an oversized frame since the

<span id="page-33-0"></span>⌋*()*

size

detected

applies:

**7.8.2 Runtime Errors**

[SWS\_TCPIP\_00255]⌈

Duplicate IP Address

⌋ *(SRS\_Eth\_00112)*

response.

conditions applies:

conditions applies:

conditions applies:

*(SRS\_Eth\_00112)*

Path does not support frame

*Type of error Related error code Value [hex]*

[SWS\_TCPIP\_00256]⌈ The TcpIp shall report the runtime error by calling

*Det\_ReportRuntimeError(TCPIP\_E\_TIMEDOUT)* if one of the following conditions

(b) An established idle TCP connection is closed because the peer is no longer

probes according to IETF RFC 1122 chapter 4.2.3.6 TCP Keep-Alives. (c) An established TCP connection is closed because the peer does not respond,

acknowledgement, according to [\[SWS\\_TCPIP\\_00202\].](#page-29-0)⌋ *(SRS\_Eth\_00112)*

a) An ICMP message Destination Unreachable/Protocol Unreachable is received because the peer doesn't provide a service at the requested protocol. b) An ICMP message Destination Unreachable/Port Unreachable is received because the peer doesn't provide a service at the requested port.⌋

a) An ICMP message Destination Unreachable is received because the network or host is unreachable or there is no route to the destination.⌋ *(SRS\_Eth\_00112)*

i.e. the maximum number of retransmissions has been sent without

[SWS\_TCPIP\_00257]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_CONNREFUSED)* if one of the following

[SWS\_TCPIP\_00258]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_HOSTUNREACH)* if one of the following

[SWS\_TCPIP\_00259]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_PACKETTOBIG)* if one of the following

DF (don't fragment) Flag is set.⌋ *(SRS\_Eth\_00112)*

(a) TcpIp module has sent a SYN to establish a connection but did not receive any

present, i.e. keep-alive timer runs out and peer does not respond to keep-alive

TCPIP\_E\_PACKETTOBIG 0x04

TCPIP\_E\_DADCONFLICT 0x05

Operation timed out TCPIP\_E\_TIMEDOUT 0x01 Connection refused TCPIP\_E\_CONNREFUSED 0x02 No route to host TCPIP\_E\_HOSTUNREACH 0x03

35 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-34-5"></span>For details refer to the chapter 7.1.17 "Debugging support" in *SWS\_BSWGeneral.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

[SWS\_TCPIP\_00282]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_DADCONFLICT)* if one of the following

algorithm.⌋ (SRS\_Eth\_00091, SRS\_BSW\_00452)

a) A duplicate IP address was found by the Duplicate Address Detection (DAD)

conditions applies:

<span id="page-34-0"></span>**7.8.3 Transient Faults**

<span id="page-34-1"></span>*There are no transient faults.*

**7.8.4 Production Errors**

**7.9 Application notes**

<span id="page-34-4"></span>**7.10 Debugging Concept**

**7.11Version checking**

<span id="page-34-2"></span>*There are no production errors.*

**7.8.5 Extended Production Errors**

<span id="page-34-3"></span>*There are no extended production errors.*

36 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Element:* TcpIp\_DomainType domain This is the code for the address format

*Description:* Generic structure used by APIs to specify an IP address. (A specific address type

can be derived from this structure via a cast to the specific struct type.)

The content of the configuration data structure is

of this address

implementation specific.

TCPIP\_AF\_INET6 0x1c Use IPv6

TCPIP\_IPPROTO\_UDP 0x11 Use UDP

<span id="page-35-0"></span>**8 API specification**

The following types shall be imported by the TcpIp from the modules given:

Dem\_EventStatusType

Eth\_FilterActionType Eth\_FrameType

Std\_VersionInfoType

<span id="page-35-1"></span>**8.1 Imported types** 

**[SWS\_TCPIP\_00008]** ⌈

<span id="page-35-2"></span>⌋ ()

⌋ ()

⌋ ()

⌋ ()

⌋ ()

*Module Imported Type* ComStack\_Types BufReq\_ReturnType Dem Dem\_EventIdType

Eth\_GeneralTypes Eth\_BufIdxType

Std\_Types Std\_ReturnType

*Name:* TcpIp\_ConfigType

*Range:* implementation

*Name:* TcpIp\_DomainType

*Description:* TcpIp address families.

*Name:* TcpIp\_ProtocolType

*Name:* TcpIp\_SockAddrType

*Description:* Protocol type used by a socket.

specific

*Description:* Configuration data structure of the TcpIp module.

*Range:* TCPIP\_AF\_INET 0x02 Use IPv4

*Range:* TCPIP\_IPPROTO\_TCP 0x06 Use TCP

**8.2 Type definitions**

*Type:* Structure

**[SWS\_TCPIP\_00067]** ⌈

**[SWS\_TCPIP\_00009]** ⌈

**[SWS\_TCPIP\_00010]** ⌈

**[SWS\_TCPIP\_00012]** ⌈

*Type:* Structure

*Type:* Enumeration

*Type:* uint16

of this address

of this address

ONLINE, i.e. communication via at least one IP address

ONHOLD, i.e. no communication is currently possible

STARTUP, i.e. IP address assignment in progress or ready for manual start, communication is currently not

SHUTDOWN, i.e. release of resources using the EthIf

OFFLINE, i.e. no communication is possible.

controller, release of IP address assignment.

37 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* Specifies the TcpIp state for a specific EthIf controller.

possible.

**[SWS\_TCPIP\_00013]** ⌈

**[SWS\_TCPIP\_00014]** ⌈

**[SWS\_TCPIP\_00030]** ⌈

*Type:* uint8

**[SWS\_TCPIP\_00038]** ⌈

**[SWS\_TCPIP\_00073]** ⌈

*Name:* TcpIp\_StateType *Type:* Enumeration

*Type:* Structure

⌋ ()

⌋ ()

⌋ ()

⌋ ()

*Type:* Structure

*Name:* TcpIp\_SockAddrInetType

*Name:* TcpIp\_SockAddrInet6Type

*Name:* TcpIp\_LocalAddrIdType

*Name:* TcpIp\_SocketIdType *Type:* uint8, uint16

address structure via cast.

address structure via cast.

*Element:* TcpIp\_DomainType domain This is the code for the address format

*Description:* This structure defines an IPv4 address type which can be derived from the generic

*Element:* TcpIp\_DomainType domain This is the code for the address format

*Description:* This structure defines a IPv6 address type which can be derived from the generic

*Description:* Address identification type for unique identification of a local IP address and EthIf

TCPIP\_SOCKETID\_INVALID shall specify an invalid socket handle

Controller configured in the TcpIp module.

*Description:* socket identifier type for unique identification of a TcpIp stack socket.

*Range:* TCPIP\_STATE\_ONLINE --TCP/IP stack state for a specific EthIf controller is

is possible.

TCPIP\_STATE\_ONHOLD --TCP/IP stack state for a specific EthIf controller is

TCPIP\_STATE\_STARTUP --TCP/IP stack state for a specific EthIf controller is

TCPIP\_STATE\_SHUTDOWN --TCP/IP stack state for a specific EthIf controller is

(e.g. link down). TCPIP\_STATE\_OFFLINE --TCP/IP stack state for a specific EthIf controller is

uint16 port port number

uint32[1] addr IPv4 address in network byte order

uint32[4] addr IPv6 address in network byte order

uint16 port port number

be used as the network is not active

related resources have been released.

connection, TCP socket is still valid.

socket and all related resources have been

IPv4/IPv6 address.

DoIP parameters.

DHCP.

IPv4/IPv6 address by

address assignment.

IPv4/IPv6 address by Router Advertisement.

AssignmentMethods with TcpIpAssignmentTrigger set to TCPIP\_MANUAL

address assignment using

38 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

miss.

⌋ ()

⌋ ()

⌋ ()

⌋ ()

**[SWS\_TCPIP\_00082]** ⌈

**[SWS\_TCPIP\_00031]** ⌈

**[SWS\_TCPIP\_00065]** ⌈

**[SWS\_TCPIP\_00066]** ⌈

*Name:* TcpIp\_ReturnType *Type:* Enumeration

*Description:* TcpIp specific return type.

*Name:* TcpIp\_EventType *Type:* Enumeration

*Description:* Events reported by TcpIp.

*Type:* Enumeration

*Name:* TcpIp\_IpAddrAssignmentType

*Type:* Enumeration

*Name:* TcpIp\_IpAddrStateType

*Range:* TCPIP\_IPADDR\_STATE\_ASSIGNED --local IP address is assigned

*Description:* Specifies the state of local IP address assignment

TCPIP\_IPADDR\_STATE\_ONHOLD --local IP address is assigned, but cannot

TCPIP\_IPADDR\_STATE\_UNASSIGNED --local IP address is unassigned

TCPIP\_TCP\_CLOSED 0x02 TCP connection was closed successfully, TCP

TCPIP\_UDP\_CLOSED 0x04 UDP socket and all related resources have been released.

TCPIP\_IPADDR\_ASSIGNMENT\_LINKLOCAL\_DOIP -- Linklocal IPv4/IPv6

TCPIP\_IPADDR\_ASSIGNMENT\_DHCP -- Dynamic configured

TCPIP\_IPADDR\_ASSIGNMENT\_LINKLOCAL -- Linklocal IPv4/IPv6

TCPIP\_IPADDR\_ASSIGNMENT\_IPV6\_ROUTER -- Dynamic configured

TCPIP\_IPADDR\_ASSIGNMENT\_ALL --All configured TcpIp-

TCPIP\_E\_PHYS\_ADDR\_MISS -- operation failed because of an ARP/NDP cache

released. TCPIP\_TCP\_FIN\_RECEIVED 0x03A FIN signal was received on the TCP

*Range:* TCPIP\_TCP\_RESET 0x01 TCP connection was reset, TCP socket and all

*Range:* TCPIP\_IPADDR\_ASSIGNMENT\_STATIC --Static configured

*Description:* Specification of IPv4/IPv6 address assignment policy.

*Range:* TCPIP\_E\_OK -- operation completed successfully. TCPIP\_E\_NOT\_OK -- operation failed.

maximum TCP

socket. [uint16]

[uint8]

receive window for the

priority for outgoing frames on the socket.

Algorithm according to IETF RFC 896 is enabled or not. [boolean]

Alive Probes are sent

live value for outgoing frames on the socket.

[s] between the last data packet sent (simple ACKs are not considered data) and the first keepalive probe. [uint32]

maximum number of times that a keepalive probe is retransmitted.

subsequent keepalive probes. [uint32]

option filter shall be applied on the related

MTU Discovery shall be performed on the related socket. [boolean]

according to IETF RFC 6437. [uint32]

on the socket connection. [boolean]

For IPv6 this parameter specifies the value of the HopLimit field used in the IPv6 header.

[uint8]

[uint16]

in [s] between

socket. [uint8]

39 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

⌋ ()

**[SWS\_TCPIP\_00126]** ⌈

*Type:* uint8

*Name:* TcpIp\_ParamIdType

*Range:* TCPIP\_PARAMID\_TCP\_RXWND\_MAX 0x00Specifies the

TCPIP\_PARAMID\_FRAMEPRIO 0x01Specifies the frame

TCPIP\_PARAMID\_TCP\_NAGLE 0x02Specifies if the Nagle

TCPIP\_PARAMID\_TCP\_KEEPALIVE 0x03Specifies if TCP Keep

TCPIP\_PARAMID\_TTL 0x04Specifies the time to

TCPIP\_PARAMID\_TCP\_KEEPALIVE\_TIME 0x05Specifies the time in

TCPIP\_PARAMID\_TCP\_KEEPALIVE\_PROBES\_MAX 0x06Specifies the

TCPIP\_PARAMID\_TCP\_KEEPALIVE\_INTERVAL 0x07Specifies the interval

TCPIP\_PARAMID\_TCP\_OPTIONFILTER 0x08Specifies which TCP

TCPIP\_PARAMID\_PATHMTU\_ENABLE 0x09Specifies if the Path

TCPIP\_PARAMID\_FLOWLABEL 0x0a The 20-bit Flow Label

[uint8]

Differentiated Service Code Point according to IETF RFC 2474.

checksum handling shall be enabled (TRUE) or skipped (FALSE) on the related socket. [boolean]

specific range of parameter IDs. [vendor specific]

defines the value used as

defines the value used as wildcard

defines the value used as

defines the value used as

for all IP6 address parts

wildcard

wildcard

wildcard

TCPIP\_PARAMID\_DSCP 0x0b The 6-bit

TCPIP\_PARAMID\_UDP\_CHECKSUM 0x0c 0x0c Specifies if UDP

TCPIP\_PARAMID\_VENDOR\_SPECIFIC 0x80Start of vendor

*Description:* Type for the specification of all supported Parameter IDs and their data types.

specific

specific

specific

⌋ ()

⌋ ()

⌋ ()

⌋ ()

⌋ ()

**[SWS\_TCPIP\_00133]** ⌈

**[SWS\_TCPIP\_00132]** ⌈

**[SWS\_TCPIP\_00134]** ⌈

**[SWS\_TCPIP\_00135]** ⌈

**[SWS\_TCPIP\_91004]** ⌈

*Type:* Structure

*Type:* uint16

*Description:* Port wildcard.

*Type:* uint32

*Type:* uint32

*Description:* IP address wildcard.

*Description:* IP6 address wildcard.

*Name:* TcpIpIpAddrWildcardType

*Name:* TcpIpIp6AddrWildcardType

*Name:* TcpIpPortWildcardType

*Range:* TCPIP\_IPADDR\_ANY implementation

*Range:* TCPIP\_IP6ADDR\_ANY implementation

*Range:* TCPIP\_PORT\_ANY implementation

*Name:* TcpIpLocalAddrIdWildcardType

*Range:* TCPIP\_LOCALADDRID\_ANY implementation

*Type:* TcpIp\_LocalAddrIdType

*Name:* TcpIp\_ArpCacheEntryType

*Description:* LocalAddrId wildcard.

40 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

uint8[6] PhysAddr physical address in network byte order

*Element:* uint32[1] InetAddr IPv4 address in network byte order

specific

(TCPIP\_ARP\_ENTRY\_STATIC, TCPIP\_ARP\_ENTRY\_VALID, TCPIP\_ARP\_ENTRY\_STALE)

(TCPIP\_NDP\_ENTRY\_STATIC, TCPIP\_NDP\_ENTRY\_VALID, TCPIP\_NDP\_ENTRY\_STALE)

by invalid destination TCP-Port

by invalid destination UDP-Port

caused by invalid IPv4 address

caused by invalid IPv6 address

reserved by AUTOSAR (future use)

reserved by AUTOSAR

Vendor specific range

uint8 State state of the address entry

uint8[6] PhysAddr physical address in network byte order

TCPIP\_MEAS\_DROP\_UDP 0x02 Measurement index of dropped PDUs caused

TCPIP\_MEAS\_DROP\_IPV4 0x03 Measurement index of dropped datagrams

TCPIP\_MEAS\_DROP\_IPV6 0x04 Measurement index of dropped datagrams

uint8 State state of the address entry

*Element:* uint32[4] Inet6Addr IPv6 address in network byte order

*Range:* TCPIP\_MEAS\_DROP\_TCP 0x01 Measurement index of dropped PDUs caused

0x7F

0xEF

0xFE

TCPIP\_MEAS\_ALL 0xFF represents all measurement indexes

*Description:* TcpIp\_ArpCacheEntries elements type

*Description:* TcpIp\_NdpCacheEntries elements type

TCPIP\_MEAS\_RESERVED\_1 0x05-

TCPIP\_MEAS\_RESERVED\_2 0x80-

TCPIP\_MEAS\_RESERVED\_3 0xF0-

*Description:* Index to select specific measurement data

<span id="page-40-1"></span>This is a list of functions provided for upper layer modules.

**8.3 Function definitions**

*Syntax:* void TcpIp\_Init(

)

*Name:* TcpIp\_MeasurementIdxType

*Name:* TcpIp\_NdpCacheEntryType

⌋ ()

⌋ ()

<span id="page-40-0"></span>⌋ ()

**8.3.1 General**

**8.3.1.1 TcpIp\_Init [SWS\_TCPIP\_00002]** ⌈ *Service name:* TcpIp\_Init

**[SWS\_TCPIP\_91003]** ⌈

**[SWS\_TcpIp\_91010]** ⌈

*Type:* uint8

*Type:* Structure

41 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

const TcpIp\_ConfigType\* ConfigPtr

42 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Service ID[hex]:* 0x01

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

Caveats:

processing.

*Syntax:* void TcpIp\_GetVersionInfo(

*Description:* This service initializes the TCP/IP Stack.

*Return value:* void None

**8.3.1.2 TcpIp\_GetVersionInfo**

*Service name:* TcpIp\_GetVersionInfo

)

None

*Description:* Returns the version information.

information of this module. The version information includes:

- Vendor specific version numbers (BSW00407).

time configurable On/Off by the configuration parameter:

**[SWS\_TCPIP\_00004]** ⌈

*Service ID[hex]:* 0x02

*Return value:* None

- Module Id - Vendor Id

**8.3.2.1 TcpIp\_Close [SWS\_TCPIP\_00017]** ⌈

*Service name:* TcpIp\_Close

TCPIP\_VERSION\_INFO\_API⌋ ()

<span id="page-41-0"></span>**8.3.2 Core Communication Control**

*Syntax:* Std\_ReturnType TcpIp\_Close(

*Parameters (inout):*

⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Parameters (in):* ConfigPtr Pointer to the configuration data of the TcpIp module

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

[SWS\_TCPIP\_00005][⌈ The function TcpIp\_GetVersionInfo shall return the version

[SWS\_TCPIP\_00006]⌈ The function TcpIp\_GetVersionInfo shall be pre compile

TcpIp\_Init may not block the start-up process for an indefinite amount of time.

The call of this service is mandatory before using the TcpIp instance for further

43 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

LocalAddrId IP address identifier representing the local IP address and EthIf

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

resources.

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

all related resources.

SocketId Socket handle identifying the local socket resource.

*Description:* By this API service the TCP/IP stack is requested to close the socket and release

[SWS\_TCPIP\_00109]⌈ The service TcpIp\_Close() shall perform the following

(a1) abort = FALSE: the connection shall be terminated after performing a regular

(a2) abort = TRUE: connection shall immediately be terminated by sending a RST-

(b) if the socket is in the Listen state, the Listen state shall be left immediately and

resources immediately for the socket specified by SocketId in case it is a UDP socket

Note: The upper layer will be notified via Up\_TcpIpEvent(TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_RESET or TCPIP\_UDP\_CLOSED) after the socket and all related resources have been released. After this call the SocketId is invalid until allocated

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource.

uint16\* PortPtr

TcpIp\_LocalAddrIdType LocalAddrId,

[SWS\_TCPIP\_00110]⌈ The service TcpIp\_Close() shall release all related

actions for the socket specified by SocketId in case it is a TCP socket:

connection termination handshake and releasing all related resources.

Abort TRUE: connection will immediately be terminated by sending a RST-Segment and releasing all related resources.

E\_NOT\_OK: The request has not been accepted.

FALSE: connection will be terminated after performing a regular connection termination handshake and releasing all related

boolean Abort

)

None

(a) if the connection is active and

Segment and releasing all related resources.

*Syntax:* Std\_ReturnType TcpIp\_Bind(

)

related resources shall be released.⌋ ()

again with TcpIp\_GetSocket().

**8.3.2.2 TcpIp\_Bind [SWS\_TCPIP\_00015]** ⌈ *Service name:* TcpIp\_Bind

*Service ID[hex]:* 0x05

*Sync/Async:* Synchronous

*Sync/Async:* Asynchronous

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

.⌋ ()

Note: to listen to all EthIf controller, TCPIP\_LOCALADDRID\_ANY

In case the socket shall be used as client socket, the IP address and EthIf controller represented by LocalAddrId is used for

Note: for an automatic selection of the Local IP address and EthIf Controller, TCPIP\_LOCALADDRID\_ANY has to be specified as

E\_NOT\_OK The request has not been accepted (e.g. address in

be bound is specified. In case the parameter is specified as TCPIP\_PORT\_ANY, the TCP/IP stack shall choose the local port automatically from the range 49152 to 65535 and shall update the

PortPtr Pointer to memory where the local port to which the socket shall

Note: to listen on any IP addresss of a EthIf controller, the configuration parameter TcpIpStaticIpAddress referenced by LocalAddrId must be set to "ANY". The remote IP address of an

controller to bind the socket to.

has to be specified as LocalAddrId.

incoming packet has no effect then.

parameter to the chosen value.

*Description:* By this API service the TCP/IP stack is requested to bind a UDP or TCP socket to

[SWS\_TCPIP\_00111]⌈ The service TcpIp\_Bind() shall bind the socket specified by parameter SocketId to the local resource specified by parameters LocalAddrId and

Note: Sockets that shall be switched in a listening state later on must be bound to a local resource. Optionally this API can be used to specify the local IP address and

[SWS\_TCPIP\_00146]⌈ TcpIp\_Bind() shall check if there is another socket already bound to the same port, protocol and local address and if that is the case refuse the

[SWS\_TCPIP\_00147]⌈ If development error detection is enabled: TcpIp\_Bind()

TcpIp\_Bind() shall refuse the request and raise the development error code

[SWS\_TCPIP\_00254]⌈ TcpIp\_Bind() shall check if the local address specified by LocalAddrId is assigned and if that is not the case refuse the request and return

request and return E\_NOT\_OK. If development error detection is enabled, the

port used by later calls of TcpIp\_TcpConnect() or TcpIp\_UdpTransmit().

service TcpIp\_Bind() shall also raise the development error code

shall check if the parameter LocalAddrId is valid. If the check fails,

TCPIP\_E\_ADDRNOTAVAIL instead.⌋ (SRS\_BSW\_00323)

E\_OK The request has been accepted

transmission.

LocalAddrId.

Std\_ReturnType Result of operation

use)

a local resource.

*Parameters (inout):*

*Return value:*

PortPtr.⌋ ()

⌋ ()

*Parameters (out):* None

TCPIP\_E\_ADDRINUSE.⌋ ()

E\_NOT\_OK⌋ (SRS\_Eth\_00045)

44 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

45 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**8.3.2.3 TcpIp\_TcpConnect [SWS\_TCPIP\_00022]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

**8.3.2.4 TcpIp\_TcpListen [SWS\_TCPIP\_00023]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Service name:* TcpIp\_TcpListen

*Sync/Async:* Asynchronous

)

None

*Parameters (inout):*

*Return value:*

⌋ ()

*Service name:* TcpIp\_TcpConnect

)

None

*Sync/Async:* Asynchronous

*Syntax:* Std\_ReturnType TcpIp\_TcpConnect(

the configured peer.

socket specified with parameter RemoteAddrPtr.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_TcpListen(

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource.

Std\_ReturnType E\_OK: The request has been accepted

remoteAddrPtr found.

[SWS\_TCPIP\_00112]⌈ The service TcpIp\_TcpConnect() shall establish a TCP

[SWS\_TCPIP\_00129]⌈ ⌈If development error detection is enabled and the

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

this listen connection.

Std\_ReturnType E\_OK: The request has been accepted

*Description:* By this API service the TCP/IP stack is requested to listen on the TCP socket specified by the socket identifier.

SocketId Socket identifier of the related local socket resource.

not configured to be a server socket.

MaxChannels Maximum number of new parallel connections established on

E\_NOT\_OK: The request has not been accepted, the socket is

raise the development error code TCPIP\_E\_PARAM\_POINTER.⌋ ()

uint16 MaxChannels

*Description:* By this API service the TCP/IP stack is requested to establish a TCP connection to

connection between the local socket specified by parameter SocketId and the remote

parameter RemoteAddrPtr equals NULL\_PTR, the TcpIp\_TcpConnect function shall

const TcpIp\_SockAddrType\* RemoteAddrPtr

RemoteAddrPtr IP address and port of the remote host to connect to.

E\_NOT\_OK: The request has not been accepted, e.g. connection is already established or no route to destination specified by

46 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

CtrlIdx EthIf controller index to identify the communication network where the TcpIp state is requested.

[SWS\_TCPIP\_00113]⌈ The service TcpIp\_TcpListen() shall put the socket specified by SocketId to the listen state (i.e. local socket is listening for incoming connections).

[SWS\_TCPIP\_00114]⌈ TcpIp shall derive a separate socket from the listen socket to establish a new connection from an incoming connection request on the listen socket and limit the number of new parallel connections to the value specified by

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource.

*Description:* By this API service the reception of socket data is confirmed to the TCP/IP stack.

[SWS\_TCPIP\_00115]⌈ The service TcpIp\_TcpReceived() shall increase the TCP receive window of the socket specified by SocketId considering the number of finally

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

Length Number of bytes finally consumed by the upper layer.

E\_NOT\_OK: The request has not been accepted

⌋ ()

MaxChannels.⌋ ()

**8.3.2.5 TcpIp\_TcpReceived**

*Service name:* TcpIp\_TcpReceived

)

None

consumed bytes specified by Length.⌋ ()

*Service name:* TcpIp\_RequestComMode

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType TcpIp\_RequestComMode( uint8 CtrlIdx,

*Return value:* Std\_ReturnType E\_OK: Service accepted

TcpIp\_StateType State

State Requested TcpIp state.

**8.3.2.6 TcpIp\_RequestComMode**

*Sync/Async:* Asynchronous

*Syntax:* Std\_ReturnType TcpIp\_TcpReceived(

uint32 Length

**[SWS\_TCPIP\_00024]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

**[SWS\_TCPIP\_00070]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Parameters (inout):*

⌋ ()

E\_NOT\_OK: Service denied *Description:* By this API service the TCP/IP stack is requested to change the TcpIp state of the communication network identified by EthIf controller index.

[SWS\_TCPIP\_00071]⌈ If TCPIP\_STATE\_ONLINE is requested, the TcpIp module shall initiate activation of the TcpIp communication on the related EthIf controller (e.g.

[SWS\_TCPIP\_00072]⌈ If TCPIP\_STATE\_OFFLINE is requested, the TcpIp module shall initiate deactivation of the TcpIp communication on the related EthIf controller

[SWS\_TCPIP\_00074]⌈ If TCPIP\_STATE\_ONHOLD is requested, the TcpIp module shall set the TcpIp communication to on hold, i.e. new transmit requests shall not be

TCPIP\_STATE\_STARTUP or TCPIP\_STATE\_SHUTDOWN are intermediate states arising from requesting TCPIP\_STATE\_OFFLINE or TCPIP\_STATE\_ONLINE.

> TcpIp\_LocalAddrIdType LocalAddrId, TcpIp\_IpAddrAssignmentType Type,

const TcpIp\_SockAddrType\* LocalIpAddrPtr,

const TcpIp\_SockAddrType\* DefaultRouterPtr

LocalAddrId IP address index specifying the IP address for which an

Type Type of IP address assignment which shall be initiated LocalIpAddrPtr Pointer to structure containing the IP address which shall be

assigned to the EthIf controller indirectly specified via

Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC, can be set to

assignment shall be initiated.

start IP-Address assignment according to the configured IP address assignment

(e.g. close all sockets using the specified EthIf controller).⌋ ()

[SWS\_TCPIP\_00089]⌈ If TCPIP\_STATE\_STARTUP or

<span id="page-46-0"></span>Requesting these intermediate states is not useful.

**8.3.3.1 TcpIp\_RequestIpAddrAssignment**

)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service name:* TcpIp\_RequestIpAddrAssignment

**[SWS\_TCPIP\_00037]** ⌈

*Service ID[hex]:* 0x0A

*Parameters (in):*

**8.3.3 Extended Communication Control and Information**

uint8 Netmask,

accepted, but sockets and assigned IP addresses shall be kept.⌋ ()

TCPIP\_STATE\_SHUTDOWN is requested as state the function TcpIp\_RequestComMode shall abort with E\_NOT\_OK and report TCPIP\_E\_INV\_ARG if development error detection is enabled.⌋ ()

Note: According to [SWS\_TCPIP\_00075] and [SWS\_TCPIP\_00077]

*Syntax:* Std\_ReturnType TcpIp\_RequestIpAddrAssignment(

⌋ ()

policy for the EthIf controller).⌋ ()

47 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

LocalAddrId.

48 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

NULL\_PTR otherwise.

NULL\_PTR otherwise.

*Description:* By this API service the local IP address assignment for the IP address specified by

[SWS\_TCPIP\_00116]⌈ The service TcpIp\_RequestIpAddrAssignment() shall

initiate the local IP address assignment according to the IP address table entry

[SWS\_TCPIP\_00079]⌈ In case TcpIp\_RequestIpAddrAssignment() is called with

TcpIpStaticIpAddressConfig container is configured for the LocalAddr specified by parameter LocalAddrId, TcpIp shall assign the IP address, netmask and default router specified by parameter LocalIpAddrPtr, Netmask and DefaultRouterPtr as soon as TCPIP\_STATE\_ONLINE is requested or immediately if already requested.⌋

[SWS\_TCPIP\_00080]⌈ In case a multicast address is assigned, TcpIp shall derive the related physical address from the multicast IP address and add the derived

[SWS\_TCPIP\_00299]⌈ In case TcpIp\_RequestIpAddrAssignment() is called with parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_ALL, the IP address assignment for the IP address table entry specified by LocalAddId shall be initiated for all configured TcpIpAssignmentMethods with TcpIpAssignmentTrigger set to

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_MANUAL, TcpIp

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_MANUAL, TcpIp

parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC and no

address to the Eth MAC address filter by calling EthIf\_UpdatePhys-

[SWS\_TCPIP\_00195]⌈ If TcpIp\_RequestIpAddrAssignment is called for a

[SWS\_TCPIP\_00196]⌈ If TcpIp\_ ReleaseIpAddrAssignment is called for a

AddrFilter() with action set to ETH\_ADD\_TO\_FILTER.⌋ ()

shall consider the related assignment as available.⌋ ()

shall consider the related assignment as unavailable.⌋ ()

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

specified by LocalAddId using the method specified by Type.⌋ ()

LocalAddrId shall be initiated.

*Parameters (inout):*

⌋ ()

()

*Parameters (out):* None

TCPIP\_MANUAL.⌋ ()

None

in CIDR Notation.

Netmask Network mask of IPv4 address or address prefix of IPv6 address

set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC. DefaultRouterPtrPointer to structure containing the IP address of the default router

E\_NOT\_OK: The request has not been accepted

(gateway) which shall be assigned.

Note: This parameter is only used in case the parameter Type is

Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC, can be set to

49 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

E\_NOT\_OK: switch port could not be initialized

[SWS\_TCPIP\_00197]⌈ TcpIpAddrAssignments configured with

TcpIp shall reject the request and return E\_NOT\_OK.⌋ ()

TcpIp shall reject the request and return E\_NOT\_OK.⌋ ()

**8.3.3.2 TcpIp\_ReleaseIpAddrAssignment**

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service name:* TcpIp\_ReleaseIpAddrAssignment

**[SWS\_TCPIP\_00078]** ⌈

*Service ID[hex]:* 0x0B

*Parameters (out):* None

specified by LocalAddId.⌋ ()

**[SWS\_TCPIP\_00215]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

**8.3.3.3 TcpIp\_ResetIpAssignment**

*Service name:* TcpIp\_ResetIpAssignment

*Sync/Async:* Synchronous /Asynchronous

None

)

*Reentrancy:* Non Reentrant

void

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Resets all learned IP-addresses to invalid values.

*Parameters (inout):*

⌋ ()

TcpIpAssignmentTrigger set to TCPIP\_AUTOMATIC shall always be available.⌋ ()

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_AUTOMATIC,

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_AUTOMATIC,

TcpIp\_LocalAddrIdType LocalAddrId

*Parameters (in):* LocalAddrId IP address index specifying the IP address for which an

assignment shall be released.

*Description:* By this API service the local IP address assignment for the IP address specified by

[SWS\_TCPIP\_00117]⌈ The service TcpIp\_ReleasepAddrAssignment() shall

release the local IP address assignment related to the IP address table entry

E\_NOT\_OK: The request has not been accepted

[SWS\_TCPIP\_00198]⌈ If TcpIp\_RequestIpAddrAssignment is called for a

[SWS\_TCPIP\_00199]⌈ If TcpIp\_ReleaseIpAddrAssignment is called for a

*Syntax:* Std\_ReturnType TcpIp\_ReleaseIpAddrAssignment(

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

LocalAddrId shall be released.

*Syntax:* Std\_ReturnType TcpIp\_ResetIpAssignment(

50 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* By this API service the TCP/IP stack sends an ICMP message according to the

[SWS\_TCPIP\_00118]⌈ The service TcpIp\_IcmpTransmit() shall (a) construct an ICMP message according to the parameters Type, Code, DataLength and DataPtr and (b) transmit the ICMP message using the local IP address and EthIf controller

[SWS\_TCPIP\_00216]⌈ The service TcpIp\_ResetIpAssignment() shall reset all persistently stored IP addresses in the NvMBlock (see **[ECUC\\_TcpIp\\_00184 :](#page-145-2)** *)* to

started, the related address assignment method are started to obtain new IP

*Note:* The next time the TcpIpAddrAssignments configured with TCPIP\_STORE are

[SWS\_TCPIP\_00217]⌈ The service TcpIp\_ResetIpAssignment() shall be pre

TcpIpResetIPAssignmentApi (see **[ECUC\\_TcpIp\\_00182 :](#page-83-0)** ).⌋ (*SRS\_Eth\_00087*)

TcpIp\_LocalAddrIdType LocalIpAddrId, const TcpIp\_SockAddrType\* RemoteAddrPtr,

LocalIpAddrId IP address identifier representing the local IP address and EthIf

Ttl Time to live value to be used for the ICMP message. If 0 is specified the default value shall be used.

DataPtr Pointer to data which shall be sent as ICMP message data

RemoteAddrPtr pointer to struct representing the remote address

Type type field value to be used in the ICMP message

remaining ICMP message data) Code code field value to be used in the ICMP message

controller which shall be used for transmission of the ICMP

(Note: the value of the type field determines the format of the

E\_OK The ICMP message has been sent successfully

E\_NOT\_OK The ICMP message was not sent.

invalid values (e.g. to 0.0.0.0 for IPv4 addresses).⌋ (*SRS\_Eth\_00087*)

compile time configurable On/Off by the configuration parameter:

*Syntax:* Std\_ReturnType TcpIp\_IcmpTransmit(

uint8 Ttl, uint8 Type, uint8 Code,

uint16 DataLength, const uint8\* DataPtr

message.

DataLength length of ICMP message

Std\_ReturnType Result of operation

specified parameters.

⌋ ()

addresses.

**8.3.3.4 TcpIp\_IcmpTransmit**

*Service name:* TcpIp\_IcmpTransmit

)

None

**[SWS\_TCPIP\_00039]** ⌈

*Service ID[hex]:* 0x0C

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

51 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_LocalAddrIdType LocalIpAddrId,

specified by LocalIpAddrId to the destination specified by RemoteAddrPtr using a

TcpIp\_LocalAddrIdType LocalIpAddrId, const TcpIp\_SockAddrType\* RemoteAddrPtr,

LocalIpAddrId IP address identifier representing the local IP address and EthIf

HopLimit Hop Limit value to be used for the ICMPv6 message. If 0 is specified the default value shall be used. Type type field value to be used in the ICMPv6 message.

DataPtr Pointer to data which shall be sent as ICMPv6 message data

RemoteAddrPtr pointer to struct representing the remote address

remaining ICMPv6 message data) Code code field value to be used in the ICMPv6 message

*Description:* By this API service the TCP/IP stack sends an ICMPv6 message according to the

[SWS\_TCPIP\_00230] ⌈ The service TcpIp\_IcmpV6Transmit() shall (a) construct an ICMPv6 message according to the parameters Type, Code, DataLength and DataPtr and (b) transmit the ICMPv6 message using the local IP address and EthIf controller specified by LocalIpAddrId to the destination specified by RemoteAddrPtr using a

controller which shall be used for transmission of the ICMPv6

(Note: the value of the type field determines the format of the

E\_OK: The ICMPv6 message has been sent successfully

E\_NOT\_OK: The ICMPv6 message was not sent.

time to live value according to the parameter Ttl.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_IcmpV6Transmit(

uint8 HopLimit, uint8 Type, uint8 Code,

uint16 DataLength, const uint8\* DataPtr

message.

DataLength length of ICMPv6 message

Std\_ReturnType Result of operation

specified parameters.

Hop Limit value according to the parameter HopLimit.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_DhcpReadOption(

uint8 Option, uint8\* DataLength, uint8\* DataPtr

**8.3.3.5 TcpIp\_IcmpV6Transmit**

*Service name:* TcpIp\_IcmpV6Transmit

)

None

**8.3.3.6 TcpIp\_DhcpReadOption**

*Service name:* TcpIp\_DhcpReadOption

**[SWS\_TCPIP\_00040]** ⌈

**[SWS\_TCPIP\_00187]** ⌈

*Service ID[hex]:* 0x18

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

LocalIpAddrId IP address identifier representing the local IP address and EthIf controller for which the DHCP option shall be read.

Option DHCP option according to IEFT RfC 2132, e.g. hostname

buffer.

Std\_ReturnType Result of operation

[SWS\_TCPIP\_00233]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00234]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpReadOption() shall raise the development error

[SWS\_TCPIP\_00235]⌈ If development error detection is enabled:

buffer is large enough for the requested option). If the check fails,

check fails, TcpIp\_DhcpReadOption() shall raise the development error

*Parameters (out):* DataPtr Pointer to memory containing DHCP option data

*Description:* By this API service the TCP/IP stack retrieves DHCP option data identified by parameter option for already received DHCP options.

TcpIp\_DhcpReadOption() shall check if the parameter LocalIpAddrId is valid. If the

TcpIp\_DhcpReadOption() shall check if the parameter Option is valid. If the check

TcpIp\_DhcpReadOption() shall check if the parameter DataLength is valid (i.e. the

TcpIp\_DhcpReadOption() shall raise the development error TCPIP\_E\_INV\_ARG.⌋

specified by LocalIpAddrId, TcpIp\_DhcpReadOption() shall copy this option into the buffer provided by DataPtr, set the parameter DataLength to the length of the option

[SWS\_TCPIP\_00237]⌈ If the requested option has not been set for the address specified by LocalIpAddrId, TcpIp\_DhcpReadOption() shall set the parameter DataLength to zero, leave the buffer provided by DataPtr unchanged and return

[SWS\_TCPIP\_00236]⌈ If the requested option has been set for the address

DataLength As input parameter, contains the length of the provided data

E\_OK requested data retrieved successfully. E\_NOT\_OK requested data could not be retrieved.

Will be overwritten with the length of the actual data.

52 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_LocalAddrIdType LocalIpAddrId,

)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00066*)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00066*)

and return E\_OK.⌋ (*SRS\_Eth\_00066*)

**8.3.3.7 TcpIp\_DhcpV6ReadOption**

*Service name:* TcpIp\_DhcpV6ReadOption

*Syntax:* Std\_ReturnType TcpIp\_DhcpV6ReadOption(

uint16 Option, uint16\* DataLength,

E\_OK.⌋ (*SRS\_Eth\_00066*)

**[SWS\_TCPIP\_00189]** ⌈

*Service ID[hex]:* 0x0D

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00066)

(*SRS\_Eth\_00066*)

LocalIpAddrId IP address identifier representing the local IP address and EthIf controller for which the DHCPv6 option shall be read.

Will be overwritten with the length of the actual data.

Option DHCP option according to IEFT RfC 3315, e.g. hostname

DataLength As input parameter, contains the length of the provided data

E\_OK: requested data retrieved successfully. E\_NOT\_OK: requested data could not be retrieved.

53 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_LocalAddrIdType LocalIpAddrId,

uint8\* DataPtr

buffer.

Std\_ReturnType Result of operation

[SWS\_TCPIP\_00238]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00239]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpV6ReadOption() shall raise the development error

[SWS\_TCPIP\_00240]⌈ If development error detection is enabled:

buffer is large enough for the requested option). If the check fails,

check fails, TcpIp\_DhcpV6ReadOption() shall raise the development error

*Parameters (out):* DataPtr Pointer to memory containing DHCPv6 option data

*Description:* By this API service the TCP/IP stack retrieves DHCPv6 option data identified by parameter option for already received DHCPv6 options.

TcpIp\_DhcpV6ReadOption() shall check if the parameter LocalIpAddrId is valid. If the

TcpIp\_DhcpV6ReadOption() shall check if the parameter Option is valid. If the check

TcpIp\_DhcpV6ReadOption() shall check if the parameter DataLength is valid (i.e. the

TcpIp\_DhcpV6ReadOption() shall raise the development error TCPIP\_E\_INV\_ARG.

specified by LocalIpAddrId, TcpIp\_DhcpV6ReadOption() shall copy this option into the buffer provided by DataPtr, set the parameter DataLength to the length of the

[SWS\_TCPIP\_00242]⌈ If the requested option has not been set for the address specified by LocalIpAddrId, TcpIp\_DhcpV6ReadOption() shall set the parameter DataLength to zero, leave the buffer provided by DataPtr unchanged and return

[SWS\_TCPIP\_00241]⌈ If the requested option has been set for the address

)

TCPIP\_E\_INV\_ARG.⌋ (*SRS\_Eth\_00066*)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00066*)

option and return E\_OK.⌋ (*SRS\_Eth\_00066*)

*Service ID[hex]:* 0x19

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00066)

⌋ (*SRS\_Eth\_00066*)

E\_OK.⌋ (*SRS\_Eth\_00066*)

**[SWS\_TCPIP\_00020]** ⌈

**8.3.3.8 TcpIp\_DhcpWriteOption**

*Service name:* TcpIp\_DhcpWriteOption

*Syntax:* Std\_ReturnType TcpIp\_DhcpWriteOption(

LocalIpAddrId IP address identifier representing the local IP address and EthIf controller for which the DHCP option shall be written.

E\_NOT\_OK DHCP option data could not be written.

Option DHCP option according to IEFT RfC 2132, e.g. hostname

DataPtr Pointer to memory containing DHCP option data

E\_OK no error occured.

*Description:* By this API service the TCP/IP stack writes the DHCP option data identified by

TcpIp\_DhcpWriteOption() shall check if the parameter LocalIpAddrId is valid. If the

TcpIp\_DhcpWriteOption() shall check if the parameter Option is valid. If the check

TcpIp\_DhcpWriteOption() shall check if the parameter DataLength is valid (i.e. the length of the provided option is not larger than supported by the protocol). If the

[SWS\_TCPIP\_00246]⌈ If the length indicated by DataLength is larger than zero TcpIp\_DhcpWriteOption() shall set the option identified by Option to the value

[SWS\_TCPIP\_00247]⌈ If the length indicated by DataLength is equal to zero

specified by LocalIpAddrId and return E\_OK.⌋ (*SRS\_Eth\_00065*)

*Syntax:* Std\_ReturnType TcpIp\_DhcpV6WriteOption(

provided by DataPtr internally for the address specified by LocalIpAddrId and return

TcpIp\_DhcpWriteOption() shall unset the option identified by Option for the address

54 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

uint8 Option, uint8 DataLength, const uint8\* DataPtr

DataLength length of DHCP option data

Std\_ReturnType Result of operation

[SWS\_TCPIP\_00243]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00244]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpWriteOption() shall raise the development error

[SWS\_TCPIP\_00245]⌈ If development error detection is enabled:

check fails, TcpIp\_DhcpWriteOption() shall raise the development error

check fails, TcpIp\_DhcpWriteOption() shall raise the development error

)

None

parameter option.

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG.⌋ (*SRS\_Eth\_00065*)

E\_OK.⌋ (*SRS\_Eth\_00065*)

**[SWS\_TCPIP\_00190]** ⌈

**8.3.3.9 TcpIp\_DhcpV6WriteOption**

*Service name:* TcpIp\_DhcpV6WriteOption

*Service ID[hex]:* 0x0E

*Parameters (out):* None

⌋ (SRS\_Eth\_00065)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

55 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_LocalAddrIdType LocalIpAddrId,

DataLength length of DHCPv6 option data

Std\_ReturnType Result of operation

[SWS\_TCPIP\_00248]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00249]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

[SWS\_TCPIP\_00250]⌈ If development error detection is enabled:

check fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

LocalIpAddrId IP address identifier representing the local IP address and EthIf

Option DHCP option according to IEFT RfC 3315, e.g. hostname

DataPtr Pointer to memory containing DHCPv6 option data

E\_OK: no error occured.

*Description:* By this API service the TCP/IP stack writes the DHCPv6 option data identified by

TcpIp\_DhcpV6WriteOption() shall check if the parameter LocalIpAddrId is valid. If the

TcpIp\_DhcpV6WriteOption() shall check if the parameter Option is valid. If the check

TcpIp\_DhcpV6WriteOption() shall check if the parameter DataLength is valid (i.e. the

length of the provided option is not larger than supported by the protocol). If the check fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

[SWS\_TCPIP\_00251]⌈ If the length indicated by DataLength is larger than zero TcpIp\_DhcpV6WriteOption() shall set the option identified by Option to the value provided by DataPtr internally for the address specified by LocalIpAddrId and return

[SWS\_TCPIP\_00252]⌈ If the length indicated by DataLength is equal to zero TcpIp\_DhcpV6WriteOption() shall unset the option identified by Option for the address specified by LocalIpAddrId and return E\_OK.⌋ (*SRS\_Eth\_00065*)

controller for which the DHCPv6 option shall be written.

E\_NOT\_OK: DHCPv6 option data could not be written.

uint16 Option, uint16 DataLength, const uint8\* DataPtr

)

None

parameter option.

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG.⌋ (*SRS\_Eth\_00065*)

**8.3.3.10 TcpIp\_ChangeParameter**

*Service name:* TcpIp\_ChangeParameter

E\_OK.⌋ (*SRS\_Eth\_00065*)

**[SWS\_TCPIP\_00016]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (out):* None

⌋ (SRS\_Eth\_00065)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

56 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Syntax:* Std\_ReturnType TcpIp\_ChangeParameter(

)

None

socket.

**8.3.3.11 TcpIp\_GetIpAddr**

*Service name:* TcpIp\_GetIpAddr

)

**[SWS\_TCPIP\_00032]** ⌈

*Service ID[hex]:* 0x10

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

type) specified by ParameterValue for the SocketId.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_GetIpAddr(

uint8\* NetmaskPtr,

*Service ID[hex]:* 0x0F

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

TcpIp\_SocketIdType SocketId, TcpIp\_ParamIdType ParameterId, const uint8\* ParameterValue

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value:* Std\_ReturnType E\_OK: The parameter has been changed successfully.

*Description:* By this API service the TCP/IP stack is requested to change a parameter of a

[SWS\_TCPIP\_00119]⌈ The service TcpIp\_ChangeParameter() shall change the parameter specified by ParameterId with the value (casted to the respective data

> TcpIp\_LocalAddrIdType LocalAddrId, TcpIp\_SockAddrType\* IpAddrPtr,

TcpIp\_SockAddrType\* DefaultRouterPtr

*Parameters (in):* LocalAddrId Local address identifier referring to the local IP address which shall be obtained.

value and shall not be used.

arbitrary value).

Std\_ReturnType Result of operation

*Parameters (out):* NetmaskPtr Pointer to memory where Network mask of IPv4 address or

IpAddrPtr Pointer to a struct where the IP address shall be stored.

DefaultRouterPtrPointer to struct where the IP address of the default router

E\_OK: The request was successful

The struct member domain shall be set to the desired

TcpIp\_DomainType and it shall be ensured that the struct is large enough to store an address of the selected type (INET or INET6). Struct members not related to the IP address are of arbitrary

(gateway) is stored (struct member "port" is not used and of

The struct must be of the same type and size as IpAddrPtr.

address prefix of IPv6 address in CIDR Notation is stored

IpAddrPtr and the local domain type do not match

E\_NOT\_OK: The request was not successful, e.g. domain in

E.g. the Nagle algorithm may be controlled by this API.

SocketId Socket identifier of the related local socket resource.

ParameterValue Pointer to memory containing the new parameter value

E\_NOT\_OK: The parameter could not be changed.

ParameterId Identifier of the parameter to be changed

57 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Parameters (in):* CtrlIdx EthIf controller index to identify the related ARP/NDP table.

IpAddrPtr specifies the IP address for which the physical address shall

const TcpIp\_SockAddrType\* IpAddrPtr,

*Description:* Obtains the local IP address actually used by LocalAddrId, the netmask and

domain set in IpAddrPtr does not match the TcpIp\_DomainType of the selected local address and return E\_NOT\_OK. If development error detection is enabled, the

[SWS\_TCPIP\_00205]⌈ TcpIp\_GetIpAddr() shall refuse the request if the

[SWS\_TCPIP\_00206]⌈ TcpIp\_GetIpAddr() shall refuse the request if the domain set in IpAddrPtr does not match the domain set in DefaultRouterPtr and return E\_NOT\_OK. If development error detection is enabled, the service

TcpIp\_GetIpAddr() shall also raise the development error TCPIP\_E\_INV\_ARG.⌋

TcpIp\_LocalAddrIdType LocalAddrId,

*Parameters (in):* LocalAddrId Local address identifier implicitely specifing the EthIf controller for

*Parameters (out):* PhysAddrPtr Pointer to the memory where the physical source address (MAC

specified via IpAddrId. *Description:* Obtains the physical source address used by the EthIf controller implicitly

which the physical address shall be obtained.

E\_NOT\_OK The request was not successful, e.g. no unique Ctrl

address) in network byte order is stored

E\_OK The request was successful

service TcpIp\_GetIpAddr() shall also raise the development error

default router

⌋ ()

()

TCPIP\_E\_INV\_ARG.⌋ ()

**[SWS\_TCPIP\_00033]** ⌈

*Service ID[hex]:* 0x11

*Parameters (inout):*

*Return value:*

**[SWS\_TCPIP\_00137]** ⌈

*Service ID[hex]:* 0x16

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.3.12 TcpIp\_GetPhysAddr**

*Service name:* TcpIp\_GetPhysAddr

)

None

**8.3.3.13 TcpIp\_GetRemotePhysAddr**

*Service name:* TcpIp\_GetRemotePhysAddr

)

*Syntax:* Std\_ReturnType TcpIp\_GetPhysAddr(

uint8\* PhysAddrPtr

Std\_ReturnType Result of operation

*Syntax:* TcpIp\_ReturnType TcpIp\_GetRemotePhysAddr( uint8 CtrlIdx,

> uint8\* PhysAddrPtr, boolean initRes

specified via LocalAddrId.

58 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* TcpIp\_GetCtrlIdx returns the index of the controller related to LocalAddrId.

be retrieved

network byte order.

*Description:* TcpIp\_GetRemotePhysAddr queries the IP/physical address translation table

[SWS\_TCPIP\_00138]⌈ TcpIp\_GetRemotePhysAddr shall lookup the physical address for the IP address specified by IpAddrPtr at the IP/physical address

(1) If the physical address is already known, PhysAddrPtr shall be set to the related

(2) Otherwise it shall (a) initiate an address resolution if parameter initRes is set to TRUE and (b) return with TCPIP\_E\_PHYS\_ADDR\_MISS. PhysAddrPtr is not

[SWS\_TCPIP\_00139]⌈ TcpIp\_GetRemotePhysAddr shall immediately return with TCPIP\_E\_NOT\_OK if it is called with an IP address that is not part of the same sub network as the local address currently assigned to the controller identified by CtrlIdx.

TcpIp\_LocalAddrIdType LocalAddrId,

*Parameters (in):* LocalAddrId Local address identifier implicitely specifing the EthIf controller that shall be returned.

*Parameters (out):* CtrlIdxPtr Pointer to the memory where the index of the controller related to LocalAddrId is stored

E\_OK the request was successful

E\_NOT\_OK the request was not successful.

initiated on the local network.

translation table related to the controller identified by CtrlIdx.

*Syntax:* Std\_ReturnType TcpIp\_GetCtrlIdx(

uint8\* CtrlIdxPtr

Std\_ReturnType Result of operation

physical address and the function shall return with TCPIP\_E\_OK.

*Parameters (inout):*

*Parameters (out):*

updated in this case.⌋ ()

**8.3.3.14 TcpIp\_GetCtrlIdx**

*Service name:* TcpIp\_GetCtrlIdx

)

None

**[SWS\_TCPIP\_00140]** ⌈

*Service ID[hex]:* 0x17

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Return value:*

⌋ ()

⌋ ()

None

initRes specifies if the address resolution shall be initiated (TRUE) or

specified IP address is currently unknown.

PhysAddrPtr Pointer to the memory where the physical address (MAC

TcpIp\_ReturnType TCPIP\_E\_OK: specified IP address resolved, physical address provided via PhysAddrPtr

specified by CtrlIdx and returns the physical address related to the IP address specified by IpAddrPtr. In case no physical address can be retrieved and parameter initRes is TRUE, address resolution for the specified IP address is

not (FALSE) in case the physical address related to the

address) related to the specified IP address is stored in

TCPIP\_E\_PHYS\_ADDR\_MISS: physical address currently unknown (address resolution initiated if initRes set to TRUE)

59 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00141][⌈ TcpIp\_GetCtrlIdx shall return the index of the controller

⌋ ()

related to LocalAddrId.⌋ ()

**[SWS\_TCPIP\_91002]** ⌈

*Service ID[hex]:* 0x1d

*Parameters (inout):*

*Return value:*

⌋ ()

E\_OK.⌋ ()

**[SWS\_TCPIP\_91001]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.3.15 TcpIp\_GetArpCacheEntries**

*Service name:* TcpIp\_GetArpCacheEntries

)

*Syntax:* Std\_ReturnType TcpIp\_GetArpCacheEntries( uint8 ctrlIdx,

uint32\* numberOfElements,

TcpIp\_ArpCacheEntryType\* entryListPtr

*Parameters (in):* ctrlIdx EthIf controller index to identify the related ARP table.

*Parameters (out):* entryListPtr Pointer to memory where the list of cache entries shall be stored.

*Description:* Copies entries from the physical address cache of the IPv4 instance that is active

numberOfElements set to zero, TcpIp shall set the parameter numberOfElements to the number of valid entries in the physical address cache related to ctrlIdx, leave the

TcpIp\_GetArpCacheEntries() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by entryListPtr, set the parameter numberOfElements to the number of copied elements and return

[SWS\_TCPIP\_00271]⌈ TcpIp\_GetArpCacheEntries() shall only consider entryListPtr set to NULL\_PTR as valid if numberOfElements is set to zero.⌋ ()

[SWS\_TCPIP\_00272]⌈ If TcpIp\_GetArpCacheEntries() is called with

buffer provided by entryListPtr unchanged and return E\_OK.⌋ ()

[SWS\_TCPIP\_00273]⌈ If the numberOfElements is greater zero,

**8.3.3.16 TcpIp\_GetNdpCacheEntries**

numberOfElements In: Maximum number of entries that can be stored in

on the EthIf controller specified by ctrlIdx into a user provided buffer. The function

numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. EntryListPtr may be NULL\_PTR in this case.

Out: Number of entries written to output entryListPtr (Number of all entries in the cache if input value is 0).

E\_NOT\_OK: physical address cache could not be read

(i.e. no IPv4 instance active on this controller)

output entryListPtr.

Std\_ReturnType E\_OK: physical address cache could be read.

will copy all or numberOfElements into the output list. If input value of

60 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

MeasurementResetNeeded Flag to trigger a reset of the measurement

TcpIp\_MeasurementIdxType MeasurementIdx,

*Service name:* TcpIp\_GetNdpCacheEntries

)

*Service ID[hex]:* 0x1c

*Parameters (inout):*

*Return value:*

⌋ ()

E\_OK.⌋ ()

**[SWS\_TcpIp\_91006]** ⌈

*Service ID[hex]:* 0x45

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType TcpIp\_GetNdpCacheEntries( uint8 ctrlIdx,

uint32\* numberOfElements,

TcpIp\_NdpCacheEntryType\* entryListPtr

*Parameters (in):* ctrlIdx EthIf controller index to identify the related NDP table.

*Parameters (out):* entryListPtr Pointer to memory where the list of cache entries shall be stored.

*Description:* Copies entries from the physical address cache of the IPv6 instance that is active

numberOfElements set to zero, TcpIp shall set the parameter numberOfElements to the number of valid entries in the physical address cache related to ctrlIdx, leave the

TcpIp\_GetNdpCacheEntries() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by entryListPtr, set the parameter numberOfElements to the number of copied elements and return

[SWS\_TCPIP\_00274]⌈ TcpIp\_GetNdpCacheEntries() shall only consider entryListPtr set to NULL\_PTR as valid if numberOfElements is set to zero.⌋ ()

[SWS\_TCPIP\_00275]⌈ If TcpIp\_GetNdpCacheEntries() is called with

buffer provided by entryListPtr unchanged and return E\_OK.⌋ ()

[SWS\_TCPIP\_00276]⌈ If the numberOfElements is greater zero,

*Syntax:* Std\_ReturnType TcpIp\_GetAndResetMeasurementData(

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

*Parameters (in):* MeasurementIdx Data index of measurement data

**8.3.3.17 TcpIp\_GetAndResetMeasurementData**

*Service name:* TcpIp\_GetAndResetMeasurementData

)

numberOfElements In: Maximum number of entries that can be stored in

on the EthIf controller specified by ctrlIdx into a user provided buffer. The function

numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. EntryListPtr may be NULL\_PTR in this case.

Out: Number of entries written to output entryListPtr (Number of all entries in the cache if input value is 0).

E\_NOT\_OK: physical address cache could not be read

(i.e. no IPv6 instance active on this controller)

output entryListPtr.

Std\_ReturnType E\_OK: physical address cache could be read.

will copy all or numberOfElements into the output list. If input value of

data

all MeasurementIdx's at once is not supported. TCPIP\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for

measurement data

E\_NOT\_OK: failed

*Parameters (out):* MeasurementDataPtr Reference to data buffer, where to copy

*Description:* Allows to read and reset detailed measurement data for diagnostic purposes. Get

[SWS\_TCPIP\_00284] ⌈ The function TcpIp\_GetAndResetMeasurementData shall be

TcpIp\_GetAndResetMeasurementData () shall check that the service TcpIp\_Init () was previously called. If the check fails, TcpIp\_GetAndResetMeasurementData ()

[SWS\_TCPIP\_00295] ⌈ TcpIp\_GetAndResetMeasurementData () shall accept

[SWS\_TCPIP\_00286] ⌈ TcpIp\_GetAndResetMeasurementData ()shall return measurement data for selected measurement index.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00287] ⌈ For measurement index TCPIP\_MEAS\_DROP\_TCP TcpIp\_GetAndResetMeasurementData () shall return the number of all TCP datagrams which cannot be mapped to a valid local IP/Port.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00288] ⌈ For measurement index TCPIP\_MEAS\_DROP\_UDP TcpIp\_GetAndResetMeasurementData () shall return the number of all UDP datagrams which cannot be mapped to a valid local IP/Port.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00289] ⌈ For measurement index TCPIP\_MEAS\_DROP\_IPV4

[SWS\_TCPIP\_00290] ⌈ For measurement index TCPIP\_MEAS\_DROP\_IPV6

[SWS\_TCPIP\_00291] ⌈ TcpIp\_GetAndResetMeasurementData () shall return

datagrams, caused by invalid IP address.⌋ (SRS\_Eth\_00129)

datagrams, caused by invalid IP address.⌋ (SRS\_Eth\_00129)

E\_NOT\_OK if the requested measurement index is not supported.⌋

TcpIp\_GetAndResetMeasurementData () shall return the number of all dropped IPv4

TcpIp\_GetAndResetMeasurementData () shall return the number of all dropped IPv6

MeasurementDataPtr set to NULL\_PTR. In this case the measurement data shall not

*Return value:* Std\_ReturnType E\_OK: successful

MeasurementDataPtr in this case.

TcpIpGetAndResetMeasurementDataApi.⌋ (SRS\_Eth\_00129)

pre compile time configurable On/Off by the configuration parameter:

[SWS\_TCPIP\_00285] ⌈ If development error detection is enabled:

shall raise the development error TCPIP\_E\_UNINIT.⌋ (SRS\_Eth\_00129)

*Parameters (inout):*

⌋ ()

None

be copied.⌋ (SRS\_Eth\_00129)

(SRS\_Eth\_00129)

61 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

62 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00292] ⌈ TcpIp\_GetAndResetMeasurementData () shall additionally reset the measurement data to 0 if the MeasurementResetNeeded is true. The reset

shall be applied after measurement data has been read.⌋ (SRS\_Eth\_00129)

existing measurement data to 0, if MeasurementResetNeeded is true and measurement index is set to TCPIP\_MEAS\_ALL.⌋ (SRS\_Eth\_00129)

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

transmission.

*Description:* This service transmits data via UDP to a remote node. The transmission of the

[SWS\_TCPIP\_00120]⌈ The service TcpIp\_UdpTransmit() shall immediately transmit TotalLength data bytes via UDP and the socket specified by SocketId to a remote socket specified by RemoteAddrPtr according to the sequence diagram

[SWS\_TCPIP\_00121]⌈ DataPtr shall either point to a linear buffer of TotalLength bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service TcpIp\_UdpTransmit() shall either use all data from the linear buffer if

data to be transmitted.

const TcpIp\_SockAddrType\* RemoteAddrPtr,

SocketId Socket identifier of the related local socket resource.

RemoteAddrPtr IP address and port of the remote host to transmit to. TotalLength indicates the payload size of the UDP datagram.

Std\_ReturnType E\_OK: UDP message has been forwarded to EthIf for

permanent error, e.g. message is too long.

data is immediately performed with this function call by forwarding it to EthIf.

DataPtr Pointer to a linear buffer of TotalLength bytes containing the

upper layer via callback <Up>\_CopyTxData().

In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data from

E\_NOT\_OK: UDP message could not be sent because of a

const uint8\* DataPtr,

uint16 TotalLength

⌋ (SRS\_Eth\_00129)

<span id="page-61-0"></span>**8.3.4 Transmission**

**[SWS\_TCPIP\_00025]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

specified in section [9.5.](#page-78-0)⌋ ()

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous

**8.3.4.1 TcpIp\_UdpTransmit**

*Service name:* TcpIp\_UdpTransmit

)

None

*Syntax:* Std\_ReturnType TcpIp\_UdpTransmit(

[SWS\_TCPIP\_00293] ⌈ TcpIp\_GetAndResetMeasurementData () shall reset all

[SWS\_TCPIP\_00294] ⌈ All measurement data which counts data shall not overrun.

63 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

window) and configuration parameter (e.g. Nagle algorithm) .

[SWS\_TCPIP\_00123]⌈ The service TcpIp\_TcpTransmit() shall transmit data via TCP and the socket specified by SocketId to the connected remote socket according

DataPtr is not a NULL\_PTR, or retrieve TotalLength data bytes from the upper layer by calling Up\_CopyTxData() one or multiple times in the context of this service

[SWS\_TCPIP\_00122]⌈ The service TcpIp\_UdpTransmit() shall select the local IP address and port for transmission if the socket specified by SocketId has not been

bound to a local resource via a previous call to TcpIp\_Bind().⌋ ()

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

data to be transmitted.

AvailableLength Available data for transmission in bytes.

DataPtr is a NULL\_PTR.

new data if available).

Std\_ReturnType E\_OK: The request has been accepted

*Description:* This service requests transmission of data via TCP to a remote node. The

transmission of the data is decoupled.

to the sequence diagram specified in section [9.4.](#page-76-0)⌋ ()

function.

SocketId Socket identifier of the related local socket resource.

ForceRetrieve This parameter is only valid if DataPtr is a NULL\_PTR.

DataPtr Pointer to a linear buffer of AvailableLength bytes containing the

upper layer via callback <Up>\_CopyTxData().

retrieved from the upper layer via one or multiple

In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data from

Indicates how the TCP/IP stack retrieves data from upper layer if

TRUE: the whole data indicated by availableLength shall be

<Up>\_CopyTxData() calls within the context of this transmit

FALSE: The TCP/IP stack may retrieve up to availableLength data from the upper layer. It is allowed to retrieve less than availableLength bytes. Note: Not retrieved data will be provided by upper layer with the next call to TcpIp\_TcpTransmit (along with

E\_NOT\_OK: The request has not been accepted, e.g. due to a

lack of buffer space or the socket is not connected.

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive

const uint8\* DataPtr, uint32 AvailableLength, boolean ForceRetrieve

*Syntax:* Std\_ReturnType TcpIp\_TcpTransmit(

otherwise.⌋ ()

**8.3.4.2 TcpIp\_TcpTransmit**

*Service name:* TcpIp\_TcpTransmit

)

None

*Sync/Async:* Asynchronous

**[SWS\_TCPIP\_00050]** ⌈

*Service ID[hex]:* 0x13

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

64 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* By this API service the TCP/IP stack gets an indication and the data of a received

[SWS\_TCPIP\_00124]⌈ DataPtr shall either point to a linear buffer of

context of this service otherwise.⌋ ()

**8.4 Call-back notifications**

*Service name:* TcpIp\_RxIndication

)

None

frame.

*Syntax:* void TcpIp\_RxIndication(

**8.4.1 TcpIp\_RxIndication**

**[SWS\_TCPIP\_00029]** ⌈

*Service ID[hex]:* 0x14

*Parameters (out):* None *Return value:* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

TcpIp may retrieve less data then available).⌋ ()

<span id="page-63-0"></span>window) and configuration parameter (e.g. Nagle algorithm).

<span id="page-63-1"></span>callback functions shall be provided in the file TcpIp\_Cbk.h.

uint8 CtrlIdx,

uint16 LenByte

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr,

CtrlIdx Index of the EthIf controller.

LenByte Length of received data.

FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

header is not provided).

order) of received Ethernet frame

PhysAddrPtr pointer to Physical source address (MAC address in network byte

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

AvailableLength bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service TcpIp\_TcpTransmit() shall either use all data from the linear buffer if DataPtr is not a NULL\_PTR, or retrieve up to AvailableLength data bytes from the upper layer by calling Up\_CopyTxData() one or multiple times in the

[SWS\_TCPIP\_00125]⌈ The service TcpIp\_TcpTransmit() shall retrieve exactly AvailableLength bytes from the upper layer if the parameter DataPtr is a NULL\_PTR and ForceRetrieve is TRUE. (If DataPtr is a NULL\_PTR and ForceRetrieve is FALSE,

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive

This is a list of functions provided for other modules. The function prototypes of the

65 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-64-0"></span>**8.5 Scheduled functions**

**8.5.1 Terms and definitions**

**8.5.2 TcpIp\_MainFunction**

*Service name:* TcpIp\_MainFunction

)

*Syntax:* void TcpIp\_MainFunction( void

*Description:* Schedules the TCP/IP stack. (Entry point for scheduling)

<span id="page-64-4"></span>In this chapter all interfaces required from other modules are listed.

This chapter defines all interfaces which are required to fulfill the core functionality of

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status information

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

EthSM\_TcpIpModeIndication This service is called by the TcpIp to report the actual TcpIp state (e.g.

EthIf\_GetPhysAddr Obtains the physical source address used by the indexed controller EthIf\_ProvideTxBuffer Provides access to a transmit buffer of the specified Ethernet controller.

EthIf\_SetPhysAddr Sets the physical source address used by the indexed controller.

ignore the return value.

this callout shall be called.

EthIf\_Transmit Triggers transmission of a previously filled transmit buffer

online, offline).

to the Dem. BSW modules calling Dem\_SetEventStatus can safely

**[SWS\_TCPIP\_00026]** ⌈

*Service ID[hex]:* 0x15

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API function Description*

**[SWS\_TCPIP\_00027]** ⌈

**8.6.2 Optional Interfaces**

<span id="page-64-3"></span>⌋ ()

the module.

<span id="page-64-5"></span>⌋ ()

<span id="page-64-1"></span>reentrant.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

<span id="page-64-2"></span>For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral.*

66 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill an optional functionality

EthIf\_UpdatePhysAddrFilter Update the physical source address to/from the indexed controller filter.

In this chapter all interfaces are listed where the target function could be configured.

The ServiceID of the functions defined in this chapter are specified at the upper layer

Protocol Socket protocol as sub-family of parameter type.

which requires a SocketId.

*Description:* By this API service the TCP/IP stack is requested to allocate a new socket.

[SWS\_TCPIP\_00128]⌈ If development error detection is enabled, the service TcpIp\_<Up>GetSocket() shall check the parameter Domain for being valid and

raise the development error TCPIP\_E\_AFNOSUPPORT if it is invalid.⌋ ()

SocketIdPtr Pointer to socket identifier representing the requested socket.

Note: Each accepted incoming TCP connection also allocates a socket resource.

E\_OK The request has been accepted

This socket identifier must be provided for all further API calls

E\_NOT\_OK The request has not been accepted: no free socket

Note: SocketIdPtr is only valid if return value is E\_OK.

The target function is usually a call-back function. The names of these kind of

If the Ethernet Controller is not capable to do the filtering, the software

of the module.

<span id="page-65-0"></span>⌋ ()

**[SWS\_TCPIP\_00028]** ⌈

*API function Description*

**8.6.3 Configurable interfaces**

module implementing the functions.

*Service name:* TcpIp\_<Up>GetSocket

)

*Parameters (in):* Domain IP address family.

None

**8.6.3.1 TcpIp\_<Up>GetSocket**

**[SWS\_TCPIP\_00018]** ⌈

*Service ID[hex]:* 0x03

*Parameters (inout):*

*Parameters (out):*

⌋ (SRS\_Eth\_00103)

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Det\_ReportError Service to report development errors.

interfaces is not fixed because they are configurable.

*Syntax:* Std\_ReturnType TcpIp\_<Up>GetSocket(

TcpIp\_DomainType Domain, TcpIp\_ProtocolType Protocol, TcpIp\_SocketIdType\* SocketIdPtr

Std\_ReturnType Result of operation

has to do this.

67 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00222]⌈ For each configured TcpIpSocketOwner TcpIp shall provide a separate TcpIp\_<Up>GetSocket API by replacing the tag <Up> with the short name of the TcpIpSocketOwner container. Sockets allocated by a dedicated TcpIp\_<Up>GetSocket API shall be assigned exclusively to the respective upper

const TcpIp\_SockAddrType\* IpAddrPtr,

CtrlIdx EthIf controller index of the related ARP/NDP table.

has been removed (FALSE)

*Description:* This API is called by TcpIp in case of a change in the ARP/NDP table related to

IpAddrPtr specifies the IP address of the changed ARP/NDP table entry PhysAddrPtr specifies the physical address of the changed ARP/NDP table entry valid specifies if the ARP/NDP table entry is added or changed (TRUE) or

const uint8\* PhysAddrPtr,

layer.⌋ (*SRS\_Eth\_00103*)

**[SWS\_TCPIP\_00143]** ⌈

**8.6.3.2 <Up\_PhysAddrTableChg>**

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Service name:* <Up\_PhysAddrTableChg>

*Syntax:* void <Up\_PhysAddrTableChg>(

uint8 CtrlIdx,

boolean valid

the controller specified by CtrlIdx.

68 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* This service gets called if the stack encounters a condition described by the

**8.6.3.3 SocketOwner functions** 

**8.6.3.3.1 <Up\_RxIndication> [SWS\_TCPIP\_00223]** ⌈

*Service name:* <Up\_RxIndication>

)

None

to be called.

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00103)

**8.6.3.3.2 <Up\_TcpIpEvent> [SWS\_TCPIP\_00224]** ⌈

*Service name:* <Up\_TcpIpEvent>

)

None

values in Event.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00103)

*Syntax:* void <Up\_TcpIpEvent>(

*Parameters (inout):*

*Parameters (inout):*

*Syntax:* void <Up\_RxIndication>(

[SWS\_TCPIP\_00220]⌈ For sockets related to a TcpIpSocketOwner with

[SWS\_TCPIP\_00221]⌈ For sockets related to a TcpIpSocketOwner with

names for each of the following configurable interfaces.⌋ (*SRS\_Eth\_00103*)

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

BufPtr Pointer to the received data.

TcpIp\_SocketIdType SocketId,

TcpIp\_EventType Event

*Parameters (in):* SocketId Socket identifier of the related local socket resource.

*Description:* The TCP/IP stack calls this primitive after the reception of data on a socket. The

const uint8\* BufPtr,

uint16 Length

TcpIpSocketOwnerUpperLayerType set to 'SOAD', TcpIp shall replace the tag <Up> with 'SoAd' for each of the following configurable interfaces.⌋ (*SRS\_Eth\_00103*)

TcpIpSocketOwnerUpperLayerType set to 'CDD', TcpIp shall use the configured API

const TcpIp\_SockAddrType\* RemoteAddrPtr,

SocketId Socket identifier of the related local socket resource. RemoteAddrPtr Pointer to memory containing IP address and port of the remote host which sent the data.

Length Data length of the received TCP segment or UDP datagram.

socket identifier along with configuration information determines which module is

Event This parameter contains a description of the event just encountered.

69 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**8.6.3.3.3 <Up\_TxConfirmation>**

*Sync/Async:* Synchronous

*Service name:* <Up\_TxConfirmation>

)

None

peer for TCP.

have been confirmed.

*Syntax:* Std\_ReturnType <Up\_TcpAccepted>(

*Syntax:* void <Up\_TxConfirmation>(

uint16 Length

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource. Length Number of transmitted data bytes.

TcpIp\_SocketIdType SocketId,

Std\_ReturnType Result of operation

server) and a peer connected to it (as client).

TcpIp\_SocketIdType SocketIdConnected, const TcpIp\_SockAddrType\* RemoteAddrPtr

*Description:* The TCP/IP stack calls this function after the data has been acknowledged by the

Caveats: The upper layer might not be able to determine exactly which data bytes

SocketId Socket identifier of the related local socket resource which has been used at TcpIp\_Bind() SocketIdConnected Socket identifier of the local socket resource used for the

In detail: The TCP/IP stack calls this function after a socket was set into the listen state with TcpIp\_TcpListen() and a TCP connection is requested by the peer.

E\_OK upper layer accepts the established connection E\_NOT\_OK upper layer refuses the established connection, TcpIp stack shall close the connection.

established connection.

RemoteAddrPtr IP address and port of the remote host.

*Description:* This service gets called if the stack put a socket into the listen mode before (as

**[SWS\_TCPIP\_00225]** ⌈

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00103)

**8.6.3.3.4 <Up\_TcpAccepted> [SWS\_TCPIP\_00226]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (out):* None

⌋ (SRS\_Eth\_00103)

**[SWS\_TCPIP\_00227]** ⌈

**8.6.3.3.5 <Up\_TcpConnected>**

*Service name:* <Up\_TcpConnected>

*Syntax:* void <Up\_TcpConnected>(

*Parameters (inout):*

*Return value:*

*Service name:* <Up\_TcpAccepted>

)

None

*Parameters (inout):*

70 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

State state of IP address assignment

TcpIp\_SocketIdType SocketId

*Parameters (in):* SocketId Socket identifier of the related local socket resource.

*Description:* This service gets called if the stack initiated a TCP connection

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource. BufLength Length of provided data buffer.

request) *Description:* This service requests to copy data for transmission to the buffer indicated.

may happen in the context of TcpIp\_Transmit().

TcpIp\_LocalAddrIdType IpAddrId, TcpIp\_IpAddrStateType State

*Parameters (out):* BufPtr Pointer to buffer for transmission data.

before (as client) and the peer (the server) acknowledged the connection set up.

The TCP/IP stack calls this function after a socket was requested to connect with

The parameter value of SocketId equals the SocketId value of the preceeding

BufReq\_ReturnTypeBUFREQ\_OK: Data has been copied to the transmit buffer

This call is triggered by TcpIp\_Transmit(). Note: The call to <Up>\_CopyTxData()

IpAddrId IP address Identifier, representing an IP address specified in the TcpIp module configuraiton (e.g. static IPv4 address on EthIf controller 0).

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed. (No further action for TcpIp required. Later the upper layer might either close the socket or retry the transmit

completely as requested.

TcpIp\_TcpConnect() and a TCP connection is confirmed by the peer.

)

None

In detail:

TcpIp\_TcpConnect() call.

*Syntax:* BufReq\_ReturnType <Up\_CopyTxData>(

uint8\* BufPtr, uint16 BufLength

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00103)

**8.6.3.3.6 <Up\_CopyTxData> [SWS\_TCPIP\_00228]** ⌈

*Service name:* <Up\_CopyTxData>

)

None

**8.6.3.3.7 <Up\_LocalIpAddrAssignmentChg>**

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* <Up\_LocalIpAddrAssignmentChg>

*Syntax:* void <Up\_LocalIpAddrAssignmentChg>(

*Sync/Async:* Synchronous

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00103)

*Parameters (in):*

**[SWS\_TCPIP\_00229]** ⌈

*Parameters (inout):*

71 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Parameters (in):* IpAddrId IP address Identifier, representing an IP address specified in

TcpIp\_LocalAddrIdType IpAddrId, const TcpIp\_SockAddrType\* IpAddrPtr,

const uint8\* LocalPhysAddrPtr, const uint8\* RemotePhysAddrPtr

*Description:* This service gets called by the TCP/IP stack if an IP address assignment changes (i.e. new address assigned or assigned address becomes invalid).

TcpIp\_LocalAddrIdType LocalAddrId,

const TcpIp\_SockAddrType\* RemoteAddrPtr,

LocalAddrId Local address identifier representing the local IP address and

RemoteAddrPtr pointer to struct representing the address of the ICMP sender Ttl Time to live value of the received ICMPv4 message or Hop Limit

TCP/IP stack on reception of a ICMP message which is not handled by the TCP/IP

value of the received ICMPv6 message.

Type type field value of the reveived ICMP message

DataPtr Pointer to the received ICMP message

*Description:* By this API service the configured ICMP message handler function is called by the

remaining ICMP message data) Code code field value of the received ICMP message

EthIf controller where the ICMP message has been received.

(Note: the value of the type field determines the format of the

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00103)

**[SWS\_TCPIP\_00270]** ⌈

None

**8.6.3.4 < Up\_IcmpMsgHandler>**

*Service name:* <Up\_IcmpMsgHandler>

)

None

stack.

*Service name:* <Up\_DADAddressConflict>

*Syntax:* void <Up\_DADAddressConflict>(

**8.6.3.5 <Up\_DADAddressConflict>**

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

**[SWS\_TCPIP\_91005]** ⌈

*Service ID[hex]:* 0x1e

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void <Up\_IcmpMsgHandler>(

uint8 Ttl, uint8 Type, uint8 Code,

uint16 DataLength, uint8\* DataPtr

DataLength length of ICMP message

the TcpIp module configuration.

network byte order.

network byte order.

*Description:* This API is called by TcpIp in case the Duplicate Address Detection (DAD) is

[SWS\_TCPIP\_00283]⌈ If the optional TcpIpDuplicateAddressDetectionConfig is defined and a duplicate IP address was found by the Duplicate Address Detection

enabled and detecting a duplicate IP Address.

(DAD) algorithm, the TcpIp shall call the callout function specified by TcpIpDuplicateAddressDetectionCalloutName.⌋ (SRS\_Eth\_00091,

*Parameters (inout):*

⌋ ()

*Parameters (out):* None

SRS\_BSW\_00452)

None

*Return value:* void --

IpAddrPtr Pointer to a struct where the conflicted IP address is stored. LocalPhysAddrPtr Pointer to the memory where the local physical address

RemotePhysAddrPtrPointer to the memory where the remote physical address

(MAC address) related to the specified IP address is stored in

(MAC address) related to the specified IP address is stored in

72 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

73 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-72-0"></span>**9 Sequence diagrams**

*Note*: The following sequence charts showcase SoAd as upper layer of TcpIp. They shall be understood as example for any other configurable upper layer module.

> «module» :EthIf

> > EthIf\_MainFunctionRx()

74 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-73-0"></span>**9.1 TCP Connection Setup – Client**

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_TcpConnect(Std\_ReturnType, TcpIp\_SocketIdType, const TcpIp\_SockAddrType\*)

TcpIp\_SoHandleType\*\*)

TcpIp\_LocalAddrIdType, uint16\*)

«module» :SoAd

opt

opt TCP socket

loop each socket connection configured as 'client' connection

«module» :TcpIp

Allocate/Initialize socket resource

> TcpIp\_MainFunction() ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*, uint8\*\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16,

TcpIp\_MainFunction() ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16,

Send SYN frame

uint16\*)

const uint8\*)

uint8\*\*, uint16\*)

const uint8\*)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

Receive SYN ACK frame

Send ACK frame to finish 3-way handshake

SoAd\_TcpConnected(TcpIp\_SocketIdType)

> «module» :EthIf

Connection attempt from remote host.

EthIf\_MainFunctionRx()

EthIf\_MainFunctionRx()

75 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-74-0"></span>**9.2 TCP Connection Setup – Server**

loop each socket connection configured as 'listen' connection

TcpIp\_SocketIdType\*\*)

TcpIp\_LocalAddrIdType, uint16\*)

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_TcpListen(Std\_ReturnType, TcpIp\_SocketIdType, uint16)

«module» :SoAd

opt TCP socket

opt TCP socket

«module» :TcpIp

Allocate/Initialize socket resource

Receive SYN frame

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

uint8\*\*, uint16\*)

uint16, const uint8\*)

TcpIp\_MainFunction() ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

const uint8\*, uint16)

Send SYN ACK frame

Receive ACK frame which finishes 3-way TCP handshake

SoAd\_TcpAccepted(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_SocketIdType, TcpIp\_SockAddrType\*)

> «module» :EthIf

> > EthIf\_MainFunctionRx()

76 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

«module» :TcpIp

IP, UDP/TCP processing TCP: Decrease receive

const uint8\*, uint16)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

TCP: Increase receive window

uint16\*)

TcpIp\_MainFunction() ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*, uint8\*\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

uint16, const uint8\*)

Acknowledge received data for one or several received segments.

and decouple TcpIp\_RxIndication() from SoAd\_RxIndication().

Note: Even it is not shown in the sequence diagram of section [9.3,](#page-75-0) TcpIp may decouple the data reception if required. E.g. for reassembling of incoming IP

datagrams that are fragmented, TcpIp shall copy the received data to a TcpIp buffer

window

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType, uint8\*, uint16)

SoAd\_MainFunction()

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

<span id="page-75-0"></span>**9.3 Reception**

«module» :SoAd

find related PduId and UL for received datagram/segment and process frame

opt TCP socket

77 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-76-0"></span>**9.4 Transmission TCP**

> «module» :EthIf

> > Write VLAN tag (if any)

TCP ACK received

Transmit frame

78 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

Release TcpIp buffer

SoAd\_TxConfirmation(TcpIp\_SocketIdType, uint16)

«module» :TcpIp

Acquire TcpIp Buffer

Copy data from DataPtr into TcpIp buffer

Enqueue TCP segment

TcpIp\_MainFunction()

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

uint16, const uint8\*)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const uint8\*, uint16)

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*, uint8\*\*,

Copy data from TcpIp buffer to Eth buffer

uint16\*)

«module» :SoAd

alt data provision

loop until all buffer segments filled OR no buffer space left

uint32, boolean)

TcpIp\_TcpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*,

> SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

[direct data provision (DataPtr != NULL)]

[indirect data provision (DataPtr == NULL)]

Write PDU header into TcpIp buffer

opt PDU header enabled AND begin of I-PDU

Copy data from UL buffer into TcpIp buffer

> «module» :EthIf

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*, uint8\*\*,

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*, uint8\*\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

uint16, const uint8\*)

uint16\*)

uint16, const uint8\*)

uint16\*)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

> Write VLAN tag (if any)

> Write VLAN tag (if any)

Transmit frame

Transmit frame

79 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

«module» :TcpIp

ARP lookup for remote address

opt TcpIpArpPacketQueueEnabled/TcpIpNdpPacketQueueEnabled set to TRUE Store frame for later transmission after destination address

> Copy data from DataPtr to Eth buffer

Send ARP request for destination address.

TcpIp\_UdpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*, const TcpIp\_SockAddrType\*, uint16)

resolution is completed

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

<span id="page-78-0"></span>**9.5 Transmission UDP**

«module» :SoAd

alt ARP/NDP cache [miss (entry does not exist)]

[hit (entry exists)]

alt data provision

Write PDU header into Eth buffer

[direct data provision (DataPtr != NULL)]

[indirect data provision (DataPtr == NULL)]

opt PDU header enabled AND begin of I-PDU

Copy data from UL/SoAd buffer to Eth buffer

80 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-79-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

TcpIp.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

containers. In order to support the specification Chapter 10.1 describes

<span id="page-79-1"></span>Chapter 10.3 specifies published information of the module TcpIp.

TcpIpGeneral : EcucParamConfContainerDef

TcpIpConfig :EcucParamConfContainerDef

81 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-80-0"></span>**10.2Containers and configuration parameters**

TcpIp :EcucModuleDef

*SWS Item* **ECUC\_TcpIp\_00001 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name TcpIp*

*Post-Build Variant Support* true

*Included Containers* 

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-80-1"></span>**10.2.1 TcpIp**

meanings of the parameters describe Chapters [7](#page-16-0) and Chapter [8.](#page-35-0)

*Module Description* Configuration of the TcpIp (TCP/IP stack) module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

TcpIpConfig 1 This container contains the configuration parameters and sub

TcpIpGeneral 1 This container is a subcontainer of TcpIp and specifies the

containers of the AUTOSAR TcpIp module.

general configuration parameters of the TCP/IP stack.

The following chapters summarize all configuration parameters. The detailed

+container

+container

82 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpDhcpServerEnabled : EcucBooleanParamDef

TcpIpVersionInfoApi : EcucBooleanParamDef defaultValue = false

EcucEnumerationLiteralDef

+literal

SC3 : EcucEnumerationLiteralDef

TcpIpUdpEnabled : EcucBooleanParamDef

TcpIpTcpEnabled : EcucBooleanParamDef

min = 0 max = 4294967295

+parameter

+parameter

TcpIpBufferMemory : EcucIntegerParamDef

TcpIpArpEnabled : EcucBooleanParamDef

TcpIpAutoIpEnabled : EcucBooleanParamDef

TcpIpLocalAddrIpv4EntriesMax : EcucIntegerParamDef

TcpIpLocalAddrIpv6EntriesMax : EcucIntegerParamDef

TcpIpIpV6PathMtuDiscoveryEnabled : EcucBooleanParamDef

TcpIpNdpPrefixAndRouterDiscoveryEnabled : EcucBooleanParamDef

TcpIpNdpAddressResolutionUnrechabilityDetectionEnabled : EcucBooleanParamDef

+parameter

+parameter

min = 0 max = 255

min = 0 max = 255

TcpIpIpV4Enabled : EcucBooleanParamDef

TcpIpIcmpEnabled : EcucBooleanParamDef

TcpIpDhcpClientEnabled : EcucBooleanParamDef

TcpIpPathMtuDiscoveryEnabled : EcucBooleanParamDef

+parameter

+parameter

+parameter

TcpIpIpV6Enabled : EcucBooleanParamDef

TcpIpDhcpV6ClientEnabled : EcucBooleanParamDef

SC2 : EcucEnumerationLiteralDef

TcpIpGeneral : EcucParamConfContainerDef

TcpIpDevErrorDetect : EcucBooleanParamDef defaultValue = false

+parameter

+parameter

min = 0 max = INF

min = 0 max = 65535

min = 0 max = 65535

+parameter

+subContainer

+parameter

+parameter

TcpIpMainFunctionPeriod : EcucFloatParamDef

TcpIpTcpSocketMax : EcucIntegerParamDef

TcpIpUdpSocketMax : EcucIntegerParamDef

TcpIpScalabilityClass :

TcpIpIpV4General : EcucParamConfContainerDef

TcpIpIpV6General : EcucParamConfContainerDef

+subContainer

+parameter

+parameter

TcpIpResetIpAssignmentApi : EcucBooleanParamDef

TcpIpGetAndResetMeasurementDataApi : EcucBooleanParamDef

+parameter

EcucEnumerationParamDef SC1 :

+parameter

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

83 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-82-0"></span>**10.2.2 TcpIpGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* TcpIpGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* --

*Scope / Dependency* scope: local

*Parent Container* TcpIpGeneral

*SWS Item* **ECUC\_TcpIp\_00002 :** 

*SWS Item* **ECUC\_TcpIp\_00016 :**  *Name* TcpIpBufferMemory *Parent Container* TcpIpGeneral

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_TcpIp\_00004 :**  *Name* TcpIpDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00183 :**  *Name* TcpIpDhcpServerEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00217 :** 

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpGetAndResetMeasurementDataApi

<span id="page-82-1"></span>*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) the DHCP (Dynamic Host Configuration Protocol) Server.

> *Link time* -- *Post-build time* --

*Description* This container is a subcontainer of TcpIp and specifies the general

*Description* Memory size in bytes reserved for TCP/IP buffers.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

configuration parameters of the TCP/IP stack.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Container Name* TcpIpGeneral

84 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Parent Container* TcpIpGeneral

*Scope / Dependency* scope: local

*Parent Container* TcpIpGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* TcpIpGeneral

*Scope / Dependency* scope: local

*Parent Container* TcpIpGeneral

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00169 :**  *Name* TcpIpScalabilityClass

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_TcpIp\_00182 :**  *Name* TcpIpResetIpAssignmentApi

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00013 :**  *Name* TcpIpMainFunctionPeriod

*Type* EcucFloatParamDef

*Description* Period of TcpIp\_MainFunction in [s].

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Description* Enables / Disables the Get and Reset Measurement Data API

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-83-0"></span>*Post-build time* --

*Link time* -- *Post-build time* --

scaled according to the scalability classes.

*Link time* -- *Post-build time* --

*Description* Enables/disables the API TcpIp\_ResetIpAssignment of a DHCP-client.

*Description* In order to customize the TcpIp Stack to the specific needs of the user it can be

SC2 IPv6 - In-Vehicle and Diagnostic

SC3 IPv4 and IPv6 (Dual Stack) - In-Vehicle

*Range* SC1 IPv4 - In-Vehicle and Diagnostic

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Communication

Communication

and Diagnostic Communication

*Value Configuration Class Pre-compile time* X All Variants

85 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency*  scope: local

*SWS Item* **ECUC\_TcpIp\_00008 :**  *Name* TcpIpTcpEnabled *Parent Container* TcpIpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00014 :**  *Name* TcpIpTcpSocketMax *Parent Container* TcpIpGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00009 :**  *Name* TcpIpUdpEnabled *Parent Container* TcpIpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00015 :**  *Name* TcpIpUdpSocketMax

*Type* EcucIntegerParamDef

*Description* Maximum number of UDP sockets.

Protocol)

*Value Configuration Class Pre-compile time* X All Variants

*Description* Maximum number of TCP sockets

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* TcpIpGeneral

*Range* 0 .. 65535

*Description* Enables (TRUE) or disabled (FALSE) support of TCP (Transmission

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disabled (FALSE) support of UDP (User Datagram

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Control Protocol).

*Value Configuration Class Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

general configuration parameters of the TCP/IP stack for IPv4

general configuration parameters of the TCP/IP stack for IPv6.

*Post-build time* --

*Link time* -- *Post-build time* --

TcpIpIpV4General 1 This container is a subcontainer of TcpIp and specifies the

TcpIpIpV6General 1 This container is a subcontainer of TcpIp and specifies the

*Description* This container is a subcontainer of TcpIp and specifies the general

configuration parameters of the TCP/IP stack for IPv4

*Description* Enables (TRUE) or disables (FALSE) support of ARP (Address Resolution

*Description* If true the TcpIp\_GetVersionInfo API is available.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Included Containers* 

<span id="page-85-0"></span>**10.2.3 TcpIpIpV4General**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00005 :**  *Name* TcpIpVersionInfoApi *Parent Container* TcpIpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00163 :**  *Container Name* TcpIpIpV4General

*SWS Item* **ECUC\_TcpIp\_00006 :**  *Name* TcpIpArpEnabled *Parent Container* TcpIpIpV4General

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00011 :**  *Name* TcpIpAutoIpEnabled *Parent Container* TcpIpIpV4General

Protocol).

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

addressing) sub-module.

86 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) the Auto-IP (automatic private IP

87 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00010 :**  *Name* TcpIpDhcpClientEnabled *Parent Container* TcpIpIpV4General

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00007 :**  *Name* TcpIpIcmpEnabled *Parent Container* TcpIpIpV4General

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00088 :**  *Name* TcpIpIpV4Enabled *Parent Container* TcpIpIpV4General

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00018 :** 

*Type* EcucIntegerParamDef

*Parent Container* TcpIpIpV4General

*Name* TcpIpLocalAddrIpv4EntriesMax

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

Message Protocol).

*Value Configuration Class Pre-compile time* X All Variants

version 4).

*Value Configuration Class Pre-compile time* X All Variants

*Description* Maximum number of LocalAddr table entries for IPv4.

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) the DHCP (Dynamic Host Configuration Protocol) Client.

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disabled (FALSE) support of ICMP (Internet Control

*Description* Enables (TRUE) or disables (FALSE) support of IPv4 (Internet Protocol

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

88 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) support of IPv6 (Internet Protocol

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

<span id="page-87-0"></span>**10.2.4 TcpIpIpV6General**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00012 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00164 :**  *Container Name* TcpIpIpV6General

*SWS Item* **ECUC\_TcpIp\_00093 :**  *Name* TcpIpDhcpV6ClientEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00089 :**  *Name* TcpIpIpV6Enabled *Parent Container* TcpIpIpV6General

*Value Configuration Class Pre-compile time* X All Variants

version 6).

*Parent Container* TcpIpIpV6General

*Parent Container* TcpIpIpV4General

*Name* TcpIpPathMtuDiscoveryEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) the discovery of the maximum

*Link time* -- *Post-build time* --

*Description* This container is a subcontainer of TcpIp and specifies the general

*Description* Enables (TRUE) or disables (FALSE) the DHCPv6 (Dynamic Host Configuration Protocol for IPv6) Client.

> *Link time* -- *Post-build time* --

configuration parameters of the TCP/IP stack for IPv6.

transmission unit on a path according to IETF RfC 1191.

89 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) support of Prefix and Router

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00090 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00017 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00091 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00092 :** 

*Parent Container* TcpIpIpV6General

*Parent Container* TcpIpIpV6General

*Parent Container* TcpIpIpV6General

*Name* TcpIpLocalAddrIpv6EntriesMax

*Parent Container* TcpIpIpV6General

*Name* TcpIpIpV6PathMtuDiscoveryEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Maximum number of LocalAddr table entries for IPv6.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* TcpIpNdpAddressResolutionUnrechabilityDetectionEnabled

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpPrefixAndRouterDiscoveryEnabled

Discovery via NDP.

*Description* Enables (TRUE) or disables (FALSE) support of Address Resoultion and Neighbor Unreachability Detetion via NDP.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) Path MTU Discovery support for IPv6 according to IETF RFC 1981.

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

TcpIpDuplicateAddressDetectionHeaderFileName : EcucStringParamDef

TcpIpDuplicateAddressDetectionCalloutName :

+parameter EcucFunctionNameDef

+parameter

90 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

TcpIpConfig : EcucParamConfContainerDef

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

> TcpIpLocalAddr : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> TcpIpTcpConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpPhysAddrConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpUdpConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpSocketOwnerConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> TcpIpNvmBlock : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDuplicateAddressDetectionConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpDhcpServerConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpCtrl : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

91 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

+choice

+choice

TcpIpIpV4Ctrl : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpIpV6Ctrl : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-90-0"></span>**10.2.5 TcpIpConfig**

*Configuration Parameters* 

*Included Containers* 

TcpIpCtrl : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

g

*SWS Item* **ECUC\_TcpIp\_00003 :** 

*Description* This container contains the configuration parameters and sub containers of

TcpIpDhcpServerConfig 0..\* Specifies the configuration parameters of the DHCP

TcpIpIpConfig 0..1 Specifies the configuration parameters of the IP

TcpIpPhysAddrConfig 0..1 Specifies the physical address configuration.

TcpIpLocalAddr 1..\* Specifies the local IP (Internet Protocol) addresses

TcpIpSocketOwnerConfig 1 Specifies the upper layer modules of TcpIp using the

TcpIpTcpConfig 0..1 Specifies the configuration parameters of the TCP

TcpIpUdpConfig 0..1 Specifies the configuration parameters of the UDP

+destination

socket API.

communication.

Server sub-module.

0..1 Specifies the DAD callout function.

(Internet Protocol) sub-module

via DHCP and shall be stored).

Configuration of optional usage of Nvm in case the TcpIp module requires non volatile memory in the Ecu to store information (e.g. IP Address received

(Transmission Control Protocol) sub-module.

EthIfCtrlIdx : EcucIntegerParamDef

symbolicNameValue = true *(from EthIf)*

min = 0 max = 255

+parameter

(User Datagram Protocol) sub-module

EthIfController : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from EthIf)*

TcpIpDhcpServerConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

used for IP communication.

the AUTOSAR TcpIp module.

TcpIpCtrl 1..\* Specifies the EthIf controller used for IP

*Container Name Multiplicity Scope / Dependency* 

TcpIpEthIfCtrlRef : EcucSymbolicNameReferenceDef

+destination +parameter

TcpIpDhcpServerConfigRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpIpFramePrioDefault : EcucIntegerParamDef

min = 0 max = 7 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpIpVXCtrl : EcucChoiceContainerDef

*Container Name* TcpIpConfig

TcpIpDuplicateAddressDetectionConfi

TcpIpNvmBlock 0..1

+reference

+parameter

+subContainer

92 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-91-0"></span>**10.2.6 TcpIpCtrl**

*SWS Item* **ECUC\_TcpIp\_00021 :** 

*SWS Item* **ECUC\_TcpIp\_00081 :**  *Name* TcpIpIpFramePrioDefault

*Type* EcucIntegerParamDef

*Description* Specifies the EthIf controller used for IP communication.

*Description* Specifies the default value for the priority for all outgoing frames.

available, 0 is used as default priority.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a TcpIpDhcpServerConfig which shall be used for this

*Description* Reference to EthIf controller where the IP address shall be assigned.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

controller setting (VLAN).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Reference to [ TcpIpDhcpServerConfig ]

*Type* Symbolic name reference to [ EthIfController ]

*Container Name Multiplicity Scope / Dependency* 

Note: the value can be changed for each socket individually via TcpIp\_ChangeParameter() service. If this optional parameter is not

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Container Name* TcpIpCtrl

*Parent Container* TcpIpCtrl

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* 0

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* TcpIpCtrl

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* TcpIpCtrl

*Scope / Dependency* scope: local

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* true

*SWS Item* **ECUC\_TcpIp\_00041 :**  *Name* TcpIpEthIfCtrlRef

*SWS Item* **ECUC\_TcpIp\_00195 :**  *Name* TcpIpDhcpServerConfigRef

*Post-Build Variant* 

*Class* 

*Configuration Parameters* 

> TcpIpArpConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> TcpIpAutoIpConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpFragmentationConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV4PathMtuTimeout : EcucFloatParamDef

TcpIpIpV4PathMtuEnabled : EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

93 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpIpVXCtrl 1 Specifies whether this controller is an Internet Protocol version

*Description* Specifies whether this controller is an Internet Protocol version 4 (IPv4) or Internet Protocol version 6 (IPv4) instance.

TcpIpIpV4Ctrl 0..1 Specifies an Internet Protocol version 4 (IPv4) instance. TcpIpIpV6Ctrl 0..1 Specifies an Internet Protocol version 6 (IPv6) instance.

> TcpIpArpConfigRef : EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpAutoIpConfigRef : EcucReferenceDef

> lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpFragmentationConfigRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpDhcpConfigRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

+reference +destination

+reference +destination

+reference +destination

TcpIpIpV4MtuConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

<span id="page-92-0"></span>**10.2.7 TcpIpIpVXCtrl**

*Container Choices* 

TcpIpIpV4Ctrl : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*SWS Item* **ECUC\_TcpIp\_00094 :** 

*Container Name Multiplicity Scope / Dependency* 

*Choice container Name* TcpIpIpVXCtrl

4 (IPv4) or Internet Protocol version 6 (IPv4) instance.

94 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-93-0"></span>**10.2.8 TcpIpIpV4Ctrl**

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* TcpIpIpV4Ctrl

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* TcpIpIpV4Ctrl

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_TcpIp\_00100 :**  *Name* TcpIpDhcpConfigRef

*Type* Reference to [ TcpIpDhcpConfig ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00098 :**  *Name* TcpIpAutoIpConfigRef

*Type* Reference to [ TcpIpAutoIpConfig ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00166 :** 

*SWS Item* **ECUC\_TcpIp\_00097 :**  *Name* TcpIpArpConfigRef *Parent Container* TcpIpIpV4Ctrl

*Type* Reference to [ TcpIpArpConfig ]

*Description* Specifies an Internet Protocol version 4 (IPv4) instance.

*Description* Reference to ARP configuration for this IPv4 instance.

operate independently)

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to DHCP configuration for this IPv4 instance.

operate independently)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to AutoIp configuration for this IPv4 instance.

operate independently)

*Value Configuration Class Pre-compile time* X All Variants

(Multiple IPv4 instances may use the same configuration container but will

(Multiple IPv4 instances may use the same configuration container but will

(Multiple IPv4 instances may use the same configuration container but will

*Container Name* TcpIpIpV4Ctrl

95 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

(Multiple IPv4 instances may use the same configuration container but will

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to Fragmentation configuration for this IPv4 instance.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

TcpIpIpV4MtuConfig 1 This container specifies the Maximum Transmission Unit

parameters for this IPv4 instance.

operate independently)

*Type* Reference to [ TcpIpIpFragmentationConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* TcpIpIpV4Ctrl

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00099 :** 

*Name* TcpIpFragmentationConfigRef

*Class* 

> TcpIpDhcpV6Config : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> TcpIpNdpConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> TcpIpIpV6PathMtuTimeout : EcucFloatParamDef

TcpIpIpV6PathMtuEnabled : EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

(Multiple IPv6 instances may use the same configuration container but will

+parameter

96 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

TcpIpIpV6DhcpConfigRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6NdpConfigRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpV6FragmentationConfigRef : EcucReferenceDef

+reference +destination

+reference +destination

+destination +reference

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

*Description* Specifies an Internet Protocol version 6 (IPv6) instance.

operate independently)

*Value Configuration Class Pre-compile time* X All Variants

TcpIpIpV6MtuConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpV6Ctrl : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-95-0"></span>**10.2.9 TcpIpIpV6Ctrl**

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00103 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00096 :** 

*SWS Item* **ECUC\_TcpIp\_00101 :**  *Name* TcpIpIpV6DhcpConfigRef

*Description* Reference to DHCPv6 configuration.

*Type* Reference to [ TcpIpDhcpV6Config ]

*Container Name* TcpIpIpV6Ctrl

*Parent Container* TcpIpIpV6Ctrl

(Multiple IPv6 instances may use the same configuration container but will

(Multiple IPv6 instances may use the same configuration container but will

97 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* If enabled the IPv6 processes incoming ICMPv6 "Packet Too Big"

*Description* This container specifies the Maximum Transmission Unit parameters for

*Name* TcpIpIpV6FragmentationConfigRef

*Description* Reference to IPv6 Fragmentation Configuration.

*Type* Reference to [ TcpIpIpV6FragmentationConfig ]

*Value Configuration Class Pre-compile time* X All Variants

operate independently)

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to Neighbor Discovery Protocol Configuration.

*Link time* -- *Post-build time* --

TcpIpIpV6MtuConfig 1 This container specifies the Maximum Transmission Unit

parameters for this IPv6 instance.

messages and stores a MTU value for each destination address. See RFC1981 "Path MTU Discovery for IP version 6" for details about

operate independently)

*Value Configuration Class Pre-compile time* X All Variants

this IPv6 instance.

PathMTU.

*Parent Container* TcpIpIpV6Ctrl

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* TcpIpIpV6Ctrl

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-96-0"></span>**10.2.10 TcpIpIpV6MtuConfig**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_TcpIp\_00104 :**  *Container Name* TcpIpIpV6MtuConfig

*SWS Item* **ECUC\_TcpIp\_00107 :**  *Name* TcpIpIpV6PathMtuEnabled *Parent Container* TcpIpIpV6MtuConfig

*SWS Item* **ECUC\_TcpIp\_00102 :**  *Name* TcpIpIpV6NdpConfigRef

*Type* Reference to [ TcpIpNdpConfig ]

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

98 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00105 :**  *Name* TcpIpIpV6PathMtuTimeout *Parent Container* TcpIpIpV6MtuConfig

*Type* EcucFloatParamDef

*Range* [1 .. 86400]

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* If this value is >0 the IpV6 will reset the MTU value stored for each

Default: 600 seconds (10 minutes)

*Link time* -- *Post-build time* --

see [RFC1981 5.3. Purging stale PMTU information]

destination after n seconds.

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 600 *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

> EthIfSwitchIdx : EcucIntegerParamDef

EthIfSwitch : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \* *(from EthIf)*

symbolicNameValue = true *(from EthIf)*

EthSwtPort : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \* *(from EthSwt)*

EthSwtPortIdx : EcucIntegerParamDef

symbolicNameValue = true *(from EthSwt)*

min = 0 max = 255

+parameter

min = 0 max = 255

+parameter

+destination

+destination

99 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpDhcpEthIfSwitchRef : EcucSymbolicNameReferenceDef

> TcpIpDhcpNetmask : EcucIntegerParamDef

TcpIpDhcpDefaultRouter : EcucStringParamDef

TcpIpDhcpSwitchPortRef : EcucSymbolicNameReferenceDef

TcpIpDhcpAddressLowerBound : EcucStringParamDef

TcpIpDhcpAddressUpperBound : EcucStringParamDef

*Description* Specifies the configuration parameters of the DHCP Server sub-module.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+parameter

+parameter

+parameter

<span id="page-98-0"></span>**10.2.11 TcpIpDhcpServerConfig**

*SWS Item* **ECUC\_TcpIp\_00187 :**  *Container Name* TcpIpDhcpServerConfig

*SWS Item* **ECUC\_TcpIp\_00190 :**  *Name* TcpIpDhcpDefaultRouter *Parent Container* TcpIpDhcpServerConfig

*Type* EcucStringParamDef

*Description* IP address of default router (gateway).

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpServerConfig : EcucParamConfContainerDef

TcpIpDhcpAddressAssignment : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Notation, i.e. decimal value between 0 and 32 (IPv4) or 0 and 128 (IPv6) that describes the number of significant bits defining the network number

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Optional in case the Dhcp server is operating without an Ethernet switch.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Network mask of IPv4 address or address prefix of IPv6 address in CIDR

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

or prefix of an IP address.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

100 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

t 0..\* Defines a Ethernet Switch port based IP address assignment.

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*Included Containers* 

TcpIpDhcpAddressAssignmen

*Class* 

*SWS Item* **ECUC\_TcpIp\_00188 :**  *Name* TcpIpDhcpEthIfSwitchRef *Parent Container* TcpIpDhcpServerConfig

*Description* Reference to EthIfSwitch representation.

*Type* Symbolic name reference to [ EthIfSwitch ]

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 128 *Default value* --

*SWS Item* **ECUC\_TcpIp\_00189 :**  *Name* TcpIpDhcpNetmask *Parent Container* TcpIpDhcpServerConfig

*Type* EcucIntegerParamDef

101 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-100-0"></span>**10.2.12 TcpIpDhcpAddressAssignment**

*Container Name* TcpIpDhcpAddressAssignment

*Description* Defines a Ethernet Switch port based IP address assignment.

*Description* The lower bound IP address which shall be assigned.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The upper bound IP address which shall be assigned.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

be assigned.

be assigned.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If lower bound and upper bound are identical exactly this IP address shall

If lower bound and upper bound are identical exactly this IP address shall

Optional in case the Dhcp server is operating without an Ethernet switch.

*SWS Item* **ECUC\_TcpIp\_00191 :** 

*SWS Item* **ECUC\_TcpIp\_00193 :** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00194 :** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00192 :**  *Name* TcpIpDhcpSwitchPortRef *Parent Container* TcpIpDhcpAddressAssignment *Description* Reference to Ethernet Switch port.

*Name* TcpIpDhcpAddressUpperBound *Parent Container* TcpIpDhcpAddressAssignment

*Name* TcpIpDhcpAddressLowerBound *Parent Container* TcpIpDhcpAddressAssignment

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

102 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* --

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Class* 

*Type* Symbolic name reference to [ EthSwtPort ]

<span id="page-101-0"></span>**10.2.13 TcpIpDuplicateAddressDetectionConfig**

*Container Name* TcpIpDuplicateAddressDetectionConfig *Description* Specifies the DAD callout function.

*Name* TcpIpDuplicateAddressDetectionCalloutName *Parent Container* TcpIpDuplicateAddressDetectionConfig

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpDuplicateAddressDetectionHeaderFileName

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* TcpIpDuplicateAddressDetectionConfig

*Description* This parameter defines the name of the DAD callout function <Up\_DADAddressConflict>.

> *Link time* -- *Post-build time* --

*Description* This parameter specifies the name of the header file containing the definition of the DAD callout function.

*SWS Item* **ECUC\_TcpIp\_00214 :** 

*SWS Item* **ECUC\_TcpIp\_00216 :** 

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_TcpIp\_00215 :** 

*Type* EcucStringParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TcpIpIpV4Config : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6Config : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

103 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Specifies the configuration parameters of the IP (Internet Protocol) sub-

TcpIpIpV4Config 0..1 Specifies the configuration parameters of the IPv4 (Internet

TcpIpIpV6Config 0..1 Specifies the configuration parameters of the IPv6 (Internet

Protocol version 4) sub-module.

Protocol version 6) sub-module.

*Post-build time* --

+subContainer

+subContainer

*Scope / Dependency* 

*No Included Containers* 

TcpIpIpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-102-0"></span>**10.2.14 TcpIpIpConfig**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00022 :** 

module

*Container Name Multiplicity Scope / Dependency* 

*Container Name* TcpIpIpConfig

TcpIpArpConfig : EcucParamConfContainerDef

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpAutoIpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIcmpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpFragmentationConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

104 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpArpConfig 0..\* Specifies the configuration parameters of the ARP (Address

TcpIpAutoIpConfig 0..\* Specifies the configuration parameters of the Auto-IP

TcpIpDhcpConfig 0..\* Specifies the configuration parameters of the DHCPv4.

Resolution Protocol) sub-module.

(automatic private IP addressing) sub-module.

*Description* Specifies the configuration parameters of the IPv4 (Internet Protocol

version 4) sub-module.

TcpIpIpV4Config : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-103-0"></span>**10.2.15 TcpIpIpV4Config**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00095 :**  *Container Name* TcpIpIpV4Config

*Container Name Multiplicity Scope / Dependency* 

This container may be referenced by multiple IPv4 instances if

This container may be referenced by multiple IPv4 instances if

TcpIpArpTableSizeMax : EcucIntegerParamDef

TcpIpArpTableEntryTimeout : EcucFloatParamDef

TcpIpArpNumGratuitousARPonStartup : EcucIntegerParamDef

TcpIpArpPacketQueueEnabled : EcucBooleanParamDef

> lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

This container may have multiple instances if different configurations are required for different IPv4 instances.

Specifies the configuration parameters of IPv4 packet

This container may have multiple instances if different configurations are required for different IPv4 instances.

they shall use the same configuration.

Control Message Protocol) sub-module.

they shall use the same configuration.

min = 0 max = 65535

min = 0 max = INF

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

TcpIpIcmpConfig 0..1 Specifies the configuration parameters of the ICMP (Internet

fragmentation/reassembly.

TcpIpIpFragmentationConfig 0..\*

TcpIpArpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-104-0"></span>**10.2.16 TcpIpArpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_TcpIp\_00023 :**  *Container Name* TcpIpArpConfig

*SWS Item* **ECUC\_TcpIp\_00054 :** 

*Parent Container* TcpIpArpConfig

*Name* TcpIpArpNumGratuitousARPonStartup

105 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Specifies the number of gratuitous ARP replies which shall be sent on

assignment of a new IP address.

*Description* Specifies the configuration parameters of the ARP (Address Resolution

Protocol) sub-module.

106 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00170 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00053 :**  *Name* TcpIpArpTableEntryTimeout

*Name* TcpIpArpPacketQueueEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Timeout in seconds after which an unused ARP entry is removed.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Maximum number of entries in the ARP table.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Enables (TRUE) or disables (FALSE) support of the ARP Packet Queue according to IETF RFC 1122, section 2.3.2.2.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* TcpIpArpConfig

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Parent Container* TcpIpArpConfig

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* TcpIpArpConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00052 :**  *Name* TcpIpArpTableSizeMax

*Type* EcucIntegerParamDef

TcpIpAutoIpInitTimeout : EcucFloatParamDef

min = 0 max = INF

probing. This delay is used to give DHCP time to acquire a lease in case a

TcpIpDhcpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

*Description* Specifies the configuration parameters of the Auto-IP (automatic private IP

*Description* The time in seconds Auto-IP waits at startup, before beginning with ARP

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

addressing) sub-module.

DHCP server is present.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

107 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

+subContainer

TcpIpAutoIpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-106-0"></span>**10.2.17 TcpIpAutoIpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

TcpIpIpV4Config : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-106-1"></span>**10.2.18 TcpIpDhcpConfig**

*SWS Item* **ECUC\_TcpIp\_00028 :**  *Container Name* TcpIpAutoIpConfig

*SWS Item* **ECUC\_TcpIp\_00074 :**  *Name* TcpIpAutoIpInitTimeout *Parent Container* TcpIpAutoIpConfig

*Type* EcucFloatParamDef

> TcpIpIcmpMsgHandlerHeaderFileName : EcucStringParamDef

> > minLength = 1 maxLength = 32

TcpIpIcmpMsgHandlerName : EcucFunctionNameDef

Specifies the configuration parameters of the DHCPv4.

use the same configuration.

min = 0 max = 255

required for different IPv4 instances.

TcpIpIcmpTtl :EcucIntegerParamDef

TcpIpIcmpMsgHandler : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIcmpEchoReplyEnabled : EcucBooleanParamDef defaultValue = FALSE

*Description* Specifies the configuration parameters of the ICMP (Internet Control Message Protocol) sub-module.

*Description* Enables or disables transmission of ICMP echo reply message in case of a

ICMP echo reception.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

+parameter

+subContainer

+parameter

This container may be referenced by multiple IPv4 instances if they shall

This container may have multiple instances if different configurations are

+parameter

+parameter

108 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*SWS Item* **ECUC\_TcpIp\_00167 :**  *Container Name* TcpIpDhcpConfig

*Description* 

*Configuration Parameters* 

*No Included Containers* 

TcpIpIcmpConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-107-0"></span>**10.2.19 TcpIpIcmpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00024 :**  *Container Name* TcpIpIcmpConfig

*SWS Item* **ECUC\_TcpIp\_00213 :**  *Name* TcpIpIcmpEchoReplyEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00055 :** 

*Parent Container* TcpIpIcmpConfig

109 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* This parameter defines the name of the ICMP message handler function

*Name* TcpIpIcmpTtl *Parent Container* TcpIpIcmpConfig

*Type* EcucIntegerParamDef

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 1

*Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* 32 *minLength* 1 *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

TcpIpIcmpMsgHandler 0..1

<span id="page-108-0"></span>**10.2.20 TcpIpIcmpMsgHandler**

*SWS Item* **ECUC\_TcpIp\_00056 :**  *Container Name* TcpIpIcmpMsgHandler

*SWS Item* **ECUC\_TcpIp\_00058 :** 

*Parent Container* TcpIpIcmpMsgHandler

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00057 :**  *Name* TcpIpIcmpMsgHandlerName *Parent Container* TcpIpIcmpMsgHandler

*Type* EcucFunctionNameDef

*Name* TcpIpIcmpMsgHandlerHeaderFileName

*Description* Default Time-to-live value of outgoing ICMP packets.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

handler.

*Description* This container is a subcontainer of TcpIpIcmpConfig and specifies the

*Description* This parameter specifies the name of the header file containing the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

<Up\_IcmpMsgHandler>.

definition of the ICMP message handler function.

configuration parameters for the ICMP message handler.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration parameters for the ICMP message

TcpIpIpFragmentationRxEnabled : EcucBooleanParamDef

> TcpIpIpNumFragments : EcucIntegerParamDef

TcpIpIpReassTimeout : EcucFloatParamDef

TcpIpIpNumReassDgrams : EcucIntegerParamDef

defaultValue = false

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 3 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

Specifies the configuration parameters of IPv4 packet

+parameter

+parameter

+parameter

110 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

fragmentation/reassembly.

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

TcpIpIpFragmentationConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-109-0"></span>**10.2.21 TcpIpIpFragmentationConfig**

*SWS Item* **ECUC\_TcpIp\_00108 :**  *Container Name* TcpIpIpFragmentationConfig

*Description* 

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container may be referenced by multiple IPv4 instances if they shall

This container may have multiple instances if different configurations are

datagrams that are fragmented according to IETF RFC 815 (IP Datagram

Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is

Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: TcpIpIpFragmentationRxEnabled

*Description* Specifies the maximum number of fragmented IP datagrams that can be

use the same configuration.

Reassembly Algorithms).

*Link time* -- *Post-build time* --

*Description* Specifies the maximum number of IP fragments per datagram.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

reassembled in parallel.

TRUE.

*Value Configuration Class Pre-compile time* X All Variants

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 3

*Multiplicity* true

*Post-Build Variant* 

*Range* 0 .. 65535

*SWS Item* **ECUC\_TcpIp\_00080 :**  *Name* TcpIpIpNumReassDgrams *Parent Container* TcpIpIpFragmentationConfig

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* 0

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00077 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00078 :**  *Name* TcpIpIpNumFragments *Parent Container* TcpIpIpFragmentationConfig

*Type* EcucIntegerParamDef

TRUE.

*Name* TcpIpIpFragmentationRxEnabled *Parent Container* TcpIpIpFragmentationConfig

required for different IPv4 instances.

*Description* Enables (TRUE) or disables (FALSE) support for reassembling of incoming

111 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: TcpIpIpFragmentationRxEnabled

dependency: TcpIpIpFragmentationRxEnabled

*Description* Specifies the timeout in [s] after which an incomplete datagram gets

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

112 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF] *Default value* 60

*Scope / Dependency* scope: local

*No Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00079 :**  *Name* TcpIpIpReassTimeout *Parent Container* TcpIpIpFragmentationConfig

*Type* EcucFloatParamDef

discarded.

TRUE.

*Class* 

> TcpIpIpV6ConfigExtHeaderFilterEntry : EcucIntegerParamDef

> > min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

Specifies the configuration parameters of the DHCPv6. This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for different IPv6 instances.

(Internet Control Message Protocol for IPv6) sub-module.

This container describes the white list for the filtering of IPv6 extension headers, i.e. frames containing IPv6 extension headers not listed here shall be silently dropped.

Specifies the configuration parameters of IPv6 packet

Specifies the configuration parameters of the Neighbor

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for different IPv6 instances.

This container may be referenced by multiple IPv6 instances if they shall use the same configuration.

113 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpDhcpV6Config : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpNdpConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

*Container Name Multiplicity Scope / Dependency* 

<span id="page-112-0"></span>**10.2.22 TcpIpIpV6Config**

TcpIpDhcpV6Config 0..\*

TcpIpIpV6FragmentationConfig 0..\*

TcpIpNdpConfig 1..\*

TcpIpIpV6ConfigExtHeaderFilte

r

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00168 :**  *Container Name* TcpIpIpV6Config

TcpIpIpV6FragmentationConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6ConfigExtHeaderFilter :EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Description* Specifies the configuration parameters of the IPv6 (Internet Protocol

TcpIpIcmpV6Config 1 Specifies the configuration parameters of the ICMPv6

fragmentation/reassembly.

Discovery Protocol for IPv6

version 6) sub-module.

0..\*

TcpIpIcmpV6Config : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpV6Config : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpV6CnfDelayMax : EcucFloatParamDef

TcpIpDhcpV6CnfDelayMin : EcucFloatParamDef

TcpIpDhcpV6InfDelayMax : EcucFloatParamDef

TcpIpDhcpV6InfDelayMin : EcucFloatParamDef

TcpIpDhcpV6SolDelayMax : EcucFloatParamDef

TcpIpDhcpV6SolDelayMin : EcucFloatParamDef

min = 0 max = 100 defaultValue = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 100 defaultValue = 0

min = 0 max = 100 defaultValue = 1

min = 0 max = 100 defaultValue = 0

min = 0 max = 100 defaultValue = 1

min = 0 max = 100 defaultValue = 0

This container may have multiple instances if different configurations are required for different IPv6 instances.

TcpIpDhcpV6Config : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

114 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

115 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Maximum delay (s) before sending the first Information Request message.

delay will be chosen from the interval.

*Link time* -- *Post-build time* --

If this value is bigger than the previous minimum delay value a random

<span id="page-114-0"></span>**10.2.23 TcpIpDhcpV6Config**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* 1 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 1 *Post-Build Variant Value* false

*Range* [0 .. 100]

*Range* [0 .. 100]

*Scope / Dependency* scope: local

*Range* [0 .. 100]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00110 :**  *Container Name* TcpIpDhcpV6Config

*SWS Item* **ECUC\_TcpIp\_00116 :**  *Name* TcpIpDhcpV6CnfDelayMax *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00117 :**  *Name* TcpIpDhcpV6CnfDelayMin *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00118 :**  *Name* TcpIpDhcpV6InfDelayMax *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

Specifies the configuration parameters of the DHCPv6.

use the same configuration.

chosen from the interval.

*Link time* -- *Post-build time* --

*Description* Minimum delay (s) before the first Confirm message will be sent.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

required for different IPv6 instances.

*Description* Maximum delay (s) before sending the first Confirm message. If this value

This container may be referenced by multiple IPv6 instances if they shall

This container may have multiple instances if different configurations are

is bigger than the previous minimum delay value a random delay will be

116 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 1 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* false

*No Included Containers* 

*Range* [0 .. 100]

*Scope / Dependency* scope: local

*Range* [0 .. 100]

*Scope / Dependency* scope: local

*Range* [0 .. 100]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00119 :**  *Name* TcpIpDhcpV6InfDelayMin *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00120 :**  *Name* TcpIpDhcpV6SolDelayMax *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00121 :**  *Name* TcpIpDhcpV6SolDelayMin *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

sent.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

chosen from the interval.

*Link time* -- *Post-build time* --

*Description* Minimum delay (s) before the first Solicit message will be sent.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Minimum delay (s) before the first Information Request message will be

*Description* Maximum delay (s) before sending the first Solicit message. If this value is

bigger than the previous minimum delay value a random delay will be

TcpIpIcmpV6EchoReplyAvoidFragmentation : EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

(Pings) that fit the MTU of the respective interface, i.e. can be transmitted

+parameter

TcpIpIcmpV6MsgHandlerHeaderFileName : EcucStringParamDef

> minLength = 1 maxLength = 32

TcpIpIcmpV6MsgHandlerName : EcucFunctionNameDef

117 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

dependency: TcpIpIcmpV6EchoReplyEnabled

TcpIpIcmpV6EchoReplyEnabled : EcucBooleanParamDef defaultValue = false

TcpIpIcmpV6MsgParameterProblemEnabled : EcucBooleanParamDef

TcpIpIcmpV6MsgDestinationUnreachableEnabled : EcucBooleanParamDef

defaultValue = true

min = 0 max = 255

+subContainer

<span id="page-116-0"></span>**10.2.24 TcpIpIcmpV6Config**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00113 :**  *Container Name* TcpIpIcmpV6Config

*SWS Item* **ECUC\_TcpIp\_00212 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00149 :** 

*Parent Container* TcpIpIcmpV6Config

*Name* TcpIpIcmpV6EchoReplyAvoidFragmentation

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

+parameter

+parameter

+parameter

+parameter

TcpIpIcmpV6HopLimit : EcucIntegerParamDef

TcpIpIcmpV6MsgHandler : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Specifies the configuration parameters of the ICMPv6 (Internet Control Message Protocol for IPv6) sub-module.

*Description* If enabled, the stack will respond only to incoming ICMPv6 Echo Requests

without IPv6 fragmentation. Only relevant if TcpIpIcmpV6EchoReplyEnabled is enabled.

TcpIpIcmpV6Config : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

118 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Name* TcpIpIcmpV6EchoReplyEnabled

(Pings).

*Value Configuration Class Pre-compile time* X All Variants

*Description* Default Hop-Limit value of outgoing ICMPv6 packets.

*Name* TcpIpIcmpV6MsgDestinationUnreachableEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpIcmpV6MsgParameterProblemEnabled

*Value Configuration Class Pre-compile time* X All Variants

are found in the packet.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Dis/Enables transmission of Destination Unreachable Messages

*Link time* -- *Post-build time* --

*Description* If enabled an ICMPv6 parameter problem message will be sent if a

[RFC2460 4. IPv6 Extension Headers]

*Link time* -- *Post-build time* --

received packet has been dropped due to unknown options or headers that

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* If enabled, the stack will respond to incoming ICMPv6 Echo Requests

*Link time* -- *Post-build time* --

*Parent Container* TcpIpIcmpV6Config

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00152 :**  *Name* TcpIpIcmpV6HopLimit *Parent Container* TcpIpIcmpV6Config

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00153 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00151 :** 

*Type* EcucBooleanParamDef

*Parent Container* TcpIpIcmpV6Config

*Parent Container* TcpIpIcmpV6Config

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration parameters for the ICMPv6

119 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* 32 *minLength* 1 *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

TcpIpIcmpV6MsgHandler 0..1

<span id="page-118-0"></span>**10.2.25 TcpIpIcmpV6MsgHandler**

*SWS Item* **ECUC\_TcpIp\_00154 :**  *Container Name* TcpIpIcmpV6MsgHandler

*SWS Item* **ECUC\_TcpIp\_00155 :** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00156 :** 

*Type* EcucFunctionNameDef

*Name* TcpIpIcmpV6MsgHandlerName *Parent Container* TcpIpIcmpV6MsgHandler

*Parent Container* TcpIpIcmpV6MsgHandler

*Name* TcpIpIcmpV6MsgHandlerHeaderFileName

*Container Name Multiplicity Scope / Dependency* 

message handler.

*Description* This container is a subcontainer of TcpIpIcmpConfig and specifies the

*Description* This parameter specifies the name of the header file containing the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

<Up\_IcmpMsgHandler>.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter defines the name of the ICMP message handler function

definition of the ICMPv6 message handler function.

configuration parameters for the ICMPv6 message handler.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-119-1"></span>This container describes the white list for the filtering of IPv6 extension headers, i.e. frames containing IPv6 extension headers not listed here

120 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-119-0"></span>**10.2.26 TcpIpIpV6ConfigExtHeaderFilter**

*Container Name* TcpIpIpV6ConfigExtHeaderFilter

*Name* TcpIpIpV6ConfigExtHeaderFilterEntry *Parent Container* TcpIpIpV6ConfigExtHeaderFilter

*Description* IPv6 Extension Header type allowed by this filter.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

shall be silently dropped.

*SWS Item* **ECUC\_TcpIp\_00198 :** 

*SWS Item* **ECUC\_TcpIp\_00199 :** 

*Type* EcucIntegerParamDef

*Description* 

*Post-Build Variant* 

*Post-Build Variant* 

*No Included Containers* 

*Multiplicity* false

*Multiplicity* 1..\*

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Configuration Parameters* 

TcpIpIpV6ReassemblyTimeout : EcucFloatParamDef

TcpIpIpV6ReassemblySegmentCount : EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferCount : EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferSize : EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferCount : EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferSize : EcucIntegerParamDef

min = 0 max = 255 defaultValue = 2

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.001 max = 100 defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 1 max = 255 defaultValue = 5 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 1000 defaultValue = 2 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

121 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

fragmentation/reassembly.

Specifies the configuration parameters of IPv6 packet

This container may be referenced by multiple IPv6 instances if they shall

+parameter

<span id="page-120-0"></span>**10.2.27 TcpIpIpV6FragmentationConfig**

*Container Name* TcpIpIpV6FragmentationConfig

*SWS Item* **ECUC\_TcpIp\_00114 :** 

*Description* 

+parameter

TcpIpIpV6FragmentationConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

This container may have multiple instances if different configurations are

reassembly error or if not all fragments are received in time this buffer will be blocked until the specified "Fragment Reassembly Timeout" has been

"In order to send a packet larger than a path's MTU, a node may use the IPv6 Fragment header to fragment the packet at the source and have it reassembled at the destination(s). However, the use of such fragmentation is discouraged in any application that is able to adjust its packets to fit the

"A node must be able to accept a fragmented packet that, after reassembly, is as large as 1500 octets. A node is permitted to accept fragmented packets that reassemble to more than 1500 octets."the

measured path MTU (i.e., down to 1280 octets)."

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpIpV6ReassemblySegmentCount *Parent Container* TcpIpIpV6FragmentationConfig

122 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Specifies the maximum number of consecutive data segments that can be

use the same configuration.

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* 

*Range* 0 .. 255 *Default value* 2 *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* 1500

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00157 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00158 :** 

*Type* EcucIntegerParamDef

*Range* 1500 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00160 :** 

*Name* TcpIpIpV6ReassemblyBufferSize *Parent Container* TcpIpIpV6FragmentationConfig *Description* [RFC2460 5. Packet Size Issues]

*Name* TcpIpIpV6ReassemblyBufferCount *Parent Container* TcpIpIpV6FragmentationConfig

exceeded.

*Value Configuration Class Pre-compile time* X All Variants

required for different IPv6 instances.

*Description* Number of buffers that can be used for fragment reassembly. In case of a

A value of 0 disables fragment reassembly.

measured path MTU (i.e., down to 1280 octets)."

[RFC2460 5. Packet Size Issues]

*Link time* -- *Post-build time* --

managed in each reassembly buffer. If all fragments are received in order,

To deal with fragments received out of order this value should be

only one segment will be needed.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Default: 60 seconds

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* These buffers will be used if the IpV6 receives packets from the upper

the IpV6 will split-up the packet into fragments.

A value of 0 disables tx fragmentation.

see "Enable Fragment Reassembly"

layer that do not fit into the MTU and thus must be fragmented.

If the upper layer transmits packets that do not fit into the link or path MTU,

configured bigger than 1.

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 1 .. 255 *Default value* 5

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 60

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* 2 *Post-Build Variant Value* false

*Range* 1 .. 1000

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00159 :** 

*Type* EcucFloatParamDef

*Range* [0.001 .. 100]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00161 :** 

*Type* EcucIntegerParamDef

*Name* TcpIpIpV6TxFragmentBufferCount *Parent Container* TcpIpIpV6FragmentationConfig

*Name* TcpIpIpV6ReassemblyTimeout *Parent Container* TcpIpIpV6FragmentationConfig *Description* [RFC2460 4.5 Fragment Header]

*Multiplicity Configuration* 

*Type* EcucIntegerParamDef

123 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

124 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1500

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00162 :** 

*Type* EcucIntegerParamDef

*Range* 1500 .. 65535

*Scope / Dependency* scope: local

*Name* TcpIpIpV6TxFragmentBufferSize *Parent Container* TcpIpIpV6FragmentationConfig

*Description* Size of each fragment tx buffer in bytes

TcpIpNdpSlaacConfig : EcucParamConfContainerDef

TcpIpNdpArNudConfig : EcucParamConfContainerDef

TcpIpNdpPrefixRouterDiscoveryConfig : EcucParamConfContainerDef

Specifies the configuration parameters of the Neighbor Discovery Protocol

This container may be referenced by multiple IPv6 instances if they shall

This container may have multiple instances if different configurations are

Specifies the configuration parameters for NDP Address Resolution and Neighbor Unreachability

0..1 Specifies the configuration parameters for NDP Prefix

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

use the same configuration.

required for different IPv6 instances.

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

125 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpNdpSlaacConfig 0..1 Specifies the configuration parameters for StateLess

Detection.

and Router Discovery.

Address AutoConfiguration.

TcpIpNdpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-124-0"></span>**10.2.28 TcpIpNdpConfig**

*Description* 

g

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00112 :**  *Container Name* TcpIpNdpConfig

TcpIpNdpArNudConfig 0..1

TcpIpNdpPrefixRouterDiscoveryConfi

for IPv6

*Container Name Multiplicity Scope / Dependency* 

126 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpNdpMaxNeighborCacheSize : EcucIntegerParamDef

TcpIpNdpDefaultReachableTime : EcucFloatParamDef

TcpIpNdpDefaultRetransTimer : EcucFloatParamDef

TcpIpNdpNumUnicastSolicitations : EcucIntegerParamDef

TcpIpNdpNumMulticastSolicitations : EcucIntegerParamDef

TcpIpNdpDefensiveProcessing : EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpNdpDelayFirstProbeTime : EcucFloatParamDef

TcpIpNdpMinRandomFactor : EcucIntegerParamDef

TcpIpNdpMaxRandomFactor : EcucIntegerParamDef

TcpIpNdpNeighborUnreachabilityDetectionEnabled : EcucBooleanParamDef

TcpIpNdpRandomReachableTimeEnabled : EcucBooleanParamDef

TcpIpNdpPacketQueueEnabled : EcucBooleanParamDef

min = 1 max = 254 defaultValue = 5

min = 0 max = 120 defaultValue = 30

min = 0 max = 60 defaultValue = 1

min = 0 max = 255 defaultValue = 3

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 defaultValue = 3

min = 0 max = 60 defaultValue = 5

min = 0 max = 100 defaultValue = 5

min = 0 max = 100 defaultValue = 15

defaultValue = true

defaultValue = true

defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

127 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpNdpArNudConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

128 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* If enabled the NDP shall only process Neighbor Advertisements which are

<span id="page-127-0"></span>**10.2.29 TcpIpNdpArNudConfig**

*Configuration Parameters*

*Multiplicity* 1

*Multiplicity* 1

*Range* [0 .. 60] *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* [0 .. 120] *Default value* 30 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00123 :**  *Container Name* TcpIpNdpArNudConfig

*SWS Item* **ECUC\_TcpIp\_00130 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00165 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00201 :** 

*Parent Container* TcpIpNdpArNudConfig

*Name* TcpIpNdpDefensiveProcessing

*Name* TcpIpNdpDefaultRetransTimer

neighbor."

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpDefaultReachableTime

Variables].

confirmation."

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

[RFC4861 6.3.2. Host Variables].

*Description* Specifies the configuration parameters for NDP Address Resolution and Neighbor Unreachability Detection.

*Description* Configuration of the ReachableTime (s) specified in [RFC4861 6.3.2. Host

Default: REACHABLE\_TIME = 30 seconds

*Description* Configures the default value (s) for the RetransTimer variable specified in

Default: RETRANS\_TIMER = 1 second

*Link time* -- *Post-build time* --

"The time a neighbor is considered reachable after receiving a reachability

If "TcpIpNdpDynamicReachableTimeEnabled" is checked, this value may

"The time between retransmissions of Neighbor Solicitation messages to a neighbor when resolving the address or when probing the reachability of a

If "TcpIpNdpDynamicRetransTimeEnabled" is checked, this value may be

reconfigured based on received Router Advertisements.

be reconfigured based on received Router Advertisements.

received in reaction to a previously transmitted Neighbor Solicitation as well as skipping updates to the Neighbor Cache based on received Neighbor Solicitations. If disabled all Neighbor Advertisements and

Solicitations shall be processed as specified in RFC4861. [RFC4861 7.2.5. Receipt of Neighbor Advertisements]

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 100

*Range* 1 .. 254 *Default value* 5 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* [0 .. 60] *Default value* 5 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00133 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00129 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00135 :**  *Name* TcpIpNdpMaxRandomFactor *Parent Container* TcpIpNdpArNudConfig

*Type* EcucIntegerParamDef

*Name* TcpIpNdpMaxNeighborCacheSize

*Name* TcpIpNdpDelayFirstProbeTime

*Value Configuration Class Pre-compile time* X All Variants

*Description* Delay before sending the first NUD probe in (s).

*Value Configuration Class Pre-compile time* X All Variants

*Description* Maximum number of entries in the neighbor cache.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Maximum random factor used for randomization

*Link time* -- *Post-build time* --

[RFC4861 10. Protocol Constants]

*Link time* -- *Post-build time* --

[RFC4861 7.3.3. Node Behavior]

<span id="page-128-0"></span>*Link time* -- *Post-build time* --

[RFC4861 5.1. Conceptual Data Structures]

Default: DELAY\_FIRST\_PROBE\_TIME = 5 seconds

129 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

Default: 15 (MAX\_RANDOM\_FACTOR = 1.5)

130 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Default value* 15 *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* 3 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 100 *Default value* 5 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00134 :**  *Name* TcpIpNdpMinRandomFactor *Parent Container* TcpIpNdpArNudConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00136 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00132 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucIntegerParamDef

*Name* TcpIpNdpNumMulticastSolicitations

*Value Configuration Class Pre-compile time* X All Variants

*Description* Minimum random factor used for randomization

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpNeighborUnreachabilityDetectionEnabled

turned on.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Maximum number of multicast solicitations that will be sent when performing address resolution.

[RFC4861 7.2.2. Sending Neighbor Solicitations]

Default: MAX\_MULTICAST\_SOLICIT = 3

*Link time* -- *Post-build time* --

[RFC4861 10. Protocol Constants]

*Link time* -- *Post-build time* --

Default: 5 (MIN\_RANDOM\_FACTOR = 0.5)

*Description* Neighbor Unreachability Detection is used to remove unused entries from

the neighbor cache. This feature is a basic feature of NDP and should be

131 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*SWS Item* **ECUC\_TcpIp\_00131 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00171 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00137 :** 

*Parent Container* TcpIpNdpArNudConfig

*Type* EcucBooleanParamDef

*Name* TcpIpNdpPacketQueueEnabled

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* 3 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* TcpIpNdpNumUnicastSolicitations

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpRandomReachableTimeEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

time

*Description* Maximum number of unicast solicitations that will be sent when performig

Neighbor Unreachability Detection. [RFC4861 7.3.3. Node Behavior]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) support of a NDP Packet Queue according to IETF RFC 4861, section 7.2.2.

*Description* If enabled the value of ReachableTime will be multiplied with a random

[RFC4861 6.3.2. Host Variables / ReachableTime]

value between MIN\_RANDOM\_FACTOR and MAX\_RANDOM\_FACTOR in order to prevent multiple nodes from transmitting at exactly the same

Default: MAX\_UNICAST\_SOLICIT = 3

> TcpIpNdpPrefixListEntryPrefixLength : EcucIntegerParamDef

TcpIpNdpPrefixListEntryPrefixAddress : EcucStringParamDef

min = 0 max = 128

+parameter

+parameter

TcpIpNdpDestinationCacheSize : EcucIntegerParamDef

> TcpIpNdpPrefixListSize : EcucIntegerParamDef

TcpIpNdpDefaultRouterListSize : EcucIntegerParamDef

TcpIpNdpRndRtrSolicitationDelayEnabled : EcucBooleanParamDef

TcpIpNdpMaxRtrSolicitations : EcucIntegerParamDef

TcpIpNdpMaxRtrSolicitationDelay : EcucFloatParamDef

TcpIpNdpRtrSolicitationInterval : EcucFloatParamDef

TcpIpNdpDynamicRetransTimeEnabled : EcucBooleanParamDef

TcpIpNdpDynamicReachableTimeEnabled : EcucBooleanParamDef

TcpIpNdpDynamicHopLimitEnabled : EcucBooleanParamDef

TcpIpNdpDynamicMtuEnabled : EcucBooleanParamDef

min = 1 max = 254 defaultValue = 5

min = 1 max = 254 defaultValue = 5

min = 2 max = 254 defaultValue = 2

min = 0 max = 255 defaultValue = 3

min = 0.001 max = 60 defaultValue = 1

min = 0.001 max = 60 defaultValue = 4

defaultValue = true

defaultValue = true

defaultValue = true

defaultValue = false TcpIpNdpPrefixList : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpNdpPrefixListEntry : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

<span id="page-131-0"></span>**10.2.30 TcpIpNdpPrefixRouterDiscoveryConfig**

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = true

132 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpNdpPrefixRouterDiscoveryConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

133 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Allow dynamic reconfiguration of link MTU via Router Advertisements.

*SWS Item* **ECUC\_TcpIp\_00124 :** 

*SWS Item* **ECUC\_TcpIp\_00139 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00138 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00147 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00148 :** 

*Name* TcpIpNdpDynamicMtuEnabled

*Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

[RFC4861 4.6.4. MTU]

*Name* TcpIpNdpDynamicHopLimitEnabled *Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

*Name* TcpIpNdpDestinationCacheSize *Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

*Name* TcpIpNdpDefaultRouterListSize

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 1 .. 254 *Default value* 5 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 2 .. 254 *Default value* 2 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* TcpIpNdpPrefixRouterDiscoveryConfig

Discovery.

*Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig *Description* Maximum number of default router entries.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Maximum number of entries in the destination cache.

*Value Configuration Class Pre-compile time* X All Variants

Router Advertisements.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* If enabled the default hop limit may be reconfigured based on received

[RFC4861 6.3.4. Processing Received Router Advertisements]

*Link time* -- *Post-build time* --

*Description* Specifies the configuration parameters for NDP Prefix and Router

[RFC4861 5.1. Conceptual Data Structures]

[RFC4861 5.1. Conceptual Data Structures]

134 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* 1 *Post-Build Variant Value* false

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00146 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00145 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00143 :** 

*Type* EcucFloatParamDef

*Range* [0.001 .. 60]

*Name* TcpIpNdpMaxRtrSolicitationDelay *Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpDynamicReachableTimeEnabled *Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

Default: Enabled

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpDynamicRetransTimeEnabled *Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

Default: Enabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* If enabled the default Retransmit Timer value may be reconfigured based

on received Router Advertisements.

*Link time* -- *Post-build time* --

*Description* Maximum delay before the first Router Solicitation will be sent after

[RFC4861 6.3.7. Sending Router Solicitations]

Default: MAX\_RTR\_SOLICITATION\_DELAY = 1 second

interface initialization in (s).

*Link time* -- *Post-build time* --

*Description* If enabled the default Reachable Time value may be reconfigured based on received Router Advertisements.

[RFC4861 6.3.4. Processing Received Router Advertisements]

[RFC4861 6.3.4. Processing Received Router Advertisements]

135 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

*Description* Maximum number of entries in the on-link prefix list.

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpRndRtrSolicitationDelayEnabled *Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

milliseconds.

Default: Enabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* If enabled the first router solicitation will be delayed randomly from

[RFC4861 6.3.7. Sending Router Solicitations]

[0...MAX\_RTR\_SOLICITATION\_DELAY]. Otherwise the first router solicitation will be sent after exactly MAX\_RTR\_SOLICITATION\_DELAY

*Link time* -- *Post-build time* --

[RFC4861 5.1. Conceptual Data Structures]

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Range* 1 .. 254 *Default value* 5 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* 3 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00142 :**  *Name* TcpIpNdpMaxRtrSolicitations

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00140 :**  *Name* TcpIpNdpPrefixListSize

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00141 :** 

*Type* EcucBooleanParamDef

*Link time* -- *Post-build time* --

*Description* Maximum number of Router Solicitations that will be sent before the first Router Advertisement has been received. 0 = No Router Solicitations will be sent.

[RFC4861 6.3.7. Sending Router Solicitations]

This has no impact on handling Router Advertisements.

Default: MAX\_RTR\_SOLICITATIONS = 3 transmissions

136 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Interval between consecutive Router Solicitations in (s).

*Value Configuration Class Pre-compile time* X All Variants

4861 Section 5.1.

*Container Name Multiplicity Scope / Dependency*  TcpIpNdpPrefixListEntry 1..\* Single entry in the prefix list.

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

TcpIpNdpPrefixList 0..1 Specifies a list of prefixes to be treated as "on-link" according

*Description* Specifies a list of prefixes to be treated as "on-link" according to IETF RFC

to IETF RFC 4861 Section 5.1.

[RFC4861 6.3.7. Sending Router Solicitations]

Default: RTR\_SOLICITATION\_INTERVAL = 4 seconds

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* 4 *Post-Build Variant Value* false

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00144 :** 

*Type* EcucFloatParamDef

*Range* [0.001 .. 60]

*Scope / Dependency* scope: local

<span id="page-135-0"></span>**10.2.31 TcpIpNdpPrefixList**

*Configuration Parameters* 

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00205 :**  *Container Name* TcpIpNdpPrefixList

<span id="page-135-1"></span>**10.2.32 TcpIpNdpPrefixListEntry**

*SWS Item* **ECUC\_TcpIp\_00206 :**  *Container Name* TcpIpNdpPrefixListEntry *Description* Single entry in the prefix list.

*SWS Item* **ECUC\_TcpIp\_00208 :** 

*Parent Container* TcpIpNdpPrefixListEntry

*Name* TcpIpNdpPrefixListEntryPrefixAddress

*Name* TcpIpNdpRtrSolicitationInterval

*Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

137 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpNdpSlaacDadRetransmissionDelay : EcucFloatParamDef

TcpIpNdpSlaacOptimisticDadEnabled : EcucBooleanParamDef

TcpIpNdpSlaacDelayEnabled : EcucBooleanParamDef

defaultValue = false

defaultValue = false

TcpIpNdpSlaacDadNumberOfTransmissions : EcucIntegerParamDef

min = 0 max = 10 defaultValue = 1

min = 0 max = 254 defaultValue = 1

*Description* The prefix of an IP address. This prefix can be used for on-link

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

+parameter

+parameter

+parameter

+parameter

determination.

*Value Configuration Class Pre-compile time* X All Variants

*Description* The number of leading bits in the Prefix that are valid.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

TcpIpNdpSlaacConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

*Range* 0 .. 128 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00207 :** 

*Parent Container* TcpIpNdpPrefixListEntry

*Type* EcucIntegerParamDef

*Name* TcpIpNdpPrefixListEntryPrefixLength

138 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* If enabled transmission of the first DAD Neighbor Solicitation will be

address at the same time."

<span id="page-137-0"></span>**10.2.33 TcpIpNdpSlaacConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Range* [0 .. 10] *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 254 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00122 :**  *Container Name* TcpIpNdpSlaacConfig

*SWS Item* **ECUC\_TcpIp\_00128 :** 

*Parent Container* TcpIpNdpSlaacConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00127 :** 

*Parent Container* TcpIpNdpSlaacConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00125 :**  *Name* TcpIpNdpSlaacDelayEnabled

*Parent Container* TcpIpNdpSlaacConfig

*Description* Specifies the configuration parameters for StateLess Address

*Description* Number of Neighbor Solicitations that have to be unanswered in order to

Default: DupAddrDetectTransmits = 1

Setting this value to 0 turns off DAD.

*Link time* -- *Post-build time* --

*Description* Sets the maximum value for the address configuration delay (s).

*Link time* -- *Post-build time* --

[RFC4861 5.1. Node Configuration Variables]

set an autoconfigurated address to PREFERRED (usable) state.

According to [RFC4861 5.4.2. Sending Neighbor Solicitation Messages] this value should be the same as MAX\_RTR\_SOLICITATION\_DELAY.

Default: MAX\_RTR\_SOLICITATION\_DELAY = 1 second

delayed by a random value from [0...MAX\_DAD\_DELAY].

"This serves to alleviate congestion when many nodes start up on the link at the same time, such as after a power failure, and may help to avoid race conditions when more than one node is trying to solicit for the same

"The delay will avoid similar congestion when multiple nodes are going to

AutoConfiguration.

*Name* TcpIpNdpSlaacDadNumberOfTransmissions

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpSlaacDadRetransmissionDelay

*Value Configuration Class Pre-compile time* X All Variants

configure addresses by receiving the same single multicast router

[RFC4861 5.4.2. Sending Neighbor Solicitation Messages]

advertisement."

Default: True

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpNdpSlaacOptimisticDadEnabled

RFC4429.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enable Optimistic Duplicate Address Detection (DAD) according to

*Link time* -- *Post-build time* --

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00126 :** 

*Parent Container* TcpIpNdpSlaacConfig

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

139 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

140 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpLocalAddr : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpAddrId :EcucIntegerParamDef

TCPIP\_UNICAST : EcucEnumerationLiteralDef

+literal

+literal

+destination

+literal

+literal

TCPIP\_MULTICAST : EcucEnumerationLiteralDef

TcpIpCtrl : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpAssignmentMethod : EcucEnumerationParamDef

TcpIpAssignmentTrigger : EcucEnumerationParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpAssignmentPriority : EcucIntegerParamDef min = 1 max = 3

> TcpIpStaticIpAddress : EcucStringParamDef

TcpIpAssignmentLifetime : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = TCPIP\_FORGET

TcpIpNetmask :EcucIntegerParamDef

TcpIpDefaultRouter : EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpIpV6ConfigExtHeaderFilter :EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

TCPIP\_STATIC : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

TCPIP\_LINKLOCAL : EcucEnumerationLiteralDef

TCPIP\_IPV6\_ROUTER : EcucEnumerationLiteralDef

TCPIP\_LINKLOCAL\_DOIP : EcucEnumerationLiteralDef

TCPIP\_MANUAL : EcucEnumerationLiteralDef

TCPIP\_AUTOMATIC : EcucEnumerationLiteralDef

+literal

+literal

TCPIP\_FORGET : EcucEnumerationLiteralDef

TCPIP\_STORE : EcucEnumerationLiteralDef

TCPIP\_DHCP : EcucEnumerationLiteralDef

TCPIP\_ANYCAST : EcucEnumerationLiteralDef

TCPIP\_AF\_INET6 : EcucEnumerationLiteralDef

TCPIP\_AF\_INET : EcucEnumerationLiteralDef

TcpIpDomainType : EcucEnumerationParamDef

TcpIpAddressType : EcucEnumerationParamDef

> TcpIpCtrlRef : EcucReferenceDef

TcpIpAddrAssignment : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpStaticIpAddressConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpLocalAddrIPv6ExtHeaderFilterRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

+reference

+subContainer

+subContainer

141 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TCPIP\_AF\_INET6 IPv6 address

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-140-0"></span>**10.2.34 TcpIpLocalAddr**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_TcpIp\_00020 :**  *Container Name* TcpIpLocalAddr

*SWS Item* **ECUC\_TcpIp\_00031 :**  *Name* TcpIpAddressType *Parent Container* TcpIpLocalAddr *Description* Address type.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_TcpIp\_00029 :** 

*Name* TcpIpAddrId *Parent Container* TcpIpLocalAddr

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_TcpIp\_00030 :**  *Name* TcpIpDomainType *Parent Container* TcpIpLocalAddr *Description* Address family.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_TcpIp\_00032 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* Specifies the local IP (Internet Protocol) addresses used for IP

communication.

*Range* TCPIP\_ANYCAST Anycast address

*Description* IP address table identifier assigned by TCP/IP stack.

*Value Configuration Class Pre-compile time* X All Variants

*Range* TCPIP\_AF\_INET IPv4 address

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

TCPIP\_MULTICAST Multicast address. TCPIP\_UNICAST Unicast address

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

142 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

If TcpIpAssignmentMethod = TCPIP\_STATIC then TcpIpAssignmentLifetime shall

*Description* Defines the lifetime of a dynamically fetched IP address.

*Name* TcpIpCtrlRef *Parent Container* TcpIpLocalAddr

*Type* Reference to [ TcpIpCtrl ]

*SWS Item* **ECUC\_TcpIp\_00200 :** 

*Name* TcpIpLocalAddrIPv6ExtHeaderFilterRef

*Container Name Multiplicity Scope / Dependency* 

local IPv6 address.

TCPIP\_AF\_INET6.

*Type* Reference to [ TcpIpIpV6ConfigExtHeaderFilter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* dependency: only relevant if TcpIpDomainType = TCPIP\_AF\_INET6

TcpIpAddrAssignment 1..\* This container is a subcontainer of TcpIpLocalAddr and

parameters.

*Description* This container is a subcontainer of TcpIpLocalAddr and specifies the assignment policy for the IP address.

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

TcpIpStaticIpAddressConfig 0..1

<span id="page-141-0"></span>**10.2.35 TcpIpAddrAssignment**

*SWS Item* **ECUC\_TcpIp\_00186 :**  *Name* TcpIpAssignmentLifetime *Parent Container* TcpIpAddrAssignment

*Configuration Parameters* 

*SWS Item* **ECUC\_TcpIp\_00033 :**  *Container Name* TcpIpAddrAssignment

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* TcpIpLocalAddr

*Description* Reference to a TcpIpCtrl specifying the EthIf Controller where the IP

*Description* Reference to a set of IPv6 Extension Headers which are allowed for this

<span id="page-141-1"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Note: this parameter is only relevant if the related TcpIpDomainType is

specifies the assignment policy for the IP address.

This container is a subcontainer of TcpIpLocalAddr and specifies a static IP address including directly related

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

address shall be assigned.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

assigned just use it for this link-up time.

assigned store the address persistently.

143 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Priority of assignment (1 is highest). If a new address from an assignment

be omitted.

scope: local

*Description* Method of address assignment

scope: local

*SWS Item* **ECUC\_TcpIp\_00037 :**  *Name* TcpIpAssignmentPriority *Parent Container* TcpIpAddrAssignment

*Type* EcucIntegerParamDef

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_TcpIp\_00035 :**  *Name* TcpIpAssignmentMethod *Parent Container* TcpIpAddrAssignment

*Range* TCPIP\_FORGET After a dynamic IP address has been

*Range* TCPIP\_DHCP Dynamic Assigned IP Address using

TCPIP\_STORE After a dynamic IP address has been

DHCP

Assignment

Router Advertisement

Assignment using DoIP Parameters

TCPIP\_IPV6\_ROUTER Dynamic Configured IPv6 Address by

TCPIP\_LINKLOCAL Linklocal IPv4/IPv6 Address

TCPIP\_LINKLOCAL\_DOIP Linklocal IPv4/IPv6 Address

TCPIP\_STATIC Static Assigned IP Address

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> method with a higher priority is available, it overwrites the IP address previously assigned by an assignment method with a lower priority.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* EcucEnumerationParamDef

*Default value* TCPIP\_FORGET

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Range* 1 .. 3 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00036 :** 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

144 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Network mask of IPv4 address or address prefix of IPv6 address in CIDR

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Notation, i.e. decimal value between 0 and 32 (IPv4) or 0 and 128 (IPv6)

*Name* TcpIpAssignmentTrigger *Parent Container* TcpIpAddrAssignment

*Multiplicity* 1

*Variant Value* true

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* TcpIpNetmask

*SWS Item* **ECUC\_TcpIp\_00039 :** 

*Parent Container* TcpIpStaticIpAddressConfig

*Post-Build Variant* 

*Class* 

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* Trigger of address assignment.

scope: local

<span id="page-143-0"></span>**10.2.36 TcpIpStaticIpAddressConfig**

*SWS Item* **ECUC\_TcpIp\_00034 :**  *Container Name* TcpIpStaticIpAddressConfig

*SWS Item* **ECUC\_TcpIp\_00040 :**  *Name* TcpIpDefaultRouter

*Type* EcucStringParamDef

*Parent Container* TcpIpStaticIpAddressConfig

*Description* IP address of default router (gateway)

*Range* TCPIP\_AUTOMATIC Assignment shall be initiated automatically by

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This container is a subcontainer of TcpIpLocalAddr and specifies a static IP address including directly related parameters.

TCP/IP stack.

TcpIp\_RequestIpAddrAssignment().

TCPIP\_MANUAL Assignment shall be initiated manually via

*Type* EcucEnumerationParamDef

> NvMNvramBlockIdentifier : EcucIntegerParamDef symbolicNameValue = true

> > *(from Nvm)*

min = 2 max = 65535

+parameter

that describes the number of significant bits defining the network number

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> TcpIpNvmBlock : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> NvMBlockDescriptor : EcucParamConfContainerDef

+destination

+subContainer

upperMultiplicity = 65536 lowerMultiplicity = 1 *(from Nvm)*

wildcard. See TcpIp\_Bind() for more details.

To specify any IP address for a certain EthIfCtrl, "ANY" has to be set as

or prefix of an IP address.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

TcpIpConfig : EcucParamConfContainerDef

TcpIpNvmBlockDescriptorRef : EcucSymbolicNameReferenceDef

+reference

*SWS Item* **ECUC\_TcpIp\_00038 :**  *Name* TcpIpStaticIpAddress *Parent Container* TcpIpStaticIpAddressConfig

*Description* Static IP Address.

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Range* 0 .. 128 *Default value* --

*Type* EcucIntegerParamDef

145 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

> TcpIpPhysAddrChgHandlerHeaderFileName : EcucStringParamDef

> > lowerMultiplicity = 1 upperMultiplicity = 1 minLength = 1 maxLength = 32

TcpIpPhysAddrChgHandlerName : EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-145-2"></span>Configuration of optional usage of Nvm in case the TcpIp module requires non volatile memory in the Ecu to store information (e.g. IP Address

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

+parameter

+parameter

This container is a subcontainer of TcpIpPhysAddrConfig and specifies the configuration parameters for physical address

*Pre-compile time* X VARIANT-PRE-COMPILE

received via DHCP and shall be stored).

*Description* Reference to the Nvm block description in the Nvm module configuration.

*Post-build time* --

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

TcpIpPhysAddrChgHandler : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

146 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

change handler.

<span id="page-145-0"></span>**10.2.37 TcpIpNvmBlock**

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

TcpIpPhysAddrConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Description* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00184 :**  *Container Name* TcpIpNvmBlock

*SWS Item* **ECUC\_TcpIp\_00185 :**  *Name* TcpIpNvmBlockDescriptorRef

*Parent Container* TcpIpNvmBlock

*Scope / Dependency* scope: ECU

+subContainer

<span id="page-145-1"></span>**10.2.38 TcpIpPhysAddrConfig**

*Configuration Parameters* 

TcpIpPhysAddrChgHandler 0..1

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00083 :**  *Container Name* TcpIpPhysAddrConfig

*Description* Specifies the physical address configuration.

*Container Name Multiplicity Scope / Dependency* 

This container is a subcontainer of TcpIpPhysAddrConfig and specifies the configuration parameters for physical address change

definition of the physical address change handler function.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

147 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-146-0"></span>**10.2.39 TcpIpPhysAddrChgHandler**

*SWS Item* **ECUC\_TcpIp\_00084 :**  *Container Name* TcpIpPhysAddrChgHandler

*SWS Item* **ECUC\_TcpIp\_00085 :** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_TcpIp\_00086 :** 

*Type* EcucFunctionNameDef

*Name* TcpIpPhysAddrChgHandlerName *Parent Container* TcpIpPhysAddrChgHandler

*Parent Container* TcpIpPhysAddrChgHandler

handler.

*Name* TcpIpPhysAddrChgHandlerHeaderFileName

*Description* This parameter specifies the name of the header file containing the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

<Up>\_PhysAddrTableChg.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the name of the physical address change function

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* 32 *minLength* 1 *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

> CDD : EcucEnumerationLiteralDef

+literal

+literal

SOAD : EcucEnumerationLiteralDef

148 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpSocketOwnerUpperLayerType : EcucEnumerationParamDef

TcpIpSocketOwnerHeaderFileName : EcucStringParamDef

TcpIpSocketOwnerTcpIpEventName : EcucFunctionNameDef

TcpIpSocketOwnerRxIndicationName : EcucStringParamDef

TcpIpSocketOwnerTxConfirmationName : EcucStringParamDef

TcpIpSocketOwnerTcpAcceptedName : EcucStringParamDef

TcpIpSocketOwnerTcpConnectedName : EcucStringParamDef

TcpIpSocketOwnerCopyTxDataName : EcucStringParamDef

TcpIpSocketOwnerLocalIpAddrAssignmentChgName : EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpSocketOwner : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

and specifies an upper layer of TcpIp that uses the socket API.

149 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-148-0"></span>**10.2.40 TcpIpSocketOwnerConfig**

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

<span id="page-148-1"></span>**10.2.41 TcpIpSocketOwner**

*SWS Item* **ECUC\_TcpIp\_00173 :**  *Container Name* TcpIpSocketOwner

*SWS Item* **ECUC\_TcpIp\_00180 :** 

*Parent Container* TcpIpSocketOwner

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*SWS Item* **ECUC\_TcpIp\_00175 :** 

*Parent Container* TcpIpSocketOwner

*Type* EcucStringParamDef

*Name* TcpIpSocketOwnerHeaderFileName

set to CDD.

*Name* TcpIpSocketOwnerCopyTxDataName

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00172 :**  *Container Name* TcpIpSocketOwnerConfig

*Container Name Multiplicity Scope / Dependency* 

*Description* Specifies the upper layer modules of TcpIp using the socket API.

TcpIpSocketOwner 1..\* This container is a subcontainer of TcpIpSocketOwnerConfig

*Description* This container is a subcontainer of TcpIpSocketOwnerConfig and specifies an upper layer of TcpIp that uses the socket API.

*Description* This parameter defines the name of the <Up\_CopyTxData> function of the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter specifies the name of the header file containing the

if TcpIpSocketOwnerUpperLayerType is set to CDD.

dependency: TcpIpSocketOwnerUpperLayerType

TcpIpSocketOwner module. The function name shall only be configurable

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

definition of the TcpIpSocketOwner module functions. The header file name shall only be configurable if TcpIpSocketOwnerUpperLayerType is

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

function of the TcpIpSocketOwner module. The function name shall only be configurable if TcpIpSocketOwnerUpperLayerType is set to CDD.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

TcpIpSocketOwner module. The function name shall only be configurable

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

TcpIpSocketOwner module. The function name shall only be configurable

150 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* This parameter defines the name of the <Up\_TcpAccepted> function of the

if TcpIpSocketOwnerUpperLayerType is set to CDD.

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00181 :** 

*Parent Container* TcpIpSocketOwner

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_TcpIp\_00176 :** 

*Parent Container* TcpIpSocketOwner

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_TcpIp\_00178 :** 

*Parent Container* TcpIpSocketOwner

*Type* EcucStringParamDef

*Name* TcpIpSocketOwnerTcpAcceptedName

*Name* TcpIpSocketOwnerRxIndicationName

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: TcpIpSocketOwnerUpperLayerType

*Description* This parameter defines the name of the <Up\_RxIndication> function of the

if TcpIpSocketOwnerUpperLayerType is set to CDD.

dependency: TcpIpSocketOwnerUpperLayerType

*Name* TcpIpSocketOwnerLocalIpAddrAssignmentChgName

dependency: TcpIpSocketOwnerUpperLayerType

*Description* This parameter defines the name of the <Up\_LocalIpAddrAssignmentChg>

151 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* This parameter defines the name of the <Up\_TxConfirmation> function of

dependency: TcpIpSocketOwnerUpperLayerType

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_TcpIp\_00179 :** 

*Parent Container* TcpIpSocketOwner

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00197 :** 

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_TcpIp\_00177 :** 

*Parent Container* TcpIpSocketOwner

*Name* TcpIpSocketOwnerTxConfirmationName

*Parent Container* TcpIpSocketOwner

*Name* TcpIpSocketOwnerTcpIpEventName

*Name* TcpIpSocketOwnerTcpConnectedName

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: TcpIpSocketOwnerUpperLayerType

if TcpIpSocketOwnerUpperLayerType is set to CDD.

*Description* This parameter defines the name of the <Up\_TcpIpEvent> function of the

dependency: TcpIpSocketOwnerUpperLayerType

*Description* This parameter defines the name of the <Up\_TcpConnected> function of

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

the TcpIpSocketOwner module. The function name shall only be configurable if TcpIpSocketOwnerUpperLayerType is set to CDD.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

TcpIpSocketOwner module. The function name shall only be configurable

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

the TcpIpSocketOwner module. The function name shall only be configurable if TcpIpSocketOwnerUpperLayerType is set to CDD.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

SOAD Socket Adaptor

*Description* This parameter specifies the type of the upper layer module.

*Range* CDD Complex Driver

dependency: TcpIpSocketOwnerUpperLayerType

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00174 :** 

*Type* EcucEnumerationParamDef

scope: local

*Parent Container* TcpIpSocketOwner

*Multiplicity* 1

*Post-Build Variant Value* true

*No Included Containers* 

*Configuration* 

*Value* 

*Class*

*Scope / Dependency* 

*Name* TcpIpSocketOwnerUpperLayerType

152 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

> TcpIpTcpSlowStartEnabled : EcucBooleanParamDef

TcpIpTcpFastRetransmitEnabled : EcucBooleanParamDef

> TcpIpTcpSynMaxRtx : EcucIntegerParamDef

TcpIpTcpFinWait2Timeout : EcucFloatParamDef

TcpIpTcpRetransmissionTimeout : EcucFloatParamDef

TcpIpTcpKeepAliveInterval : EcucFloatParamDef

TcpIpTcpKeepAliveEnabled : EcucBooleanParamDef

TcpIpTcpConfigOptionFilterId : EcucIntegerParamDef

TcpIpTcpConfigOptionFilterEntry : EcucIntegerParamDef

defaultValue = false

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF

min = 0.001 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

min = 0 max = 255

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = \*

max = 65535 TcpIpTcpTtl :EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

153 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpTcpNagleEnabled : EcucBooleanParamDef

TcpIpTcpCongestionAvoidanceEnabled : EcucBooleanParamDef

> TcpIpTcpFastRecoveryEnabled : EcucBooleanParamDef

TcpIpTcpSynReceivedTimeout : EcucFloatParamDef

TcpIpTcpMsl :EcucFloatParamDef

TcpIpTcpMaxRtx :EcucIntegerParamDef

TcpIpTcpKeepAliveProbesMax : EcucIntegerParamDef

TcpIpTcpReceiveWindowMax : EcucIntegerParamDef

TcpIpTcpKeepAliveTime : EcucFloatParamDef

min = 0 max = INF

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

min = 0 max = 65535

min = 0 max = INF defaultValue = 7200 TcpIpTcpConfigOptionFilter : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTcpConfig : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

154 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Timeout in [s] to receive a FIN from the remote node (after this node has

initiated connection termination), i.e. maximum time waiting in FINWAIT-2

for a connection termination request from the remote TCP.

<span id="page-153-0"></span>**10.2.42 TcpIpTcpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_TcpIp\_00025 :**  *Container Name* TcpIpTcpConfig

*SWS Item* **ECUC\_TcpIp\_00061 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00063 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00062 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00066 :**  *Name* TcpIpTcpFinWait2Timeout

*Name* TcpIpTcpFastRetransmitEnabled

*Name* TcpIpTcpFastRecoveryEnabled

*Parent Container* TcpIpTcpConfig

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Description* Specifies the configuration parameters of the TCP (Transmission Control

avoidance algorithm according to IETF RFC 5681.

*Description* Enables (TRUE) or disables (FALSE) support of TCP congestion

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) support of TCP Fast Recovery

according to IETF RFC 5681.

*Link time* -- *Post-build time* --

according to IETF RFC 5681.

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) support of TCP Fast Retransmission

Protocol) sub-module.

*Name* TcpIpTcpCongestionAvoidanceEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

155 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

dependency: TcpIpTcpKeepAliveEnabled

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00071 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00087 :** 

*Parent Container* TcpIpTcpConfig

*Name* TcpIpTcpKeepAliveProbesMax

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00082 :**  *Name* TcpIpTcpKeepAliveEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00070 :**  *Name* TcpIpTcpKeepAliveInterval

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

IETF RFC 1122 chapter 4.2.3.6

*Link time* -- *Post-build time* --

*Description* Specifies the interval in [s] between subsequent keepalive probes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

the connection is closed.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: TcpIpTcpKeepAliveEnabled

*Description* Maximum number of times that a TCP Keep Alive is retransmitted before

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Enables (TRUE) or disables (FALSE) TCP Keep Alive Probes according to

156 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) support of Nagle's algorithm

*Name* TcpIpTcpKeepAliveTime

*Description* Specifies the time in [s] between the last data packet sent (simple ACKs

within every MainFunction cycle.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* dependency: TcpIpTcpRetransmissionTimeout

dependency: TcpIpTcpKeepAliveEnabled

*Description* Maximum number of times that a TCP segment is retransmitted before the

TcpIpTcpRetransmissionTimeout is configured.

are not considered data) and the first keepalive probe. Note: Setting this configuration parameter to a value smaller or equal to the value of

TcpIpMainFunctionPeriod results in the transmission of keep alive probes

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TCP connection is closed. This parameter is only valid if

Note: This parameter also applies for FIN retransmissions.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

(Note: TIME-WAIT = 2 x TcpIpTcpMsl - to ensure that the remote node received the acknowledgment to its connection termination request.)

according to IETF RFC 896. If enabled the Nagle's algorithm is activated

*Parent Container* TcpIpTcpConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00069 :**  *Name* TcpIpTcpMaxRtx *Parent Container* TcpIpTcpConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00067 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00059 :**  *Name* TcpIpTcpNagleEnabled

*Description* Maximum segment lifetime in [s].

*Name* TcpIpTcpMsl *Parent Container* TcpIpTcpConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Multiplicity* 1

*Range* [0 .. INF] *Default value* 7200 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

per default for all TCP sockets, but can be deactivated via

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If the timeout is disabled or set to INF, no TCP segments shall be

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TcpIp\_ChangeParameter() API.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Timeout in [s] before an unacknowledged TCP segment is sent again.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

according to IETF RFC 5681.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Default value of maximum receive window in bytes.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00060 :**  *Name* TcpIpTcpSlowStartEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00064 :** 

*Range* [0.001 .. INF]

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00073 :**  *Name* TcpIpTcpReceiveWindowMax

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00068 :** 

*Name* TcpIpTcpRetransmissionTimeout

retransmitted.

157 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) support of TCP slow start algorithm

158 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

shall be silently dropped.

*Name* TcpIpTcpSynMaxRtx *Parent Container* TcpIpTcpConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00065 :** 

*Name* TcpIpTcpSynReceivedTimeout

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

TcpIpTcpConfigOptionFilter 0..\*

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Name* TcpIpTcpTtl *Parent Container* TcpIpTcpConfig

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* TcpIpTcpConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00072 :** 

*Type* EcucIntegerParamDef

*Container Name Multiplicity Scope / Dependency* 

*Description* Maximum number of times that a TCP SYN is retransmitted.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Timeout in [s] to complete a remotely initiated TCP connection

and sent a connection request.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Default Time-to-live value of outgoing TCP packets.

Note: SYN will be retried after TcpIpTcpRetransmissionTimeout. The connection will be dropped if no matching connection request has been

received after the last TCP SYN has been sent and TcpIpTcpRetransmissionTimeout has been expired.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> This container describes the white list for the filtering of TCP options, i.e. segments containing TCP options not listed here

establishment, i.e. maximum time waiting in SYN-RECEIVED for a

confirming connection request acknowledgment after having both received

159 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-158-0"></span>**10.2.43 TcpIpTcpConfigOptionFilter**

*SWS Item* **ECUC\_TcpIp\_00202 :**  *Container Name* TcpIpTcpConfigOptionFilter

*SWS Item* **ECUC\_TcpIp\_00204 :** 

*Type* EcucIntegerParamDef

*Name* TcpIpTcpConfigOptionFilterEntry *Parent Container* TcpIpTcpConfigOptionFilter

*Description* TCP option kind allowed by this filter.

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..\*

*Range* 0 .. 255 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00203 :**  *Name* TcpIpTcpConfigOptionFilterId *Parent Container* TcpIpTcpConfigOptionFilter

*Description* Identification of the TCP option filter.

*Description* This container describes the white list for the filtering of TCP options, i.e.

<span id="page-158-1"></span>segments containing TCP options not listed here shall be silently dropped.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

TcpIpUdpTtl :EcucIntegerParamDef

min = 0 max = 255

+parameter

*Description* Specifies the configuration parameters of the UDP (User Datagram

Protocol) sub-module

*Description* Default Time-to-live value of outgoing UDP packets.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

160 of 160 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

TcpIpUdpConfig : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-159-0"></span>**10.2.44 TcpIpUdpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-159-1"></span>**10.3Published Information**

*SWS Item* **ECUC\_TcpIp\_00026 :**  *Container Name* TcpIpUdpConfig

*SWS Item* **ECUC\_TcpIp\_00075 :** 

*Type* EcucIntegerParamDef

*Name* TcpIpUdpTtl *Parent Container* TcpIpUdpConfig