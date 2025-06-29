Explanation of MACsec and MKA

Protocols implementation and

configuration guidelines

• Editorial changes

• Initial release

**Document Change History**

1 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1067

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 Definition of terms and acronyms](#page-4-0) 5

[3 Related Documentation](#page-5-0) 6

[4 The basics of MACsec Protocol](#page-6-0) 7

[5 Objective of MACsec](#page-10-0) 11

[6 Primary recommendations](#page-11-0) 12

[7 Detailed features description for MACsec implementation](#page-14-0) 15

[8 Further guidance](#page-16-0) 17

[9 Supplementary information](#page-17-0) 18

3 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

[8.1 Backward compatibility](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2 MACsec bypass rules](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[6.1 Prerequisites](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.2 Implementation of MACsec in AUTOSAR AP stack](#page-11-2) . . . . . . . . . . . . 12 [6.3 Operating System's kernel using MKA Module](#page-13-0) . . . . . . . . . . . . . . . 14 [6.4 MKA Module](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 Objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Scope](#page-3-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 4

[2.1 Acronyms and abbreviations](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . 5

[3.1 Input documents & related standards and norms](#page-5-1) . . . . . . . . . . . . . 6

[4.1 MACsec protocol - network security standard](#page-6-1) . . . . . . . . . . . . . . . 7 [4.2 MACsec Key Agreement protocol \(MKA\)](#page-8-0) . . . . . . . . . . . . . . . . . . 9

**Contents**

This explanatory provides additional information to MACsec and MKA of the AUTOSAR

The objective of this document is to provide additional information and description of

This document provides guidelines for MACsec integration in the AUTOSAR Adaptive

4 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

the MACsec and MKA protocols with the focus in AUTOSAR Adaptive Platform.

<span id="page-3-0"></span>**1 Introduction**

<span id="page-3-1"></span>**1.1 Objectives**

<span id="page-3-2"></span>**1.2 Scope**

Platform.

Standard.

<span id="page-4-0"></span>**2 Definition of terms and acronyms**

that are not included in the [\[1,](#page-5-2) AUTOSAR glossary].

CA Secure Connectivity Association CAK Secure Connectivity Association Key CKN Connectivity Association Key Name

EAP Extensible Authentication Protocol

KaY MAC Security Key Agreement Entity MACsec Media Access Control Security

MKA MACsec Key Agreement protocol (IEEE Std 802.1X)

SA Secure Association or Source Address, as applicable

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

5 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

MKPDU MACsec Key Agreement Protocol Data Unit

<span id="page-4-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:** AN Association Number

DA Destination Address

ICV Integrity Check Value

MPDU MACsec Protocol Data Unit

SAI Secure Association Identifier SAK Secure Association Key SC Secure Channel

SCI Secure Channel Identifier SecTAG MAC Security TAG SecY MAC Security Entity SL Short Length

SSCI Short Secure Channel Identifier

TLV Tag-Length-Value

PAE Port Access Entity PN Packet Number PSK Pre-shared Key

The glossary below includes acronyms and abbreviations relevant to the MKA module

<span id="page-5-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_MACsec

<https://ieeexplore.ieee.org/document/8585421>

<https://ieeexplore.ieee.org/document/9018454>

AUTOSAR\_AP\_TPS\_ManifestSpecification

<https://www.rfc-editor.org/info/rfc4493>

<span id="page-5-3"></span>[2] Requirements on MACsec

(MAC) Security

Access Control

<span id="page-5-6"></span>[5] Specification of Manifest

<span id="page-5-7"></span>[6] The AES-CMAC Algorithm

<span id="page-5-2"></span>[1] Glossary

<span id="page-5-1"></span>**3.1 Input documents & related standards and norms**

MACsec Requirements Specification [\[2,](#page-5-3) RS MACsec] which is also valid for MKA.

<span id="page-5-4"></span>[3] IEEE Standard for Local and metropolitan area networks-Media Access Control

<span id="page-5-5"></span>[4] IEEE Standard for Local and Metropolitan Area Networks–Port-Based Network

6 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

<span id="page-6-0"></span>**4 The basics of MACsec Protocol**

the vehicle network.

MACsec provides:

integrity protected.

wire is encrypted.

**–** Flexibility.

**–** Scalability.

mechanisms.

SSH, . . .).

• Advantages of using MACsec:

**–** Network intelligence.

number of Secure Associations (SA).

MACsec protected frame consists of:

is better than with other security protocols.

**–** Confidentiality.

<span id="page-6-1"></span>**4.1 MACsec protocol - network security standard**

MACsec is a network security standard that operates at the Media Access Control (MAC) layer (Layer 2) and defines connectionless data confidentiality and integrity for media access independent protocols. MACsec stands for Media Access Control Security and it is defined and specified on the IEEE 802.1AE standard ([\[3,](#page-5-4) IEEE-802.1AE-2018]). It is a point-to-point (P2P) protection mechanism, which provides secure communication for Ethernet Networks, specifically protects communication channels within

• Security solutions on the lowest media independent layer (Layer 2 or MAC Layer).

• Integrity protection. The layer 2 payload and MAC addresses of each frame are

• Confidentiality. Whenever configured, the layer 2 payload of each frame on the

**–** Performance of the communication peer which includes MACsec protection

• Ensures data integrity, data origin authentication and the option of encryption

• Complements other existing security protocols in the upper layers (IPsec, TLS,

• Protecting P2P communication with MACsec, provides protection with lesser

• Hardware based MACsec protection supports high bandwidth links (making it

Additionally to the MACsec standard ([\[3,](#page-5-4) IEEE-802.1AE-2018]), the MACsec Key Agreement Protocol (MKA) ([\[4,](#page-5-5) IEEE-802.1X-2020]) is required for the peer authentication, the key exchange and the establishment of the Secure Associations (SA).

7 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

more scalable) and also off loads a lot of work from the CPU.

• MAC Security Tag (SecTAG) → Layer 2 header to identify the MACsec relevant

• Security Payload → Payload which is confidentiality protected with MACsec. (In

• ICV → Integrity Check Value for the payload including Layer 2 protocols.

The following drawing shows an Ethernet frame including the MACsec protocol header:

**Figure 4.1: Ethernet Frame including MACsec integrity and optionally confidentiality**

As mentioned before, the MACsec protection is Point to Point (P2P), which requires independent secure channels between pairs of ports. For example, if between two peers, there is a switch, two different Secure Channels must be established. One between the Peer1 and the Switch, using the corresponding port (Port1), and a second one between the Switch, using the corresponding port (Port2), and the Peer2, as it is

**Figure 4.2: MACsec communication between Peer1 and Peer2, with a switch in between.**

8 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

information for the receiver and sender.

• Integrity with confidentiality without offset.

• Integrity with confidentiality with offset.

case confidentiality is configured).

MACsec supports three modes of operation:

• Integrity without confidentiality.

**protection.**

shown in the following figure.

<span id="page-8-0"></span>**4.2 MACsec Key Agreement protocol (MKA)**

pre-installed on the communication participants on advance.

key material for the use with MKA:

• Pre-shared Keys (PSK).

2020])

The purpose of the MACsec Key Agreement (MKA) protocol is to provide a mechanism to discover MACsec peers and negotiate the security keys required to secure the link. There are two mechanisms defined within the 802.1X standard for the generation of

• The master session key which is a product of a successful Extensible Authentication Protocol (EAP) authentication. (More information on the [\[4,](#page-5-5) IEEE-802.1X-

The current MACsec implementation guidelines rely on PSK, due to the much better performance in start-up times. That means the CAK, and its respective CKN, shall be

The following drawing shows the corresponding sequence related to the MKA protocol:

**Figure 4.3: MACsec Key Agreement sequence with pre-shared key.**

9 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

The participants present in the MKA communication, according to [\[4,](#page-5-5) IEEE-802.1X-

In general, for automotive applications the Authenticator and the Authentication Server are preferred to be implemented in the same controller, named Key Server, and with

• The delay introduced by the Authentication Server and the Authenticator commu-

• Key Server: the Authenticator node takes the so-called Key Server role announcing its MACsec capabilities and the information needed to take part in the com-

• MACsec Capable/Potential Peer List: other Nodes receiving the packets sent by the Key Server, will join the MKA process if they belong to the same Connectivity Association (CA). These nodes will take the Supplicant role in the MKA communication and will respond with their MACsec Capabilities and the information

• Live Peer List: Authenticator and Supplicant include each other's information on this list to communicate the proper authentication of the other communication

• Distributed SAK: the Key Server distributes a new session key for MACsec (SAK) encrypted and integrity protected using the KEK and ICK derived from the CAK

• SAK installed: Both participants acknowledge the proper installation of the new key SAK for transmission and reception. From this moment on, MACsec is ready

10 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

• Avoids extra communication with an onboard/internet external server.

2020], are:

• Authenticator.

• Authentication Server.

the following advantages associated:

nications is eliminated.

The MKA sequence is as follows:

needed to identify them.

munication.

partner.

to use.

respectively.

• Supplicant, also known as client.

The objective of MACsec protocol implementation in AUTOSAR Adaptive Platform is providing secure communication links in the in-vehicle Ethernet network. Implementing MACsec in AUTOSAR Adaptive Platform provides options for securing communication

11 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

between nodes with confidentiality, integrity or both guaranteed.

<span id="page-10-0"></span>**5 Objective of MACsec**

<span id="page-11-0"></span>**6 Primary recommendations**

the Secure Channels between nodes.

MACsec is a security protocol in Layer 2, which means, it is fully dependent on Ethernet functionality, but also the system shall include a MKA Daemon for the establishment of

The AUTOSAR's Adaptive Platform does not specify any operating system for an Electronic Control Unit (ECU) and as of that, implementing state-of-the-art MACsec functionality along with best practices, is a shared responsability of the stack vendor and

This goal can be achieved without engaging any higher network stack level, i.e. communication channel established with MACsec would be fully transparent for AUTOSAR Adaptive Platform Communication Management functional cluster, thus for Adaptive

The following picture outlines the design of the AUTOSAR Adaptive stack. The only part of the functionality, which is included in the Specification of Manifest [\[5,](#page-5-6) AU-TOSAR\_AP\_TPS\_ManifestSpecificacion], is the "MKA config". This is only an example, based on Linux architecture and might require some modifications for other

12 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

<span id="page-11-2"></span>**6.2 Implementation of MACsec in AUTOSAR AP stack**

<span id="page-11-1"></span>**6.1 Prerequisites**

the stack integrator.

Applications as well.

operating systems.

**Figure 6.1: Communication with MKA Module in AUTOSAR Adaptive Platform.**

If a Host has the architecture of the previous drawing, the following actions happen

• Kernel startup: the physical interfaces are detected and the driver is initialized.

• Initialization of the network configuration: configuration of the Phy/Switch (Link Speed, MACsec enabling, . . .), setup of VLANs (Virtual VLAN interfaces are created) and configuration of MACsec bypass rules in the Phy/Switch (Bypassed VLANs, Ethertype 0x88E5, MKA). At this point, the interfaces which does not use MACsec (eth0, eth0.34, eth1 and eth1.45 on the figure) have already signaled a

• Launch MKA Daemon: generate virtual MACsec interfaces as defined in the con-

• Launch of non-MACsec stacks/Daemons (Communication Management, Adaptive Applications, . . .). From this moment, non-protected frames can be sent

13 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

**–** macsec0.12 (down) (virtual VLAN interface over macsec0)

**–** macsec0.23 (down) (virtual VLAN interface over macsec0)

until the Host sends the first MACsec protected frame.

link up. The rest signal a link down.

**–** eth0 → macsec0 (down)

through the unprotected adapters.

figuration files:

• MKA Daemon starts MKA sequence: start MKA exchange sequence and install

Once this process has been finished the MACsec interfaces will indicate link up, which

As mentioned above, MACsec requires the usage of the OS Ethernet components, usually located in the kernel area. MKA Module shall be called from the different modules of the Kernel, related to the Ethernet communication, for the implementation of

In order to make MACsec operative, a MACsec Key Exchange Agreement (MKA) module is needed. Typically, it would not be a part of the kernel space and require a separated implementation and integration. For the Host OS, MKA as defined in [\[4,](#page-5-5) IEEE-802.1X-2020] shall be implemented. For the MKA Daemon a configuration file is

MKA module needs to be initialized during the OS boot time in order to assure that all necessary security associations are established before the node starts communication

14 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

needed, to set the bypass rules, the MACsec ports, the list of CKNs, . . ..

through the MACsec protected Ethernet channels.

SAKs in the MACsec entity (Phy, switch or software based MACsec).

<span id="page-13-0"></span>**6.3 Operating System's kernel using MKA Module**

means MACsec protected frames can be sent.

the MKA and MACsec functionalities.

<span id="page-13-1"></span>**6.4 MKA Module**

<span id="page-14-0"></span>**7 Detailed features description for MACsec**

• MACsec is supported based on the following standards:

used in MACsec → [\[4,](#page-5-5) IEEE-802.1X-2020]

**–** Using MACsec on external communication links.

**–** Configure which Ethernet ports use MACsec.

to configure the MACsec related resources.

**–** Configuration of unprotected traffic is provided.

**–** Support of integrity and confidentiality protection.

**–** Support of extended packet numbering (XPN).

**–** In SW solution: Protect and validation functions.

• The MACsec implementation is integrated on the Host OS.

15 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

**–** Monitoring of the MACsec channels status and statistics.

sec status on a network interface.

**–** MAC Security TAG (SecTAG).

**–** MACsec EtherType (0x88E5).

**–** Secure Channel Identifier (SCI).

**–** Integrity Check Value (ICV).

• Following common features are fulfilled:

**–** AUTOSAR requirements on MACsec → [\[2,](#page-5-3) RS MACsec]

While integrating MACsec in AUTOSAR Adaptive Platform, the following features shall be included in the implementation. That ensures compatibility and superior security posture. The [\[2,](#page-5-3) RS MACsec] document shall be consulted for detailed requirements.

**–** MACsec standard (Media Access Control Security) → [\[3,](#page-5-4) IEEE-802.1AE-

**–** MACsec Key Agreement protocol (MKA) for the exchange of secret keys

**–** The implementation of MKA provides an option to control and monitor the MACsec state of the interfaces. Activation, deactivation and readout of MAC-

**–** The Adaptive AUTOSAR Platform's Operating System provides mechanisms

• The MACsec implementation supports the following features regarding the MAC-

**implementation**

2018]

sec protocol:

**–** Secure Data.

• The MACsec implementation supports the following features regarding the MKA

**–** Key selection based on connectivity association key name (CKN).

• The MACsec implementation supports the following features regarding cryptog-

**–** Support of Key Derivation Function (KDF). KDF uses the AES Cipher in

**–** The MACsec entity shall support these algorithms as Cypher Suites:

• The MKA implementation supports re-key of SAKs as specified in [IEEE-802.1X-2020]{IEEE-8021X-2020} and additionally in any of the following conditions:

**–** The packet number space of one direction (sending or receiving) exceeds:

• IDSM has to be linked with MACsec Security Events (FO\_RS\_MACsec\_00009)

16 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

∗ 0xC000 0000 0000 0000 for 64-bit PNs (XPN mode).

to collect the needed information for diagnostic/logging purpose.

protocol:

raphy:

**–** Support of MKA packets.

**–** Pre-shared key support.

∗ GCM-AES-128

∗ GCM-AES-256

∗ GCM-AES-XPN-128

∗ GCM-AES-XPN-256

**–** After a configurable time span.

∗ 0xC000 0000 for 32-bit PNs.

**–** Support Key Encryption Key (KEK).

**–** Support Integrity Check Value Key (ICK).

**–** Validation and generation functions for ICVs.

• The MACsec implementation assumes two participants per link.

• The MKA implementation supports retry of the MKA sequence.

CMAC mode ([\[6,](#page-5-7) IETF RFC 4493]).

<span id="page-16-0"></span>**8 Further guidance**

<span id="page-16-1"></span>**8.1 Backward compatibility**

<span id="page-16-2"></span>**8.2 MACsec bypass rules**

integrity nor confidentiality.

Electronic Control Units with MACsec support shall allow integration into vehicles, in

Configuration options for MACsec communication for specific peers shall be available.

The ECU shall support that certain Ethernet Types or VLAN IDs can be bypassed, that means for the corresponding communication there is no MACsec protection, neither

17 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec

which their communication partners do not support MACsec.

<span id="page-17-0"></span>**9 Supplementary information**

final implementation does not need to be restricted to them.

the operating system stack should be taken into consideration.

The above mentioned requirements should not be regarded as exhaustive, and the

In particular, documentation specific to software packets picked out for integration with

18 of 18 Document ID 1067: AUTOSAR\_AP\_EXP\_MACsec