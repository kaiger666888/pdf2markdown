**Document Title** Requirements on Cryptography

**Document Change History**

• No content changes

• No content changes

• No content changes

• Updated (req. text): [\[RS\\_CRYPTO\\_02209\]](#page-23-0)

[RS\_CRYPTO\_02406]

[\[RS\\_CRYPTO\\_02201\]](#page-19-0)

• Removed:

• Updated:

5

1 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

• Editorial changes and rephrasing

• Updated (upward traceability): [\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02008\]](#page-11-0) [\[RS\\_CRYPTO\\_02009\]](#page-12-0) [\[RS\\_CRYPTO\\_02106\]](#page-14-0) [\[RS\\_CRYPTO\\_02113\]](#page-18-0)

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 889

4

• Removed:

• Updated:

[RS\_CRYPTO\_02114] [RS\_CRYPTO\_02311] [RS\_CRYPTO\_02404]

[\[RS\\_CRYPTO\\_02009\]](#page-12-0) [\[RS\\_CRYPTO\\_02110\]](#page-16-0)

rationale (Updated : [\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02002\]](#page-7-1) [\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02005\]](#page-9-0) [\[RS\\_CRYPTO\\_02007\]](#page-11-1) [\[RS\\_CRYPTO\\_02009\]](#page-12-0) [\[RS\\_CRYPTO\\_02109\]](#page-16-1) [\[RS\\_CRYPTO\\_02116\]](#page-19-1) [\[RS\\_CRYPTO\\_02202\]](#page-20-0) [\[RS\\_CRYPTO\\_02206\]](#page-21-0))

• Editorial changes and rephrasing

• Improved requirements description and

• Removed : [RS\_CRYPTO\_02303] and

• Updated : [\[RS\\_CRYPTO\\_02006\]](#page-10-0)

• Existing requirements are corrected

• Additional requirements are added

[RS\_CRYPTO\_02402]

• Initial release

2 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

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

3 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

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

[5 Requirements Tracing](#page-29-0) 30

[6 References](#page-31-0) 32

[A Change history of AUTOSAR traceable items](#page-32-0) 33

[lease R24-11](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [A.1.1 Added Requirements in R24-11](#page-32-2) . . . . . . . . . . . . . . . . . 33 [A.1.2 Changed Requirements in R24-11](#page-32-3) . . . . . . . . . . . . . . . . 33 [A.1.3 Deleted Requirements in R24-11](#page-32-4) . . . . . . . . . . . . . . . . . 33

[lease R23-11](#page-32-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [A.2.1 Added Requirements in R23-11](#page-32-6) . . . . . . . . . . . . . . . . . 33 [A.2.2 Changed Requirements in R23-11](#page-32-7) . . . . . . . . . . . . . . . . 33 [A.2.3 Deleted Requirements in R23-11](#page-32-8) . . . . . . . . . . . . . . . . . 33

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-32-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-32-5)

4 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

[4.1 Functional Overview](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.3 Non-Functional Requirements](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29

**Contents**

<span id="page-4-0"></span>**1 Scope of Document**

Platform.

This document specifies requirements on the Crypto Stack of the AUTOSAR Adaptive

5 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-5-0"></span>**2 Conventions to be used**

([\[1\]](#page-31-1)).

Traceability ([\[1\]](#page-31-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

that are not included in the AUTOSAR TR Glossary.

HSM Hardware Software Module PKI Public Key Infrastructure SHE Secure Hardware Extension TPM Trusted Platform Module

**Abbreviation / Acronym: Description:**

The glossary below includes acronyms and abbreviations relevant to RS\_Cryptography

**Table 3.1: Acronyms and Abbreviations**

7 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-7-2"></span>**4 Requirements Specification**

The AUTOSAR Adaptive Platform provides functionality to perform cryptographic op-

<span id="page-7-0"></span>**[RS\_CRYPTO\_02001] The Crypto Stack shall conceal symmetric keys from the**

There shall be no interfaces for the users to directly extract symmetric key values. Keys shall be addressed via identifiers by the users, preventing the key

If symmetric key values are available in the application at runtime it increases

There shall be no interfaces for the users to directly extract asymmetric private key values. Keys shall be addressed via identifiers by the users, preventing the

If asymmetric private key values are available in the application at runtime it increases the risk of key compromise. If asymmetric private key values are stored in the application, centralized key management (e.g. renewal) is hard.

the risk of key compromise. If symmetric key values are stored in the application, centralized key management (e.g. renewal) is hard.

<span id="page-7-1"></span>**[RS\_CRYPTO\_02002] The Crypto Stack shall conceal asymmetric private keys**

5

8 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

erations by using standardized interfaces and associated modeling.

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00170](#page-29-2)

*Use Case:* Keys are stored in HSMs and never exposed in plain text.

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00170](#page-29-2)

*Use Case:* Keys are stored in HSMs and never exposed in plain text.

key values disclosure.

values disclosure.

<span id="page-7-3"></span>**4.1 Functional Overview**

<span id="page-7-4"></span>**4.2 Functional Requirements**

*Status:* DRAFT

–

*Status:* DRAFT

**users**

*Description:*

*Rationale:*

*Supporting Material:*

**from the users**

*Description:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

d

c

d

4

<span id="page-8-0"></span>**[RS\_CRYPTO\_02003] The Crypto Stack shall support management of non-**

handling of session/ephemeral keys during their lifetime.

<span id="page-8-1"></span>**[RS\_CRYPTO\_02004] The Crypto Stack shall support secure storage of crypto-**

The Crypto Stack shall support secure storage of cryptographic artifacts,

5

5

9 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

Some cryptographic keys are only used for a single message or communication session. These keys are referred to as "session keys" (usually for short-term symmetric keys) or "ephemeral keys" (for ephemeral public/private keys in asymmetric key-agreement protocols). The Crypto Stack shall support secure

The session/ephemeral keys are required for secure implementation of multiple cryptographic protocols. Session/ephemeral keys should not occupy persistent

**persistent session/ephemeral keys during their lifetime**

slots due to their transient nature.

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00170](#page-29-2)

• Secret, Private and Public Keys

• Certificate Signing Requests

• Certificate Revocation Lists

• Certificates and Certificate Chains

• Password Hashes • Secret Seeds

including but not limited to the following items:

• Algorithm-specific Domain Parameters • Symmetric or asymmetric Signatures

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

d

*Dependencies:* – *Use Case:* –

**graphic artifacts**

*Description:*

–

*Status:* DRAFT

c

d

–

*Status:* DRAFT

4

according to its type: confidentiality, integrity, authenticity.

<span id="page-9-0"></span>**[RS\_CRYPTO\_02005] The Crypto Stack shall support unique identification of**

*Description:* The Crypto Stack shall assign and keep a unique identifier to any produced cryptographic artifact that can be saved or exported.

10 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

At least the unique identification of cryptographic objects is required for

definition of dependencies between different objects. Also the unique identifiers can be used for general searching of concrete instances and prevention of

*Rationale:* Basic functionality.

–

*Dependencies:* – *Use Case:* –

**cryptographic objects**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514](#page-30-0)

duplication.

–

*Supporting Material:*

c

d

c

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* – 4

Correspondent protection measures should be applied to each artifact

<span id="page-10-0"></span>**[RS\_CRYPTO\_02006] The Crypto Stack shall support a version control mechanism and distinguish "versions" and "origin sources" of cryptographic objects**

information shall include "version number" and "origin source".

number in order to simplify their versions identification.

*Use Case:* A key slot owner application may use the version information of an owned

11 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

identify each cryptographic object saved in an ECU Key Storage.

to import/inject again some outdated/compromised and already

The Crypto Stack shall apply a version control mechanism during saving of any cryptographic object. Also it shall provide interfaces for observing version information of any saveable or exportable cryptographic object. At least this

The information about an object's version should stay actual after provisioning of the object to different ECUs, where it may be kept together with objects obtained from other sources. But a host/ECU that produced an object can ensure uniqueness and sequential order of the "version number" only in its own scope. Therefore additional attribute "origin source" is required and scope of its

**Note:** A few logically related objects of different types and generated together (like private and public keys of a single key-pair) must have common version

**Note:** Combination of the global uniqueness of the "origin source" and the local uniqueness of the "version number" (in scope of the source) together means that the version information uniquely identifies the object of specific type. It means that the version information together with the object type uniquely

The Crypto Stack should prevent the "repetition attacks", when an attacker tries

*Status:* DRAFT

d

*Description:*

*Rationale:*

*Supporting Material:*

c

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514](#page-30-0)

uniqueness should be global.

revoked/substituted object.

object in it's business logic.

*Dependencies:* RS\_CRYPTO\_02005

–

<span id="page-11-1"></span>**[RS\_CRYPTO\_02007] The Crypto Stack shall provide means for secure handling**

*Description:* The Crypto stack shall provide interfaces for saving, loading, importing and

The "secret seed" can represent some key material that cannot be directly loaded to a key input of some transformation, but it is used for derivation of concrete "slave" keys. Also the secret seed can be used for loading to a "non-key" input (like salt / nonce / initialization vector) of some cryptographic transformation, but specific application can need to keep it in secret too. For such secret objects the Crypto Stack shall support protection measures similar

Disclosure of the secret seeds can lead to compromising of whole crypto

<span id="page-11-0"></span>**[RS\_CRYPTO\_02008] The Crypto Stack shall support restrictions of the allowed**

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00170](#page-29-2)

types that can be executed using this key or seed object.

12 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

The Crypto Stack shall keep the usage restriction information together with correspondent key or secret seed object and use this information every time, when an application tries to load the object to specific transformation context. The allowed usage scope should specify a list of cryptographic transformation

The restriction of allowed usage of keys/seeds on the platform level prevents their inappropriate usage by untrusted or compromised applications. In such way, simple "cryptography restriction services" (like "encrypt only", "decrypt only", "verify only", etc.) can be provided without implementation of dedicated services, but just via granting restricted usage access to correspondent keys.

**of "secret seeds"**

d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

–

c

d

*Dependencies:* – *Use Case:* –

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

exporting of secret seeds.

to the keys.

protocol.

**usage scope for keys and "secret seeds"**

–

*Status:* DRAFT

<span id="page-12-0"></span>**[RS\_CRYPTO\_02009] The Crypto stack shall support separation of applications"**

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00170](#page-29-2)

Adaptive applications should have exclusive access to cryptogaphic object slots. Applications can execute saving and erasing of key slot content.

If the slot type is "machine", the configured application acts only as

The slot type "application" allows only the configured application to use the slot

"key-manager", while stack services will be allowed to use the slot content (e.g.

If two or more applications have the right to update some key slot, then each of them cannot trust to the key slot content, because potentially the content can

**access rights for each cryptographic object slot**

contents.

*Dependencies:* RS\_CRYPTO\_02008

–

*Status:* DRAFT

*Rationale:* Key confidentiality

–

*Dependencies:* – *Use Case:* –

*Supporting Material:*

for SecOC, TLS).

type platform keys.

**tographic keys for all supported primitives**

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

access to the plain key material.

be updated by a compromised application.

*Use Case:* Some Key Management application can be in charge of updating "machine"

<span id="page-12-1"></span>**[RS\_CRYPTO\_02101] The Crypto Stack shall provide interfaces to generate cryp-**

*Description:* The Crypto Stack shall support creating cryptographic keys without getting

13 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Status:* DRAFT

d

*Description:*

*Rationale:*

*Supporting Material:*

c

d

c

<span id="page-13-0"></span>**[RS\_CRYPTO\_02102] The Crypto Stack shall prevent keys from being used in**

The Crypto Stack should detect and prevent use of keys with incompatible algorithms. Keys managed by the Crypto Stack shall be associated with information to detect and prevent use with conflicting or privileged operations.

Protect against unauthorized or incompatible operations that jeapardize confidentiality and integrity of key material (information leakage, key conjuring,

<span id="page-13-1"></span>**[RS\_CRYPTO\_02103] The Crypto Stack shall support primitives to derive cryp-**

*Description:* The Crypto Stack shall support deriving cryptographic keys using a well-defined

<span id="page-13-2"></span>**[RS\_CRYPTO\_02104] The Crypto Stack shall support a primitive to exchange**

*Description:* The Crypto Stack shall support exchanging cryptographic keys without getting

5

14 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Rationale:* Generating multiple well-defined symmetric keys from a base key

algorithm from a base key without getting access to the plain key material.

**incompatible or insecure ways** *Status:* DRAFT

d

c

d

c

d

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

API logic attacks).

**tographic key material from a base key material**

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

–

*Status:* DRAFT

–

**cryptographic keys with another entity**

*Rationale:* Establish common secret

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

access to the plain key material.

*Status:* DRAFT

*Dependencies:* – *Use Case:* –

*Dependencies:* –

*Supporting Material:*

4

<span id="page-14-1"></span>**[RS\_CRYPTO\_02105] Symmetric keys and asymmetric private keys shall be im-**

*Description:* The crypto stack shall provide interfaces for import and export of symmetric keys and asymmetric private keys in a secure format.

*Rationale:* Support secure distribution of keys from a backend system and/or migration or

<span id="page-14-0"></span>**[RS\_CRYPTO\_02106] The Crypto Stack shall provide interfaces for secure pro-**

The Crypto Stack shall support password based key derivation and secure password hashing. Passwords should be processed in a manner preventing

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00150](#page-29-4)

backup of keys between systems.

*Use Case:* Wrapping / unwrapping keys without exposing the key values.

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00170](#page-29-2)

*Rationale:* Passwords are the simplest and widely used method for human users

15 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Use Case:* Establish TLS session keys

**ported and exported in a secure format.**

*Status:* DRAFT

–

*Dependencies:* –

**cessing of passwords**

*Status:* DRAFT

their disclosure.

authentication.

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

–

*Supporting Material:*

c

d

c

d

c

<span id="page-15-0"></span>**[RS\_CRYPTO\_02107] The Crypto Stack shall support the algorithm specification**

*Rationale:* Inappropriate usage of a key (including a session key) can lead to leakage of confidential information or other type of compromising.

<span id="page-15-1"></span>**[RS\_CRYPTO\_02108] The Crypto Stack shall provide interfaces for management**

16 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

Interfaces of the Crypto Stack shall support a possibility to share some

common domain parameters for configuration of different primitive's instances. A single set of domain parameters can be used with different key values. In most cases domain parameters are public configuration attribute of an algorithm, but Crypto Stack API should support the confidential storage of

Most of modern asymmetric cryptographic algorithms use domain parameters, also some symmetric algorithms expects specific configuration parameters. The set of additional parameters required by some algorithm depends from the algorithm only and cannot be predicted in the general primitive's interface.

Interfaces of the Crypto Stack shall support a possibility to provide a full or basic specification of the target cryptographic algorithm for any key generation (symmetric and asymmetric primitives) or key derivation (symmetric primitives

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514](#page-30-0)

**in any key generation or derivation request**

only) requests.

**and usage of algorithm-specific domain parameters**

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

domain parameters too.

*Dependencies:* RS\_CRYPTO\_02102

–

*Status:* DRAFT

*Status:* DRAFT

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

–

*Use Case:* –

<span id="page-16-1"></span>**[RS\_CRYPTO\_02109] The Crypto Stack shall support interfaces for a unified**

A wide range of hardware (e.g. HSM/TPM/SHE based) and/or software based (e.g. encrypted files) can be supported for secure storage and retrieval of different crypto objects (e.g. keys, certificates, digests, etc.). Therefore, a unified Machine-wide access to all these different storage providers abstracts physical details about storage handling and reduces complexity of cooperative

A few trusted applications can have a need to use some keys (or other crypto objects) cooperatively while applications' access rights to the crypto object slots needs to be controlled. A logically centralized crypto object storage

The Crypto Stack shall support allocation of key slots during deployment of an

restrictions of the new key slots should be defined according to the application

Key slot content restrictions and access rights required by the slots owning application depend on the application design and therefore they should be

application owning correspondent key slots. Access rights and content

**Machine-wide storage and retrieval of different crypto objects**

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

usage of different crypto objects by applications.

handling can facilitate these scenarios conveniently..

<span id="page-16-0"></span>**[RS\_CRYPTO\_02110] The Crypto Stack shall support prototyping of application-**

supplied as a part of application deployment package.

17 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514](#page-30-0)

manifest at the allocation time.

*Status:* DRAFT

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

–

c

d

c

*Dependencies:* – *Use Case:* –

–

**exclusive key slot resources** *Status:* DRAFT

<span id="page-17-0"></span>**[RS\_CRYPTO\_02111] The Crypto Stack shall provide applications a possibility**

*Description:* Interfaces of the Crypto Stack shall support the possibility to define the allowed usage restrictions of any new generated or derived key.

<span id="page-17-1"></span>**[RS\_CRYPTO\_02112] The Crypto Stack shall execute export/import of a key value**

The usage restrictions of a session key can be defined only by the application itself. Also the key slot prototype can miss or have only partial specification of the content restriction, in such way providing some flexibility to the application.

The Crypto Stack shall execute export/import of a key object together with its

These information must be part of integrity control of the exported/imported key

**to define usage restrictions of any new generated or derived key**

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

• Allowed usage restrictions

object and optionally can be encrypted.

*Rationale:* The whole key's meta information is required for its correct application.

18 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

whole meta information, which should include: • Unique identifier (at least "origin" and "version") • Assigned cryptographic algorithm specification

*Status:* DRAFT

*Dependencies:* RS\_CRYPTO\_02008

–

**together with its meta information**

–

*Status:* DRAFT

d

c

d

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

*Use Case:* –

<span id="page-18-0"></span>**[RS\_CRYPTO\_02113] The Crypto Stack interfaces shall support control of the**

shall have possibility to restrict the exportability property of the

*Rationale:* Unauthorized export of a key (even in encrypted form) can compromise the

<span id="page-18-1"></span>**[RS\_CRYPTO\_02115] The Crypto Stack shall enforce assigning required domain**

If some cryptographic algorithm requires specification of domain parameters then key generation or key derivation procedures producing key for this algorithm shall enforce direct specification of the domain parameters for the target key. Changing of the domain parameters assigned to an existing key

The Crypto Stack implementation may provide some well-known domain parameters specified in some standards via their standardized names.

For some asymmetric algorithms specification of a key is possible only in context of concrete domain parameters. Usage of a single (symmetric or asymmetric) key together with different domain parameters of its algorithm can

19 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

Owner application executing generation or importing of a cryptographic object

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00170](#page-29-2)

generated/imported object.

**parameters to a key in its generation or derivation procedure**

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514](#page-30-0)

should be impossible.

lead to security risks.

**exportability property of a key object**

system.

–

*Status:* DRAFT

*Status:* DRAFT

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

–

*Dependencies:* – *Use Case:* –

<span id="page-19-1"></span>**[RS\_CRYPTO\_02116] The Crypto Stack shall support version control of key ob-**

*Rationale:* The basic version control logic must be implemented by the Crypto Stack to enable rollback protection in a transparent way for applications.

<span id="page-19-0"></span>**[RS\_CRYPTO\_02201] The Crypto Stack shall provide interfaces to use symmetric**

*Description:* The Crypto Stack shall support encrypting and decrypting data using an algorithm for symmetric encryption/decryption primitives.

20 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

A key slot shall allow to define a source of keys and switch on the version control mechanism for this key slot content. The Crypto Stack shall allow saving of a new key object into a key slot with enabled version control, only if the key version will be increased and the source is matching. The version control mechanism must keep the version of the last key saved in the slot even

**jects kept in the Key Storage** *Status:* DRAFT

d

*Description:*

*Supporting Material:*

c

d

c

*Use Case:* –

–

**encryption and decryption primitives**

*Status:* DRAFT

*Rationale:* Encrypted data

–

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00150,](#page-29-4) [RS\\_Main\\_00514](#page-30-0)

after erasing of the key value.

*Dependencies:* RS\_CRYPTO\_02109, RS\_CRYPTO\_02110

<span id="page-20-0"></span>**[RS\_CRYPTO\_02202] The Crypto Stack shall provide interfaces to use asymmet-**

*Description:* The Crypto Stack shall support encrypting and decrypting data using an

While encryption/decryption of bulk data (long messages) should be done using symmetric-key algorithms for efficiency reasons, the Crypto Stack supports also asymmetric encryption/decryption primitives required by special use cases that apply asymmetric encryption/deception on messages of short

length and to facilitate implementing standards that include hybrid

<span id="page-20-1"></span>**[RS\_CRYPTO\_02203] The Crypto Stack shall provide interfaces to use message**

*Description:* The Crypto Stack shall support creating and verifying message authentication

21 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

**ric encryption and decryption primitives**

asymmetric algorithm.

encryption/decryption schemes.

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

*Status:* DRAFT

d

*Rationale:*

*Supporting Material:*

c

d

c

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Supporting Material:*

–

**authentication code primitives** *Status:* DRAFT

codes (MAC).

–

*Rationale:* SecOC using MACs to authenticate messages

<span id="page-21-1"></span>**[RS\_CRYPTO\_02204] The Crypto Stack shall provide interfaces to use digital**

<span id="page-21-2"></span>**[RS\_CRYPTO\_02205] The Crypto Stack shall provide interfaces to use hashing**

*Description:* The Crypto Stack shall support creating and verifying cryptographic hashes.

<span id="page-21-0"></span>**[RS\_CRYPTO\_02206] The Crypto Stack shall provide interfaces to configure and**

*Description:* The Crypto Stack shall support generating cryptographically strong random

*Rationale:* Random numbers are required to generate cryptographic keys, nonces and

*Use Case:* Once configured, random number generator is used by different primitives. 5

22 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

other inputs to cryptographic protocols.

*Description:* The Crypto Stack shall support creating and verifying digital signatures.

**signature primitives**

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**primitives**

d

c

d

c

d

*Status:* DRAFT

*Rationale:* Digitally signed updates

–

*Status:* DRAFT

*Rationale:* Signature verification

–

**use random number generation** *Status:* DRAFT

numbers.

4

<span id="page-22-0"></span>**[RS\_CRYPTO\_02207] The Crypto Stack shall provide interfaces to use authenti-**

*Description:* The Crypto Stack shall support encrypting and decrypting data using an

<span id="page-22-1"></span>**[RS\_CRYPTO\_02208] The Crypto Stack shall provide interfaces to use symmetric**

23 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

The Crypto Stack shall support symmetric authenticated encrypting/decrypting or wrapping/unwrapping of key values unavailable for applications in a plain

algorithm for authenticated symmetric encryption/decryption primitives.

*Supporting Material:*

c

d

c

d

c

–

*Status:* DRAFT

*Dependencies:* – *Use Case:* –

**key wrapping primitives**

*Status:* DRAFT

form. *Rationale:* Secure keys transportation.

*Use Case:* Export/Import of key material.

–

*Dependencies:* RS\_CRYPTO\_02001, RS\_CRYPTO\_02002

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:* Authenticated encrypted data

–

**cated symmetric encryption and decryption primitives**

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

<span id="page-23-0"></span>**[RS\_CRYPTO\_02209] The Crypto Stack shall provide interfaces to use asymmet-**

*Description:* The Crypto Stack shall support asymmetric key encapsulation mechanism for

<span id="page-23-1"></span>**[RS\_CRYPTO\_02301] The Crypto Stack API shall provide a standardized header**

*Description:* The application shall use standardized header files to abstract from the

*Rationale:* The applications code shall be reusable across different implementations of the

<span id="page-23-2"></span>**[RS\_CRYPTO\_02302] The Crypto Stack API shall support a streaming approach**

*Description:* Some primitives are generally used to process large amounts of data. This data may be streamed into the Crypto Stack in multiple smaller pieces.

5

24 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

underlying implementation and platform.

AUTOSAR Adaptive platform.

*Upstream requirements:* [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00410](#page-29-3)

secure transportation of key values.

*Dependencies:* RS\_CRYPTO\_02001, RS\_CRYPTO\_02002, RS\_CRYPTO\_02208

**ric key encapsulation primitives** *Status:* DRAFT

*Rationale:* Secure keys transportation.

*Use Case:* Export/Import of key material.

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00060](#page-29-5)

–

*Status:* DRAFT

*Rationale:* Basic functionality

*Dependencies:* – *Use Case:* –

*Upstream requirements:* [RS\\_Main\\_00410](#page-29-3)

d

c

d

c

d

*Supporting Material:*

**files structure**

*Dependencies:* – *Use Case:* –

*Supporting Material:*

4

<span id="page-24-0"></span>**[RS\_CRYPTO\_02304] The Crypto Stack API should support the possibility to**

*Rationale:* Basic functionality, e.g. it is required for "on-the-fly" encryption/decryption of a

<span id="page-24-1"></span>**[RS\_CRYPTO\_02305] The Crypto Stack design shall separate cryptographic API**

25 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

The Crypto Stack interfaces providing cryptographic transformations should be logically separated from interfaces providing access control to key slots of the

The key access functionality supposes interaction with the IAM framework, but the cryptography implementation independent from this. Therefore separation of these two functional sub-domains simplifies implementation, support and

Each of these sub-domains can be upgraded independently from another one.

The Crypto Stack API should support the possibility to utilize the especial benefit of stream ciphers in the "counter mode" (like CTR or GCM) to move

**move a state of a "counter mode" stream cipher to a random position**

their states to random positions directly.

large data storage.

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514](#page-30-0)

permanent Key Storage.

extending of the whole Crypto Stack.

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

–

*Dependencies:* – *Use Case:* –

**from key access API**

*Status:* DRAFT

c

d

c

d

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00410](#page-29-3)

–

<span id="page-25-0"></span>**[RS\_CRYPTO\_02306] The Crypto Stack shall support integration with a Public**

*Rationale:* PKI is a widely used modern mean to facilitate the secure electronic transfer of

<span id="page-25-1"></span>**[RS\_CRYPTO\_02307] The Crypto Stack design shall separate cryptographic API**

*Description:* The Crypto Stack interfaces providing cryptographic transformations should be

26 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

utilization of isolated private/secret contexts.

logically separated from interfaces providing PKI related functionality.

key-less or public key cryptographic transformations, i.e. it doesn't need

Main responsibility of the PKI functional domain is parsing and production of data structures in specific formats. Functionally, the PKI is a "consumer" of a cryptography implementation, and main functionality of the client-side PKI uses

Each of these sub-domains can be upgraded independently from another one.

The Crypto Stack shall support integration with a Public Key Infrastructure (PKI). For this reason it shall provide interfaces for at least: certificate parsing and verification, validation of certificate chains, creation of Certificate Signing Requests (CSR), storing and updating Certificate Revocation Lists (CRL) and Delta CRLs for following usage by the stack, certificate validation via the Online Certificate Status Protocol (OCSP), ordering and transmission of certificates in certificate chains (full or partial), updating a defined set of root certificates.

information between untrusted parties for a range of network activities.

**Key Infrastructure (PKI)**

d

*Description:*

*Supporting Material:*

c

d

*Dependencies:* – *Use Case:* –

**from the PKI API**

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

–

–

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00060,](#page-29-5) [RS\\_Main\\_00514](#page-30-0)

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00514](#page-30-0)

<span id="page-26-0"></span>**[RS\_CRYPTO\_02308] The Crypto Stack shall support a unified cryptographic**

*Rationale:* Introduction of the unified naming convention allows to enable development of

<span id="page-26-1"></span>**[RS\_CRYPTO\_02309] The Crypto Stack API shall support the run-time config-**

cryptographic primitives and find out all their properties at run-time.

available after some "handshake" protocol execution only.

27 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

In some use cases an application may not know in advance which concrete primitive it will use for data processing. For example this information can stay

Also the possibility to observe properties of currently used object or context is

*Description:* A consumer application should have a possibility to select concrete

very useful for the application debugging.

The Crypto Stack should provide interfaces for mapping of unified (Crypto Stack supplier independent) cryptographic primitives' names to some supplier

**primitives naming convention, common for all suppliers**

specific ones.

–

*Upstream requirements:* [RS\\_Main\\_00060,](#page-29-5) [RS\\_Main\\_00150,](#page-29-4) [RS\\_Main\\_00410](#page-29-3)

portable application source code.

*Status:* DRAFT

d

c

d

*Rationale:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

**urable usage style**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00410](#page-29-3)

–

<span id="page-27-0"></span>**[RS\_CRYPTO\_02401] The Crypto Stack should support a joint usage of multiple**

implement the concept of non-extractable keys (HSMs/TPMs).

<span id="page-27-1"></span>**[RS\_CRYPTO\_02403] The Crypto Stack shall support isolating keys and requests**

*Description:* In a multi-tenant scenario the Crypto Stack shall implement an individual logical

28 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

(error injection, timing side-channels, etc.).

view of available session keys and active operations for each tenant.

A application using the Crypto Stack should not be able to observe or

manipulate the list of active keys and crypto operations of another application

*Rationale:* Single ECU can have a few different HSMs/TPMs and additional software

The Crypto Stack interfaces should support simultaneous cooperative usage of multiple software or hardware based cryptography implementations, which can

implementation of cryptography for usage in different application domains.

**back-end cryptography providers including ones with non-extractable keys**

*Upstream requirements:* [RS\\_Main\\_00410,](#page-29-3) [RS\\_Main\\_00445,](#page-29-1) [RS\\_Main\\_00514](#page-30-0)

*Status:* DRAFT

–

*Status:* DRAFT

–

*Upstream requirements:* [RS\\_Main\\_00514,](#page-30-0) [RS\\_Main\\_00445](#page-29-1)

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

<span id="page-28-2"></span>**[RS\_CRYPTO\_02405] The Crypto Stack shall support the key slots identification**

*Description:* The Crypto Stack shall support some type of unique logical key slot identifiers

<span id="page-28-1"></span>**[RS\_CRYPTO\_02310] The Crypto Stack API shall support an efficient mechanism**

The Crypto Stack should deliver comprehensive information about an error state what was detected. This information should be enough to recognize the error conditions and make decision how to recover from the error state and continue execution. The delivering mechanism should be convenient for applications' developers and satisfy the Autosar AP C++14 Coding Guidelines.

Note: The error states are not expected to be seen in normal program

29 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

Application needs some simple identification mechanism of logical key slots that is independent from the deployment results, so that these slots identifiers

**in a way independent from a concrete deployment**

*Upstream requirements:* [RS\\_Main\\_00060,](#page-29-5) [RS\\_Main\\_00150,](#page-29-4) [RS\\_Main\\_00410](#page-29-3)

definable by application designers/developers.

can be directly defined in the executable code.

*Status:* DRAFT

–

**of error states notification** *Status:* DRAFT

<span id="page-28-0"></span>**4.3 Non-Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00060](#page-29-5)

execution.

*Rationale:* Basic functionality.

–

d

c

d

*Description:*

*Supporting Material:*

c

*Dependencies:* – *Use Case:* –

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

[\[RS\\_CRYPTO\\_02301\]](#page-23-1) [\[RS\\_CRYPTO\\_02306\]](#page-25-0) [\[RS\\_CRYPTO\\_02308\]](#page-26-0) [\[RS\\_CRYPTO\\_02310\]](#page-28-1)

[\[RS\\_CRYPTO\\_02105\]](#page-14-1) [\[RS\\_CRYPTO\\_02116\]](#page-19-1) [\[RS\\_CRYPTO\\_02308\]](#page-26-0) [\[RS\\_CRYPTO\\_02405\]](#page-28-2)

[\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02002\]](#page-7-1) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02008\]](#page-11-0) [\[RS\\_CRYPTO\\_02009\]](#page-12-0) [\[RS\\_CRYPTO\\_02106\]](#page-14-0)

[\[RS\\_CRYPTO\\_02005\]](#page-9-0) [\[RS\\_CRYPTO\\_02006\]](#page-10-0) [\[RS\\_CRYPTO\\_02008\]](#page-11-0) [\[RS\\_CRYPTO\\_02009\]](#page-12-0) [\[RS\\_CRYPTO\\_02107\]](#page-15-0) [\[RS\\_CRYPTO\\_02109\]](#page-16-1) [\[RS\\_CRYPTO\\_02110\]](#page-16-0) [\[RS\\_CRYPTO\\_02111\]](#page-17-0) [\[RS\\_CRYPTO\\_02112\]](#page-17-1) [\[RS\\_CRYPTO\\_02115\]](#page-18-1) [\[RS\\_CRYPTO\\_02201\]](#page-19-0) [\[RS\\_CRYPTO\\_02202\]](#page-20-0) [\[RS\\_CRYPTO\\_02203\]](#page-20-1) [\[RS\\_CRYPTO\\_02204\]](#page-21-1) [\[RS\\_CRYPTO\\_02205\]](#page-21-2) [\[RS\\_CRYPTO\\_02206\]](#page-21-0) [\[RS\\_CRYPTO\\_02207\]](#page-22-0) [\[RS\\_CRYPTO\\_02208\]](#page-22-1) [\[RS\\_CRYPTO\\_02209\]](#page-23-0) [\[RS\\_CRYPTO\\_02302\]](#page-23-2) [\[RS\\_CRYPTO\\_02304\]](#page-24-0) [\[RS\\_CRYPTO\\_02305\]](#page-24-1) [\[RS\\_CRYPTO\\_02307\]](#page-25-1) [\[RS\\_CRYPTO\\_02308\]](#page-26-0) [\[RS\\_CRYPTO\\_02309\]](#page-26-1) [\[RS\\_CRYPTO\\_02401\]](#page-27-0)

[\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02002\]](#page-7-1) [\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02007\]](#page-11-1) [\[RS\\_CRYPTO\\_02008\]](#page-11-0) [\[RS\\_CRYPTO\\_02009\]](#page-12-0) [\[RS\\_CRYPTO\\_02101\]](#page-12-1) [\[RS\\_CRYPTO\\_02102\]](#page-13-0) [\[RS\\_CRYPTO\\_02103\]](#page-13-1) [\[RS\\_CRYPTO\\_02104\]](#page-13-2) [\[RS\\_CRYPTO\\_02105\]](#page-14-1) [\[RS\\_CRYPTO\\_02106\]](#page-14-0) [\[RS\\_CRYPTO\\_02107\]](#page-15-0) [\[RS\\_CRYPTO\\_02108\]](#page-15-1) [\[RS\\_CRYPTO\\_02109\]](#page-16-1) [\[RS\\_CRYPTO\\_02110\]](#page-16-0) [\[RS\\_CRYPTO\\_02111\]](#page-17-0) [\[RS\\_CRYPTO\\_02112\]](#page-17-1) [\[RS\\_CRYPTO\\_02113\]](#page-18-0) [\[RS\\_CRYPTO\\_02201\]](#page-19-0) [\[RS\\_CRYPTO\\_02202\]](#page-20-0) [\[RS\\_CRYPTO\\_02203\]](#page-20-1) [\[RS\\_CRYPTO\\_02204\]](#page-21-1) [\[RS\\_CRYPTO\\_02205\]](#page-21-2) [\[RS\\_CRYPTO\\_02206\]](#page-21-0) [\[RS\\_CRYPTO\\_02207\]](#page-22-0) [\[RS\\_CRYPTO\\_02208\]](#page-22-1) [\[RS\\_CRYPTO\\_02209\]](#page-23-0) [\[RS\\_CRYPTO\\_02401\]](#page-27-0)

[\[RS\\_CRYPTO\\_02405\]](#page-28-2)

[\[RS\\_CRYPTO\\_02113\]](#page-18-0)

[\[RS\\_CRYPTO\\_02405\]](#page-28-2)

[\[RS\\_CRYPTO\\_02403\]](#page-27-1)

5

30 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-29-0"></span>**5 Requirements Tracing**

<span id="page-29-5"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-29-4"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-29-2"></span>**[RS\_Main\_00170]** AUTOSAR shall provide secure

<span id="page-29-1"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access

<span id="page-29-3"></span>**[RS\_Main\_00410]** AUTOSAR shall provide

**Requirement Description Satisfied by**

Communication Interface

deployment and reallocation of AUTOSAR Application Software

access to ECU data and services

specifications for routines commonly used by Application Software to support sharing and optimization

to crypto-specific HW and SW

of these.

The following table references the features specified in [\[2\]](#page-31-2) and links to the fulfillments

[\[RS\\_CRYPTO\\_02003\]](#page-8-0) [\[RS\\_CRYPTO\\_02004\]](#page-8-1) [\[RS\\_CRYPTO\\_02005\]](#page-9-0) [\[RS\\_CRYPTO\\_02006\]](#page-10-0) [\[RS\\_CRYPTO\\_02007\]](#page-11-1) [\[RS\\_CRYPTO\\_02008\]](#page-11-0) [\[RS\\_CRYPTO\\_02009\]](#page-12-0) [\[RS\\_CRYPTO\\_02101\]](#page-12-1) [\[RS\\_CRYPTO\\_02102\]](#page-13-0) [\[RS\\_CRYPTO\\_02103\]](#page-13-1) [\[RS\\_CRYPTO\\_02104\]](#page-13-2) [\[RS\\_CRYPTO\\_02105\]](#page-14-1) [\[RS\\_CRYPTO\\_02106\]](#page-14-0) [\[RS\\_CRYPTO\\_02107\]](#page-15-0) [\[RS\\_CRYPTO\\_02108\]](#page-15-1) [\[RS\\_CRYPTO\\_02109\]](#page-16-1) [\[RS\\_CRYPTO\\_02110\]](#page-16-0) [\[RS\\_CRYPTO\\_02111\]](#page-17-0) [\[RS\\_CRYPTO\\_02112\]](#page-17-1) [\[RS\\_CRYPTO\\_02113\]](#page-18-0) [\[RS\\_CRYPTO\\_02115\]](#page-18-1) [\[RS\\_CRYPTO\\_02116\]](#page-19-1) [\[RS\\_CRYPTO\\_02201\]](#page-19-0) [\[RS\\_CRYPTO\\_02202\]](#page-20-0) [\[RS\\_CRYPTO\\_02203\]](#page-20-1) [\[RS\\_CRYPTO\\_02204\]](#page-21-1) [\[RS\\_CRYPTO\\_02205\]](#page-21-2) [\[RS\\_CRYPTO\\_02206\]](#page-21-0) [\[RS\\_CRYPTO\\_02207\]](#page-22-0) [\[RS\\_CRYPTO\\_02208\]](#page-22-1) [\[RS\\_CRYPTO\\_02209\]](#page-23-0) [\[RS\\_CRYPTO\\_02305\]](#page-24-1) [\[RS\\_CRYPTO\\_02306\]](#page-25-0) [\[RS\\_CRYPTO\\_02307\]](#page-25-1) [\[RS\\_CRYPTO\\_02401\]](#page-27-0) [\[RS\\_CRYPTO\\_02403\]](#page-27-1)

4

**Table 5.1: Requirements Tracing**

31 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-30-0"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_CRYPTO\\_02001\]](#page-7-0) [\[RS\\_CRYPTO\\_02002\]](#page-7-1)

**Requirement Description Satisfied by**

<span id="page-31-0"></span>**6 References**

<span id="page-31-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

32 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography

<span id="page-31-2"></span>[2] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-32-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-32-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-32-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-32-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-32-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-32-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-32-8"></span>**A.2.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-32-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-32-5"></span>**A.2 Traceable item history of this document according to**

33 of 33 Document ID 889: AUTOSAR\_AP\_RS\_Cryptography