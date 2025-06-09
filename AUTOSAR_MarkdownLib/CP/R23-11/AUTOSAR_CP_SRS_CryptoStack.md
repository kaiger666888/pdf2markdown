1 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**Document Change History**

**Document Title** Requirements on Crypto Stack

No content changes

CVC and X.509

Editorial changes

abbreviation list

Final to published

functionality Editorial changes

Editorial changes

document

concept

Removed Secure Counter

Add support of certificate formats

Updated supported algorithms

Updated items in glossary and

Changed Document Status from

Adding Coverage of Key Manager

 Default error detection renamed to development error detection

 Added requirements for the whole Crypto Stack and renamed the

 Introduced crypto job concept Introduced key management

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2023-11-23 R23-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 426

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

No content changes

CVC and X.509

Editorial changes

abbreviation list

Final to published

functionality Editorial changes

Editorial changes

Editorial changes

Editorial changes

Traceability of

Initial release

TPS\_STDT\_0078 formatting

BSWAndRTE\_Features

Removed Secure Counter

Add support of certificate formats

Updated supported algorithms

Updated items in glossary and

Changed Document Status from

Adding Coverage of Key Manager

 Default error detection renamed to development error detection

2 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2023-11-23 R23-11 AUTOSAR

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

3 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

5 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

<span id="page-4-0"></span>**1 Scope of Document**

Crypto Driver (Crypto)

Key Manager.

 Crypto Service Manager (Csm), Crypto Interface (CryIf) and

This document specifies the requirements of the crypto stack:

6 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL: This word means that the definition is an absolute requirement

MUST: This word means that the definition is an absolute requirement

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

before implementing any behavior described with this label.

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

carefully weighed before choosing a different course.

<span id="page-5-0"></span>**2 Conventions to be used**

specified in [TPS\_STDT\_00078].

of the specification.

provides.)

prohibition of the specification.

Internet Engineering Task Force IETF).

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

7 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

µC Microcontroller

CFB Cipher Feedback

CRYIF / CryIf Crypto Interface

CBC Cipher Block Chaining CDD Complex Device Driver

CPU Central Processing Unit

CSM / Csm Crypto Service Manager DET / Det Default Error Tracer ECB Electronic Code Book ECC Elliptic Curve Cryptography ECDH Elliptic Curve Diffie–Hellman

ECU Electronic Control Unit GCM Galois Counter Mode

HSM / Hsm Hardware Security Module

KEM Key Encapsulation Mechanism

MAC Message Authentication Code MCAL Micro Controller Abstraction Layer OEM Original Equipment Manufacturer

PRNG Pseudo-Random Number Generator

RSA Rivest-Shamir-Adleman Cryptosystem

RACE Rapid Automatic Cryptographic Equipment

RIPEMD RACE Integrity Primitives Evaluation Message Digest

Secure Onboard Communication

HW HardWare

KeyM Key Manager

OFB Output Feedback

PKI Public Key Infrastructure

RAM Random Access Memory

RTE Run Time Environment SHA Secure Hash Algorithm

SWC SoftWare Component SWS SoftWare Specification

TRNG True Random Number Generator

SW SoftWare

Vi VendorId

XEX Xor-Encrypt-Xor

SECOC / SecOc

**Description**

AES Advanced Encryption Standard

Crypto Driver

CMAC Cipher-based Message Authentication Code

ECDSA Elliptic Curve Digital Signature Algorithm

GMAC Galois-based Message Authentication Code HMAC Hash-based Message Authentication Code

**Abbreviation / Acronym:**

CRYPTO / Crypto

8 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

XTS XEX-based tweaked-codebook mode with ciphertext stealing

User A user is a configured object with an ID and configured jobs.

'algorithmmode' (e.g. ECB, CBC, etc).

input data.

calculations.

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object. Job A job is an instance of a user's configured cryptographic primitive. Primitive A primitive is an instance of a configured cryptographic algorithm

Operation An operation of a crypto primitive declares what part of the crypto

Priority The priority of a user defines the importance of it. The higher the

Service A service shall be understand as defined in the TR\_Glossary

A Crypto Driver Object is an instance of a crypto module (hardware or software), which is able to perform one or more different crypto

realized in a Crypto Driver Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithmfamily' (e.g. AES, MD5, RSA, etc.), and a

primitive shall be performed. There are three different operations: START Operation indicates a new request of a crypto primitive, and it shall cancel all previous requests. UPDATE Operation indicates, that the crypto primitive expect

FINISH Operation indicates, that after this part all data are fed

It is also possible to perform more than one operation at once by concatenating the corresponding bits of the operation\_mode

priority (as well in value), the more immediate the user's job will be executed. The priority of a cryptographic job is part of the user's

document: A service is a type of operation that has a published specification of interface and behavior, involving a contract between

the provider of the capability and the potential clients.

completely and the crypto primitive can finalize the

<span id="page-7-0"></span>**3.1 Glossary of Terms**

*Terms: Description:*

operations.

argument.

configuration.

Crypto Driver

Object

9 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

The Crypto Stack offers a standardized access to cryptographic services for applications

possible to configure which services are needed and to create several configurations for

The Crypto Stack provides services with cryptography functionality, based on software

or on hardware modules. Also, mixed setups are possible, for example if a hardware module cannot supply the necessary functionality on its own. In the following, we refer to all instantiations of underlying functionality, be it hardware or software, as "crypto library".

The following cryptographic algorithms or primitives should be supported by the Crypto

Modes: ECB, CBC, CTR, GCM, OFB, CFB, XTS

Modes: ECB, CBC, CTR, GCM, OFB, CFB, XTS

o Deterministic Random Number Generator (DRNG)

o True Random Number Generator (TRNG)

Key Length: 128 and 256 bits

Asymmetric Encryption/Decryption and Signature Handling

Key Length: 1024, 2048, 3072, 4096

Key Length: 128 bits

Key Length: 256 bits

o ChaCha12/ChaCha20

o ChaCha20 and POLY1305

Furthermore, since the computation of many of the cryptographic services is very computation intensive, provisions have to be made for scheduling these long computations. The jobs shall be configurable to be executed synchronously or

each service where schemes and primitives can be chosen.

The cryptographic services are, e.g., the computation of hashes, the verification of asymmetrical signatures, or the symmetrical encryption of data. These services depend on underlying cryptographic primitives and cryptographic schemes. The CSM shall make it possible for different applications to use the same service but using different underlying primitives and/or schemes. E.g., one application might need to use the hash service to compute an SHA2 digest and another might need to compute an SHA1 digest. Or one application might need to verify a signature which has been computed with the RSASSA-PKCS1-V1\_5 signature scheme and using SHA1 as an underlying hash primitive, while another application might need to verify a signature computed with a different scheme which uses SHA2 as an underlying hash primitive. The Crypto Stack shall make it

<span id="page-8-0"></span>**4 Functional Overview**

and system functions.

asynchronously.

<span id="page-8-1"></span>**4.1 Supported Algorithms**

Random Number Generation

 Symmetric Encryption o AES

o PRESENT

o AES GCM

o RSA

libraries

Stack:

AEAD

10 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

Padding: PKCS#1 v2.2

Length: 224, 256, 384, 512

Length: 224, 256, 384, 512

Length: 224, 256, 384, 512

 Key Length: 256 bits Curve: NIST P-256

 Key Length: 256 bits Curve: NIST P-256

o ECDSA

o Ed25519

o SHA-2

o SHA-3

o BLAKE

o CMAC o GMAC o HMAC o POLY1305

o X25519

 Key exchange: o ECDH

o RIPEMD-160

Hash

MAC

11 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.1.2.1 [SRS\_CryptoStack\_00007] The Crypto Stack shall provide scalability for the** 

<span id="page-10-0"></span>**5 Requirements Specification**

**5.1.1.1.1 [SRS\_CryptoStack\_00100] Synchronous Job Processing**

**5.1.1.1.2 [SRS\_CryptoStack\_00101] Asynchronous Job Processing**

*Description:* Some crypto services shall allow asynchronous job processing.

**5.1.1.1.3 [SRS\_CryptoStack\_00003] The crypto stack shall be able to incorporate** 

*Description:* The crypto stack shall be able to incorporate modules of a crypto library. *Rationale:* The crypto library itself has to be available in the AUTOSAR stack.

*Rationale:* There are some crypto services which require a lot of time or are executed

*Use Case:* MAC generation for the SecOC module

*Description:* Some crypto services shall allow synchronous job processing.

*Rationale:* There are some crypto services which can be calculated very fast and are

required very fast. Then, the overhead of the asynchronous job processing

in an HSM. Then, synchronous job processing would require too much time.

including main function calls and call back functions, is too big.

<span id="page-10-1"></span>**5.1 Functional Requirements**

<span id="page-10-2"></span>**5.1.1 Crypto Stack**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.1.1.2 Configuration**

**Type:** Valid

⌋(RS\_BRF\_02032)

⌋(RS\_BRF\_01456)

*Use Case:* Signature verification

**modules of the crypto library**

**cryptographic features**

*Use Case:* SW implementation of cryptographic primitives.

⌋(RS\_BRF\_01456)

**5.1.1.1 General**

⌈

⌈

⌈

⌈

12 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**Description:** The Crypto Stack shall guarantee that the unused cryptographic features are not

**Use Case:** The mapping between crypto stack and the functionalities of microcontroller hardware allows hardware vendors to develop generic drivers for their HSMs.

**5.1.1.2.2 [SRS\_CryptoStack\_00008] The Crypto Stack shall allow static configuration** 

**Description:** The Crypto Stack shall allow static configuration of symmetric and asymmetric key

**5.1.1.2.3 [SRS\_CryptoStack\_00105] The Crypto Stack shall only allow unique key** 

symmetric/asymmetric encryption, hashing) with or without hardware support. The hardware profiles available offer different features (example: internal NVM, random number generator, secure CPU core…). Scalability of cryptographic features allow different strategies for implementation if some features are not required and thus

**Rationale:** Different security features require different encryption solutions (example:

minimize SW or HW resource utilization.

compiled into the binary.

**Dependencies:** --

**Type:** Valid

**Dependencies:** --

--

**identifiers**

**Type:** Valid

**Dependencies:** --

**Supporting Material:**

⌋(RS\_BRF\_02031, RS\_BRF\_01946 )

**Use Case:** Usage of cryptographic keys.

--

⌋(RS\_BRF\_02031, RS\_BRF\_01946 )

**Supporting Material:**

⌈

--

⌋(RS\_BRF\_01456, RS\_BRF\_02031 )

**of keys used for cryptographic jobs**

pairs used for crypto services.

**Use Case:** Data encryption with a protected key in the HSM.

**Description:** There is one keyId configured for each cryptographic key.

**Rationale:** It shall be possible to treat keys individually.

**Rationale:** It shall be possible to use keys individually.

**Supporting Material:**

⌈

13 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.1.4.1 [SRS\_CryptoStack\_00009] The Crypto Stack shall support reentrancy for all** 

**Description:** The Crypto Stack shall support reentrancy of crypto related interfaces to enable

parallel operations of the same or different type when requested by multiple users. This requirement also covers scenarios where applications are residing on different

**5.1.1.2.4 [SRS\_CryptoStack\_00013] The modules of the crypto stack shall support** 

**Description:** The modules of the crypto stack shall support only pre-compile time configuration.

**Use Case:** All the configurable parameter values must be decided before compile or build time.

**5.1.1.2.5 [SRS\_CryptoStack\_00094] The configuration files of the crypto stack** 

*Description:* The configuration files of the crypto stack modules shall be readable for

*Rationale:* Human being have to read and understand the configuration. So the

e.g. by integration of comments or by tool – support.

configuration shall be readable and understandable for human being.

**modules shall be readable for human beings**

human beings:

**only pre-compile time configuration**

**Rationale:** No applicable post-build or link-time parameters

⌈

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_01136)

--

*Type:* Valid

*Use Case:* Debugging

*Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01456)

**5.1.1.3 Initialization**

**Type:** Valid

**5.1.1.4 Normal Operation**

**crypto services**

cores.

**Rationale:** Crypto jobs shall be processable simultaneously

None

⌈

**Supporting Material:**

⌈

14 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.1.4.4 [SRS\_CryptoStack\_00019] The Crypto Stack shall identify random number** 

**generation as a cryptographic primitive which can be requested to a driver**

**Use Case:** Different applications may use cryptographic services in parallel. Handling of different

**5.1.1.4.2 [SRS\_CryptoStack\_00010] The Crypto Stack shall conceal symmetric keys** 

**Description:** There shall be no interface to extract symmetric key values directly to the user. Keys

**Rationale:** If keys are stored in the application, this increases the chances of invalidation of keys

shall be addressed via identifiers by the users.

Such keys shall only be exported in an encrypted format.

**5.1.1.4.3 [SRS\_CryptoStack\_00011] The Crypto Stack shall conceal asymmetric** 

**Description:** There shall be no interface to extract asymmetric private key values directly to the user. Keys shall be addressed via identifiers by the Users.

**Rationale:** If keys are stored in the application, this increases the chances of invalidation of keys

Such keys shall only be exported in an encrypted format.

**private keys from the users of Crypto services**

tasks at the same time is necessary.

**from the users of crypto services**

or keys being compromised.

or keys being compromised.

**Use Case:** Keys residing in the HSM

⌋(RS\_BRF\_02031, RS\_BRF\_01946 )

**Use Case:** Keys residing in the HSM

--

⌋(RS\_BRF\_02031, RS\_BRF\_01946 )

--

**Dependencies:** --

⌋(RS\_BRF\_02033 )

**Type:** Valid

**Dependencies:** --

**Type:** Valid

**Dependencies:** --

**Type:** Valid

**Supporting Material:**

⌈

**Supporting Material:**

⌈

--

**Supporting Material:**

⌈

15 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**Description:** The Crypto Stack shall identify random number generation as a cryptographic

**5.1.1.4.5 [SRS\_CryptoStack\_00020] The Crypto Stack shall identify symmetric** 

primitive which can be requested to a driver.

homogenous interface.

homogenous interface.

**Use Case:** Encrypted communication

--

**to a driver**

--

**Description:** The Crypto Stack shall identify symmetric encryption/decryption as a cryptographic

**5.1.1.4.6 [SRS\_CryptoStack\_00021] The Crypto Stack shall identify asymmetric** 

primitive which can be requested to a driver.

**encryption/decryption as a cryptographic primitive which can be requested** 

**Description:** The Crypto Stack shall identify asymmetric encryption/decryption as a cryptographic

**Rationale:** Asymmetric algorithms residing on different crypto drivers should be accessed using a

**Use Case:** Unique Interface for success of heterogeneous hardware- and software-solutions

**Rationale:** Symmetric algorithms residing on different crypto drivers should be accessed using a

**encryption/decryption as a cryptographic primitive which can be requested** 

**Rationale:** Random number Generators residing on different crypto drivers should be accessed

primitive which can be requested to a driver.

using a homogenous interface.

**Use Case:** Generate random number

--

**to a driver**

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Supporting Material:**

**Supporting Material:**

⌈

**Supporting Material:**

⌈

16 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**Rationale:** Hash algorithms residing on different crypto drivers should be accessed using a

**Description:** The Crypto Stack shall identify hash calculation as a cryptographic primitive which can

**5.1.1.4.9 [SRS\_CryptoStack\_00024] The Crypto Stack shall identify hash calculation as a cryptographic primitive which can be requested to a driver**

**5.1.1.4.7 [SRS\_CryptoStack\_00022] The Crypto Stack shall identify MAC** 

primitive which can be requested to a driver.

homogenous interface.

**Use Case:** SecOC using MACs to verify messages

**Description:** The Crypto Stack shall identify MAC generation/verification as a cryptographic

**Rationale:** MAC algorithms residing on different crypto drivers should be accessed using a

**5.1.1.4.8 [SRS\_CryptoStack\_00023] The Crypto Stack shall identify asymmetric** 

**Description:** The Crypto Stack shall identify asymmetric signature generation/verification as a cryptographic primitive which can be requested to a driver.

**Rationale:** Asymmetric signature algorithms residing on different crypto drivers should be

accessed using a homogenous interface.

**signature generation/verification as a cryptographic primitive which can be** 

**to a driver**

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Supporting Material:**

⌈

--

**requested to a driver**

**Use Case:** Signature creation/verification

be requested to a driver.

homogenous interface.

--

**Supporting Material:**

⌈

⌈

**generation/verification as a cryptographic primitive which can be requested** 

17 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.1.4.10 [SRS\_CryptoStack\_00026] The Crypto Stack shall provide an interface for** 

**Description:** The Crypto Stack shall provide an abstracted interface for the generation of

**Rationale:** Key generation services residing on different Crypto drivers should be accessed using

**Use Case:** Generation of an asymmetric key pair inside the ECU. Then, the private key never has

**5.1.1.4.11 [SRS\_CryptoStack\_00027] The Crypto Stack shall provide an interface for** 

**Description:** The Crypto Stack shall abstract the user from multiple symmetric keys stored by

**5.1.1.4.12 [SRS\_CryptoStack\_00103] The Crypto Stack shall provide an interface for** 

**Description:** The Crypto Stack shall abstract the user from multiple symmetric keys stored by

interface to the driver for derivation of such keys.

various Crypto Drivers through a standardized interface. Also, it shall provide an

**Rationale:** Key generation services residing on different Crypto drivers should be accessed using

interface to the driver for generation of such keys.

various Crypto Drivers through a standardized interface. Also, it shall provide an

**Use Case:** Signature verification

--

**the generation of asymmetric keys**

asymmetric key pair service.

to be available outside the ECU.

a homogenous interface.

**the generation of symmetric keys**

a homogenous interface.

**the derivation of symmetric keys**

**Use Case:** Password-based key input

--

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Supporting Material:**

⌈

--

**Supporting Material:**

⌈

**Supporting Material:**

⌈

18 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.1.4.15 [SRS\_CryptoStack\_00031] The Crypto Stack shall provide an interface for**

**Rationale:** Key derivation services residing on different Crypto drivers should be accessed using

**5.1.1.4.13 [SRS\_CryptoStack\_00028] The Crypto Stack shall provide an interface for**

**Description:** The Crypto Stack shall support key exchange mechanism as a key management

**Rationale:** Key exchange algorithms residing on different crypto drivers should be accessed

**5.1.1.4.14 [SRS\_CryptoStack\_00029] The Crypto Stack shall provide an interface for** 

**Description:** The Crypto Stack shall support key wrapping (encapsulation) and extraction

wrapping using a symmetric key as well as asymmetric key.

**Rationale:** Key wrapping and encapsulation algorithms implemented in the driver shall not be accessed directly by the users and need to be abstracted.

mechanism forward such requests from CSM to the respective driver. It shall support

a homogenous interface.

**key exchange mechanisms**

using a homogenous interface

**key wrapping/extraction mechanisms**

interface

**Use Case:** Session handling

--

**Use Case:** Password-based key input

--

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_02031 )

**Supporting Material:**

⌈

**Use Case:** Session handling

--

**parsing certificates**

**Supporting Material:**

⌈

**Supporting Material:**

⌈

19 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.2.1.1 [SRS\_CryptoStack\_00106] Key manager operation shall either run** 

**synchronously or asynchronously.**

**Description:** The Crypto Stack shall support parsing certificates and extracting the contained keys

**Rationale:** The crypto driver shall parse incoming certificates and store the key information in the

**5.1.1.4.16 [SRS\_CryptoStack\_00061] The Crypto Stack shall support detection of** 

**Description:** The implementation of a cryptographic primitive shall detect and reject invalid keys.

**Rationale:** Algorithms like RSA or several ECC flavors know keys which can be used to perform

cryptographic primitive itself or, in case hardware is used, in its driver.

the mathematical foundation of the algorithm without an error but address special corner cases and are not secure to handle. Keys like that have to be identified and rejected. There is no generic approach hence the implementation has to be in the

**Type:** Valid

**Dependencies:** --

⌋(RS\_BRF\_01946 )

**Type:** Valid

**Dependencies:** --

**Supporting Material:**

None

<span id="page-18-0"></span>None

⌈

--

**invalid keys**

--

**5.1.1.5 Shutdown Operation**

**5.1.1.6 Fault Operation**

**5.1.2 Key Manager**

**5.1.2.1 General**

⌋(RS\_BRF\_02031, RS\_BRF\_01946 )

**Supporting Material:**

⌈

corresponding key

**Use Case:** RSA and several Elliptic Curve Cryptosystems

**Use Case:** For PKI it is necessary to obtain public keys out of certificates

20 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

*Description:* A key manager operation shall support synchronous mode or asynchronous mode, if

*Rationale:* To avoid multiple task activation a key management operation shall be executed in the

**5.1.2.1.2 [SRS\_CryptoStack\_00107] Key manager shall provide interfaces to generate** 

*Description:* The KeyM module shall provide an API allowing a software component or DCM to

*Rationale:* A basic software module e.g. DCM or software component) triggers to generate or re-

**5.1.2.1.3 [SRS\_CryptoStack\_00108] Key manager shall be able to negotiate a shared** 

*Description:* The KeyM module shall support key negotiation between ECUs via interfaces to the

*Rationale:* Key management tasks such as multi-party key negotiation can require the exchange

**5.1.2.1.4 [SRS\_CryptoStack\_00109] Key manager shall be able to manage derivation** 

*Description:* The KeyM module shall provide an API for deriving keys from a common shared

*Rationale:* Secret keys (e.g. for secure onboard communication) have to be shared between

*Use Case:* The key server provides a common secret and the key manager derives several

multiple ECUs. One way to handle this is to derive the keys from a secret which is

required cryptographic operations and key storage

Concept 636 "Security Extensions" – C2

**secret by exchanging messages with other ECUs**

of messages to agree on keys.

**of key material from a common secret**

Concept 636 "Security Extensions" – C2

shared between the participating ECUs.

symmetric keys out of this common secret.

Concept 636 "Security Extensions" – C2

driver by calling the appropriate functions of the CSM.

generate or update the key material for an ECU. KeyM shall use the CSM for the

generate key material. The KeyM generates the key material and stores it in the crypto

an operation has been completed.

*Use Case:* Key derivation can take considerable amount of time

Concept 636 "Security Extensions" – C2

background.

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_0001])

*Use Case:* Key server wants to provide key material

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**or update key material.**

the computation takes a long time. . For the latter case, a callback shall indicate that

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

*Supporting Material:*

PduR.

*Use Case:* Onboard negotiation of keys

secret.

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

*Supporting Material:*

*Supporting Material:*

⌈

⌈

⌈

21 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

specific rules.

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**certificate formats CVC and X.509.**

**arbitrary elements of a certificate**

*Use Case:* C2 – Key Management

*Use Case:* C2 – Key Management

content.

with the ECU.

**certificates based on configured rules**

**generated keys**

*Use Case:* C2 – Key Management

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

⌈

⌈

⌈

⌈

**5.1.2.1.5 [SRS\_CryptoStack\_00110] The KeyM module shall support on-board** 

*Description:* The KeyM shall provide an API for handling of on-board generated keys. *Rationale:* On-board generated keys have to be negotiated between two or more ECUs.

**5.1.2.1.6 [SRS\_CryptoStack\_00111] The KeyM module shall support verification of** 

*Description:* The certificate verification operations provided by KeyM shall allow to check the

*Rationale:* Besides the verification of signatures and basic certificate elements, certificate

**5.1.2.1.7 [SRS\_CryptoStack\_00112] The KeyM module shall support retrieving** 

*Description:* KeyM shall provide operations to retrieve the value of arbitrary certificate elements *Rationale:* Applications and basic software modules may need to use the value of specific

**5.1.2.1.8 [SRS\_CryptoStack\_00125] AUTOSAR certificate handler shall support the** 

*Description:* AUTOSAR certificate handler shall support the certificate formats CVC and X.509. *Rationale:* Only a subset of common known and used client certificate types is supported by

*Use Case:* Certificates issued by OEM are supported by the ECU. E.g. The OEM PKI issues a

AUTOSAR. This allows a standardized handling and evaluation of certificates and

certificate for a repair shop diagnostic tester. The diagnostic tester authenticates itself

values of configured certificate elements as part of the verification operation.

verification may require checks whether custom certificate elements conform to

Concept 636 "Security Extensions" – C2

Concept 636 "Security Extensions" – C2

certificate elements to perform operations.

Concept 636 "Security Extensions" – C2

22 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.2.3.1 [SRS\_CryptoStack\_00116] Keys shall use a default value if configured**

*Supporting Material:*

⌈

⌈

⌈

**5.1.2.2 Configuration**

*Type:* Valid

*Dependencies:* --

**slots**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

**5.1.2.3 Initialization**

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**identified** 

driver.

*Use Case:* C2 – Key Management

updated. *Use Case:* C2 – Key Management

Concept 636 "Security Extensions" – C2

**5.1.2.2.1 [SRS\_CryptoStack\_00113] Keys in the crypto stack can be uniquely** 

*Description:* All keys maintained by KeyM must be uniquely addressed so that new key material

*Rationale:* A symbolic identification is required so that KeyM can uniquely identify which key is

**5.1.2.2.2 [SRS\_CryptoStack\_00114] Crypto driver shall place keys into specific key** 

*Rationale:* The SHE update protocol information includes the slot of the key that shall be

**5.1.2.2.3 [SRS\_CryptoStack\_00115] KeyM shall be highly configurable to support** 

*Description:* The key management provides various options like certificate handling, key

flexibility of the module to adapt it to different use cases. *Rationale:* The Key Management depends highly on OEM specific processes and formats.

management operation. Also, there is already a various number of key management systems established that must be fulfilled with this module. This requires a high

*Description:* A key shall be placed to a specific key slot. This is required for the SHE to provide the

provided by the key server can be assigned to the corresponding key in the crypto

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

used by a corresponding job.

correct key update information.

Concept 636 "Security Extensions" – C2

Concept 636 "Security Extensions" – C2

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**different OEM use cases** 

*Use Case:* C2 – Key Management

Concept 636 "Security Extensions" – C2

23 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

*Rationale:* Verification of a succesful key installation. A key provider may want to check if the key

*Description:* The KeyM shall provide interfaces for providing a proof for correctly programmed

A verification function can be used to provide a proof to the key server if the correct

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* --

**corrupted**

*Use Case:* C2 – Key Management

**5.1.2.4 Normal Operation**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

*Supporting Material:*

**NVM or CSM**

*Use Case:* C2 – Key Management

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

*Supporting Material:*

*Description:* It shall be possible to configure KeyM to use key default values.

Concept 636 "Security Extensions" – C2

Concept 636 "Security Extensions" – C2

*Description:* The KeyM shall use CSM interfaces for securely storing keys.

Concept 636 "Security Extensions" – C2

has been programmed correctly.

Concept 636 "Security Extensions" – C2

**5.1.2.4.2 [SRS\_CryptoStack\_00119] Provide a proof that the key has been** 

key is programmed and associated with a specific job.

*Use Case:* System tests during development phase.

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

cryptographic results.

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**programmed correctly**

keys.

*Use Case:* C2 – Key Management

*Rationale:* A key server may not be available during development of a secure system. So it

**5.1.2.3.2 [SRS\_CryptoStack\_00117] Keys shall not be used if they are empty or** 

*Description:* A key that has no default value or has been programmed but its contents cannot be retrieved shall be marked as invalid and is therefore not usable. *Rationale:* A system that has no properly initialized keys shall not provide any undetermined

**5.1.2.4.1 [SRS\_CryptoStack\_00118] Key material shall be securely stored either in** 

*Rationale:* Off-board generated keys and on-board generated keys have to be securely stored.

should be possible to configure default keys which can be used during development.

24 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.3.1.1 [SRS\_CryptoStack\_00006] Each primitive of the CRYIF shall belong to** 

to the underlying Crypto Driver module. *Use Case:* The CRYIF is responsible for each service to map to the corresponding

Crypto Driver module

*Description:* Each primitive of the CRYIF shall belong to exactly one service of the CSM. *Rationale:* There are channels which map a user specific crypto primitive via the CRYIF

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**5.1.2.5.1 [SRS\_CryptoStack\_00120] Cleanup all key material on shutdown operation**

*Description:* Keys may be temporarily stored in RAM. A shutdown operation may cleanup these

**5.1.2.6.1 [SRS\_CryptoStack\_00121] Pass security related events to security event** 

*Description:* The KeyM shall use the interfaces provided by the security event memory for secure logging of security related events which are produced by KeyM. *Rationale:* Events such as failed key negotiation are security related events which need to be

keys by removing the key data from RAM.

Concept 636 "Security Extensions" – C2

Concept 636 "Security Extensions" – C2

For security reason, keys in RAM shall be destroyed.

*Rationale:* Keys may be stored during shutdown operation.

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**memory (SEM) for secure logging**

<span id="page-23-0"></span>⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**exactly one service of the CSM**

**5.1.2.5 Shutdown Operation**

*Use Case:* C2 – Key Management

logged. *Use Case:* C2 – Key Management

**5.1.3 Crypto Service Manager**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02032)

*Type:* Valid

*Dependencies:* --

**5.1.2.6 Fault Operation**

*Type:* Draft

*Dependencies:* --

**5.1.3.1 General**

*Supporting Material:*

*Supporting Material:*

⌈

⌈

⌈

25 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.3.2 Configuration**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋( RS\_BRF\_01456, RS\_BRF\_01136)

*Rationale:* Basic functionality

⌋( RS\_BRF\_01456, RS\_BRF\_01064)

**which other modules are required**

required.

⌈

⌈

⌋()

⌈

⌈

**5.1.3.2.1 [SRS\_CryptoStack\_00079] The job processing mode (synchronous or** 

static configuration.

user inherit that priority.

**CSM shall be defined by static configuration**

static configuration.

*Rationale:* It is not possible during runtime to add new CSM services.

during runtime.

*Use Case:* Synchronous hash calculation

**defined by static configuration**

*Use Case:* Prioritized job processing

⌋( RS\_BRF\_01456, RS\_BRF\_01136)

**asynchronous) of a CSM service shall be defined by static configuration**

*Description:* The mode of cryptographic jobs provided by the CSM shall be defined by

*Rationale:* It shall not be possible to change the behavior of a specific CSM service

**5.1.3.2.2 [SRS\_CryptoStack\_00102] The priority of a user and its crypto jobs shall be** 

*Description:* The user's priority shall be defined by static configuration. All jobs of that

ROM) take very long but are not time critical.

**5.1.3.2.3 [SRS\_CryptoStack\_00080] The set of cryptographic services provided by the** 

*Description:* The set of cryptographic services provided by the CSM shall be defined by

*Use Case:* If symmetrical encryption is supported by the driver, it has to be configured

which user with which is key is using it.

**5.1.3.2.4 [SRS\_CryptoStack\_00081] The CSM module specification shall specify** 

*Description:* The CSM module specification shall specify which other modules are

generation for the SecOC). Other crypto jobs (e.g. hashing over the whole

*Rationale:* There are crypto jobs which have to processed very fast (e.g. MAC

26 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.1.3.6.1 [SRS\_CryptoStack\_00086] The CSM module shall distinguish between error** 

*Description:* The CSM module shall distinguish between the following two types or errors: - errors that can only occur during development

- errors that are expected to occur also in production code

**5.1.3.2.5 [SRS\_CryptoStack\_00082] The CSM module specification shall specify the** 

**processing mode is selected**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**5.1.3.3 Initialization**

**5.1.3.4 Normal Operation**

*Type:* Valid

*Dependencies:* --

**5.1.3.6 Fault Operation**

**types**

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Rationale:* Basic functionality

⌋(RS\_BRF\_02168, RS\_BRF\_02272)

**5.1.3.5 Shutdown Operation**

*Supporting Material:* ⌋(RS\_BRF\_01456)

*Rationale:* Basic functionality

<what to do when the module is shut down>

⌋( RS\_BRF\_01456, RS\_BRF\_01064)

⌈

⌈

⌈

**interface and behavior of the callback function, if the asynchronous job** 

*Description:* The CSM module specification shall specify how the callback function has to

*Rationale:* The CSM has to call the callback function. Thus, the CSM has to know the

signature of the callback function.

**5.1.3.4.1 [SRS\_CryptoStack\_00084] The CSM module shall use the streaming** 

*Description:* The CSM module shall use the streaming approach for some provided services (see Software Specification of CSM).

*Use Case:* It shall be possible to hand over the input data in small chunks to the service.

**approach for some selected services**

be implemented, if the asynchronous job processing mode is selected.

27 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**Description:** The Crypto Interface shall have an interface to the static configuration information of

**5.1.4.1.1 [SRS\_CryptoStack\_00014] The Crypto Interface shall have an interface to** 

**the static configuration information of the Crypto Driver**

**5.1.3.6.2 [SRS\_CryptoStack\_00087] The CSM module shall report detected** 

**5.1.3.6.3 [SRS\_CryptoStack\_00096] The CSM module shall not return specific** 

*Description:* The CSM module shall not return specific development error codes via the

Std\_ReturnType, it shall return E\_NOT\_OK.

**5.1.3.6.4 [SRS\_CryptoStack\_00097] The CSM shall check passed API parameters for** 

*Description:* The CSM shall check passed API parameters for validity. This checking shall

be statically configurable for those errors that only can occur during

API. In case of a detected development error the error shall only be reported to the DET. If the API function which detected the error has the return type

*Description:* The CSM module shall report detected development errors to the Default

**development errors to the Default Error Tracer**

Error Tracer

**development error codes via the API**

development.

<span id="page-26-0"></span>⌋( RS\_BRF\_00129, RS\_BRF\_02168, RS\_BRF\_02232)

the Crypto Driver.

⌈

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**validity**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.1.4 Crypto Interface**

**5.1.4.1 Configuration**

**Type:** Valid

*Rationale:* Basic functionality

⌋(RS\_BRF\_02168, RS\_BRF\_02272)

*Rationale:* Basic functionality

⌋( RS\_BRF\_00129, RS\_BRF\_02168)

*Rationale:* Basic functionality

*Use Case:* Debugging

28 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**Description:** The Crypto Interface shall report detected development errors to the Default Error

The detection and reporting shall be statically configurable with one single

**5.1.4.5.1 [SRS\_CryptoStack\_00034] The Crypto Interface shall report detected** 

**development errors to the Default Error Tracer**

**Rationale:** Flexibility and scalability

--

**Dependencies:** --

⌋(RS\_BRF\_01008)

**Type:** Valid

**Dependencies:** --

**5.1.4.2 Initialization**

**5.1.4.3 Normal Operation**

**5.1.4.5 Fault Operation**

**Type:** Valid

**5.1.4.4 Shutdown Operation**

Tracer (DET).

preprocessor switch.

**Supporting Material:**

None

⌈

**Supporting Material:**

⌈

**Use Case:** To derive vendor API Infix to support multiple Crypto Drivers

**5.1.4.1.2 [SRS\_CryptoStack\_00015] Channels mapped to different Crypto Driver Objects shall be uniquely configurable in Crypto Interface**

**Description:** The Crypto Interface shall support a configuration model where all virtual channels

**Rationale:** Each crypto driver object in the driver can be abstracted from and utilized by CSM

**Use Case:** Two hardware resources: one for symmetric cryptography, one for asymmetric

Virtual channels are the virtual way from the queue of the CSM over the CRYIF to the

shall be statically mapped to Crypto Driver Objects.

corresponding Crypto Driver Object.

using virtual channels.

⌋(RS\_BRF\_02032, RS\_BRF\_01456, RS\_BRF\_01136)

cryptography

--

29 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**Use Case:** All the input parameters and internal states have to be validated before processing.

**5.1.5.1.1 [SRS\_CryptoStack\_00036] The Crypto Driver shall allow static configuration** 

**5.1.5.1.2 [SRS\_CryptoStack\_00104] Crypto Interface keys mapped to different Crypto Driver Keys shall be uniquely configurable in the Crypto Interface**

**Description:** The Crypto Interface shall support a configuration model where all CRYIF keys shall

**Rationale:** Similar to the channels where the CsmQueue is mapped to the Crypto Driver Object,

**Use Case:** Multiple Crypto Driver modules where each module has its own key identifiers

the keys in the CSM have to mapped via the CRYIF to the corresponding key in the

be statically mapped to keys in the crypto driver.

**Description:** The Crypto Driver shall allow defining of different Crypto Driver Objects.

**Use Case:** Parallel processing of symmetric operations and asymmetric operations

**Rationale:** Debugging Support

--

**of Crypto Driver Objects**

**Rationale:** Abstraction of different hardware units

**Dependencies:** --

<span id="page-28-0"></span>⌋(RS\_BRF\_02232)

**5.1.5 Crypto Driver**

**5.1.5.1 Configuration**

**Type:** Valid

**Dependencies:** --

**Type:** Valid

**Dependencies:** --

**Supporting Material:**

--

⌋(RS\_BRF\_01456, RS\_BRF\_01136)

Crypto Driver.

⌋(RS\_BRF\_02032, RS\_BRF\_01456, RS\_BRF\_01136)

--

**Supporting Material:**

**Supporting Material:**

⌈

⌈

30 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

*Description:* Depending on the type of security event the number of storable snap shots and the

**5.1.6.1.1 [SRS\_CryptoStack\_00122] Log security events reported by basic software** 

*Description:* The security event memory (SEM) shall enable to log security events (SE) which are

It shall be possible to store the type of the security event along with data which is

monitored by BSW modules or SWCs.

*Rationale:* Log security events in a way that is useful for forensic analysis

Concept 636 "Security Extensions" – C1

*Use Case:* UC1.1: BSW modules or SWCs write security related events to the SEM

**5.1.6.1.2 [SRS\_CryptoStack\_00123] Configure security event properties**

useful for forensic analysis.

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**5.1.5.3.1 [SRS\_CryptoStack\_00098] The Crypto Driver shall provide access to all** 

**Description:** The Crypto Driver shall support access to all by the Crypto Stack supported

**Use Case:** Primitives which are supported by the HSM should be accessible through the Crypto

**cryptographic algorithms supported by the hardware**

**Rationale:** Usage of hardware support and performance benefits.

**5.1.5.2 Initialization**

**Type:** Valid

**Dependencies:** --

**Supporting Material:**

⌋()

None

⌈

⌈

⌈

**5.1.5.3 Normal Operation**

algorithms.

Driver

--

**5.1.5.4 Shutdown Operation**

<span id="page-29-0"></span>**5.1.6 Security Event Memory**

**modules and SWC**

**5.1.5.5 Fault Operation**

**5.1.6.1 General**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Supporting Material:*

31 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

properties of the snap shots shall be configurable.

*Use Case:* UC1.1: BSW modules or SWCs write security related events to the SEM

**5.1.6.1.3 [SRS\_CryptoStack\_00124] Allow authorized users to read SEM data via** 

*Use Case:* UC1.2: Authorized stakeholders read data from the SEM for off-board forensic

storable snapshots are sufficient.

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

**diagnostic interfaces**

interfaces.

analysis

⌋(*Uptrace*: *Link to RS\_Main:* [RS\_Main\_00514])

Concept 636 "Security Extensions" – C1

*Description:* The SEM shall provide SEM data via diagnostic interfaces.

Concept 636 "Security Extensions" – C1

*Rationale:* Diagnostic testers are used to access SEM data

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

*Supporting Material:*

⌈

*Rationale:* Depending on the type of event different data needs to be stored in the snapshot for

the event. Depending on the expected frequency of the event specific numbers of

SEM data shall be protected from unauthorized read and write access via diagnostic

32 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

<span id="page-31-0"></span>**5.2 Non-Functional Requirements (Qualities)**

algorithms.

testability.

⌋( RS\_BRF\_01456, RS\_BRF\_01016, RS\_BRF\_01056)

system

*Use Case:* Applications which require crypto services.

**5.2.2.1 [SRS\_CryptoStack\_00088] The CSM module shall provide an** 

*Description:* The CSM module shall provide an abstraction layer which offers a

*Rationale:* An abstraction layer encapsulates internal behaviors and reduces

**5.2.2.2 [SRS\_CryptoStack\_00089] The CSM module shall be located in the** 

*Rationale:* Management functionality must be available to all modules and layers of the

*Use Case:* The CSM module shall be accessible from applications above the RTE.

**5.2.2.3 [SRS\_CryptoStack\_00090] The CSM shall provide an interface to be** 

*Description:* The CSM shall provide an interface to be accessible via the RTE. *Rationale:* The CSM module shall be accessible from applications above the RTE.

*Description:* The CSM module shall be located in the Autosar service layer

**software layers to access cryptographic algorithms**

**abstraction layer which offers a standardized interface to higher** 

standardized interface to higher software layers to access cryptographic

complexity. It also increases maintainability, improves portability and eases

<span id="page-31-1"></span>**5.2.1 General**

⌈

⌈

⌈

<span id="page-31-2"></span>**5.2.2 Crypto Service Manager**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_01016, RS\_BRF\_01408)

**accessible via the RTE**

⌋( RS\_BRF\_01408, RS\_BRF\_01280)

*Use Case:* Session handling.

**AUTOSAR service layer**

33 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.2.2.4 [SRS\_CryptoStack\_00091] The CSM shall provide one Provide--Port for** 

configured services shall be accessible via this port. *Rationale:* All crypto services shall be accessible from applications above the RTE via

*Description:* The CSM shall provide one Provide--Port for each configuration. All

**5.2.2.5 [SRS\_CryptoStack\_00092] The CSM shall provide one Require-Port for** 

*Description:* The CSM shall provide one Require-Port for each configuration. The

**5.2.3.1 [SRS\_CryptoStack\_00075] The Crypto Interface shall be the interface layer between the underlying crypto driver(s) and upper layers**

**Description:** The Crypto Interface is the single interface for all upper Layer (BSW) for crypto

**Use Case:** Different Users might need to access more than one Crypto Drivers or SW based

solutions. Also, different upper layers might need to access crypto services.

The Crypto Interface is the single user of the Crypto Driver

AUTOSAR\_WP Architecture\_SoftwareArchitecture

⌋(RS\_BRF\_01000, RS\_BRF\_01008, RS\_BRF\_01016)

*Rationale:* All crypto services shall have access to the configured callback functions via

configured callback function shall be accessible via this port.

⌋( RS\_BRF\_01056, RS\_BRF\_01280, RS\_BRF\_01408, RS\_BRF\_01456)

the Provide-Port. *Use Case:* All applications request to the CSM uses this port.

the Require-Port.

*Use Case:* Most asynchronous services own a callback function.

<span id="page-32-0"></span>⌋( RS\_BRF\_01056, RS\_BRF\_01280, RS\_BRF\_01408, RS\_BRF\_01456)

**each configuration**

**each configuration**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.2.3 Crypto Interface**

**Type:** Valid

**Dependencies:** --

**Supporting Material:**

operations.

**Rationale:** Interfaces and interaction

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

34 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

**5.2.3.2 [SRS\_CryptoStack\_00076] The Crypto Interface implementation and** 

**Description:** The CRYIF implementation and CRYIF interfaces shall be independent from the

**Use Case:** Encapsulate implementation details of a specific Crypto module from higher software

**5.2.4.1 [SRS\_CryptoStack\_00095] The Crypto Driver module shall strictly** 

⌋( RS\_BRF\_00129, RS\_BRF\_02168, RS\_BRF\_02232, RS\_BRF\_02272)

*Description:* The Crypto Driver module shall strictly separate error and status information.

*Rationale:* The distinction between error and status information allow an easier handling

This requirement applies to return values and also to internal variables.

with them. Errors shall be treated differently than status information.

underlying Crypto Driver modules.

**separate error and status information**

*Use Case:* All return values are error information.

**Software**

**Rationale:** Portability and reusability

layers.

<span id="page-33-0"></span>⌋(RS\_BRF\_01000, RS\_BRF\_02031)

--

**Type:** Valid

**Dependencies:** --

**5.2.4 Crypto Driver**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**Supporting Material:**

⌈

⌈

**interface shall be independent from underlying Crypto Hardware or** 

SRS\_CryptoStack\_00095, SRS\_CryptoStack\_00096,

SRS\_CryptoStack\_00075, SRS\_CryptoStack\_00076

SRS\_CryptoStack\_00014, SRS\_CryptoStack\_00075

SRS\_CryptoStack\_00075, SRS\_CryptoStack\_00088,

SRS\_CryptoStack\_00088, SRS\_CryptoStack\_00091,

SRS\_CryptoStack\_00081, SRS\_CryptoStack\_00082

SRS\_CryptoStack\_00013, SRS\_CryptoStack\_00015, SRS\_CryptoStack\_00036, SRS\_CryptoStack\_00079, SRS\_CryptoStack\_00080, SRS\_CryptoStack\_00104

SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091,

SRS\_CryptoStack\_00089, SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091, SRS\_CryptoStack\_00092

SRS\_CryptoStack\_00007, SRS\_CryptoStack\_00015, SRS\_CryptoStack\_00036, SRS\_CryptoStack\_00079, SRS\_CryptoStack\_00080, SRS\_CryptoStack\_00081, SRS\_CryptoStack\_00082, SRS\_CryptoStack\_00084, SRS\_CryptoStack\_00088, SRS\_CryptoStack\_00091, SRS\_CryptoStack\_00092, SRS\_CryptoStack\_00094, SRS\_CryptoStack\_00100, SRS\_CryptoStack\_00101,

SRS\_CryptoStack\_00008, SRS\_CryptoStack\_00010, SRS\_CryptoStack\_00011, SRS\_CryptoStack\_00031, SRS\_CryptoStack\_00061, SRS\_CryptoStack\_00105

SRS\_CryptoStack\_00097

SRS\_CryptoStack\_00089

SRS\_CryptoStack\_00092

SRS\_CryptoStack\_00092

SRS\_CryptoStack\_00104

35 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

<span id="page-34-0"></span>**6 Requirements Tracing**

RS\_BRF\_00129 AUTOSAR shall support

RS\_BRF\_01000 AUTOSAR architecture

layer

RS\_BRF\_01008 AUTOSAR shall organize

RS\_BRF\_01016 AUTOSAR shall provide

RS\_BRF\_01056 AUTOSAR BSW

RS\_BRF\_01064 AUTOSAR BSW shall

modules

RS\_BRF\_01136 AUTOSAR shall support

RS\_BRF\_01280 AUTOSAR RTE shall

RS\_BRF\_01408 AUTOSAR shall provide

RS\_BRF\_01456 AUTOSAR services shall

RS\_BRF\_01946 AUTOSAR

software layers

provide callback functions in order to access upper layer

and protection

in a hardware independent and a hardware dependent

data corruption detection

shall organize the BSW

the hardware dependent layer in a microcontroller independent and a microcontroller dependent layer

a modular design inside

modules shall provide standardized interfaces

variants of configured BSW data resolved after

system start-up

offer the external interfaces between Software Components and between Software Components and BSW

a service layer that is accessible from each basic software layer

provide system wide cryptographic functionality

microcontroller

abstraction shall provide

**Requirement Description Satisfied by**

SRS\_CryptoStack\_00007, SRS\_CryptoStack\_00008, SRS\_CryptoStack\_00010, SRS\_CryptoStack\_00011, SRS\_CryptoStack\_00019, SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021, SRS\_CryptoStack\_00022, SRS\_CryptoStack\_00023, SRS\_CryptoStack\_00024, SRS\_CryptoStack\_00026, SRS\_CryptoStack\_00027, SRS\_CryptoStack\_00028, SRS\_CryptoStack\_00029, SRS\_CryptoStack\_00061, SRS\_CryptoStack\_00076, SRS\_CryptoStack\_00103, SRS\_CryptoStack\_00105

SRS\_CryptoStack\_00003, SRS\_CryptoStack\_00006, SRS\_CryptoStack\_00015, SRS\_CryptoStack\_00104

SRS\_CryptoStack\_00086, SRS\_CryptoStack\_00087, SRS\_CryptoStack\_00095, SRS\_CryptoStack\_00096,

SRS\_CryptoStack\_00034, SRS\_CryptoStack\_00095,

SRS\_CryptoStack\_00086, SRS\_CryptoStack\_00087,

SRS\_CryptoStack\_00009

SRS\_CryptoStack\_00097

SRS\_CryptoStack\_00097

SRS\_CryptoStack\_00095

36 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

access to cryptographic

uniform access to cryptographic solutions implemented either by software or hardware

allow integration of cryptographic primitives into the cryptographic service manager

concurrent access to cryptographic services

shall provide a central classification and handling of abnormal operative conditions

development with runtime assertion checks

tracing of application software behavior

hardware RS\_BRF\_02031 AUTOSAR shall provide

RS\_BRF\_02032 AUTOSAR security shall

RS\_BRF\_02033 AUTOSAR shall provide

RS\_BRF\_02168 AUTOSAR diagnostics

RS\_BRF\_02232 AUTOSAR shall support

RS\_BRF\_02272 AUTOSAR shall offer

37 of 37 Document ID 426: AUTOSAR\_CP\_SRS\_CryptoStack

<span id="page-36-0"></span>**7 References**

<span id="page-36-1"></span>**7.1 Deliverables of AUTOSAR**

**[2]** Layered Software Architecture

**[3]** Software Standardization Template

**[4]** Specification of System Template

<span id="page-36-2"></span>**[5]** Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

**7.2 Related standards and norms**

**[1]** General Requirements on Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_FO\_TPS\_StandardizationTemplate.pdf

AUTOSAR\_CP\_TPS\_SystemTemplate.pdf

AUTOSAR\_CP\_SRS\_BSWGeneral.pdf