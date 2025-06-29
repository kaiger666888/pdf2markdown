• Editorial changes and rephrasing • Improved requirements description

• Removed : [RS\_CRYPTO\_02303] and [RS\_CRYPTO\_02402] • Updated : [\[RS\\_CRYPTO\\_02006\]](#page-7-0)

• Existing requirements are corrected • Additional requirements are added

Document ID 889: AUTOSAR\_RS\_Cryptography

• Initial release

— AUTOSAR CONFIDENTIAL —

and rationale (Updated : [\[RS\\_CRYPTO\\_02001\]](#page-5-0) [\[RS\\_CRYPTO\\_02002\]](#page-5-1) [\[RS\\_CRYPTO\\_02003\]](#page-5-2) [\[RS\\_CRYPTO\\_02004\]](#page-6-0) [\[RS\\_CRYPTO\\_02005\]](#page-6-1) [\[RS\\_CRYPTO\\_02007\]](#page-8-0) [\[RS\\_CRYPTO\\_02009\]](#page-9-0) [\[RS\\_CRYPTO\\_02109\]](#page-12-0) [\[RS\\_CRYPTO\\_02116\]](#page-15-0) [\[RS\\_CRYPTO\\_02202\]](#page-16-0) [\[RS\\_CRYPTO\\_02206\]](#page-17-0))

**Document Title** Requirements on Cryptography

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 889

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

1 of 29

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 29

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Requirements Specification](#page-5-3) 6

[4 Requirements Tracing](#page-25-0) 26

[5 References](#page-28-0) 29

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

[3.1 Functional Overview](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2 Crypto Stack](#page-5-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 29

<span id="page-3-0"></span>**1 Scope of Document**

Platform.

4 of 29

This document specifies requirements on the Crypto Stack of the AUTOSAR Adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 29

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-28-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-28-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

<span id="page-5-3"></span>**3 Requirements Specification**

values disclosure.

key values disclosure.

*Use Case:* Keys are stored in HSMs and never exposed in plain text.

**persistent session/ephemeral keys during their lifetime** d

The AUTOSAR Adaptive Platform provides functionality to perform cryptographic op-

<span id="page-5-0"></span>**[RS\_CRYPTO\_02001] The Crypto Stack shall conceal symmetric keys from the**

<span id="page-5-1"></span>**[RS\_CRYPTO\_02002] The Crypto Stack shall conceal asymmetric private keys**

**[RS\_CRYPTO\_02003] The Crypto Stack shall support management of non-**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

There shall be no interfaces for the users to directly extract symmetric key values. Keys shall be addressed via identifiers by the users, preventing the key

If symmetric key values are available in the application at runtime it increases

There shall be no interfaces for the users to directly extract asymmetric private key values. Keys shall be addressed via identifiers by the users, preventing the

If asymmetric private key values are available in the application at runtime it increases the risk of key compromise. If asymmetric private key values are stored in the application, centralized key management (e.g. renewal) is hard.

the risk of key compromise. If symmetric key values are stored in the application, centralized key management (e.g. renewal) is hard.

erations by using standardized interfaces and associated modeling.

*Use Case:* Keys are stored in HSMs and never exposed in plain text.

<span id="page-5-4"></span>**3.1 Functional Overview**

<span id="page-5-5"></span>**3.2 Crypto Stack**

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00330\)](#page-25-1)*

**from the users** d

*Description:*

*Rationale:*

*Supporting Material:*

6 of 29

*Type:* draft

*Dependencies:* –

<span id="page-5-2"></span>c*[\(RS\\_Main\\_00330\)](#page-25-1)*

–

–

**users** d

*Description:*

*Rationale:*

*Supporting Material:*

Some cryptographic keys are only used for a single message or communication session. These keys are referred to as "session keys" (usually for short-term symmetric keys) or "ephemeral keys" (for ephemeral public/private keys in asymmetric key-agreement protocols). The Crypto Stack shall support secure

The session/ephemeral keys are required for secure implementation of multiple cryptographic protocols. Session/ephemeral keys should not occupy persistent

handling of session/ephemeral keys during their lifetime.

slots due to their transient nature.

<span id="page-6-0"></span>c*[\(RS\\_Main\\_00200,](#page-25-2) [RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514\)](#page-27-0)*

including but not limited to the following items: • Secret, Private and Public Keys

• Password Hashes

• Certificate Signing Requests

• Certificate Revocation Lists

• Certificates and Certificate Chains

• Secret Seeds

• Algorithm-specific Domain Parameters • Symmetric or asymmetric Signatures

**[RS\_CRYPTO\_02004] The Crypto Stack shall support secure storage of crypto-**

The Crypto Stack shall support secure storage of cryptographic artifacts,

Correspondent protection measures should be applied to each artifact

according to its type: confidentiality, integrity, authenticity.

**[RS\_CRYPTO\_02005] The Crypto Stack shall support unique identification of**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

*Type:* draft

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

**graphic artifacts** d

*Description:*

*Type:* draft

–

*Rationale:* Basic functionality.

–

<span id="page-6-1"></span>c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00514\)](#page-27-0)*

*Dependencies:* – *Use Case:* –

**cryptographic objects** d

*Supporting Material:*

7 of 29

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Description:*

*Rationale:*

8 of 29

duplication.

–

<span id="page-7-0"></span>c*[\(RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

*Rationale:*

*Supporting Material:*

d

*Description:* The Crypto Stack shall assign and keep a unique identifier to any produced cryptographic artifact that can be saved or exported.

**[RS\_CRYPTO\_02006] The Crypto Stack shall support a version control mechanism and distinguish "versions" and "origin sources" of cryptographic objects**

information shall include "version number" and "origin source".

number in order to simplify their versions identification.

*Use Case:* A key slot owner application may use the version information of an owned

5

— AUTOSAR CONFIDENTIAL —

identify each cryptographic object saved in an ECU Key Storage.

to import/inject again some outdated/compromised and already

uniqueness should be global.

revoked/substituted object.

object in it's business logic.

*Dependencies:* RS\_CRYPTO\_02005

At least the unique identification of cryptographic objects is required for

definition of dependencies between different objects. Also the unique identifiers can be used for general searching of concrete instances and prevention of

The Crypto Stack shall apply a version control mechanism during saving of any cryptographic object. Also it shall provide interfaces for observing version information of any saveable or exportable cryptographic object. At least this

The information about an object's version should stay actual after provisioning of the object to different ECUs, where it may be kept together with objects obtained from other sources. But a host/ECU that produced an object can ensure uniqueness and sequential order of the "version number" only in its own scope. Therefore additional attribute "origin source" is required and scope of its

**Note:** A few logically related objects of different types and generated together (like private and public keys of a single key-pair) must have common version

**Note:** Combination of the global uniqueness of the "origin source" and the local uniqueness of the "version number" (in scope of the source) together means that the version information uniquely identifies the object of specific type. It means that the version information together with the object type uniquely

The Crypto Stack should prevent the "repetition attacks", when an attacker tries

Document ID 889: AUTOSAR\_RS\_Cryptography

4

<span id="page-8-0"></span>**[RS\_CRYPTO\_02007] The Crypto Stack shall provide means for secure handling**

*Description:* The Crypto stack shall provide interfaces for saving, loading, importing and

The "secret seed" can represent some key material that cannot be directly loaded to a key input of some transformation, but it is used for derivation of concrete "slave" keys. Also the secret seed can be used for loading to a "non-key" input (like salt / nonce / initialization vector) of some cryptographic transformation, but specific application can need to keep it in secret too. For such secret objects the Crypto Stack shall support protection measures similar

Disclosure of the secret seeds can lead to compromising of whole crypto

The Crypto Stack shall keep the usage restriction information together with correspondent key or secret seed object and use this information every time, when an application tries to load the object to specific transformation context. The allowed usage scope should specify a list of cryptographic transformation

The restriction of allowed usage of keys/seeds on the platform level prevents their inappropriate usage by untrusted or compromised applications. In such way, simple "cryptography restriction services" (like "encrypt only", "decrypt only", "verify only", etc.) can be provided without implementation of dedicated services, but just via granting restricted usage access to correspondent keys.

Document ID 889: AUTOSAR\_RS\_Cryptography

<span id="page-8-1"></span>**[RS\_CRYPTO\_02008] The Crypto Stack shall support restrictions of the allowed**

types that can be executed using this key or seed object.

5

— AUTOSAR CONFIDENTIAL —

exporting of secret seeds.

to the keys.

protocol.

–

c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00514\)](#page-27-0)*

**usage scope for keys and "secret seeds"** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

9 of 29

*Dependencies:* – *Use Case:* –

*Dependencies:* – *Use Case:* –

*Type:* draft

**of "secret seeds"** d

*Type:* draft

–

c*[\(RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

4

<span id="page-9-0"></span>**[RS\_CRYPTO\_02009] The Crypto stack shall support separation of applications**

Only single "owner" application should be responsible for maintenance of consistency of the key slot content. The "owner" application can execute saving

The list of "user" applications should be coordinated with the "owner"

requires application of a non-trivial synchronization logic and integrity /

way to provide a "cryptographic service" without dedicated service

way to provide a cryptographic service to third-party applications.

*Use Case:* Some Key Management application can be "Owner" of all platform specific

**[RS\_CRYPTO\_02101] The Crypto Stack shall provide interfaces to generate cryp-**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

Adding an untrusted application to the "users" list can compromise all other

Allowing the "user" access to a key slot to third-party application is a simplest

implementation (it is applicable in simplest use-cases only), but inappropriate granting access to private or secret keys can lead to the application or whole

Therefore the implementation of a dedicated service should be a preferable

untrusted by the "owner", then for the "owner" application it means

All other applications can be granted by the "user" access right only. The "user" access allow loading of the key slot content to a cryptographic transformation context (according to defined key usage permissions). The "owner" application

application supplier, because if just "user" access is granted to an application

If two or more applications have the right to update some key slot, then each of them cannot trust to the key slot content, because potentially the content can be updated by a compromised application. Therefore support of such use-case

**access rights to owner and users for each cryptographic object slot** d

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

10 of 29

*Type:* draft

–

c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

and erasing of key slot content.

compromising.

applications.

*Dependencies:* RS\_CRYPTO\_02008

–

keys.

authentication control.

system compromising.

<span id="page-9-1"></span>c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

**tographic keys for all supported primitives** d

also can have some "user" permissions.

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Rationale:* Key confidentiality

–

**incompatible or insecure ways** d

–

c*[\(RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00330\)](#page-25-1)*

–

**cryptographic keys with another entity** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

11 of 29

*Description:* The Crypto Stack shall support creating cryptographic keys without getting

**[RS\_CRYPTO\_02102] The Crypto Stack shall prevent keys from being used in**

<span id="page-10-1"></span>**[RS\_CRYPTO\_02103] The Crypto Stack shall support primitives to derive cryp-**

*Description:* The Crypto Stack shall support deriving cryptographic keys using a well-defined

<span id="page-10-2"></span>**[RS\_CRYPTO\_02104] The Crypto Stack shall support a primitive to exchange**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

*Rationale:* Generating multiple well-defined symmetric keys from a base key

algorithm from a base key without getting access to the plain key material.

The Crypto Stack should detect and prevent use of keys with incompatible algorithms. Keys managed by the Crypto Stack shall be associated with information to detect and prevent use with conflicting or privileged operations.

Protect against unauthorized or incompatible operations that jeapardize confidentiality and integrity of key material (information leakage, key conjuring,

access to the plain key material.

<span id="page-10-0"></span>c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00514\)](#page-27-0)*

API logic attacks).

**tographic key material from a base key material** d

c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00514\)](#page-27-0)*

*Description:* The Crypto Stack shall support exchanging cryptographic keys without getting

**[RS\_CRYPTO\_02105] Symmetric keys and asymmetric private keys shall be im-**

*Description:* The crypto stack shall provide interfaces for import and export of symmetric keys and asymmetric private keys in a secure format.

*Rationale:* Support secure distribution of keys from a backend system and/or migration or

<span id="page-11-1"></span>**[RS\_CRYPTO\_02106] The Crypto Stack shall provide interfaces for secure pro-**

**[RS\_CRYPTO\_02107] The Crypto Stack shall support the algorithm specification**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

The Crypto Stack shall support password based key derivation and secure password hashing. Passwords should be processed in a manner preventing

access to the plain key material.

<span id="page-11-0"></span>c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00514\)](#page-27-0)*

backup of keys between systems.

*Use Case:* Wrapping / unwrapping keys without exposing the key values.

c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00150\)](#page-25-3)*

*Rationale:* Passwords are the simplest and widely used method for human users

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

**cessing of passwords** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

12 of 29

*Supporting Material:*

*Rationale:* Establish common secret

*Use Case:* Establish TLS session keys

**ported and exported in a secure format.** d

–

their disclosure.

authentication.

**in any key generation or derivation request** d

–

<span id="page-11-2"></span>c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00514\)](#page-27-0)*

–

Interfaces of the Crypto Stack shall support a possibility to provide a full or basic specification of the target cryptographic algorithm for any key generation (symmetric and asymmetric primitives) or key derivation (symmetric primitives

*Rationale:* Inappropriate usage of a key (including a session key) can lead to leakage of confidential information or other type of compromising.

**[RS\_CRYPTO\_02108] The Crypto Stack shall provide interfaces for management**

<span id="page-12-0"></span>**[RS\_CRYPTO\_02109] The Crypto Stack shall support interfaces for a unified**

5

— AUTOSAR CONFIDENTIAL —

**Machine-wide storage and retrieval of different crypto objects** d

usage of different crypto objects by applications.

Interfaces of the Crypto Stack shall support a possibility to share some

common domain parameters for configuration of different primitive's instances. A single set of domain parameters can be used with different key values. In most cases domain parameters are public configuration attribute of an algorithm, but Crypto Stack API should support the confidential storage of

Most of modern asymmetric cryptographic algorithms use domain parameters, also some symmetric algorithms expects specific configuration parameters. The set of additional parameters required by some algorithm depends from the algorithm only and cannot be predicted in the general primitive's interface.

A wide range of hardware (e.g. HSM/TPM/SHE based) and/or software based (e.g. encrypted files) can be supported for secure storage and retrieval of different crypto objects (e.g. keys, certificates, digests, etc.). Therefore, a unified Machine-wide access to all these different storage providers abstracts physical details about storage handling and reduces complexity of cooperative

Document ID 889: AUTOSAR\_RS\_Cryptography

*Type:* draft

*Use Case:* –

*Type:* draft

only) requests.

<span id="page-12-1"></span>c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

**and usage of algorithm-specific domain parameters** d

domain parameters too.

*Dependencies:* RS\_CRYPTO\_02102

–

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

13 of 29

*Dependencies:* – *Use Case:* –

*Type:* draft

–

c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514\)](#page-27-0)*

4

<span id="page-13-0"></span>**[RS\_CRYPTO\_02110] The Crypto Stack shall support the prototyping of applica-**

supplied as a part of application deployment package.

**[RS\_CRYPTO\_02111] The Crypto Stack shall provide applications a possibility**

*Description:* Interfaces of the Crypto Stack shall support the possibility to define the allowed usage restrictions of any new generated or derived key.

<span id="page-13-2"></span>**[RS\_CRYPTO\_02112] The Crypto Stack shall execute export/import of a key**

— AUTOSAR CONFIDENTIAL —

The usage restrictions of a session key can be defined only by the application itself. Also the key slot prototype can miss or have only partial specification of the content restriction, in such way providing some flexibility to the application.

Document ID 889: AUTOSAR\_RS\_Cryptography

**to define usage restrictions of any new generated or derived key** d

handling can facilitate these scenarios conveniently..

c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514\)](#page-27-0)*

**tions' access rights and content restrictions of key slot resources** d

manifest at the allocation time.

<span id="page-13-1"></span>c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

A few trusted applications can have a need to use some keys (or other crypto objects) cooperatively while applications' access rights to the crypto object slots needs to be controlled. A logically centralized crypto object storage

The Crypto Stack shall support allocation of key slots during deployment of an

restrictions of the new key slots should be defined according to the application

Key slot content restrictions and access rights required by the slots owning application depend on the application design and therefore they should be

application owning correspondent key slots. Access rights and content

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

14 of 29

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Use Case:* –

–

–

*Dependencies:* RS\_CRYPTO\_02008

–

**value together with its meta information** d

The Crypto Stack shall execute export/import of a key object together with its

These information must be part of integrity control of the exported/imported key

Owner application executing generation or importing of a cryptographic object

whole meta information, which should include:

• Allowed usage restrictions

object and optionally can be encrypted.

*Rationale:* The whole key's meta information is required for its correct application.

<span id="page-14-0"></span>**[RS\_CRYPTO\_02113] The Crypto Stack interfaces shall support control of the**

shall have possibility to restrict the exportability property of the

*Rationale:* Unauthorized export of a key (even in encrypted form) can compromise the

<span id="page-14-1"></span>**[RS\_CRYPTO\_02114] The Crypto Stack shall support the possibility to restrict**

*Description:* The Crypto Stack shall support individual restrictions of the allowed key usage

5

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

**the allowed usage of a key individually to each user application** d

*Rationale:* This approach extends the access rights configuration flexibility.

for each user application.

• Unique identifier (at least "origin" and "version") • Assigned cryptographic algorithm specification

*Type:* draft

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

15 of 29

–

**exportability property of a key object** d

system.

–

c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00514\)](#page-27-0)*

c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

generated/imported object.

4

<span id="page-15-1"></span>**[RS\_CRYPTO\_02115] The Crypto Stack shall enforce assigning required domain**

<span id="page-15-0"></span>**[RS\_CRYPTO\_02116] The Crypto Stack shall support version control of key ob-**

*Rationale:* The basic version control logic must be implemented by the Crypto Stack to enable rollback protection in a transparent way for applications.

<span id="page-15-2"></span>**[RS\_CRYPTO\_02201] The Crypto Stack shall provide interfaces to use symmetric**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

A key slot shall allow to define a source of keys and switch on the version control mechanism for this key slot content. The Crypto Stack shall allow saving of a new key object into a key slot with enabled version control, only if the key version will be increased and the source is matching. The version control mechanism must keep the version of the last key saved in the slot even

If some cryptographic algorithm requires specification of domain parameters then key generation or key derivation procedures producing key for this algorithm shall enforce direct specification of the domain parameters for the target key. Changing of the domain parameters assigned to an existing key

The Crypto Stack implementation may provide some well-known domain parameters specified in some standards via their standardized names.

For some asymmetric algorithms specification of a key is possible only in context of concrete domain parameters. Usage of a single (symmetric or asymmetric) key together with different domain parameters of its algorithm can

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

16 of 29

*Dependencies:* – *Use Case:* –

–

c*[\(RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

–

c*[\(RS\\_Main\\_00150,](#page-25-3) [RS\\_Main\\_00514\)](#page-27-0)*

**encryption and decryption primitives** d

**jects kept in the Key Storage** d

*Type:* draft

*Use Case:* –

*Type:* draft

–

c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

should be impossible.

lead to security risks.

after erasing of the key value.

*Dependencies:* RS\_CRYPTO\_02109, RS\_CRYPTO\_02110

**parameters to a key in its generation or derivation procedure** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

–

**authentication code primitives** d

–

*Type:* draft

*Dependencies:* – *Use Case:* –

**nature primitives** d

*Supporting Material:*

17 of 29

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:* Encrypted communication

**ric encryption and decryption primitives** d

<span id="page-16-0"></span>c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

asymmetric algorithm.

c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

*Rationale:* SecOC using MACs to authenticate messages

<span id="page-16-2"></span>c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

codes (MAC).

encryption/decryption schemes.

–

*Description:* The Crypto Stack shall support encrypting and decrypting data using an algorithm for symmetric encryption/decryption primitives.

**[RS\_CRYPTO\_02202] The Crypto Stack shall provide interfaces to use asymmet-**

While encryption/decryption of bulk data (long messages) should be done using symmetric-key algorithms for efficiency reasons, the Crypto Stack supports also asymmetric encryption/decryption primitives required by special use cases that apply asymmetric encryption/deception on messages of short

length and to facilitate implementing standards that include hybrid

<span id="page-16-1"></span>**[RS\_CRYPTO\_02203] The Crypto Stack shall provide interfaces to use message**

*Description:* The Crypto Stack shall support creating and verifying message authentication

**[RS\_CRYPTO\_02204] The Crypto Stack shall provide interfaces to use digital sig-**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

*Description:* The Crypto Stack shall support encrypting and decrypting data using an

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

**primitives** d

*Supporting Material:*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

18 of 29

*Rationale:* Digitally signed updates

–

*Rationale:* Signature verification

–

**use random number generation** d

–

numbers.

<span id="page-17-1"></span>c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

<span id="page-17-0"></span>c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

**cated symmetric encryption and decryption primitives** d

*Description:* The Crypto Stack shall support creating and verifying digital signatures.

**[RS\_CRYPTO\_02205] The Crypto Stack shall provide interfaces to use hashing**

*Description:* The Crypto Stack shall support creating and verifying cryptographic hashes.

**[RS\_CRYPTO\_02206] The Crypto Stack shall provide interfaces to configure and**

*Description:* The Crypto Stack shall support generating cryptographically strong random

*Rationale:* Random numbers are required to generate cryptographic keys, nonces and

*Use Case:* Once configured, random number generator is used by different primitives.

<span id="page-17-2"></span>**[RS\_CRYPTO\_02207] The Crypto Stack shall provide interfaces to use authenti-**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

other inputs to cryptographic protocols.

*Type:* draft

*Dependencies:* – *Use Case:* –

**key wrapping primitives** d

*Type:* draft

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

**files structure** d

19 of 29

*Description:* The Crypto Stack shall support encrypting and decrypting data using an

**[RS\_CRYPTO\_02208] The Crypto Stack shall provide interfaces to use symmetric**

<span id="page-18-2"></span>**[RS\_CRYPTO\_02209] The Crypto Stack shall provide interfaces to use asymmet-**

mechanism together with the symmetric key wrapping.

**[RS\_CRYPTO\_02301] The Crypto Stack API shall provide a standardized header**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

*Dependencies:* RS\_CRYPTO\_02001, RS\_CRYPTO\_02002, RS\_CRYPTO\_02208

The Crypto Stack shall support symmetric authenticated encrypting/decrypting or wrapping/unwrapping of key values unavailable for applications in a plain

The Crypto Stack shall support asymmetric key encapsulation mechanism for

secure transportation of key values. It should be possible to use this

*Rationale:* Authenticated encrypted communication

<span id="page-18-1"></span>c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

*Dependencies:* RS\_CRYPTO\_02001, RS\_CRYPTO\_02002

c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

–

form. *Rationale:* Secure keys transportation.

*Use Case:* Export/Import of key material.

–

**ric key encapsulation primitives** d

*Rationale:* Secure keys transportation.

*Use Case:* Export/Import of key material.

<span id="page-18-0"></span>c*[\(RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00410\)](#page-26-1)*

–

*Type:* draft

algorithm for authenticated symmetric encryption/decryption primitives.

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00060\)](#page-25-4)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00410\)](#page-26-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

<span id="page-19-2"></span>c*[\(RS\\_Main\\_00410\)](#page-26-1)*

**from key access API** d

*Supporting Material:*

*Description:*

*Supporting Material:*

20 of 29

*Rationale:* Basic functionality

–

–

–

*Supporting Material:*

d

*Description:* The application shall use standardized header files to abstract from the

*Rationale:* The applications code shall be reusable across different implementations of the

<span id="page-19-0"></span>**[RS\_CRYPTO\_02302] The Crypto Stack API shall support a streaming approach**

*Description:* Some primitives are generally used to process large amounts of data. This data may be streamed into the Crypto Stack in multiple smaller pieces.

<span id="page-19-1"></span>**[RS\_CRYPTO\_02304] The Crypto Stack API should support the possibility to**

*Rationale:* Basic functionality, e.g. it is required for "on-the-fly" encryption/decryption of a

**[RS\_CRYPTO\_02305] The Crypto Stack design shall separate cryptographic API**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

The Crypto Stack API should support the possibility to utilize the especial benefit of stream ciphers in the "counter mode" (like CTR or GCM) to move

**move a state of a "counter mode" stream cipher to a random position** d

their states to random positions directly.

large data storage.

underlying implementation and platform.

AUTOSAR Adaptive platform.

The Crypto Stack interfaces providing cryptographic transformations should be logically separated from interfaces providing access control to key slots of the

The key access functionality supposes interaction with the IAM framework, but the cryptography implementation independent from this. Therefore separation of these two functional sub-domains simplifies implementation, support and

Each of these sub-domains can be upgraded independently from another one.

**[RS\_CRYPTO\_02306] The Crypto Stack shall support integration with a Public**

*Rationale:* PKI is a widely used modern mean to facilitate the secure electronic transfer of

<span id="page-20-1"></span>**[RS\_CRYPTO\_02307] The Crypto Stack design shall separate cryptographic API**

*Description:* The Crypto Stack interfaces providing cryptographic transformations should be

5

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

logically separated from interfaces providing PKI related functionality.

The Crypto Stack shall support integration with a Public Key Infrastructure (PKI). For this reason it shall provide interfaces for at least: certificate parsing and verification, validation of certificate chains, creation of Certificate Signing Requests (CSR), storing and updating Certificate Revocation Lists (CRL) and Delta CRLs for following usage by the stack, certificate validation via the Online Certificate Status Protocol (OCSP), ordering and transmission of certificates in certificate chains (full or partial), updating a defined set of root certificates.

information between untrusted parties for a range of network activities.

*Type:* draft

*Dependencies:* – *Use Case:* –

–

<span id="page-20-0"></span>c*[\(RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

–

c*[\(RS\\_Main\\_00060,](#page-25-4) [RS\\_Main\\_00514\)](#page-27-0)*

**Key Infrastructure (PKI)** d

*Type:* draft

*Dependencies:* – *Use Case:* –

**from the PKI API** d

*Type:* draft

permanent Key Storage.

extending of the whole Crypto Stack.

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

21 of 29

4

<span id="page-21-0"></span>**[RS\_CRYPTO\_02308] The Crypto Stack shall support a unified cryptographic**

*Rationale:* Introduction of the unified naming convention allows to enable development of

**[RS\_CRYPTO\_02309] The Crypto Stack API shall support the run-time config-**

available after some "handshake" protocol execution only.

5

— AUTOSAR CONFIDENTIAL —

cryptographic primitives and find out all their properties at run-time.

In some use cases an application may not know in advance which concrete primitive it will use for data processing. For example this information can stay

Also the possibility to observe properties of currently used object or context is

Document ID 889: AUTOSAR\_RS\_Cryptography

*Description:* A consumer application should have a possibility to select concrete

very useful for the application debugging.

The Crypto Stack should provide interfaces for mapping of unified (Crypto Stack supplier independent) cryptographic primitives' names to some supplier

utilization of isolated private/secret contexts.

**primitives naming convention, common for all suppliers** d

portable application source code.

<span id="page-21-1"></span>c*[\(RS\\_Main\\_00060,](#page-25-4) [RS\\_Main\\_00150,](#page-25-3) [RS\\_Main\\_00410\)](#page-26-1)*

Main responsibility of the PKI functional domain is parsing and production of data structures in specific formats. Functionally, the PKI is a "consumer" of a cryptography implementation, and main functionality of the client-side PKI uses

Each of these sub-domains can be upgraded independently from another one.

key-less or public key cryptographic transformations, i.e. it doesn't need

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Rationale:*

22 of 29

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

**urable usage style** d

*Dependencies:* – *Use Case:* –

*Type:* draft

–

c*[\(RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00514\)](#page-27-0)*

–

specific ones.

4

<span id="page-22-0"></span>**[RS\_CRYPTO\_02310] The Crypto Stack API shall support an efficient mechanism**

The Crypto Stack should deliver comprehensive information about an error state what was detected. This information should be enough to recognize the error conditions and make decision how to recover from the error state and continue execution. The delivering mechanism should be convenient for applications' developers and satisfy the Autosar AP C++14 Coding Guidelines.

Note: The error states are not expected to be seen in normal program

<span id="page-22-1"></span>**[RS\_CRYPTO\_02311] The Crypto Stack API specification should be complete**

interfaces and generic data types should be specified explicitly.

**[RS\_CRYPTO\_02401] The Crypto Stack should support a joint usage of multiple back-end cryptography providers including ones with non-extractable keys** d

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

The Crypto Stack API should have complete specification, i.e. all referenced

A set of interfaces, methods and types specified by the Crypto Stack API shall allow efficient usage of the Crypto Stack functionality in different tasks (use

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

23 of 29

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00060\)](#page-25-4)*

*Type:* draft

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00410\)](#page-26-1)*

**of error states notification** d

*Type:* draft

–

execution.

**and allow flexible usage of the stack functionality** d

*Rationale:* Basic functionality.

–

cases).

*Rationale:* Basic functionality.

–

<span id="page-22-2"></span>c*[\(RS\\_Main\\_00060,](#page-25-4) [RS\\_Main\\_00200\)](#page-25-2)*

The Crypto Stack interfaces should support simultaneous cooperative usage of multiple software or hardware based cryptography implementations, which can

implementation of cryptography for usage in different application domains.

implement the concept of non-extractable keys (HSMs/TPMs).

**[RS\_CRYPTO\_02403] The Crypto Stack shall support isolating keys and requests**

*Description:* In a multi-tenant scenario the Crypto Stack shall implement an individual logical

<span id="page-23-0"></span>**[RS\_CRYPTO\_02404] Design of the Crypto Stack interfaces shall support mini-**

computational units in following computing.

without any extra/useless calculations.

computed artifacts in following transformations.

5

— AUTOSAR CONFIDENTIAL —

view of available session keys and active operations for each tenant.

A application using the Crypto Stack should not be able to observe or

manipulate the list of active keys and crypto operations of another application

Design of the Crypto Stack interfaces shall support consumptions minimization

• It should be possible to reuse out-of-use memory regions or hardware

• Interfaces design should allow an optimal usage of transformations, i.e.

Document ID 889: AUTOSAR\_RS\_Cryptography

5

• Granularity of transformations should allow re-usage of already

*Rationale:* Single ECU can have a few different HSMs/TPMs and additional software

<span id="page-23-1"></span>c*[\(RS\\_Main\\_00330,](#page-25-1) [RS\\_Main\\_00410,](#page-26-1) [RS\\_Main\\_00445,](#page-26-0) [RS\\_Main\\_00514\)](#page-27-0)*

(error injection, timing side-channels, etc.).

of storage and computational resources:

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

–

–

c*[\(RS\\_Main\\_00514,](#page-27-0) [RS\\_Main\\_00330\)](#page-25-1)*

**mization of resources consumption** d

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

24 of 29

d

4

<span id="page-24-0"></span>**[RS\_CRYPTO\_02405] The Crypto Stack shall support the key slots identification**

*Description:* The Crypto Stack shall support some type of unique logical key slot identifiers

**[RS\_CRYPTO\_02406] The Crypto Stack shall support its efficient usage in the**

*Rationale:* The Crypto Stack can be used by applications working in any of mentioned

— AUTOSAR CONFIDENTIAL —

modes ("real-time" or "non-real-time").

The Crypto Stack implementation shall enable its efficient usage in the

resources allocation requests is not limited by the deterministic time).

"real-time" mode (when any resources allocation request should be processed in deterministic time) and in the "non-real-time" mode (when processing of the

Document ID 889: AUTOSAR\_RS\_Cryptography

Application needs some simple identification mechanism of logical key slots that is independent from the deployment results, so that these slots identifiers

definable by application designers/developers.

can be directly defined in the executable code.

operations.

**in a way independent from a concrete deployment** d

<span id="page-24-1"></span>c*[\(RS\\_Main\\_00060,](#page-25-4) [RS\\_Main\\_00150,](#page-25-3) [RS\\_Main\\_00410\)](#page-26-1)*

c*[\(RS\\_Main\\_00060,](#page-25-4) [RS\\_Main\\_00150,](#page-25-3) [RS\\_Main\\_00410\)](#page-26-1)*

*Rationale:* Efficient implementation.

–

–

**"real-time" and "non-real-time" modes** d

–

*Dependencies:* – *Use Case:* –

c*[\(RS\\_Main\\_00200\)](#page-25-2)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

25 of 29

minimal sizes.

4 • Interfaces design should support minimization of required copy

• Interfaces design should define supplementary data structures of

> [\[RS\\_CRYPTO\\_02301\]](#page-18-0) [\[RS\\_CRYPTO\\_02306\]](#page-20-0) [\[RS\\_CRYPTO\\_02308\]](#page-21-0) [\[RS\\_CRYPTO\\_02310\]](#page-22-0) [\[RS\\_CRYPTO\\_02311\]](#page-22-1) [\[RS\\_CRYPTO\\_02405\]](#page-24-0) [\[RS\\_CRYPTO\\_02406\]](#page-24-1)

> [\[RS\\_CRYPTO\\_02105\]](#page-11-0) [\[RS\\_CRYPTO\\_02116\]](#page-15-0) [\[RS\\_CRYPTO\\_02308\]](#page-21-0) [\[RS\\_CRYPTO\\_02405\]](#page-24-0) [\[RS\\_CRYPTO\\_02406\]](#page-24-1)

> [\[RS\\_CRYPTO\\_02003\]](#page-5-2) [\[RS\\_CRYPTO\\_02311\]](#page-22-1) [\[RS\\_CRYPTO\\_02404\]](#page-23-0)

> [\[RS\\_CRYPTO\\_02002\]](#page-5-1) [\[RS\\_CRYPTO\\_02003\]](#page-5-2) [\[RS\\_CRYPTO\\_02004\]](#page-6-0) [\[RS\\_CRYPTO\\_02007\]](#page-8-0) [\[RS\\_CRYPTO\\_02008\]](#page-8-1) [\[RS\\_CRYPTO\\_02009\]](#page-9-0) [\[RS\\_CRYPTO\\_02101\]](#page-9-1) [\[RS\\_CRYPTO\\_02102\]](#page-10-0) [\[RS\\_CRYPTO\\_02103\]](#page-10-1) [\[RS\\_CRYPTO\\_02104\]](#page-10-2) [\[RS\\_CRYPTO\\_02105\]](#page-11-0) [\[RS\\_CRYPTO\\_02106\]](#page-11-1) [\[RS\\_CRYPTO\\_02107\]](#page-11-2) [\[RS\\_CRYPTO\\_02109\]](#page-12-0) [\[RS\\_CRYPTO\\_02110\]](#page-13-0) [\[RS\\_CRYPTO\\_02111\]](#page-13-1) [\[RS\\_CRYPTO\\_02112\]](#page-13-2) [\[RS\\_CRYPTO\\_02113\]](#page-14-0) [\[RS\\_CRYPTO\\_02114\]](#page-14-1) [\[RS\\_CRYPTO\\_02401\]](#page-22-2) [\[RS\\_CRYPTO\\_02403\]](#page-23-1)

<span id="page-25-0"></span>**4 Requirements Tracing**

of these.

26 of 29

The following table references the features specified in [\[2\]](#page-28-2) and links to the fulfillments

**Feature Description Satisfied by**

interface for communication between Applications

reallocation of AUTOSAR Application Software

<span id="page-25-1"></span>**[RS\_Main\_00330]** No description [\[RS\\_CRYPTO\\_02001\]](#page-5-0)

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

<span id="page-25-4"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-25-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-25-2"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

> [\[RS\\_CRYPTO\\_02005\]](#page-6-1) [\[RS\\_CRYPTO\\_02006\]](#page-7-0) [\[RS\\_CRYPTO\\_02008\]](#page-8-1) [\[RS\\_CRYPTO\\_02009\]](#page-9-0) [\[RS\\_CRYPTO\\_02107\]](#page-11-2) [\[RS\\_CRYPTO\\_02109\]](#page-12-0) [\[RS\\_CRYPTO\\_02110\]](#page-13-0) [\[RS\\_CRYPTO\\_02111\]](#page-13-1) [\[RS\\_CRYPTO\\_02112\]](#page-13-2) [\[RS\\_CRYPTO\\_02114\]](#page-14-1) [\[RS\\_CRYPTO\\_02115\]](#page-15-1) [\[RS\\_CRYPTO\\_02201\]](#page-15-2) [\[RS\\_CRYPTO\\_02202\]](#page-16-0) [\[RS\\_CRYPTO\\_02203\]](#page-16-1) [\[RS\\_CRYPTO\\_02204\]](#page-16-2) [\[RS\\_CRYPTO\\_02205\]](#page-17-1) [\[RS\\_CRYPTO\\_02206\]](#page-17-0) [\[RS\\_CRYPTO\\_02207\]](#page-17-2) [\[RS\\_CRYPTO\\_02208\]](#page-18-1) [\[RS\\_CRYPTO\\_02209\]](#page-18-2) [\[RS\\_CRYPTO\\_02302\]](#page-19-0) [\[RS\\_CRYPTO\\_02304\]](#page-19-1) [\[RS\\_CRYPTO\\_02305\]](#page-19-2) [\[RS\\_CRYPTO\\_02307\]](#page-20-1) [\[RS\\_CRYPTO\\_02308\]](#page-21-0) [\[RS\\_CRYPTO\\_02309\]](#page-21-1) [\[RS\\_CRYPTO\\_02401\]](#page-22-2) [\[RS\\_CRYPTO\\_02405\]](#page-24-0) [\[RS\\_CRYPTO\\_02406\]](#page-24-1)

> [\[RS\\_CRYPTO\\_02003\]](#page-5-2) [\[RS\\_CRYPTO\\_02101\]](#page-9-1) [\[RS\\_CRYPTO\\_02103\]](#page-10-1) [\[RS\\_CRYPTO\\_02104\]](#page-10-2) [\[RS\\_CRYPTO\\_02105\]](#page-11-0) [\[RS\\_CRYPTO\\_02108\]](#page-12-1) [\[RS\\_CRYPTO\\_02109\]](#page-12-0) [\[RS\\_CRYPTO\\_02201\]](#page-15-2) [\[RS\\_CRYPTO\\_02202\]](#page-16-0) [\[RS\\_CRYPTO\\_02203\]](#page-16-1) [\[RS\\_CRYPTO\\_02204\]](#page-16-2) [\[RS\\_CRYPTO\\_02205\]](#page-17-1) [\[RS\\_CRYPTO\\_02206\]](#page-17-0) [\[RS\\_CRYPTO\\_02207\]](#page-17-2) [\[RS\\_CRYPTO\\_02208\]](#page-18-1) [\[RS\\_CRYPTO\\_02209\]](#page-18-2) [\[RS\\_CRYPTO\\_02401\]](#page-22-2)

Document ID 889: AUTOSAR\_RS\_Cryptography

<span id="page-26-1"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

<span id="page-26-0"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

27 of 29

crypto-specific HW and SW

— AUTOSAR CONFIDENTIAL —

commonly used by Application Software to support

> [\[RS\\_CRYPTO\\_02003\]](#page-5-2) [\[RS\\_CRYPTO\\_02004\]](#page-6-0) [\[RS\\_CRYPTO\\_02005\]](#page-6-1) [\[RS\\_CRYPTO\\_02006\]](#page-7-0) [\[RS\\_CRYPTO\\_02007\]](#page-8-0) [\[RS\\_CRYPTO\\_02008\]](#page-8-1) [\[RS\\_CRYPTO\\_02009\]](#page-9-0) [\[RS\\_CRYPTO\\_02101\]](#page-9-1) [\[RS\\_CRYPTO\\_02102\]](#page-10-0) [\[RS\\_CRYPTO\\_02103\]](#page-10-1) [\[RS\\_CRYPTO\\_02104\]](#page-10-2) [\[RS\\_CRYPTO\\_02105\]](#page-11-0) [\[RS\\_CRYPTO\\_02106\]](#page-11-1) [\[RS\\_CRYPTO\\_02107\]](#page-11-2) [\[RS\\_CRYPTO\\_02108\]](#page-12-1) [\[RS\\_CRYPTO\\_02109\]](#page-12-0) [\[RS\\_CRYPTO\\_02110\]](#page-13-0) [\[RS\\_CRYPTO\\_02111\]](#page-13-1) [\[RS\\_CRYPTO\\_02112\]](#page-13-2) [\[RS\\_CRYPTO\\_02113\]](#page-14-0) [\[RS\\_CRYPTO\\_02114\]](#page-14-1) [\[RS\\_CRYPTO\\_02115\]](#page-15-1) [\[RS\\_CRYPTO\\_02116\]](#page-15-0) [\[RS\\_CRYPTO\\_02201\]](#page-15-2) [\[RS\\_CRYPTO\\_02202\]](#page-16-0) [\[RS\\_CRYPTO\\_02203\]](#page-16-1) [\[RS\\_CRYPTO\\_02204\]](#page-16-2) [\[RS\\_CRYPTO\\_02205\]](#page-17-1) [\[RS\\_CRYPTO\\_02206\]](#page-17-0) [\[RS\\_CRYPTO\\_02207\]](#page-17-2) [\[RS\\_CRYPTO\\_02208\]](#page-18-1) [\[RS\\_CRYPTO\\_02209\]](#page-18-2) [\[RS\\_CRYPTO\\_02305\]](#page-19-2) [\[RS\\_CRYPTO\\_02306\]](#page-20-0) [\[RS\\_CRYPTO\\_02307\]](#page-20-1) [\[RS\\_CRYPTO\\_02401\]](#page-22-2) [\[RS\\_CRYPTO\\_02403\]](#page-23-1)

<span id="page-27-0"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

28 of 29

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

<span id="page-28-0"></span>**5 References**

29 of 29

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Cryptography

<span id="page-28-1"></span>[1] Standardization Template

AUTOSAR\_RS\_Features

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-28-2"></span>[2] Requirements on AUTOSAR Features