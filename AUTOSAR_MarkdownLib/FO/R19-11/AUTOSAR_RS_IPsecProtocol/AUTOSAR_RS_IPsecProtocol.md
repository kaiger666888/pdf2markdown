**Document Title** Requirements on IPsec Protocol

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

1 of 17

**Document Identification No** 970

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 17

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-3-1) 4

[3 Acronyms and abbreviations](#page-3-2) 4

[4 Requirements Specification](#page-4-0) 5

[5 Requirements Tracing](#page-13-0) 14

[6 References](#page-15-0) 16

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

[4.1 Functional Overview](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [4.2 Functional Requirements](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Table of Contents**

3 of 17

<span id="page-3-0"></span>**1 Scope of Document**

Adaptive and Classic configurations.

Traceability.

for Traceability.

<span id="page-3-1"></span>**2 Conventions to be used**

<span id="page-3-2"></span>**3 Acronyms and abbreviations**

AH Authentication Header

ICV Integrity Check Value IKE Internet Key Exchange

IPsec Internet Protocol Security PAD Peer Authorization Database PKI Public Key Infrastructure

RAM Random Access Memory SA Security Association

V2X Vehicle to everything

AUTOSAR Glossary [\[2\]](#page-15-2).

4 of 17

SAD Security Association Database SPD Security Policy Database

TCP/IP Transmission Control Protocol / Internet Protocol

The acronyms/abbreviations and terms not provided in tables above are included in the

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

IP Internet Protocol

PSK Pre-Shared Keys

ESP Encapsulating Security Payload

IKEv2 Internet Key Exchange version 2

**Abbreviation / Acronym Description**

DB Database

This document defines requirements of IPsec in the AUTOSAR Foundation. The motivation is to ensure interoperability of IPsec within Adaptive platforms and between

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-15-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-15-1), chapter Support

<span id="page-4-0"></span>**4 Requirements Specification**

implementation can be checked for clarification.

<span id="page-4-2"></span>**4.2 Functional Requirements**

7.2

*Rationale:* To enable secured communication over IP

IETF RFC 4301 [\[5\]](#page-15-5)

<span id="page-4-4"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

*Rationale:* To enable secured communication over IP

*Use Case:* In-vehicle secure communication

may or may not be implemented

*Use Case:* In-vehicle secure communication

*Type:* valid

*Dependencies:* –

**cording to IETF RFC 4302** d

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

*Type:* valid

*Description:*

*Supporting Material:*

*Description:*

5 of 17

<span id="page-4-1"></span>**4.1 Functional Overview**

implementation explanatory [\[3\]](#page-15-3).

This chapter describes all requirements driving the work to define the IPsecProtocol.

IPsec is a standard for authentication and encryption on the IP protocol layer 3. How it works in general and is intended to be used in AUTOSAR is described in the IPsec

In general, strongSwan [\[4\]](#page-15-4) is used as reference. It is an open source implementation of IPsec. If there are any uncertainties about the IPsec protocol from the general RFCs describing it [\[5,](#page-15-5) [6,](#page-15-6) [7,](#page-15-7) [8\]](#page-15-8) or the requirements defined in this document, the strongSwan

<span id="page-4-3"></span>**[RS\_IPSEC\_00001] IPsec shall be supported according to IETF RFC 4301** d

IPsec shall be supported according to IETF RTF 4301. Limitation: all

**[RS\_IPSEC\_00002] The IP Authentication Header (AH) shall be supported ac-**

5

— AUTOSAR CONFIDENTIAL —

requirements related to tunnel mode are optional, e.g. section 5.1.2, 7.1 and

The IP Authentication Header (AH) shall be implemented in the TCP/IP stack as stated in IETF RFC 4302. Limitation: Section 3.1.2, related to tunnel mode,

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

4

<span id="page-5-0"></span>**[RS\_IPSEC\_00003] IP Encapsulating Security Payload (ESP) shall be supported**

The IP Encapsulating Security Payload (ESP) shall be implemented in the TCP/IP stack as stated in IETF RFC 4303. Limitation: Any section related to

tunnel mode, may or may not be implemented, e.g. section 3.1.2

**[RS\_IPSEC\_00004] The Internet Key Exchange (IKEv2) Protocol shall be sup-**

<span id="page-5-2"></span>**[RS\_IPSEC\_00005] Extended sequence numbers (ESN) for AH and ESP shall be**

5

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

*Description:* Extended sequence numbers (ESN) for AH and ESP shall be supported

The Internet Key Exchange (IKEv2) Protocol shall be implemented in the TCP/IP stack as stated in IETF RFC 7296. The old IKEv1 shall not be supported. Limitation: Support is limited to scenario 1.1.2 Endpoint-to-

IETF RFC 4302 [\[6\]](#page-15-6)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

*Rationale:* To enable secured communication over IP

IETF RFC 4303 [\[7\]](#page-15-7)

<span id="page-5-1"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

Endpoint Transport *Rationale:* To enable secured communication over IP

IETF RFC 7296 [\[8\]](#page-15-8)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

according to IETF RFC 4304

*Use Case:* In-vehicle secure communication

**supported according to IETF RFC 4304** d

*Use Case:* In-vehicle secure communication

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

6 of 17

**according to IETF RFC 4303** d

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

**ported according to IETF RFC 7296** d

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

*Type:* draft

*Type:* valid

*Type:* valid

4

<span id="page-6-1"></span>**[RS\_IPSEC\_00006] If encryption is used in IPsec, authentication shall be used**

*Description:* If encryption is used in IPsec, authentication shall be used as well according to

**[RS\_IPSEC\_00007] Pre-shared keys (PSK) may be used in combination with**

*Rationale:* Makes slightly faster startup possible, compared to using digital signatures, but

<span id="page-6-0"></span>**[RS\_IPSEC\_00008] Pre-shared keys (PSK) shall not be used for directly setting**

*Description:* Pre-shared keys (PSK) shall not be used for directly setting up IPsec security associations (SAs). See IETF RFC 8221 section 3

5

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

*Description:* Pre-shared keys (PSK) may be used in combination with IKEv2

at the cost of additional key management

*Rationale:* To enable secured communication over IP *Dependencies:* [\[RS\\_IPSEC\\_00002\]](#page-4-4), [\[RS\\_IPSEC\\_00003\]](#page-5-0)

IETF RFC 4304 [\[9\]](#page-15-10)

IETF RFC 8221 section 4

*Rationale:* Unauthenticated encryption is insecure

IETF RFC 8221 [\[10\]](#page-15-11)

<span id="page-6-2"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

*Use Case:* In-vehicle secure communication

*Use Case:* In-vehicle secure communication

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

–

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

**up IPsec security associations (SAs)** d

*Use Case:* In-vehicle secure communication

*Supporting Material:*

**as well** d

*Supporting Material:*

**IKEv2** d

*Supporting Material:*

7 of 17

*Type:* draft

*Type:* valid

*Type:* valid

4

<span id="page-7-0"></span>**[RS\_IPSEC\_00009] Counter mode encryption algorithms shall not be used in**

**[RS\_IPSEC\_00010] IKEv2 shall support periodic reauthentication and rekeying** d

*Description:* IKEv2 shall support periodic reauthentication and rekeying of the IKEv2

*Rationale:* Considered good security practice, limits usefulness of stolen keys to shorter

**[RS\_IPSEC\_00011] IKEv2 shall support a seamless handover of exchanged keys**

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

Counter mode encryption algorithms, e.g. ENCR\_AES\_CCM\_16 and

when setting up SAs directly according to IETF RFC 8221 section 3

ENCR\_AES\_GCM\_16, shall not be used in combination with pre-shared keys

communication partners according to IETF RFC 7296 section 1.3.2 and 1.3.3

**combination with pre-shared keys when setting up SAs directly** d

*Rationale:* Counter mode algorithms break even more security assumptions than

*Rationale:* Using PSKs to set up SAs directly would break many security features like perfect forward secrecy and make replay attacks easier

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

<span id="page-7-1"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

*Type:* valid

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

d

8 of 17

*Use Case:* In-vehicle secure communication

IETF RFC 8221 [\[10\]](#page-15-11)

[\[RS\\_IPSEC\\_00008\]](#page-6-0)

IETF RFC 8221 [\[10\]](#page-15-11)

*Use Case:* In-vehicle secure communication

time periods

*Use Case:* In-vehicle secure communication

IETF RFC 7296 [\[8\]](#page-15-8)

<span id="page-7-2"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

IKEv2 shall support a seamless handover of exchanged keys according to IETF RFC 7296 section 2.8. That means, during rekeying or reauthentication it should create new overlapping SAs first before it deletes the old SAs ("make before break"), so that the service is not interrupted. IETF RFC 4478 may be

*Type:* valid

*Type:* valid

*Type:* valid

supported.

*Use Case:* In-vehicle secure communication

**the deleted SAs immediately after the next startup** d

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

<span id="page-8-0"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

**cates with digital signatures** d

*Use Case:* In-vehicle secure communication

*Use Case:* In-vehicle secure communication

IETF RFC 7296 [\[8\]](#page-15-8)

<span id="page-8-1"></span>**[RS\_IPSEC\_00013] IKEv2 shall support dead peer detection** d

IETF RFC 3706 may be supported.

*Rationale:* Bandwidth management, to avoid sending data to dead peers

IETF RFC 7296 [\[8\]](#page-15-8), IETF RFC 3706 [\[12\]](#page-15-13)

*Rationale:* To avoid service interruption during rekeying phases

IETF RFC 7296 [\[8\]](#page-15-8), IETF RFC 4478 [\[11\]](#page-15-12)

**[RS\_IPSEC\_00012] IKEv2 shall gracefully delete all SAs on shutdown and rebuild**

*Description:* IKEv2 shall gracefully delete all SAs on shutdown according to IETF RFC 7296

*Rationale:* To keep the stateless properties of IPsec while minimizing service interruptions

*Description:* IKEv2 shall use dead peer detection according to IETF RFC 7296 section 2.4.

<span id="page-8-2"></span>**[RS\_IPSEC\_00014] IKEv2 shall support authentication based on X.509v3 certifi-**

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

section 1.4.1 and rebuild the deleted SAs immediately after the next startup.

*Description:*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

9 of 17

*Type:* valid

*Type:* valid

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**octets** d

10 of 17

*Description:* IKEv2 shall support authentication based on X.509v3 certificates with digital

<span id="page-9-0"></span>**[RS\_IPSEC\_00015] IPsec shall support the following authentication algorithm:**

**[RS\_IPSEC\_00016] IPsec shall support the following authentication algorithm:**

<span id="page-9-2"></span>**[RS\_IPSEC\_00017] IPsec shall support the following encryption algorithm: AES Galois/Counter Mode with 256 bit keys and an integrity check value (ICV) of 16**

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

IPsec shall support the following authentication algorithm: AES Cipher-based Message Authentication Code (AUT H\_AES\_CMAC\_96) with 128 bit keys

IPsec shall support the following authentication algorithm: AES Galois Message Authentication Code (AUT H\_AES\_256\_GMAC) with 256 bit keys

signatures according to IETF RFC 7427.

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 7427 [\[13\]](#page-15-14)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

**AES Galois Message Authentication Code with 256 bit keys** d

according to IETF RFC 4543

*Dependencies:* [\[RS\\_IPSEC\\_00002\]](#page-4-4), [\[RS\\_IPSEC\\_00003\]](#page-5-0), [\[RS\\_IPSEC\\_00004\]](#page-5-1)

**AES Cipher-based Message Authentication Code with 128 bit keys** d

*Dependencies:* [\[RS\\_IPSEC\\_00002\]](#page-4-4), [\[RS\\_IPSEC\\_00003\]](#page-5-0), [\[RS\\_IPSEC\\_00004\]](#page-5-1)

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 4543 [\[14\]](#page-16-0)

<span id="page-9-1"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

according to IETF RFC 4494

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 4494 [\[15\]](#page-16-1)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

IPsec shall support the following encryption algorithm: AES Galois/Counter Mode (ENCR\_AES\_GCM\_16) with 256 bit keys and an integrity check value

IPsec shall support the following encryption algorithm: AES in Counter with CBC-Mac Mode (ENCR\_AES\_CCM\_16) with 256 bit keys and an integrity

(ICV) of 16 octets according to IETF RFC 4106

<span id="page-10-0"></span>**[RS\_IPSEC\_00018] IPsec shall support the following encryption algorithm: AES in Counter with CBC-Mac Mode with 256 bit keys and an integrity check value**

check value (ICV) of 16 octets according to IETF RFC 4309

<span id="page-10-1"></span>**[RS\_IPSEC\_00019] IPsec and IKEv2 shall support the following cryptographic suite: Suite-B-GMAC-256. If NULL encryption is used, authentication shall be**

> IPsec and IKEv2 shall support the following cryptographic suite: Suite-B-GMAC-256 according to IETF RFC 6379 section 3.4. If NULL encryption is used, authentication shall be provided by AH instead of ESP

**[RS\_IPSEC\_00020] IPsec and IKEv2 shall support the following cryptographic suite: Suite-B-GMAC-128. If NULL encryption is used, authentication shall be**

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00003\]](#page-5-0), [\[RS\\_IPSEC\\_00004\]](#page-5-1)

IETF RFC 6379 [\[18\]](#page-16-4)

<span id="page-10-2"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

**provided by AH instead of ESP** d

**provided by AH instead of ESP** d

*Type:* valid

*Description:*

*Supporting Material:*

11 of 17

*Dependencies:* [\[RS\\_IPSEC\\_00003\]](#page-5-0), [\[RS\\_IPSEC\\_00004\]](#page-5-1)

IETF RFC 4309 [\[17\]](#page-16-3)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

*Dependencies:* [\[RS\\_IPSEC\\_00003\]](#page-5-0), [\[RS\\_IPSEC\\_00004\]](#page-5-1)

IETF RFC 4106 [\[16\]](#page-16-2)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

*Type:* draft

*Description:*

*Supporting Material:*

**(ICV) of 16 octets** d

*Description:*

*Supporting Material:*

*Type:* draft

IPsec and IKEv2 shall support the following cryptographic suite: Suite-B-GMAC-128 according to IETF RFC 6379 section 3.3. If NULL encryption is used, authentication shall be provided by AH instead of ESP

**[RS\_IPSEC\_00021] All algorithms which are classified as "MUST" in IETF RFC**

<span id="page-11-1"></span>**[RS\_IPSEC\_00022] IPsec's Security Policy Database (SPD) shall be configurable**

*Description:* IPsec's Security Policy Database (SPD) shall be configurable for IPs, IP ranges,

**[RS\_IPSEC\_00023] IPsec's Security Policy Database (SPD) default behavior shall**

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

protocols, ports and port ranges according to IETF RFC 4301 section 4.4.1.1.

All algorithms which are classified as "MUST" in IETF RFC 8247 shall be supported by IKEv2. Algorithms classified as "MUST-" or lower may be

*Type:* valid

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

**8247 shall be supported by IKEv2** d

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

supported. *Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 8247 [\[19\]](#page-16-5)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

**for IPs, IP ranges, protocols, ports and port ranges** d

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

IETF RFC 4301 [\[5\]](#page-15-5)

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

<span id="page-11-2"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Type:* draft

*Type:* valid

*Dependencies:* [\[RS\\_IPSEC\\_00003\]](#page-5-0), [\[RS\\_IPSEC\\_00004\]](#page-5-1)

IETF RFC 6379 [\[18\]](#page-16-4)

<span id="page-11-0"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510,](#page-14-1) [RS\\_Main\\_00514\)](#page-15-9)*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

**be BYPASS** d

12 of 17

IPsec's Security Policy Database (SPD) default behaviour shall be BYPASS, that is not to use IPsec. That means, for any TCP/IP endpoints, for which no configuration can be found in the SPD, the traffic shall pass through without

**[RS\_IPSEC\_00024] IPsec shall not be used to protect the following ports:**

*Description:* IPsec shall not be used to protect the following ports: 500/UDP and 4500/UDP:

<span id="page-12-1"></span>**[RS\_IPSEC\_00025] IPsec's Peer Authorization Database (PAD) shall be config-**

*Description:* IPsec's Peer Authorization Database (PAD) shall be configurable for use with X.509v3 certificates according to IETF RFC 4301 section 4.4.3.

**[RS\_IPSEC\_00026] IPsec's Peer Authorization Database (PAD) shall be config-**

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

*Type:* valid

*Type:* valid

IPsec protections. *Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

–

<span id="page-12-0"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3)

–

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

**urable for use with X.509v3** d

*Type:* valid

**500/UDP and 4500/UDP: used by IKEv2** d

used by IKEv2 *Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

**urable for use with pre-shared keys (PSK)** d

<span id="page-12-2"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Dependencies:* [\[RS\\_IPSEC\\_00001\]](#page-4-3), [\[RS\\_IPSEC\\_00004\]](#page-5-1)

IETF RFC 4301 [\[5\]](#page-15-5)

*Description:*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

13 of 17

*Description:* IPsec's Peer Authorization Database (PAD) shall be configurable for use with

**[RS\_IPSEC\_00027] It shall be possible to define the priority order of the algo-**

The following table references the features specified in [\[20\]](#page-16-6) and links to the fulfillments

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

**Feature Description Satisfied by**

IKEv2 will be used to negotiate which algorithms are used during the IKEv2 INIT phase. It shall be possible, but not required, to set a priority ordering of the

pre-shared keys (PSK)

**rithms used by IKEv2 during the IKE\_INIT negotiations** d

algorithms which can be used.

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Rationale:* Support industry security standard

*Use Case:* In-vehicle secure communication

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

<span id="page-13-1"></span>c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

*Dependencies:* [\[RS\\_IPSEC\\_00004\]](#page-5-1)

c*[\(RS\\_Main\\_00280,](#page-14-0) [RS\\_Main\\_00510\)](#page-14-1)*

<span id="page-13-0"></span>**5 Requirements Tracing**

*Type:* valid

*Type:* valid

*Supporting Material:*

*Description:*

*Supporting Material:*

of these.

14 of 17

<span id="page-14-0"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized automotive communication protocols

<span id="page-14-1"></span>**[RS\_Main\_00510]** AUTOSAR shall support secure onboard communication

— AUTOSAR CONFIDENTIAL —

15 of 17

AUTOSAR FO R19-11

[\[RS\\_IPSEC\\_00001\]](#page-4-3) [\[RS\\_IPSEC\\_00002\]](#page-4-4) [\[RS\\_IPSEC\\_00003\]](#page-5-0) [\[RS\\_IPSEC\\_00004\]](#page-5-1) [\[RS\\_IPSEC\\_00005\]](#page-5-2) [\[RS\\_IPSEC\\_00006\]](#page-6-1) [\[RS\\_IPSEC\\_00007\]](#page-6-2) [\[RS\\_IPSEC\\_00008\]](#page-6-0) [\[RS\\_IPSEC\\_00009\]](#page-7-0) [\[RS\\_IPSEC\\_00010\]](#page-7-1) [\[RS\\_IPSEC\\_00011\]](#page-7-2) [\[RS\\_IPSEC\\_00012\]](#page-8-0) [\[RS\\_IPSEC\\_00013\]](#page-8-1) [\[RS\\_IPSEC\\_00014\]](#page-8-2) [\[RS\\_IPSEC\\_00015\]](#page-9-0) [\[RS\\_IPSEC\\_00016\]](#page-9-1) [\[RS\\_IPSEC\\_00017\]](#page-9-2) [\[RS\\_IPSEC\\_00018\]](#page-10-0) [\[RS\\_IPSEC\\_00019\]](#page-10-1) [\[RS\\_IPSEC\\_00020\]](#page-10-2) [\[RS\\_IPSEC\\_00021\]](#page-11-0) [\[RS\\_IPSEC\\_00022\]](#page-11-1) [\[RS\\_IPSEC\\_00023\]](#page-11-2) [\[RS\\_IPSEC\\_00024\]](#page-12-0) [\[RS\\_IPSEC\\_00025\]](#page-12-1) [\[RS\\_IPSEC\\_00026\]](#page-12-2) [\[RS\\_IPSEC\\_00027\]](#page-13-1)

[\[RS\\_IPSEC\\_00001\]](#page-4-3) [\[RS\\_IPSEC\\_00002\]](#page-4-4) [\[RS\\_IPSEC\\_00003\]](#page-5-0) [\[RS\\_IPSEC\\_00004\]](#page-5-1) [\[RS\\_IPSEC\\_00005\]](#page-5-2) [\[RS\\_IPSEC\\_00006\]](#page-6-1) [\[RS\\_IPSEC\\_00007\]](#page-6-2) [\[RS\\_IPSEC\\_00008\]](#page-6-0) [\[RS\\_IPSEC\\_00009\]](#page-7-0) [\[RS\\_IPSEC\\_00010\]](#page-7-1) [\[RS\\_IPSEC\\_00011\]](#page-7-2) [\[RS\\_IPSEC\\_00012\]](#page-8-0) [\[RS\\_IPSEC\\_00013\]](#page-8-1) [\[RS\\_IPSEC\\_00014\]](#page-8-2) [\[RS\\_IPSEC\\_00015\]](#page-9-0) [\[RS\\_IPSEC\\_00016\]](#page-9-1) [\[RS\\_IPSEC\\_00017\]](#page-9-2) [\[RS\\_IPSEC\\_00018\]](#page-10-0) [\[RS\\_IPSEC\\_00019\]](#page-10-1) [\[RS\\_IPSEC\\_00020\]](#page-10-2) [\[RS\\_IPSEC\\_00021\]](#page-11-0) [\[RS\\_IPSEC\\_00022\]](#page-11-1) [\[RS\\_IPSEC\\_00023\]](#page-11-2) [\[RS\\_IPSEC\\_00024\]](#page-12-0) [\[RS\\_IPSEC\\_00025\]](#page-12-1) [\[RS\\_IPSEC\\_00026\]](#page-12-2) [\[RS\\_IPSEC\\_00027\]](#page-13-1)

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

<span id="page-15-9"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

<span id="page-15-0"></span>**6 References**

<span id="page-15-1"></span>[1] System Template

<span id="page-15-4"></span>[4] strongSwan website

<span id="page-15-2"></span>[2] Glossary

(AH)

(IKE) Peers

(IKEv2)

16 of 17

AUTOSAR\_TPS\_SystemTemplate

<span id="page-15-3"></span>[3] Explanation of IPsec Implementation Guidelines AUTOSAR\_EXP\_IPsecImplementationGuidelines

<span id="page-15-6"></span><span id="page-15-5"></span>[5] RFC 4301, Security Architecture for the Internet Protocol

<span id="page-15-10"></span>[8] RFC 7296, Internet Key Exchange Protocol Version 2 (IKEv2)

[9] RFC 4304, Extended Sequence Number (ESN) Addendum to IPsec Domain of

<span id="page-15-11"></span>[10] RFC 8221, Cryptographic Algorithm Implementation Requirements and Usage Guidance for Encapsulating Security Payload (ESP) and Authentication Header

<span id="page-15-13"></span><span id="page-15-12"></span>[11] RFC 4478, Repeated Authentication in Internet Key Exchange (IKEv2) Protocol

[12] RFC 3706, A Traffic-Based Method of Detecting Dead Internet Key Exchange

<span id="page-15-14"></span>[13] RFC 7427, Signature Authentication in the Internet Key Exchange Version 2

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

<span id="page-15-8"></span>[7] RFC 4303, IP Encapsulating Security Payload (ESP)

Interpretation (DOI) for Internet Security Association

AUTOSAR\_TR\_Glossary

<https://www.strongswan.org>

<span id="page-15-7"></span>[6] RFC 4302, IP Authentication Header

AUTOSAR FO R19-11

[\[RS\\_IPSEC\\_00001\]](#page-4-3) [\[RS\\_IPSEC\\_00002\]](#page-4-4) [\[RS\\_IPSEC\\_00003\]](#page-5-0) [\[RS\\_IPSEC\\_00004\]](#page-5-1) [\[RS\\_IPSEC\\_00006\]](#page-6-1) [\[RS\\_IPSEC\\_00010\]](#page-7-1) [\[RS\\_IPSEC\\_00014\]](#page-8-2) [\[RS\\_IPSEC\\_00015\]](#page-9-0) [\[RS\\_IPSEC\\_00016\]](#page-9-1) [\[RS\\_IPSEC\\_00017\]](#page-9-2) [\[RS\\_IPSEC\\_00018\]](#page-10-0) [\[RS\\_IPSEC\\_00019\]](#page-10-1) [\[RS\\_IPSEC\\_00020\]](#page-10-2) [\[RS\\_IPSEC\\_00021\]](#page-11-0)

<span id="page-16-0"></span>[14] RFC 4543, The Use of Galois Message Authentication Code (GMAC) in IPsec

[16] RFC 4106, The Use of Galois/Counter Mode (GCM) in IPsec Encapsulating Se-

<span id="page-16-3"></span>[17] RFC 4309, Using Advanced Encryption Standard (AES) CCM Mode with IPsec

[19] RFC 8247, Algorithm Implementation Requirements and Usage Guidance for the

— AUTOSAR CONFIDENTIAL —

Document ID 970: AUTOSAR\_RS\_IPsecProtocol

<span id="page-16-2"></span><span id="page-16-1"></span>[15] RFC 4494, The AES-CMAC-96 Algorithm and Its Use with IPsec

ESP and AH

curity Payload (ESP)

Encapsulating Security Payload (ESP)

<span id="page-16-6"></span>[20] Requirements on AUTOSAR Features

AUTOSAR\_RS\_Features

17 of 17

<span id="page-16-5"></span><span id="page-16-4"></span>[18] RFC 6379, Suite B Cryptographic Suites for IPsec

Internet Key Exchange Protocol Version 2 (IKEv2)