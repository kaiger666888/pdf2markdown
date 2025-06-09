ARP defensive processing

Editorial changes

Editorial changes

Introduction of IPsec

Final to published

editorial changes

requirements Editorial changes

requirements Editorial changes

Transition OFFLINE to ONLINE

 Add TcpIp\_IsConnectionReady() Minor corrections and clarifications

Introduction of IdsM (DRAFT)

Minor corrections and clarifications

 Minor corrections and clarifications Changed Document Status from

 Introduction of Transport Layer Security - TLS (DRAFT) ARP timing improvements

minor corrections / clarifications /

Clarifications and corrections of

Improvements for robustness

 Introduction of diagnostic features Clarifications and corrections of

1 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Document Change History**

**Document Title** Specification of TCP/IP Stack

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 617

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Support for transmission of

requirements Editorial changes

communication Support for Switch

Auto-Configuration

(CDD)

requirements Editorial changes

requirements Editorial changes

documentation

Initial Release

fragmented IPv4/IPv6 frames Clarifications and corrections of

Introduction of IPv6 for in-vehicle

Control/Configuration, Semi-Static

requirements and sequence charts

TcpIp generic upper layer support

Clarifications and corrections of

Clarifications and corrections of

 Added control functions for ARP Clarifications and corrections of

Removed chapter(s) on change

2 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

3 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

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

8 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Figure 1: Extended AUTOSAR Communication Stack.**

<span id="page-7-0"></span>**1 Introduction and functional overview**

Protocol data.

Ethernet Interface (EthIf) modules.

The AUTOSAR TCP/IP module offers functionality to send and receive Internet

The TCP/IP Stack (TCPIP) is located between the Socket Adaptor (SoAd) and the

9 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

DHCP Dynamic Host Configuration Protocol

IANA Internet Assigned Numbers Authority ICMP Internet Control Message Protocol

IETF Internet Engineering Task Force

IPsec Internet Protocol Security IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 MTU Maximum Transmission Unit NDP Neighbor Discovery Protocol PKI Public Key Infrastructure PRF Pseudo Random Function RNG Random Number Generator

SNI Server Name Identification

TLS Transport Layer Security TP Transport Protocol UDP User Datagram Protocol

TCP Transmission Control Protocol

SoAd Socket Adaptor

IP Internet Protocol

DHCPv4 Dynamic Host Configuration Protocol for Internet Protocol Version 4 DHCPv6 Dynamic Host Configuration Protocol for Internet Protocol Version 6

ICMPv4 Internet Control Message Protocol for Internet Protocol Version 4 ICMPv6 Internet Control Message Protocol for Internet Protocol Version 6

RSA Rivest-Shamir-Adleman. A method using public and private key for data

TCP/IP A family of communication protocols used in computer networks

encryption and decryption.

ARP Address Resolution Protocol DAD Duplicate Address Detection DEM Diagnostic Event Manager DET Default Error Tracer

ECC Elliptic Curve Cryptography ECU Electronic Control Unit EthIf Ethernet Interface EthSM Ethernet State Manager HSM Hardware Security Module HTTP HyperText Transfer Protocol

*Abbreviation / Acronym:*

10 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-9-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

[2] AUTOSAR Basis Software Mode Manager [AUTOSAR\\_SWS\\_BSWModeManager.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/01_Standard/AUTOSAR_SWS_BSWModeManager.pdf)

[AUTOSAR\\_EXP\\_LayeredSoftwareArchitecture.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/02_Auxiliary/AUTOSAR_EXP_LayeredSoftwareArchitecture.pdf)

[6] AUTOSAR General Specification for Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents** 

[3] AUTOSAR Socket Adaptor

[5] AUTOSAR SRS Ethernet [AUTOSAR\\_SRS\\_Ethernet.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/02_Auxiliary/AUTOSAR_SRS_Ethernet.pdf)

[AUTOSAR\\_SWS\\_SocketAdaptor.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/01_Standard/AUTOSAR_SWS_SocketAdaptor.pdf)

[4] AUTOSAR SRS BSW General [AUTOSAR\\_SRS\\_BSWGeneral.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0002/01_Standard/AUTOSAR_SRS_BSWGeneral.pdf)

AUTOSAR\_SWS\_BSWGeneral.pdf

[8] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[10] Specification of Key Manager AUTOSAR\_SWS\_KeyManager.pdf

<span id="page-9-3"></span>[11] AUTOSAR RS IPsecProtocol AUTOSAR\_RS\_IPsecProtocol.pdf

[12] IETF RFC 3927

[13] IETF RFC 1122

<http://tools.ietf.org/html/rfc3927>

<http://tools.ietf.org/html/rfc1122>

<span id="page-9-2"></span>**3.2 Related standards and norms**

[7] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[9] Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager.pdf

11 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[14] IETF RFC 826

[15] IETF RFC 894

[16] IETF RFC 791

[17] IETF RFC 815

[18] IETF RFC 4632

[19] IETF RFC 1112

[20] IETF RFC 792

[21] IETF RFC 1191

[22] IETF RFC 2131

[23] IETF RFC 768

[24] IETF RFC 793

[25] IETF RFC 5681

[26] IETF RFC 8200

[27] IETF RFC 4291

[28] IETF RFC 2464

[29] IETF RFC 6724

[30] IETF RFC 5722

<http://tools.ietf.org/html/rfc826>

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

<http://tools.ietf.org/html/rfc5681>

<http://tools.ietf.org/html/rfc8200>

http://tools.ietf.org/html/rfc4291

http://tools.ietf.org/html/rfc2464

http://tools.ietf.org/html/rfc6724

http://tools.ietf.org/html/rfc5722

12 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[31] IETF RFC 5095

[32] IETF RFC 4862

[33] IETF RFC 1981

[34] IETF RFC 4429

[35] IETF RFC 4443

[36] IETF RFC 4861

[37] IETF RFC 3315

[38] IETF RFC 4702

[39] IETF RFC 4704

[40] IETF RFC 6582

[41] IETF RFC 2132

[42] IETF RFC 5942

[43] IETF RFC 6437

[44] IETF RFC 2474

[45] IETF RFC 5246

[46] IETF RFC 4492

[47] IETF RFC 7525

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

https://tools.ietf.org/html/rfc4492

13 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<https://tools.ietf.org/html/rfc7525>

https://tools.ietf.org/html/rfc4279

https://tools.ietf.org/html/rfc7366

https://tools.ietf.org/html/rfc8446

https://tools.ietf.org/html/rfc8449

https://www.iana.org/assignments/bootp-dhcp-parameters/bootp-dhcp-

[https://www.iana.org/assignments/dhcpv6-parameters/dhcpv6-](https://www.iana.org/assignments/dhcpv6-parameters/dhcpv6-parameters.xhtml#dhcpv6-parameters-2)

[52] IANA DHCP Options

parameters.xhtml#options

[54] RfC 4301

[55] RfC 4302

[56] RfC 4303

[57] RfC 7296

[58] RfC 4304

[59] RfC 8221

[60] RfC 4478

[61] RfC 3706

[62] RfC 7427

[63] RfC 4543

[53] IANA DHCPv6 Options

https://tools.ietf.org/html/rfc4301

https://tools.ietf.org/html/rfc4302

https://tools.ietf.org/html/rfc4303

https://tools.ietf.org/html/rfc7296

https://tools.ietf.org/html/rfc4304

https://tools.ietf.org/html/rfc8221

https://tools.ietf.org/html/rfc3706

https://tools.ietf.org/html/rfc3706

https://tools.ietf.org/html/rfc3706

[parameters.xhtml#dhcpv6-parameters-2](https://www.iana.org/assignments/dhcpv6-parameters/dhcpv6-parameters.xhtml#dhcpv6-parameters-2)

[48] IETF RFC 4279

[49] IETF RFC 7366

[50] IETF RFC 8446

[51] IETF RFC 8449

14 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[64] RfC 4494

[65] RfC 4106

[66] RfC 4309

[67] RfC 6379

[68] RfC 8247

[69] RfC 7383

[70] ISO13400-2

https://tools.ietf.org/html/rfc4494

https://tools.ietf.org/html/rfc4106

https://tools.ietf.org/html/rfc4309

https://tools.ietf.org/html/rfc6379

https://tools.ietf.org/html/rfc8247

https://tools.ietf.org/html/rfc7383

15 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-14-0"></span>**4 Constraints and assumptions**

responsible for managing the used port numbers.

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementer's responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

Although a CDD interface is specified, allowing additional upper layer modules, a fanout of one socket to multiple upper layer modules is not intended to be supported.

A TLS implementation shall not support data compression or decompression.

This specification does not prescribe a certain physical layer or data rate.

The AUTOSAR TLS implementation has the following limitations:

No support for secure connection over UDP (e.g. for DTLS)

No session hash and extended master secret IETF RFC 7627

The AUTOSAR IPsec implementation has the following limitations:

 No support for dynamic "downgrading" of a TCP connection with an established TLS connection to a plain TCP connection (without TLS) Static TLS connection assignment is bound to the port configuration of the server. Thus, using different TLS settings for different connections (possibly originating from different clients) to the same server port is not possible.

IPsec in "tunnel mode" is not supported right now. Transport mode only.

Session renegotiation shall not be supported.

No support for TLS versions lower than 1.2.

No client Hello padding extension IETF RFC7685

No support of FQDN

 IPv6 is not supported Multicast is not supported

No restrictions.

<span id="page-14-2"></span>**4.2 Applicability to car domains**

<span id="page-14-1"></span>**4.1 Limitations**

16 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-15-0"></span>**5 Dependencies to other modules**

<span id="page-15-3"></span>EthSM about communication mode changes.

<span id="page-15-2"></span>The Ethernet Interface is the lower layer module of the TcpIp module.

<span id="page-15-4"></span>The Socket Adaptor is the upper layer module of the TcpIp module.

The Ethernet State Manager controls the communication mode of the TcpIp module by requesting communication modes from the TcpIp module. TcpIp notifies the

The Key Manager module provides operations for certificate handling for the TLS and

The crypto service manager allows to perform crypto job and key operations used by

<span id="page-15-1"></span>**5.1 EthIf**

**5.2 EthSM**

**5.4 KeyM**

**5.5 CSM**

<span id="page-15-5"></span>IPsec sub module.

the TLS and IPsec sub module.

**5.3 Socket Adaptor**

17 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-16-0"></span>**5.6 File structure**

<span id="page-16-1"></span>**5.6.1 Code file structure**

<span id="page-16-2"></span>**5.7 Version check**

18 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-17-0"></span>**6 Requirements traceability**

RS\_IPSEC\_00004 The Internet Key Exchange

RS\_IPSEC\_00010 IKEv2 shall support

RS\_IPSEC\_00011 IKEv2 shall support a

RS\_IPSEC\_00014 IKEv2 shall support

RS\_IPSEC\_00013 IKEv2 shall support dead

RS\_IPSEC\_00021 All algorithms which are

RS\_IPSEC\_00022 IPsec's Security Policy

RS\_IPSEC\_00023 IPsec's Security Policy

RS\_IPSEC\_00025 IPsec's Peer Authorization

X.509v3

negotiations

RS\_IPSEC\_00027 It shall be possible to

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00452 Classification of runtime errors

SRS\_Eth\_00016 ICMPv4 shall be

IETF RFC 7296

and rekeying

peer detection

digital signatures

and port ranges

(IKEv2) Protocol shall be supported according to

periodic reauthentication

seamless handover of exchanged keys

authentication based on X.509v3 certificates with

classified as "MUST" in IETF RFC 8247 shall be supported by IKEv2

Database (SPD) shall be configurable for IPs, IP ranges, protocols, ports

Database (SPD) default behavior shall be BYPASS

Database (PAD) shall be configurable for use with

define the priority order of the algorithms used by IKEv2 during the IKE\_INIT

Software Modules shall check passed API parameters for validity

implemented according to

IETF RFC 792

**Requirement Description Satisfied by**

RS\_Ids\_00810 Basic SW security events SWS\_TCPIP\_00361, SWS\_TcpIp\_00362

SWS\_TCPIP\_00353

SWS\_TCPIP\_00355

SWS\_TCPIP\_00355

SWS\_TCPIP\_00355

SWS\_TCPIP\_00356

SWS\_TCPIP\_00353

SWS\_TCPIP\_00357

SWS\_TCPIP\_00357

SWS\_TCPIP\_00356

SWS\_TCPIP\_00358

SWS\_TCPIP\_00147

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

SWS\_TCPIP\_00254

19 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

SWS\_TCPIP\_00229

SWS\_TCPIP\_00063

SWS\_TCPIP\_00265

SRS\_Eth\_00019 TCP and UDP related

SRS\_Eth\_00045 TCPIP automatic IP

implemented

SRS\_Eth\_00065 An API shall be available to

SRS\_Eth\_00066 An API shall be available to

SRS\_Eth\_00087 Semi-Static Auto-

SRS\_Eth\_00090 The Neighbor Discovery

SRS\_Eth\_00091 The Optimistic Duplicate

SRS\_Eth\_00092 The IPv6 Addressing

SRS\_Eth\_00097 The Path MTU Discovery

SRS\_Eth\_00098 ICMPv6 shall be

options field

Configuration

Protocol shall be

IETF RFC 4861

for IPv6 shall be

IETF RFC 4429

IETF RFC 4291

for IPv6 shall be

IETF RFC 1981

IETF RFC 4443

SRS\_Eth\_00103 TcpIp shall support generic upper layers

SRS\_Eth\_00109 TCP shall support the

SRS\_Eth\_00110 The Relationship between

Architecture shall be implemented according to

implemented according to

Address Detection (DAD)

implemented according to

implemented according to

implemented according to

Nagle algorithm according

Links and Subnet Prefixes

to IETF RFC 896

requirement specified in IETF RFC 1122 shall be

address assignment

fill DHCP options field

read any received DHCP

SRS\_Eth\_00088 DHCP Server SWS\_TCPIP\_00058, SWS\_TCPIP\_00200

SWS\_TCPIP\_00260, SWS\_TCPIP\_00261, SWS\_TCPIP\_00262, SWS\_TCPIP\_00266, SWS\_TCPIP\_00370, SWS\_TCPIP\_00371

SWS\_TCPIP\_00255, SWS\_TCPIP\_00256, SWS\_TCPIP\_00257, SWS\_TCPIP\_00258,

SWS\_TCPIP\_00284, SWS\_TCPIP\_00285, SWS\_TCPIP\_00286, SWS\_TCPIP\_00287, SWS\_TCPIP\_00288, SWS\_TCPIP\_00289, SWS\_TCPIP\_00290, SWS\_TCPIP\_00291, SWS\_TCPIP\_00292, SWS\_TCPIP\_00293, SWS\_TCPIP\_00294, SWS\_TCPIP\_00295,

SWS\_TCPIP\_00325, SWS\_TCPIP\_91013, SWS\_TCPIP\_91014, SWS\_TCPIP\_91015

SWS\_TCPIP\_00300, SWS\_TCPIP\_00302

SWS\_TCPIP\_00300, SWS\_TCPIP\_00329

SWS\_TCPIP\_00259

SWS\_TCPIP\_00296

SWS\_TCPIP\_00311

SWS\_TCPIP\_00326

SWS\_TCPIP\_00327

SWS\_TCPIP\_00304

SWS\_TCPIP\_00325

SWS\_TCPIP\_00352

SWS\_TCPIP\_00352

20 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

shall be considered according to IETF RFC

modules shall report relevant runtime errors from the used protocols

access to measurement

ciphersuites for TLS

connections that can be opened in parallel shall be

length shall be configurable

mapping shall be possible using custom software.

basic requirements as defined in IETF RFC 5246 for version 1.2 or higher

curve cryptography as defined in IETF RFC 4492

support at least one ciphersuite as defined in

of pre-shared keys as defined in IETF RFC 4279

for the Internet Protocol shall be implemented according to IETF RFC

Header (AH) shall be implemented according to

IETF RFC 4302

ISO13400-2.

SRS\_Eth\_00141 TLS shall support the use

SRS\_Eth\_00142 The Security Architecture

4301

SRS\_Eth\_00143 The IP Authentication

communication (DoIP) shall

connections

configurable

SRS\_Eth\_00136 The size of a TLS fragment

SRS\_Eth\_00138 TLS shall support at least

SRS\_Eth\_00139 TLS shall support elliptic

SRS\_Eth\_00140 TLS for diagnostic

counter values

unexpected communication

5942

patterns

SRS\_Eth\_00111 Robustness against

SRS\_Eth\_00112 Ethernet-related BSW

SRS\_Eth\_00129 The TCPIP shall support

SRS\_Eth\_00134 Configuration of

SRS\_Eth\_00135 The number of TLS

SRS\_Eth\_00137 PSK Identity to PSK

SWS\_TCPIP\_00352

SWS\_TCPIP\_00352

21 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

SRS\_Eth\_00144 IP Encapsulating Security

SRS\_Eth\_00145 The Internet Key Exchange

Payload (ESP) shall be implemented according to

(IKEv2) Protocol shall be implemented according to

IETF RFC 4303

IETF RFC 7296

22 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Figure 2: TCP/IP Architecture Overview**

<span id="page-21-3"></span>[SWS\_TCPIP\_00052]⌈ The TCP/IP stack shall consist of sub modules implementing

The TcpIp module supports a variety of different use case, not all of them are

Scalability Class 3: IPv4 and IPv6 (Dual Stack) – In-Vehicle and Diagnostic

The following protocols shall be available in the respective Scalability Class:

Scalability Class 1: IPv4 – In-Vehicle and Diagnostic Communication Scalability Class 2: IPv6 – In-Vehicle and Diagnostic Communication

required by each user. In order to achieve a scalable TcpIp Stack the protocols shall

<span id="page-21-1"></span>specific functionalities defined in the subchapters below. ⌋()

be grouped according to the following scalability classes:

**7.1 System Scalability**

Communication

<span id="page-21-2"></span>**7.1.1 Background & Rationale**

<span id="page-21-0"></span>**7 Functional specification**

[Figure 2](#page-21-3) provides an architecture overview of the AUTOSAR TCP/IP stack. The TCP/IP stack consists of the sub modules within the red box. Furthermore the interaction with other AUTOSAR modules (beside Dem and Det) is shown.

AUTOSAR CP R22-11

KSF

23 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Feature

**IPv4-Global Communication Feature Group**:

**IPv6-Global Communication Feature Group:**

Path MTU Discovery

 Path MTU Discovery IPv6 Anycasts Addresses NDP Redirect Messages

**Special Features Group:**

**Security Features Group:**

DHCP Server

<span id="page-22-0"></span>**7.1.2 Requirements**

 TLS IPsec

*The following features are available for Scalability Classes 1 and 3.*

*The following features are available for Scalability Classes 2 and 3.*

*The following features are available for Scalability Classes 1, 2 and 3.*

*The following features are available for Scalability Classes 1, 2 and 3.*

Scalability

IPv4 ARP ICMPv4 DHCPv4 Auto-IP UDP TCP IPv6 NDP ICMPv6 DHCPv6

**Figure 3: TcpIp Scalability Classes**

<span id="page-22-1"></span>In addition to the scalability classes, the following Feature Groups allow a more finegrained selection of optional features to address the specific needs of certain ECUs.

Class 1

Scalability

Class 2

Scalability

Class 3

24 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00148]⌈ The TcpIp module for IPv4 – In-Vehicle and Diagnostic Communication (Scalability class 1) shall support the features listed in [Figure 3:](#page-22-1) 

[SWS\_TCPIP\_00149]⌈ The TcpIp module for IPv6 – In-Vehicle and Diagnostic Communication (Scalability class 2) shall support the features listed in [Figure 3:](#page-22-1) 

[SWS\_TCPIP\_00150]⌈ The TcpIp module for IPv4 and IPv6 (Dual Stack) – In-Vehicle and Diagnostic Communication (Scalability class 3) shall support the features listed

The Internet Protocol (IP) is the main protocol of the TCP/IP stack and is responsible for delivering datagrams from a source host identified by the source address to one or multiple destination hosts identified by the destination address. IP hides the

[SWS\_TCPIP\_00053]⌈ The TcpIp shall implement the Internet Protocol as defined in

[SWS\_TCPIP\_00095]⌈ The TcpIp shall encapsulate IP packets in Ethernet frames

[SWS\_TCPIP\_00096]⌈ The TcpIp shall support the identification of the network an IP address belongs to, by using a network mask (prefix) in addition to the IP address

requirements specified by IETF RFC 1122, section 3.2.1.1 (Version number), 3.2.1.2

[SWS\_TCPIP\_00097]⌈ The TcpIp shall be able to transmit IP datagrams to a group of hosts identified by a single IP destination address (multicast address) according to

[SWS\_TCPIP\_00102]⌈ The TcpIp shall fulfill the Internet Protocol related

(Checksum), 3.2.1.3 (Addressing), 3.2.1.7 (TTL), and 3.3.2 (Reassembly).⌋()

[TcpIp Scalability Classes,](#page-22-1) column Scalability Class 1.⌋()

[TcpIp Scalability Classes,](#page-22-1) column Scalability Class 2.⌋()

<span id="page-23-0"></span>**7.2 Internet Protocol Version 4**

connectionless packet delivery protocol.

IETF RFC 791 (Internet Protocol of version 4).⌋()

according to IETF RFC 4632, section 3.1.⌋()

IETF RFC 1112, section 4, 6.2, and 6.4.⌋()

<span id="page-23-1"></span>**7.2.1 Internet Protocol (IPv4)**

according to IETF RFC 894.⌋()

in [Figure 3: TcpIp Scalability Classes,](#page-22-1) column Scalability Class 3.⌋()

underlying physical network interface, is an unreliable, best-effort, and

25 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00098]⌈ The TcpIp shall be able to receive multicast IP datagrams identified by a single IP destination address (multicast address) according to IETF

[SWS\_TCPIP\_00054]⌈ The TcpIp shall be able to reassemble incoming datagrams

that are fragmented according to IETF RFC 815 (IP Datagram Reassembly

[SWS\_TCPIP\_00231]⌈ The TcpIp shall fragment oversized IPv4 frames before transmission according to the description in IETF 791 Section Fragmentation and

[SWS\_TCPIP\_00055]⌈ The TcpIp shall discover the maximum transmission unit

[SWS\_TCPIP\_00056]⌈ The TcpIp shall implement the Address Resolution Protocol

[SWS\_TCPIP\_00090]⌈ The TcpIp shall limit the number of ARP table (address resolution cache) entries to the number specified by the configuration parameter

[SWS\_TCPIP\_00091]⌈ The TcpIp shall remove entries of the ARP table if they are

TcpIpArpTableEntryTimeout. If TcpIpArpTableEntryTimeout is set to **INF**, the TcpIp

[SWS\_TCPIP\_00092]⌈ If TcpIpArpDefensiveProcessing is set to FALSE, the TcpIp shall use the information from each received IP packet to update the ARP table in

[SWS\_TCPIP\_00142]⌈ The TcpIp shall call <Up\_PhysAddrTableChg>() directly after

(a) If TcpIp adds a new entry or updates an existing one, the parameter valid shall be set to TRUE and the parameters IpAddrPtr and PhysAddrPtr shall be set

not used for the timeout specified by the configuration parameter

module shall never remove entries from the ARP table.⌋()

<span id="page-24-0"></span>(MTU) for a path as defined in IETF RFC 1191 (Path MTU Discovery).⌋()

**7.2.2 Address Resolution Protocol (ARP)**

(ARP) as defined in IETF RFC 826.⌋()

addition to received ARP packets.⌋()

according to the new or updated entry.

each ARP table change:

TcpIpArpTableSizeMax.⌋()

RFC 1112, section 4 and 7.2 (excluding the requirement for IGMP).⌋()

Algorithms).⌋()

Reassembly.⌋()

26 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

(b) In case TcpIp removes an entry, valid shall be set to FALSE and the parameters IpAddrPtr and PhysAddrPtr shall be set according to the removed entry.⌋()

[SWS\_TCPIP\_00350]⌈After the transmission of an ARP request the TcpIp shall skip

[SWS\_TCPIP\_00351]⌈ The TcpIp shall process received ARP packets either directly

[SWS\_TCPIP\_00093]⌈ On assignment of a new IP address the TcpIp shall send a configurable number (TcpIpArpNumGratuitousARPonStartup) of gratuitous ARP

announcements shall be timed according to IETF RFC 5227 section 2.3. Announcing

[SWS\_TCPIP\_00370]⌈ If TcpIpArpDefensiveProcessing is set to TRUE, the ARP shall silently discard all received ARP packets that have not been requested by a

[SWS\_TCPIP\_00371]⌈ If TcpIpArpDefensiveProcessing is set to TRUE, the ARP shall skip the update of the ARP table upon processing received Gratuitous ARP

[SWS\_TCPIP\_00057]⌈ The TcpIp shall support the dynamic configuration of IPv4 Link Local addresses as defined in IETF RFC 3927 (Dynamic Configuration of IPv4

[SWS\_TCPIP\_00059]⌈ The TcpIp shall support the transmission and reception of Internet Control Message Protocol (ICMPv4) messages as defined in IETF RFC 792

**7.2.3 Dynamic Configuration of IPv4 Link-Local Addresses (Auto-IP)**

the transmission of any further ARP requests to the same destination within a duration of TcpIpArpRequestTimeout seconds, according to the mechanism to prevent ARP flooding described in IETF RFC 1122, section 2.3.2.1 ARP Cache

within the context of the TcpIp\_RxIndication or the first subsequent

replies according to IETF RFC 2002, section 4.6, second indent. These

previously transmitted ARP request.⌋(SRS\_Eth\_00111)

**7.2.4 Internet Control Message Protocol (ICMPv4)**

(Internet Control Message Protocol in version 4).⌋()

Validation.⌋()

an Address.⌋()

TcpIp\_MainFunction.⌋()

<span id="page-25-0"></span>packets.⌋( SRS\_Eth\_00111)

<span id="page-25-1"></span>Link-Local Addresses).⌋()

27 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00158]⌈ The TcpIp shall support the Path MTU Discovery for IPv6 as defined in IETF RFC 1981 (Path MTU Discovery for IP version 6). If the max. MTU is

used, the Path MTU Discovery shall not try to increase the value.⌋()

[SWS\_TCPIP\_00277]⌈ The TcpIp shall only reply to ICMPv4 Echo Request

handled by the TcpIp directly.⌋(SRS\_Eth\_00016)

**7.3 Internet Protocol Version 6**

in light of this security concern.⌋()

Autoconfiguration).⌋()

*Note:* For example, if the TcpIp replies to an ICMP echo request

<span id="page-26-0"></span><Up>\_IcmpMsgHandler() is not called for this message.

(Transmission of IPv6 Packets over Ethernet Networks).⌋()

(SRS\_Eth\_00016)

supported.⌋()

Messages if they are valid and TcpIpIcmpEchoReplyEnabled is set to TRUE.⌋

[SWS\_TCPIP\_00297]⌈ If a TcpIpIcmpMsgHandler is configured, the TcpIp shall call the respective <Up>\_IcmpMsgHandler() if an ICMPv4 message is received and not

[SWS\_TCPIP\_00153]⌈ The TcpIp shall support the frame format for transmission of IPv6 packets and the method of forming IPv6 link-local addresses and statelessly autoconfigured addresses on Ethernet networks as defined in IETF RFC 2464

[SWS\_TCPIP\_00156]⌈ The TcpIp shall support the IETF RFC 5095 (Deprecation of

[SWS\_TCPIP\_00157]⌈ The TcpIp shall support the section 5.1. Node Configuration

Variables, section 5.3. Creation of Link-Local Addresses, section 5.4, Duplicate Address Detection, section 5.5 Creation of Global Addresses and section 5.6 Configuration Consistency of the IETF RFC 4862 (IPv6 Stateless Address

[SWS\_TCPIP\_00154]⌈ The TcpIp shall support the source address selection algorithm as defined in IETF RFC 6724 (Default Address Selection for Internet Protocol Version 6 (IPv6)). Only section 5 Source Address Selection shall be

Type 0 Routing Headers in IPv6). The functionality provided by IPv6's Type 0 Routing Header can be exploited in order to achieve traffic amplification over a remote path for the purposes of generating denial-of-service traffic. This document updates the IPv6 specification to deprecate the use of IPv6 Type 0 Routing Headers,

28 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00159]⌈ The TcpIp shall support the Duplicate Address Detection as

defined in IETF RFC 4429 (Optimistic Duplicate Address Detection (DAD) for IPv6).⌋

[SWS\_TCPIP\_00160]⌈ The TcpIp shall support the basic IPv6 header and the initially defined IPv6 extension headers and options as defined in IETF RFC 8200 (Internet

[SWS\_TCPIP\_00161]⌈ The TcpIp shall support the reception and reassembly of fragmented IPv6 frames according to IETF RFC 8200 Section 4.5 Fragment Header.

[SWS\_TCPIP\_00155]⌈ The TcpIp shall support the section 4, first paragraph of the IETF RFC 5722 (Handling of Overlapping IPv6 Fragments). The IETF RFC 5722 demonstrates the security issues associated with allowing overlapping fragments and updates the IPv6 specification to explicitly forbid overlapping fragments (transmission

[SWS\_TCPIP\_00232]⌈ The TcpIp shall fragment oversized IPv6 frames before

[SWS\_TCPIP\_00162]⌈ The TcpIp shall support the section 2, IPv6 Addressing of IETF RFC 4291 (IP Version 6 Addressing Architecture) excluding Section 2.6.

Anycast Addresses. Section 2.8 A Node's Required Addresses shall be limited to the

[SWS\_TCPIP\_00269]⌈ The TcpIp shall support the Section 2.6. Anycast Addresses

<span id="page-27-1"></span>of IETF RFC 4291 (IP Version 6 Addressing Architecture).⌋(SRS\_Eth\_00092)

[SWS\_TCPIP\_00163]⌈ The TcpIp shall support the Internet Control Message

(ICMPv6) for the Internet Protocol Version 6 (IPv6) Specification).⌋()

Protocol Version 6 as defined in IETF RFC 4443 (Internet Control Message Protocol

transmission according to IETF RFC 8200 Section 4.5 Fragment Header.⌋()

node requirements for host only.⌋(SRS\_Eth\_00092)

**7.3.2 Internet Control Message Protocol (ICMPv6)**

<span id="page-27-0"></span>()

⌋()

and reception).⌋()

**7.3.1 Internet Protocol (IPv6)**

Protocol, Version 6 (IPv6) Specification).⌋()

29 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00278]⌈ The TcpIp shall only reply to ICMPv6 Echo Request

not handled by the TcpIp directly.⌋(SRS\_Eth\_00098)

<span id="page-28-0"></span><Up>\_IcmpMsgHandler() is not called for this message.

**7.3.3 Neighbor Discovery Protocol (NDP)**

Host Specification.⌋(SRS\_Eth\_00090)

Solicitations.⌋*(SRS\_Eth\_00111)*

*(SRS\_Eth\_00090)*

the number specified by the configuration parameter

*Note:* For example, if the TcpIp replies to an ICMPv6 echo request

(SRS\_Eth\_00098)

Messages if they are valid and TcpIpIcmpV6EchoReplyEnabled is set to TRUE.⌋

[SWS\_TCPIP\_00298]⌈ If a TcpIpIcmpV6MsgHandler is configured, the TcpIp shall call the respective <Up>\_IcmpMsgHandler() if an ICMPv6 message is received and

[SWS\_TCPIP\_00164]⌈ The TcpIp shall support the Neighbor Discovery protocol for

[SWS\_TCPIP\_00281]⌈ The TcpIp shall support the handling of redirect messages as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6)) Section 8.3.

[SWS\_TCPIP\_00261]⌈ If TcpIpNdpDefensiveProcessing is set to TRUE, the NDP shall silently discard all received Neighbor Advertisements that have not been requested by a previously transmitted Neighbor Solicitation. ⌋*(SRS\_Eth\_00111)*

[SWS\_TCPIP\_00262]⌈ If TcpIpNdpDefensiveProcessing is set to TRUE, the NDP shall skip the update of the Neighbor Cache upon processing received Neighbor

[SWS\_TCPIP\_00263]⌈ The TcpIp shall limit the number of neighbor cache entries to

[SWS\_TCPIP\_00264]⌈ In case the neighbor cache is full and a new entry shall be

TcpIpNdpMaxNeighborCacheSize ([[\[ECUC\\_TcpIp\\_00129\]](#page-200-0)])⌋*(SRS\_Eth\_00090)*

added, the TcpIp shall drop the oldest entry to be able to add the new entry⌋

IP Version 6 as defined in IETF RFC 4861 (Neighbor Discovery for IP version 6 (IPv6)) except the sections 4.5 Redirect Message Format, 6.2. Router Specification, 7.2.8. Proxy Neighbor Advertisements and 8. Redirect Function.⌋(SRS\_Eth\_00090)

30 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00265]⌈ The TcpIp shall adhere to the rules defined in IETF RFC 5942 - Section 4 "Host Rules" and shall use the updated definition of "on-link" according to

[SWS\_TCPIP\_00165]⌈ If a packet shall be transmitted to a remote host and the link

[SWS\_TCPIP\_00352] ⌈TcpIp shall support IPsec according to AUTOSAR foundation

[SWS\_TCPIP\_00353] ⌈IKEv2 shall be implemented according to IETF RFC 7296 and RS\_IPSEC\_00021 with the limitations defined in RS\_IPSEC\_00004. IKEv1 shall not

Note: To ensure that IKEv2 is interoperable with the IETF IPsec standards in general and resolve any ambiguities, the open source IPsec implementation strongSwan

[SWS\_TCPIP\_00355] ⌈The general IKEv2 connection configuration, e.g. connection

configured via the settings in the container "IKEConnections". ⌋(RS\_IPSEC\_00010,

[SWS\_TCPIP\_00356] ⌈The IKEv2 certificates used for for authentication with other IKEv2 nodes may be configured via the settings in the container "*IKECertificates*" and

connections shall be protected by IPsec and by which protections, may be configured

IpSecPriority is used to establish the order in which the SpdEntries are checked. The

[SWS\_TCPIP\_00357] ⌈The security policy database, which defines which

via the settings in the container "*TcpIpSpdEntry*" and "*TcpIpIpSecPriority*". The

first successful rule match will be executed, disregarding all lower priority rules.⌋

[SWS\_TCPIP\_00358] ⌈The priority of proposed algorithms for IKEv2 handshakes

may be configured in the container "*IKEIkeSaProposal*". ⌋(RS\_IPSEC\_00027)

lifetime and re-keying / re-authentication timeouts, dead peer detection, may be

RS\_IPsecProtocol [\[11\].](#page-9-3)⌋(SRS\_Eth\_00142, SRS\_Eth\_00143, SRS\_Eth\_00144,

layer address does not exist in the Neighbor Cache, the TcpIp shall queue this packet according to IETF RFC 4861, section 7.2.2. Sending Neighbor Solicitations,

<span id="page-29-0"></span>5th paragraph and transmit the packet when the address has been resolved.⌋()

IETF RFC 5942 - Section 6 "Updates to RFC 4861".⌋*(SRS\_Eth\_00110)*

**7.4 Internet Protocol Security (IPsec)**

be supported. ⌋(RS\_IPSEC\_00004, RS\_IPSEC\_00021)

"*IKECertificate*". ⌋(RS\_IPSEC\_00014, RS\_IPSEC\_00025)

(strongswan.org) is used as reference.

RS\_IPSEC\_00011, RS\_IPSEC\_00013)

(RS\_IPSEC\_00022, RS\_IPSEC\_00023)

SRS\_Eth\_00145)

31 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00061]⌈ The TcpIp shall implement the Transmission Control Protocol

(TCP) as defined in IETF RFC 793 (Transmission Control Protocol)⌋()

[SWS\_TCPIP\_00099]⌈ The TcpIp shall maintain a table of local IP addresses, which can be assigned to an EthIf controller during runtime according to the configuration

[SWS\_TCPIP\_00100]⌈ In case no TcpIpStaticAddressConfig is provided, the TcpIp

[SWS\_TCPIP\_00130]⌈ The Local IP address used for a socket is specified via

started, TcpIp shall check the NvMBlock (*see* [\[ECUC\\_TcpIp\\_00184\]](#page-225-1)) for a valid IP address. If a valid address is present, TcpIp shall assign this address as if it was a static address. If no valid address is present, TcpIp shall start the respective IP address assignment method related to the TcpIpAddrAssignment. Once the procedure is complete, TcpIp shall store the new address in the NvMBlock.⌋

[SWS\_TCPIP\_00060]⌈ The TcpIp shall implement the User Datagram Protocol

[SWS\_TCPIP\_00103]⌈ The TcpIp shall fulfill the UDP related requirements specified by IETF RFC 1122, section 4.1.3.1 (Ports), 4.1.3.4 (UDP Checksums), and 4.1.3.6

(UDP) as defined in IETF RFC 768 (User Datagram Protocol).⌋()

[SWS\_TCPIP\_00219]⌈ If a TcpIpAddrAssignment configured with TCPIP\_STORE is

Note: Each entry of the local IP address table is uniquely identified by the

container TcpIpLocalAddr (including its subcontainers).⌋()

shall enable to specify a multicast IP address during runtime via

<span id="page-30-0"></span>**7.5 IP Based Protocols**

<span id="page-30-1"></span>**7.5.1 Local Address Table**

configuration parameter TcpIpAddrId.

TcpIp\_RequestIpAddrAssignment(). ⌋()

**7.5.2 User Datagram Protocol (UDP)**

<span id="page-30-3"></span>**7.5.3 Transmission Control Protocol (TCP)**

TcpIp\_Bind().⌋()

<span id="page-30-2"></span>(*SRS\_Eth\_00087*)

(Invalid Addresses).⌋()

32 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00104]⌈ The TcpIp shall fulfill the TCP related requirements specified by IETF RFC 1122, section 4.2.2.3 (Window Size), 4.2.2.5 (TCP Options), 4.2.2.6 (MSS), 4.2.2.7 (Checksum), 4.2.2.9 (Initial sequence number selection), 4.2.2.10 (Simultaneous Open Attempts), 4.2.2.11 (Recovery from Old Duplicate SYN),

(Retransmission Timeout), 4.2.2.16 (Managing the Window), 4.2.2.17 (Probing Zero Windows), 4.2.2.18 (Passive OPEN Calls), 4.2.2.19 (TTL), 4.2.3.2 (delayed ACK),

[SWS\_TCPIP\_00062]⌈ The TcpIp shall support the Window and Acknowledgment

[SWS\_TCPIP\_00063]⌈ The TcpIp shall implement the Nagle Algorithm as defined in

[SWS\_TCPIP\_00064]⌈ The TcpIp shall implement the congestion control strategies slow-start, congestion avoidance, fast retransmit and fast recovery as defined in IETF

[SWS\_TCPIP\_00168]⌈ The TcpIp shall support the specific algorithm for responding

Modification to TCP's Fast Recovery Algorithm).The modification shall only be used if

[SWS\_TCPIP\_00300] ⌈TcpIp shall support the Transport Layer Security for TCP

At least those parts from IETF RFC5246 need to be implemented that are required for a basic and compatible interoperability with other nodes without any optional

communication according to IETF RFC5246, at least chapters 7 and 8.⌋

to partial acknowledgments as defined in IETF RFC 6582 (The NewReno

4.2.2.13 (Closing a Connection, excluding "half-duplex close"), 4.2.2.15

4.2.3.6 (TCP Keep Alive), and 4.2.3.10 (Remote Address Validation).⌋()

Strategies in TCP as defined in ETF RFC 1122:

4.2.3.4 When to Send Data.⌋()

<span id="page-31-0"></span>**7.5.4 Transport Layer Security (TLS)**

(SRS\_Eth\_00138, SRS\_Eth\_00140)

RFC 5681.⌋()

extensions.

 4.2.3.1 Retransmission Timeout Calculation 4.2.3.2 When to Send an ACK Segment 4.2.3.3 When to Send a Window Update

IETF RFC 1122: 4.2.3.4 When to Send Data.⌋*(SRS\_Eth\_00109)*

the Fast Recovery strategy of IETF RFC 5681 is enabled.⌋()

33 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

The TLS implementation must support at least one ciphersuite that corresponds to

the DoIP specification ISO13400-2 so that an upper layer is able to connect such a

[SWS\_TCPIP\_00301] ⌈Further recommendation according to IETF RFC 7525 for a

[SWS\_TCPIP\_00302] ⌈TLS connection requests with TLS version lower than 1.2 (IETF RFC5246) shall be disregarded respectively rejected with an alert. Thus, no backward compatibility handling to TLS versions lower than TLS 1.2 as described in

IETF RFC5246, App. E shall be implemented or supported.⌋(SRS\_Eth\_00138)

TLS\_VERSION\_V13, then TLS V1.3 shall be the preferred protocol version. Only if this fails and ciphersuites for TLS V1.2 are also assigned to the TLS connection, then

Info: If the TLS connection does not contain ciphersuites for TLS V1.3, then the

[SWS\_TCPIP\_00303] ⌈ Session renegotiation shall be discarded by AUTOSAR TLS

The KeyExchange algorithms as described in section 7.4.7 and section 8 of IETF RFC5246 depend on the ciphersuites. The necessary CSM jobs for key exchange

[SWS\_TCPIP\_00304] ⌈ If ciphersuites for TLS include support for elliptic curves then

At least, the corresponding Key Exchange algorithms according to section 2 of IETF RFC 4492 have to be implemented such as ECDHE. Extensions according to section 5 only have to be supported if certificates with respective elliptic curve parameters

If the TLS connection references TlsCiphersuiteDefinition of type

a downgrade operation to TLS V1.2 shall be allowed.

handshake shall be initiated indicating TLS V1.2 protocol.

are therefore referenced in the ciphersuite configuration.

mandatory parts of IETF RFC 4492 shall be supported accordingly.

secure TLS implementation shall be considered.⌋()

[SWS\_TCPIP\_00346] ⌈

implementation.

⌋(SRS\_Eth\_00139)

are expected to be used.

[SWS\_TCPIP\_00329] ⌈

socket to a diagnostic communication.

⌋

⌋()

34 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Note: A typical approach to dynamically assign a TLS connection to a socket is during the channel set-up before a socket connection has been established. However, it shall also be possible to perform this operation after the socket connection has been established. This might be useful starting with plain text

[SWS\_TCPIP\_00305] ⌈ The TLS connection shall have a configuration parameter that defines if the socket is used for TLS client or TLS server communication from the

[SWS\_TCPIP\_00306] ⌈ A TLS connection that is used for TLS server requires a

In the configuration, TLS connections can be collected in TlsConnectionGroups. If one TLS connection in a group is already active, another TLS connection of the same group shall not be activated. In other words, only one TLS connection of a group shall be active at the same time. This allows to define exclusive resources for a TLS connection group and resources for TLS connections in the same group can be

[SWS\_TCPIP\_00315] ⌈ A TLS Server shall request client authentication if the selected TLS connection is configured accordingly (i.e. the config parameter *TcpIpTlsUseClientAuthenticationRequest* is set to TRUE). In this case, a local

If *TcpIpTlsUseSecurityExtensionRecordSizeLimit* is set to TRUE then the

between TLS server and client according to IETF RFC 8449, chapter 4.1.

The assignment of TLS connections to TCP sockets is either based on static

configuration (static TLS connection assignment) or done dynamically by means of

[SWS\_TCPIP\_00307] ⌈ In dynamic TLS connection assignment a TLS connection

TCPIP\_PARAMID\_TLS\_CONNECTION\_ASSIGNMENT. The ParameterValue of the

record\_size\_limit extension shall be used to negotiate the max. fragment length

certificate with its private key is also required for a TLS client and shall be provided to

⌋(SRS\_Eth\_00140)

node's perspective.⌋()

⌋()

shared.

⌋()

⌋()

⌋()

[SWS\_TCPIP\_00349] ⌈

reference to a local certificate with its private key.

the server on demand during the TLS handshake.

an API call (dynamic TLS connection assignment).

TcpIp\_ChangeParameter() with the ParameterId

shall be assigned to a TCP socket through a function call to

function provides a reference to a TLS connection for this socket.

35 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

For static TLS connection assignment the TCP server shall check its local port

Note: This approach rules out use cases where one server uses different TLS settings (including not using TLS at all) for different remote sockets but the same

configuration when the SYN frame is received. If the TLS port configuration matches

communication and later on switching to TLS encrypted communication to

TcpIp\_ChangeParameter() shall initiate the TLS handshake as follows:

The successful completion of the TLS handshake is signaled according to

[SWS\_TCPIP\_00308] ⌈ For static TLS connection assignment a port and optionally an address is defined for at least one TLS connection, TCP shall check during TCP SYN (either reception or transmission of SYN) if a port assignment is available for any TLS connection and if this TLS connection is not in use. If so, the TCP shall check the ports and automatically assign this TLS connection to the socket if a port

For static TLS connection assignment the TCP client shall check its remote port configuration when the SYN frame will be transmitted. If the TLS port configuration

Note: This approach rules out use cases where one client uses different TLS settings (including not using TLS at all) for different local sockets when connecting to the same remote listening socket. However, having one client connecting to the same remote listening socket via different local sockets using different TLS settings is

matches it shall assign the corresponding TLS connection to the socket.

deemed an exotic use case and is thus deliberately not supported.

it shall assign the corresponding TLS connection to the socket.

a TLS Client shall start sending a ClientHello message.

For dynamic TLS connection assignment via TcpIp\_ChangeParameter(), the call to

a TLS Server shall wait for a ClientHello as the next message on this socket.

after that TcpIp shall no longer pass on plain messages to upper or lower layer

accomplish for e.g. a STARTTLS operation.

but pass it on to TLS.

[SWS\_TCPIP\_00337] ⌈

SWS\_TCPIP\_00345.

[SWS\_TCPIP\_00343] ⌈

[SWS\_TCPIP\_00344] ⌈

⌋()

matches.

⌋()

⌋()

⌋()

36 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00311] ⌈ A TLS server shall select the locally assigned ciphersuite with the highest priority that matches with one of the received ciphersuites. The local

certificate that was assigned to this combination of TLS connection and TLS

local listening socket. However, having one server using different TLS settings for different clients with the same listening socket is deemed an exotic use case and is

For static TLS connection assignment the TCP client shall initiate the TLS handshake

[SWS\_TCPIP\_00309] ⌈ For static TLS connection assignment at the TCP client the interface <Up\_TcpConnected> shall not be called after sending the ACK of the SYN to the server. Instead, this function shall be called after the TLS handshake has been

[SWS\_TCPIP\_00328] ⌈For static TLS connection the TCP server shall expect a TLS handshake after the ACK for the SYN has been received. All incoming messages for

[SWS\_TCPIP\_00310] ⌈ For static TLS connection assignment at the TCP server side

[SWS\_TCPIP\_00345] ⌈For both dynamic and static TLS connection assignment, the

TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED if an event callback is defined for a socket

the interface <Up\_TcpAccepted> shall not be called after the ACK has been received. Instead, this function shall be called after the TLS handshake has been

socket owner shall be informed with <Up\_TcpIpEvent> and the event type

connection assignment the call to <Up\_TcpIpEvent> and the event type TCPIP\_TLS\_HANDSHAKE\_SUCCEEDED shall take place after the call to

owner and the TLS handshake has been finished successfully. For static TLS

if a TLS connection is assigned to the socket after the SYN ACK has been

thus deliberately not supported.

[SWS\_TCPIP\_00336] ⌈

transmitted successfully.

finished successfully.

finished successfully.

⌋(SRS\_Eth\_00134)

this socket shall further be passed on to TLS.

<Up\_TcpAccepted>/<Up\_TcpConnected>.

ciphersuite shall be provided during the handshake.

⌋()

⌋()

⌋()

⌋()

⌋()

37 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

connection will provide all necessary references to CSM jobs and keys necessary to

TcpIpTlsHandshake

of the TLS

The TLS SERVER shall provide the certificate referenced by TcpIpTlsConnection/ TcpIpTlsCipherKeyMLocalCertificate through the server\_certificate message. The

If a certificate is received with the certificate or certificateVerify handshake message

KeyM\_SetCertificate with the reference *TcpIpTlsCipherKeyMRemoteCertificate* of

KeyM\_VerifyCertificate() or, if more than one certificate has been received with the

handshake message, with the function KeyM\_VerifyCertificateChain(). This function

The TLS module uses CSM jobs that are assigned to the ciphersuite to perform the cryptographic operations. The key material will be negotiated and loaded during the

asynchronous or synchronous mode depends on its configuration. For asynchronous jobs a callback is needed which are not defined in this document. They are vendor

TLS shall use the CSM job referenced by TcpIpTlsCsmRandomGenerateJobRef referenced by TcpIpTlsHandshake and referenced in the TcpIpTlsConnection to generate random values. The system outside the TLS is responsible to collect

CSM jobs can run synchronously or asynchronously. If a job shall run in

specific and shall be configured accordingly in the CSM as documented.

. Afterwards, the certificate is verified using the function

certificate shall be requested from the Key Manager with the function

of TLS it shall be provided to the Key Manager using the function

also uses the *TcpIpTlsCipherKeyMRemoteCertificate* reference.

[SWS\_TCPIP\_00316] ⌈

KeyM\_GetCertificate().

[SWS\_TCPIP\_00338] ⌈

TcpIpTlsConnection

⌋()

⌋()

handshake.

[SWS\_TCPIP\_00339] ⌈

[SWS\_TCPIP\_00340] ⌈

entropy to seed the RNG if needed.

After selection of the ciphersuite the assigned

accomplish the key exchange algorithms.

Note:

⌋()

38 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*TcpIpTlsCsmKeyExchangeEncryptJobRef* for the TLS client to encrypt the pre-

master secret. First, the TLS client verifies the received certificate, will take the public

*TcpIpTlsCsmKeyExchangeEncryptKeyRef.* Then encrypts the pre-master secret and send it to the TLS server. The Server uses *TcpIpTlsCsmKeyExchangeDecryptJobRef* to decrypt the pre-master secret. The job either references statically the private key

*KeyMCertPrivateKeyStorageCryptoKeyRef/ KeyMCryptoKeyCsmKeyTargetRef* is

**Example #2**: A ciphersuite references ECDHE\_ECDSA and the used certificate contains appropriate ECC keys, ECDSA capable in this case. The server generates DH-parameter using the crypto job Csm\_KeyExchangeCalcPubVal() using the reference to *TcpIpTlsCsmKeyExchangeKeyRef* and signs the result using

Info: Not all CSM jobs referenced in the *TcpIpTlsHandshake* container are required. Which of the jobs and keys configured for a TLS handshake are needed for operation mainly depends on the ciphersuite and its associated certificate. They must be preconfigured and assigned accordingly. It also depends on the TLS type if it is a TLS Server or a TLS Client, which ciphersuites are assigned to the TLS connections and which public key type is contained in the certificate, i.e. if it is an ECC or RSA public

The following table provides an overview of jobs and keys for CSM that needs to be

**Job type RSA ECC** TcpIpTlsCsmPrfMac[Job|Key]Ref C/S C/S TcpIpTlsCsmHashVerifyJobRef C/S C/S TcpIpTlsCsmMasterSecretKeyRef C/S C/S TcpIpTlsCsmKeyExchangeCalcPubValJobRef - C/S<sup>1</sup> TcpIpTlsCsmKeyExchangeKeyRef - C/S<sup>2</sup> TcpIpTlsCsmKeyExchangeCalcSecretJobRef - C/S<sup>1</sup> TcpIpTlsCsmKeyExchangeSignatureGenerate[Job|Key]Ref - S/B TcpIpTlsCsmKeyExchangeSignatureVerify[Job|Key]Ref - C/B TcpIpTlsCsmKeyExchangeEncrypt[Job|Key]Ref C/B - TcpIpTlsCsmKeyExchangeDecrypt[Job|Key]Ref S/B -

⌋()

key.

configured for the handshake operation:

B: Additionally required if client authentication is activated.

The following examples can be used as a guideline.

**Example #1**: A ciphersuite that references RSA provides

key and copy it into the CSM key location referenced by

or, if *TcpIpTlsConnection/ TcpIpTlsCipherKeyMLocalCertificate/*

available, copy this key into *TcpIpTlsCsmKeyExchangeDecryptKeyRef*.

<sup>1</sup> Reference is used for asynchronous DH(E) operation. <sup>2</sup> Reference is used for synchronous DH(E) operation.

C: TLS Client implementation S: TLS Server implementation

39 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TLS\_PRF\_CSM\_FULL\_SUPPORT then the CSM job will generate the master secret completely on its own. The TLS just need to call the job and the master secret will be

*TcpIpTlsHandshake/ TcpIpTlsCsmKeyExchangeSignatureGenerate* holding a

provided ECDSA signature from the server using *TcpIpTlsHandshake/* 

message. This can either be derived from the *TcpIpTlsPskIdentity/* 

further. A more flexible solution provides the usage of the callback

the psk\_identity will be provided back to the TLS server through the

identified in the same way, either through the static configuration of

how the CSM job supports the generation of the master secret.

mentioned below shall be used. If the configuration is set to

distribution to the worker jobs must be done in any case.

[SWS\_TCPIP\_00341] ⌈

message.

⌋()

⌋()

then calculate the pre-master secret using Csm\_KeyExchangeCalcSecret().

can uniquely be identified with the identity hint, then the TcpIpTlsPskIdentity

selected key can be determined by *TcpIpTlsPresharedKeyIdentityHint* and the

*TcpIpTlsPskGetClientKeyIdentityFunc* that allows the selection of a key with its identity at runtime. After the key and its identity has been selected on the client side,

*TcpIpTlsPskIdentity/ TcpIpTlsPresharedKeyIdentity* or can be queried through a callback function determined by *TcpIpTlsPskGetServerKeyIdentityFunc* on server side. After the key has been selected, the master secret can be determined with the corresponding CSM jobs that are allocated in the *TcpIpTlsHandshake* container.

TLS shall use *TcpIpTlsHandshake* /*TcpIpTlsCsmHashVerifyJobRef* to calculate the hash over the handshake messages which is provided with the finish handshake

[SWS\_TCPIP\_00347] ⌈TLS shall use *TcpIpTlsCsmPrfMacJobRef* to calculate the master secret. The configuration item *TcpIpTlsCsmPRFSupportType* shall specify

If *TcpIpTlsCsmPRFSupportType* is set to TLS\_PRF\_CSM\_NO\_SUPPORT then *TcpIpTlsCsmPrfMacJobRef* references a job for MAC generation. If it is set to TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT, then the re-direction support

available in the element ID #1 of *TcpIpTlsCsmMasterSecretKeyRef*. A key

reference to the certificate private key. If the key is not statically assigned to the job it must be copied accordingly (see example #1). The resulting data is sent to the TLS client, who verifies the certificate and uses the key of the certificate to verify the

*TcpIpTlsCsmKeyExchangeSignatureVerify*. Afterwards, if successful, calculates its own DH parameter and provides this to the server. Both, TLS client and server will

**Example #3**: The selected ciphersuite defines a pre-shared key according to IETF RFC 4279. The server provides the psk\_identity\_hint in the ServerKeyExchange

*TcpIpTlsPresharedKeyIdentityHint* or, if not specified, it can be queried from the user callback *TcpIpTlsPskGetKeyIdentyHintFunc*. The TLS client uses the hint to select a pre-shared key that is known by both the TLS Client and this TLS Server. If one key

configuration can be used as an alternative to the callback functions. In this case, the

*TcpIpTlsPresharedKeyIdentity* with *TcpIpTlsPresharedKeyCsmKeyRef* can be used

ClientKeyExchange message. On the TLS server side, the corresponding key can be

40 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

It is recommended to use input and output re-direction for the

certificate that is located in this container during the handshake.

ClientHello message shall be provided through the configured

*TcpIpTlsConnectionGetTimeFunc* callout function.

configuration from *TcpIpTlsPskIdentity* can be used.

of connections as defined in *TcpIpTlsMaxConnections*.

The maximum size of a fragment shall be used as configured in

⌋(SRS\_Eth\_00141, SRS\_Eth\_00137)

⌋(SRS\_Eth\_00135)

⌋(SRS\_Eth\_00136)

fragment within one segment.

[SWS\_TCPIP\_00314] ⌈The time stamp information that is contained in the

[SWS\_TCPIP\_00325] ⌈If a ciphersuite is used for pre-shared keys and

*TcpIpTlsUsePresharedKeys* is set to TRUE, callback functions shall provide the necessary information on the TLS client and the TLS server side to select the preshared keys according to IETF RFC 4279. The callbacks are used to provide the identity hint and eventually the key identification during the handshake. The callback

[SWS\_TCPIP\_00326] ⌈TLS shall be able to open and maintain a maximum number

[SWS\_TCPIP\_00327] ⌈TCP data streams shall be segmented by TLS into fragments.

*TcpIpTlsMaxFragmentLength*. A TCP socket must be able to transmit at least such a

functions are used to select the CSM key that is used for further processing. Alternatively, if callback functions are not configured, the static parameter

data transmission.

⌋()

⌋()

⌋()

server name identification (SNI).

*TcpIpTlsCsmPrfMacJobRef*, that was introduced in CSM with AUTOSAR V4.4. This allows to leave the master secret and intermediate results of the calculation within the crypto driver (e.g. in HSM). The key elements of *TcpIpTlsCsmPrfMacKeyRef* is used for input and TcpIpTlsCsmMasterSecretKeyRef as output reference for this job.

[SWS\_TCPIP\_00312] ⌈If *TcpIpTlsServerNameIdentification* is configured for a TLS connection the configured name shall be added to the Client Hello message as the

[SWS\_TCPIP\_00313] ⌈If a TLS server receives a ClientHello message that contains a server name identification with length greater than 0 the server shall search in TcpIpTlsCertificateIdentity for a matching identity reference and shall provide the

Csm\_KeyElementSet() is used for initial value settings, Csm\_KeyCopy() and Csm\_KeyCopyPartial() are used to set-up the input values for the job operation. Csm\_KeyCopyPartial() is finally used to distribute the master secret results to the *TcpIpTlsWorker* key references that are used by the worker jobs during application

41 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00166]⌈ The TcpIp shall support the client part of the Dynamic Host Configuration Protocol for IPv6 (DHCPv6) which enables DHCP servers to pass configuration parameters such as IPv6 network addresses to IPv6 nodes as defined in IETF RFC 3315 (Dynamic Host Configuration Protocol for IPv6 (DHCPv6)).Due to

[SWS\_TCPIP\_00348] ⌈On reception of a TLS "close\_notify" message the TLS connection shall be closed and all security related resources shall be destroyed. It shall not be possible to perform further plain text communication through TCP on this socket after the TLS connection was closed. Thus, it is recommended to close the

[SWS\_TCPIP\_00200]⌈ The server part of the Dynamic Host Configuration Protocol

[SWS\_TCPIP\_00201]⌈ The server part of the Dynamic Host Configuration Protocol shall respond to client requests by assigning an available IP address according to the

[SWS\_TCPIP\_00218]⌈ If the configuration contains TcpIpDhcpAddressAssignments that refer to specific ports of an Ethernet Switch, DHCP server shall identify the port the request was received from, by calling EthIf\_GetPortMacAddr() with the MAC

[SWS\_TCPIP\_00058] ⌈The TcpIp shall implement the client and the server part of the Dynamic Host Configuration Protocol (DHCPv4) for the dynamic configuration of IPv4 addresses as defined in IETF RFC 2131 (Dynamic Host Configuration Protocol).

[SWS\_TCPIP\_00152]⌈ The TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv4 Client requirements as defined in IETF RFC 4702 (The Dynamic Host Configuration Protocol for IPv4 (DHCPv4) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 2 The Client FQDN Option and section 3 DHCP Client Behavior shall be supported. Sub-Section 3.2, 3.3, 3.5 shall not be supported.⌋()

shall be pre compile time configurable ON/OFF by the configuration parameter

TcpIpDhcpServerEnabled (*see* [\[ECUC\\_TcpIp\\_00183\]](#page-127-0))⌋(*SRS\_Eth\_00088*)

DHCP server configuration for the related TcpIpCtrl.⌋(*SRS\_Eth\_00087*)

address of the DHCP client and choose an available IP address of the

**7.5.5.1 Dynamic Host Configuration Protocol (DHCPv4)**

**7.5.5.2 Dynamic Host Configuration Protocol (DHCPv6)**

⌋(*SRS\_Eth\_00087, SRS\_Eth\_00088*)

TcpIpDhcpAddressAssignment related to the same port.⌋(*SRS\_Eth\_00087*)

TCP socket, too.

<span id="page-40-0"></span>**7.5.5 Dynamic Host Configuration Protocol**

⌋()

42 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

b) TCPIP\_IPSEC\_POLICY\_BYPASS : The IP datagram is forwarded to the

the fact that only the client functionality shall be supported, the following sections

[SWS\_TCPIP\_00167]⌈ The TcpIp shall support the Fully Qualified Domain Name Option for Dynamic Host Configuration Protocol for IPv6 Client requirements as defined in IETF RFC 4704 (The Dynamic Host Configuration Protocol for IPv6 (DHCPv6) Client Fully Qualified Domain Name (FQDN) Option). No DNS shall be supported. Only section 4 DHCPv6 Client FQDN Option and section 5 DHCPv6

Client Behavior shall be supported. Sub-Section 5.1, 5.2, 5.4 shall not be supported.⌋

[SWS\_TCPIP\_00169]⌈ The TcpIp IP-layer shall map received IP datagrams to an

The local address table mapping is successfully if ALL of the following conditions are

a) The receiving interface matches the interface assigned to the local address

b) The destination IP address contained in the IP header matches the currently

All IP datagrams which cannot be mapped to an entry in the local address table shall

All successfully mapped IP datagrams shall be forwarded to the upper layer protocol.

[SWS\_TCPIP\_00359] ⌈If IPsec is has been configured, all received IP datagrams

a) TCPIP\_IPSEC\_POLICY\_PROTECT : The IP datagram is only forwarded to the upper layer if it contains a valid Authentication header as per IETF RFC 4302. Otherwise the IP Datagram shall be dropped and optional callback

assigned IP address of the local address table entry.

shall be mapped to a Security Policy entry and processed as below:

upper layer without any IPSec processing.

• Section 22.5. Identity Association for Temporary Addresses Option

• Section 12. Management of Temporary Addresses • Section 21. Authentication of DHCP Messages

• Section 22.11. Authentication Option • Section 22.14. Rapid Commit Option

shall not be supported:

• Server Behavior

⌋()

()

fulfilled:

⌋()

• Relay Agent Behavior

<span id="page-41-0"></span>**7.6 Message Reception**

table entry (EthIfCtrl).

be silently discarded.

invoked.

entry in the local address table (TcpIpAddrId).

43 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

b) The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl is

c) TCPIP\_IPSEC\_POLICY\_DISCARD : The IP datagram shall be dropped

address table, configured with the optional TcpIpLocalAddrIPv6ExtHeaderFilterRef ([\[ECUC\\_TcpIp\\_00200\]](#page-220-1)), that contains at least one IPv6 extension header not listed in the referenced TcpIpIpV6ConfigExtHeaderFilter ([\[ECUC\\_TcpIp\\_00198\]](#page-188-1)) shall be silently discarded. If the Ipv6 entry in the local address table is not configured with the

optional TcpIpLocalAddrIPv6ExtHeaderFilterRef, then this frame shall be processed.

[SWS\_TCPIP\_00170]⌈ The TcpIp UDP-layer shall map received UDP datagrams to sockets based on the destination port as contained in the UDP protocol header and the local address (TcpIpAddrId). The local address (TcpIpAddrId) matches if ANY of

b) The socket local address uses the wildcard "ANY" AND the socket EthIfCtrl is

identical to the EthIfCtrl used in the local address (TcpIpAddrId)

The socket is bound to a local address and the EthIfCtrl is identical to the EthIfCtrl used in the local address (TcpIpAddrId) and the received local address (TcpIpAddrId)

[SWS\_TCPIP\_00171]⌈ For received UDP datagrams where the local address

Note: A socket may either be explicitly bound to a local IP address by using TcpIp\_Bind() or implicitly as part of TcpIp\_UdpTransmit() (if it is called without a

a) The socket is bound to a unicast local address (TcpIpAddrId)

c) The socket is bound to TCPIP\_LOCALADDRID\_ANY

identical to the EthIfCtrl used in the local address (TcpIpAddrId)

(TcpIpAddrId) is a broadcast or multicast address, all matching sockets shall receive

<span id="page-42-0"></span>[SWS\_TCPIP\_00172]⌈ The TcpIp TCP-layer shall map received TCP datagrams to sockets based on the destination port as contained in the TCP protocol header and the local address (TcpIpAddrId). The local address (TcpIpAddrId) matches if ANY of

a) The socket is bound to the local address (TcpIpAddrId)

c) The socket is bound to TCPIP\_LOCALADDRID\_ANY

[SWS\_TCPIP\_00260]⌈ All IP datagrams mapped to an IPv6 entry in the local

without any IPSec processing.⌋ ()

⌋*(SRS\_Eth\_00111)*

the following conditions is fulfilled:

is a broadcast address.⌋()

the incoming message.⌋()

previous call of TcpIp\_Bind()).

the following conditions is fulfilled:

⌋()

44 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00173]⌈ Sockets with established TCP connections shall match source port, source IP address, destination port and destination IP address as contained in the protocol headers additionally to the generic TCP mapping criteria

[SWS\_TCPIP\_00174]⌈ Received TCP datagrams where the local address

(TcpIpAddrId) is a broadcast or multicast address, shall be silently discarded.⌋()

allowed list of options ([\[ECUC\\_TcpIp\\_00202\]](#page-246-1) TcpIpTcpConfigOptionFilter) and if it

[SWS\_TCPIP\_00266]⌈ If the filtering of TCP options has been enabled on a socket via TcpIp\_ChangeParameter(), the TcpIp shall check received segments against the

contains at least one TCP option not listed the segment shall be silently discarded.⌋

[SWS\_TCPIP\_00203]⌈ For receptions the TcpIp Module shall ignore the protocol

a) for IPv4 frames if IPv4 checksum verification in hardware is enabled, i.e.

c) for TCP frames if TCP checksum verification in hardware is enabled, i.e.

d) for UDP frames if UDP checksum verification in hardware is enabled, i.e.

In all other cases, the TcpIp module shall treat frames with mismatching checksums

[SWS\_TCPIP\_00279]⌈ For receptions the TcpIp Module shall accept UDP datagrams containing a zero checksum only on sockets that have been configured accordingly

TcpIpGetAndResetMeasurementDataApi), TcpIp shall increment the corresponding measurement data whenever a received datagram is discarded.⌋ (SRS\_Eth\_00129)

 If a TCP datagram is accepted and the socket is assigned to a TLS connection, TCP should pass the data to TLS for further processing.

b) for ICMP frames if ICMP checksum verification in hardware is enabled, i.e.

checksum fields of frames with respect to the configuration of the Ethernet Controller according to the following list:

EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

EthCtrlEnableOffloadChecksumICMP is set to TRUE

EthCtrlEnableOffloadChecksumTCP is set to TRUE

EthCtrlEnableOffloadChecksumUDP is set to TRUE.

TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).⌋(SRS\_Eth\_00019)

[SWS\_TCPIP\_00296] ⌈If the measurement data is enabled (see

The following guidelines are recommended for TLS data handling:

according the related protocol specification.⌋()

(i.e. TcpIp\_ChangeParameter() has been called with

described in [\[SWS\\_TCPIP\\_00172\].](#page-42-0)⌋()

(SRS\_Eth\_00111)

45 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

If a received TLS application message was successfully processed and

After TLS has processed a message and all data has been consumed

to the upper layer.

<span id="page-44-0"></span>**7.7 Message Transmission**

source IP address in the IP datagram header.⌋()

local address (TcpIpAddrId) of EthIfCtrl = 0 is selected.⌋()

is mapped to.⌋()

verified, the data contents should be passed back to TCP to further provide it to the configured upper layer. This provides full transparency of data reception

 If message reception is passed on to TLS but cannot be processed, because a TLS connection has not yet been established or the message cannot be authenticated and/or decrypted correctly, the message should be dropped.

completey, TCP should be notified to release all related resources for this message, regardless if the message was processed successfully or not.

[SWS\_TCPIP\_00175]⌈ If data is transmitted using a socket which is bound to an IPv4 Unicast local address (TcpIpAddrId) the TcpIp shall use the IP address assigned to the local address (TcpIpAddrId) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address (TcpIpAddrId)

[SWS\_TCPIP\_00176]⌈ If data is transmitted using an IPv4 socket which is bound to a local address (TcpIpAddrId) using the wildcard "ANY", then the TcpIp shall use the IP address of the configured local address (TcpIpAddrId), which is of type IPv4 Unicast and assigned to the same EthIfCtrl, as the bound local address (TcpIpAddrId) as

[SWS\_TCPIP\_00177]⌈ If data is transmitted using an IPv4 socket which is bound to

configured local address (TcpIpAddrId), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast

[SWS\_TCPIP\_00178]⌈ If data is transmitted using an IPv4 UDP socket which is

IP address of the configured local address (TcpIpAddrId), which is of type IPv4

[SWS\_TCPIP\_00179]⌈ If data is transmitted using an IPv4 UDP socket which is bound to a local address (TcpIpAddrId) of type Broadcast, then the TcpIp shall use the IP address of the configured local address (TcpIpAddrId), which is of type IPv4

Unicast and assigned to the same EthIfCtrl, as the bound local address

(TcpIpAddrId) as source IP address in the IP datagram header.⌋()

bound to a local address (TcpIpAddrId) of type Multicast, then the TcpIp shall use the

TCPIP\_LOCALADDRID\_ANY, then the TcpIp shall use the IP address of the

46 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Unicast and assigned to the same EthIfCtrl, as the bound local address

bound, then the TcpIp uses the IP address of the configured local address

[SWS\_TCPIP\_00180]⌈ If data is transmitted using an IPv4 UDP socket which is not

(TcpIpAddrId), which is of type IPv4 Unicast and assigned to the EthIfCtrl in the same subnet as the destination IPv4 address as source IP address in the IP datagram header. If no matching subnet is found the IPv4 Unicast local address (TcpIpAddrId)

[SWS\_TCPIP\_00181]⌈ If data is transmitted using a socket which is bound to an IPv6 Unicast local address (TcpIpAddrId) the TcpIp shall use the IP address assigned to local address (TcpIpAddrId) as source IP address in the IP datagram header. The IP datagram shall be transmitted using the EthIfCtrl the local address (TcpIpAddrId) is

[SWS\_TCPIP\_00182]⌈ If data is transmitted using an IPv6 socket which is bound to a

[SWS\_TCPIP\_00183]⌈ If data is transmitted using an IPv6 socket which is bound to TCPIP\_LOCALADDRID\_ANY, the TcpIp shall select the interface that has a local address (TcpIpAddrId) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address

[SWS\_TCPIP\_00184]⌈ If data is transmitted using an IPv6 UDP socket which is

on the same EthIfCtrl as the bound local address (TcpIpAddrId) only.⌋()

bound to a local address (TcpIpAddrId) of type Multicast, the TcpIp - shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses (TcpIpAddrId)

[SWS\_TCPIP\_00185]⌈ If data is transmitted using an IPv6 UDP socket which is not bound, the TcpIp shall select the interface that has a local address (TcpIpAddrId) which uses the same network prefix as the destination address. If no matching interface is found EthIfCtrl = 0 is selected. The TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6).⌋()

local address (TcpIpAddrId) using the wildcard "ANY", the TcpIp shall select the source IP address of the IPv6 header according to the source address selection algorithm specified in section 5 of IETF RFC 6724 (Default Address Selection for IPv6). The selection shall be limited to the configured local addresses (TcpIpAddrId)

on the same EthIfCtrl as the bound local address (TcpIpAddrId) only.⌋()

(TcpIpAddrId) as source IP address in the IP datagram header.⌋()

of EthIfCtrl = 0 is selected.⌋()

mapped to.⌋()

Selection for IPv6).⌋()

47 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00204]⌈ For transmissions the TcpIp Module shall skip the calculation

[SWS\_TCPIP\_00101]⌈ The TcpIp shall choose the correct next hop for each

RFC4861 section 5.2. Conceptual Sending Algorithm (IPv6).⌋()

TxConfirmation set to FALSE.⌋()

accept the transmission request with E\_OK.⌋()

accept the transmission request with E\_OK.⌋()

TcpIp\_ChangeParameter() or TcpIpTcpRetransmissionTimeout if

TcpIp\_ChangeParameter()

of the protocol checksums and fill the field with the

datagram it sends according to IETF RFC 1122, section 3.3.1.1. (IPv4) and IETF

[SWS\_TCPIP\_00131]⌈ TcpIp shall always call EthIf\_Transmit() with parameter

[SWS\_TCPIP\_00191]⌈ If the parameter TcpIpArpPacketQueueEnabled is set to TRUE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 1122, section 2.3.2.2 and

[SWS\_TCPIP\_00192]⌈ If the parameter TcpIpArpPacketQueueEnabled is set to FALSE and an IPv4 packet shall be transmitted to a remote host but the related link layer address does not exist in the ARP table, the TcpIp shall start the address

[SWS\_TCPIP\_00193]⌈ If the parameter TcpIpNdpPacketQueueEnabled is set to TRUE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address resolution and queue this packet according to IETF RFC 4861, section 7.2.2 and

[SWS\_TCPIP\_00194]⌈ If the parameter TcpIpNdpPacketQueueEnabled is set to FALSE and an IPv6 packet shall be transmitted to a remote host but the related link layer address does not exist in the Neighbor Cache, the TcpIp shall start the address

either TCPIP\_PARAMID\_TCP\_RETRANSMIT\_TIMEOUT if provided by

TCPIP\_PARAMID\_TCP\_RETRANSMIT\_TIMEOUT was not provided by

resolution but reject the transmission request with E\_NOT\_OK.⌋()

resolution but reject the transmission request with E\_NOT\_OK.⌋()

<span id="page-46-0"></span>[SWS\_TCPIP\_00202]⌈ After the maximum retries configured via

shall be restarted the last time before the TCP connection is closed.⌋()

ECUC\_TcpIp\_00069 are transmitted, the timer according to

48 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

value 0 for frames with respect to the configuration of the Ethernet Controller

enabled, EthCtrlEnableOffloadChecksumICMP is set to TRUE c) for TCP frames if TCP checksum calculation in hardware is enabled,

enabled, EthCtrlEnableOffloadChecksumUDP is set to TRUE. In all other cases, the TcpIp module shall calculate the checksum according the

TCPIP\_PARAMID\_UDP\_CHECKSUM set to FALSE).⌋(SRS\_Eth\_00019)

[SWS\_TCPIP\_00268]⌈ If TcpIp\_ChangeParameter() with ParameterId set to

for a socket, the maximum size for outbound datagrams from this socket is be

be determined by the Path MTU discovery.⌋(SRS\_Eth\_00097)

determined by the static configuration.⌋(SRS\_Eth\_00097)

4302 shall be inserted after the IP header.

any IPSec processing.

association is configured, the module shall:

EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

EthCtrlEnableOffloadChecksumTCP is set to TRUE

a) for IPv4 frames if IPv4 checksum calculation in hardware is enabled, i.e.

b) for not fragmented ICMP frames if ICMP checksum calculation in hardware is

d) for not fragmented UDP frames if UDP checksum calculation in hardware is

[SWS\_TCPIP\_00280]⌈ For transmissions the TcpIp Module shall skip the calculation of the UDP protocol checksum and use the value zero instead, on sockets that have been configured accordingly (i.e. TcpIp\_ChangeParameter() has been called with

[SWS\_TCPIP\_00267]⌈ Per default or if TcpIp\_ChangeParameter() with ParameterId set to TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to TRUE has been called for a socket, the maximum size for outbound datagrams from this socket shall

TCPIP\_PARAMID\_PATHMTU\_ENABLE and the value set to FALSE has been called

[SWS\_TCPIP\_00320] ⌈If transmission is requested from upper layer to TCP and the

[SWS\_TCPIP\_00360] ⌈If IPSec is has been configured, each IP datagram to be sent

a) TCPIP\_IPSEC\_POLICY\_PROTECT : Authentication header as per IETF RFC

b) TCPIP\_IPSEC\_POLICY\_BYPASS : The IP datagram is transmitted without

c) TCPIP\_IPSEC\_POLICY\_DISCARD : The IP datagram shall be dropped.⌋()

[SWS\_TCPIP\_00363]⌈ If TcpIp\_IsConnectionReady() is called and a security

check if socket exists and is bound to an assigned local address.

connection is configured for TLS but the handshake has not yet been started or

by TcpIp shall be mapped to a Security Policy entry and processed as following:

completed, the message transmission request shall return E\_NOT\_OK.

according the following list:

related protocol specification.⌋()

⌋()

49 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

check if the provided remote address has a corresponding physical address.

check if the provided remote address has a corresponding physical address.

[SWS\_TCPIP\_00366]⌈ If TcpIp\_IsConnectionReady() is called and the socket is not bound to an assigned local address, the function shall return TCPIP\_E\_NOT\_OK.⌋()

[SWS\_TCPIP\_00367]⌈ If TcpIp\_IsConnectionReady() is called and the provided

[SWS\_TCPIP\_00368]⌈ If TcpIp\_IsConnectionReady() is called and for the socket a

If the security association establishment is in progress, TcpIp shall return

 If the security association establishment is not started and the security association allows to initiate the secure connection, TcpIp shall start

If the security association establishment is not started and the security

[SWS\_TCPIP\_00083]⌈ The TcpIp module shall maintain a separate state for each

TCPIP\_STATE\_STARTUP, TCPIP\_STATE\_ONLINE, TCPIP\_STATE\_ONHOLD,

[SWS\_TCPIP\_00136]⌈ The TcpIp module shall initiate according actions to achieve

[SWS\_TCPIP\_00084]⌈ After each transition the TcpIp module shall report the new

EthIf controller used by the TcpIp module, store the latest state request and

distinguish at least the following states: TCPIP\_STATE\_OFFLINE,

the requested state if the stored state request is not the active state.⌋()

state to EthSM via EthSM\_TcpIpModeIndication().⌋()

association does not allow to initiate the secure connection, TcpIp shall return

TcpIp shall start the address resolution (if not already started) and return

 check if a security association is established for this socket. If all checks are successful, the function shall return TCPIP\_E\_OK.⌋()

association is not configured, the module shall:

remote address has no corresponding physical address,

security association is configured but not established:

establishment and return TCPIP\_E\_PENDING.

TCPIP\_E\_PENDING.⌋()

TCPIP\_E\_PENDING.

TCPIP\_E\_NOT\_OK.⌋()

<span id="page-48-0"></span>**7.8 TCP/IP Stack state handling**

and TCPIP\_STATE\_SHUTDOWN.⌋()

[SWS\_TCPIP\_00365]⌈ If TcpIp\_IsConnectionReady() is called and a security

check if socket exists and is bound to an assigned local address.

If all checks are successful, the function shall return TCPIP\_E\_OK.⌋()

50 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00086]⌈ If TCPIP\_STATE\_ONLINE is requested for an EthIf controller and the current state is TCPIP\_STATE\_ONHOLD for that EthIf controller, the TcpIp

[SWS\_TCPIP\_00075]⌈ If TCPIP\_STATE\_ONLINE is requested for an EthIf controller and the current state is TCPIP\_STATE\_OFFLINE for that EthIf controller, the TcpIp

(a) enable all IP address assignments according to the configured assignment

that EthIf controller. (Note: If the assignment trigger is configured to

(b) enter the state TCPIP\_STATE\_STARTUP for the EthIf controller.⌋()

[SWS\_TCPIP\_00127]⌈ In case multiple IP address assignment methods are

address previously assigned by an assignment method with a lower priority.⌋()

[SWS\_TCPIP\_00088]⌈ If TCPIP\_STATE\_OFFLINE is requested for an EthIf

(a) abort all ongoing IP address assignment actions appropriate and (b) enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.⌋()

configured and a new address from an assignment method with a higher priority (1 is highest) becomes available, TcpIp shall use the new IP address and release the IP

controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller,

[SWS\_TCPIP\_00085]⌈ If at least one IP address has been successfully assigned to an EthIf controller and the current state is TCPIP\_STATE\_STARTUP for that EthIf controller, the TcpIp module shall enter the state TCPIP\_STATE\_ONLINE for the

Note: After successfully assignment of an IP address to the EthIf controller the upper layer module will be notified via Up\_LocalIpAddrAssignmentChg() with State

[SWS\_TCPIP\_00076]⌈ If TCPIP\_STATE\_ONHOLD is requested for an EthIf

(c) enter the state TCPIP\_STATE\_ONHOLD for the EthIf controller.⌋()

controller and the current state is TCPIP\_STATE\_ONLINE for that EthIf controller,

(a) notify the upper layer via Up\_LocalIpAddrAssignmentChg() with State TCPIP\_IPADDR\_STATE\_ONHOLD for all assigned IP addresses of the

(b) deactivate the communication within the TcpIp module for the related EthIf

methods (TcpIpAssignmentMethod) and triggers (TcpIpAssignmentTrigger) for

TCPIP\_MANUAL no assignment is actually performed but initiation by the upper

module shall

layer enabled) and

the TcpIp module shall

EthIf controller.⌋()

the TcpIp module shall

controller, and

module shall

TCPIP\_IPADDR\_STATE\_ASSIGNED.

related EthIf controller, and

51 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

(a) reactivate the communication within the TcpIp module for the related EthIf

TCPIP\_IPADDR\_STATE\_ASSIGNED for all assigned IP addresses of the

[SWS\_TCPIP\_00077]⌈ If TCPIP\_STATE\_OFFLINE is requested or all assigned IP

TCPIP\_STATE\_ONLINE or TCPIP\_STATE\_ONHOLD for that EthIf controller, the

(b) deactivate the communication within the TcpIp module for the related EthIf

(c) release related resources, i.e. any socket using the EthIf controller shall be closed and thereafter any IP address assigned to the EthIf controller shall be

(e) enter the state TCPIP\_STATE\_SHUTDOWN for the EthIf controller.⌋()

of an EthIf controller is TCPIP\_STATE\_SHUTDOWN, then TcpIp module shall

(a) immediately finish releasing all related resources stated in

[SWS\_TCPIP\_00087]⌈ If the current state of an EthIf controller is

the related EthIf controller is in state TCPIP\_STATE\_ONLINE.⌋()

(d) in case the no EthIf controller is assigned any more, all unbound sockets shall

[SWS\_TCPIP\_00372]⌈ If TCPIP\_STATE\_ONLINE is requested and the current state

(b) TCP connections shall be aborted and the ones that are still in one of the states (SYN-RECEIVED, CLOSE-WAIT, FIN-WAIT-1, FIN-WAIT-2) shall transmit a RST-segment to inform a remote host as soon as possible that the

(c) enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller without

TCPIP\_STATE\_SHUTDOWN and all related resources have been released, the

TcpIp module shall enter the state TCPIP\_STATE\_OFFLINE for the EthIf controller.⌋

[SWS\_TCPIP\_00094]⌈ The TcpIp module shall only accept new TCP connections if

(d) after all resources have been released and state TCPIP\_STATE\_OFFLINE was entered, start assigning the resources according to the requirement

TCPIP\_IPADDR\_STATE\_UNASSIGNED for all assigned IP addresses of the

(b) call Up\_LocalIpAddrAssignmentChg() with State

(a) call Up\_LocalIpAddrAssignmentChg() with State

(c) enter the state TCPIP\_STATE\_ONLINE for the EthIf controller.⌋()

address have been released for an EthIf controller and the current state is

controller,

TcpIp module shall

controller,

unassigned,

related EthIf controller, and

related EthIf controller,

be released as well, and

[SWS\_TCPIP\_00077],

connection was closed,

[SWS\_TCPIP\_00075].⌋()

()

indication this state to the EthSM,

52 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00144]⌈ The TcpIp module shall indicate events related to sockets to the upper layer module by using the Up\_TcpIpEvent API and the following events: TCPIP\_TCP\_RESET, TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_FIN\_RECEIVED and

[SWS\_TCPIP\_00361]⌈ If security event reporting has been enabled for the TcpIp module ( TcpIpEnableSecurityEventReporting = true) the respective security events

The following table lists the security events which are standardized for the TcpIp

*Name Description ID*

ADDR Dropped datagram because of invalid IPV4 address. <sup>13</sup>

ADDR Dropped datagram because of invalid IPV6 address. <sup>14</sup>

This section describes how the TcpIp module has to manage the error classes that

The following table lists development error IDs the TcpIp shall use for reporting of

Received local IP address in ARP reply for different

Dropped TCP packet because of invalid destination

Dropped UDP packet because of invalid destination

MAC. <sup>10</sup>

TCP-Port. <sup>11</sup>

UDP-Port. <sup>12</sup>

shall be reported to the IdsM via the interfaces defined in

AUTOSAR\_SWS\_BSWGeneral.⌋(RS\_Ids\_00810)

module together with their trigger conditions.

<span id="page-51-0"></span>TCPIP\_UDP\_CLOSED.⌋()

**7.9 Security Events**

**[SWS\_TcpIp\_00362]**⌈

CONFLICT

TCP

UDP

TCPIP\_SEV\_ARP\_IP\_ADDR\_

TCPIP\_SEV\_DROP\_INV\_PORT\_

TCPIP\_SEV\_DROP\_INV\_PORT\_

TCPIP\_SEV\_DROP\_INV\_IPV4\_

TCPIP\_SEV\_DROP\_INV\_IPV6\_

<span id="page-51-1"></span>**7.10Error classification**

**7.10.1 Development Errors**

**[SWS\_TCPIP\_00042]**⌈

<span id="page-51-2"></span>may occur during the life cycle of this basic software.

development errors to the Default Error Tracer:

⌋(RS\_Ids\_00810)

53 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

(a) TcpIp module has sent a SYN to establish a connection but did not receive any

*Det\_ReportRuntimeError(TCPIP\_E\_TIMEDOUT)* if one of the following conditions

*Type of error Related error code Error value*

API service called before initializing the module TCPIP\_E\_UNINIT 0x01

API service called with NULL pointer TCPIP\_E\_PARAM\_POINTER 0x02

Invalid argument TCPIP\_E\_INV\_ARG 0x03

No buffer space available TCPIP\_E\_NOBUFS 0x04

Message too long TCPIP\_E\_MSGSIZE 0x07

Protocol wrong type for socket TCPIP\_E\_PROTOTYPE 0x08

Address already in use TCPIP\_E\_ADDRINUSE 0x09

Can't assign requested address TCPIP\_E\_ADDRNOTAVAIL 0x0A

Socket is already connected TCPIP\_E\_ISCONN 0x0B

Socket is not connected TCPIP\_E\_NOTCONN 0x0C

Protocol not available TCPIP\_E\_NOPROTOOPT 0x0D

Address family not supported by protocol family TCPIP\_E\_AFNOSUPPORT 0x0E

Invalid configuration set selection TCPIP\_E\_INIT\_FAILED 0x0F

The following table lists runtime error IDs the TcpIp shall use for reporting of runtime

*Type of error Related error code Error value*

Operation timed out TCPIP\_E\_TIMEDOUT 0x01

Connection refused TCPIP\_E\_CONNREFUSED 0x02

No route to host TCPIP\_E\_HOSTUNREACH 0x03

Path does not support frame size TCPIP\_E\_PACKETTOBIG 0x04

Duplicate IP Address detected TCPIP\_E\_DADCONFLICT 0x05

[SWS\_TCPIP\_00256]⌈ The TcpIp shall report the runtime error by calling

<span id="page-52-0"></span>⌋()

**7.10.2 Runtime Errors**

**[SWS\_TCPIP\_00255]**⌈

⌋(SRS\_Eth\_00112)

response.

applies:

errors to the Default Error Tracer:

54 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

(b) An established idle TCP connection is closed because the peer is no longer

probes according to IETF RFC 1122 chapter 4.2.3.6 TCP Keep-Alives. (c) An established TCP connection is closed because the peer does not respond,

acknowledgement, according to [\[SWS\\_TCPIP\\_00202\].](#page-46-0)⌋*(SRS\_Eth\_00112)*

a) An ICMP message Destination Unreachable/Protocol Unreachable is received because the peer doesn't provide a service at the requested protocol. b) An ICMP message Destination Unreachable/Port Unreachable is received

a) An ICMP message Destination Unreachable is received because the network or host is unreachable or there is no route to the destination.⌋*(SRS\_Eth\_00112)*

a) An ICMP message Destination Unreachable/ Fragmentation needed but DF bit set is received because the network can't forward an oversized frame since the

a) A duplicate IP address was found by the Duplicate Address Detection (DAD)

i.e. the maximum number of retransmissions has been sent without

[SWS\_TCPIP\_00257]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_CONNREFUSED)* if one of the following

because the peer doesn't provide a service at the requested port.⌋

[SWS\_TCPIP\_00258]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_HOSTUNREACH)* if one of the following

[SWS\_TCPIP\_00259]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_PACKETTOBIG)* if one of the following

[SWS\_TCPIP\_00282]⌈ The TcpIp shall report the runtime error by calling *Det\_ReportRuntimeError(TCPIP\_E\_DADCONFLICT)* if one of the following

DF (don't fragment) Flag is set.⌋*(SRS\_Eth\_00112)*

algorithm.⌋(SRS\_Eth\_00091, SRS\_BSW\_00452)

conditions applies:

conditions applies:

conditions applies:

conditions applies:

<span id="page-53-0"></span>**7.10.3 Transient Faults**

<span id="page-53-1"></span>*There are no transient faults.*

**7.10.4 Production Errors**

*There are no production errors.*

*(SRS\_Eth\_00112)*

present, i.e. keep-alive timer runs out and peer does not respond to keep-alive

55 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-54-0"></span>**7.10.5 Extended Production Errors**

**7.11Version checking**

<span id="page-54-1"></span>*There are no extended production errors.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

56 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Comment* The content of the configuration data structure is implementation

<span id="page-55-0"></span>**8 API specification**

The following types shall be imported by the TcpIp from the modules given:

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h Eth\_FilterActionType

KeyM.h KeyM\_CertDataType

Std\_Types.h Std\_VersionInfoType

Rte\_KeyM\_Type.h KeyM\_CertificateIdType

Rte\_Dem\_Type.h Dem\_EventIdType

Eth\_GeneralTypes.h Eth\_BufIdxType

Eth\_GeneralTypes.h Eth\_FrameType

Std\_Types.h Std\_ReturnType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

<span id="page-55-1"></span>**8.1 Imported types** 

**[SWS\_TCPIP\_00008]**⌈

Csm

Dem

Eth

KeyM

Std

<span id="page-55-2"></span>⌋()

**8.2 Type definitions**

*Name* TcpIp\_ConfigType

implementation specific

specific.

*Description* Configuration data structure of the TcpIp module.

*Type* --

**[SWS\_TCPIP\_00067]**⌈

*Kind* Structure

*via* TcpIp.h

*Elements*

*Available* 

TCPIP\_AF\_INET 0x02 Use IPv4

TCPIP\_AF\_INET6 0x1c Use IPv6

TCPIP\_IPPROTO\_TCP 0x06 Use TCP

TCPIP\_IPPROTO\_UDP 0x11 Use UDP

57 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Comment* This is the code for the address format of this address

*Description* Generic structure used by APIs to specify an IP address. (A specific address type can be derived from this structure via a cast to the specific struct type.)

⌋()

*Range*

⌋()

*Range*

⌋()

**[SWS\_TCPIP\_00009]**⌈

*Kind* Type

*Derived from* uint16

*Available via* TcpIp.h

**[SWS\_TCPIP\_00010]**⌈

*Name* TcpIp\_DomainType

*Description* TcpIp address families.

*Name* TcpIp\_ProtocolType

*Description* Protocol type used by a socket.

*Type* TcpIp\_DomainType

*Kind* Enumeration

*Available via* TcpIp.h

*Name* TcpIp\_SockAddrType

domain

**[SWS\_TCPIP\_00012]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*via* TcpIp.h

**[SWS\_TCPIP\_00013]**⌈

58 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Description* This structure defines a IPv6 address type which can be derived from the generic

*Comment* IPv6 address in network byte order

*Comment* This is the code for the address format of this address

*Name* TcpIp\_SockAddrInetType

domain

port

addr

*Type* TcpIp\_DomainType

*Type* uint16

*Size* 1

address structure via cast.

*Type* TcpIp\_DomainType

*Type* uint16

*Size* 4

address structure via cast.

*Comment* port number

*Type* Array of uint32

*Comment* port number

*Type* Array of uint32

*Comment* IPv4 address in network byte order

*Description* This structure defines an IPv4 address type which can be derived from the generic

*Comment* This is the code for the address format of this address

*Kind* Structure

*Elements*

*Available* 

*Elements*

⌋()

*via* TcpIp.h

**[SWS\_TCPIP\_00014]**⌈

*Kind* Structure

*Name* TcpIp\_SockAddrInet6Type

domain

port

addr

59 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

i.e. no communication is possible.

TCPIP\_STATE\_ -- TCP/IP stack state for a specific EthIf controller is STARTUP,

TCP/IP stack state for a specific EthIf controller is ONLINE, i.e. communication via at least one IP address is possible.

TCP/IP stack state for a specific EthIf controller is ONHOLD, i.e. no communication is currently possible (e.g. link down).

TCP/IP stack state for a specific EthIf controller is OFFLINE,

*Description* Address identification type for unique identification of a local IP address and EthIf

Controller configured in the TcpIp module.

*Basetype Variation*

*Description* Socket identifier type for unique identification of a TcpIp stack socket. TCPIP\_ SOCKETID\_INVALID shall specify an invalid socket handle.

uint16 --

uint8 --

*Available* 

⌋()

*via* TcpIp.h

**[SWS\_TCPIP\_00030]**⌈

*Kind* Type

*from* uint8

*via* TcpIp.h

**[SWS\_TCPIP\_00038]**⌈

*Kind* Type

*Derived from*

*Available* 

⌋()

*Range*

*via* TcpIp.h

**[SWS\_TCPIP\_00073]**⌈

*Kind* Enumeration

*Name* TcpIp\_StateType

TCPIP\_STATE\_ ONLINE --

TCPIP\_STATE\_ ONHOLD --

TCPIP\_STATE\_ OFFLINE --

*Name* TcpIp\_SocketIdType

*Derived* 

*Available* 

⌋()

*Name* TcpIp\_LocalAddrIdType

local IP address is assigned, but cannot be used

as the network is not active

STARTUP i.e. IP address assignment in progress or ready for manual

TCPIP\_STATE\_ SHUTDOWN --

*Available* 

⌋()

*Range*

*Available* 

⌋()

*Range*

*via* TcpIp.h

**[SWS\_TCPIP\_00031]**⌈

*Kind* Enumeration

*Name* TcpIp\_EventType

*via* TcpIp.h

**[SWS\_TCPIP\_00082]**⌈

*Kind* Enumeration

*Name* TcpIp\_IpAddrStateType

TCPIP\_IPADDR\_STATE\_

TCPIP\_IPADDR\_STATE\_ ONHOLD --

TCPIP\_IPADDR\_STATE\_

*Description* Specifies the state of local IP address assignment

TCPIP\_TCP\_CLOSED 0x02

TCPIP\_TCP\_FIN\_

TCPIP\_TLS\_ HANDSHAKE\_ SUCCEEDED

ASSIGNED -- local IP address is assigned

UNASSIGNED -- local IP address is unassigned

*Description* Specifies the TcpIp state for a specific EthIf controller.

start, communication is currently not possible.

controller, release of IP address assignment.

TCP/IP stack state for a specific EthIf controller is SHUTDOWN, i.e. release of resources using the EthIf

60 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TCPIP\_TCP\_RESET 0x01 TCP connection was reset, TCP socket and all

released.

TCPIP\_UDP\_CLOSED 0x04 UDP socket and all related resources have been released.

connection available.

RECEIVED 0x03 A FIN signal was received on the TCP

related resources have been released.

connection, TCP socket is still valid.

0x05 TLS handshake successfully established, TLS

TCP connection was closed successfully, TCP socket and all related resources have been

Linklocal IPv4/IPv6 address assignment using

Dynamic configured IPv4/IPv6 address by

Dynamic configured IPv4/IPv6 address by

All configured TcpIpAssignmentMethods with TcpIpAssignmentTrigger set to TCPIP\_

operation failed because of an ARP/NDP cache

61 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TCPIP\_E\_OK -- operation completed successfully.

miss.

TCPIP\_E\_NOT\_OK -- operation failed.

TCPIP\_E\_PENDING -- operation in progress

TCPIP\_E\_PHYS\_ADDR\_ MISS --

ASSIGNMENT\_STATIC -- Static configured IPv4/IPv6 address.

DoIP parameters.

Router Advertisement.

DHCP.

MANUAL

ASSIGNMENT\_LINKLOCAL -- Linklocal IPv4/IPv6 address assignment.

--

--

*Description* Events reported by TcpIp.

*Name* TcpIp\_IpAddrAssignmentType

TCPIP\_IPADDR\_

TCPIP\_IPADDR\_

TCPIP\_IPADDR\_

TCPIP\_IPADDR\_

TCPIP\_IPADDR\_ ASSIGNMENT\_IPV6\_

TCPIP\_IPADDR\_

ROUTER

DOIP

ASSIGNMENT\_LINKLOCAL\_

ASSIGNMENT\_DHCP --

ASSIGNMENT\_ALL --

*Description* Specification of IPv4/IPv6 address assignment policy.

*Available* 

⌋()

*Range*

*Available* 

⌋()

*Range*

*via* TcpIp.h

**[SWS\_TCPIP\_00066]**⌈

*Kind* Enumeration

*Available* TcpIp.h

*Name* TcpIp\_ReturnType

*Description* TcpIp specific return type.

*via* TcpIp.h

**[SWS\_TCPIP\_00065]**⌈

*Kind* Enumeration

62 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*via*

⌋()

**[SWS\_TCPIP\_00126]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Name* TcpIp\_ParamIdType

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_ NAGLE 0x02

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_ KEEPALIVE\_TIME 0x05

TCPIP\_PARAMID\_TCP\_ KEEPALIVE\_PROBES\_

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_TCP\_

TCPIP\_PARAMID\_

TCPIP\_PARAMID\_

TCPIP\_PARAMID\_UDP\_ CHECKSUM 0x0c

TCPIP\_PARAMID\_TLS\_

MAX

TCPIP\_PARAMID\_TTL 0x04

TCPIP\_PARAMID\_

RXWND\_MAX 0x00 Specifies the maximum TCP receive window for the socket. [uint16]

FRAMEPRIO 0x01 Specifies the frame priority for outgoing frames on the socket. [uint8]

KEEPALIVE 0x03 Specifies if TCP Keep Alive Probes are sent on the

header. [uint8]

KEEPALIVE\_INTERVAL 0x07 Specifies the interval in [s] between subsequent

OPTIONFILTER 0x08 Specifies which TCP option filter shall be applied

PATHMTU\_ENABLE 0x09 Specifies if the Path MTU Discovery shall be

FLOWLABEL 0x0a The 20-bit Flow Label according to IETF RFC 6437. [uint32]

TCPIP\_PARAMID\_DSCP 0x0b The 6-bit Differentiated Service Code Point

keepalive probes. [uint32]

on the related socket. [uint8]

enabled or not. [boolean]

socket connection. [boolean]

Specifies if the Nagle Algorithm according to IETF RFC 1122 (chapter 4.2.3.4 When to Send Data) is

Specifies the time to live value for outgoing frames on the socket. For IPv6 this parameter specifies the value of the HopLimit field used in the IPv6

Specifies the time in [s] between the last data packet sent (simple ACKs are not considered data)

and the first keepalive probe. [uint32]

0x06 Specifies the maximum number of times that a keepalive probe is retransmitted. [uint16]

performed on the related socket. [boolean]

0x0c Specifies if UDP checksum handling shall be enabled (TRUE) or skipped (FALSE) on the

according to IETF RFC 2474. [uint8]

related socket. [boolean]

CONNECTION\_ 0x0d 0x0d is used to assign a TLS connection reference to a TCP socket.

defines the value used as wildcard for all

IP6 address parts

TCP Retransmission timeout before a unacknowledged segment is retransmitted (overrides TcpIpTcpRetransmissionTimeout

(ECUC\_TcpIp\_00068))

VENDOR\_SPECIFIC 0x80 Start of vendor specific range of parameter IDs. [vendor specific]

63 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

implementation

specific

ASSIGNMENT

RETRANSMIT\_ TIMEOUT

TCPIP\_PARAMID\_

*Available* 

⌋()

⌋()

*via* TcpIp.h

**[SWS\_TCPIP\_00133]**⌈

*Kind* Type

*Derived from* uint32

*Available via* TcpIp.h

**[SWS\_TCPIP\_00132]**⌈

*Kind* Type

*from* uint32

*via* TcpIp.h

**[SWS\_TCPIP\_00134]**⌈

*Kind* Type

*Range* TCPIP\_IP6ADDR\_ ANY

*Description* IP6 address wildcard.

*Name* TcpIpPortWildcardType

*Derived* 

*Available* 

⌋()

*Name* TcpIpIpAddrWildcardType

*Description* IP address wildcard.

*Name* TcpIpIp6AddrWildcardType

TCPIP\_PARAMID\_TCP\_

0x0e

*Description* Type for the specification of all supported Parameter IDs and their data types.

*Range* TCPIP\_IPADDR\_ANY implementation specific defines the value used as wildcard

defines the value used as

wildcard

64 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

ENTRY\_VALID, TCPIP\_ARP\_ENTRY\_STALE)

*Comment* state of the address entry (TCPIP\_ARP\_ENTRY\_STATIC, TCPIP\_ARP\_

*Derived from* uint16

*Available via* TcpIp.h

**[SWS\_TCPIP\_00135]**⌈

*Kind* Type

*Available via* TcpIp.h

**[SWS\_TCPIP\_91004]**⌈

*Kind* Structure

*Elements*

*Derived* 

⌋()

⌋()

*Description* Port wildcard.

*Name* TcpIpLocalAddrIdWildcardType

*from* TcpIp\_LocalAddrIdType

*Range* TCPIP\_LOCALADDRID\_ ANY

*Name* TcpIp\_ArpCacheEntryType

InetAddr

*Size* 1

*Size* 6

*Type* uint8

*Description* TcpIp\_ArpCacheEntries elements type

PhysAddr

State

*Type* Array of uint32

*Type* Array of uint8

*Comment* IPv4 address in network byte order

*Comment* physical address in network byte order

*Description* LocalAddrId wildcard.

*Range* TCPIP\_PORT\_ANY -- Zero (0) is used as wildcard

implementation

specific

65 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Available* 

*Elements*

*Available* 

⌋()

*via* TcpIp.h

**[SWS\_TCPIP\_91010]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

⌋()

*via* TcpIp.h

**[SWS\_TCPIP\_91003]**⌈

*Kind* Structure

*Name* TcpIp\_NdpCacheEntryType

Inet6Addr

PhysAddr

State

*Size* 4

*Size* 6

*Type* uint8

*Name* TcpIp\_MeasurementIdxType

TCPIP\_MEAS\_DROP\_

TCPIP\_MEAS\_DROP\_

TCPIP\_MEAS\_DROP\_

*Description* TcpIp\_NdpCacheEntries elements type

*Type* Array of uint32

*Type* Array of uint8

*Comment* IPv6 address in network byte order

*Comment* physical address in network byte order

*Comment* state of the address entry (TCPIP\_NDP\_ENTRY\_STATIC, TCPIP\_NDP\_

TCP 0x01 Measurement index of dropped PDUs caused by

UDP 0x02 Measurement index of dropped PDUs caused by

IPV4 0x03 Measurement index of dropped datagrams

invalid destination TCP-Port

invalid destination UDP-Port

caused by invalid IPv4 address

ENTRY\_VALID, TCPIP\_NDP\_ENTRY\_STALE)

66 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TCPIP\_MEAS\_DROP\_

TCPIP\_MEAS\_ RESERVED\_1

TCPIP\_MEAS\_ RESERVED\_2

TCPIP\_MEAS\_ RESERVED\_3

*Name* TcpIp\_TlsConnectionIdType

*Available* 

⌋()

*via* TcpIp.h

**[SWS\_TCPIP\_91011]**⌈

*Kind* Type

*Derived from*

*Available* 

⌋()

*via* TcpIp.h

**8.3.1 General**

*Service* 

**8.3.1.1 TcpIp\_Init [SWS\_TCPIP\_00002]**⌈

*Name* TcpIp\_Init

*Syntax* void TcpIp\_Init (

<span id="page-65-0"></span>**8.3 Function definitions**

*Description* Index to select specific measurement data

IPV6 0x04 Measurement index of dropped datagrams

0x7F reserved by AUTOSAR

EF Vendor specific range

0x05-

0x80-0x

0xF0-0x

*Basetype Variation*

*Description* TLS connection identifier type for unique identification of a TLS connection. TCPIP\_

TLSCONNECTIONID\_INVALID shall specify an invalid TLS connection handle.

uint16 --

uint8 --

<span id="page-65-1"></span>This is a list of functions provided for upper layer modules.

TCPIP\_MEAS\_ALL 0xFF represents all measurement indexes

caused by invalid IPv6 address

FE reserved by AUTOSAR (future use)

67 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

const TcpIp\_ConfigType\* ConfigPtr

*(in)* ConfigPtr Pointer to the configuration data of the TcpIp module

This service initializes the TCP/IP Stack. TcpIp\_Init may not block the start-up process for an indefinite amount of time. Caveats: The call of this service is

mandatory before using the TcpIp instance for further processing.

void TcpIp\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* void None

**8.3.1.2 TcpIp\_GetVersionInfo**

*Service Name* TcpIp\_GetVersionInfo

)

*Description* Returns the version information.

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

⌋()

*(inout)* None

*(out)* None

*Available via* TcpIp.h

**[SWS\_TCPIP\_00004]**⌈

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* TcpIp.h

*[hex]* 0x01

68 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Description* By this API service the TCP/IP stack is requested to close the socket and release all

[SWS\_TCPIP\_00005]⌈ The function TcpIp\_GetVersionInfo shall return the version

[SWS\_TCPIP\_00006]⌈ The function TcpIp\_GetVersionInfo shall be pre compile time

configurable On/Off by the configuration parameter: TCPIP\_VERSION\_INFO\_API⌋()

information of this module. The version information includes:

Std\_ReturnType TcpIp\_Close ( TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

SocketId Socket handle identifying the local socket resource.

and releasing all related resources.

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted.

TRUE: connection will immediately be terminated by sending a RST-Segment and releasing all related resources. FALSE: connection will be terminated after performing a regular connection termination handshake

boolean Abort

- Vendor specific version numbers (BSW00407).

<span id="page-67-0"></span>**8.3.2 Core Communication Control**

- Module Id - Vendor Id

**8.3.2.1 TcpIp\_Close [SWS\_TCPIP\_00017]**⌈

*Name* TcpIp\_Close

)

*Sync/Async* Asynchronous

Abort

Std\_- Return-Type

related resources.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* TcpIp.h

*(in)*

*[hex]* 0x04

⌋()

69 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00109]⌈ The service TcpIp\_Close() shall perform the following actions

(a1) abort = FALSE: the connection shall be terminated after performing a regular

(a2) abort = TRUE: connection shall immediately be terminated by sending a RST-

(b) if the socket is in the Listen state, the Listen state shall be left immediately and

[SWS\_TCPIP\_00110]⌈ The service TcpIp\_Close() shall release all related resources

immediately for the socket specified by SocketId in case it is a UDP socket .⌋()

Note: The upper layer will be notified via Up\_TcpIpEvent(TCPIP\_TCP\_CLOSED, TCPIP\_TCP\_RESET or TCPIP\_UDP\_CLOSED) after the socket and all related resources have been released. After this call the SocketId is invalid until allocated

for the socket specified by SocketId in case it is a TCP socket:

Std\_ReturnType TcpIp\_Bind ( TcpIp\_SocketIdType SocketId,

uint16\* PortPtr

then.

TcpIp\_LocalAddrIdType LocalAddrId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

to bind the socket to.

be specified as LocalAddrId.

SocketId Socket identifier of the related local socket resource.

IP address identifier representing the local IP address and EthIf controller

Note: to listen to all EthIf controller, TCPIP\_LOCALADDRID\_ANY has to

Note: to listen on any IP addresss of a EthIf controller, the configuration parameter TcpIpStaticIpAddress referenced by LocalAddrId must be set to "ANY". The remote IP address of an incoming packet has no effect

In case the socket shall be used as client socket, the IP address and Eth

If controller represented by LocalAddrId is used for transmission. Note: for an automatic selection of the Local IP address and EthIf Controller, TCPIP\_LOCALADDRID\_ANY has to be specified as Local

connection termination handshake and releasing all related resources.

(a) if the connection is active and

Segment and releasing all related resources.

related resources shall be released.⌋()

again with TcpIp\_GetSocket().

**8.3.2.2 TcpIp\_Bind [SWS\_TCPIP\_00015]**⌈

*Name* TcpIp\_Bind

)

*Sync/Async* Synchronous

Local AddrId

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x05

⌋()

Pointer to memory where the local port to which the socket shall be bound is specified. In case the parameter is specified as TCPIP\_PORT\_ ANY, the TCP/IP stack shall choose the local port automatically from the range 49152 to 65535 and shall update the parameter to the chosen

E\_NOT\_OK The request has not been accepted (e.g. address in use)

70 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

AddrId.

value.

Result of operation

E\_OK The request has been accepted

*Description* By this API service the TCP/IP stack is requested to bind a UDP or TCP socket to a

[SWS\_TCPIP\_00111]⌈ The service TcpIp\_Bind() shall bind the socket specified by parameter SocketId to the local resource specified by parameters LocalAddrId and

Note: Sockets that shall be switched in a listening state later on must be bound to a local resource. Optionally this API can be used to specify the local IP address and

[SWS\_TCPIP\_00146]⌈ TcpIp\_Bind() shall check if there is another socket already bound to the same port, protocol and local address and if that is the case refuse the

request and return E\_NOT\_OK. If development error detection is enabled, the

[SWS\_TCPIP\_00147]⌈ If development error detection is enabled: TcpIp\_Bind()

TcpIp\_Bind() shall refuse the request and raise the development error code

[SWS\_TCPIP\_00254]⌈ TcpIp\_Bind() shall check if the local address specified by LocalAddrId is assigned and if that is not the case refuse the request and return

port used by later calls of TcpIp\_TcpConnect() or TcpIp\_UdpTransmit().

service TcpIp\_Bind() shall also raise the development error code

shall check if the parameter LocalAddrId is valid. If the check fails,

TCPIP\_E\_ADDRNOTAVAIL instead.⌋(SRS\_BSW\_00323)

*Parameters* 

*Parameters* 

*Return value*

⌋()

PortPtr.⌋()

*(inout)* PortPtr

*(out)* None

*Available via* TcpIp.h

TCPIP\_E\_ADDRINUSE.⌋()

E\_NOT\_OK⌋(SRS\_Eth\_00045)

*Service Name* TcpIp\_TcpConnect

**8.3.2.3 TcpIp\_TcpConnect**

**[SWS\_TCPIP\_00022]**⌈

Std\_- Return-Type

local resource.

71 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*Syntax*

*(inout)* None

*(out)* None

*Available via* TcpIp.h

**8.3.2.4 TcpIp\_TcpListen [SWS\_TCPIP\_00023]**⌈

*Service ID [hex]* 0x07

*Service Name* TcpIp\_TcpListen

)

*(in)*

*[hex]* 0x06

)

*Sync/Async* Asynchronous

Remote

Std\_- Return-Type

the configured peer.

socket specified with parameter RemoteAddrPtr.⌋()

development error code TCPIP\_E\_PARAM\_POINTER.⌋()

uint16 MaxChannels

Std\_ReturnType TcpIp\_TcpListen ( TcpIp\_SocketIdType SocketId,

Std\_ReturnType TcpIp\_TcpConnect ( TcpIp\_SocketIdType SocketId,

const TcpIp\_SockAddrType\* RemoteAddrPtr

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

AddrPtr found.

SocketId Socket identifier of the related local socket resource.

AddrPtr IP address and port of the remote host to connect to.

E\_OK: The request has been accepted

*Description* By this API service the TCP/IP stack is requested to establish a TCP connection to

connection between the local socket specified by parameter SocketId and the remote

[SWS\_TCPIP\_00129]⌈ ⌈If development error detection is enabled and the parameter RemoteAddrPtr equals NULL\_PTR, the TcpIp\_TcpConnect function shall raise the

[SWS\_TCPIP\_00112]⌈ The service TcpIp\_TcpConnect() shall establish a TCP

E\_NOT\_OK: The request has not been accepted, e.g. connection is already established or no route to destination specified by remote

72 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

SocketId Socket identifier of the related local socket resource.

Length Number of bytes finally consumed by the upper layer.

*Sync/Async* Asynchronous

Max Channels

Type

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* TcpIp.h

MaxChannels.⌋()

*Syntax*

**8.3.2.5 TcpIp\_TcpReceived**

*Service Name* TcpIp\_TcpReceived

)

**[SWS\_TCPIP\_00024]**⌈

*Service ID [hex]* 0x08

*Parameters (in)*

*Sync/Async* Asynchronous

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

listen connection.

SocketId Socket identifier of the related local socket resource.

E\_OK: The request has been accepted

not configured to be a server socket.

*Description* By this API service the TCP/IP stack is requested to listen on the TCP socket

[SWS\_TCPIP\_00113]⌈ The service TcpIp\_TcpListen() shall put the socket specified by SocketId to the listen state (i.e. local socket is listening for incoming connections).

[SWS\_TCPIP\_00114]⌈ TcpIp shall derive a separate socket from the listen socket to establish a new connection from an incoming connection request on the listen socket

and limit the number of new parallel connections to the value specified by

Std\_ReturnType TcpIp\_TcpReceived ( TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

uint32 Length

specified by the socket identifier.

Maximum number of new parallel connections established on this

E\_NOT\_OK: The request has not been accepted, the socket is

E\_NOT\_OK: The request has not been accepted

73 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Description* By this API service the TCP/IP stack is requested to change the TcpIp state of the communication network identified by EthIf controller index.

CtrlIdx EthIf controller index to identify the communication network where

the TcpIp state is requested.

E\_OK: Service accepted E\_NOT\_OK: Service denied

*Parameters* 

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* TcpIp.h

Type

*(in)*

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* TcpIp.h

stack.

consumed bytes specified by Length.⌋()

**8.3.2.6 TcpIp\_RequestComMode**

*Service Name* TcpIp\_RequestComMode

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

uint8 CtrlIdx,

TcpIp\_StateType State

State Requested TcpIp state.

**[SWS\_TCPIP\_00070]**⌈

*[hex]* 0x09

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* By this API service the reception of socket data is confirmed to the TCP/IP

[SWS\_TCPIP\_00115]⌈ The service TcpIp\_TcpReceived() shall increase the TCP receive window of the socket specified by SocketId considering the number of finally

Std\_ReturnType TcpIp\_RequestComMode (

74 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

IP address index specifying the IP address for which an assignment

[SWS\_TCPIP\_00071]⌈ If TCPIP\_STATE\_ONLINE is requested, the TcpIp module shall initiate activation of the TcpIp communication on the related EthIf controller (e.g.

[SWS\_TCPIP\_00072]⌈ If TCPIP\_STATE\_OFFLINE is requested, the TcpIp module shall initiate deactivation of the TcpIp communication on the related EthIf controller

[SWS\_TCPIP\_00074]⌈ If TCPIP\_STATE\_ONHOLD is requested, the TcpIp module shall set the TcpIp communication to on hold, i.e. new transmit requests shall not be

[SWS\_TCPIP\_00089]⌈ If TCPIP\_STATE\_STARTUP or TCPIP\_STATE\_SHUTDOWN

TCPIP\_STATE\_STARTUP or TCPIP\_STATE\_SHUTDOWN are intermediate states arising from requesting TCPIP\_STATE\_OFFLINE or TCPIP\_STATE\_ONLINE.

Std\_ReturnType TcpIp\_RequestIpAddrAssignment (

const TcpIp\_SockAddrType\* LocalIpAddrPtr,

const TcpIp\_SockAddrType\* DefaultRouterPtr

TcpIp\_LocalAddrIdType LocalAddrId, TcpIp\_IpAddrAssignmentType Type,

shall be initiated.

is requested as state the function TcpIp\_RequestComMode shall abort with E\_NOT\_OK and report TCPIP\_E\_INV\_ARG if development error detection is

(e.g. close all sockets using the specified EthIf controller).⌋()

accepted, but sockets and assigned IP addresses shall be kept.⌋()

Note: According to [SWS\_TCPIP\_00075] and [SWS\_TCPIP\_00077]

<span id="page-73-0"></span>Requesting these intermediate states is not useful.

**8.3.3.1 TcpIp\_RequestIpAddrAssignment**

*Name* TcpIp\_RequestIpAddrAssignment

uint8 Netmask,

**[SWS\_TCPIP\_00037]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Id

LocalAddr

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x0A

**8.3.3 Extended Communication Control and Information**

start IP-Address assignment according to the configured IP address assignment

policy for the EthIf controller).⌋()

enabled.⌋()

75 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00299]⌈ In case TcpIp\_RequestIpAddrAssignment() is called with parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_ALL, the IP address assignment for the IP address table entry specified by LocalAddId shall be initiated

Type Type of IP address assignment which shall be initiated

Pointer to structure containing the IP address which shall be assigned to the EthIf controller indirectly specified via LocalAddrId. Note: This parameter is only used in case the parameter Type is set to TCPIP\_ IPADDR\_ASSIGNMENT\_STATIC, can be set to NULL\_PTR otherwise.

Network mask of IPv4 address or address prefix of IPv6 address in CIDR Notation. Note: This parameter is only used in case the parameter

Pointer to structure containing the IP address of the default router (gateway) which shall be assigned. Note: This parameter is only used in case the parameter Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_

Type is set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC.

STATIC, can be set to NULL\_PTR otherwise.

E\_OK: The request has been accepted

*Description* By this API service the local IP address assignment for the IP address specified by

[SWS\_TCPIP\_00116]⌈ The service TcpIp\_RequestIpAddrAssignment() shall

initiate the local IP address assignment according to the IP address table entry

[SWS\_TCPIP\_00079]⌈ In case TcpIp\_RequestIpAddrAssignment() is called with

TcpIpStaticIpAddressConfig container is configured for the LocalAddr specified by parameter LocalAddrId, TcpIp shall assign the IP address, netmask and default router specified by parameter LocalIpAddrPtr, Netmask and DefaultRouterPtr as

soon as TCPIP\_STATE\_ONLINE is requested or immediately if already requested.⌋()

[SWS\_TCPIP\_00080]⌈ In case a multicast address is assigned, TcpIp shall derive the related physical address from the multicast IP address and add the derived

parameter Type set to TCPIP\_IPADDR\_ASSIGNMENT\_STATIC and no

address to the Eth MAC address filter by calling EthIf\_UpdatePhys-

AddrFilter() with action set to ETH\_ADD\_TO\_FILTER.⌋()

specified by LocalAddId using the method specified by Type.⌋()

E\_NOT\_OK: The request has not been accepted

LocalIp AddrPtr

Netmask

Default RouterPtr

Std\_- Return-Type

LocalAddrId shall be initiated.

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* TcpIp.h

76 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

for all configured TcpIpAssignmentMethods with TcpIpAssignmentTrigger set to

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_MANUAL, TcpIp

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_MANUAL, TcpIp

TcpIpAssignmentTrigger set to TCPIP\_AUTOMATIC shall always be available.⌋()

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_AUTOMATIC,

LocalAddrId configured with TcpIpAssignmentTrigger set to TCPIP\_AUTOMATIC,

Std\_ReturnType TcpIp\_ReleaseIpAddrAssignment (

TcpIp\_LocalAddrIdType LocalAddrId

*Parameters (in)* LocalAddrId IP address index specifying the IP address for which an

assignment shall be released.

[SWS\_TCPIP\_00195]⌈ If TcpIp\_RequestIpAddrAssignment is called for a

[SWS\_TCPIP\_00196]⌈ If TcpIp\_ ReleaseIpAddrAssignment is called for a

[SWS\_TCPIP\_00198]⌈ If TcpIp\_RequestIpAddrAssignment is called for a

[SWS\_TCPIP\_00199]⌈ If TcpIp\_ReleaseIpAddrAssignment is called for a

shall consider the related assignment as available.⌋()

shall consider the related assignment as unavailable.⌋()

TcpIp shall reject the request and return E\_NOT\_OK.⌋()

TcpIp shall reject the request and return E\_NOT\_OK.⌋()

**8.3.3.2 TcpIp\_ReleaseIpAddrAssignment**

*Service Name* TcpIp\_ReleaseIpAddrAssignment

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

**[SWS\_TCPIP\_00078]**⌈

*Service ID [hex]* 0x0B

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*Syntax*

*Parameters* 

*Parameters* 

[SWS\_TCPIP\_00197]⌈ TcpIpAddrAssignments configured with

TCPIP\_MANUAL.⌋()

77 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Description* By this API service the local IP address assignment for the IP address specified

[SWS\_TCPIP\_00117]⌈ The service TcpIp\_ReleasepAddrAssignment() shall

Std\_ReturnType TcpIp\_ResetIpAssignment (

E\_NOT\_OK: switch port could not be initialized

release the local IP address assignment related to the IP address table entry

by LocalAddrId shall be released.

*Available via* TcpIp.h

specified by LocalAddId.⌋()

**[SWS\_TCPIP\_00215]**⌈

*Service ID [hex]* 0x1b

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* TcpIp.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.3.3 TcpIp\_ResetIpAssignment**

*Service Name* TcpIp\_ResetIpAssignment

)

void

*Return value* Std\_ReturnType E\_OK: success

*Description* Resets all learned IP-addresses to invalid values.

values (e.g. to 0.0.0.0 for IPv4 addresses).⌋(*SRS\_Eth\_00087*)

compile time configurable On/Off by the configuration parameter:

[SWS\_TCPIP\_00216]⌈ The service TcpIp\_ResetIpAssignment() shall reset all

started, the related address assignment method are started to obtain new IP

persistently stored IP addresses in the NvMBlock (see [\[ECUC\\_TcpIp\\_00184\]](#page-225-1)*)* to invalid

*Note:* The next time the TcpIpAddrAssignments configured with TCPIP\_STORE are

[SWS\_TCPIP\_00217]⌈ The service TcpIp\_ResetIpAssignment() shall be pre

TcpIpResetIPAssignmentApi (see [\[ECUC\\_TcpIp\\_00182\]](#page-128-0)).⌋(*SRS\_Eth\_00087*)

⌋()

*Syntax*

⌋()

addresses.

78 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Description* By this API service the TCP/IP stack sends an ICMP message according to the

**8.3.3.4 TcpIp\_IcmpTransmit**

*Service Name* TcpIp\_IcmpTransmit

)

uint8 Ttl, uint8 Type, uint8 Code,

uint16 DataLength, const uint8\* DataPtr

data)

Length length of ICMP message

Result of operation

Std\_ReturnType TcpIp\_IcmpTransmit ( TcpIp\_LocalAddrIdType LocalIpAddrId, const TcpIp\_SockAddrType\* RemoteAddrPtr,

> IP address identifier representing the local IP address and EthIf controller which shall be used for transmission of the ICMP message.

> type field value to be used in the ICMP message (Note: the value of the type field determines the format of the remaining ICMP message

Ttl Time to live value to be used for the ICMP message. If 0 is specified

AddrPtr pointer to struct representing the remote address

Code code field value to be used in the ICMP message

DataPtr Pointer to data which shall be sent as ICMP message data

E\_OK The ICMP message has been sent successfully

E\_NOT\_OK The ICMP message was not sent.

the default value shall be used.

**[SWS\_TCPIP\_00039]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* TcpIp.h

*(in)*

*[hex]* 0x0C

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

LocalIp AddrId

Remote

Type

Data

Std\_- Return-Type

specified parameters.

79 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00118]⌈ The service TcpIp\_IcmpTransmit() shall (a) construct an ICMP message according to the parameters Type, Code, DataLength and DataPtr and (b) transmit the ICMP message using the local IP address and EthIf controller specified by LocalIpAddrId to the destination specified by RemoteAddrPtr using a

> IP address identifier representing the local IP address and EthIf controller which shall be used for transmission of the ICMPv6

type field value to be used in the ICMPv6 message. (Note: the value of the type field determines the format of the remaining ICMPv6

HopLimit Hop Limit value to be used for the ICMPv6 message. If 0 is specified

Std\_ReturnType TcpIp\_IcmpV6Transmit ( TcpIp\_LocalAddrIdType LocalIpAddrId, const TcpIp\_SockAddrType\* RemoteAddrPtr,

time to live value according to the parameter Ttl.⌋()

uint8 HopLimit, uint8 Type, uint8 Code,

uint16 DataLength, const uint8\* DataPtr

message.

message data)

Length length of ICMPv6 message

Result of operation

AddrPtr pointer to struct representing the remote address

Code code field value to be used in the ICMPv6 message

DataPtr Pointer to data which shall be sent as ICMPv6 message data

E\_OK: The ICMPv6 message has been sent successfully

E\_NOT\_OK: The ICMPv6 message was not sent.

the default value shall be used.

**8.3.3.5 TcpIp\_IcmpV6Transmit**

)

*Service Name* TcpIp\_IcmpV6Transmit

**[SWS\_TCPIP\_00187]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x18

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

LocalIp AddrId

Remote

Type

Data

Std\_- Return-Type

80 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIp\_DhcpReadOption() shall check if the parameter LocalIpAddrId is valid. If the

IP address identifier representing the local IP address and EthIf

controller for which the DHCP option shall be read.

Will be overwritten with the length of the actual data.

Option DHCP option (note: according to IANA DHCP Options)

E\_OK requested data retrieved successfully. E\_NOT\_OK requested data could not be retrieved.

*(inout)* DataLength As input parameter, contains the length of the provided data buffer.

*Description* By this API service the TCP/IP stack retrieves DHCP option data identified by parameter option for already received DHCP options.

*(out)* DataPtr Pointer to memory containing DHCP option data

[SWS\_TCPIP\_00233]⌈ If development error detection is enabled:

Result of operation

*Description* By this API service the TCP/IP stack sends an ICMPv6 message according to the

[SWS\_TCPIP\_00230] ⌈The service TcpIp\_IcmpV6Transmit() shall (a) construct an ICMPv6 message according to the parameters Type, Code, DataLength and DataPtr and (b) transmit the ICMPv6 message using the local IP address and EthIf controller specified by LocalIpAddrId to the destination specified by RemoteAddrPtr using a

> Std\_ReturnType TcpIp\_DhcpReadOption ( TcpIp\_LocalAddrIdType LocalIpAddrId,

specified parameters.

Hop Limit value according to the parameter HopLimit.⌋()

uint8 Option, uint8\* DataLength, uint8\* DataPtr

*Available via* TcpIp.h

**8.3.3.6 TcpIp\_DhcpReadOption**

)

*Service Name* TcpIp\_DhcpReadOption

**[SWS\_TCPIP\_00040]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value* Std\_-

*Available via* TcpIp.h

⌋(SRS\_Eth\_00066)

*(in)*

*[hex]* 0x0D

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Id

LocalIpAddr

ReturnType

⌋()

81 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Parameters* DataLength As input parameter, contains the length of the provided data buffer.

IP address identifier representing the local IP address and EthIf

controller for which the DHCPv6 option shall be read.

Option DHCP option (note: according to IANA DHCP[v6] Options)

check fails, TcpIp\_DhcpReadOption() shall raise the development error

TcpIp\_DhcpReadOption() shall check if the parameter Option is valid. If the check

TcpIp\_DhcpReadOption() shall check if the parameter DataLength is valid (i.e. the

TcpIp\_DhcpReadOption() shall raise the development error TCPIP\_E\_INV\_ARG.⌋

[SWS\_TCPIP\_00236]⌈ If the requested option has been set for the address specified

by LocalIpAddrId, TcpIp\_DhcpReadOption() shall copy this option into the buffer provided by DataPtr, set the parameter DataLength to the length of the option and

[SWS\_TCPIP\_00237]⌈ If the requested option has not been set for the address specified by LocalIpAddrId, TcpIp\_DhcpReadOption() shall set the parameter DataLength to zero, leave the buffer provided by DataPtr unchanged and return

> Std\_ReturnType TcpIp\_DhcpV6ReadOption ( TcpIp\_LocalAddrIdType LocalIpAddrId,

[SWS\_TCPIP\_00234]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpReadOption() shall raise the development error

[SWS\_TCPIP\_00235]⌈ If development error detection is enabled:

buffer is large enough for the requested option). If the check fails,

TCPIP\_E\_INV\_ARG. ⌋(*SRS\_Eth\_00066*)

TCPIP\_E\_INV\_ARG. ⌋(*SRS\_Eth\_00066*)

(*SRS\_Eth\_00066*)

return E\_OK.⌋(*SRS\_Eth\_00066*)

**8.3.3.7 TcpIp\_DhcpV6ReadOption**

)

*Service Name* TcpIp\_DhcpV6ReadOption

uint16 Option, uint16\* DataLength, uint8\* DataPtr

E\_OK.⌋(*SRS\_Eth\_00066*)

**[SWS\_TCPIP\_00189]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x19

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Id

LocalIpAddr

82 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*(inout)* Will be overwritten with the length of the actual data.

*(out)* DataPtr Pointer to memory containing DHCPv6 option data

Result of operation

[SWS\_TCPIP\_00238]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00239]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpV6ReadOption() shall raise the development error

[SWS\_TCPIP\_00240]⌈ If development error detection is enabled:

buffer is large enough for the requested option). If the check fails,

check fails, TcpIp\_DhcpV6ReadOption() shall raise the development error

E\_OK: requested data retrieved successfully. E\_NOT\_OK: requested data could not be retrieved.

*Description* By this API service the TCP/IP stack retrieves DHCPv6 option data identified by parameter option for already received DHCPv6 options.

TcpIp\_DhcpV6ReadOption() shall check if the parameter LocalIpAddrId is valid. If the

TcpIp\_DhcpV6ReadOption() shall check if the parameter Option is valid. If the check

TcpIp\_DhcpV6ReadOption() shall check if the parameter DataLength is valid (i.e. the

TcpIp\_DhcpV6ReadOption() shall raise the development error TCPIP\_E\_INV\_ARG.⌋

[SWS\_TCPIP\_00241]⌈ If the requested option has been set for the address specified by LocalIpAddrId, TcpIp\_DhcpV6ReadOption() shall copy this option into the buffer provided by DataPtr, set the parameter DataLength to the length of the option and

[SWS\_TCPIP\_00242]⌈ If the requested option has not been set for the address specified by LocalIpAddrId, TcpIp\_DhcpV6ReadOption() shall set the parameter DataLength to zero, leave the buffer provided by DataPtr unchanged and return

*Parameters* 

*Return value* Std\_-

*Available via* TcpIp.h

⌋(SRS\_Eth\_00066)

(*SRS\_Eth\_00066*)

return E\_OK.⌋(*SRS\_Eth\_00066*)

**8.3.3.8 TcpIp\_DhcpWriteOption**

*Service Name* TcpIp\_DhcpWriteOption

E\_OK.⌋(*SRS\_Eth\_00066*)

**[SWS\_TCPIP\_00020]**⌈

ReturnType

TCPIP\_E\_INV\_ARG.⌋(*SRS\_Eth\_00066*)

TCPIP\_E\_INV\_ARG. ⌋(*SRS\_Eth\_00066*)

83 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Std\_ReturnType TcpIp\_DhcpWriteOption ( TcpIp\_LocalAddrIdType LocalIpAddrId,

DataLength length of DHCP option data

Result of operation E\_OK no error occured.

[SWS\_TCPIP\_00243]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00244]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpWriteOption() shall raise the development error

[SWS\_TCPIP\_00245]⌈ If development error detection is enabled:

check fails, TcpIp\_DhcpWriteOption() shall raise the development error

IP address identifier representing the local IP address and EthIf

controller for which the DHCP option shall be written.

E\_NOT\_OK DHCP option data could not be written.

Option DHCP option (note: according to IANA DHCP Options)

DataPtr Pointer to memory containing DHCP option data

*Description* By this API service the TCP/IP stack writes the DHCP option data identified by

TcpIp\_DhcpWriteOption() shall check if the parameter LocalIpAddrId is valid. If the

TcpIp\_DhcpWriteOption() shall check if the parameter Option is valid. If the check

TcpIp\_DhcpWriteOption() shall check if the parameter DataLength is valid (i.e. the length of the provided option is not larger than supported by the protocol). If the

uint8 Option, uint8 DataLength, const uint8\* DataPtr

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* TcpIp.h

⌋(SRS\_Eth\_00065)

Type

parameter option.

TCPIP\_E\_INV\_ARG. ⌋(*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG. ⌋(*SRS\_Eth\_00065*)

*(in)*

*[hex]* 0x0E

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Id

LocalIpAddr

84 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Description* By this API service the TCP/IP stack writes the DHCPv6 option data identified by

check fails, TcpIp\_DhcpWriteOption() shall raise the development error

[SWS\_TCPIP\_00246]⌈ If the length indicated by DataLength is larger than zero TcpIp\_DhcpWriteOption() shall set the option identified by Option to the value

[SWS\_TCPIP\_00247]⌈ If the length indicated by DataLength is equal to zero

Std\_ReturnType TcpIp\_DhcpV6WriteOption ( TcpIp\_LocalAddrIdType LocalIpAddrId,

DataLength length of DHCPv6 option data

Result of operation E\_OK: no error occured.

IP address identifier representing the local IP address and EthIf

controller for which the DHCPv6 option shall be written.

E\_NOT\_OK: DHCPv6 option data could not be written.

Option DHCP option (note: according to IANA DHCP[v6] Options

DataPtr Pointer to memory containing DHCPv6 option data

specified by LocalIpAddrId and return E\_OK.⌋(*SRS\_Eth\_00065*)

provided by DataPtr internally for the address specified by LocalIpAddrId and return

TcpIp\_DhcpWriteOption() shall unset the option identified by Option for the address

TCPIP\_E\_INV\_ARG.⌋(*SRS\_Eth\_00065*)

**8.3.3.9 TcpIp\_DhcpV6WriteOption**

*Service Name* TcpIp\_DhcpV6WriteOption

)

uint16 Option, uint16 DataLength, const uint8\* DataPtr

E\_OK.⌋(*SRS\_Eth\_00065*)

**[SWS\_TCPIP\_00190]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* TcpIp.h

Type

parameter option.

*(in)*

*[hex]* 0x1a

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Id

LocalIpAddr

85 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

ParameterId Identifier of the parameter to be changed

SocketId Socket identifier of the related local socket resource.

⌋(SRS\_Eth\_00065)

TCPIP\_E\_INV\_ARG. ⌋(*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG. ⌋(*SRS\_Eth\_00065*)

TCPIP\_E\_INV\_ARG.⌋(*SRS\_Eth\_00065*)

**8.3.3.10 TcpIp\_ChangeParameter**

*Service Name* TcpIp\_ChangeParameter

)

E\_OK.⌋(*SRS\_Eth\_00065*)

**[SWS\_TCPIP\_00016]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x0F

*Sync/Async* Synchronous

[SWS\_TCPIP\_00248]⌈ If development error detection is enabled:

[SWS\_TCPIP\_00249]⌈ If development error detection is enabled:

fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

[SWS\_TCPIP\_00250]⌈ If development error detection is enabled:

check fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

TcpIp\_DhcpV6WriteOption() shall check if the parameter LocalIpAddrId is valid. If the

TcpIp\_DhcpV6WriteOption() shall check if the parameter Option is valid. If the check

TcpIp\_DhcpV6WriteOption() shall check if the parameter DataLength is valid (i.e. the

length of the provided option is not larger than supported by the protocol). If the check fails, TcpIp\_DhcpV6WriteOption() shall raise the development error

[SWS\_TCPIP\_00251]⌈ If the length indicated by DataLength is larger than zero TcpIp\_DhcpV6WriteOption() shall set the option identified by Option to the value provided by DataPtr internally for the address specified by LocalIpAddrId and return

[SWS\_TCPIP\_00252]⌈ If the length indicated by DataLength is equal to zero TcpIp\_DhcpV6WriteOption() shall unset the option identified by Option for the

address specified by LocalIpAddrId and return E\_OK.⌋(*SRS\_Eth\_00065*)

Std\_ReturnType TcpIp\_ChangeParameter (

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

TcpIp\_SocketIdType SocketId, TcpIp\_ParamIdType ParameterId, const uint8\* ParameterValue

ParameterValue Pointer to memory containing the new parameter value

E\_NOT\_OK: The parameter could not be changed.

Local address identifier referring to the local IP address which shall be

Pointer to struct where the IP address of the default router (gateway) is stored (struct member "port" is not used and of arbitrary value). The

Pointer to memory where Network mask of IPv4 address or address

Pointer to a struct where the IP address shall be stored. The struct member domain shall be set to the desired TcpIp\_DomainType and it shall be ensured that the struct is large enough to store an address of the selected type (INET or INET6). Struct members not related to the IP

*Return value* Std\_ReturnType E\_OK: The parameter has been changed successfully.

*Description* By this API service the TCP/IP stack is requested to change a parameter of a socket. E.g. the Nagle algorithm may be controlled by this API.

[SWS\_TCPIP\_00119]⌈ The service TcpIp\_ChangeParameter() shall change the parameter specified by ParameterId with the value (casted to the respective data

type) specified by ParameterValue for the SocketId.⌋()

uint8\* NetmaskPtr,

obtained.

Std\_ReturnType TcpIp\_GetIpAddr (

TcpIp\_LocalAddrIdType LocalAddrId, TcpIp\_SockAddrType\* IpAddrPtr,

TcpIp\_SockAddrType\* DefaultRouterPtr

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* TcpIp.h

**8.3.3.11 TcpIp\_GetIpAddr**

*Name* TcpIp\_GetIpAddr

)

*Sync/Async* Synchronous

LocalAddr

IpAddrPtr

Default RouterPtr

Netmask Ptr

Id

*Reentrancy* Reentrant

**[SWS\_TCPIP\_00032]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x10

86 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

prefix of IPv6 address in CIDR Notation is stored

address are of arbitrary value and shall not be used.

struct must be of the same type and size as IpAddrPtr.

87 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

E\_OK The request was successful

Result of operation

specified via IpAddrId.

*Parameters (in)* LocalAddrId Local address identifier implicitely specifing the EthIf controller for

which the physical address shall be obtained.

address) in network byte order is stored

Pointer to the memory where the physical source address (MAC

E\_NOT\_OK The request was not successful, e.g. no unique Ctrl

*Return value*

⌋()

()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(out)*

Std\_- Return-Type

router

*Available via* TcpIp.h

TCPIP\_E\_INV\_ARG.⌋()

**[SWS\_TCPIP\_00033]**⌈

*[hex]* 0x11

*(inout)* None

*Return value* Std\_Return-

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

PhysAddr Ptr

Type

**8.3.3.12 TcpIp\_GetPhysAddr**

*Service Name* TcpIp\_GetPhysAddr

)

Result of operation

E\_OK: The request was successful

and the local domain type do not match

*Description* Obtains the local IP address actually used by LocalAddrId, the netmask and default

[SWS\_TCPIP\_00205]⌈ TcpIp\_GetIpAddr() shall refuse the request if the domain set in IpAddrPtr does not match the TcpIp\_DomainType of the selected local address and return E\_NOT\_OK. If development error detection is enabled, the

[SWS\_TCPIP\_00206]⌈ TcpIp\_GetIpAddr() shall refuse the request if the domain

TcpIp\_GetIpAddr() shall also raise the development error TCPIP\_E\_INV\_ARG.⌋

set in IpAddrPtr does not match the domain set in DefaultRouterPtr and

return E\_NOT\_OK. If development error detection is enabled, the service

Std\_ReturnType TcpIp\_GetPhysAddr ( TcpIp\_LocalAddrIdType LocalAddrId,

uint8\* PhysAddrPtr

service TcpIp\_GetIpAddr() shall also raise the development error

E\_NOT\_OK: The request was not successful, e.g. domain in IpAddrPtr

88 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Description* Obtains the physical source address used by the EthIf controller implicitly

TcpIp\_ReturnType TcpIp\_GetRemotePhysAddr (

CtrlIdx EthIf controller index to identify the related ARP/NDP table.

address is currently unknown.

*(out)* PhysAddrPtr Pointer to the memory where the physical address (MAC address)

provided via PhysAddrPtr

IpAddrPtr specifies the IP address for which the physical address shall be

specifies if the address resolution shall be initiated (TRUE) or not (FALSE) in case the physical address related to the specified IP

related to the specified IP address is stored in network byte order.

TCPIP\_E\_PHYS\_ADDR\_MISS: physical address currently unknown

TCPIP\_E\_OK: specified IP address resolved, physical address

(address resolution initiated if initRes set to TRUE)

TcpIp\_GetRemotePhysAddr queries the IP/physical address translation table specified by CtrlIdx and returns the physical address related to the IP address specified by IpAddrPtr. In case no physical address can be retrieved and parameter initRes is TRUE, address resolution for the specified IP address is initiated on the

const TcpIp\_SockAddrType\* IpAddrPtr,

specified via LocalAddrId.

**8.3.3.13 TcpIp\_GetRemotePhysAddr**

uint8 CtrlIdx,

uint8\* PhysAddrPtr, boolean initRes

retrieved

*Name* TcpIp\_GetRemotePhysAddr

*Available via* TcpIp.h

**[SWS\_TCPIP\_00137]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

initRes

ReturnType

local network.

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*Return value* TcpIp\_-

*Available via* TcpIp.h

*(in)*

*[hex]* 0x16

89 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00138]⌈ TcpIp\_GetRemotePhysAddr shall lookup the physical address for the IP address specified by IpAddrPtr at the IP/physical address

(1) If the physical address is already known, PhysAddrPtr shall be set to the related

(2) Otherwise it shall (a) initiate an address resolution if parameter initRes is set to TRUE and (b) return with TCPIP\_E\_PHYS\_ADDR\_MISS. PhysAddrPtr is not

[SWS\_TCPIP\_00139]⌈ TcpIp\_GetRemotePhysAddr shall immediately return with TCPIP\_E\_NOT\_OK if it is called with an IP address that is not part of the same sub network as the local address currently assigned to the controller identified by CtrlIdx.⌋

> Std\_ReturnType TcpIp\_GetCtrlIdx ( TcpIp\_LocalAddrIdType LocalAddrId,

*Parameters (in)* LocalAddrId Local address identifier implicitely specifing the EthIf controller that shall be returned.

*(out)* CtrlIdxPtr Pointer to the memory where the index of the controller related to LocalAddrId is stored

E\_OK the request was successful

E\_NOT\_OK the request was not successful.

Result of operation

*Description* TcpIp\_GetCtrlIdx returns the index of the controller related to LocalAddrId.

[SWS\_TCPIP\_00141]⌈ TcpIp\_GetCtrlIdx shall return the index of the controller

uint8\* CtrlIdxPtr

translation table related to the controller identified by CtrlIdx.

updated in this case.⌋()

**8.3.3.14 TcpIp\_GetCtrlIdx**

*Service Name* TcpIp\_GetCtrlIdx

)

**[SWS\_TCPIP\_00140]**⌈

*Service ID [hex]* 0x17

*(inout)* None

*Return value* Std\_Return-

*Available via* TcpIp.h

related to LocalAddrId.⌋()

Type

**8.3.3.15 TcpIp\_GetArpCacheEntries**

*Sync/Async* Synchronous

*Reentrancy* Reentrant

()

*Syntax*

*Parameters* 

*Parameters* 

⌋()

physical address and the function shall return with TCPIP\_E\_OK.

90 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIp\_GetArpCacheEntries() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by entryListPtr, set

**[SWS\_TCPIP\_91002]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_Return-

*Available via* TcpIp.h

Type

numberOf Elements

*Name* TcpIp\_GetArpCacheEntries

uint8 ctrlIdx,

uint32\* numberOfElements,

Std\_ReturnType TcpIp\_GetArpCacheEntries (

TcpIp\_ArpCacheEntryType\* entryListPtr

*(in)* ctrlIdx EthIf controller index to identify the related ARP table.

all entries in the cache if input value is 0).

E\_OK: physical address cache could be read.

Copies entries from the physical address cache of the IPv4 instance that is active on the EthIf controller specified by ctrlIdx into a user provided buffer. The function will copy all or numberOfElements into the output list. If input value of numberOf

Elements is 0 the function will not copy any data but only return the number of valid

*(out)* entryListPtr Pointer to memory where the list of cache entries shall be stored.

instance active on this controller)

entries in the cache. EntryListPtr may be NULL\_PTR in this case.

[SWS\_TCPIP\_00271]⌈ TcpIp\_GetArpCacheEntries() shall only consider entryListPtr

numberOfElements set to zero, TcpIp shall set the parameter numberOfElements to the number of valid entries in the physical address cache related to ctrlIdx, leave the

set to NULL\_PTR as valid if numberOfElements is set to zero.⌋()

buffer provided by entryListPtr unchanged and return E\_OK.⌋()

[SWS\_TCPIP\_00273]⌈ If the numberOfElements is greater zero,

[SWS\_TCPIP\_00272]⌈ If TcpIp\_GetArpCacheEntries() is called with

In: Maximum number of entries that can be stored in output entryList Ptr. Out: Number of entries written to output entryListPtr (Number of

E\_NOT\_OK: physical address cache could not be read (i.e. no IPv4

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*[hex]* 0x1d

91 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

numberOfElements set to zero, TcpIp shall set the parameter numberOfElements to

[SWS\_TCPIP\_00274]⌈ TcpIp\_GetNdpCacheEntries() shall only consider entryListPtr

set to NULL\_PTR as valid if numberOfElements is set to zero.⌋()

[SWS\_TCPIP\_00275]⌈ If TcpIp\_GetNdpCacheEntries() is called with

the parameter numberOfElements to the number of copied elements and return

Std\_ReturnType TcpIp\_GetNdpCacheEntries (

TcpIp\_NdpCacheEntryType\* entryListPtr

*(in)* ctrlIdx EthIf controller index to identify the related NDP table.

all entries in the cache if input value is 0).

E\_OK: physical address cache could be read.

Copies entries from the physical address cache of the IPv6 instance that is active on the EthIf controller specified by ctrlIdx into a user provided buffer. The function will copy all or numberOfElements into the output list. If input value of numberOf

Elements is 0 the function will not copy any data but only return the number of valid

*(out)* entryListPtr Pointer to memory where the list of cache entries shall be stored.

instance active on this controller)

entries in the cache. EntryListPtr may be NULL\_PTR in this case.

In: Maximum number of entries that can be stored in output entryList Ptr. Out: Number of entries written to output entryListPtr (Number of

E\_NOT\_OK: physical address cache could not be read (i.e. no IPv6

E\_OK.⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*[hex]* 0x1c

**[SWS\_TCPIP\_91001]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_Return-

*Available via* TcpIp.h

Type

numberOf Elements

**8.3.3.16 TcpIp\_GetNdpCacheEntries**

uint8 ctrlIdx,

uint32\* numberOfElements,

*Name* TcpIp\_GetNdpCacheEntries

92 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00284] ⌈The function TcpIp\_GetAndResetMeasurementData shall be

pre compile time configurable On/Off by the configuration parameter:

TcpIpGetAndResetMeasurementDataApi.⌋ (SRS\_Eth\_00129)

the number of valid entries in the physical address cache related to ctrlIdx, leave the

TcpIp\_GetNdpCacheEntries() shall copy up to that number of valid entries from the physical address cache related to ctrlIdx into the buffer provided by entryListPtr, set the parameter numberOfElements to the number of copied elements and return

> Std\_ReturnType TcpIp\_GetAndResetMeasurementData ( TcpIp\_MeasurementIdxType MeasurementIdx,

MeasurementIdx Data index of measurement data

*(out)* MeasurementDataPtr Reference to data buffer, where to copy

*Return value* Std\_ReturnType E\_OK: successful

MeasurementDataPtr in this case.

MeasurementResetNeeded Flag to trigger a reset of the measurement data

measurement data

E\_NOT\_OK: failed

Allows to read and reset detailed measurement data for diagnostic purposes. Get all MeasurementIdx's at once is not supported. TCPIP\_MEAS\_ALL shall only be used

to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for

buffer provided by entryListPtr unchanged and return E\_OK.⌋()

[SWS\_TCPIP\_00276]⌈ If the numberOfElements is greater zero,

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

**8.3.3.17 TcpIp\_GetAndResetMeasurementData**

*Name* TcpIp\_GetAndResetMeasurementData

E\_OK.⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Available via* TcpIp.h

*(inout)* None

*(in)*

*[hex]* 0x45

**[SWS\_TCPIP\_91006]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

93 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00285] ⌈If development error detection is enabled:

be copied.⌋ (SRS\_Eth\_00129)

(SRS\_Eth\_00129)

shall raise the development error TCPIP\_E\_UNINIT.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00295] ⌈TcpIp\_GetAndResetMeasurementData () shall accept

[SWS\_TCPIP\_00286] ⌈TcpIp\_GetAndResetMeasurementData ()shall return

[SWS\_TCPIP\_00287] ⌈For measurement index TCPIP\_MEAS\_DROP\_TCP TcpIp\_GetAndResetMeasurementData () shall return the number of all TCP datagrams which cannot be mapped to a valid local IP/Port.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00288] ⌈For measurement index TCPIP\_MEAS\_DROP\_UDP TcpIp\_GetAndResetMeasurementData () shall return the number of all UDP

[SWS\_TCPIP\_00289] ⌈For measurement index TCPIP\_MEAS\_DROP\_IPV4

[SWS\_TCPIP\_00290] ⌈For measurement index TCPIP\_MEAS\_DROP\_IPV6

[SWS\_TCPIP\_00291] ⌈TcpIp\_GetAndResetMeasurementData () shall return

shall be applied after measurement data has been read.⌋ (SRS\_Eth\_00129)

existing measurement data to 0, if MeasurementResetNeeded is true and

measurement index is set to TCPIP\_MEAS\_ALL.⌋ (SRS\_Eth\_00129)

[SWS\_TCPIP\_00293] ⌈TcpIp\_GetAndResetMeasurementData () shall reset all

[SWS\_TCPIP\_00292] ⌈TcpIp\_GetAndResetMeasurementData () shall additionally reset the measurement data to 0 if the MeasurementResetNeeded is true. The reset

datagrams, caused by invalid IP address.⌋ (SRS\_Eth\_00129)

datagrams, caused by invalid IP address.⌋ (SRS\_Eth\_00129)

E\_NOT\_OK if the requested measurement index is not supported.⌋

datagrams which cannot be mapped to a valid local IP/Port.⌋ (SRS\_Eth\_00129)

TcpIp\_GetAndResetMeasurementData () shall return the number of all dropped IPv4

TcpIp\_GetAndResetMeasurementData () shall return the number of all dropped IPv6

measurement data for selected measurement index.⌋ (SRS\_Eth\_00129)

MeasurementDataPtr set to NULL\_PTR. In this case the measurement data shall not

TcpIp\_GetAndResetMeasurementData () shall check that the service TcpIp\_Init () was previously called. If the check fails, TcpIp\_GetAndResetMeasurementData ()

94 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00369]⌈ If development error detection is enabled and the parameter RemoteAddrPtr equals NULL\_PTR, the TcpIp\_IsConnectionReady() function

[SWS\_TCPIP\_00294] ⌈All measurement data which counts data shall not overrun.⌋

TcpIp\_ReturnType TcpIp\_IsConnectionReady (

const TcpIp\_SockAddrType\* RemoteAddrPtr

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

address and port.

SocketId Socket handle identifying the local socket resource.

RemoteAddrPtr Pointer to the structure containing the requested remote IP

TCPIP\_E\_OK - SocketId is ready for communication.

TCPIP\_E\_PENDING - Connection establishment in progress.

TCPIP\_E\_NOT\_OK - Request was rejected.

API allows to check if a communication over this socket is possible for a dedicated remote address. It includes that the socket is bound, a physical address is available for the requested remote address and if a security association is configured that a

TcpIp\_SocketIdType SocketId,

secured connection is already established.

<span id="page-93-0"></span>shall raise the development error code TCPIP\_E\_PARAM\_POINTER.⌋()

(SRS\_Eth\_00129)

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* TcpIp.h

**8.3.4 Transmission**

**[SWS\_TCPIP\_00025]**⌈

*Service* 

**8.3.4.1 TcpIp\_UdpTransmit**

*Name* TcpIp\_UdpTransmit

*Return value* TcpIp\_ReturnType

*(in)*

*[hex]* 0x46

**[SWS\_TCPIP\_91016]**⌈

**8.3.3.18 TcpIp\_IsConnectionReady**

*Name* TcpIp\_IsConnectionReady

)

*Sync/Async* Synchronous

95 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

section 9.5.⌋()

otherwise.⌋()

⌋()

*(inout)* None

*(out)* None

*Available via* TcpIp.h

*(in)*

*[hex]* 0x12

Std\_ReturnType TcpIp\_UdpTransmit ( TcpIp\_SocketIdType SocketId,

const TcpIp\_SockAddrType\* RemoteAddrPtr,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

SocketId Socket identifier of the related local socket resource.

AddrPtr IP address and port of the remote host to transmit to.

Length indicates the payload size of the UDP datagram.

error, e.g. message is too long.

[SWS\_TCPIP\_00120]⌈ With respect to SWS\_TCPIP\_00191 and

*Description* This service transmits data via UDP to a remote node. The transmission of the data is immediately performed with this function call by forwarding it to EthIf.

SWS\_TCPIP\_00193, the service TcpIp\_UdpTransmit() shall immediately transmit TotalLength data bytes via UDP and the socket specified by SocketId to a remote socket specified by RemoteAddrPtr according to the sequence diagram specified in

[SWS\_TCPIP\_00121]⌈ DataPtr shall either point to a linear buffer of TotalLength

bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service TcpIp\_UdpTransmit() shall either use all data from the linear buffer if DataPtr is not a NULL\_PTR, or retrieve TotalLength data bytes from the upper layer by calling Up\_CopyTxData() one or multiple times in the context of this service

from upper layer via callback <Up>\_CopyTxData().

Pointer to a linear buffer of TotalLength bytes containing the data to be transmitted. In case DataPtr is a NULL\_PTR, TcpIp shall retrieve data

E\_OK: Request to transmit the UDP message has been accepted. E\_NOT\_OK: UDP message could not be sent because of a permanent

const uint8\* DataPtr,

uint16 TotalLength

)

DataPtr

Remote

Total

Std\_- Return-Type

*Sync/Async* Synchronous

96 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

window) and configuration parameter (e.g. Nagle algorithm) .

E\_OK: The request has been accepted

buffer space or the socket is not connected.

This service requests transmission of data via TCP to a remote node. The

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive

[SWS\_TCPIP\_00122]⌈ The service TcpIp\_UdpTransmit() shall select the local IP address and port for transmission if the socket specified by SocketId has not been

bound to a local resource via a previous call to TcpIp\_Bind().⌋()

Std\_ReturnType TcpIp\_TcpTransmit ( TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

Length Available data for transmission in bytes.

with new data if available).

transmission of the data is decoupled.

SocketId Socket identifier of the related local socket resource.

Pointer to a linear buffer of AvailableLength bytes containing the data to be transmitted. In case DataPtr is a NULL\_PTR, TcpIp shall retrieve

This parameter is only valid if DataPtr is a NULL\_PTR. Indicates how the TCP/IP stack retrieves data from upper layer if DataPtr is a NULL\_PTR. TRUE: the whole data indicated by availableLength shall be retrieved from the upper layer via one or multiple <Up>\_CopyTxData() calls within the context of this transmit function. FALSE: The TCP/IP stack may retrieve up to availableLength data from the upper layer. It is allowed to retrieve less than availableLength bytes. Note: Not retrieved data will be provided by upper layer with the next call to TcpIp\_TcpTransmit (along

E\_NOT\_OK: The request has not been accepted, e.g. due to a lack of

data from upper layer via callback <Up>\_CopyTxData().

const uint8\* DataPtr, uint32 AvailableLength, boolean ForceRetrieve

**8.3.4.2 TcpIp\_TcpTransmit**

*Name* TcpIp\_TcpTransmit

)

*Sync/Async* Asynchronous

DataPtr

Available

Force Retrieve

Std\_- Return-Type

**[SWS\_TCPIP\_00050]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x13

97 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00123]⌈ The service TcpIp\_TcpTransmit() shall transmit data via TCP and the socket specified by SocketId to the connected remote socket according

[SWS\_TCPIP\_00124]⌈ DataPtr shall either point to a linear buffer of AvailableLength bytes containing the data for transmission or be a NULL\_PTR. For data transmission the service TcpIp\_TcpTransmit() shall either use all data from the linear buffer if DataPtr is not a NULL\_PTR, or retrieve up to AvailableLength data bytes from the upper layer by calling Up\_CopyTxData() one or multiple times in the context of this

[SWS\_TCPIP\_00125]⌈ The service TcpIp\_TcpTransmit() shall retrieve exactly AvailableLength bytes from the upper layer if the parameter DataPtr is a NULL\_PTR and ForceRetrieve is TRUE. (If DataPtr is a NULL\_PTR and ForceRetrieve is FALSE,

Note: The TCP segment(s) are sent dependent on runtime factors (e.g. receive

to the sequence diagram specified in section [9.4.](#page-118-0)⌋()

TcpIp may retrieve less data then available).⌋()

**8.4 Call-back notifications**

*Service Name* TcpIp\_RxIndication

)

**8.4.1 TcpIp\_RxIndication**

**[SWS\_TCPIP\_00029]**⌈

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-96-0"></span>window) and configuration parameter (e.g. Nagle algorithm).

void TcpIp\_RxIndication (

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr,

uint8 CtrlIdx,

uint16 LenByte

*Parameters (in)* CtrlIdx Index of the EthIf controller.

<span id="page-96-1"></span>This is a list of functions provided for other modules.

*Available via* TcpIp.h

service otherwise.⌋()

⌋()

98 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

FrameType frame type of received Ethernet frame

Broadcast parameter to indicate a broadcast frame

header is not provided).

LenByte Length of received data.

order) of received Ethernet frame

*Description* By this API service the TCP/IP stack gets an indication and the data of a received

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

<span id="page-97-2"></span>For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral.*

void TcpIp\_MainFunction (

*Description* Schedules the TCP/IP stack. (Entry point for scheduling)

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

pointer to Physical source address (MAC address in network byte

Is

*Parameters* 

*Parameters* 

<span id="page-97-0"></span>⌋()

<span id="page-97-1"></span>reentrant.

*Syntax*

*(inout)* None

*(out)* None

*Return value* None

*Available via* TcpIp.h

**8.5 Scheduled functions**

**8.5.1 Terms and definitions**

**8.5.2 TcpIp\_MainFunction**

*Service Name* TcpIp\_MainFunction

)

void

**[SWS\_TCPIP\_00026]**⌈

*Service ID [hex]* 0x15

*Available via* SchM\_TcpIp.h

PhysAddr Ptr

frame.

99 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-98-0"></span>⌋()

the module.

*API Function*

Dem\_Set-

Det\_Report-

EthIf\_Get-

EthIf\_Set-

EthSM\_Tcp-IpMode-Indication

of the module.

EthIf\_-

<span id="page-98-2"></span>⌋()

EthIf\_- ProvideTx-Buffer

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*Header* 

EthSM\_ TcpIp.h

**8.6.2 Optional Interfaces**

**[SWS\_TCPIP\_00028]**⌈

*API Function Header* 

*File Description*

REPORTING)

callout shall be called.

**[SWS\_TCPIP\_00027]**⌈

EventStatus Dem.h

<span id="page-98-1"></span>In this chapter all interfaces required from other modules are listed.

This chapter defines all interfaces which are required to fulfill the core functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this

EthIf.h Provides access to a transmit buffer of the specified Ethernet controller.

This service is called by the TcpIp to report the actual TcpIp state (e.g.

PhysAddr EthIf.h Obtains the physical source address used by the indexed controller

PhysAddr EthIf.h Sets the physical source address used by the indexed controller.

Transmit EthIf.h Triggers transmission of a previously filled transmit buffer

online, offline).

*File Description*

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/ DemEventParameter/DemEventReportingType} == STANDARD\_

Uses the given data to perform an AEAD encryption and stores the ciphertext and the MAC in the memory locations pointed by the

Uses the given input data to perform a AEAD encryption and stores the ciphertext and the MAC in the memory locations pointed by the

Copies a key element to another key element in the same crypto driver. The keyElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset into the target key is also specified with this

Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is stored as a key element in the same key.

ciphertext pointer and Tag pointer.

ciphertext pointer and Tag pointer.

Csm\_Encrypt Csm.h Encrypts the given data and store the ciphertext in the memory location pointed by the result pointer.

hash.

function.

value pointer.

given data.

the given data.

software has to do this.

context data to the IdsM.

Det\_ReportError Det.h Service to report development errors.

M.

Csm.h

Csm.h

Csm.h

Csm\_Hash Csm.h Uses the given data to perform the hash calculation and stores the

ElementCopy Csm.h This function shall copy a key elements from one key to a target key.

Generate Csm.h Uses the given data to perform a MAC generation and stores the MAC

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is generated with the

Generate Csm.h Uses the given data to perform the signature calculation and stores the

Verify Csm.h Verifies the given MAC by comparing if the signature is generated with

Generate Csm.h Generate a random number and stores it in the memory location pointed by the result pointer.

in the memory location pointed to by the MAC pointer.

signature in the memory location pointed by the result pointer.

Update the physical source address to/from the indexed controller filter. If the Ethernet Controller is not capable to do the filtering, the

Csm\_Decrypt Csm.h Decrypts the given encrypted data and store the decrypted plaintext in

the memory location pointed by the result pointer.

100 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

IdsM.h This API is the application interface to report security events with

SecurityEvent IdsM.h This API is the application interface to report security events to the Ids

Csm\_AEAD-

Csm\_AEAD-

Csm\_Key-

Csm\_Key-ElementCopy-

Csm\_Key-ExchangeCalc-

Csm\_Key-ExchangeCalc-

Csm\_Mac-

Csm\_Random-

Csm\_Signature-

Csm\_Signature-

EthIf\_Update-

IdsM\_Set-

IdsM\_Set-SecurityEvent-

PhysAddrFilter EthIf.h

PubVal

Secret

Partial

Decrypt Csm.h

Encrypt Csm.h

101 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Protocol Socket protocol as sub-family of parameter type.

WithContextData

Certificate KeyM.h This function provides the certificate data

certificates.

interfaces is not fixed because they are configurable.

Certificate KeyM.h This function provides the certificate data to the key management module to temporarily store the certificate.

stored with other certificate IDs.

In this chapter all interfaces are listed where the target function could be configured.

The ServiceID of the functions defined in this chapter are specified at the upper layer

The target function is usually a call-back function. The names of these kind of

Std\_ReturnType TcpIp\_<Up>GetSocket (

TcpIp\_DomainType Domain, TcpIp\_ProtocolType Protocol, TcpIp\_SocketIdType\* SocketIdPtr

Domain IP address family.

This function verifies a certificate that was previously provided with KeyM\_SetCertificate() against already stored and provided certificates

certificates. It is a pre-requisite that the certificate that shall be checked has already been written with KeyM\_SetCertificate() and that the root certificate is either in the list or is already assigned to one of the other

This function performs a certificate verification against a list of

KeyM\_Get-

KeyM\_Set-

KeyM\_Verify-

KeyM\_Verify-

<span id="page-100-0"></span>⌋()

Certificate KeyM.h

CertificateChain KeyM.h

**8.6.3 Configurable interfaces**

module implementing the functions.

**8.6.3.1 TcpIp\_<Up>GetSocket**

*Name* TcpIp\_<Up>GetSocket

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_TCPIP\_00018]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x03

Pointer to socket identifier representing the requested socket. This socket identifier must be provided for all further API calls which requires a SocketId. Note: SocketIdPtr is only valid if return value is E\_

E\_NOT\_OK The request has not been accepted: no free socket

102 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

has been removed (FALSE)

CtrlIdx EthIf controller index of the related ARP/NDP table.

IpAddrPtr specifies the IP address of the changed ARP/NDP table entry

Ptr specifies the physical address of the changed ARP/NDP table entry

valid specifies if the ARP/NDP table entry is added or changed (TRUE) or

*Parameters* 

*Return value*

*Available via* TcpIp.h

layer.⌋(*SRS\_Eth\_00103*)

**[SWS\_TCPIP\_00143]**⌈

*Syntax*

*Parameters (in)*

*Parameters* 

*(inout)* None

**8.6.3.2 <Up\_PhysAddrTableChg>**

)

PhysAddr

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* <Up\_PhysAddrTableChg>

⌋(SRS\_Eth\_00103)

SocketId Ptr

Std\_- Return-Type

OK.

Result of operation

E\_OK The request has been accepted

*Description* By this API service the TCP/IP stack is requested to allocate a new socket. Note:

[SWS\_TCPIP\_00128]⌈ If development error detection is enabled, the service

raise the development error TCPIP\_E\_AFNOSUPPORT if it is invalid.⌋()

of the TcpIpSocketOwner container. Sockets allocated by a dedicated

void <Up\_PhysAddrTableChg> (

const uint8\* PhysAddrPtr,

uint8 CtrlIdx,

boolean valid

TcpIp\_<Up>GetSocket() shall check the parameter Domain for being valid and

[SWS\_TCPIP\_00222]⌈ For each configured TcpIpSocketOwner TcpIp shall provide a separate TcpIp\_<Up>GetSocket API by replacing the tag <Up> with the short name

TcpIp\_<Up>GetSocket API shall be assigned exclusively to the respective upper

const TcpIp\_SockAddrType\* IpAddrPtr,

Each accepted incoming TCP connection also allocates a socket resource.

*(out)*

103 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Description* This API is called by TcpIp in case of a change in the ARP/NDP table related to

the controller specified by CtrlIdx.

*Parameters* 

⌋()

*(out)* None

*Return value* None

*Available via* TcpIp\_Externals.h

104 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**8.6.3.3 SocketOwner functions** 

**8.6.3.3.1 <Up\_RxIndication> [SWS\_TCPIP\_00223]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

⌋(SRS\_Eth\_00103)

*Available via* configurable

**8.6.3.3.2 <Up\_TcpIpEvent> [SWS\_TCPIP\_00224]**⌈

*Service Name* <Up\_TcpIpEvent>

*(in)*

*Service Name* <Up\_RxIndication>

)

Ptr

RemoteAddr

be called.

*Sync/Async* Synchronous

[SWS\_TCPIP\_00220]⌈ For sockets related to a TcpIpSocketOwner with

[SWS\_TCPIP\_00221]⌈ For sockets related to a TcpIpSocketOwner with

names for each of the following configurable interfaces.⌋(*SRS\_Eth\_00103*)

void <Up\_RxIndication> (

const uint8\* BufPtr,

uint16 Length

TcpIp\_SocketIdType SocketId,

TcpIpSocketOwnerUpperLayerType set to 'SOAD', TcpIp shall replace the tag <Up>

TcpIpSocketOwnerUpperLayerType set to 'CDD', TcpIp shall use the configured API

const TcpIp\_SockAddrType\* RemoteAddrPtr,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

BufPtr Pointer to the received data.

host which sent the data.

SocketId Socket identifier of the related local socket resource.

Length Data length of the received TCP segment or UDP datagram.

The TCP/IP stack calls this primitive after the reception of data on a socket. The socket identifier along with configuration information determines which module is to

Pointer to memory containing IP address and port of the remote

with 'SoAd' for each of the following configurable interfaces.⌋(*SRS\_Eth\_00103*)

105 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*Syntax*

*Parameters (in)*

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_Eth\_00103)

*Syntax*

*Parameters (in)*

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

*Parameters* 

*Parameters* 

*Description*

**[SWS\_TCPIP\_00225]**⌈

*Available via* configurable

**8.6.3.3.3 <Up\_TxConfirmation>**

*Service Name* <Up\_TxConfirmation>

)

*Sync/Async* Synchronous

*Parameters* 

void <Up\_TcpIpEvent> (

)

values in Event.

void <Up\_TxConfirmation> (

uint16 Length

peer for TCP.

bytes have been confirmed.

TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

Length Number of transmitted data bytes.

SocketId Socket identifier of the related local socket resource.

The TCP/IP stack calls this function after the data has been acknowledged by the

Caveats: The upper layer might not be able to determine exactly which data

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

TcpIp\_EventType Event

TcpIp\_SocketIdType SocketId,

SocketId Socket identifier of the related local socket resource.

*Description* This service gets called if the stack encounters a condition described by the

Event This parameter contains a description of the event just encountered.

106 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

⌋(SRS\_Eth\_00103)

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Service* 

*Syntax*

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* configurable

**8.6.3.3.5 <Up\_TcpConnected>**

*Name* <Up\_TcpConnected>

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

⌋(SRS\_Eth\_00103)

**[SWS\_TCPIP\_00227]**⌈

*(in)*

**[SWS\_TCPIP\_00226]**⌈

**8.6.3.3.4 <Up\_TcpAccepted>**

*Name* <Up\_TcpAccepted>

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

SocketId Connected

Std\_ReturnType <Up\_TcpAccepted> ( TcpIp\_SocketIdType SocketId,

TcpIp\_SocketIdType SocketIdConnected, const TcpIp\_SockAddrType\* RemoteAddrPtr

SocketId Socket identifier of the related local socket resource which has

Socket identifier of the local socket resource used for the

E\_OK upper layer accepts the established connection E\_NOT\_OK upper layer refuses the established connection,

TcpIp stack shall close the connection.

This service gets called if the stack put a socket into the listen mode before (as server) and a peer connected to it (as client). In detail: The TCP/IP stack calls this function after a socket was set into the listen state with TcpIp\_TcpListen() and a TCP

been used at TcpIp\_Bind()

established connection.

RemoteAddrPtr IP address and port of the remote host.

Result of operation

connection is requested by the peer.

void <Up\_TcpConnected> (

TcpIp\_SocketIdType SocketId

107 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*(in)* SocketId Socket identifier of the related local socket resource.

BufReq\_ReturnType <Up\_CopyTxData> ( TcpIp\_SocketIdType SocketId,

*Reentrancy* Reentrant for different SocketIds. Non reentrant for the same SocketId.

BufLength Length of provided data buffer.

*(out)* BufPtr Pointer to buffer for transmission data.

as requested.

happen in the context of TcpIp\_Transmit().

SocketId Socket identifier of the related local socket resource.

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed. (No further action for TcpIp required. Later the upper layer might

either close the socket or retry the transmit request)

This service requests to copy data for transmission to the buffer indicated. This call is triggered by TcpIp\_Transmit(). Note: The call to <Up>\_CopyTxData() may

uint8\* BufPtr, uint16 BufLength

This service gets called if the stack initiated a TCP connection before (as client) and the peer (the server) acknowledged the connection set up. In detail: The TCP/IP stack calls this function after a socket was requested to connect with TcpIp\_Tcp Connect() and a TCP connection is confirmed by the peer. The parameter value of SocketId equals the SocketId value of the preceeding TcpIp\_TcpConnect() call.

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*Return value* BufReq\_-

*Available via* configurable

⌋(SRS\_Eth\_00103)

ReturnType

*(in)*

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

**8.6.3.3.6 <Up\_CopyTxData> [SWS\_TCPIP\_00228]**⌈

*Service Name* <Up\_CopyTxData>

)

*Sync/Async* Synchronous

⌋(SRS\_Eth\_00103)

108 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Local address identifier representing the local IP address and EthIf

controller where the ICMP message has been received.

AddrPtr pointer to struct representing the address of the ICMP sender

**8.6.3.3.7 <Up\_LocalIpAddrAssignmentChg>**

*Service Name* <Up\_LocalIpAddrAssignmentChg>

void <Up\_LocalIpAddrAssignmentChg> ( TcpIp\_LocalAddrIdType IpAddrId, TcpIp\_IpAddrStateType State

State state of IP address assignment

void <Up\_IcmpMsgHandler> (

uint16 DataLength, uint8\* DataPtr

TcpIp\_LocalAddrIdType LocalAddrId,

const TcpIp\_SockAddrType\* RemoteAddrPtr,

*Description* This service gets called by the TCP/IP stack if an IP address assignment changes (i.e. new address assigned or assigned address becomes invalid).

IP address Identifier, representing an IP address specified in the TcpIp module configuraiton (e.g. static IPv4 address on EthIf controller 0).

**[SWS\_TCPIP\_00229]**⌈

)

IpAddr Id

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

⌋(SRS\_Eth\_00103)

*Syntax*

*Parameters* 

*(in)*

**[SWS\_TCPIP\_00270]**⌈

*Available via* configurable

**8.6.3.4 < Up\_IcmpMsgHandler>**

*Service Name* <Up\_IcmpMsgHandler>

)

Id

LocalAddr

Remote

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 Ttl, uint8 Type, uint8 Code,

*(in)*

Ttl Time to live value of the received ICMPv4 message or Hop Limit

By this API service the configured ICMP message handler function is called by the TCP/IP stack on reception of a ICMP message which is not handled by the TCP/IP

type field value of the reveived ICMP message (Note: the value of the type field determines the format of the remaining ICMP message

value of the received ICMPv6 message.

Code code field value of the received ICMP message

DataPtr Pointer to the received ICMP message

Type

Data

stack.

**8.6.3.5 <Up\_DADAddressConflict>**

*Service Name* <Up\_DADAddressConflict>

LocalPhys AddrPtr

RemotePhys AddrPtr

)

*Available via* TcpIp\_Externals.h

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x1e

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

**[SWS\_TCPIP\_91005]**⌈

data)

Length length of ICMP message

void <Up\_DADAddressConflict> ( TcpIp\_LocalAddrIdType IpAddrId, const TcpIp\_SockAddrType\* IpAddrPtr,

const uint8\* LocalPhysAddrPtr, const uint8\* RemotePhysAddrPtr

byte order.

109 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIp module configuration.

IpAddrId IP address Identifier, representing an IP address specified in the

Pointer to the memory where the local physical address (MAC address) related to the specified IP address is stored in network

Pointer to the memory where the remote physical address (MAC address) related to the specified IP address is stored in network

IpAddrPtr Pointer to a struct where the conflicted IP address is stored.

110 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Utc Pointer to uint32 to provide the GMT Unix time value.

CurrentTimeUtc not valid.

*Description* This function queries the current time. This information will be requested when

E\_OK: Time stamp successfully provided.

E\_NOT\_OK: Time stamp can currently not be provided. Data in

byte order.

*Description* This API is called by TcpIp in case the Duplicate Address Detection (DAD) is

[SWS\_TCPIP\_00283]⌈ If the optional TcpIpDuplicateAddressDetectionConfig is defined and a duplicate IP address was found by the Duplicate Address Detection

Std\_ReturnType <Up\_TlsGetCurrentTime> (

enabled and detecting a duplicate IP Address.

(DAD) algorithm, the TcpIp shall call the callout function specified by TcpIpDuplicateAddressDetectionCalloutName.⌋(SRS\_Eth\_00091,

uint32\* CurrentTimeUtc

assembling the client hello message.

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

SRS\_BSW\_00452)

*Syntax*

**[SWS\_TCPIP\_91012]**⌈

*Return value* void --

*Available via* TcpIp\_Externals.h

**8.6.3.6 <Up\_TlsGetCurrentTimeStamp>**

CurrentTime

Type

*Available via* TcpIp\_Externals.h

*Service Name* <Up\_TlsGetCurrentTime>

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* Std\_Return-

*Parameters* 

*Parameters* 

*(out)*

⌋()

111 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00330] ⌈If the optional parameter *TcpIpTlsConnectionGetTimeFunc* is defined the TLS\_CLIENT shall call the configured function to query the current time. The value 0 indicates that no time is available. The value 0 is also transmitted if the

[SWS\_TCPIP\_00332] ⌈The function <Up\_TlsGetCurrentTime>() shall provide the current UTC time. It is used to assemble the ClientHello handshake message. The time is provided in big endian format and follows either the GMT Unix time format or

Std\_ReturnType <Up\_TlsServerGetPskIdentityHint> (

SocketId Socket identifier of the related local socket resource.

In: Provides the number of bytes available where identityHintPtr links to. Out: Provides the number of bytes that has been

E\_NOT\_OK: IdentityHint could not be provided. Data in the

Id Provides the TLS connection identifier.

overwritten in identityHintPtr.

E\_OK: IdentityHint successfully provided

pointer is invalid and shall not be used.

transmitted by the TLS Server to provide its identification to the TLS client.

*(out)* IdentityHintPtr Ptr to buffer that is used to store the IdentityHint information.

*Description* Queries the Identity hint for a pre-shared key ciphersuite. This information is

[SWS\_TCPIP\_00333] ⌈If the TLS\_SERVER selects a PSK ciphersuite from the

offered ciphersuite list and *TcpIpTlsPresharedKeyIdentityHint* is not defined but

TcpIp\_TlsConnectionIdType TlsConnectionId,

can be 0 (See IETF RFC 5246, section 7.4.1.2, gmt\_unix\_time for details).

TcpIp\_SocketIdType SocketId,

uint8\* IdentityHintPtr

uint16\* IdentityHintLengthPtr,

function returns E\_NOT\_OK.

**[SWS\_TCPIP\_91013]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Return value* Std\_Return-

Type

*Available via* TcpIp\_Externals.h

⌋(SRS\_Eth\_00137)

**8.6.3.7 <Up\_TlsServerGetPskIdentityHint>**

*Service Name* <Up\_TlsServerGetPskIdentityHint>

TlsConnection

IdentityHint LengthPtr

⌋()

⌋()

*Syntax*

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(in)*

112 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

*TcpIpTlsPskGetKeyIdentyHintFunc* is defined, then this function shall be called when

the TLS\_SERVER assembles the ServerKeyExchange message (according to

Std\_ReturnType <Up\_TlsClientGetPskIdentity> (

TcpIp\_TlsConnectionIdType TlsConnectionId,

SocketId Socket identifier of the related local socket resource.

Length Provides the number of bytes available in identityHintPtr.

Ptr Pointer to the identity hint information from the server.

Ptr Buffer that is used to store the pre-shared key identification.

This function is called on the TLS client side. It provides the key identification based on the identity hint provided by the TLS server. The TLS client selects the preshared key and returns the key identification name and the CSM key reference.

In: Provides the number of bytes available in PskKeyIdentityPtr. Out: Provides the actual number of bytes that has been written

E\_OK: Pre-Shared key selected properly. All output values are

E\_NOT\_OK: Pre-Shared key could not be selected. Key

TlsConnectionId Provides the TLS connection identifier.

to PskKeyIdentityPtr.

CsmKeyId Provides the identifier of a CSM key.

selection failed.

valid.

TcpIp\_SocketIdType SocketId,

uint16 PskIdentityHintLength, const uint8\* PskIdentityHintPtr, uint16\* PskKeyIdentityLengthPtr,

uint8\* PskKeyIdentityPtr,

uint32\* CsmKeyId

RFC4279, Sect. 2) during the handshake to query the psk\_identity\_hint.

**8.6.3.8 <Up\_TlsClientGetPskIdentity >**

*Name* <Up\_TlsClientGetPskIdentity>

PskIdentityHint

PskIdentityHint

PskKeyIdentity LengthPtr

PskKeyIdentity

*Return value* Std\_ReturnType

*Available via* TcpIp\_Externals.h

**[SWS\_TCPIP\_91014]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋()

*Service* 

*Syntax*

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋(SRS\_Eth\_00137)

*(out)*

*(in)*

113 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00334] ⌈If the TLS\_CLIENT receives a selected PSK ciphersuite and

*TcpIpTlsPskGetClientKeyIdentityFunc* is defined, then this function shall be called when the TLS\_CLIENT assembles the ClientKeyExchange message (according to RFC4279, Sect. 2). The function provides the pre-shared key and the psk\_identity

Std\_ReturnType <Up\_TlsServerGetPskIdentity> (

TcpIp\_TlsConnectionIdType TlsConnectionId,

TlsConnectionId Provides the TLS connection identifier.

information.

provided properly.

identified.

Ptr.

*(out)* CsmKeyId Provides the identifier of a CSM key.

SocketId Socket identifier of the related local socket resource.

PskKeyIdentityLength Provides the number of bytes available in PskKeyIdentity

PskKeyIdentityPtr Pointer to a buffer that provides the PSK key identification

This callback is used for the TLS server to provide the CSM key name according to the key identification that was selected by the TLS client. The TLS server must provide a CsmKey reference to a key that matches this key identification name.

E\_OK: PSK key was identified and CsmKey reference

E\_NOT\_OK: Key identification or PSK key could not be

TcpIp\_SocketIdType SocketId,

uint16 PskKeyIdentityLength, const uint8\* PskKeyIdentityPtr,

uint32\* CsmKeyId

*TcpIpTlsPresharedKeyIdentityHint* or *TcpIpTlsPresharedKeyIdentity* or

*TcpIpTlsPresharedKeyCsmKeyRef* is not defined but

which is provided in the ClientKeyExchange message.

**8.6.3.9 <Up\_TlsServerGetPskIdentity>**

*Name* <Up\_TlsServerGetPskIdentity>

**[SWS\_TCPIP\_91015]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋()

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋(SRS\_Eth\_00137)

*(inout)* None

*Return value* Std\_ReturnType

*Available via* TcpIp\_Externals.h

*(in)*

114 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[SWS\_TCPIP\_00335] ⌈If the TLS\_SERVER receives the ClientKeyExchange

*TcpIpTlsPskGetServerKeyIdentityFunc* is defined, then this function shall be called when the TLS\_CLIENT assembles the ClientKeyExchange message (according to RFC4279, Sect. 2). The function provides the pre-shared key and the psk\_identity

message during the handshake and *TcpIpTlsPresharedKeyIdentity* or

*TcpIpTlsPresharedKeyCsmKeyRef* is not defined but

which is provided in the ClientKeyExchange message.

⌋()

115 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-114-0"></span>**9 Sequence diagrams**

*Note*: The following sequence charts showcase SoAd as upper layer of TcpIp. They shall be understood as example for any other configurable upper layer module.

«module» :EthIf

116 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

const uint8\*)

<span id="page-115-0"></span>**9.1 TCP Connection Setup – Client**

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_TcpConnect(Std\_ReturnType, TcpIp\_SocketIdType, const TcpIp\_SockAddrType\*)

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SoHandleType\*\*)

«module» :SoAd

opt

opt TCP socket

loop each socket connection configured as 'client' connection

«module» :TcpIp

Allocate/Initialize socket resource

> EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

> > EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16,

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean, uint16,

TcpIp\_MainFunction()

TcpIp\_MainFunction()

Send SYN frame

uint16\*\*)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*)

const uint8\*, uint16)

Receive SYN ACK frame

Send ACK frame to finish 3-way handshake

SoAd\_TcpConnected(TcpIp\_SocketIdType)

AUTOSAR CP R22-11

EthIf\_MainFunctionRx()

«module» :EthIf

Connection attempt from remote host.

EthIf\_MainFunctionRx()

EthIf\_MainFunctionRx()

117 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

TcpIp\_MainFunction()

uint16, const uint8\*)

<span id="page-116-0"></span>**9.2 TCP Connection Setup – Server**

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType,

TcpIp\_TcpListen(Std\_ReturnType, TcpIp\_SocketIdType, uint16)

TcpIp\_SoAdGetSocket(Std\_ReturnType, TcpIp\_DomainType, TcpIp\_ProtocolType,

TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_SocketIdType\*\*)

«module» :SoAd

opt TCP socket

opt TCP socket

loop each socket connection configured as 'listen' connection

«module» :TcpIp

Allocate/Initialize socket resource

Receive SYN frame

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

const uint8\*, uint16)

const uint8\*, uint16)

Send SYN ACK frame

Receive ACK frame which finishes 3-way TCP handshake

SoAd\_TcpAccepted(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_SocketIdType, TcpIp\_SockAddrType\*)

118 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

«module» :TcpIp

IP, UDP/TCP processing TCP: Decrease receive window

const uint8\*, uint16)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

SoAd\_RxIndication(TcpIp\_SocketIdType, TcpIp\_SockAddrType, uint8\*, uint16)

SoAd\_MainFunction()

TcpIp\_TcpReceived(Std\_ReturnType, TcpIp\_SocketIdType, uint32)

> TCP: Increase receive window

> > uint16\*\*)

Note: Even it is not shown in the sequence diagram of section [9.3,](#page-117-0) TcpIp may decouple the data reception if required. E.g. for reassembling of incoming IP

datagrams that are fragmented, TcpIp shall copy the received data to a TcpIp buffer

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

TcpIp\_MainFunction()

uint16, const uint8\*)

Acknowledge received data for one or several received segments.

and decouple TcpIp\_RxIndication() from SoAd\_RxIndication().

<span id="page-117-0"></span>**9.3 Reception**

«module» :SoAd

find related PduId and UL for received datagram/segment and process frame

opt TCP socket

AUTOSAR CP R22-11

«module» :EthIf

EthIf\_MainFunctionRx()

119 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-118-0"></span>**9.4 Transmission TCP**

«module» :EthIf

120 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Release TcpIp buffer

SoAd\_TxConfirmation(TcpIp\_SocketIdType, uint16)

TcpIp\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*,

uint16, const uint8\*)

const uint8\*, uint16)

«module» :TcpIp

Acquire TcpIp Buffer

Copy data from DataPtr into TcpIp buffer

Enqueue TCP segment

TcpIp\_MainFunction()

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

Copy data from TcpIp buffer to Eth buffer

uint16\*\*)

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

Copy data from UL buffer into TcpIp buffer AUTOSAR CP R22-11

Write VLAN tag (if any)

TCP ACK received

Transmit frame

«module» :EthIf

121 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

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

TcpIp\_UdpTransmit(Std\_ReturnType, TcpIp\_SocketIdType, const uint8\*, const TcpIp\_SockAddrType\*, uint16)

> SoAd\_CopyTxData(BufReq\_ReturnType, TcpIp\_SocketIdType, uint8\*, uint16)

<span id="page-120-0"></span>**9.5 Transmission UDP**

«module» :SoAd

alt ARP/NDP cache [miss (entry does not exist)]

[hit (entry exists)]

alt data provision

Write PDU header into Eth buffer

[direct data provision (DataPtr != NULL)]

[indirect data provision (DataPtr == NULL)]

opt PDU header enabled AND begin of I-PDU

Copy data from UL/SoAd buffer to Eth buffer

AUTOSAR CP R22-11

Write VLAN tag (if any)

Write VLAN tag (if any)

Transmit frame

Transmit frame

«module» :KeyM

<<key exchange step 2>>()

<<MAC generation>>()

<<authentication>>()

<<MAC generation>>()

<<key exchange step 1>>()

KeyM\_GetCertificate(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertDataType\*\*): int

<<MAC verification>>()

<<distribute master key to CSM jobs>>()

122 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-121-0"></span>**9.6 Connection setup for a TLS server**

«module» TLS

Server hello

Finished

TcpIp

Initialize TLS connection for a socket

<<received data to TLS>>()

<<open TLS connection>>()

<<received data to TLS>>()

<<TCP send request>>()

<<received data to TLS>>()

<<TCP send request>>()

«module» TCP

Client hello

Key exchange

Finished

AUTOSAR CP R22-11

«module» :Csm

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

123 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-122-0"></span>**9.7 TLS connection assignment to socket**

TcpIp\_Bind(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_LocalAddrIdType, uint16\*\*)

TcpIp\_ChangeParameter(Std\_ReturnType, TcpIp\_SocketIdType, TcpIp\_ParamIdType, const uint8\*)

TcpIp\_TcpListen(Std\_ReturnType, TcpIp\_SocketIdType, uint16)

TcpIp\_SoAdGetSocket()

«module» :SoAd

opt SoAd assigns TLS connection

AUTOSAR CP R22-11

«module» :EthIf

Receive SYN

Send SYN ACK

Receive ACK

TcpIpGeneral: EcucParamConfContainerDef

TcpIpConfig: EcucParamConfContainerDef

124 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-123-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

TcpIp: EcucModuleDef

**SWS Item** [ECUC\_TcpIp\_00001]

**Module Name** TcpIp

**Support** true

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-123-3"></span>**10.2.1 TcpIp**

**Post-Build Variant** 

**Supported Config** 

**Variants**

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

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

containers. In order to support the specification Chapter 10.1 describes

<span id="page-123-1"></span>Chapter 10.3 specifies published information of the module TcpIp.

<span id="page-123-2"></span>**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-21-0) and Chapter [8.](#page-55-0)

**Description** Configuration of the TcpIp (TCP/IP stack) module.

COMPILE

This container contains the configuration parameters and sub

This container is a subcontainer of TcpIp and specifies the general

containers of the AUTOSAR TcpIp module.

configuration parameters of the TCP/IP stack.

125 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Included Containers**

TcpIpConfig 1

TcpIpGeneral 1

**Name Multiplicity Scope / Dependency**

**Container** 

126 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpVersionInfoApi: EcucBooleanParamDef defaultValue = false

EcucEnumerationLiteralDef

+literal

SC3: EcucEnumerationLiteralDef

TcpIpUdpEnabled: EcucBooleanParamDef

TcpIpTcpEnabled: EcucBooleanParamDef

TcpIpBufferMemory: EcucIntegerParamDef min = 0 max = 4294967295

TcpIpArpEnabled: EcucBooleanParamDef

TcpIpAutoIpEnabled: EcucBooleanParamDef

TcpIpIpV4Enabled: EcucBooleanParamDef

TcpIpLocalAddrIpv4EntriesMax: EcucIntegerParamDef min = 0 max = 255

TcpIpLocalAddrIpv6EntriesMax: EcucIntegerParamDef min = 0 max = 255

TcpIpIpV6PathMtuDiscoveryEnabled: EcucBooleanParamDef

TcpIpNdpPrefixAndRouterDiscoveryEnabled: EcucBooleanParamDef

> TcpIpDhcpServerEnabled: EcucBooleanParamDef

TcpIpEnableSecurityEventReporting: EcucBooleanParamDef

TcpIpNdpAddressResolutionUnrechabilityDetectionEnabled: EcucBooleanParamDef

+parameter

+parameter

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

> TcpIpMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

TcpIpTcpSocketMax: EcucIntegerParamDef min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpUdpSocketMax: EcucIntegerParamDef min = 0 max = 65535

TcpIpScalabilityClass:

TcpIpIpV4General: EcucParamConfContainerDef

TcpIpIpV6General: EcucParamConfContainerDef

+subContainer

+subContainer

+parameter

+parameter

+subContainer

TcpIpResetIpAssignmentApi: EcucBooleanParamDef

TcpIpGetAndResetMeasurementDataApi: EcucBooleanParamDef

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false TcpIpSecurityEventRefs:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EcucEnumerationParamDef SC1:

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

127 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** This container is a subcontainer of TcpIp and specifies the general configuration

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

VARIANT-LINK-TIME, VARIANT-POST-

parameters of the TCP/IP stack.

**Description** Memory size in bytes reserved for TCP/IP buffers.

**Pre-compile** 

**Link time** X

**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00016]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parameter Name** TcpIpBufferMemory

**Parent Container** TcpIpGeneral

<span id="page-126-0"></span>**10.2.2 TcpIpGeneral**

**Name** TcpIpGeneral

**Container** TcpIp

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Description**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00004]

**Parameter Name** TcpIpDevErrorDetect

**Parent Container** TcpIpGeneral

**Multiplicity** 1

**Container** 

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00002]

**Pre-compile time** X All Variants

**Link time** --

<span id="page-127-0"></span>**Post-build time** --

**Pre-compile time** X All Variants

Switches the reporting of security events to the IdsM: - true: reporting is

**Description** Enables (TRUE) or disables (FALSE) the DHCP (Dynamic Host Configuration Protocol) Server.

**Link time** --

**Post-build time** --

enabled. - false: reporting is disabled.

**Tags:** atp.Status=draft

128 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** TcpIpGeneral

**SWS Item** [ECUC\_TcpIp\_00183]

**Parameter Name** TcpIpDhcpServerEnabled

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Scope / Dependency** scope: local

**Parent Container** TcpIpGeneral

**SWS Item** [ECUC\_TcpIp\_00319]

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpEnableSecurityEventReporting

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

129 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

**Post-build time** --

**Description** Enables / Disables the Get and Reset Measurement Data API

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** TcpIpGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00182]

**Range** ]0 .. INF[

**SWS Item** [ECUC\_TcpIp\_00013]

**Type** EcucFloatParamDef

**Parameter Name** TcpIpMainFunctionPeriod

**Description** Period of TcpIp\_MainFunction in [s].

**Pre-compile** 

**Link time** X

<span id="page-128-0"></span>**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00217]

**Type** EcucBooleanParamDef

**Parent Container** TcpIpGeneral

**Parameter Name** TcpIpGetAndResetMeasurementDataApi

130 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parameter Name** TcpIpResetIpAssignmentApi

**Type** EcucBooleanParamDef

**Description** Enables/disables the API TcpIp\_ResetIpAssignment of a DHCP-client.

**Link time** --

**Post-build time** --

**Description** In order to customize the TcpIp Stack to the specific needs of the user it can be scaled according to the scalability classes.

SC1 IPv4 - In-Vehicle and Diagnostic

SC2 IPv6 - In-Vehicle and Diagnostic

SC3 IPv4 and IPv6 (Dual Stack) - In-Vehicle

Communication

Communication

and Diagnostic Communication

**Pre-compile time** X All Variants

**Parent Container** TcpIpGeneral

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00169]

**Parameter Name** TcpIpScalabilityClass

**Type** EcucEnumerationParamDef

**Parent Container** TcpIpGeneral

**Multiplicity** 1

**Post-Build Variant Value** false

**Range**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00008]

**Parameter Name** TcpIpTcpEnabled

**Parent Container** TcpIpGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

131 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Enables (TRUE) or disabled (FALSE) support of UDP (User Datagram

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

**Description** Enables (TRUE) or disabled (FALSE) support of TCP (Transmission

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Control Protocol).

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00014]

**Parameter Name** TcpIpTcpSocketMax

**Type** EcucIntegerParamDef

**Description** Maximum number of TCP sockets

**Pre-compile** 

**Link time** X

**Post-build time** --

**Parent Container** TcpIpGeneral

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00009]

Protocol)

**Parameter Name** TcpIpUdpEnabled

**Parent Container** TcpIpGeneral

**Multiplicity** 1

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

**Link time** --

**Post-build time** --

132 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00015]

**Parameter Name** TcpIpUdpSocketMax

**Type** EcucIntegerParamDef

**Description** Maximum number of UDP sockets.

**Pre-compile** 

**Link time** X

**Post-build time** --

**Description** If true the TcpIp\_GetVersionInfo API is available.

**Parent Container** TcpIpGeneral

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**SWS Item** [ECUC\_TcpIp\_00005]

**Parameter Name** TcpIpVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** TcpIpGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Link time** --

**Post-build time** --

configuration parameters of the TCP/IP stack for IPv4

configuration parameters of the TCP/IP stack for IPv6.

This container is a subcontainer of TcpIp and specifies the general

This container is a subcontainer of TcpIp and specifies the general

Container for the references to IdsMEvent elements representing the security events that the TcpIp module shall report to the IdsM in case the coresponding security related event occurs (and if TcpIpEnable SecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific security

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

events.

**Tags:** atp.Status=draft

parameters of the TCP/IP stack for IPv4

Resolution Protocol).

**Included Containers**

0..1

<span id="page-132-0"></span>**10.2.3 TcpIpIpV4General**

**Name** TcpIpIpV4General

**Container** TcpIpGeneral

**Configuration Parameters**

**Multiplicity** 1

**SWS Item** [ECUC\_TcpIp\_00163]

**SWS Item** [ECUC\_TcpIp\_00006]

**Parameter Name** TcpIpArpEnabled

**Parent Container** TcpIpIpV4General

**Type** EcucBooleanParamDef

**Container** 

TcpIpIpV4- General <sup>1</sup>

TcpIpIpV6- General <sup>1</sup>

TcpIp-Security-EventRefs

**Container** 

**Parent** 

133 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Enables (TRUE) or disables (FALSE) support of ARP (Address

**Description** This container is a subcontainer of TcpIp and specifies the general configuration

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Enables (TRUE) or disables (FALSE) the Auto-IP (automatic private IP

**Link time** --

**Post-build time** --

**Description** Enables (TRUE) or disables (FALSE) the DHCP (Dynamic Host Configuration Protocol) Client.

**Value Configuration Pre-compile time** X All Variants

**Pre-compile time** X All Variants

addressing) sub-module.

134 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00011]

**Parameter Name** TcpIpAutoIpEnabled

**Type** EcucBooleanParamDef

**Parent Container** TcpIpIpV4General

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00010]

**Parent Container** TcpIpIpV4General

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Parameter Name** TcpIpDhcpClientEnabled

**Type** EcucBooleanParamDef

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Post-Build Variant** 

**Value Configuration** 

**Class**

135 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Class Link time** --

Message Protocol).

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00007]

**Parameter Name** TcpIpIcmpEnabled

**Parent Container** TcpIpIpV4General

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00088]

**Parameter Name** TcpIpIpV4Enabled

**Parent Container** TcpIpIpV4General

**Type** EcucBooleanParamDef

version 4).

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Post-build time** --

**Description** Enables (TRUE) or disabled (FALSE) support of ICMP (Internet Control

**Link time** --

**Post-build time** --

**Description** Enables (TRUE) or disables (FALSE) support of IPv4 (Internet Protocol

**Pre-compile time** X All Variants

136 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_TcpIp\_00018]

**Parent Container** TcpIpIpV4General

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Value** false

**Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**Scope /** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** TcpIpIpV4General

**Type** EcucBooleanParamDef

**SWS Item** [ECUC\_TcpIp\_00012]

**Parameter Name** TcpIpPathMtuDiscoveryEnabled

**Range** 0 .. 255

**Parameter Name** TcpIpLocalAddrIpv4EntriesMax

**Description** Maximum number of LocalAddr table entries for IPv4.

**Pre-compile** 

**Link time** X

**Post-build time** --

**Description** Enables (TRUE) or disables (FALSE) the discovery of the maximum

**Link time** --

**Post-build time** --

transmission unit on a path according to IETF RfC 1191.

**Pre-compile time** X All Variants

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

137 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Enables (TRUE) or disables (FALSE) support of IPv6 (Internet Protocol

**Description** This container is a subcontainer of TcpIp and specifies the general configuration

**Description** Enables (TRUE) or disables (FALSE) the DHCPv6 (Dynamic Host Configuration Protocol for IPv6) Client.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

parameters of the TCP/IP stack for IPv6.

<span id="page-136-0"></span>**10.2.4 TcpIpIpV6General**

**Name** TcpIpIpV6General

**Container** TcpIpGeneral

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**SWS Item** [ECUC\_TcpIp\_00089]

**Parameter Name** TcpIpIpV6Enabled

**Parent Container** TcpIpIpV6General

**Type** EcucBooleanParamDef

version 6).

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Container** 

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00164]

**SWS Item** [ECUC\_TcpIp\_00093]

**Parent Container** TcpIpIpV6General

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpDhcpV6ClientEnabled

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Enables (TRUE) or disables (FALSE) Path MTU Discovery support for IPv6

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Maximum number of LocalAddr table entries for IPv6.

**Pre-compile** 

**Link time** X

**Post-build time** --

according to IETF RFC 1981.

138 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Range** 0 .. 255

**SWS Item** [ECUC\_TcpIp\_00017]

**Parent Container** TcpIpIpV6General

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpLocalAddrIpv6EntriesMax

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00090]

**Parent Container** TcpIpIpV6General

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpIpV6PathMtuDiscoveryEnabled

**Class**

139 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00091]

**Parent Container** TcpIpIpV6General

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**SWS Item** [ECUC\_TcpIp\_00092]

**Parent Container** TcpIpIpV6General

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpPrefixAndRouterDiscoveryEnabled

Discovery via NDP.

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter Name** TcpIpNdpAddressResolutionUnrechabilityDetectionEnabled

**Description** Enables (TRUE) or disables (FALSE) support of Address Resoultion and Neighbor Unreachability Detetion via NDP.

**Link time** --

**Post-build time** --

**Description** Enables (TRUE) or disables (FALSE) support of Prefix and Router

**Pre-compile time** X All Variants

140 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Container for the references to IdsMEvent elements representing the security events that the TcpIp module shall report to the IdsM in case the coresponding security related event occurs (and if TcpIpEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by

TCPIP\_SEV\_ARP\_IP\_ADDR\_CONFLICT: EcucReferenceDef

EcucBooleanParamDef defaultValue = false

requiresSymbolicNameValue = true

TCPIP\_SEV\_DROP\_INV\_PORT\_TCP: EcucReferenceDef

requiresSymbolicNameValue = true

TCPIP\_SEV\_DROP\_INV\_PORT\_UDP: EcucReferenceDef

requiresSymbolicNameValue = true

TCPIP\_SEV\_DROP\_INV\_IPV4\_ADDR: EcucReferenceDef

requiresSymbolicNameValue = true

TCPIP\_SEV\_DROP\_INV\_IPV6\_ADDR: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef TcpIpEnableSecurityEventReporting:

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

vendor-specific security events.

**Multiplicity Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-139-0"></span>**10.2.5 TcpIpSecurityEventRefs**

**SWS Item** [ECUC\_TcpIp\_00320]

**Parent Container** TcpIpGeneral

**Description**

**Post-Build Variant Multiplicity**

**Container Name** TcpIpSecurityEventRefs

false

+reference

+reference

+reference

TcpIpSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

TcpIpGeneral:

AUTOSAR CP R22-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

*(from IdsM)*

+destination

+destination

+destination

+destination

+destination

141 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Configuration** 

**Configuration Parameters**

**Link time** --

**Post-build time** --

**Parameter Name** TCPIP\_SEV\_ARP\_IP\_ADDR\_CONFLICT

**Type** Symbolic name reference to IdsMEvent

**Description** Received local IP address in ARP reply for different MAC. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00321]

**Parent Container** TcpIpSecurityEventRefs

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00324]

**Parent Container** TcpIpSecurityEventRefs

**Parameter Name** TCPIP\_SEV\_DROP\_INV\_IPV4\_ADDR

**Type** Symbolic name reference to IdsMEvent

**Description** Dropped datagram because of invalid IPV4 address.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

142 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Pre-compile time** X All Variants

**Description** Dropped TCP packet because of invalid destination TCP-Port. **Tags:** atp.Status=draft

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00322]

**Parent Container** TcpIpSecurityEventRefs

**Parameter Name** TCPIP\_SEV\_DROP\_INV\_PORT\_TCP

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00325]

**Parent Container** TcpIpSecurityEventRefs

**Parameter Name** TCPIP\_SEV\_DROP\_INV\_IPV6\_ADDR

**Type** Symbolic name reference to IdsMEvent

**Description** Dropped datagram because of invalid IPV6 address.

**Tags:** atp.Status=draft

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Dropped UDP packet because of invalid destination UDP-Port. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item** [ECUC\_TcpIp\_00323]

**Parent Container** TcpIpSecurityEventRefs

**Parameter Name** TCPIP\_SEV\_DROP\_INV\_PORT\_UDP

**Type** Symbolic name reference to IdsMEvent

143 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpDuplicateAddressDetectionCalloutName: EcucFunctionNameDef

144 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpPhysAddrConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpUdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSocketOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDuplicateAddressDetectionConfig: EcucParamConfContainerDef

+subContainer +parameter

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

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

+subContainer

TcpIpConfig: EcucParamConfContainerDef

145 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Datagram Protocol) sub-module

**Description** This container contains the configuration parameters and sub containers of the

TcpIpCtrl 1..\* Specifies the EthIf controller used for IP communication.

0..1 Specifies the DAD callout function.

TcpIpIpConfig 0..1 Specifies the configuration parameters of the IP (Internet Protocol) sub-module

TcpIpLocalAddr 1..\* Specifies the local IP (Internet Protocol) addresses used for IP

OwnerConfig <sup>1</sup> Specifies the upper layer modules of TcpIp using the socket API.

TcpIpTcpConfig 0..1 Specifies the configuration parameters of the TCP (Transmission Control Protocol) sub-module.

TcpIpTlsConfig 0..1 Specifies the configuration parameters of the TLS (Transport Layer Security) sub module.

TcpIpUdpConfig 0..1 Specifies the configuration parameters of the UDP (User

Configuration of optional usage of Nvm in case the TcpIp module requires non volatile memory in the Ecu to store information (e.g.

IP Address received via DHCP and shall be stored).

communication.

Config 0..1 Specifies the physical address configuration.

module.

Set 0..\* Specifies the IPsec configuration.

Config 0..\* Specifies the configuration parameters of the DHCP Server sub-

<span id="page-144-0"></span>**10.2.6 TcpIpConfig**

**Name** TcpIpConfig

**Container** TcpIp

**Configuration Parameters**

**Included Containers**

TcpIpDhcpServer-

TcpIpDuplicate-AddressDetection-

TcpIpIpSecConfig-

TcpIpNvmBlock 0..1

TcpIpPhysAddr-

TcpIpSocket-

Config

**Container** 

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00003]

AUTOSAR TcpIp module.

**Container Name Multiplicity Scope / Dependency**

+parameter

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpDhcpServerConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV4Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

TcpIpIpV6Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

TcpIpEthIfCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpDhcpServerConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpIpFramePrioDefault: EcucIntegerParamDef

TcpIpIpSecConfigSetRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Specifies the EthIf controller used for IP communication.

+choice

+choice

min = 0 max = 7 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpIpVXCtrl: EcucChoiceContainerDef

+reference

+reference

+subContainer

+reference

**SWS Item** [ECUC\_TcpIp\_00021]

<span id="page-145-0"></span>**10.2.7 TcpIpCtrl**

**Configuration Parameters**

**Parent Container** TcpIpCtrl

**Multiplicity** 0..1

**Range** 0 .. 7

**Default value** 0

**Description**

**Container Name** TcpIpCtrl

**Parent Container** TcpIpConfig

**SWS Item** [ECUC\_TcpIp\_00081]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIpFramePrioDefault

default priority.

+parameter

146 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Specifies the default value for the priority for all outgoing frames. Note: the value can be changed for each socket individually via TcpIp\_Change Parameter() service. If this optional parameter is not available, 0 is used as

TcpIpCtrl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R22-11

min = 0 max = 255

EthIfCtrlIdx: EcucIntegerParamDef

symbolicNameValue = true

147 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Reference to EthIf controller where the IP address shall be assigned.

**Type** Symbolic name reference to EthIfController

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Description** Reference to a TcpIpDhcpServerConfig which shall be used for this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

controller setting (VLAN).

**Type** Reference to TcpIpDhcpServerConfig

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Parent Container** TcpIpCtrl

**Multiplicity** 0..1

**Value** true

**Scope / Dependency** scope: local

**Parent Container** TcpIpCtrl

**Multiplicity** 1

**Post-Build Variant Value** true

**SWS Item** [ECUC\_TcpIp\_00041]

**Parameter Name** TcpIpEthIfCtrlRef

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00195]

**Parameter Name** TcpIpDhcpServerConfigRef

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Reference to set of SDP entries which shall be used for IPsec.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Specifies whether this controller is an Internet Protocol version 4

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

(IPv4) or Internet Protocol version 6 (IPv4) instance.

148 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** TcpIpCtrl

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

TcpIpIpVXCtrl 1

**Choice Container** 

<span id="page-147-0"></span>**10.2.8 TcpIpIpVXCtrl**

**Name** TcpIpIpVXCtrl

**Parent Container** TcpIpCtrl

**SWS Item** [ECUC\_TcpIp\_00094]

**Container** 

**SWS Item** [ECUC\_TcpIp\_00315]

**Parameter Name** TcpIpIpSecConfigSetRef

**Type** Reference to TcpIpIpSecConfigSet

149 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies whether this controller is an Internet Protocol version 4 (IPv4) or

TcpIpIpV4Ctrl 0..1 Specifies an Internet Protocol version 4 (IPv4) instance.

TcpIpIpV6Ctrl 0..1 Specifies an Internet Protocol version 6 (IPv6) instance.

TcpIpArpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpAutoIpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

TcpIpFragmentationConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> TcpIpDhcpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+subContainer

+reference

+reference

TcpIpIpV4MtuConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Internet Protocol version 6 (IPv4) instance.

**Container Name Multiplicity Scope / Dependency**

**Container Choices**

TcpIpIpV4Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-148-0"></span>**10.2.9 TcpIpIpV4Ctrl**

**SWS Item** [ECUC\_TcpIp\_00166]

**Container Name** TcpIpIpV4Ctrl

AUTOSAR CP R22-11

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpAutoIpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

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

150 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Parent Container** TcpIpIpVXCtrl

**SWS Item** [ECUC\_TcpIp\_00097]

independently)

**Type** Reference to TcpIpArpConfig

**Parameter Name** TcpIpArpConfigRef

**Parent Container** TcpIpIpV4Ctrl

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** TcpIpIpV4Ctrl

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant** false

**Post-Build Variant** 

**SWS Item** [ECUC\_TcpIp\_00098]

**Parameter Name** TcpIpAutoIpConfigRef

independently)

**Type** Reference to TcpIpAutoIpConfig

**Multiplicity** 

**Class**

**Description**

**Description**

**Description** Specifies an Internet Protocol version 4 (IPv4) instance.

Reference to ARP configuration for this IPv4 instance. (Multiple IPv4 instances may use the same configuration container but will operate

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Reference to AutoIp configuration for this IPv4 instance. (Multiple IPv4 instances may use the same configuration container but will operate

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Reference to DHCP configuration for this IPv4 instance. (Multiple IPv4 instances may use the same configuration container but will operate

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

151 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Reference to Fragmentation configuration for this IPv4 instance. (Multiple IPv4 instances may use the same configuration container but will operate

**Value**

**Class**

**Description**

**Multiplicity** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00100]

**Parameter Name** TcpIpDhcpConfigRef

independently)

**Type** Reference to TcpIpDhcpConfig

**Parent Container** TcpIpIpV4Ctrl

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** TcpIpIpV4Ctrl

**SWS Item** [ECUC\_TcpIp\_00099]

**Parameter Name** TcpIpFragmentationConfigRef

independently)

**Multiplicity** 

**Class**

**Description**

152 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** If enabled the IPv4 processes incoming ICMPv4 "Packet Too Big" messages and stores a MTU value for each destination address.

**Description** This container specifies the Maximum Transmission Unit parameters for this IPv4

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Included Containers**

TcpIpIpV4Mtu-Config <sup>1</sup>

**Parent** 

**Scope / Dependency** scope: local

<span id="page-151-0"></span>**10.2.10 TcpIpIpV4MtuConfig**

**SWS Item** [ECUC\_TcpIp\_00209]

**Container Name** TcpIpIpV4MtuConfig

instance.

**SWS Item** [ECUC\_TcpIp\_00211]

**Parent Container** TcpIpIpV4MtuConfig

**Parameter Name** TcpIpIpV4PathMtuEnabled

**Container** TcpIpIpV4Ctrl

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 

**Class**

**Type** Reference to TcpIpIpFragmentationConfig

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This container specifies the Maximum Transmission Unit

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

parameters for this IPv4 instance.

153 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

If this value is >0 the IpV4 will reset the MTU value stored for each destination after n seconds. see [RFC1191 6.3. Purging stale PMTU information] Default:

**Link time** --

**Post-build time** --

**Multiplicity** 1

**Default value** false

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00210]

**Parent Container** TcpIpIpV4MtuConfig

**Type** EcucFloatParamDef

**Range** [1 .. 86400]

**Dependency** scope: local

**No Included Containers**

**Parameter Name** TcpIpIpV4PathMtuTimeout

600 seconds (10 minutes)

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** 600

**Variant Value** false

**Type** EcucBooleanParamDef

154 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Reference to DHCPv6 configuration. (Multiple IPv6 instances may use the

same configuration container but will operate independently)

TcpIpIpV6DhcpConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6NdpConfigRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpV6FragmentationConfigRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6MtuConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

**Description** Specifies an Internet Protocol version 6 (IPv6) instance.

+reference

+reference

+reference

TcpIpIpV6Ctrl: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-153-0"></span>**10.2.11 TcpIpIpV6Ctrl**

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant** 

**SWS Item** [ECUC\_TcpIp\_00096]

**SWS Item** [ECUC\_TcpIp\_00101]

**Parent Container** TcpIpIpV6Ctrl

**Parameter Name** TcpIpIpV6DhcpConfigRef

**Type** Reference to TcpIpDhcpV6Config

**Container Name** TcpIpIpV6Ctrl

**Parent Container** TcpIpIpVXCtrl

AUTOSAR CP R22-11

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+parameter

+parameter

TcpIpIpV6PathMtuTimeout: EcucFloatParamDef

TcpIpIpV6PathMtuEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

min = 1 max = 86400 defaultValue = 600 lowerMultiplicity = 1 upperMultiplicity = 1

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to IPv6 Fragmentation Configuration. (Multiple IPv6 instances

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

may use the same configuration container but will operate independently)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

155 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Reference to Neighbor Discovery Protocol Configuration. (Multiple IPv6 instances may use the same configuration container but will operate

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** TcpIpIpV6Ctrl

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** TcpIpIpV6Ctrl

**SWS Item** [ECUC\_TcpIp\_00102]

**Parameter Name** TcpIpIpV6NdpConfigRef

independently)

**Multiplicity** 

**Class**

**Description**

**SWS Item** [ECUC\_TcpIp\_00103]

**Parameter Name** TcpIpIpV6FragmentationConfigRef

**Type** Reference to TcpIpIpV6FragmentationConfig

**Multiplicity** 

**Class**

**Value** false

156 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

and stores a MTU value for each destination address.

**Multiplicity** 1

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Included Containers**

TcpIpIpV6Mtu-Config <sup>1</sup>

**Parent** 

**Description**

**Multiplicity** 1

**Default value** false

**Dependency** scope: local

<span id="page-155-0"></span>**10.2.12 TcpIpIpV6MtuConfig**

**SWS Item** [ECUC\_TcpIp\_00104]

**Container Name** TcpIpIpV6MtuConfig

instance.

**SWS Item** [ECUC\_TcpIp\_00107]

**Parent Container** TcpIpIpV6MtuConfig

**Parameter Name** TcpIpIpV6PathMtuEnabled

MTU.

**Type** EcucBooleanParamDef

**Container** TcpIpIpV6Ctrl

**Configuration Parameters**

**Type** Reference to TcpIpNdpConfig

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

parameters for this IPv6 instance.

**Description** This container specifies the Maximum Transmission Unit parameters for this IPv6

This container specifies the Maximum Transmission Unit

If enabled the IPv6 processes incoming ICMPv6 "Packet Too Big" messages

See RFC1981 "Path MTU Discovery for IP version 6" for details about Path

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

If this value is >0 the IpV6 will reset the MTU value stored for each destination after n seconds. see [RFC1981 5.3. Purging stale PMTU information] Default:

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

157 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** 600

**Variant Value** false

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00105]

**Parent Container** TcpIpIpV6MtuConfig

**Type** EcucFloatParamDef

**Range** [1 .. 86400]

**Dependency** scope: local

**No Included Containers**

**Parameter Name** TcpIpIpV6PathMtuTimeout

600 seconds (10 minutes)

158 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpDhcpEthIfSwitchRef: EcucReferenceDef

requiresSymbolicNameValue = true

TcpIpDhcpNetmask: EcucIntegerParamDef

TcpIpDhcpDefaultRouter: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpDhcpSwitchPortRef: EcucReferenceDef

requiresSymbolicNameValue = true

TcpIpDhcpAddressLowerBound: EcucStringParamDef

TcpIpDhcpAddressUpperBound: EcucStringParamDef

**Description** Specifies the configuration parameters of the DHCP Server sub-

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

module.

+parameter

<span id="page-157-0"></span>**10.2.13 TcpIpDhcpServerConfig**

**Parent Container** TcpIpConfig

**Multiplicity** true

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**Configuration Parameters**

**SWS Item** [ECUC\_TcpIp\_00187]

**Container Name** TcpIpDhcpServerConfig

**SWS Item** [ECUC\_TcpIp\_00190]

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

AUTOSAR CP R22-11

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucIntegerParamDef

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

EthIfSwitchIdx:

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

Network mask of IPv4 address or address prefix of IPv6 address in CIDR Notation, i.e. decimal value between 0 and 32 (IPv4) or 0 and 128 (IPv6) that describes the number of significant bits defining the network number or prefix of

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

159 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Pre-compile time** X VARIANT-PRE-COMPILE

**Parameter Name** TcpIpDhcpDefaultRouter

**Parent Container** TcpIpDhcpServerConfig

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

an IP address.

**SWS Item** [ECUC\_TcpIp\_00189]

**Parent Container** TcpIpDhcpServerConfig

**Type** EcucIntegerParamDef

true

**Parameter Name** TcpIpDhcpNetmask

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity** 0..1

**Range** 0 .. 128

**Default value** --

**Variant Value** true

**Description** IP address of default router (gateway).

160 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

Assignment 0..\* Defines a Ethernet Switch port based IP address assignment.

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Reference to EthIfSwitch representation.

Optional in case the Dhcp server is operating without an Ethernet

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Configuration** 

**Configuration** 

**Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Value Configuration Class**

**Included Containers**

TcpIpDhcpAddress-

**Scope / Dependency** scope: ECU

**Container Name Multiplicity Scope / Dependency**

<span id="page-159-0"></span>**10.2.14 TcpIpDhcpAddressAssignment**

**SWS Item** [ECUC\_TcpIp\_00188]

**Parameter Name** TcpIpDhcpEthIfSwitchRef

**Parent Container** TcpIpDhcpServerConfig

switch.

**Type** Symbolic name reference to EthIfSwitch

**Class**

**Value** 

**Class**

**Scope /** 

**Description**

**Class**

**Post-Build Variant** 

161 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

upper bound are identical exactly this IP address shall be assigned.

**Description** The upper bound IP address which shall be assigned. If lower bound and

**SWS Item** [ECUC\_TcpIp\_00191]

**Parent Container** TcpIpDhcpServerConfig

**Post-Build Variant Multiplicity** true

**SWS Item** [ECUC\_TcpIp\_00193]

**Type** EcucStringParamDef

**Parameter Name** TcpIpDhcpAddressLowerBound

**Parent Container** TcpIpDhcpAddressAssignment

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Expression** --

**Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_TcpIp\_00194]

**Parameter Name** TcpIpDhcpAddressUpperBound

**Parent Container** TcpIpDhcpAddressAssignment

**Post-Build Variant Value** true

**Regular** 

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Container Name** TcpIpDhcpAddressAssignment

**Description** Defines a Ethernet Switch port based IP address assignment.

**Description** The lower bound IP address which shall be assigned. If lower bound and

upper bound are identical exactly this IP address shall be assigned.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

162 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

Reference to Ethernet Switch port.

Optional in case the Dhcp server is operating without an Ethernet

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucStringParamDef

**Default value** --

**Expression** --

**Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

<span id="page-161-0"></span>**10.2.15 TcpIpDuplicateAddressDetectionConfig**

**SWS Item** [ECUC\_TcpIp\_00192]

**Parameter Name** TcpIpDhcpSwitchPortRef

**Parent Container** TcpIpDhcpAddressAssignment

switch.

**Type** Symbolic name reference to EthSwtPort

**Post-Build Variant Value** true

**Regular** 

**Value** 

**Class**

**Scope /** 

**Description**

**Class**

**Post-Build Variant** 

**Configuration** 

163 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_TcpIp\_00214]

**Parent Container** TcpIpConfig

**SWS Item** [ECUC\_TcpIp\_00216]

**Type** EcucFunctionNameDef

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Class**

**Container Name** TcpIpDuplicateAddressDetectionConfig

**Description** Specifies the DAD callout function.

**Parameter Name** TcpIpDuplicateAddressDetectionCalloutName

DADAddressConflict>.

**Description** This parameter defines the name of the DAD callout function <Up\_

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parent Container** TcpIpDuplicateAddressDetectionConfig

TcpIpIpV4Config: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpV6Config: EcucParamConfContainerDef

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

164 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the IP (Internet Protocol) sub-module

Config 0..1 Specifies the configuration parameters of the IPv4 (Internet Protocol

Config 0..1 Specifies the configuration parameters of the IPv6 (Internet Protocol

version 4) sub-module.

version 6) sub-module.

TcpIpIpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-163-0"></span>**10.2.16 TcpIpIpConfig**

**Container Name** TcpIpIpConfig

**Parent Container** TcpIpConfig

**Configuration Parameters**

**Included Containers**

**Container** 

TcpIpIpV4-

TcpIpIpV6-

**SWS Item** [ECUC\_TcpIp\_00022]

**Name Multiplicity Scope / Dependency**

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

165 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the IPv4 (Internet Protocol version 4)

TcpIpIpV4Config: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-164-0"></span>**10.2.17 TcpIpIpV4Config**

**Container Name** TcpIpIpV4Config

**Container** TcpIpIpConfig

**Configuration Parameters**

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00095]

sub-module.

166 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Included Containers**

TcpIpDhcpConfig 0..\*

0..\*

TcpIpIp-Fragmentation-

Config

**Container Name Multiplicity Scope / Dependency**

TcpIpArpConfig 0..\* Specifies the configuration parameters of the ARP (Address

different IPv4 instances.

TcpIpIcmpConfig 0..1 Specifies the configuration parameters of the ICMP (Internet

fragmentation/reassembly.

different IPv4 instances.

Control Message Protocol) sub-module.

Resolution Protocol) sub-module.

Specifies the configuration parameters of the DHCPv4.

Specifies the configuration parameters of IPv4 packet

This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

TcpIpAutoIpConfig 0..\* Specifies the configuration parameters of the Auto-IP (automatic private IP addressing) sub-module.

TcpIpArpTableSizeMax: EcucIntegerParamDef

TcpIpArpTableEntryTimeout: EcucFloatParamDef

TcpIpArpNumGratuitousARPonStartup: EcucIntegerParamDef

TcpIpArpPacketQueueEnabled: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

> TcpIpArpRequestTimeout: EcucFloatParamDef

TcpIpArpDefensiveProcessing: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

+parameter

+parameter

min = 0 max = INF

min = 0 max = 255

> min = 0 max = INF defaultValue = 1

+parameter

+parameter

+parameter

+parameter

167 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the ARP (Address Resolution Protocol)

TcpIpArpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-166-0"></span>**10.2.18 TcpIpArpConfig**

**Name** TcpIpArpConfig

**Container** TcpIpIpV4Config

**Configuration Parameters**

sub-module.

**Parameter Name** TcpIpArpDefensiveProcessing

**SWS Item** [ECUC\_TcpIp\_00326]

**Container** 

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00023]

If enabled the ARP shall only process ARP replies which are received in reaction to a previously transmitted ARP request as well as skipping updates to the ARP table based on received Gratuitous ARP packets. If disabled all ARP

packets shall be processed as specified in IETF RFC 826.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Specifies the number of gratuitous ARP replies which shall be sent on

assignment of a new IP address.

168 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** TcpIpArpConfig

**Type** EcucBooleanParamDef

false

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Multiplicity** 0..1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value** true

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 255

**SWS Item** [ECUC\_TcpIp\_00054]

**Type** EcucIntegerParamDef

**Parent Container** TcpIpArpConfig

**Parameter Name** TcpIpArpNumGratuitousARPonStartup

169 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE

**Scope / Dependency** scope: local

**Parent Container** TcpIpArpConfig

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Container** TcpIpArpConfig

**SWS Item** [ECUC\_TcpIp\_00218]

**Name** TcpIpArpRequestTimeout

is enforced.

**Type** EcucFloatParamDef

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** 1

**Variant Value** true

**Post-Build** 

**Configuration** 

**Value** 

**Range** [0 .. INF[

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00170]

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpArpPacketQueueEnabled

**Description** Enables (TRUE) or disables (FALSE) support of the ARP Packet Queue according to IETF RFC 1122, section 2.3.2.2.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Specifies a timeout in seconds for the validity of ARP requests. After the transmission of an ARP request the TcpIp shall skip the transmission of any further ARP requests to the same destination within a duration of TcpIpArp RequestTimeout seconds. (IETF RFC 1122, section 2.3.2.1) The value for this parameter shall be an integral multiple of TcpIpMainFunctionPeriod or 0. If this parameter set to 0 this features is disabled and no delay between ARP requests

170 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

**Class Post-build time** X VARIANT-POST-BUILD

**Description** Timeout in seconds after which an unused ARP entry is removed.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Range** ]0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** TcpIpArpConfig

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00052]

**Parameter Name** TcpIpArpTableSizeMax

**Type** EcucIntegerParamDef

**Description** Maximum number of entries in the ARP table.

**Pre-compile** 

**Link time** X

**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00053]

**Parent Container** TcpIpArpConfig

**Type** EcucFloatParamDef

**Parameter Name** TcpIpArpTableEntryTimeout

TcpIpAutoIpInitTimeout: EcucFloatParamDef

min = 0 max = INF

+parameter

**Description** Specifies the configuration parameters of the Auto-IP (automatic private IP

171 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE

The time in seconds Auto-IP waits at startup, before beginning with ARP probing. This delay is used to give DHCP time to acquire a lease in case a

**No Included Containers**

TcpIpAutoIpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-170-0"></span>**10.2.19 TcpIpAutoIpConfig**

**SWS Item** [ECUC\_TcpIp\_00028]

**Name** TcpIpAutoIpConfig

**Container** TcpIpIpV4Config

**SWS Item** [ECUC\_TcpIp\_00074]

**Parameter Name** TcpIpAutoIpInitTimeout

**Parent Container** TcpIpAutoIpConfig

**Type** EcucFloatParamDef

**Configuration Parameters**

addressing) sub-module.

DHCP server is present.

**Container** 

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Configuration** 

**Value** 

**Range** [0 .. INF]

**Parent** 

TcpIpDhcpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

172 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Class Post-build time** X VARIANT-POST-BUILD

Specifies the configuration parameters of the DHCPv4.

configurations are required for different IPv4 instances.

+subContainer

This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different

**Scope /** 

**Dependency** scope: local

TcpIpIpV4Config: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-171-0"></span>**10.2.20 TcpIpDhcpConfig**

**SWS Item** [ECUC\_TcpIp\_00167]

**Name** TcpIpDhcpConfig

**Container** TcpIpIpV4Config

**Configuration Parameters**

**No Included Containers**

**Container** 

**Description**

**Parent** 

**No Included Containers**

+parameter

TcpIpIcmpTtl: EcucIntegerParamDef

TcpIpIcmpMsgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIcmpEchoReplyEnabled: EcucBooleanParamDef defaultValue = FALSE

**Description** Specifies the configuration parameters of the ICMP (Internet Control Message

**Description** Enables or disables transmission of ICMP echo reply message in case of a

+parameter

+subContainer

+parameter

min = 1 max = 255

173 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

TcpIpIcmpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-172-0"></span>**10.2.21 TcpIpIcmpConfig**

**Name** TcpIpIcmpConfig

**Container** TcpIpIpV4Config

**Configuration Parameters**

**Multiplicity** 1

**Default value** false

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

Protocol) sub-module.

**SWS Item** [ECUC\_TcpIp\_00213]

**Type** EcucBooleanParamDef

**Parent Container** TcpIpIcmpConfig

**Parameter Name** TcpIpIcmpEchoReplyEnabled

ICMP echo reception.

**Container** 

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00024]

AUTOSAR CP R22-11

TcpIpIcmpMsgHandlerName: EcucFunctionNameDef

174 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration

parameters for the ICMP message handler.

Handler 0..1 This container is a subcontainer of TcpIpIcmpConfig and specifies

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Included Containers**

**Container** 

**Container** 

**Parent** 

TcpIpIcmpMsg-

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

<span id="page-173-0"></span>**10.2.22 TcpIpIcmpMsgHandler**

**SWS Item** [ECUC\_TcpIp\_00056]

**Name** TcpIpIcmpMsgHandler

**SWS Item** [ECUC\_TcpIp\_00057]

**Container** TcpIpIcmpConfig

**Configuration Parameters**

**Range** 1 .. 255

**SWS Item** [ECUC\_TcpIp\_00055]

**Type** EcucIntegerParamDef

**Description** Default Time-to-live value of outgoing ICMP packets.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

the configuration parameters for the ICMP message handler.

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** TcpIpIcmpTtl

**Parent Container** TcpIpIcmpConfig

175 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Parameter Name** TcpIpIcmpMsgHandlerName

**Description** This parameter defines the name of the ICMP message handler function

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

<Up\_IcmpMsgHandler>.

**Post-build time** --

**Parent Container** TcpIpIcmpMsgHandler

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

TcpIpIpFragmentationRxEnabled: EcucBooleanParamDef

> TcpIpIpNumFragments: EcucIntegerParamDef

TcpIpIpReassTimeout: EcucFloatParamDef

TcpIpIpNumReassDgrams: EcucIntegerParamDef

defaultValue = false

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 3 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

Specifies the configuration parameters of IPv4 packet fragmentation/reassembly. This container may be referenced by multiple IPv4 instances if they shall use the same configuration. This container may have multiple instances if different

+parameter

+parameter

+parameter

176 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

configurations are required for different IPv4 instances.

TcpIpIpFragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-175-0"></span>**10.2.23 TcpIpIpFragmentationConfig**

**SWS Item** [ECUC\_TcpIp\_00108]

**Container** TcpIpIpV4Config

**Configuration Parameters**

**Name** TcpIpIpFragmentationConfig

**SWS Item** [ECUC\_TcpIp\_00077]

**Parameter Name** TcpIpIpFragmentationRxEnabled

**Container** 

**Description**

**Parent** 

Enables (TRUE) or disables (FALSE) support for reassembling of incoming datagrams that are fragmented according to IETF RFC 815 (IP Datagram

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Specifies the maximum number of IP fragments per datagram. Note: this

parameter is only relevant if TcpIpIpFragmentationRxEnabled is TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

177 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Parent Container** TcpIpIpFragmentationConfig

**Type** EcucBooleanParamDef

Reassembly Algorithms).

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 255

**Default value** 0

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00078]

**Parameter Name** TcpIpIpNumFragments

**Type** EcucIntegerParamDef

**Parent Container** TcpIpIpFragmentationConfig

178 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

dependency: TcpIpIpFragmentationRxEnabled

FragmentationRxEnabled is TRUE.

Specifies the maximum number of fragmented IP datagrams that can be reassembled in parallel. Note: this parameter is only relevant if TcpIpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

dependency: TcpIpIpFragmentationRxEnabled

**Post-build time** X VARIANT-POST-BUILD

Specifies the timeout in [s] after which an incomplete datagram gets discarded. Note: this parameter is only relevant if TcpIpIpFragmentationRx

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**SWS Item** [ECUC\_TcpIp\_00080]

**Type** EcucIntegerParamDef

scope: local

**SWS Item** [ECUC\_TcpIp\_00079]

**Parameter Name** TcpIpIpReassTimeout

**Type** EcucFloatParamDef

**Parent Container** TcpIpIpFragmentationConfig

Enabled is TRUE.

**Description**

**Multiplicity** 0..1

**Default value** 3

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** 60

**Range** [0 .. INF]

**Configuration** 

**Range** 0 .. 65535

**Parameter Name** TcpIpIpNumReassDgrams

**Parent Container** TcpIpIpFragmentationConfig

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

dependency: TcpIpIpFragmentationRxEnabled

TcpIpDhcpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpNdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIpV6ConfigExtHeaderFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpIcmpV6Config: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

179 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Configuration Class**

**Value Configuration** 

**No Included Containers**

TcpIpIpV6Config: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

scope: local

+subContainer

+subContainer

+subContainer

<span id="page-178-0"></span>**10.2.24 TcpIpIpV6Config**

**SWS Item** [ECUC\_TcpIp\_00168]

+subContainer

+subContainer

**Multiplicity** 

**Class**

**Scope / Dependency** AUTOSAR CP R22-11

TcpIpIpV6ConfigExtHeaderFilterEntry: EcucIntegerParamDef

> min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

180 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the IPv6 (Internet Protocol version 6)

different IPv6 instances.

fragmentation/reassembly.

different IPv6 instances.

different IPv6 instances.

Protocol for IPv6

Specifies the configuration parameters of the DHCPv6.

Control Message Protocol for IPv6) sub-module.

headers not listed here shall be silently dropped.

Specifies the configuration parameters of IPv6 packet

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

Specifies the configuration parameters of the ICMPv6 (Internet

This container describes the white list for the filtering of IPv6 extension headers, i.e. frames containing IPv6 extension

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

Specifies the configuration parameters of the Neighbor Discovery

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different configurations are required for

**Container Name** TcpIpIpV6Config

**Container** TcpIpIpConfig

**Configuration Parameters**

**Included Containers**

Config 0..\*

Config <sup>1</sup>

TcpIpNdpConfig 0..\*

TcpIpDhcpV6-

TcpIpIcmpV6-

TcpIpIpV6Config-ExtHeaderFilter 0..\*

TcpIpIpV6- Fragmentation-

Config

sub-module.

**Container Name Multiplicity Scope / Dependency**

0..\*

**Parent** 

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

181 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpDhcpV6Config: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-180-0"></span>**10.2.25 TcpIpDhcpV6Config**

182 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Minimum delay (s) before the first Confirm message will be sent.

**SWS Item** [ECUC\_TcpIp\_00110]

**Name** TcpIpDhcpV6Config

Specifies the configuration parameters of the DHCPv6.

configurations are required for different IPv6 instances.

This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different

Maximum delay (s) before sending the first Confirm message. If this value is bigger than the previous minimum delay value a random delay will be chosen

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Container** TcpIpIpV6Config

**Configuration Parameters**

**SWS Item** [ECUC\_TcpIp\_00116]

**Parent Container** TcpIpDhcpV6Config

**Type** EcucFloatParamDef

**Parameter Name** TcpIpDhcpV6CnfDelayMax

from the interval.

**Container** 

**Description**

**Description**

**Multiplicity** 1

**Default value** 1

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Range** [0 .. 100]

**Dependency** scope: local

**Multiplicity** 1

**Range** [0 .. 100]

**SWS Item** [ECUC\_TcpIp\_00117]

**Parent Container** TcpIpDhcpV6Config

**Type** EcucFloatParamDef

**Parameter Name** TcpIpDhcpV6CnfDelayMin

**Parent** 

**Pre-compile time** X All Variants

Maximum delay (s) before sending the first Information Request message. If this value is bigger than the previous minimum delay value a random delay will

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

183 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Minimum delay (s) before the first Information Request message will be

**Default value** 0

**Value Configuration Class**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** 1

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 1

**Default value** 0

**Range** [0 .. 100]

**SWS Item** [ECUC\_TcpIp\_00119]

**Parent Container** TcpIpDhcpV6Config

**Type** EcucFloatParamDef

**Parameter Name** TcpIpDhcpV6InfDelayMin

sent.

**Range** [0 .. 100]

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00118]

**Parent Container** TcpIpDhcpV6Config

**Type** EcucFloatParamDef

**Parameter Name** TcpIpDhcpV6InfDelayMax

be chosen from the interval.

**Pre-compile time** X All Variants

Maximum delay (s) before sending the first Solicit message. If this value is bigger than the previous minimum delay value a random delay will be chosen

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

184 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

**Description** Minimum delay (s) before the first Solicit message will be sent.

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00120]

**Parent Container** TcpIpDhcpV6Config

**Type** EcucFloatParamDef

**Parameter Name** TcpIpDhcpV6SolDelayMax

from the interval.

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 1

**Default value** 1

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Range** [0 .. 100]

**Dependency** scope: local

**Multiplicity** 1

**Default value** 0

**Post-Build Variant Value** false

**Range** [0 .. 100]

**SWS Item** [ECUC\_TcpIp\_00121]

**Parent Container** TcpIpDhcpV6Config

**Type** EcucFloatParamDef

**Parameter Name** TcpIpDhcpV6SolDelayMin

TcpIpIcmpV6EchoReplyAvoidFragmentation: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIcmpV6MsgHandlerName: EcucFunctionNameDef

+parameter

+parameter

**Link time** --

**Post-build time** --

TcpIpIcmpV6EchoReplyEnabled: EcucBooleanParamDef defaultValue = false

TcpIpIcmpV6MsgParameterProblemEnabled: EcucBooleanParamDef

TcpIpIcmpV6MsgDestinationUnreachableEnabled: EcucBooleanParamDef

defaultValue = true

min = 1 max = 255

+parameter

+parameter

+subContainer

Protocol for IPv6) sub-module.

<span id="page-184-0"></span>**10.2.26 TcpIpIcmpV6Config**

**SWS Item** [ECUC\_TcpIp\_00113]

**Name** TcpIpIcmpV6Config

**Container** TcpIpIpV6Config

**Configuration Parameters**

**Container** 

**Parent** 

+parameter

+parameter

TcpIpIcmpV6HopLimit: EcucIntegerParamDef

TcpIpIcmpV6MsgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Scope / Dependency** scope: local

**No Included Containers**

TcpIpIcmpV6Config: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

185 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the ICMPv6 (Internet Control Message

186 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00212]

**Parent Container** TcpIpIcmpV6Config

enabled.

scope: local

**SWS Item** [ECUC\_TcpIp\_00149]

**Parent Container** TcpIpIcmpV6Config

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00152]

**Parameter Name** TcpIpIcmpV6HopLimit

**Value Configuration** 

**Class**

**Parameter Name** TcpIpIcmpV6EchoReplyEnabled

(Pings).

**Type** EcucBooleanParamDef

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Parameter Name** TcpIpIcmpV6EchoReplyAvoidFragmentation

If enabled, the stack will respond only to incoming ICMPv6 Echo Requests (Pings) that fit the MTU of the respective interface, i.e. can be transmitted without IPv6 fragmentation. Only relevant if TcpIpIcmpV6EchoReplyEnabled is

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

dependency: TcpIpIcmpV6EchoReplyEnabled

**Description** If enabled, the stack will respond to incoming ICMPv6 Echo Requests

**Pre-compile time** X All Variants

187 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[RFC8200 4. IPv6 Extension Headers]

**Parent Container** TcpIpIcmpV6Config

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Description**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00151]

**Parent Container** TcpIpIcmpV6Config

**Parameter Name** TcpIpIcmpV6MsgParameterProblemEnabled

the packet.

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00153]

**Parent Container** TcpIpIcmpV6Config

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpIcmpV6MsgDestinationUnreachableEnabled

**Description** Dis/Enables transmission of Destination Unreachable Messages

**Range** 1 .. 255

**Description** Default Hop-Limit value of outgoing ICMPv6 packets.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X All Variants

If enabled an ICMPv6 parameter problem message will be sent if a received packet has been dropped due to unknown options or headers that are found in

**Link time** --

**Post-build time** --

**Post-build time** X VARIANT-POST-BUILD

188 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** This parameter defines the name of the ICMP message handler function

**Pre-compile time** X All Variants

MsgHandler 0..1 This container is a subcontainer of TcpIpIcmpConfig and specifies

**Description** This container is a subcontainer of TcpIpIcmpConfig and specifies the configuration

parameters for the ICMPv6 message handler.

<Up\_IcmpMsgHandler>.

the configuration parameters for the ICMPv6 message handler.

**Link time** --

**Post-build time** --

**Type** EcucBooleanParamDef

**Default value** true

**Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

<span id="page-187-0"></span>**10.2.27 TcpIpIcmpV6MsgHandler**

**SWS Item** [ECUC\_TcpIp\_00154]

**Container** TcpIpIcmpV6Config

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Name** TcpIpIcmpV6MsgHandler

**SWS Item** [ECUC\_TcpIp\_00156]

**Parent Container** TcpIpIcmpV6MsgHandler

**Type** EcucFunctionNameDef

**Parameter Name** TcpIpIcmpV6MsgHandlerName

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Included Containers**

TcpIpIcmpV6-

**Container** 

**Parent** 

189 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-188-1"></span>This container describes the white list for the filtering of IPv6 extension

headers, i.e. frames containing IPv6 extension headers not listed here shall be

**Regular Expression** --

**Value** false

**Scope / Dependency** scope: local

<span id="page-188-0"></span>**10.2.28 TcpIpIpV6ConfigExtHeaderFilter**

**Container Name** TcpIpIpV6ConfigExtHeaderFilter

silently dropped.

**SWS Item** [ECUC\_TcpIp\_00199]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIpV6ConfigExtHeaderFilterEntry

**Description** IPv6 Extension Header type allowed by this filter.

**Parent Container** TcpIpIpV6ConfigExtHeaderFilter

**SWS Item** [ECUC\_TcpIp\_00198]

**Multiplicity** 1..\*

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Range** 0 .. 255

**Parent Container** TcpIpIpV6Config

**Description**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

190 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

TcpIpIpV6ReassemblyTimeout: EcucFloatParamDef

TcpIpIpV6ReassemblySegmentCount: EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferCount: EcucIntegerParamDef

TcpIpIpV6TxFragmentBufferSize: EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferCount: EcucIntegerParamDef

TcpIpIpV6ReassemblyBufferSize: EcucIntegerParamDef

min = 0 max = 255 defaultValue = 255

+parameter

+parameter

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.001 max = 100 defaultValue = 60 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 defaultValue = 5 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 1000 defaultValue = 2 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

<span id="page-190-0"></span>**10.2.29 TcpIpIpV6FragmentationConfig**

**SWS Item** [ECUC\_TcpIp\_00114]

**Name** TcpIpIpV6FragmentationConfig

**Container** 

min = 1500 max = 65535 defaultValue = 1500 lowerMultiplicity = 0 upperMultiplicity = 1

191 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpIpV6FragmentationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Specifies the configuration parameters of IPv6 packet fragmentation/reassembly. This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different

Number of buffers that can be used for fragment reassembly. In case of a reassembly error or if not all fragments are received in time this buffer will be blocked until the specified "Fragment Reassembly Timeout" has been exceeded.

[RFC8200 5. Packet Size Issues] "In order to send a packet larger than a path's MTU, a node may use the IPv6 Fragment header to fragment the packet at the source and have it reassembled at the destination(s). However, the use of such fragmentation is discouraged in any application that is able to adjust its packets to

configurations are required for different IPv6 instances.

A value of 0 disables fragment reassembly.

fit the measured path MTU (i.e., down to 1280 octets)."

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

192 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

measured path MTU (i.e., down to 1280 octets)."

[RFC8200 5. Packet Size Issues] "A node must be able to accept a fragmented packet that, after reassembly, is as large as 1500 octets. A node is permitted to accept fragmented packets that reassemble to more than 1500 octets."the

**Parent** 

**Description**

**Parameter** 

**Description**

**Multiplicity** 1

**Range** 0 .. 255

**Default value** 255

**Variant Value** false

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Parent** 

**Container** TcpIpIpV6Config

**Configuration Parameters**

**SWS Item** [ECUC\_TcpIp\_00157]

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_TcpIp\_00158]

**Parameter Name** TcpIpIpV6ReassemblyBufferSize

**Parent Container** TcpIpIpV6FragmentationConfig

**Name** TcpIpIpV6ReassemblyBufferCount

**Container** TcpIpIpV6FragmentationConfig

193 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Specifies the maximum number of consecutive data segments that can be managed in each reassembly buffer. If all fragments are received in order,

To deal with fragments received out of order this value should be configured

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

only one segment will be needed.

**Multiplicity** 0..1

**Default value** 1500

**Variant Value** false

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** 5

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00160]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpIpV6ReassemblySegmentCount

bigger than 1.

**Parent Container** TcpIpIpV6FragmentationConfig

**Type** EcucIntegerParamDef

false

**Range** 1500 .. 65535

194 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

that do not fit into the MTU and thus must be fragmented.

A value of 0 disables tx fragmentation.

see "Enable Fragment Reassembly"

the IpV6 will split-up the packet into fragments.

**Class Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00159]

**Type** EcucFloatParamDef

**Range** [0.001 .. 100]

**Parameter Name** TcpIpIpV6ReassemblyTimeout

**Parent Container** TcpIpIpV6FragmentationConfig

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** [RFC8200 4.5 Fragment Header] Default: 60 seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

These buffers will be used if the IpV6 receives packets from the upper layer

If the upper layer transmits packets that do not fit into the link or path MTU,

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Multiplicity** 0..1

**Default value** 60

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpIpV6TxFragmentBufferCount

**Parent Container** TcpIpIpV6FragmentationConfig

**SWS Item** [ECUC\_TcpIp\_00161]

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description**

**Multiplicity** 1

195 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00162]

**Type** EcucIntegerParamDef

**Range** 1500 .. 65535

**Multiplicity** 0..1

**Default value** 1500

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** TcpIpIpV6TxFragmentBufferSize

**Parent Container** TcpIpIpV6FragmentationConfig

**Description** Size of each fragment tx buffer in bytes

**Type** EcucIntegerParamDef

**Range** 1 .. 1000

**Dependency** scope: local

**Default value** 2

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

TcpIpNdpSlaacConfig: EcucParamConfContainerDef

TcpIpNdpArNudConfig: EcucParamConfContainerDef

TcpIpNdpPrefixRouterDiscoveryConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

196 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

configurations are required for different IPv6 instances.

Specifies the configuration parameters of the Neighbor Discovery Protocol for IPv6 This container may be referenced by multiple IPv6 instances if they shall use the same configuration. This container may have multiple instances if different

+subContainer

+subContainer

+subContainer

TcpIpNdpConfig: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-195-0"></span>**10.2.30 TcpIpNdpConfig**

**Name** TcpIpNdpConfig

**Container** TcpIpIpV6Config

**Configuration Parameters**

**Container** 

**Description**

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00112]

197 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Included Containers**

TcpIpNdpPrefixRouter-

**Container Name Multiplicity Scope / Dependency**

TcpIpNdpArNudConfig 0..1 Specifies the configuration parameters for NDP Address

DiscoveryConfig 0..1 Specifies the configuration parameters for NDP Prefix and Router Discovery.

Address AutoConfiguration.

TcpIpNdpSlaacConfig 0..1 Specifies the configuration parameters for StateLess

Resolution and Neighbor Unreachability Detection.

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

198 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpNdpArNudConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

199 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[RFC4861 6.3.2. Host Variables].

Configures the default value (s) for the RetransTimer variable specified in

"The time between retransmissions of Neighbor Solicitation messages to a

**Description** Specifies the configuration parameters for NDP Address Resolution and Neighbor

reconfigured based on received Router Advertisements.

**Pre-compile time** X All Variants

Default: REACHABLE\_TIME = 30 seconds

**Link time** --

**Post-build time** --

Configuration of the ReachableTime (s) specified in [RFC4861 6.3.2. Host

"The time a neighbor is considered reachable after receiving a reachability

If "TcpIpNdpDynamicReachableTimeEnabled" is checked, this value may be

<span id="page-198-0"></span>**10.2.31 TcpIpNdpArNudConfig**

**SWS Item** [ECUC\_TcpIp\_00123]

**Name** TcpIpNdpArNudConfig

**SWS Item** [ECUC\_TcpIp\_00130]

**Parent Container** TcpIpNdpArNudConfig

**Type** EcucFloatParamDef

**Parameter Name** TcpIpNdpDefaultReachableTime

Variables].

confirmation."

Unreachability Detection.

**Container** TcpIpNdpConfig

**Configuration Parameters**

**Container** 

**Description**

**Multiplicity** 1

**Default value** 30

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00165]

**Parent Container** TcpIpNdpArNudConfig

**Parameter Name** TcpIpNdpDefaultRetransTimer

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Description**

**Range** [0 .. 120]

**Parent** 

neighbor when resolving the address or when probing the reachability of a

If "TcpIpNdpDynamicRetransTimeEnabled" is checked, this value may be

reconfigured based on received Router Advertisements.

**Pre-compile time** X All Variants

If enabled the NDP shall only process Neighbor Advertisements which are received in reaction to a previously transmitted Neighbor Solicitation as well as

Solicitations. If disabled all Neighbor Advertisements and Solicitations shall be processed as specified in RFC4861. [RFC4861 7.2.5. Receipt of Neighbor

skipping updates to the Neighbor Cache based on received Neighbor

Default: RETRANS\_TIMER = 1 second

**Link time** --

**Post-build time** --

neighbor."

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** 1

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Parameter** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**Parent** 

**Configuration** 

**Range** [0 .. 60]

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00201]

**Container** TcpIpNdpArNudConfig

**Type** EcucBooleanParamDef

**Name** TcpIpNdpDefensiveProcessing

Advertisements]

200 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Delay before sending the first NUD probe in (s).

Default: DELAY\_FIRST\_PROBE\_TIME = 5 seconds

**Pre-compile time** X All Variants

**Link time** --

<span id="page-200-0"></span>**Post-build time** --

[RFC4861 5.1. Conceptual Data Structures]

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

[RFC4861 7.3.3. Node Behavior]

201 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_TcpIp\_00133]

**Parent Container** TcpIpNdpArNudConfig

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** 5

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 5

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00135]

**Parameter Name** TcpIpNdpMaxRandomFactor

**Range** 1 .. 254

**SWS Item** [ECUC\_TcpIp\_00129]

**Parent Container** TcpIpNdpArNudConfig

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpMaxNeighborCacheSize

**Description** Maximum number of entries in the neighbor cache.

**Range** [0 .. 60]

**Description**

**Parameter Name** TcpIpNdpDelayFirstProbeTime

Maximum random factor used for randomization

**Pre-compile time** X All Variants

Minimum random factor used for randomization

**Pre-compile time** X All Variants

Default: 5 (MIN\_RANDOM\_FACTOR = 0.5)

Default: 15 (MAX\_RANDOM\_FACTOR = 1.5)

[RFC4861 10. Protocol Constants]

**Link time** --

**Post-build time** --

[RFC4861 10. Protocol Constants]

**Link time** --

**Post-build time** --

202 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Neighbor Unreachability Detection is used to remove unused entries from the

**Parent Container** TcpIpNdpArNudConfig

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 100

**Default value** 15

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 5

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpNeighborUnreachabilityDetectionEnabled

**SWS Item** [ECUC\_TcpIp\_00136]

**Parent Container** TcpIpNdpArNudConfig

**Range** 0 .. 100

**SWS Item** [ECUC\_TcpIp\_00134]

**Parent Container** TcpIpNdpArNudConfig

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpMinRandomFactor

**Description**

**Description**

neighbor cache. This feature is a basic feature of NDP and should be turned

**Pre-compile time** X All Variants

Maximum number of multicast solicitations that will be sent when

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

[RFC4861 7.2.2. Sending Neighbor Solicitations] Default: MAX\_MULTICAST\_SOLICIT = 3

**Link time** --

**Post-build time** --

performing address resolution.

on.

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00132]

**Parent Container** TcpIpNdpArNudConfig

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpNumMulticastSolicitations

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** 3

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00131]

**Parent Container** TcpIpNdpArNudConfig

**Parameter Name** TcpIpNdpNumUnicastSolicitations

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 255

**Configuration** 

203 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Maximum number of unicast solicitations that will be sent when performig

204 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

prevent multiple nodes from transmitting at exactly the same time

If enabled the value of ReachableTime will be multiplied with a random value between MIN\_RANDOM\_FACTOR and MAX\_RANDOM\_FACTOR in order to

Neighbor Unreachability Detection. [RFC4861 7.3.3. Node Behavior] Default: MAX\_UNICAST\_SOLICIT = 3

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Enables (TRUE) or disables (FALSE) support of a NDP Packet Queue according to IETF RFC 4861, section 7.2.2.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** 3

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00171]

**Parent Container** TcpIpNdpArNudConfig

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpPacketQueueEnabled

**Post-Build Variant** 

**Value Configuration** 

**Multiplicity** 1

**Default value** true

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00137]

**Parent Container** TcpIpNdpArNudConfig

**Parameter Name** TcpIpNdpRandomReachableTimeEnabled

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Class**

**Range** 0 .. 255

**Type** EcucIntegerParamDef

205 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

[RFC4861 6.3.2. Host Variables / ReachableTime]

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** true

**Variant Value** false

**Dependency** scope: local

**No Included Containers**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Type** EcucBooleanParamDef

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

<span id="page-205-0"></span>**10.2.32 TcpIpNdpPrefixRouterDiscoveryConfig**

+parameter

+parameter

+parameter

min = 0.001 max = 60 defaultValue = 1

min = 0.001 max = 60 defaultValue = 4

defaultValue = true

206 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpNdpPrefixRouterDiscoveryConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R22-11

TcpIpNdpPrefixListEntryPrefixLength: EcucIntegerParamDef

TcpIpNdpPrefixListEntryPrefixAddress: EcucStringParamDef

min = 0 max = 128

+parameter

+parameter

207 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**SWS Item** [ECUC\_TcpIp\_00124]

**Parent Container** TcpIpNdpConfig

**Multiplicity** 1

**Default value** 2

**Value Configuration Class**

**Multiplicity** 1

**Default value** 5

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 1 .. 254

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00138]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpDestinationCacheSize

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

**Description** Maximum number of entries in the destination cache.

**Range** 2 .. 254

**Configuration Parameters**

**Container Name** TcpIpNdpPrefixRouterDiscoveryConfig

**SWS Item** [ECUC\_TcpIp\_00139]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpDefaultRouterListSize

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

**Description** Maximum number of default router entries.

**Description** Specifies the configuration parameters for NDP Prefix and Router Discovery.

[RFC4861 5.1. Conceptual Data Structures]

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

[RFC4861 5.1. Conceptual Data Structures]

**Pre-compile time** X All Variants

**Post-build time** --

If enabled the default hop limit may be reconfigured based on received

[RFC4861 6.3.4. Processing Received Router Advertisements]

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Allow dynamic reconfiguration of link MTU via Router Advertisements.

**Pre-compile time** X All Variants

[RFC4861 4.6.4. MTU]

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00147]

**Type** EcucBooleanParamDef

**Description**

**Multiplicity** 1

**Default value** true

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00146]

**Value Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00148]

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpDynamicMtuEnabled

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter Name** TcpIpNdpDynamicHopLimitEnabled

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

Router Advertisements.

208 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

If enabled the default Reachable Time value may be reconfigured based on

[RFC4861 6.3.4. Processing Received Router Advertisements]

**Pre-compile time** X All Variants

If enabled the default Retransmit Timer value may be reconfigured based on

[RFC4861 6.3.4. Processing Received Router Advertisements]

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

209 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Parameter Name** TcpIpNdpDynamicReachableTimeEnabled

received Router Advertisements.

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

Default: Enabled

**Type** EcucBooleanParamDef

**Description**

**Multiplicity** 1

**Default value** true

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00145]

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpDynamicRetransTimeEnabled

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

Default: Enabled

received Router Advertisements.

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** true

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00143]

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

210 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parameter Name** TcpIpNdpMaxRtrSolicitationDelay

**Description**

**Multiplicity** 1

**Default value** 1

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 1

**Default value** 3

**Value** false

**Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Range** 0 .. 255

**Type** EcucFloatParamDef

**Range** [0.001 .. 60]

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00142]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpMaxRtrSolicitations

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

Router Advertisements.

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

interface initialization in (s).

[RFC4861 6.3.7. Sending Router Solicitations]

Default: MAX\_RTR\_SOLICITATION\_DELAY = 1 second

**Pre-compile time** X All Variants

Maximum number of Router Solicitations that will be sent before the first

0 = No Router Solicitations will be sent. This has no impact on handling

**Link time** --

**Post-build time** --

Router Advertisement has been received.

[RFC4861 6.3.7. Sending Router Solicitations]

Default: MAX\_RTR\_SOLICITATIONS = 3 transmissions

Maximum delay before the first Router Solicitation will be sent after

211 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_TcpIp\_00140]

**Parameter Name** TcpIpNdpPrefixListSize

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 5

**Value Configuration Class**

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** true

**Variant Value** false

**Dependency** scope: local

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpNdpRndRtrSolicitationDelayEnabled

**Container** TcpIpNdpPrefixRouterDiscoveryConfig

Default: Enabled

**SWS Item** [ECUC\_TcpIp\_00141]

**Type** EcucBooleanParamDef

**Range** 1 .. 254

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

**Description** Maximum number of entries in the on-link prefix list.

[RFC4861 5.1. Conceptual Data Structures]

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

If enabled the first router solicitation will be delayed randomly from [0...MAX\_ RTR\_SOLICITATION\_DELAY]. Otherwise the first router solicitation will be sent

after exactly MAX\_RTR\_SOLICITATION\_DELAY milliseconds.

[RFC4861 6.3.7. Sending Router Solicitations]

**Link time** --

**Post-build time** --

Interval between consecutive Router Solicitations in (s).

Default: RTR\_SOLICITATION\_INTERVAL = 4 seconds

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

List 0..1 Specifies a list of prefixes to be treated as "on-link" according to IETF RFC 4861 Section 5.1.

[RFC4861 6.3.7. Sending Router Solicitations]

212 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies a list of prefixes to be treated as "on-link" according to IETF RFC 4861

**SWS Item** [ECUC\_TcpIp\_00144]

**Type** EcucFloatParamDef

**Range** [0.001 .. 60]

**Scope / Dependency** scope: local

<span id="page-211-0"></span>**10.2.33 TcpIpNdpPrefixList**

**SWS Item** [ECUC\_TcpIp\_00205]

**Container** TcpIpNdpPrefixRouterDiscoveryConfig

Section 5.1.

**Container Name** TcpIpNdpPrefixList

**Configuration Parameters**

**Included Containers**

**Name Multiplicity Scope / Dependency**

**Description**

**Multiplicity** 1

**Default value** 4

**Value Configuration Class**

**Included Containers**

**Container** 

**Parent** 

TcpIpNdpPrefix-

**Post-Build Variant Value** false

**Parameter Name** TcpIpNdpRtrSolicitationInterval

**Parent Container** TcpIpNdpPrefixRouterDiscoveryConfig

213 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The number of leading bits in the Prefix that are valid.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Container Name Multiplicity Scope / Dependency**

<span id="page-212-0"></span>**10.2.34 TcpIpNdpPrefixListEntry**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_TcpIp\_00207]

**Parent Container** TcpIpNdpPrefixListEntry

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpNdpPrefixListEntryPrefixLength

**SWS Item** [ECUC\_TcpIp\_00206]

**Parent Container** TcpIpNdpPrefixList

**SWS Item** [ECUC\_TcpIp\_00208]

**Parent Container** TcpIpNdpPrefixListEntry

**Type** EcucStringParamDef

**Container Name** TcpIpNdpPrefixListEntry

**Description** Single entry in the prefix list.

**Parameter Name** TcpIpNdpPrefixListEntryPrefixAddress

determination.

**Description** The prefix of an IP address. This prefix can be used for on-link

TcpIpNdpPrefixListEntry 1..\* Single entry in the prefix list.

**Pre-compile time** X All Variants

TcpIpNdpSlaacDadRetransmissionDelay: EcucFloatParamDef

TcpIpNdpSlaacOptimisticDadEnabled: EcucBooleanParamDef

TcpIpNdpSlaacDelayEnabled: EcucBooleanParamDef

defaultValue = false

defaultValue = false

TcpIpNdpSlaacDadNumberOfTransmissions: EcucIntegerParamDef

min = 0 max = 10 defaultValue = 1

min = 0 max = 254 defaultValue = 1

**Link time** --

**Post-build time** --

+parameter

+parameter

+parameter

+parameter

214 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the configuration parameters for StateLess Address AutoConfiguration.

**Range** 0 .. 128

**Default value** --

**Value Configuration Class**

**No Included Containers**

TcpIpNdpSlaacConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-213-0"></span>**10.2.35 TcpIpNdpSlaacConfig**

**SWS Item** [ECUC\_TcpIp\_00122]

**Container Name** TcpIpNdpSlaacConfig

**Parent Container** TcpIpNdpConfig

**Configuration Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

Number of Neighbor Solicitations that have to be unanswered in order to set

an autoconfigurated address to PREFERRED (usable) state.

**Pre-compile time** X All Variants

Sets the maximum value for the address configuration delay (s).

Default: MAX\_RTR\_SOLICITATION\_DELAY = 1 second

value should be the same as MAX\_RTR\_SOLICITATION\_DELAY.

According to [RFC4861 5.4.2. Sending Neighbor Solicitation Messages] this

[RFC4861 5.1. Node Configuration Variables]

**Link time** --

**Post-build time** --

Default: DupAddrDetectTransmits = 1 Setting this value to 0 turns off DAD.

215 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_TcpIp\_00128]

**Parent Container** TcpIpNdpSlaacConfig

**Type** EcucIntegerParamDef

**Description**

**Multiplicity** 1

**Default value** 1

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** 1

**Post-Build Variant Value** false

**Configuration** 

**Value** 

**Range** [0 .. 10]

**Configuration** 

**Range** 0 .. 254

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00127]

**Parent Container** TcpIpNdpSlaacConfig

**Type** EcucFloatParamDef

**Parameter Name** TcpIpNdpSlaacDadRetransmissionDelay

**Parameter Name** TcpIpNdpSlaacDadNumberOfTransmissions

If enabled transmission of the first DAD Neighbor Solicitation will be delayed by

"This serves to alleviate congestion when many nodes start up on the link at the same time, such as after a power failure, and may help to avoid race conditions when more than one node is trying to solicit for the same address at the same

"The delay will avoid similar congestion when multiple nodes are going to

configure addresses by receiving the same single multicast router

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

[RFC4861 5.4.2. Sending Neighbor Solicitation Messages]

216 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Enable Optimistic Duplicate Address Detection (DAD) according to

**Class Post-build time** --

a random value from [0...MAX\_DAD\_DELAY].

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**SWS Item** [ECUC\_TcpIp\_00126]

**Parent Container** TcpIpNdpSlaacConfig

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpNdpSlaacOptimisticDadEnabled

RFC4429.

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00125]

**Parent Container** TcpIpNdpSlaacConfig

time."

**Type** EcucBooleanParamDef

advertisement."

Default: True

**Parameter Name** TcpIpNdpSlaacDelayEnabled

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

217 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: local

**Class**

218 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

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

219 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** IP address table identifier assigned by TCP/IP stack.

**Description** Specifies the local IP (Internet Protocol) addresses used for IP communication.

TCPIP\_ANYCAST Anycast address

TCPIP\_MULTICAST Multicast address.

TCPIP\_UNICAST Unicast address

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-218-0"></span>**10.2.36 TcpIpLocalAddr**

**Container Name** TcpIpLocalAddr

**Parent Container** TcpIpConfig

**Configuration Parameters**

**SWS Item** [ECUC\_TcpIp\_00020]

**SWS Item** [ECUC\_TcpIp\_00031]

**Type** EcucEnumerationParamDef

**Parameter Name** TcpIpAddressType

**Parent Container** TcpIpLocalAddr

**Description** Address type.

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** TcpIpAddrId

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Parent Container** TcpIpLocalAddr

**SWS Item** [ECUC\_TcpIp\_00029]

**Value Configuration Class**

**Range**

**Pre-compile time** X All Variants

TCPIP\_AF\_INET IPv4 address

TCPIP\_AF\_INET6 IPv6 address

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

**Post-build time** --

220 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to a TcpIpCtrl specifying the EthIf Controller where the IP

address shall be assigned.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00032]

**Type** Reference to TcpIpCtrl

**Parameter Name** TcpIpCtrlRef

**Parent Container** TcpIpLocalAddr

**Value Configuration Class**

**Multiplicity** 1

**Value** true

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range**

**SWS Item** [ECUC\_TcpIp\_00030]

**Type** EcucEnumerationParamDef

**Parameter Name** TcpIpDomainType

**Parent Container** TcpIpLocalAddr

**Description** Address family.

<span id="page-220-1"></span>Reference to a set of IPv6 Extension Headers which are allowed for this local IPv6 address. Note: this parameter is only relevant if the related TcpIpDomain

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Dependency** dependency: only relevant if TcpIpDomainType = TCPIP\_AF\_INET6

Assignment 1..\* This container is a subcontainer of TcpIpLocalAddr and specifies

AddressConfig 0..1 This container is a subcontainer of TcpIpLocalAddr and specifies

the assignment policy for the IP address.

a static IP address including directly related parameters.

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

221 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_TcpIp\_00200]

**Parent Container** TcpIpLocalAddr

**Description**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

TcpIpAddr-

TcpIpStaticIp-

**Container** 

**Parent** 

**Configuration** 

**Included Containers**

**Parameter Name** TcpIpLocalAddrIPv6ExtHeaderFilterRef

Type is TCPIP\_AF\_INET6.

**Type** Reference to TcpIpIpV6ConfigExtHeaderFilter

**Container Name Multiplicity Scope / Dependency**

<span id="page-220-0"></span>**10.2.37 TcpIpAddrAssignment**

**SWS Item** [ECUC\_TcpIp\_00033]

**Name** TcpIpAddrAssignment

**Container** TcpIpLocalAddr

222 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TCPIP\_DHCP Dynamic Assigned IP Address using DHCP

Advertisement

TCPIP\_LINKLOCAL Linklocal IPv4/IPv6 Address Assignment

TCPIP\_LINKLOCAL\_ Linklocal IPv4/IPv6 Address Assignment using

Dynamic Configured IPv6 Address by Router

**Description** This container is a subcontainer of TcpIpLocalAddr and specifies the assignment

Defines the lifetime of a dynamically fetched IP address.

If TcpIpAssignmentMethod = TCPIP\_STATIC then TcpIpAssignmentLifetime

TCPIP\_FORGET After a dynamic IP address has been assigned

TCPIP\_STORE After a dynamic IP address has been assigned

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

just use it for this link-up time.

store the address persistently.

policy for the IP address.

shall be omitted.

**SWS Item** [ECUC\_TcpIp\_00186]

**Parent Container** TcpIpAddrAssignment

**Parameter Name** TcpIpAssignmentLifetime

**Type** EcucEnumerationParamDef

**Default value** TCPIP\_FORGET

**Configuration Parameters**

**Multiplicity** 0..1

**Description**

**Range**

**Class**

**Range**

**Post-Build Variant** 

**Value Configuration** 

**Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_TcpIp\_00035]

**Parent Container** TcpIpAddrAssignment

**Parameter Name** TcpIpAssignmentMethod

**Description** Method of address assignment

**Type** EcucEnumerationParamDef

TCPIP\_IPV6\_ ROUTER

223 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

stack.

Assignment shall be initiated automatically by TCP/IP

DOIP DoIP Parameters

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Range** 1 .. 3

**Default value** --

**Variant Value** true

**Dependency** scope: local

**Multiplicity** 1

**Range** TCPIP\_

**SWS Item** [ECUC\_TcpIp\_00036]

**Parent Container** TcpIpAddrAssignment

**Parameter Name** TcpIpAssignmentTrigger

**Description** Trigger of address assignment.

**Type** EcucEnumerationParamDef

AUTOMATIC

**Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00037]

**Parent Container** TcpIpAddrAssignment

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpAssignmentPriority

TCPIP\_STATIC Static Assigned IP Address

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Priority of assignment (1 is highest). If a new address from an assignment method with a higher priority is available, it overwrites the IP address previously

assigned by an assignment method with a lower priority.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TCPIP\_MANUAL Assignment shall be initiated manually via TcpIp\_ RequestIpAddrAssignment().

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** This container is a subcontainer of TcpIpLocalAddr and specifies a static IP

address including directly related parameters.

**SWS Item** [ECUC\_TcpIp\_00040]

**Parent Container** TcpIpStaticIpAddressConfig

**Description** IP address of default router (gateway)

**Parameter Name** TcpIpDefaultRouter

**Type** EcucStringParamDef

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**Container** 

**Parent** 

**Value** true

**Scope / Dependency** scope: local

<span id="page-223-0"></span>**10.2.38 TcpIpStaticIpAddressConfig**

**SWS Item** [ECUC\_TcpIp\_00034]

**Container** TcpIpLocalAddr

**Configuration Parameters**

**Name** TcpIpStaticIpAddressConfig

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

224 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

Network mask of IPv4 address or address prefix of IPv6 address in CIDR Notation, i.e. decimal value between 0 and 32 (IPv4) or 0 and 128 (IPv6) that describes the number of significant bits defining the network number or prefix of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00039]

**Type** EcucIntegerParamDef

true

**Parent Container** TcpIpStaticIpAddressConfig

an IP address.

**Parameter Name** TcpIpNetmask

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00038]

**Parameter Name** TcpIpStaticIpAddress

**Parent Container** TcpIpStaticIpAddressConfig

**Multiplicity** 0..1

**Range** 0 .. 128

**Default value** --

**Variant Value** true

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

225 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

226 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

via DHCP and shall be stored).

<span id="page-225-1"></span>Configuration of optional usage of Nvm in case the TcpIp module requires non volatile memory in the Ecu to store information (e.g. IP Address received

**Description** Static IP Address. To specify any IP address for a certain EthIfCtrl, "ANY" has to be set as wildcard. See TcpIp\_Bind() for more details.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

TcpIpNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+destination

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Default value** --

**Expression** --

**Dependency** scope: local

**No Included Containers**

TcpIpConfig: EcucParamConfContainerDef

> TcpIpNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

<span id="page-225-0"></span>**10.2.39 TcpIpNvmBlock**

**SWS Item** [ECUC\_TcpIp\_00184]

**Container Name** TcpIpNvmBlock

**Parent Container** TcpIpConfig

**Description**

+reference

**Post-Build Variant Value** true

**Regular** 

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Type** EcucStringParamDef

AUTOSAR CP R22-11

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

min = 2 max = 65535

+parameter

227 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

configuration.

**Type** Symbolic name reference to NvMBlockDescriptor

**Link time** X

**Post-build time** --

TcpIpPhysAddrChgHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Reference to the Nvm block description in the Nvm module

**Pre-compile time** X VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

+parameter

TcpIpPhysAddrChgHandlerName: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item** [ECUC\_TcpIp\_00185]

**Parent Container** TcpIpNvmBlock

**Scope / Dependency** scope: ECU

<span id="page-226-0"></span>**10.2.40 TcpIpPhysAddrConfig**

**SWS Item** [ECUC\_TcpIp\_00083]

**Container Name** TcpIpPhysAddrConfig

+subContainer

**Parameter Name** TcpIpNvmBlockDescriptorRef

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Multiplicity Configuration** 

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration** 

**No Included Containers**

TcpIpPhysAddrConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Class**

**Class**

This container is a subcontainer of TcpIpPhysAddrConfig and specifies the configuration parameters for physical address change

228 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Pre-compile time** X All Variants

**Parent Container** TcpIpConfig

**Container Name Multiplicity Scope / Dependency**

<span id="page-227-0"></span>**10.2.41 TcpIpPhysAddrChgHandler**

**SWS Item** [ECUC\_TcpIp\_00084]

**Container** TcpIpPhysAddrConfig

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Name** TcpIpPhysAddrChgHandler

**SWS Item** [ECUC\_TcpIp\_00086]

**Parameter Name** TcpIpPhysAddrChgHandlerName

**Parent Container** TcpIpPhysAddrChgHandler

**Type** EcucFunctionNameDef

**Configuration Parameters**

**Included Containers**

TcpIpPhysAddr-ChgHandler 0..1

**Container** 

**Parent** 

**Description** Specifies the physical address configuration.

handler.

**Description** This container is a subcontainer of TcpIpPhysAddrConfig and specifies the configuration parameters for physical address change handler.

**Description** This parameter defines the name of the physical address change function

<Up>\_PhysAddrTableChg.

229 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Post-build time** --

**Scope / Dependency** scope: ECU

**No Included Containers**

CDD: EcucEnumerationLiteralDef

SOAD: EcucEnumerationLiteralDef

+literal

+literal

230 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpSocketOwnerUpperLayerType: EcucEnumerationParamDef

TcpIpSocketOwnerTcpIpEventName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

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

TcpIpSocketOwnerRxIndicationName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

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

min = 0 max = 65535 defaultValue = 0 symbolicNameValue = true

TcpIpSocketOwnerId: EcucIntegerParamDef

TcpIpSocketOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpSocketOwner: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

231 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-230-0"></span>**10.2.42 TcpIpSocketOwnerConfig**

**SWS Item** [ECUC\_TcpIp\_00172]

**Parent Container** TcpIpConfig

<span id="page-230-1"></span>**10.2.43 TcpIpSocketOwner**

**SWS Item** [ECUC\_TcpIp\_00173]

**Container** TcpIpSocketOwnerConfig

**SWS Item** [ECUC\_TcpIp\_00180]

**Parent Container** TcpIpSocketOwner

**Type** EcucStringParamDef

**Parameter Name** TcpIpSocketOwnerCopyTxDataName

**Name** TcpIpSocketOwner

**Configuration Parameters**

**Configuration Parameters**

**Included Containers**

**Container** 

TcpIpSocket-

**Container** 

**Description**

**Regular** 

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Parent** 

**Container Name** TcpIpSocketOwnerConfig

**Name Multiplicity Scope / Dependency**

**Description** Specifies the upper layer modules of TcpIp using the socket API.

Owner 1..\* This container is a subcontainer of TcpIpSocketOwnerConfig and

**Description** This container is a subcontainer of TcpIpSocketOwnerConfig and specifies an

upper layer of TcpIp that uses the socket API.

SocketOwnerUpperLayerType is set to CDD.

specifies an upper layer of TcpIp that uses the socket API.

This parameter defines the name of the <Up\_CopyTxData> function of the Tcp IpSocketOwner module. The function name shall only be configurable if TcpIp

232 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Type** EcucIntegerParamDef (Symbolic Name generated for this

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: TcpIpSocketOwnerUpperLayerType

**Post-build time** --

**Post-build time** --

**Description** This value specifies the ID of the socket user.

parameter)

**SWS Item** [ECUC\_TcpIp\_00316]

**Parameter Name** TcpIpSocketOwnerId

**Parent Container** TcpIpSocketOwner

scope: local

**Parameter Name** TcpIpSocketOwnerHeaderFileName

**SWS Item** [ECUC\_TcpIp\_00175]

**Parent Container** TcpIpSocketOwner

**Type** EcucStringParamDef

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This parameter specifies the name of the header file containing the definition of the TcpIpSocketOwner module functions. The header file name shall only be

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

configurable if TcpIpSocketOwnerUpperLayerType is set to CDD.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 65535

**Variant Value** false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

This parameter defines the name of the <Up\_LocalIpAddrAssignmentChg> function of the TcpIpSocketOwner module. The function name shall only be

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

IpSocketOwner module. The function name shall only be configurable if TcpIp

configurable if TcpIpSocketOwnerUpperLayerType is set to CDD.

233 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** This parameter defines the name of the <Up\_RxIndication> function of the Tcp

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: TcpIpSocketOwnerUpperLayerType

**Default value** 0

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpSocketOwnerLocalIpAddrAssignmentChgName

**Post-build time** --

scope: local

**Parameter Name** TcpIpSocketOwnerRxIndicationName

**SWS Item** [ECUC\_TcpIp\_00176]

**Parent Container** TcpIpSocketOwner

**SWS Item** [ECUC\_TcpIp\_00181]

**Parent Container** TcpIpSocketOwner

**Type** EcucStringParamDef

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

234 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: TcpIpSocketOwnerUpperLayerType

SocketOwnerUpperLayerType is set to CDD.

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: TcpIpSocketOwnerUpperLayerType

SocketOwnerUpperLayerType is set to CDD.

**Post-build time** --

**Post-build time** --

scope: local

**Parameter Name** TcpIpSocketOwnerTcpConnectedName

**SWS Item** [ECUC\_TcpIp\_00179]

scope: local

**Parameter Name** TcpIpSocketOwnerTcpAcceptedName

**SWS Item** [ECUC\_TcpIp\_00178]

**Parent Container** TcpIpSocketOwner

**Type** EcucStringParamDef

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This parameter defines the name of the <Up\_TcpAccepted> function of the Tcp IpSocketOwner module. The function name shall only be configurable if TcpIp

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

**Type** EcucStringParamDef

This parameter defines the name of the <Up\_TcpConnected> function of the TcpIpSocketOwner module. The function name shall only be configurable if Tcp

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This parameter defines the name of the <Up\_TcpIpEvent> function of the TcpIp SocketOwner module. The function name shall only be configurable if TcpIp

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

IpSocketOwnerUpperLayerType is set to CDD.

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: TcpIpSocketOwnerUpperLayerType

SocketOwnerUpperLayerType is set to CDD.

**Post-build time** --

**Post-build time** --

scope: local

scope: local

**Parameter Name** TcpIpSocketOwnerTcpIpEventName

**SWS Item** [ECUC\_TcpIp\_00197]

**Parent Container** TcpIpSocketOwner

**Type** EcucFunctionNameDef

235 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

dependency: TcpIpSocketOwnerUpperLayerType

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** TcpIpSocketOwner

**Type** EcucStringParamDef

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

This parameter defines the name of the <Up\_TxConfirmation> function of the TcpIpSocketOwner module. The function name shall only be configurable if Tcp

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

IpSocketOwnerUpperLayerType is set to CDD.

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: TcpIpSocketOwnerUpperLayerType

**Description** This parameter specifies the type of the upper layer module.

CDD Complex Driver

SOAD Socket Adaptor

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

236 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_TcpIp\_00177]

**Parent Container** TcpIpSocketOwner

**Type** EcucStringParamDef

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Range**

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

**Parameter Name** TcpIpSocketOwnerTxConfirmationName

**Post-build time** --

**Parameter Name** TcpIpSocketOwnerUpperLayerType

scope: local

**SWS Item** [ECUC\_TcpIp\_00174]

**Parent Container** TcpIpSocketOwner

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

TcpIpTcpSlowStartEnabled: EcucBooleanParamDef

TcpIpTcpFastRetransmitEnabled: EcucBooleanParamDef

min = 0

min = 0 max = INF

min = 0.001 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

min = 1 max = 255

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = \*

max = 65535 TcpIpTcpTtl: EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpTcpSynMaxRtx: EcucIntegerParamDef

TcpIpTcpFinWait2Timeout: EcucFloatParamDef

TcpIpTcpRetransmissionTimeout: EcucFloatParamDef

TcpIpTcpKeepAliveInterval: EcucFloatParamDef

TcpIpTcpKeepAliveEnabled: EcucBooleanParamDef

TcpIpTcpConfigOptionFilterId: EcucIntegerParamDef

TcpIpTcpConfigOptionFilterEntry: EcucIntegerParamDef

defaultValue = false

237 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpTcpNagleEnabled: EcucBooleanParamDef

TcpIpTcpCongestionAvoidanceEnabled: EcucBooleanParamDef

> TcpIpTcpFastRecoveryEnabled: EcucBooleanParamDef

TcpIpDelayedAckTimeout: EcucFloatParamDef

EcucFloatParamDef

TcpIpTcpMsl: EcucFloatParamDef

TcpIpTcpMaxRtx: EcucIntegerParamDef

TcpIpTcpKeepAliveProbesMax: EcucIntegerParamDef

TcpIpTcpReceiveWindowMax: EcucIntegerParamDef

TcpIpTcpKeepAliveTime: EcucFloatParamDef

TcpIpTcpConfigOptionFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = INF

min = 0 max = 0.5 defaultValue = 0.5

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

+parameter

+parameter

+parameter

+subContainer

+parameter

min = 0 max = 65535

min = 0 max = INF defaultValue = 7200

TcpIpTcpSynReceivedTimeout: max = 255

+parameter

+parameter

+parameter

+parameter

TcpIpTcpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

238 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Enables (TRUE) or disables (FALSE) support of TCP congestion avoidance

algorithm according to IETF RFC 5681.

<span id="page-237-0"></span>**10.2.44 TcpIpTcpConfig**

**Name** TcpIpTcpConfig

**Container** TcpIpConfig

**Configuration Parameters**

**Multiplicity** 1

**Range** ]0 .. 0.5]

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00061]

**Type** EcucBooleanParamDef

**Parent Container** TcpIpTcpConfig

**Multiplicity** 1

**Default value** --

**Parameter Name** TcpIpTcpCongestionAvoidanceEnabled

**Default value** 0.5

**Post-Build Variant Value** true

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Container** 

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00025]

**SWS Item** [ECUC\_TcpIp\_00318]

**Parent Container** TcpIpTcpConfig

**Type** EcucFloatParamDef

**Parameter Name** TcpIpDelayedAckTimeout

Protocol) sub-module.

**Description** Specifies the configuration parameters of the TCP (Transmission Control

**Description** The maximal time an acknowledgment is delayed for transmission in

seconds.For further details, see also IETF RfC 1122 section 4.2.3.2.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Enables (TRUE) or disables (FALSE) support of TCP Fast Recovery

**Link time** --

**Post-build time** --

according to IETF RFC 5681.

239 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Pre-compile time** X All Variants

**Description** Enables (TRUE) or disables (FALSE) support of TCP Fast Retransmission

according to IETF RFC 5681.

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00063]

**Type** EcucBooleanParamDef

**Parent Container** TcpIpTcpConfig

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00062]

**Type** EcucBooleanParamDef

**Parent Container** TcpIpTcpConfig

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter Name** TcpIpTcpFastRetransmitEnabled

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter Name** TcpIpTcpFastRecoveryEnabled

240 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Post-build time** --

connection termination request from the remote TCP.

Timeout in [s] to receive a FIN from the remote node (after this node has initiated connection termination), i.e. maximum time waiting in FINWAIT-2 for a

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Enables (TRUE) or disables (FALSE) TCP Keep Alive Probes according to

IETF RFC 1122 chapter 4.2.3.6

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parent Container** TcpIpTcpConfig

**Type** EcucFloatParamDef

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00082]

**Type** EcucBooleanParamDef

**Parent Container** TcpIpTcpConfig

**Parameter Name** TcpIpTcpKeepAliveEnabled

**Range** [0 .. INF]

**SWS Item** [ECUC\_TcpIp\_00066]

**Parameter Name** TcpIpTcpFinWait2Timeout

241 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

dependency: TcpIpTcpKeepAliveEnabled

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item** [ECUC\_TcpIp\_00070]

**Parent Container** TcpIpTcpConfig

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value** true

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00087]

**Post-Build Variant Value** true

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** TcpIpTcpConfig

**SWS Item** [ECUC\_TcpIp\_00071]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpTcpKeepAliveProbesMax

**Parameter Name** TcpIpTcpKeepAliveInterval

**Description** Specifies the interval in [s] between subsequent keepalive probes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

dependency: TcpIpTcpKeepAliveEnabled

**Description** Maximum number of times that a TCP Keep Alive is retransmitted before

the connection is closed.

**Post-build time** X VARIANT-POST-BUILD

Specifies the time in [s] between the last data packet sent (simple ACKs are not considered data) and the first keepalive probe. Note: Setting this configuration parameter to a value smaller or equal to the value of TcpIpMainFunctionPeriod results in the transmission of keep alive probes within every MainFunction cycle.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

dependency: TcpIpTcpKeepAliveEnabled

**Post-build time** X VARIANT-POST-BUILD

Timeout is configured. Note: This parameter also applies for FIN

Maximum number of times that a TCP segment is retransmitted before the TCP connection is closed. This parameter is only valid if TcpIpTcpRetransmission

242 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Multiplicity** 0..1

**Range** 0 .. 255

**Default value** --

**Variant Value** true

**Multiplicity** 1

**Range** [0 .. INF]

**Default value** 7200

**Variant Value** true

**Parent** 

**Name** TcpIpTcpKeepAliveTime

**Container** TcpIpTcpConfig

**Type** EcucFloatParamDef

scope: local

retransmissions.

**Scope /** dependency: TcpIpTcpRetransmissionTimeout

**SWS Item** [ECUC\_TcpIp\_00069]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpTcpMaxRtx

**Parent Container** TcpIpTcpConfig

Maximum segment lifetime in [s]. (Note: TIME-WAIT = 2 x TcpIpTcpMsl - to ensure that the remote node received the acknowledgment to its connection

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Enables (TRUE) or disables (FALSE) support of Nagle's algorithm according to IETF RFC 1122 (chapter 4.2.3.4 When to Send Data). If enabled the Nagle's algorithm is activated per default for all TCP sockets, but can be deactivated via

243 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Dependency**

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value** 

**Class**

**Scope /** 

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Configuration** 

**Range** [0 .. INF]

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00059]

**Parameter Name** TcpIpTcpNagleEnabled

**Type** EcucBooleanParamDef

TcpIp\_ChangeParameter() API.

**Container** TcpIpTcpConfig

**SWS Item** [ECUC\_TcpIp\_00067]

termination request.)

**Parameter Name** TcpIpTcpMsl

**Parent Container** TcpIpTcpConfig

**Type** EcucFloatParamDef

244 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope /** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTcpRetransmissionTimeout

**SWS Item** [ECUC\_TcpIp\_00068]

**Parent Container** TcpIpTcpConfig

**Type** EcucFloatParamDef

**Range** [0.001 .. INF]

**Dependency** scope: local

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 0..1

**Default value** --

**Variant Value** true

**SWS Item** [ECUC\_TcpIp\_00073]

**Type** EcucIntegerParamDef

**Parent Container** TcpIpTcpConfig

**Parameter Name** TcpIpTcpReceiveWindowMax

**Description** Default value of maximum receive window in bytes.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

Timeout in [s] before an unacknowledged TCP segment is sent again. If the timeout is disabled or set to INF, no TCP segments shall be retransmitted. Value can be overwritten by TcpIp\_ChangeParameter() API for a particular connection.

**Post-build time** X VARIANT-POST-BUILD

245 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_TcpIp\_00060]

**Type** EcucBooleanParamDef

**Parent Container** TcpIpTcpConfig

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00064]

**Name** TcpIpTcpSynMaxRtx

**Type** EcucIntegerParamDef

**Container** TcpIpTcpConfig

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parameter** 

**Description**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Dependency** scope: local

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Range** 0 .. 255

**Parent** 

**Parameter Name** TcpIpTcpSlowStartEnabled

**Description** Enables (TRUE) or disables (FALSE) support of TCP slow start algorithm

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Maximum number of times that a TCP SYN is retransmitted. Note: SYN will be retried after TcpIpTcpRetransmissionTimeout. The connection will be dropped if no matching connection request has been received after the last TCP SYN has

been sent and TcpIpTcpRetransmissionTimeout has been expired.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

according to IETF RFC 5681.

Timeout in [s] to complete a remotely initiated TCP connection establishment, i.e. maximum time waiting in SYN-RECEIVED for a confirming connection request acknowledgment after having both received and sent a connection

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** Default Time-to-live value of outgoing TCP packets.

**Post-build time** X VARIANT-POST-BUILD

246 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item** [ECUC\_TcpIp\_00065]

**Parent Container** TcpIpTcpConfig

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00072]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpTcpTtl

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Range** 1 .. 255

**Parent Container** TcpIpTcpConfig

**Range** [0 .. INF]

**Parameter Name** TcpIpTcpSynReceivedTimeout

request.

**Type** EcucFloatParamDef

This container describes the white list for the filtering of TCP options, i.e. segments containing TCP options not listed here shall

<span id="page-246-1"></span>segments containing TCP options not listed here shall be silently dropped.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

247 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Included Containers**

TcpIpTcpConfig-OptionFilter 0..\*

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Multiplicity** true

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

<span id="page-246-0"></span>**10.2.45 TcpIpTcpConfigOptionFilter**

**Container Name** TcpIpTcpConfigOptionFilter

**SWS Item** [ECUC\_TcpIp\_00204]

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** 0 .. 255

**Parameter Name** TcpIpTcpConfigOptionFilterEntry

**Description** TCP option kind allowed by this filter.

**Parent Container** TcpIpTcpConfigOptionFilter

**SWS Item** [ECUC\_TcpIp\_00202]

**Parent Container** TcpIpTcpConfig

be silently dropped.

**Description** This container describes the white list for the filtering of TCP options, i.e.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

248 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the configuration parameters of the UDP (User Datagram Protocol)

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**No Included Containers**

TcpIpUdpConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-247-0"></span>**10.2.46 TcpIpUdpConfig**

**Container Name** TcpIpUdpConfig

**Container** TcpIpConfig

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00026]

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00203]

**Parameter Name** TcpIpTcpConfigOptionFilterId

**Parent Container** TcpIpTcpConfigOptionFilter

**Description** Identification of the TCP option filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

min = 1 max = 255

+parameter

**Post-build time** X VARIANT-POST-BUILD

TcpIpUdpTtl: EcucIntegerParamDef

249 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

sub-module

**Parameter Name** TcpIpUdpTtl

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Range** 1 .. 255

**Parent Container** TcpIpUdpConfig

**SWS Item** [ECUC\_TcpIp\_00075]

**Type** EcucIntegerParamDef

**Description** Default Time-to-live value of outgoing UDP packets.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Configuration Parameters**

250 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Defines the max. number of TLS connections that can be opened at the

**Description** Specifies the configuration parameters of the TLS (Transport Layer Security) sub

TcpIpTlsCsmRandomGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpTlsConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuites: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+parameter

+reference

TcpIpTlsMaxConnections: EcucIntegerParamDef min = 1 max = 65535

TcpIpConfig: EcucParamConfContainerDef

TcpIpTlsConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-249-0"></span>**10.2.47 TcpIpTlsConfig**

**Container Name** TcpIpTlsConfig

**Container** TcpIpConfig

**Configuration Parameters**

**Multiplicity** 1

**Parent** 

**SWS Item** [ECUC\_TcpIp\_00219]

module.

**SWS Item** [ECUC\_TcpIp\_00220]

**Parent Container** TcpIpTlsConfig

**Parameter Name** TcpIpTlsMaxConnections

same time.

+subContainer

AUTOSAR CP R22-11

CsmJobId: EcucIntegerParamDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from Csm)*

min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

+parameter

+destination

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This container provides the information about supported ciphersuites

This optional container is used to collect all TlsConnections that belong to a TlsConnectionGroup. The intention of a TLS connection group is to share resources among TLS connections collected in a group, because only one connection of a group can be used at a

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

251 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Type** EcucIntegerParamDef

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

0..\*

**Value Configuration Class**

**Included Containers**

Ciphersuites <sup>1</sup>

**Container** 

TcpIpTls-

TcpIpTls-

TcpIpTls-Connection-Group

**SWS Item** [ECUC\_TcpIp\_00221]

**Parent Container** TcpIpTlsConfig

**Parameter Name** TcpIpTlsCsmRandomGenerateJobRef

**Type** Symbolic name reference to CsmJob

used by TLS.

time.

Connection 1..\* This container defines the properties of a TLS connection

**Description** Reference to a CSM job to generate a random value.

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

252 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

This optional container is used to collect all TlsConnections that belong to a Tls ConnectionGroup. The intention of a TLS connection group is to share resources among TLS connections collected in a group, because only one connection of a

<span id="page-251-0"></span>**10.2.48 TcpIpTlsConnectionGroup**

group can be used at a time.

**SWS Item** [ECUC\_TcpIp\_00224]

**Container** TcpIpTlsConfig

**Configuration Parameters**

**No Included Containers**

**Name** TcpIpTlsConnectionGroup

**Container** 

**Description**

**Parent** 

TcpIpStaticIpAddressConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TLS\_CLIENT: EcucEnumerationLiteralDef

TLS\_SERVER: EcucEnumerationLiteralDef

+literal

+destination

+literal

253 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpTlsConnectionId: EcucIntegerParamDef

symbolicNameValue = true

TcpIpTlsConnectionType: EcucEnumerationParamDef

TcpIpTlsMaxFragmentLength: EcucIntegerParamDef

TcpIpTlsPortAssignment: EcucIntegerParamDef

TcpIpTlsIpAddressAssignment: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false TcpIpTlsConnectionGetTimeFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsConnectionGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpTlsConnectionCiphersuiteWorkerRef: EcucReferenceDef

+reference +destination

TcpIpTlsCertificateIdentityRef: EcucReferenceDef

TcpIpTlsConnectionPskIdentityRef: EcucReferenceDef

TcpIpTlsUseClientAuthenticationRequest: EcucBooleanParamDef

TcpIpTlsUseSecurityExtensionRecordSizeLimit: EcucBooleanParamDef

min = 1 max = 16384

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+reference

min = 0 max = 65535

+parameter

+parameter

+parameter

TcpIpTlsConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

254 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Identifier of the connection. The set of configured identifiers shall be

<span id="page-253-0"></span>**10.2.49 TcpIpTlsConnection**

**SWS Item** [ECUC\_TcpIp\_00223]

**Container Name** TcpIpTlsConnection

**SWS Item** [ECUC\_TcpIp\_00232]

**Parent Container** TcpIpTlsConnection

**Type** EcucFunctionNameDef

**Parameter Name** TcpIpTlsConnectionGetTimeFunc

**Description** This container defines the properties of a TLS connection

**Description** Defines the function name for the Up\_TlsGetCurrentTimeStamp() callback.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This definition is needed if a connection specific time shall be provided with the client hello message. If not present, the time will be set to

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

0.

**SWS Item** [ECUC\_TcpIp\_00225]

**Parameter Name** TcpIpTlsConnectionId

**Parent Container** TcpIpTlsConnection

**Parent Container** TcpIpTlsConfig

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 

**Class**

255 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the max length in bytes of a TLS fragment that is sent as a

consecutive and gapless.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Specifies if the TLS connection is a server or a client.

**Pre-compile time** X All Variants

TLS\_CLIENT --

TLS\_SERVER --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00227]

**Parent Container** TcpIpTlsConnection

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpTlsMaxFragmentLength

block.

**Value Configuration Class**

**Multiplicity** 1

**SWS Item** [ECUC\_TcpIp\_00226]

**Parent Container** TcpIpTlsConnection

**Parameter Name** TcpIpTlsConnectionType

**Type** EcucEnumerationParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Specifies the port address that is used for TLS communication.

256 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Defines if client authentication shall be applied for this TLS connection.

**Range** 1 .. 16384

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00230]

**Parent Container** TcpIpTlsConnection

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTlsUseClientAuthenticationRequest

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..1

**Range** 1 .. 65535

**SWS Item** [ECUC\_TcpIp\_00285]

**Parent Container** TcpIpTlsConnection

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpTlsPortAssignment

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

257 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** References the container that contains the certificate and identity

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope / Dependency** dependency: Informs the TLS\_SERVER that a client authentication shall be requested. Can be omitted on TLS\_CLIENT side.

**Description** Defines if the security extension for max\_fragment\_length shall be supported

**Pre-compile time** X All Variants

as defined in IETF RFC 8449, chapter 4.1.

**Link time** --

**Post-build time** --

**Default value** false

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**SWS Item** [ECUC\_TcpIp\_00235]

**Parent Container** TcpIpTlsConnection

**Parameter Name** TcpIpTlsCertificateIdentityRef

information.

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00231]

**Parent Container** TcpIpTlsConnection

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTlsUseSecurityExtensionRecordSizeLimit

**Multiplicity** 

**Class**

258 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Type** Reference to TcpIpTlsCertificateIdentity

scope: local

**Parameter Name** TcpIpTlsConnectionCiphersuiteWorkerRef

**Type** Reference to TcpIpTlsCiphersuiteWorker

the application data.

**SWS Item** [ECUC\_TcpIp\_00234]

**Parent Container** TcpIpTlsConnection

**Multiplicity** 1..\*

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00233]

**Parameter Name** TcpIpTlsConnectionGroupRef

**Post-Build Variant** 

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: There shall be only one TlsCertificateIdentity reference if

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

server name identification is not used.

**Description** References the container that contains the jobs and keys to process

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 

**Class**

**Multiplicity** false

**Value** false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

259 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: A reference to PskIdentity container is only useful if at least one CiphersuiteDefinition is referenced offering a PSK ciphersuite. Multiplicity might

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parent Container** TcpIpTlsConnection

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** TcpIpTlsConnectionPskIdentityRef

**Type** Reference to TcpIpTlsPskIdentity

scope: local

false

**SWS Item** [ECUC\_TcpIp\_00236]

**Parent Container** TcpIpTlsConnection

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..\*

**Variant Value** false

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Description** Assigns the TLS connection to a connection group.

**Description** References the container that contains information about pre-shared keys.

**Type** Reference to TcpIpTlsConnectionGroup

be reduced to 1 to provide a unique PSK identification depending on the TLS

Contains additional information about the endpoint IP address information. If this reference is present, the IP address of the connecting socket shall also be checked if a TLS connection shall be assigned automatically to a socket.

protocol version and/or ifit is used for the TLS server or client.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: If this item is not present but TcpIpTlsPortAssignment is defined, then IP address information is not relevant for the TLS connection assignment. If TcpIpTlsPortAssignment is not defined this item has no affect and shall not

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00229]

**Parent Container** TcpIpTlsConnection

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**No Included Containers**

**Multiplicity** 0..1

**Variant Value** false

**Parameter Name** TcpIpTlsIpAddressAssignment

false

scope: local

be defined, too.

**Type** Reference to TcpIpStaticIpAddressConfig

260 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsHandshake: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

TcpIpTlsCertificateIdentity: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsPskIdentity: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

261 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** This container provides the information about supported ciphersuites used by

TcpIpTlsCiphersuites: EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-260-0"></span>**10.2.50 TcpIpTlsCiphersuites**

**SWS Item** [ECUC\_TcpIp\_00222]

**Container Name** TcpIpTlsCiphersuites

TLS.

**Container** TcpIpTlsConfig

**Configuration Parameters**

**Parent** 

1..\* This container provides information about the certificates used for

1..\* This container provides the static information of a ciphersuite used by

1..\* This container provides the jobs and keys necessary for TLS data

This container provides information that is needed to process a handshake. It contains the appropriate references to jobs and keys of

This container provides information about static definition of preshared keys. It is used during the handshake to negotiate pre-shared keys between a client and a server. Note: The callbacks for preshared keys are an alternative to the static definition. The callbacks allow to define the associated keys at runtime if pre-shared keys are used but no static definition is available. The container definition is

the CSM to perform the key exchange cryptographic for the

262 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Included Containers**

**Name Multiplicity Scope / Dependency**

ciphersuites.

transmission and reception.

used for static configuration.

ciphersuite and involved certificates.

TLS.

**Container** 

TcpIpTls-Certificate-Identity

TcpIpTls-Ciphersuite-Definition

TcpIpTls-Ciphersuite-Worker

TcpIpTls-

TcpIpTlsPsk-Identity 0..\*

Handshake 1..\*

263 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** This container provides the static information of a ciphersuite used by TLS.

TcpIpTlsCiphersuiteId: EcucIntegerParamDef

TcpIpTlsCiphersuitePriority: EcucIntegerParamDef

TcpIpTlsCiphersuiteName: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsUsePresharedKeys: EcucBooleanParamDef defaultValue = false

defaultValue = false

TcpIpTlsUseAEADCipher: EcucBooleanParamDef defaultValue = false

TcpIpTlsVersion: EcucEnumerationParamDef

TcpIpTlsUseSecurityExtensionForceEncryptThenMac: EcucBooleanParamDef

min = 0 max = 65535

min = 1 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-262-0"></span>**10.2.51 TcpIpTlsCiphersuiteDefinition**

**Container Name** TcpIpTlsCiphersuiteDefinition

**SWS Item** [ECUC\_TcpIp\_00237]

**Parent Container** TcpIpTlsCiphersuites

**SWS Item** [ECUC\_TcpIp\_00242]

**Parameter Name** TcpIpTlsCiphersuiteId

**Parent Container** TcpIpTlsCiphersuiteDefinition

**Configuration Parameters**

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R22-11

TLS\_VERSION\_V12: EcucEnumerationLiteralDef

TLS\_VERSION\_V13: EcucEnumerationLiteralDef

+literal

+literal

264 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** ID that represents the ciphersuite according to IETF, e.g. RFC4492, Sect. 6, RFC8446, Appendix B.4 or RFC5246, Appendix A.5.

**Pre-compile time** X All Variants

Provides a verbal name for the ciphersuite. The name should be the one defined in the respective RFC, e.g. TLS\_ECDHE\_ECDSA\_WITH\_AES\_128\_CBC\_

SHA256 (TLS 1.2) or TLS\_AES\_128\_GCM\_SHA256 (TLS 1.3)

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value** 

**Class**

**Scope /** 

**Description**

**Regular** 

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00243]

**Parameter Name** TcpIpTlsCiphersuitePriority

**Configuration** 

**Range** 0 .. 65535

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00244]

**Type** EcucStringParamDef

**Parameter Name** TcpIpTlsCiphersuiteName

**Parent Container** TcpIpTlsCiphersuiteDefinition

**Type** EcucIntegerParamDef

265 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Defines if this ciphersuite uses pre-shared keys. If so, additional configuration or callbacks will be used for pre-shared key negotiation.

**Parent Container** TcpIpTlsCiphersuiteDefinition

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00245]

**Type** EcucBooleanParamDef

**Parameter Name** TcpIpTlsUsePresharedKeys

**Parent Container** TcpIpTlsCiphersuiteDefinition

**Value Configuration Class**

**Multiplicity** 1

**SWS Item** [ECUC\_TcpIp\_00247]

**Parameter Name** TcpIpTlsUseAEADCipher

**Type** EcucBooleanParamDef

**Parent Container** TcpIpTlsCiphersuiteDefinition

priority.

**Description** Defines the priority of the cipher. The higher the number the lower the

**Link time** --

**Post-build time** --

**Description** Specifies if the ciphersuite supports AEAD for data en-/decryption.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

266 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TLS\_VERSION\_V12 --

TLS\_VERSION\_V13 --

**Description** Declares the TLS version that this ciphersuite shall be used for.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Defines if the security extension according to IETF RFC 7366 shall be

**Link time** --

**Post-build time** --

supported. This is useful for ciphersuites using CBC mode.

**Pre-compile time** X All Variants

**Parameter Name** TcpIpTlsUseSecurityExtensionForceEncryptThenMac

**Default value** false

**Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Value** false

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item** [ECUC\_TcpIp\_00248]

**Parent Container** TcpIpTlsCiphersuiteDefinition

**Type** EcucEnumerationParamDef

**Parameter Name** TcpIpTlsVersion

**Post-Build Variant** 

**Value** 

**Class**

**Scope /** 

**Range**

**Configuration** 

**SWS Item** [ECUC\_TcpIp\_00246]

**Type** EcucBooleanParamDef

**Parent Container** TcpIpTlsCiphersuiteDefinition

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Pre-compile time** X All Variants

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpTlsCiphersuiteDefinition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from Csm)*

TcpIpTlsCipherAEADCipherKeyLength: EcucIntegerParamDef

> min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

**Link time** --

**Post-build time** --

267 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

+parameter

**Value Configuration Class**

**No Included Containers**

TcpIpTlsCiphersuiteWorker: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Scope / Dependency** scope: local

TcpIpTlsConnectionHandshakeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference +destination

TcpIpTlsCiphersuiteDefinitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpTlsCipherCsmEncryptJobRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmDecryptJobRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmMacGenerateJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmEncryptKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmMacVerifyJobRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmDecryptKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmMacGenerateKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherCsmMacVerifyKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

TcpIpTlsCipherEncryptKeyLength: EcucIntegerParamDef

> TcpIpTlsCipherMacKeyLength: EcucIntegerParamDef

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+parameter

+parameter

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R22-11

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

+parameter

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 *(from Csm)*

+parameter

268 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This value shall only be set if the cipher uses AEAD. If such a worker is selected, then Csm\_AEADEncrypt() and Csm\_AEADDecrypt() shall be used and AEAD shall be supported. Required to be set when TcpIpTlsCipher

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Definition/TcpIpTlsAEADCipher is set to TRUE.

**Description** This container provides the jobs and keys necessary for TLS data transmission

**Description** Defines the key length for en- / decryption with authentication data (AEAD).

<span id="page-267-0"></span>**10.2.52 TcpIpTlsCiphersuiteWorker**

**SWS Item** [ECUC\_TcpIp\_00238]

**Container** TcpIpTlsCiphersuites

**SWS Item** [ECUC\_TcpIp\_00254]

**Type** EcucIntegerParamDef

false

scope: local

**Parent Container** TcpIpTlsCiphersuiteWorker

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** --

**Variant Value** false

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Range** 1 .. 65535

**Name** TcpIpTlsCiphersuiteWorker

and reception.

**Parameter Name** TcpIpTlsCipherAEADCipherKeyLength

**Container** 

**Parent** 

269 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00253]

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** TcpIpTlsCiphersuiteWorker

**Parameter Name** TcpIpTlsCipherCsmDecryptJobRef

**SWS Item** [ECUC\_TcpIp\_00255]

**Parameter Name** TcpIpTlsCipherEncryptKeyLength

**Description** Defines the key length used for en- or decryption. The key length is valid for

**Pre-compile time** X All Variants

(symmetric) encryption and decryption.

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_TcpIp\_00257]

**Type** EcucIntegerParamDef

**Parameter Name** TcpIpTlsCipherMacKeyLength

**Description** Specifies the length of the MAC key

**Parent Container** TcpIpTlsCiphersuiteWorker

**Parent Container** TcpIpTlsCiphersuiteWorker

270 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Reference to a CSM job to perform the data decryption operation

**Link time** --

**Post-build time** --

**Description** Reference to a CSM key associated to the CSM job that performs the data

**Link time** --

**Post-build time** --

**Description** Reference to a CSM job to perform the data encryption operation

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to CsmJob

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00256]

**Parent Container** TcpIpTlsCiphersuiteWorker

**Parameter Name** TcpIpTlsCipherCsmDecryptKeyRef

**Type** Symbolic name reference to CsmKey

decryption operation

**Value Configuration Class**

**Multiplicity** 0..1

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00251]

**Parent Container** TcpIpTlsCiphersuiteWorker

**Parameter Name** TcpIpTlsCipherCsmEncryptJobRef

**Type** Symbolic name reference to CsmJob

**Post-Build Variant** 

**Value Configuration** 

**Class**

271 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Reference to a CSM key associated to the CSM job that performs the

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00259]

**Parent Container** TcpIpTlsCiphersuiteWorker

**Value Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00258]

**Parent Container** TcpIpTlsCiphersuiteWorker

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00252]

**Parent Container** TcpIpTlsCiphersuiteWorker

**Parameter Name** TcpIpTlsCipherCsmEncryptKeyRef

**Type** Symbolic name reference to CsmKey

encryption operation

**Parameter Name** TcpIpTlsCipherCsmMacGenerateJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** TcpIpTlsCipherCsmMacGenerateKeyRef

MAC generate operation

**Description** Reference to a CSM key associated to the CSM job that performs the data

**Link time** --

**Post-build time** --

**Description** Reference to a CSM job to perform the MAC generate operation

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

272 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Reference to a CSM key associated to the CSM job that performs the

**Multiplicity** 1

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00261]

**Parent Container** TcpIpTlsCiphersuiteWorker

**Parameter Name** TcpIpTlsCipherCsmMacVerifyKeyRef

**Type** Symbolic name reference to CsmKey

MAC verify operation

**Value Configuration Class**

**Multiplicity** 1

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00260]

**Parent Container** TcpIpTlsCiphersuiteWorker

**Parameter Name** TcpIpTlsCipherCsmMacVerifyJobRef

**Type** Symbolic name reference to CsmJob

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Type** Symbolic name reference to CsmKey

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a CSM job to perform the MAC verify operation

273 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** TcpIpTlsCiphersuiteWorker

**Parameter Name** TcpIpTlsConnectionHandshakeRef

**Type** Reference to TcpIpTlsHandshake

**SWS Item** [ECUC\_TcpIp\_00249]

**Value Configuration Class**

**Description**

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00250]

**Parameter Name** TcpIpTlsCiphersuiteDefinitionRef

**Description** Reference to a a ciphersuite definition container

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

References the container that contains the jobs and keys for handshake operation. Referencing multiple handshake containers allow to share them between workers and to choose the next unused during the handshake.

**Type** Reference to TcpIpTlsCiphersuiteDefinition

**Parent Container** TcpIpTlsCiphersuiteWorker

274 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**No Included Containers**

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

275 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

+literal

+literal

+literal

+literal

TLS\_PRF\_CSM\_NO\_SUPPORT: EcucEnumerationLiteralDef

TLS\_PRF\_CSM\_INOUT\_REDIRECT\_SUPPORT: EcucEnumerationLiteralDef TLS\_PRF\_CSM\_FULL\_SUPPORT: EcucEnumerationLiteralDef

> TLS\_PRF\_NO\_SUPPORT: EcucEnumerationLiteralDef

TcpIpTlsHandshake: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

276 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

This container provides information that is needed to process a handshake. It contains the appropriate references to jobs and keys of the CSM to perform the key

TLS\_PRF\_CSM\_FULL\_SUPPORT --

SUPPORT --

TLS\_PRF\_CSM\_NO\_SUPPORT --

TLS\_PRF\_NO\_SUPPORT --

**Pre-compile time** X

**Link time** --

**Post-build time** --

**Pre-compile time** X

**Link time** --

**Post-build time** --

TLS\_PRF\_CSM\_INOUT\_REDIRECT\_

exchange cryptographic for the ciphersuite and involved certificates.

**Description** Specifies how the CSM job supports the PRF operation.

<span id="page-275-0"></span>**10.2.53 TcpIpTlsHandshake**

**SWS Item** [ECUC\_TcpIp\_00239]

**Name** TcpIpTlsHandshake

**Container** TcpIpTlsCiphersuites

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00264]

**Parent Container** TcpIpTlsHandshake

**Parameter Name** TcpIpTlsCsmPRFSupportType

**Type** EcucEnumerationParamDef

**Configuration Parameters**

**Container** 

**Description**

**Parent** 

**Range**

**Class**

AUTOSAR CP R22-11

All Variants

All Variants

277 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00265]

**Parent Container** TcpIpTlsHandshake

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00267]

**Parent Container** TcpIpTlsHandshake

**Parameter Name** TcpIpTlsCsmKeyExchangeCalcPubValJobRef

operation

**Type** Symbolic name reference to CsmJob

**Value Configuration** 

**Class**

**Parameter Name** TcpIpTlsCsmHashVerifyJobRef

handshake.

**Type** Symbolic name reference to CsmJob

**Description** Reference to a CSM job to perform the hash operation for the whole

**Link time** --

**Post-build time** --

**Description** Reference to a CSM job to perform the DH Key Exchange algorithm

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

278 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_TcpIp\_00269]

**Parent Container** TcpIpTlsHandshake

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant** 

**Class**

**Parameter Name** TcpIpTlsCsmKeyExchangeCalcSecretJobRef

operation

**Type** Symbolic name reference to CsmJob

scope: local

**Parameter Name** TcpIpTlsCsmKeyExchangeDecryptJobRef

**Type** Symbolic name reference to CsmJob

**SWS Item** [ECUC\_TcpIp\_00276]

**Parent Container** TcpIpTlsHandshake

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Post-Build Variant** 

**Class**

exchange calculation.

exchange operation.

**Description** Reference to a CSM job to perform the Key Exchange algorithm

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only required if asynchronous job is used for key

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a CSM job to perform data decryption, e.g. with RSA key

279 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Reference to a CSM key to perform data decryption, e.g. with RSA,

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a CSM job to perform data encryption, e.g. with RSA key

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

used for exchange operation.

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00277]

**Parent Container** TcpIpTlsHandshake

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00274]

**Parent Container** TcpIpTlsHandshake

**Parameter Name** TcpIpTlsCsmKeyExchangeEncryptJobRef

**Type** Symbolic name reference to CsmJob

exchange operation.

**Multiplicity Configuration** 

**Value Configuration** 

**Post-Build Variant** 

**Class**

**Class**

**Parameter Name** TcpIpTlsCsmKeyExchangeDecryptKeyRef

**Type** Symbolic name reference to CsmKey

280 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Reference to a CSM key used for Diffie Hellman (DH) key exchange

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a CSM key to perform data encryption, e.g. with RSA,

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

used for exchange operation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00275]

**Parent Container** TcpIpTlsHandshake

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**SWS Item** [ECUC\_TcpIp\_00268]

**Parent Container** TcpIpTlsHandshake

**Parameter Name** TcpIpTlsCsmKeyExchangeKeyRef

operation.

**Type** Symbolic name reference to CsmKey

**Multiplicity Configuration** 

**Value Configuration** 

**Post-Build Variant** 

**Class**

**Class**

**Parameter Name** TcpIpTlsCsmKeyExchangeEncryptKeyRef

**Type** Symbolic name reference to CsmKey

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureGenerateJobRef

operation

**Type** Symbolic name reference to CsmJob

**Description** Reference to a CSM job to perform signature generation for DH

281 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Reference to a CSM key to perform signature generation for DH

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureGenerateKeyRef

operation

**Type** Symbolic name reference to CsmKey

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item** [ECUC\_TcpIp\_00271]

**Parent Container** TcpIpTlsHandshake

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**Value Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00270]

**Parent Container** TcpIpTlsHandshake

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

282 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Reference to a CSM key to perform signature verification for DH

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureVerifyKeyRef

operation

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00273]

**Parent Container** TcpIpTlsHandshake

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**Value Configuration Class**

**SWS Item** [ECUC\_TcpIp\_00272]

**Parent Container** TcpIpTlsHandshake

**Parameter Name** TcpIpTlsCsmKeyExchangeSignatureVerifyJobRef

operation

**Type** Symbolic name reference to CsmJob

**Description** Reference to a CSM job to perform signature verification for DH

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This is the reference to the master key that is calculated during the

283 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00262]

**Parameter Name** TcpIpTlsCsmPrfMacJobRef

**Multiplicity Configuration** 

**Value Configuration Class**

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_TcpIp\_00266]

**Parent Container** TcpIpTlsHandshake

**Parameter Name** TcpIpTlsCsmMasterSecretKeyRef

session.

**Type** Symbolic name reference to CsmKey

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**Value Configuration Class**

**Type** Symbolic name reference to CsmKey

284 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Parent Container** TcpIpTlsHandshake

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00263]

**Parent Container** TcpIpTlsHandshake

**Parameter Name** TcpIpTlsCsmPrfMacKeyRef

**Value Configuration Class**

**Multiplicity** 1

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**Description** Reference to a CSM job to perform the PRF hash operation

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Reference to a CSM key associated to the CSM job that performs the

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

PRF hash operation

**Type** Symbolic name reference to CsmKey

+destination

+destination

285 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Pre-compile time** X All Variants

TcpIpTlsServerNameIdentification: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** This container provides information about the certificates used for ciphersuites.

check for the name to identify the server certificate.

Defines a server identification name. If present, the name will be added as an extension with the "TLS client hello" handshake message. The TLS server will

TcpIpTlsCipherKeyMLocalCertificate: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpTlsCipherKeyMRemoteCertificate: EcucReferenceDef requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-284-0"></span>**10.2.54 TcpIpTlsCertificateIdentity**

**SWS Item** [ECUC\_TcpIp\_00240]

**Parent Container** TcpIpTlsCiphersuites

**SWS Item** [ECUC\_TcpIp\_00278]

**Type** EcucStringParamDef

**Parent Container** TcpIpTlsCertificateIdentity

**Parameter Name** TcpIpTlsServerNameIdentification

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Description**

**Regular** 

**Container Name** TcpIpTlsCertificateIdentity

+reference

+reference

TcpIpTlsCertificateIdentity: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R22-11

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

*(from KeyM)*

286 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Reference to KeyM certificate container to reference the remote certificate.

**Configuration** 

**Configuration** 

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a KeyM certificate used to address the local certificate.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

a bidirectional authentication.

scope: local

**Parameter Name** TcpIpTlsCipherKeyMLocalCertificate

scope: local

**Parameter Name** TcpIpTlsCipherKeyMRemoteCertificate

**Type** Symbolic name reference to KeyMCertificate

**SWS Item** [ECUC\_TcpIp\_00287]

**Multiplicity** 0..1

**Parent Container** TcpIpTlsCertificateIdentity

**Type** Symbolic name reference to KeyMCertificate

**SWS Item** [ECUC\_TcpIp\_00286]

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Parent Container** TcpIpTlsCertificateIdentity

**Pre-compile time** X All Variants

dependency: Only needed if server name authentication is used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Required if TcpIpTlsConnectionType is TLS\_SERVER. Also required if TcpIpTlsConnectionType is TLS\_CLIENT and the server requests

**Class**

**Value** 

**Class**

**Scope / Dependency**

287 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This optional parameter is needed by the TLS\_CLIENT and is used to verify the certificate provided by the TLS\_SERVER. It is also required

+destination

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 *(from Csm)*

+parameter

*(from Csm)*

by the TLS\_SERVER if bidirectional authentication will be requested.

upperMultiplicity = 1 CsmKey:

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Otherwise, this parameter can be omitted.

TcpIpTlsPresharedKeyIdentityHint: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpTlsPresharedKeyIdentity: EcucStringParamDef lowerMultiplicity = 0

> lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+parameter

+parameter

+parameter

+parameter

<span id="page-286-0"></span>**10.2.55 TcpIpTlsPskIdentity**

**SWS Item** [ECUC\_TcpIp\_00241]

**Container** TcpIpTlsPskIdentity

+parameter

TcpIpTlsPskGetClientKeyIdentityFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpTlsPskGetServerKeyIdentityFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 TcpIpTlsPskGetKeyIdentityHintFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpTlsPresharedKeyCsmKeyRef: EcucReferenceDef

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**No Included Containers**

TcpIpTlsPskIdentity: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Variant Value** false

false

scope: local

This container provides information about static definition of pre-shared keys. It is used during the handshake to negotiate pre-shared keys between a client and a server. Note: The callbacks for pre-shared keys are an alternative to the static definition. The callbacks allow to define the associated keys at runtime if pre-shared keys are used but no static definition is available. The container definition is used for

This item provides the key identification. The TLS client selects the preshared key based on the identification hint provided by the server and returns

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The callback function < Up\_TlsClientGetPskIdentity> is used if the ciphersuite defines pre-shared key but this parameter is not present.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**Parameter Name** TcpIpTlsPresharedKeyIdentityHint

**SWS Item** [ECUC\_TcpIp\_00279]

the key identification name back to the server.

288 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Name**

**Parent** 

**Description**

**Description**

**Regular** 

**Container** TcpIpTlsCiphersuites

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

static configuration.

**Parameter Name** TcpIpTlsPresharedKeyIdentity

**SWS Item** [ECUC\_TcpIp\_00284]

**Parent Container** TcpIpTlsPskIdentity

**Type** EcucStringParamDef

Provides the identity hint for a pre-shared key. This information is transmitted by the TLS Server to provide its identification to the TLS client. The TLS client

uses the same information to select the pre-shared key.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The callback function <Up\_TlsServerGetPskIdentityHint> is used if the ciphersuite defines pre-shared key but this parameter is not present.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Defines the function name for the Up\_TlsClientGetPskIdentity() callback.

scope: local

**Parameter Name** TcpIpTlsPskGetClientKeyIdentityFunc

**SWS Item** [ECUC\_TcpIp\_00281]

**Parent Container** TcpIpTlsPskIdentity

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Regular** 

289 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Parent Container** TcpIpTlsPskIdentity

**Type** EcucStringParamDef

**Description**

**Regular** 

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This definition is needed if a pre-shared key ciphersuite is used and TcpIpTlsPresharedKeyIdentity configuration parameter is not present. In this case, the callback function will be used to query the key identification.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Defines the function name for the Up\_TlsServerGetPskIdentityHint() callback.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This definition is needed if a pre-shared key ciphersuite is used and TcpIpTlsPresharedKeyGetKeyIdentityHint configuration parameter is not present. In this case, the callback function will be used to query the key identity

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

hint.

scope: local

**Parameter Name** TcpIpTlsPskGetKeyIdentityHintFunc

**SWS Item** [ECUC\_TcpIp\_00283]

**Parent Container** TcpIpTlsPskIdentity

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Regular** 

290 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

291 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Pre-compile time** X All Variants

**Description** Reference to a CSM key associated to the CSM job that performs the

**SWS Item** [ECUC\_TcpIp\_00282]

**Parent Container** TcpIpTlsPskIdentity

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Regular** 

**Parameter Name** TcpIpTlsPskGetServerKeyIdentityFunc

**Description** Defines the function name for the Up\_TlsServerGetPskIdentity () callback.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This definition is needed if a pre-shared key ciphersuite is used and TcpIpTlsPresharedKeyIdentity configuration parameter is not present. In this case, the callback function will be used to query the key identification.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_TcpIp\_00280]

**Parent Container** TcpIpTlsPskIdentity

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Parameter Name** TcpIpTlsPresharedKeyCsmKeyRef

**Type** Symbolic name reference to CsmKey

PRF hash operation

292 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Configuration Class Link time** --

scope: local

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Class**

**Post-build time** --

**Link time** --

**Post-build time** --

instead if this parameter is not present.

**Pre-compile time** X All Variants

dependency: Callback <Up\_Tls[Server|Client]GetPskIdentity> is used

TcpIpRemoteDeviceNum: EcucIntegerParamDef

TcpIpIpSecSpdCalloutFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpSecCalloutHeaderFile: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpIpSecAuditEventCalloutFunction: EcucFunctionNameDef

> lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpSpdEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

**SWS Item** [ECUC\_TcpIp\_00288]

**Container Name** TcpIpIpSecConfigSet

**Description** Specifies the IPsec configuration.

**Parent Container** TcpIpConfig

**Post-Build Variant Multiplicity** false

<span id="page-292-0"></span>**10.2.56 TcpIpIpSecConfigSet**

**Configuration Parameters**

+parameter

+parameter

+parameter

+parameter

TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 1

293 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpIpSecConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

294 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_TcpIp\_00292]

**Parent Container** TcpIpIpSecConfigSet

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00291]

**Parent Container** TcpIpIpSecConfigSet

**Type** EcucStringParamDef

**Parameter Name** TcpIpIpSecCalloutHeaderFile

AuditEvent

**Multiplicity Configuration** 

**Value Configuration** 

**Post-Build Variant** 

**Class**

**Class**

**Description**

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Parameter Name** TcpIpIpSecAuditEventCalloutFunction

**Description** This parameter specifies the name of a callout function that will be called for each auditable event.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This parameter specifies the name of the header file containing the definition for the functions specified in TcpIpIpSecSpdCalloutFunction and TcpIpIpSec

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This parameter specifies the name of a callout function that shall be called for each Rx/Tx messag, after the IPsec has processed all corresponding SPD entries and has determined the policy. The callout function allows it to override

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

295 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Multiplicity** 

**Class**

**Description**

**Regular** 

**Multiplicity** 0..1

**Default value** --

**Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00289]

**Parameter Name** TcpIpRemoteDeviceNum

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00290]

**Parent Container** TcpIpIpSecConfigSet

**Type** EcucFunctionNameDef

**Parameter Name** TcpIpIpSecSpdCalloutFunction

the applied policy.

296 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Parent Container** TcpIpIpSecConfigSet

**Type** EcucIntegerParamDef

**Range** 1 .. 18446744073709551615

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Included Containers**

**Container** 

TcpIpIntegrity-Algorithm 1..\*

TcpIp-Encryption-Algorithm

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

0..\*

**Name Multiplicity Scope / Dependency**

module.

module.

TcpIpSpdEntry 1..\* Entry of the Security Policy Database (SPD).

(SA).

**Description** Amount of remote clients which will negotiate a Security Association

**Pre-compile time** X All Variants

Container for configuration of supported encryption algorithm transforms. This container is used to configure supported algorithms for ESP. The transform algorithm must be configured in the Crypto

Container for configuration of supported integrity algorithm

transforms. This container is used to configure supported algorithms for AH. The transform algorithm must be configured in the Crypto

**Link time** --

**Post-build time** --

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

+destination

+destination

297 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CCM\_8\_IIV: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_GCM\_16\_IIV: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CHACHA20\_POLY1305\_II: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES\_IV64: EcucEnumerationLiteralDef

TcpIpCsmEncryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true TcpIpCsmDecryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

TcpIpEncryptionTransformJobPair: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+reference

+reference

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_3DES: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_RC5: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_IDEA: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAST: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_BLOWFISH: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_3IDEA: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES\_IV32: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_NULL: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CBC: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CTR: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CCM\_8: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CCM\_12: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CCM\_16: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_GCM\_8: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_GCM\_12: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_GCM\_16: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_CBC: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_CTR: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_8: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_12: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_16: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CHACHA20\_POLY1305: EcucEnumerationLiteralDef

TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

TcpIpEncryptionTransformIdentifier: EcucEnumerationParamDef defaultValue = TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP R22-11

+parameter

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

Container for configuration of supported encryption algorithm transforms. This container is used to configure supported algorithms for ESP. The transform

algorithm must be configured in the Crypto module.

**Link time** --

**Post-build time** --

**Description** Encryption algorithm transform identifier. Parameter values are defined

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_3DES --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_3IDEA --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CBC --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CCM\_12 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CCM\_16 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CCM\_8 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CTR --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_GCM\_12 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_GCM\_16 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_CCM\_8\_ IIV --

as per IETF RFC 7296 3.3.2

**Pre-compile time** X All Variants

298 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-297-0"></span>**10.2.57 TcpIpEncryptionAlgorithm**

**Container Name** TcpIpEncryptionAlgorithm

**SWS Item** [ECUC\_TcpIp\_00311]

**Parent Container** TcpIpEncryptionAlgorithm

**Type** EcucEnumerationParamDef

**Parameter Name** TcpIpEncryptionTransformIdentifier

**SWS Item** [ECUC\_TcpIp\_00317]

**Parent Container** TcpIpIpSecConfigSet

**Description**

**Multiplicity Configuration** 

**Class**

**Range**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Multiplicity** 1

299 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_

GCM\_16\_IIV --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_AES\_GCM\_8 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_BLOWFISH --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_ CBC --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_ CCM\_12 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_ CCM\_16 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_ CCM\_8 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAMELLIA\_ CTR --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CHACHA20\_ POLY1305 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CHACHA20\_ POLY1305\_II --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_CAST --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES\_IV32 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES\_IV64 --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_IDEA --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_NULL --

TCPIP\_IPSEC\_TRANSFORM\_ENCR\_RC5 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** TCPIP\_IPSEC\_TRANSFORM\_ENCR\_DES

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Multiplicity** false

**Post-Build Variant Value** false

Container for storing the CSM integrity transform job references for performing authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to be configured for each Integrity

Container for storing the CSM integrity transform job references for performing authentication. Valid for ESP and AH.At least one Integrity transform job pair

needs to be configured for each Integrity Algorithm.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

The referenced Csm job is used for the execution of the CsmMacVerify primitive needed for this transform. Must be a valid decryption job of the

300 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Scope / Dependency** scope: local

1..\*

**SWS Item** [ECUC\_TcpIp\_00312]

**Parent Container** TcpIpEncryptionAlgorithm

**SWS Item** [ECUC\_TcpIp\_00314]

**Parameter Name** TcpIpCsmDecryptJobRef

**Parent Container** TcpIpEncryptionTransformJobPair

parent type.

**Type** Symbolic name reference to CsmJob

**Container Name Multiplicity Scope / Dependency**

<span id="page-299-0"></span>**10.2.58 TcpIpEncryptionTransformJobPair**

**Container Name** TcpIpEncryptionTransformJobPair

Algorithm.

**Included Containers**

TcpIpEncryption-TransformJob-

**Description**

**Multiplicity Configuration** 

**Description**

**Multiplicity** 1

**Multiplicity** false

**Post-Build Variant** false

**Post-Build Variant** 

**Class**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

Pair

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The referenced Csm job is used for the execution of the CsmMacGenerate primitive needed for this transform. Must be a valid encryption job of the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

301 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value**

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Multiplicity** false

**Value** false

**Dependency** scope: local

**No Included Containers**

**Post-Build Variant** 

**Post-Build Variant** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Multiplicity** 

**Configuration Class**

**Value Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00313]

**Parameter Name** TcpIpCsmEncryptJobRef

**Parent Container** TcpIpEncryptionTransformJobPair

parent type.

**Type** Symbolic name reference to CsmJob

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_SHA2\_256\_128: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_SHA2\_384\_192: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_SHA2\_512\_256: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_MD5\_96: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_128\_GMAC: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_192\_GMAC: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_256\_GMAC: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_SHA1\_96: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_DES\_MAC: EcucEnumerationLiteralDef

> TCPIP\_IPSEC\_TRANSFORM\_AUTH\_KPDK\_MD5: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_XCBC\_96: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_MD5\_128: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_SHA1\_160: EcucEnumerationLiteralDef TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_CMAC\_96: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpCsmGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true TcpIpCsmVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+subContainer +parameter

+reference

+reference

+literal

+literal

+literal

+literal

+literal

+literal

+literal

Container for configuration of supported integrity algorithm transforms. This container is used to configure supported algorithms for AH. The transform

+literal

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

*(from Csm)*

302 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

algorithm must be configured in the Crypto module.

**Link time** --

**Post-build time** --

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpIntegrityTransformIdentifier: EcucEnumerationParamDef defaultValue = TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_SHA2\_256\_128

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

TcpIpIntegrityTransformJobPair: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-301-0"></span>**10.2.59 TcpIpIntegrityAlgorithm**

**SWS Item** [ECUC\_TcpIp\_00294]

**Container Name** TcpIpIntegrityAlgorithm

**Parent Container** TcpIpIpSecConfigSet

**Description**

**Multiplicity Configuration** 

**Class**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

303 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Default value** TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_SHA2\_256\_128

**SWS Item** [ECUC\_TcpIp\_00307]

**Parent Container** TcpIpIntegrityAlgorithm

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Range**

**Post-Build Variant** 

**Multiplicity** false

**Post-Build Variant Value** false

**Parameter Name** TcpIpIntegrityTransformIdentifier

**Description** Integrity algorithm transform identifier. Parameter values are defined as

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_128\_ GMAC --

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_192\_ GMAC --

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_256\_ GMAC --

CMAC\_96 --

XCBC\_96 --

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_DES\_MAC --

MD5\_128 --

MD5\_96 --

SHA1\_160 --

SHA1\_96 --

SHA2\_256\_128 --

SHA2\_384\_192 --

SHA2\_512\_256 --

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_KPDK\_MD5 --

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_AES\_

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_

TCPIP\_IPSEC\_TRANSFORM\_AUTH\_HMAC\_

per IETF RFC 7296 3.3.2

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Container for storing the CSM integrity transform job references for performing authentication. Valid for ESP and AH.At least one Integrity transform job pair needs to be configured for each Integrity

Container for storing the CSM integrity transform job references for performing authentication. Valid for ESP and AH.At least one Integrity transform job pair

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

304 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

needs to be configured for each Integrity Algorithm.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Included Containers**

**Container** 

TcpIpIntegrity-TransformJob-

**Description**

**Multiplicity Configuration** 

**Class**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

Pair

**Scope / Dependency** scope: local

1..\*

**Name Multiplicity Scope / Dependency**

<span id="page-303-0"></span>**10.2.60 TcpIpIntegrityTransformJobPair**

**Container Name** TcpIpIntegrityTransformJobPair

**SWS Item** [ECUC\_TcpIp\_00308]

**Parent Container** TcpIpIntegrityAlgorithm

**SWS Item** [ECUC\_TcpIp\_00309]

**Parameter Name** TcpIpCsmGenerateJobRef

**Parent Container** TcpIpIntegrityTransformJobPair

Algorithm.

The referenced Csm job is used for the execution of the CsmMacGenerate primitive needed for this transform. Must be a valid MAC generate job of the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The referenced Csm job is used for the execution of the CsmMacVerify primitive needed for this transform. Must be a valid MAC verify job of the

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

305 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description**

**Multiplicity** 1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00310]

**Parameter Name** TcpIpCsmVerifyJobRef

**Parent Container** TcpIpIntegrityTransformJobPair

parent type.

**Type** Symbolic name reference to CsmJob

**Multiplicity** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

parent type.

**Type** Symbolic name reference to CsmJob

306 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Scope /** 

**Dependency** scope: local

**No Included Containers**

TCPIP\_IPSEC\_POLICY\_PROTECT: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_POLICY\_OPTIONAL: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_POLICY\_DISCARD: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

TcpIpLocalPortRangeEnd: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

EcucStringParamDef lowerMultiplicity = 0

TcpIpRemIpAddrEnd: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpRemPortRangeEnd: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

TCPIP\_IPSEC\_HDR\_AH: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_HDR\_ESP: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_HDR\_NONE: EcucEnumerationLiteralDef

> TCPIP\_PROTOCOL\_TCP: EcucEnumerationLiteralDef

TCPIP\_PROTOCOL\_ICMP: EcucEnumerationLiteralDef

TCPIP\_PROTOCOL\_UDP: EcucEnumerationLiteralDef

TCPIP\_PROTOCOL\_ANY: EcucEnumerationLiteralDef

TCPIP\_IPSEC\_POLICY\_BYPASS: EcucEnumerationLiteralDef

307 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

TcpIpSpdEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

TcpIpIpSecPolicy: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

TcpIpIpSecPriority: EcucIntegerParamDef min = 0 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TcpIpLocalPortRangeStart: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpLocalIpAddrStart: EcucStringParamDef lowerMultiplicity = 0

EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

TcpIpRemPortRangeStart: EcucIntegerParamDef min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

TcpIpProtocol: EcucEnumerationParamDef

upperMultiplicity = 1 TcpIpLocalIpAddrEnd:

+parameter

+parameter

TcpIpRemIpAddrStart: upperMultiplicity = 1

+parameter

+parameter

TcpIpIpSecHeaderType: EcucEnumerationParamDef defaultValue = TCPIP\_IPSEC\_HDR\_AH

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

TCPIP\_IPSEC\_HDR\_AH --

TCPIP\_IPSEC\_HDR\_ESP --

TCPIP\_IPSEC\_HDR\_NONE --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

308 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-307-0"></span>**10.2.61 TcpIpSpdEntry**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**SWS Item** [ECUC\_TcpIp\_00293]

**Parent Container** TcpIpIpSecConfigSet

**SWS Item** [ECUC\_TcpIp\_00297]

**Parameter Name** TcpIpIpSecHeaderType

**Type** EcucEnumerationParamDef

**Default value** TCPIP\_IPSEC\_HDR\_AH

**Parent Container** TcpIpSpdEntry

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Entry of the Security Policy Database (SPD).

**Description** Header type specifying the IPsec security mechanism.

**Container Name** TcpIpSpdEntry

**Post-Build Variant Multiplicity** false

309 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00295]

**Description** Policy for usage of IPsec.

**Type** EcucEnumerationParamDef

TCPIP\_IPSEC\_POLICY\_BYPASS --

TCPIP\_IPSEC\_POLICY\_DISCARD --

TCPIP\_IPSEC\_POLICY\_OPTIONAL --

TCPIP\_IPSEC\_POLICY\_PROTECT --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Priority of the SPD entry. The processing of entries is based on priority, starting with the highest priority "0". The first matching SPD entry defines the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** TcpIpIpSecPolicy

**Parent Container** TcpIpSpdEntry

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

policy.

**Range** 0 .. 18446744073709551615

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_TcpIp\_00296]

**Parameter Name** TcpIpIpSecPriority

**Parent Container** TcpIpSpdEntry

**Description**

**Multiplicity** 1

**Default value** 0

**Post-Build Variant** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

310 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity**

**Scope /** 

**Post-Build Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00301]

**Parameter Name** TcpIpLocalIpAddrEnd

**Type** EcucStringParamDef

**Description** End value of the remote IP address range.

**Parent Container** TcpIpSpdEntry

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00300]

**Parameter Name** TcpIpLocalIpAddrStart

**Type** EcucStringParamDef

**Description** Start value of the local IP address range.

**Parent Container** TcpIpSpdEntry

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

311 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00299]

**Type** EcucIntegerParamDef

**Parent Container** TcpIpSpdEntry

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** TcpIpSpdEntry

**Multiplicity** 0..1

**SWS Item** [ECUC\_TcpIp\_00298]

**Parameter Name** TcpIpLocalPortRangeStart

**Description** Start value of the local port range.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Parameter Name** TcpIpLocalPortRangeEnd

**Description** End value of the local port range.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Relevant IP protocol. Note: As specified in IETF Rfc 4301 section 6, ICMP error messages will always be BYPASSed. The policy for TCPIP\_PROTOCOL\_ ICMP only applies to ICMP non-error messages. (Echo reply/response).

312 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

TCPIP\_PROTOCOL\_ANY --

TCPIP\_PROTOCOL\_ICMP --

TCPIP\_PROTOCOL\_TCP --

TCPIP\_PROTOCOL\_UDP --

**Link time** --

**Post-build time** --

**Value Pre-compile time** X All Variants

**Type** EcucIntegerParamDef

**Range** 1 .. 65535

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00306]

**Type** EcucEnumerationParamDef

**Parameter Name** TcpIpProtocol

**Parent Container** TcpIpSpdEntry

**Description**

**Range**

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

313 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Start value of the remote IP address range.

**Link time** --

**Post-build time** --

**Description** End value of the remote IP address range.

**SWS Item** [ECUC\_TcpIp\_00303]

**Parameter Name** TcpIpRemIpAddrEnd

**Type** EcucStringParamDef

**Parent Container** TcpIpSpdEntry

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_TcpIp\_00302]

**Parameter Name** TcpIpRemIpAddrStart

**Type** EcucStringParamDef

**Parent Container** TcpIpSpdEntry

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration** 

**Dependency** scope: local

**Class**

**Scope /** 

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

314 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** TcpIpSpdEntry

**Multiplicity** 0..1

**SWS Item** [ECUC\_TcpIp\_00304]

**Parameter Name** TcpIpRemPortRangeStart

**Description** Start value of the remote port range.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**SWS Item** [ECUC\_TcpIp\_00305]

**Type** EcucIntegerParamDef

**Parent Container** TcpIpSpdEntry

**Parameter Name** TcpIpRemPortRangeEnd

**Description** End value of the remote port range.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

IKEGeneral: EcucParamConfContainerDef

IKEConnections: EcucParamConfContainerDef

IKETransforms: EcucParamConfContainerDef

IKECertificates: EcucParamConfContainerDef

+container

**SWS Item** [ECUC\_IKE\_00001]

**Module Name** IKE

+container

+container

+container

315 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Type** EcucIntegerParamDef

**Range** 1 .. 65535

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

IKE: EcucModuleDef

upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-314-0"></span>**10.2.62 IKE**

316 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Description for the Internet Key Exchange.

IKECertificates 1 Container for configuration of IKE certificates.

IKEConnections 1 Container for configuration of IKE connections.

IKETransforms 1 Container for configuration of IKE transforms.

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

IKEGeneral 1 General module settings.

**Post-Build Variant Support** false

**Included Containers**

+parameter

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

TcpIpSocketOwner: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from TcpIp)*

317 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

IKEGeneral: EcucParamConfContainerDef

IKEMessageFormat: EcucParamConfContainerDef

+subContainer

IKEVersionInfoApi: EcucBooleanParamDef defaultValue = false

IKERandomJobRef: EcucReferenceDef requiresSymbolicNameValue = true

IKETcpIpSocketOwner: EcucReferenceDef requiresSymbolicNameValue = true

IKEMaxTransformsPerProp: EcucIntegerParamDef min = 1 max = 5

+parameter

+parameter

+reference

+parameter

+reference

EcucIntegerParamDef

EcucIntegerParamDef

IKEMaxNotifyPayloadsPerMessage: EcucIntegerParamDef

IKEMaxCertreqPayloadsPerMessage: EcucIntegerParamDef

> IKEMaxNonceSize: EcucIntegerParamDef

min = 1 max = 5

min = 1 max = 2 defaultValue = 2

min = 1 max = 10 defaultValue = 10

min = 1 max = 4 defaultValue = 4

min = 32 max = 512 defaultValue = 64

**SWS Item** [ECUC\_IKE\_00002]

**Container Name** IKEGeneral

+parameter

<span id="page-316-0"></span>**10.2.63 IKEGeneral**

+parameter

+parameter

+parameter

defaultValue = 5 IKEMaxAttributesPerTransform:

defaultValue = 5 IKEMaxTrafficSelectorsPerTsPayload:

min = 1 max = 2

min = 1 max = 20 defaultValue = 20

min = 1 max = 4 defaultValue = 4

min = 1 max = 2 defaultValue = 2

+parameter

+parameter

+parameter

defaultValue = 2 IKEMaxProposalsPerSaPayload:

+parameter

defaultValue = 2 IKEMaxSpisPerDeletePayload:

+parameter

+parameter

EcucIntegerParamDef min = 1 max = 2

+destination

+destination

+destination

+parameter +reference

EcucIntegerParamDef

IKEMaxPayloadsPerMessage: EcucIntegerParamDef

IKEMaxCertPayloadsPerMessage: EcucIntegerParamDef

> IKEMaxInitMessageSize: EcucIntegerParamDef min = 256 max = 3000 defaultValue = 512

IKEMaxDeletePayloadsPerMessage: EcucIntegerParamDef

IKEHashJobRef: EcucReferenceDef requiresSymbolicNameValue = true AUTOSAR CP R22-11

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

TcpIpSocketOwnerId: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0 symbolicNameValue = true *(from TcpIp)*

Pre-processor switch to enable and disable availability of the API IKE\_

 True: API IKE\_GetVersionInfo() is available. False: API IKE\_GetVersionInfo() is not available.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Public Key Info element needed for the encoding of the certification authorities.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

318 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The referenced crypto job is used to calculate the SHA-1 hash of the Subject

**Parent Container** IKE

**SWS Item** [ECUC\_IKE\_00008]

**Parameter Name** IKEVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** IKEGeneral

**Multiplicity** 1

**Default value** false

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00009]

**Type** Symbolic name reference to CsmJob

**Name** IKEHashJobRef

**Container** IKEGeneral

**Multiplicity** 1

**Post-Build Variant** 

**Class**

**Parameter** 

**Parent** 

**Configuration Parameters**

**Description**

**Description** General module settings.

GetVersionInfo().

319 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Type** Symbolic name reference to TcpIpSocketOwner

**Scope /** 

**Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00010]

**Parameter Name** IKERandomJobRef

**Description** The referenced crypto job is used for random number generation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Type** Symbolic name reference to CsmJob

**Parent Container** IKEGeneral

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00011]

**Parent Container** IKEGeneral

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** IKETcpIpSocketOwner

**Description** The ID of the socket user.

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Post-build time** --

In order to deserialize the byte stream of IKE messages to data structures memory is statically allocated. Use the parameters in this container to minimize the used memory. But, configuring too low maximum values might result in unsuccessful deserializations of

In order to deserialize the byte stream of IKE messages to data structures memory is statically allocated. Use the parameters in this container to minimize the used memory. But, configuring too low maximum values might result in

unsuccessful deserializations of received IKE messages.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

received IKE messages.

**Included Containers**

1

<span id="page-319-0"></span>**10.2.64 IKEMessageFormat**

**SWS Item** [ECUC\_IKE\_00012]

**Container Name** IKEMessageFormat

false

**SWS Item** [ECUC\_IKE\_00014]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 1 .. 2

**Parameter Name** IKEMaxAttributesPerTransform

**Parent Container** IKEGeneral

**Description**

**Post-Build Variant Multiplicity**

**Multiplicity Configuration** 

**Configuration Parameters**

**Class**

**Container** 

IKE-Message-Format

320 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The maximum number of attributes a transform may contain.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The maximum number of Certificate payloads an IKE message may

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

321 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Default value** 2

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00020]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxCertPayloadsPerMessage

contain.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Range** 1 .. 4

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00021]

**Parameter Name** IKEMaxCertreqPayloadsPerMessage

**Default value** 4

**Post-Build Variant** 

**Class**

322 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 1 .. 4

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 1 .. 2

**Multiplicity** false

**Post-Build Variant Value** false

**Default value** 2

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**SWS Item** [ECUC\_IKE\_00022]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxDeletePayloadsPerMessage

contain.

**Default value** 4

**Post-Build Variant** 

**Class**

**Description** The maximum number of Certificate Request payloads an IKE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The maximum number of Delete payloads an IKE message may

message may contain.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

The maximum size of incoming nonces. Must be be at least 32 bytes and at least half the key size of the largest configured pseudorandom function

**Link time** --

**Post-build time** --

**Description** The maximum size of incoming IKE\_INIT messages.

323 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 512

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description**

**Multiplicity** 1

**Default value** 64

**Range** 32 .. 512

**SWS Item** [ECUC\_IKE\_00024]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Range** 256 .. 3000

**Scope / Dependency** scope: local

(PRF).

**SWS Item** [ECUC\_IKE\_00023]

**Parameter Name** IKEMaxNonceSize

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxInitMessageSize

324 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The maximum number of Notify payloads an IKE message may

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 1 .. 10

**Default value** 10

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00018]

**Parameter Name** IKEMaxPayloadsPerMessage

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**SWS Item** [ECUC\_IKE\_00019]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxNotifyPayloadsPerMessage

contain.

**Multiplicity** 

**Class**

**Multiplicity** false

**Value** false

325 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 1 .. 20

**Default value** 20

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 1 .. 5

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** 5

**SWS Item** [ECUC\_IKE\_00015]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxProposalsPerSaPayload

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Description** The maximum number of payloads an IKE message may

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The maximum number of proposals a SA payload may contain.

contain.

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The maximum number of SPIs a Delete payload may contain.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 1 .. 2

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00016]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxTrafficSelectorsPerTsPayload

may contain.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Range** 1 .. 2

**Multiplicity** false

**Post-Build Variant Value** false

**Default value** 2

**Post-Build Variant** 

**Default value** 2

**SWS Item** [ECUC\_IKE\_00017]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxSpisPerDeletePayload

326 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The maximum number of traffic selectors a Traffic Selector payload

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The maximum number of transforms a proposal may contain.

327 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 1 .. 5

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Default value** 5

**SWS Item** [ECUC\_IKE\_00013]

**Parent Container** IKEMessageFormat

**Type** EcucIntegerParamDef

**Parameter Name** IKEMaxTransformsPerProp

**Class**

328 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

IKEConnections:

EcucParamConfContainerDef IKEMaxNumFragments:

+parameter

+parameter

+subContainer

**Description** Container for configuration of IKE connections.

<span id="page-327-0"></span>**10.2.65 IKEConnections**

**Parent Container** IKE

**Configuration Parameters**

**SWS Item** [ECUC\_IKE\_00003]

**Container Name** IKEConnections

+parameter

+parameter

EcucIntegerParamDef

EcucIntegerParamDef

IKERetransmitBase: EcucFloatParamDef

EcucFloatParamDef

IKEConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0.1 max = 60

min = 1 max = 2

defaultValue = 3 IKEFragmentSize:

+parameter

defaultValue = 1280 IKERetransmitTries:

defaultValue = 10 IKELocalPort:

+parameter

defaultValue = 1.3 IKERetransmitTimeout:

defaultValue = 0.5 IKEConnectionTimeout:

defaultValue = 1.5 IKEReassemblingTimeout:

+parameter

+parameter

EcucIntegerParamDef min = 576 max = 4096

EcucIntegerParamDef

EcucFloatParamDef

EcucFloatParamDef

min = 1 max = 60

min = 1 max = 60 defaultValue = 30

min = 0 max = 65535 defaultValue = 500

min = 1 max = 10

min = 0 max = 255

329 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_IKE\_00055]

**Parent Container** IKEConnections

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** [1 .. 60]

**Default value** 30

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

size, used for both RX and TX.

**SWS Item** [ECUC\_IKE\_00049]

**Parameter Name** IKEFragmentSize

**Parent Container** IKEConnections

**Type** EcucIntegerParamDef

false

**Range** 576 .. 4096

**Default value** 1280

**Multiplicity Configuration** 

**Value Configuration Class**

**Post-Build Variant** 

**Class**

**Description**

**Post-Build Variant Multiplicity**

**Multiplicity** 1

**Parameter Name** IKEConnectionTimeout

**Description** Timeout for etsablishing a connection in order to handle a "half

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The maximum size of IKE fragment messages when fragmentation is used. The

Fragments \* Fragment Size). This fragment size is the maximum IP datagram

resulting buffer size for subsequent fragment messages is (Number of

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

open" state.

330 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The maximum number of fragment messages into which the an IKE message

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The local port is the UDP port to listen to.

**SWS Item** [ECUC\_IKE\_00051]

**Parameter Name** IKELocalPort

**Multiplicity** 1

**Range** 0 .. 65535

**Default value** 500

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_IKE\_00048]

**Parent Container** IKEConnections

**Parameter Name** IKEMaxNumFragments

**Parent Container** IKEConnections

**Type** EcucIntegerParamDef

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Variant Value** false

**Dependency** scope: local

might be divided. If this value is set to 1, fragmentation is not supported. The resulting buffer size for subsequent fragment messages is (Number of

Fragments \* Fragment Size). Used for both RX and TX and affects size of TX

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The timeout for reassembling a fragmented message. All fragments of a message must be received within this interval, Otherwise all so far received

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

fragments are discarded.

buffer.

**Type** EcucIntegerParamDef

false

**Multiplicity** 1

**Default value** 3

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** 0.5

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Range** [0.1 .. 60]

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00054]

**Parent Container** IKEConnections

**Type** EcucFloatParamDef

**Parameter Name** IKEReassemblingTimeout

**Range** 1 .. 10

**Variant Value** false

331 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Pre-compile time** X All Variants

332 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Configuration Class Link time** --

**Value Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Range** [1 .. 2]

**Default value** 1.3

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00053]

**Parent Container** IKEConnections

**Multiplicity** 1

**Parameter Name** IKERetransmitTimeout

**Description** The initial retransmit timeout.

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_IKE\_00052]

**Parameter Name** IKERetransmitBase

**Type** EcucFloatParamDef

**Parent Container** IKEConnections

**Class**

**Scope /** 

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The base used for calculation of the exponantioal back-off of the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

retransmit timeouts.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

333 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The maximum number of retransmits of a request before giving

**Type** EcucFloatParamDef

**Range** [1 .. 60]

**Default value** 1.5

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

up.

**SWS Item** [ECUC\_IKE\_00050]

**Parameter Name** IKERetransmitTries

**Type** EcucIntegerParamDef

**Parent Container** IKEConnections

**Multiplicity** 1

**Range** 0 .. 255

**Default value** 10

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

334 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Included Containers**

IKEConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Container Name Multiplicity Scope / Dependency**

IKERemotePort: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 500

IKERemoteAddress: EcucStringParamDef

> EcucFloatParamDef min = 0 max = 1000000000

IKEIkeMarginTime: EcucFloatParamDef min = 10 max = 1000000000 defaultValue = 600

+parameter

+parameter

+reference

+reference

+reference

+subContainer

+parameter

+parameter

IKETcpIpLocalAddressRef: EcucReferenceDef requiresSymbolicNameValue = true

IKETrustAnchorCertificateRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IKESession: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

> IKEECUPreSharedKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true IKERemotePreSharedKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

<span id="page-333-0"></span>**10.2.66 IKEConnection**

IKEECUCertificateRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

IKEConnection 1..\* Container for configuration of IKE connection.

IKEDpdDelay: defaultValue = 0

+parameter

+parameter

defaultValue = 30 IKEIkeLifetime:

+parameter

IKEAutostart: EcucBooleanParamDef defaultValue = true IKEConnectionId: EcucIntegerParamDef min = 0 max = 4294967295

> EcucFloatParamDef min = 0 max = 1000000000 defaultValue = 86400

> > +destination

+subContainer

+subContainer

+destination

+destination

+subContainer

+destination

+destination

TcpIpLocalAddr: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from TcpIp)*

IKECertificate: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 65534

IKEChildSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

IKEIkeSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKESignatureAuthenticationVariant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from Csm)*

AUTOSAR CP R22-11

TcpIpAddrId: EcucIntegerParamDef

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 4294967295 *(from Csm)*

+parameter

min = 0 max = 65535 symbolicNameValue = true *(from TcpIp)*

+parameter

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

335 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**SWS Item** [ECUC\_IKE\_00056]

**Container Name** IKEConnection

**Parent Container** IKEConnections

**Post-Build Variant Multiplicity** false

**SWS Item** [ECUC\_IKE\_00058]

**Type** EcucBooleanParamDef

**Parameter Name** IKEAutostart

**Parent Container** IKEConnection

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default value** true

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00060]

**Description** Identifier of the connection.

**Parameter Name** IKEConnectionId

**Parent Container** IKEConnection

**Multiplicity Configuration** 

**Value Configuration** 

**Post-Build Variant** 

**Class**

**Class**

**Description** Container for configuration of IKE connection.

**Description** If enabled, IKE wil automatically initiate an IKE SA on this connection

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

after start-up of the module.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

sent in the absence of other traffic Set to 0 to disable sending DPD packets.

336 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Specifies the interval in which Dead Peer Detection (DPD) packets shall be

**Multiplicity** 1

**Default value** 0

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00063]

**Type** EcucFloatParamDef

**Range** [0 .. 1000000000]

**Parameter Name** IKEDpdDelay

**Parent Container** IKEConnection

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Default value** 30

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

337 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Specifies the time after which an IKE SA is terminated. Set to 0 if IKE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Specifies how many seconds before expiry an IKE SA should be

renegotiated.

SA never expires.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 86400

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00065]

**Parameter Name** IKEIkeMarginTime

**Type** EcucFloatParamDef

**Range** [10 .. 1000000000]

**Parent Container** IKEConnection

**Multiplicity** 1

**Default value** 600

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_IKE\_00064]

**Type** EcucFloatParamDef

**Range** [0 .. 1000000000]

**Parameter Name** IKEIkeLifetime

**Parent Container** IKEConnection

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The remote address is the IP address of the ECU which a IKE connection shall be established with, e.g. 192.168.50.101.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

338 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The remote port is the UDP port of the ECU which a IKE connection

shall be established with.

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00057]

**Parameter Name** IKERemotePort

**Parent Container** IKEConnection

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00059]

**Parameter Name** IKERemoteAddress

**Type** EcucStringParamDef

**Parent Container** IKEConnection

**Class**

339 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The ECU certificate is the end-entity certificate. The referenced certificate is the ECU certificate which cortains the public key used for authentication

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

during the IKE connection setup.

**Multiplicity** 1

**Range** 0 .. 65535

**Default value** 500

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00067]

**Parent Container** IKEConnection

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Scope /** scope: local

**Post-Build Variant** 

**Post-Build Variant** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Parameter Name** IKEECUCertificateRef

**Type** Reference to IKECertificate

**Multiplicity Configuration** 

**Value Configuration** 

**Post-Build Variant** 

**Class**

**Class**

**Description**

**Type** EcucIntegerParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

340 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** The referenced key is the key which is used to identify the remote ECU

during the IKE connection setup.

**Dependency**

**SWS Item** [ECUC\_IKE\_00088]

**Parent Container** IKEConnection

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKERemotePreSharedKeyRef

**Type** Symbolic name reference to CsmKey

**SWS Item** [ECUC\_IKE\_00089]

**Parent Container** IKEConnection

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** IKEECUPreSharedKeyRef

**Description** The ECU's pre-shared key.

**Type** Symbolic name reference to CsmKey

341 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** The referenced certificate is the Trust Anchor certificate which is used to

**Post-build time** --

**Description** IP address table identifier assigned by TCP/IP stack.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

identify the trusted Certification Authorities during the IKE connection setup.

**Type** Symbolic name reference to TcpIpLocalAddr

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** IKETrustAnchorCertificateRef

**Type** Reference to IKECertificate

**SWS Item** [ECUC\_IKE\_00068]

**Parent Container** IKEConnection

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_IKE\_00066]

**Parent Container** IKEConnection

**Parameter Name** IKETcpIpLocalAddressRef

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

IKESession 1..255 Container for configuration of IKE session.

**Description** Container for configuration of IKE session.

Proposals.

Proposal.

Signature".

IKEIkeSaProposal 1..\* Container for configuration of IKE IKE Security Association

AuthenticationVariant 1..\* Defining variants for the IKEv2 Authentication Method "Digitial

**Pre-compile time** X All Variants

Container for configuration of IKE Authentication Header (AH) or Encapsulating Security Payload (ESP) Security Association

**Link time** --

**Post-build time** --

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_IKE\_00069]

**Container Name** IKESession

**Post-Build Variant Multiplicity** false

**Parent Container** IKEConnection

**Container Name Multiplicity Scope / Dependency**

342 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration** 

**Included Containers**

<span id="page-341-0"></span>**10.2.67 IKESession**

**Multiplicity Configuration Class**

IKEChildSaProposal 1..65536

**Configuration Parameters**

**Included Containers**

IKESignature-

**Scope / Dependency** scope: local

**Class**

343 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The security protocol (i.e., AH or ESP) to be used for this Child

IKESecurityProtocol: EcucEnumerationParamDef defaultValue = IKE\_PROTOCOL\_AH

IKEUseExtendedSequenceNumbers: EcucBooleanParamDef defaultValue = true

IKEIntegTransformRef: EcucReferenceDef

+reference

+parameter

+parameter

+reference

<span id="page-342-0"></span>**10.2.68 IKEChildSaProposal**

**Parent Container** IKESession

**Post-Build Variant** 

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 

**Multiplicity** false

**SWS Item** [ECUC\_IKE\_00070]

**Container Name** IKEChildSaProposal

**SWS Item** [ECUC\_IKE\_00074]

**Parameter Name** IKESecurityProtocol

**Parent Container** IKEChildSaProposal

IKEEncrTransformRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Container for configuration of IKE Authentication Header (AH) or

**Link time** --

**Post-build time** --

Encapsulating Security Payload (ESP) Security Association Proposals.

**Pre-compile time** X All Variants

IKEChildSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536 AUTOSAR CP R22-11

IKE\_PROTOCOL\_AH: EcucEnumerationLiteralDef

IKE\_PROTOCOL\_ESP: EcucEnumerationLiteralDef

+literal

+literal

+destination

+destination

TcpIpIntegrityAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from TcpIpIpSec)* TcpIpEncryptionAlgorithm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from TcpIpIpSec)*

344 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

SA.

IKE\_PROTOCOL\_AH --

IKE\_PROTOCOL\_ESP --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Whether this Child SA should use Extended Sequence Numbers (ESN), i.e., 64-Bit instead of 32-Bit sequence numbers.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucEnumerationParamDef

**Default value** IKE\_PROTOCOL\_AH

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00075]

**Parent Container** IKEChildSaProposal

**Type** EcucBooleanParamDef

**Parameter Name** IKEUseExtendedSequenceNumbers

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 1

**Default value** true

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Range**

**Class**

345 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration Class Pre-compile time** X All Variants

**Description** The referenced Integrity Algorithm is added to this proposal.

**Post-build time** --

**Description** The referenced Encryption Algorithm is added to this proposal.

Leave empty for AH and ESP in authentication-only mode.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item** [ECUC\_IKE\_00076]

**Parameter Name** IKEIntegTransformRef

**Parent Container** IKEChildSaProposal

**Type** Reference to TcpIpIntegrityAlgorithm

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_IKE\_00077]

**Parameter Name** IKEEncrTransformRef

**Parent Container** IKEChildSaProposal

**Type** Reference to TcpIpEncryptionAlgorithm

**Link time** --

**Post-build time** --

IKEEncrTransformRef: EcucReferenceDef

IKEPrfTransformRef: EcucReferenceDef

+reference

+reference

+reference

+reference

IKEIntegTransformRef: EcucReferenceDef

IKEDhTransformRef: EcucReferenceDef

**Scope / Dependency** scope: local

**No Included Containers**

IKEIkeSaProposal: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-345-0"></span>**10.2.69 IKEIkeSaProposal**

**SWS Item** [ECUC\_IKE\_00071]

**Container Name** IKEIkeSaProposal

**Parent Container** IKESession

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration** 

**Configuration Parameters**

**Class**

346 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Container for configuration of IKE IKE Security Association

Proposal.

AUTOSAR CP R22-11

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

+destination

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

347 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Link time** --

**SWS Item** [ECUC\_IKE\_00082]

**Parameter Name** IKEDhTransformRef

**Parent Container** IKEIkeSaProposal

**Multiplicity** 1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00079]

**Parameter Name** IKEEncrTransformRef

**Parent Container** IKEIkeSaProposal

**Multiplicity** 1

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**Value Configuration Class**

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**Value Configuration Class**

**Description** The referenced Diffie-Hellman Group Transform is added to this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The referenced Encryption Algorithm Transform is added to this

proposal.

**Type** Reference to IKEEncrTransform

proposal.

**Type** Reference to IKEDhTransform

**Post-build time** --

**Description** The referenced Integrity Algorithm Transform is added to this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The referenced Pseudorandom Function Transform is added to this

proposal.

**Type** Reference to IKEPrfTransform

proposal.

**Type** Reference to IKEIntegTransform

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00081]

**Parent Container** IKEIkeSaProposal

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00080]

**Parameter Name** IKEPrfTransformRef

**Parent Container** IKEIkeSaProposal

**Multiplicity** 1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Post-Build Variant** 

**Class**

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Parameter Name** IKEIntegTransformRef

348 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

IKE\_SIGNATURE\_RSA\_ENCRYPTION: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_RSASSA\_PSS: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+literal

+literal

IKE\_HASH\_ALGO\_SHA1: EcucEnumerationLiteralDef

IKE\_HASH\_ALGO\_SHA2\_256: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

+parameter

IKE\_HASH\_ALGO\_SHA2\_384: EcucEnumerationLiteralDef

IKE\_HASH\_ALGO\_SHA2\_512: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_ECDSA: EcucEnumerationLiteralDef

IKE\_SIGNATURE\_DSA: EcucEnumerationLiteralDef

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

IKESignatureAlgorithm: EcucEnumerationParamDef defaultValue = IKE\_SIGNATURE\_ECDSA

IKEHashAlgorithm: EcucEnumerationParamDef defaultValue = IKE\_HASH\_ALGO\_SHA1

lowerMultiplicity = 1 upperMultiplicity = 1

IKESignatureLength: EcucIntegerParamDef min = 64 max = 1024 defaultValue = 96

+reference

<span id="page-348-0"></span>**10.2.70 IKESignatureAuthenticationVariant**

**Container Name** IKESignatureAuthenticationVariant

**SWS Item** [ECUC\_IKE\_00072]

**Parent Container** IKESession

+parameter

IKESignatureGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true IKESignatureVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

349 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Value Configuration Class**

**No Included Containers**

IKESignatureAuthenticationVariant: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Scope / Dependency** scope: local

+parameter

+parameter

350 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Defining variants for the IKEv2 Authentication Method "Digitial

**Link time** --

**Post-build time** --

**Description** Pre-hashing Algorithm. Please adapt to the referenced Csm jobs.

IKE\_HASH\_ALGO\_SHA1 --

IKE\_HASH\_ALGO\_SHA2\_256 --

IKE\_HASH\_ALGO\_SHA2\_384 --

IKE\_HASH\_ALGO\_SHA2\_512 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Signature".

**Post-Build Variant** 

**Class**

**Range**

**Multiplicity Configuration** 

**Configuration Parameters**

**Multiplicity** false

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00083]

**Parameter Name** IKESignatureAlgorithm

**Parent Container** IKESignatureAuthenticationVariant

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_IKE\_00084]

**Parameter Name** IKEHashAlgorithm

**Parent Container** IKESignatureAuthenticationVariant

**Type** EcucEnumerationParamDef

**Default value** IKE\_HASH\_ALGO\_SHA1

351 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Pre-compile time** X All Variants

verified by the configured verification job. E.g. 64 for ECDSA-256 or 96 for ECDSA-386.

**Description** Signature Algorithm. Please adapt to the referenced Csm jobs.

IKE\_SIGNATURE\_DSA --

IKE\_SIGNATURE\_ECDSA --

IKE\_SIGNATURE\_RSASSA\_PSS --

IKE\_SIGNATURE\_RSA\_ENCRYPTION --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

The length of a signature generated by the configured generation job and

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00085]

**Parameter Name** IKESignatureLength

**Type** EcucIntegerParamDef

**Parent Container** IKESignatureAuthenticationVariant

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Default value** 96

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Range** 64 .. 1024

**Description**

**Range**

**Type** EcucEnumerationParamDef

**Default value** IKE\_SIGNATURE\_ECDSA

352 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The referenced Csm job is used for the execution of the CsmSignature Verify primitive needed for this transform.

**Configuration Class Link time** --

**Value Configuration** 

**Multiplicity** 1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant** false

**SWS Item** [ECUC\_IKE\_00087]

**Parameter Name** IKESignatureVerifyJobRef

**Parent Container** IKESignatureAuthenticationVariant

**Type** Symbolic name reference to CsmJob

**Multiplicity** 

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00086]

**Parameter Name** IKESignatureGenerateJobRef

**Parent Container** IKESignatureAuthenticationVariant

**Type** Symbolic name reference to CsmJob

**Class**

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The referenced Csm job is used for the execution of the CsmSignature Generate primitive needed for this transform.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

353 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity**

**Multiplicity** 

**Class**

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

IKETransforms: EcucParamConfContainerDef

<span id="page-352-0"></span>**10.2.71 IKETransforms**

**SWS Item** [ECUC\_IKE\_00004]

**Container Name** IKETransforms

**Scope / Dependency** scope: local

**Value** false

354 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Parent Container** IKE

**Configuration Parameters**

**Included Containers**

**Description** Container for configuration of IKE transforms.

IKEDhTransform 1..\* Container for configuration of Diffie-Hellman Group Transform.

IKEEncrTransform 1..\* Container for configuration of Encryption Algorithm Transform.

IKEPrfTransform 1..\* Container for configuration of Pseudorandom Function Transform.

IKEIntegTransform 1..\* Container for configuration of Integrity Algorithm Transform.

**Container Name Multiplicity Scope / Dependency**

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 4294967295 *(from Csm)*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from Csm)*

+parameter +destination

IKE\_TRANSFORM\_DH\_768\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_1024\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

IKE\_TRANSFORM\_DH\_1536\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_3072\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_4096\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_6144\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_8192\_BIT\_MODP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_256\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_384\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_521\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_192\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

IKE\_TRANSFORM\_DH\_224\_BIT\_RANDOM\_ECP\_GROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP224R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP256R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP384R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_BRAINPOOLP512R1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_CURVE25519: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_CURVE448: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_1024\_BIT\_MODP\_GROUP\_WITH\_160\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP\_WITH\_224\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP\_WITH\_256\_BIT\_PRIME\_ORDER\_SUBGROUP: EcucEnumerationLiteralDef

IKEDhTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_DH\_256\_BIT\_RANDOM\_ECP\_GROUP

+reference

IKEKeyRef: EcucReferenceDef requiresSymbolicNameValue = true

355 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

+literal

+literal

+literal

+literal

+literal

+literal

356 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-355-0"></span>**10.2.72 IKEDhTransform**

**SWS Item** [ECUC\_IKE\_00028]

**Description** Container for configuration of Diffie-Hellman Group Transform.

**Link time** --

**Post-build time** --

IKE\_TRANSFORM\_DH\_1024\_BIT\_MODP\_GROUP --

WITH\_160\_BIT\_PRIME\_ORDER\_SUBGROUP --

IKE\_TRANSFORM\_DH\_1536\_BIT\_MODP\_GROUP --

GROUP --

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP --

WITH\_224\_BIT\_PRIME\_ORDER\_SUBGROUP --

WITH\_256\_BIT\_PRIME\_ORDER\_SUBGROUP --

GROUP --

GROUP --

IKE\_TRANSFORM\_DH\_1024\_BIT\_MODP\_GROUP\_

IKE\_TRANSFORM\_DH\_192\_BIT\_RANDOM\_ECP\_

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP\_

IKE\_TRANSFORM\_DH\_2048\_BIT\_MODP\_GROUP\_

IKE\_TRANSFORM\_DH\_224\_BIT\_RANDOM\_ECP\_

IKE\_TRANSFORM\_DH\_256\_BIT\_RANDOM\_ECP\_

**Pre-compile time** X All Variants

**Container Name** IKEDhTransform

**Parent Container** IKETransforms

**Post-Build Variant Multiplicity** false

**SWS Item** [ECUC\_IKE\_00038]

**Parameter Name** IKETransformId

**Parent Container** IKEDhTransform

**Description** Diffie-Hellman Group Transform ID.

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range**

IKE\_TRANSFORM\_DH\_3072\_BIT\_MODP\_GROUP --

GROUP --

IKE\_TRANSFORM\_DH\_4096\_BIT\_MODP\_GROUP --

GROUP --

IKE\_TRANSFORM\_DH\_6144\_BIT\_MODP\_GROUP --

IKE\_TRANSFORM\_DH\_768\_BIT\_MODP\_GROUP --

IKE\_TRANSFORM\_DH\_8192\_BIT\_MODP\_GROUP --

IKE\_TRANSFORM\_DH\_BRAINPOOLP224R1 --

IKE\_TRANSFORM\_DH\_BRAINPOOLP256R1 --

IKE\_TRANSFORM\_DH\_BRAINPOOLP384R1 --

IKE\_TRANSFORM\_DH\_BRAINPOOLP512R1 --

IKE\_TRANSFORM\_DH\_CURVE25519 --

IKE\_TRANSFORM\_DH\_CURVE448 --

**Pre-compile time** X

**Link time** --

**Post-build time** --

**Pre-compile time** X

**Link time** --

**Post-build time** --

**Default value** IKE\_TRANSFORM\_DH\_256\_BIT\_RANDOM\_ECP\_GROUP

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parameter Name** IKEKeyRef

**SWS Item** [ECUC\_IKE\_00039]

**Parent Container** IKEDhTransform

**Multiplicity** 

**Class**

**Multiplicity** false

**Value** false

IKE\_TRANSFORM\_DH\_384\_BIT\_RANDOM\_ECP\_

IKE\_TRANSFORM\_DH\_521\_BIT\_RANDOM\_ECP\_

357 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The referenced Csm key is used for the execution of key management functions needed for this transform.

AUTOSAR CP R22-11

All Variants

All Variants

358 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity** 1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Multiplicity** 

**Class**

**Type** Symbolic name reference to CsmKey

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

+parameter

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

IKE\_TRANSFORM\_ENCR\_DES\_IV64: EcucEnumerationLiteralDef

+destination

+destination

IKEDecryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

IKEKeyLength: EcucIntegerParamDef min = 0 max = 255 defaultValue = 16 IKEEncryptJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+parameter

+reference

+reference

IKE\_TRANSFORM\_ENCR\_AES\_CBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_DES: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_3DES: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_RC5: EcucEnumerationLiteralDef IKE\_TRANSFORM\_ENCR\_IDEA: EcucEnumerationLiteralDef IKE\_TRANSFORM\_ENCR\_CAST: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_BLOWFISH: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_3IDEA: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_DES\_IV32: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

IKE\_TRANSFORM\_ENCR\_AES\_CTR: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_8: EcucEnumerationLiteralDef IKE\_TRANSFORM\_ENCR\_AES\_CCM\_12: EcucEnumerationLiteralDef IKE\_TRANSFORM\_ENCR\_AES\_CCM\_16: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_8: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_12: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_16: EcucEnumerationLiteralDef IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CTR: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_8: EcucEnumerationLiteralDef IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_12: EcucEnumerationLiteralDef IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_16: EcucEnumerationLiteralDef

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_ENCR\_AES\_CBC

+parameter

IKEEncrTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

359 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

IKE\_TRANSFORM\_ENCR\_CHACHA20\_POLY1305: EcucEnumerationLiteralDef

360 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

<span id="page-359-0"></span>**10.2.73 IKEEncrTransform**

**SWS Item** [ECUC\_IKE\_00025]

**Container Name** IKEEncrTransform

**SWS Item** [ECUC\_IKE\_00030]

**Parent Container** IKEEncrTransform

**Type** EcucIntegerParamDef

**Parameter Name** IKEKeyLength

**Multiplicity** 1

**Range** 0 .. 255

**Default value** 16

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Container for configuration of Encryption Algorithm Transform.

**Description** The key length of the encryption algorithm in bytes.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parent Container** IKETransforms

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

361 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Default value** IKE\_TRANSFORM\_ENCR\_AES\_CBC

**SWS Item** [ECUC\_IKE\_00029]

**Parameter Name** IKETransformId

**Multiplicity** 1

**Range**

**Parent Container** IKEEncrTransform

**Description** Encryption Algorithm Transform ID.

IKE\_TRANSFORM\_ENCR\_3DES --

IKE\_TRANSFORM\_ENCR\_3IDEA --

IKE\_TRANSFORM\_ENCR\_AES\_CBC --

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_12 --

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_16 --

IKE\_TRANSFORM\_ENCR\_AES\_CCM\_8 --

IKE\_TRANSFORM\_ENCR\_AES\_CTR --

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_12 --

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_16 --

IKE\_TRANSFORM\_ENCR\_AES\_GCM\_8 --

IKE\_TRANSFORM\_ENCR\_BLOWFISH --

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CBC --

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_12 --

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_16 --

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CCM\_8 --

IKE\_TRANSFORM\_ENCR\_CAMELLIA\_CTR --

IKE\_TRANSFORM\_ENCR\_CAST --

POLY1305 --

IKE\_TRANSFORM\_ENCR\_DES --

IKE\_TRANSFORM\_ENCR\_DES\_IV32 --

IKE\_TRANSFORM\_ENCR\_DES\_IV64 --

IKE\_TRANSFORM\_ENCR\_IDEA --

IKE\_TRANSFORM\_ENCR\_RC5 --

IKE\_TRANSFORM\_ENCR\_CHACHA20\_

**Type** EcucEnumerationParamDef

**Pre-compile time** X

**Link time** --

**Post-build time** --

**Pre-compile time** X

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** The referenced Csm job is used for the execution of the CsmDecrypt primitive needed for this transform.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

362 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The referenced Csm job is used for the execution of the CsmEncrypt

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00031]

**Parameter Name** IKEEncryptJobRef

**Parent Container** IKEEncrTransform

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00032]

**Parameter Name** IKEDecryptJobRef

**Parent Container** IKEEncrTransform

**Type** Symbolic name reference to CsmJob

**Class**

AUTOSAR CP R22-11

All Variants

All Variants

363 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

primitive needed for this transform.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Multiplicity** 

**Class**

+parameter

IKE\_TRANSFORM\_AUTH\_HMAC\_MD5\_96: EcucEnumerationLiteralDef

+destination

+destination

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

IKEGenerateJobRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+reference

IKEVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

> IKE\_TRANSFORM\_AUTH\_HMAC\_SHA1\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_DES\_MAC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_KPDK\_MD5: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_AES\_XCBC\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_MD5\_128: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA1\_160: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_AES\_CMAC\_96: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_256\_128: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_384\_192: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA2\_512\_256: EcucEnumerationLiteralDef

**Pre-compile time** X All Variants

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

364 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Description** Container for configuration of Integrity Algorithm Transform.

IKEIntegTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_AUTH\_AES\_CMAC\_96

<span id="page-363-0"></span>**10.2.74 IKEIntegTransform**

**SWS Item** [ECUC\_IKE\_00027]

**Container Name** IKEIntegTransform

**Parent Container** IKETransforms

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

AUTOSAR CP R22-11

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

365 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**Class**

**Range**

**SWS Item** [ECUC\_IKE\_00037]

**Parent Container** IKEIntegTransform

**Description** Integrity Algorithm Transform ID.

IKE\_TRANSFORM\_AUTH\_AES\_CMAC\_96 --

IKE\_TRANSFORM\_AUTH\_AES\_XCBC\_96 --

IKE\_TRANSFORM\_AUTH\_DES\_MAC --

IKE\_TRANSFORM\_AUTH\_HMAC\_MD5\_128 --

IKE\_TRANSFORM\_AUTH\_HMAC\_MD5\_96 --

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA1\_160 --

IKE\_TRANSFORM\_AUTH\_HMAC\_SHA1\_96 --

SHA2\_256\_128 --

SHA2\_384\_192 --

SHA2\_512\_256 --

IKE\_TRANSFORM\_AUTH\_KPDK\_MD5 --

**Pre-compile time** X

**Link time** --

**Post-build time** --

**Pre-compile time** X

**Link time** --

**Post-build time** --

IKE\_TRANSFORM\_AUTH\_HMAC\_

IKE\_TRANSFORM\_AUTH\_HMAC\_

IKE\_TRANSFORM\_AUTH\_HMAC\_

**Default value** IKE\_TRANSFORM\_AUTH\_AES\_CMAC\_96

**Type** EcucEnumerationParamDef

**Parameter Name** IKETransformId

AUTOSAR CP R22-11

All Variants

All Variants

366 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Post-build time** --

**Value Configuration Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_IKE\_00036]

**Parameter Name** IKEGenerateJobRef

**Parent Container** IKEIntegTransform

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00035]

**Parameter Name** IKEVerifyJobRef

**Multiplicity** 1

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Parent Container** IKEIntegTransform

**Type** Symbolic name reference to CsmJob

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Description** The referenced Csm job is used for the execution of the CsmMac Generate primitive needed for this transform.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** The referenced Csm job is used for the execution of the CsmMacVerify

primitive needed for this transform.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

IKE\_TRANSFORM\_PRF\_HMAC\_MD5: EcucEnumerationLiteralDef

+destination

IKE\_TRANSFORM\_PRF\_HMAC\_SHA1: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_TIGER: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_AES128\_XCBC: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_256: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_384: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_512: EcucEnumerationLiteralDef

IKE\_TRANSFORM\_PRF\_AES128\_CMAC: EcucEnumerationLiteralDef

367 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** Container for configuration of Pseudorandom Function Transform.

**Class Link time** --

IKEJobRef: EcucReferenceDef requiresSymbolicNameValue = true

**Scope / Dependency** scope: local

**No Included Containers**

IKEPrfTransform: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

IKETransformId: EcucEnumerationParamDef defaultValue = IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_256

<span id="page-366-0"></span>**10.2.75 IKEPrfTransform**

**SWS Item** [ECUC\_IKE\_00026]

**Container Name** IKEPrfTransform

**Parent Container** IKETransforms

**Post-Build Variant Multiplicity** false

+parameter

**Post-build time** --

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

AUTOSAR CP R22-11

CsmJobId: EcucIntegerParamDef min = 0 max = 4294967295 symbolicNameValue = true *(from Csm)*

+parameter

**Pre-compile time** X All Variants

IKE\_TRANSFORM\_PRF\_AES128\_CMAC --

IKE\_TRANSFORM\_PRF\_AES128\_XCBC --

IKE\_TRANSFORM\_PRF\_HMAC\_MD5 --

IKE\_TRANSFORM\_PRF\_HMAC\_SHA1 --

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_256 --

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_384 --

IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_512 --

IKE\_TRANSFORM\_PRF\_HMAC\_TIGER --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

368 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Multiplicity Configuration** 

**Configuration Parameters**

**SWS Item** [ECUC\_IKE\_00033]

**Parameter Name** IKETransformId

**Parent Container** IKEPrfTransform

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00034]

**Parameter Name** IKEJobRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Pseudorandom Function Transform ID.

**Default value** IKE\_TRANSFORM\_PRF\_HMAC\_SHA2\_256

**Type** EcucEnumerationParamDef

**Class**

**Range**

369 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

+destination

+reference

IKEIssuerCertificateRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

KEIdentityCertificateRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination +reference

**Parent Container** IKEPrfTransform

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

+parameter

+parameter

+reference

+subContainer

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

IKECertificates: EcucParamConfContainerDef

**Multiplicity** 

**Class**

**Description** The referenced Csm job is used for the execution of the CsmMac Generate primitive needed for this transform.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

IKECertificateBufferRef: EcucReferenceDef lowerMultiplicity = 2 upperMultiplicity = 2 requiresSymbolicNameValue = true

IKECertificate: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 65534

IKEMaxSubjectNameSize: EcucIntegerParamDef min = 32 max = 1024 defaultValue = 256

IKEMaxPublicKeyLength: EcucIntegerParamDef min = 64 max = 4096 defaultValue = 96

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AUTOSAR CP R22-11

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from Csm)*

min = 0 max = 4294967295 *(from Csm)*

+parameter

+destination

370 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Description** The maximum size of the Subject Name field in certificates.

<span id="page-369-0"></span>**10.2.76 IKECertificates**

**Parent Container** IKE

**Configuration Parameters**

**Multiplicity** 1

**Default value** 96

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_IKE\_00041]

**Parent Container** IKECertificates

**Parameter Name** IKEMaxSubjectNameSize

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Range** 64 .. 4096

**SWS Item** [ECUC\_IKE\_00005]

**Description** Container for configuration of IKE certificates.

**Description** The maximum length of the public key in a certificate. Choose 64 for ECDSA-256, 96 for ECDSA-384, etc.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Container Name** IKECertificates

**SWS Item** [ECUC\_IKE\_00042]

**Parent Container** IKECertificates

**Parameter Name** IKEMaxPublicKeyLength

**Type** EcucIntegerParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** The referenced keys are used as buffers for temporarily storing the

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

peer certificates.

**Type** Symbolic name reference to CsmKey

371 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Type** EcucIntegerParamDef

**Range** 32 .. 1024

**Default value** 256

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00043]

**Parent Container** IKECertificates

**Multiplicity** 2

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**Container Multiplicity Scope / Dependency**

**Post-Build Variant** 

**Class**

**Parameter Name** IKECertificateBufferRef

**Multiplicity Configuration Class**

**Value Configuration Class**

Container for configuration of an identity certificate and its issuer certificate. Use this container to configure a valid chain of certificates.

Container for configuration of an identity certificate and its issuer certificate. Use this container to configure a valid chain of certificates. The top-level

The referenced certificate is the Issuer Certificate. The Issuer Certificate is used to identifiy the certificate authority (CA) which is the issuer of the Identity Certificate. The associated public key is used for verification of the certificate.

**Pre-compile time** X All Variants

certificate must be a self-signed certificate.

**Link time** --

**Post-build time** --

The top-level certificate must be a self-signed certificate.

372 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

**Link time** --

**Pre-compile time** X All Variants

**Name**

IKE-

**Description**

**Multiplicity Configuration** 

**Description**

**Multiplicity** 1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**SWS Item** [ECUC\_IKE\_00045]

**Parent Container** IKECertificate

**Parameter Name** IKEIssuerCertificateRef

**Type** Reference to IKECertificate

Certificate 2..65534

<span id="page-371-0"></span>**10.2.77 IKECertificate**

**SWS Item** [ECUC\_IKE\_00044]

**Container Name** IKECertificate

**Parent Container** IKECertificates

373 of 373 Document ID 617: AUTOSAR\_SWS\_TcpIp

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**Class Post-build time** --

**Pre-compile time** X All Variants

**Description** The referenced key is the Identity Certificate which is used to identifiy an entity and to associate that identiy with a public key.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_IKE\_00046]

**Parent Container** IKECertificate

**Multiplicity** 1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-372-0"></span>**10.3Published Information**

**Multiplicity** 

**Class**

**Parameter Name** KEIdentityCertificateRef

**Type** Symbolic name reference to CsmKey