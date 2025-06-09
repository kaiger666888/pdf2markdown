**Document Title** Requirements on Crypto Stack

**Document Change History**

• No content changes

• No content changes

and X.509

• Editorial changes

abbreviation list

• Editorial changes

• Editorial changes

5

1 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

published

• Add support fo certificate formats CVC

• Updated supported algorithms

• Updated items in glossary and

• Adding Coverage of Key Manager

• Default error detection renamed to development error detection

• Changed Document Status from Final to

• Removed Secure Counter functionality

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 426

• Added requirements for the whole Crypto Stack and renamed the

• Introduced key management concept

• Introduced crypto job concept

• [TPS\_STDT\_0078] formatting

• Traceability of BSWAndRTE\_Features

4

Administration • Initial release

2 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

document

• Editorial changes

• Editorial changes

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2016-11-30 4.3.0

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-5-0) 6

[2 Conventions to be used](#page-6-0) 7

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-10-0) 11

4 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

[4.1 Functional Overview](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.1.1 Supported Algorithms](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Functional Requirements](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1 Crypto Stack](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1.1 General](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.1.2 Configuration](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2.1.3 Initialization](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2.1.4 Normal Operation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . 16 [4.2.1.5 Shutdown Operation](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [4.2.1.6 Fault Operation](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.2 Key Manager](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.2.1 General](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [4.2.2.2 Configuration](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [4.2.2.3 Initialization](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.2.2.4 Normal Operation](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [4.2.2.5 Shutdown Operation](#page-29-0) . . . . . . . . . . . . . . . . . . . 30 [4.2.2.6 Fault Operation](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . 30 [4.2.3 Crypto Service Manager](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [4.2.3.1 General](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.2.3.2 Configuration](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . 31 [4.2.3.3 Initialization](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [4.2.3.4 Normal Operation](#page-32-1) . . . . . . . . . . . . . . . . . . . . . 33 [4.2.3.5 Shutdown Operation](#page-32-2) . . . . . . . . . . . . . . . . . . . 33 [4.2.3.6 Fault Operation](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [4.2.4 Crypto Interface](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [4.2.4.1 Configuration](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . 35 [4.2.4.2 Initialization](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [4.2.4.3 Normal Operation](#page-35-1) . . . . . . . . . . . . . . . . . . . . . 36 [4.2.4.4 Shutdown Operation](#page-35-2) . . . . . . . . . . . . . . . . . . . 36 [4.2.4.5 Fault Operation](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . 36 [4.2.5 Crypto Driver](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [4.2.5.1 Configuration](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [4.2.5.2 Initialization](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.5.3 Normal Operation](#page-37-1) . . . . . . . . . . . . . . . . . . . . . 38 [4.2.5.4 Shutdown Operation](#page-37-2) . . . . . . . . . . . . . . . . . . . 38 [4.2.5.5 Fault Operation](#page-37-3) . . . . . . . . . . . . . . . . . . . . . . 38 [4.2.6 Security Event Memory](#page-37-4) . . . . . . . . . . . . . . . . . . . . . . 38

**Contents**

[4.2.6.1 General](#page-37-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[4.3 Non-Functional Requirements \(Qualities\)](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [4.3.1 General](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [4.3.2 Crypto Service Manager](#page-39-2) . . . . . . . . . . . . . . . . . . . . . 40 [4.3.3 Crypto Interface](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [4.3.4 Crypto Driver](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[5 Requirements Tracing](#page-43-0) 44

[6 References](#page-46-0) 47

5 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

<span id="page-5-0"></span>**1 Scope of Document**

• [\[2,](#page-46-2) Crypto Interface (CryIf)]

• [\[3,](#page-46-3) Crypto Driver (Crypto)]

• [\[4,](#page-46-4) Key Manager]

• [\[1,](#page-46-1) Crypto Service Manager (Csm)]

This document specifies the requirements of the crypto stack:

6 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

<span id="page-6-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

([\[5\]](#page-46-5)).

Traceability ([\[5\]](#page-46-5)).

force of these words.

the specification.

different course.

this label.

provides.)

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

7 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

are not included in the AUTOSAR Glossary [\[6\]](#page-46-6).

The glossary below includes acronyms and abbreviations relevant to CryptoStack that

8 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Abbreviation / Acronym: Description:* µC Microcontroller

AES Advanced Encryption Standard

CMAC Cipher-based Message Authentication Code

ECDSA Elliptic Curve Digital Signature Algorithm

GMAC Galois-based Message Authentication Code HMAC Hash-based Message Authentication Code

CBC Cipher Block Chaining CDD Complex Device Driver CFB Cipher Feedback

CPU Central Processing Unit

CSM / Csm Crypto Service Manager DET / Det Default Error Tracer ECB Electronic Code Book ECC Elliptic Curve Cryptography ECDH Elliptic Curve Diffie-Hellman

ECU Electronic Control Unit GCM Galois Counter Mode

HSM / Hsm Hardware Security Module

KEM Key Encapsulation Mechanism

MAC Message Authentication Code MCAL Micro Controller Abstraction Layer OEM Original Equipment Manufacturer

PRNG Pseudo-Random Number Generator RACE Rapid Automatic Cryptographic Equipment

RSA Rivest-Shamir-Adleman Cryptosystem

SECOC / SecOc Secure Onboard Communication

TRNG True Random Number Generator

RIPEMD RACE Integrity Primitives Evaluation Message Digest

XTS XEX-based tweaked-codebook mode with ciphertext stealing

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

9 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

RAM Random Access Memory

RTE Run Time Environment SHA Secure Hash Algorithm

SWC SoftWare Component SWS SoftWare Specification

SW SoftWare

Vi VendorId XEX Xor-Encrypt-Xor

HW HardWare

KeyM Key Manager

OFB Output Feedback PKI Public Key Infrastructure

CRYPTO / Crypto Crypto Driver CRYIF / CryIf Crypto Interface

*Terms: Description:*

Operation

Crypto Driver Object A Crypto Driver Object is an instance of a crypto module (hardware or software), which is able to perform one or more different crypto operations.

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a

Primitive A primitive is an instance of a configured cryptographic algorithm realized in a Crypto Driver

performed. There are three different operations:

corresponding bits of the operation\_mode argument. Priority The priority of a user defines the importance of it. The higher the priority (as well in value),

Service A service shall be understand as defined in the TR\_Glossary document: A service is a type

10 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

between the provider of the capability and the potential clients. **Table 3.2: Terms used in the scope of this Document**

part of the user's configuration.

Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithmfamily' (e.g. AES, MD5, RSA, etc.), and a 'algorithmmode'

An operation of a crypto primitive declares what part of the crypto primitive shall be

data.

START Operation indicates a new request of a crypto primitive,

UPDATE Operation indicates, that the crypto primitive expect input

FINISH Operation indicates, that after this part all data are fed

the more immediate the user's job will be executed. The priority of a cryptographic job is

of operation that has a published specification of interface and behavior, involving a contract

calculations.

It is also possible to perform more than one operation at once by concatenating the

and it shall cancel all previous requests.

completely and the crypto primitive can finalize the

User A user is a configured object with an ID and configured jobs.

specific Crypto Driver Object. Job A job is an instance of a user's configured cryptographic primitive.

(e.g. ECB, CBC, etc).

<span id="page-10-0"></span>**4 Requirements Specification**

<span id="page-10-1"></span>**4.1 Functional Overview**

tions and system functions.

chosen.

"crypto library".

Stack:

<span id="page-10-2"></span>**4.1.1 Supported Algorithms**

• Symmetric Encryption

**–** AES

• Random Number Generation

This chapter describes all requirements driving the work to define the CryptoStack.

The Crypto Stack offers a standardized access to cryptographic services for applica-

The cryptographic services are, e.g., the computation of hashes, the verification of asymmetrical signatures, or the symmetrical encryption of data. These services depend on underlying cryptographic primitives and cryptographic schemes. The CSM shall make it possible for different applications to use the same service but using different underlying primitives and/or schemes. E.g., one application might need to use the hash service to compute an SHA2 digest and another might need to compute an SHA1 digest. Or one application might need to verify a signature which has been computed with the RSASSA-PKCS1-V1\_5 signature scheme and using SHA1 as an underlying hash primitive, while another application might need to verify a signature computed with a different scheme which uses SHA2 as an underlying hash primitive. The Crypto Stack shall make it possible to configure which services are needed and to create several configurations for each service where schemes and primitives can be

Furthermore, since the computation of many of the cryptographic services is very computation intensive, provisions have to be made for scheduling these long computations.

The Crypto Stack provides services with cryptography functionality, based on software libraries or on hardware modules. Also, mixed setups are possible, for example if a hardware module cannot supply the necessary functionality on its own. In the following, we refer to all instantiations of underlying functionality, be it hardware or software, as

The following cryptographic algorithms or primitives should be supported by the Crypto

11 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

**–** Deterministic Random Number Generator (DRNG)

**–** True Random Number Generator (TRNG)

The jobs shall be configurable to be executed synchronously or asynchronously.

∗ Key Length: 128 and 256 bits

∗ Key Length: 128 bits

∗ Key Length: 256 bits

**–** ChaCha20 and POLY1305

∗ Padding: PKCS#1 v2.2

∗ Key Length: 256 bits

∗ Curve: NIST P-256

∗ Length: 224, 256, 384, 512

∗ Length: 224, 256, 384, 512

∗ Length: 224, 256, 384, 512

12 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

**–** ChaCha12/ChaCha20

**–** PRESENT

**–** AES GCM

**–** RSA

**–** ECDSA

**–** Ed25519

**–** SHA-2

**–** SHA-3

**–** BLAKE

**–** CMAC

**–** GMAC

**–** HMAC

**–** RIPEMD-160

• Hash

• MAC

• AEAD

∗ Modes: ECB, CBC, CTR, GCM, OFB, CFB, XTS

∗ Modes: ECB, CBC, CTR, GCM, OFB, CFB, XTS

• Asymmetric Encryption/Decryption and Signature Handling

∗ Key Length: 1024, 2048, 3072, 4096

**–** POLY1305

∗ Key Length: 256 bits

∗ Curve: NIST P-256

<span id="page-12-3"></span>**[SRS\_CryptoStack\_00100] Synchronous Job Processing**

*Use Case:* MAC generation for the SecOC module

<span id="page-12-4"></span>**[SRS\_CryptoStack\_00101] Asynchronous Job Processing**

*Description:* Some crypto services shall allow asynchronous job processing.

*Rationale:* There are some crypto services which require a lot of time or are executed in

5

13 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

an HSM. Then, synchronous job processing would require too much time.

*Description:* Some crypto services shall allow synchronous job processing.

There are some crypto services which can be calculated very fast and are required very fast. Then, the overhead of the asynchronous job processing

including main function calls and call back functions, is too big.

<span id="page-12-0"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_BRF\\_01456](#page-43-1)

–

*Upstream requirements:* [RS\\_BRF\\_01456](#page-43-1)

*Use Case:* Signature verification

• Key exchange:

**–** ECDH

**–** X25519

<span id="page-12-1"></span>**4.2.1 Crypto Stack**

<span id="page-12-2"></span>**4.2.1.1 General**

d

c

d

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

4

<span id="page-13-2"></span>**[SRS\_CryptoStack\_00003] The crypto stack shall be able to incorporate modules**

<span id="page-13-1"></span>**[SRS\_CryptoStack\_00007] The Crypto Stack shall provide scalability for the**

*Description:* The Crypto Stack shall guarantee that the unused cryptographic features are

required and thus minimize SW or HW resource utilization.

14 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Use Case:* The mapping between crypto stack and the functionalities of microcontroller

Different security features require different encryption solutions (example: symmetric/asymmetric encryption, hashing) with or without hardware support. The hardware profiles available offer different features (example: internal NVM, random number generator, secure CPU core...). Scalability of cryptographic features allow different strategies for implementation if some features are not

hardware allows hardware vendors to develop generic drivers for their HSMs.

*Description:* The crypto stack shall be able to incorporate modules of a crypto library.

*Rationale:* The crypto library itself has to be available in the AUTOSAR stack.

*Use Case:* SW implementation of cryptographic primitives.

*Upstream requirements:* [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_02031](#page-44-1)

not compiled into the binary.

*Supporting Material:*

**of the crypto library**

*Dependencies:* –

<span id="page-13-0"></span>**4.2.1.2 Configuration**

**cryptographic features**

*Supporting Material:*

c

d

c

d

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

–

–

*Upstream requirements:* [RS\\_BRF\\_02032](#page-44-0)

–

<span id="page-14-1"></span>**[SRS\_CryptoStack\_00008] The Crypto Stack shall allow static configuration of**

*Description:* The Crypto Stack shall allow static configuration of symmetric and asymmetric

<span id="page-14-2"></span>**[SRS\_CryptoStack\_00105] The Crypto Stack shall only allow unique key identi-**

<span id="page-14-0"></span>**[SRS\_CryptoStack\_00013] The modules of the crypto stack shall support only**

*Use Case:* All the configurable parameter values must be decided before compile or build

15 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Description:* The modules of the crypto stack shall support only pre-compile time

**keys used for cryptographic jobs**

–

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

d

c

**fiers**

d

c

d

c

*Upstream requirements:* [RS\\_BRF\\_02031,](#page-44-1) [RS\\_BRF\\_01946](#page-44-2)

*Rationale:* It shall be possible to use keys individually.

*Upstream requirements:* [RS\\_BRF\\_02031,](#page-44-1) [RS\\_BRF\\_01946](#page-44-2)

*Rationale:* It shall be possible to treat keys individually.

*Use Case:* Usage of cryptographic keys.

–

**pre-compile time configuration**

*Upstream requirements:* [RS\\_BRF\\_01136](#page-43-2)

time.

–

configuration.

*Rationale:* No applicable post-build or link-time parameters

*Description:* There is one keyId configured for each cryptographic key.

*Use Case:* Data encryption with a protected key in the HSM.

key pairs used for crypto services.

<span id="page-15-2"></span>**[SRS\_CryptoStack\_00094] The configuration files of the crypto stack modules**

e.g. by integration of comments or by tool - support.

*Rationale:* Human being have to read and understand the configuration. So the

The configuration files of the crypto stack modules shall be readable for human

configuration shall be readable and understandable for human being.

<span id="page-15-3"></span>**[SRS\_CryptoStack\_00009] The Crypto Stack shall support reentrancy for all**

*Use Case:* Different applications may use cryptographic services in parallel. Handling of

16 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

different tasks at the same time is necessary.

The Crypto Stack shall support reentrancy of crypto related interfaces to enable parallel operations of the same or different type when requested by multiple

This requirement also covers scenarios where applications are residing on

**shall be readable for human beings** *Upstream requirements:* [RS\\_BRF\\_01456](#page-43-1)

beings:

*Use Case:* Debugging

–

*Dependencies:* –

<span id="page-15-0"></span>**4.2.1.3 Initialization**

**crypto services**

*Description:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-15-1"></span>**4.2.1.4 Normal Operation**

*Upstream requirements:* [RS\\_BRF\\_02033](#page-44-3)

users.

–

different cores.

*Rationale:* Crypto jobs shall be processable simultaneously

d

c

None

d

*Description:*

*Supporting Material:*

<span id="page-16-0"></span>**[SRS\_CryptoStack\_00010] The Crypto Stack shall conceal symmetric keys from**

Keys shall be addressed via identifiers by the users.

of keys or keys being compromised.

of keys or keys being compromised.

Such keys shall only be exported in an encrypted format. *Rationale:* If keys are stored in the application, this increases the chances of invalidation

<span id="page-16-1"></span>**[SRS\_CryptoStack\_00011] The Crypto Stack shall conceal asymmetric private**

the user. Keys shall be addressed via identifiers by the Users.

Such keys shall only be exported in an encrypted format. *Rationale:* If keys are stored in the application, this increases the chances of invalidation

<span id="page-16-2"></span>**[SRS\_CryptoStack\_00019] The Crypto Stack shall identify random number gen-**

*Description:* The Crypto Stack shall identify random number generation as a cryptographic

5

17 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Rationale:* Random number Generators residing on different crypto drivers should be

**eration as a cryptographic primitive which can be requested to a driver**

primitive which can be requested to a driver.

accessed using a homogenous interface.

There shall be no interface to extract symmetric key values directly to the user.

There shall be no interface to extract asymmetric private key values directly to

**the users of crypto services**

*Use Case:* Keys residing in the HSM

**keys from the users of Crypto services**

*Use Case:* Keys residing in the HSM

–

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

*Upstream requirements:* [RS\\_BRF\\_02031,](#page-44-1) [RS\\_BRF\\_01946](#page-44-2)

–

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

*Dependencies:* –

*Upstream requirements:* [RS\\_BRF\\_02031,](#page-44-1) [RS\\_BRF\\_01946](#page-44-2)

4

<span id="page-17-0"></span>**[SRS\_CryptoStack\_00020] The Crypto Stack shall identify symmetric encryption/**

cryptographic primitive which can be requested to a driver. *Rationale:* Symmetric algorithms residing on different crypto drivers should be accessed

<span id="page-17-1"></span>**[SRS\_CryptoStack\_00021] The Crypto Stack shall identify asymmetric encryption/decryption as a cryptographic primitive which can be requested to a driver**

cryptographic primitive which can be requested to a driver. *Rationale:* Asymmetric algorithms residing on different crypto drivers should be accessed

18 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Description:* The Crypto Stack shall identify asymmetric encryption/decryption as a

**decryption as a cryptographic primitive which can be requested to a driver**

*Description:* The Crypto Stack shall identify symmetric encryption/decryption as a

using a homogenous interface.

using a homogenous interface.

software-solutions

*Use Case:* Unique Interface for success of heterogeneous hardware- and

*Use Case:* Generate random number

–

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

*Use Case:* Encrypted communication

–

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

–

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

d

c

d

c

<span id="page-18-0"></span>**[SRS\_CryptoStack\_00022] The Crypto Stack shall identify MAC generation/veri-**

*Description:* The Crypto Stack shall identify MAC generation/verification as a cryptographic

*Rationale:* MAC algorithms residing on different crypto drivers should be accessed using a

<span id="page-18-1"></span>**[SRS\_CryptoStack\_00023] The Crypto Stack shall identify asymmetric signature generation/verification as a cryptographic primitive which can be requested to a**

*Description:* The Crypto Stack shall identify asymmetric signature generation/verification as a cryptographic primitive which can be requested to a driver.

*Rationale:* Asymmetric signature algorithms residing on different crypto drivers should be

<span id="page-18-2"></span>**[SRS\_CryptoStack\_00024] The Crypto Stack shall identify hash calculation as a**

*Description:* The Crypto Stack shall identify hash calculation as a cryptographic primitive

*Rationale:* Hash algorithms residing on different crypto drivers should be accessed using

5

19 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

accessed using a homogenous interface.

**cryptographic primitive which can be requested to a driver**

which can be requested to a driver.

a homogenous interface.

**fication as a cryptographic primitive which can be requested to a driver**

primitive which can be requested to a driver.

homogenous interface. *Use Case:* SecOC using MACs to verify messages

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

–

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

*Use Case:* Signature creation/verification

–

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

*Use Case:* Signature verification

d

c

d

c

d

**driver**

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

4

<span id="page-19-0"></span>**[SRS\_CryptoStack\_00026] The Crypto Stack shall provide an interface for the**

*Description:* The Crypto Stack shall provide an abstracted interface for the generation of

*Use Case:* Generation of an asymmetric key pair inside the ECU. Then, the private key

<span id="page-19-1"></span>**[SRS\_CryptoStack\_00027] The Crypto Stack shall provide an interface for the**

provide an interface to the driver for generation of such keys.

20 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Rationale:* Key generation services residing on different Crypto drivers should be

accessed using a homogenous interface.

The Crypto Stack shall abstract the user from multiple symmetric keys stored by various Crypto Drivers through a standardized interface. Also, it shall

*Rationale:* Key generation services residing on different Crypto drivers should be

accessed using a homogenous interface.

never has to be available outside the ECU.

asymmetric key pair service.

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

–

**generation of asymmetric keys**

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

–

**generation of symmetric keys**

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

*Use Case:* Password-based key input

–

*Supporting Material:*

c

d

c

d

c

<span id="page-20-2"></span>**[SRS\_CryptoStack\_00103] The Crypto Stack shall provide an interface for the**

provide an interface to the driver for derivation of such keys. *Rationale:* Key derivation services residing on different Crypto drivers should be accessed

<span id="page-20-0"></span>**[SRS\_CryptoStack\_00028] The Crypto Stack shall provide an interface for key**

*Description:* The Crypto Stack shall support key exchange mechanism as a key

accessed using a homogenous interface

*Rationale:* Key exchange algorithms residing on different crypto drivers should be

<span id="page-20-1"></span>**[SRS\_CryptoStack\_00029] The Crypto Stack shall provide an interface for key**

The Crypto Stack shall support key wrapping (encapsulation) and extraction mechanism forward such requests from CSM to the respective driver. It shall

support wrapping using a symmetric key as well as asymmetric key.

*Rationale:* Key wrapping and encapsulation algorithms implemented in the driver shall not be accessed directly by the users and need to be abstracted. 5

21 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

management interface

using a homogenous interface.

The Crypto Stack shall abstract the user from multiple symmetric keys stored by various Crypto Drivers through a standardized interface. Also, it shall

**derivation of symmetric keys**

d

c

d

c

d

*Description:*

*Supporting Material:*

*Dependencies:* –

**exchange mechanisms**

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

*Use Case:* Password-based key input

–

*Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

*Use Case:* Session handling

–

**wrapping/extraction mechanisms** *Upstream requirements:* [RS\\_BRF\\_02031](#page-44-1)

*Dependencies:* –

*Supporting Material:*

*Description:*

4

<span id="page-21-0"></span>**[SRS\_CryptoStack\_00031] The Crypto Stack shall provide an interface for pars-**

*Rationale:* The crypto driver shall parse incoming certificates and store the key information

<span id="page-21-1"></span>**[SRS\_CryptoStack\_00061] The Crypto Stack shall support detection of invalid**

*Description:* The implementation of a cryptographic primitive shall detect and reject invalid

22 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

Algorithms like RSA or several ECC flavors know keys which can be used to perform the mathematical foundation of the algorithm without an error but address special corner cases and are not secure to handle. Keys like that have

to be identified and rejected. There is no generic approach hence the implementation has to be in the cryptographic primitive itself or, in case

*Description:* The Crypto Stack shall support parsing certificates and extracting the

*Use Case:* For PKI it is necessary to obtain public keys out of certificates

*Use Case:* Session handling

–

*Upstream requirements:* [RS\\_BRF\\_01946](#page-44-2)

–

keys.

–

contained keys

in the corresponding key

*Upstream requirements:* [RS\\_BRF\\_02031,](#page-44-1) [RS\\_BRF\\_01946](#page-44-2)

hardware is used, in its driver. *Use Case:* RSA and several Elliptic Curve Cryptosystems

*Dependencies:* –

*Supporting Material:*

**ing certificates**

*Dependencies:* –

*Supporting Material:*

c

d

c

d

**keys**

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

<span id="page-22-0"></span>**4.2.1.5 Shutdown Operation**

<span id="page-22-1"></span>**4.2.1.6 Fault Operation**

<span id="page-22-2"></span>**4.2.2 Key Manager**

**chronously or asynchronously.**

*Upstream requirements:* [RS\\_Main\\_00001](#page-44-4)

in the background.

*Use Case:* Key server wants to provide key material

*Use Case:* Key derivation can take considerable amount of time

Concept 636 "Security Extensions" - C2

<span id="page-22-4"></span>**[SRS\_CryptoStack\_00106] Key manager operation shall either run syn-**

shall indicate that an operation has been completed.

*Rationale:* To avoid multiple task activation a key management operation shall be executed

<span id="page-22-5"></span>**[SRS\_CryptoStack\_00107] Key manager shall provide interfaces to generate or**

the required cryptographic operations and key storage

A key manager operation shall support synchronous mode or asynchronous mode, if the computation takes a long time. . For the latter case, a callback

The KeyM module shall provide an API allowing a software component or DCM to generate or update the key material for an ECU. KeyM shall use the CSM for

A basic software module e.g. DCM or software component) triggers to generate or re-generate key material. The KeyM generates the key material and stores it

in the crypto driver by calling the appropriate functions of the CSM.

5

23 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

<span id="page-22-3"></span>**4.2.2.1 General**

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

**update key material.**

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

None

None

d

c

d

4

<span id="page-23-0"></span>**[SRS\_CryptoStack\_00108] Key manager shall be able to negotiate a shared se-**

*Description:* The KeyM module shall support key negotiation between ECUs via interfaces

<span id="page-23-1"></span>**[SRS\_CryptoStack\_00109] Key manager shall be able to manage derivation of**

Secret keys (e.g. for secure onboard communication) have to be shared between multiple ECUs. One way to handle this is to derive the keys from a

*Description:* The KeyM module shall provide an API for deriving keys from a common

secret which is shared between the participating ECUs.

symmetric keys out of this common secret.

Concept 636 "Security Extensions" - C2

*Use Case:* The key server provides a common secret and the key manager derives several

24 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Rationale:* Key management tasks such as multi-party key negotiation can require the

exchange of messages to agree on keys.

Concept 636 "Security Extensions" - C2

Concept 636 "Security Extensions" - C2

**cret by exchanging messages with other ECUs**

to the PduR.

*Use Case:* Onboard negotiation of keys

**key material from a common secret** *Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

shared secret.

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

c

d

c

d

c

<span id="page-24-0"></span>**[SRS\_CryptoStack\_00110] The KeyM module shall support on-board generated**

<span id="page-24-1"></span>**[SRS\_CryptoStack\_00111] The KeyM module shall support verification of certifi-**

*Description:* The certificate verification operations provided by KeyM shall allow to check the

<span id="page-24-2"></span>**[SRS\_CryptoStack\_00112] The KeyM module shall support retrieving arbitrary**

*Description:* KeyM shall provide operations to retrieve the value of arbitrary certificate

certificate elements to perform operations.

*Rationale:* Applications and basic software modules may need to use the value of specific

5

25 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

values of configured certificate elements as part of the verification operation.

Besides the verification of signatures and basic certificate elements, certificate verification may require checks whether custom certificate elements conform to

*Description:* The KeyM shall provide an API for handling of on-board generated keys. *Rationale:* On-board generated keys have to be negotiated between two or more ECUs.

Concept 636 "Security Extensions" - C2

Concept 636 "Security Extensions" - C2

**keys**

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Use Case:* C2 - Key Management

**cates based on configured rules**

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Use Case:* C2 - Key Management

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Use Case:* C2 - Key Management

elements

specific rules.

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

**elements of a certificate**

*Dependencies:* –

4

<span id="page-25-2"></span>**[SRS\_CryptoStack\_00125] AUTOSAR certificate handler shall support the certifi-**

*Description:* AUTOSAR certificate handler shall support the certificate formats CVC and

<span id="page-25-1"></span>**[SRS\_CryptoStack\_00113] Keys in the crypto stack can be uniquely identified**

*Rationale:* A symbolic identification is required so that KeyM can uniquely identify which

26 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

All keys maintained by KeyM must be uniquely addressed so that new key material provided by the key server can be assigned to the corresponding key

Only a subset of common known and used client certificate types is supported

Certificates issued by OEM are supported by the ECU. E.g. The OEM PKI issues a certificate for a repair shop diagnostic tester. The diagnostic tester

by AUTOSAR. This allows a standardized handling and evaluation of

Concept 636 "Security Extensions" - C2

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

<span id="page-25-0"></span>**4.2.2.2 Configuration**

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Use Case:* C2 - Key Management

in the crypto driver.

key is used by a corresponding job.

Concept 636 "Security Extensions" - C2

**cate formats CVC and X.509.**

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

X.509.

certificates and content.

authenticates itself with the ECU.

Concept 636 "Security Extensions" - C2

c

d

c

d

c

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-26-0"></span>**[SRS\_CryptoStack\_00114] Crypto driver shall place keys into specific key slots**

*Description:* A key shall be placed to a specific key slot. This is required for the SHE to

*Rationale:* The SHE update protocol information includes the slot of the key that shall be

<span id="page-26-1"></span>**[SRS\_CryptoStack\_00115] KeyM shall be highly configurable to support different**

*Rationale:* The Key Management depends highly on OEM specific processes and formats.

27 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

The key management provides various options like certificate handling, key management operation. Also, there is already a various number of key management systems established that must be fulfilled with this module. This requires a high flexibility of the module to adapt it to different use cases.

provide the correct key update information.

Concept 636 "Security Extensions" - C2

Concept 636 "Security Extensions" - C2

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

updated.

*Use Case:* C2 - Key Management

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Use Case:* C2 - Key Management

*Dependencies:* –

*Supporting Material:*

**OEM use cases**

*Description:*

*Supporting Material:*

*Dependencies:* –

d

c

d

c

<span id="page-27-0"></span>**4.2.2.3 Initialization**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Use Case:* C2 - Key Management

development.

*Use Case:* System tests during development phase.

<span id="page-27-1"></span>**[SRS\_CryptoStack\_00116] Keys shall use a default value if configured**

*Description:* It shall be possible to configure KeyM to use key default values.

Concept 636 "Security Extensions" - C2

A key server may not be available during development of a secure system. So it

should be possible to configure default keys which can be used during

<span id="page-27-2"></span>**[SRS\_CryptoStack\_00117] Keys shall not be used if they are empty or corrupted**

28 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

cannot be retrieved shall be marked as invalid and is therefore not usable.

*Description:* A key that has no default value or has been programmed but its contents

*Rationale:* A system that has no properly initialized keys shall not provide any

undetermined cryptographic results.

Concept 636 "Security Extensions" - C2

<span id="page-28-0"></span>**4.2.2.4 Normal Operation**

*Dependencies:* –

*Supporting Material:*

**correctly**

*Description:*

*Supporting Material:*

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

stored. *Use Case:* C2 - Key Management

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Use Case:* C2 - Key Management

programmed keys.

**CSM**

d

c

d

c

<span id="page-28-1"></span>**[SRS\_CryptoStack\_00118] Key material shall be securely stored either in NVM or**

*Rationale:* Off-board generated keys and on-board generated keys have to be securely

<span id="page-28-2"></span>**[SRS\_CryptoStack\_00119] Provide a proof that the key has been programmed**

The KeyM shall provide interfaces for providing a proof for correctly

correct key is programmed and associated with a specific job.

*Rationale:* Verification of a succesful key installation. A key provider may want to check if

29 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

the key has been programmed correctly.

Concept 636 "Security Extensions" - C2

A verification function can be used to provide a proof to the key server if the

*Description:* The KeyM shall use CSM interfaces for securely storing keys.

Concept 636 "Security Extensions" - C2

<span id="page-29-0"></span>**4.2.2.5 Shutdown Operation**

d

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-29-1"></span>**4.2.2.6 Fault Operation**

**ory (SEM) for secure logging** *Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

be logged.

*Use Case:* C2 - Key Management

*Dependencies:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Use Case:* C2 - Key Management

<span id="page-29-2"></span>**[SRS\_CryptoStack\_00120] Cleanup all key material on shutdown operation**

*Description:* Keys may be temporarily stored in RAM. A shutdown operation may cleanup these keys by removing the key data from RAM.

Keys may be stored during shutdown operation.

Concept 636 "Security Extensions" - C2

For security reason, keys in RAM shall be destroyed.

<span id="page-29-3"></span>**[SRS\_CryptoStack\_00121] Pass security related events to security event mem-**

*Description:* The KeyM shall use the interfaces provided by the security event memory for

*Rationale:* Events such as failed key negotiation are security related events which need to

30 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

Concept 636 "Security Extensions" - C2

secure logging of security related events which are produced by KeyM.

<span id="page-30-0"></span>**4.2.3 Crypto Service Manager**

*Upstream requirements:* [RS\\_BRF\\_02032](#page-44-0)

–

Driver module

<span id="page-30-4"></span>**[SRS\_CryptoStack\_00006] Each primitive of the CRYIF shall belong to exactly**

*Description:* Each primitive of the CRYIF shall belong to exactly one service of the CSM.

the underlying Crypto Driver module.

*Rationale:* There are channels which map a user specific crypto primitive via the CRYIF to

*Use Case:* The CRYIF is responsible for each service to map to the corresponding Crypto

<span id="page-30-3"></span>**[SRS\_CryptoStack\_00079] The job processing mode (synchronous or asyn-**

*Description:* The mode of cryptographic jobs provided by the CSM shall be defined by static

*Rationale:* It shall not be possible to change the behavior of a specific CSM service during

31 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

**chronous) of a CSM service shall be defined by static configuration**

*Upstream requirements:* [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_01136](#page-43-2)

configuration.

runtime. *Use Case:* Synchronous hash calculation

–

<span id="page-30-1"></span>**4.2.3.1 General**

d

c

d

c

**one service of the CSM**

*Dependencies:* –

<span id="page-30-2"></span>**4.2.3.2 Configuration**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**[SRS\_CryptoStack\_00102] The priority of a user and its crypto jobs shall be**

*Description:* The user's priority shall be defined by static configuration. All jobs of that user

<span id="page-31-1"></span>**[SRS\_CryptoStack\_00080] The set of cryptographic services provided by the**

*Description:* The set of cryptographic services provided by the CSM shall be defined by

*Use Case:* If symmetrical encryption is supported by the driver, it has to be configured

<span id="page-31-0"></span>**[SRS\_CryptoStack\_00081] The CSM module specification shall specify which**

*Description:* The CSM module specification shall specify which other modules are required.

32 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Rationale:* It is not possible during runtime to add new CSM services.

which user with which is key is using it.

There are crypto jobs which have to processed very fast (e.g. MAC generation for the SecOC). Other crypto jobs (e.g. hashing over the whole ROM) take very

**defined by static configuration** d

*Use Case:* Prioritized job processing

**CSM shall be defined by static configuration**

*Upstream requirements:* [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_01136](#page-43-2)

static configuration.

*Upstream requirements:* [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_01064](#page-43-3)

–

–

**other modules are required**

*Rationale:* Basic functionality

–

*Rationale:*

*Supporting Material:*

c

d

c

d

c

*Dependencies:* –

*Dependencies:* –

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

inherit that priority.

long but are not time critical.

<span id="page-32-3"></span>**[SRS\_CryptoStack\_00082] The CSM module specification shall specify the interface and behavior of the callback function, if the asynchronous job processing**

*Description:* The CSM module specification shall specify how the callback function has to be

<span id="page-32-4"></span>**[SRS\_CryptoStack\_00084] The CSM module shall use the streaming approach**

*Description:* The CSM module shall use the streaming approach for some provided services

*Use Case:* It shall be possible to hand over the input data in small chunks to the service.

33 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

(see Software Specification of CSM).

*Rationale:* The CSM has to call the callback function. Thus, the CSM has to know the

implemented, if the asynchronous job processing mode is selected.

*Upstream requirements:* [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_01064](#page-43-3)

signature of the callback function.

**mode is selected**

*Use Case:* – *Dependencies:* –

<span id="page-32-0"></span>**4.2.3.3 Initialization**

<span id="page-32-1"></span>**4.2.3.4 Normal Operation**

**for some selected services**

*Upstream requirements:* [RS\\_BRF\\_01456](#page-43-1)

*Rationale:* Basic functionality

<span id="page-32-2"></span>**4.2.3.5 Shutdown Operation**

<what to do when the module is shut down>

*Dependencies:* –

–

*Supporting Material:*

d

c

d

c

<span id="page-33-2"></span>**[SRS\_CryptoStack\_00086] The CSM module shall distinguish between error**

- errors that are expected to occur also in production code

<span id="page-33-3"></span>**[SRS\_CryptoStack\_00087] The CSM module shall report detected development**

*Description:* The CSM module shall report detected development errors to the Default Error

<span id="page-33-1"></span>**[SRS\_CryptoStack\_00096] The CSM module shall not return specific develop-**

5

34 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

The CSM module shall not return specific development error codes via the API. In case of a detected development error the error shall only be reported to the DET. If the API function which detected the error has the return type Std\_

- errors that can only occur during development

The CSM module shall distinguish between the following two types or errors:

<span id="page-33-0"></span>**4.2.3.6 Fault Operation**

*Rationale:* Basic functionality

–

**errors to the Default Error Tracer**

*Rationale:* Basic functionality

–

**ment error codes via the API**

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Description:*

Tracer

*Upstream requirements:* [RS\\_BRF\\_02168,](#page-44-5) [RS\\_BRF\\_02272](#page-44-6)

*Upstream requirements:* [RS\\_BRF\\_02168,](#page-44-5) [RS\\_BRF\\_02272](#page-44-6)

*Upstream requirements:* [RS\\_BRF\\_00129,](#page-43-4) [RS\\_BRF\\_02168](#page-44-5)

ReturnType, it shall return E\_NOT\_OK.

**types**

*Description:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

d

c

d

c

d

4

<span id="page-34-2"></span>**[SRS\_CryptoStack\_00097] The CSM shall check passed API parameters for va-**

*Description:* The CSM shall check passed API parameters for validity. This checking shall be

<span id="page-34-3"></span>**[SRS\_CryptoStack\_00014] The Crypto Interface shall have an interface to the**

35 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Description:* The Crypto Interface shall have an interface to the static configuration

**static configuration information of the Crypto Driver**

information of the Crypto Driver.

*Use Case:* To derive vendor API Infix to support multiple Crypto Drivers

statically configurable for those errors that only can occur during development.

*Upstream requirements:* [RS\\_BRF\\_00129,](#page-43-4) [RS\\_BRF\\_02168,](#page-44-5) [RS\\_BRF\\_02232](#page-44-7)

*Rationale:* Basic functionality

–

*Rationale:* Basic functionality

–

*Upstream requirements:* [RS\\_BRF\\_01008](#page-43-5)

*Rationale:* Flexibility and scalability

–

*Use Case:* Debugging

*Dependencies:* –

<span id="page-34-0"></span>**4.2.4 Crypto Interface**

<span id="page-34-1"></span>**4.2.4.1 Configuration**

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Use Case:* – *Dependencies:* –

*Supporting Material:*

c

d

c

d

c

**lidity**

<span id="page-35-4"></span>**[SRS\_CryptoStack\_00015] Channels mapped to different Crypto Driver Objects**

channels shall be statically mapped to Crypto Driver Objects.

*Rationale:* Each crypto driver object in the driver can be abstracted from and utilized by

*Use Case:* Two hardware resources: one for symmetric cryptography, one for asymmetric

<span id="page-35-5"></span>**[SRS\_CryptoStack\_00034] The Crypto Interface shall report detected develop-**

5

36 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

The Crypto Interface shall report detected development errors to the Default

The detection and reporting shall be statically configurable with one single

The Crypto Interface shall support a configuration model where all virtual

Virtual channels are the virtual way from the queue of the CSM over the CRYIF

**shall be uniquely configurable in Crypto Interface**

d

*Description:*

*Dependencies:* –

<span id="page-35-0"></span>**4.2.4.2 Initialization**

<span id="page-35-1"></span>**4.2.4.3 Normal Operation**

<span id="page-35-3"></span>**4.2.4.5 Fault Operation**

**ment errors to the Default Error Tracer** *Upstream requirements:* [RS\\_BRF\\_02232](#page-44-7)

*Rationale:* Debugging Support

Error Tracer (DET).

preprocessor switch.

<span id="page-35-2"></span>**4.2.4.4 Shutdown Operation**

*Supporting Material:*

c

None

d

*Description:*

*Upstream requirements:* [RS\\_BRF\\_02032,](#page-44-0) [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_01136](#page-43-2)

to the corresponding Crypto Driver Object.

CSM using virtual channels.

cryptography

–

4

<span id="page-36-2"></span>**[SRS\_CryptoStack\_00036] The Crypto Driver shall allow static configuration of**

*Description:* The Crypto Driver shall allow defining of different Crypto Driver Objects.

*Use Case:* Parallel processing of symmetric operations and asymmetric operations

<span id="page-36-3"></span>**[SRS\_CryptoStack\_00104] Crypto Interface keys mapped to different Crypto**

*Description:* The Crypto Interface shall support a configuration model where all CRYIF keys shall be statically mapped to keys in the crypto driver.

*Use Case:* Multiple Crypto Driver modules where each module has its own key identifiers

37 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

Object, the keys in the CSM have to mapped via the CRYIF to the

Similar to the channels where the CsmQueue is mapped to the Crypto Driver

**Driver Keys shall be uniquely configurable in the Crypto Interface** *Upstream requirements:* [RS\\_BRF\\_02032,](#page-44-0) [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_01136](#page-43-2)

corresponding key in the Crypto Driver.

*Use Case:* All the input parameters and internal states have to be validated before

processing.

*Upstream requirements:* [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_01136](#page-43-2)

*Rationale:* Abstraction of different hardware units

–

–

*Dependencies:* –

<span id="page-36-0"></span>**4.2.5 Crypto Driver**

<span id="page-36-1"></span>**4.2.5.1 Configuration**

**Crypto Driver Objects**

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

–

*Supporting Material:*

c

d

c

d

c

<span id="page-37-0"></span>**4.2.5.2 Initialization**

*Dependencies:* –

*Supporting Material:*

c

None

<span id="page-37-1"></span>**4.2.5.3 Normal Operation**

**graphic algorithms supported by the hardware** d

*Rationale:* Usage of hardware support and performance benefits.

algorithms.

Crypto Driver

–

<span id="page-37-2"></span>**4.2.5.4 Shutdown Operation**

<span id="page-37-3"></span>**4.2.5.5 Fault Operation**

<span id="page-37-5"></span>**4.2.6.1 General**

**ules and SWC**

*Description:*

d

<span id="page-37-4"></span>**4.2.6 Security Event Memory**

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

**[SRS\_CryptoStack\_00098] The Crypto Driver shall provide access to all crypto-**

*Description:* The Crypto Driver shall support access to all by the Crypto Stack supported

*Use Case:* Primitives which are supported by the HSM should be accessible through the

<span id="page-37-6"></span>**[SRS\_CryptoStack\_00122] Log security events reported by basic software mod-**

which are monitored by BSW modules or SWCs.

*Use Case:* UC1.1: BSW modules or SWCs write security related events to the SEM 5

38 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Rationale:* Log security events in a way that is useful for forensic analysis

is useful for forensic analysis.

The security event memory (SEM) shall enable to log security events (SE)

It shall be possible to store the type of the security event along with data which

4

*Description:* Depending on the type of security event the number of storable snap shots and the properties of the snap shots shall be configurable.

<span id="page-38-1"></span>**[SRS\_CryptoStack\_00124] Allow authorized users to read SEM data via diagnos-**

The SEM shall provide SEM data via diagnostic interfaces.

*Use Case:* UC1.2: Authorized stakeholders read data from the SEM for off-board forensic

39 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

SEM data shall be protected from unauthorized read and write access via

specific numbers of storable snapshots are sufficient. *Use Case:* UC1.1: BSW modules or SWCs write security related events to the SEM

Concept 636 "Security Extensions" - C1

Depending on the type of event different data needs to be stored in the snapshot for the event. Depending on the expected frequency of the event

Concept 636 "Security Extensions" - C1

<span id="page-38-0"></span>**[SRS\_CryptoStack\_00123] Configure security event properties**

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

*Upstream requirements:* [RS\\_Main\\_00514](#page-45-0)

analysis

diagnostic interfaces.

*Rationale:* Diagnostic testers are used to access SEM data

Concept 636 "Security Extensions" - C1

*Supporting Material:*

*Rationale:*

*Supporting Material:*

**tic interfaces**

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c

d

c

d

c

<span id="page-39-0"></span>**4.3 Non-Functional Requirements (Qualities)**

*Upstream requirements:* [RS\\_BRF\\_01456,](#page-43-1) [RS\\_BRF\\_01016,](#page-43-6) [RS\\_BRF\\_01056](#page-43-7)

<span id="page-39-3"></span>**[SRS\_CryptoStack\_00088] The CSM module shall provide an abstraction layer which offers a standardized interface to higher software layers to access crypto-**

*Description:* The CSM module shall provide an abstraction layer which offers a standardized

*Rationale:* An abstraction layer encapsulates internal behaviors and reduces complexity. It

<span id="page-39-4"></span>**[SRS\_CryptoStack\_00089] The CSM module shall be located in the AUTOSAR**

*Rationale:* Management functionality must be available to all modules and layers of the

40 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Use Case:* The CSM module shall be accessible from applications above the RTE.

interface to higher software layers to access cryptographic algorithms.

also increases maintainability, improves portability and eases testability.

<span id="page-39-1"></span>**4.3.1 General**

**graphic algorithms**

*Dependencies:* –

*Supporting Material:*

**service layer**

*Dependencies:* –

*Supporting Material:*

d

c

d

c

<span id="page-39-2"></span>**4.3.2 Crypto Service Manager**

*Use Case:* Session handling.

–

*Upstream requirements:* [RS\\_BRF\\_01016,](#page-43-6) [RS\\_BRF\\_01408](#page-43-8)

system

–

*Description:* The CSM module shall be located in the Autosar service layer

<span id="page-40-2"></span>**[SRS\_CryptoStack\_00090] The CSM shall provide an interface to be accessible**

<span id="page-40-0"></span>**[SRS\_CryptoStack\_00091] The CSM shall provide one Provide–Port for each con-**

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-43-7) [RS\\_BRF\\_01280,](#page-43-9) [RS\\_BRF\\_01408,](#page-43-8) [RS\\_BRF\\_01456](#page-43-1)

*Description:* The CSM shall provide one Provide–Port for each configuration. All configured

*Rationale:* All crypto services shall be accessible from applications above the RTE via the

<span id="page-40-1"></span>**[SRS\_CryptoStack\_00092] The CSM shall provide one Require-Port for each con-**

*Upstream requirements:* [RS\\_BRF\\_01056,](#page-43-7) [RS\\_BRF\\_01280,](#page-43-9) [RS\\_BRF\\_01408,](#page-43-8) [RS\\_BRF\\_01456](#page-43-1)

*Description:* The CSM shall provide one Require-Port for each configuration. The configured

41 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Rationale:* All crypto services shall have access to the configured callback functions via

callback function shall be accessible via this port.

services shall be accessible via this port.

*Use Case:* All applications request to the CSM uses this port.

*Description:* The CSM shall provide an interface to be accessible via the RTE.

*Rationale:* The CSM module shall be accessible from applications above the RTE.

*Upstream requirements:* [RS\\_BRF\\_01408,](#page-43-8) [RS\\_BRF\\_01280](#page-43-9)

*Use Case:* Applications which require crypto services.

**via the RTE**

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**figuration**

–

Provide-Port.

the Require-Port.

–

*Use Case:* Most asynchronous services own a callback function.

–

*Supporting Material:*

**figuration**

d

c

d

c

d

c

<span id="page-41-1"></span>**[SRS\_CryptoStack\_00075] The Crypto Interface shall be the interface layer be-**

The Crypto Interface is the single user of the Crypto Driver

<span id="page-41-2"></span>**[SRS\_CryptoStack\_00076] The Crypto Interface implementation and interface**

*Description:* The CRYIF implementation and CRYIF interfaces shall be independent from

*Use Case:* Encapsulate implementation details of a specific Crypto module from higher

42 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

AUTOSAR\_WP Architecture\_SoftwareArchitecture

**shall be independent from underlying Crypto Hardware or Software**

the underlying Crypto Driver modules.

The Crypto Interface is the single interface for all upper Layer (BSW) for crypto

Different Users might need to access more than one Crypto Drivers or SW based solutions. Also, different upper layers might need to access crypto

**tween the underlying crypto driver(s) and upper layers**

operations.

*Rationale:* Interfaces and interaction

*Rationale:* Portability and reusability

–

software layers.

services.

*Upstream requirements:* [RS\\_BRF\\_01000,](#page-43-10) [RS\\_BRF\\_02031](#page-44-1)

*Upstream requirements:* [RS\\_BRF\\_01000,](#page-43-10) [RS\\_BRF\\_01008,](#page-43-5) [RS\\_BRF\\_01016](#page-43-6)

<span id="page-41-0"></span>**4.3.3 Crypto Interface**

d

c

d

c

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

<span id="page-42-1"></span>**[SRS\_CryptoStack\_00095] The Crypto Driver module shall strictly separate error**

*Upstream requirements:* [RS\\_BRF\\_00129,](#page-43-4) [RS\\_BRF\\_02168,](#page-44-5) [RS\\_BRF\\_02232,](#page-44-7) [RS\\_BRF\\_02272](#page-44-6)

*Description:* The Crypto Driver module shall strictly separate error and status information.

*Rationale:* The distinction between error and status information allow an easier handling

43 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

*Use Case:* All return values are error information.

–

This requirement applies to return values and also to internal variables.

with them. Errors shall be treated differently than status information.

<span id="page-42-0"></span>**4.3.4 Crypto Driver**

**and status information**

*Dependencies:* –

*Supporting Material:*

d

c

<span id="page-43-0"></span>**5 Requirements Tracing**

<span id="page-43-4"></span>**[RS\_BRF\_00129]** AUTOSAR shall support data

<span id="page-43-5"></span>**[RS\_BRF\_01008]** AUTOSAR shall organize the

<span id="page-43-6"></span>**[RS\_BRF\_01016]** AUTOSAR shall provide a modular

<span id="page-43-7"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-43-3"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-43-9"></span>**[RS\_BRF\_01280]** AUTOSAR RTE shall offer the

<span id="page-43-8"></span>**[RS\_BRF\_01408]** AUTOSAR shall provide a service

<span id="page-43-1"></span>**[RS\_BRF\_01456]** AUTOSAR services shall provide

functionality

<span id="page-43-2"></span>**[RS\_BRF\_01136]** AUTOSAR shall support variants of

<span id="page-43-10"></span>**[RS\_BRF\_01000]** AUTOSAR architecture shall organize

**Requirement Description Satisfied by**

corruption detection and protection

the BSW in a hardware independent and a hardware dependent layer

hardware dependent layer in a microcontroller independent and a microcontroller dependent layer

design inside software layers

provide standardized interfaces

upper layer modules

Components and BSW

basic software layer

system wide cryptographic

system start-up

callback functions in order to access

configured BSW data resolved after

external interfaces between Software Components and between Software

layer that is accessible from each

5

44 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

of these.

The following table references the features specified in [\[7\]](#page-46-7) and links to the fulfillments

[\[SRS\\_CryptoStack\\_00095\]](#page-42-1) [\[SRS\\_CryptoStack\\_00096\]](#page-33-1) [\[SRS\\_CryptoStack\\_00097\]](#page-34-2)

[\[SRS\\_CryptoStack\\_00075\]](#page-41-1) [\[SRS\\_CryptoStack\\_00076\]](#page-41-2)

[\[SRS\\_CryptoStack\\_00014\]](#page-34-3) [\[SRS\\_CryptoStack\\_00075\]](#page-41-1)

[\[SRS\\_CryptoStack\\_00075\]](#page-41-1) [\[SRS\\_CryptoStack\\_00088\]](#page-39-3) [\[SRS\\_CryptoStack\\_00089\]](#page-39-4)

[\[SRS\\_CryptoStack\\_00088\]](#page-39-3) [\[SRS\\_CryptoStack\\_00091\]](#page-40-0) [\[SRS\\_CryptoStack\\_00092\]](#page-40-1)

[\[SRS\\_CryptoStack\\_00081\]](#page-31-0) [\[SRS\\_CryptoStack\\_00082\]](#page-32-3)

[\[SRS\\_CryptoStack\\_00013\]](#page-14-0) [\[SRS\\_CryptoStack\\_00015\]](#page-35-4) [\[SRS\\_CryptoStack\\_00036\]](#page-36-2) [\[SRS\\_CryptoStack\\_00079\]](#page-30-3) [\[SRS\\_CryptoStack\\_00080\]](#page-31-1) [\[SRS\\_CryptoStack\\_00104\]](#page-36-3)

[\[SRS\\_CryptoStack\\_00090\]](#page-40-2) [\[SRS\\_CryptoStack\\_00091\]](#page-40-0) [\[SRS\\_CryptoStack\\_00092\]](#page-40-1)

[\[SRS\\_CryptoStack\\_00089\]](#page-39-4) [\[SRS\\_CryptoStack\\_00090\]](#page-40-2) [\[SRS\\_CryptoStack\\_00091\]](#page-40-0) [\[SRS\\_CryptoStack\\_00092\]](#page-40-1)

[\[SRS\\_CryptoStack\\_00007\]](#page-13-1) [\[SRS\\_CryptoStack\\_00015\]](#page-35-4) [\[SRS\\_CryptoStack\\_00036\]](#page-36-2) [\[SRS\\_CryptoStack\\_00079\]](#page-30-3) [\[SRS\\_CryptoStack\\_00080\]](#page-31-1) [\[SRS\\_CryptoStack\\_00081\]](#page-31-0) [\[SRS\\_CryptoStack\\_00082\]](#page-32-3) [\[SRS\\_CryptoStack\\_00084\]](#page-32-4) [\[SRS\\_CryptoStack\\_00088\]](#page-39-3) [\[SRS\\_CryptoStack\\_00091\]](#page-40-0) [\[SRS\\_CryptoStack\\_00092\]](#page-40-1) [\[SRS\\_CryptoStack\\_00094\]](#page-15-2) [\[SRS\\_CryptoStack\\_00100\]](#page-12-3) [\[SRS\\_CryptoStack\\_00101\]](#page-12-4) [\[SRS\\_CryptoStack\\_00104\]](#page-36-3)

4

[\[SRS\\_CryptoStack\\_00008\]](#page-14-1) [\[SRS\\_CryptoStack\\_00010\]](#page-16-0) [\[SRS\\_CryptoStack\\_00011\]](#page-16-1) [\[SRS\\_CryptoStack\\_00031\]](#page-21-0) [\[SRS\\_CryptoStack\\_00061\]](#page-21-1) [\[SRS\\_CryptoStack\\_00105\]](#page-14-2)

[\[SRS\\_CryptoStack\\_00007\]](#page-13-1) [\[SRS\\_CryptoStack\\_00008\]](#page-14-1) [\[SRS\\_CryptoStack\\_00010\]](#page-16-0) [\[SRS\\_CryptoStack\\_00011\]](#page-16-1) [\[SRS\\_CryptoStack\\_00019\]](#page-16-2) [\[SRS\\_CryptoStack\\_00020\]](#page-17-0) [\[SRS\\_CryptoStack\\_00021\]](#page-17-1) [\[SRS\\_CryptoStack\\_00022\]](#page-18-0) [\[SRS\\_CryptoStack\\_00023\]](#page-18-1) [\[SRS\\_CryptoStack\\_00024\]](#page-18-2) [\[SRS\\_CryptoStack\\_00026\]](#page-19-0) [\[SRS\\_CryptoStack\\_00027\]](#page-19-1) [\[SRS\\_CryptoStack\\_00028\]](#page-20-0) [\[SRS\\_CryptoStack\\_00029\]](#page-20-1) [\[SRS\\_CryptoStack\\_00061\]](#page-21-1) [\[SRS\\_CryptoStack\\_00076\]](#page-41-2) [\[SRS\\_CryptoStack\\_00103\]](#page-20-2) [\[SRS\\_CryptoStack\\_00105\]](#page-14-2)

[\[SRS\\_CryptoStack\\_00003\]](#page-13-2) [\[SRS\\_CryptoStack\\_00006\]](#page-30-4) [\[SRS\\_CryptoStack\\_00015\]](#page-35-4) [\[SRS\\_CryptoStack\\_00104\]](#page-36-3)

[\[SRS\\_CryptoStack\\_00009\]](#page-15-3)

[\[SRS\\_CryptoStack\\_00086\]](#page-33-2) [\[SRS\\_CryptoStack\\_00087\]](#page-33-3) [\[SRS\\_CryptoStack\\_00095\]](#page-42-1) [\[SRS\\_CryptoStack\\_00096\]](#page-33-1) [\[SRS\\_CryptoStack\\_00097\]](#page-34-2)

[\[SRS\\_CryptoStack\\_00034\]](#page-35-5) [\[SRS\\_CryptoStack\\_00095\]](#page-42-1) [\[SRS\\_CryptoStack\\_00097\]](#page-34-2)

[\[SRS\\_CryptoStack\\_00086\]](#page-33-2) [\[SRS\\_CryptoStack\\_00087\]](#page-33-3) [\[SRS\\_CryptoStack\\_00095\]](#page-42-1)

**Requirement Description Satisfied by**

cryptographic hardware

abstraction shall provide access to

access to cryptographic solutions implemented either by software or

integration of cryptographic primitives into the cryptographic service

access to cryptographic services

with run-time assertion checks

application software behavior

<span id="page-44-4"></span>**[RS\_Main\_00001]** Real-Time System Software Platform [\[SRS\\_CryptoStack\\_00106\]](#page-22-4)

5

45 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

central classification and handling of abnormal operative conditions

<span id="page-44-2"></span>**[RS\_BRF\_01946]** AUTOSAR microcontroller

<span id="page-44-1"></span>**[RS\_BRF\_02031]** AUTOSAR shall provide uniform

<span id="page-44-0"></span>**[RS\_BRF\_02032]** AUTOSAR security shall allow

manager

<span id="page-44-5"></span>**[RS\_BRF\_02168]** AUTOSAR diagnostics shall provide a

<span id="page-44-7"></span>**[RS\_BRF\_02232]** AUTOSAR shall support development

<span id="page-44-6"></span>**[RS\_BRF\_02272]** AUTOSAR shall offer tracing of

<span id="page-44-3"></span>**[RS\_BRF\_02033]** AUTOSAR shall provide concurrent

hardware

4

**Table 5.1: Requirements Tracing**

46 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack

[\[SRS\\_CryptoStack\\_00108\]](#page-23-0) [\[SRS\\_CryptoStack\\_00109\]](#page-23-1) [\[SRS\\_CryptoStack\\_00110\]](#page-24-0) [\[SRS\\_CryptoStack\\_00111\]](#page-24-1) [\[SRS\\_CryptoStack\\_00112\]](#page-24-2) [\[SRS\\_CryptoStack\\_00113\]](#page-25-1) [\[SRS\\_CryptoStack\\_00114\]](#page-26-0) [\[SRS\\_CryptoStack\\_00115\]](#page-26-1) [\[SRS\\_CryptoStack\\_00116\]](#page-27-1) [\[SRS\\_CryptoStack\\_00117\]](#page-27-2) [\[SRS\\_CryptoStack\\_00118\]](#page-28-1) [\[SRS\\_CryptoStack\\_00119\]](#page-28-2) [\[SRS\\_CryptoStack\\_00120\]](#page-29-2) [\[SRS\\_CryptoStack\\_00121\]](#page-29-3) [\[SRS\\_CryptoStack\\_00122\]](#page-37-6) [\[SRS\\_CryptoStack\\_00123\]](#page-38-0) [\[SRS\\_CryptoStack\\_00124\]](#page-38-1) [\[SRS\\_CryptoStack\\_00125\]](#page-25-2)

**Requirement Description Satisfied by**

<span id="page-45-0"></span>**[RS\_Main\_00514]** System Security Support [\[SRS\\_CryptoStack\\_00107\]](#page-22-5)

<span id="page-46-0"></span>**6 References**

<span id="page-46-1"></span>[1] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_CryptoInterface

AUTOSAR\_CP\_SWS\_CryptoDriver

AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-46-2"></span>[2] Specification of Crypto Interface

<span id="page-46-3"></span>[3] Specification of Crypto Driver

<span id="page-46-4"></span>[4] Specification of Key Manager

AUTOSAR\_FO\_TR\_Glossary

<span id="page-46-7"></span>[7] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-46-5"></span>[5] Standardization Template

<span id="page-46-6"></span>[6] Glossary

AUTOSAR\_CP\_SWS\_CryptoServiceManager

AUTOSAR\_FO\_TPS\_StandardizationTemplate

47 of 47 Document ID 426: AUTOSAR\_CP\_RS\_CryptoStack