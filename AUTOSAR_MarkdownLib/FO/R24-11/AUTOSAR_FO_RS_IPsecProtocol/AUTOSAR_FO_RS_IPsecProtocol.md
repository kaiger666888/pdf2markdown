**Document Title** Requirements on IPsec Protocol

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

published

• Initial release

1 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 970

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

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

[5 Requirements Tracing](#page-17-0) 18

[6 References](#page-18-0) 19

[A Change history of AUTOSAR traceable items](#page-20-0) 21

[lease R24-11](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.1.1 Added Requirements in R24-11](#page-20-2) . . . . . . . . . . . . . . . . . 21 [A.1.2 Changed Requirements in R24-11](#page-20-3) . . . . . . . . . . . . . . . . 21 [A.1.3 Deleted Requirements in R24-11](#page-20-4) . . . . . . . . . . . . . . . . . 21

[lease R23-11](#page-20-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.2.1 Added Requirements in R23-11](#page-20-6) . . . . . . . . . . . . . . . . . 21 [A.2.2 Changed Requirements in R23-11](#page-20-7) . . . . . . . . . . . . . . . . 21 [A.2.3 Deleted Requirements in R23-11](#page-20-8) . . . . . . . . . . . . . . . . . 21

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-20-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-20-5)

3 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

[4.1 Functional Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

<span id="page-3-0"></span>**1 Scope of Document**

Adaptive and Classic configurations.

This document defines requirements of IPsec in the AUTOSAR Foundation. The motivation is to ensure interoperability of IPsec within Adaptive platforms and between

4 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

<span id="page-4-0"></span>**2 Conventions to be used**

([\[1\]](#page-18-1)).

Traceability ([\[1\]](#page-18-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

AH Authentication Header

ICV Integrity Check Value IKE Internet Key Exchange

IPsec Internet Protocol Security PAD Peer Authorization Database PKI Public Key Infrastructure

RAM Random Access Memory SA Security Association

V2X Vehicle to everything

AUTOSAR Glossary [\[2\]](#page-18-2).

SAD Security Association Database SPD Security Policy Database

TCP/IP Transmission Control Protocol / Internet Protocol

The acronyms/abbreviations and terms not provided in tables above are included in the

6 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

IP Internet Protocol

PSK Pre-Shared Keys

ESP Encapsulating Security Payload

IKEv2 Internet Key Exchange version 2

**Abbreviation / Acronym Description**

DB Database

<span id="page-6-0"></span>**4 Requirements Specification**

strongSwan implementation can be checked for clarification.

<span id="page-6-1"></span>**4.1 Functional Overview**

implementation explanatory [\[3\]](#page-18-3).

<span id="page-6-2"></span>**4.2 Functional Requirements**

7.2

*Rationale:* To enable secured communication over IP

IETF RFC 4301 [\[5\]](#page-18-5)

*Use Case:* In-vehicle secure communication

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

**cording to IETF RFC 4302**

This chapter describes all requirements driving the work to define the IPsecProtocol.

IPsec is a standard for authentication and encryption on the IP protocol layer 3. How it works in general and is intended to be used in AUTOSAR is described in the IPsec

In general, strongSwan [\[4\]](#page-18-4) is used as reference. It is an open source implementation of IPsec. If there are any uncertainties about the IPsec protocol from the general RFCs describing it [\[5\]](#page-18-5), [\[6\]](#page-18-6), [\[7\]](#page-18-7), [\[8\]](#page-18-8) or the requirements defined in this document, the

<span id="page-6-3"></span>**[RS\_IPSEC\_00001] IPsec shall be supported according to IETF RFC 4301**

IPsec shall be supported according to IETF RTF 4301. Limitation: all

<span id="page-6-4"></span>**[RS\_IPSEC\_00002] The IP Authentication Header (AH) shall be supported ac-**

5

7 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

requirements related to tunnel mode are optional, e.g. section 5.1.2, 7.1 and

The IP Authentication Header (AH) shall be implemented in the TCP/IP stack as stated in IETF RFC 4302. Limitation: Section 3.1.2, related to tunnel mode,

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

may or may not be implemented

4

<span id="page-7-0"></span>**[RS\_IPSEC\_00003] IP Encapsulating Security Payload (ESP) shall be supported**

The IP Encapsulating Security Payload (ESP) shall be implemented in the TCP/IP stack as stated in IETF RFC 4303. Limitation: Any section related to

tunnel mode, may or may not be implemented, e.g. section 3.1.2

<span id="page-7-1"></span>**[RS\_IPSEC\_00004] The Internet Key Exchange (IKEv2) Protocol shall be sup-**

8 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

The Internet Key Exchange (IKEv2) Protocol shall be implemented in the TCP/IP stack as stated in IETF RFC 7296. The old IKEv1 shall not be supported. Limitation: Support is limited to scenario 1.1.2 Endpoint-to-

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

*Rationale:* To enable secured communication over IP

IETF RFC 4302 [\[6\]](#page-18-6)

*Rationale:* To enable secured communication over IP

IETF RFC 4303 [\[7\]](#page-18-7)

Endpoint Transport *Rationale:* To enable secured communication over IP

IETF RFC 7296 [\[8\]](#page-18-8)

*Use Case:* In-vehicle secure communication

*Use Case:* In-vehicle secure communication

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

**according to IETF RFC 4303** *Status:* DRAFT

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

**ported according to IETF RFC 7296**

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

d

c

<span id="page-8-0"></span>**[RS\_IPSEC\_00005] Extended sequence numbers (ESN) for AH and ESP shall be**

<span id="page-8-1"></span>**[RS\_IPSEC\_00006] If encryption is used in IPsec, authentication shall be used**

*Description:* If encryption is used in IPsec, authentication shall be used as well according to

<span id="page-8-2"></span>**[RS\_IPSEC\_00007] Pre-shared keys (PSK) may be used in combination with**

*Rationale:* Makes slightly faster startup possible, compared to using digital signatures, but

9 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

*Description:* Pre-shared keys (PSK) may be used in combination with IKEv2

at the cost of additional key management

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

IETF RFC 8221 section 4

*Rationale:* Unauthenticated encryption is insecure

IETF RFC 8221 [\[10\]](#page-18-10)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

*Use Case:* In-vehicle secure communication

*Description:* Extended sequence numbers (ESN) for AH and ESP shall be supported

**supported according to IETF RFC 4304**

d

c

d

c

d

c

**IKEv2**

*Supporting Material:*

**as well**

*Supporting Material:*

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

*Rationale:* To enable secured communication over IP *Dependencies:* [\[RS\\_IPSEC\\_00002\]](#page-6-4), [\[RS\\_IPSEC\\_00003\]](#page-7-0)

IETF RFC 4304 [\[9\]](#page-18-9)

*Use Case:* In-vehicle secure communication

*Status:* DRAFT

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

–

*Use Case:* In-vehicle secure communication

according to IETF RFC 4304

<span id="page-9-0"></span>**[RS\_IPSEC\_00008] Pre-shared keys (PSK) shall not be used for directly setting**

*Description:* Pre-shared keys (PSK) shall not be used for directly setting up IPsec security associations (SAs). See IETF RFC 8221 section 3

<span id="page-9-1"></span>**[RS\_IPSEC\_00009] Counter mode encryption algorithms shall not be used in**

Counter mode encryption algorithms, e.g. ENCR\_AES\_CCM\_16 and

when setting up SAs directly according to IETF RFC 8221 section 3

*Rationale:* Counter mode algorithms break even more security assumptions than

<span id="page-9-2"></span>**[RS\_IPSEC\_00010] IKEv2 shall support periodic reauthentication and rekeying**

*Description:* IKEv2 shall support periodic reauthentication and rekeying of the IKEv2

*Rationale:* Considered good security practice, limits usefulness of stolen keys to shorter

5

10 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

ENCR\_AES\_GCM\_16, shall not be used in combination with pre-shared keys

communication partners according to IETF RFC 7296 section 1.3.2 and 1.3.3

**combination with pre-shared keys when setting up SAs directly**

*Rationale:* Using PSKs to set up SAs directly would break many security features like perfect forward secrecy and make replay attacks easier

**up IPsec security associations (SAs)**

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

*Use Case:* In-vehicle secure communication

IETF RFC 8221 [\[10\]](#page-18-10)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

[\[RS\\_IPSEC\\_00008\]](#page-9-0)

IETF RFC 8221 [\[10\]](#page-18-10)

*Use Case:* In-vehicle secure communication

time periods

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

d

c

d

c

d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

4

<span id="page-10-0"></span>**[RS\_IPSEC\_00011] IKEv2 shall support a seamless handover of exchanged keys**

<span id="page-10-1"></span>**[RS\_IPSEC\_00012] IKEv2 shall gracefully delete all SAs on shutdown and rebuild**

*Description:* IKEv2 shall gracefully delete all SAs on shutdown according to IETF RFC 7296

*Rationale:* To keep the stateless properties of IPsec while minimizing service interruptions

11 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

section 1.4.1 and rebuild the deleted SAs immediately after the next startup.

IKEv2 shall support a seamless handover of exchanged keys according to IETF RFC 7296 section 2.8. That means, during rekeying or reauthentication it should create new overlapping SAs first before it deletes the old SAs ("make before break"), so that the service is not interrupted. IETF RFC 4478 may be

IETF RFC 7296 [\[8\]](#page-18-8)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

*Rationale:* To avoid service interruption during rekeying phases

IETF RFC 7296 [\[8\]](#page-18-8), IETF RFC 4478 [\[11\]](#page-18-11)

supported.

*Use Case:* In-vehicle secure communication

**the deleted SAs immediately after the next startup** *Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

*Use Case:* In-vehicle secure communication

IETF RFC 7296 [\[8\]](#page-18-8)

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

c

d

c

d

c

<span id="page-11-0"></span>**[RS\_IPSEC\_00013] IKEv2 shall support dead peer detection**

IETF RFC 3706 may be supported.

*Rationale:* Bandwidth management, to avoid sending data to dead peers

IETF RFC 7296 [\[8\]](#page-18-8), IETF RFC 3706 [\[12\]](#page-18-12)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

signatures according to IETF RFC 7427.

*Description:* IKEv2 shall use dead peer detection according to IETF RFC 7296 section 2.4.

<span id="page-11-1"></span>**[RS\_IPSEC\_00014] IKEv2 shall support authentication based on X.509v3 certifi-**

*Description:* IKEv2 shall support authentication based on X.509v3 certificates with digital

<span id="page-11-2"></span>**[RS\_IPSEC\_00015] IPsec shall support the following authentication algorithm:**

12 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

IPsec shall support the following authentication algorithm: AES Galois Message Authentication Code (AUT H\_AES\_256\_GMAC) with 256 bit keys

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

**cates with digital signatures**

*Use Case:* In-vehicle secure communication

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 7427 [\[13\]](#page-18-13)

**AES Galois Message Authentication Code with 256 bit keys**

according to IETF RFC 4543

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 4543 [\[14\]](#page-18-14)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

*Dependencies:* [\[RS\\_IPSEC\\_00002\]](#page-6-4), [\[RS\\_IPSEC\\_00003\]](#page-7-0), [\[RS\\_IPSEC\\_00004\]](#page-7-1)

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

d

c

d

c

d

c

*Supporting Material:*

*Supporting Material:*

*Description:*

*Supporting Material:*

<span id="page-12-0"></span>**[RS\_IPSEC\_00016] IPsec shall support the following authentication algorithm:**

<span id="page-12-1"></span>**[RS\_IPSEC\_00017] IPsec shall support the following encryption algorithm: AES Galois/Counter Mode with 256 bit keys and an integrity check value (ICV) of 16**

<span id="page-12-2"></span>**[RS\_IPSEC\_00018] IPsec shall support the following encryption algorithm: AES in Counter with CBC-Mac Mode with 256 bit keys and an integrity check value**

> check value (ICV) of 16 octets according to IETF RFC 4309 5

13 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

IPsec shall support the following encryption algorithm: AES Galois/Counter Mode (ENCR\_AES\_GCM\_16) with 256 bit keys and an integrity check value

IPsec shall support the following encryption algorithm: AES in Counter with CBC-Mac Mode (ENCR\_AES\_CCM\_16) with 256 bit keys and an integrity

IPsec shall support the following authentication algorithm: AES Cipher-based Message Authentication Code (AUT H\_AES\_CMAC\_96) with 128 bit keys

**AES Cipher-based Message Authentication Code with 128 bit keys** *Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

*Dependencies:* [\[RS\\_IPSEC\\_00002\]](#page-6-4), [\[RS\\_IPSEC\\_00003\]](#page-7-0), [\[RS\\_IPSEC\\_00004\]](#page-7-1)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

(ICV) of 16 octets according to IETF RFC 4106

according to IETF RFC 4494

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00003\]](#page-7-0), [\[RS\\_IPSEC\\_00004\]](#page-7-1)

IETF RFC 4106 [\[16\]](#page-18-16)

*Status:* DRAFT

IETF RFC 4494 [\[15\]](#page-18-15)

d

c

d

c

d

**octets**

*Description:*

*Supporting Material:*

**(ICV) of 16 octets**

*Description:*

*Status:* DRAFT

*Description:*

*Supporting Material:*

4

<span id="page-13-0"></span>**[RS\_IPSEC\_00019] IPsec and IKEv2 shall support the following cryptographic suite: Suite-B-GMAC-256. If NULL encryption is used, authentication shall be**

> IPsec and IKEv2 shall support the following cryptographic suite: Suite-B-GMAC-256 according to IETF RFC 6379 section 3.4. If NULL encryption is used, authentication shall be provided by AH instead of ESP

<span id="page-13-1"></span>**[RS\_IPSEC\_00020] IPsec and IKEv2 shall support the following cryptographic suite: Suite-B-GMAC-128. If NULL encryption is used, authentication shall be**

> IPsec and IKEv2 shall support the following cryptographic suite: Suite-B-GMAC-128 according to IETF RFC 6379 section 3.3. If NULL encryption is used, authentication shall be provided by AH instead of ESP

14 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00003\]](#page-7-0), [\[RS\\_IPSEC\\_00004\]](#page-7-1)

IETF RFC 6379 [\[18\]](#page-18-18)

*Dependencies:* [\[RS\\_IPSEC\\_00003\]](#page-7-0), [\[RS\\_IPSEC\\_00004\]](#page-7-1)

IETF RFC 6379 [\[18\]](#page-18-18)

**provided by AH instead of ESP**

**provided by AH instead of ESP**

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

d

c

*Dependencies:* [\[RS\\_IPSEC\\_00003\]](#page-7-0), [\[RS\\_IPSEC\\_00004\]](#page-7-1)

IETF RFC 4309 [\[17\]](#page-18-17)

<span id="page-14-0"></span>**[RS\_IPSEC\_00021] All algorithms which are classified as "MUST" in IETF RFC**

<span id="page-14-1"></span>**[RS\_IPSEC\_00022] IPsec's Security Policy Database (SPD) shall be configurable**

*Description:* IPsec's Security Policy Database (SPD) shall be configurable for IPs, IP ranges,

<span id="page-14-2"></span>**[RS\_IPSEC\_00023] IPsec's Security Policy Database (SPD) default behavior shall**

5

15 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

protocols, ports and port ranges according to IETF RFC 4301 section 4.4.1.1.

IPsec's Security Policy Database (SPD) default behaviour shall be BYPASS, that is not to use IPsec. That means, for any TCP/IP endpoints, for which no configuration can be found in the SPD, the traffic shall pass through without

All algorithms which are classified as "MUST" in IETF RFC 8247 shall be supported by IKEv2. Algorithms classified as "MUST-" or lower may be

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510,](#page-17-2) [RS\\_Main\\_00514](#page-17-3)

**8247 shall be supported by IKEv2** *Status:* DRAFT

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

supported. *Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 8247 [\[19\]](#page-18-19)

**for IPs, IP ranges, protocols, ports and port ranges** *Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 4301 [\[5\]](#page-18-5)

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

IPsec protections. *Rationale:* Support industry security standard

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

d

c

d

c

d

*Description:*

*Supporting Material:*

*Supporting Material:*

**be BYPASS**

*Description:*

4

<span id="page-15-0"></span>**[RS\_IPSEC\_00024] IPsec shall not be used to protect the following ports:**

*Description:* IPsec shall not be used to protect the following ports: 500/UDP and 4500/UDP:

<span id="page-15-1"></span>**[RS\_IPSEC\_00025] IPsec's Peer Authorization Database (PAD) shall be config-**

*Description:* IPsec's Peer Authorization Database (PAD) shall be configurable for use with X.509v3 certificates according to IETF RFC 4301 section 4.4.3.

16 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

*Use Case:* In-vehicle secure communication

–

**500/UDP and 4500/UDP: used by IKEv2**

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3)

–

**urable for use with X.509v3**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

used by IKEv2 *Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-6-3), [\[RS\\_IPSEC\\_00004\]](#page-7-1)

IETF RFC 4301 [\[5\]](#page-18-5)

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

d

c

d

c

<span id="page-16-0"></span>**[RS\_IPSEC\_00026] IPsec's Peer Authorization Database (PAD) shall be config-**

*Description:* IPsec's Peer Authorization Database (PAD) shall be configurable for use with

<span id="page-16-1"></span>**[RS\_IPSEC\_00027] It shall be possible to define the priority order of the algo-**

17 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

IKEv2 will be used to negotiate which algorithms are used during the IKEv2 INIT phase. It shall be possible, but not required, to set a priority ordering of the

**urable for use with pre-shared keys (PSK)**

d

c

d

c

*Supporting Material:*

*Description:*

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

pre-shared keys (PSK)

**rithms used by IKEv2 during the IKE\_INIT negotiations**

algorithms which can be used.

*Upstream requirements:* [RS\\_Main\\_00280,](#page-17-1) [RS\\_Main\\_00510](#page-17-2)

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-7-1)

[\[RS\\_IPSEC\\_00001\]](#page-6-3) [\[RS\\_IPSEC\\_00002\]](#page-6-4) [\[RS\\_IPSEC\\_00003\]](#page-7-0) [\[RS\\_IPSEC\\_00004\]](#page-7-1) [\[RS\\_IPSEC\\_00005\]](#page-8-0) [\[RS\\_IPSEC\\_00006\]](#page-8-1) [\[RS\\_IPSEC\\_00007\]](#page-8-2) [\[RS\\_IPSEC\\_00008\]](#page-9-0) [\[RS\\_IPSEC\\_00009\]](#page-9-1) [\[RS\\_IPSEC\\_00010\]](#page-9-2) [\[RS\\_IPSEC\\_00011\]](#page-10-0) [\[RS\\_IPSEC\\_00012\]](#page-10-1) [\[RS\\_IPSEC\\_00013\]](#page-11-0) [\[RS\\_IPSEC\\_00014\]](#page-11-1) [\[RS\\_IPSEC\\_00015\]](#page-11-2) [\[RS\\_IPSEC\\_00016\]](#page-12-0) [\[RS\\_IPSEC\\_00017\]](#page-12-1) [\[RS\\_IPSEC\\_00018\]](#page-12-2) [\[RS\\_IPSEC\\_00019\]](#page-13-0) [\[RS\\_IPSEC\\_00020\]](#page-13-1) [\[RS\\_IPSEC\\_00021\]](#page-14-0) [\[RS\\_IPSEC\\_00022\]](#page-14-1) [\[RS\\_IPSEC\\_00023\]](#page-14-2) [\[RS\\_IPSEC\\_00024\]](#page-15-0) [\[RS\\_IPSEC\\_00025\]](#page-15-1) [\[RS\\_IPSEC\\_00026\]](#page-16-0)

[\[RS\\_IPSEC\\_00003\]](#page-7-0) [\[RS\\_IPSEC\\_00004\]](#page-7-1) [\[RS\\_IPSEC\\_00005\]](#page-8-0) [\[RS\\_IPSEC\\_00006\]](#page-8-1) [\[RS\\_IPSEC\\_00007\]](#page-8-2) [\[RS\\_IPSEC\\_00008\]](#page-9-0) [\[RS\\_IPSEC\\_00009\]](#page-9-1) [\[RS\\_IPSEC\\_00010\]](#page-9-2) [\[RS\\_IPSEC\\_00011\]](#page-10-0) [\[RS\\_IPSEC\\_00012\]](#page-10-1) [\[RS\\_IPSEC\\_00013\]](#page-11-0) [\[RS\\_IPSEC\\_00014\]](#page-11-1) [\[RS\\_IPSEC\\_00015\]](#page-11-2) [\[RS\\_IPSEC\\_00016\]](#page-12-0) [\[RS\\_IPSEC\\_00017\]](#page-12-1) [\[RS\\_IPSEC\\_00018\]](#page-12-2) [\[RS\\_IPSEC\\_00019\]](#page-13-0) [\[RS\\_IPSEC\\_00020\]](#page-13-1) [\[RS\\_IPSEC\\_00021\]](#page-14-0) [\[RS\\_IPSEC\\_00022\]](#page-14-1) [\[RS\\_IPSEC\\_00023\]](#page-14-2) [\[RS\\_IPSEC\\_00024\]](#page-15-0) [\[RS\\_IPSEC\\_00025\]](#page-15-1) [\[RS\\_IPSEC\\_00026\]](#page-16-0)

[\[RS\\_IPSEC\\_00003\]](#page-7-0) [\[RS\\_IPSEC\\_00004\]](#page-7-1) [\[RS\\_IPSEC\\_00006\]](#page-8-1) [\[RS\\_IPSEC\\_00010\]](#page-9-2) [\[RS\\_IPSEC\\_00014\]](#page-11-1) [\[RS\\_IPSEC\\_00015\]](#page-11-2) [\[RS\\_IPSEC\\_00016\]](#page-12-0) [\[RS\\_IPSEC\\_00017\]](#page-12-1) [\[RS\\_IPSEC\\_00018\]](#page-12-2) [\[RS\\_IPSEC\\_00019\]](#page-13-0) [\[RS\\_IPSEC\\_00020\]](#page-13-1) [\[RS\\_IPSEC\\_00021\]](#page-14-0)

[\[RS\\_IPSEC\\_00027\]](#page-16-1)

[\[RS\\_IPSEC\\_00027\]](#page-16-1)

<span id="page-17-0"></span>**5 Requirements Tracing**

<span id="page-17-1"></span>**[RS\_Main\_00280]** Standardized Automotive

**Requirement Description Satisfied by**

Communication Protocols

of these.

The following table references the features specified in [\[20\]](#page-18-20) and links to the fulfillments

<span id="page-17-2"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_IPSEC\\_00001\]](#page-6-3) [\[RS\\_IPSEC\\_00002\]](#page-6-4)

<span id="page-17-3"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_IPSEC\\_00001\]](#page-6-3) [\[RS\\_IPSEC\\_00002\]](#page-6-4)

**Table 5.1: Requirements Tracing**

18 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

<span id="page-18-0"></span>**6 References**

<span id="page-18-2"></span>[2] Glossary

(AH)

(IKE) Peers

ESP and AH

curity Payload (ESP)

Encapsulating Security Payload (ESP)

<span id="page-18-20"></span>[20] Requirements on AUTOSAR Features

<span id="page-18-19"></span><span id="page-18-18"></span>[18] RFC 6379, Suite B Cryptographic Suites for IPsec

Internet Key Exchange Protocol Version 2 (IKEv2)

(IKEv2)

<span id="page-18-1"></span>[1] Standardization Template

<span id="page-18-4"></span>[4] strongSwan website

AUTOSAR\_FO\_TR\_Glossary

<https://www.strongswan.org>

<span id="page-18-7"></span>[6] RFC 4302, IP Authentication Header

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-18-3"></span>[3] Explanation of IPsec Implementation Guidelines

AUTOSAR\_AP\_EXP\_IPsecImplementationGuidelines

<span id="page-18-6"></span><span id="page-18-5"></span>[5] RFC 4301, Security Architecture for the Internet Protocol

<span id="page-18-9"></span><span id="page-18-8"></span>[8] RFC 7296, Internet Key Exchange Protocol Version 2 (IKEv2)

[9] RFC 4304, Extended Sequence Number (ESN) Addendum to IPsec Domain of

<span id="page-18-10"></span>[10] RFC 8221, Cryptographic Algorithm Implementation Requirements and Usage Guidance for Encapsulating Security Payload (ESP) and Authentication Header

<span id="page-18-11"></span>[11] RFC 4478, Repeated Authentication in Internet Key Exchange (IKEv2) Protocol

<span id="page-18-12"></span>[12] RFC 3706, A Traffic-Based Method of Detecting Dead Internet Key Exchange

<span id="page-18-13"></span>[13] RFC 7427, Signature Authentication in the Internet Key Exchange Version 2

<span id="page-18-14"></span>[14] RFC 4543, The Use of Galois Message Authentication Code (GMAC) in IPsec

<span id="page-18-16"></span>[16] RFC 4106, The Use of Galois/Counter Mode (GCM) in IPsec Encapsulating Se-

<span id="page-18-17"></span>[17] RFC 4309, Using Advanced Encryption Standard (AES) CCM Mode with IPsec

[19] RFC 8247, Algorithm Implementation Requirements and Usage Guidance for the

19 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

<span id="page-18-15"></span>[15] RFC 4494, The AES-CMAC-96 Algorithm and Its Use with IPsec

[7] RFC 4303, IP Encapsulating Security Payload (ESP)

Interpretation (DOI) for Internet Security Association

AUTOSAR\_CP\_RS\_Features

20 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol

<span id="page-20-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-20-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-20-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-20-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-20-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-20-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-20-8"></span>**A.2.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-20-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-20-5"></span>**A.2 Traceable item history of this document according to**

21 of 21 Document ID 970: AUTOSAR\_FO\_RS\_IPsecProtocol