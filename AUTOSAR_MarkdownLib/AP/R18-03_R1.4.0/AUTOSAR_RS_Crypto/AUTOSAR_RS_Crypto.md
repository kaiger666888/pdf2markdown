• Existing requirements are corrected • Additional requirements are added

Document ID 889: AUTOSAR\_RS\_Crypto

• Initial release

**Document Title** Requirements on Cryptography

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 889

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

1 of 27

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

2 of 27

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Requirements Specification](#page-5-0) 6

[4 Requirements Tracing](#page-23-0) 24

[5 References](#page-26-0) 27

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

[3.1 Functional Overview](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [3.2 Crypto Stack](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 27

<span id="page-3-0"></span>**1 Scope of Document**

Platform.

4 of 27

This document specifies requirements on the Crypto Stack of the AUTOSAR Adaptive

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-4-0"></span>**2 Conventions to be used**

Traceability.

for Traceability.

5 of 27

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template [\[1\]](#page-26-1), chapter Support for

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template [\[1\]](#page-26-1), chapter Support

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-5-0"></span>**3 Requirements Specification**

The AUTOSAR Adaptive Platform provides functionality to perform cryptographic op-

<span id="page-5-4"></span>**[RS\_CRYPTO\_02001] The Crypto Stack shall conceal symmetric keys from the**

Symmetric key values shall only be exported in a secure format.

<span id="page-5-5"></span>**[RS\_CRYPTO\_02002] The Crypto Stack shall conceal asymmetric private keys**

via "opaque" interfaces, preventing the key values disclosure.

<span id="page-5-3"></span>**[RS\_CRYPTO\_02003] The Crypto Stack shall support generation and usage of**

— AUTOSAR CONFIDENTIAL —

the risk of key compromise. If symmetric key values are stored in the application, centralized key management (e.g. renewal) is hard.

interfaces, preventing the key values disclosure.

There shall be no interfaces for the users to work with symmetric key values directly. The symmetric key values shall be hidden, but usable via "opaque"

If symmetric key values are available in the application at runtime it increases

There shall be no interfaces for the users to work with asymmetric private key values directly. The asymmetric private key values shall be hidden, but usable

Asymmetric private key values shall only be exported in a secure format.

If asymmetric private key values are available in the application at runtime it increases the risk of key compromise. If asymmetric private key values are stored in the application, centralized key management (e.g. renewal) is hard.

Document ID 889: AUTOSAR\_RS\_Crypto

erations by using standardized interfaces and associated modeling.

<span id="page-5-1"></span>**3.1 Functional Overview**

<span id="page-5-2"></span>**3.2 Crypto Stack**

*Type:* draft

**users** d

*Description:*

*Rationale:*

*Supporting*

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00330\)](#page-23-1)*

**from the users** d

*Description:*

*Rationale:*

*Supporting*

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00330\)](#page-23-1)*

*Type:* draft

**session keys** d

6 of 27

*Type:* draft

Interfaces of the Crypto Stack should support generation of session symmetric and asymmetric keys. Usage of session and permanent keys should be similar

The Crypto Stack shall ensure the secure destruction of the session keys after

• The session or "one-time" keys are required for implementation of

The Crypto Stack shall support secure storage of the following cryptographic

Correspondent protection measures should be applied to each artifact

according to its type: confidentiality, integrity, authenticity.

<span id="page-6-1"></span>**[RS\_CRYPTO\_02005] The Crypto Stack shall support unique identification of**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

• Session keys should not occupy persistent slots due to their transient

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Dependencies:* – *Use Case:* –

*Material:* –

**cryptographic artifacts** d

artifacts:

*Rationale:* Basic functionality.

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Dependencies:* – *Use Case:* –

*Material:* –

**cryptographic objects** d

*Type:* draft

*Supporting*

7 of 27

*Type:* draft

for applications.

finishing of their usage.

nature.

multiple cryptographic protocols.

c*[\(RS\\_Main\\_00200,](#page-23-2) [RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514\)](#page-25-0)*

• Secret, Private and Public Keys

• Certificate Signing Requests

• Certificate Revocation Lists

• Certificates and Certificate Chains

• Password Hashes

• Secret Seeds

• Algorithm-specific Domain Parameters • Symmetric or asymmetric Signatures

<span id="page-6-0"></span>**[RS\_CRYPTO\_02004] The Crypto Stack shall support secure storage of different**

The Crypto Stack shall assign and keep a globally unique identifier to any produced cryptographic artifact, if it can be saved or exported (i.e. if it may be

At least the unique identification of cryptographic objects is required for

<span id="page-7-2"></span>**[RS\_CRYPTO\_02006] The key objects' identifiers supported by Crypto Stack**

**shall provide information about "origin" and "version" of the key** d

the "origin" should be global.

other cryptographic artifacts too.

definition of dependencies between different objects. Also the unique identifiers can be used for general searching of concrete instances and prevention of

The Crypto Stack shall provide interfaces for observing a version and a source of any saveable or exportable key. The uniqueness of the identifiers should stay actual after provisioning of a key to different ECUs. Therefore uniqueness of

Similar approach about unique identification of "origin" should be applied to

The "secret seed" can represent some key material that cannot be directly loaded to a key input of some transformation, but it is used for derivation of concrete "slave" keys. Also the secret seed can be used for loading to a "non-key" input (like salt / nonce / initialization vector) of some cryptographic transformation, but specific application can need to keep it in secret too. For such secret objects the Crypto Stack shall support protection measures

talk about the version of a key without knowledge about its origin.

<span id="page-7-0"></span>**[RS\_CRYPTO\_02007] The Crypto Stack shall support handling of "secret seeds"**

*Rationale:* Disclosure of the secret seeds can lead to compromising of whole crypto

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

An application logic can depend on from the current version of a key and/or its source. At least, a key slot owner application requires it. Also it is impossible to

referenced in the future).

duplication.

c*[\(RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Dependencies:* RS\_CRYPTO\_02005

c*[\(RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

similar to the keys.

protocol.

<span id="page-7-1"></span>c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00514\)](#page-25-0)*

**in a way similar to secret keys** d

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Supporting*

8 of 27

*Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

**[RS\_CRYPTO\_02008] The Crypto Stack shall support restrictions of the allowed**

types that can be executed using this key or seed object.

<span id="page-8-0"></span>**[RS\_CRYPTO\_02009] For each key slot the Crypto Stack shall support separation**

Only single "owner" application should be responsible for maintenance of consistency of the key slot content. The "owner" application can execute saving

The list of "user" applications should be coordinated with the "owner"

requires application of a non-trivial synchronization logic and integrity /

way to provide a "cryptographic service" without dedicated service

way to provide a cryptographic service to third-party applications.

*Use Case:* Some Key Management application can be "Owner" of all platform specific

— AUTOSAR CONFIDENTIAL —

Adding an untrusted application to the "users" list can compromise all other

Allowing the "user" access to a key slot to third-party application is a simplest

implementation (it is applicable in simplest use-cases only), but inappropriate granting access to private or secret keys can lead to the application or whole

Therefore the implementation of a dedicated service should be a preferable

Document ID 889: AUTOSAR\_RS\_Crypto

untrusted by the "owner", then for the "owner" application it means

All other applications can be granted by the "user" access right only. The "user" access allow loading of the key slot content to a cryptographic transformation context (according to defined key usage permissions). The "owner" application

application supplier, because if just "user" access is granted to an application

If two or more applications have the right to update some key slot, then each of them cannot trust to the key slot content, because potentially the content can be updated by a compromised application. Therefore support of such use-case

**of applications access rights on two categories: owner and users** d

also can have some "user" permissions.

and erasing of key slot content.

compromising.

applications.

*Dependencies:* RS\_CRYPTO\_02008

keys.

authentication control.

system compromising.

The Crypto Stack shall keep the usage restriction information together with correspondent key or secret seed object and use this information every time, when an application tries to load the object to specific transformation context. The allowed usage scope should specify a list of cryptographic transformation

The restriction of allowed usage of keys/seeds on the platform level prevents their inappropriate usage by untrusted or compromised applications. In such way, simple "cryptography restriction services" (like "encrypt only", "decrypt only", "verify only", etc.) can be provided without implementation of dedicated services, but just via granting restricted usage access to correspondent keys.

**usage scope for keys and "secret seeds"** d

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Type:* draft

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

9 of 27

*Material:* –

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00514\)](#page-25-0)*

API logic attacks).

**tographic key material from a base key material** d

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00514\)](#page-25-0)*

access to the plain key material.

**cryptographic keys with another entity** d

*Rationale:* Establish common secret

access to the plain key material.

**tographic keys for all supported primitives** d

*Type:* draft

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

10 of 27

*Supporting*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Rationale:* Key confidentiality

**incompatible or insecure ways** d

c*[\(RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00330\)](#page-23-1)*

<span id="page-9-0"></span>**[RS\_CRYPTO\_02101] The Crypto Stack shall provide interfaces to generate cryp-**

<span id="page-9-1"></span>**[RS\_CRYPTO\_02102] The Crypto Stack shall prevent keys from being used in**

<span id="page-9-2"></span>**[RS\_CRYPTO\_02103] The Crypto Stack shall support primitives to derive cryp-**

*Description:* The Crypto Stack shall support deriving cryptographic keys using a well-defined

<span id="page-9-3"></span>**[RS\_CRYPTO\_02104] The Crypto Stack shall support a primitive to exchange**

*Description:* The Crypto Stack shall support exchanging cryptographic keys without getting

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

*Rationale:* Generating multiple well-defined symmetric keys from a base key

algorithm from a base key without getting access to the plain key material.

The Crypto Stack should detect and prevent use of keys with incompatible algorithms. Keys managed by the Crypto Stack shall be associated with information to detect and prevent use with conflicting or privileged operations.

Protect against unauthorized or incompatible operations that jeapardize confidentiality and integrity of key material (information leakage, key conjuring,

*Description:* The Crypto Stack shall support creating cryptographic keys without getting

*Use Case:* Establish TLS session keys

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00514\)](#page-25-0)*

<span id="page-10-0"></span>**[RS\_CRYPTO\_02105] The Crypto Stack shall provide interfaces to import and export cryptographic keys into or from a local key storage or a session objects** d

without getting access to the plain key material.

authenticity of the exported/imported key object.

ones (according to an application preference).

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00150\)](#page-23-3)*

*Rationale:* Passwords are the simplest and widely used method for human users

*Rationale:* Support secure distribution of keys from a backend system and/or migration or

<span id="page-10-1"></span>**[RS\_CRYPTO\_02106] The Crypto Stack shall provide interfaces for secure pro-**

<span id="page-10-2"></span>**[RS\_CRYPTO\_02107] The Crypto Stack shall support the algorithm specification**

*Rationale:* Inappropriate usage of a key (including a session key) can lead to leakage of confidential information or other type of compromising.

— AUTOSAR CONFIDENTIAL —

The Crypto Stack shall support password based key derivation and secure password hashing. Passwords should be processed in a manner preventing

Interfaces of the Crypto Stack shall support a possibility to provide a full or basic specification of the target cryptographic algorithm for any key generation (symmetric and asymmetric primitives) or key derivation (symmetric primitives

Document ID 889: AUTOSAR\_RS\_Crypto

categories: persistent or session.

backup of keys between systems.

their disclosure.

authentication.

**in any key generation or derivation request** d

only) requests.

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Dependencies:* RS\_CRYPTO\_02102

The Crypto Stack shall support importing and exporting cryptographic keys

The export and import procedures should ensure confidentiality, integrity and

The Crypto Stack shall support importing of key objects to persistent or session

The Crypto Stack shall support exporting key objects of both life time

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Description:*

11 of 27

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

**cessing of passwords** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Use Case:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

**and usage of algorithm-specific domain parameters** d

domain parameters too.

**Storage" for all cryptographic artifacts used on the ECU** d

<span id="page-11-2"></span>**[RS\_CRYPTO\_02108] The Crypto Stack shall provide interfaces for management**

<span id="page-11-0"></span>**[RS\_CRYPTO\_02109] The Crypto Stack shall support a logically centralized "Key**

simultaneously with a key storage hosted in encrypted files.

<span id="page-11-1"></span>**[RS\_CRYPTO\_02110] The Crypto Stack shall support the prototyping of applica-**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

convenient in implementation and usage.

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514\)](#page-25-0)*

**tions' access rights and content restrictions of key slot resources** d

An application should maximally abstract from details where and how a concrete key (or other cryptographic artifacts) is stored physically, but the Crypto Stack should support cooperative usage of any artifacts by applications.

A few trusted applications can have a need to use some keys (or other artifacts) cooperatively. Applications' access rights to all key slots should be controlled by the IAM. Therefore the logically centralized "Key Storage" is more

Physically the "Key Storage" can be presented by a few storage instances with different levels of protection, e.g. HSM/TPM internal storage can be used

Interfaces of the Crypto Stack shall support a possibility to share some

common domain parameters for configuration of different primitive's instances. A single set of domain parameters can be used with different key values. In most cases domain parameters are public configuration attribute of an algorithm, but Crypto Stack API should support the confidential storage of

Most of modern asymmetric cryptographic algorithms use domain parameters, also some symmetric algorithms expects specific configuration parameters. The set of additional parameters required by some algorithm depends from the algorithm only and cannot be predicted in the general primitive's interface.

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

12 of 27

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514\)](#page-25-0)*

The Crypto Stack shall support allocation of key slots during deployment of an

restrictions of the new key slots should be defined according to the application

The usage restrictions of a session key can be defined only by the application itself. Also the key slot prototype can miss or have only partial specification of the content restriction, in such way providing some flexibility to the application.

The Crypto Stack shall execute export/import of a key object together with its

These information must be part of integrity control of the exported/imported key

Document ID 889: AUTOSAR\_RS\_Crypto

Key slot content restrictions and access rights required by the slots owning application depend on the application design and therefore they should be

application owning correspondent key slots. Access rights and content

supplied as a part of application deployment package.

<span id="page-12-0"></span>**[RS\_CRYPTO\_02111] The Crypto Stack shall provide applications a possibility**

*Description:* Interfaces of the Crypto Stack shall support the possibility to define the allowed usage restrictions of any new generated or derived key.

<span id="page-12-1"></span>**[RS\_CRYPTO\_02112] The Crypto Stack shall execute export/import of a key**

• Unique identifier (at least "origin" and "version") • Assigned cryptographic algorithm specification

<span id="page-12-2"></span>**[RS\_CRYPTO\_02113] The Crypto Stack interfaces shall support control of the**

— AUTOSAR CONFIDENTIAL —

whole meta information, which should include:

• Allowed usage restrictions

object and optionally can be encrypted.

*Rationale:* The whole key's meta information is required for its correct application.

**to define usage restrictions of any new generated or derived key** d

manifest at the allocation time.

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

**exportability property of a key object** d

**value together with its meta information** d

*Description:*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

*Description:*

*Supporting*

13 of 27

*Dependencies:* – *Use Case:* –

*Material:* –

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* RS\_CRYPTO\_02008

Owner application executing generation or importing of a cryptographic object

shall have possibility to restrict the exportability property of the

*Rationale:* Unauthorized export of a key (even in encrypted form) can compromise the

<span id="page-13-1"></span>**[RS\_CRYPTO\_02114] The Crypto Stack shall support the possibility to restrict**

*Description:* The Crypto Stack shall support individual restrictions of the allowed key usage

<span id="page-13-2"></span>**[RS\_CRYPTO\_02115] The Crypto Stack shall enforce assigning required domain**

<span id="page-13-0"></span>**[RS\_CRYPTO\_02116] The Crypto Stack shall support the version control of key**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

**objects kept in the Key Storage according to the key slot prototype** d

If some cryptographic algorithm requires specification of domain parameters then key generation or key derivation procedures producing key for this algorithm shall enforce direct specification of the domain parameters for the target key. Changing of the domain parameters assigned to an existing key

The Crypto Stack implementation may provide some well-known domain parameters specified in some standards via their standardized names.

For some asymmetric algorithms specification of a key is possible only in context of concrete domain parameters. Usage of a single (symmetric or asymmetric) key together with different domain parameters of its algorithm can

**the allowed usage of a key individually to each user application** d

*Rationale:* This approach extends the access rights configuration flexibility.

generated/imported object.

for each user application.

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

should be impossible.

lead to security risks.

**parameters to a key in its generation or derivation procedure** d

system.

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Supporting*

*Description:*

*Rationale:*

*Supporting*

14 of 27

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

*Description:*

*Supporting*

A key slot prototype shall allow to define a source of keys and switch on the

The version control mechanism must keep the version of a last key saved in the

The Crypto Stack must allow saving of a new key object to a key slot with

enabled version control only if the key version will be increased.

*Rationale:* The basic version control logic must be implemented by the Crypto Stack and

<span id="page-14-0"></span>**[RS\_CRYPTO\_02201] The Crypto Stack shall provide interfaces to use symmetric**

<span id="page-14-1"></span>**[RS\_CRYPTO\_02202] The Crypto Stack shall provide interfaces to use asymmet-**

<span id="page-14-2"></span>**[RS\_CRYPTO\_02203] The Crypto Stack shall provide interfaces to use message**

*Description:* The Crypto Stack shall support creating and verifying message authentication

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

*Description:* The Crypto Stack shall support encrypting and decrypting data using an algorithm for asymmetric encryption/decryption primitives.

*Description:* The Crypto Stack shall support encrypting and decrypting data using an algorithm for symmetric encryption/decryption primitives.

version control mechanism for this key slot content.

slot even after erasing of a key value.

should be transparent for applications.

*Dependencies:* RS\_CRYPTO\_02109, RS\_CRYPTO\_02110

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

*Rationale:* SecOC using MACs to authenticate messages

codes (MAC).

*Description:*

*Supporting*

*Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

15 of 27

*Supporting*

*Rationale:* Encrypted data

**authentication code primitives** d

*Supporting*

c*[\(RS\\_Main\\_00150,](#page-23-3) [RS\\_Main\\_00514\)](#page-25-0)*

**encryption and decryption primitives** d

*Rationale:* Encrypted communication

**ric encryption and decryption primitives** d

*Supporting*

*Material:* –

**nature primitives** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

16 of 27

*Supporting*

**primitives** d

*Supporting*

**tives** d

*Rationale:* Digitally signed updates

*Rationale:* Signature verification

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

*Rationale:* Authenticated encrypted communication

**cated symmetric encryption and decryption primitives** d

numbers.

<span id="page-15-0"></span>**[RS\_CRYPTO\_02204] The Crypto Stack shall provide interfaces to use digital sig-**

<span id="page-15-1"></span>**[RS\_CRYPTO\_02205] The Crypto Stack shall provide interfaces to use hashing**

*Description:* The Crypto Stack shall support creating and verifying cryptographic hashes.

<span id="page-15-2"></span>**[RS\_CRYPTO\_02206] The Crypto Stack shall provide interfaces to configure and use random number generation primitives directly or indirectly by other primi-**

*Description:* The Crypto Stack shall support generating cryptographically strong random

*Rationale:* Random numbers are required to generate cryptographic keys, nonces and

*Use Case:* Once configured random number generator is used by different primitives.

<span id="page-15-3"></span>**[RS\_CRYPTO\_02207] The Crypto Stack shall provide interfaces to use authenti-**

— AUTOSAR CONFIDENTIAL —

algorithm for authenticated symmetric encryption/decryption primitives.

Document ID 889: AUTOSAR\_RS\_Crypto

*Description:* The Crypto Stack shall support encrypting and decrypting data using an

other inputs to cryptographic protocols.

*Description:* The Crypto Stack shall support creating and verifying digital signatures.

*Dependencies:* – *Use Case:* –

*Material:* –

**key wrapping primitives** d

form. *Rationale:* Secure keys transportation.

**ric key encapsulation primitives** d

*Rationale:* Secure keys transportation.

*Use Case:* Export/Import of key material.

*Use Case:* Export/Import of key material.

*Type:* draft

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

*Dependencies:* RS\_CRYPTO\_02001, RS\_CRYPTO\_02002

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

c*[\(RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00410\)](#page-24-1)*

<span id="page-16-1"></span>**[RS\_CRYPTO\_02208] The Crypto Stack shall provide interfaces to use symmetric**

<span id="page-16-2"></span>**[RS\_CRYPTO\_02209] The Crypto Stack shall provide interfaces to use asymmet-**

mechanism together with the symmetric key wrapping.

<span id="page-16-0"></span>**[RS\_CRYPTO\_02301] The Crypto Stack API shall provide a standardized header**

*Rationale:* The applications code shall be reusable across different implementations of the

<span id="page-16-3"></span>**[RS\_CRYPTO\_02302] The Crypto Stack API shall support a streaming approach**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

*Description:* The application shall use standardized header files to abstract from the

underlying implementation and platform.

AUTOSAR Adaptive platform.

*Dependencies:* RS\_CRYPTO\_02001, RS\_CRYPTO\_02002, RS\_CRYPTO\_02208

The Crypto Stack shall support symmetric authenticated encrypting/decrypting or wrapping/unwrapping of key values unavailable for applications in a plain

The Crypto Stack shall support asymmetric key encapsulation mechanism for

secure transportation of key values. It should be possible to use this

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Material:* –

**files structure** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-23-4)*

*Supporting*

d

17 of 27

*Material:* –

*Type:* draft

*Description:* Some primitives are generally used to process large amounts of data. This data may be streamed into the Crypto Stack in multiple smaller pieces.

<span id="page-17-0"></span>**[RS\_CRYPTO\_02303] The Crypto Stack API shall support asynchronous opera-**

*Description:* Some primitives may take a long time to complete and thus completion may be

<span id="page-17-1"></span>**[RS\_CRYPTO\_02304] The Crypto Stack API should support the possibility to**

*Rationale:* Basic functionality, e.g. it is required for "on-the-fly" encryption/decryption of a

<span id="page-17-2"></span>**[RS\_CRYPTO\_02305] The Crypto Stack design shall separate cryptographic API**

— AUTOSAR CONFIDENTIAL —

The Crypto Stack API should support the possibility to utilize the especial benefit of stream ciphers in the "counter mode" (like CTR or GCM) to move

The Crypto Stack interfaces providing cryptographic transformations should be logically separated from interfaces providing access control to key slots of the

The key access functionality supposes interaction with the IAM framework, but the cryptography implementation independent from this. Therefore separation of these two functional sub-domains simplifies implementation, support and

Each of these sub-domains can be upgraded independently from another one.

Document ID 889: AUTOSAR\_RS\_Crypto

**move a state of a "counter mode" stream cipher to a random position** d

their states to random positions directly.

large data storage.

permanent Key Storage.

extending of the whole Crypto Stack.

communicated in an asynchronous fashion.

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00410\)](#page-24-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00410\)](#page-24-1)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00410\)](#page-24-1)*

**from key access API** d

*Type:* draft

*Supporting*

*Description:*

*Supporting*

*Description:*

*Rationale:*

18 of 27

*Supporting*

**tion** d

*Rationale:* Basic functionality

*Rationale:* Basic functionality

*Dependencies:* – *Use Case:* –

*Material:* –

**Key Infrastructure (PKI)** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

**from the PKI API** d

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

c*[\(RS\\_Main\\_00060,](#page-23-4) [RS\\_Main\\_00514\)](#page-25-0)*

c*[\(RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00514\)](#page-25-0)*

specific ones.

<span id="page-18-0"></span>**[RS\_CRYPTO\_02306] The Crypto Stack shall support integration with a Public**

*Rationale:* PKI is a widely used modern mean to facilitate the secure electronic transfer of

<span id="page-18-2"></span>**[RS\_CRYPTO\_02307] The Crypto Stack design shall separate cryptographic API**

*Description:* The Crypto Stack interfaces providing cryptographic transformations should be

<span id="page-18-1"></span>**[RS\_CRYPTO\_02308] The Crypto Stack shall support a unified cryptographic**

— AUTOSAR CONFIDENTIAL —

utilization of isolated private/secret contexts.

**primitives naming convention, common for all suppliers** d

logically separated from interfaces providing PKI related functionality.

key-less or public key cryptographic transformations, i.e. it doesn't need

The Crypto Stack should provide interfaces for mapping of unified (Crypto Stack supplier independent) cryptographic primitives' names to some supplier

Document ID 889: AUTOSAR\_RS\_Crypto

Main responsibility of the PKI functional domain is parsing and production of data structures in specific formats. Functionally, the PKI is a "consumer" of a cryptography implementation, and main functionality of the client-side PKI uses

Each of these sub-domains can be upgraded independently from another one.

The Crypto Stack shall support integration with a Public Key Infrastructure (PKI). For this reason it shall provide interfaces for at least: certificate parsing and verification, validation of certificate chains, creation of Certificate Signing Requests (CSR), storing and updating Certificate Revocation Lists (CRL) and Delta CRLs for following usage by the stack, certificate validation via the Online Certificate Status Protocol (OCSP), ordering and transmission of certificates in certificate chains (full or partial), updating a defined set of root certificates.

information between untrusted parties for a range of network activities.

*Supporting*

*Description:*

*Supporting*

*Rationale:*

*Supporting*

*Description:*

19 of 27

*Rationale:* Introduction of the unified naming convention allows to enable development of

<span id="page-19-2"></span>**[RS\_CRYPTO\_02309] The Crypto Stack API shall support the run-time config-**

available after some "handshake" protocol execution only.

<span id="page-19-0"></span>**[RS\_CRYPTO\_02310] The Crypto Stack API shall support an efficient mechanism**

cryptographic primitives and find out all their properties at run-time.

In some use cases an application may not know in advance which concrete primitive it will use for data processing. For example this information can stay

Also the possibility to observe properties of currently used object or context is

The Crypto Stack should deliver comprehensive information about an error state what was detected. This information should be enough to recognize the error conditions and make decision how to recover from the error state and continue execution. The delivering mechanism should be convenient for applications' developers and satisfy the Autosar AP C++14 Coding Guidelines.

Note: The error states are not expected to be seen in normal program

<span id="page-19-1"></span>**[RS\_CRYPTO\_02311] The Crypto Stack API specification should be complete**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

*Description:* A consumer application should have a possibility to select concrete

very useful for the application debugging.

portable application source code.

c*[\(RS\\_Main\\_00060,](#page-23-4) [RS\\_Main\\_00150,](#page-23-3) [RS\\_Main\\_00410\)](#page-24-1)*

*Dependencies:* – *Use Case:* –

*Material:* –

**urable usage style** d

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00410\)](#page-24-1)*

**of error states notification** d

execution.

**and allow flexible usage of the stack functionality** d

*Rationale:* Basic functionality.

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-23-4)*

*Type:* draft

*Type:* draft

*Supporting*

*Rationale:*

*Supporting*

*Description:*

*Supporting*

20 of 27

The Crypto Stack API should have complete specification, i.e. all referenced

A set of interfaces, methods and types specified by the Crypto Stack API shall allow efficient usage of the Crypto Stack functionality in different tasks (use

The Crypto Stack interfaces should support simultaneous cooperative usage of multiple software or hardware based cryptography implementations, which can

implementation of cryptography for usage in different application domains.

interfaces and generic data types should be specified explicitly.

<span id="page-20-1"></span>**[RS\_CRYPTO\_02401] The Crypto Stack should support a joint usage of multiple back-end cryptography providers including ones with non-extractable keys** d

implement the concept of non-extractable keys (HSMs/TPMs).

<span id="page-20-0"></span>**[RS\_CRYPTO\_02402] The Crypto Stack shall support prioritizing the processing**

*Description:* Accessing specific functionality can lead to contention that shall be resolved by

<span id="page-20-2"></span>**[RS\_CRYPTO\_02403] The Crypto Stack shall support isolating keys and requests**

*Description:* In a multi-tenant scenario the Crypto Stack shall implement an individual logical

— AUTOSAR CONFIDENTIAL —

(error injection, timing side-channels, etc.).

view of available session keys and active operations for each tenant.

A application using the Crypto Stack should not be able to observe or

manipulate the list of active keys and crypto operations of another application

Document ID 889: AUTOSAR\_RS\_Crypto

*Rationale:* Single ECU can have a few different HSMs/TPMs and additional software

c*[\(RS\\_Main\\_00330,](#page-23-1) [RS\\_Main\\_00410,](#page-24-1) [RS\\_Main\\_00445,](#page-24-0) [RS\\_Main\\_00514\)](#page-25-0)*

assigning priorities to requests.

*Description:*

*Supporting*

*Description:*

*Supporting*

**of requests** d

*Supporting*

*Rationale:*

21 of 27

d

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00200\)](#page-23-2)*

*Type:* draft

*Dependencies:* –

*Rationale:* Basic functionality

cases).

*Rationale:* Basic functionality.

c*[\(RS\\_Main\\_00060,](#page-23-4) [RS\\_Main\\_00200\)](#page-23-2)*

*Use Case:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_00514,](#page-25-0) [RS\\_Main\\_00330\)](#page-23-1)*

**mization of resources consumption** d

*Rationale:* Efficient implementation.

<span id="page-21-2"></span>**[RS\_CRYPTO\_02404] Design of the Crypto Stack interfaces shall support mini-**

computational units in following computing.

without any extra/useless calculations.

computed artifacts in following transformations.

<span id="page-21-0"></span>**[RS\_CRYPTO\_02405] The Crypto Stack shall support the key slots identification**

*Description:* The Crypto Stack shall support some type of unique logical key slot identifiers

<span id="page-21-1"></span>**[RS\_CRYPTO\_02406] The Crypto Stack shall support its efficient usage in the**

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

definable by application designers/developers.

can be directly defined in the executable code.

of storage and computational resources:

operations.

**in a way independent from a concrete deployment** d

c*[\(RS\\_Main\\_00060,](#page-23-4) [RS\\_Main\\_00150,](#page-23-3) [RS\\_Main\\_00410\)](#page-24-1)*

**"real-time" and "non-real-time" modes** d

minimal sizes.

Design of the Crypto Stack interfaces shall support consumptions minimization

• It should be possible to reuse out-of-use memory regions or hardware

• Interfaces design should allow an optimal usage of transformations, i.e.

• Granularity of transformations should allow re-usage of already

• Interfaces design should support minimization of required copy

• Interfaces design should define supplementary data structures of

Application needs some simple identification mechanism of logical key slots that is independent from the deployment results, so that these slots identifiers

*Supporting*

*Description:*

*Dependencies:* – *Use Case:* –

*Material:* –

c*[\(RS\\_Main\\_00200\)](#page-23-2)*

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Supporting*

*Rationale:*

*Supporting*

22 of 27

The Crypto Stack implementation shall enable its efficient usage in the

resources allocation requests is not limited by the deterministic time).

*Rationale:* The Crypto Stack can be used by applications working in any of mentioned

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

modes ("real-time" or "non-real-time").

c*[\(RS\\_Main\\_00060,](#page-23-4) [RS\\_Main\\_00150,](#page-23-3) [RS\\_Main\\_00410\)](#page-24-1)*

"real-time" mode (when any resources allocation request should be processed in deterministic time) and in the "non-real-time" mode (when processing of the

*Description:*

*Supporting*

23 of 27

*Dependencies:* – *Use Case:* –

*Material:* –

> [\[RS\\_CRYPTO\\_02301\]](#page-16-0) [\[RS\\_CRYPTO\\_02306\]](#page-18-0) [\[RS\\_CRYPTO\\_02308\]](#page-18-1) [\[RS\\_CRYPTO\\_02310\]](#page-19-0) [\[RS\\_CRYPTO\\_02311\]](#page-19-1) [\[RS\\_CRYPTO\\_02405\]](#page-21-0) [\[RS\\_CRYPTO\\_02406\]](#page-21-1)

> [\[RS\\_CRYPTO\\_02105\]](#page-10-0) [\[RS\\_CRYPTO\\_02116\]](#page-13-0) [\[RS\\_CRYPTO\\_02308\]](#page-18-1) [\[RS\\_CRYPTO\\_02405\]](#page-21-0) [\[RS\\_CRYPTO\\_02406\]](#page-21-1)

> [\[RS\\_CRYPTO\\_02003\]](#page-5-3) [\[RS\\_CRYPTO\\_02311\]](#page-19-1) [\[RS\\_CRYPTO\\_02402\]](#page-20-0) [\[RS\\_CRYPTO\\_02404\]](#page-21-2)

> [\[RS\\_CRYPTO\\_02002\]](#page-5-5) [\[RS\\_CRYPTO\\_02003\]](#page-5-3) [\[RS\\_CRYPTO\\_02004\]](#page-6-0) [\[RS\\_CRYPTO\\_02007\]](#page-7-0) [\[RS\\_CRYPTO\\_02008\]](#page-7-1) [\[RS\\_CRYPTO\\_02009\]](#page-8-0) [\[RS\\_CRYPTO\\_02101\]](#page-9-0) [\[RS\\_CRYPTO\\_02102\]](#page-9-1) [\[RS\\_CRYPTO\\_02103\]](#page-9-2) [\[RS\\_CRYPTO\\_02104\]](#page-9-3) [\[RS\\_CRYPTO\\_02105\]](#page-10-0) [\[RS\\_CRYPTO\\_02106\]](#page-10-1) [\[RS\\_CRYPTO\\_02107\]](#page-10-2) [\[RS\\_CRYPTO\\_02109\]](#page-11-0) [\[RS\\_CRYPTO\\_02110\]](#page-11-1) [\[RS\\_CRYPTO\\_02111\]](#page-12-0) [\[RS\\_CRYPTO\\_02112\]](#page-12-1) [\[RS\\_CRYPTO\\_02113\]](#page-12-2) [\[RS\\_CRYPTO\\_02114\]](#page-13-1) [\[RS\\_CRYPTO\\_02401\]](#page-20-1) [\[RS\\_CRYPTO\\_02403\]](#page-20-2)

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-23-0"></span>**4 Requirements Tracing**

of these.

24 of 27

The following table references the features specified in [**?**, ] and links to the fulfillments

**Feature Description Satisfied by**

interface for communication between Applications

reallocation of AUTOSAR Application Software

<span id="page-23-1"></span>**[RS\_Main\_00330]** No description [\[RS\\_CRYPTO\\_02001\]](#page-5-4)

— AUTOSAR CONFIDENTIAL —

<span id="page-23-4"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-23-3"></span>**[RS\_Main\_00150]** AUTOSAR shall support the deployment and

<span id="page-23-2"></span>**[RS\_Main\_00200]** AUTOSAR specifications shall allow resource efficient implementations

> [\[RS\\_CRYPTO\\_02005\]](#page-6-1) [\[RS\\_CRYPTO\\_02006\]](#page-7-2) [\[RS\\_CRYPTO\\_02008\]](#page-7-1) [\[RS\\_CRYPTO\\_02009\]](#page-8-0) [\[RS\\_CRYPTO\\_02107\]](#page-10-2) [\[RS\\_CRYPTO\\_02109\]](#page-11-0) [\[RS\\_CRYPTO\\_02110\]](#page-11-1) [\[RS\\_CRYPTO\\_02111\]](#page-12-0) [\[RS\\_CRYPTO\\_02112\]](#page-12-1) [\[RS\\_CRYPTO\\_02114\]](#page-13-1) [\[RS\\_CRYPTO\\_02115\]](#page-13-2) [\[RS\\_CRYPTO\\_02201\]](#page-14-0) [\[RS\\_CRYPTO\\_02202\]](#page-14-1) [\[RS\\_CRYPTO\\_02203\]](#page-14-2) [\[RS\\_CRYPTO\\_02204\]](#page-15-0) [\[RS\\_CRYPTO\\_02205\]](#page-15-1) [\[RS\\_CRYPTO\\_02206\]](#page-15-2) [\[RS\\_CRYPTO\\_02207\]](#page-15-3) [\[RS\\_CRYPTO\\_02208\]](#page-16-1) [\[RS\\_CRYPTO\\_02209\]](#page-16-2) [\[RS\\_CRYPTO\\_02302\]](#page-16-3) [\[RS\\_CRYPTO\\_02303\]](#page-17-0) [\[RS\\_CRYPTO\\_02304\]](#page-17-1) [\[RS\\_CRYPTO\\_02305\]](#page-17-2) [\[RS\\_CRYPTO\\_02307\]](#page-18-2) [\[RS\\_CRYPTO\\_02308\]](#page-18-1) [\[RS\\_CRYPTO\\_02309\]](#page-19-2) [\[RS\\_CRYPTO\\_02401\]](#page-20-1) [\[RS\\_CRYPTO\\_02405\]](#page-21-0) [\[RS\\_CRYPTO\\_02406\]](#page-21-1)

> [\[RS\\_CRYPTO\\_02003\]](#page-5-3) [\[RS\\_CRYPTO\\_02101\]](#page-9-0) [\[RS\\_CRYPTO\\_02103\]](#page-9-2) [\[RS\\_CRYPTO\\_02104\]](#page-9-3) [\[RS\\_CRYPTO\\_02105\]](#page-10-0) [\[RS\\_CRYPTO\\_02108\]](#page-11-2) [\[RS\\_CRYPTO\\_02109\]](#page-11-0) [\[RS\\_CRYPTO\\_02201\]](#page-14-0) [\[RS\\_CRYPTO\\_02202\]](#page-14-1) [\[RS\\_CRYPTO\\_02203\]](#page-14-2) [\[RS\\_CRYPTO\\_02204\]](#page-15-0) [\[RS\\_CRYPTO\\_02205\]](#page-15-1) [\[RS\\_CRYPTO\\_02206\]](#page-15-2) [\[RS\\_CRYPTO\\_02207\]](#page-15-3) [\[RS\\_CRYPTO\\_02208\]](#page-16-1) [\[RS\\_CRYPTO\\_02209\]](#page-16-2) [\[RS\\_CRYPTO\\_02401\]](#page-20-1)

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-24-1"></span>**[RS\_Main\_00410]** AUTOSAR shall provide specifications for routines

sharing and optimization

<span id="page-24-0"></span>**[RS\_Main\_00445]** AUTOSAR shall standardize access to

25 of 27

crypto-specific HW and SW

— AUTOSAR CONFIDENTIAL —

commonly used by Application Software to support

> [\[RS\\_CRYPTO\\_02003\]](#page-5-3) [\[RS\\_CRYPTO\\_02004\]](#page-6-0) [\[RS\\_CRYPTO\\_02005\]](#page-6-1) [\[RS\\_CRYPTO\\_02006\]](#page-7-2) [\[RS\\_CRYPTO\\_02007\]](#page-7-0) [\[RS\\_CRYPTO\\_02008\]](#page-7-1) [\[RS\\_CRYPTO\\_02009\]](#page-8-0) [\[RS\\_CRYPTO\\_02101\]](#page-9-0) [\[RS\\_CRYPTO\\_02102\]](#page-9-1) [\[RS\\_CRYPTO\\_02103\]](#page-9-2) [\[RS\\_CRYPTO\\_02104\]](#page-9-3) [\[RS\\_CRYPTO\\_02105\]](#page-10-0) [\[RS\\_CRYPTO\\_02106\]](#page-10-1) [\[RS\\_CRYPTO\\_02107\]](#page-10-2) [\[RS\\_CRYPTO\\_02108\]](#page-11-2) [\[RS\\_CRYPTO\\_02109\]](#page-11-0) [\[RS\\_CRYPTO\\_02110\]](#page-11-1) [\[RS\\_CRYPTO\\_02111\]](#page-12-0) [\[RS\\_CRYPTO\\_02112\]](#page-12-1) [\[RS\\_CRYPTO\\_02113\]](#page-12-2) [\[RS\\_CRYPTO\\_02114\]](#page-13-1) [\[RS\\_CRYPTO\\_02115\]](#page-13-2) [\[RS\\_CRYPTO\\_02116\]](#page-13-0) [\[RS\\_CRYPTO\\_02201\]](#page-14-0) [\[RS\\_CRYPTO\\_02202\]](#page-14-1) [\[RS\\_CRYPTO\\_02203\]](#page-14-2) [\[RS\\_CRYPTO\\_02204\]](#page-15-0) [\[RS\\_CRYPTO\\_02205\]](#page-15-1) [\[RS\\_CRYPTO\\_02206\]](#page-15-2) [\[RS\\_CRYPTO\\_02207\]](#page-15-3) [\[RS\\_CRYPTO\\_02208\]](#page-16-1) [\[RS\\_CRYPTO\\_02209\]](#page-16-2) [\[RS\\_CRYPTO\\_02305\]](#page-17-2) [\[RS\\_CRYPTO\\_02306\]](#page-18-0) [\[RS\\_CRYPTO\\_02307\]](#page-18-2) [\[RS\\_CRYPTO\\_02401\]](#page-20-1) [\[RS\\_CRYPTO\\_02403\]](#page-20-2)

<span id="page-25-0"></span>**[RS\_Main\_00514]** AUTOSAR shall support the development of secure systems

26 of 27

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

<span id="page-26-0"></span>**5 References**

<span id="page-26-1"></span>[1] System Template

27 of 27

— AUTOSAR CONFIDENTIAL —

Document ID 889: AUTOSAR\_RS\_Crypto

AUTOSAR\_TPS\_SystemTemplate