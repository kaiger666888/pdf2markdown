**Document Title** Requirements on Cryptography

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

• Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 889

**Document Status** Final

**Part of Standard Release** 17-10

2017-10-27 17-10

1 of 14

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 14

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Requirements Specification](#page-5-0) 6

[4 Requirements Tracing](#page-11-0) 12

[5 References](#page-13-0) 14

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

[3.1 Functional Overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2 Crypto Stack](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 14

<span id="page-3-0"></span>**1 Scope of Document**

Platform.

4 of 14

This document specifies requirements on the Crypto Stack of the AUTOSAR Adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 14

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-13-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-13-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-5-0"></span>**3 Requirements Specification**

The AUTOSAR Adaptive Platform provides functionality to perform cryptographic op-

<span id="page-5-3"></span>**[RS\_CRYPTO\_02001] The Crypto Stack shall conceal symmetric keys from the**

There shall be no interfaces for the users to work with symmetric key values

If symmetric key values are available in the application at runtime it increases

There shall be no interfaces for the users to work with asymmetric private key values directly. The asymmetric private key values shall be addressed via

Asymmetric private key values shall only be exported in a secure format.

If asymmetric private key values are available in the application at runtime it increases the risk of key compromise. If asymmetric private key values are stored in the application, centralized key management (e.g. renewal) is hard.

directly. The symmetric key values shall be addressed via identifiers.

the risk of key compromise. If symmetric key values are stored in the application, centralized key management (e.g. renewal) is hard.

Symmetric key values shall only be exported in a secure format.

<span id="page-5-4"></span>**[RS\_CRYPTO\_02002] The Crypto Stack shall conceal asymmetric private keys**

<span id="page-5-5"></span>**[RS\_CRYPTO\_02101] The Crypto Stack shall support a primitive to generate**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

erations by using standardized interfaces and associated modeling.

<span id="page-5-1"></span>**3.1 Functional Overview**

<span id="page-5-2"></span>**3.2 Crypto Stack**

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00330\)](#page-11-1)*

**from the users** d

*Description:*

*Rationale:*

*Supporting*

6 of 14

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00330\)](#page-11-1)*

*Type:* draft

**cryptographic key material** d

*Type:* draft

identifiers.

**users** d

*Description:*

*Rationale:*

*Supporting*

*Description:* The Crypto Stack shall support creating cryptographic keys without getting

<span id="page-6-1"></span>**[RS\_CRYPTO\_02102] The Crypto Stack shall prevent keys from being used in**

<span id="page-6-2"></span>**[RS\_CRYPTO\_02103] The Crypto Stack shall support a primitive to derive cryp-**

*Description:* The Crypto Stack shall support deriving cryptographic keys using a well-defined

<span id="page-6-3"></span>**[RS\_CRYPTO\_02104] The Crypto Stack shall support a primitive to exchange**

*Description:* The Crypto Stack shall support exchanging cryptographic keys without getting

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

*Rationale:* Generating multiple well-defined symmetric keys from a base key

algorithm from a base key without getting access to the plain key material.

The Crypto Stack should detect and prevent use of keys with incompatible algorithms. Keys managed by the Crypto Stack shall be associated with information to detect and prevent use with conflicting or privileged operations.

Protect against unauthorized or incompatible operations that jeapardize confidentiality and integrity of key material (information leakage, key conjuring,

access to the plain key material.

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00330,](#page-11-1) [RS\\_Main\\_00514\)](#page-12-0)*

API logic attacks).

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00330,](#page-11-1) [RS\\_Main\\_00514\)](#page-12-0)*

<span id="page-6-0"></span>c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00330,](#page-11-1) [RS\\_Main\\_00514\)](#page-12-0)*

access to the plain key material.

*Rationale:* Key confidentiality

**incompatible or insecure ways** d

c*[\(RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00330\)](#page-11-1)*

**tographic key material from a base key** d

**cryptographic keys with another entity** d

*Rationale:* Establish common secret

*Use Case:* Establish TLS session keys

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

7 of 14

*Supporting*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

**[RS\_CRYPTO\_02105] The Crypto Stack shall support a primitive to import and**

*Description:* The Crypto Stack shall support importing and exporting cryptographic keys without getting access to the plain key material.

*Rationale:* Support secure distribution of keys from a backend system and/or migration or

<span id="page-7-0"></span>**[RS\_CRYPTO\_02201] The Crypto Stack shall provide interfaces to use symmetric**

<span id="page-7-1"></span>**[RS\_CRYPTO\_02202] The Crypto Stack shall provide interfaces to use asymmet-**

<span id="page-7-2"></span>**[RS\_CRYPTO\_02203] The Crypto Stack shall provide interfaces to use message**

*Description:* The Crypto Stack shall support creating and verifying message authentication

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

*Description:* The Crypto Stack shall support encrypting and decrypting data using an algorithm for asymmetric encryption/decryption primitives.

*Description:* The Crypto Stack shall support encrypting and decrypting data using an algorithm for symmetric encryption/decryption primitives.

**export cryptographic keys into or from a local storage** d

backup of keys between systems.

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00330,](#page-11-1) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00150\)](#page-11-3)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Supporting*

8 of 14

*Supporting*

*Rationale:* Encrypted data

**authentication code primitives** d

*Supporting*

**encryption and decryption primitives** d

*Rationale:* Encrypted communication

**ric encryption and decryption primitives** d

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00410\)](#page-11-4)*

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00410\)](#page-11-4)*

*Rationale:* SecOC using MACs to authenticate messages

codes (MAC).

*Supporting*

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00410\)](#page-11-4)*

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00410\)](#page-11-4)*

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00410\)](#page-11-4)*

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00410\)](#page-11-4)*

*Rationale:* Authenticated encrypted communication

**cated symmetric encryption and decryption primitives** d

**nature primitives** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Supporting*

9 of 14

*Supporting*

*Supporting*

**primitives** d

*Supporting*

*Rationale:* Digitally signed updates

*Rationale:* Signature verification

**number generation primitives** d

numbers.

<span id="page-8-0"></span>**[RS\_CRYPTO\_02204] The Crypto Stack shall provide interfaces to use digital sig-**

<span id="page-8-1"></span>**[RS\_CRYPTO\_02205] The Crypto Stack shall provide interfaces to use hashing**

*Description:* The Crypto Stack shall support creating and verifying cryptographic hashes.

<span id="page-8-2"></span>**[RS\_CRYPTO\_02206] The Crypto Stack shall provide interfaces to use random**

*Description:* The Crypto Stack shall support generating cryptographically strong random

*Rationale:* Random numbers are required to generate cryptographic keys, nonces and

<span id="page-8-3"></span>**[RS\_CRYPTO\_02207] The Crypto Stack shall provide interfaces to use authenti-**

— AUTOSAR CONFIDENTIAL —

algorithm for authenticated symmetric encryption/decryption primitives.

Document ID 889: AUTOSAR\_RS\_Crypto

*Description:* The Crypto Stack shall support encrypting and decrypting data using an

other inputs to cryptographic protocols.

*Description:* The Crypto Stack shall support creating and verifying digital signatures.

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00410\)](#page-11-4)*

**files structure** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-11-5)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00410\)](#page-11-4)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00410\)](#page-11-4)*

*Type:* draft

*Dependencies:* – *Use Case:* –

10 of 14

*Supporting*

*Supporting*

**tion** d

*Rationale:* Basic functionality

*Rationale:* Basic functionality

*Rationale:* Basic functionality

*Supporting*

d

<span id="page-9-0"></span>**[RS\_CRYPTO\_02301] The Crypto Stack API shall provide a standardized header**

*Rationale:* The applications code shall be reusable across different implementations of the

<span id="page-9-1"></span>**[RS\_CRYPTO\_02302] The Crypto Stack API shall support a streaming approach**

*Description:* Some primitives are generally used to process large amounts of data. This data may be streamed into the Crypto Stack in multiple smaller pieces.

<span id="page-9-2"></span>**[RS\_CRYPTO\_02303] The Crypto Stack API shall support asynchronous opera-**

*Description:* Some primitives may take a long time to complete and thus completion may be

<span id="page-9-3"></span>**[RS\_CRYPTO\_02401] The Crypto Stack shall support utilizing multiple concrete**

*Description:* Some selected primitives may be implemented in software and/or hardware.

— AUTOSAR CONFIDENTIAL —

Both implementations shall be usable side-by-side in a concurrent fashion.

Document ID 889: AUTOSAR\_RS\_Crypto

communicated in an asynchronous fashion.

**implementations of cryptographic algorithms concurrently** d

*Description:* The application shall use standardized header files to abstract from the

underlying implementation and platform.

AUTOSAR Adaptive platform.

*Supporting*

**of requests** d

*Supporting*

d

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00200\)](#page-11-6)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00330\)](#page-11-1)*

c*[\(RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00330\)](#page-11-1)*

**access to keys and requests** d

*Use Case:*

*Supporting*

*Description:*

*Supporting*

11 of 14

*Rationale:* Basic functionality

c*[\(RS\\_Main\\_00445,](#page-11-2) [RS\\_Main\\_00514,](#page-12-0) [RS\\_Main\\_00410\)](#page-11-4)*

assigning priorities to requests.

<span id="page-10-0"></span>**[RS\_CRYPTO\_02402] The Crypto Stack shall support prioritizing the processing**

*Description:* Accessing specific functionality can lead to contention that shall be resolved by

<span id="page-10-1"></span>**[RS\_CRYPTO\_02403] The Crypto Stack shall support isolating keys and requests**

*Description:* In a multi-tenant scenario the Crypto Stack shall implement an individual logical view of available keys and active operations for each tenant.

<span id="page-10-2"></span>**[RS\_CRYPTO\_02404] The Crypto Stack shall support constraining the usage and**

— AUTOSAR CONFIDENTIAL —

(error injection, timing side-channels, ..).

information provided by IAM.

A application using the Crypto Stack should not be able to observe or

manipulate the list of active keys and crypto operations of another application

In a multi-tenant scenario the Crypto Stack shall enforce per-tenant usage and

Document ID 889: AUTOSAR\_RS\_Crypto

access constraints based on security policies and per-tenant access

[\[RS\\_CRYPTO\\_02301\]](#page-9-0)

[\[RS\\_CRYPTO\\_02105\]](#page-6-0)

[\[RS\\_CRYPTO\\_02402\]](#page-10-0)

[\[RS\\_CRYPTO\\_02001\]](#page-5-3) [\[RS\\_CRYPTO\\_02002\]](#page-5-4) [\[RS\\_CRYPTO\\_02101\]](#page-5-5) [\[RS\\_CRYPTO\\_02102\]](#page-6-1) [\[RS\\_CRYPTO\\_02103\]](#page-6-2) [\[RS\\_CRYPTO\\_02104\]](#page-6-3) [\[RS\\_CRYPTO\\_02105\]](#page-6-0) [\[RS\\_CRYPTO\\_02403\]](#page-10-1) [\[RS\\_CRYPTO\\_02404\]](#page-10-2)

[\[RS\\_CRYPTO\\_02201\]](#page-7-0) [\[RS\\_CRYPTO\\_02202\]](#page-7-1) [\[RS\\_CRYPTO\\_02203\]](#page-7-2) [\[RS\\_CRYPTO\\_02204\]](#page-8-0) [\[RS\\_CRYPTO\\_02205\]](#page-8-1) [\[RS\\_CRYPTO\\_02206\]](#page-8-2) [\[RS\\_CRYPTO\\_02207\]](#page-8-3) [\[RS\\_CRYPTO\\_02302\]](#page-9-1) [\[RS\\_CRYPTO\\_02303\]](#page-9-2) [\[RS\\_CRYPTO\\_02401\]](#page-9-3)

[\[RS\\_CRYPTO\\_02101\]](#page-5-5) [\[RS\\_CRYPTO\\_02103\]](#page-6-2) [\[RS\\_CRYPTO\\_02104\]](#page-6-3) [\[RS\\_CRYPTO\\_02105\]](#page-6-0) [\[RS\\_CRYPTO\\_02201\]](#page-7-0) [\[RS\\_CRYPTO\\_02202\]](#page-7-1) [\[RS\\_CRYPTO\\_02203\]](#page-7-2) [\[RS\\_CRYPTO\\_02204\]](#page-8-0) [\[RS\\_CRYPTO\\_02205\]](#page-8-1) [\[RS\\_CRYPTO\\_02206\]](#page-8-2) [\[RS\\_CRYPTO\\_02207\]](#page-8-3) [\[RS\\_CRYPTO\\_02401\]](#page-9-3)

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-11-0"></span>**4 Requirements Tracing**

of these.

12 of 14

The following table references the features specified in [\[2\]](#page-13-2) and links to the fulfillments

**Feature Description Satisfied by**

interface for communication between Applications

commonly used by Application Software to support

— AUTOSAR CONFIDENTIAL —

reallocation of AUTOSAR Application Software

<span id="page-11-5"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-11-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-11-6"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

<span id="page-11-4"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

<span id="page-11-2"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

crypto-specific HW and SW

<span id="page-11-1"></span>**[RS\_Main\_00330]** AUTOSAR shall support the principle of information hiding

> [\[RS\\_CRYPTO\\_02101\]](#page-5-5) [\[RS\\_CRYPTO\\_02102\]](#page-6-1) [\[RS\\_CRYPTO\\_02103\]](#page-6-2) [\[RS\\_CRYPTO\\_02104\]](#page-6-3) [\[RS\\_CRYPTO\\_02105\]](#page-6-0) [\[RS\\_CRYPTO\\_02201\]](#page-7-0) [\[RS\\_CRYPTO\\_02202\]](#page-7-1) [\[RS\\_CRYPTO\\_02203\]](#page-7-2) [\[RS\\_CRYPTO\\_02204\]](#page-8-0) [\[RS\\_CRYPTO\\_02205\]](#page-8-1) [\[RS\\_CRYPTO\\_02206\]](#page-8-2) [\[RS\\_CRYPTO\\_02207\]](#page-8-3) [\[RS\\_CRYPTO\\_02401\]](#page-9-3) [\[RS\\_CRYPTO\\_02403\]](#page-10-1) [\[RS\\_CRYPTO\\_02404\]](#page-10-2)

<span id="page-12-0"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

13 of 14

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-13-0"></span>**5 References**

<span id="page-13-1"></span>[1] System Template

14 of 14

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

AUTOSAR\_TPS\_SystemTemplate

<span id="page-13-2"></span>[2] Requirements on AUTOSAR Features

AUTOSAR\_RS\_Features