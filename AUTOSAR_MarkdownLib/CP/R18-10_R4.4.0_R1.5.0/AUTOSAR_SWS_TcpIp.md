Introduction of Transport Layer Security - TLS (DRAFT) ARP timing improvements

minor corrections / clarifications /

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

 Introduction of diagnostic features Clarifications and corrections of

editorial changes

requirements Editorial changes

requirements Editorial changes

requirements Editorial changes

communication Support for Switch

Auto-Configuration

(CDD)

requirements Editorial changes

1 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of TCP/IP Stack

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 617

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

 Added control functions for ARP Clarifications and corrections of

Removed chapter(s) on change

requirements Editorial changes

documentation

Initial Release

2 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

3 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

10.2.17 [TcpIpAutoIpConfig...........................................................................](#page-125-0) 126 10.2.18 [TcpIpDhcpConfig.............................................................................](#page-126-0) 127 10.2.19 TcpIpIcmpConfig [.............................................................................](#page-127-0) 128 10.2.20 [TcpIpIcmpMsgHandler.....................................................................](#page-128-0) 129 10.2.21 TcpIpIpFragmentationConfig [...........................................................](#page-129-0) 130 10.2.22 [TcpIpIpV6Config..............................................................................](#page-131-0) 132 10.2.23 [TcpIpDhcpV6Config.........................................................................](#page-133-0) 134 10.2.24 TcpIpIcmpV6Config [.........................................................................](#page-136-0) 137 10.2.25 TcpIpIcmpV6MsgHandler [................................................................](#page-138-0) 139 10.2.26 [TcpIpIpV6ConfigExtHeaderFilter.....................................................](#page-138-1) 139 10.2.27 [TcpIpIpV6FragmentationConfig.......................................................](#page-141-0) 142 10.2.28 [TcpIpNdpConfig...............................................................................](#page-144-0) 145 10.2.29 [TcpIpNdpArNudConfig.....................................................................](#page-147-0) 148 10.2.30 [TcpIpNdpPrefixRouterDiscoveryConfig](#page-151-0) ........................................... 152 10.2.31 TcpIpNdpPrefixList [..........................................................................](#page-155-0) 156 10.2.32 TcpIpNdpPrefixListEntry [..................................................................](#page-155-1) 156 10.2.33 [TcpIpNdpSlaacConfig......................................................................](#page-157-0) 158 10.2.34 TcpIpLocalAddr [...............................................................................](#page-160-0) 161 10.2.35 TcpIpAddrAssignment [.....................................................................](#page-161-0) 162 10.2.36 TcpIpStaticIpAddressConfig [............................................................](#page-163-0) 164 10.2.37 TcpIpNvmBlock [...............................................................................](#page-165-0) 166 10.2.38 [TcpIpPhysAddrConfig......................................................................](#page-165-1) 166 10.2.39 [TcpIpPhysAddrChgHandler.............................................................](#page-166-0) 167 10.2.40 [TcpIpSocketOwnerConfig................................................................](#page-168-0) 169 10.2.41 TcpIpSocketOwner [..........................................................................](#page-168-1) 169 10.2.42 TcpIpTcpConfig [...............................................................................](#page-173-0) 174 10.2.43 [TcpIpTcpConfigOptionFilter.............................................................](#page-178-0) 179 10.2.44 [TcpIpUdpConfig...............................................................................](#page-179-0) 180 10.2.45 TcpIpTlsConfig [................................................................................](#page-180-0) 181 10.2.46 [TcpIpTlsConnectionGroup...............................................................](#page-181-0) 182 10.2.47 [TcpIpTlsConnection.........................................................................](#page-183-0) 184 10.2.48 [TcpIpTlsCiphersuites.......................................................................](#page-188-0) 189 10.2.49 [TcpIpTlsCiphersuiteDefinition..........................................................](#page-190-0) 191 10.2.50 TcpIpTlsCiphersuiteWorker [.............................................................](#page-193-0) 194 10.2.51 [TcpIpTlsHandshake.........................................................................](#page-199-0) 200 10.2.52 TcpIpTlsCertificateIdentity [...............................................................](#page-205-0) 206 10.2.53 TcpIpTlsPskIdentity [.........................................................................](#page-207-0) 208 10.3 [Published Information.............................................................................](#page-210-0) 211

6 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

7 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**Figure 1: Extended AUTOSAR Communication Stack.**

<span id="page-6-0"></span>**1 Introduction and functional overview**

Protocol data.

Ethernet Interface (EthIf) modules.

The AUTOSAR TCP/IP module offers functionality to send and receive Internet

The TCP/IP Stack (TCPIP) is located between the Socket Adaptor (SoAd) and the

8 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

DHCP Dynamic Host Configuration Protocol

IANA Internet Assigned Numbers Authority ICMP Internet Control Message Protocol

encryption and decryption.

IETF Internet Engineering Task Force

IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 MTU Maximum Transmission Unit NDP Neighbor Discovery Protocol PKI Public Key Infrastructure

SNI Server Name Identification

TLS Transport Layer Security TP Transport Protocol UDP User Datagram Protocol

TCP Transmission Control Protocol

IP Internet Protocol

SoAd Socket Adaptor

DHCPv4 Dynamic Host Configuration Protocol for Internet Protocol Version 4 DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol Version 6

ICMPv4 Internet Control Message Protocol for Internet Protocol Version 4 ICMPv6 Internet Control Message Protocol for Internet Protocol Version 6

RSA Rivest-Shamir-Adleman. A method using public and private key for data

TCP/IP A family of communication protocols used in computer networks

ARP Address Resolution Protocol DAD Duplicate Address Detection DEM Diagnostic Event Manager DET Default Error Tracer

ECC Elliptic Curve Cryptography ECU Electronic Control Unit EthIf Ethernet Interface EthSM Ethernet State Manager HTTP HyperText Transfer Protocol

*Abbreviation / Acronym:*

9 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

[10] Specification of Key Manager AUTOSAR\_SWS\_KeyManager.pdf

[11] IETF RFC 3927

[12] IETF RFC 1122

[13] IETF RFC 826

<http://tools.ietf.org/html/rfc3927>

<http://tools.ietf.org/html/rfc1122>

<http://tools.ietf.org/html/rfc826>

[7] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[9] Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

10 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[14] IETF RFC 894

[15] IETF RFC 791

[16] IETF RFC 815

[17] IETF RFC 4632

[18] IETF RFC 1112

[19] IETF RFC 792

[20] IETF RFC 1191

[21] IETF RFC 2131

[22] IETF RFC 768

[23] IETF RFC 793

[24] IETF RFC 813

[25] IETF RFC 896

[26] IETF RFC 5681

[27] IETF RFC 2460

[28] IETF RFC 4291

[29] IETF RFC 2464

[30] IETF RFC 6724

<http://tools.ietf.org/html/rfc894>

<http://tools.ietf.org/html/rfc791>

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

11 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

http://tools.ietf.org/html/rfc6724

http://tools.ietf.org/html/rfc5722

http://tools.ietf.org/html/rfc5095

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

https://tools.ietf.org/html/rfc5246

[31] IETF RFC 5722

[32] IETF RFC 5095

[33] IETF RFC 4862

[34] IETF RFC 1981

[35] IETF RFC 4429

[36] IETF RFC 4443

[37] IETF RFC 4861

[38] IETF RFC 3315

[39] IETF RFC 4702

[40] IETF RFC 4704

[41] IETF RFC 6582

[42] IETF RFC 2132

[43] IETF RFC 5942

[44] IETF RFC 6437

[45] IETF RFC 2474

[46] IETF RFC 5246

12 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[47] IETF RFC 4492

[48] IETF RFC 7919

[49] IETF RFC 5280

[50] IETF RFC 6066

[51] IETF RFC 7525

[52] IETF RFC 4279

[53] IETF RFC 7366

[54] IETF RFC 8446

[55] IETF RFC 8449

https://tools.ietf.org/html/rfc4492

https://tools.ietf.org/html/rfc7919

https://tools.ietf.org/html/rfc5280

https://tools.ietf.org/html/rfc6066

<https://tools.ietf.org/html/rfc7525>

https://tools.ietf.org/html/rfc4279

https://tools.ietf.org/html/rfc7366

https://tools.ietf.org/html/rfc8446

https://tools.ietf.org/html/rfc8449

13 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-12-0"></span>**4 Constraints and assumptions**

responsible for managing the used port numbers.

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementer's responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

Although a CDD interface is specified, allowing additional upper layer modules, a fanout of one socket to multiple upper layer modules is not intended to be supported.

A TLS implementation shall not support data compression or decompression.

This specification does not prescribe a certain physical layer or data rate.

The AUTOSAR TLS implementation has the following limitations:

No support for secure connection over UDP (e.g. for DTLS)

No session hash and extended master secret IETF RFC 7627

 No support for dynamic "downgrading" of a TCP connection with an established TLS connection to a plain TCP connection (without TLS) Static TLS connection assignment is bound to the port configuration of the server. Thus, using different TLS settings for different connections (possibly originating from different clients) to the same server port is not possible.

*Please be aware that all specification items related to TLS are marked as 'DRAFT', as their verification is still pending and might be subject to change within the next* 

Session renegotiation shall not be supported.

No support for TLS versions lower than 1.2.

**4.2 Applicability to car domains**

No client Hello padding extension IETF RFC7685

No support of FQDN

<span id="page-12-2"></span>*releases.*

No restrictions.

<span id="page-12-1"></span>**4.1 Limitations**

14 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-13-0"></span>**5 Dependencies to other modules**

<span id="page-13-3"></span>EthSM about communication mode changes.

<span id="page-13-2"></span>The Ethernet Interface is the lower layer module of the TcpIp module.

<span id="page-13-4"></span>The Socket Adaptor is the upper layer module of the TcpIp module.

The Ethernet State Manager controls the communication mode of the TcpIp module by requesting communication modes from the TcpIp module. TcpIp notifies the

The Key Manager module provides operations for certificate handling for the TLS sub

The crypto service manager allows to perform crypto job and key operations used by

<span id="page-13-1"></span>**5.1 EthIf**

**5.2 EthSM**

**5.4 KeyM**

<span id="page-13-5"></span>module.

**5.5 CSM**

the TLS sub module.

**5.3 Socket Adaptor**

15 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-14-0"></span>**5.6 File structure**

<span id="page-14-1"></span>**5.6.1 Code file structure**

<span id="page-14-2"></span>**5.7 Version check**

16 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

SRS\_Eth\_00088 DHCP Server SWS\_TCPIP\_00058, SWS\_TCPIP\_00200

<span id="page-15-0"></span>**6 Requirements traceability**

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

SWS\_TCPIP\_91015

17 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

IETF RFC 1981

IETF RFC 4443

generic upper layers

implemented according to

Nagle algorithm according

Links and Subnet Prefixes shall be considered according to IETF RFC

communication patterns

access to measurement

SRS\_Eth\_00135 - SWS\_TCPIP\_00326 SRS\_Eth\_00136 - SWS\_TCPIP\_00327

SRS\_ETH\_00139 - SWS\_TCPIP\_00304 SRS\_ETH\_00140 - SWS\_TCPIP\_00300 SRS\_Eth\_00140 - SWS\_TCPIP\_00329 SRS\_Eth\_00141 - SWS\_TCPIP\_00325 SRS\_Eth\_134 - SWS\_TCPIP\_00311 SRS\_Eth\_137 - SWS\_TCPIP\_00325

SRS\_Eth\_00137 - SWS\_TCPIP\_91013, SWS\_TCPIP\_91014,

SRS\_ETH\_00138 - SWS\_TCPIP\_00300, SWS\_TCPIP\_00302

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

18 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

**Figure 2: TCP/IP Architecture Overview**

<span id="page-17-3"></span>[SWS\_TCPIP\_00052]⌈ The TCP/IP stack shall consist of sub modules implementing specific functionalities defined in the subchapters below. ⌋ ()

The TcpIp module supports a variety of different use case, not all of them are

Scalability Class 3: IPv4 and IPv6 (Dual Stack) – In-Vehicle and Diagnostic

The following protocols shall be available in the respective Scalability Class:

Scalability Class 1: IPv4 – In-Vehicle and Diagnostic Communication Scalability Class 2: IPv6 – In-Vehicle and Diagnostic Communication

be grouped according to the following scalability classes:

required by each user. In order to achieve a scalable TcpIp Stack the protocols shall

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 System Scalability**

Communication

<span id="page-17-2"></span>**7.1.1 Background & Rationale**

[Figure 2](#page-17-3) provides an architecture overview of the AUTOSAR TCP/IP stack. The TCP/IP stack consists of the sub modules within the red box. Furthermore the interaction with other AUTOSAR modules (beside Dem and Det) is shown.

19 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

Feature

**IPv4-Global Communication Feature Group**:

**IPv6-Global Communication Feature Group:**

Path MTU Discovery

 Path MTU Discovery IPv6 Anycasts Addresses NDP Redirect Messages

**Special Features Group:**

**Security Features Group:**

DHCP Server

<span id="page-18-0"></span>**7.1.2 Requirements**

TLS

*The following features are available for Scalability Classes 1 and 3.*

*The following features are available for Scalability Classes 2 and 3.*

*The following features are available for Scalability Classes 1, 2 and 3.*

*The following features are available for Scalability Classes 1, 2 and 3.*

Scalability

IPv4 ARP ICMPv4 DHCPv4 Auto-IP UDP TCP IPv6 NDP ICMPv6 DHCPv6

**Figure 3: TcpIp Scalability Classes**

<span id="page-18-1"></span>In addition to the scalability classes, the following Feature Groups allow a more finegrained selection of optional features to address the specific needs of certain ECUs.

Class 1

Scalability

Class 2

Scalability

20 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00148]⌈ The TcpIp module for IPv4 – In-Vehicle and Diagnostic Communication (Scalability class 1) shall support the features listed in [Figure 3:](#page-18-1) 

[SWS\_TCPIP\_00149]⌈ The TcpIp module for IPv6 – In-Vehicle and Diagnostic Communication (Scalability class 2) shall support the features listed in [Figure 3:](#page-18-1) 

[SWS\_TCPIP\_00150]⌈ The TcpIp module for IPv4 and IPv6 (Dual Stack) – In-

listed in [Figure 3: TcpIp Scalability Classes,](#page-18-1) column Scalability Class 3.⌋ ()

underlying physical network interface, is an unreliable, best-effort, and

Vehicle and Diagnostic Communication (Scalability class 3) shall support the features

The Internet Protocol (IP) is the main protocol of the TCP/IP stack and is responsible for delivering datagrams from a source host identified by the source address to one or multiple destination hosts identified by the destination address. IP hides the

[SWS\_TCPIP\_00053]⌈ The TcpIp shall implement the Internet Protocol as defined

[SWS\_TCPIP\_00095]⌈ The TcpIp shall encapsulate IP packets in Ethernet frames

[SWS\_TCPIP\_00096]⌈ The TcpIp shall support the identification of the network an IP address belongs to, by using a network mask (prefix) in addition to the IP address

requirements specified by IETF RFC 1122, section 3.2.1.1 (Version number), 3.2.1.2

[SWS\_TCPIP\_00097]⌈ The TcpIp shall be able to transmit IP datagrams to a group of hosts identified by a single IP destination address (multicast address) according to

[SWS\_TCPIP\_00098]⌈ The TcpIp shall be able to receive multicast IP datagrams identified by a single IP destination address (multicast address) according to IETF

RFC 1112, section 4 and 7.2 (excluding the requirement for IGMP).⌋ ()

[SWS\_TCPIP\_00102]⌈ The TcpIp shall fulfill the Internet Protocol related

(Checksum), 3.2.1.3 (Addressing), 3.2.1.7 (TTL), and 3.3.2 (Reassembly).⌋ ()

[TcpIp Scalability Classes,](#page-18-1) column Scalability Class 1.⌋ ()

[TcpIp Scalability Classes,](#page-18-1) column Scalability Class 2.⌋ ()

<span id="page-19-0"></span>**7.2 Internet Protocol Version 4**

connectionless packet delivery protocol.

in IETF RFC 791 (Internet Protocol of version 4).⌋ ()

according to IETF RFC 4632, section 3.1.⌋ ()

IETF RFC 1112, section 4, 6.2, and 6.4.⌋ ()

<span id="page-19-1"></span>**7.2.1 Internet Protocol (IPv4)**

according to IETF RFC 894.⌋ ()

21 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00093]⌈ On assignment of a new IP address the TcpIp shall send a configurable number (TcpIpArpNumGratuitousARPonStartup) of gratuitous ARP

[SWS\_TCPIP\_00054]⌈ The TcpIp shall be able to reassemble incoming datagrams

that are fragmented according to IETF RFC 815 (IP Datagram Reassembly

[SWS\_TCPIP\_00231]⌈ The TcpIp shall fragment oversized IPv4 frames before transmission according to the description in IETF 791 Section Fragmentation and

[SWS\_TCPIP\_00055]⌈ The TcpIp shall discover the maximum transmission unit

[SWS\_TCPIP\_00056]⌈ The TcpIp shall implement the Address Resolution Protocol

[SWS\_TCPIP\_00090]⌈ The TcpIp shall limit the number of ARP table (address resolution cache) entries to the number specified by the configuration parameter

[SWS\_TCPIP\_00091]⌈ The TcpIp shall remove entries of the ARP table if they are

[SWS\_TCPIP\_00092]⌈ The TcpIp shall use the information from each received IP

[SWS\_TCPIP\_00142]⌈ The TcpIp shall call <Up\_PhysAddrTableChg>() directly

(a) If TcpIp adds a new entry or updates an existing one, the parameter valid shall be set to TRUE and the parameters IpAddrPtr and PhysAddrPtr shall be set

(b) In case TcpIp removes an entry, valid shall be set to FALSE and the parameters IpAddrPtr and PhysAddrPtr shall be set according to the removed entry.⌋ ()

[SWS\_TCPIP\_00350]⌈ After the transmission of an ARP request the TcpIp shall skip

the transmission of any further ARP requests to the same destination within a duration of TcpIpArpRequestTimeout seconds, according to the mechanism to prevent ARP flooding described in IETF RFC 1122, section 2.3.2.1 ARP Cache

[SWS\_TCPIP\_00351]⌈ The TcpIp shall process received ARP packets either directly within the context of the TcpIp\_RxIndication or the first subsequent

not used for the timeout specified by the configuration parameter

packet to update the ARP table in addition to received ARP packets.⌋ ()

<span id="page-20-0"></span>(MTU) for a path as defined in IETF RFC 1191 (Path MTU Discovery).⌋ ()

**7.2.2 Address Resolution Protocol (ARP)**

(ARP) as defined in IETF RFC 826.⌋ ()

TcpIpArpTableSizeMax.⌋ ()

TcpIpArpTableEntryTimeout.⌋ ()

after each ARP table change:

Validation.⌋ ()

TcpIp\_MainFunction.⌋ ()

according to the new or updated entry.

Algorithms).⌋ ()

Reassembly.⌋ ()

22 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00156]⌈ The TcpIp shall support the IETF RFC 5095 (Deprecation of

replies according to IETF RFC 2002, section 4.6, second indent. These

**7.2.3 Dynamic Configuration of IPv4 Link-Local Addresses (Auto-IP)**

**7.2.4 Internet Control Message Protocol (ICMPv4)**

(Internet Control Message Protocol in version 4).⌋ ()

handled by the TcpIp directly.⌋ (SRS\_Eth\_00016)

**7.3 Internet Protocol Version 6**

in light of this security concern.⌋ ()

<span id="page-21-2"></span><Up>\_IcmpMsgHandler() is not called for this message.

(Transmission of IPv6 Packets over Ethernet Networks).⌋ ()

*Note:* For example, if the TcpIp replies to an ICMP echo request

<span id="page-21-0"></span>an Address.⌋ ()

<span id="page-21-1"></span>Link-Local Addresses).⌋ ()

(SRS\_Eth\_00016)

supported.⌋ ()

announcements shall be timed according to IETF RFC 5227 section 2.3. Announcing

[SWS\_TCPIP\_00057]⌈ The TcpIp shall support the dynamic configuration of IPv4 Link Local addresses as defined in IETF RFC 3927 (Dynamic Configuration of IPv4

[SWS\_TCPIP\_00059]⌈ The TcpIp shall support the transmission and reception of Internet Control Message Protocol (ICMPv4) messages as defined in IETF RFC 792

[SWS\_TCPIP\_00297]⌈ If a TcpIpIcmpMsgHandler is configured, the TcpIp shall call the respective <Up>\_IcmpMsgHandler() if an ICMPv4 message is received and not

[SWS\_TCPIP\_00153]⌈ The TcpIp shall support the frame format for transmission of IPv6 packets and the method of forming IPv6 link-local addresses and statelessly autoconfigured addresses on Ethernet networks as defined in IETF RFC 2464

[SWS\_TCPIP\_00154]⌈ The TcpIp shall support the source address selection algorithm as defined in IETF RFC 6724 (Default Address Selection for Internet Protocol Version 6 (IPv6)). Only section 5 Source Address Selection shall be

Type 0 Routing Headers in IPv6). The functionality provided by IPv6's Type 0 Routing Header can be exploited in order to achieve traffic amplification over a remote path for the purposes of generating denial-of-service traffic. This document updates the IPv6 specification to deprecate the use of IPv6 Type 0 Routing Headers,

[SWS\_TCPIP\_00277]⌈ The TcpIp shall only reply to ICMPv4 Echo Request Messages if they are valid and TcpIpIcmpEchoReplyEnabled is set to TRUE.⌋

23 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

Protocol Version 6 as defined in IETF RFC 4443 (Internet Control Message Protocol

[SWS\_TCPIP\_00157]⌈ The TcpIp shall support the section 5.1. Node Configuration

[SWS\_TCPIP\_00158]⌈ The TcpIp shall support the Path MTU Discovery for IPv6 as defined in IETF RFC 1981 (Path MTU Discovery for IP version 6). If the max. MTU is

[SWS\_TCPIP\_00159]⌈ The TcpIp shall support the Duplicate Address Detection as defined in IETF RFC 4429 (Optimistic Duplicate Address Detection (DAD) for IPv6).

[SWS\_TCPIP\_00160]⌈ The TcpIp shall support the basic IPv6 header and the initially defined IPv6 extension headers and options as defined in IETF RFC 2460

[SWS\_TCPIP\_00161]⌈ The TcpIp shall support the reception and reassembly of fragmented IPv6 frames according to IETF 2460 Section 4.5 Fragment Header.⌋ ()

[SWS\_TCPIP\_00155]⌈ The TcpIp shall support the section 4, first paragraph of the IETF RFC 5722 (Handling of Overlapping IPv6 Fragments). The IETF RFC 5722 demonstrates the security issues associated with allowing overlapping fragments and updates the IPv6 specification to explicitly forbid overlapping fragments (transmission

[SWS\_TCPIP\_00232]⌈ The TcpIp shall fragment oversized IPv6 frames before

[SWS\_TCPIP\_00162]⌈ The TcpIp shall support the section 2, IPv6 Addressing of IETF RFC 4291 (IP Version 6 Addressing Architecture) excluding Section 2.6.

Anycast Addresses. Section 2.8 A Node's Required Addresses shall be limited to the

[SWS\_TCPIP\_00269]⌈ The TcpIp shall support the Section 2.6. Anycast Addresses

<span id="page-22-1"></span>of IETF RFC 4291 (IP Version 6 Addressing Architecture).⌋ (SRS\_Eth\_00092)

[SWS\_TCPIP\_00163]⌈ The TcpIp shall support the Internet Control Message

(ICMPv6) for the Internet Protocol Version 6 (IPv6) Specification).⌋ ()

transmission according to IETF 2460 Section 4.5 Fragment Header.⌋ ()

Variables, section 5.3. Creation of Link-Local Addresses, section 5.4, Duplicate Address Detection, section 5.5 Creation of Global Addresses and section 5.6 Configuration Consistency of the IETF RFC 4862 (IPv6 Stateless Address

used, the Path MTU Discovery shall not try to increase the value.⌋ ()

Autoconfiguration).⌋ ()

**7.3.1 Internet Protocol (IPv6)**

and reception).⌋ ()

(Internet Protocol, Version 6 (IPv6) Specification).⌋ ()

node requirements for host only.⌋ (SRS\_Eth\_00092)

**7.3.2 Internet Control Message Protocol (ICMPv6)**

<span id="page-22-0"></span>⌋ ()

24 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00165]⌈ If a packet shall be transmitted to a remote host and the link

layer address does not exist in the Neighbor Cache, the TcpIp shall queue this

[SWS\_TCPIP\_00278]⌈ The TcpIp shall only reply to ICMPv6 Echo Request Messages if they are valid and TcpIpIcmpV6EchoReplyEnabled is set to TRUE.⌋

not handled by the TcpIp directly.⌋ (SRS\_Eth\_00098)

<span id="page-23-0"></span><Up>\_IcmpMsgHandler() is not called for this message.

**7.3.3 Neighbor Discovery Protocol (NDP)**

8.3. Host Specification.⌋ (SRS\_Eth\_00090)

to the number specified by the configuration parameter

Solicitations.⌋ *(SRS\_Eth\_00111)*

*(SRS\_Eth\_00090)*

*(SRS\_Eth\_00110)*

*Note:* For example, if the TcpIp replies to an ICMPv6 echo request

[SWS\_TCPIP\_00298]⌈ If a TcpIpIcmpV6MsgHandler is configured, the TcpIp shall call the respective <Up>\_IcmpMsgHandler() if an ICMPv6 message is received and

[SWS\_TCPIP\_00164]⌈ The TcpIp shall support the Neighbor Discovery protocol for

[SWS\_TCPIP\_00281]⌈ The TcpIp shall support the handling of redirect messages as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6)) Section

[SWS\_TCPIP\_00261]⌈ If TcpIpNdpDefensiveProcessing is set to TRUE, the NDP

[SWS\_TCPIP\_00262]⌈ If TcpIpNdpDefensiveProcessing is set to TRUE, the NDP shall skip the update of the Neighbor Cache upon processing received Neighbor

[SWS\_TCPIP\_00263]⌈ The TcpIp shall limit the number of neighbor cache entries

TcpIpNdpMaxNeighborCacheSize ([**[ECUC\\_TcpIp\\_00129 :](#page-148-0)** ])⌋ *(SRS\_Eth\_00090)*

[SWS\_TCPIP\_00264]⌈ In case the neighbor cache is full and a new entry shall be

[SWS\_TCPIP\_00265]⌈ The TcpIp shall adhere to the rules defined in IETF RFC 5942 - Section 4 "Host Rules" and shall use the updated definition of "on-link"

added, the TcpIp shall drop the oldest entry to be able to add the new entry⌋

according to IETF RFC 5942 - Section 6 "Updates to RFC 4861".⌋

shall silently discard all received Neighbor Advertisements that have not been requested by a previously transmitted Neighbor Solicitation. ⌋ *(SRS\_Eth\_00111)*

IP Version 6 as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6)) except the sections 4.5 Redirect Message Format, 6.2. Router Specification, 7.2.8. Proxy Neighbor Advertisements and 8. Redirect Function.⌋ (SRS\_Eth\_00090)

(SRS\_Eth\_00098)

25 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

packet according to IETF RFC 4861, section 7.2.2. Sending Neighbor Solicitations, 5th paragraph and transmit the packet when the address has been resolved.⌋ ()

[SWS\_TCPIP\_00099]⌈ The TcpIp shall maintain a table of local IP addresses, which can be assigned to an EthIf controller during runtime according to the configuration container TcpIpLocalAddr (including its subcontainers).⌋ ()

[SWS\_TCPIP\_00100]⌈ In case no TcpIpStaticAddressConfig is provided, the TcpIp

[SWS\_TCPIP\_00219]⌈ If a TcpIpAddrAssignment configured with TCPIP\_STORE is started, TcpIp shall check the NvMBlock (*see* **[ECUC\\_TcpIp\\_00184 :](#page-165-2)** ) for a valid IP address. If a valid address is present, TcpIp shall assign this address as if it was a static address. If no valid address is present, TcpIp shall start the respective IP address assignment method related to the TcpIpAddrAssignment. Once the procedure is complete, TcpIp shall store the new address in the NvMBlock.⌋

[SWS\_TCPIP\_00130]⌈ The Local IP address used for a socket is specified via

[SWS\_TCPIP\_00060]⌈ The TcpIp shall implement the User Datagram Protocol

specified by IETF RFC 1122, section 4.1.3.1 (Ports), 4.1.3.4 (UDP Checksums), and

[SWS\_TCPIP\_00103]⌈ The TcpIp shall fulfill the UDP related requirements

[SWS\_TCPIP\_00061]⌈ The TcpIp shall implement the Transmission Control Protocol (TCP) as defined in IETF RFC 793 (Transmission Control Protocol)⌋ ()

(UDP) as defined in IETF RFC 768 (User Datagram Protocol).⌋ ()

Note: Each entry of the local IP address table is uniquely identified by the

shall enable to specify a multicast IP address during runtime via

<span id="page-24-0"></span>**7.4 IP Based Protocols**

<span id="page-24-1"></span>**7.4.1 Local Address Table**

configuration parameter TcpIpAddrId.

TcpIp\_RequestIpAddrAssignment(). ⌋ ()

<span id="page-24-2"></span>**7.4.2 User Datagram Protocol (UDP)**

<span id="page-24-3"></span>**7.4.3 Transmission Control Protocol (TCP)**

4.1.3.6 (Invalid Addresses).⌋ ()

TcpIp\_Bind().⌋ ()

(*SRS\_Eth\_00087*)

26 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00104]⌈ The TcpIp shall fulfill the TCP related requirements specified by IETF RFC 1122, section 4.2.2.3 (Window Size), 4.2.2.5 (TCP Options), 4.2.2.6 (MSS), 4.2.2.7 (Checksum), 4.2.2.9 (Initial sequence number selection), 4.2.2.10 (Simultaneous Open Attempts), 4.2.2.11 (Recovery from Old Duplicate SYN), 4.2.2.13 (Closing a Connection, excluding "half-duplex close"), 4.2.2.15

(Retransmission Timeout), 4.2.2.16 (Managing the Window), 4.2.2.17 (Probing Zero Windows), 4.2.2.18 (Passive OPEN Calls), 4.2.2.19 (TTL), 4.2.3.2 (delayed ACK),

[SWS\_TCPIP\_00062]⌈ The TcpIp shall support the Window and Acknowledgment

[SWS\_TCPIP\_00063]⌈ The TcpIp shall implement the Nagle Algorithm as defined in IETF RFC 896 (Congestion Control in IP/TCP Internetworks).⌋ *(SRS\_Eth\_00109)*

[SWS\_TCPIP\_00064]⌈ The TcpIp shall implement the congestion control strategies slow-start, congestion avoidance, fast retransmit and fast recovery as defined in IETF

[SWS\_TCPIP\_00168]⌈ The TcpIp shall support the specific algorithm for responding

Modification to TCP's Fast Recovery Algorithm).The modification shall only be used if

[SWS\_TCPIP\_00300] **DRAFT** ⌈ TcpIp shall support the Transport Layer Security for

At least those parts from IETF RFC5246 need to be implemented that are required for a basic and compatible interoperability with other nodes without any optional

[SWS\_TCPIP\_00301] **DRAFT** ⌈ Further recommendation according to IETF RFC

[SWS\_TCPIP\_00302] **DRAFT** ⌈ TLS connection requests with TLS version lower than 1.2 (IETF RFC5246) shall be disregarded respectively rejected with an alert. Thus, no backward compatibility handling to TLS versions lower than TLS 1.2 as

described in IETF RFC5246, App. E shall be implemented or supported.⌋

TCP communication according to IETF RFC5246, at least chapters 7 and 8.⌋

to partial acknowledgments as defined in IETF RFC 6582 (The NewReno

<span id="page-25-0"></span>the Fast Recovery strategy of IETF RFC 5681 is enabled.⌋ ()

7525 for a secure TLS implementation shall be considered.⌋ ()

**7.4.4 Transport Layer Security (TLS)**

(SRS\_ETH\_00138, SRS\_ETH\_00140)

4.2.3.6 (TCP Keep Alive), and 4.2.3.10 (Remote Address Validation).⌋ ()

Strategy in TCP as defined in IETF RFC 813.⌋ ()

RFC 5681.⌋ ()

extensions.

(SRS\_ETH\_00138)

[SWS\_TCPIP\_00346] **DRAFT** ⌈

27 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

If the TLS connection references TlsCiphersuiteDefinition of type

a downgrade operation to TLS V1.2 shall be allowed.

AUTOSAR TLS implementation.

⌋ (SRS\_ETH\_00139)

are expected to be used.

⌋ (SRS\_Eth\_00140)

⌋ ()

shared.

[SWS\_TCPIP\_00329] **DRAFT** ⌈

socket to a diagnostic communication.

communication from the node's perspective.⌋ ()

requires a reference to a local certificate with its private key.

handshake shall be initiated indicating TLS V1.2 protocol.

are therefore referenced in the ciphersuite configuration.

⌋

⌋ ()

TLS\_VERSION\_V13, then TLS V1.3 shall be the preferred protocol version. Only if this fails and ciphersuites for TLS V1.2 are also assigned to the TLS connection, then

Info: If the TLS connection does not contain ciphersuites for TLS V1.3, then the

[SWS\_TCPIP\_00303] **DRAFT** ⌈ Session renegotiation shall be discarded by

The KeyExchange algorithms as described in section 7.4.7 and section 8 of IETF RFC5246 depend on the ciphersuites. The necessary CSM jobs for key exchange

[SWS\_TCPIP\_00304] **DRAFT** ⌈ If ciphersuites for TLS include support for elliptic curves then mandatory parts of IETF RFC 4492 shall be supported accordingly.

At least, the corresponding Key Exchange algorithms according to section 2 of IETF RFC 4492 have to be implemented such as ECDHE. Extensions according to section 5 only have to be supported if certificates with respective elliptic curve parameters

The TLS implementation must support at least one ciphersuite that corresponds to the DoIP specification ISO13400-2 so that an upper layer is able to connect such a

[SWS\_TCPIP\_00305] **DRAFT** ⌈ The TLS connection shall have a configuration

[SWS\_TCPIP\_00306] **DRAFT** ⌈ A TLS connection that is used for TLS server

In the configuration, TLS connections can be collected in TlsConnectionGroups. If one Tls connection in a group is already active, another TLS connection of the same group shall not be activated. In other words, only one TLS connection of a group shall be active at the same time. This allows to define exclusive resources for a TLS connection group and resources for TLS connections in the same group can be

parameter that defines if the socket is used for TLS client or TLS server

28 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00308] **DRAFT** ⌈ For static TLS connection assignment a port and optionally an address is defined for at least one TLS connection, TCP shall check during TCP SYN (either reception or transmission of SYN) if a port assignment is available for any TLS connection and if this TLS connection is not in use. If so, the

[SWS\_TCPIP\_00315] **DRAFT** ⌈ A TLS Server shall request client authentication if the selected TLS connection is configured accordingly (i.e. the config parameter *TcpIpTlsUseClientAuthenticationRequest* is set to TRUE). In this case, a local

certificate with its private key is also required for a TLS client and shall be provided to

If *TcpIpTlsUseSecurityExtensionRecordSizeLimit* is set to TRUE then the

between TLS server and client according to IETF RFC 8449, chapter 4.1.

The assignment of TLS connections to TCP sockets is either based on static

configuration (static TLS connection assignment) or done dynamically by means of

[SWS\_TCPIP\_00307] **DRAFT** ⌈ In dynamic TLS connection assignment a TLS

Note: A typical approach to dynamically assign a TLS connection to a socket is during the channel set-up before a socket connection has been established. However, it shall also be possible to perform this operation after the socket connection has been established. This might be useful starting with plain text communication and later on switching to TLS encrypted communication to

For dynamic TLS connection assignment via TcpIp\_ChangeParameter(), the call to

a TLS Server shall wait for a ClientHello as the next message on this socket.

after that TcpIp shall no longer pass on plain messages to upper or lower layer

TcpIp\_ChangeParameter() shall initiate the TLS handshake as follows:

The successful completion of the TLS handshake is signaled according to

a TLS Client shall start sending a ClientHello message.

TCPIP\_PARAMID\_TLS\_CONNECTION\_ASSIGNMENT. The ParameterValue of the

connection shall be assigned to a TCP socket through a function call to

function provides a reference to a TLS connection for this socket.

record\_size\_limit extension shall be used to negotiate the max. fragment length

the server on demand during the TLS handshake.

an API call (dynamic TLS connection assignment).

TcpIp\_ChangeParameter() with the ParameterId

accomplish for e.g. a STARTTLS operation.

[SWS\_TCPIP\_00337] **DRAFT** ⌈

but pass it on to TLS.

SWS\_TCPIP\_00345.

[SWS\_TCPIP\_00349] **DRAFT** ⌈

⌋ ()

⌋()

⌋ ()

⌋()

29 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00310] **DRAFT** ⌈ For static TLS connection assignment at the TCP server side the interface <Up\_TcpAccepted> shall not be called after the ACK has

TCP shall check the ports and automatically assign this TLS connection to the socket

For static TLS connection assignment the TCP client shall check its remote port configuration when the SYN frame will be transmitted. If the TLS port configuration

For static TLS connection assignment the TCP server shall check its local port

Note: This approach rules out use cases where one server uses different TLS settings (including not using TLS at all) for different remote sockets but the same local listening socket. However, having one server using different TLS settings for different clients with the same listening socket is deemed an exotic use case and is

configuration when the SYN frame is received. if the TLS port configuration matches

For static TLS connection assignment the TCP client shall initiate the TLS handshake

[SWS\_TCPIP\_00309] **DRAFT** ⌈ For static TLS connection assignment at the TCP client the interface <Up\_TcpConnected> shall not be called after sending the ACK of the SYN to the server. Instead, this function shall be called after the TLS handshake

[SWS\_TCPIP\_00328] **DRAFT** ⌈ For static TLS connection the TCP server shall expect a TLS handshake after the ACK for the SYN has been received. All incoming

messages for this socket shall further be passed on to TLS.

if a TLS connection is assigned to the socket after the SYN ACK has been

Note: This approach rules out use cases where one client uses different TLS settings (including not using TLS at all) for different local sockets when connecting to the same remote listening socket. However, having one client connecting to the same remote listening socket via different local sockets using different TLS settings is

maches it shall assign the corresponding TLS connection to the socket.

deemed an exotic use case and is thus deliberately not supported.

it shall assign the corresponding TLS connection to the socket.

if a port matches.

[SWS\_TCPIP\_00343] **DRAFT** ⌈

[SWS\_TCPIP\_00344] **DRAFT** ⌈

thus deliberately not supported.

[SWS\_TCPIP\_00336] **DRAFT** ⌈

has been finished successfully.

transmitted successfully.

⌋ ()

⌋ ()

⌋ ()

⌋ ()

⌋ ()

⌋ ()

30 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

been received. Instead, this function shall be called after the TLS handshake has

[SWS\_TCPIP\_00345] **DRAFT** ⌈ For both dynamic and static TLS connection assignment, the socket owner shall be informed with <Up\_TcpIpEvent> and the event type TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED if an event callback is defined for a socket owner and the TLS handshake has been finished successfully. For static

TLS connection assignment the call to <Up\_TcpIpEvent> and the event type TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED shall take place after the call to

[SWS\_TCPIP\_00311] **DRAFT** ⌈ A TLS server shall select the locally assigned

ciphersuites. The local certificate that was assigned to this combination of TLS

The TLS SERVER shall provide the certificate referenced by TcpIpTlsConnection/ TcpIpTlsCipherKeyMLocalCertificate through the server\_certificate message. The

If a certificate is received with the certificate or certificateVerify handshake message

KeyM\_SetCertificate with the reference *TcpIpTlsCipherKeyMRemoteCertificate* of

KeyM\_VerifyCertificate() or, if more than one certificate has been received with the handshake message, with the function KeyM\_VerifyCertificateChain(). This function

The TLS module uses CSM jobs that are assigned to the ciphersuite to perform the cryptographic operations. The key material will be negotiated and loaded during the

asynchronous or synchronous mode depends on its configuration. For asynchronous jobs a callback is needed which are not defined in this document. They are vendor

*TcpIpTlsConnection*. Afterwards, the certificate is verified using the function

CSM jobs can run synchronously or asynchronously. If a job shall run in

specific and shall be configured accordingly in the CSM as documented.

ciphersuite with the highest priority that matches with one of the received

connection and TLS ciphersuite shall be provided during the handshake.

certificate shall be requested from the Key Manager with the function

of TLS it shall be provided to the Key Manager using the function

also uses the *TcpIpTlsCipherKeyMRemoteCertificate* reference.

been finished successfully.

<Up\_TcpAccepted>/<Up\_TcpConnected>.

⌋ ()

⌋ ()

⌋ ()

⌋ ()

Note:

handshake.

⌋ (SRS\_Eth\_134)

KeyM\_GetCertificate().

[SWS\_TCPIP\_00316] **DRAFT** ⌈

[SWS\_TCPIP\_00338] **DRAFT** ⌈

[SWS\_TCPIP\_00339] **DRAFT** ⌈

31 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*TcpIpTlsCsmKeyExchangeEncryptKeyRef.* Then encrypts the pre-master secret and send it to the TLS server. The Server uses *TcpIpTlsCsmKeyExchangeDecryptJobRef*

master secret. First, the TLS client verifies the received certificate, will take the public

*TcpIpTlsCsmKeyExchangeEncryptJobRef* for the TLS client to encrypt the pre-

TLS shall use the CSM job referenced by TcpIpTlsCsmRandomGenerateJobRef referenced by TcpIpTlsHandshake and referenced in the TcpIpTlsConnection to generate random values. The system outside the TLS is responsible to collect

After selection of the ciphersuite the assigned *TcpIpTlsHandshake* of the TLS

connection will provide all necessary references to CSM jobs and keys necessary to

Info: Not all CSM jobs referenced in the *TcpIpTlsHandshake* container are required. Which of the jobs and keys configured for a TLS handshake are needed for operation mainly depends on the ciphersuite and its associated certificate. They must be preconfigured and assigned accordingly. It also depends on the TLS type if it is a TLS Server or a TLS Client, which ciphersuites are assigned to the TLS connections and which public key type is contained in the certificate, i.e. if it is an ECC or RSA public

The following table provides an overview of jobs and keys for CSM that needs to be

**Job type RSA ECC** TcpIpTlsCsmPrfMac[Job|Key]Ref C/S C/S TcpIpTlsCsmHashVerifyJobRef C/S C/S TcpIpTlsCsmMasterSecretKeyRef C/S C/S TcpIpTlsCsmKeyExchangeCalcPubValJobRef - C/S<sup>1</sup> TcpIpTlsCsmKeyExchangeKeyRef - C/S<sup>2</sup> TcpIpTlsCsmKeyExchangeCalcSecretJobRef - C/S<sup>1</sup> TcpIpTlsCsmKeyExchangeSignatureGenerate[Job|Key]Ref - S/B TcpIpTlsCsmKeyExchangeSignatureVerify[Job|Key]Ref C/B TcpIpTlsCsmKeyExchangeEncrypt[Job|Key]Ref C/B - TcpIpTlsCsmKeyExchangeDecrypt[Job|Key]Ref S/B -

entropy to seed the RNG if needed.

accomplish the key exchange algorithms.

configured for the handshake operation:

B: Additionally required if client authentication is activated.

The following examples can be used as a guideline.

**Example #1**: A ciphersuite that references RSA provides

key and copy it into the CSM key location referenced by

<sup>1</sup> Reference is used for asynchronous DH(E) operation. <sup>2</sup> Reference is used for synchronous DH(E) operation.

C: TLS Client implementation S: TLS Server implementation

[SWS\_TCPIP\_00340] **DRAFT** ⌈

⌋ ()

⌋ ()

key.

32 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

to decrypt the pre-master secret. The job either references statically the private key

*KeyMCertPrivateKeyStorageCryptoKeyRef/ KeyMCryptoKeyCsmKeyTargetRef* is

**Example #2**: A ciphersuite references ECDHE\_ECDSA and the used certificate contains appropriate ECC keys, ECDSA capable in this case. The server generates DH-parameter using the crypto job Csm\_KeyExchangeCalcPubVal() using the reference to *TcpIpTlsCsmKeyExchangeKeyRef* and signs the result using *TcpIpTlsHandshake/ TcpIpTlsCsmKeyExchangeSignatureGenerate* holding a

reference to the certificate private key. If the key is not statically assigned to the job it must be copied accordingly (see example #1). The resulting data is sent to the TLS client, who verifies the certificate and uses the key of the certificate to verify the

*TcpIpTlsCsmKeyExchangeSignatureVerify*. Afterwards, if successful, calculates its own DH parameter and provides this to the server. Both, TLS client and server will

**Example #3**: The selected ciphersuite defines a pre-shared key according to IETF RFC 4279. The server provides the psk\_identity\_hint in the ServerKeyExchange

*TcpIpTlsPresharedKeyIdentityHint* or, if not specified, it can be queried from the user callback *TcpIpTlsPskGetKeyIdentyHintFunc*. The TLS client uses the hint to select a pre-shared key that is known by both the TLS Client and this TLS Server. If one key

configuration can be used as an alternative to the callback functions. In this case, the

*TcpIpTlsPresharedKeyIdentity* with *TcpIpTlsPresharedKeyCsmKeyRef* can be used

ClientKeyExchange message. On the TLS server side, the corresponding key can be

or, if *TcpIpTlsConnection/ TcpIpTlsCipherKeyMLocalCertificate/*

available, copy this key into *TcpIpTlsCsmKeyExchangeDecryptKeyRef*.

provided ECDSA signature from the server using *TcpIpTlsHandshake/* 

message. This can either be derived from the *TcpIpTlsPskIdentity/* 

further. A more flexible solution provides the usage of the callback

the psk\_identity will be provided back to the TLS server through the

identified in the same way, either through the static configuration of

[SWS\_TCPIP\_00341] **DRAFT** ⌈

message.

⌋()

⌋()

then calculate the pre-master secret using Csm\_KeyExchangeCalcSecret().

can uniquely be identified with the identity hint, then the TcpIpTlsPskIdentity

selected key can be determined by *TcpIpTlsPresharedKeyIdentityHint* and the

*TcpIpTlsPskGetClientKeyIdentityFunc* that allows the selection of a key with its identity at runtime. After the key and its identity has been selected on the client side,

*TcpIpTlsPskIdentity/ TcpIpTlsPresharedKeyIdentity* or can be queried through a callback function determined by *TcpIpTlsPskGetServerKeyIdentityFunc* on server side. After the key has been selected, the master secret can be determined with the corresponding CSM jobs that are allocated in the *TcpIpTlsHandshake* container.

TLS shall use *TcpIpTlsHandshake* /*TcpIpTlsCsmHashVerifyJobRef* to calculate the hash over the handshake messages which is provided with the finish handshake

[SWS\_TCPIP\_00347] **DRAFT** ⌈TLS shall use *TcpIpTlsCsmPrfMacJobRef* to calculate the master secret. The configuration item *TcpIpTlsCsmPRFSupportType*

shall specify how the CSM job supports the generation of the master secret.

33 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00326] **DRAFT** ⌈TLS shall be able to open and maintain a maximum

If *TcpIpTlsCsmPRFSupportType* is set to TLS\_PRF\_CSM\_NO\_SUPPORT then *TcpIpTlsCsmPrfMacJobRef* references a job for MAC generation. If it is set to TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT, then the re-direction support

available in the element ID #1 of *TcpIpTlsCsmMasterSecretKeyRef*. A key

TLS\_PRF\_CSM\_FULL\_SUPPORT then the CSM job will generate the master secret completely on its own. The TLS just need to call the job and the master secret will be

*TcpIpTlsCsmPrfMacJobRef*, that was introduced in CSM with AUTOSAR V4.4. This allows to leave the master secret and intermediate results of the calculation within the crypto driver (e.g. in HSM). The key elements of *TcpIpTlsCsmPrfMacKeyRef* is used for input and TcpIpTlsCsmMasterSecretKeyRef as output reference for this job.

[SWS\_TCPIP\_00312] **DRAFT** ⌈If *TcpIpTlsServerNameIdentification* is configured for a TLS connection the configured name shall be added to the Client Hello message

[SWS\_TCPIP\_00313] **DRAFT** ⌈If a TLS server receives a ClientHello message that contains a server name identification with length greater than 0 the server shall search in TcpIpTlsCertificateIdentity for a matching identity reference and shall provide the certificate that is located in this container during the handshake.

[SWS\_TCPIP\_00314] **DRAFT** ⌈The time stamp information that is contained in the

[SWS\_TCPIP\_00325] **DRAFT** ⌈If a ciphersuite is used for pre-shared keys and *TcpIpTlsUsePresharedKeys* is set to TRUE, callback functions shall provide the necessary information on the TLS client and the TLS server side to select the preshared keys according to IETF RFC 4279. The callbacks are used to provide the identity hint and eventually the key identification during the handshake. The callback

functions are used to select the CSM key that is used for further processing. Alternatively, if callback functions are not configured, the static parameter

ClientHello message shall be provided through the configured

*TcpIpTlsConnectionGetTimeFunc* callout function.

configuration from *TcpIpTlsPskIdentity* can be used.

number of connections as defined in *TcpIpTlsMaxConnections*.

⌋(SRS\_Eth\_00141, SRS\_Eth\_137)

⌋(SRS\_Eth\_00135)

Csm\_KeyElementSet() is used for initial value settings, Csm\_KeyCopy() and Csm\_KeyCopyPartial() are used to set-up the input values for the job operation. Csm\_KeyCopyPartial() is finally used to distribute the master secret results to the *TcpIpTlsWorker* key references that are used by the worker jobs during application

mentioned below shall be used. If the configuration is set to

distribution to the worker jobs must be done in any case.

data transmission.

⌋()

⌋()

⌋()

as the server name identification (SNI).

It is recommended to use input and output re-direction for the

34 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00166]⌈ The TcpIp shall support the client part of the Dynamic Host Configuration Protocol for IPv6 (DHCPv6) which enables DHCP servers to pass configuration parameters such as IPv6 network addresses to IPv6 nodes as defined

[SWS\_TCPIP\_00327] **DRAFT** ⌈TCP data streams shall be segmented by TLS into

[SWS\_TCPIP\_00348] **DRAFT** ⌈On reception of a TLS "close\_notify" message the TLS connection shall be closed and all security related resources shall be destroyed. It shall not be possible to perform further plain text communication through TCP on this socket after the TLS connection was closed. Thus, it is recommended to close

[SWS\_TCPIP\_00200]⌈ The server part of the Dynamic Host Configuration Protocol

[SWS\_TCPIP\_00201]⌈ The server part of the Dynamic Host Configuration Protocol shall respond to client requests by assigning an available IP address according to the

[SWS\_TCPIP\_00218]⌈ If the configuration contains TcpIpDhcpAddressAssignments that refer to specific ports of an Ethernet Switch, DHCP server shall identify the port the request was received from, by calling EthIf\_GetPortMacAddr() with the MAC

[SWS\_TCPIP\_00058] ⌈ The TcpIp shall implement the client and the server part of the Dynamic Host Configuration Protocol (DHCPv4) for the dynamic configuration of IPv4 addresses as defined in IETF RFC 2131 (Dynamic Host Configuration Protocol).

[SWS\_TCPIP\_00152]⌈ The TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv4 Client requirements as defined in IETF RFC 4702 (The Dynamic Host Configuration Protocol for IPv4 (DHCPv4) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 2 The Client FQDN Option and section 3 DHCP Client Behavior shall be supported. Sub-Section 3.2, 3.3, 3.5 shall not be supported.⌋ ()

shall be pre compile time configurable ON/OFF by the configuration parameter TcpIpDhcpServerEnabled (*see* **[ECUC\\_TcpIp\\_00183 :](#page-100-1)** )⌋ (*SRS\_Eth\_00088*)

DHCP server configuration for the related TcpIpCtrl.⌋ (*SRS\_Eth\_00087*)

address of the DHCP client and choose an available IP address of the

**7.4.5.1 Dynamic Host Configuration Protocol (DHCPv4)**

**7.4.5.2 Dynamic Host Configuration Protocol (DHCPv6)**

⌋ (*SRS\_Eth\_00087, SRS\_Eth\_00088*)

TcpIpDhcpAddressAssignment related to the same port.⌋ (*SRS\_Eth\_00087*)

*TcpIpTlsMaxFragmentLength*. A TCP socket must be able to transmit at least such a

fragments. The maximum size of a fragment shall be used as configured in

fragment within one segment.

<span id="page-33-0"></span>**7.4.5 Dynamic Host Configuration Protocol**

⌋(SRS\_Eth\_00136)

the TCP socket, too.

⌋()

35 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

in IETF RFC 3315 (Dynamic Host Configuration Protocol for IPv6 (DHCPv6)).Due to the fact that only the client functionality shall be supported, the following sections

[SWS\_TCPIP\_00167]⌈ The TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv6 Client requirements as defined in IETF RFC 4704 (The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 4 DHCPv6 Client FQDN Option and section 5 DHCPv6 Client Behavior shall be supported. Sub-Section 5.1, 5.2, 5.4 shall not be supported.

[SWS\_TCPIP\_00169]⌈ The TcpIp IP-layer shall map received IP datagrams to an

The local address table mapping is successfully if ALL of the following conditions are

a) The receiving interface matches the interface assigned to the local address

b) The destination IP address contained in the IP header matches the currently

All IP datagrams which cannot be mapped to an entry in the local address table shall

All successfully mapped IP datagrams shall be forwarded to the upper layer protocol.

[SWS\_TCPIP\_00260]⌈ All IP datagrams mapped to an IPv6 entry in the local address table, configured with the optional TcpIpLocalAddrIPv6ExtHeaderFilterRef (**[ECUC\\_TcpIp\\_00200 :](#page-161-1)** ), that contains at least one IPv6 extension header not listed in the referenced TcpIpIpV6ConfigExtHeaderFilter (**[ECUC\\_TcpIp\\_00198 :](#page-138-2)** ) shall be silently discarded. If the Ipv6 entry in the local address table is not configured with the optional TcpIpLocalAddrIPv6ExtHeaderFilterRef, then this frame shall be

assigned IP address of the local address table entry.

shall not be supported:

• Server Behavior

⌋ ()

⌋ ()

fulfilled:

⌋ ()

• Relay Agent Behavior

<span id="page-34-0"></span>**7.5 Message Reception**

table entry (EthIfCtrl).

processed. ⌋ *(SRS\_Eth\_00111)*

be silently discarded.

entry in the local address table (TcpIpAddrId).

• Section 12. Management of Temporary Addresses • Section 21. Authentication of DHCP Messages

• Section 22.11. Authentication Option • Section 22.14. Rapid Commit Option

• Section 22.5. Identity Association for Temporary Addresses Option

36 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00170]⌈ The TcpIp UDP-layer shall map received UDP datagrams to sockets based on the destination port as contained in the UDP protocol header and the local address (TcpIpAddrId). The local address (TcpIpAddrId) matches if ANY of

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

[SWS\_TCPIP\_00266]⌈ If the filtering of TCP options has been enabled on a socket via TcpIp\_ChangeParameter(), the TcpIp shall check received segments against the allowed list of options (**[ECUC\\_TcpIp\\_00202 :](#page-178-1)** TcpIpTcpConfigOptionFilter) and if it contains at least one TCP option not listed the segment shall be silently discarded.⌋

(TcpIpAddrId) is a broadcast or multicast address, all matching sockets shall receive

<span id="page-35-0"></span>[SWS\_TCPIP\_00172]⌈ The TcpIp TCP-layer shall map received TCP datagrams to sockets based on the destination port as contained in the TCP protocol header and the local address (TcpIpAddrId). The local address (TcpIpAddrId) matches if ANY of

b) The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl is

a) The socket is bound to the local address (TcpIpAddrId)

c) The socket is bound to TCPIP\_LOCALADDRID\_ANY

the following conditions is fulfilled:

is a broadcast address.⌋ ()

the incoming message.⌋ ()

previous call of TcpIp\_Bind()).

the following conditions is fulfilled:

described in [\[SWS\\_TCPIP\\_00172\].](#page-35-0)⌋ ()

⌋ ()

(SRS\_Eth\_00111)

37 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

assigned to the local address (TcpIpAddrId) as source IP address in the IP datagram

[SWS\_TCPIP\_00175]⌈ If data is transmitted using a socket which is bound to an

IPv4 Unicast local address (TcpIpAddrId) the TcpIp shall use the IP address

[SWS\_TCPIP\_00203]⌈ For receptions the TcpIp Module shall ignore the protocol

a) for IPv4 frames if IPv4 checksum verification in hardware is enabled, i.e.

c) for TCP frames if TCP checksum verification in hardware is enabled, i.e.

d) for UDP frames if UDP checksum verification in hardware is enabled, i.e.

In all other cases, the TcpIp module shall treat frames with mismatching checksums

datagrams containing a zero checksum only on sockets that have been configured

TcpIpGetAndResetMeasurementDataApi), TcpIp shall increment the corresponding measurement data whenever a received datagram is discarded.⌋ (SRS\_Eth\_00129)

 If a TCP datagram is accepted and the socket is assigned to a TLS connection, TCP should pass the data to TLS for further processing.

If a received TLS application message was successfully processed and

After TLS has processed a message and all data has been consumed

verified, the data contents should be passed back to TCP to further provide it to the configured upper layer. This provides full transparency of data reception

 If message reception is passed on to TLS but cannot be processed, because a TLS connection has not yet been established or the message cannot be authenticated and/or decrypted correctly, the message should be dropped.

completey, TCP should be notified to release all related resources for this message, regardless if the message was processed successfully or not.

[SWS\_TCPIP\_00279]⌈ For receptions the TcpIp Module shall accept UDP

TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).⌋ (SRS\_Eth\_00019)

b) for ICMP frames if ICMP checksum verification in hardware is enabled, i.e.

checksum fields of frames with respect to the configuration of the Ethernet Controller according to the following list:

EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

EthCtrlEnableOffloadChecksumICMP is set to TRUE

EthCtrlEnableOffloadChecksumTCP is set to TRUE

EthCtrlEnableOffloadChecksumUDP is set to TRUE.

accordingly (i.e. TcpIp\_ChangeParameter() has been called with

[SWS\_TCPIP\_00296] ⌈ If the measurement data is enabled (see

The following guidelines are recommended for TLS data handling:

according the related protocol specification.⌋ ()

to the upper layer.

<span id="page-36-0"></span>**7.6 Message Transmission**

38 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

on the same EthIfCtrl as the bound local address (TcpIpAddrId) only.⌋ ()

[SWS\_TCPIP\_00182]⌈ If data is transmitted using an IPv6 socket which is bound to a local address (TcpIpAddrId) using the wildcard "ANY", the TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses (TcpIpAddrId)

header. The IP datagram shall be transmitted using the EthIfCtrl the local address

[SWS\_TCPIP\_00176]⌈ If data is transmitted using an IPv4 socket which is bound to a local address (TcpIpAddrId) using the wildcard "ANY", then the TcpIp shall use the

[SWS\_TCPIP\_00177]⌈ If data is transmitted using an IPv4 socket which is bound to

configured local address (TcpIpAddrId), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast

[SWS\_TCPIP\_00178]⌈ If data is transmitted using an IPv4 UDP socket which is bound to a local address (TcpIpAddrId) of type Multicast, then the TcpIp shall use the

[SWS\_TCPIP\_00179]⌈ If data is transmitted using an IPv4 UDP socket which is bound to a local address (TcpIpAddrId) of type Broadcast, then the TcpIp shall use the IP address of the configured local address (TcpIpAddrId), which is of type IPv4

[SWS\_TCPIP\_00180]⌈ If data is transmitted using an IPv4 UDP socket which is not

(TcpIpAddrId), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast local address (TcpIpAddrId)

[SWS\_TCPIP\_00181]⌈ If data is transmitted using a socket which is bound to an IPv6 Unicast local address (TcpIpAddrId) the TcpIp shall use the IP address assigned to local address (TcpIpAddrId) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address

IP address of the configured local address (TcpIpAddrId), which is of type IPv4

Unicast and assigned to the same EthIfCtrl, as the bound local address (TcpIpAddrId) as source IP address in the IP datagram header.⌋ ()

Unicast and assigned to the same EthIfCtrl, as the bound local address (TcpIpAddrId) as source IP address in the IP datagram header.⌋ ()

bound, then the TcpIp uses the IP address of the configured local address

IP address of the configured local address (TcpIpAddrId), which is of type IPv4

TCPIP\_LOCALADDRID\_ANY, then the TcpIp shall use the IP address of the

Unicast and assigned to the same EthIfCtrl, as the bound local address (TcpIpAddrId) as source IP address in the IP datagram header.⌋ ()

local address (TcpIpAddrId) of EthIfCtrl = 0 is selected.⌋ ()

(TcpIpAddrId) is mapped to.⌋ ()

of EthIfCtrl = 0 is selected.⌋ ()

(TcpIpAddrId) is mapped to.⌋ ()

39 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00183]⌈ If data is transmitted using an IPv6 socket which is bound to TCPIP\_LOCALADDRID\_ANY, the TcpIp shall select the interface that has a local address (TcpIpAddrId) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address

[SWS\_TCPIP\_00184]⌈ If data is transmitted using an IPv6 UDP socket which is bound to a local address (TcpIpAddrId) of type Multicast, the TcpIp - shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses (TcpIpAddrId)

[SWS\_TCPIP\_00185]⌈ If data is transmitted using an IPv6 UDP socket which is not bound, the TcpIp shall select the interface that has a local address (TcpIpAddrId) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6).⌋ ()

[SWS\_TCPIP\_00101]⌈ The TcpIp shall choose the correct next hop for each datagram it sends according to IETF RFC 1122, section 3.3.1.1. (IPv4) and IETF

[SWS\_TCPIP\_00131]⌈ TcpIp shall always call EthIf\_Transmit() with parameter

[SWS\_TCPIP\_00191]⌈ If the parameter TcpIpArpPacketQueueEnabled is set to TRUE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 1122, section 2.3.2.2.⌋ ()

[SWS\_TCPIP\_00192]⌈ If the parameter TcpIpArpPacketQueueEnabled is set to FALSE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address

[SWS\_TCPIP\_00193]⌈ If the parameter TcpIpNdpPacketQueueEnabled is set to TRUE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 4861, section 7.2.2.⌋ ()

[SWS\_TCPIP\_00194]⌈ If the parameter TcpIpNdpPacketQueueEnabled is set to FALSE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address

RFC4861 section 5.2. Conceptual Sending Algorithm (IPv6).⌋ ()

resolution but reject the transmission request with E\_NOT\_OK.⌋ ()

resolution but reject the transmission request with E\_NOT\_OK.⌋ ()

on the same EthIfCtrl as the bound local address (TcpIpAddrId) only.⌋ ()

Selection for IPv6).⌋ ()

TxConfirmation set to FALSE.⌋ ()

40 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00083]⌈ The TcpIp module shall maintain a separate state for each

EthIf controller used by the TcpIp module, store the latest state request and

<span id="page-39-1"></span>[SWS\_TCPIP\_00202]⌈ After the maximum retries configured via

TcpIpTcpRetransmissionTimeout shall be restarted the last time before the TCP

[SWS\_TCPIP\_00204]⌈ For transmissions the TcpIp Module shall skip the

value 0 for frames with respect to the configuration of the Ethernet Controller

enabled, EthCtrlEnableOffloadChecksumICMP is set to TRUE c) for TCP frames if TCP checksum calculation in hardware is enabled,

enabled, EthCtrlEnableOffloadChecksumUDP is set to TRUE. In all other cases, the TcpIp module shall calculate the checksum according the

[SWS\_TCPIP\_00280]⌈ For transmissions the TcpIp Module shall skip the

a) for IPv4 frames if IPv4 checksum calculation in hardware is enabled, i.e.

b) for not fragmented ICMP frames if ICMP checksum calculation in hardware is

d) for not fragmented UDP frames if UDP checksum calculation in hardware is

calculation of the UDP protocol checksum and use the value zero instead, on sockets that have been configured accordingly (i.e. TcpIp\_ChangeParameter() has been

[SWS\_TCPIP\_00267]⌈ Per default or if TcpIp\_ChangeParameter() with ParameterId set to TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to TRUE has been called for a socket, the maximum size for outbound datagrams from this socket shall

TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to FALSE has been called

[SWS\_TCPIP\_00320] **DRAFT** ⌈ If transmission is requested from upper layer to TCP and the connection is configured for TLS but the handshake has not yet been started

[SWS\_TCPIP\_00268]⌈ If TcpIp\_ChangeParameter() with ParameterId set to

for a socket, the maximum size for outbound datagrams from this socket is be

or completed, the message transmission request shall return E\_NOT\_OK.

ECUC\_TcpIp\_00069 are transmitted, the timer according to

calculation of the protocol checksums and fill the field with the

EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

EthCtrlEnableOffloadChecksumTCP is set to TRUE

called with TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).⌋

be determined by the Path MTU discovery.⌋ (SRS\_Eth\_00097)

determined by the static configuration.⌋ (SRS\_Eth\_00097)

<span id="page-39-0"></span>**7.7 TCP/IP Stack state handling**

connection is closed.⌋ ()

according the following list:

related protocol specification.⌋ ()

(SRS\_Eth\_00019)

⌋ ()

41 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

(b) deactivate the communication within the TcpIp module for the related EthIf

(a) notify the upper layer via Up\_LocalIpAddrAssignmentChg() with State TCPIP\_IPADDR\_STATE\_ONHOLD for all assigned IP addresses of the

distinguish at least the following states: TCPIP\_STATE\_OFFLINE,

the requested state if the stored state request is not the active state.⌋ ()

state to EthSM via EthSM\_TcpIpModeIndication().⌋ ()

and TCPIP\_STATE\_SHUTDOWN.⌋ ()

the TcpIp module shall

the TcpIp module shall

EthIf controller.⌋ ()

the TcpIp module shall

controller, and

TCPIP\_IPADDR\_STATE\_ASSIGNED.

related EthIf controller, and

layer enabled) and

TCPIP\_STATE\_STARTUP, TCPIP\_STATE\_ONLINE, TCPIP\_STATE\_ONHOLD,

[SWS\_TCPIP\_00136]⌈ The TcpIp module shall initiate according actions to achieve

[SWS\_TCPIP\_00084]⌈ After each transition the TcpIp module shall report the new

controller and the current state is TCPIP\_STATE\_OFFLINE for that EthIf controller,

(a) enable all IP address assignments according to the configured assignment

that EthIf controller. (Note: If the assignment trigger is configured to

(b) enter the state TCPIP\_STATE\_STARTUP for the EthIf controller.⌋ ()

[SWS\_TCPIP\_00127]⌈ In case multiple IP address assignment methods are

[SWS\_TCPIP\_00088]⌈ If TCPIP\_STATE\_OFFLINE is requested for an EthIf

(a) abort all ongoing IP address assignment actions appropriate and (b) enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.⌋ ()

configured and a new address from an assignment method with a higher priority (1 is highest) becomes available, TcpIp shall use the new IP address and release the IP address previously assigned by an assignment method with a lower priority.⌋ ()

controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller,

[SWS\_TCPIP\_00085]⌈ If at least one IP address has been successfully assigned to an EthIf controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller, the TcpIp module shall enter the state TCPIP\_STATE\_ONLINE for the

Note: After successfully assignment of an IP address to the EthIf controller the upper layer module will be notified via Up\_LocalIpAddrAssignmentChg() with State

[SWS\_TCPIP\_00076]⌈ If TCPIP\_STATE\_ONHOLD is requested for an EthIf controller and the current state is TCPIP\_STATE\_ONLINE for that EthIf controller,

methods (TcpIpAssignmentMethod) and triggers (TcpIpAssignmentTrigger) for

TCPIP\_MANUAL no assignment is actually performed but initiation by the upper

[SWS\_TCPIP\_00075]⌈ If TCPIP\_STATE\_ONLINE is requested for an EthIf

42 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

This section describes how the TcpIp module has to manage the error classes that

(c) enter the state TCPIP\_STATE\_ONHOLD for the EthIf controller.⌋ ()

[SWS\_TCPIP\_00086]⌈ If TCPIP\_STATE\_ONLINE is requested for an EthIf

(c) enter the state TCPIP\_STATE\_ONLINE for the EthIf controller.⌋ ()

address have been released for an EthIf controller and the current state is

(b) call Up\_LocalIpAddrAssignmentChg() with State

(a) call Up\_LocalIpAddrAssignmentChg() with State

the TcpIp module shall

related EthIf controller, and

related EthIf controller,

be released as well, and

controller,

TcpIp module shall

controller,

unassigned,

<span id="page-41-0"></span>TCPIP\_UDP\_CLOSED.⌋ ()

**7.8 Error classification**

⌋ ()

controller and the current state is TCPIP\_STATE\_ONHOLD for that EthIf controller,

TCPIP\_IPADDR\_STATE\_ASSIGNED for all assigned IP addresses of the

[SWS\_TCPIP\_00077]⌈ If TCPIP\_STATE\_OFFLINE is requested or all assigned IP

TCPIP\_STATE\_ONLINE or TCPIP\_STATE\_ONHOLD for that EthIf controller, the

(b) deactivate the communication within the TcpIp module for the related EthIf

(c) release related resources, i.e. any socket using the EthIf controller shall be closed and thereafter any IP address assigned to the EthIf controller shall be

(e) enter the state TCPIP\_STATE\_SHUTDOWN for the EthIf controller.⌋ ()

TCPIP\_STATE\_SHUTDOWN and all related resources have been released, the TcpIp module shall enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.

[SWS\_TCPIP\_00094]⌈ The TcpIp module shall only accept new TCP connections if

[SWS\_TCPIP\_00144]⌈ The TcpIp module shall indicate events related to sockets to the upper layer module by using the Up\_TcpIpEvent API and the following events: TCPIP\_TCP\_RESET, TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_FIN\_RECEIVED and

[SWS\_TCPIP\_00087]⌈ If the current state of an EthIf controller is

the related EthIf controller is in state TCPIP\_STATE\_ONLINE.⌋ ()

may occur during the life cycle of this basic software.

(d) in case the no EthIf controller is assigned any more, all unbound sockets shall

TCPIP\_IPADDR\_STATE\_UNASSIGNED for all assigned IP addresses of the

(a) reactivate the communication within the TcpIp module for the related EthIf

43 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

(a) TcpIp module has sent a SYN to establish a connection but did not receive any

[SWS\_TCPIP\_00256]⌈ The TcpIp shall report the runtime error by calling

*Det\_ReportRuntimeError(TCPIP\_E\_TIMEDOUT)* if one of the following conditions

TCPIP\_E\_PACKETTOBIG 0x04

TCPIP\_E\_DADCONFLICT 0x05

<span id="page-42-0"></span>**7.8.1 Development Errors**

API service called before initializing the module

API service called with

Protocol wrong type for

Can't assign requested

Socket is already

Address family not supported by protocol

Invalid configuration set

**7.8.2 Runtime Errors**

[SWS\_TCPIP\_00255]⌈

Duplicate IP Address

⌋ *(SRS\_Eth\_00112)*

response.

Path does not support frame

NULL pointer

socket

address

family

<span id="page-42-1"></span>⌋*()*

size

detected

applies:

selection

connected

distinguished by the TcpIp module:

[SWS\_TCPIP\_00042]⌈ The following table lists development errors that shall be

Invalid argument Development TCPIP\_E\_INV\_ARG 0x03 No buffer space available Development TCPIP\_E\_NOBUFS 0x04 Message too long Development TCPIP\_E\_MSGSIZE 0x07

Address already in use Development TCPIP\_E\_ADDRINUSE 0x09

Socket is not connected Development TCPIP\_E\_NOTCONN 0x0C Protocol not available Development TCPIP\_E\_NOPROTOOPT 0x0D

*Type of error Related error code Value [hex]*

Operation timed out TCPIP\_E\_TIMEDOUT 0x01 Connection refused TCPIP\_E\_CONNREFUSED 0x02 No route to host TCPIP\_E\_HOSTUNREACH 0x03

*Type or error Relevance Related error code Value [hex]*

Development TCPIP\_E\_UNINIT 0x01

Development TCPIP\_E\_PARAM\_POINTER 0x02

Development TCPIP\_E\_PROTOTYPE 0x08

Development TCPIP\_E\_ADDRNOTAVAIL 0x0A

Development TCPIP\_E\_ISCONN 0x0B

Development TCPIP\_E\_AFNOSUPPORT 0x0E

Development TCPIP\_E\_INIT\_FAILED 0x0F

44 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

(b) An established idle TCP connection is closed because the peer is no longer

probes according to IETF RFC 1122 chapter 4.2.3.6 TCP Keep-Alives. (c) An established TCP connection is closed because the peer does not respond,

acknowledgement, according to [\[SWS\\_TCPIP\\_00202\].](#page-39-1)⌋ *(SRS\_Eth\_00112)*

a) An ICMP message Destination Unreachable/Protocol Unreachable is received because the peer doesn't provide a service at the requested protocol. b) An ICMP message Destination Unreachable/Port Unreachable is received because the peer doesn't provide a service at the requested port.⌋

a) An ICMP message Destination Unreachable is received because the network or host is unreachable or there is no route to the destination.⌋ *(SRS\_Eth\_00112)*

a) An ICMP message Destination Unreachable/ Fragmentation needed but DF bit set is received because the network can't forward an oversized frame since the

a) A duplicate IP address was found by the Duplicate Address Detection (DAD)

i.e. the maximum number of retransmissions has been sent without

[SWS\_TCPIP\_00257]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_CONNREFUSED)* if one of the following

[SWS\_TCPIP\_00258]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_HOSTUNREACH)* if one of the following

[SWS\_TCPIP\_00259]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_PACKETTOBIG)* if one of the following

[SWS\_TCPIP\_00282]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_DADCONFLICT)* if one of the following

DF (don't fragment) Flag is set.⌋ *(SRS\_Eth\_00112)*

algorithm.⌋ (SRS\_Eth\_00091, SRS\_BSW\_00452)

conditions applies:

conditions applies:

conditions applies:

conditions applies:

<span id="page-43-0"></span>**7.8.3 Transient Faults**

<span id="page-43-1"></span>*There are no transient faults.*

**7.8.4 Production Errors**

<span id="page-43-2"></span>*There are no production errors.*

**7.8.5 Extended Production Errors**

*There are no extended production errors.*

*(SRS\_Eth\_00112)*

present, i.e. keep-alive timer runs out and peer does not respond to keep-alive

45 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-44-0"></span>**7.9 Version checking**

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

46 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TCPIP\_IPPROTO\_UDP 0x11 Use UDP

<span id="page-45-0"></span>**8 API specification**

The following types shall be imported by the TcpIp from the modules given:

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType

Rte\_KeyM\_Type.h KeyM\_CertificateIdType

implementation specific.

The content of the configuration data structure is

StandardTypes.h Std\_VersionInfoType

*Module Header File Imported Type* ComStack\_Types ComStackTypes.h BufReq\_ReturnType Csm <none> Crypto\_VerifyResultType

Dem Rte\_Dem\_Type.h Dem\_EventIdType

KeyM KeyM.h KeyM\_CertDataType

Eth\_GeneralTypes Eth\_GeneralTypes.h Eth\_BufIdxType

Std\_Types StandardTypes.h Std\_ReturnType

*Description:* Configuration data structure of the TcpIp module.

*Range:* TCPIP\_AF\_INET 0x02 Use IPv4

*Range:* TCPIP\_IPPROTO\_TCP 0x06 Use TCP

TCPIP\_AF\_INET6 0x1c Use IPv6

<span id="page-45-1"></span>**8.1 Imported types** 

**[SWS\_TCPIP\_00008]** ⌈

**8.2 Type definitions**

*Type:* Structure

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00009]** ⌈

*Type:* uint16

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00010]** ⌈

*Available via:* TcpIp.h

*Type:* Enumeration

*Name:* TcpIp\_ConfigType

*Range:* implementation

*Name:* TcpIp\_DomainType

*Description:* TcpIp address families.

*Name:* TcpIp\_ProtocolType

*Description:* Protocol type used by a socket.

specific

**[SWS\_TCPIP\_00067]** ⌈

<span id="page-45-2"></span>⌋ ()

⌋ ()

⌋ ()

⌋ ()

of this address

of this address

of this address

47 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TCPIP\_SOCKETID\_INVALID shall specify an invalid socket handle.

*Element:* TcpIp\_DomainType domain This is the code for the address format

*Description:* Generic structure used by APIs to specify an IP address. (A specific address type

*Element:* TcpIp\_DomainType domain This is the code for the address format

*Description:* This structure defines an IPv4 address type which can be derived from the generic

*Element:* TcpIp\_DomainType domain This is the code for the address format

*Description:* This structure defines a IPv6 address type which can be derived from the generic

*Description:* Address identification type for unique identification of a local IP address and EthIf

Controller configured in the TcpIp module.

*Description:* Socket identifier type for unique identification of a TcpIp stack socket.

uint16 port port number

uint16 port port number

can be derived from this structure via a cast to the specific struct type.)

uint32[1] addr IPv4 address in network byte order

uint32[4] addr IPv6 address in network byte order

**[SWS\_TCPIP\_00012]** ⌈

*Type:* Structure

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00013]** ⌈

*Type:* Structure

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00014]** ⌈

*Type:* Structure

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00030]** ⌈

*Type:* uint8

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00038]** ⌈

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00073]** ⌈

⌋ ()

⌋ ()

⌋ ()

⌋ ()

⌋ ()

*Name:* TcpIp\_SockAddrType

*Name:* TcpIp\_SockAddrInetType

*Name:* TcpIp\_SockAddrInet6Type

*Name:* TcpIp\_LocalAddrIdType

*Name:* TcpIp\_SocketIdType *Type:* uint8, uint16

address structure via cast.

address structure via cast.

ONLINE, i.e. communication via at least one IP address

ONHOLD, i.e. no communication is currently possible

STARTUP, i.e. IP address assignment in progress or ready for manual start, communication is currently not

SHUTDOWN, i.e. release of resources using the EthIf

be used as the network is not active

socket and all related resources have

successfully, TCP socket and all related resources have been

connection, TCP socket is still valid.

been released.

have been released.

established, TLS connection

released.

available.

OFFLINE, i.e. no communication is possible.

controller, release of IP address assignment.

48 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Name:* TcpIp\_StateType *Type:* Enumeration

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00082]** ⌈

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00031]** ⌈

*Name:* TcpIp\_EventType *Type:* Enumeration

*Description:* Events reported by TcpIp.

*Name:* TcpIp\_IpAddrAssignmentType

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00065]** ⌈

*Type:* Enumeration

*Name:* TcpIp\_IpAddrStateType

⌋ ()

⌋ ()

⌋ ()

*Range:* TCPIP\_STATE\_ONLINE --TCP/IP stack state for a specific EthIf controller is

is possible.

possible.

*Range:* TCPIP\_IPADDR\_STATE\_ASSIGNED --local IP address is assigned

*Range:* TCPIP\_TCP\_RESET 0x01 TCP connection was reset, TCP

*Description:* Specifies the TcpIp state for a specific EthIf controller.

*Description:* Specifies the state of local IP address assignment

TCPIP\_STATE\_ONHOLD --TCP/IP stack state for a specific EthIf controller is

TCPIP\_STATE\_STARTUP --TCP/IP stack state for a specific EthIf controller is

TCPIP\_STATE\_SHUTDOWN --TCP/IP stack state for a specific EthIf controller is

TCPIP\_IPADDR\_STATE\_ONHOLD --local IP address is assigned, but cannot

TCPIP\_IPADDR\_STATE\_UNASSIGNED --local IP address is unassigned

TCPIP\_TCP\_CLOSED 0x02 TCP connection was closed

TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED 0x05 TLS handshake successfully

TCPIP\_TCP\_FIN\_RECEIVED 0x03A FIN signal was received on the TCP

TCPIP\_UDP\_CLOSED 0x04 UDP socket and all related resources

(e.g. link down). TCPIP\_STATE\_OFFLINE --TCP/IP stack state for a specific EthIf controller is

IPv4/IPv6 address.

DoIP parameters.

DHCP.

IPv4/IPv6 address by

address assignment.

IPv4/IPv6 address by Router Advertisement.

AssignmentMethods with TcpIpAssignmentTrigger set to TCPIP\_MANUAL

> maximum TCP receive window for the socket. [uint16]

priority for outgoing frames on the socket. [uint8]

Nagle Algorithm according to IETF RFC 896 is enabled or not. [boolean]

Keep Alive Probes are sent on the socket connection.

[boolean]

live value for

address assignment using

49 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Type:* Enumeration

*Available via:* TcpIp.h

*Name:* TcpIp\_ReturnType *Type:* Enumeration

*Description:* TcpIp specific return type.

*Name:* TcpIp\_ParamIdType

**[SWS\_TCPIP\_00066]** ⌈

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00126]** ⌈

*Type:* uint8

⌋ ()

⌋ ()

*Range:* TCPIP\_IPADDR\_ASSIGNMENT\_STATIC --Static configured

*Description:* Specification of IPv4/IPv6 address assignment policy.

*Range:* TCPIP\_E\_OK -- operation completed successfully. TCPIP\_E\_NOT\_OK -- operation failed.

TCPIP\_IPADDR\_ASSIGNMENT\_LINKLOCAL\_DOIP -- Linklocal IPv4/IPv6

TCPIP\_IPADDR\_ASSIGNMENT\_DHCP -- Dynamic configured

TCPIP\_IPADDR\_ASSIGNMENT\_LINKLOCAL -- Linklocal IPv4/IPv6

TCPIP\_IPADDR\_ASSIGNMENT\_IPV6\_ROUTER -- Dynamic configured

TCPIP\_IPADDR\_ASSIGNMENT\_ALL --All configured TcpIp-

TCPIP\_E\_PHYS\_ADDR\_MISS -- operation failed because of an ARP/NDP cache

TCPIP\_PARAMID\_FRAMEPRIO 0x01Specifies the frame

TCPIP\_PARAMID\_TCP\_NAGLE 0x02Specifies if the

TCPIP\_PARAMID\_TCP\_KEEPALIVE 0x03Specifies if TCP

TCPIP\_PARAMID\_TTL 0x04Specifies the time to

miss.

*Range:* TCPIP\_PARAMID\_TCP\_RXWND\_MAX 0x00Specifies the

TCPIP\_PARAMID\_TCP\_KEEPALIVE\_TIME 0x05Specifies the time in

TCPIP\_PARAMID\_TCP\_KEEPALIVE\_PROBES\_MAX 0x06Specifies the

TCPIP\_PARAMID\_TCP\_KEEPALIVE\_INTERVAL 0x07Specifies the interval

TCPIP\_PARAMID\_TCP\_OPTIONFILTER 0x08Specifies which TCP

TCPIP\_PARAMID\_PATHMTU\_ENABLE 0x09Specifies if the Path

TCPIP\_PARAMID\_FLOWLABEL 0x0a The 20-bit Flow

TCPIP\_PARAMID\_UDP\_CHECKSUM 0x0c 0x0c Specifies if

TCPIP\_PARAMID\_TLS\_CONNECTION\_ASSIGNMENT 0x0d 0x0d is used to

TCPIP\_PARAMID\_VENDOR\_SPECIFIC 0x80Start of vendor

TCPIP\_PARAMID\_DSCP 0x0b The 6-bit

outgoing frames on the socket. For IPv6 this parameter specifies the value of the HopLimit field used in the IPv6 header. [uint8]

[s] between the last data packet sent (simple ACKs are not considered data)

maximum number of

and the first keepalive probe.

times that a keepalive probe is retransmitted. [uint16]

in [s] between subsequent keepalive probes.

option filter shall be applied on the related socket.

MTU Discovery shall be performed on the related socket. [boolean]

Label according to IETF RFC 6437.

[uint32]

[uint8]

[uint32]

Differentiated Service Code Point according to IETF RFC 2474. [uint8]

UDP checksum handling shall be enabled (TRUE) or skipped (FALSE) on the related socket.

[boolean]

socket.

assign a TLS connection

reference to a TCP

specific range of

[uint32]

50 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

defines the value used as

defines the value used as wildcard

defines the value used as

defines the value used as

wildcard

wildcard

(TCPIP\_ARP\_ENTRY\_STATIC, TCPIP\_ARP\_ENTRY\_VALID, TCPIP\_ARP\_ENTRY\_STALE)

for all IP6 address parts

wildcard

parameter IDs. [vendor specific]

51 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Element:* uint32[1] InetAddr IPv4 address in network byte order

uint8[6] PhysAddr physical address in network byte order

uint8 State state of the address entry

*Description:* Type for the specification of all supported Parameter IDs and their data types.

specific

specific

specific

specific

*Available via:* TcpIp.h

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

*Description:* TcpIp\_ArpCacheEntries elements type

*Description:* LocalAddrId wildcard.

**[SWS\_TCPIP\_00133]** ⌈

*Type:* uint32

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00132]** ⌈

*Type:* uint32

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00134]** ⌈

**[SWS\_TCPIP\_00135]** ⌈

*Available via:* TcpIp.h

**[SWS\_TCPIP\_91004]** ⌈

*Type:* Structure

*Type:* uint16

*Description:* Port wildcard. *Available via:* TcpIp.h

*Description:* IP address wildcard.

*Description:* IP6 address wildcard.

⌋ ()

⌋ ()

⌋ ()

⌋ ()

⌋ ()

(TCPIP\_NDP\_ENTRY\_STATIC, TCPIP\_NDP\_ENTRY\_VALID, TCPIP\_NDP\_ENTRY\_STALE)

by invalid destination TCP-Port

by invalid destination UDP-Port

caused by invalid IPv4 address

caused by invalid IPv6 address

reserved by AUTOSAR (future use)

reserved by AUTOSAR

Vendor specific range

52 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Available via:* TcpIp.h

**[SWS\_TCPIP\_91003]** ⌈

*Type:* Structure

*Available via:* TcpIp.h

**[SWS\_TCPIP\_91010]** ⌈

*Type:* uint8

*Available via:* TcpIp.h

**[SWS\_TCPIP\_91011]** ⌈

*Available via:* TcpIp.h

**8.3 Function definitions**

*Type:* uint8, uint16

*Name:* TcpIp\_NdpCacheEntryType

*Description:* TcpIp\_NdpCacheEntries elements type

TCPIP\_MEAS\_RESERVED\_1 0x05-

TCPIP\_MEAS\_RESERVED\_2 0x80-

TCPIP\_MEAS\_RESERVED\_3 0xF0-

*Description:* Index to select specific measurement data

*Name:* TcpIp\_TlsConnectionIdType

This is a list of functions provided for upper layer modules.

handle.

*Name:* TcpIp\_MeasurementIdxType

*Element:* uint32[4] Inet6Addr IPv6 address in network byte order

*Range:* TCPIP\_MEAS\_DROP\_TCP 0x01 Measurement index of dropped PDUs caused

0x7F

0xEF

0xFE

*Description:* TLS connection identifier type for unique identification of a TLS connection.

TCPIP\_MEAS\_ALL 0xFF represents all measurement indexes

TCPIP\_TLSCONNECTIONID\_INVALID shall specify an invalid TLS connection

uint8[6] PhysAddr physical address in network byte order

TCPIP\_MEAS\_DROP\_UDP 0x02 Measurement index of dropped PDUs caused

TCPIP\_MEAS\_DROP\_IPV4 0x03 Measurement index of dropped datagrams

TCPIP\_MEAS\_DROP\_IPV6 0x04 Measurement index of dropped datagrams

uint8 State state of the address entry

⌋ ()

⌋ ()

⌋ ()

<span id="page-51-0"></span>⌋ ()

53 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00006]⌈ The function TcpIp\_GetVersionInfo shall be pre compile

<span id="page-52-0"></span>**8.3.1 General**

**8.3.1.1 TcpIp\_Init [SWS\_TCPIP\_00002]** ⌈ *Service name:* TcpIp\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00004]** ⌈

*Service ID[hex]:* 0x02

*Return value:* None

- Module Id - Vendor Id

*Available via:* TcpIp.h

TCPIP\_VERSION\_INFO\_API⌋ ()

*Parameters (inout):*

⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.1.2 TcpIp\_GetVersionInfo**

*Service name:* TcpIp\_GetVersionInfo

)

None

*Description:* Returns the version information.

information of this module. The version information includes:

- Vendor specific version numbers (BSW00407).

time configurable On/Off by the configuration parameter:

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void TcpIp\_Init(

)

None

Caveats:

processing.

*Syntax:* void TcpIp\_GetVersionInfo(

*Description:* This service initializes the TCP/IP Stack.

*Return value:* void None

const TcpIp\_ConfigType\* ConfigPtr

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

[SWS\_TCPIP\_00005]⌈ The function TcpIp\_GetVersionInfo shall return the version

TcpIp\_Init may not block the start-up process for an indefinite amount of time.

The call of this service is mandatory before using the TcpIp instance for further

*Parameters (in):* ConfigPtr Pointer to the configuration data of the TcpIp module

54 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-53-0"></span>**8.3.2 Core Communication Control**

)

None

*Syntax:* Std\_ReturnType TcpIp\_Close(

boolean Abort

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

[SWS\_TCPIP\_00110]⌈ The service TcpIp\_Close() shall release all related

actions for the socket specified by SocketId in case it is a TCP socket:

connection termination handshake and releasing all related resources.

Abort TRUE: connection will immediately be terminated by sending a RST-Segment and releasing all related resources.

E\_NOT\_OK: The request has not been accepted.

FALSE: connection will be terminated after performing a regular connection termination handshake and releasing all related

**8.3.2.1 TcpIp\_Close [SWS\_TCPIP\_00017]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Available via:* TcpIp.h

(a) if the connection is active and

Segment and releasing all related resources.

*Syntax:* Std\_ReturnType TcpIp\_Bind(

related resources shall be released.⌋ ()

again with TcpIp\_GetSocket().

**8.3.2.2 TcpIp\_Bind [SWS\_TCPIP\_00015]** ⌈ *Service name:* TcpIp\_Bind

*Parameters (in):*

*Parameters (inout):*

⌋ ()

.⌋ ()

*Service name:* TcpIp\_Close

*Sync/Async:* Asynchronous

55 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

transmission.

LocalAddrId.

Std\_ReturnType Result of operation

use)

a local resource.

uint16\* PortPtr

)

*Service ID[hex]:* 0x05

*Parameters (in):*

*Parameters (inout):*

*Return value:*

PortPtr.⌋ ()

⌋ ()

*Parameters (out):* None

*Available via:* TcpIp.h

TCPIP\_E\_ADDRINUSE.⌋ ()

*Sync/Async:* Synchronous

TcpIp\_LocalAddrIdType LocalAddrId,

SocketId Socket identifier of the related local socket resource.

has to be specified as LocalAddrId.

incoming packet has no effect then.

the parameter to the chosen value.

*Description:* By this API service the TCP/IP stack is requested to bind a UDP or TCP socket to

[SWS\_TCPIP\_00111]⌈ The service TcpIp\_Bind() shall bind the socket specified by parameter SocketId to the local resource specified by parameters LocalAddrId and

Note: Sockets that shall be switched in a listening state later on must be bound to a local resource. Optionally this API can be used to specify the local IP address and

[SWS\_TCPIP\_00146]⌈ TcpIp\_Bind() shall check if there is another socket already bound to the same port, protocol and local address and if that is the case refuse the

request and return E\_NOT\_OK. If development error detection is enabled, the

port used by later calls of TcpIp\_TcpConnect() or TcpIp\_UdpTransmit().

service TcpIp\_Bind() shall also raise the development error code

E\_OK The request has been accepted

controller to bind the socket to.

LocalAddrId IP address identifier representing the local IP address and EthIf

PortPtr Pointer to memory where the local port to which the socket shall

Note: to listen to all EthIf controller, TCPIP\_LOCALADDRID\_ANY

In case the socket shall be used as client socket, the IP address and EthIf controller represented by LocalAddrId is used for

Note: for an automatic selection of the Local IP address and EthIf Controller, TCPIP\_LOCALADDRID\_ANY has to be specified as

E\_NOT\_OK The request has not been accepted (e.g. address in

be bound is specified. In case the parameter is specified as TCPIP\_PORT\_ANY, the TCP/IP stack shall choose the local port automatically from the range 49152 to 65535 and shall update

Note: to listen on any IP addresss of a EthIf controller, the configuration parameter TcpIpStaticIpAddress referenced by LocalAddrId must be set to "ANY". The remote IP address of an

56 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00147]⌈ If development error detection is enabled: TcpIp\_Bind()

TcpIp\_Bind() shall refuse the request and raise the development error code

[SWS\_TCPIP\_00254]⌈ TcpIp\_Bind() shall check if the local address specified by LocalAddrId is assigned and if that is not the case refuse the request and return

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource.

Std\_ReturnType E\_OK: The request has been accepted

remoteAddrPtr found.

[SWS\_TCPIP\_00112]⌈ The service TcpIp\_TcpConnect() shall establish a TCP

[SWS\_TCPIP\_00129]⌈ ⌈If development error detection is enabled and the

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource.

raise the development error code TCPIP\_E\_PARAM\_POINTER.⌋ ()

uint16 MaxChannels

connection between the local socket specified by parameter SocketId and the remote

parameter RemoteAddrPtr equals NULL\_PTR, the TcpIp\_TcpConnect function shall

*Description:* By this API service the TCP/IP stack is requested to establish a TCP connection to

const TcpIp\_SockAddrType\* RemoteAddrPtr

RemoteAddrPtr IP address and port of the remote host to connect to.

E\_NOT\_OK: The request has not been accepted, e.g. connection is already established or no route to destination specified by

shall check if the parameter LocalAddrId is valid. If the check fails,

TCPIP\_E\_ADDRNOTAVAIL instead.⌋ (SRS\_BSW\_00323)

*Syntax:* Std\_ReturnType TcpIp\_TcpConnect(

the configured peer.

socket specified with parameter RemoteAddrPtr.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_TcpListen(

E\_NOT\_OK⌋ (SRS\_Eth\_00045)

*Service name:* TcpIp\_TcpConnect

)

None

*Sync/Async:* Asynchronous

**8.3.2.3 TcpIp\_TcpConnect [SWS\_TCPIP\_00022]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Available via:* TcpIp.h

**8.3.2.4 TcpIp\_TcpListen [SWS\_TCPIP\_00023]** ⌈

*Service ID[hex]:* 0x07

*Service name:* TcpIp\_TcpListen

*Sync/Async:* Asynchronous

)

*Parameters (inout):*

*Return value:*

⌋ ()

MaxChannels Maximum number of new parallel connections established on

not configured to be a server socket.

E\_NOT\_OK: The request has not been accepted, the socket is

this listen connection.

Std\_ReturnType E\_OK: The request has been accepted

[SWS\_TCPIP\_00113]⌈ The service TcpIp\_TcpListen() shall put the socket specified by SocketId to the listen state (i.e. local socket is listening for incoming connections).

[SWS\_TCPIP\_00114]⌈ TcpIp shall derive a separate socket from the listen socket to establish a new connection from an incoming connection request on the listen socket and limit the number of new parallel connections to the value specified by

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource.

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

Length Number of bytes finally consumed by the upper layer.

E\_NOT\_OK: The request has not been accepted

*Description:* By this API service the TCP/IP stack is requested to listen on the TCP socket specified by the socket identifier.

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ()

*Parameters (out):* None

*Available via:* TcpIp.h

MaxChannels.⌋ ()

**8.3.2.5 TcpIp\_TcpReceived**

*Service name:* TcpIp\_TcpReceived

)

None

consumed bytes specified by Length.⌋ ()

*Service name:* TcpIp\_RequestComMode

*Syntax:* Std\_ReturnType TcpIp\_RequestComMode(

**8.3.2.6 TcpIp\_RequestComMode**

*Sync/Async:* Asynchronous

*Syntax:* Std\_ReturnType TcpIp\_TcpReceived(

uint32 Length

**[SWS\_TCPIP\_00024]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00070]** ⌈

*Parameters (inout):*

⌋ ()

None

57 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* By this API service the reception of socket data is confirmed to the TCP/IP stack.

[SWS\_TCPIP\_00115]⌈ The service TcpIp\_TcpReceived() shall increase the TCP receive window of the socket specified by SocketId considering the number of finally

58 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

const TcpIp\_SockAddrType\* LocalIpAddrPtr,

TcpIp\_LocalAddrIdType LocalAddrId, TcpIp\_IpAddrAssignmentType Type,

uint8 CtrlIdx,

)

None

*Return value:* Std\_ReturnType E\_OK: Service accepted

(e.g. close all sockets using the specified EthIf controller).⌋ ()

[SWS\_TCPIP\_00089]⌈ If TCPIP\_STATE\_STARTUP or

<span id="page-57-0"></span>Requesting these intermediate states is not useful.

**8.3.3.1 TcpIp\_RequestIpAddrAssignment**

*Service name:* TcpIp\_RequestIpAddrAssignment

**[SWS\_TCPIP\_00037]** ⌈

**8.3.3 Extended Communication Control and Information**

accepted, but sockets and assigned IP addresses shall be kept.⌋ ()

Note: According to [SWS\_TCPIP\_00075] and [SWS\_TCPIP\_00077]

*Syntax:* Std\_ReturnType TcpIp\_RequestIpAddrAssignment(

TCPIP\_STATE\_SHUTDOWN is requested as state the function TcpIp\_RequestComMode shall abort with E\_NOT\_OK and report TCPIP\_E\_INV\_ARG if development error detection is enabled.⌋ ()

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x09

*Parameters (out):* None

*Available via:* TcpIp.h

policy for the EthIf controller).⌋ ()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

TcpIp\_StateType State

State Requested TcpIp state.

CtrlIdx EthIf controller index to identify the communication network where the TcpIp state is requested.

E\_NOT\_OK: Service denied *Description:* By this API service the TCP/IP stack is requested to change the TcpIp state of the communication network identified by EthIf controller index.

[SWS\_TCPIP\_00071]⌈ If TCPIP\_STATE\_ONLINE is requested, the TcpIp module shall initiate activation of the TcpIp communication on the related EthIf controller (e.g.

[SWS\_TCPIP\_00072]⌈ If TCPIP\_STATE\_OFFLINE is requested, the TcpIp module shall initiate deactivation of the TcpIp communication on the related EthIf controller

[SWS\_TCPIP\_00074]⌈ If TCPIP\_STATE\_ONHOLD is requested, the TcpIp module shall set the TcpIp communication to on hold, i.e. new transmit requests shall not be

TCPIP\_STATE\_STARTUP or TCPIP\_STATE\_SHUTDOWN are intermediate states arising from requesting TCPIP\_STATE\_OFFLINE or TCPIP\_STATE\_ONLINE.

start IP-Address assignment according to the configured IP address assignment

59 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00299]⌈ In case TcpIp\_RequestIpAddrAssignment() is called with parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_ALL, the IP address assignment for the IP address table entry specified by LocalAddId shall be initiated

uint8 Netmask,

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x0A

*Parameters (in):*

*Parameters (inout):*

⌋ ()

()

*Parameters (out):* None

*Available via:* TcpIp.h

const TcpIp\_SockAddrType\* DefaultRouterPtr

LocalAddrId IP address index specifying the IP address for which an

Type Type of IP address assignment which shall be initiated LocalIpAddrPtr Pointer to structure containing the IP address which shall be

(gateway) which shall be assigned.

assigned to the EthIf controller indirectly specified via

Netmask Network mask of IPv4 address or address prefix of IPv6 address

set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC. DefaultRouterPtrPointer to structure containing the IP address of the default router

E\_NOT\_OK: The request has not been accepted

Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC, can be set to

Note: This parameter is only used in case the parameter Type is

Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC, can be set to

assignment shall be initiated.

LocalAddrId.

NULL\_PTR otherwise.

NULL\_PTR otherwise.

*Description:* By this API service the local IP address assignment for the IP address specified by

[SWS\_TCPIP\_00116]⌈ The service TcpIp\_RequestIpAddrAssignment() shall

initiate the local IP address assignment according to the IP address table entry

[SWS\_TCPIP\_00079]⌈ In case TcpIp\_RequestIpAddrAssignment() is called with

TcpIpStaticIpAddressConfig container is configured for the LocalAddr specified by parameter LocalAddrId, TcpIp shall assign the IP address, netmask and default router specified by parameter LocalIpAddrPtr, Netmask and DefaultRouterPtr as soon as TCPIP\_STATE\_ONLINE is requested or immediately if already requested.⌋

[SWS\_TCPIP\_00080]⌈ In case a multicast address is assigned, TcpIp shall derive the related physical address from the multicast IP address and add the derived

parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC and no

address to the Eth MAC address filter by calling EthIf\_UpdatePhys-

AddrFilter() with action set to ETH\_ADD\_TO\_FILTER.⌋ ()

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

specified by LocalAddId using the method specified by Type.⌋ ()

LocalAddrId shall be initiated.

in CIDR Notation.

60 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

for all configured TcpIpAssignmentMethods with TcpIpAssignmentTrigger set to

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_MANUAL, TcpIp

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_MANUAL, TcpIp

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

[SWS\_TCPIP\_00195]⌈ If TcpIp\_RequestIpAddrAssignment is called for a

[SWS\_TCPIP\_00196]⌈ If TcpIp\_ ReleaseIpAddrAssignment is called for a

[SWS\_TCPIP\_00198]⌈ If TcpIp\_RequestIpAddrAssignment is called for a

[SWS\_TCPIP\_00199]⌈ If TcpIp\_ReleaseIpAddrAssignment is called for a

*Syntax:* Std\_ReturnType TcpIp\_ReleaseIpAddrAssignment(

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

LocalAddrId shall be released.

shall consider the related assignment as available.⌋ ()

shall consider the related assignment as unavailable.⌋ ()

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

*Available via:* TcpIp.h

specified by LocalAddId.⌋ ()

**[SWS\_TCPIP\_00215]** ⌈

**8.3.3.3 TcpIp\_ResetIpAssignment**

*Parameters (inout):*

⌋ ()

[SWS\_TCPIP\_00197]⌈ TcpIpAddrAssignments configured with

TCPIP\_MANUAL.⌋ ()

E\_NOT\_OK: switch port could not be initialized

61 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

RemoteAddrPtr pointer to struct representing the remote address

Type type field value to be used in the ICMP message

remaining ICMP message data) Code code field value to be used in the ICMP message

*Service name:* TcpIp\_ResetIpAssignment

*Sync/Async:* Synchronous /Asynchronous

None

)

*Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x1b

*Parameters (in):* None

*Parameters (out):* None

*Available via:* TcpIp.h

**8.3.3.4 TcpIp\_IcmpTransmit**

*Service name:* TcpIp\_IcmpTransmit

)

**[SWS\_TCPIP\_00039]** ⌈

*Service ID[hex]:* 0x0C

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

addresses.

void

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Resets all learned IP-addresses to invalid values.

[SWS\_TCPIP\_00216]⌈ The service TcpIp\_ResetIpAssignment() shall reset all persistently stored IP addresses in the NvMBlock (see **[ECUC\\_TcpIp\\_00184 :](#page-165-2)** *)* to

started, the related address assignment method are started to obtain new IP

*Note:* The next time the TcpIpAddrAssignments configured with TCPIP\_STORE are

[SWS\_TCPIP\_00217]⌈ The service TcpIp\_ResetIpAssignment() shall be pre

TcpIpResetIPAssignmentApi (see **[ECUC\\_TcpIp\\_00182 :](#page-101-0)** ).⌋ (*SRS\_Eth\_00087*)

TcpIp\_LocalAddrIdType LocalIpAddrId, const TcpIp\_SockAddrType\* RemoteAddrPtr,

LocalIpAddrId IP address identifier representing the local IP address and EthIf

Ttl Time to live value to be used for the ICMP message. If 0 is specified the default value shall be used.

controller which shall be used for transmission of the ICMP

(Note: the value of the type field determines the format of the

invalid values (e.g. to 0.0.0.0 for IPv4 addresses).⌋ (*SRS\_Eth\_00087*)

compile time configurable On/Off by the configuration parameter:

*Syntax:* Std\_ReturnType TcpIp\_IcmpTransmit(

uint8 Ttl, uint8 Type, uint8 Code,

uint16 DataLength, const uint8\* DataPtr

message.

DataLength length of ICMP message

*Syntax:* Std\_ReturnType TcpIp\_ResetIpAssignment(

DataPtr Pointer to data which shall be sent as ICMP message data

E\_OK The ICMP message has been sent successfully

E\_NOT\_OK The ICMP message was not sent.

LocalIpAddrId IP address identifier representing the local IP address and EthIf

HopLimit Hop Limit value to be used for the ICMPv6 message. If 0 is specified the default value shall be used. Type type field value to be used in the ICMPv6 message.

DataPtr Pointer to data which shall be sent as ICMPv6 message data

RemoteAddrPtr pointer to struct representing the remote address

remaining ICMPv6 message data) Code code field value to be used in the ICMPv6 message

controller which shall be used for transmission of the ICMPv6

(Note: the value of the type field determines the format of the

E\_OK: The ICMPv6 message has been sent successfully

E\_NOT\_OK: The ICMPv6 message was not sent.

*Description:* By this API service the TCP/IP stack sends an ICMP message according to the

[SWS\_TCPIP\_00118]⌈ The service TcpIp\_IcmpTransmit() shall (a) construct an ICMP message according to the parameters Type, Code, DataLength and DataPtr and (b) transmit the ICMP message using the local IP address and EthIf controller specified by LocalIpAddrId to the destination specified by RemoteAddrPtr using a

> TcpIp\_LocalAddrIdType LocalIpAddrId, const TcpIp\_SockAddrType\* RemoteAddrPtr,

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

*Available via:* TcpIp.h

**8.3.3.5 TcpIp\_IcmpV6Transmit**

*Service name:* TcpIp\_IcmpV6Transmit

)

None

**[SWS\_TCPIP\_00187]** ⌈

*Service ID[hex]:* 0x18

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

*Available via:* TcpIp.h

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

Std\_ReturnType Result of operation

specified parameters.

time to live value according to the parameter Ttl.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_IcmpV6Transmit(

uint8 HopLimit, uint8 Type, uint8 Code,

uint16 DataLength, const uint8\* DataPtr

message.

DataLength length of ICMPv6 message

Std\_ReturnType Result of operation

specified parameters.

62 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* By this API service the TCP/IP stack sends an ICMPv6 message according to the

63 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

specified by LocalIpAddrId, TcpIp\_DhcpReadOption() shall copy this option into the

[SWS\_TCPIP\_00230] ⌈ The service TcpIp\_IcmpV6Transmit() shall (a) construct an ICMPv6 message according to the parameters Type, Code, DataLength and DataPtr and (b) transmit the ICMPv6 message using the local IP address and EthIf controller specified by LocalIpAddrId to the destination specified by RemoteAddrPtr using a

TcpIp\_LocalAddrIdType LocalIpAddrId,

LocalIpAddrId IP address identifier representing the local IP address and EthIf controller for which the DHCP option shall be read.

Will be overwritten with the length of the actual data.

Option DHCP option according to IEFT RfC 2132, e.g. hostname

DataLength As input parameter, contains the length of the provided data

E\_OK requested data retrieved successfully. E\_NOT\_OK requested data could not be retrieved.

Hop Limit value according to the parameter HopLimit.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_DhcpReadOption(

uint8 Option, uint8\* DataLength, uint8\* DataPtr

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

[SWS\_TCPIP\_00236]⌈ If the requested option has been set for the address

**8.3.3.6 TcpIp\_DhcpReadOption**

*Service name:* TcpIp\_DhcpReadOption

)

**[SWS\_TCPIP\_00040]** ⌈

*Service ID[hex]:* 0x0D

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* TcpIp.h

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00066*)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00066*)

⌋ (SRS\_Eth\_00066)

(*SRS\_Eth\_00066*)

64 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_DhcpV6ReadOption() shall check if the parameter DataLength is valid (i.e. the

TcpIp\_DhcpV6ReadOption() shall raise the development error TCPIP\_E\_INV\_ARG.

buffer provided by DataPtr, set the parameter DataLength to the length of the option

TcpIp\_LocalAddrIdType LocalIpAddrId,

LocalIpAddrId IP address identifier representing the local IP address and EthIf controller for which the DHCPv6 option shall be read.

Will be overwritten with the length of the actual data.

Option DHCP option according to IEFT RfC 3315, e.g. hostname

DataLength As input parameter, contains the length of the provided data

E\_OK: requested data retrieved successfully. E\_NOT\_OK: requested data could not be retrieved.

[SWS\_TCPIP\_00237]⌈ If the requested option has not been set for the address specified by LocalIpAddrId, TcpIp\_DhcpReadOption() shall set the parameter DataLength to zero, leave the buffer provided by DataPtr unchanged and return

and return E\_OK.⌋ (*SRS\_Eth\_00066*)

**8.3.3.7 TcpIp\_DhcpV6ReadOption**

)

*Service name:* TcpIp\_DhcpV6ReadOption

*Syntax:* Std\_ReturnType TcpIp\_DhcpV6ReadOption(

uint16 Option, uint16\* DataLength, uint8\* DataPtr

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

E\_OK.⌋ (*SRS\_Eth\_00066*)

**[SWS\_TCPIP\_00189]** ⌈

*Service ID[hex]:* 0x19

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* TcpIp.h

TCPIP\_E\_INV\_ARG.⌋ (*SRS\_Eth\_00066*)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00066*)

⌋ (SRS\_Eth\_00066)

⌋ (*SRS\_Eth\_00066*)

65 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_DhcpWriteOption() shall check if the parameter DataLength is valid (i.e. the length of the provided option is not larger than supported by the protocol). If the

[SWS\_TCPIP\_00241]⌈ If the requested option has been set for the address

option and return E\_OK.⌋ (*SRS\_Eth\_00066*)

E\_OK.⌋ (*SRS\_Eth\_00066*)

**[SWS\_TCPIP\_00020]** ⌈

*Service ID[hex]:* 0x0E

*Parameters (out):* None

*Available via:* TcpIp.h

⌋ (SRS\_Eth\_00065)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.3.8 TcpIp\_DhcpWriteOption**

*Service name:* TcpIp\_DhcpWriteOption

)

None

parameter option.

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00065*)

*Syntax:* Std\_ReturnType TcpIp\_DhcpWriteOption(

uint8 Option, uint8 DataLength, const uint8\* DataPtr

DataLength length of DHCP option data

Std\_ReturnType Result of operation

[SWS\_TCPIP\_00243]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00244]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpWriteOption() shall raise the development error

[SWS\_TCPIP\_00245]⌈ If development error detection is enabled:

check fails, TcpIp\_DhcpWriteOption() shall raise the development error

specified by LocalIpAddrId, TcpIp\_DhcpV6ReadOption() shall copy this option into the buffer provided by DataPtr, set the parameter DataLength to the length of the

[SWS\_TCPIP\_00242]⌈ If the requested option has not been set for the address specified by LocalIpAddrId, TcpIp\_DhcpV6ReadOption() shall set the parameter DataLength to zero, leave the buffer provided by DataPtr unchanged and return

TcpIp\_LocalAddrIdType LocalIpAddrId,

LocalIpAddrId IP address identifier representing the local IP address and EthIf controller for which the DHCP option shall be written.

E\_NOT\_OK DHCP option data could not be written.

Option DHCP option according to IEFT RfC 2132, e.g. hostname

DataPtr Pointer to memory containing DHCP option data

E\_OK no error occured.

*Description:* By this API service the TCP/IP stack writes the DHCP option data identified by

TcpIp\_DhcpWriteOption() shall check if the parameter LocalIpAddrId is valid. If the

TcpIp\_DhcpWriteOption() shall check if the parameter Option is valid. If the check

66 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_DhcpV6WriteOption() shall check if the parameter Option is valid. If the check

check fails, TcpIp\_DhcpWriteOption() shall raise the development error

[SWS\_TCPIP\_00246]⌈ If the length indicated by DataLength is larger than zero TcpIp\_DhcpWriteOption() shall set the option identified by Option to the value

[SWS\_TCPIP\_00247]⌈ If the length indicated by DataLength is equal to zero

specified by LocalIpAddrId and return E\_OK.⌋ (*SRS\_Eth\_00065*)

*Syntax:* Std\_ReturnType TcpIp\_DhcpV6WriteOption(

uint16 Option, uint16 DataLength, const uint8\* DataPtr

provided by DataPtr internally for the address specified by LocalIpAddrId and return

TcpIp\_DhcpWriteOption() shall unset the option identified by Option for the address

TcpIp\_LocalAddrIdType LocalIpAddrId,

DataLength length of DHCPv6 option data

Std\_ReturnType Result of operation

[SWS\_TCPIP\_00248]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00249]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

check fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

LocalIpAddrId IP address identifier representing the local IP address and EthIf

Option DHCP option according to IEFT RfC 3315, e.g. hostname

DataPtr Pointer to memory containing DHCPv6 option data

E\_OK: no error occured.

*Description:* By this API service the TCP/IP stack writes the DHCPv6 option data identified by

TcpIp\_DhcpV6WriteOption() shall check if the parameter LocalIpAddrId is valid. If the

controller for which the DHCPv6 option shall be written.

E\_NOT\_OK: DHCPv6 option data could not be written.

TCPIP\_E\_INV\_ARG.⌋ (*SRS\_Eth\_00065*)

E\_OK.⌋ (*SRS\_Eth\_00065*)

**[SWS\_TCPIP\_00190]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (out):* None

*Available via:* TcpIp.h

⌋ (SRS\_Eth\_00065)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.3.9 TcpIp\_DhcpV6WriteOption**

)

None

parameter option.

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG. ⌋ (*SRS\_Eth\_00065*)

*Service name:* TcpIp\_DhcpV6WriteOption

67 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_LocalAddrIdType LocalAddrId, TcpIp\_SockAddrType\* IpAddrPtr,

[SWS\_TCPIP\_00250]⌈ If development error detection is enabled:

TCPIP\_E\_INV\_ARG.⌋ (*SRS\_Eth\_00065*)

**8.3.3.10 TcpIp\_ChangeParameter**

*Service name:* TcpIp\_ChangeParameter

)

None

socket.

type) specified by ParameterValue for the SocketId.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_GetIpAddr(

uint8\* NetmaskPtr,

*Syntax:* Std\_ReturnType TcpIp\_ChangeParameter(

E\_OK.⌋ (*SRS\_Eth\_00065*)

**[SWS\_TCPIP\_00016]** ⌈

*Service ID[hex]:* 0x0F

*Parameters (out):* None

*Available via:* TcpIp.h

**8.3.3.11 TcpIp\_GetIpAddr**

*Service name:* TcpIp\_GetIpAddr

**[SWS\_TCPIP\_00032]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

TcpIp\_DhcpV6WriteOption() shall check if the parameter DataLength is valid (i.e. the

length of the provided option is not larger than supported by the protocol). If the check fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

[SWS\_TCPIP\_00251]⌈ If the length indicated by DataLength is larger than zero TcpIp\_DhcpV6WriteOption() shall set the option identified by Option to the value provided by DataPtr internally for the address specified by LocalIpAddrId and return

[SWS\_TCPIP\_00252]⌈ If the length indicated by DataLength is equal to zero TcpIp\_DhcpV6WriteOption() shall unset the option identified by Option for the address specified by LocalIpAddrId and return E\_OK.⌋ (*SRS\_Eth\_00065*)

> TcpIp\_SocketIdType SocketId, TcpIp\_ParamIdType ParameterId, const uint8\* ParameterValue

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

*Return value:* Std\_ReturnType E\_OK: The parameter has been changed successfully.

*Description:* By this API service the TCP/IP stack is requested to change a parameter of a

[SWS\_TCPIP\_00119]⌈ The service TcpIp\_ChangeParameter() shall change the parameter specified by ParameterId with the value (casted to the respective data

E.g. the Nagle algorithm may be controlled by this API.

SocketId Socket identifier of the related local socket resource.

ParameterValue Pointer to memory containing the new parameter value

E\_NOT\_OK: The parameter could not be changed.

ParameterId Identifier of the parameter to be changed

68 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Parameters (out):* PhysAddrPtr Pointer to the memory where the physical source address (MAC

*Parameters (in):* LocalAddrId Local address identifier implicitely specifing the EthIf controller for

which the physical address shall be obtained.

TcpIp\_SockAddrType\* DefaultRouterPtr

*Parameters (in):* LocalAddrId Local address identifier referring to the local IP address which shall be obtained.

value and shall not be used.

arbitrary value).

Std\_ReturnType Result of operation

default router

*Parameters (out):* NetmaskPtr Pointer to memory where Network mask of IPv4 address or

*Description:* Obtains the local IP address actually used by LocalAddrId, the netmask and

domain set in IpAddrPtr does not match the TcpIp\_DomainType of the selected local address and return E\_NOT\_OK. If development error detection is enabled, the

[SWS\_TCPIP\_00205]⌈ TcpIp\_GetIpAddr() shall refuse the request if the

[SWS\_TCPIP\_00206]⌈ TcpIp\_GetIpAddr() shall refuse the request if the domain set in IpAddrPtr does not match the domain set in DefaultRouterPtr and return E\_NOT\_OK. If development error detection is enabled, the service

TcpIp\_GetIpAddr() shall also raise the development error TCPIP\_E\_INV\_ARG.⌋

TcpIp\_LocalAddrIdType LocalAddrId,

service TcpIp\_GetIpAddr() shall also raise the development error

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

)

*Service ID[hex]:* 0x10

*Parameters (inout):*

*Return value:*

⌋ ()

()

*Available via:* TcpIp.h

TCPIP\_E\_INV\_ARG.⌋ ()

**[SWS\_TCPIP\_00033]** ⌈

*Service ID[hex]:* 0x11

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.3.12 TcpIp\_GetPhysAddr**

*Service name:* TcpIp\_GetPhysAddr

)

None

*Syntax:* Std\_ReturnType TcpIp\_GetPhysAddr(

uint8\* PhysAddrPtr

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

address) in network byte order is stored

E\_NOT\_OK The request was not successful, e.g. no unique Ctrl

E\_OK The request was successful

specified via IpAddrId. *Description:* Obtains the physical source address used by the EthIf controller implicitly

const TcpIp\_SockAddrType\* IpAddrPtr,

be retrieved

network byte order.

*Description:* TcpIp\_GetRemotePhysAddr queries the IP/physical address translation table

[SWS\_TCPIP\_00138]⌈ TcpIp\_GetRemotePhysAddr shall lookup the physical address for the IP address specified by IpAddrPtr at the IP/physical address

(1) If the physical address is already known, PhysAddrPtr shall be set to the related

(2) Otherwise it shall (a) initiate an address resolution if parameter initRes is set to TRUE and (b) return with TCPIP\_E\_PHYS\_ADDR\_MISS. PhysAddrPtr is not

initiated on the local network.

translation table related to the controller identified by CtrlIdx.

physical address and the function shall return with TCPIP\_E\_OK.

CtrlIdx EthIf controller index to identify the related ARP/NDP table. IpAddrPtr specifies the IP address for which the physical address shall

initRes specifies if the address resolution shall be initiated (TRUE) or

specified IP address is currently unknown.

PhysAddrPtr Pointer to the memory where the physical address (MAC

TcpIp\_ReturnType TCPIP\_E\_OK: specified IP address resolved, physical address provided via PhysAddrPtr

specified by CtrlIdx and returns the physical address related to the IP address specified by IpAddrPtr. In case no physical address can be retrieved and parameter initRes is TRUE, address resolution for the specified IP address is

not (FALSE) in case the physical address related to the

address) related to the specified IP address is stored in

TCPIP\_E\_PHYS\_ADDR\_MISS: physical address currently unknown (address resolution initiated if initRes set to TRUE)

Std\_ReturnType Result of operation

*Syntax:* TcpIp\_ReturnType TcpIp\_GetRemotePhysAddr( uint8 CtrlIdx,

> uint8\* PhysAddrPtr, boolean initRes

specified via LocalAddrId.

**8.3.3.13 TcpIp\_GetRemotePhysAddr**

*Service name:* TcpIp\_GetRemotePhysAddr

)

None

*Return value:*

⌋ ()

*Available via:* TcpIp.h

**[SWS\_TCPIP\_00137]** ⌈

*Service ID[hex]:* 0x16

*Parameters (in):*

*Parameters (out):*

*Available via:* TcpIp.h

updated in this case.⌋ ()

*Return value:*

⌋ ()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

69 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

70 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* Copies entries from the physical address cache of the IPv4 instance that is active

[SWS\_TCPIP\_00139]⌈ TcpIp\_GetRemotePhysAddr shall immediately return with TCPIP\_E\_NOT\_OK if it is called with an IP address that is not part of the same sub network as the local address currently assigned to the controller identified by CtrlIdx.

TcpIp\_LocalAddrIdType LocalAddrId,

*Parameters (in):* LocalAddrId Local address identifier implicitely specifing the EthIf controller that shall be returned.

*Parameters (out):* CtrlIdxPtr Pointer to the memory where the index of the controller related to LocalAddrId is stored

*Description:* TcpIp\_GetCtrlIdx returns the index of the controller related to LocalAddrId.

[SWS\_TCPIP\_00141]⌈ TcpIp\_GetCtrlIdx shall return the index of the controller

E\_OK the request was successful

E\_NOT\_OK the request was not successful.

⌋ ()

**8.3.3.14 TcpIp\_GetCtrlIdx**

*Service name:* TcpIp\_GetCtrlIdx

)

None

**8.3.3.15 TcpIp\_GetArpCacheEntries**

*Service name:* TcpIp\_GetArpCacheEntries

)

*Syntax:* Std\_ReturnType TcpIp\_GetCtrlIdx(

uint8\* CtrlIdxPtr

Std\_ReturnType Result of operation

*Syntax:* Std\_ReturnType TcpIp\_GetArpCacheEntries( uint8 ctrlIdx,

uint32\* numberOfElements,

TcpIp\_ArpCacheEntryType\* entryListPtr

*Parameters (in):* ctrlIdx EthIf controller index to identify the related ARP table.

*Parameters (out):* entryListPtr Pointer to memory where the list of cache entries shall be stored.

numberOfElements In: Maximum number of entries that can be stored in

on the EthIf controller specified by ctrlIdx into a user provided buffer. The function

Out: Number of entries written to output entryListPtr (Number of all entries in the cache if input value is 0).

E\_NOT\_OK: physical address cache could not be read

(i.e. no IPv4 instance active on this controller)

output entryListPtr.

Std\_ReturnType E\_OK: physical address cache could be read.

**[SWS\_TCPIP\_00140]** ⌈

*Service ID[hex]:* 0x17

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* TcpIp.h

related to LocalAddrId.⌋ ()

**[SWS\_TCPIP\_91002]** ⌈

*Service ID[hex]:* 0x1d

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

will copy all or numberOfElements into the output list. If input value of

[SWS\_TCPIP\_00271]⌈ TcpIp\_GetArpCacheEntries() shall only consider entryListPtr set to NULL\_PTR as valid if numberOfElements is set to zero.⌋ ()

numberOfElements set to zero, TcpIp shall set the parameter numberOfElements to the number of valid entries in the physical address cache related to ctrlIdx, leave the

TcpIp\_GetArpCacheEntries() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by entryListPtr, set the parameter numberOfElements to the number of copied elements and return

[SWS\_TCPIP\_00272]⌈ If TcpIp\_GetArpCacheEntries() is called with

buffer provided by entryListPtr unchanged and return E\_OK.⌋ ()

*Syntax:* Std\_ReturnType TcpIp\_GetNdpCacheEntries( uint8 ctrlIdx,

uint32\* numberOfElements,

TcpIp\_NdpCacheEntryType\* entryListPtr

*Parameters (in):* ctrlIdx EthIf controller index to identify the related NDP table.

*Parameters (out):* entryListPtr Pointer to memory where the list of cache entries shall be stored.

*Description:* Copies entries from the physical address cache of the IPv6 instance that is active

numberOfElements In: Maximum number of entries that can be stored in

on the EthIf controller specified by ctrlIdx into a user provided buffer. The function

numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. EntryListPtr may be NULL\_PTR in this case.

Out: Number of entries written to output entryListPtr (Number of all entries in the cache if input value is 0).

E\_NOT\_OK: physical address cache could not be read

(i.e. no IPv6 instance active on this controller)

output entryListPtr.

Std\_ReturnType E\_OK: physical address cache could be read.

will copy all or numberOfElements into the output list. If input value of

**8.3.3.16 TcpIp\_GetNdpCacheEntries**

*Service name:* TcpIp\_GetNdpCacheEntries

)

[SWS\_TCPIP\_00273]⌈ If the numberOfElements is greater zero,

*Available via:* TcpIp.h

⌋ ()

E\_OK.⌋ ()

**[SWS\_TCPIP\_91001]** ⌈

*Service ID[hex]:* 0x1c

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* TcpIp.h

numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. EntryListPtr may be NULL\_PTR in this case.

71 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

72 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

[SWS\_TCPIP\_00274]⌈ TcpIp\_GetNdpCacheEntries() shall only consider entryListPtr set to NULL\_PTR as valid if numberOfElements is set to zero.⌋ ()

numberOfElements set to zero, TcpIp shall set the parameter numberOfElements to the number of valid entries in the physical address cache related to ctrlIdx, leave the

TcpIp\_GetNdpCacheEntries() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by entryListPtr, set the parameter numberOfElements to the number of copied elements and return

TcpIp\_MeasurementIdxType MeasurementIdx,

MeasurementIdx Data index of measurement data

MeasurementResetNeeded Flag to trigger a reset of the measurement data

all MeasurementIdx's at once is not supported. TCPIP\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for

measurement data

E\_NOT\_OK: failed

[SWS\_TCPIP\_00275]⌈ If TcpIp\_GetNdpCacheEntries() is called with

buffer provided by entryListPtr unchanged and return E\_OK.⌋ ()

**8.3.3.17 TcpIp\_GetAndResetMeasurementData**

*Service name:* TcpIp\_GetAndResetMeasurementData

)

None

E\_OK.⌋ ()

**[SWS\_TCPIP\_91006]** ⌈

*Service ID[hex]:* 0x45

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* TcpIp.h

[SWS\_TCPIP\_00276]⌈ If the numberOfElements is greater zero,

*Syntax:* Std\_ReturnType TcpIp\_GetAndResetMeasurementData(

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

*Parameters (out):* MeasurementDataPtr Reference to data buffer, where to copy

*Description:* Allows to read and reset detailed measurement data for diagnostic purposes. Get

[SWS\_TCPIP\_00284] ⌈ The function TcpIp\_GetAndResetMeasurementData shall be

TcpIp\_GetAndResetMeasurementData () shall check that the service TcpIp\_Init () was previously called. If the check fails, TcpIp\_GetAndResetMeasurementData ()

*Return value:* Std\_ReturnType E\_OK: successful

MeasurementDataPtr in this case.

pre compile time configurable On/Off by the configuration parameter:

[SWS\_TCPIP\_00285] ⌈ If development error detection is enabled:

shall raise the development error TCPIP\_E\_UNINIT.⌋ (SRS\_Eth\_00129)

TcpIpGetAndResetMeasurementDataApi.⌋ (SRS\_Eth\_00129)

73 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

const TcpIp\_SockAddrType\* RemoteAddrPtr,

TcpIp\_SocketIdType SocketId,

const uint8\* DataPtr,

[SWS\_TCPIP\_00295] ⌈ TcpIp\_GetAndResetMeasurementData () shall accept

[SWS\_TCPIP\_00286] ⌈ TcpIp\_GetAndResetMeasurementData ()shall return measurement data for selected measurement index.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00287] ⌈ For measurement index TCPIP\_MEAS\_DROP\_TCP TcpIp\_GetAndResetMeasurementData () shall return the number of all TCP datagrams which cannot be mapped to a valid local IP/Port.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00288] ⌈ For measurement index TCPIP\_MEAS\_DROP\_UDP TcpIp\_GetAndResetMeasurementData () shall return the number of all UDP datagrams which cannot be mapped to a valid local IP/Port.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00289] ⌈ For measurement index TCPIP\_MEAS\_DROP\_IPV4

[SWS\_TCPIP\_00290] ⌈ For measurement index TCPIP\_MEAS\_DROP\_IPV6

[SWS\_TCPIP\_00291] ⌈ TcpIp\_GetAndResetMeasurementData () shall return

shall be applied after measurement data has been read.⌋ (SRS\_Eth\_00129)

existing measurement data to 0, if MeasurementResetNeeded is true and measurement index is set to TCPIP\_MEAS\_ALL.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00293] ⌈ TcpIp\_GetAndResetMeasurementData () shall reset all

[SWS\_TCPIP\_00294] ⌈ All measurement data which counts data shall not overrun.

datagrams, caused by invalid IP address.⌋ (SRS\_Eth\_00129)

datagrams, caused by invalid IP address.⌋ (SRS\_Eth\_00129)

E\_NOT\_OK if the requested measurement index is not supported.⌋

TcpIp\_GetAndResetMeasurementData () shall return the number of all dropped IPv4

TcpIp\_GetAndResetMeasurementData () shall return the number of all dropped IPv6

[SWS\_TCPIP\_00292] ⌈ TcpIp\_GetAndResetMeasurementData () shall additionally reset the measurement data to 0 if the MeasurementResetNeeded is true. The reset

be copied.⌋ (SRS\_Eth\_00129)

(SRS\_Eth\_00129)

⌋ (SRS\_Eth\_00129)

<span id="page-72-0"></span>**8.3.4 Transmission**

**[SWS\_TCPIP\_00025]** ⌈

**8.3.4.1 TcpIp\_UdpTransmit**

*Service name:* TcpIp\_UdpTransmit

*Syntax:* Std\_ReturnType TcpIp\_UdpTransmit(

MeasurementDataPtr set to NULL\_PTR. In this case the measurement data shall not

74 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

uint16 TotalLength

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId.

transmission.

*Description:* This service transmits data via UDP to a remote node. The transmission of the

[SWS\_TCPIP\_00120]⌈ The service TcpIp\_UdpTransmit() shall immediately transmit TotalLength data bytes via UDP and the socket specified by SocketId to a remote socket specified by RemoteAddrPtr according to the sequence diagram

[SWS\_TCPIP\_00121]⌈ DataPtr shall either point to a linear buffer of TotalLength bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service TcpIp\_UdpTransmit() shall either use all data from the linear buffer if DataPtr is not a NULL\_PTR, or retrieve TotalLength data bytes from the upper layer by calling Up\_CopyTxData() one or multiple times in the context of this service

[SWS\_TCPIP\_00122]⌈ The service TcpIp\_UdpTransmit() shall select the local IP address and port for transmission if the socket specified by SocketId has not been

bound to a local resource via a previous call to TcpIp\_Bind().⌋ ()

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource.

const uint8\* DataPtr, uint32 AvailableLength, boolean ForceRetrieve

*Syntax:* Std\_ReturnType TcpIp\_TcpTransmit(

data to be transmitted.

SocketId Socket identifier of the related local socket resource.

RemoteAddrPtr IP address and port of the remote host to transmit to. TotalLength indicates the payload size of the UDP datagram.

Std\_ReturnType E\_OK: UDP message has been forwarded to EthIf for

permanent error, e.g. message is too long.

data is immediately performed with this function call by forwarding it to EthIf.

DataPtr Pointer to a linear buffer of TotalLength bytes containing the

upper layer via callback <Up>\_CopyTxData().

In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data from

E\_NOT\_OK: UDP message could not be sent because of a

)

None

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Available via:* TcpIp.h

specified in section [9.5.](#page-94-0)⌋ ()

**8.3.4.2 TcpIp\_TcpTransmit**

*Service name:* TcpIp\_TcpTransmit

)

*Sync/Async:* Asynchronous

**[SWS\_TCPIP\_00050]** ⌈

*Service ID[hex]:* 0x13

*Parameters (in):*

*Parameters (inout):*

*Return value:*

otherwise.⌋ ()

⌋ ()

*Sync/Async:* Synchronous

DataPtr Pointer to a linear buffer of AvailableLength bytes containing the

upper layer via callback <Up>\_CopyTxData().

retrieved from the upper layer via one or multiple

ForceRetrieve This parameter is only valid if DataPtr is a NULL\_PTR.

In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data from

Indicates how the TCP/IP stack retrieves data from upper layer if

TRUE: the whole data indicated by availableLength shall be

<Up>\_CopyTxData() calls within the context of this transmit

FALSE: The TCP/IP stack may retrieve up to availableLength data from the upper layer. It is allowed to retrieve less than availableLength bytes. Note: Not retrieved data will be provided by upper layer with the next call to TcpIp\_TcpTransmit (along with

E\_NOT\_OK: The request has not been accepted, e.g. due to a

lack of buffer space or the socket is not connected.

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive

data to be transmitted.

AvailableLength Available data for transmission in bytes.

DataPtr is a NULL\_PTR.

new data if available).

Std\_ReturnType E\_OK: The request has been accepted

*Description:* This service requests transmission of data via TCP to a remote node. The

window) and configuration parameter (e.g. Nagle algorithm) .

[SWS\_TCPIP\_00123]⌈ The service TcpIp\_TcpTransmit() shall transmit data via TCP and the socket specified by SocketId to the connected remote socket according

AvailableLength bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service TcpIp\_TcpTransmit() shall either use all data from the linear buffer if DataPtr is not a NULL\_PTR, or retrieve up to AvailableLength data bytes from the upper layer by calling Up\_CopyTxData() one or multiple times in the

[SWS\_TCPIP\_00125]⌈ The service TcpIp\_TcpTransmit() shall retrieve exactly AvailableLength bytes from the upper layer if the parameter DataPtr is a NULL\_PTR and ForceRetrieve is TRUE. (If DataPtr is a NULL\_PTR and ForceRetrieve is FALSE,

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive

transmission of the data is decoupled.

[SWS\_TCPIP\_00124]⌈ DataPtr shall either point to a linear buffer of

to the sequence diagram specified in section [9.4.](#page-92-0)⌋ ()

function.

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

*Available via:* TcpIp.h

context of this service otherwise.⌋ ()

**8.4 Call-back notifications**

TcpIp may retrieve less data then available).⌋ ()

<span id="page-74-0"></span>window) and configuration parameter (e.g. Nagle algorithm).

This is a list of functions provided for other modules.

None

75 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

76 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* Schedules the TCP/IP stack. (Entry point for scheduling)

<span id="page-75-0"></span>**8.4.1 TcpIp\_RxIndication**

*Service name:* TcpIp\_RxIndication

)

None

frame.

*Syntax:* void TcpIp\_RxIndication(

uint8 CtrlIdx,

uint16 LenByte

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr,

CtrlIdx Index of the EthIf controller.

LenByte Length of received data.

FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

header is not provided).

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

<span id="page-75-3"></span>For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral.*

order) of received Ethernet frame

*Description:* By this API service the TCP/IP stack gets an indication and the data of a received

PhysAddrPtr pointer to Physical source address (MAC address in network byte

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

**[SWS\_TCPIP\_00029]** ⌈

*Service ID[hex]:* 0x14

*Parameters (out):* None *Return value:* None

*Available via:* TcpIp.h

**8.5 Scheduled functions**

**8.5.1 Terms and definitions**

**8.5.2 TcpIp\_MainFunction**

*Service name:* TcpIp\_MainFunction

)

*Available via:* SchM\_TcpIp.h

*Syntax:* void TcpIp\_MainFunction( void

**[SWS\_TCPIP\_00026]** ⌈

*Service ID[hex]:* 0x15

*Parameters (in):*

*Parameters (inout):*

<span id="page-75-1"></span>⌋ ()

<span id="page-75-2"></span>reentrant.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value.

configured then this callout shall be called.

77 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

Csm\_KeyExchangeCalcPubVal Csm.h Calculates the public value of the current user for the key

<span id="page-76-0"></span>⌋ ()

the module.

<span id="page-76-2"></span>⌋ ()

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_TCPIP\_00027]** ⌈

**8.6.2 Optional Interfaces**

**[SWS\_TCPIP\_00028]** ⌈

*API function Header* 

*File*

of the module.

<span id="page-76-1"></span>In this chapter all interfaces required from other modules are listed.

*API function Header File Description*

This chapter defines all interfaces which are required to fulfill the core functionality of

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has been

indexed controller

Ethernet controller.

TcpIp state (e.g. online, offline).

plaintext in the memory location pointed by the result pointer.

memory location pointed by the result pointer.

crypto driver. The keyElementSourceOffset and

target key is also specified with this function.

keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset into the

EthIf\_GetPhysAddr EthIf.h Obtains the physical source address used by the

EthIf\_ProvideTxBuffer EthIf.h Provides access to a transmit buffer of the specified

EthIf\_SetPhysAddr EthIf.h Sets the physical source address used by the indexed controller. EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit buffer EthSM\_TcpIpModeIndication EthSM\_TcpIp.h This service is called by the TcpIp to report the actual

This chapter defines all interfaces which are required to fulfill an optional functionality

Csm\_Decrypt Csm.h Decrypts the given encrypted data and store the decrypted

*Description*

Csm\_Encrypt Csm.h Encrypts the given data and store the ciphertext in the

Csm\_Hash Csm.h Uses the given data to perform the hash calculation and stores the hash. Csm\_KeyElementCopy Csm.h This function shall copy a key elements from one key to a target key.

Csm\_KeyElementCopyPartial Csm.h Copies a key element to another key element in the same

exchange and stores the public key in the memory location

the key material of the key identified by the keyId and the partner public key. The shared secret key is stored as a key

the MAC in the memory location pointed to by the MAC

stores the signature in the memory location pointed by the

controller filter. If the Ethernet Controller is not capable to do

management module to temporarily store the certificate.

with KeyM\_SetCertificate() against already stored and provided certificates stored with other certificate IDs.

It is a pre-requisite that the certificate that shall be checked has already been written with KeyM\_SetCertificate() and that the root certificate is either in the list or is already assigned to

pointed by the public value pointer.

location pointed by the result pointer.

the filtering, the software has to do this.

generated with the given data.

Csm\_KeyExchangeCalcSecret Csm.h Calculates the shared secret key for the key exchange with

pointer.

element in the same key. Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation and stores

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is generated with the given data. Csm\_RandomGenerate Csm.h Generate a random number and stores it in the memory

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature calculation and

result pointer. Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature is

EthIf\_UpdatePhysAddrFilter EthIf.h Update the physical source address to/from the indexed

KeyM\_SetCertificate KeyM.h This function provides the certificate data to the key

certificates.

KeyM\_VerifyCertificate KeyM.h This function verifies a certificate that was previously provided

KeyM\_VerifyCertificateChain KeyM.h This function performs a certificate verification against a list of

In this chapter all interfaces are listed where the target function could be configured.

The ServiceID of the functions defined in this chapter are specified at the upper layer

The target function is usually a call-back function. The names of these kind of

one of the other certificates.

Det\_ReportError Det.h Service to report development errors.

KeyM\_GetCertificate KeyM.h This function provides the certificate data

<span id="page-77-0"></span>⌋ ()

**8.6.3 Configurable interfaces**

module implementing the functions.

**8.6.3.1 TcpIp\_<Up>GetSocket**

**[SWS\_TCPIP\_00018]** ⌈

interfaces is not fixed because they are configurable.

*Service name:* TcpIp\_<Up><Up\_TlsServerGetPskIdentity>

78 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Syntax:* Std\_ReturnType TcpIp\_<Up><Up\_TlsServerGetPskIdentity>(

TcpIp\_DomainType Domain, TcpIp\_ProtocolType Protocol, TcpIp\_SocketIdType\* SocketIdPtr

79 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* This API is called by TcpIp in case of a change in the ARP/NDP table related to

)

*Parameters (in):* Domain IP address family.

None

Protocol Socket protocol as sub-family of parameter type.

which requires a SocketId.

*Description:* By this API service the TCP/IP stack is requested to allocate a new socket.

[SWS\_TCPIP\_00128]⌈ If development error detection is enabled, the service TcpIp\_<Up>GetSocket() shall check the parameter Domain for being valid and

[SWS\_TCPIP\_00222]⌈ For each configured TcpIpSocketOwner TcpIp shall provide a separate TcpIp\_<Up>GetSocket API by replacing the tag <Up> with the short name of the TcpIpSocketOwner container. Sockets allocated by a dedicated TcpIp\_<Up>GetSocket API shall be assigned exclusively to the respective upper

const TcpIp\_SockAddrType\* IpAddrPtr,

CtrlIdx EthIf controller index of the related ARP/NDP table.

has been removed (FALSE)

IpAddrPtr specifies the IP address of the changed ARP/NDP table entry PhysAddrPtr specifies the physical address of the changed ARP/NDP table entry valid specifies if the ARP/NDP table entry is added or changed (TRUE) or

const uint8\* PhysAddrPtr,

raise the development error TCPIP\_E\_AFNOSUPPORT if it is invalid.⌋ ()

Std\_ReturnType Result of operation

SocketIdPtr Pointer to socket identifier representing the requested socket.

Note: Each accepted incoming TCP connection also allocates a socket resource.

E\_OK The request has been accepted

This socket identifier must be provided for all further API calls

E\_NOT\_OK The request has not been accepted: no free socket

Note: SocketIdPtr is only valid if return value is E\_OK.

*Service ID[hex]:* 0x03

*Parameters (inout):*

*Parameters (out):*

*Available via:* TcpIp.h

layer.⌋ (*SRS\_Eth\_00103*)

**[SWS\_TCPIP\_00143]** ⌈

**8.6.3.2 <Up\_PhysAddrTableChg>**

)

None

*Available via:* TcpIp\_Externals.h

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Service name:* <Up\_PhysAddrTableChg>

*Syntax:* void <Up\_PhysAddrTableChg>(

uint8 CtrlIdx,

boolean valid

the controller specified by CtrlIdx.

⌋ (SRS\_Eth\_00103)

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

80 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

⌋ ()

81 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

*Available via:* configurable

*Service name:* <Up\_TcpIpEvent>

)

None

values in Event.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (out):* None *Return value:* None

*Syntax:* void <Up\_TcpIpEvent>(

**8.6.3.3.2 <Up\_TcpIpEvent> [SWS\_TCPIP\_00224]** ⌈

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

82 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description:* This service gets called if the stack put a socket into the listen mode before (as

*Available via:* configurable

**8.6.3.3.3 <Up\_TxConfirmation>**

*Sync/Async:* Synchronous

*Available via:* configurable

*Service name:* <Up\_TcpAccepted>

)

None

**8.6.3.3.4 <Up\_TcpAccepted> [SWS\_TCPIP\_00226]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (out):* None

⌋ (SRS\_Eth\_00103)

*Available via:* configurable

*Parameters (inout):*

*Return value:*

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

⌋ (SRS\_Eth\_00103)

*Parameters (inout):*

**[SWS\_TCPIP\_00225]** ⌈

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00103)

83 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_LocalAddrIdType IpAddrId,

**8.6.3.3.5 <Up\_TcpConnected>**

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* <Up\_TcpConnected>

)

None

In detail:

*Available via:* configurable

*Service name:* <Up\_CopyTxData>

)

None

*Sync/Async:* Synchronous

*Available via:* configurable

**8.6.3.3.7 <Up\_LocalIpAddrAssignmentChg>**

*Service name:* <Up\_LocalIpAddrAssignmentChg>

*Syntax:* void <Up\_LocalIpAddrAssignmentChg>(

⌋ (SRS\_Eth\_00103)

**[SWS\_TCPIP\_00229]** ⌈

*Parameters (inout):*

*Return value:*

**8.6.3.3.6 <Up\_CopyTxData> [SWS\_TCPIP\_00228]** ⌈

TcpIp\_TcpConnect() call.

*Syntax:* BufReq\_ReturnType <Up\_CopyTxData>(

uint8\* BufPtr, uint16 BufLength

*Syntax:* void <Up\_TcpConnected>(

TcpIp\_SocketIdType SocketId

*Parameters (in):* SocketId Socket identifier of the related local socket resource.

*Description:* This service gets called if the stack initiated a TCP connection

TcpIp\_SocketIdType SocketId,

*Reentrancy:* Reentrant for different SocketIds. Non reentrant for the same SocketId. *Parameters (in):* SocketId Socket identifier of the related local socket resource. BufLength Length of provided data buffer.

request) *Description:* This service requests to copy data for transmission to the buffer indicated.

may happen in the context of TcpIp\_Transmit().

*Parameters (out):* BufPtr Pointer to buffer for transmission data.

before (as client) and the peer (the server) acknowledged the connection set up.

The TCP/IP stack calls this function after a socket was requested to connect with

The parameter value of SocketId equals the SocketId value of the preceeding

BufReq\_ReturnTypeBUFREQ\_OK: Data has been copied to the transmit buffer

This call is triggered by TcpIp\_Transmit(). Note: The call to <Up>\_CopyTxData()

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed. (No further action for TcpIp required. Later the upper layer might either close the socket or retry the transmit

completely as requested.

TcpIp\_TcpConnect() and a TCP connection is confirmed by the peer.

**[SWS\_TCPIP\_00227]** ⌈

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00103)

*Parameters (inout):*

84 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_IpAddrStateType State

State state of IP address assignment

IpAddrId IP address Identifier, representing an IP address specified in the TcpIp module configuraiton (e.g. static IPv4 address on EthIf controller 0).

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

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00103)

**[SWS\_TCPIP\_00270]** ⌈

*Available via:* configurable

**8.6.3.4 < Up\_IcmpMsgHandler>**

*Service name:* <Up\_IcmpMsgHandler>

)

None

stack. *Available via:* TcpIp\_Externals.h

**8.6.3.5 <Up\_DADAddressConflict>**

*Service name:* <Up\_DADAddressConflict>

*Syntax:* void <Up\_DADAddressConflict>(

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

**[SWS\_TCPIP\_91005]** ⌈

*Syntax:* void <Up\_IcmpMsgHandler>(

uint8 Ttl, uint8 Type, uint8 Code,

uint16 DataLength, uint8\* DataPtr

DataLength length of ICMP message

*Parameters (inout):*

85 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*TcpIpTlsConnectionGetTimeFunc* is defined the TLS\_CLIENT shall call the

TcpIp\_LocalAddrIdType IpAddrId, const TcpIp\_SockAddrType\* IpAddrPtr,

const uint8\* LocalPhysAddrPtr, const uint8\* RemotePhysAddrPtr

IpAddrId IP address Identifier, representing an IP address specified in

IpAddrPtr Pointer to a struct where the conflicted IP address is stored. LocalPhysAddrPtr Pointer to the memory where the local physical address

RemotePhysAddrPtrPointer to the memory where the remote physical address

(MAC address) related to the specified IP address is stored in

(MAC address) related to the specified IP address is stored in

E\_NOT\_OK: Time stamp can currently not be provided. Data in

the TcpIp module configuration.

network byte order.

network byte order.

*Description:* This API is called by TcpIp in case the Duplicate Address Detection (DAD) is

[SWS\_TCPIP\_00283]⌈ If the optional TcpIpDuplicateAddressDetectionConfig is defined and a duplicate IP address was found by the Duplicate Address Detection

enabled and detecting a duplicate IP Address.

(DAD) algorithm, the TcpIp shall call the callout function specified by TcpIpDuplicateAddressDetectionCalloutName.⌋ (SRS\_Eth\_00091,

*Syntax:* Std\_ReturnType <Up\_TlsGetCurrentTime>(

uint32\* CurrentTimeUtc

assembling the client hello message.

[SWS\_TCPIP\_00330] **DRAFT** ⌈ If the optional parameter

*Parameters (out):* CurrentTimeUtc Pointer to uint32 to provide the GMT Unix time value.

Std\_ReturnType E\_OK: Time stamp successfully provided.

CurrentTimeUtc not valid. *Description:* This function queries the current time. This information will be requested when

)

None

*Return value:* void --

*Available via:* TcpIp\_Externals.h

**8.6.3.6 <Up\_TlsGetCurrentTimeStamp>**

*Service name:* <Up\_TlsGetCurrentTime>

None

*Available via:* TcpIp\_Externals.h

)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Service ID[hex]:* 0x1e

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Parameters (out):* None

SRS\_BSW\_00452)

*Parameters (inout):*

*Return value:*

⌋ ()

**[SWS\_TCPIP\_91012]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

86 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_TlsConnectionIdType TlsConnectionId,

configured function to query the current time. The value 0 indicates that no time is

available. The value 0 is also transmitted if the function returns E\_NOT\_OK.

*Syntax:* Std\_ReturnType <Up\_TlsServerGetPskIdentityHint>( TcpIp\_SocketIdType SocketId,

uint8\* IdentityHintPtr

uint16\* IdentityHintLengthPtr,

*Parameters (in):* SocketId Socket identifier of the related local socket resource. TlsConnectionId Provides the TLS connection identifier.

*Parameters (out):* IdentityHintPtr Ptr to buffer that is used to store the IdentityHint information.

*Description:* Queries the Identity hint for a pre-shared key ciphersuite. This information is

[SWS\_TCPIP\_00333] **DRAFT** ⌈ If the TLS\_SERVER selects a PSK ciphersuite from the offered ciphersuite list and *TcpIpTlsPresharedKeyIdentityHint* is not defined but *TcpIpTlsPskGetKeyIdentyHintFunc* is defined, then this function shall be called when

the TLS\_SERVER assembles the ServerKeyExchange message (according to

RFC4279, Sect. 2) during the handshake to query the psk\_identity\_hint.

*Syntax:* Std\_ReturnType <Up\_TlsClientGetPskIdentity>(

TcpIp\_SocketIdType SocketId,

uint16 PskIdentityHintLength,

TcpIp\_TlsConnectionIdType TlsConnectionId,

IdentityHintLengthPtr In: Provides the number of bytes available where identityHintPtr links to.

overwritten in identityHintPtr.

transmitted by the TLS Server to provide its identification to the TLS client.

pointer is invalid and shall not be used.

Std\_ReturnType E\_OK: IdentityHint successfully provided

Out: Provides the number of bytes that has been

E\_NOT\_OK: IdentityHint could not be provided. Data in the

[SWS\_TCPIP\_00332] **DRAFT** ⌈ The function <Up\_TlsGetCurrentTime>() shall provide the current UTC time. It is used to assemble the ClientHello handshake message. The time is provided in big endian format and follows either the GMT Unix time format or can be 0 (See IETF RFC 5246, section 7.4.1.2, gmt\_unix\_time for

⌋ ()

details). ⌋ ()

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ (SRS\_Eth\_00137)

**[SWS\_TCPIP\_91014]** ⌈

**[SWS\_TCPIP\_91013]** ⌈

**8.6.3.7 <Up\_TlsServerGetPskIdentityHint>**

)

*Available via:* TcpIp\_Externals.h

**8.6.3.8 <Up\_TlsClientGetPskIdentity >**

*Service name:* <Up\_TlsClientGetPskIdentity>

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* <Up\_TlsServerGetPskIdentityHint>

Out: Provides the actual number of bytes that has

E\_NOT\_OK: Pre-Shared key could not be

been written to PskKeyIdentityPtr.

selected. Key selection failed.

87 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_TlsConnectionIdType TlsConnectionId,

const uint8\* PskIdentityHintPtr, uint16\* PskKeyIdentityLengthPtr,

SocketId Socket identifier of the related local socket resource. TlsConnectionId Provides the TLS connection identifier. PskIdentityHintLength Provides the number of bytes available in identityHintPtr. PskIdentityHintPtr Pointer to the identity hint information from the

server.

CsmKeyId Provides the identifier of a CSM key.

*Description:* This function is called on the TLS client side. It provides the key identification

[SWS\_TCPIP\_00334] **DRAFT** ⌈ If the TLS\_CLIENT receives a selected PSK

ciphersuite and *TcpIpTlsPresharedKeyIdentityHint* or *TcpIpTlsPresharedKeyIdentity*

*TcpIpTlsPskGetClientKeyIdentityFunc* is defined, then this function shall be called when the TLS\_CLIENT assembles the ClientKeyExchange message (according to RFC4279, Sect. 2). The function provides the pre-shared key and the psk\_identity

PskKeyIdentityLengthPtr In: Provides the number of bytes available in PskKeyIdentityPtr.

PskKeyIdentityPtr Buffer that is used to store the pre-shared key identification.

Std\_ReturnType E\_OK: Pre-Shared key selected properly. All output values are valid.

based on the identity hint provided by the TLS server. The TLS client selects the

pre-shared key and returns the key identification name and the CSM key

uint8\* PskKeyIdentityPtr,

uint32\* CsmKeyId

)

reference.

or *TcpIpTlsPresharedKeyCsmKeyRef* is not defined but

which is provided in the ClientKeyExchange message.

*Syntax:* Std\_ReturnType <Up\_TlsServerGetPskIdentity>(

uint32\* CsmKeyId

TcpIp\_SocketIdType SocketId,

uint16 PskKeyIdentityLength, const uint8\* PskKeyIdentityPtr,

*Available via:* TcpIp\_Externals.h

**8.6.3.9 <Up\_TlsServerGetPskIdentity>**

)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* <Up\_TlsServerGetPskIdentity>

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

⌋ (SRS\_Eth\_00137)

**[SWS\_TCPIP\_91015]** ⌈

*Return value:*

⌋ ()

SocketId Socket identifier of the related local socket resource.

identification information.

reference provided properly.

to the key identification that was selected by the TLS client. The TLS server must provide a CsmKey reference to a key that matches this key identification name.

E\_NOT\_OK: Key identification or PSK key could not

Std\_ReturnType E\_OK: PSK key was identified and CsmKey

be identified.

*Description:* This callback is used for the TLS server to provide the CSM key name according

*TcpIpTlsPresharedKeyIdentity* or *TcpIpTlsPresharedKeyCsmKeyRef* is not defined but *TcpIpTlsPskGetServerKeyIdentityFunc* is defined, then this function shall be called when the TLS\_CLIENT assembles the ClientKeyExchange message

(according to RFC4279, Sect. 2). The function provides the pre-shared key and the

TlsConnectionId Provides the TLS connection identifier. PskKeyIdentityLength Provides the number of bytes available in PskKeyIdentityPtr. PskKeyIdentityPtr Pointer to a buffer that provides the PSK key

*Parameters (out):* CsmKeyId Provides the identifier of a CSM key.

[SWS\_TCPIP\_00335] **DRAFT** ⌈ If the TLS\_SERVER receives the

psk\_identity which is provided in the ClientKeyExchange message.

ClientKeyExchange message during the handshake and

88 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Parameters (in):*

None

*Available via:* TcpIp\_Externals.h

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ (SRS\_Eth\_00137)

89 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-88-0"></span>**9 Sequence diagrams**

*Note*: The following sequence charts showcase SoAd as upper layer of TcpIp. They shall be understood as example for any other configurable upper layer module.

> «module» :EthIf

> > EthIf\_MainFunctionRx()

90 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIp\_MainFunction()

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16,

TcpIp\_MainFunction()

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

const uint8\*)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

uint16\*\*)

uint8\*\*\*, uint16\*\*)

const uint8\*)

<span id="page-89-0"></span>**9.1 TCP Connection Setup – Client**

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_TcpConnect(Std\_ReturnType, TcpIp\_SocketIdType, const TcpIp\_SockAddrType\*)

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_SoHandleType\*\*)

TcpIp\_LocalAddrIdType, uint16\*\*)

«module» :SoAd

opt

opt TCP socket

loop each socket connection configured as 'client' connection

«module» :TcpIp

Allocate/Initialize socket resource

Send SYN frame

Receive SYN ACK frame

Send ACK frame to finish 3-way handshake

SoAd\_TcpConnected(TcpIp\_SocketIdType)

> «module» :EthIf

Connection attempt from remote host.

EthIf\_MainFunctionRx()

EthIf\_MainFunctionRx()

91 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-90-0"></span>**9.2 TCP Connection Setup – Server**

«module» :SoAd

opt TCP socket

opt TCP socket

loop each socket connection configured as 'listen' connection

«module» :TcpIp

Allocate/Initialize socket resource

Receive SYN frame

TcpIp\_TcpListen(Std\_ReturnType, TcpIp\_SocketIdType, uint16)

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SocketIdType\*\*)

Send SYN ACK frame

Receive ACK frame which finishes 3-way TCP handshake

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

uint8\*\*\*, uint16\*\*)

uint16, const uint8\*)

TcpIp\_MainFunction()

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

const uint8\*, uint16)

const uint8\*, uint16)

SoAd\_TcpAccepted(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_SocketIdType, TcpIp\_SockAddrType\*)

> «module» :EthIf

> > EthIf\_MainFunctionRx()

92 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

«module» :TcpIp

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

IP, UDP/TCP processing TCP: Decrease receive window

const uint8\*, uint16)

TCP: Increase receive window

uint16\*\*)

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

uint16, const uint8\*)

TcpIp\_MainFunction()

Acknowledge received data for one or several received segments.

and decouple TcpIp\_RxIndication() from SoAd\_RxIndication().

Note: Even it is not shown in the sequence diagram of section [9.3,](#page-91-0) TcpIp may decouple the data reception if required. E.g. for reassembling of incoming IP

datagrams that are fragmented, TcpIp shall copy the received data to a TcpIp buffer

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType, uint8\*, uint16)

SoAd\_MainFunction()

<span id="page-91-0"></span>**9.3 Reception**

«module» :SoAd

find related PduId and UL for received datagram/segment and process frame

opt TCP socket

93 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-92-0"></span>**9.4 Transmission TCP**

> «module» :EthIf

> > Write VLAN tag (if any)

TCP ACK received

Transmit frame

94 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

Release TcpIp buffer

SoAd\_TxConfirmation(TcpIp\_SocketIdType, uint16)

«module» :TcpIp

Acquire TcpIp Buffer

Copy data from DataPtr into TcpIp buffer

Enqueue TCP segment

Copy data from TcpIp buffer to Eth buffer

uint16\*\*)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

TcpIp\_MainFunction()

uint16, const uint8\*)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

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

> > Write VLAN tag (if any)

> > Write VLAN tag (if any)

Transmit frame

Transmit frame

95 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

uint16, const uint8\*)

uint16\*\*)

uint16\*\*)

uint16, const uint8\*)

«module» :TcpIp

ARP lookup for remote address

opt TcpIpArpPacketQueueEnabled/TcpIpNdpPacketQueueEnabled set to TRUE

Store frame for later transmission after destination address resolution is

Copy data from DataPtr to Eth buffer

Send ARP request for destination address.

completed

SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

TcpIp\_UdpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*, const TcpIp\_SockAddrType\*, uint16)

<span id="page-94-0"></span>**9.5 Transmission UDP**

«module» :SoAd

alt ARP/NDP cache [miss (entry does not exist)]

[hit (entry exists)]

alt data provision

Write PDU header into Eth buffer

[direct data provision (DataPtr != NULL)]

[indirect data provision (DataPtr == NULL)]

opt PDU header enabled AND begin of I-PDU

Copy data from UL/SoAd buffer to Eth buffer

> «module» :Csm

«module» :KeyM

<<MAC generation>>()

<<key exchange step 1>>()

KeyM\_GetCertificate(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertDataType\*\*): int

<<distribute master key to CSM jobs>>()

<<MAC verification>>()

<<MAC generation>>()

<<key exchange step 2>>()

<<authentication>>()

96 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-95-0"></span>**9.6 Connection setup for a TLS server**

«module» TLS

Server hello

Finished

TcpIp

Initialize TLS connection for a socket

<<received data to TLS>>()

<<open TLS connection>>()

<<received data to TLS>>()

<<received data to TLS>>()

<<TCP send request>>()

<<TCP send request>>()

«module» TCP

Client hello

Key exchange

Finished

> «module» :EthIf

Receive SYN

Send SYN ACK

Receive ACK

TcpIp

TLS connection assignment to socket

opt Port configuration for TLS connection

Check port assignment for TLS connection if not yet already assigned to TLS and assign TLS connection if port matches.

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const uint8\*, uint16)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const uint8\*, uint16)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16, const uint8\*)

Socket assigned to TLS connection

<<received data to TLS>>()

«module» TCP: TcpIp

Check TLS channel list. Search for IpAddress.

«module» TLS

97 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-96-0"></span>**9.7 TLS connection assignment to socket**

TcpIp\_ChangeParameter(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_ParamIdType, const uint8\*)

TcpIp\_TcpListen(Std\_ReturnType, TcpIp\_SocketIdType, uint16)

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SoAdGetSocket()

«module» :SoAd

opt SoAd assigns TLS connection

TcpIpGeneral: EcucParamConfContainerDef

TcpIpConfig: EcucParamConfContainerDef

98 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpGeneral 1 This container is a subcontainer of TcpIp and specifies the

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

TcpIpConfig 1 This container contains the configuration parameters and sub

containers of the AUTOSAR TcpIp module.

general configuration parameters of the TCP/IP stack.

<span id="page-97-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

TcpIp: EcucModuleDef

*SWS Item* **ECUC\_TcpIp\_00001 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name TcpIp*

*Post-Build Variant Support* true

*Included Containers* 

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-97-3"></span>**10.2.1 TcpIp**

comprehension.

*SWS\_BSWGeneral.*

TcpIp.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

+container

+container

containers. In order to support the specification Chapter 10.1 describes

<span id="page-97-1"></span>Chapter 10.3 specifies published information of the module TcpIp.

<span id="page-97-2"></span>**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-17-0) and Chapter [8.](#page-45-0)

*Module Description* Configuration of the TcpIp (TCP/IP stack) module.

99 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

100 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpDhcpServerEnabled: EcucBooleanParamDef

TcpIpVersionInfoApi: EcucBooleanParamDef defaultValue = false

EcucEnumerationLiteralDef

+literal

SC3: EcucEnumerationLiteralDef

TcpIpUdpEnabled: EcucBooleanParamDef

TcpIpTcpEnabled: EcucBooleanParamDef

min = 0 max = 4294967295

+parameter

+parameter

TcpIpBufferMemory: EcucIntegerParamDef

TcpIpArpEnabled: EcucBooleanParamDef

TcpIpAutoIpEnabled: EcucBooleanParamDef

TcpIpLocalAddrIpv4EntriesMax: EcucIntegerParamDef

TcpIpLocalAddrIpv6EntriesMax: EcucIntegerParamDef

TcpIpIpV6PathMtuDiscoveryEnabled: EcucBooleanParamDef

TcpIpNdpPrefixAndRouterDiscoveryEnabled: EcucBooleanParamDef

TcpIpNdpAddressResolutionUnrechabilityDetectionEnabled: EcucBooleanParamDef

+parameter

+parameter

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255

TcpIpIpV4Enabled: EcucBooleanParamDef

TcpIpIcmpEnabled: EcucBooleanParamDef

TcpIpDhcpClientEnabled: EcucBooleanParamDef

TcpIpPathMtuDiscoveryEnabled: EcucBooleanParamDef

> TcpIpIpV6Enabled: EcucBooleanParamDef

TcpIpDhcpV6ClientEnabled: EcucBooleanParamDef

SC2: EcucEnumerationLiteralDef

+parameter

+parameter

+parameter

TcpIpGeneral: EcucParamConfContainerDef

TcpIpDevErrorDetect: EcucBooleanParamDef defaultValue = false

> min = 0 max = INF

min = 0 max = 65535

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

TcpIpMainFunctionPeriod: EcucFloatParamDef

TcpIpTcpSocketMax: EcucIntegerParamDef

TcpIpUdpSocketMax: EcucIntegerParamDef

TcpIpScalabilityClass:

TcpIpIpV4General: EcucParamConfContainerDef

TcpIpIpV6General: EcucParamConfContainerDef

TcpIpResetIpAssignmentApi: EcucBooleanParamDef

+parameter

+parameter

+subContainer

TcpIpGetAndResetMeasurementDataApi: EcucBooleanParamDef

EcucEnumerationParamDef SC1:

+literal

+parameter

+parameter

+literal

+parameter

+parameter

+parameter

101 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-100-0"></span>**10.2.2 TcpIpGeneral**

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

<span id="page-100-1"></span>*Link time* -- *Post-build time* --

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

102 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

<span id="page-101-0"></span>*Post-build time* --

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

103 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

<span id="page-103-0"></span>**10.2.3 TcpIpIpV4General**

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

104 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) the Auto-IP (automatic private IP

105 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

106 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) support of IPv6 (Internet Protocol

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

<span id="page-105-0"></span>**10.2.4 TcpIpIpV6General**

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

107 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

108 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

> TcpIpDuplicateAddressDetectionCalloutName: EcucFunctionNameDef

109 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpPhysAddrConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpUdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

*SWS Item* **ECUC\_TcpIp\_00003 :** 

*Container Name* TcpIpConfig

<span id="page-108-0"></span>**10.2.5 TcpIpConfig**

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDuplicateAddressDetectionConfig: EcucParamConfContainerDef

+subContainer +parameter

lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpConfig: EcucParamConfContainerDef

110 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpIpV4Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Description* This container contains the configuration parameters and sub containers of

TcpIpDhcpServerConfig 0..\* Specifies the configuration parameters of the DHCP

TcpIpIpConfig 0..1 Specifies the configuration parameters of the IP

TcpIpPhysAddrConfig 0..1 Specifies the physical address configuration.

TcpIpLocalAddr 1..\* Specifies the local IP (Internet Protocol) addresses

TcpIpSocketOwnerConfig 1 Specifies the upper layer modules of TcpIp using the

**Tags:**

TcpIpTcpConfig 0..1 Specifies the configuration parameters of the TCP

TcpIpUdpConfig 0..1 Specifies the configuration parameters of the UDP

+destination

+destination

TcpIpEthIfCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpDhcpServerConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpIpFramePrioDefault: EcucIntegerParamDef

> > +choice

+choice

min = 0 max = 7 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpIpVXCtrl: EcucChoiceContainerDef socket API.

atp.Status=draft

communication.

Server sub-module.

0..1 Specifies the DAD callout function.

(Internet Protocol) sub-module

via DHCP and shall be stored).

Configuration of optional usage of Nvm in case the TcpIp module requires non volatile memory in the Ecu to store information (e.g. IP Address received

(Transmission Control Protocol) sub-module.

(Transport Layer Security) sub module.

(User Datagram Protocol) sub-module

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Specifies the configuration parameters of the TLS

+parameter

EthIfCtrlIdx: EcucIntegerParamDef min = 0 max = 255

symbolicNameValue = true

used for IP communication.

the AUTOSAR TcpIp module.

TcpIpCtrl 1..\* Specifies the EthIf controller used for IP

*Container Name Multiplicity Scope / Dependency* 

*Configuration Parameters* 

TcpIpDuplicateAddressDetectionConfi

TcpIpNvmBlock 0..1

TcpIpTlsConfig 0..1

+parameter

+reference

+parameter

+subContainer

*Included Containers* 

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

g

111 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-110-0"></span>**10.2.6 TcpIpCtrl**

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

> TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> TcpIpAutoIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV4PathMtuTimeout: EcucFloatParamDef

TcpIpIpV4PathMtuEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+destination

+destination

+destination

112 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpIpVXCtrl 1 Specifies whether this controller is an Internet Protocol version

*Description* Specifies whether this controller is an Internet Protocol version 4 (IPv4) or Internet Protocol version 6 (IPv4) instance.

TcpIpIpV4Ctrl 0..1 Specifies an Internet Protocol version 4 (IPv4) instance. TcpIpIpV6Ctrl 0..1 Specifies an Internet Protocol version 6 (IPv6) instance.

> TcpIpArpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpAutoIpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

TcpIpFragmentationConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpDhcpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV4MtuConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-111-0"></span>**10.2.7 TcpIpIpVXCtrl**

*Container Choices* 

TcpIpIpV4Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-111-1"></span>**10.2.8 TcpIpIpV4Ctrl**

*SWS Item* **ECUC\_TcpIp\_00094 :** 

*Container Name Multiplicity Scope / Dependency* 

+reference

+subContainer

+reference

+reference

*Choice container Name* TcpIpIpVXCtrl

4 (IPv4) or Internet Protocol version 6 (IPv4) instance.

(Multiple IPv4 instances may use the same configuration container but will

(Multiple IPv4 instances may use the same configuration container but will

(Multiple IPv4 instances may use the same configuration container but will

113 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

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

*Container Name* TcpIpIpV4Ctrl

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

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00100 :**  *Name* TcpIpDhcpConfigRef

*Type* Reference to [ TcpIpDhcpConfig ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00098 :**  *Name* TcpIpAutoIpConfigRef

*Type* Reference to [ TcpIpAutoIpConfig ]

*Multiplicity Configuration* 

*Post-Build Variant* 

114 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to Fragmentation configuration for this IPv4 instance.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

TcpIpIpV4MtuConfig 1 This container specifies the Maximum Transmission Unit

parameters for this IPv4 instance.

*Pre-compile time* X All Variants

operate independently)

*Type* Reference to [ TcpIpIpFragmentationConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

(Multiple IPv4 instances may use the same configuration container but will

*Value Configuration Class Pre-compile time* X All Variants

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

> TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+parameter

(Multiple IPv6 instances may use the same configuration container but will

+parameter

TcpIpIpV6PathMtuTimeout: EcucFloatParamDef

TcpIpIpV6PathMtuEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

115 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

TcpIpIpV6DhcpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6NdpConfigRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpV6FragmentationConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6MtuConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

*Description* Specifies an Internet Protocol version 6 (IPv6) instance.

operate independently)

*Value Configuration Class Pre-compile time* X All Variants

+reference

+reference

+reference

TcpIpIpV6Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-114-0"></span>**10.2.9 TcpIpIpV6Ctrl**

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

116 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

<span id="page-115-0"></span>**10.2.10 TcpIpIpV6MtuConfig**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_TcpIp\_00104 :**  *Container Name* TcpIpIpV6MtuConfig

*SWS Item* **ECUC\_TcpIp\_00107 :**  *Name* TcpIpIpV6PathMtuEnabled *Parent Container* TcpIpIpV6MtuConfig

*SWS Item* **ECUC\_TcpIp\_00102 :**  *Name* TcpIpIpV6NdpConfigRef

*Type* Reference to [ TcpIpNdpConfig ]

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity Configuration* 

*Post-Build Variant* 

117 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

> EthIfSwitchIdx: EcucIntegerParamDef

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

symbolicNameValue = true

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthSwtPortIdx: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

+parameter

+destination

+destination

min = 0 max = 255

+parameter

118 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpDhcpEthIfSwitchRef: EcucReferenceDef

requiresSymbolicNameValue = true

TcpIpDhcpNetmask: EcucIntegerParamDef

TcpIpDhcpDefaultRouter: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpSwitchPortRef: EcucReferenceDef

requiresSymbolicNameValue = true

TcpIpDhcpAddressLowerBound: EcucStringParamDef

TcpIpDhcpAddressUpperBound: EcucStringParamDef

*Description* Specifies the configuration parameters of the DHCP Server sub-module.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

+parameter

<span id="page-117-0"></span>**10.2.11 TcpIpDhcpServerConfig**

*SWS Item* **ECUC\_TcpIp\_00187 :**  *Container Name* TcpIpDhcpServerConfig

*SWS Item* **ECUC\_TcpIp\_00190 :**  *Name* TcpIpDhcpDefaultRouter *Parent Container* TcpIpDhcpServerConfig

*Type* EcucStringParamDef

*Description* IP address of default router (gateway).

+parameter

+reference

+parameter

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpDhcpAddressAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant* true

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

119 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

t 0..\* Defines a Ethernet Switch port based IP address assignment.

*Multiplicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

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

120 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-119-0"></span>**10.2.12 TcpIpDhcpAddressAssignment**

*Container Name* TcpIpDhcpAddressAssignment

*Description* Defines a Ethernet Switch port based IP address assignment.

*Description* The lower bound IP address which shall be assigned.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The upper bound IP address which shall be assigned.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

be assigned.

*Type* Symbolic name reference to [ EthSwtPort ]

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

*Multiplicity* 0..1

*Post-Build Variant* true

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

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

121 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Multiplicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

<span id="page-120-0"></span>**10.2.13 TcpIpDuplicateAddressDetectionConfig**

*Container Name* TcpIpDuplicateAddressDetectionConfig *Description* Specifies the DAD callout function.

*Name* TcpIpDuplicateAddressDetectionCalloutName *Parent Container* TcpIpDuplicateAddressDetectionConfig

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the name of the DAD callout function <Up\_DADAddressConflict>.

> *Link time* -- *Post-build time* --

*SWS Item* **ECUC\_TcpIp\_00214 :** 

*SWS Item* **ECUC\_TcpIp\_00216 :** 

*Type* EcucFunctionNameDef

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*No Included Containers* 

TcpIpIpV4Config: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6Config: EcucParamConfContainerDef

+subContainer

*Description* Specifies the configuration parameters of the IP (Internet Protocol) sub-

TcpIpIpV4Config 0..1 Specifies the configuration parameters of the IPv4 (Internet

TcpIpIpV6Config 0..1 Specifies the configuration parameters of the IPv6 (Internet

Protocol version 4) sub-module.

Protocol version 6) sub-module.

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

122 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpIpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-121-0"></span>**10.2.14 TcpIpIpConfig**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00022 :** 

module

*Container Name Multiplicity Scope / Dependency* 

*Container Name* TcpIpIpConfig

TcpIpArpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpAutoIpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIcmpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpFragmentationConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpDhcpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

123 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpArpConfig 0..\* Specifies the configuration parameters of the ARP (Address

TcpIpAutoIpConfig 0..\* Specifies the configuration parameters of the Auto-IP

TcpIpDhcpConfig 0..\* Specifies the configuration parameters of the DHCPv4.

Resolution Protocol) sub-module.

(automatic private IP addressing) sub-module.

*Description* Specifies the configuration parameters of the IPv4 (Internet Protocol

version 4) sub-module.

TcpIpIpV4Config: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-122-0"></span>**10.2.15 TcpIpIpV4Config**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00095 :**  *Container Name* TcpIpIpV4Config

*Container Name Multiplicity Scope / Dependency* 

This container may be referenced by multiple IPv4 instances if

This container may be referenced by multiple IPv4 instances if

TcpIpArpTableSizeMax: EcucIntegerParamDef

TcpIpArpTableEntryTimeout: EcucFloatParamDef

TcpIpArpNumGratuitousARPonStartup: EcucIntegerParamDef

TcpIpArpPacketQueueEnabled: EcucBooleanParamDef

> TcpIpArpRequestTimeout: EcucFloatParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

This container may have multiple instances if different configurations are required for different IPv4 instances.

Specifies the configuration parameters of IPv4 packet

This container may have multiple instances if different configurations are required for different IPv4 instances.

> min = 0 max = 65535

min = 0 max = INF

min = 0 max = 255

> min = 0 max = INF defaultValue = 1

they shall use the same configuration.

Control Message Protocol) sub-module.

they shall use the same configuration.

TcpIpIcmpConfig 0..1 Specifies the configuration parameters of the ICMP (Internet

fragmentation/reassembly.

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpIpFragmentationConfig 0..\*

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-123-0"></span>**10.2.16 TcpIpArpConfig**

*SWS Item* **ECUC\_TcpIp\_00023 :**  *Container Name* TcpIpArpConfig

124 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Specifies the configuration parameters of the ARP (Address Resolution

Protocol) sub-module.

125 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Timeout in seconds after which an unused ARP entry is removed.

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* 1 *Post-Build Variant Value* true

*Multiplicity* 1

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* TcpIpArpConfig

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* TcpIpArpConfig

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00053 :**  *Name* TcpIpArpTableEntryTimeout

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* TcpIpArpConfig

*SWS Item* **ECUC\_TcpIp\_00054 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00170 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00218 :**  *Name* TcpIpArpRequestTimeout

*Name* TcpIpArpPacketQueueEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* TcpIpArpConfig

*Name* TcpIpArpNumGratuitousARPonStartup

*Description* Specifies the number of gratuitous ARP replies which shall be sent on

*Description* Enables (TRUE) or disables (FALSE) support of the ARP Packet Queue according to IETF RFC 1122, section 2.3.2.2.

*Description* Specifies a timeout in seconds for the validity of ARP requests. After the

value for this parameter shall be an integral multiple of

disabled and no delay between ARP requests is enforced.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

transmission of an ARP request the TcpIp shall skip the transmission of any further ARP requests to the same destination within a duration of TcpIpArpRequestTimeout seconds. (IETF RFC 1122, section 2.3.2.1) The

TcpIpMainFunctionPeriod or 0. If this parameter set to 0 this features is

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

assignment of a new IP address.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

126 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* The time in seconds Auto-IP waits at startup, before beginning with ARP

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00052 :**  *Name* TcpIpArpTableSizeMax

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

+parameter

*Description* Specifies the configuration parameters of the Auto-IP (automatic private IP

addressing) sub-module.

DHCP server is present.

*Description* Maximum number of entries in the ARP table.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> min = 0 max = INF

probing. This delay is used to give DHCP time to acquire a lease in case a

TcpIpAutoIpInitTimeout: EcucFloatParamDef

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Parent Container* TcpIpArpConfig

*Range* 0 .. 65535

*Scope / Dependency* scope: local

TcpIpAutoIpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-125-0"></span>**10.2.17 TcpIpAutoIpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_TcpIp\_00028 :**  *Container Name* TcpIpAutoIpConfig

*SWS Item* **ECUC\_TcpIp\_00074 :**  *Name* TcpIpAutoIpInitTimeout *Parent Container* TcpIpAutoIpConfig

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

TcpIpDhcpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

127 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Type* EcucFloatParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

+subContainer

Specifies the configuration parameters of the DHCPv4.

use the same configuration.

required for different IPv4 instances.

This container may be referenced by multiple IPv4 instances if they shall

This container may have multiple instances if different configurations are

*Range* [0 .. INF]

*Scope / Dependency* scope: local

TcpIpIpV4Config: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-126-0"></span>**10.2.18 TcpIpDhcpConfig**

*Description* 

*Configuration Parameters* 

*No Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00167 :**  *Container Name* TcpIpDhcpConfig

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

+parameter

TcpIpIcmpMsgHandlerName: EcucFunctionNameDef

TcpIpIcmpTtl: EcucIntegerParamDef

TcpIpIcmpMsgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIcmpEchoReplyEnabled: EcucBooleanParamDef defaultValue = FALSE

*Description* Specifies the configuration parameters of the ICMP (Internet Control Message Protocol) sub-module.

*Description* Enables or disables transmission of ICMP echo reply message in case of a

min = 0 max = 255

+parameter

+subContainer

+parameter

ICMP echo reception.

*Description* Default Time-to-live value of outgoing ICMP packets.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

128 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TcpIpIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-127-0"></span>**10.2.19 TcpIpIcmpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* TcpIpIcmpTtl *Parent Container* TcpIpIcmpConfig

*SWS Item* **ECUC\_TcpIp\_00024 :**  *Container Name* TcpIpIcmpConfig

*SWS Item* **ECUC\_TcpIp\_00213 :**  *Name* TcpIpIcmpEchoReplyEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00055 :** 

*Type* EcucIntegerParamDef

*Parent Container* TcpIpIcmpConfig

This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration parameters for the ICMP message

129 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

TcpIpIcmpMsgHandler 0..1

<span id="page-128-0"></span>**10.2.20 TcpIpIcmpMsgHandler**

*SWS Item* **ECUC\_TcpIp\_00056 :**  *Container Name* TcpIpIcmpMsgHandler

*SWS Item* **ECUC\_TcpIp\_00057 :**  *Name* TcpIpIcmpMsgHandlerName *Parent Container* TcpIpIcmpMsgHandler

*Type* EcucFunctionNameDef

*Container Name Multiplicity Scope / Dependency* 

handler.

*Description* This container is a subcontainer of TcpIpIcmpConfig and specifies the

*Description* This parameter defines the name of the ICMP message handler function

<Up\_IcmpMsgHandler>.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

configuration parameters for the ICMP message handler.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

TcpIpIpFragmentationRxEnabled: EcucBooleanParamDef

> TcpIpIpNumFragments: EcucIntegerParamDef

TcpIpIpReassTimeout: EcucFloatParamDef

TcpIpIpNumReassDgrams: EcucIntegerParamDef

defaultValue = false

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 3 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

Specifies the configuration parameters of IPv4 packet

This container may be referenced by multiple IPv4 instances if they shall

This container may have multiple instances if different configurations are

datagrams that are fragmented according to IETF RFC 815 (IP Datagram

fragmentation/reassembly.

use the same configuration.

Reassembly Algorithms).

required for different IPv4 instances.

+parameter

+parameter

+parameter

130 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) support for reassembling of incoming

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-129-0"></span>**10.2.21 TcpIpIpFragmentationConfig**

*SWS Item* **ECUC\_TcpIp\_00108 :**  *Container Name* TcpIpIpFragmentationConfig

*SWS Item* **ECUC\_TcpIp\_00077 :** 

*Type* EcucBooleanParamDef

*Name* TcpIpIpFragmentationRxEnabled *Parent Container* TcpIpIpFragmentationConfig

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false

131 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Specifies the timeout in [s] after which an incomplete datagram gets

dependency: TcpIpIpFragmentationRxEnabled

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* 0

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 3

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00079 :**  *Name* TcpIpIpReassTimeout *Parent Container* TcpIpIpFragmentationConfig

discarded.

*SWS Item* **ECUC\_TcpIp\_00080 :**  *Name* TcpIpIpNumReassDgrams *Parent Container* TcpIpIpFragmentationConfig

*Type* EcucIntegerParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00078 :**  *Name* TcpIpIpNumFragments *Parent Container* TcpIpIpFragmentationConfig

*Type* EcucIntegerParamDef

TRUE.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the maximum number of IP fragments per datagram.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

reassembled in parallel.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

TRUE.

Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is

Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: TcpIpIpFragmentationRxEnabled

*Description* Specifies the maximum number of fragmented IP datagrams that can be

> TcpIpIpV6ConfigExtHeaderFilterEntry: EcucIntegerParamDef

> > min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = \*

Note: this parameter is only relevant if TcpIpIpFragmentationRxEnabled is

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: TcpIpIpFragmentationRxEnabled

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6ConfigExtHeaderFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +parameter

TcpIpIcmpV6Config: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

TRUE.

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF] *Default value* 60

*Scope / Dependency* scope: local

<span id="page-131-0"></span>**10.2.22 TcpIpIpV6Config**

*Configuration Parameters* 

*SWS Item* **ECUC\_TcpIp\_00168 :**  *Container Name* TcpIpIpV6Config

*No Included Containers* 

TcpIpIpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Type* EcucFloatParamDef

132 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Specifies the configuration parameters of the IPv6 (Internet Protocol

version 6) sub-module.

Specifies the configuration parameters of the DHCPv6. This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for different IPv6 instances.

(Internet Control Message Protocol for IPv6) sub-module.

This container describes the white list for the filtering of IPv6 extension headers, i.e. frames containing IPv6 extension headers not listed here shall be silently dropped.

Specifies the configuration parameters of IPv6 packet

Specifies the configuration parameters of the Neighbor

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for different IPv6 instances.

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for different IPv6 instances.

133 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Included Containers* 

TcpIpDhcpV6Config 0..\*

TcpIpIpV6FragmentationConfig 0..\*

TcpIpNdpConfig 0..\*

TcpIpIpV6ConfigExtHeaderFilte

r

*Container Name Multiplicity Scope / Dependency* 

0..\*

TcpIpIcmpV6Config 1 Specifies the configuration parameters of the ICMPv6

fragmentation/reassembly.

Discovery Protocol for IPv6

TcpIpDhcpV6CnfDelayMax: EcucFloatParamDef

TcpIpDhcpV6CnfDelayMin: EcucFloatParamDef

TcpIpDhcpV6InfDelayMax: EcucFloatParamDef

TcpIpDhcpV6InfDelayMin: EcucFloatParamDef

TcpIpDhcpV6SolDelayMax: EcucFloatParamDef

TcpIpDhcpV6SolDelayMin: EcucFloatParamDef

min = 0 max = 100 defaultValue = 1

min = 0 max = 100 defaultValue = 0

min = 0 max = 100 defaultValue = 1

min = 0 max = 100 defaultValue = 0

min = 0 max = 100 defaultValue = 1

min = 0 max = 100 defaultValue = 0

134 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpDhcpV6Config: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-133-0"></span>**10.2.23 TcpIpDhcpV6Config**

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

135 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Maximum delay (s) before sending the first Information Request message.

delay will be chosen from the interval.

*Link time* -- *Post-build time* --

If this value is bigger than the previous minimum delay value a random

*SWS Item* **ECUC\_TcpIp\_00110 :**  *Container Name* TcpIpDhcpV6Config

*SWS Item* **ECUC\_TcpIp\_00116 :**  *Name* TcpIpDhcpV6CnfDelayMax *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00117 :**  *Name* TcpIpDhcpV6CnfDelayMin *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00118 :**  *Name* TcpIpDhcpV6InfDelayMax *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* 1 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* 1 *Post-Build Variant Value* false

*Range* [0 .. 100]

*Scope / Dependency* scope: local

*Range* [0 .. 100]

*Scope / Dependency* scope: local

*Range* [0 .. 100]

*Scope / Dependency* scope: local

136 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*SWS Item* **ECUC\_TcpIp\_00119 :**  *Name* TcpIpDhcpV6InfDelayMin *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00120 :**  *Name* TcpIpDhcpV6SolDelayMax *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_TcpIp\_00121 :**  *Name* TcpIpDhcpV6SolDelayMin *Parent Container* TcpIpDhcpV6Config

*Type* EcucFloatParamDef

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

TcpIpIcmpV6EchoReplyAvoidFragmentation: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

(Pings) that fit the MTU of the respective interface, i.e. can be transmitted

TcpIpIcmpV6MsgHandlerName: EcucFunctionNameDef

137 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

dependency: TcpIpIcmpV6EchoReplyEnabled

TcpIpIcmpV6EchoReplyEnabled: EcucBooleanParamDef defaultValue = false

TcpIpIcmpV6MsgParameterProblemEnabled: EcucBooleanParamDef

TcpIpIcmpV6MsgDestinationUnreachableEnabled: EcucBooleanParamDef

defaultValue = true

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+subContainer

<span id="page-136-0"></span>**10.2.24 TcpIpIcmpV6Config**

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

TcpIpIcmpV6HopLimit: EcucIntegerParamDef

TcpIpIcmpV6MsgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Specifies the configuration parameters of the ICMPv6 (Internet Control Message Protocol for IPv6) sub-module.

*Description* If enabled, the stack will respond only to incoming ICMPv6 Echo Requests

without IPv6 fragmentation. Only relevant if TcpIpIcmpV6EchoReplyEnabled is enabled.

TcpIpIcmpV6Config: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

138 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

139 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

*Post-Build Variant* 

*Multiplicity* false

*Configuration Parameters* 

*Scope / Dependency* scope: local

TcpIpIcmpV6MsgHandler 0..1

<span id="page-138-0"></span>**10.2.25 TcpIpIcmpV6MsgHandler**

*SWS Item* **ECUC\_TcpIp\_00154 :**  *Container Name* TcpIpIcmpV6MsgHandler

*SWS Item* **ECUC\_TcpIp\_00156 :** 

*Type* EcucFunctionNameDef

<span id="page-138-1"></span>**10.2.26 TcpIpIpV6ConfigExtHeaderFilter**

*Container Name* TcpIpIpV6ConfigExtHeaderFilter

*Name* TcpIpIpV6ConfigExtHeaderFilterEntry *Parent Container* TcpIpIpV6ConfigExtHeaderFilter

shall be silently dropped.

*SWS Item* **ECUC\_TcpIp\_00198 :** 

*SWS Item* **ECUC\_TcpIp\_00199 :** 

*Name* TcpIpIcmpV6MsgHandlerName *Parent Container* TcpIpIcmpV6MsgHandler

*Container Name Multiplicity Scope / Dependency* 

message handler.

*Description* This container is a subcontainer of TcpIpIcmpConfig and specifies the

*Description* This parameter defines the name of the ICMP message handler function

<Up\_IcmpMsgHandler>.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

configuration parameters for the ICMPv6 message handler.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-138-2"></span>This container describes the white list for the filtering of IPv6 extension headers, i.e. frames containing IPv6 extension headers not listed here

140 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* IPv6 Extension Header type allowed by this filter.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Multiplicity* 1..\*

*Post-Build Variant* 

*No Included Containers* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferCount: EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferSize: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 2

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6ReassemblyTimeout: EcucFloatParamDef

TcpIpIpV6ReassemblySegmentCount: EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferCount: EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferSize: EcucIntegerParamDef

min = 0.001 max = 100 defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 defaultValue = 5 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 1000 defaultValue = 2 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

141 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

142 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

<span id="page-141-0"></span>**10.2.27 TcpIpIpV6FragmentationConfig**

*Container Name* TcpIpIpV6FragmentationConfig

fragmentation/reassembly.

use the same configuration.

required for different IPv6 instances.

*Description* Number of buffers that can be used for fragment reassembly. In case of a

A value of 0 disables fragment reassembly.

measured path MTU (i.e., down to 1280 octets)."

[RFC2460 5. Packet Size Issues]

*Link time* -- *Post-build time* --

Specifies the configuration parameters of IPv6 packet

This container may be referenced by multiple IPv6 instances if they shall

This container may have multiple instances if different configurations are

reassembly error or if not all fragments are received in time this buffer will be blocked until the specified "Fragment Reassembly Timeout" has been

"In order to send a packet larger than a path's MTU, a node may use the IPv6 Fragment header to fragment the packet at the source and have it reassembled at the destination(s). However, the use of such fragmentation is discouraged in any application that is able to adjust its packets to fit the

"A node must be able to accept a fragmented packet that, after reassembly, is as large as 1500 octets. A node is permitted to accept fragmented packets that reassemble to more than 1500 octets."the

measured path MTU (i.e., down to 1280 octets)."

*SWS Item* **ECUC\_TcpIp\_00114 :** 

*SWS Item* **ECUC\_TcpIp\_00157 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00158 :** 

*Type* EcucIntegerParamDef

*Range* 1500 .. 65535

*Name* TcpIpIpV6ReassemblyBufferSize *Parent Container* TcpIpIpV6FragmentationConfig *Description* [RFC2460 5. Packet Size Issues]

*Name* TcpIpIpV6ReassemblyBufferCount *Parent Container* TcpIpIpV6FragmentationConfig

exceeded.

*Value Configuration Class Pre-compile time* X All Variants

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* 

*Range* 0 .. 255 *Default value* 2 *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* 1500

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

143 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

the IpV6 will split-up the packet into fragments.

*Description* These buffers will be used if the IpV6 receives packets from the upper

A value of 0 disables tx fragmentation.

layer that do not fit into the MTU and thus must be fragmented.

If the upper layer transmits packets that do not fit into the link or path MTU,

*Link time* -- *Post-build time* --

only one segment will be needed.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Default: 60 seconds

*Value Configuration Class Pre-compile time* X All Variants

configured bigger than 1.

*Description* Specifies the maximum number of consecutive data segments that can be

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

managed in each reassembly buffer. If all fragments are received in order,

To deal with fragments received out of order this value should be

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 1 .. 255 *Default value* 5

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 60

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00161 :** 

*Name* TcpIpIpV6TxFragmentBufferCount *Parent Container* TcpIpIpV6FragmentationConfig

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00159 :** 

*Type* EcucFloatParamDef *Range* [0.001 .. 100]

*Name* TcpIpIpV6ReassemblyTimeout *Parent Container* TcpIpIpV6FragmentationConfig *Description* [RFC2460 4.5 Fragment Header]

*Multiplicity Configuration* 

*SWS Item* **ECUC\_TcpIp\_00160 :** 

*Type* EcucIntegerParamDef

*Name* TcpIpIpV6ReassemblySegmentCount *Parent Container* TcpIpIpV6FragmentationConfig

144 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

see "Enable Fragment Reassembly"

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* 2 *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* 1500

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Range* 1 .. 1000

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00162 :** 

*Type* EcucIntegerParamDef

*Range* 1500 .. 65535

*Scope / Dependency* scope: local

*Name* TcpIpIpV6TxFragmentBufferSize *Parent Container* TcpIpIpV6FragmentationConfig

*Description* Size of each fragment tx buffer in bytes

TcpIpNdpSlaacConfig: EcucParamConfContainerDef

TcpIpNdpArNudConfig: EcucParamConfContainerDef

TcpIpNdpPrefixRouterDiscoveryConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

Specifies the configuration parameters of the Neighbor Discovery Protocol

This container may be referenced by multiple IPv6 instances if they shall

This container may have multiple instances if different configurations are

Address Resolution and Neighbor Unreachability

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

145 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpNdpArNudConfig 0..1 Specifies the configuration parameters for NDP

+subContainer

+subContainer

+subContainer

TcpIpNdpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-144-0"></span>**10.2.28 TcpIpNdpConfig**

*Description* 

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00112 :**  *Container Name* TcpIpNdpConfig

for IPv6

*Container Name Multiplicity Scope / Dependency* 

use the same configuration.

required for different IPv6 instances.

0..1 Specifies the configuration parameters for NDP Prefix

Detection.

TcpIpNdpSlaacConfig 0..1 Specifies the configuration parameters for StateLess

and Router Discovery.

Address AutoConfiguration.

TcpIpNdpPrefixRouterDiscoveryConfi

g

146 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpNdpMaxNeighborCacheSize: EcucIntegerParamDef

TcpIpNdpDefaultReachableTime: EcucFloatParamDef

TcpIpNdpDefaultRetransTimer: EcucFloatParamDef

TcpIpNdpNumUnicastSolicitations: EcucIntegerParamDef

TcpIpNdpNumMulticastSolicitations: EcucIntegerParamDef

TcpIpNdpDefensiveProcessing: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpNdpDelayFirstProbeTime: EcucFloatParamDef

TcpIpNdpMinRandomFactor: EcucIntegerParamDef

TcpIpNdpMaxRandomFactor: EcucIntegerParamDef

TcpIpNdpNeighborUnreachabilityDetectionEnabled: EcucBooleanParamDef

TcpIpNdpRandomReachableTimeEnabled: EcucBooleanParamDef

TcpIpNdpPacketQueueEnabled: EcucBooleanParamDef

min = 1 max = 254 defaultValue = 5

min = 0 max = 120 defaultValue = 30

min = 0 max = 60 defaultValue = 1

min = 0 max = 255 defaultValue = 3

min = 0 max = 255 defaultValue = 3

min = 0 max = 60 defaultValue = 5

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

+parameter

min = 0 max = 100 defaultValue = 5

min = 0 max = 100 defaultValue = 15

defaultValue = true

defaultValue = true

defaultValue = true lowerMultiplicity = 1 upperMultiplicity = 1

147 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpNdpArNudConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

148 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* If enabled the NDP shall only process Neighbor Advertisements which are

<span id="page-147-0"></span>**10.2.29 TcpIpNdpArNudConfig**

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

<span id="page-148-0"></span>*Link time* -- *Post-build time* --

[RFC4861 5.1. Conceptual Data Structures]

Default: DELAY\_FIRST\_PROBE\_TIME = 5 seconds

149 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

Default: 15 (MAX\_RANDOM\_FACTOR = 1.5)

150 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

151 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

> TcpIpNdpPrefixListEntryPrefixLength: EcucIntegerParamDef

TcpIpNdpPrefixListEntryPrefixAddress: EcucStringParamDef

min = 0 max = 128

+parameter

+parameter

TcpIpNdpDestinationCacheSize: EcucIntegerParamDef

> TcpIpNdpPrefixListSize: EcucIntegerParamDef

TcpIpNdpDefaultRouterListSize: EcucIntegerParamDef

TcpIpNdpRndRtrSolicitationDelayEnabled: EcucBooleanParamDef

TcpIpNdpMaxRtrSolicitations: EcucIntegerParamDef

TcpIpNdpMaxRtrSolicitationDelay: EcucFloatParamDef

TcpIpNdpRtrSolicitationInterval: EcucFloatParamDef

TcpIpNdpDynamicRetransTimeEnabled: EcucBooleanParamDef defaultValue = true

TcpIpNdpDynamicReachableTimeEnabled: EcucBooleanParamDef

TcpIpNdpDynamicHopLimitEnabled: EcucBooleanParamDef

TcpIpNdpDynamicMtuEnabled: EcucBooleanParamDef

TcpIpNdpPrefixList: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpNdpPrefixListEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

defaultValue = true

defaultValue = true

defaultValue = false

min = 1 max = 254 defaultValue = 5

min = 1 max = 254 defaultValue = 5

min = 2 max = 254 defaultValue = 2

min = 0 max = 255 defaultValue = 3

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

<span id="page-151-0"></span>**10.2.30 TcpIpNdpPrefixRouterDiscoveryConfig**

+parameter

+parameter

+parameter

min = 0.001 max = 60 defaultValue = 1

min = 0.001 max = 60 defaultValue = 4

defaultValue = true

152 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpNdpPrefixRouterDiscoveryConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

153 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

154 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

155 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

156 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

<span id="page-155-0"></span>**10.2.31 TcpIpNdpPrefixList**

*Configuration Parameters* 

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00205 :**  *Container Name* TcpIpNdpPrefixList

<span id="page-155-1"></span>**10.2.32 TcpIpNdpPrefixListEntry**

*SWS Item* **ECUC\_TcpIp\_00206 :**  *Container Name* TcpIpNdpPrefixListEntry *Description* Single entry in the prefix list.

*SWS Item* **ECUC\_TcpIp\_00208 :** 

*Parent Container* TcpIpNdpPrefixListEntry

*Name* TcpIpNdpPrefixListEntryPrefixAddress

*Name* TcpIpNdpRtrSolicitationInterval

*Parent Container* TcpIpNdpPrefixRouterDiscoveryConfig

157 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

+parameter

+parameter

+parameter

+parameter

TcpIpNdpSlaacDadRetransmissionDelay: EcucFloatParamDef

TcpIpNdpSlaacOptimisticDadEnabled: EcucBooleanParamDef

TcpIpNdpSlaacDelayEnabled: EcucBooleanParamDef

defaultValue = false

defaultValue = false

TcpIpNdpSlaacDadNumberOfTransmissions: EcucIntegerParamDef

min = 0 max = 10 defaultValue = 1

min = 0 max = 254 defaultValue = 1

*Description* The prefix of an IP address. This prefix can be used for on-link

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

determination.

*Value Configuration Class Pre-compile time* X All Variants

*Description* The number of leading bits in the Prefix that are valid.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

TcpIpNdpSlaacConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

*Range* 0 .. 128 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00207 :** 

*Parent Container* TcpIpNdpPrefixListEntry

*Type* EcucIntegerParamDef

*Name* TcpIpNdpPrefixListEntryPrefixLength

158 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* If enabled transmission of the first DAD Neighbor Solicitation will be

address at the same time."

<span id="page-157-0"></span>**10.2.33 TcpIpNdpSlaacConfig**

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

159 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

160 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

+destination

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpAddrId: EcucIntegerParamDef

TCPIP\_UNICAST: EcucEnumerationLiteralDef

TCPIP\_MULTICAST: EcucEnumerationLiteralDef

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpAssignmentMethod: EcucEnumerationParamDef

+parameter

+literal

+literal

+destination

+literal

+literal

+parameter

+parameter

TcpIpAssignmentTrigger: EcucEnumerationParamDef

TcpIpAssignmentPriority: EcucIntegerParamDef min = 1 max = 3

> TcpIpStaticIpAddress: EcucStringParamDef

TcpIpAssignmentLifetime: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = TCPIP\_FORGET

TcpIpNetmask: EcucIntegerParamDef

TcpIpDefaultRouter: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpIpV6ConfigExtHeaderFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

TCPIP\_STATIC: EcucEnumerationLiteralDef

TCPIP\_LINKLOCAL: EcucEnumerationLiteralDef

TCPIP\_IPV6\_ROUTER: EcucEnumerationLiteralDef

TCPIP\_LINKLOCAL\_DOIP: EcucEnumerationLiteralDef

TCPIP\_MANUAL: EcucEnumerationLiteralDef

TCPIP\_AUTOMATIC: EcucEnumerationLiteralDef

+literal

+literal

TCPIP\_FORGET: EcucEnumerationLiteralDef

TCPIP\_STORE: EcucEnumerationLiteralDef

TCPIP\_DHCP: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

TCPIP\_ANYCAST: EcucEnumerationLiteralDef

TCPIP\_AF\_INET6: EcucEnumerationLiteralDef

TCPIP\_AF\_INET: EcucEnumerationLiteralDef

TcpIpDomainType: EcucEnumerationParamDef

TcpIpAddressType: EcucEnumerationParamDef

+parameter

+reference

+subContainer

+subContainer

+reference

+parameter

+parameter

TcpIpCtrlRef: EcucReferenceDef

TcpIpAddrAssignment: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpStaticIpAddressConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpLocalAddrIPv6ExtHeaderFilterRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true

161 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TCPIP\_AF\_INET6 IPv6 address

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-160-0"></span>**10.2.34 TcpIpLocalAddr**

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

162 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

<span id="page-161-0"></span>**10.2.35 TcpIpAddrAssignment**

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

<span id="page-161-1"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Note: this parameter is only relevant if the related TcpIpDomainType is

specifies the assignment policy for the IP address.

This container is a subcontainer of TcpIpLocalAddr and specifies a static IP address including directly related

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

address shall be assigned.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

assigned just use it for this link-up time.

assigned store the address persistently.

163 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

164 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

<span id="page-163-0"></span>**10.2.36 TcpIpStaticIpAddressConfig**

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

> NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

min = 2 max = 65535

+parameter

that describes the number of significant bits defining the network number

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> TcpIpNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

wildcard. See TcpIp\_Bind() for more details.

To specify any IP address for a certain EthIfCtrl, "ANY" has to be set as

or prefix of an IP address.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

+subContainer

+destination

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

TcpIpConfig: EcucParamConfContainerDef

> TcpIpNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

*SWS Item* **ECUC\_TcpIp\_00038 :**  *Name* TcpIpStaticIpAddress *Parent Container* TcpIpStaticIpAddressConfig

*Description* Static IP Address.

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Range* 0 .. 128 *Default value* --

*Type* EcucIntegerParamDef

165 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

> TcpIpPhysAddrChgHandlerName: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-165-2"></span>Configuration of optional usage of Nvm in case the TcpIp module requires non volatile memory in the Ecu to store information (e.g. IP Address

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

+parameter

This container is a subcontainer of TcpIpPhysAddrConfig and specifies the configuration parameters for physical address

*Pre-compile time* X VARIANT-PRE-COMPILE

received via DHCP and shall be stored).

*Description* Reference to the Nvm block description in the Nvm module configuration.

*Post-build time* --

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

TcpIpPhysAddrChgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

166 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

change handler.

<span id="page-165-0"></span>**10.2.37 TcpIpNvmBlock**

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

TcpIpPhysAddrConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

*Description* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00184 :**  *Container Name* TcpIpNvmBlock

*SWS Item* **ECUC\_TcpIp\_00185 :**  *Name* TcpIpNvmBlockDescriptorRef

*Parent Container* TcpIpNvmBlock

*Scope / Dependency* scope: ECU

<span id="page-165-1"></span>**10.2.38 TcpIpPhysAddrConfig**

*Configuration Parameters* 

TcpIpPhysAddrChgHandler 0..1

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00083 :**  *Container Name* TcpIpPhysAddrConfig

*Description* Specifies the physical address configuration.

*Container Name Multiplicity Scope / Dependency* 

+subContainer

This container is a subcontainer of TcpIpPhysAddrConfig and specifies the configuration parameters for physical address change

*Description* This parameter defines the name of the physical address change function

<Up>\_PhysAddrTableChg.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

167 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-166-0"></span>**10.2.39 TcpIpPhysAddrChgHandler**

*SWS Item* **ECUC\_TcpIp\_00084 :**  *Container Name* TcpIpPhysAddrChgHandler

*SWS Item* **ECUC\_TcpIp\_00086 :** 

*Type* EcucFunctionNameDef

handler.

*Name* TcpIpPhysAddrChgHandlerName *Parent Container* TcpIpPhysAddrChgHandler

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: ECU

> CDD: EcucEnumerationLiteralDef

+literal

+literal

SOAD: EcucEnumerationLiteralDef

168 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpSocketOwnerUpperLayerType: EcucEnumerationParamDef

TcpIpSocketOwnerTcpIpEventName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpSocketOwnerRxIndicationName: EcucStringParamDef

TcpIpSocketOwnerHeaderFileName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerTxConfirmationName: EcucStringParamDef

TcpIpSocketOwnerTcpAcceptedName: EcucStringParamDef

TcpIpSocketOwnerTcpConnectedName: EcucStringParamDef

TcpIpSocketOwnerCopyTxDataName: EcucStringParamDef

TcpIpSocketOwnerLocalIpAddrAssignmentChgName: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

TcpIpSocketOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpSocketOwner: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

and specifies an upper layer of TcpIp that uses the socket API.

169 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-168-0"></span>**10.2.40 TcpIpSocketOwnerConfig**

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

<span id="page-168-1"></span>**10.2.41 TcpIpSocketOwner**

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

170 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

*Default value* --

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

*Description* This parameter defines the name of the <Up\_TcpAccepted> function of the

if TcpIpSocketOwnerUpperLayerType is set to CDD.

*Description* This parameter defines the name of the <Up\_LocalIpAddrAssignmentChg>

*Name* TcpIpSocketOwnerLocalIpAddrAssignmentChgName

171 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* This parameter defines the name of the <Up\_TxConfirmation> function of

dependency: TcpIpSocketOwnerUpperLayerType

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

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

the TcpIpSocketOwner module. The function name shall only be

configurable if TcpIpSocketOwnerUpperLayerType is set to CDD.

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

172 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

> TcpIpTcpSlowStartEnabled: EcucBooleanParamDef

TcpIpTcpFastRetransmitEnabled: EcucBooleanParamDef

> TcpIpTcpSynMaxRtx: EcucIntegerParamDef

TcpIpTcpFinWait2Timeout: EcucFloatParamDef

TcpIpTcpRetransmissionTimeout: EcucFloatParamDef

TcpIpTcpKeepAliveInterval: EcucFloatParamDef

TcpIpTcpKeepAliveEnabled: EcucBooleanParamDef

TcpIpTcpConfigOptionFilterId: EcucIntegerParamDef

TcpIpTcpConfigOptionFilterEntry: EcucIntegerParamDef

defaultValue = false

min = 0

min = 0 max = INF

min = 0.001 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

min = 0 max = 255

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = \*

max = 65535 TcpIpTcpTtl: EcucIntegerParamDef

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

173 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpTcpNagleEnabled: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpTcpCongestionAvoidanceEnabled: EcucBooleanParamDef

> TcpIpTcpFastRecoveryEnabled: EcucBooleanParamDef

> > EcucFloatParamDef

TcpIpTcpMsl: EcucFloatParamDef

TcpIpTcpMaxRtx: EcucIntegerParamDef

TcpIpTcpKeepAliveProbesMax: EcucIntegerParamDef

TcpIpTcpReceiveWindowMax: EcucIntegerParamDef

TcpIpTcpKeepAliveTime: EcucFloatParamDef

TcpIpTcpConfigOptionFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = INF

min = 0 max = INF

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

min = 0 max = 65535

+parameter

+parameter

+subContainer

+parameter

+parameter

min = 0 max = INF defaultValue = 7200

TcpIpTcpSynReceivedTimeout: max = 255

TcpIpTcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

174 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Timeout in [s] to receive a FIN from the remote node (after this node has

initiated connection termination), i.e. maximum time waiting in FINWAIT-2

for a connection termination request from the remote TCP.

<span id="page-173-0"></span>**10.2.42 TcpIpTcpConfig**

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

175 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

176 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

177 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Enables (TRUE) or disables (FALSE) support of TCP slow start algorithm

178 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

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

179 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-178-0"></span>**10.2.43 TcpIpTcpConfigOptionFilter**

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

<span id="page-178-1"></span>segments containing TCP options not listed here shall be silently dropped.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

TcpIpUdpTtl: EcucIntegerParamDef

min = 0 max = 255

+parameter

*Description* Specifies the configuration parameters of the UDP (User Datagram

Protocol) sub-module

*Description* Default Time-to-live value of outgoing UDP packets.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

180 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpUdpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-179-0"></span>**10.2.44 TcpIpUdpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00026 :**  *Container Name* TcpIpUdpConfig

*SWS Item* **ECUC\_TcpIp\_00075 :** 

*Type* EcucIntegerParamDef

*Name* TcpIpUdpTtl *Parent Container* TcpIpUdpConfig

> CsmJobId: EcucIntegerParamDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from Csm)*

min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

+parameter

+destination

181 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Defines the max. number of TLS connections that can be opened at the

TcpIpTlsCsmRandomGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpTlsConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuites: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Specifies the configuration parameters of the TLS (Transport Layer

+subContainer

Security) sub module.

atp.Status=draft

same time. **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

+subContainer

+subContainer

+parameter

+reference

TcpIpTlsMaxConnections: EcucIntegerParamDef min = 1 max = 65535

TcpIpConfig: EcucParamConfContainerDef

TcpIpTlsConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-180-0"></span>**10.2.45 TcpIpTlsConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 1 .. 65535

*Description* 

*SWS Item* **ECUC\_TcpIp\_00219 :** 

*SWS Item* **ECUC\_TcpIp\_00220 :**  *Name* TcpIpTlsMaxConnections

*Type* EcucIntegerParamDef

*Parent Container* TcpIpTlsConfig

*Container Name* TcpIpTlsConfig

+subContainer

This container provides the information about supported

This container defines the properties of a TLS connection

This optional container is used to collect all TlsConnections that belong to a TlsConnectionGroup. The intention of a TLS

connections collected in a group, because only one connection

connection group is to share resources among TLS

This optional container is used to collect all TlsConnections that belong to a TlsConnectionGroup. The intention of a TLS connection group is to share resources among TLS connections collected in a group, because

182 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Scope / Dependency* scope: local

*Parent Container* TcpIpTlsConfig

*Multiplicity* 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

TcpIpTlsCiphersuites 1

TcpIpTlsConnection 1..\*

TcpIpTlsConnectionGroup 0..\*

<span id="page-181-0"></span>**10.2.46 TcpIpTlsConnectionGroup**

*SWS Item* **ECUC\_TcpIp\_00224 :**  *Container Name* TcpIpTlsConnectionGroup

**Tags:**

atp.Status=draft

*SWS Item* **ECUC\_TcpIp\_00221 :** 

*Name* TcpIpTlsCsmRandomGenerateJobRef

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

*Type* Symbolic name reference to [ CsmJob ]

*Description* Reference to a CSM job to generate a random value.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

atp.Status=draft

ciphersuites used by TLS.

of a group can be used at a time.

only one connection of a group can be used at a time.

> TcpIpStaticIpAddressConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+destination

TLS\_CLIENT: EcucEnumerationLiteralDef

TLS\_SERVER: EcucEnumerationLiteralDef

+literal

+literal

+destination

183 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpTlsConnectionId: EcucIntegerParamDef

symbolicNameValue = true

TcpIpTlsConnectionType: EcucEnumerationParamDef

TcpIpTlsMaxFragmentLength: EcucIntegerParamDef

symbolicNameValue = true

TcpIpTlsPortAssignment: EcucIntegerParamDef

TcpIpTlsIpAddressAssignment: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false TcpIpTlsConnectionGetTimeFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConnectionGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> lowerMultiplicity = 1 upperMultiplicity = \*

+reference

+reference

+reference

+reference

+parameter

+parameter

+reference

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsConnectionCiphersuiteWorkerRef: EcucReferenceDef

> TcpIpTlsCertificateIdentityRef: EcucReferenceDef

TcpIpTlsConnectionPskIdentityRef: EcucReferenceDef

TcpIpTlsUseClientAuthenticationRequest: EcucBooleanParamDef

TcpIpTlsUseSecurityExtensionRecordSizeLimit: EcucBooleanParamDef

min = 1 max = 16384

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

min = 0 max = 65535

+parameter

+parameter

+parameter

TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

This container defines the properties of a TLS connection

*Description* Defines the function name for the Up\_TlsGetCurrentTimeStamp() callback.

*Pre-compile time* X All Variants

dependency: This definition is needed if a connection specific time shall be provided with the client hello message. If not present, the time will be set to

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Identifier of the connection. The set of configured identifiers shall be

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

consecutive and gapless.

184 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

<span id="page-183-0"></span>**10.2.47 TcpIpTlsConnection**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00226 :**  *Name* TcpIpTlsConnectionType *Parent Container* TcpIpTlsConnection

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00223 :**  *Container Name* TcpIpTlsConnection

*SWS Item* **ECUC\_TcpIp\_00232 :** 

*Type* EcucFunctionNameDef

*Parent Container* TcpIpTlsConnection

**Tags:**

*Name* TcpIpTlsConnectionGetTimeFunc

**Tags:**

atp.Status=draft

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

0.

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies if the TLS connection is a server or a client.

*SWS Item* **ECUC\_TcpIp\_00225 :**  *Name* TcpIpTlsConnectionId *Parent Container* TcpIpTlsConnection

185 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Defines if client authentication shall be applied for this TLS connection.

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_TcpIp\_00227 :**  *Name* TcpIpTlsMaxFragmentLength

*Parent Container* TcpIpTlsConnection

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00230 :** 

*Parent Container* TcpIpTlsConnection

*Range* 1 .. 16384

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00285 :**  *Name* TcpIpTlsPortAssignment *Parent Container* TcpIpTlsConnection

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsUseClientAuthenticationRequest

**Tags:**

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*  atp.Status=draft

*Range* TLS\_CLIENT --

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

TLS\_SERVER --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Specifies the max length in bytes of a TLS fragment that is sent as a block.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies the port address that is used for TLS communication.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Pre-compile time* X All Variants

186 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

dependency: There shall be only one TlsCertificateIdentity reference if

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsUseSecurityExtensionRecordSizeLimit

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

information. **Tags:**

*Type* Reference to [ TcpIpTlsCertificateIdentity ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsConnectionCiphersuiteWorkerRef

**Tags:**

*Pre-compile time* X All Variants

*Scope / Dependency* dependency: Informs the TLS\_SERVER that a client authentication shall

*Description* Defines if the security extension for max\_fragment\_length shall be

*Link time* -- *Post-build time* --

*Description* References the container that contains the certificate and identity

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

server name identification is not used.

be requested. Can be omitted on TLS\_CLIENT side.

supported as defined in IETF RFC 8449, chapter 4.1.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00234 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00231 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00235 :**  *Name* TcpIpTlsCertificateIdentityRef

*Parent Container* TcpIpTlsConnection

*Parent Container* TcpIpTlsConnection

187 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

dependency: A reference to PskIdentity container is only useful if at least

*Parent Container* TcpIpTlsConnection

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00236 :** 

*Parent Container* TcpIpTlsConnection

*Name* TcpIpTlsConnectionPskIdentityRef

**Tags:**

*Type* Reference to [ TcpIpTlsPskIdentity ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00233 :**  *Name* TcpIpTlsConnectionGroupRef

*Parent Container* TcpIpTlsConnection

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* References the container that contains the jobs and keys to process the

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* References the container that contains information about pre-shared keys.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

application data.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Assigns the TLS connection to a connection group.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ TcpIpTlsConnectionGroup ]

**Tags:**

*Type* Reference to [ TcpIpTlsCiphersuiteWorker ]

**Tags:**

one CiphersuiteDefinition is referenced offering a PSK ciphersuite. Multiplicity might be reduced to 1 to provide a unique PSK identification depending on the TLS protocol version and/or ifit is used for the TLS

If this reference is present, the IP address of the connecting socket shall also be checked if a TLS connection shall be assigned automatically to a

dependency: If this item is not present but TcpIpTlsPortAssignment is defined, then IP address information is not relevant for the TLS connection

If TcpIpTlsPortAssignment is not defined this item has no affect and shall

*Description* Contains additional information about the endpoint IP address information.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

server or client.

*SWS Item* **ECUC\_TcpIp\_00229 :** 

*Parent Container* TcpIpTlsConnection

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Name* TcpIpTlsIpAddressAssignment

socket. **Tags:**

atp.Status=draft

*Type* Reference to [ TcpIpStaticIpAddressConfig ]

*Value Configuration Class Pre-compile time* X All Variants

assignment.

not be defined, too.

188 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsHandshake: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

This container provides the information about supported ciphersuites used

This container provides information about the certificates used

+subContainer

+subContainer

TcpIpTlsCertificateIdentity: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsPskIdentity: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

189 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

for ciphersuites.

**Tags:**

TcpIpTlsCiphersuites: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-188-0"></span>**10.2.48 TcpIpTlsCiphersuites**

*Description* 

*Configuration Parameters* 

TcpIpTlsCertificateIdentity 1..\*

*Included Containers* 

*SWS Item* **ECUC\_TcpIp\_00222 :**  *Container Name* TcpIpTlsCiphersuites

> by TLS. **Tags:**

*Container Name Multiplicity Scope / Dependency* 

atp.Status=draft

This container provides the static information of a ciphersuite

This container provides the jobs and keys necessary for TLS

This container provides information that is needed to process a handshake. It contains the appropriate references to jobs and keys of the CSM to perform the key exchange cryptographic

This container provides information about static definition of pre-shared keys. It is used during the handshake to negotiate

Note: The callbacks for pre-shared keys are an alternative to

associated keys at runtime if pre-shared keys are used but no static definition is available. The container definition is used for

190 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft

static configuration.

atp.Status=draft

data transmission and reception.

for the ciphersuite and involved certificates.

pre-shared keys between a client and a server.

the static definition. The callbacks allow to define the

used by TLS. **Tags:**

**Tags:**

**Tags:**

**Tags:**

TcpIpTlsCiphersuiteDefinition 1..\*

TcpIpTlsCiphersuiteWorker 1..\*

TcpIpTlsHandshake 1..\*

TcpIpTlsPskIdentity 0..\*

> TLS\_VERSION\_V12: EcucEnumerationLiteralDef

+literal

+literal

This container provides the static information of a ciphersuite used by TLS.

TLS\_VERSION\_V13: EcucEnumerationLiteralDef

191 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* ID that represents the ciphersuite according to IETF, e.g. RFC4492, Sect.

6, RFC8446, Appendix B.4 or RFC5246, Appendix A.5.

TcpIpTlsCiphersuiteId: EcucIntegerParamDef

TcpIpTlsCiphersuitePriority: EcucIntegerParamDef

TcpIpTlsCiphersuiteName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsUsePresharedKeys: EcucBooleanParamDef defaultValue = false

defaultValue = false

TcpIpTlsUseAEADCipher: EcucBooleanParamDef defaultValue = false

TcpIpTlsVersion: EcucEnumerationParamDef

+parameter

<span id="page-190-0"></span>**10.2.49 TcpIpTlsCiphersuiteDefinition**

*SWS Item* **ECUC\_TcpIp\_00237 :**  *Container Name* TcpIpTlsCiphersuiteDefinition

*SWS Item* **ECUC\_TcpIp\_00242 :**  *Name* TcpIpTlsCiphersuiteId

*Type* EcucIntegerParamDef

*Parent Container* TcpIpTlsCiphersuiteDefinition

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 65535

+parameter

+parameter

+parameter

+parameter

TcpIpTlsUseSecurityExtensionForceMacThenHash: EcucBooleanParamDef

min = 0 max = 65535

+parameter

+parameter

min = 1 max = 65535

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

192 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00244 :**  *Name* TcpIpTlsCiphersuiteName *Parent Container* TcpIpTlsCiphersuiteDefinition

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00243 :**  *Name* TcpIpTlsCiphersuitePriority *Parent Container* TcpIpTlsCiphersuiteDefinition

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00247 :**  *Name* TcpIpTlsUseAEADCipher *Parent Container* TcpIpTlsCiphersuiteDefinition

*Type* EcucBooleanParamDef

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

priority. **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies if the ciphersuite supports AEAD for data en-/decryption.

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Defines the priority of the cipher. The higher the number the lower the

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Provides a verbal name for the ciphersuite. The name should be the one

TLS\_AES\_128\_GCM\_SHA256 (TLS 1.3)

TLS\_ECDHE\_ECDSA\_WITH\_AES\_128\_CBC\_SHA256 (TLS 1.2) or

defined in the respective RFC, e.g.

193 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Defines if this ciphersuite uses pre-shared keys. If so, additional

*Link time* -- *Post-build time* --

*Description* Defines if the security extension according to IETF RFC 7366 shall be

supported. This is useful for ciphersuites using CBC mode.

configuration or callbacks will be used for pre-shared key negotiation.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00248 :**  *Name* TcpIpTlsVersion

*Parent Container* TcpIpTlsCiphersuiteDefinition

**Tags:**

*Type* EcucEnumerationParamDef

scope: local

atp.Status=draft

*Range* TLS\_VERSION\_V12 --

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00245 :**  *Name* TcpIpTlsUsePresharedKeys *Parent Container* TcpIpTlsCiphersuiteDefinition

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_TcpIp\_00246 :** 

*Type* EcucBooleanParamDef

*Parent Container* TcpIpTlsCiphersuiteDefinition

**Tags:**

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsUseSecurityExtensionForceMacThenHash

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Declares the TLS version that this ciphersuite shall be used for.

TLS\_VERSION\_V13 --

*Link time* -- *Post-build time* --

> CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 *(from Csm)*

+parameter

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from Csm)*

TcpIpTlsCipherAEADCipherKeyLength: EcucIntegerParamDef

This container provides the jobs and keys necessary for TLS data

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+destination

+destination

+destination

+destination

+destination

+destination

+parameter +reference +destination

+destination

194 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

transmission and reception.

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsConnectionHandshakeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteDefinitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpTlsCipherCsmEncryptJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination +reference

+reference +destination

TcpIpTlsCipherCsmDecryptJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmMacGenerateJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmEncryptKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+parameter

+parameter

<span id="page-193-0"></span>**10.2.50 TcpIpTlsCiphersuiteWorker**

*SWS Item* **ECUC\_TcpIp\_00238 :**  *Container Name* TcpIpTlsCiphersuiteWorker

*Description* 

*Configuration Parameters* 

+reference

+reference

TcpIpTlsCipherCsmMacVerifyJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmDecryptKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmMacGenerateKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmMacVerifyKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherEncryptKeyLength: EcucIntegerParamDef

> TcpIpTlsCipherMacKeyLength: EcucIntegerParamDef

min = 1 max = 65535

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

**Tags:**

atp.Status=draft

195 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*SWS Item* **ECUC\_TcpIp\_00254 :** 

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Range* 1 .. 65535

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00253 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_TcpIp\_00257 :** 

*Type* EcucIntegerParamDef

*Name* TcpIpTlsCipherMacKeyLength *Parent Container* TcpIpTlsCiphersuiteWorker

*Description* Specifies the length of the MAC key **Tags:**

*Name* TcpIpTlsCipherEncryptKeyLength *Parent Container* TcpIpTlsCiphersuiteWorker

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Parent Container* TcpIpTlsCiphersuiteWorker

*Name* TcpIpTlsCipherAEADCipherKeyLength

(AEAD). **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Defines the key length for en- / decryption with authentication data

*Pre-compile time* X All Variants

*Description* Defines the key length used for en- or decryption. The key length is valid for (symmetric) encryption and decryption.

dependency: This value shall only be set if the cipher uses AEAD. If such a worker is selected, then Csm\_AEADEncrypt() and Csm\_AEADDecrypt() shall be used and AEAD shall be supported. Required to be set when TcpIpTlsCipherDefinition/TcpIpTlsAEADCipher is set to TRUE.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

196 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Reference to a CSM key associated to the CSM job that performs the data

*Link time* -- *Post-build time* --

*Description* Reference to a CSM job to perform the data decryption operation

*Link time* -- *Post-build time* --

*Description* Reference to a CSM key associated to the CSM job that performs the data

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00252 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Name* TcpIpTlsCipherCsmEncryptKeyRef

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00251 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Name* TcpIpTlsCipherCsmEncryptJobRef

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

encryption operation

atp.Status=draft

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00256 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Name* TcpIpTlsCipherCsmDecryptKeyRef

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

*SWS Item* **ECUC\_TcpIp\_00255 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Name* TcpIpTlsCipherCsmDecryptJobRef

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

decryption operation

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to a CSM job to perform the data encryption operation

*Link time* -- *Post-build time* --

197 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Reference to a CSM key associated to the CSM job that performs the MAC

*Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00261 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00260 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00259 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00258 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCipherCsmMacGenerateJobRef

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

*Name* TcpIpTlsCipherCsmMacGenerateKeyRef

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

*Name* TcpIpTlsCipherCsmMacVerifyJobRef

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

*Name* TcpIpTlsCipherCsmMacVerifyKeyRef

**Tags:**

verify operation

atp.Status=draft

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

generate operation

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to a CSM job to perform the MAC verify operation

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a CSM job to perform the MAC generate operation

*Link time* -- *Post-build time* --

*Description* Reference to a CSM key associated to the CSM job that performs the MAC

198 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00249 :** 

*Parent Container* TcpIpTlsCiphersuiteWorker

*Name* TcpIpTlsConnectionHandshakeRef

operation.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

*Type* Reference to [ TcpIpTlsHandshake ]

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00250 :** 

*Name* TcpIpTlsCiphersuiteDefinitionRef *Parent Container* TcpIpTlsCiphersuiteWorker

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a a ciphersuite definition container

atp.Status=draft

*Type* Reference to [ TcpIpTlsCiphersuiteDefinition ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* References the container that contains the jobs and keys for handshake

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

Referencing multiple handshake containers allow to share them between

workers and to choose the next unused during the handshake.

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCsmPrfMacJobRef: EcucReferenceDef

TcpIpTlsCsmHashVerifyJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeCalcPubValJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeCalcSecretJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeSignatureVerifyJobRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeEncryptJobRef: EcucReferenceDef

+reference +destination

TcpIpTlsCsmKeyExchangeDecryptJobRef: EcucReferenceDef

TcpIpTlsCsmPrfMacKeyRef: EcucReferenceDef

TcpIpTlsCsmMasterSecretKeyRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeKeyRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeSignatureGenerateKeyRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeSignatureVerifyKeyRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeEncryptKeyRef: EcucReferenceDef

TcpIpTlsCsmKeyExchangeDecryptKeyRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCsmPRFSupportType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+reference

+reference

+reference

+reference

+reference

+reference

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true TcpIpTlsCsmKeyExchangeSignatureGenerateJobRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> *(from Csm)* CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

*(from Csm)*

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

+parameter

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 4294967295 *(from Csm)*

+parameter

199 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

+literal

+literal

+literal

+literal

TLS\_PRF\_CSM\_NO\_SUPPORT: EcucEnumerationLiteralDef

TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT: EcucEnumerationLiteralDef TLS\_PRF\_CSM\_FULL\_SUPPORT: EcucEnumerationLiteralDef

> TLS\_PRF\_NO\_SUPPORT: EcucEnumerationLiteralDef

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

This container provides information that is needed to process a

handshake. It contains the appropriate references to jobs and keys of the CSM to perform the key exchange cryptographic for the ciphersuite and

200 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* -- *Post-build time* --

<span id="page-199-0"></span>**10.2.51 TcpIpTlsHandshake**

*SWS Item* **ECUC\_TcpIp\_00264 :** 

**Tags:**

*Type* EcucEnumerationParamDef

false

scope: local

*SWS Item* **ECUC\_TcpIp\_00265 :** 

*Parent Container* TcpIpTlsHandshake

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* TcpIpTlsCsmHashVerifyJobRef

handshake. **Tags:**

*Type* Symbolic name reference to [ CsmJob ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* TcpIpTlsHandshake

*Name* TcpIpTlsCsmPRFSupportType

atp.Status=draft

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Variant Value* false

*Post-Build Variant Multiplicity* 

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_TcpIp\_00239 :**  *Container Name* TcpIpTlsHandshake

involved certificates.

atp.Status=draft

*Description* Specifies how the CSM job supports the PRF operation.

*Range* TLS\_PRF\_CSM\_FULL\_SUPPORT --

TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT -- TLS\_PRF\_CSM\_NO\_SUPPORT -- TLS\_PRF\_NO\_SUPPORT --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a CSM job to perform the hash operation for the whole

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

**Tags:**

201 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Description* Reference to a CSM job to perform data decryption, e.g. with RSA key

*SWS Item* **ECUC\_TcpIp\_00267 :** 

*Parent Container* TcpIpTlsHandshake

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00276 :** 

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00269 :** 

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Name* TcpIpTlsCsmKeyExchangeCalcPubValJobRef

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCsmKeyExchangeCalcSecretJobRef

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

calculation.

*Name* TcpIpTlsCsmKeyExchangeDecryptJobRef

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

exchange operation.

atp.Status=draft

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

operation **Tags:**

*Type* Symbolic name reference to [ CsmJob ]

*Description* Reference to a CSM job to perform the DH Key Exchange algorithm

*Pre-compile time* X All Variants

*Description* Reference to a CSM job to perform the Key Exchange algorithm operation

*Pre-compile time* X All Variants

dependency: Only required if asynchronous job is used for key exchange

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

202 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Reference to a CSM key to perform data encryption, e.g. with RSA, used

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a CSM key to perform data decryption, e.g. with RSA, used

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a CSM job to perform data encryption, e.g. with RSA key

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCsmKeyExchangeDecryptKeyRef

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCsmKeyExchangeEncryptJobRef

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

exchange operation.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCsmKeyExchangeEncryptKeyRef

atp.Status=draft

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

for exchange operation.

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

for exchange operation.

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* false

*SWS Item* **ECUC\_TcpIp\_00275 :** 

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00274 :** 

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00277 :** 

*Parent Container* TcpIpTlsHandshake

203 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* Reference to a CSM key to perform signature generation for DH operation

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a CSM key used for Diffie Hellman (DH) key exchange

*Pre-compile time* X All Variants

*Description* Reference to a CSM job to perform signature generation for DH operation

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_TcpIp\_00271 :** 

**Tags:**

atp.Status=draft

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00270 :** 

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCsmKeyExchangeSignatureGenerateKeyRef

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00268 :** 

*Parent Container* TcpIpTlsHandshake

*Name* TcpIpTlsCsmKeyExchangeKeyRef

operation. **Tags:**

*Type* Symbolic name reference to [ CsmKey ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCsmKeyExchangeSignatureGenerateJobRef

*Multiplicity Configuration* 

204 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Description* This is the reference to the master key that is calculated during the

*Type* Symbolic name reference to [ CsmKey ]

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCsmKeyExchangeSignatureVerifyJobRef

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsCsmKeyExchangeSignatureVerifyKeyRef

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Reference to a CSM job to perform signature verification for DH operation

*Pre-compile time* X All Variants

*Description* Reference to a CSM key to perform signature verification for DH operation

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00266 :** 

*Parent Container* TcpIpTlsHandshake

*Name* TcpIpTlsCsmMasterSecretKeyRef

session. **Tags:**

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00273 :** 

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00272 :** 

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

205 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a CSM job to perform the PRF hash operation

*Link time* -- *Post-build time* --

*Description* Reference to a CSM key associated to the CSM job that performs the PRF

*Type* Symbolic name reference to [ CsmKey ]

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00262 :**  *Name* TcpIpTlsCsmPrfMacJobRef

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

hash operation

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

*Parent Container* TcpIpTlsHandshake

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00263 :**  *Name* TcpIpTlsCsmPrfMacKeyRef

*Parent Container* TcpIpTlsHandshake

*Post-Build Variant* 

+destination

+destination

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

*(from KeyM)*

206 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

TcpIpTlsServerNameIdentification: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Defines a server identification name. If present, the name will be added as

This container provides information about the certificates used for

an extension with the "TLS client hello" handshake message. The TLS

server will check for the name to identify the server certificate.

dependency: Only needed if server name authentication is used.

TcpIpTlsCipherKeyMLocalCertificate: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpTlsCipherKeyMRemoteCertificate: EcucReferenceDef requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ciphersuites. **Tags:**

atp.Status=draft

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-205-0"></span>**10.2.52 TcpIpTlsCertificateIdentity**

*SWS Item* **ECUC\_TcpIp\_00240 :**  *Container Name* TcpIpTlsCertificateIdentity

*SWS Item* **ECUC\_TcpIp\_00278 :** 

*Type* EcucStringParamDef

*Parent Container* TcpIpTlsCertificateIdentity

*Name* TcpIpTlsServerNameIdentification

**Tags:**

+reference

+reference

TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00286 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

207 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Name* TcpIpTlsCipherKeyMLocalCertificate

*Type* Symbolic name reference to [ KeyMCertificate ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a KeyM certificate used to address the local certificate.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

requests a bidirectional authentication.

*Description* Reference to KeyM certificate container to reference the remote certificate.

*Pre-compile time* X All Variants

requested. Otherwise, this parameter can be omitted.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

dependency: Required if TcpIpTlsConnectionType is TLS\_SERVER. Also required if TcpIpTlsConnectionType is TLS\_CLIENT and the server

dependency: This optional parameter is needed by the TLS\_CLIENT and is used to verify the certificate provided by the TLS\_SERVER. It is also required by the TLS\_SERVER if bidirectional authentication will be

*Parent Container* TcpIpTlsCertificateIdentity

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00287 :** 

*Parent Container* TcpIpTlsCertificateIdentity

*Name* TcpIpTlsCipherKeyMRemoteCertificate

*Type* Symbolic name reference to [ KeyMCertificate ]

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Post-Build Variant* 

> CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 *(from Csm)*

+parameter

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from Csm)*

This container provides information about static definition of pre-shared keys. It is used during the handshake to negotiate pre-shared keys

Note: The callbacks for pre-shared keys are an alternative to the static definition. The callbacks allow to define the associated keys at runtime if pre-shared keys are used but no static definition is available. The container

shared key based on the identification hint provided by the server and

208 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsPresharedKeyIdentityHint: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpTlsPresharedKeyIdentity: EcucStringParamDef lowerMultiplicity = 0

+parameter

+parameter

+reference

+parameter

+parameter

*SWS Item* **ECUC\_TcpIp\_00241 :**  *Container Name* TcpIpTlsPskIdentity

*SWS Item* **ECUC\_TcpIp\_00284 :** 

*Parent Container* TcpIpTlsPskIdentity

*Type* EcucStringParamDef

*Name* TcpIpTlsPresharedKeyIdentity

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

<span id="page-207-0"></span>**10.2.53 TcpIpTlsPskIdentity**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsPskGetClientKeyIdentityFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpTlsPskGetServerKeyIdentityFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpTlsPskGetKeyIdentyHintFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsPresharedKeyCsmKeyRef: EcucReferenceDef

between a client and a server.

definition is used for static configuration.

*Description* This item provides the key identification. The TLS client selects the pre-

returns the key identification name back to the server.

upperMultiplicity = 1 CsmKey:

+destination

dependency: The callback function < Up\_TlsClientGetPskIdentity> is used if the ciphersuite defines pre-shared key but this parameter is not present.

transmitted by the TLS Server to provide its identification to the TLS client. The TLS client uses the same information to select the pre-shared key.

dependency: The callback function <Up\_TlsServerGetPskIdentityHint> is used if the ciphersuite defines pre-shared key but this parameter is not

209 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* --

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Provides the identity hint for a pre-shared key. This information is

*Pre-compile time* X All Variants

*Description* Defines the function name for the Up\_TlsClientGetPskIdentity() callback.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00281 :** 

*Type* EcucFunctionNameDef

*Parent Container* TcpIpTlsPskIdentity

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_TcpIp\_00279 :** 

*Parent Container* TcpIpTlsPskIdentity

*Type* EcucStringParamDef

*Name* TcpIpTlsPresharedKeyIdentityHint

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

present.

*Name* TcpIpTlsPskGetClientKeyIdentityFunc

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

210 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Post-build time* --

*Description* Defines the function name for the Up\_TlsServerGetPskIdentityHint()

*Pre-compile time* X All Variants

*Description* Defines the function name for the Up\_TlsServerGetPskIdentity () callback.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

query the key identity hint.

identification.

*Name* TcpIpTlsPskGetKeyIdentyHintFunc

callback. **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

dependency: This definition is needed if a pre-shared key ciphersuite is used and TcpIpTlsPresharedKeyIdentity configuration parameter is not present. In this case, the callback function will be used to query the key

dependency: This definition is needed if a pre-shared key ciphersuite is used and TcpIpTlsPresharedKeyGetKeyIdentityHint configuration

parameter is not present. In this case, the callback function will be used to

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00283 :** 

*Type* EcucFunctionNameDef

*Parent Container* TcpIpTlsPskIdentity

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_TcpIp\_00282 :** 

*Type* EcucFunctionNameDef

*Parent Container* TcpIpTlsPskIdentity

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Name* TcpIpTlsPskGetServerKeyIdentityFunc

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Post-Build Variant* 

dependency: This definition is needed if a pre-shared key ciphersuite is used and TcpIpTlsPresharedKeyIdentity configuration parameter is not present. In this case, the callback function will be used to query the key

dependency: Callback <Up\_Tls[Server|Client]GetPskIdentity> is used

*Description* Reference to a CSM key associated to the CSM job that performs the PRF

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

instead if this parameter is not present.

identification.

hash operation

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* TcpIpTlsPresharedKeyCsmKeyRef

**Tags:**

*Type* Symbolic name reference to [ CsmKey ]

*SWS Item* **ECUC\_TcpIp\_00280 :** 

*Parent Container* TcpIpTlsPskIdentity

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-210-0"></span>**10.3Published Information**

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

211 of 211 Document ID 617: AUTOSAR\_SWS\_TcpIp - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*