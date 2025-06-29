Implementation Guidelines

• No content changes

Final to published

• No content changes

• Initial release

• Changed Document Status from

**Document Title** Explanation of IPsec

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

1 of 17

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 930

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 17

writing from the publisher.

[1 Introduction](#page-3-0) 4

[2 The Basics of IPsec Protocol](#page-4-0) 5

[3 Objective](#page-7-0) 8

[4 Primary recommendations](#page-8-0) 9

[5 Detailed requirements for IPsec implementation](#page-11-0) 12

[6 Further guidance](#page-13-0) 14

[7 Supplementary information](#page-14-0) 15

[8 Related documentation](#page-15-0) 16

[9 Acronyms and Abbreviations](#page-16-0) 17

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

**Table of Contents**

3 of 17

This document provides guidelines for IPsec implementation in the AUTOSAR Adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

<span id="page-3-0"></span>**1 Introduction**

Platform.

4 of 17

**1.1 Scope of this document**

**1.2 Relation to other standards**

This document is relevant to AUTOSAR Adaptive Platform only.

<span id="page-4-0"></span>**2 The Basics of IPsec Protocol**

IPsec consists of three elementary components:

and security gateway operating systems.

• Transport mode

• Tunnel mode

5 of 17

IPsec works in two basic modes of operation:

**2.1 IPsec protocol - network security standard**

• Authentication Header - (IP protocol 51) for integrity

or authenticating IP packets. It constitutes a part of IP protocol suite.

network equipment as well as server and desktop operating systems.

IPsec is a network layer protocol suite that secures network connections by encrypting

• Encapsulating Security Payload - (IP protocol 50) for integrity and confidentiality

It is an open network standard, maintained by IETF since 1995 and commonly used in

The IPsec can be implemented in the IP stack of an operating system, which requires modification of the source code. This method of implementation is done for many host

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

• Internet Key Exchange - most widely used module for key management

The following drawings explain packet structure of Authentication Header and Encap-

**Figure 2.1: Authentication Header (AH) frame**

**Figure 2.2: Encapsulating Security Payload (ESP) frame**

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

sulating Security Payload.

6 of 17

**2.2 Internet Key Exchange operation**

• Destination IP address

• Mode (transport / tunnel)

• Key and algorithms used

• Lifetime

7 of 17

• Security Parameter Index (SPI)

• IPsec protocol identifier (AH / ESP)

In order to create session keys necessary for the network traffic protection IKE starts key exchange and stores Security Associations. A Security Association (SA) is the formation of shared security elements between two network nodes in order to support secure communication. It may include attributes such as: cryptographic algorithm and mode, traffic encryption key, and parameters for the network data to be passed over

The following drawing explains the meaning of IKE module, security associations and

**Figure 2.3: SA creation with IKE for network traffic protection**

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

security policies databases for securing IPsec network communication.

the connection. They are usually stored in Security Associations Database.

Usually, a Security Association consists of at least the following parameters:

The objective of IPsec protocol implementation in AUTOSAR Adaptive Platform is pro-

Implementing IPsec in AUTOSAR Adaptive Platform would provide options for securing communication between network nodes with confidentiality, integrity or both guar-

IPsec, as a standard network security protocol provides means for secure communica-

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

viding secure communication channels in the in-vehicle IP network.

tion, while supporting multi-vendor stack interoperability.

<span id="page-7-0"></span>**3 Objective**

anteed.

8 of 17

<span id="page-8-0"></span>**4 Primary recommendations**

practices, it is the stack vendor responsibility.

As IPsec is a subset of IP protocol suite and is fully dependent on IP stack functionality, a fully useful IP stack enables IP network packet flow, necessary for IPsec protocol

Adaptive Platform does not specify any operating system for an Electronic Control Unit (ECU) and as of that, implementing state-of-the-art IPsec functionality along with best

This goal can be achieved without engaging any higher network stack level, i.e. communication channel established with IPsec would be fully transparent for AUTOSAR Adaptive Platform Communication Management functional cluster, thus for Adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

**4.2 Implementation of IPsec in AUTOSAR AP stack**

**4.1 Prerequisites**

Applications as well.

9 of 17

service.

The following picture outlines the design of the AUTOSAR Adaptive stack. The functionality of the stack, presented below Communication Management there, is defined in AUTOSAR Adaptive Platform documentation only in the Specification of Manifest [17],

**This is only an example, based on Linux architecture and might require some**

**Figure 4.1: Communication with IPsec in AUTOSAR Adaptive Platform**

As mentioned above, IPsec requires OS usage of an IP stack, usually located in the kernel area. Being just a subset of the IP protocol suite, and a part of the IP stack in the end, IPsec would need to be integrated with the bare IP stack. That would be routinely obtained with compiling OS kernel along with IP stack and IPsec modules.

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

**4.3 Operating System kernel with an IP stack**

10 of 17

what is represented as 'IKE config' and 'IPsec config' here.

**modifications for other operating systems.**

Most of current operating systems offer modern IP stack modules, extensible with IPsec functionality. They should be applied along with filtering modules (like e.g. the XFRM Framework in Linux), allowing packet management according to IPsec rules, as

IPconfig part defined in Specification of Manifest would be typically represented as security policies, forming security policies database, but it depends on implementation

In order to make IPsec operative an Internet Key Exchange (IKE) module is needed. Typically, it would not be a part of the kernel space and require separated integration.

For AUTOSAR Adaptive Platform IKE version 2 should be used. IKEv2 provides mod-

IKE module needs to be initialised during boot process in order to make sure all necessary security associations would be ready before the node starts communication.

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

ern security options and is eventually easier to implement.

IKE config would usually stand for a configuration file.

**4.4 Kernel IPsec module**

in the end.

11 of 17

**4.5 IKE module**

described in Specification of Manifest [17].

<span id="page-11-0"></span>**5 Detailed requirements for IPsec implementation**

should be met. That would ensure compatibility and superior security posture.

• "Security Architecture for the Internet Protocol" [2]

• "Encapsulating Security Payload (ESP)" [4]

• "Authentication Header (AH)" [3]

**Number [5]**

(CMAC) [7]

**priority:**

12 of 17

• AES-GCM with 16 octet ICV [8]

• ENCR\_AES\_CCM\_16 [9]

While integrating IPsec in AUTOSAR Adaptive Platform, the following requirements

**5.1 IPsec shall be implemented based on the following standards:**

**5.2 The IPsec implementation shall support Extended Sequence**

**5.3 The implementation shall support these algorithms for AH and use them in this preferences order (highest priority first):**

• AUTH\_AES\_GMAC: AES Galois Message Authentication Code (GMAC) [6]

• AUTH\_AES\_CMAC\_96: AES Cipher-based Message Authentication Code

**5.4 The following algorithms for ESP shall be supported in this**

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

**5.5 The IPsec implementation shall support at least Suite-B-**

**5.6 Internet Key Exchange Protocol Version 2 (IKEv2) shall be**

**5.7 The IKEv2 implementation shall support authentication based**

**5.8 IKEv2 shall gracefully shutdown by sending DELETE\_SAs on**

**5.10 Configuration shall define the rekey interval for SA and child**

**5.11 The implementation shall support a seamless handover be-**

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

**5.12 IPsec implementation shall use the Transport Mode**

**5.14 The following ports shall be not protected by IPsec:**

**5.13 IPsec Tunnel Mode is currently not supported**

**on X.509v3 Certificates with digital signatures [12]**

**GMAC-128 from [10] for both ESP and AH**

**closure and rebuilding them on startup**

**5.9 IKEv2 shall use Dead Peer Detection**

**tween exchanged keys**

• 500/UDP: IKEv2 packets

• 4500/UDP: IKEv2 packets

• 6801/TCP: Diagnostics

13 of 17

**supported [11]**

**SA**

Multicast communication secured with IPsec is currently not planned for AUTOSAR Adaptive Platform, what simplifies key management and reduces the risk of a key dis-

These benefits for smaller networks, like in-vehicle network, would usually prevail.

If the peer ECU is not available when keys shall be updated, the ECU retries, whether the peer ECU is available again. That way security association can be obtained despite

Electronic Control Units with IPsec support shall allow integration into vehicles, in which their communication partners do not support IPsec. Configuration options for either IP

The ECU shall support that certain application sockets - IP address, protocol, and port

It is highly recommended to check, if there is an update available for libraries integrated

When there is a new cryptographic function available, like e.g. new encryption algorithm, it would make sense to introduce it. It would work reasonable, however, only

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

in the IPsec kernel module or IKE module, and apply them whenever possible.

<span id="page-13-0"></span>**6 Further guidance**

**6.2 Retry for key update**

a temporary node unavailability.

**6.3 Backward Compatibility**

**6.4 Filtering with IPsec rules**

**6.5 Patch Management**

14 of 17

number - can only be connected using IPsec.

**6.6 Security Functions Development**

when performed based on approved RFC documents.

or IPsec communication for specific peers shall be available.

closure.

**6.1 Multicast communication**

<span id="page-14-0"></span>**7 Supplementary information**

15 of 17

final implementation does not need to be restricted to them.

the operating system stack should be taken into consideration.

The above mentioned requirements should not be regarded as exhaustive, and the

In particular, documentation specific to software packets picked out for integration with

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

<span id="page-15-0"></span>**8 Related documentation**

[2 ] RFC 4301

[3 ] RFC 4302

[4 ] RFC 4303

[5 ] RFC 4304

[6 ] RFC 4543

[7 ] RFC 4494

[8 ] RFC 4106

[9 ] RFC 4309

[10 ] RFC 6379

[11 ] RFC 7296

[12 ] RFC 7427

[13 ] RFC 3602

[14 ] RFC 4868

[15 ] RFC 5903

16 of 17

[16 ] Specification of Manifest

— AUTOSAR CONFIDENTIAL —

Document ID 930: AUTOSAR\_EXP\_IPsecImplementationGuidelines

[1 ] AUTOSAR Specifications in general

<span id="page-16-0"></span>**9 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

DB Database

17 of 17

of IPsec implementation in AUTOSAR Adaptive Platform.

AH Autenticating Header protocol

IKE Internet Key Exchange protocol

IPsec Internet Protocol Security protocol

ESP Encapsulating Security Payload protocol

ECU Electronic Control Unit

IP Internet protocol

SA Security Association

The glossary below includes acronyms and abbreviations relevant to the explanation

— AUTOSAR CONFIDENTIAL —

AUTOSAR

Document ID :