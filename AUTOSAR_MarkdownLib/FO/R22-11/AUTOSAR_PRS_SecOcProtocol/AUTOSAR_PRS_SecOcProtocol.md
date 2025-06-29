• Removal of implementation specific

• Update of configuration parameters

Communication Protocol

**Document Title** Specification of Secure Onboard

**Document Change History**

1 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

contents

• Editorial changes

• no content changes

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Identification No** 969

Protocol

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Protocol

[1 Introduction and overview](#page-3-0) 4

[2 Use Cases](#page-6-0) 7

[3 Protocol Requirements](#page-7-0) 8

[4 Definition of terms and acronyms](#page-9-0) 10

[5 Protocol specification](#page-11-0) 12

[3.1 Requirements Traceability](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Acronyms and abbreviations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Definition of terms](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Specification of the security solution](#page-11-1) . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Basic entities of the security solution](#page-11-2) . . . . . . . . . . . . . . 12 [5.1.2 Authentication of I-PDUs](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [5.1.3 Verification of I-PDUs](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.3.1 Successful verification of I-PDUs](#page-20-0) . . . . . . . . . . . 21 [5.1.3.2 Skipping Authentication for Secured I-PDUs at SecOC](#page-21-0) 22 [5.1.3.3 Error handling and discarding of reception](#page-21-1) . . . . . . 22

[5.2 Error detection](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.3 Security Profiles](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.3.1 Overview of security profiles](#page-21-4) . . . . . . . . . . . . . . . . . . 22 [5.3.2 SecOC Profile 1 \(or 24Bit-CMAC-8Bit-FV\)](#page-22-0) . . . . . . . . . . . 23 [5.3.3 SecOC Profile 2 \(or 24Bit-CMAC-No-FV\)](#page-22-1) . . . . . . . . . . . 23 [5.3.4 SecOC Profile 3 \(or JASPAR\)](#page-23-0) . . . . . . . . . . . . . . . . . . 24

[6 Configuration parameters](#page-24-0) 25

[7 Protocol usage and guidelines](#page-29-0) 30

3 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

[1.1 Protocol purpose and objectives](#page-3-1) . . . . . . . . . . . . . . . . . . . . . . 4 [1.2 Applicability of the protocol](#page-4-0) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-1) . . . . . . . . . . . . . . . . . . 5 [1.2.1.1 Adaptation in case of asymmetric approach](#page-4-2) . . . . . 5 [1.2.2 Limitations](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-1) . . . . . . . . . . . . . 6 [1.3.2 Dependencies to other standards and norms](#page-5-2) . . . . . . . . . 6 [1.3.3 Dependencies to the Application Layer](#page-5-3) . . . . . . . . . . . . 6

**Contents**

Protocol

<span id="page-3-0"></span>**1 Introduction and overview**

ECU to implement a [SecOC](#page-9-3) module.

the [Authenticator](#page-9-5).

can be used.

comes from the right ECU and has the correct value.

[cured I-PDU](#page-10-0), i.e. for each secured communication link.

<span id="page-3-1"></span>**1.1 Protocol purpose and objectives**

**Authentication and integrity protection** of sensitive data is necessary to protect correct and safe functionality of the vehicle systems - this ensures that received data

The [SecOC](#page-9-3) protocol as described in this document provides a mechanism to verify the authenticity and freshness of PDU based communication between ECUs within the vehicle architecture. The approach requires both the sending ECU and the receiving

To provide message freshness, the [SecOC](#page-9-3) module on the sending and receiving side get freshness from an external Freshness Manager for each uniquely identifiable [Se-](#page-10-0)

On the sender side, the [SecOC](#page-9-3) module creates a [Secured I-PDU](#page-10-0) by adding authentication information to the outgoing [Authentic I-PDU](#page-9-4). The authentication information comprises of an [Authenticator](#page-9-5) (e.g. Message Authentication Code) and optionally a Freshness Value. Regardless if the Freshness Value is or is not included in the Secure I-PDU payload, the Freshness Value is considered during generation of the [Authenticator](#page-9-5). When using a Freshness Counter instead of a Timestamp, the Freshness Counter should be incremented by the Freshness Manager prior to providing the authentication information to the receiver side. On the receiver side, the [SecOC](#page-9-3) module checks the freshness and authenticity of the [Authentic I-PDU](#page-9-4) by verifying the authentication information that has been appended by the sending side [SecOC](#page-9-3) module. To verify the authenticity and freshness of an [Authentic I-PDU](#page-9-4), the [Secured I-PDU](#page-10-0) provided to the receiving side [SecOC](#page-9-3) should be the same [Secured](#page-10-0) [I-PDU](#page-10-0) provided by the sending side [SecOC](#page-9-3) and the receiving side [SecOC](#page-9-3) should have knowledge of the Freshness Value used by the sending side [SecOC](#page-9-3) during creation of

The [SecOC](#page-9-3) protocol aims for resource-efficient and appropriate authentication mechanisms for critical data on the level of PDUs. The authentication mechanisms shall be seamlessly integrated with the current AUTOSAR communication systems. The impact with respect to resource consumption should be as small as possible in order to allow protection as add-on for legacy systems. The specification is based on the assumption that mainly symmetric authentication approaches with message authentication codes (MACs) are used. They achieve the same level of security with much smaller keys than asymmetric approaches and can be implemented compactly and efficiently in software and in hardware. However, the specification provides the necessary level of abstraction so that both, symmetric approaches as well as asymmetric authentication approaches

4 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

Protocol

<span id="page-4-0"></span>**1.2 Applicability of the protocol**

<span id="page-4-1"></span>**1.2.1 Constraints and assumptions**

must be made:

<span id="page-4-3"></span>**1.2.2 Limitations**

Configuration Parameters.)

<span id="page-4-2"></span>**1.2.1.1 Adaptation in case of asymmetric approach**

whether the verification passed or failed.

assumes the communication is realized over ethernet.

The [SecOC](#page-9-3) protocol is used in all ECUs where secure communication is necessary.

Although this document consequently uses the terms and concepts from symmetric cryptography, the [SecOC](#page-9-3) protocol supports both symmetric and asymmetric cryptographic algorithms. In case of an asymmetric approach using digital signatures instead of the MAC-approach described throughout the whole document, some adaptations

1. Instead of a shared secret between sender and (all) receivers, a key pair consisting of public key and secret key is used. The secret (or private) key is used by the sender to generate the signature, the corresponding public keys is used by (all) receiver(s) to verify the signature. The private key must not be feasibly computable from the public key and it shall not be assessable by the receivers.

2. In order to verify a message, the receiver needs access to the complete signature / output of the signature generation algorithm. Therefore, a truncation of the signature as proposed in the [MAC](#page-9-6) case is NOT possible. The parameter [SecO-](#page-26-0)[CAuthInfoTruncLength](#page-26-0) has to be set to the complete length of the signature.

3. The signature verification uses a different algorithm then the signature generation. So instead of "rebuilding" the [MAC](#page-9-6) on receiver side and comparing it with the received (truncated) [MAC](#page-9-6) as given above, the receiver / verifier performs the verification algorithm using the DataToAuthenticator (including full counter) and the signature as inputs and getting a Boolean value as output, determining

The protocol specification aims to ensure compatibility between AP and CP, and it

Depending of the communication paradigm between AP and CP, the functionality of the protocol is limited. In the case of SOME/IP, the protocol will not support separate transmission of Authentic PDU and Cryptographic PDU and will not support usage of part of the payload as freshness information. (the details are described in the chapter

5 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

Protocol

<span id="page-5-0"></span>**1.3 Dependencies**

the protocol specification.

<span id="page-5-1"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-5-2"></span>**1.3.2 Dependencies to other standards and norms**

[publications/fips/fips180-4/fips-180-4.pdf](http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf)

[publications/fips/fips197/fips-197.pdf](http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf)

<span id="page-5-3"></span>**1.3.3 Dependencies to the Application Layer**

monitor the verification results.

[\[1\]](#page-30-0) *IEC 7498-1 The Basic Model, IEC Norm, 1994*

The interaction of [SecOC](#page-9-3) with the lower layer of the communication stack will depend on the on the platform architecture (AP or CP), and in the case of a CP implementation, it will also depend on the type of transmission: direct transmission, triggered transmission or transport protocol. These design specific dependencies are not part of

[\[2\]](#page-30-1) *National Institute of Standards and Technology (NIST): FIPS-180-4, Secure Hash Standard (SHS), March 2012*, available electronically at [http://csrc.nist.gov/](http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf)

[\[3\]](#page-30-2) *FIPS Pub 197: Advanced Encryption Standard (AES), U.S. Department of Commerce, Information Technology Laboratory (ITL), National Institute of Standards and Technology (NIST), Gaithersburg, MD, USA, Federal Information Processing Standards Publication, 2001*, electronically available at [http://csrc.nist.gov/](http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf)

The [SecOC](#page-9-3) protocol does not have dependencies to typical Automotive application. However, it relies on the existence of a software component that provides a freshness information. In addition, there could also be specialized applications that trigger a modification in [SecOC](#page-9-3) behavior (e.g. for development purpose) or applications that

6 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

Protocol

Secure communication between AP and CP using

Secure communication between AP and CP using signal-based communication and SignalToService

<span id="page-6-0"></span>**2 Use Cases**

**UC\_001** SecOC

**UC\_002** SecOC

*ID Name Description*

SignalBased

SOME/IP

translation

7 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

SOME/IP

Protocol

[\[PRS\\_SecOc\\_00102\]](#page-13-1) [\[PRS\\_SecOc\\_00103\]](#page-13-2) [\[PRS\\_SecOc\\_00104\]](#page-13-3) [\[PRS\\_SecOc\\_00105\]](#page-14-1) [\[PRS\\_SecOc\\_00200\]](#page-14-2) [\[PRS\\_SecOc\\_00201\]](#page-14-3) [\[PRS\\_SecOc\\_00202\]](#page-14-4) [\[PRS\\_SecOc\\_00203\]](#page-14-5) [\[PRS\\_SecOc\\_00204\]](#page-14-6) [\[PRS\\_SecOc\\_00205\]](#page-15-0) [\[PRS\\_SecOc\\_00206\]](#page-15-1) [\[PRS\\_SecOc\\_00207\]](#page-15-2) [\[PRS\\_SecOc\\_00208\]](#page-15-3) [\[PRS\\_SecOc\\_00209\]](#page-15-4) [\[PRS\\_SecOc\\_00210\]](#page-15-5) [\[PRS\\_SecOc\\_00211\]](#page-16-0) [\[PRS\\_SecOc\\_00212\]](#page-16-1) [\[PRS\\_SecOc\\_00213\]](#page-16-2) [\[PRS\\_SecOc\\_00214\]](#page-16-3) [\[PRS\\_SecOc\\_00215\]](#page-16-4) [\[PRS\\_SecOc\\_00216\]](#page-16-5) [\[PRS\\_SecOc\\_00217\]](#page-16-6) [\[PRS\\_SecOc\\_00218\]](#page-16-7) [\[PRS\\_SecOc\\_00220\]](#page-17-1) [\[PRS\\_SecOc\\_00300\]](#page-17-2) [\[PRS\\_SecOc\\_00301\]](#page-17-3) [\[PRS\\_SecOc\\_00302\]](#page-17-4) [\[PRS\\_SecOc\\_00303\]](#page-17-5) [\[PRS\\_SecOc\\_00304\]](#page-17-6) [\[PRS\\_SecOc\\_00305\]](#page-18-0) [\[PRS\\_SecOc\\_00306\]](#page-18-1) [\[PRS\\_SecOc\\_00307\]](#page-18-2) [\[PRS\\_SecOc\\_00309\]](#page-18-3) [\[PRS\\_SecOc\\_00310\]](#page-18-4) [\[PRS\\_SecOc\\_00311\]](#page-18-5) [\[PRS\\_SecOc\\_00312\]](#page-19-0) [\[PRS\\_SecOc\\_00313\]](#page-19-1) [\[PRS\\_SecOc\\_00314\]](#page-19-2) [\[PRS\\_SecOc\\_00315\]](#page-19-3) [\[PRS\\_SecOc\\_00316\]](#page-19-4) [\[PRS\\_SecOc\\_00317\]](#page-19-5) [\[PRS\\_SecOc\\_00318\]](#page-20-1) [\[PRS\\_SecOc\\_00320\]](#page-20-2) [\[PRS\\_SecOc\\_00341\]](#page-21-5) [\[PRS\\_SecOc\\_00342\]](#page-21-6) [\[PRS\\_SecOc\\_00600\]](#page-22-2) [\[PRS\\_SecOc\\_00610\]](#page-22-3)

<span id="page-7-0"></span>**3 Protocol Requirements**

<span id="page-7-1"></span>**3.1 Requirements Traceability**

**Requirement Description Satisfied by**

<span id="page-7-2"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[PRS\\_SecOc\\_00101\]](#page-13-0)

8 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

Protocol

[\[PRS\\_SecOc\\_00620\]](#page-22-4) [\[PRS\\_SecOc\\_00630\]](#page-23-1)

[\[PRS\\_SecOc\\_00100\]](#page-13-4)

[\[PRS\\_SecOc\\_00500\]](#page-21-7)

[\[PRS\\_SecOc\\_00500\]](#page-21-7)

[\[PRS\\_SecOc\\_00340\]](#page-21-9) [\[PRS\\_SecOc\\_00341\]](#page-21-5) [\[PRS\\_SecOc\\_00500\]](#page-21-7)

[\[PRS\\_SecOc\\_00219\]](#page-17-7)

[\[PRS\\_SecOc\\_00500\]](#page-21-7)

**Requirement Description Satisfied by**

Modules shall allow the enabling/disabling of detection and reporting of development

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

<span id="page-8-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[PRS\\_SecOc\\_00330\]](#page-21-8)

consistency of data which is shared between BSW modules

un-initialized module shall return

9 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

<span id="page-8-0"></span>**[SRS\_BSW\_00171]** Optional functionality of a

<span id="page-8-3"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-8-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

<span id="page-8-1"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

immediately

<span id="page-8-5"></span>**[SRS\_BSW\_00450]** A Main function of a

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

10 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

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

11 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

uniqueness and timeliness guarantees).

**Terms: Description:**

Distinction unilateral / bilateral

authentication

Protocol

<span id="page-11-0"></span>**5 Protocol specification**

ECU to implement a [SecOC](#page-9-3) module.

<span id="page-11-1"></span>**5.1 Specification of the security solution**

[cured I-PDU](#page-10-0), i.e. for each secured communication link.

sending side [SecOC](#page-9-3) during creation of the [Authenticator](#page-9-5).

<span id="page-11-2"></span>**5.1.1 Basic entities of the security solution**

compliant with [Figure](#page-11-3) [5.1.](#page-11-3)

against unauthorized manipulation and replay attacks.

The [SecOC](#page-9-3) protocol as described in this document provides a mechanism to verify the authenticity and freshness of PDU based communication between ECUs within the vehicle architecture. The approach requires both the sending ECU and the receiving

To provide message freshness, the [SecOC](#page-9-3) module on the sending and receiving side get freshness from an external Freshness Manager for each uniquely identifiable [Se-](#page-10-0)

On the sender side, the [SecOC](#page-9-3) module creates a [Secured I-PDU](#page-10-0) by adding [Au](#page-9-7)[thentication Information](#page-9-7) to the outgoing [Authentic I-PDU](#page-9-4). The [Authen](#page-9-7)[tication Information](#page-9-7) comprises of an [Authenticator](#page-9-5) (e.g. Message Authentication Code) and optionally a Freshness Value. Regardless if the Freshness Value is or is not included in the Secure I-PDU payload, the Freshness Value is considered during generation of the [Authenticator](#page-9-5). When using a Freshness Counter instead of a Timestamp, the Freshness Counter should be incremented by the Freshness Manager

On the receiver side, the [SecOC](#page-9-3) module checks the freshness and authenticity of the [Authentic I-PDU](#page-9-4) by verifying the [Authentication Information](#page-9-7) that has been appended by the sending side [SecOC](#page-9-3) module. To verify the authenticity and freshness of an [Authentic I-PDU](#page-9-4), the [Secured I-PDU](#page-10-0) provided to the receiving side [SecOC](#page-9-3) should be the same Secured I-PDU provided by the sending side [SecOC](#page-9-3) and the receiving side [SecOC](#page-9-3) should have knowledge of the Freshness Value used by the

The term [Authentic I-PDU](#page-9-4) refers to an AUTOSAR I-PDU that requires protection

The payload of a [Secured I-PDU](#page-10-0) consists of the [Authentic I-PDU](#page-9-4) and an [Au](#page-9-5)[thenticator](#page-9-5) (e.g. Message Authentication Code). The payload of a [Secured I-](#page-10-0) [-PDU](#page-10-0) may optionally include the Freshness Value used to create the [Authenticator](#page-9-5) (e.g. [MAC](#page-9-6)). The order in which the contents are structured in the [Secured I-PDU](#page-10-0) is

<span id="page-11-3"></span>**Figure 5.1: [Secured I-PDU](#page-10-0) contents**

12 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

prior to providing the [Authentication Information](#page-9-7) to the receiver side.

Protocol

The length of the [Authentic I-PDU](#page-9-4), the Freshness Value and the [Authenticator](#page-9-5) within a [Secured I-PDU](#page-10-0) may vary from one uniquely indefinable [Secured I-PDU](#page-10-0)

The [Authenticator](#page-9-5) (e.g. [MAC](#page-9-6)) refers to a unique authentication data string generated using a Key, Data Identifier of the [Secured I-PDU](#page-10-0), Authentic Payload, and Freshness Value. The [Authenticator](#page-9-5) provides a high level of confidence that the data in an [Authentic I-PDU](#page-9-4) is generated by a legitimate source and is provided to

Depending on the authentication algorithm used to generate the [Authenticator](#page-9-5), it may be possible to truncate the resulting [Authenticator](#page-9-5) (e.g. in case of a [MAC](#page-9-6)) generated by the authentication algorithm. Truncation may be desired when the message payload is limited in length and does not have sufficient space to include the full

The [Authenticator](#page-9-5) length contained in a [Secured I-PDU](#page-10-0) (parameter [SecOCAu](#page-26-0)[thInfoTruncLength](#page-26-0)) is specific to a uniquely identifiable [Secured I-PDU](#page-10-0). This allows provision of flexibility across the system (i.e. two independent unique Secured I-PDUs may have different [Authenticator](#page-9-5) lengths included in the payload of the [Secured I-PDU](#page-10-0)) by providing fine grain configuration of the [MAC](#page-9-6) truncation length for

If truncation is possible, the [Authenticator](#page-9-5) should only be truncated down to the most significant bits of the resulting [Authenticator](#page-9-5) generated by the authentication algorithm. [Figure](#page-12-0) [5.2](#page-12-0) shows an example of the truncation of the [Authenticator](#page-9-5) and the Freshness Values respecting the parameter [SecOCFreshnessValueTrun-](#page-24-1)

<span id="page-12-0"></span>**Figure 5.2: An example of [Secured I-PDU](#page-10-0) contents with truncated Freshness**

13 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

**Counter and truncated [Authenticator](#page-9-5) (without [Secured I-PDU](#page-10-0) Header)**

the receiving ECU at the time in which it is intended for.

[cLength](#page-24-1) and [SecOCAuthInfoTruncLength](#page-26-0).

to another.

[Authenticator](#page-9-5).

each [Secured I-PDU](#page-10-0).

Protocol

**Note:** For the resource constraint embedded use case with static participants, we propose using Message Authentication Codes (MACs) as a basis for authentication

**Note:** In case a [MAC](#page-9-6) is used, it is possible to transmit and compare only parts of the [MAC](#page-9-6). This is known as [MAC](#page-9-6) truncation. However, this results in a lower security level at least for forgery of single MACs. While we propose to always use a key length of at least 128 bits, a [MAC](#page-9-6) truncation can be beneficial. Of course, the actual length of the [MAC](#page-9-6) for each use case has to be chosen carefully. For some guidance, we refer to appendix A of [\[4\]](#page-30-3). In general, [MAC](#page-9-6) sizes of 64 bit and above are considered to provide sufficient protection against guessing attacks by NIST. Depending on the use case, different [MAC](#page-9-6) sizes can be appropriate, but this requires careful judgment by a security

<span id="page-13-4"></span>**[PRS\_SecOc\_00100]** dThe [SecOC](#page-9-3) module shall be implemented so that no other modules depend on it and that it is possible to build a system without the [SecOC](#page-9-3) module if

<span id="page-13-0"></span>**[PRS\_SecOc\_00101]** dAll [SecOC](#page-9-3) data (e.g. Freshness Value, [Authenticator](#page-9-5), Data Identifier, [SecOC](#page-9-3) message link data,...) that is directly or indirectly transmitted to the other side of a communication link shall be encoded in Big Endian byte order so that

<span id="page-13-1"></span>**[PRS\_SecOc\_00102]** dThe [Secured I-PDU](#page-10-0) Header shall indicate the length of the [Authentic I-PDU](#page-9-4) in bytes. The length of the Header shall be configurable by the

Each [Secured I-PDU](#page-10-0) is configured with at least one Freshness Value. The Freshness Value refers to a monotonic counter that is used to ensure freshness of the [Secured I-PDU](#page-10-0). Such a monotonic counter could be realized by means of individual message counters, called Freshness Counter, or by a time stamp value called Freshness Timestamp. Freshness Values are to be derived from a Freshness Manager.

<span id="page-13-2"></span>**[PRS\_SecOc\_00103]** dIf the parameter [SecOCFreshnessValueTruncLength](#page-24-1) is configured to a smaller length than the actual freshness value, [SecOC](#page-9-3) shall include only the least significant bits of the freshness value up to [SecOCFreshnessValueTrun-](#page-24-1)

If the parameter [SecOCFreshnessValueTruncLength](#page-24-1) is configured to 0, the fresh-

<span id="page-13-3"></span>**[PRS\_SecOc\_00104]** dIf [SecOCUseAuthDataFreshness](#page-25-0) is set to TRUE, [SecOC](#page-9-3) shall use a part of the [Authentic I-PDU](#page-9-4) as freshness. In this case, [SecO-](#page-25-1)[CAuthDataFreshnessStartPosition](#page-25-1) determines the start position in bits of the freshness inside the [Authentic I-PDU](#page-9-4) and [SecOCAuthDataFreshnessLen](#page-25-2) de-

**Note:** This allows reusing existing freshness values from the payload which are guaranteed to be unique within the validity period of a Freshness Timestamp, e.g. a 4-bit E2E counter. In this case [SecOC](#page-9-3) does not need to generate any additional counter

14 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

ness value shall not be included in the [Secured I-PDU](#page-10-0).c*[\(RS\\_Main\\_00510\)](#page-7-2)*

each [SecOC](#page-9-3) module interprets the data in the same way.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

parameter [SecOCAuthPduHeaderLength](#page-24-2).c*[\(RS\\_Main\\_00510\)](#page-7-2)*

(e.g. a CMAC [\[4\]](#page-30-3) based on AES [\[3\]](#page-30-2) with an adequate key length).

expert.

values.

it is not needed.c*[\(SRS\\_BSW\\_00171\)](#page-8-0)*

[cLength](#page-24-1) within the [Secured I-PDU](#page-10-0).

termines its length in bits.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

Protocol

<span id="page-14-1"></span>**[PRS\_SecOc\_00105]** dThe Freshness Manager provides or receives freshness information in interface functions as byte arrays. The freshness is always aligned to the MSB of the first byte in the array. The 15th bit of the freshness is the MSB of the 2nd byte and so on. Unused bits of the freshness array must be set to 0. The associated

The data, on which the [Authenticator](#page-9-5) is calculated, consists of the Data Identifier of the [Secured I-PDU](#page-10-0) (parameter SecOCDataId), [Authentic I-PDU](#page-9-4) data, and the Complete Freshness Value. These are concatenated together respectively to make up the bit array that is passed into the authentication algorithm for [Authenticator](#page-9-5)

DataToAuthenticator = Data Identifier | secured part of the [Authentic I-PDU](#page-9-4) |

<span id="page-14-2"></span>**[PRS\_SecOc\_00200]** dThe creation of a [Secured I-PDU](#page-10-0) and thus the authentication

<span id="page-14-3"></span>**[PRS\_SecOc\_00201]** dWhenever the DataToAuthenticator is constructed for a specific PDU, [SecOC](#page-9-3) calls Freshness Manager to get a truncated freshness value if [SecOCProvideTxTruncatedFreshnessValue](#page-25-3) is set to TRUE or a full (not truncated) freshness value if [SecOCProvideTxTruncatedFreshnessValue](#page-25-3) is set to

<span id="page-14-4"></span>**[PRS\_SecOc\_00202]** dFor every transmission request that is queued to SecOC an

<span id="page-14-5"></span>**[PRS\_SecOc\_00203]** dUpon the initial processing of a transmission request of a [Secured I-PDU](#page-10-0) [SecOC](#page-9-3) shall set the authentication build counter to 0.c*[\(RS\\_Main\\_-](#page-7-2)*

<span id="page-14-6"></span>**[PRS\_SecOc\_00204]** dIf for the transmitted PDU either the query of the freshness value or the calculation of the authenticator does not return a result (example: a new

15 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

authentication build counter shall be maintained.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

length information must be given in bits.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

of an [Authentic I-PDU](#page-9-4) consists of the following six steps:

generation/verification.

Complete Freshness Value.

**Note:** "|" denotes concatenation

<span id="page-14-0"></span>**5.1.2 Authentication of I-PDUs**

1. Prepare [Secured I-PDU](#page-10-0)

3. Generate [Authenticator](#page-9-5)

4. Construct [Secured I-PDU](#page-10-0)

6. Broadcast [Secured I-PDU](#page-10-0)

c*[\(RS\\_Main\\_00510\)](#page-7-2)*

*[00510\)](#page-7-2)*

FALSE.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

5. Increment Freshness Counter

2. Construct Data for [Authenticator](#page-9-5)

Protocol

freshness value could not be provided, or a crypto stack is busy) the authentication

<span id="page-15-0"></span>**[PRS\_SecOc\_00205]** dIf building the authentication has failed and the authentication build counter has not yet reached the configuration value [SecOCAuthentication-](#page-18-6)[BuildAttempts](#page-18-6), the freshness attempt and authenticator calculation shall be retried

<span id="page-15-1"></span>**[PRS\_SecOc\_00206]** dIf the authentication build counter has reached the configuration value [SecOCAuthenticationBuildAttempts](#page-18-6), or the query of the freshness function has returns a non-recoverable error (example: a systematic failure due to freshness value configuration) or the calculation of the authenticator has returns a nonrecoverable error (example: a systematic error due to a not configured key), the [SecOC](#page-9-3) module shall use [SecOCDefaultAuthenticationInformationPattern](#page-25-4) for all the bytes of Freshness Value and [Authenticator](#page-9-5) to build the [Authentication](#page-9-7) [Information](#page-9-7) if sending [SecOCDefaultAuthenticationInformationPattern](#page-25-4) is enabled. If sending [SecOCDefaultAuthenticationInformationPattern](#page-25-4) is not enabled, the [SecOC](#page-9-3) module shall remove the [Authentic I-PDU](#page-9-4) from its internal

The resulting default [Authentication Information](#page-9-7) within the secured PDU would be 0x05 (Truncated Freshness Value) | 0xA5 0xA5 0xA0 (Truncated [Authen-](#page-9-5)

<span id="page-15-2"></span>**[PRS\_SecOc\_00207]** dThe [SecOC](#page-9-3) module shall prepare the [Secured I-PDU](#page-10-0). During preparation, [SecOC](#page-9-3) shall allocate the necessary buffers to hold the intermediate and

<span id="page-15-3"></span>**[PRS\_SecOc\_00208]** dThe [SecOC](#page-9-3) module shall construct the DataToAuthenticator, i.e. the data that is used to calculate the [Authenticator](#page-9-5). DataToAuthenticator is formed by concatenating the full 16-bit representation of the Data Id (parameter [SecOCDataId](#page-26-1)), the secured part of the [Authentic I-PDU](#page-9-4) and the complete Freshness Value corresponding to [SecOCFreshnessValueID](#page-26-2) in the given order. The Data Id and the Freshness Value shall be encoded in Big Endian byte order for that pur-

<span id="page-15-4"></span>**[PRS\_SecOc\_00209]** dThe [SecOC](#page-9-3) module shall generate the [Authenticator](#page-9-5) by passing DataToAuthenticator, length of DataToAuthenticator into the Authentication Algorithm corresponding to the configuration of cryptographic service con-

<span id="page-15-5"></span>**[PRS\_SecOc\_00210]** dThe [SecOC](#page-9-3) module shall truncate the resulting [Authentica](#page-9-5)[tor](#page-9-5) down to the number of bits specified by [SecOCAuthInfoTruncLength](#page-26-0).c*[\(RS\\_-](#page-7-2)*

16 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

build counter shall be incremented.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

in the next call to the Tx main function.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

buffer and cancel the transmission request.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

[SecOCDefaultAuthenticationInformationPattern](#page-25-4) = 0xA5

final results of the authentication process.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

SecOCFreshnessValueTxLength = 4bits

SecOCAuthInfoTxLength = 20 bits

[ticator](#page-9-5)). "|" denotes concatenation.

pose.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

figured.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

*[Main\\_00510\)](#page-7-2)*

**Note:** Example: Protocol

<span id="page-16-0"></span>**[PRS\_SecOc\_00211]** dThe [SecOC](#page-9-3) module shall construct the [Secured I-PDU](#page-10-0) by adding the [Secured I-PDU](#page-10-0) Header (optional), the Freshness Value (optional) and

The scheme for the [Secured I-PDU](#page-10-0) (includes the order in which the contents are

SecuredPDU = SecuredIPDUHeader (optional) | AuthenticIPDU | FreshnessValue [SecOCFreshnessValueTruncLength] (optional) | [Authenticator](#page-9-5) [SecOCAuthIn-

**Note:** The Freshness Counter and the [Authenticator](#page-9-5) included as part of the [Se](#page-10-0)[cured I-PDU](#page-10-0) may be truncated per configuration specific to the identifier of the [Se-](#page-10-0)

<span id="page-16-1"></span>**[PRS\_SecOc\_00212]** dThe [SecOC](#page-9-3) module shall copy the complete [Authentic I-](#page-9-4) [-PDU](#page-9-4) to its internal memory before starting transmission of the corresponding [Se-](#page-10-0)

**Note:** This means there is no dependency between the IF/TP configuration of Up

<span id="page-16-2"></span>**[PRS\_SecOc\_00213]** dIf [SecOCTxSecuredPduCollection](#page-27-0) is used, then [SecOC](#page-9-3) shall transmit the [Secured I-PDU](#page-10-0) as two messages: The original [Authentic I-](#page-9-4) [-PDU](#page-9-4) and a separate Cryptographic I-PDU. The Cryptographic I-PDU shall contain all [Authentication Information](#page-9-7) of the [Secured I-PDU](#page-10-0), so that the [Authentic](#page-9-4) [I-PDU](#page-9-4) and the Cryptographic I-PDU contain all information necessary to reconstruct

<span id="page-16-3"></span>**[PRS\_SecOc\_00214]** d[SecOC](#page-9-3) shall transmit an [Authentic I-PDU](#page-9-4) and its corresponding Cryptographic I-PDU within the same main function cycle.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

<span id="page-16-4"></span>**[PRS\_SecOc\_00215]** dIf [SecOCTxSecuredPduCollection](#page-27-0) is used then [SecOC](#page-9-3) shall repeat a part of the [Authentic I-PDU](#page-9-4) inside the Cryptographic I-PDU as Message Linker and the Cryptographic I-PDU shall be constructed as Cryptographic I-PDU

<span id="page-16-5"></span>**[PRS\_SecOc\_00216]** dIf [SecOCUseMessageLink](#page-27-1) is used then [SecOC](#page-9-3) shall use the value at bit position [SecOCMessageLinkPos](#page-27-2) of length [SecOCMessageLinkLen](#page-27-3) bits

<span id="page-16-6"></span>**[PRS\_SecOc\_00217]** dThe [SecOC](#page-9-3) module shall provide sufficient buffer capacities to store the incoming [Authentic I-PDU](#page-9-4), the outgoing [Secured I-PDU](#page-10-0) and all intermediate data of the authentication process according to the process described in

<span id="page-16-7"></span>**[PRS\_SecOc\_00218]** dThe [SecOC](#page-9-3) module shall provide separate buffers for the [Au-](#page-9-4)

17 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

inside the [Authentic I-PDU](#page-9-4) as the Message Linker.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

[thentic I-PDU](#page-9-4) and the [Secured I-PDU](#page-10-0).c*[\(RS\\_Main\\_00510\)](#page-7-2)*

[cured I-PDU](#page-10-0). Also, Freshness Value may be a part of [Authentic I-PDU](#page-9-4).

the [Authenticator](#page-9-5) to the [Authentic I-PDU](#page-9-4).

foTruncLength]c*[\(RS\\_Main\\_00510\)](#page-7-2)*

[cured I-PDU](#page-10-0).c*[\(RS\\_Main\\_00510\)](#page-7-2)*

the [Secured I-PDU](#page-10-0).c*[\(RS\\_Main\\_00510\)](#page-7-2)*

**Note:** "|" denotes concatenation

[\[PRS\\_SecOc\\_00200\]](#page-14-2).c*[\(RS\\_Main\\_00510\)](#page-7-2)*

= Authentication Data | Message Linkerc*[\(RS\\_Main\\_00510\)](#page-7-2)*

versus Lower PDU interfaces.

structured in the [Secured I-PDU](#page-10-0)) shall be compliant with below:

Protocol

<span id="page-17-7"></span>**[PRS\_SecOc\_00219]** dAny transmission request from the upper layer interfaces of the communication stack shall overwrite the buffer that contains the [Authentic I-PDU](#page-9-4) without affecting the buffer of the respective [Secured I-PDU](#page-10-0).c*[\(SRS\\_BSW\\_00426\)](#page-8-1)*

Thus, upper layer updates for Authentic I-PDUs could be processed without affecting ongoing transmission activities of Secured I-PDUs with the lower layer communication

<span id="page-17-1"></span>**[PRS\_SecOc\_00220]** dFor a Tx [Secured I-PDU](#page-10-0) with [SecOCAuthPduHeader-](#page-24-2)[Length](#page-24-2) > 0, the [SecOC](#page-9-3) module shall add the [Secured I-PDU](#page-10-0) Header to the [Se](#page-10-0)[cured I-PDU](#page-10-0) with the length of the [Authentic I-PDU](#page-9-4) within the [Secured I-PDU](#page-10-0),

<span id="page-17-2"></span>**[PRS\_SecOc\_00300]** dThe verification of a [Secured I-PDU](#page-10-0) consists of the following

<span id="page-17-3"></span>**[PRS\_SecOc\_00301]** dFor every processed [Secured I-PDU](#page-10-0) within [SecOC](#page-9-3) an authentication build counter and an authentication verify attempt counter shall be main-

<span id="page-17-4"></span>**[PRS\_SecOc\_00302]** dUpon the initial processing of a received [Secured I-PDU](#page-10-0) , the authentication build counter and the authentication verify attempt counter shall be

<span id="page-17-5"></span>**[PRS\_SecOc\_00303]** dIf the query of the freshness value for the received PDU does not return a result (example: a new freshness value could not be provided) the authentication build counter shall be incremented and no attempt for verification of authenti-

<span id="page-17-6"></span>**[PRS\_SecOc\_00304]** dIf the verification of the authenticator returns a recoverable error (example: crypto stack is busy), the authentication build counter shall be incre-

18 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

1. Parse [Authentic I-PDU](#page-9-4), Freshness Value and [Authenticator](#page-9-5)

to handle dynamic [Authentic I-PDU](#page-9-4).c*[\(RS\\_Main\\_00510\)](#page-7-2)*

2. Get Freshness Value from Freshness Manager

4. Verify [Authentication Information](#page-9-7)

5. Send Confirmation to Freshness Manager

6. Pass [Authentic I-PDU](#page-9-4) to upper layer

cation shall be executed.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

3. Construct Data to Authentication

module.

six steps:

c*[\(RS\\_Main\\_00510\)](#page-7-2)*

tained.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

set to 0.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

mented.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

<span id="page-17-0"></span>**5.1.3 Verification of I-PDUs**

Protocol

<span id="page-18-0"></span>**[PRS\_SecOc\_00305]** dIf the authentication build attempts have failed and the authentication build counter has not yet reached the configuration value , the freshness attempt and the [Authenticator](#page-9-5) verification shall be retried in the next call to the Rx

<span id="page-18-1"></span>**[PRS\_SecOc\_00306]** dIf the verification of the [Authenticator](#page-9-5) could be successfully executed but the verification failed (e.g. the [MAC](#page-9-6) verification has failed or the key was invalid), the authentication verify attempt counter shall be incremented and the

**Note:** Resetting the authentication build counter shall prevent to drop the authentication process too early even though authentication verify attempts are still possible.

<span id="page-18-2"></span>**[PRS\_SecOc\_00307]** dIf the authentication build counter has reached the configuration value [SecOCAuthenticationBuildAttempts](#page-18-6) the [SecOC](#page-9-3) module shall remove the [Authentic I-PDU](#page-9-4) from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

If [SecOC\\_VerifyStatusOverride](#page-26-3) is used, the verification result and I-PDU are han-

**[PRS\_SecOc\_00308]** dIf the query of the freshness function returns a non-recoverable error (example: a systematic failure due to freshness value configuration ) the [SecOC](#page-9-3) module shall remove the [Authentic I-PDU](#page-9-4) from its internal buffer and shall drop the received message. The VerificationResultType shall be set to

<span id="page-18-3"></span>**[PRS\_SecOc\_00309]** dIf the authentication verify attempt counter has reached the configuration value [SecOCAuthenticationVerifyAttempts](#page-26-4) or the verification of the [Authenticator](#page-9-5) has returned a non-recoverable error (example: a systematic error due to a not configured key) the [SecOC](#page-9-3) module shall remove the Authentic I-PDU from its internal buffer and shall drop the received message. The Verification-ResultType shall be set to SECOC\_VERIFICATIONFAILURE. If [SecOC\\_VerifyS](#page-26-3)[tatusOverride](#page-26-3) is used, the verification result and I-PDU are handled according to

<span id="page-18-4"></span>**[PRS\_SecOc\_00310]** dIf the verification of the [Authenticator](#page-9-5) was successful, the VerificationResultType shall be set to SECOC\_VERIFICATIONSUCCESS.c*[\(RS\\_-](#page-7-2)*

<span id="page-18-5"></span>**[PRS\_SecOc\_00311]** dThe Freshness Management shall use the verification status callout function to get the result of the verification of a [Secured I-PDU](#page-10-0). This notification can be used as example to synchronize additional freshness attempts or can be

**Note:** [SecOC](#page-9-3) allows to overwrite the status. Therefore, care must be taken if the Freshness Management relies on the status callout while status overwrite function is also used. This can lead to conflicts in the Freshness Management and may lead to

19 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

authentication build counter shall be set to 0.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

main function.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

SECOC\_AUTHENTICATIONBUILDFAILURE.

SECOC\_FRESHNESSFAILURE.c*()*

overrideStatus value.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

used for counter increments.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

*[Main\\_00510\)](#page-7-2)*

incorrect freshness values.

dled according to overrideStatus value.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

<span id="page-18-6"></span>Protocol

<span id="page-19-0"></span>**[PRS\_SecOc\_00312]** dIf the Rx freshness request function returns a non-recoverable error (example: a systematic failure due to freshness value configuration) the verification of an [Authentic I-PDU](#page-9-4) is considered to be failed and the authentication retry counter for this PDU shall be incremented. If the number of authentication attempts has reached [SecOCAuthenticationVerifyAttempts](#page-26-4), the [SecOC](#page-9-3) module shall remove the [Authentic I-PDU](#page-9-4) from its internal buffer. The failure SEC-

<span id="page-19-1"></span>**[PRS\_SecOc\_00313]** dIf SecOCRxSecuredPduCollection is used, then [SecOC](#page-9-3) shall not perform any verification until it has received both the [Authentic I-PDU](#page-9-4) and Cryptographic I-PDU which make up the [Secured I-PDU](#page-10-0). Only after both have been received [SecOC](#page-9-3) shall attempt to verify the resulting [Secured I-PDU](#page-10-0). If [SecOC\\_Ver](#page-26-3)[ifyStatusOverride](#page-26-3) is used, the verification result and I-PDU are handled according

**Note:** This applies to all instances when a Secured I-PDU is received by [SecOC](#page-9-3) from the lower layer, which happens in parts as described above when SecOCRxSecured-PduCollection is used. There is no further distinction made throughout this docu-

<span id="page-19-2"></span>**[PRS\_SecOc\_00314]** dIf SecOCRxSecuredPduCollection is used then [SecOC](#page-9-3) shall not attempt to verify the [Secured I-PDU](#page-10-0) until it has received and buffered an [Authentic I-PDU](#page-9-4) and Cryptographic I-PDU with matching Message Linker values. If [SecOC\\_VerifyStatusOverride](#page-26-3) is used, the verification result and I-PDU are han-

**Note:** If If [SecOCUseMessageLink](#page-27-1) has 0 multiplicity, it means If [SecOCMessageLin-](#page-27-3)

<span id="page-19-3"></span>**[PRS\_SecOc\_00315]** dUpon reception of a [Secured I-PDU](#page-10-0), [SecOC](#page-9-3) shall parse the [Authentic I-PDU](#page-9-4), the Freshness Value and the [Authenticator](#page-9-5) from it.c*[\(RS\\_-](#page-7-2)*

<span id="page-19-4"></span>**[PRS\_SecOc\_00316]** dThe [SecOC](#page-9-3) module shall construct the data that is used to calculate the [Authenticator](#page-9-5) (DataToAuthenticator) on the receiver side. This data is comprised of [SecOCDataId](#page-26-1) | AuthenticIPDU | FreshnessVerifyValue.c*[\(RS\\_-](#page-7-2)*

<span id="page-19-5"></span>**[PRS\_SecOc\_00317]** dThe [SecOC](#page-9-3) module shall verify the [Authenticator](#page-9-5) by passing DataToAuthenticator, length of DataToAuthenticator, the [Authentica](#page-9-5)[tor](#page-9-5) parsed from [Secured I-PDU](#page-10-0), and [SecOCAuthInfoTruncLength](#page-26-0) into the authentication algorithm corresponding to configured cryptographic service. If [SecOC\\_-](#page-26-3) [VerifyStatusOverride](#page-26-3) is used, the verification result and I-PDU are handled ac-

20 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

OCE\_RE\_FRESHNESS\_FAILURE shall be reported.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

to overrideStatus value.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

dled according to overrideStatus value.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

[kLen](#page-27-3) is 0 and that Message Linker Values are always matching.

cording to overrideStatus value.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

ment to avoid duplication and clutter.

*[Main\\_00510\)](#page-7-2)*

*[Main\\_00510\)](#page-7-2)*

Protocol

**Figure 5.3: Verification of [MAC](#page-9-6)**

<span id="page-20-1"></span>**[PRS\_SecOc\_00318]** dThe [SecOC](#page-9-3) module shall report each individual verification status (the final one as well as all intermediate ones) according to its current configuration (see parameter SecOCVerificationStatusPropagationMode).c*[\(RS\\_Main\\_-](#page-7-2)*

**Note:** If the Freshness Manager requires the status of a [Secured I-PDU](#page-10-0) if it was verified successfully or not, e.g. to synchronize time or counter, then this status shall

<span id="page-20-2"></span>**[PRS\_SecOc\_00320]** dIf the verification of a [Secured I-PDU](#page-10-0) was successful or the status override was set accordingly, the [SecOC](#page-9-3) module shall pass the [Authentic I-](#page-9-4) [-PDU](#page-9-4) to the upper layer communication modules using the lower layer interfaces of the

21 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

be taken from the VerificationStatus service provided by [SecOC](#page-9-3).

<span id="page-20-0"></span>**5.1.3.1 Successful verification of I-PDUs**

communication stack.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

*[00510\)](#page-7-2)*

Protocol

<span id="page-21-0"></span>**5.1.3.2 Skipping Authentication for Secured I-PDUs at SecOC**

[I-PDU](#page-9-4) without Authentication.c*[\(SRS\\_BSW\\_00385\)](#page-8-2)*

received in direct succession.

<span id="page-21-2"></span>**5.2 Error detection**

<span id="page-21-3"></span>**5.3 Security Profiles**

<span id="page-21-4"></span>**5.3.1 Overview of security profiles**

<span id="page-21-1"></span>**5.1.3.3 Error handling and discarding of reception**

[I-PDU](#page-10-0) and free all corresponding buffers.c*[\(SRS\\_BSW\\_00385\)](#page-8-2)*

<span id="page-21-8"></span>**[PRS\_SecOc\_00330]** dFor a Rx [Secured I-PDU](#page-10-0), there should be a configuration option to skip the verification. In this case the [SecOC](#page-9-3) module shall extract the [Authentic](#page-9-4)

<span id="page-21-9"></span>**[PRS\_SecOc\_00340]** dIf the lower layer transport protocol module reports an error during reception of a [Secured I-PDU](#page-10-0), the [SecOC](#page-9-3) module shall drop the [Secured](#page-10-0)

<span id="page-21-5"></span>**[PRS\_SecOc\_00341]** dIf the Crypto module reports an error during verification (verification cannot be performed) of a [Secured I-PDU](#page-10-0), the [SecOC](#page-9-3) module shall not provide the [Authentic I-PDU](#page-9-4). It shall keep the [Secured I-PDU](#page-10-0) (if not overwritten by an incoming [Secured I-PDU](#page-10-0) of the same type) and start the verification with the next

<span id="page-21-6"></span>**[PRS\_SecOc\_00342]** dIf [SecOC](#page-9-3) has received both an [Authentic I-PDU](#page-9-4) and a Cryptographic PDU and the verification of the resulting [Secured I-PDU](#page-10-0) fails, both the Authentic and Cryptographic I-PDU shall remain buffered and verification shall be

**Note:** This and the above requirement ensure that even if either an [Authentic I-](#page-9-4) [-PDU](#page-9-4) or a Cryptographic I-PDU is lost in transit, [SecOC](#page-9-3) will still function as expected as soon as an [Authentic I-PDU](#page-9-4) and its corresponding Cryptographic I-PDU are

<span id="page-21-7"></span>**[PRS\_SecOc\_00500]** dThe [SecOC](#page-9-3) module shall be able to report errors in case the module is called before initialization, in case a freshness value cannot be provided or in case a there is no cryptographic operation configured for the verification check.c

Secure Onboard Communication protocol allows multiple cryptographic algorithms and modes for the [MAC](#page-9-6) calculation and how the truncation of the [MAC](#page-9-6) and freshness value(if applicable) shall be done.The security profiles provide a consistent set of values for a

22 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

*[\(SRS\\_BSW\\_00337,](#page-8-3) [SRS\\_BSW\\_00350,](#page-8-4) [SRS\\_BSW\\_00385,](#page-8-2) [SRS\\_BSW\\_00450\)](#page-8-5)*

call of the scheduled main function.c*[\(RS\\_Main\\_00510,](#page-7-2) [SRS\\_BSW\\_00385\)](#page-8-2)*

reattempted each time new data for any of them is received.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

Protocol

subset of configuration parameters that are relevant for the configuration of Secure

<span id="page-22-2"></span>**[PRS\_SecOc\_00600]** dEach Security Profile shall provide the configuration values for the authentication algorithm (parameter algorithmFamily, algorithmMode and algorithmSecondaryFamily in CryptoServicePrimitive), length of freshness Value, if applicable (parameter [SecOCFreshnessValueLength](#page-27-4)), length of truncated Freshness Value (parameter [SecOCFreshnessValueTruncLength](#page-24-1)), length of truncated [MAC](#page-9-6) (parameter [SecOCAuthInfoTruncLength](#page-26-0)), and a description of the

<span id="page-22-3"></span>**[PRS\_SecOc\_00610]** dUsing the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the [MAC](#page-9-6), use the eight least significant bit of the freshness value as truncated freshness value and use the 24 most significant bits of the

<span id="page-22-4"></span>**[PRS\_SecOc\_00620]** dUsing the CMAC algorithm based on AES-128 according to NIST SP 800-38B to calculate the [MAC](#page-9-6), don't use any freshness value at all and use the 24 most significant bits of the [MAC](#page-9-6) as truncated [MAC](#page-9-6). The profile shall only be used if no synchronized freshness value is established. There is no restriction to a special

23 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

**Parameter Configuration value** The algorithm for the [MAC](#page-9-6) (parameter algorithmFamily) CRYPTO\_ALGOFAM\_AES The algorithm mode for the [MAC](#page-9-6) (parameter algorithmMode) CRYPTO\_ALGOMODE\_CMAC

**Parameter Configuration value** The algorithm for the [MAC](#page-9-6) (parameter algorithmFamily) CRYPTO\_ALGOFAM\_AES The algorithm mode for the [MAC](#page-9-6) (parameter algorithmMode) CRYPTO\_ALGOMODE\_CMAC

Onboard Communication.

profile.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

[ueLength](#page-27-4))

[cLength](#page-26-0))

[nessValueTruncLength](#page-24-1)

bus.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

[nessValueTruncLength](#page-24-1)

[ueLength](#page-27-4))

<span id="page-22-0"></span>**5.3.2 SecOC Profile 1 (or 24Bit-CMAC-8Bit-FV)**

Additional algorithm family configuration (parameter algo-

Length of Freshness Value (parameter [SecOCFreshnessVal-](#page-27-4)

Length of truncated Freshness Value (parameter [SecOCFresh-](#page-24-1)

Length of truncated [MAC](#page-9-6) (parameter [SecOCAuthInfoTrun-](#page-26-0)

Additional algorithm family configuration (parameter algo-

Length of Freshness Value (parameter [SecOCFreshnessVal-](#page-27-4)

Length of truncated Freshness Value (parameter [SecOCFresh-](#page-24-1)

rithmSecondaryFamily, not used in this profile)

<span id="page-22-1"></span>**5.3.3 SecOC Profile 2 (or 24Bit-CMAC-No-FV)**

[MAC](#page-9-6) as truncated [MAC](#page-9-6).c*[\(RS\\_Main\\_00510\)](#page-7-2)*

rithmSecondaryFamily, not used in this profile)

Protocol

AUTOSAR FO R22-11

CRYPTO\_ALGOFAM\_NOT\_SET

CRYPTO\_ALGOFAM\_NOT\_SET

Not Specified

8 bits

24 bits

0

0 bits

24 bits

64 bits

4 bits

24 bits

**Parameter Configuration value**

**Parameter Configuration value** The algorithm for the [MAC](#page-9-6) (parameter algorithmFamily) CRYPTO\_ALGOFAM\_AES The algorithm mode for the [MAC](#page-9-6) (parameter algorithmMode) CRYPTO\_ALGOMODE\_CMAC

<span id="page-23-1"></span>**[PRS\_SecOc\_00630]** dThis profile depicts one configuration and usage of the JasPar counter base [FV](#page-9-8) with Master-Slave Synchronization method. It uses the CMAC algorithm based on AES-128 according to NIST SP 800-38B Appendix-A to calculate the [MAC](#page-9-6). Use the 4 least significant bits of the freshness value as truncated freshness value and use the 28 most significant bits of the [MAC](#page-9-6) as truncated [MAC](#page-9-6). Freshness Value provided to [SecOC](#page-9-3) shall be constructed as described in the [UC\_SecOC\_00202]. The

24 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

Length of truncated [MAC](#page-9-6) (parameter [SecOCAuthInfoTrun-](#page-26-0)

<span id="page-23-0"></span>**5.3.4 SecOC Profile 3 (or JASPAR)**

profile shall be used for CAN.c*[\(RS\\_Main\\_00510\)](#page-7-2)*

rithmSecondaryFamily, not used in this profile)

Additional algorithm family configuration (parameter algo-

Length of Freshness Value (parameter [SecOCFreshnessVal-](#page-27-4)

Length of truncated Freshness Value (parameter [SecOCFresh-](#page-24-1)

Length of truncated [MAC](#page-9-6) (parameter [SecOCAuthInfoTrun-](#page-26-0)

[cLength](#page-26-0))

[ueLength](#page-27-4))

[cLength](#page-26-0))

[nessValueTruncLength](#page-24-1)

Protocol

AUTOSAR FO R22-11

CRYPTO\_ALGOFAM\_NOT\_SET

<span id="page-24-0"></span>**6 Configuration parameters**

because following features are not available:

and Cryptographic PDUs

information

done by [SecOC](#page-9-3))

<span id="page-24-1"></span>SecOCFreshnessValueTrun-

cLength

The table below describes the configuration parameters for the protocol. For the communication between AP and CP using SOME/IP network binding or raw data streaming, the protocol has a reduced functionality, therefore some parameters are not available in AP or they are implementation specific. These are described in column "Applicability to AP SOME/IP network binding". As a consequence, the requirements referring these parameters are not applicable either. The parameters that are not available are

• It is not possible to use part of the Authentic PDU to construct as freshness

• It is not possible to separate the Secure PDU in two different PDUs: Authentic

• Provision of Freshness value already truncated by [FM](#page-9-9) (the truncation is always

length (in bytes) of the [Secured](#page-10-0) [I-PDU](#page-10-0) Header in the [Secured](#page-10-0) [I-PDU](#page-10-0). The length of zero means there's no header in the PDU.

This parameter defines the length in bits of the Freshness Value to be included in the payload of the [Secured I-PDU](#page-10-0). This length is specific to the least significant bits

of the complete Freshness Counter. If the parameter is 0 no Freshness Value is included in the

[Secured I-PDU](#page-10-0).

5

25 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

*Parameter Description Applicability to*

<span id="page-24-2"></span>SecOCAuthPduHeaderLength This parameter indicates the

Protocol

AUTOSAR FO R22-11

*AP SOME/IP network binding*

no

yes

4

part of the [Authentic I-PDU](#page-9-4) shall be passed on to the SWC that verifies and generates the Freshness. If it is set to TRUE, the values [SecOCAuthDataFresh](#page-25-1)[nessStartPosition](#page-25-1) and

[SecOCAuthDataFreshnessLen](#page-25-2) must be set to specify the bit position and length within the

This value determines the start position in bits (uint16) of the Authentic PDU that shall be

passed on to the Freshness SWC.

bits of the authentic PDU data that is passed to the SWC that verifies and generates the Freshness.

This parameter specifies if the Tx query freshness function provides the truncated freshness info instead of generating this by [SecOC](#page-9-3) in this case, [SecOC](#page-9-3) shall add this data to the Authentic PDU instead of truncating the

Parameter specifies the number of authentication build attempts.

The parameter describes the behavior of [SecOC](#page-9-3) when

authentication build counter has reached the configuration value [SecOCAuthenticationBuil](#page-18-6)[dAttempts](#page-18-6), or the query of the freshness function returns

non-recoverable error (example: a

freshness value configuration) or

[Authenticator](#page-9-5) has returned a non-recoverable error (example: a systematic failure due wrong crypto configuration or missing 5

systematic failure due to

the calculation of the

5

26 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

[Authentic I-PDU](#page-9-4).

freshness value.

<span id="page-25-0"></span>SecOCUseAuthDataFreshness A Boolean value that indicates if a

<span id="page-25-2"></span>SecOCAuthDataFreshnessLen This attribute defines the length in

<span id="page-25-1"></span>SecOCAuthDataFreshnessStart-

<span id="page-25-3"></span>SecOCProvideTxTruncatedFresh-

SecOCAuthenticationBuildAt-

<span id="page-25-4"></span>SecOCDefaultAuthenticationInfor-

Position

nessValue

tempts

mationPattern

Protocol

AUTOSAR FO R22-11

no

no

no

no

Implementation

Implementation

specific

specific

4

<span id="page-26-4"></span>SecOCAuthenticationVerifyAt-

tempts

key). If the configuration

module shall remove the [Authentic I-PDU](#page-9-4) from its internal buffer and cancel the transmission request If the configuration parameter is

4

parameter is not present, [SecOC](#page-9-3)

present, [SecOC](#page-9-3) will use this value for each byte of Freshness Value and [Authenticator](#page-9-5) when building the Authentication Information, and will not cancel the transmission request.

This parameter specifies the number of authentication verify attempts that are to be carried out

when the verification of the authentication information failed for a given [Secured I-PDU](#page-10-0). If

zero is set, then only one

numerical identifier for the

which crypto service function is

in bits of the authentication code to be included in the payload of

set to TRUE then the functionality inside the function [SecOC\\_-](#page-26-3) [VerifyStatusOverride](#page-26-3) to send I-PDUs to upper layer independent of the verification

[Secured I-PDU](#page-10-0).

the Freshness Value

called for authentication

the [Secured I-PDU](#page-10-0).

result is enabled.

5

27 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

is done.

<span id="page-26-1"></span>SecOCDataId This parameter defines a unique

<span id="page-26-2"></span>SecOCFreshnessValueID This parameter defines the Id of

SecOCTxAuthServiceConfigRef This reference is used to define

<span id="page-26-0"></span>SecOCAuthInfoTruncLength This parameter defines the length

<span id="page-26-3"></span>SecOC\_VerifyStatusOverride When this configuration option is

authentication verification attempt

Protocol

AUTOSAR FO R22-11

Implementation

specific

yes

yes

yes

specific

specific

Implementation

Implementation

4

transmitted to the lower layer: [Authentic I-PDU](#page-9-4) and Cryptographic I-PDU.

complete length in bits of the Freshness Value. As long as the key doesn't change the counter shall not overflow. The length of the counter shall be determined based on the expected lifetime of

the corresponding key and

fills not used areas of a

behavior.

frequency of usage of the counter.

transmitted Secured Pdu with this byte pattern. This attribute is mandatory to avoid undefined

[I-PDU](#page-9-4) and Cryptographic I-PDU together by repeating a specific part (Message Linker) of the [Authentic I-PDU](#page-9-4) in the Cryptographic I-PDU.

Linker inside the [Authentic](#page-9-4) [I-PDU](#page-9-4) in bits. The bit counting is done according to 01068 and the bit ordering is done according to

inside the [Authentic I-PDU](#page-9-4) in

the signature authentication or

[MAC](#page-9-6) verification shall be performed on this [Secured](#page-10-0) [I-PDU](#page-10-0). If set to false, the [SecOC](#page-9-3) module extracts the [Authentic](#page-9-4) [I-PDU](#page-9-4) from the [Secured I-PDU](#page-10-0)

without verification.

5

28 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

TPS\_SYST\_01069.

The AUTOSAR [SecOC](#page-9-3) module

<span id="page-27-0"></span>SecOCTxSecuredPduCollection Two separate Pdus are

<span id="page-27-4"></span>SecOCFreshnessValueLength This parameter defines the

<span id="page-27-1"></span>SecOCUseMessageLink [SecOC](#page-9-3) links an [Authentic](#page-9-4)

<span id="page-27-2"></span>SecOCMessageLinkPos The position of the Message

<span id="page-27-3"></span>SecOCMessageLinkLen Length of the Message Linker

SecOCSecuredRxPduVerification This parameter defines whether

bits.

SecOCTxPduUnusedAreasDe-

fault

Protocol

AUTOSAR FO R22-11

no

yes

Implementation

specific

no

no

no

yes

4

SecOC\_SPduTxConfirmation shall be called for this PDU.

This parameter is used to describe the propagation of the status of each verification attempt from the [SecOC](#page-9-3) module to SWCs.

process (e.g. MAC Verify) is ignored after the first try and the [SecOC](#page-9-3) proceeds like the result was a success. The calculation of the authenticator is still done, only

its result will be ignored.

ignored).

is NOT ignored).

result is enabled.

true: enabled (verification result is

false: disabled (verification result

When this configuration option is set to TRUE then the functionality inside the function [SecOC\\_-](#page-26-3) [VerifyStatusOverride](#page-26-3) to send I-PDUs to upper layer independent of the verification

This parameter Is used to specify if the verification status shall be reported only after the final determination of the verification status (TRUE) or on every verification attempt (FALSE).

This parameter specifies the number of authentication verify attempts that are to be carried out

when the verification of the authentication information failed for a given [Secured I-PDU](#page-10-0). If

zero is set, then only one

is done.

29 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

authentication verification attempt

the function

SecOCUseTxConfirmation A Boolean value that indicates if

SecOCIgnoreVerificationResult The result of the authentication

SecOCVerificationStatusPropaga-

SecOCEnableForcedPassOver-

SecOCPropagateOnlyFinalVerifi-

SecOCAuthenticationVerifyAt-

tionMode

ride

cationStatus

tempts

Protocol

AUTOSAR FO R22-11

no

no

no

no

no

yes

<span id="page-29-0"></span>**7 Protocol usage and guidelines**

30 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

This chapter has no content.

Protocol

**References**

<span id="page-30-1"></span><span id="page-30-0"></span>[1] IEC: The Basic Model, IEC Norm

[2] NIST: Secure Hash Standard (SHS)

<http://csrc.nist.gov/publications/fips/fips180-4/fips-180-4.pdf>

<span id="page-30-3"></span>[4] NIST Special Publication 800-38B: Recommendation for Block Cipher Modes of

31 of 31 Document ID 969: AUTOSAR\_PRS\_SecOcProtocol

[http://csrc.nist.gov/publications/nistpubs/800-38B/SP\\_800-38B.pdf](http://csrc.nist.gov/publications/nistpubs/800-38B/SP_800-38B.pdf)

<span id="page-30-2"></span>[3] NIST: Announcing the Advanced Encryption Standard (AES) <http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

Operation: The CMAC Mode for Authentication

Protocol