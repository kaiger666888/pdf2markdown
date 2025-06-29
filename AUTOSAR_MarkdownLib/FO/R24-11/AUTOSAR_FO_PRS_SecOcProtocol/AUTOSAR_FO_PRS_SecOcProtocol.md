• Removal of implementation specific

• Removal of configuration parameters not used in the document and not relavant

• Added new spec items and refined the existing spec items according to the

• Removal of implementation specific

• Removal of implementation specific

• Update of configuration parameters

Communication Protocol

**Document Title** Specification of Secure Onboard

**Document Change History**

contents

for PRS.

contents

contents

PRS relevance.

• Editorial changes

• Editorial changes

• no content changes

• Initial release

1 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 969

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

Protocol

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Protocol

[1 Introduction and overview](#page-4-0) 5

[2 Use Cases](#page-7-0) 8

[3 Protocol Requirements](#page-8-0) 9

[4 Definition of terms and acronyms](#page-9-0) 10

[5 Protocol specification](#page-11-0) 12

[3.1 Requirements Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Acronyms and abbreviations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Definition of terms](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Specification of the security solution](#page-11-1) . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Basic entities of the security solution](#page-11-2) . . . . . . . . . . . . . . . 12 [5.1.2 Authentication of I-PDUs](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [5.1.3 Verification of I-PDUs](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.3.1 Successful verification of I-PDUs](#page-19-0) . . . . . . . . . . . . 20 [5.1.3.2 Error handling and discarding of reception](#page-19-1) . . . . . . . 20

[5.2 Error detection](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.3 Security Profiles](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.3.1 Overview of security profiles](#page-19-4) . . . . . . . . . . . . . . . . . . . 20 [5.3.2 SecOC Profile 1 \(or 24Bit-CMAC-8Bit-FV\)](#page-20-0) . . . . . . . . . . . . 21 [5.3.3 SecOC Profile 2 \(or 24Bit-CMAC-No-FV\)](#page-20-1) . . . . . . . . . . . . 21 [5.3.4 SecOC Profile 3 \(or JASPAR\)](#page-21-0) . . . . . . . . . . . . . . . . . . . 22

[6 Configuration parameters](#page-22-0) 23

[7 Protocol usage and guidelines](#page-25-0) 26

[8 References](#page-26-0) 27

[A Change history of AUTOSAR traceable items](#page-27-0) 28

3 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

[R24-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [A.1.1 Added Specification Items in R24-11](#page-27-2) . . . . . . . . . . . . . . . 28 [A.1.2 Changed Specification Items in R24-11](#page-27-3) . . . . . . . . . . . . . 28

[A.1 Change History of this document according to AUTOSAR Release](#page-27-1)

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-5-0) . . . . . . . . . . . . . . . . . . . 6 [1.2.1.1 Adaptation in case of asymmetric approach](#page-5-1) . . . . . . 6 [1.2.2 Limitations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Dependencies to other protocol layers](#page-6-1) . . . . . . . . . . . . . . 7 [1.3.2 Dependencies to other standards and norms](#page-6-2) . . . . . . . . . . 7 [1.3.3 Dependencies to the Application Layer](#page-6-3) . . . . . . . . . . . . . 7

**Contents**

Protocol

[A.1.3 Deleted Specification Items in R24-11](#page-27-4) . . . . . . . . . . . . . . 28

4 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

Protocol

<span id="page-4-0"></span>**1 Introduction and overview**

ECU to implement a [SecOC](#page-9-3) module.

comes from the right ECU and has the correct value.

the sending side [SecOC](#page-9-3) during creation of the [Authenticator](#page-9-5).

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

can be used.

**Authentication and integrity protection** of sensitive data is necessary to protect correct and safe functionality of the vehicle systems - this ensures that received data

The [SecOC](#page-9-3) protocol as described in this document provides a mechanism to verify the authenticity and freshness of PDU based communication between ECUs within the vehicle architecture. The approach requires both the sending ECU and the receiving

On the sender side, the [SecOC](#page-9-3) module creates a [Secured I-PDU](#page-10-0) by adding authentication information to the outgoing [Authentic I-PDU](#page-9-4). The authentication information comprises of an [Authenticator](#page-9-5) (e.g. Message Authentication Code) and optionally a Freshness Value. Regardless if the Freshness Value is or is not included in the Secure I-PDU payload, the Freshness Value is considered during generation of the [Authenticator](#page-9-5). On the receiver side, the [SecOC](#page-9-3) module checks the freshness and authenticity of the [Authentic I-PDU](#page-9-4) by verifying the authentication information that has been appended by the sending side [SecOC](#page-9-3) module. To verify the authenticity and freshness of an [Authentic I-PDU](#page-9-4), the [Secured I-PDU](#page-10-0) provided to the receiving side [SecOC](#page-9-3) should be the same [Secured I-PDU](#page-10-0) provided by the sending side [SecOC](#page-9-3) and the receiving side [SecOC](#page-9-3) should have knowledge of the Freshness Value used by

The [SecOC](#page-9-3) protocol aims for resource-efficient and appropriate authentication mechanisms for critical data on the level of PDUs. The authentication mechanisms shall be seamlessly integrated with the current AUTOSAR communication systems. The impact with respect to resource consumption should be as small as possible in order to allow protection as add-on for legacy systems. The specification is based on the assumption that mainly symmetric authentication approaches with message authentication codes (MACs) are used. They achieve the same level of security with much smaller keys than asymmetric approaches and can be implemented compactly and efficiently in software and in hardware. However, the specification provides the necessary level of abstraction so that both, symmetric approaches as well as asymmetric authentication approaches

The [SecOC](#page-9-3) protocol is used in all ECUs where secure communication is necessary.

5 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

Protocol

<span id="page-5-0"></span>**1.2.1 Constraints and assumptions**

must be made:

<span id="page-5-2"></span>**1.2.2 Limitations**

Configuration Parameters.)

<span id="page-5-1"></span>**1.2.1.1 Adaptation in case of asymmetric approach**

whether the verification passed or failed.

assumes the communication is realized over ethernet.

Although this document consequently uses the terms and concepts from symmetric cryptography, the [SecOC](#page-9-3) protocol supports both symmetric and asymmetric cryptographic algorithms. In case of an asymmetric approach using digital signatures instead of the MAC-approach described throughout the whole document, some adaptations

1. Instead of a shared secret between sender and (all) receivers, a key pair consisting of public key and secret key is used. The secret (or private) key is used by the sender to generate the signature, the corresponding public keys is used by (all) receiver(s) to verify the signature. The private key must not be feasibly computable from the public key and it shall not be assessable by the receivers.

2. In order to verify a message, the receiver needs access to the complete signature / output of the signature generation algorithm. Therefore, a truncation of the signature as proposed in the [MAC](#page-9-6) case is NOT possible. The parameter [SecO-](#page-23-0)[CAuthInfoTruncLength](#page-23-0) has to be set to the complete length of the signature.

3. The signature verification uses a different algorithm then the signature generation. So instead of "rebuilding" the [MAC](#page-9-6) on receiver side and comparing it with the received (truncated) [MAC](#page-9-6) as given above, the receiver / verifier performs the verification algorithm using the DataToAuthenticator (including full counter) and the signature as inputs and getting a Boolean value as output, determining

The protocol specification aims to ensure compatibility between AP and CP, and it

Depending of the communication paradigm between AP and CP, the functionality of the protocol is limited. In the case of SOME/IP, the protocol will not support separate transmission of Authentic PDU and Cryptographic PDU and will not support usage of part of the payload as freshness information. (the details are described in the chapter

6 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

Protocol

<span id="page-6-0"></span>**1.3 Dependencies**

the protocol specification.

<span id="page-6-1"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-6-2"></span>**1.3.2 Dependencies to other standards and norms**

[publications/fips/fips180-4/fips-180-4.pdf](http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf)

[publications/fips/fips197/fips-197.pdf](http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf)

<span id="page-6-3"></span>**1.3.3 Dependencies to the Application Layer**

monitor the verification results.

[\[1\]](#page-26-1) *IEC 7498-1 The Basic Model, IEC Norm, 1994*

The interaction of [SecOC](#page-9-3) with the lower layer of the communication stack will depend on the on the platform architecture (AP or CP), and in the case of a CP implementation, it will also depend on the type of transmission: direct transmission, triggered transmission or transport protocol. These design specific dependencies are not part of

[\[2\]](#page-26-2) *National Institute of Standards and Technology (NIST): FIPS-180-4, Secure Hash Standard (SHS), March 2012*, available electronically at [http://csrc.nist.gov/](http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf)

[\[3\]](#page-26-3) *FIPS Pub 197: Advanced Encryption Standard (AES), U.S. Department of Commerce, Information Technology Laboratory (ITL), National Institute of Standards and Technology (NIST), Gaithersburg, MD, USA, Federal Information Processing Standards Publication, 2001*, electronically available at [http://csrc.nist.gov/](http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf)

The [SecOC](#page-9-3) protocol does not have dependencies to typical Automotive application. However, it relies on the existence of a software component that provides a freshness information. In addition, there could also be specialized applications that trigger a modification in [SecOC](#page-9-3) behavior (e.g. for development purpose) or applications that

7 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

Protocol

Secure communication between AP and CP using

Secure communication between AP and CP using signal-based communication and SignalToService

<span id="page-7-0"></span>**2 Use Cases**

**UC\_001** SecOC

**UC\_002** SecOC

*ID Name Description*

SignalBased

SOME/IP

translation

8 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

SOME/IP

Protocol

[\[PRS\\_SecOc\\_00103\]](#page-14-0) [\[PRS\\_SecOc\\_00104\]](#page-14-1) [\[PRS\\_SecOc\\_00105\]](#page-14-2) [\[PRS\\_SecOc\\_00125\]](#page-13-2) [\[PRS\\_SecOc\\_00126\]](#page-14-3) [\[PRS\\_SecOc\\_00127\]](#page-14-4) [\[PRS\\_SecOc\\_00200\]](#page-15-1) [\[PRS\\_SecOc\\_00206\]](#page-15-2) [\[PRS\\_SecOc\\_00208\]](#page-16-0) [\[PRS\\_SecOc\\_00210\]](#page-16-1) [\[PRS\\_SecOc\\_00211\]](#page-16-2) [\[PRS\\_SecOc\\_00213\]](#page-16-3) [\[PRS\\_SecOc\\_00215\]](#page-17-1) [\[PRS\\_SecOc\\_00216\]](#page-17-2) [\[PRS\\_SecOc\\_00220\]](#page-17-3) [\[PRS\\_SecOc\\_00221\]](#page-15-3) [\[PRS\\_SecOc\\_00222\]](#page-15-4) [\[PRS\\_SecOc\\_00223\]](#page-18-0) [\[PRS\\_SecOc\\_00300\]](#page-17-4) [\[PRS\\_SecOc\\_00306\]](#page-18-1) [\[PRS\\_SecOc\\_00309\]](#page-18-2) [\[PRS\\_SecOc\\_00316\]](#page-18-3) [\[PRS\\_SecOc\\_00317\]](#page-19-5) [\[PRS\\_SecOc\\_00320\]](#page-19-6) [\[PRS\\_SecOc\\_00342\]](#page-19-7) [\[PRS\\_SecOc\\_00600\]](#page-20-2) [\[PRS\\_SecOc\\_00610\]](#page-20-3) [\[PRS\\_SecOc\\_00620\]](#page-20-4)

[\[PRS\\_SecOc\\_00630\]](#page-21-1)

<span id="page-8-0"></span>**3 Protocol Requirements**

<span id="page-8-1"></span>**3.1 Requirements Traceability**

**Requirement Description Satisfied by**

<span id="page-8-2"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[PRS\\_SecOc\\_00101\]](#page-13-0) [\[PRS\\_SecOc\\_00102\]](#page-13-1)

**Table 3.1: Requirements Tracing**

9 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

Protocol

of which is secured during network transmission by means of the Secured I-PDU. The secured content comprises the complete I-

applies to both entities and information itself. Two parties entering into a communication should identify each other. Information delivered over a channel should be authenticated as to origin, date of origin, data content, time sent, etc. For these reasons, this aspect of cryptography is usually subdivided into two major classes: entity authentication and data origin authentication. Data origin authentication implicitly provides data integrity (for if

a part thereof) and an Authenticator (or a part thereof). Authentication Information are the additional pieces of information that

tion. In general, the term Message Authentication Code (MAC) is used for symmetric approaches while the term Signature or Digital Signature refers to asymmetric approaches having different

in an unauthorized manner since the time it was created, transmitted, or stored by an authorized source. To assure data integrity, one should have the ability to detect data manipulation by unauthorized parties. Data manipulation includes such things as

party is corroborated as the (original) source of specified data created at some (typically unspecified) time in the past. By defi-

nition, data origin authentication includes data integrity.

a message is modified, the source has changed).

are added by SecOC to realize the Secured I-PDU.

<span id="page-9-0"></span>**4 Definition of terms and acronyms**

<span id="page-9-6"></span><span id="page-9-3"></span>SecOC Secure Onboard Communication MAC Message Authentication Code

<span id="page-9-4"></span>Authentic I-PDU An Authentic I-PDU is an arbitrary AUTOSAR I-PDU the content

PDU or a part of the I-PDU. Authentication Authentication is a service related to identification. This function

<span id="page-9-7"></span>Authentication Information The Authentication Information consists of a Freshness Value (or

<span id="page-9-5"></span>Authenticator Authenticator is data that is used to provide message authentica-

properties and constraints. Data integrity Data integrity is the property whereby data has not been altered

insertion, deletion, and substitution. Data origin authentication Data origin authentication is a type of authentication whereby a

10 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

<span id="page-9-1"></span>**4.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

**Terms: Description:**

<span id="page-9-2"></span>**4.2 Definition of terms**

<span id="page-9-9"></span><span id="page-9-8"></span>FV Freshness Value FM Freshness Manager Protocol

In unilateral authentication, one side proves identity. The requesting side is not even authenticated to the extent of proving that it is allowed to request authentication. In bilateral authentication, the requester is also authenticated at least (see below) to prove the privilege of requesting. There is an efficient and more secure way to authenticate both endpoints, based on the bilateral authentication described above. Along with the authentication (in the second message) requested initially by the receiver (in the first message), the sender also requests an authentication. The receiver sends a third message providing the authentication requested by the sender. This is only three messages (in contrast

(through acquisition of corroborative evidence) of the identity of a second party involved in a protocol, and that the second has actually participated (i.e., is active at, or immediately prior to, the

**Note:** Entity authentication means to prove presence and operational readiness of a communication endpoint. This is for example often done by proving access to a cryptographic key and knowledge of a secret. It is necessary to do this without disclosing either key or secret. Entity authentication can be used to prevent record-and-replay attacks. Freshness of messages only complicates them by the need to record a lifetime and corrupt either senders or receivers (real-time) clock. Entity authentication is triggered by the receiver, i.e. the one to be convinced, while the sender has to react by convincing.

Record and replay attacks on entity authentication are usually prevented by allowing the receiver some control over the authentication process. In order to prevent the receiver from using this control for steering the sender to malicious purposes or from determining a key or a secret ("oracle attack"), the sender can add more randomness. If not only access to a key (implying membership to a privileged group) but also individuality is to be proven, the sender additionally adds and authenticates its unique identi-

gin authentication. It provides data origin authentication with respect to the original message source (and data integrity, but no

of an Authentic I-PDU supplemented by additional Authentication

mented to additionally provide uniqueness and timeliness guarantees on data (thus preventing undetectable message replay).

to four with two unilateral messages).

Entity authentication Entity authentication is the process whereby one party is assured

time the evidence is acquired).

fication.

Information.

Message authentication Message authentication is a term used analogously with data ori-

<span id="page-10-0"></span>Secured I-PDU A Secured I-PDU is an AUTOSAR I-PDU that contains Payload

Transaction authentication Transaction authentication denotes message authentication aug-

11 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

uniqueness and timeliness guarantees).

**Terms: Description:**

Distinction unilateral / bilateral

authentication

Protocol

<span id="page-11-0"></span>**5 Protocol specification**

ECU to implement a [SecOC](#page-9-3) module.

during generation of the [Authenticator](#page-9-5).

<span id="page-11-2"></span>**5.1.1 Basic entities of the security solution**

compliant with [Figure](#page-11-3) [5.1.](#page-11-3)

to another.

against unauthorized manipulation and replay attacks.

sending side [SecOC](#page-9-3) during creation of the [Authenticator](#page-9-5).

<span id="page-11-1"></span>**5.1 Specification of the security solution**

The [SecOC](#page-9-3) protocol as described in this document provides a mechanism to verify the authenticity and freshness of PDU based communication between ECUs within the vehicle architecture. The approach requires both the sending ECU and the receiving

On the sender side, the [SecOC](#page-9-3) module creates a [Secured I-PDU](#page-10-0) by adding [Au](#page-9-7)[thentication Information](#page-9-7) to the outgoing [Authentic I-PDU](#page-9-4). The [Authen](#page-9-7)[tication Information](#page-9-7) comprises of an [Authenticator](#page-9-5) (e.g. Message Authentication Code) and optionally a Freshness Value. Regardless if the Freshness Value is or is not included in the Secure I-PDU payload, the Freshness Value is considered

On the receiver side, the [SecOC](#page-9-3) module checks the freshness and authenticity of the [Authentic I-PDU](#page-9-4) by verifying the [Authentication Information](#page-9-7) that has been appended by the sending side [SecOC](#page-9-3) module. To verify the authenticity and freshness of an [Authentic I-PDU](#page-9-4), the [Secured I-PDU](#page-10-0) provided to the receiving side [SecOC](#page-9-3) should be the same Secured I-PDU provided by the sending side [SecOC](#page-9-3) and the receiving side [SecOC](#page-9-3) should have knowledge of the Freshness Value used by the

The term [Authentic I-PDU](#page-9-4) refers to an AUTOSAR I-PDU that requires protection

The payload of a [Secured I-PDU](#page-10-0) consists of the [Authentic I-PDU](#page-9-4) and an [Au](#page-9-5)[thenticator](#page-9-5) (e.g. Message Authentication Code). The payload of a [Secured I-](#page-10-0) [-PDU](#page-10-0) may optionally include the Freshness Value used to create the [Authenticator](#page-9-5) (e.g. [MAC](#page-9-6)). The order in which the contents are structured in the [Secured I-PDU](#page-10-0) is

<span id="page-11-3"></span>**Figure 5.1: [Secured I-PDU](#page-10-0) contents**

The length of the [Authentic I-PDU](#page-9-4), the Freshness Value and the [Authenticator](#page-9-5) within a [Secured I-PDU](#page-10-0) may vary from one uniquely indefinable [Secured I-PDU](#page-10-0)

12 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

Protocol

The [Authenticator](#page-9-5) (e.g. [MAC](#page-9-6)) refers to a unique authentication data string generated using a Key, Data Identifier of the [Secured I-PDU](#page-10-0), Authentic Payload, and Freshness Value. The [Authenticator](#page-9-5) provides a high level of confidence that the data in an [Authentic I-PDU](#page-9-4) is generated by a legitimate source and is provided to

Depending on the authentication algorithm used to generate the [Authenticator](#page-9-5), it may be possible to truncate the resulting [Authenticator](#page-9-5) (e.g. in case of a [MAC](#page-9-6)) generated by the authentication algorithm. Truncation may be desired when the message payload is limited in length and does not have sufficient space to include the full

The [Authenticator](#page-9-5) length contained in a [Secured I-PDU](#page-10-0) (parameter [SecOCAu](#page-23-0)[thInfoTruncLength](#page-23-0)) is specific to a uniquely identifiable [Secured I-PDU](#page-10-0). This allows provision of flexibility across the system (i.e. two independent unique Secured I-PDUs may have different [Authenticator](#page-9-5) lengths included in the payload of the [Secured I-PDU](#page-10-0)) by providing fine grain configuration of the [MAC](#page-9-6) truncation length for

If truncation is possible, the [Authenticator](#page-9-5) should only be truncated down to the most significant bits of the resulting [Authenticator](#page-9-5) generated by the authentication algorithm. [Figure](#page-12-0) [5.2](#page-12-0) shows an example of the truncation of the [Authenticator](#page-9-5) and the Freshness Values respecting the parameter [SecOCFreshnessValueTrun-](#page-22-1)

<span id="page-12-0"></span>**Figure 5.2: An example of [Secured I-PDU](#page-10-0) contents with truncated Freshness**

**Note:** For the resource constraint embedded use case with static participants, we propose using Message Authentication Codes (MACs) as a basis for authentication

13 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

**Counter and truncated [Authenticator](#page-9-5) (without [Secured I-PDU](#page-10-0) Header)**

(e.g. a CMAC [\[4\]](#page-26-4) based on AES [\[3\]](#page-26-3) with an adequate key length).

the receiving ECU at the time in which it is intended for.

[cLength](#page-22-1) and [SecOCAuthInfoTruncLength](#page-23-0).

[Authenticator](#page-9-5).

each [Secured I-PDU](#page-10-0).

Protocol

**Note:** In case a [MAC](#page-9-6) is used, it is possible to transmit and compare only parts of the [MAC](#page-9-6). This is known as [MAC](#page-9-6) truncation. However, this results in a lower security level at least for forgery of single MACs. While we propose to always use a key length of at least 128 bits, a [MAC](#page-9-6) truncation can be beneficial. Of course, the actual length of the [MAC](#page-9-6) for each use case has to be chosen carefully. For some guidance, we refer to appendix A of [\[4\]](#page-26-4). In general, [MAC](#page-9-6) sizes of 64 bit and above are considered to provide sufficient protection against guessing attacks by NIST. Depending on the use case, different [MAC](#page-9-6) sizes can be appropriate, but this requires careful judgment by a security

dStarting from the first byte, the payload of a [Secured I-PDU](#page-10-0) shall consist of:

3. The Freshness Value (optional) used to create the [Authenticator](#page-9-5).

1. The [Secured I-PDU](#page-10-0) Header(optional) - This is an optional parameter, that indi-

dAll [SecOC](#page-9-3) data (e.g. Freshness Value, [Authenticator](#page-9-5), Data Identifier, [SecOC](#page-9-3) message link data,...) that is directly or indirectly transmitted to the other side of a communication link shall be encoded in Big Endian byte order so that the data is interpreted

dThe [Secured I-PDU](#page-10-0) Header shall indicate the length of the [Authentic I-PDU](#page-9-4) in bytes. The length of the Header shall be configurable by the parameter [SecOCAuth-](#page-22-2)

Each [Secured I-PDU](#page-10-0) is configured with at least one Freshness Value. The Freshness Value refers to a monotonic counter that is used to ensure freshness of the [Secured I-PDU](#page-10-0). Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Fresh-

14 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

<span id="page-13-2"></span>**[PRS\_SecOc\_00125] Secure I-PDU construction**

cates the length of the [Authentic I-PDU](#page-9-4) in bytes.

4. The [Authenticator](#page-9-5)(e.g. Message Authentication Code).

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

2. The [Authentic I-PDU](#page-9-4).

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

in the same way on reception.c

<span id="page-13-0"></span>**[PRS\_SecOc\_00101]**

<span id="page-13-1"></span>**[PRS\_SecOc\_00102]**

[PduHeaderLength](#page-22-2).c

ness Timestamp.

expert.

c

Protocol

<span id="page-14-3"></span>**[PRS\_SecOc\_00126] SecOCAuthPduHeaderLength specification**

ness value shall not be included in the [Secured I-PDU](#page-10-0).c

dThe parameter [SecOCAuthPduHeaderLength](#page-22-2) specifies the length of the [Secured](#page-10-0)

dIf the parameter [SecOCFreshnessValueTruncLength](#page-22-1) is configured to a smaller length than the actual freshness value, [SecOC](#page-9-3) shall include only the least significant bits of the freshness value up to [SecOCFreshnessValueTruncLength](#page-22-1) within the

If the parameter [SecOCFreshnessValueTruncLength](#page-22-1) is configured to 0, the fresh-

dIf [SecOCUseAuthDataFreshness](#page-23-1) is set to TRUE, [SecOC](#page-9-3) shall use a part of the [Authentic I-PDU](#page-9-4) as freshness. In this case, [SecOCAuthDataFreshnessStart-](#page-23-2)[Position](#page-23-2) determines the start position in bits of the freshness inside the [Authentic](#page-9-4)

**Note:** This allows reusing existing freshness values from the payload which are guaranteed to be unique within the validity period of a Freshness Timestamp, e.g. a 4-bit E2E counter. In this case [SecOC](#page-9-3) does not need to generate any additional counter

dThe freshness value shall be aligned to the MSB of the first byte in the array. The 15th bit of the freshness value is the MSB of the 2nd byte and so on. Unused bits of the freshness array shall be set to 0. The associated length information shall be given in

dThe padding bytes shall be set to the value configured by the parameter [SecOCPdu-](#page-24-0)

15 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

[I-PDU](#page-9-4) and [SecOCAuthDataFreshnessLen](#page-23-3) determines its length in bits.c

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

<span id="page-14-4"></span>**[PRS\_SecOc\_00127] Padding bytes specification**

[I-PDU](#page-10-0) Header from 0 to 4 bytes.c

<span id="page-14-0"></span>**[PRS\_SecOc\_00103]**

[Secured I-PDU](#page-10-0).

<span id="page-14-1"></span>**[PRS\_SecOc\_00104]**

<span id="page-14-2"></span>**[PRS\_SecOc\_00105]**

[Paddingbytes](#page-24-0).c

values.

bits.c

Protocol

<span id="page-15-0"></span>**5.1.2 Authentication of I-PDUs**

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

1. Generate [Authenticator](#page-9-5).

2. Construct [Secured I-PDU](#page-10-0).

3. Increment Freshness Counter.

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

Freshness Value and Authenticator.c

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

SecOCFreshnessValueTxLength = 4bits

SecOCAuthInfoTxLength = 20 bits

[ticator](#page-9-5)). "|" denotes concatenation.

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

[tionPattern](#page-23-4), then Secured I-PDU shall be dropped.c

[SecOCDefaultAuthenticationInformationPattern](#page-23-4) = 0xA5

dThe creation of a [Secured I-PDU](#page-10-0) consists of the following steps in this order:

It shall be ensured that the Authenticator is generated before the freshness counter is

dIf the Freshness value calculation or the authenticator calculation fails and a default Pattern is configured by parameter [SecOCDefaultAuthenticationInforma](#page-23-4)[tionPattern](#page-23-4), then Secured I-PDU shall use the default pattern for all the bytes of

dIf the Freshness value calculation or the authenticator calculation fails and a default Pattern is not configured by parameter [SecOCDefaultAuthenticationInforma-](#page-23-4)

The resulting default [Authentication Information](#page-9-7) within the secured PDU would be 0x05 (Truncated Freshness Value) | 0xA5 0xA5 0xA0 (Truncated [Authen-](#page-9-5)

dThe Data Identifier of the [Secured I-PDU](#page-10-0) ([SecOCDataId](#page-23-5)) has a size of 16-bits.c

16 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

<span id="page-15-1"></span>**[PRS\_SecOc\_00200]**

incremented.c

<span id="page-15-2"></span>**[PRS\_SecOc\_00206]**

<span id="page-15-3"></span>**[PRS\_SecOc\_00221]**

<span id="page-15-4"></span>**[PRS\_SecOc\_00222]**

**Note:** Example: Protocol

dThe data, on which the [Authenticator](#page-9-5) is calculated, consists of [SecOCDataId](#page-23-5), [Authentic I-PDU](#page-9-4) data and Complete Freshness Value in the given order. These are concatenated together respectively to make up the bit array that is passed into the

DataToAuthenticator = Data Identifier | secured part of the [Authentic I-PDU](#page-9-4) |

dThe [Authenticator](#page-9-5) shall be truncated down to the number of bits specified by the

dThe [Secured I-PDU](#page-10-0) shall be constructed by adding the [Secured I-PDU](#page-10-0) Header (optional), the Freshness Value (optional) and the [Authenticator](#page-9-5) to the [Authentic](#page-9-4)

The scheme for the [Secured I-PDU](#page-10-0) (includes the order in which the contents are

SecuredPDU = SecuredIPDUHeader (optional) | AuthenticIPDU | FreshnessValue [SecOCFreshnessValueTruncLength] (optional) | [Authenticator](#page-9-5) [SecOCAuthIn-

**Note:** The Freshness Counter and the [Authenticator](#page-9-5) included as part of the [Se](#page-10-0)[cured I-PDU](#page-10-0) may be truncated per configuration specific to the identifier of the [Se-](#page-10-0)

dIn case of frame length constraints, the [SecOCSecuredPduCollection](#page-23-6) could be

In this case, the [Secured I-PDU](#page-10-0) shall be split to two messages : The original [Au](#page-9-4)[thentic I-PDU](#page-9-4) and a separate Cryptographic I-PDU. This Cryptographic I-PDU shall contain all [Authentication Information](#page-9-7): the authenticator and the freshness

17 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

[cured I-PDU](#page-10-0). Also, Freshness Value may be a part of [Authentic I-PDU](#page-9-4).

structured in the [Secured I-PDU](#page-10-0)) shall be compliant with below:

authentication algorithm for Authenticator generation/verification.

<span id="page-16-0"></span>**[PRS\_SecOc\_00208]**

Complete Freshness Value.c

<span id="page-16-1"></span>**[PRS\_SecOc\_00210]**

<span id="page-16-2"></span>**[PRS\_SecOc\_00211]**

[I-PDU](#page-9-4).

used.

value.c

foTruncLength]c

<span id="page-16-3"></span>**[PRS\_SecOc\_00213]**

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

**Note:** "|" denotes concatenation

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

parameter [SecOCAuthInfoTruncLength](#page-23-0).c

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

Protocol

dIf [SecOCSecuredPduCollection](#page-23-6) is used along with [SecOCUseMessageLink](#page-24-1), a part of the [Authentic I-PDU](#page-9-4) shall be repeated inside the Cryptographic I-PDU as

In this case, the Cryptographic I-PDU shall be constructed as Cryptographic I-PDU =

dIf [SecOCUseMessageLink](#page-24-1) is used then [SecOC](#page-9-3) shall use the value at bit position [SecOCMessageLinkPos](#page-24-2) of length [SecOCMessageLinkLen](#page-24-3) bits inside the [Authen-](#page-9-4)

dFor a Tx [Secured I-PDU](#page-10-0) with [SecOCAuthPduHeaderLength](#page-22-2) > 0, the [Secured](#page-10-0) [I-PDU](#page-10-0) Header shall denote the length of the [Authentic I-PDU](#page-9-4) within the [Secured](#page-10-0)

18 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

dThe verification of a [Secured I-PDU](#page-10-0) consists of the following 3 steps:

<span id="page-17-1"></span>**[PRS\_SecOc\_00215]**

Message Linker.

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

Authentication Data | Message Linkerc

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

[tic I-PDU](#page-9-4) as the Message Linker.c

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

2. Construct Data for Authentication.

3. Verify Authentication Information.

<span id="page-17-0"></span>**5.1.3 Verification of I-PDUs**

<span id="page-17-4"></span>**[PRS\_SecOc\_00300]**

c

[I-PDU](#page-10-0), to handle dynamic [Authentic I-PDU](#page-9-4).c

1. Calculate the expected Freshness Value.

**Note:** "|" denotes concatenation

<span id="page-17-2"></span>**[PRS\_SecOc\_00216]**

<span id="page-17-3"></span>**[PRS\_SecOc\_00220]**

Protocol

dIf the verification of the [Authenticator](#page-9-5) could be successfully executed but the verification failed (e.g. the [MAC](#page-9-6) verification has failed or the key was invalid), the authentication verify attempt counter shall be incremented, and the freshness value shall be

MAC verification

passes

**Figure 5.3: Verification of [MAC](#page-9-6)**

dIf the authentication verify attempt counter has reached the threshold of the [Sec-](#page-24-4)[OCAuthenticationVerifyAttempts](#page-24-4) on a failed verify attempt, then the received

dIf the parameter [SecOCEnableForcedPassOverride](#page-24-5) is true, then the [SecOC](#page-9-3) shall provide a mechanism to allow reception of the PDUs that failed in authentication.c

dThe data that is used to calculate the [Authenticator](#page-9-5) (DataToAuthenticator) on the receiver side shall be constucted. This data is comprised of [SecOCDataId](#page-23-5) |

19 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

Attempts++

fails && [Attempts < SecOCAuthenticationVerifyAttempts]

> Next valid Freshness Value

> > continue abort

Drop message

fails && [Attempts >= SecOCAuthenticationVerifyAttempts]

<span id="page-18-1"></span>**[PRS\_SecOc\_00306]**

<span id="page-18-2"></span>**[PRS\_SecOc\_00309]**

PDU shall be discarded.c

<span id="page-18-0"></span>**[PRS\_SecOc\_00223]**

<span id="page-18-3"></span>**[PRS\_SecOc\_00316]**

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

AuthenticIPDU | FreshnessVerifyValue.c

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

updated to the next valid value.c

Protocol

dThe receiver shall calculate the expected [Authenticator](#page-9-5) by passing Data-ToAuthenticator, length of DataToAuthenticator and [SecOCAuthInfoTrun](#page-23-0)[cLength](#page-23-0) into the authentication algorithm. The expected [Authenticator](#page-9-5) calculated shall be verified against the [Authenticator](#page-9-5) parsed from the [Secured I-PDU](#page-10-0).c

dIf the verification of a [Secured I-PDU](#page-10-0) was successful or the status override was set accordingly, the [SecOC](#page-9-3) module shall pass the [Authentic I-PDU](#page-9-4) to the upper layer communication modules using the lower layer interfaces of the communication stack.c

dIf [SecOC](#page-9-3) has received both an [Authentic I-PDU](#page-9-4) and a Cryptographic PDU and the verification of the resulting [Secured I-PDU](#page-10-0) fails, both the Authentic and Cryptographic I-PDU shall remain buffered and verification shall be reattempted each time

**Note:** This and the above requirement ensure that even if either an [Authentic I-](#page-9-4) [-PDU](#page-9-4) or a Cryptographic I-PDU is lost in transit, [SecOC](#page-9-3) will still function as expected as soon as an [Authentic I-PDU](#page-9-4) and its corresponding Cryptographic I-PDU are

Secure Onboard Communication protocol allows multiple cryptographic algorithms and modes for the [MAC](#page-9-6) calculation and how the truncation of the [MAC](#page-9-6) and freshness value(if

20 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

<span id="page-19-5"></span>**[PRS\_SecOc\_00317]**

<span id="page-19-6"></span>**[PRS\_SecOc\_00320]**

<span id="page-19-7"></span>**[PRS\_SecOc\_00342]**

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

<span id="page-19-0"></span>**5.1.3.1 Successful verification of I-PDUs**

<span id="page-19-1"></span>**5.1.3.2 Error handling and discarding of reception**

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

new data for any of them is received.c

received in direct succession.

<span id="page-19-2"></span>**5.2 Error detection**

<span id="page-19-3"></span>**5.3 Security Profiles**

<span id="page-19-4"></span>**5.3.1 Overview of security profiles**

Protocol

applicable) shall be done.The security profiles provide a consistent set of values for a subset of configuration parameters that are relevant for the configuration of Secure

dEach Security Profile shall provide the configuration values for the authentication algorithm (parameter algorithmFamily, algorithmMode and algorithmSecondaryFamily in CryptoServicePrimitive), length of freshness Value, if applicable (parameter [SecOCFreshnessValueLength](#page-23-7)), length of truncated Freshness Value (parameter [SecOCFreshnessValueTruncLength](#page-22-1)), length of truncated [MAC](#page-9-6)

dUsing the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the [MAC](#page-9-6), use the eight least significant bit of the freshness value as truncated freshness value and use the 24 most significant bits of the [MAC](#page-9-6) as truncated [MAC](#page-9-6).c

dUsing the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the [MAC](#page-9-6), don't use any freshness value at all and use the 24 most significant

21 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

**Parameter Configuration value** The algorithm for the [MAC](#page-9-6) (parameter algorithmFamily) CRYPTO\_ALGOFAM\_AES The algorithm mode for the [MAC](#page-9-6) (parameter algorithmMode) CRYPTO\_ALGOMODE\_CMAC

(parameter [SecOCAuthInfoTruncLength](#page-23-0)), and a description of the profile.c

Onboard Communication.

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

<span id="page-20-0"></span>**5.3.2 SecOC Profile 1 (or 24Bit-CMAC-8Bit-FV)**

Additional algorithm family configuration (parameter algo-

Length of Freshness Value (parameter [SecOCFreshnessVal-](#page-23-7)

Length of truncated Freshness Value (parameter [SecOCFresh-](#page-22-1)

Length of truncated [MAC](#page-9-6) (parameter [SecOCAuthInfoTrun-](#page-23-0)

<span id="page-20-1"></span>**5.3.3 SecOC Profile 2 (or 24Bit-CMAC-No-FV)**

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

rithmSecondaryFamily, not used in this profile)

<span id="page-20-2"></span>**[PRS\_SecOc\_00600]**

<span id="page-20-3"></span>**[PRS\_SecOc\_00610]**

[ueLength](#page-23-7))

[cLength](#page-23-0))

[nessValueTruncLength](#page-22-1)

<span id="page-20-4"></span>**[PRS\_SecOc\_00620]**

Protocol

AUTOSAR FO R24-11

CRYPTO\_ALGOFAM\_NOT\_SET

Not Specified

8 bits

24 bits

0

0 bits

24 bits

bits of the [MAC](#page-9-6) as truncated [MAC](#page-9-6). The profile shall only be used if no synchronized

dThis profile depicts one configuration and usage of the JasPar counter base [FV](#page-9-8) with Master-Slave Synchronization method. It uses the CMAC algorithm based on AES-128 according to NIST SP 800-38B Appendix-A to calculate the [MAC](#page-9-6). Use the 4 least significant bits of the freshness value as truncated freshness value and use the 28 most significant bits of the [MAC](#page-9-6) as truncated [MAC](#page-9-6). Freshness Value provided to [SecOC](#page-9-3) shall be constructed as described in the [UC\_SecOC\_00202]. The profile shall be used for

**Parameter Configuration value** The algorithm for the [MAC](#page-9-6) (parameter algorithmFamily) CRYPTO\_ALGOFAM\_AES The algorithm mode for the [MAC](#page-9-6) (parameter algorithmMode) CRYPTO\_ALGOMODE\_CMAC

22 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

freshness value is established. There is no restriction to a special bus.c

Additional algorithm family configuration (parameter algo-

Length of Freshness Value (parameter [SecOCFreshnessVal-](#page-23-7)

Length of truncated Freshness Value (parameter [SecOCFresh-](#page-22-1)

Length of truncated [MAC](#page-9-6) (parameter [SecOCAuthInfoTrun-](#page-23-0)

Additional algorithm family configuration (parameter algo-

Length of Freshness Value (parameter [SecOCFreshnessVal-](#page-23-7)

Length of truncated Freshness Value (parameter [SecOCFresh-](#page-22-1)

Length of truncated [MAC](#page-9-6) (parameter [SecOCAuthInfoTrun-](#page-23-0)

rithmSecondaryFamily, not used in this profile)

rithmSecondaryFamily, not used in this profile)

<span id="page-21-0"></span>**5.3.4 SecOC Profile 3 (or JASPAR)**

*Upstream requirements:* [RS\\_Main\\_00510](#page-8-2)

[ueLength](#page-23-7))

[cLength](#page-23-0))

CAN.c

[ueLength](#page-23-7))

[cLength](#page-23-0))

[nessValueTruncLength](#page-22-1)

[nessValueTruncLength](#page-22-1)

<span id="page-21-1"></span>**[PRS\_SecOc\_00630]**

**Parameter Configuration value** The algorithm for the [MAC](#page-9-6) (parameter algorithmFamily) CRYPTO\_ALGOFAM\_AES The algorithm mode for the [MAC](#page-9-6) (parameter algorithmMode) CRYPTO\_ALGOMODE\_CMAC

Protocol

AUTOSAR FO R24-11

CRYPTO\_ALGOFAM\_NOT\_SET

CRYPTO\_ALGOFAM\_NOT\_SET

64 bits

4 bits

28 bits

<span id="page-22-0"></span>**6 Configuration parameters**

because following features are not available:

and Cryptographic PDUs

information

done by [SecOC](#page-9-3))

<span id="page-22-1"></span>SecOCFreshnessValueTrun-

cLength

The table below describes the configuration parameters for the protocol. For the communication between AP and CP using SOME/IP network binding or raw data streaming, the protocol has a reduced functionality, therefore some parameters are not available in AP or they are implementation specific. These are described in column "Applicability to AP SOME/IP network binding". As a consequence, the requirements referring these parameters are not applicable either. The parameters that are not available are

• It is not possible to use part of the Authentic PDU to construct as freshness

• It is not possible to separate the Secure PDU in two different PDUs: Authentic

• Provision of Freshness value already truncated by [FM](#page-9-9) (the truncation is always

The parameters defined in the table below will be referenced in the PRS to represent the configurable parameters or configurability in the SecOC protocol . They are not

*Parameter Description Applicability to*

length (in bytes) of the [Secured](#page-10-0) [I-PDU](#page-10-0) Header in the [Secured](#page-10-0) [I-PDU](#page-10-0). The length of zero means there's no header in the PDU.

This parameter defines the length in bits of the Freshness Value to be included in the payload of the [Secured I-PDU](#page-10-0). This length is specific to the least significant bits

of the complete Freshness Counter. If the parameter is 0 no Freshness Value is included in the

[Secured I-PDU](#page-10-0).

5

23 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

directly related to the Autosar Classic EcuC or the Autosar Adaptive Manifest.

<span id="page-22-2"></span>SecOCAuthPduHeaderLength This parameter indicates the

Protocol

AUTOSAR FO R24-11

*AP SOME/IP network binding*

no

yes

4

part of the [Authentic I-PDU](#page-9-4) is

generation and verification. If it is

[SecOCAuthDataFreshnessLen](#page-23-3) specifies the bit position and length of the Freshness value within the [Authentic I-PDU](#page-9-4).

This value determines the start position in bits (uint16) of the Authentic PDU that is used for freshness value determination.

bits of the authentic PDU data for freshness value determination.

The pattern, configured in this parameter is used as bytes of freshness value and authenticator, if the Freshness value calculation

or the [Authenticator](#page-9-5)

numerical identifier for the

in bits of the authentication code to be included in the payload of

to two messages : The original [Authentic I-PDU](#page-9-4) and a separate Cryptographic I-PDU.

complete length in bits of the Freshness Value. As long as the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected lifetime of

the corresponding key and

5

24 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

frequency of usage of the counter.

calculation fails.

[Secured I-PDU](#page-10-0).

the [Secured I-PDU](#page-10-0).

used for freshness value

set to TRUE, the values [SecOCAuthDataFresh](#page-23-2)[nessStartPosition](#page-23-2) and

<span id="page-23-1"></span>SecOCUseAuthDataFreshness A Boolean value that indicates if a

<span id="page-23-3"></span>SecOCAuthDataFreshnessLen This attribute defines the length in

<span id="page-23-5"></span>SecOCDataId This parameter defines a unique

<span id="page-23-0"></span>SecOCAuthInfoTruncLength This parameter defines the length

<span id="page-23-6"></span>SecOCSecuredPduCollection The secured I-PDU shall be split

<span id="page-23-7"></span>SecOCFreshnessValueLength This parameter defines the

<span id="page-23-2"></span>SecOCAuthDataFreshnessStart-

<span id="page-23-4"></span>SecOCDefaultAuthenticationInfor-

Position

mationPattern

Protocol

AUTOSAR FO R24-11

no

no

no

Implementation

specific

yes

yes

no

yes

4

pattern.

secured PDU is updated with this

[I-PDU](#page-9-4) and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the [Authentic I-PDU](#page-9-4) in the Cryptographic I-PDU.

Linker inside the [Authentic](#page-9-4) [I-PDU](#page-9-4) in bits. The bit counting is done according to 01068 and the bit ordering is done according to

inside the [Authentic I-PDU](#page-9-4) in

This parameter defines whether the signature authentication or MAC verification is performed on this [Secured I-PDU](#page-10-0). If set to false, the [Authentic I-PDU](#page-9-4) is extracted from the [Secured](#page-10-0) [I-PDU](#page-10-0) without verification.

This parameter specifies the number of authentication verify attempts that are to be carried out

when the verification of the authentication information failed for a given [Secured I-PDU](#page-10-0). If

zero is set, then only one

is done.

25 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

authentication verification attempt

TPS\_SYST\_01069.

<span id="page-24-0"></span>SecOCPduPaddingbytes The bytes to be padded in a

<span id="page-24-1"></span>SecOCUseMessageLink [SecOC](#page-9-3) links an [Authentic](#page-9-4)

<span id="page-24-2"></span>SecOCMessageLinkPos The position of the Message

<span id="page-24-3"></span>SecOCMessageLinkLen Length of the Message Linker

<span id="page-24-5"></span>SecOCEnableForcedPassOver-

<span id="page-24-4"></span>SecOCAuthenticationVerifyAt-

ride

tempts

bits.

Protocol

AUTOSAR FO R24-11

Implementation

specific

no

no

no

Implementation

specific

yes

<span id="page-25-0"></span>**7 Protocol usage and guidelines**

26 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

This chapter has no content.

Protocol

<span id="page-26-0"></span>**8 References**

<span id="page-26-2"></span><span id="page-26-1"></span>[1] IEC: The Basic Model, IEC Norm

[2] NIST: Secure Hash Standard (SHS)

<http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf>

<span id="page-26-4"></span>[4] NIST Special Publication 800-38B: Recommendation for Block Cipher Modes of

27 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

[http://csrc.nist.gov/publications/nistpubs/800-38B/SP\\\_800-38B.pdf](http://csrc.nist.gov/publications/nistpubs/800-38B/SP_800-38B.pdf)

<span id="page-26-3"></span>[3] NIST: Announcing the Advanced Encryption Standard (AES) <http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

Operation: The CMAC Mode for Authentication

Protocol

<span id="page-27-0"></span>**A Change history of AUTOSAR traceable items**

[\[PRS\\_SecOc\\_00125\]](#page-13-2) [\[PRS\\_SecOc\\_00126\]](#page-14-3) [\[PRS\\_SecOc\\_00127\]](#page-14-4)

**lease R24-11**

none

<span id="page-27-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-27-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-27-4"></span>**A.1.3 Deleted Specification Items in R24-11**

<span id="page-27-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

[PRS\_SecOc\_00313] [PRS\_SecOc\_00314] [PRS\_SecOc\_00315] [PRS\_SecOc\_-

28 of 28 Document ID 969: AUTOSAR\_FO\_PRS\_SecOcProtocol

00330] [PRS\_SecOc\_00340] [PRS\_SecOc\_00341] [PRS\_SecOc\_00500]

Protocol