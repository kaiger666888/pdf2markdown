**Document Title** Requirements on MACsec

**Document Change History**

1 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

• No content changes

• No content changes

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1065

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.1 Motivation](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.2 Functional elements](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.2 Functional Requirements](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1 Standards to support](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.2 Common Requirements](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.3 Requirements on MACsec Protocol](#page-16-0) . . . . . . . . . . . . . . . 17 [4.2.4 Requirements on MKA Protocol](#page-20-0) . . . . . . . . . . . . . . . . . 21 [4.2.5 Cryptography for MACsec and MKA](#page-22-0) . . . . . . . . . . . . . . . 23 [4.2.6 Requirements for MACsec capable hardware](#page-26-0) . . . . . . . . . . 27 [4.2.7 Additions to Standards](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [4.3 Non-Functional Requirements \(Qualities\)](#page-28-0) . . . . . . . . . . . . . . . . . . 29

[5 Requirements Tracing](#page-29-0) 30

[6 References](#page-30-0) 31

[A Change history of AUTOSAR traceable items](#page-31-0) 32

3 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-31-1)

[6.1 Related standards and norms](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [6.1.1 IEEE](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[lease R24-11](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [A.1.1 Added Requirements in R24-11](#page-31-2) . . . . . . . . . . . . . . . . . 32 [A.1.2 Changed Requirements in R24-11](#page-31-3) . . . . . . . . . . . . . . . . 32 [A.1.3 Deleted Requirements in R24-11](#page-31-4) . . . . . . . . . . . . . . . . . 32

[4.1.2.1 Authentication of participants](#page-10-0) . . . . . . . . . . . . . . 11 [4.1.2.2 Session negotiation](#page-11-0) . . . . . . . . . . . . . . . . . . . 12 [4.1.2.3 Secure communication](#page-11-1) . . . . . . . . . . . . . . . . . . 12

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2 Requirements Guidelines](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.1 Requirements quality](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . 5 [2.2.2 Requirements identification](#page-4-4) . . . . . . . . . . . . . . . . . . . . 5 [2.2.3 Requirements status](#page-4-5) . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

<span id="page-3-0"></span>**1 Scope of Document**

dation. The motivation is to specify the usage of:

• IEEE 802.1AE (also known as MACsec) protocol.

This document specifies requirements on MACsec protocols in the AUTOSAR Foun-

4 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

• MACsec Key Agreement protocol (standardized in IEEE 802.1X).

<span id="page-4-0"></span>**2 Conventions to be used**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

<span id="page-4-1"></span>**2.1 Document Conventions**

<span id="page-4-2"></span>**2.2 Requirements Guidelines**

<span id="page-4-4"></span>**2.2.2 Requirements identification**

<span id="page-4-3"></span>**2.2.1 Requirements quality**

<span id="page-4-5"></span>**2.2.3 Requirements status**

([\[1\]](#page-30-3)).

Traceability ([\[1\]](#page-30-3)).

No content.

No content.

No content.

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR Glossary [\[2\]](#page-30-4).

CA Secure Connectivity Association CAK Secure Connectivity Association Key

KaY MAC Security Key Agreement Entity MACsec Media Access Control Security

MPDU MACsec Protocol Data Unit

SAI Secure Association Identifier SAK Secure Association Key SC Secure Channel

SCI Secure Channel Identifier SecTAG MAC Security TAG SecY MAC Security Entity SL Short Length

SSCI Short Secure Channel Identifier

PAE Port Access Entity PN Packet Number

MKA MACsec Key Agreement protocol (IEEE Std 802.1X)

SA Secure Association or Source Address, as applicable

MKPDU MACsec Key Agreement Protocol Data Unit

**Abbreviation / Acronym: Description:** AN Association Number

DA Destination Address ICV Integrity Check Value

The glossary below includes acronyms and abbreviations relevant to this document

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

6 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

<span id="page-6-0"></span>**4 Requirements Specification**

integrity for media access independent protocols.

and includes the following additional fields:

**–** Message authentication code (ICV).

nected via unidirectional Secure Channels.

cryption Standard cipher with 128-bit key)

**–** GCM-AES-256 using a 256-bit key is supported

**–** Security Tag, which is an extension of the EtherType.

<span id="page-6-1"></span>**4.1 Functional Overview**

to the client. The standard defines:

to support at least two).

cols.

This chapter describes all requirements driving the work to define the MACsec proto-

IEEE 802.1AE (also known as MACsec) is a network security standard that operates at the medium access control layer and defines connectionless data confidentiality and

The 802.1AE standard specifies the implementation of MAC Security Entities (SecY), which are part of the stations attached to the same LAN, providing secure MAC service

• MACsec frame format, which is a valid Ethernet frame with a specific EtherType

• Secure Connectivity Associations (CAs) that represent groups of stations con-

• Security Associations (SAs) within each Secure Channel. Each association uses its own key (SAK). More than one association is permitted within the channel for the purpose of key change without traffic interruption (standard requires devices

• A default cipher suite of GCM-AES-128 (Galois/Counter Mode of Advanced En-

**Figure 4.1: MACsec frame layout**

7 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

MACsec allows unauthorized LAN connections to be identified and excluded from communication within the network. In common with IPsec and TLS, MACsec defines a security infrastructure to provide data confidentiality, data integrity, and data origin au-

By assuring that a frame comes from the station that claimed to send it (this might require additional mechanisms), MACsec can even mitigate attacks on Layer 2 protocols that cannot be protected otherwise. A scenario in which MACsec protects a layer 2 attack, is in case an intruder installs a device in the cable harness to launch a

In order to recognize participants belonging to the same Secure Connectivity Association (CAs), establish Secure Channels, and maintain them alive, the participants on the communication make use of the MACsec Key Agreement protocol (MKA). This protocol

AUTOSAR supports actually several protocols to establish a secure communication channel which provide data confidentiality, data integrity and data origin authentication

The TLS protocol aims primarily to provide privacy and data integrity between two communication peers. If more than two communication peers need to exchange data in integrity protected way, for each peer connection an own TLS connection must be setup. TLS is application protocol independent; higher-level protocols can layer on top of TLS transparently. TLS needs for each application-based session an own setup connection, which leads to a resource overhead. Each session needs an own database entry for the negotiated key, the session status, and other organizational information.

To avoid the overhead introduced by the large number of required TLS connections it is possible to push the secure communication channel one level down, to the IP layer. To secure the IP layer IPsec was introduced. IPsec includes protocols for establishing mutual authentication between hosts at the beginning of a session and negotiation of cryptographic keys to use during the session. IPsec can protect data flows between a pair of hosts (host-to-host), between a pair of security gateways (network-to-network), or between a security gateway and a host (network-to-host). IPsec uses cryptographic security services to protect communications over Internet Protocol (IP) networks. It supports network-level peer authentication, data-origin authentication, data integrity,

The advantage of IPsec, compared to TLS, is the reduced overhead, because IPsec combines all secure application channels to a single secure channel. However, IPsec has a negative impact in the typical automotive use case. Since IPsec connects on a host-to-host level and in the automotive world it is sometimes not possible to use

8 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

data confidentiality (encryption), and replay protection (RFC 4301).

is described and specified in the IEEE 802.1X standard.

over Ethernet (e.g. IPsec, TLS, SecOC).

thentication.

man-in-the-middle attack.

<span id="page-7-0"></span>**4.1.1 Motivation**

the Internet model, as the connectivity between hosts is higher. Here, the numbers of connections will also increase the resources and key negotiations time by power of two when an additional peer joins the secure communication network. Avoiding this overhead again is possible pushing the secure channel one level down, to the MAC layer. With security on the MAC layer, protocols not based on IP as well as protocols

The goal is to introduce the IEEE 802.1AE (MACsec) solution to reduce overhead in a meshed network layout and to reduce the timing issue during key negotiation by reducing the number of peers (peer per Ethernet port instead of peer per UDP/TCP

Implementing the MACsec protocol in the AUTOSAR platform provides options to establish secure communication channels between network nodes with confidentiality and/or integrity. This document deals with the realization of the functionality either in a MACsec aware hardware (PHY or specific controller) and MACsec software solution,

In the AUTOSAR Classic Platform an adaption of the MAC layer is needed to implement

The standards related with MACsec ([\[3,](#page-30-5) IEEE-802.1AE-2018] and [\[4,](#page-30-6) IEEE-802.1X-

• MAC Security Entities (SecYs): The SecY defines and identifies the authentic partners. A SecY implements the secure MAC Service to its clients. The MAC Security Entity is responsible of integrity protecting/validating and, if required, encrypt/decrypt to provide user data confidentiality. The SecY can be a SW or a

• Port Access Entities (PAEs): The PAE provides mutual authentication of participants belonging to a secure Connectivity Association (CA), and agrees the cryptographic keys and related parameters to meet the requirements of the SecY.

• MAC Security Key Agreement Entities (KaYs): The KaY is the responsible for MKA within the PAE, it serves to setup a Secure Channel via a key agreement

• Secure Channel (SC): Stores various configuration parameters, such as whether

• Secure Association (SA): Security relationship under a Secure Channel. Each SA supports a different key. A Secure Channel supports several consecutive SAs to allow exchanging Keys without terminating the established Secure Channel.

9 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

to perform replay protection, or whether to enable encryption.

• MKPDU: MACsec Key Agreement Protocol Data Units.

using multicast can be protected.

the IEEE 802.1AE solution.

<span id="page-8-0"></span>**4.1.2 Functional elements**

HW implementation.

port) and avoiding higher network stack layers.

2020]) define the following functional elements:

and monitors it during its life cycle.

and the interoperability of the different solutions with each other.

• MACsec Protocol Data Units (MPDU): Defines the frame layout, which resides in

• Participant: The personification of a single KaY's participation in a given MKA instance. It transmits and receives MKPDUs protected by keys derived from a single given CAK and identified by a Connectivity Association Key Name (CKN).

• Key Server: Authenticated participant which generates and distributes the Secure Association Key to use in a Secure Channel. This participant decides the cipher

• Secure Connectivity Association Key (CAK): Secret key possessed by members of a given CA. The CAK is identified by its respective secure Connectivity Asso-

• Integrity Check Value Key (ICK): Key derived from the respective CAK and used

• Key Encrypting Key (KEK): Key derived from the respective CAK and used to

• Secure Association Key (SAK): Key used by the MACsec Entity (SecY) to integrity protect/validate and/or encrypt/decrypt MPDUs belonging to an specific Secure Association. The SAK is generated by one MKA participant (Key Server) and

10 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

• Peer: Authenticated participant which does not possess the Key Server role.

The following keys are required for the MACsec and MKA communication:

to transmit/validate Integrity protected MKPDUs.

encrypt/decrypt a Secure Association Key (SAK).

distributed during the MKA sequence.

the MAC layer (ISO/OSI layer 2).

suites to use.

ciation Key Name (CKN).

The following terms identify roles within the protocol scenarios:

<span id="page-10-1"></span>**Figure 4.2: MACsec Key Agreement sequence with pre-shared key**

During the first phase of the MKA sequence, the MKA Entity (KaY) identifies other

In the current version of this document, only pre shared keys authentication is

The participants of the MKA communication will identify and authenticate each other based on the CKN and ICV of the MKPDUs exchanged. Once a participant can successfully identify and authenticate another participant belonging to the same CA, the member identifier of the other participant is included in its transmitted "Potential

11 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

supported and the participants possess fixed roles in the MKA sequence.

As depicted in [Figure](#page-10-1) [4.2,](#page-10-1) the MKA protocol consists of three phases:

1. Authentication of participants.

<span id="page-10-0"></span>**4.1.2.1 Authentication of participants**

participants belonging to its configured CA.

2. Session negotiation.

Peer List".

3. Secure communication.

If a participant recognizes another one and it is listed in the others "Potential peer List", it will mark it as Live participant. The Member Identifier of the other participant will be

In the current version of this document, dynamic election of the Key Server member is not supported, and therefore each participant will currently configure in advance its

The participants can share the supported cipher suites by means of the "MACsec Cipher Suites Announcement". The participant with the Key Server role will select a

Both participants shall communicate the readiness to transmit and receive MACsec

During the Secure Channel life time, it is possible to distribute new SAKs (and therefore create a new SA) without a communication interruption. The participants can also

In case a cipher suite with Extended Packet Number (XPN) is selected, additional parameter sets are exchanged during the Secure Channel life time to keep the channel

After the identification, mutual authentication, distribution of keys, and installation of keys, the secure communication can start based on the parameters exchanged in the

12 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

cipher suite and generate and distribute a Secure Association Key accordingly.

protected PDUs with the "MACsec SAK Use" parameter set.

included in the transmitted "Live Peer List".

detect if the communication partner is alive.

<span id="page-11-0"></span>**4.1.2.2 Session negotiation**

role in the communication.

information up-to-date.

previous phases.

<span id="page-11-1"></span>**4.1.2.3 Secure communication**

<span id="page-12-0"></span>**4.2 Functional Requirements**

<span id="page-12-2"></span>**[FO\_RS\_MACsec\_00001] MACsec Protocol support**

*Rationale:* To enable secure communication over MAC

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

IEEE-802.1X-2020]

*Use Case:* In-vehicle secure communication

IEEE 802.1X

*Rationale:* To enable secure communication over MAC

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Description:* MACsec shall be supported as specified in [\[3,](#page-30-5) IEEE-802.1AE-2018]

<span id="page-12-3"></span>**[FO\_RS\_MACsec\_00002] MACsec Key Agreement Protocol support**

The MKA version to use shall be version 3.

MACsec Key Agreement (MKA) shall be supported as specified in [\[4,](#page-30-6)

13 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

<span id="page-12-1"></span>**4.2.1 Standards to support**

*Status:* DRAFT

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

d

c

d

c

<span id="page-13-0"></span>**4.2.2 Common Requirements**

*Status:* DRAFT

*Rationale:* Support of MACsec

*Use Case:* In-vehicle secure communication

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

*AppliesTo:* CP, AP

*Status:* DRAFT

<span id="page-13-1"></span>**[FO\_RS\_MACsec\_00003] Using MACsec on external communication links**

The implementation of MKA shall be able to send and receive MKA traffic as

The implementation shall be able to monitor and configure MACsec operation following [\[3,](#page-30-5) IEEE-802.1AE-2018] on or through all selected external ports, i.e.,

The selection of ports to use MKA upon shall be realized via configuration.

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

defined in [\[4,](#page-30-6) IEEE-802.1X-2020].

ports connecting to other peers.

IEEE 802.1AE, IEEE 802.1X

*Upstream requirements:* [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

unprotected.

*Use Case:* In-vehicle secure communication

–

<span id="page-13-2"></span>**[FO\_RS\_MACsec\_00004] Configure which Ethernet ports use MACsec**

*Description:* The configuration of which Ethernet port uses MACsec shall be supported. *Rationale:* Allow to select which Ethernet ports are MACsec protected and which are

14 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

<span id="page-14-0"></span>**[FO\_RS\_MACsec\_00005] MACsec status control**

*Upstream requirements:* [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Rationale:* Activation and deactivation of MACsec.

*Upstream requirements:* [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Use Case:* In-vehicle secure communication

–

IEEE-802.1X-2020] Standards.

IEEE 802.1X

*Description:* The implementation of MKA shall provide an option to control the MACsec state

*Use Case:* Control of the MACsec status during production or maintenance.

<span id="page-14-1"></span>**[FO\_RS\_MACsec\_00006] MACsec support for Adaptive AUTOSAR Platform**

*Description:* The Adaptive AUTOSAR Platform's Operating System shall provide

mechanisms to configure the MACsec related resources.

15 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

In order to assure the correct setup and configuration of MACsec within Adaptive AUTOSAR Platform according to [\[3,](#page-30-5) IEEE-802.1AE-2018] and [\[4,](#page-30-6)

of the interfaces. Activation, deactivation of MACsec on a network interface.

*Status:* DRAFT

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

*Supporting Material:*

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* AP

<span id="page-15-0"></span>**[FO\_RS\_MACsec\_00007] Configuration of unprotected traffic (for Software-**

<span id="page-15-1"></span>**[FO\_RS\_MACsec\_00008] Configuration of unprotected traffic (for Hardware-**

time of the Transceiver, Eth Controller, and Switch.

16 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

*Rationale:* Enables the ports to support secure and insecure communication

*Use Case:* Simultaneous In-vehicle secure and insecure communication

The MACsec capable HW shall provide a mechanism to configure rules to bypass MACsec for incoming and outgoing traffic based on EtherType and/or

All traffic not configured as bypassed traffic shall be processed by the MACsec Entity or dropped. This configuration shall be supported at initial configuration

*Rationale:* Enables the ports to support secure and insecure communication

*Use Case:* Simultaneous In-vehicle secure and insecure communication

The MACsec Entity shall provide a mechanism to configure rules to bypass MACsec for incoming and outgoing traffic based on EtherType and/or VLAN-ID. All traffic not configured as bypassed traffic shall be processed by the MACsec entity or dropped. This configuration shall be supported at initial configuration

**based MACsec)**

*Description:*

*Supporting Material:*

**based MACsec)**

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

d

c

d

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

time of the ports.

simultaneously.

*Upstream requirements:* [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

VLAN-ID.

–

simultaneously.

–

All MACsec Entities (SW or HW) shall support status counters for the following

• Additionally all the port statistics required by [\[3,](#page-30-5) IEEE-802.1AE-2018].

information, which may be attached to IDSM functionality: • Dropped frames because of incorrect ICV per port.

[\[5,](#page-30-7) RS\_IntrusionDetectionSystem], [\[3,](#page-30-5) IEEE-802.1AE-2018]

• Unsuccessful MKA sequence per peer.

*Rationale:* Monitoring of the MACsec channels statuses and statistics.

*Use Case:* Monitoring of the MACsec channels statuses and statistics.

<span id="page-16-1"></span>**[FO\_RS\_MACsec\_00010] Support of integrity and confidentiality**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Rationale:* Configurable protection depending on needs.

IEEE 802.1AE

*Use Case:* Integrity protection or confidentiality support for links.

*Description:* The MACsec Entity (SW or HW) shall support "Integrity only" as well as "Integrity with Confidentiality" for all supported ciphers.

17 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

<span id="page-16-2"></span>**[FO\_RS\_MACsec\_00009] MACsec Security Events**

*Status:* DRAFT

d

*Description:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

<span id="page-16-0"></span>**4.2.3 Requirements on MACsec Protocol**

*Upstream requirements:* [RS\\_Main\\_00491](#page-29-4)

<span id="page-17-0"></span>**[FO\_RS\_MACsec\_00011] MAC Security TAG**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

• TAG Control Information (TCI)

• Secure Channel Identifier (SCI) - Optional

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Description:* MACsec Entity (SW or HW) shall support MACsec EtherType as defined in [\[3,](#page-30-5)

18 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

• Association Number (AN)

• Short Length (SL) • Packet Number (PN)

MACsec Entity (SW or HW) shall support MAC Security TAG (SecTAG) as

defined in [\[3,](#page-30-5) IEEE-802.1AE-2018]. The SecTAG shall convey:

*Status:* DRAFT

*Rationale:* Support of MACsec

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

<span id="page-17-1"></span>**[FO\_RS\_MACsec\_00012] MACsec EtherType**

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

IEEE-802.1AE-2018].

d

*Description:*

*Supporting Material:*

c

d

c

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

*Rationale:* Support of MACsec

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

<span id="page-18-0"></span>**[FO\_RS\_MACsec\_00017] Support of Extended Packet Number (XPN)**

Number (XPN) as defined in [\[3,](#page-30-5) IEEE-802.1AE-2018].

MKA module and MACsec Entity (SW or HW) shall support Extended Packet

The MKA module and MACsec Entity (SW or HW) shall support Secure

Channel Identifier (SCI), as defined in [\[3,](#page-30-5) IEEE-802.1AE-2018]. The SCI may be encoded in the SecTAG if SCI is required to be sent.

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

The XPN extends the PN to 64 bits.

<span id="page-18-1"></span>**[FO\_RS\_MACsec\_00018] Secure Channel Identifier (SCI)**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Description:* MACsec Entity (SW or HW) shall support Secure Data as defined in [\[3,](#page-30-5)

5

19 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

*Status:* DRAFT

*Rationale:* Support of MACsec

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

d

c

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

*Rationale:* Support of MACsec

*Use Case:* In-vehicle secure communication

<span id="page-18-2"></span>**[FO\_RS\_MACsec\_00019] Secure Data**

*Status:* DRAFT

*Rationale:* Support of MACsec

*Dependencies:* –

IEEE 802.1AE

IEEE-802.1AE-2018].

4

MACsec Entity (SW or HW) shall support Integrity Check Value (ICV) as

The ICV length depends on the used cipher suite but is not less than 8 octets

Note that with the currently supported cipher suites, the transmitted ICV is

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

<span id="page-19-0"></span>**[FO\_RS\_MACsec\_00020] Integrity Check Value (ICV)**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

defined in [\[3,](#page-30-5) IEEE-802.1AE-2018].

<span id="page-19-1"></span>**[FO\_RS\_MACsec\_00021] Protect function in software solution**

IEEE-802.1AE-2018].

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Rationale:* Valid in case Software based MACsec configuration is needed.

*Description:* MACsec Entity (SW) shall support a protect function as specified in [\[3,](#page-30-5)

20 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

and not more than 16 octets.

always 16 octets.

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

*AppliesTo:* CP, AP

*Status:* DRAFT

c

d

c

d

c

*AppliesTo:* CP, AP

*Status:* DRAFT

*Rationale:* Support of MACsec

<span id="page-20-1"></span>**[FO\_RS\_MACsec\_00022] Validation function in software solution**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Rationale:* Valid in case software based MACsec configuration is needed.

IEEE-802.1AE-2018].

*Use Case:* In-vehicle secure communication

<span id="page-20-0"></span>**4.2.4 Requirements on MKA Protocol**

*Status:* DRAFT

*Rationale:* Support of MKA

<span id="page-20-2"></span>**[FO\_RS\_MACsec\_00023] Support of MKA Packets**

IEEE-802.1X-2020].

*Use Case:* In-vehicle secure communication

IEEE 802.1X

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

The MKA implementation shall support the Port Access Entity EtherType and

the MACsec Key Agreement (MKA) Packet Type as defined in [\[4,](#page-30-6)

21 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

IEEE 802.1AE

*Description:* MACsec Entity (SW) shall support a validation function as specified in [\[3,](#page-30-5)

*Status:* DRAFT

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

<span id="page-21-0"></span>**[FO\_RS\_MACsec\_00024] Pre-shared key support**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Use Case:* Authentication of participants based on pre-shared keys.

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Rationale:* Authentication of participants based on pre-shared keys.

*Description:* It shall be possible to select the CAK and/or derived keys (i.e. ICK and KEK)

22 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

using the CKN transported in MKA by the peer.

[\[4,](#page-30-6) IEEE-802.1X-2020]

<span id="page-21-1"></span>**[FO\_RS\_MACsec\_00025] Key selection via CKN**

*Use Case:* Mutual authentication of participants.

[\[4,](#page-30-6) IEEE-802.1X-2020]

*Description:* The MKA implementation shall support standardized authentication based on a

Connectivity Association pre-shared key (CAK).

*Status:* DRAFT

*Rationale:* Support of MKA

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

*AppliesTo:* CP, AP

*Status:* DRAFT

*Supporting Material:*

d

c

d

c

<span id="page-22-0"></span>**4.2.5 Cryptography for MACsec and MKA**

*Status:* DRAFT

*Rationale:* Support of MACsec

*Use Case:* In-vehicle secure communication

key length.

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

*Rationale:* Support of MACsec

*Dependencies:* –

*AppliesTo:* CP, AP

*Supporting Material:*

IEEE 802.1AE

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

*Supporting Material:*

d

c

d

c

**length**

<span id="page-22-1"></span>**[FO\_RS\_MACsec\_00026] GCM-based cipher support**

in [\[3,](#page-30-5) IEEE-802.1AE-2018].

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Description:* The MACsec implementation shall support the GCM-based ciphers as defined

<span id="page-22-2"></span>**[FO\_RS\_MACsec\_00027] Support of AES ciphers with at least 128 bits of key**

*Description:* The MACsec implementation shall support AES ciphers with at least 128 bits of

23 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

<span id="page-23-0"></span>**[FO\_RS\_MACsec\_00028] Support of AES ciphers with 256 bits of key length**

*Description:* The MACsec implementation shall support AES ciphers with 256 bits of key

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

<span id="page-23-1"></span>**[FO\_RS\_MACsec\_00029] Support of Key Encryption Key (KEK)**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

<span id="page-23-2"></span>**[FO\_RS\_MACsec\_00030] Support of Integrity Check Value Key (ICK)**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

The MKA implementation shall support a KEK per MKA instance.

The MKA implementation shall support an ICK per MKA instance.

Key Derivation Function as defined in [\[4,](#page-30-6) IEEE-802.1X-2020].

5

24 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

The ICK is derived from the Connectivity Association Key (CAK) by using the

Key Derivation Function as defined in [\[4,](#page-30-6) IEEE-802.1X-2020].

The KEK is derived from the Connectivity Association Key (CAK) by using the

*Status:* DRAFT

length.

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

*Rationale:* Support of MACsec

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

*Rationale:* Support of MKA

*Use Case:* In-vehicle secure communication

IEEE 802.1X, RFC 3394

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

*Rationale:* Support of MKA

d

c

d

c

d

4

The MKA implementation shall use the Key Derivation Function as defined in [\[4,](#page-30-6) IEEE-802.1X-2020] and [\[6,](#page-30-8) RFC 3394], which uses an AES Cipher in CMAC

MACsec Entity (SW or HW) shall support the following ciphers suites:

GCM-AES is the standard algorithm for MACsec in [\[3,](#page-30-5) IEEE-802.1AE-2018].

*Use Case:* In-vehicle secure communication, Adaption of cipher-suite based on resources

25 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

*Use Case:* In-vehicle secure communication

IEEE 802.1X, RFC 3394

mode [\[7,](#page-30-9) RFC 4493].

*Use Case:* In-vehicle secure communication

• GCM-AES-128 • GCM-AES-256

• GCM-AES-XPN-128 • GCM-AES-XPN-256

*Dependencies:* In case of CP: [\[8,](#page-30-10) AUTOSAR\_RS\_Cryptography]

IEEE 802.1AE, IEEE 802.1X

*Dependencies:* In case of CP: [\[8,](#page-30-10) AUTOSAR\_RS\_Cryptography]

IEEE 802.1X, RFC 3394, RFC 4493

<span id="page-24-1"></span>**[FO\_RS\_MACsec\_00032] List of minimal supported cipher suites**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

<span id="page-24-0"></span>**[FO\_RS\_MACsec\_00031] Support of Key Derivation Function (KDF)**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*AppliesTo:* CP, AP

c

d

c

d

*AppliesTo:* CP, AP

*Status:* DRAFT

*Rationale:* Support of MKA

*AppliesTo:* CP, AP

*Status:* DRAFT

*Rationale:* Support of MACsec

<span id="page-25-0"></span>**[FO\_RS\_MACsec\_00033] Validation function for ICVs**

*Dependencies:* In case of CP: [\[8,](#page-30-10) AUTOSAR\_RS\_Cryptography]

IEEE 802.1AE, IEEE 802.1X

<span id="page-25-1"></span>**[FO\_RS\_MACsec\_00034] Generation function for ICVs**

*Dependencies:* In case of CP: [\[8,](#page-30-10) AUTOSAR\_RS\_Cryptography]

IEEE 802.1AE, IEEE 802.1X

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Use Case:* In-vehicle secure communication, Authentication of participants

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Use Case:* In-vehicle secure communication, Authentication of participants

*Description:* The MACsec Entity (HW or SW) and MKA implementation shall support a generation function for MACsec and MKA ICVs respectively.

<span id="page-25-2"></span>**[FO\_RS\_MACsec\_00035] Key Handling with combined HSM and MACsec func-**

5

26 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

It shall be supported that -on supporting hardware- session keys (SAKs) protected by AES Key Wrap can directly be installed from a HSM to a MACsec

*Description:* The MACsec Entity (HW or SW) and MKA implementation shall support a validation function for MACsec and MKA ICVs respectively.

*Status:* DRAFT

*Rationale:* Support of MACsec and MKA

*Rationale:* Support of MACsec and MKA

d

c

d

c

d

**tionality**

*Description:*

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*AppliesTo:* CP, AP

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514](#page-29-3)

*Rationale:* Support of MACsec

Entity (SecY).

*AppliesTo:* CP, AP

*Status:* DRAFT

4

<span id="page-26-1"></span>**[FO\_RS\_MACsec\_00036] Interframe gap configuration of Ethernet controller**

SecTAG (8-16 bytes) and ICV (16 bytes as specified in [\[3,](#page-30-5)

27 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

Systems with MACsec implemented by an external physical layer chip shall allow adjusting the interframe gap, to accommodate the additional MACsec

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

*Use Case:* In-vehicle secure communication

[\[6,](#page-30-8) RFC 3394]

<span id="page-26-0"></span>**4.2.6 Requirements for MACsec capable hardware**

IEEE-802.1AE-2018]).

*Use Case:* In-vehicle secure communication

IEEE 802.1AE

*Supporting Material:*

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*AppliesTo:* CP, AP

*Status:* DRAFT

*Rationale:* Support of MACsec

<span id="page-27-0"></span>**4.2.7 Additions to Standards**

*Status:* DRAFT

d

c

d

c

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* CP, AP

*Dependencies:* –

*AppliesTo:* CP, AP

*Status:* DRAFT

<span id="page-27-1"></span>**[FO\_RS\_MACsec\_00037] MACsec participants per link**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

Therefore, having exactly one peer.

the link, avoiding start-up delays.

<span id="page-27-2"></span>**[FO\_RS\_MACsec\_00038] MKA SC establishment retry phase**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

The MKA implementation shall support retry for the MKA sequence.

28 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

If a KaY instance cannot successfully identify or successfully establish a SC with any participant in the Link, it should retry the MKA sequence following a per configuration parametrized *retry base delay with Exponential Back-off* until a *retry cyclic delay* in ms. (e.g. 20ms, 40ms, 80ms, 160ms, 320ms, 500ms,

*Use Case:* In-vehicle secure communication

500ms, ...).

*Use Case:* In-vehicle secure communication

–

*Rationale:* Delayed start-up times of participants

–

*Description:* The MKA implementation shall assume exactly two participants per link.

This requirement permits a KaY instance to immediately continue with the MKA sequence after detecting an successfully authenticating another participant in

<span id="page-28-1"></span>**[FO\_RS\_MACsec\_00039] MKA rekey conditions**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-29-1) [RS\\_Main\\_00510,](#page-29-2) [RS\\_Main\\_00514](#page-29-3)

• After a configurable time span.

is more than 80% used.

<span id="page-28-0"></span>**4.3 Non-Functional Requirements (Qualities)**

29 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

*Rationale:* Configurable SAK rekey conditions.

*Use Case:* In-vehicle secure communication

–

The MKA implementation shall support rekey of SAKs as specified in [\[4,](#page-30-6) IEEE-802.1X-2020] and additionally in any of the following conditions:

• If the Packet Number space of one direction (reception and/or transmission)

*Status:* DRAFT

d

c

*Description:*

*Supporting Material:*

No content.

*Dependencies:* –

*AppliesTo:* CP, AP

[\[FO\\_RS\\_MACsec\\_00001\]](#page-12-2) [\[FO\\_RS\\_MACsec\\_00002\]](#page-12-3) [\[FO\\_RS\\_MACsec\\_00003\]](#page-13-1) [\[FO\\_RS\\_MACsec\\_00010\]](#page-16-1) [\[FO\\_RS\\_MACsec\\_00011\]](#page-17-0) [\[FO\\_RS\\_MACsec\\_00012\]](#page-17-1) [\[FO\\_RS\\_MACsec\\_00017\]](#page-18-0) [\[FO\\_RS\\_MACsec\\_00018\]](#page-18-1) [\[FO\\_RS\\_MACsec\\_00019\]](#page-18-2) [\[FO\\_RS\\_MACsec\\_00020\]](#page-19-0) [\[FO\\_RS\\_MACsec\\_00021\]](#page-19-1) [\[FO\\_RS\\_MACsec\\_00022\]](#page-20-1) [\[FO\\_RS\\_MACsec\\_00023\]](#page-20-2) [\[FO\\_RS\\_MACsec\\_00024\]](#page-21-0) [\[FO\\_RS\\_MACsec\\_00025\]](#page-21-1) [\[FO\\_RS\\_MACsec\\_00026\]](#page-22-1) [\[FO\\_RS\\_MACsec\\_00027\]](#page-22-2) [\[FO\\_RS\\_MACsec\\_00028\]](#page-23-0) [\[FO\\_RS\\_MACsec\\_00029\]](#page-23-1) [\[FO\\_RS\\_MACsec\\_00030\]](#page-23-2) [\[FO\\_RS\\_MACsec\\_00031\]](#page-24-0) [\[FO\\_RS\\_MACsec\\_00032\]](#page-24-1) [\[FO\\_RS\\_MACsec\\_00033\]](#page-25-0) [\[FO\\_RS\\_MACsec\\_00034\]](#page-25-1) [\[FO\\_RS\\_MACsec\\_00036\]](#page-26-1) [\[FO\\_RS\\_MACsec\\_00037\]](#page-27-1) [\[FO\\_RS\\_MACsec\\_00038\]](#page-27-2) [\[FO\\_RS\\_MACsec\\_00039\]](#page-28-1)

[\[FO\\_RS\\_MACsec\\_00003\]](#page-13-1) [\[FO\\_RS\\_MACsec\\_00004\]](#page-13-2) [\[FO\\_RS\\_MACsec\\_00005\]](#page-14-0) [\[FO\\_RS\\_MACsec\\_00006\]](#page-14-1) [\[FO\\_RS\\_MACsec\\_00007\]](#page-15-0) [\[FO\\_RS\\_MACsec\\_00008\]](#page-15-1) [\[FO\\_RS\\_MACsec\\_00010\]](#page-16-1) [\[FO\\_RS\\_MACsec\\_00011\]](#page-17-0) [\[FO\\_RS\\_MACsec\\_00012\]](#page-17-1) [\[FO\\_RS\\_MACsec\\_00017\]](#page-18-0) [\[FO\\_RS\\_MACsec\\_00018\]](#page-18-1) [\[FO\\_RS\\_MACsec\\_00019\]](#page-18-2) [\[FO\\_RS\\_MACsec\\_00020\]](#page-19-0) [\[FO\\_RS\\_MACsec\\_00021\]](#page-19-1) [\[FO\\_RS\\_MACsec\\_00022\]](#page-20-1) [\[FO\\_RS\\_MACsec\\_00023\]](#page-20-2) [\[FO\\_RS\\_MACsec\\_00024\]](#page-21-0) [\[FO\\_RS\\_MACsec\\_00025\]](#page-21-1) [\[FO\\_RS\\_MACsec\\_00026\]](#page-22-1) [\[FO\\_RS\\_MACsec\\_00027\]](#page-22-2) [\[FO\\_RS\\_MACsec\\_00028\]](#page-23-0) [\[FO\\_RS\\_MACsec\\_00029\]](#page-23-1) [\[FO\\_RS\\_MACsec\\_00030\]](#page-23-2) [\[FO\\_RS\\_MACsec\\_00031\]](#page-24-0) [\[FO\\_RS\\_MACsec\\_00032\]](#page-24-1) [\[FO\\_RS\\_MACsec\\_00033\]](#page-25-0) [\[FO\\_RS\\_MACsec\\_00034\]](#page-25-1) [\[FO\\_RS\\_MACsec\\_00036\]](#page-26-1) [\[FO\\_RS\\_MACsec\\_00037\]](#page-27-1) [\[FO\\_RS\\_MACsec\\_00038\]](#page-27-2)

[\[FO\\_RS\\_MACsec\\_00003\]](#page-13-1) [\[FO\\_RS\\_MACsec\\_00004\]](#page-13-2) [\[FO\\_RS\\_MACsec\\_00005\]](#page-14-0) [\[FO\\_RS\\_MACsec\\_00006\]](#page-14-1) [\[FO\\_RS\\_MACsec\\_00007\]](#page-15-0) [\[FO\\_RS\\_MACsec\\_00008\]](#page-15-1) [\[FO\\_RS\\_MACsec\\_00010\]](#page-16-1) [\[FO\\_RS\\_MACsec\\_00011\]](#page-17-0) [\[FO\\_RS\\_MACsec\\_00012\]](#page-17-1) [\[FO\\_RS\\_MACsec\\_00017\]](#page-18-0) [\[FO\\_RS\\_MACsec\\_00018\]](#page-18-1) [\[FO\\_RS\\_MACsec\\_00019\]](#page-18-2) [\[FO\\_RS\\_MACsec\\_00020\]](#page-19-0) [\[FO\\_RS\\_MACsec\\_00021\]](#page-19-1) [\[FO\\_RS\\_MACsec\\_00022\]](#page-20-1) [\[FO\\_RS\\_MACsec\\_00023\]](#page-20-2) [\[FO\\_RS\\_MACsec\\_00024\]](#page-21-0) [\[FO\\_RS\\_MACsec\\_00025\]](#page-21-1) [\[FO\\_RS\\_MACsec\\_00026\]](#page-22-1) [\[FO\\_RS\\_MACsec\\_00027\]](#page-22-2) [\[FO\\_RS\\_MACsec\\_00028\]](#page-23-0) [\[FO\\_RS\\_MACsec\\_00029\]](#page-23-1) [\[FO\\_RS\\_MACsec\\_00030\]](#page-23-2) [\[FO\\_RS\\_MACsec\\_00031\]](#page-24-0) [\[FO\\_RS\\_MACsec\\_00032\]](#page-24-1) [\[FO\\_RS\\_MACsec\\_00033\]](#page-25-0) [\[FO\\_RS\\_MACsec\\_00034\]](#page-25-1) [\[FO\\_RS\\_MACsec\\_00035\]](#page-25-2) [\[FO\\_RS\\_MACsec\\_00036\]](#page-26-1) [\[FO\\_RS\\_MACsec\\_00037\]](#page-27-1) [\[FO\\_RS\\_MACsec\\_00038\]](#page-27-2) [\[FO\\_RS\\_MACsec\\_00039\]](#page-28-1)

[\[FO\\_RS\\_MACsec\\_00039\]](#page-28-1)

<span id="page-29-0"></span>**5 Requirements Tracing**

<span id="page-29-1"></span>**[RS\_Main\_00280]** Standardized Automotive

**Requirement Description Satisfied by**

Communication Protocols

<span id="page-29-4"></span>**[RS\_Main\_00491]** Function Monitoring [\[FO\\_RS\\_MACsec\\_00009\]](#page-16-2)

of these.

The following table references the features specified in [\[9\]](#page-30-11) and links to the fulfillments

<span id="page-29-2"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[FO\\_RS\\_MACsec\\_00001\]](#page-12-2) [\[FO\\_RS\\_MACsec\\_00002\]](#page-12-3)

<span id="page-29-3"></span>**[RS\_Main\_00514]** System Security Support [\[FO\\_RS\\_MACsec\\_00001\]](#page-12-2) [\[FO\\_RS\\_MACsec\\_00002\]](#page-12-3)

**Table 5.1: Requirements Tracing**

30 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

<span id="page-30-0"></span>**6 References**

(MAC) Security

Access Control

<span id="page-30-4"></span>[2] Glossary

<span id="page-30-2"></span>**6.1.1 IEEE**

<span id="page-30-3"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<https://ieeexplore.ieee.org/document/8585421>

<https://ieeexplore.ieee.org/document/9018454>

AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

<span id="page-30-8"></span>[6] Advanced Encryption Standard (AES) Key Wrap Algorithm

1. IEEE 802.1AE-2018 Media Access Control (MAC) Security (v.2018)

31 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec

2. IEEE 802.1X-2020 Port-Based Network Access Control (v.2020)

<span id="page-30-7"></span>[5] Requirements on Intrusion Detection System

<https://tools.ietf.org/html/rfc3394>

<https://www.rfc-editor.org/info/rfc4493>

AUTOSAR\_AP\_RS\_Cryptography

<span id="page-30-11"></span>[9] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-30-1"></span>**6.1 Related standards and norms**

<span id="page-30-9"></span>[7] The AES-CMAC Algorithm

<span id="page-30-10"></span>[8] Requirements on Cryptography

<span id="page-30-5"></span>[3] IEEE Standard for Local and metropolitan area networks-Media Access Control

<span id="page-30-6"></span>[4] IEEE Standard for Local and Metropolitan Area Networks–Port-Based Network

<span id="page-31-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-31-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-31-4"></span>**A.1.3 Deleted Requirements in R24-11**

<span id="page-31-2"></span>**A.1.1 Added Requirements in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-31-1"></span>**A.1 Traceable item history of this document according to AU-**

32 of 32 Document ID 1065: AUTOSAR\_FO\_RS\_MACsec