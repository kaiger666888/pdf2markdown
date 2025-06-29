**Document Title** Requirements on Cryptography

**Document Change History**

• No content changes

• No content changes

• Updated (req. text): [\[RS\\_CRYPTO\\_02209\]](#page-19-0)

[RS\_CRYPTO\_02406]

[\[RS\\_CRYPTO\\_02201\]](#page-16-0)

• Removed:

• Updated:

5

1 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

• Editorial changes and rephrasing

• Updated (upward traceability): [\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02008\]](#page-10-0) [\[RS\\_CRYPTO\\_02009\]](#page-11-0) [\[RS\\_CRYPTO\\_02106\]](#page-12-0) [\[RS\\_CRYPTO\\_02113\]](#page-15-0)

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 889

4

• Removed:

• Updated:

[RS\_CRYPTO\_02114] [RS\_CRYPTO\_02311] [RS\_CRYPTO\_02404]

[\[RS\\_CRYPTO\\_02009\]](#page-11-0) [\[RS\\_CRYPTO\\_02110\]](#page-14-0)

rationale (Updated : [\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02002\]](#page-7-1) [\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02005\]](#page-9-0) [\[RS\\_CRYPTO\\_02007\]](#page-10-1) [\[RS\\_CRYPTO\\_02009\]](#page-11-0) [\[RS\\_CRYPTO\\_02109\]](#page-14-1) [\[RS\\_CRYPTO\\_02116\]](#page-16-1) [\[RS\\_CRYPTO\\_02202\]](#page-17-0) [\[RS\\_CRYPTO\\_02206\]](#page-18-0))

• Editorial changes and rephrasing

• Improved requirements description and

• Removed : [RS\_CRYPTO\_02303] and

• Updated : [\[RS\\_CRYPTO\\_02006\]](#page-9-1)

• Existing requirements are corrected

• Additional requirements are added

[RS\_CRYPTO\_02402]

• Initial release

2 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-2) 8

[5 Requirements Tracing](#page-24-0) 25

[6 References](#page-26-0) 27

[A Change history of AUTOSAR traceable items](#page-27-0) 28

4 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

[lease R23-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [A.1.1 Added Requirements in R23-11](#page-27-2) . . . . . . . . . . . . . . . . . 28 [A.1.2 Changed Requirements in R23-11](#page-27-3) . . . . . . . . . . . . . . . . 28 [A.1.3 Deleted Requirements in R23-11](#page-27-4) . . . . . . . . . . . . . . . . . 28

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-27-1)

[4.1 Functional Overview](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.3 Non-Functional Requirements](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

Platform.

This document specifies requirements on the Crypto Stack of the AUTOSAR Adaptive

5 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-5-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-26-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-26-1), chapter Support

6 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR TR Glossary.

HSM Hardware Software Module PKI Public Key Infrastructure SHE Secure Hardware Extension TPM Trusted Platform Module

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to RS\_Cryptography

**Table 3.1: Acronyms and Abbreviations**

7 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-7-2"></span>**4 Requirements Specification**

The AUTOSAR Adaptive Platform provides functionality to perform cryptographic op-

<span id="page-7-0"></span>**[RS\_CRYPTO\_02001]**{DRAFT} **The Crypto Stack shall conceal symmetric keys**

<span id="page-7-1"></span>**[RS\_CRYPTO\_02002]**{DRAFT}**The Crypto Stack shall conceal asymmetric private**

8 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

There shall be no interfaces for the users to directly extract symmetric key values. Keys shall be addressed via identifiers by the users, preventing the key

If symmetric key values are available in the application at runtime it increases

There shall be no interfaces for the users to directly extract asymmetric private key values. Keys shall be addressed via identifiers by the users, preventing the

If asymmetric private key values are available in the application at runtime it increases the risk of key compromise. If asymmetric private key values are stored in the application, centralized key management (e.g. renewal) is hard.

the risk of key compromise. If symmetric key values are stored in the application, centralized key management (e.g. renewal) is hard.

erations by using standardized interfaces and associated modeling.

*Use Case:* Keys are stored in HSMs and never exposed in plain text.

*Use Case:* Keys are stored in HSMs and never exposed in plain text.

<span id="page-7-3"></span>**4.1 Functional Overview**

<span id="page-7-4"></span>**4.2 Functional Requirements**

–

–

values disclosure.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00170\)](#page-24-2)*

key values disclosure.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00170\)](#page-24-2)*

**from the users** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

**keys from the users** d

*Dependencies:* –

<span id="page-8-0"></span>**[RS\_CRYPTO\_02003]**{DRAFT} **The Crypto Stack shall support management of**

handling of session/ephemeral keys during their lifetime.

<span id="page-8-1"></span>**[RS\_CRYPTO\_02004]**{DRAFT} **The Crypto Stack shall support secure storage of**

including but not limited to the following items:

• Algorithm-specific Domain Parameters • Symmetric or asymmetric Signatures

• Secret, Private and Public Keys

• Certificate Signing Requests

• Certificate Revocation Lists

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00170\)](#page-24-2)*

• Certificates and Certificate Chains

• Password Hashes

• Secret Seeds

The Crypto Stack shall support secure storage of cryptographic artifacts,

Correspondent protection measures should be applied to each artifact

according to its type: confidentiality, integrity, authenticity.

9 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

Some cryptographic keys are only used for a single message or communication session. These keys are referred to as "session keys" (usually for short-term symmetric keys) or "ephemeral keys" (for ephemeral public/private keys in asymmetric key-agreement protocols). The Crypto Stack shall support secure

The session/ephemeral keys are required for secure implementation of multiple cryptographic protocols. Session/ephemeral keys should not occupy persistent

**non-persistent session/ephemeral keys during their lifetime** d

slots due to their transient nature.

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* – *Use Case:* –

**cryptographic artifacts** d

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Rationale:* Basic functionality.

–

*Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-9-0"></span>**[RS\_CRYPTO\_02005]**{DRAFT} **The Crypto Stack shall support unique identifica-**

<span id="page-9-1"></span>**[RS\_CRYPTO\_02006]**{DRAFT} **The Crypto Stack shall support a version control mechanism and distinguish "versions" and "origin sources" of cryptographic**

information shall include "version number" and "origin source".

number in order to simplify their versions identification.

*Use Case:* A key slot owner application may use the version information of an owned

10 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

identify each cryptographic object saved in an ECU Key Storage.

to import/inject again some outdated/compromised and already

uniqueness should be global.

revoked/substituted object.

object in it's business logic.

*Dependencies:* RS\_CRYPTO\_02005

–

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514\)](#page-25-0)*

At least the unique identification of cryptographic objects is required for

definition of dependencies between different objects. Also the unique identifiers can be used for general searching of concrete instances and prevention of

The Crypto Stack shall apply a version control mechanism during saving of any cryptographic object. Also it shall provide interfaces for observing version information of any saveable or exportable cryptographic object. At least this

The information about an object's version should stay actual after provisioning of the object to different ECUs, where it may be kept together with objects obtained from other sources. But a host/ECU that produced an object can ensure uniqueness and sequential order of the "version number" only in its own scope. Therefore additional attribute "origin source" is required and scope of its

**Note:** A few logically related objects of different types and generated together (like private and public keys of a single key-pair) must have common version

**Note:** Combination of the global uniqueness of the "origin source" and the local uniqueness of the "version number" (in scope of the source) together means that the version information uniquely identifies the object of specific type. It means that the version information together with the object type uniquely

The Crypto Stack should prevent the "repetition attacks", when an attacker tries

*Description:* The Crypto Stack shall assign and keep a unique identifier to any produced cryptographic artifact that can be saved or exported.

**tion of cryptographic objects** d

duplication.

–

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514\)](#page-25-0)*

*Rationale:*

*Supporting Material:*

**objects** d

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

<span id="page-10-1"></span>**[RS\_CRYPTO\_02007]**{DRAFT} **The Crypto Stack shall provide means for secure**

The "secret seed" can represent some key material that cannot be directly loaded to a key input of some transformation, but it is used for derivation of concrete "slave" keys. Also the secret seed can be used for loading to a "non-key" input (like salt / nonce / initialization vector) of some cryptographic transformation, but specific application can need to keep it in secret too. For such secret objects the Crypto Stack shall support protection measures similar

Disclosure of the secret seeds can lead to compromising of whole crypto

The Crypto Stack shall keep the usage restriction information together with correspondent key or secret seed object and use this information every time, when an application tries to load the object to specific transformation context. The allowed usage scope should specify a list of cryptographic transformation

The restriction of allowed usage of keys/seeds on the platform level prevents their inappropriate usage by untrusted or compromised applications. In such way, simple "cryptography restriction services" (like "encrypt only", "decrypt only", "verify only", etc.) can be provided without implementation of dedicated services, but just via granting restricted usage access to correspondent keys.

<span id="page-10-0"></span>**[RS\_CRYPTO\_02008]**{DRAFT} **The Crypto Stack shall support restrictions of the**

types that can be executed using this key or seed object.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00170\)](#page-24-2)*

11 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Description:* The Crypto stack shall provide interfaces for saving, loading, importing and

exporting of secret seeds.

to the keys.

protocol.

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

–

**allowed usage scope for keys and "secret seeds"** d

**handling of "secret seeds"** d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

<span id="page-11-0"></span>**[RS\_CRYPTO\_02009]**{DRAFT} **The Crypto stack shall support separation of ap-**

Adaptive applications should have exclusive access to cryptogaphic object slots. Applications can execute saving and erasing of key slot content.

If the slot type is "machine", the configured application acts only as

The slot type "application" allows only the configured application to use the slot

"key-manager", while stack services will be allowed to use the slot content (e.g.

If two or more applications have the right to update some key slot, then each of them cannot trust to the key slot content, because potentially the content can

**plications" access rights for each cryptographic object slot** d

be updated by a compromised application.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00170\)](#page-24-2)*

*Use Case:* Some Key Management application can be in charge of updating "machine"

<span id="page-11-1"></span>**[RS\_CRYPTO\_02101]**{DRAFT} **The Crypto Stack shall provide interfaces to gen-**

<span id="page-11-2"></span>**[RS\_CRYPTO\_02102]**{DRAFT} **The Crypto Stack shall prevent keys from being**

12 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

The Crypto Stack should detect and prevent use of keys with incompatible algorithms. Keys managed by the Crypto Stack shall be associated with information to detect and prevent use with conflicting or privileged operations.

Protect against unauthorized or incompatible operations that jeapardize confidentiality and integrity of key material (information leakage, key conjuring,

*Description:* The Crypto Stack shall support creating cryptographic keys without getting

contents.

*Dependencies:* RS\_CRYPTO\_02008

–

*Rationale:* Key confidentiality

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

**used in incompatible or insecure ways** d

API logic attacks).

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

for SecOC, TLS).

type platform keys.

**erate cryptographic keys for all supported primitives** d

access to the plain key material.

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-12-2"></span>**[RS\_CRYPTO\_02103]**{DRAFT}**The Crypto Stack shall support primitives to derive**

*Description:* The Crypto Stack shall support deriving cryptographic keys using a well-defined

<span id="page-12-3"></span>**[RS\_CRYPTO\_02104]**{DRAFT} **The Crypto Stack shall support a primitive to ex-**

*Description:* The Crypto Stack shall support exchanging cryptographic keys without getting

<span id="page-12-1"></span>**[RS\_CRYPTO\_02105]**{DRAFT}**Symmetric keys and asymmetric private keys shall**

*Description:* The crypto stack shall provide interfaces for import and export of symmetric keys and asymmetric private keys in a secure format.

*Rationale:* Support secure distribution of keys from a backend system and/or migration or

<span id="page-12-0"></span>**[RS\_CRYPTO\_02106]**{DRAFT} **The Crypto Stack shall provide interfaces for se-**

5

13 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Rationale:* Passwords are the simplest and widely used method for human users

The Crypto Stack shall support password based key derivation and secure password hashing. Passwords should be processed in a manner preventing

*Rationale:* Generating multiple well-defined symmetric keys from a base key

algorithm from a base key without getting access to the plain key material.

**cryptographic key material from a base key material** d

*Dependencies:* – *Use Case:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Rationale:* Establish common secret

*Use Case:* Establish TLS session keys

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

–

**cure processing of passwords** d

**change cryptographic keys with another entity** d

**be imported and exported in a secure format.** d

access to the plain key material.

backup of keys between systems.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00150\)](#page-24-4)*

their disclosure.

authentication.

*Use Case:* Wrapping / unwrapping keys without exposing the key values.

*Supporting Material:*

4

<span id="page-13-0"></span>**[RS\_CRYPTO\_02107]**{DRAFT} **The Crypto Stack shall support the algorithm**

*Rationale:* Inappropriate usage of a key (including a session key) can lead to leakage of confidential information or other type of compromising.

<span id="page-13-1"></span>**[RS\_CRYPTO\_02108]**{DRAFT} **The Crypto Stack shall provide interfaces for man-**

14 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

Interfaces of the Crypto Stack shall support a possibility to share some

common domain parameters for configuration of different primitive's instances. A single set of domain parameters can be used with different key values. In most cases domain parameters are public configuration attribute of an algorithm, but Crypto Stack API should support the confidential storage of

Most of modern asymmetric cryptographic algorithms use domain parameters, also some symmetric algorithms expects specific configuration parameters. The set of additional parameters required by some algorithm depends from the algorithm only and cannot be predicted in the general primitive's interface.

Interfaces of the Crypto Stack shall support a possibility to provide a full or basic specification of the target cryptographic algorithm for any key generation (symmetric and asymmetric primitives) or key derivation (symmetric primitives

*Dependencies:* – *Use Case:* –

–

*Dependencies:* RS\_CRYPTO\_02102

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00170\)](#page-24-2)*

only) requests.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514\)](#page-25-0)*

domain parameters too.

**agement and usage of algorithm-specific domain parameters** d

**specification in any key generation or derivation request** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Use Case:* –

<span id="page-14-1"></span>**[RS\_CRYPTO\_02109]**{DRAFT} **The Crypto Stack shall support interfaces for a**

A wide range of hardware (e.g. HSM/TPM/SHE based) and/or software based (e.g. encrypted files) can be supported for secure storage and retrieval of different crypto objects (e.g. keys, certificates, digests, etc.). Therefore, a unified Machine-wide access to all these different storage providers abstracts physical details about storage handling and reduces complexity of cooperative

A few trusted applications can have a need to use some keys (or other crypto objects) cooperatively while applications' access rights to the crypto object slots needs to be controlled. A logically centralized crypto object storage

The Crypto Stack shall support allocation of key slots during deployment of an

restrictions of the new key slots should be defined according to the application

The usage restrictions of a session key can be defined only by the application itself. Also the key slot prototype can miss or have only partial specification of the content restriction, in such way providing some flexibility to the application.

Key slot content restrictions and access rights required by the slots owning application depend on the application design and therefore they should be

application owning correspondent key slots. Access rights and content

**unified Machine-wide storage and retrieval of different crypto objects** d

usage of different crypto objects by applications.

handling can facilitate these scenarios conveniently..

<span id="page-14-0"></span>**[RS\_CRYPTO\_02110]**{DRAFT} **The Crypto Stack shall support prototyping of**

supplied as a part of application deployment package.

<span id="page-14-2"></span>**[RS\_CRYPTO\_02111]**{DRAFT} **The Crypto Stack shall provide applications a pos-**

*Description:* Interfaces of the Crypto Stack shall support the possibility to define the allowed usage restrictions of any new generated or derived key.

15 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

**sibility to define usage restrictions of any new generated or derived key** d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Use Case:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

–

–

*Dependencies:* RS\_CRYPTO\_02008

–

**application-exclusive key slot resources** d

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

manifest at the allocation time.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514\)](#page-25-0)*

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

<span id="page-15-1"></span>**[RS\_CRYPTO\_02112]**{DRAFT} **The Crypto Stack shall execute export/import of a**

whole meta information, which should include: • Unique identifier (at least "origin" and "version") • Assigned cryptographic algorithm specification

• Allowed usage restrictions

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

generated/imported object.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00170\)](#page-24-2)*

should be impossible.

lead to security risks.

**of the exportability property of a key object** d

system.

–

object and optionally can be encrypted.

*Rationale:* The whole key's meta information is required for its correct application.

<span id="page-15-0"></span>**[RS\_CRYPTO\_02113]**{DRAFT} **The Crypto Stack interfaces shall support control**

shall have possibility to restrict the exportability property of the

*Rationale:* Unauthorized export of a key (even in encrypted form) can compromise the

<span id="page-15-2"></span>**[RS\_CRYPTO\_02115]**{DRAFT} **The Crypto Stack shall enforce assigning required**

5

16 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

**domain parameters to a key in its generation or derivation procedure** d

The Crypto Stack shall execute export/import of a key object together with its

These information must be part of integrity control of the exported/imported key

Owner application executing generation or importing of a cryptographic object

If some cryptographic algorithm requires specification of domain parameters then key generation or key derivation procedures producing key for this algorithm shall enforce direct specification of the domain parameters for the target key. Changing of the domain parameters assigned to an existing key

The Crypto Stack implementation may provide some well-known domain parameters specified in some standards via their standardized names.

For some asymmetric algorithms specification of a key is possible only in context of concrete domain parameters. Usage of a single (symmetric or asymmetric) key together with different domain parameters of its algorithm can

**key value together with its meta information** d

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

–

4

<span id="page-16-1"></span>**[RS\_CRYPTO\_02116]**{DRAFT} **The Crypto Stack shall support version control of**

*Rationale:* The basic version control logic must be implemented by the Crypto Stack to enable rollback protection in a transparent way for applications.

<span id="page-16-0"></span>**[RS\_CRYPTO\_02201]**{DRAFT} **The Crypto Stack shall provide interfaces to use**

17 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Description:* The Crypto Stack shall support encrypting and decrypting data using an algorithm for symmetric encryption/decryption primitives.

A key slot shall allow to define a source of keys and switch on the version control mechanism for this key slot content. The Crypto Stack shall allow saving of a new key object into a key slot with enabled version control, only if the key version will be increased and the source is matching. The version control mechanism must keep the version of the last key saved in the slot even

*Dependencies:* – *Use Case:* –

–

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514\)](#page-25-0)*

**key objects kept in the Key Storage** d

–

c*[\(RS\\_Main\\_00150,](#page-24-4) [RS\\_Main\\_00514\)](#page-25-0)*

*Rationale:* Encrypted data

–

after erasing of the key value.

*Dependencies:* RS\_CRYPTO\_02109, RS\_CRYPTO\_02110

**symmetric encryption and decryption primitives** d

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

<span id="page-17-0"></span>**[RS\_CRYPTO\_02202]**{DRAFT} **The Crypto Stack shall provide interfaces to use**

While encryption/decryption of bulk data (long messages) should be done using symmetric-key algorithms for efficiency reasons, the Crypto Stack supports also asymmetric encryption/decryption primitives required by special use cases that apply asymmetric encryption/deception on messages of short

length and to facilitate implementing standards that include hybrid

<span id="page-17-1"></span>**[RS\_CRYPTO\_02203]**{DRAFT} **The Crypto Stack shall provide interfaces to use**

*Description:* The Crypto Stack shall support creating and verifying message authentication

<span id="page-17-2"></span>**[RS\_CRYPTO\_02204]**{DRAFT} **The Crypto Stack shall provide interfaces to use**

18 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Description:* The Crypto Stack shall support creating and verifying digital signatures.

*Description:* The Crypto Stack shall support encrypting and decrypting data using an

**asymmetric encryption and decryption primitives** d

asymmetric algorithm.

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

*Rationale:* SecOC using MACs to authenticate messages

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

encryption/decryption schemes.

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Supporting Material:*

–

–

*Rationale:* Digitally signed updates

–

**digital signature primitives** d

**message authentication code primitives** d

codes (MAC).

<span id="page-18-1"></span>**[RS\_CRYPTO\_02205]**{DRAFT} **The Crypto Stack shall provide interfaces to use**

<span id="page-18-0"></span>**[RS\_CRYPTO\_02206]**{DRAFT} **The Crypto Stack shall provide interfaces to con-**

*Description:* The Crypto Stack shall support generating cryptographically strong random

*Rationale:* Random numbers are required to generate cryptographic keys, nonces and

*Use Case:* Once configured, random number generator is used by different primitives.

<span id="page-18-2"></span>**[RS\_CRYPTO\_02207]**{DRAFT} **The Crypto Stack shall provide interfaces to use**

<span id="page-18-3"></span>**[RS\_CRYPTO\_02208]**{DRAFT} **The Crypto Stack shall provide interfaces to use**

5

19 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

algorithm for authenticated symmetric encryption/decryption primitives.

The Crypto Stack shall support symmetric authenticated encrypting/decrypting or wrapping/unwrapping of key values unavailable for applications in a plain

*Description:* The Crypto Stack shall support encrypting and decrypting data using an

other inputs to cryptographic protocols.

**authenticated symmetric encryption and decryption primitives** d

*Description:* The Crypto Stack shall support creating and verifying cryptographic hashes.

**hashing primitives** d

*Dependencies:* – *Use Case:* –

*Dependencies:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*Supporting Material:*

*Rationale:* Signature verification

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

*Dependencies:* RS\_CRYPTO\_02001, RS\_CRYPTO\_02002

**figure and use random number generation** d

numbers.

*Rationale:* Authenticated encrypted data

–

**symmetric key wrapping primitives** d

form. *Rationale:* Secure keys transportation.

–

4

<span id="page-19-0"></span>**[RS\_CRYPTO\_02209]**{DRAFT} **The Crypto Stack shall provide interfaces to use**

*Description:* The Crypto Stack shall support asymmetric key encapsulation mechanism for

<span id="page-19-1"></span>**[RS\_CRYPTO\_02301]**{DRAFT} **The Crypto Stack API shall provide a standardized**

*Rationale:* The applications code shall be reusable across different implementations of the

<span id="page-19-2"></span>**[RS\_CRYPTO\_02302]**{DRAFT} **The Crypto Stack API shall support a streaming**

*Description:* Some primitives are generally used to process large amounts of data. This data may be streamed into the Crypto Stack in multiple smaller pieces.

20 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Description:* The application shall use standardized header files to abstract from the

underlying implementation and platform.

AUTOSAR Adaptive platform.

*Use Case:* Export/Import of key material.

**asymmetric key encapsulation primitives** d

*Rationale:* Secure keys transportation.

*Use Case:* Export/Import of key material.

–

–

*Rationale:* Basic functionality

–

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

c*[\(RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-3)*

secure transportation of key values.

*Dependencies:* RS\_CRYPTO\_02001, RS\_CRYPTO\_02002, RS\_CRYPTO\_02208

–

*Supporting Material:*

*Supporting Material:*

**header files structure** d

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00060\)](#page-24-5)*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00410\)](#page-24-3)*

*Supporting Material:*

**approach** d

*Supporting Material:*

<span id="page-20-1"></span>**[RS\_CRYPTO\_02304]**{DRAFT} **The Crypto Stack API should support the possibility to move a state of a "counter mode" stream cipher to a random position**

*Rationale:* Basic functionality, e.g. it is required for "on-the-fly" encryption/decryption of a

<span id="page-20-2"></span>**[RS\_CRYPTO\_02305]**{DRAFT} **The Crypto Stack design shall separate crypto-**

<span id="page-20-0"></span>**[RS\_CRYPTO\_02306]**{DRAFT} **The Crypto Stack shall support integration with a**

*Rationale:* PKI is a widely used modern mean to facilitate the secure electronic transfer of

5

21 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

The Crypto Stack interfaces providing cryptographic transformations should be logically separated from interfaces providing access control to key slots of the

The key access functionality supposes interaction with the IAM framework, but the cryptography implementation independent from this. Therefore separation of these two functional sub-domains simplifies implementation, support and

Each of these sub-domains can be upgraded independently from another one.

The Crypto Stack shall support integration with a Public Key Infrastructure (PKI). For this reason it shall provide interfaces for at least: certificate parsing and verification, validation of certificate chains, creation of Certificate Signing Requests (CSR), storing and updating Certificate Revocation Lists (CRL) and Delta CRLs for following usage by the stack, certificate validation via the Online Certificate Status Protocol (OCSP), ordering and transmission of certificates in certificate chains (full or partial), updating a defined set of root certificates.

information between untrusted parties for a range of network activities.

their states to random positions directly.

large data storage.

permanent Key Storage.

extending of the whole Crypto Stack.

–

**graphic API from key access API** d

–

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514\)](#page-25-0)*

**Public Key Infrastructure (PKI)** d

The Crypto Stack API should support the possibility to utilize the especial benefit of stream ciphers in the "counter mode" (like CTR or GCM) to move

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00410\)](#page-24-3)*

4

<span id="page-21-1"></span>**[RS\_CRYPTO\_02307]**{DRAFT} **The Crypto Stack design shall separate crypto-**

*Description:* The Crypto Stack interfaces providing cryptographic transformations should be

<span id="page-21-0"></span>**[RS\_CRYPTO\_02308]**{DRAFT} **The Crypto Stack shall support a unified crypto-**

*Rationale:* Introduction of the unified naming convention allows to enable development of

22 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

utilization of isolated private/secret contexts.

**graphic primitives naming convention, common for all suppliers** d

portable application source code.

c*[\(RS\\_Main\\_00060,](#page-24-5) [RS\\_Main\\_00150,](#page-24-4) [RS\\_Main\\_00410\)](#page-24-3)*

logically separated from interfaces providing PKI related functionality.

key-less or public key cryptographic transformations, i.e. it doesn't need

The Crypto Stack should provide interfaces for mapping of unified (Crypto Stack supplier independent) cryptographic primitives' names to some supplier

Main responsibility of the PKI functional domain is parsing and production of data structures in specific formats. Functionally, the PKI is a "consumer" of a cryptography implementation, and main functionality of the client-side PKI uses

Each of these sub-domains can be upgraded independently from another one.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

–

c*[\(RS\\_Main\\_00060,](#page-24-5) [RS\\_Main\\_00514\)](#page-25-0)*

–

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00514\)](#page-25-0)*

–

specific ones.

**graphic API from the PKI API** d

<span id="page-22-0"></span>**[RS\_CRYPTO\_02309]**{DRAFT} **The Crypto Stack API shall support the run-time**

available after some "handshake" protocol execution only.

<span id="page-22-1"></span>**[RS\_CRYPTO\_02401]**{DRAFT} **The Crypto Stack should support a joint usage of multiple back-end cryptography providers including ones with non-extractable**

implement the concept of non-extractable keys (HSMs/TPMs).

<span id="page-22-2"></span>**[RS\_CRYPTO\_02403]**{DRAFT} **The Crypto Stack shall support isolating keys and**

*Description:* In a multi-tenant scenario the Crypto Stack shall implement an individual logical

23 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

(error injection, timing side-channels, etc.).

view of available session keys and active operations for each tenant.

A application using the Crypto Stack should not be able to observe or

manipulate the list of active keys and crypto operations of another application

*Rationale:* Single ECU can have a few different HSMs/TPMs and additional software

cryptographic primitives and find out all their properties at run-time.

In some use cases an application may not know in advance which concrete primitive it will use for data processing. For example this information can stay

Also the possibility to observe properties of currently used object or context is

The Crypto Stack interfaces should support simultaneous cooperative usage of multiple software or hardware based cryptography implementations, which can

implementation of cryptography for usage in different application domains.

*Description:* A consumer application should have a possibility to select concrete

very useful for the application debugging.

**configurable usage style** d

*Rationale:*

*Supporting Material:*

**keys** d

*Description:*

*Supporting Material:*

**requests** d

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00410\)](#page-24-3)*

–

–

–

c*[\(RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00445\)](#page-24-1)*

c*[\(RS\\_Main\\_00410,](#page-24-3) [RS\\_Main\\_00445,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

<span id="page-23-2"></span>**[RS\_CRYPTO\_02405]**{DRAFT} **The Crypto Stack shall support the key slots iden-**

*Description:* The Crypto Stack shall support some type of unique logical key slot identifiers

<span id="page-23-1"></span>**[RS\_CRYPTO\_02310]**{DRAFT} **The Crypto Stack API shall support an efficient**

24 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

The Crypto Stack should deliver comprehensive information about an error state what was detected. This information should be enough to recognize the error conditions and make decision how to recover from the error state and continue execution. The delivering mechanism should be convenient for applications' developers and satisfy the Autosar AP C++14 Coding Guidelines.

Note: The error states are not expected to be seen in normal program

Application needs some simple identification mechanism of logical key slots that is independent from the deployment results, so that these slots identifiers

definable by application designers/developers.

can be directly defined in the executable code.

**tification in a way independent from a concrete deployment** d

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00060\)](#page-24-5)*

*Dependencies:* – *Use Case:* –

–

c*[\(RS\\_Main\\_00060,](#page-24-5) [RS\\_Main\\_00150,](#page-24-4) [RS\\_Main\\_00410\)](#page-24-3)*

<span id="page-23-0"></span>**4.3 Non-Functional Requirements**

**mechanism of error states notification** d

execution.

*Rationale:* Basic functionality.

–

[\[RS\\_CRYPTO\\_02301\]](#page-19-1) [\[RS\\_CRYPTO\\_02306\]](#page-20-0) [\[RS\\_CRYPTO\\_02308\]](#page-21-0) [\[RS\\_CRYPTO\\_02310\]](#page-23-1)

[\[RS\\_CRYPTO\\_02105\]](#page-12-1) [\[RS\\_CRYPTO\\_02116\]](#page-16-1) [\[RS\\_CRYPTO\\_02308\]](#page-21-0) [\[RS\\_CRYPTO\\_02405\]](#page-23-2)

[\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02002\]](#page-7-1) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02008\]](#page-10-0) [\[RS\\_CRYPTO\\_02009\]](#page-11-0) [\[RS\\_CRYPTO\\_02106\]](#page-12-0)

[\[RS\\_CRYPTO\\_02005\]](#page-9-0) [\[RS\\_CRYPTO\\_02006\]](#page-9-1) [\[RS\\_CRYPTO\\_02008\]](#page-10-0) [\[RS\\_CRYPTO\\_02009\]](#page-11-0) [\[RS\\_CRYPTO\\_02107\]](#page-13-0) [\[RS\\_CRYPTO\\_02109\]](#page-14-1) [\[RS\\_CRYPTO\\_02110\]](#page-14-0) [\[RS\\_CRYPTO\\_02111\]](#page-14-2) [\[RS\\_CRYPTO\\_02112\]](#page-15-1) [\[RS\\_CRYPTO\\_02115\]](#page-15-2) [\[RS\\_CRYPTO\\_02201\]](#page-16-0) [\[RS\\_CRYPTO\\_02202\]](#page-17-0) [\[RS\\_CRYPTO\\_02203\]](#page-17-1) [\[RS\\_CRYPTO\\_02204\]](#page-17-2) [\[RS\\_CRYPTO\\_02205\]](#page-18-1) [\[RS\\_CRYPTO\\_02206\]](#page-18-0) [\[RS\\_CRYPTO\\_02207\]](#page-18-2) [\[RS\\_CRYPTO\\_02208\]](#page-18-3) [\[RS\\_CRYPTO\\_02209\]](#page-19-0) [\[RS\\_CRYPTO\\_02302\]](#page-19-2) [\[RS\\_CRYPTO\\_02304\]](#page-20-1) [\[RS\\_CRYPTO\\_02305\]](#page-20-2) [\[RS\\_CRYPTO\\_02307\]](#page-21-1) [\[RS\\_CRYPTO\\_02308\]](#page-21-0) [\[RS\\_CRYPTO\\_02309\]](#page-22-0) [\[RS\\_CRYPTO\\_02401\]](#page-22-1)

[\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02002\]](#page-7-1) [\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02007\]](#page-10-1) [\[RS\\_CRYPTO\\_02008\]](#page-10-0) [\[RS\\_CRYPTO\\_02009\]](#page-11-0) [\[RS\\_CRYPTO\\_02101\]](#page-11-1) [\[RS\\_CRYPTO\\_02102\]](#page-11-2) [\[RS\\_CRYPTO\\_02103\]](#page-12-2) [\[RS\\_CRYPTO\\_02104\]](#page-12-3) [\[RS\\_CRYPTO\\_02105\]](#page-12-1) [\[RS\\_CRYPTO\\_02106\]](#page-12-0) [\[RS\\_CRYPTO\\_02107\]](#page-13-0) [\[RS\\_CRYPTO\\_02108\]](#page-13-1) [\[RS\\_CRYPTO\\_02109\]](#page-14-1) [\[RS\\_CRYPTO\\_02110\]](#page-14-0) [\[RS\\_CRYPTO\\_02111\]](#page-14-2) [\[RS\\_CRYPTO\\_02112\]](#page-15-1) [\[RS\\_CRYPTO\\_02113\]](#page-15-0) [\[RS\\_CRYPTO\\_02201\]](#page-16-0) [\[RS\\_CRYPTO\\_02202\]](#page-17-0) [\[RS\\_CRYPTO\\_02203\]](#page-17-1) [\[RS\\_CRYPTO\\_02204\]](#page-17-2) [\[RS\\_CRYPTO\\_02205\]](#page-18-1) [\[RS\\_CRYPTO\\_02206\]](#page-18-0) [\[RS\\_CRYPTO\\_02207\]](#page-18-2) [\[RS\\_CRYPTO\\_02208\]](#page-18-3) [\[RS\\_CRYPTO\\_02209\]](#page-19-0) [\[RS\\_CRYPTO\\_02401\]](#page-22-1)

[\[RS\\_CRYPTO\\_02405\]](#page-23-2)

[\[RS\\_CRYPTO\\_02113\]](#page-15-0)

[\[RS\\_CRYPTO\\_02405\]](#page-23-2)

[\[RS\\_CRYPTO\\_02403\]](#page-22-2)

5

25 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-24-0"></span>**5 Requirements Tracing**

<span id="page-24-5"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-24-4"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-24-2"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

<span id="page-24-1"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access

<span id="page-24-3"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

**Requirement Description Satisfied by**

Communication Interface

deployment and reallocation of AUTOSAR Application Software

access to ECU data and services

specifications for routines commonly used by Application Software to support sharing and optimization

to crypto-specific HW and SW

of these.

The following table references the features specified in [\[2\]](#page-26-2) and links to the fulfillments

[\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02005\]](#page-9-0) [\[RS\\_CRYPTO\\_02006\]](#page-9-1) [\[RS\\_CRYPTO\\_02007\]](#page-10-1) [\[RS\\_CRYPTO\\_02008\]](#page-10-0) [\[RS\\_CRYPTO\\_02009\]](#page-11-0) [\[RS\\_CRYPTO\\_02101\]](#page-11-1) [\[RS\\_CRYPTO\\_02102\]](#page-11-2) [\[RS\\_CRYPTO\\_02103\]](#page-12-2) [\[RS\\_CRYPTO\\_02104\]](#page-12-3) [\[RS\\_CRYPTO\\_02105\]](#page-12-1) [\[RS\\_CRYPTO\\_02106\]](#page-12-0) [\[RS\\_CRYPTO\\_02107\]](#page-13-0) [\[RS\\_CRYPTO\\_02108\]](#page-13-1) [\[RS\\_CRYPTO\\_02109\]](#page-14-1) [\[RS\\_CRYPTO\\_02110\]](#page-14-0) [\[RS\\_CRYPTO\\_02111\]](#page-14-2) [\[RS\\_CRYPTO\\_02112\]](#page-15-1) [\[RS\\_CRYPTO\\_02113\]](#page-15-0) [\[RS\\_CRYPTO\\_02115\]](#page-15-2) [\[RS\\_CRYPTO\\_02116\]](#page-16-1) [\[RS\\_CRYPTO\\_02201\]](#page-16-0) [\[RS\\_CRYPTO\\_02202\]](#page-17-0) [\[RS\\_CRYPTO\\_02203\]](#page-17-1) [\[RS\\_CRYPTO\\_02204\]](#page-17-2) [\[RS\\_CRYPTO\\_02205\]](#page-18-1) [\[RS\\_CRYPTO\\_02206\]](#page-18-0) [\[RS\\_CRYPTO\\_02207\]](#page-18-2) [\[RS\\_CRYPTO\\_02208\]](#page-18-3) [\[RS\\_CRYPTO\\_02209\]](#page-19-0) [\[RS\\_CRYPTO\\_02305\]](#page-20-2) [\[RS\\_CRYPTO\\_02306\]](#page-20-0) [\[RS\\_CRYPTO\\_02307\]](#page-21-1) [\[RS\\_CRYPTO\\_02401\]](#page-22-1) [\[RS\\_CRYPTO\\_02403\]](#page-22-2)

4

**Table 5.1: RequirementsTracing**

26 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-25-0"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02002\]](#page-7-1)

**Requirement Description Satisfied by**

<span id="page-26-0"></span>**6 References**

<span id="page-26-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

27 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-26-2"></span>[2] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-27-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**AUTOSAR Release R23-11**

<span id="page-27-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-27-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-27-4"></span>**A.1.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-27-1"></span>**A.1 Traceable item history of this document according to**

28 of 28 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography