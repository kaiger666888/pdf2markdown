**Document Title** Specification of Crypto Interface

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 883

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

1 of 50

for Adaptive Platform

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 50

writing from the publisher.

[1 Introduction and functional overview](#page-3-0) 4

[2 Acronyms and Abbreviations](#page-4-0) 5

[3 Related documentation](#page-5-0) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Dependencies to other functional clusters](#page-7-0) 8

[6 Requirements Tracing](#page-8-0) 9

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-16-0) 17

[8.1 C++ language binding](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.1.1 API Header files](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.1.1.1 CryptoNeed header files](#page-17-0) . . . . . . . . . . . . . . . . 18 [8.1.1.2 Common header files](#page-17-1) . . . . . . . . . . . . . . . . . 18 [8.1.2 API Reference](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.2.1 Common API](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.2.2 CryptoNeed API](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31

[8.2 Client Server Interfaces](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[A Mentioned Class Tables](#page-44-0) 45

[B Span](#page-46-0) 47

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[7.1 Architectural concepts](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 Integration of Adaptive Application and Crypto Stack](#page-13-0) . . . . . . . . . . 14 [7.2.1 Process isolation](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.2 Hardware isolation](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3 Supported algorithms](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Applicability to car domains](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7

[3.1 Input documents](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2 Related standards and norms](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . 6 [3.3 Related specification](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 50

<span id="page-3-0"></span>**1 Introduction and functional overview**

ment of the AUTOSAR Adaptive Platform.

4 of 50

This specification describes the functionality, API and the configuration for the AUTOSAR Adaptive Crypto Stack as part of the functional cluster Security Manage-

The Crypto Stack offers applications a standardized interface to cryptographic operations. The Crypto Stack realizes the APIs and manages actual implementations of operations, as well as management functionality handling configuration and brokering.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-4-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

5 of 50

module that are not included in the AUTOSAR glossary [\[1\]](#page-5-4).

HSM Hardware Security Module TPM Trusted Platform Module IPC Inter-Process Communication

The glossary below includes acronyms and abbreviations relevant to the Crypto Stack

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-5-0"></span>**3 Related documentation**

<span id="page-5-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

<span id="page-5-6"></span>[3] Specification of Manifest

<span id="page-5-3"></span>**3.3 Related specification**

AUTOSAR\_RS\_SecurityManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-5-2"></span>**3.2 Related standards and norms**

<span id="page-5-5"></span>[2] Requirements on Security Management for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-5-4"></span>[1] Glossary

See chapter [3.1.](#page-5-1)

See chapter [3.1.](#page-5-1)

6 of 50

<span id="page-6-0"></span>**4 Constraints and assumptions**

The current version of this document is missing some functionality that was available

The following functionality is required but not worked out currently:

There is currently no API available to access secure counter primitives that an

Currently there is only a synchronous API specification and asynchronous behav-

An asynchronous interface requires a specification for managing memory and access to memory (e.g. shared state for std::shared\_ptr or std::future).

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-6-1"></span>**4.1 Limitations**

• **Secure Counter**

in the AUTOSAR Classic Platform:

• **Asynchronous interface**

• **Memory management**

No restrictions to applicability.

7 of 50

implementation may provide.

ior must be implemented by the client.

<span id="page-6-2"></span>**4.2 Applicability to car domains**

Currently this has to be addressed by the client.

<span id="page-7-0"></span>**5 Dependencies to other functional clusters**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

There are currently no dependencies to other functional clusters.

8 of 50

[\[SWS\\_CRYPTO\\_01234\]](#page-25-1) [\[SWS\\_CRYPTO\\_01235\]](#page-25-2) [\[SWS\\_CRYPTO\\_01236\]](#page-25-3) [\[SWS\\_CRYPTO\\_01237\]](#page-25-4) [\[SWS\\_CRYPTO\\_01238\]](#page-25-5) [\[SWS\\_CRYPTO\\_01239\]](#page-26-0) [\[SWS\\_CRYPTO\\_01240\]](#page-26-1) [\[SWS\\_CRYPTO\\_01241\]](#page-27-0) [\[SWS\\_CRYPTO\\_01242\]](#page-27-1) [\[SWS\\_CRYPTO\\_01243\]](#page-28-0)

[\[SWS\\_CRYPTO\\_01234\]](#page-25-1) [\[SWS\\_CRYPTO\\_01235\]](#page-25-2) [\[SWS\\_CRYPTO\\_01236\]](#page-25-3) [\[SWS\\_CRYPTO\\_01237\]](#page-25-4) [\[SWS\\_CRYPTO\\_01238\]](#page-25-5) [\[SWS\\_CRYPTO\\_01239\]](#page-26-0) [\[SWS\\_CRYPTO\\_01240\]](#page-26-1) [\[SWS\\_CRYPTO\\_01241\]](#page-27-0) [\[SWS\\_CRYPTO\\_01242\]](#page-27-1) [\[SWS\\_CRYPTO\\_01243\]](#page-28-0)

[\[SWS\\_CRYPTO\\_01242\]](#page-27-1) [\[SWS\\_CRYPTO\\_01244\]](#page-28-1)

[\[SWS\\_CRYPTO\\_01238\]](#page-25-5) [\[SWS\\_CRYPTO\\_01239\]](#page-26-0) [\[SWS\\_CRYPTO\\_01241\]](#page-27-0) [\[SWS\\_CRYPTO\\_01242\]](#page-27-1) [\[SWS\\_CRYPTO\\_01245\]](#page-28-2) [\[SWS\\_CRYPTO\\_01246\]](#page-28-3)

[\[SWS\\_CRYPTO\\_01248\]](#page-29-0) [\[SWS\\_CRYPTO\\_01249\]](#page-29-1)

[\[SWS\\_CRYPTO\\_01250\]](#page-29-2) [\[SWS\\_CRYPTO\\_01251\]](#page-29-3) [\[SWS\\_CRYPTO\\_01252\]](#page-29-4)

[\[SWS\\_CRYPTO\\_01242\]](#page-27-1) [\[SWS\\_CRYPTO\\_01246\]](#page-28-3) [\[SWS\\_CRYPTO\\_01247\]](#page-28-4)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

The following tables reference the requirements specified in [\[2\]](#page-5-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-8-5"></span>**[RS\_CRYPTO\_02001]** No description [\[SWS\\_CRYPTO\\_01233\]](#page-25-0)

<span id="page-8-6"></span>**[RS\_CRYPTO\_02002]** No description [\[SWS\\_CRYPTO\\_01233\]](#page-25-0)

<span id="page-8-2"></span>**[RS\_CRYPTO\_02101]** No description [\[SWS\\_CRYPTO\\_01109\]](#page-18-0)

<span id="page-8-7"></span>**[RS\_CRYPTO\_02102]** No description [\[SWS\\_CRYPTO\\_01235\]](#page-25-2)

<span id="page-8-3"></span>**[RS\_CRYPTO\_02103]** No description [\[SWS\\_CRYPTO\\_01110\]](#page-18-1)

<span id="page-8-4"></span>**[RS\_CRYPTO\_02104]** No description [\[SWS\\_CRYPTO\\_01111\]](#page-18-2)

<span id="page-8-1"></span>**[RS\_CRYPTO\_02105]** No description [\[SWS\\_CRYPTO\\_01109\]](#page-18-0)

— AUTOSAR CONFIDENTIAL —

9 of 50

**Requirement Description Satisfied by**

<span id="page-8-0"></span>**6 Requirements Tracing**

[\[SWS\\_CRYPTO\\_01104\]](#page-17-3) [\[SWS\\_CRYPTO\\_01203\]](#page-19-2) [\[SWS\\_CRYPTO\\_01204\]](#page-20-0) [\[SWS\\_CRYPTO\\_01205\]](#page-20-1) [\[SWS\\_CRYPTO\\_01206\]](#page-20-2) [\[SWS\\_CRYPTO\\_01207\]](#page-20-3)

[\[SWS\\_CRYPTO\\_01104\]](#page-17-3) [\[SWS\\_CRYPTO\\_01203\]](#page-19-2) [\[SWS\\_CRYPTO\\_01204\]](#page-20-0) [\[SWS\\_CRYPTO\\_01205\]](#page-20-1) [\[SWS\\_CRYPTO\\_01206\]](#page-20-2) [\[SWS\\_CRYPTO\\_01207\]](#page-20-3)

[\[SWS\\_CRYPTO\\_01105\]](#page-17-4) [\[SWS\\_CRYPTO\\_01106\]](#page-18-3) [\[SWS\\_CRYPTO\\_01217\]](#page-22-0) [\[SWS\\_CRYPTO\\_01218\]](#page-23-0) [\[SWS\\_CRYPTO\\_01219\]](#page-23-1) [\[SWS\\_CRYPTO\\_01220\]](#page-23-2) [\[SWS\\_CRYPTO\\_01221\]](#page-23-3) [\[SWS\\_CRYPTO\\_01222\]](#page-22-1) [\[SWS\\_CRYPTO\\_01223\]](#page-23-4) [\[SWS\\_CRYPTO\\_01225\]](#page-23-5) [\[SWS\\_CRYPTO\\_01226\]](#page-24-0) [\[SWS\\_CRYPTO\\_01227\]](#page-24-1) [\[SWS\\_CRYPTO\\_01228\]](#page-24-2)

[\[SWS\\_CRYPTO\\_01105\]](#page-17-4) [\[SWS\\_CRYPTO\\_01106\]](#page-18-3) [\[SWS\\_CRYPTO\\_01217\]](#page-22-0) [\[SWS\\_CRYPTO\\_01218\]](#page-23-0) [\[SWS\\_CRYPTO\\_01219\]](#page-23-1) [\[SWS\\_CRYPTO\\_01220\]](#page-23-2) [\[SWS\\_CRYPTO\\_01221\]](#page-23-3) [\[SWS\\_CRYPTO\\_01222\]](#page-22-1) [\[SWS\\_CRYPTO\\_01223\]](#page-23-4) [\[SWS\\_CRYPTO\\_01225\]](#page-23-5) [\[SWS\\_CRYPTO\\_01226\]](#page-24-0) [\[SWS\\_CRYPTO\\_01227\]](#page-24-1) [\[SWS\\_CRYPTO\\_01228\]](#page-24-2)

[\[SWS\\_CRYPTO\\_01211\]](#page-21-0) [\[SWS\\_CRYPTO\\_01212\]](#page-21-1) [\[SWS\\_CRYPTO\\_01213\]](#page-21-2) [\[SWS\\_CRYPTO\\_01214\]](#page-22-2) [\[SWS\\_CRYPTO\\_01215\]](#page-22-3) [\[SWS\\_CRYPTO\\_01216\]](#page-22-4)

[\[SWS\\_CRYPTO\\_01229\]](#page-24-3) [\[SWS\\_CRYPTO\\_01230\]](#page-24-4) [\[SWS\\_CRYPTO\\_01231\]](#page-25-6)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

<span id="page-9-0"></span>**[RS\_CRYPTO\_02201]** No description [\[SWS\\_CRYPTO\\_01103\]](#page-17-2)

<span id="page-9-1"></span>**[RS\_CRYPTO\_02202]** No description [\[SWS\\_CRYPTO\\_01103\]](#page-17-2)

<span id="page-9-2"></span>**[RS\_CRYPTO\_02203]** No description [\[SWS\\_CRYPTO\\_01104\]](#page-17-3)

<span id="page-9-3"></span>**[RS\_CRYPTO\_02204]** No description [\[SWS\\_CRYPTO\\_01104\]](#page-17-3)

<span id="page-9-4"></span>**[RS\_CRYPTO\_02205]** No description [\[SWS\\_CRYPTO\\_01107\]](#page-18-4)

<span id="page-9-5"></span>**[RS\_CRYPTO\_02206]** No description [\[SWS\\_CRYPTO\\_01108\]](#page-18-5)

— AUTOSAR CONFIDENTIAL —

10 of 50

[\[SWS\\_CRYPTO\\_01104\]](#page-17-3) [\[SWS\\_CRYPTO\\_01203\]](#page-19-2) [\[SWS\\_CRYPTO\\_01204\]](#page-20-0) [\[SWS\\_CRYPTO\\_01205\]](#page-20-1) [\[SWS\\_CRYPTO\\_01206\]](#page-20-2) [\[SWS\\_CRYPTO\\_01207\]](#page-20-3)

[\[SWS\\_CRYPTO\\_00002\]](#page-16-4) [\[SWS\\_CRYPTO\\_01001\]](#page-17-5) [\[SWS\\_CRYPTO\\_01101\]](#page-17-6) [\[SWS\\_CRYPTO\\_01102\]](#page-17-7) [\[SWS\\_CRYPTO\\_01103\]](#page-17-2) [\[SWS\\_CRYPTO\\_01104\]](#page-17-3) [\[SWS\\_CRYPTO\\_01105\]](#page-17-4) [\[SWS\\_CRYPTO\\_01106\]](#page-18-3) [\[SWS\\_CRYPTO\\_01107\]](#page-18-4) [\[SWS\\_CRYPTO\\_01108\]](#page-18-5) [\[SWS\\_CRYPTO\\_01109\]](#page-18-0) [\[SWS\\_CRYPTO\\_01110\]](#page-18-1) [\[SWS\\_CRYPTO\\_01111\]](#page-18-2) [\[SWS\\_CRYPTO\\_01112\]](#page-18-6) [\[SWS\\_CRYPTO\\_01114\]](#page-18-7) [\[SWS\\_CRYPTO\\_01201\]](#page-19-3) [\[SWS\\_CRYPTO\\_01202\]](#page-19-4) [\[SWS\\_CRYPTO\\_01301\]](#page-30-1) [\[SWS\\_CRYPTO\\_01302\]](#page-30-2)

[\[SWS\\_CRYPTO\\_01205\]](#page-20-1) [\[SWS\\_CRYPTO\\_01206\]](#page-20-2) [\[SWS\\_CRYPTO\\_01213\]](#page-21-2) [\[SWS\\_CRYPTO\\_01214\]](#page-22-2) [\[SWS\\_CRYPTO\\_01215\]](#page-22-3) [\[SWS\\_CRYPTO\\_01218\]](#page-23-0) [\[SWS\\_CRYPTO\\_01219\]](#page-23-1) [\[SWS\\_CRYPTO\\_01220\]](#page-23-2) [\[SWS\\_CRYPTO\\_01225\]](#page-23-5) [\[SWS\\_CRYPTO\\_01226\]](#page-24-0) [\[SWS\\_CRYPTO\\_01227\]](#page-24-1)

[\[SWS\\_CRYPTO\\_01209\]](#page-20-5) [\[SWS\\_CRYPTO\\_01210\]](#page-21-3) [\[SWS\\_CRYPTO\\_01303\]](#page-31-1) [\[SWS\\_CRYPTO\\_01304\]](#page-32-0) [\[SWS\\_CRYPTO\\_01305\]](#page-34-0) [\[SWS\\_CRYPTO\\_01306\]](#page-36-0) [\[SWS\\_CRYPTO\\_01307\]](#page-36-1) [\[SWS\\_CRYPTO\\_01308\]](#page-37-0) [\[SWS\\_CRYPTO\\_01309\]](#page-38-0) [\[SWS\\_CRYPTO\\_01310\]](#page-39-0) [\[SWS\\_CRYPTO\\_01311\]](#page-41-0)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

<span id="page-10-1"></span>**[RS\_CRYPTO\_02207]** No description [\[SWS\\_CRYPTO\\_01103\]](#page-17-2)

<span id="page-10-0"></span>**[RS\_CRYPTO\_02301]** No description [\[SWS\\_CRYPTO\\_00001\]](#page-16-3)

<span id="page-10-2"></span>**[RS\_CRYPTO\_02302]** No description [\[SWS\\_CRYPTO\\_01204\]](#page-20-0)

<span id="page-10-3"></span>**[RS\_CRYPTO\_02401]** No description [\[SWS\\_CRYPTO\\_01208\]](#page-20-4)

<span id="page-10-5"></span><span id="page-10-4"></span>**[RS\_CRYPTO\_02402]** No description [\[SWS\\_CRYPTO\\_01232\]](#page-21-4) **[RS\_CRYPTO\_02403]** No description [\[SWS\\_CRYPTO\\_01243\]](#page-28-0)

— AUTOSAR CONFIDENTIAL —

11 of 50

[\[SWS\\_CRYPTO\\_01240\]](#page-26-1) [\[SWS\\_CRYPTO\\_01245\]](#page-28-2) [\[SWS\\_CRYPTO\\_01246\]](#page-28-3)

**Requirement Description Satisfied by**

12 of 50

<span id="page-11-0"></span>**[RS\_CRYPTO\_02404]** No description [\[SWS\\_CRYPTO\\_01236\]](#page-25-3)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

The AUTOSAR Adaptive architecture organizes the software of the AUTOSAR Adaptive foundation as functional clusters. These clusters offer common functionality as services to the applications. The Security Management (SEC) for AUTOSAR Adaptive is such a functional cluster and is part of "AUTOSAR Runtime for Adaptive Applications" - ARA. The functional cluster consists of multiple modules. The Crypto Stack is a module of this functional cluster that offers interfaces to Adaptive applications. It is

The Crypto Stack provides the infrastructure to access multiple implementations of

This specification includes the syntax of the API, the relationship of the API to the model and describes semantics. The specification does not pose constraints on the

The Crypto Stack of AUTOSAR Adaptive can be logically divided into the following

There are several types of interfaces available in the context of the Crypto Stack:

Part of the AUTOSAR Adaptive API and specified in this document. This is the

Used for interaction between functional clusters. This may be a custom API but it

Used for interaction within the module. These interfaces are not described in the

• Support the independence of application software components from a specific

• Make the API as lean as possible, no specific use cases are supported which

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

responsible for the construction and supervision of cryptographic primitives.

cryptographic algorithms through a standardized interface.

internal architecture and implementation of the Crypto Stack.

<span id="page-12-0"></span>**7 Functional specification**

<span id="page-12-1"></span>**7.1 Architectural concepts**

• Crypto Stack management software

standardized ara::sec::crypto API.

can also re-use the Public Interface.

could also be layered on top of the API

specification and are implementation-specific.

For the design of the ARA API the following constraints apply:

• Language binding

• **Public Interface**

• **Protected Interface**

• **Private Interface**

platform implementation

• Drivers

parts:

13 of 50

• Offer a "comfort layer" to enable the use of C++11/14 features

Therefore the API of the Crypto Stack follows a specific set of design decisions:

<span id="page-13-0"></span>**7.2 Integration of Adaptive Application and Crypto Stack**

• It uses a pure virtual API to access different algorithms through a unified interface

• Its API has zero-copy capabilities delegating memory management to the caller

• A "comfort layer" provides functionality like asynchronous operation and memory

The Adaptive Application should not have direct access to keys wihtin its own process. Therefore the Crypto Stack has to support features for isolating Adaptive Applications from the Crypto Stack implementation. The following separation mechanisms are en-

The integrator of this specification may choose to isolate the cryptographic algorithm implementation from the Adaptive Applications by means of separating them into two different processes. The Crypto Stack implementation shall provide [ClientServerInterface](#page-44-1)s according to the modeled [CryptoJob](#page-44-2)s. The connection between the two pieces of software is implicitly made by the mapping of [CryptoNeed](#page-45-0) onto [CryptoJob](#page-44-2). The communication interface is described by the [ClientServer-](#page-44-1)[Interface](#page-44-1). The interface visible to the Adaptive Application developer is specified in section [8.1.2.1.](#page-19-1) The actual IPC protocol is specific per platform implementation.

The integrator of this specification may choose to isolate the cryptographic algorithm implementation from the Adaptive Applications by means of separating them using a hardware mechanism (e.g. HSM, TPM). The Crypto Stack implementation shall provide [CryptoJob](#page-44-2)s that are implemented in the selected hardware. The connection between the software and hardware is made by the mapping of [CryptoNeed](#page-45-0) onto [CryptoJob](#page-44-2)s that can be identifier in the hardware or its driver. The interface visible

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• Support the integration into safety relevant systems

management

1. Process isolation

2. Hardware isolation

<span id="page-13-1"></span>**7.2.1 Process isolation**

<span id="page-13-2"></span>**7.2.2 Hardware isolation**

14 of 50

The two mechanisms will be outlined briefly below.

visioned:

to the Adaptive Application developer is specified in section [8.1.2.1.](#page-19-1) The actual

At least the following cryptographic algorithms or primitives should be supported by the

implementation of the driver is specific per platform implementation.

**–** Deterministic Random Number Generator (DRNG)

• Asymmetric Encryption/Decryption and Signature Handling

∗ Key Length: 2048, 3072 and 4096 bits

**–** NIST curves P256, P384 and P521 / ECDSA

∗ Length: 256, 384 and 512 bits

∗ Length: 256, 384 and 512 bits

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**–** True Random Number Generator (TRNG)

∗ Key Length: 128 and 256 bits

∗ Modes: CBC, GCM, CCM

∗ Padding: PKCS#1 v2.2

**–** Curve25519/Ed25519

<span id="page-14-0"></span>**7.3 Supported algorithms**

• Random Number Generation

• Symmetric Encryption

**–** AES

**–** RSA

**–** SHA-2

**–** SHA-3

**–** CMAC

**–** GMAC

**–** HMAC

**–** Diffie-Hellman

• Key Exchange

• Hash

• MAC

15 of 50

Crypto Stack:

The Crypto Stack may support handling the following cryptographic objects:

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**–** ECDH

16 of 50

• Certificate Management

**–** Creation of CSRs

**–** Handling of X.509 Certificates

**–** Im/Export in DER format

The API supports a streaming interface and a single call interface. Selected interfaces

The Start method resets the internal states of the algorithm to begin processing chunks of data. The Update method updates the internal state of the algorithm by processing the given chunk of data and, if feasible, returning a transformed data chunk. The Finish method concludes the operation cycle of the algorithm by returning the

The Process method can be used if all data is available at once and shall be processed in a single call. The Process method may internally call Start, Update and

This chapter describes the header files of the ara::sec::crypto API. The input for the header files are AUTOSAR Adaptive meta model classes within the [CryptoNeed](#page-45-0) de-

**[SWS\_CRYPTO\_00001] No memory allocation in header files** d The header files

<span id="page-16-4"></span>**[SWS\_CRYPTO\_00002] Folder structure** d The *CryptoNeed header files* defined by [\[SWS\\_CRYPTO\\_01001\]](#page-17-5) and the *Common header file* defined by [\[SWS\\_CRYPTO\\_01101\]](#page-17-6), [\[SWS\\_CRYPTO\\_01103\]](#page-17-2), [\[SWS\\_CRYPTO\\_01104\]](#page-17-3), [\[SWS\\_CRYPTO\\_01105\]](#page-17-4), [\[SWS\\_CRYPTO\\_01106\]](#page-18-3), [\[SWS\\_CRYPTO\\_01107\]](#page-18-4), [\[SWS\\_CRYPTO\\_01108\]](#page-18-5), [\[SWS\\_CRYPTO\\_01109\]](#page-18-0), [\[SWS\\_CRYPTO\\_01110\]](#page-18-1), [\[SWS\\_CRYPTO\\_01111\]](#page-18-2), [\[SWS\\_CRYPTO\\_01112\]](#page-18-6) and [\[SWS\\_CRYPTO\\_01113\]](#page-18-8)

<folder> is the start folder for the ara::sec::crypto header files specific for a project

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

shall not contain code that creates objects on the heap. c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

scription, as defined in the AUTOSAR Manifest Specification [\[3\]](#page-5-6).

<span id="page-16-3"></span>The following requirements are applicable for all header files.

<span id="page-16-0"></span>**8 API specification**

• Start

• Update

• Finish

• Process

final transformation.

<span id="page-16-1"></span>**8.1 C++ language binding**

shall be located within the folder:

or platform vendor. c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

<folder>/

where:

17 of 50

<span id="page-16-2"></span>**8.1.1 API Header files**

Finish.

therefore provide the following methods:

The *CryptoNeed header files* are the central definitions of the ara::sec::crypto API that

**[SWS\_CRYPTO\_01001] CryptoNeed header files existence** d The Crypto Stack shall provide one *CryptoNeed header file* for each [CryptoNeed](#page-45-0) defined in the modeling and mapped onto the Adaptive Application's [PortPrototype](#page-45-1)'s. The file name for the *CryptoNeed header file* shall be <name>\_cryptoneed.h, where <name> is the [CryptoNeed](#page-45-0).[shortName](#page-46-1) converted to lower-case letters. c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

The *Common header files* are central definitions of the ara::sec API that are required

<span id="page-17-6"></span>**[SWS\_CRYPTO\_01101] Existence of Span header file** d The Crypto Stack shall provide the *Common header file* span.h. The file shall be located in the start folder for the ara::sec header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

The Span defines a container class that has non-owning properties while still offering the benefits of iterators and size information. The API is shown in the appendix' section

**[SWS\_CRYPTO\_01102] An ara::sec::Span header file shall be provided by the implementation** d The Crypto Stack shall provide a ara::sec::Span implementation in the *Common header file* defined in [\[SWS\\_CRYPTO\\_01101\]](#page-17-6). c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

The Crypto Stack supports standardized access to selected primitives. The standardized access is ensured by the definition of pure virtual C++ interfaces as part of the

**[SWS\_CRYPTO\_01103] A cipher interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* cipher.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-10-0) [RS\\_CRYPTO\\_02201,](#page-9-0)*

**[SWS\_CRYPTO\_01104] A cipher parameters interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* cipher\_parameters.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-10-0) [RS\\_CRYPTO\\_02201,](#page-9-0) [RS\\_CRYPTO\\_02202,](#page-9-1)*

**[SWS\_CRYPTO\_01105] A signer interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* signer.h. The file shall be located in the start folder for the ara::sec::crypto header files spe-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-17-2"></span>*Common header files*. The API for these interfaces is shown in section [8.1.2.](#page-19-0)

<span id="page-17-4"></span>*[RS\\_CRYPTO\\_02207,](#page-10-1) [RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204\)](#page-9-3)*

<span id="page-17-0"></span>**8.1.1.1 CryptoNeed header files**

<span id="page-17-1"></span>**8.1.1.2 Common header files**

<span id="page-17-7"></span>[B.](#page-46-0)

18 of 50

to describe the API of the Crypto Stack.

<span id="page-17-3"></span>*[RS\\_CRYPTO\\_02202,](#page-9-1) [RS\\_CRYPTO\\_02207\)](#page-10-1)*

<span id="page-17-5"></span>are required to perform cryptographic operations.

cific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-10-0) [RS\\_CRYPTO\\_02203,](#page-9-2)*

**[SWS\_CRYPTO\_01106] A verifier interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* verifier.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-10-0) [RS\\_CRYPTO\\_02203,](#page-9-2)*

**[SWS\_CRYPTO\_01107] A hash interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* hash.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a

**[SWS\_CRYPTO\_01108] A random number generation interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* random.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a project or platform vendor. c

**[SWS\_CRYPTO\_01109] A key management interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* key\_management.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a project or platform vendor. c

**[SWS\_CRYPTO\_01110] A key derivation interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* key\_derivation.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a project or platform vendor. c

**[SWS\_CRYPTO\_01111] A key exchange interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* key\_exchange.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-10-0)*

**[SWS\_CRYPTO\_01112] A key interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* key.h. The file shall be located in the start folder for the ara::sec::crypto header files specific for a

<span id="page-18-8"></span>**[SWS\_CRYPTO\_01113] A keyed primitive interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* keyed\_primitive.h. The file shall be located in the start folder for the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-18-7"></span>ara::sec::crypto header files specific for a project or platform vendor. c*()*

<span id="page-18-5"></span>project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-10-0) [RS\\_CRYPTO\\_02205\)](#page-9-4)*

<span id="page-18-1"></span>*[\(RS\\_CRYPTO\\_02301,](#page-10-0) [RS\\_CRYPTO\\_02105,](#page-8-1) [RS\\_CRYPTO\\_02101\)](#page-8-2)*

<span id="page-18-0"></span>*[\(RS\\_CRYPTO\\_02301,](#page-10-0) [RS\\_CRYPTO\\_02206\)](#page-9-5)*

<span id="page-18-2"></span>*[\(RS\\_CRYPTO\\_02301,](#page-10-0) [RS\\_CRYPTO\\_02103\)](#page-8-3)*

project or platform vendor. c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

<span id="page-18-6"></span>*[RS\\_CRYPTO\\_02104\)](#page-8-4)*

19 of 50

<span id="page-18-3"></span>*[RS\\_CRYPTO\\_02204\)](#page-9-3)*

<span id="page-18-4"></span>*[RS\\_CRYPTO\\_02204\)](#page-9-3)*

**[SWS\_CRYPTO\_01114] Every header file shall include the ara::sec::Span header file** d The *Common header files* shall include the *Common header file* defined in

The *Common header files* have a static interface that is described in the *Common API*.

<span id="page-19-3"></span>**[SWS\_CRYPTO\_01201] Keyed primitive interface** d The Crypto Stack shall provide a pure virtual interface for KeyedPrimitive located in the header file defined in

<span id="page-19-4"></span>**[SWS\_CRYPTO\_01202] GetKey method** d The Crypto Stack shall provide a method to retrieve a representation of a key associated with a primitive for the KeyedPrimi-

The returned Key should not contain raw key data but should be a proxy to query

<span id="page-19-2"></span>**[SWS\_CRYPTO\_01203] Cipher interface** d The Crypto Stack shall provide an interface for Cipher derived from KeyedPrimitive located in the header file defined in

The Cipher interface is employed for encrypting and decrypting data. The transformation may be done by a symmetric or asymmetric algorithm. The Cipher interface

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[\[SWS\\_CRYPTO\\_01113\]](#page-18-8) in the namespace ara::sec::crypto.

<sup>1</sup> virtual Key **const**& GetKey() **const** = 0;

<sup>1</sup> class Cipher : public KeyedPrimitive

information about the key or to use it in another primitive.

[\[SWS\\_CRYPTO\\_01103\]](#page-17-2) in the namespace ara::sec::crypto.

c*[\(RS\\_CRYPTO\\_02201,](#page-9-0) [RS\\_CRYPTO\\_02202,](#page-9-1) [RS\\_CRYPTO\\_02207\)](#page-10-1)*

[\[SWS\\_CRYPTO\\_01101\]](#page-17-6):

c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

<span id="page-19-0"></span>**8.1.2 API Reference**

<span id="page-19-1"></span>**8.1.2.1 Common API**

<sup>1</sup> **#include** "ara/sec/span.h"

**8.1.2.1.1 KeyedPrimitive interface**

<sup>1</sup> class KeyedPrimitive

c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

**8.1.2.1.2 Cipher interface**

tive interface.

20 of 50

supports a single call interface via the Process method or a streaming interface via

**[SWS\_CRYPTO\_01204] Start method** d The Crypto Stack shall provide a method to start an operation cycle of the cipher. The start methods accepts an optional argument

c*[\(RS\\_CRYPTO\\_02201,](#page-9-0) [RS\\_CRYPTO\\_02202,](#page-9-1) [RS\\_CRYPTO\\_02207,](#page-10-1) [RS\\_CRYPTO\\_02302\)](#page-10-2)* **[SWS\_CRYPTO\_01205] Update method** d The Crypto Stack shall provide a method to update an operation cycle of the cipher. The method allows transforming an arbitrary chunk of data by supplying the untransformed data in the input variable and the transformed data will be supplied in the output variable.

<sup>1</sup> virtual **void** Update(ara::sec::Span<**const** uint8\_t> input, ara::sec::Span

c*[\(RS\\_CRYPTO\\_02201,](#page-9-0) [RS\\_CRYPTO\\_02202,](#page-9-1) [RS\\_CRYPTO\\_02207,](#page-10-1)*

**[SWS\_CRYPTO\_01206] Finish method** d The Crypto Stack shall provide a method to finish an operation cycle of the cipher. The method closes the operation of the cipher

c*[\(RS\\_CRYPTO\\_02201,](#page-9-0) [RS\\_CRYPTO\\_02202,](#page-9-1) [RS\\_CRYPTO\\_02207,](#page-10-1)*

**[SWS\_CRYPTO\_01207] Process method** d The Crypto Stack shall provide a method to perform an operation cycle of the cipher in a single call. The Process method uses the same parameters with identical semantics as described for the streaming interface in [\[SWS\\_CRYPTO\\_01204\]](#page-20-0), [\[SWS\\_CRYPTO\\_01205\]](#page-20-1) and [\[SWS\\_CRYPTO\\_01206\]](#page-20-2).

<sup>1</sup> virtual **void** Process(CipherParameters\* parameters, ara::sec::Span<**const**

<span id="page-20-4"></span>**[SWS\_CRYPTO\_01208] CipherParameters interface** d The Crypto Stack shall provide an interface for CipherParameters located in the header file defined in

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

uint8\_t> input, ara::sec::Span<uint8\_t> output) = 0;

c*[\(RS\\_CRYPTO\\_02201,](#page-9-0) [RS\\_CRYPTO\\_02202,](#page-9-1) [RS\\_CRYPTO\\_02207\)](#page-10-1)*

[\[SWS\\_CRYPTO\\_01104\]](#page-17-3) in the namespace ara::sec::crypto.

and may return final bytes from the cipher operation in the variable output.

<sup>1</sup> virtual **void** Finish(ara::sec::Span<uint8\_t> output) = 0;

of the type CipherParameters to initialize the cipher if required. <sup>1</sup> virtual **void** Start(CipherParameters\* parameters) = 0;

<span id="page-20-0"></span>the Start, Update and Finish methods.

<span id="page-20-1"></span><uint8\_t> output) = 0;

**8.1.2.1.3 CipherParameters interface**

<sup>1</sup> class CipherParameters

<span id="page-20-5"></span>c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

21 of 50

<span id="page-20-2"></span>*[RS\\_CRYPTO\\_02302\)](#page-10-2)*

<span id="page-20-3"></span>*[RS\\_CRYPTO\\_02302\)](#page-10-2)*

**[SWS\_CRYPTO\_01209] GetFlags method** d The Crypto Stack shall provide a method to query the flags for optimizing the algorithms operation. The returned value may be

<span id="page-21-3"></span>**[SWS\_CRYPTO\_01210] GetNonceIV method** d The Crypto Stack shall provide a

<span id="page-21-4"></span>**[SWS\_CRYPTO\_01232] AlgorithmFlags enumeration** d The Crypto Stack shall pro-

The AlgorithmFlags values' semantics are described in table [8.1.](#page-21-5) c

**Table 8.1: AlgorithmFlags**

<span id="page-21-0"></span>**[SWS\_CRYPTO\_01211] Hash interface** d The Crypto Stack shall provide an interface for Hash located in the header file defined in [\[SWS\\_CRYPTO\\_01107\]](#page-18-4) in the name-

**[SWS\_CRYPTO\_01212] GetDigestSize method** d The Crypto Stack shall provide a method to query the size of the produced digest. The size shall be returned in bytes.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Background Optimize for processing in the background.

method to retrieve a nonce or initialization vector for an algorithm to use.

<sup>1</sup> virtual ara::sec::Span<uint8\_t> **const**& GetNonceIV() **const** = 0;

vide an enumeration of algorithm flags. The following flags shall be supported:

used by the implementation to select implementation strategies.

<sup>1</sup> virtual AlgorithmFlags GetFlags() **const** = 0;

**AlgorithmFlag Explanation**

None No optimization preferences.

Latency Optimize for latency.

<sup>1</sup> virtual AlgorithmFlags GetFlags() **const** = 0;

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

<sup>2</sup> {

<sup>6</sup> };

<sup>3</sup> None, <sup>4</sup> Latency, <sup>5</sup> Background

<span id="page-21-5"></span>*[\(RS\\_CRYPTO\\_02402\)](#page-10-4)*

**8.1.2.1.4 Hash interface**

space ara::sec::crypto.

<sup>1</sup> class Hash

<span id="page-21-1"></span>c*[\(RS\\_CRYPTO\\_02205\)](#page-9-4)*

<span id="page-21-2"></span>c*[\(RS\\_CRYPTO\\_02205\)](#page-9-4)*

22 of 50

<sup>1</sup> **enum** class AlgorithmFlags

**[SWS\_CRYPTO\_01213] Start method** d The Crypto Stack shall provide a method to

<span id="page-22-2"></span>**[SWS\_CRYPTO\_01214] Update method** d The Crypto Stack shall provide a method to update an operation cycle of the hash. The method allows transforming an arbitrary

**[SWS\_CRYPTO\_01215] Finish method** d The Crypto Stack shall provide a method to finish an operation cycle of the hash. The method closes the operation of the hash and

<span id="page-22-4"></span>**[SWS\_CRYPTO\_01216] Process method** d The Crypto Stack shall provide a method to perform an operation cycle of the hash in a single call. The Process method uses the same parameters with identical semantics as described for the streaming interface

<sup>1</sup> virtual **void** Process(ara::sec::Span<**const** uint8\_t> input, ara::sec::

<span id="page-22-0"></span>**[SWS\_CRYPTO\_01217] Signer interface** d The Crypto Stack shall provide an interface for Signer derived from KeyedPrimitive located in the header file defined in

The Signer interface is employed for signing data. The signature may be created using symmetric or asymmetric algorithms. The Signer interface supports a single call interface via the Process method or a streaming interface via the Start, Update

**[SWS\_CRYPTO\_01222] GetTagSize method** d The Crypto Stack shall provide a method to query the size of the produced signature. The size shall be reported in

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

chunk of data by supplying the untransformed data in the input variable.

<sup>1</sup> virtual **void** Finish(ara::sec::Span<uint8\_t> digest) = 0;

<sup>1</sup> virtual **void** Update(ara::sec::Span<**const** uint8\_t> input) = 0;

start an operation cycle of the hash. <sup>1</sup> virtual **void** Start() = 0;

c*[\(RS\\_CRYPTO\\_02205,](#page-9-4) [RS\\_CRYPTO\\_02302\)](#page-10-2)*

<span id="page-22-3"></span>c*[\(RS\\_CRYPTO\\_02205,](#page-9-4) [RS\\_CRYPTO\\_02302\)](#page-10-2)*

c*[\(RS\\_CRYPTO\\_02205,](#page-9-4) [RS\\_CRYPTO\\_02302\)](#page-10-2)*

Span<uint8\_t> digest) = 0;

<sup>1</sup> class Signer : public KeyedPrimitive

<sup>1</sup> virtual std::size\_t GetTagSize() **const** = 0;

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204\)](#page-9-3)*

c*[\(RS\\_CRYPTO\\_02205\)](#page-9-4)*

<span id="page-22-1"></span>and Finish methods.

bytes.

23 of 50

**8.1.2.1.5 Signer interface**

in [\[SWS\\_CRYPTO\\_01214\]](#page-22-2) and [\[SWS\\_CRYPTO\\_01215\]](#page-22-3).

[\[SWS\\_CRYPTO\\_01105\]](#page-17-4) in the namespace ara::sec::crypto.

return the digest in the variable digest.

<span id="page-23-0"></span>**[SWS\_CRYPTO\_01218] Start method** d The Crypto Stack shall provide a method to start an operation cycle of the signer. The start methods accepts an optional argument

<span id="page-23-1"></span>c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204,](#page-9-3) [RS\\_CRYPTO\\_02302\)](#page-10-2)* **[SWS\_CRYPTO\_01219] Update method** d The Crypto Stack shall provide a method to update an operation cycle of the signer. The method allows transforming an arbitrary chunk of data by supplying the untransformed data in the input variable.

<span id="page-23-2"></span>**[SWS\_CRYPTO\_01220] Finish method** d The Crypto Stack shall provide a method to finish an operation cycle of the signer. The method closes the operation of the signer

<span id="page-23-3"></span>**[SWS\_CRYPTO\_01221] Process method** d The Crypto Stack shall provide a method to perform an operation cycle of the cipher in a single call. The Process method uses the same parameters with identical semantics as described for the streaming interface in [\[SWS\\_CRYPTO\\_01218\]](#page-23-0), [\[SWS\\_CRYPTO\\_01219\]](#page-23-1) and [\[SWS\\_CRYPTO\\_01220\]](#page-23-2).

<sup>1</sup> virtual **void** Process(CipherParameters\* parameters, ara::sec::Span<**const**

<span id="page-23-4"></span>**[SWS\_CRYPTO\_01223] Verifier interface** d The Crypto Stack shall provide an interface for Verifier derived from KeyedPrimitive located in the header file defined

The Verifier interface is employed for verifying the authenticity data. The signature may be created using symmetric or asymmetric algorithms. The Verifier interface supports a single call interface via the Process method or a streaming interface via

**[SWS\_CRYPTO\_01225] Start method** d The Crypto Stack shall provide a method to start an operation cycle of the verifier. The start methods accepts an optional argument

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

uint8\_t> input, ara::sec::Span<uint8\_t> output) = 0;

<sup>1</sup> virtual **void** Update(ara::sec::Span<**const** uint8\_t> input) = 0;

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204,](#page-9-3) [RS\\_CRYPTO\\_02302\)](#page-10-2)*

<sup>1</sup> virtual **void** Finish(ara::sec::Span<uint8\_t> output) = 0;

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204,](#page-9-3) [RS\\_CRYPTO\\_02302\)](#page-10-2)*

in [\[SWS\\_CRYPTO\\_01106\]](#page-18-3) in the namespace ara::sec::crypto.

of the type CipherParameters to initialize the verifier if required.

and returns the signature bytes in the variable output.

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204\)](#page-9-3)*

<sup>1</sup> class Verifier : public KeyedPrimitive

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204\)](#page-9-3)*

<span id="page-23-5"></span>the Start, Update and Finish methods.

**8.1.2.1.6 Verifier interface**

24 of 50

of the type CipherParameters to initialize the signer if required. <sup>1</sup> virtual **void** Start(CipherParameters\* parameters) = 0;

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204\)](#page-9-3)*

<sup>1</sup> virtual **void** Start(CipherParameters\* parameters) = 0;

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204,](#page-9-3) [RS\\_CRYPTO\\_02302\)](#page-10-2)*

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204,](#page-9-3) [RS\\_CRYPTO\\_02302\)](#page-10-2)*

relevant.

true is returned, false otherwise.

size\_t length = 0) = 0;

size\_t length = 0) = 0;

c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204\)](#page-9-3)*

namespace ara::sec::crypto.

<sup>1</sup> class Random

<span id="page-24-4"></span>c*[\(RS\\_CRYPTO\\_02206\)](#page-9-5)*

25 of 50

**8.1.2.1.7 Random number generation interface**

additional entropy can be provided in the variable input.

[\[SWS\\_CRYPTO\\_01226\]](#page-24-0) and [\[SWS\\_CRYPTO\\_01227\]](#page-24-1).

<span id="page-24-0"></span>c*[\(RS\\_CRYPTO\\_02203,](#page-9-2) [RS\\_CRYPTO\\_02204,](#page-9-3) [RS\\_CRYPTO\\_02302\)](#page-10-2)* **[SWS\_CRYPTO\_01226] Update method** d The Crypto Stack shall provide a method to update an operation cycle of the verifier. The method allows transforming an arbitrary chunk of data by supplying the untransformed data in the input variable.

<span id="page-24-1"></span>**[SWS\_CRYPTO\_01227] Finish method** d The Crypto Stack shall provide a method to finish an operation cycle of the verifier. The method closes the operation of the verifier and performs the verification. The original authenticator is given in the variable authenticator and will be compared against the computed one. The optional argument length describes the amount of leftmost bits that shall be considered in the comparison, it is therefore given in bits. If its not present the entire authenticator is

If the relevant bits of the given authenticator match the computed authenticator

<sup>1</sup> virtual bool Finish(ara::sec::Span<**const** uint8\_t> authenticator, std::

<span id="page-24-2"></span>**[SWS\_CRYPTO\_01228] Process method** d The Crypto Stack shall provide a method to perform an operation cycle of the cipher in a single call. The Process method uses the same parameters with identical semantics and the same return values semantics as described for the streaming interface in [\[SWS\\_CRYPTO\\_01225\]](#page-23-5),

<sup>1</sup> virtual bool Process(CipherParameters\* parameters, ara::sec::Span<**const**

<span id="page-24-3"></span>**[SWS\_CRYPTO\_01229] Random interface** d The Crypto Stack shall provide an interface for Random located in the header file defined in [\[SWS\\_CRYPTO\\_01108\]](#page-18-5) in the

**[SWS\_CRYPTO\_01230] Seed method** d The Crypto Stack shall provide a method to add additional random data to increase entropy of the random number generator. The

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

uint8\_t> input, ara::sec::Span<**const** uint8\_t> authenticator, std::

<sup>1</sup> virtual **void** Update(ara::sec::Span<**const** uint8\_t> input) = 0;

<sup>1</sup> virtual **void** Seed(ara::sec::Span **const**& input);

<span id="page-25-6"></span>**[SWS\_CRYPTO\_01231] Generate method** d The Crypto Stack shall provide a method

<span id="page-25-0"></span>**[SWS\_CRYPTO\_01233] Key interface** d The Crypto Stack shall provide an interface for Key located in the header file defined in [\[SWS\\_CRYPTO\\_01112\]](#page-18-6) in the namespace

**[SWS\_CRYPTO\_01234] GetId method** d The Crypto Stack shall provide a method to

<span id="page-25-2"></span>**[SWS\_CRYPTO\_01235] GetUsage method** d The Crypto Stack shall provide a

<span id="page-25-3"></span>**[SWS\_CRYPTO\_01236] GetProtection method** d The Crypto Stack shall provide a

<span id="page-25-4"></span>**[SWS\_CRYPTO\_01237] GetSize method** d The Crypto Stack shall provide a method

<span id="page-25-5"></span>**[SWS\_CRYPTO\_01238] GetType method** d The Crypto Stack shall provide a method

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

method to query the allowed usages of the key. See table [8.2](#page-26-2) for more details.

method to query the protection flags of the key. See table [8.3](#page-26-3) for more details.

c*[\(RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002,](#page-8-6) [RS\\_CRYPTO\\_02102\)](#page-8-7)*

c*[\(RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002,](#page-8-6) [RS\\_CRYPTO\\_02404\)](#page-11-0)*

<sup>1</sup> virtual KeyProtection GetProtection() **const** = 0;

to query the size of the key. The size shall be returned in bits.

to query the type of the key. See table [8.4](#page-27-2) for more details.

<sup>1</sup> virtual std::size\_t GetSize() **const** = 0;

c*[\(RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002\)](#page-8-6)*

<sup>1</sup> virtual KeyType GetType() **const** = 0;

26 of 50

to generate random data. The random data will be place in the variable output.

<sup>1</sup> virtual **void** Generate(ara::sec::Span<uint8\_t> output) = 0;

c*[\(RS\\_CRYPTO\\_02206\)](#page-9-5)*

c*[\(RS\\_CRYPTO\\_02206\)](#page-9-5)*

**8.1.2.1.8 Key interface**

ara::sec::crypto.

<span id="page-25-1"></span>c*[\(RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002\)](#page-8-6)*

<sup>1</sup> virtual uint32\_t GetId() **const** = 0;

c*[\(RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002\)](#page-8-6)*

<sup>1</sup> virtual KeyUsage GetUsage() **const** = 0;

query the unique identification of the key.

<sup>1</sup> class Key

c*[\(RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002,](#page-8-6) [RS\\_CRYPTO\\_02102\)](#page-8-7)*

enumeration of key usage flags. The following flags shall be supported:

<sup>1</sup> **#define** CKI\_BIT(n) (1 << (n))

<sup>3</sup> **enum** class KeyUsage : uint32\_t

<span id="page-26-2"></span>*[RS\\_CRYPTO\\_02002,](#page-8-6) [RS\\_CRYPTO\\_02102\)](#page-8-7)*

<sup>1</sup> **#define** CKI\_BIT(n) (1 << (n))

 External = CKI\_BIT(1), Exportable = CKI\_BIT(2), Importable = CKI\_BIT(3), Unprotected = CKI\_BIT(4)

<sup>3</sup> **enum** class KeyProtection : uint8\_t

**KeyUsage Explanation**

 Encrypt = CKI\_BIT(1), Decrypt = CKI\_BIT(2), Sign = CKI\_BIT(3), Verify = CKI\_BIT(4), Exchange = CKI\_BIT(5), Derive = CKI\_BIT(6), Provision = CKI\_BIT(7), Migration = CKI\_BIT(8)

2

<sup>4</sup> {

<sup>13</sup> };

2

<sup>4</sup> {

<sup>9</sup> };

27 of 50

<span id="page-26-0"></span>**[SWS\_CRYPTO\_01239] KeyUsage enumeration** d The Crypto Stack shall provide an

The KeyUsage values' semantics are described in table [8.2.](#page-26-2) c*[\(RS\\_CRYPTO\\_02001,](#page-8-5)*

Derive The key may be used as a base key for deriving

Provision The key may be used for unwrapping keys during

Migration The key may be used for exporting keys for migra-

**Table 8.2: AlgorithmFlags**

<span id="page-26-1"></span>**[SWS\_CRYPTO\_01240] KeyProtection enumeration** d The Crypto Stack shall provide an enumeration of key protection flags. The following flags shall be supported:

The KeyProtection values' semantics are described in table [8.3.](#page-26-3) c

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Encrypt The key may be used for encryption. Decrypt The key may be used for decryption. Sign The key may be used for signing. Verify The key may be used for verification. Exchange The key may be used for key exchange.

other keys.

tion.

<span id="page-26-3"></span>*[\(RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002,](#page-8-6) [RS\\_CRYPTO\\_02404\)](#page-11-0)*

**KeyProtection Explanation**

key provisioning.

External The key may be stored externally (e.g. outside of

Unprotected The key may be handled without protection (i.e.

**Table 8.3: KeyProtection**

<span id="page-27-0"></span>**[SWS\_CRYPTO\_01241] KeyType enumeration** d The Crypto Stack shall provide an

The KeyType values' semantics are described in table [8.4.](#page-27-2) c*[\(RS\\_CRYPTO\\_02001,](#page-8-5)*

Symmetric The key is usable for symmetric algorithms. RSA The key is usable for RSA operations. DH The key is usable for key exchange.

Ecc\_NISTp256 The key is usable for elliptic curve cryptography. Ecc\_NISTp384 The key is usable for elliptic curve cryptography. Ecc\_NISTp521 The key is usable for elliptic curve cryptography. Ecc\_Ed25519 The key is usable for elliptic curve cryptography. Ecc\_X25519 The key is usable for elliptic curve cryptography. Ecc\_Ed448 The key is usable for elliptic curve cryptography. Ecc\_X448 The key is usable for elliptic curve cryptography.

**Table 8.4: KeyType**

<span id="page-27-1"></span>**[SWS\_CRYPTO\_01242] KeyManagement interface** d The Crypto Stack shall provide an interface for KeyManagement located in the header file defined in

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[\[SWS\\_CRYPTO\\_01109\]](#page-18-0) in the namespace ara::sec::crypto.

the HSM).

plaintext).

enumeration of key type flags. The following flags shall be supported:

<sup>1</sup> **enum** class KeyType : uint8\_t

<span id="page-27-2"></span>*[RS\\_CRYPTO\\_02002,](#page-8-6) [RS\\_CRYPTO\\_02102\)](#page-8-7)*

**8.1.2.1.9 KeyManagement interface**

<sup>1</sup> class KeyManagement

28 of 50

**KeyType Explanation**

<sup>2</sup> {

<sup>13</sup> };

<sup>4</sup> RSA, <sup>5</sup> DH,

<sup>3</sup> Symmetric,

 Ecc\_NISTp256, Ecc\_NISTp384, Ecc\_NISTp521, Ecc\_Ed25519, Ecc\_X25519, Ecc\_Ed448, <sup>12</sup> Ecc\_X448

Exportable The key may be exported. Importable The key may be imported.

c*[\(RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002,](#page-8-6) [RS\\_CRYPTO\\_02101,](#page-8-2)*

**[SWS\_CRYPTO\_01243] GetKey method** d The Crypto Stack shall provide a method

**[SWS\_CRYPTO\_01244] Generate method** d The Crypto Stack shall provide a method to generate data into a key. The key to generate data into is identified by the parameter targetKey. Optionally a random number generator to be used can be specified in the

<sup>1</sup> virtual **void** Generate(Key **const**& targetKey, Random\* random = nullptr) =

**[SWS\_CRYPTO\_01245] Verify method** d The Crypto Stack shall provide a method to verify the validity of raw key data for a specific key. The key to verify the data for is identified by the parameter key. The data to be used for verification is supplied in the

<sup>1</sup> virtual bool Verify(Key **const**& key, ara::sec::Span **const**& data) **const** =

**[SWS\_CRYPTO\_01246] Import method** d The Crypto Stack shall provide a method to import a key. The key to import the data for is identified by the parameter targetKey. The key to use for decrypting the protected key data is identified by the parameter

<sup>1</sup> virtual **void** Import(Key **const**& targetKey, Key **const**& provisioningKey,

<span id="page-28-4"></span>**[SWS\_CRYPTO\_01247] Export method** d The Crypto Stack shall provide a method to export a key. The key to export the data from is identified by the parameter sourceKey. The key to use for ecnrypting the protected key data is identified by the parameter

<sup>1</sup> virtual **void** Export(Key **const**& sourceKey, Key **const**& migrationKey, ara

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

migrationKey. The protected data is supplied in the output parameter data.

provisioningKey. The protected data is supplied in the parameter data.

c*[\(RS\\_CRYPTO\\_02102,](#page-8-7) [RS\\_CRYPTO\\_02404,](#page-11-0) [RS\\_CRYPTO\\_02105\)](#page-8-1)*

<span id="page-28-0"></span>*[RS\\_CRYPTO\\_02102,](#page-8-7) [RS\\_CRYPTO\\_02105\)](#page-8-1)*

<sup>1</sup> virtual Key **const**& GetKey(uint32\_t id) = 0;

<span id="page-28-1"></span>c*[\(RS\\_CRYPTO\\_02403,](#page-10-5) [RS\\_CRYPTO\\_02001,](#page-8-5) [RS\\_CRYPTO\\_02002\)](#page-8-6)*

to query a Key interface by its identifier.

parameter random.

0;

<span id="page-28-2"></span>c*[\(RS\\_CRYPTO\\_02101\)](#page-8-2)*

parameter data.

0;

<span id="page-28-3"></span>c*[\(RS\\_CRYPTO\\_02102,](#page-8-7) [RS\\_CRYPTO\\_02404\)](#page-11-0)*

ara::sec::Span **const**& data);

::sec::Span& data);

c*[\(RS\\_CRYPTO\\_02105\)](#page-8-1)*

29 of 50

<span id="page-29-0"></span>**[SWS\_CRYPTO\_01248] KeyDeriviation interface** d The Crypto Stack shall provide an interface for KeyDeriviation located in the header file defined in [\[](#page-18-1)

**[SWS\_CRYPTO\_01249] Derive method** d The Crypto Stack shall provide a method to derive key material from a base key. The base key is identified by the parameter baseKey. The target key is identified by the parameter targetKey. The label to be used for derivation is supplied in the parameter label. An optional context of arbitrary

<sup>1</sup> virtual **void** Derive(Key **const**& baseKey, Key **const**& targetKey, ara::sec

<span id="page-29-2"></span>**[SWS\_CRYPTO\_01250] KeyExchange interface** d The Crypto Stack shall provide an interface for KeyExchange derived from KeyedPrimitive located in the header file

<span id="page-29-3"></span>**[SWS\_CRYPTO\_01251] GetPublicValue method** d The Crypto Stack shall provide a method to get a public value that must be sent to the other party for exchanging keys.

<sup>1</sup> virtual **void** GetPublicValue(ara::sec::Span<uint8\_t> pubValue) = 0;

**[SWS\_CRYPTO\_01252] Exchange method** d The Crypto Stack shall provide a method to execute the key exchange operation. The public value of the client is provided in the parameter ourPubVal. The public value of the other party is provided in the parameter theirPubVal. The computed shared key data will be supplied in the

<sup>1</sup> virtual **void** Exchange(ara::sec::Span **const**& ourPubVal, ara::sec::Span

**[SWS\_CRYPTO\_01312] Primitive Factory** d The Crypto Stack shall provide a factory

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**const**& theirPubVal, Key **const**& sharedKey) = 0;

class for each primitive class to create the actual crypto primitives.

defined in [\[SWS\\_CRYPTO\\_01111\]](#page-18-2) in the namespace ara::sec::crypto.

::Span& label, ara::sec::Span\* context = nullptr) = 0;

[SWS\\_CRYPTO\\_01110\]](#page-18-1) in the namespace ara::sec::crypto.

**8.1.2.1.10 KeyDeriviation interface**

data may be supplied in the parameter context.

<sup>1</sup> class KeyDeriviation

<span id="page-29-1"></span>c*[\(RS\\_CRYPTO\\_02103\)](#page-8-3)*

c*[\(RS\\_CRYPTO\\_02103\)](#page-8-3)*

c*[\(RS\\_CRYPTO\\_02104\)](#page-8-4)*

<span id="page-29-4"></span>c*[\(RS\\_CRYPTO\\_02104\)](#page-8-4)*

c*[\(RS\\_CRYPTO\\_02104\)](#page-8-4)*

30 of 50

**8.1.2.1.11 KeyExchange interface**

<sup>1</sup> class KeyExchange : KeyedPrimitive

key identified by the parameter sharedKey.

The public value is provided in the parameter pubValue.

<sup>1</sup> class HashFactory {

<span id="page-30-0"></span>**8.1.2.2 CryptoNeed API**

<sup>3</sup> //this could also be defined with vendor specific deleter

The [CryptoNeed](#page-45-0) description is the input for the generation of the *CryptoNeed header files* content. The *CryptoNeed header files* contain classes representing the [Cryp](#page-45-0)[toNeed](#page-45-0) and [ClientServerInterface](#page-44-1) referenced in the role [requiredInter](#page-46-2)[face](#page-46-2). The interface of the class is defined by the [ClientServerInterface](#page-44-1) which

**[SWS\_CRYPTO\_01301] CryptoNeed class** d The Crypto Stack shall provide the definition of a C++ class named <name>CryptoNeed in the *CryptoNeed header file* de-

<span id="page-30-2"></span>**[SWS\_CRYPTO\_01302] CryptoNeed class base type** d The CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01201\]](#page-19-3) shall have different base types with regard to the value

<sup>3</sup> class <CryptoNeed.shortName>CryptoNeed : public <baseType> {

The <baseType>s to be used are listed in Table [8.5.](#page-30-3) c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-30-3"></span>**primitiveFamily value <baseType> value <name> value** ASYMMETRIC\_ENCRYPT Cipher cipher.h ASYMMETRIC\_DECRYPT Cipher cipher.h SYMMETRIC\_ENCRYPT Cipher cipher.h SYMMETRIC\_DECRYPT Cipher cipher.h AEAD\_ENCRYPT Cipher cipher.h AEAD\_DECRYPT Cipher cipher.h SIGNATURE\_GENERATE Signer signer.h SIGNATURE\_VERIFY Verifier verifier.h MAC\_GENERATE Signer signer.h MAC\_VERIFY Verifier verifier.h HASH Hash hash.h

fined by [\[SWS\\_CRYPTO\\_01001\]](#page-17-5), where name is the [CryptoNeed](#page-45-0).[shortName](#page-46-1).

<sup>4</sup> using HashPtr = std::unique\_ptr<Hash>;

<span id="page-30-1"></span>in turn is influenced by the associated [CryptoNeed](#page-45-0).

<sup>1</sup> class <CryptoNeed.shortName>CryptoNeed {

<sup>6</sup> HashPtr CreateHash(**const** std::string& hashId);

<sup>2</sup> public:

5

c*()*

<sup>7</sup> }

<sup>2</sup> ... <sup>3</sup> }

2

31 of 50

<sup>4</sup> ... <sup>5</sup> }

c*[\(RS\\_CRYPTO\\_02301\)](#page-10-0)*

in [CryptoNeed](#page-45-0).[primitiveFamily](#page-45-2).

<sup>1</sup> **#include** "ara/sec/crypto/<name>.h"

RANDOM Random random.h

mechanism (see section [7.2\)](#page-13-0).

signed as follows:

*Name* Start

*Name* Update

input

*Parameter*

*Parameter*

32 of 50

<span id="page-31-0"></span>**8.2 Client Server Interfaces**

<span id="page-31-1"></span>tographic implementation from an Adaptive Application.

*Name* Cipher\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Starts a streaming context of the cipher.

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

parameters

*Description* Requires operations to encipher or decipher data.

*Variation* Defined by the name of the CryptoNeed and the primitive family.

KEY\_DERIVE KeyDerivation key\_derivation.h KEY\_EXCHANGE KeyExchange key\_exchange.h KEY\_MANAGEMENT KeyManagement key\_management.h

**Table 8.5: [CryptoNeed](#page-45-0).[primitiveFamily](#page-45-2) supported for interfaces**

The concrete CryptoNeed class may be created by the Adaptive Platform's "ARA::CRYPTO" implementation (e.g. a factory or factory method). This implementation is responsible for creating the correct binding for a software or hardware isolation

This chapter lists the [ClientServerInterface](#page-44-1)s that are used to access the cryp-

**[SWS\_CRYPTO\_01303] Port and ClientServerInterface for CryptoNeeds typed as a Cipher** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-30-2) has the base type Cipher its [RPortPrototype](#page-46-3) shall reference a [ClientServerInterface](#page-44-1) de-

**Table 8.6: Port - Cipher\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

*Description* The parameters for initializing the cipher's operation cycle.

**Table 8.7: ClientServerInterface Cipher - Method: Start**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

additional inizialization parameters.

*Description* Updates the streaming context of the cipher and hence transforms a chunk of data.

*Description* The input data to be transformed by the cipher.

*Type* CipherParameters: Contains information on preferred algorithm strategy and

*Kind* RequiredPort *Interface* ClientServerInterface

output

output

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

signed as follows:

33 of 50

*Name* Finish

*Name* Process

*Variation* -

*Variation* -

parameters

input

output

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

*Name* Signer\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Requires operations to sign data.

*Direction* OUT

*Description* Single call interface to transform (encipher, decipher) data.

*Direction* OUT

*Description* The data that has been transformed by the cipher.

*Description* The data that has been transformed by the cipher.

*Description* Finishes a streaming context of the cipher and retrieves the remaining data.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.8: ClientServerInterface Cipher - Method: Update**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.9: ClientServerInterface Cipher - Method: Finish**

*Description* The parameters for initializing the cipher's operation cycle.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.10: ClientServerInterface Cipher - Method: Process**

<span id="page-32-0"></span>**[SWS\_CRYPTO\_01304] Port and ClientServerInterface for CryptoNeeds typed as a Signer** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-30-2) has the base type Signer its [RPortPrototype](#page-46-3) shall reference a [ClientServerInterface](#page-44-1) de-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Kind* RequiredPort *Interface* ClientServerInterface

additional inizialization parameters.

*Description* The input data to be transformed by the cipher.

*Description* The data that has been transformed by the cipher.

*Type* CipherParameters: Contains information on preferred algorithm strategy and

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Description* The size of the produced tag in bytes.

*Description* Gets the size of the tag produced by the signer.

*Type* uint32 *Variation* -

*Direction* OUT

*Description* Starts a streaming context of the signer.

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

*Description* Single call interface to sign data.

*Direction* OUT

parameters

*Name* GetTagSize

*Name* Start

*Name* Update

*Name* Finish

*Name* Process

input

output

*Parameter*

*Parameter*

*Parameter*

*Parameter*

34 of 50

tagSize

**Table 8.11: Port - Signer\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

**Table 8.12: ClientServerInterface Signer - Method: GetTagSize**

*Description* The parameters for initializing the signer's operation cycle.

**Table 8.13: ClientServerInterface Signer - Method: Start**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.14: ClientServerInterface Signer - Method: Update**

*Description* Finishes a streaming context of the signer and retrieves the digital signature/authentication tag.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.15: ClientServerInterface Signer - Method: Finish**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Description* The digital signature/authentication tag.

additional inizialization parameters.

*Description* Updates the streaming context of the signer and hence transforms a chunk of data.

*Description* The input data to be processed by the signer.

*Type* CipherParameters: Contains information on preferred algorithm strategy and

*Description* The parameters for initializing the signers's operation cycle.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.16: ClientServerInterface Signer - Method: Process**

<span id="page-34-0"></span>**[SWS\_CRYPTO\_01305] Port and ClientServerInterface for CryptoNeeds typed as a Verifier** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-30-2) has the base type Verifier its [RPortPrototype](#page-46-3) shall reference a [ClientServerInterface](#page-44-1)

**Table 8.17: Port - Verifier\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

*Description* The parameters for initializing the verifier's operation cycle.

**Table 8.18: ClientServerInterface Verifier - Method: Start**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

additional inizialization parameters.

*Description* Updates the streaming context of the verifier and hence transforms a chunk of data.

*Type* CipherParameters: Contains information on preferred algorithm strategy and

additional inizialization parameters.

*Description* The input data to be processed by the signer.

*Description* The digital signature/authentication tag.

*Kind* RequiredPort *Interface* ClientServerInterface

*Type* CipherParameters: Contains information on preferred algorithm strategy and

parameters

input

output

*Parameter*

*Parameter*

*Parameter*

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

designed as follows:

*Name* Start

*Name* Update

*Parameter*

35 of 50

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

*Name* Verifier\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Starts a streaming context of the verifier.

*Variation* -

*Direction* IN

parameters

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Description* Requires operations to verify data.

input

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

36 of 50

*Name* Process

*Name* Finish

*Variation* -

*Direction* IN

signature/authentication tag.

authenticator

length

result

*Variation* -

*Direction* IN

*Type* uint32 *Variation* -

*Type* boolean *Variation* -

*Direction* OUT

*Description* Single call interface to verify data. parameters

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Type* uint32 *Variation* -

*Direction* IN

against.

authenticator

length

*Direction* IN

against.

*Description* The result of the comparison.

*Description* The input data to be processed by the verifier.

*Description* Finishes a streaming context of the verifier and performs the verification of the digital

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.19: ClientServerInterface Verifier - Method: Update**

*Description* The digital signature/authentication tag to verify against. *Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.20: ClientServerInterface Verifier - Method: Finish**

*Description* The parameters for initializing the verifier's operation cycle.

additional inizialization parameters.

*Description* The digital signature/authentication tag to verify against. *Type* Span: Contains arbitrary data of an arbitrary but fixed length.

— AUTOSAR CONFIDENTIAL —

*Type* CipherParameters: Contains information on preferred algorithm strategy and

*Description* The length in bits of the digital signature/authentication tag to verify the leftmost

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Description* The length in bits of the digital signature/authentication tag to verify the leftmost

result

*Parameter*

<span id="page-36-0"></span>c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

signed as follows:

*Name* Seed

*Name* Generate

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

*Description* Generate random data. output

*Parameter*

*Parameter*

as follows:

37 of 50

*Description* Provide additional seed. seed

*Description* The result of the comparison.

**Table 8.21: ClientServerInterface Verifier - Method: Process**

**[SWS\_CRYPTO\_01306] Port and ClientServerInterface for CryptoNeeds typed as a Random** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-30-2) has the base type Random its [RPortPrototype](#page-46-3) shall reference a [ClientServerInterface](#page-44-1) de-

**Table 8.22: Port - Random\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.23: ClientServerInterface Random - Method: Seed**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.24: ClientServerInterface Random - Method: Generate**

<span id="page-36-1"></span>**[SWS\_CRYPTO\_01307] Port and ClientServerInterface for CryptoNeeds typed as a Hash** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-30-2) has the base type Hash its [RPortPrototype](#page-46-3) shall reference a [ClientServerInterface](#page-44-1) designed

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Kind* RequiredPort *Interface* ClientServerInterface

*Type* boolean *Variation* -

*Direction* OUT

*Name* Random\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Requires operations to generate random data.

*Variation* -

*Direction* IN

*Variation* -

*Direction* out

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Description* The buffer to hold seed data.

*Description* The generate random data.

*Name* Hash\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Description* Requires operations to generate hashes.

*Description* Starts a streaming context of the hash.

*Variation* -

*Direction* IN

*Variation* -

*Description* Single call operation for hashing.

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

*Description* The digest of the data.

input

digest

*Direction* OUT

*Description* Finishes a streaming context of the hash and retrieves the digest.

*Description* The digest of the data.

*Name* Start

*Name* Update

*Name* Finish

*Name* Process

<span id="page-37-0"></span>c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

38 of 50

input

digest

*Kind* RequiredPort *Interface* ClientServerInterface

*Description* Updates the streaming context of the hash and hence transforms a chunk of data.

*Description* The input data to be transformed by the hash.

**Table 8.25: Port - Hash\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

**Table 8.26: ClientServerInterface Hash - Method: Start**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.27: ClientServerInterface Hash - Method: Update**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.28: ClientServerInterface Hash - Method: Finish**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.29: ClientServerInterface Hash - Method: Process**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Description* The input data to be transformed by the hash.

**[SWS\_CRYPTO\_01308] Port and ClientServerInterface for CryptoNeeds typed as a KeyDerivation** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-30-2) has the base type KeyDerivation its [RPortPrototype](#page-46-3) shall reference a [ClientServer-](#page-44-1)

**Table 8.30: Port - KeyDerivation\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.31: ClientServerInterface KeyDerivation - Method: Derive**

<span id="page-38-0"></span>**[SWS\_CRYPTO\_01309] Port and ClientServerInterface for CryptoNeeds typed as a KeyExchange** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-30-2) has the base type KeyExchange its [RPortPrototype](#page-46-3) shall reference a [ClientServerIn-](#page-44-1)

**Table 8.32: Port - KeyExchange\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Kind* RequiredPort *Interface* ClientServerInterface

*Kind* RequiredPort *Interface* ClientServerInterface

[Interface](#page-44-1) designed as follows:

*Name* Derive

*Parameter*

*Parameter*

*Parameter*

*Parameter*

39 of 50

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

[terface](#page-44-1) designed as follows:

*Description* Requires operations to derive a key.

*Description* Perform a key derivation. baseKey

targetKey

label

context

*Name* KeyDerivation\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Description* The key to derive from.

*Description* The key to be derived.

*Description* The label to use for the derivation.

*Description* The context for the derivation.

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Name* KeyExchange\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Description* Requires operations to exchange a shared key.

*Direction* IN

*Name* GetPublicValue

*Name* Exchange

*Description* Perform a key exchange. ourPubVal

*Parameter*

*Parameter*

*Parameter*

*Parameter*

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

*Name* KeyManagement

*Name* GetKey

40 of 50

pubValue

*Variation* -

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Type* uint32 *Variation* -

[ClientServerInterface](#page-44-1) designed as follows:

*Description* Retrieve a key handle for the given identification.

*Description* Requires operations to manage key.

*Direction* IN

theirPubVal

sharedKey

*Direction* OUT

*Description* Retrieve a public value to be sent to the other party.

*Description* Our public value to be sent to the other party.

*Description* Our public value sent to the other party.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.33: ClientServerInterface KeyExchange - Method: GetPublicValue**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.34: ClientServerInterface KeyExchange - Method: Exchange**

<span id="page-39-0"></span>**[SWS\_CRYPTO\_01310] Port and ClientServerInterface for CryptoNeeds typed as a KeyManagement** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-30-2) has the base type KeyManagement its [RPortPrototype](#page-46-3) shall reference a

**Table 8.35: Port - KeyManagement**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Kind* RequiredPort *Interface* ClientServerInterface

*Description* The key handle into which to store the computed shared secret key.

*Description* The public value received from by the other party.

keyId

key

*Name* Generate

*Description* Generate key data.

targetKey

random

*Description* Verify the given key data. key

data

result

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

41 of 50

*Name* Verify

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Direction* OUT

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Description* The data to check.

*Description* The result of the check.

*Direction* IN

*Variation* -

*Direction* IN

*Type* boolean *Variation* -

*Direction* OUT

*Direction* IN

*Direction* IN

*Description* The key handle.

*Direction* IN

*Description* Key identification which is unique within the stack.

**Table 8.36: ClientServerInterface KeyManagement - Method: GetKey**

*Description* The random number generator to use for generating the key data.

**Table 8.37: ClientServerInterface KeyManagement - Method: Generate**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.38: ClientServerInterface KeyManagement - Method: Verify**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Description* The key handle to generate the key into.

*Description* The key handle to check the data against.

*Name* Import

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

42 of 50

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

*Name* Export

*Description* Import some protected key data into the key store.

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Description* The data to import.

*Description* The key handle to export data from.

*Direction* IN

*Variation* -

*Direction* IN

*Description* Export key data from the key handle. sourceKey

> *Type* uint32 *Variation* -

> *Type* uint32 *Variation* -

*Description* The exported key data.

*Direction* IN

*Variation* -

*Direction* OUT

*Direction* IN

migrationKey

data

data

*Direction* IN provisioningKey

*Description* The key handle to import the data into.

*Description* The key handle to use when decrypting the data to import.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.39: ClientServerInterface KeyManagement - Method: Import**

*Description* The key handle to use when protecting the data to export.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.40: ClientServerInterface KeyManagement - Method: Export**

<span id="page-41-0"></span>**[SWS\_CRYPTO\_01311] ClientServerInterface for Keys** d The interfaces described in [8.1.2.1](#page-19-1) which are derived from the KeyedPrimitive ([\[SWS\\_CRYPTO\\_01201\]](#page-19-3)) and the interface KeyManagement ([\[SWS\\_CRYPTO\\_01242\]](#page-27-1)) can return a Key handle. This handle cannot be modeled as a [RPortPrototype](#page-46-3) to be used by the Adaptive Application. Still operations invoked on the returned Key shall behave as if they were

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

modeled referencing a [ClientServerInterface](#page-44-1) designed as follows:

targetKey

*Name* GetId

*Name* GetType

*Name* GetSize

*Name* GetUsage

*Name* GetProtection

protection

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

43 of 50

*Description* Get the identifier associated with this key.

*Type* uint32 *Variation* -

*Direction* OUT

*Description* The key htype.

*Description* The key size in bits.

*Type* uint32 *Variation* -

*Direction* OUT

*Description* Return information on what this key may be used for.

*Type* uint32 *Variation* -

*Direction* out

*Type* uint32 *Variation* -

*Direction* OUT

*Description* The key's usage information.

*Description* Return information on what the restrictions for handling the key are.

*Description* The key protection flags.

*Type* uint32 *Variation* -

*Direction* IN

*Description* Key identification which is unique within the stack.

**Table 8.41: ClientServerInterface Key - Method: GetId**

**Table 8.42: ClientServerInterface Key - Method: GetType**

**Table 8.43: ClientServerInterface Key - Method: GetSize**

**Table 8.44: ClientServerInterface Key - Method: GetUsage**

**Table 8.45: ClientServerInterface Key - Method: GetProtection**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

keyId

*Description* Return the type of the key. type

*Description* Return the key size in bits. size

usage

c*[\(RS\\_CRYPTO\\_02401\)](#page-10-3)*

44 of 50

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* A client/server interface declares a number of operations that can be invoked on a

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

CollectableElement, Identifiable, MultilanguageReferrable, PackageableElement, Port

1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

Time

<span id="page-44-2"></span>**Table A.1: ClientServerInterface**

ApplicationError \* aggr Application errors that are defined as part of this interface.

represents a call to a specific routine that implements a crypto function and that uses a specific key and refers to a specific primitive as a formal representation of the

referencing crypto job applies.

applicable for the enclosing crypto job.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Stereotypes:** atpVariation

**Tags:** vh.latestBindingTime=blueprintDerivation

directly in the scope of describing specific meta model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Crypto

*Base* ARObject, Identifiable, MultilanguageReferrable, [Referrable](#page-46-4)

*Note* This meta-class represents the ability to model a crypto job. The latter in turn

cryptoKey CryptoKeySlot 0..1 ref This represents the key slots to which the

primitive CryptoPrimitive 1 aggr This aggregation defines the crypto primitive

**Table A.2: CryptoJob**

— AUTOSAR CONFIDENTIAL —

<span id="page-44-0"></span>**A Mentioned Class Tables**

*Class* **ClientServerInterface**

operation ClientServerOp eration

*Class* **CryptoJob**

crypto algorithm.

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

possibleErr

or

45 of 50

<span id="page-44-1"></span>server by a client.

Interface, [Referrable](#page-46-4) *Attribute Type Mul. Kind Note*

algorithm family of the crypto need.

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class represents a statement regarding the applicable crypto use case.

**Tags:** atp.Status=draft; atp.recommendedPackage=CryptoNeeds *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

<span id="page-45-0"></span>Identifiable, MultilanguageReferrable, PackageableElement, [Referrable](#page-46-4)

<span id="page-45-1"></span>**Table A.3: CryptoNeed**

*Base* ARObject, AtpBlueprintable, AtpFeature, AtpPrototype, Identifiable, Multilanguage

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

the conditional existence of ports.

Referrable, [Referrable](#page-46-4) *Attribute Type Mul. Kind Note*

ClientServerAnn

DelegatedPortA nnotation

IoHwAbstraction ServerAnnotatio

ModePortAnnot

NvDataPortAnn

ParameterPortA nnotation

PortPrototypePr

SenderReceiver Annotation

TriggerPortAnn

otation

otation

n

ation

otation

ops

String 1 attr This attribute represents the ability to specify the

The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

\* aggr Annotations on this non voilatile data port.

0..1 aggr This attribute allows for the definition of further

sender/receiver communication.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

qualification of the semantics of a PortPrototype.

\* aggr Annotations on this parameter port.

**Tags:** atp.Status=draft

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

**Table A.4: PortPrototype**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

*Class* **CryptoNeed**

<span id="page-45-2"></span>primitiveFa mily

clientServe rAnnotatio

delegated PortAnnota

ioHwAbstr actionServ erAnnotati

modePortA nnotation

nvDataPort Annotation

parameter PortAnnota

portPrototy peProps

senderRec eiverAnnot ation

triggerPort Annotation

46 of 50

tion

n

tion

on

*Attribute Type Mul. Kind Note*

*Class* **PortPrototype (abstract)**

depends on another port providing the specified

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

*Class* **RPortPrototype**

*Class* **Referrable (abstract)**

*Base* ARObject

shortName Fragment

<span id="page-46-0"></span>**B Span**

4

8

47 of 50

<sup>10</sup> /\*\*

<sup>1</sup> class span { <sup>2</sup> public:

<sup>3</sup> ~span() = **default**;

<sup>9</sup> // range access

<sup>6</sup> using pointer = element\_type\*; <sup>7</sup> using reference = element\_type&;

namespace borders).

ShortNameFrag

ment

*Attribute Type Mul. Kind Note*

<span id="page-46-2"></span>requiredInt erface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* ARObject, AbstractRequiredPortPrototype, AtpBlueprintable, AtpFeature, Atp

<span id="page-46-3"></span>Prototype, Identifiable, MultilanguageReferrable, [PortPrototype,](#page-45-1) [Referrable](#page-46-4)

<span id="page-46-4"></span>**Table A.5: RPortPrototype**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-46-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table A.6: Referrable**

This section shall elaborate the concept of the span introduced in

[\[SWS\\_CRYPTO\\_01102\]](#page-17-7). The listing below illustrates the interface of the span.

<sup>5</sup> // internal types (further types omitted for easy readability)

— AUTOSAR CONFIDENTIAL —

<sup>11</sup> \* Retrieves the first \p count elements from the span.

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

PortInterface 1 tref The interface that this port requires, i.e. the port

**Stereotypes:** isOfType

interface.

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

 \* \param[in] count The number of elements to have in the subspan. \* \return A subspan of \p count elements from the beginning.

constexpr span<element\_type, dynamic\_extent> first(index\_type count)

\* \param[in] count The number of elements to have in the subspan.

constexpr span<element\_type, dynamic\_extent> last(index\_type count)

\* Retrieves the last \p count elements from the span.

\* \return A subspan of \p count elements from the end.

containing \p count elemnents.

\* Return the number of elements in the span

\* Return the number of elements in the span

\* Return the number of bytes in the span.

constexpr index\_type length\_bytes() **const**;

\* Return the number of bytes in the span.

constexpr index\_type size\_bytes() **const**;

\* Query if there are elements in the span.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

\* \return The number of elements.

\* \return The number of elements.

constexpr index\_type size() **const**;

\* \return The number of bytes.

\* \return The number of bytes.

constexpr index\_type length() **const**;

returned subspan.

\* Retrieves a view on the span beginning from \p offset and

\* \param[in] offset The index of the first element to be in the

 constexpr span<element\_type, dynamic\_extent> subspan(index\_type offset, index\_type count = dynamic\_extent) **const**;

 \* \param[in] count The number of elements to have in the subspan. \* \return A subspan of \p count elements from the element at \p

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

48 of 50

**const**;

**const**;

offset.

// size information

\* \return False if there are elements in the span, true otherwise.

 \* \param[in] idx The index where the element is located. \* \return A reference to the element located an \p idx.

 \* \param[in] idx The index where the element is located. \* \return A reference to the element located an \p idx.

constexpr reference operator[](index\_type idx) **const**;

\* \return A pointer to the data managed by the span.

\* Obtain an iterator pointing to the first element in the span.

\* \return An iterator pointing to the first element in the span.

\* \return An iterator pointing to the position after the last

\* Obtain a constant iterator pointing to the first element in the

\* \return A constant iterator pointing to the first element in the

\* Obtain a constant iterator pointing to the position after the last

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

\* Obtain an iterator pointing to the position after the last element

constexpr reference at(index\_type idx) **const**;

\* Access the data of the span directly.

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

49 of 50

// data access

// iterators

constexpr bool empty() **const**;

\* Access the element at \p idx.

\* Access the element at \p idx.

constexpr pointer data() **const**;

iterator begin() **const**;

iterator end() **const**;

span.

span.

const\_iterator cbegin() **const**;

element in the span.

in the span.

element in the span.

// element access

\* \return A constant iterator pointing to the position after the

\* Obtain a reverse iterator pointing to the first element in the

\* Obtain a reverse iterator pointing to the position after the last

\* Obtain a constant reverse iterator pointing to the first element

 \* Obtain a constant reverse iterator pointing to the position after the last element in the reversed span (i.e. before the fist

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

reversed span (i.e. the last element in the non-reversed span).

element in the reversed span (i.e. before the fist element in

in the reversed span (i.e. the last element in the non-reversed

last element in the span.

const\_iterator cend() **const**;

\* \return A reverse iterator.

\* \return A reverse iterator.

reverse\_iterator rend() **const**;

span).

reverse\_iterator rbegin() **const**;

the non-reversed span).

\* \return A constant reverse iterator.

const\_reverse\_iterator crbegin() **const**;

\* \return A constant reverse iterator.

const\_reverse\_iterator crend() **const**;

element in the non-reversed span).

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

}

50 of 50