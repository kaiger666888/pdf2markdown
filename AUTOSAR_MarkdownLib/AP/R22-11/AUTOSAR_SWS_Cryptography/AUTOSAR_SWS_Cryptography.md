**Document Title** Specification of Cryptography

**Document Change History**

• Added:

• Updated:

• Updated API:

• Editorial changes

1 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_40981\]](#page-295-0) [\[SWS\\_CRYPT\\_20746\]](#page-142-0) [\[SWS\\_CRYPT\\_21115\]](#page-167-0) [\[SWS\\_CRYPT\\_21312\]](#page-171-0) [\[SWS\\_CRYPT\\_22711\]](#page-193-0) [\[SWS\\_CRYPT\\_23012\]](#page-198-0) [\[SWS\\_CRYPT\\_23013\]](#page-198-1) [\[SWS\\_CRYPT\\_23014\]](#page-198-2)

[\[SWS\\_CRYPT\\_40984\]](#page-81-0) [\[SWS\\_CRYPT\\_40985\]](#page-90-0)

[\[SWS\\_CRYPT\\_00502\]](#page-58-0) [\[SWS\\_CRYPT\\_00503\]](#page-58-1) [\[SWS\\_CRYPT\\_40983\]](#page-59-0) [\[SWS\\_CRYPT\\_01820\]](#page-78-0) [\[SWS\\_CRYPT\\_01821\]](#page-78-1) [\[SWS\\_CRYPT\\_00919\]](#page-64-0) [\[SWS\\_CRYPT\\_03303\]](#page-89-0) [\[SWS\\_CRYPT\\_03305\]](#page-89-1) [\[SWS\\_CRYPT\\_04204\]](#page-94-0) [\[SWS\\_CRYPT\\_01821\]](#page-78-1) [\[SWS\\_CRYPT\\_00919\]](#page-64-0)

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 883

• Reworked SWS items in chapter 7 to

• Rewrote the document to align with

• Update of Crypto API according to

removed, because now it is single • All bugs found after R18-03 are fixed • Crypto API is converted for usage of

• Crypto API is converted for support of the "Exception-less" approach

• Removed crypto API introduced in

• Crypto API introduced at previous release is renamed to Modeled API,

• Added specification of additional Direct Crypto API (chapter 9)

• "Direct" prefix of Crypto API is

basic ara::core types

• Detalization of Crypto API specification is extended

release 17-10

• Initial release

2 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

chapter 7 is updated

• Improved traceability between

improve testability

chapters 7 and 8

AUTOSAR standard

WG-SEC feedback

2021-11-25 R21-11

2020-11-30 R20-11

2019-03-29 R19-03

2018-08-20 R18-10

2018-03-29 R18-03

2017-10-27 R17-10

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other functional clusters](#page-16-0) 17

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-40-0) 41

[7.1 Functional Cluster Lifecycle](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.1.1 Startup](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.1.2 Shutdown](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2 Architectural concepts](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.2.1 Integration with Identity and Access Management](#page-43-0) . . . . . . 44 [7.2.2 Integration into AUTOSAR](#page-45-0) . . . . . . . . . . . . . . . . . . . 46 [7.2.3 Application level](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.2.4 System service level](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . 49 [7.2.5 Bridging domains: the IOInterface](#page-48-1) . . . . . . . . . . . . . . . 49 [7.3 Crypto API structure](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.4 Crypto API elements](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.4.1 Crypto Provider](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.4.1.1 Random Number Generator \(RNG\)](#page-57-0) . . . . . . . . . . 58 [7.4.1.2 Key Derivation Function \(KDF\)](#page-59-1) . . . . . . . . . . . . 60 [7.4.1.3 Hashing](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.4.1.4 Message Authentication Code \(MAC\)](#page-64-1) . . . . . . . . . 65 [7.4.1.5 Symmetric encryption](#page-68-0) . . . . . . . . . . . . . . . . . 69 [7.4.1.6 Authenticated Encryption](#page-73-0) . . . . . . . . . . . . . . . 74 [7.4.1.7 Key Wrapping](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . 76 [7.4.1.8 Digital signatures](#page-77-0) . . . . . . . . . . . . . . . . . . . . 78 [7.4.1.9 Asymmetric encryption](#page-82-0) . . . . . . . . . . . . . . . . . 83 [7.4.1.10 Key Encapsulation Mechanism \(KEM\)](#page-84-0) . . . . . . . . 85

[7.4.1.11 Key Exchange Protocol, Key Exchange Mechanism,](#page-87-0)

4 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[7.4.1.12 Identification of cryptographic primitives and using one](#page-89-2) 90

[and Key Exchange Scheme](#page-87-0) . . . . . . . . . . . . . . 88

[5.1 Protocol layer dependencies](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Further applicable specification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Constraints](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Assumptions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3 Known limitations](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.4 Applicability to car domains](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[7.4.1.13 Support on internal elements \(Loading, Update, Im-](#page-90-1)

[7.4.2 Key Storage Provider](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 [7.4.2.1 Serializable interface](#page-97-0) . . . . . . . . . . . . . . . . . . 98 [7.4.2.2 Key Generation](#page-98-0) . . . . . . . . . . . . . . . . . . . . . 99 [7.4.2.3 Exporting and Importing of Key Material](#page-99-0) . . . . . . . 100 [7.4.3 Certificate handling \(X.509 Provider\)](#page-99-1) . . . . . . . . . . . . . . 100 [7.4.3.1 Certificate Signing Request](#page-103-0) . . . . . . . . . . . . . . 104 [7.4.3.2 Using Certificates](#page-104-0) . . . . . . . . . . . . . . . . . . . . 105 [7.4.3.3 Revocation of certificates](#page-107-0) . . . . . . . . . . . . . . . 108

[7.5 Cryptographic Primitives Naming Convention](#page-110-0) . . . . . . . . . . . . . . 111

[8.1 C++ language binding Crypto Provider](#page-113-1) . . . . . . . . . . . . . . . . . . 114 [8.2 C++ language binding Key Storage Provider](#page-240-0) . . . . . . . . . . . . . . . 241 [8.3 C++ language binding X509 Certificate Management Provider](#page-257-0) . . . . . 258 [8.4 API Common Data Types](#page-306-0) . . . . . . . . . . . . . . . . . . . . . . . . . 307 [8.5 API Reference](#page-313-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 314

[8 API specification](#page-113-0) 114

[9 Service Interfaces](#page-343-0) 344

[A Mentioned Manifest Elements](#page-344-0) 345

[B Interfaces to other Functional Clusters \(informative\)](#page-351-0) 352

5 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[B.1 Overview](#page-351-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 352 [B.2 Interface Tables](#page-351-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 352

[9.1 Type definitions](#page-343-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 344 [9.2 Provided Service Interfaces](#page-343-2) . . . . . . . . . . . . . . . . . . . . . . . . 344 [9.3 Required Service Interfaces](#page-343-3) . . . . . . . . . . . . . . . . . . . . . . . . 344 [9.4 Application Errors](#page-343-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 344

[port, and Export\)](#page-90-1) . . . . . . . . . . . . . . . . . . . . 91

<span id="page-5-0"></span>**1 Introduction and functional overview**

and decryption for automotive services.

[toAPI](#page-8-1), which is part of the AUTOSAR Adaptive Platform Foundation.

implementations. The standardized interface is exposed by the [CryptoAPI](#page-8-1).

This specification describes the functionality and the configuration for the Adaptive AUTOSAR [Functional Cluster](#page-8-0) Cryptography ([FC Crypto](#page-7-0)) and its API ([Cryp-](#page-8-1)

The [FC Crypto](#page-7-0) offers applications and other Adaptive AUTOSAR [Functional](#page-8-0) [Clusters](#page-8-0) a standardized interface, which provides operations for cryptographic and related calculations. These operations include cryptographic operations, key management, and certificate handling. [FC Crypto](#page-7-0) manages the actual implementations of all operations, the configuration, and the brokering of operations from applications to

The [FC Crypto](#page-7-0) and its [CryptoAPI](#page-8-1) supports both public-key and symmetric-key cryptography. It allows applications to use mechanisms such as authentication, encryption,

6 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:** ACL Access Control List AE Authenticated Encryption

module that are not included in the [\[1,](#page-10-2) AUTOSAR glossary].

<span id="page-6-1"></span>API Abstract Programming Interface

<span id="page-6-10"></span>BER Basic Encoding Rules

CO Cryptographic Object

<span id="page-6-7"></span>CSR Certificate Signing Request

<span id="page-6-2"></span>ECU Electronic Control Unit

The glossary below includes acronyms and abbreviations relevant to the FC Crypto

<span id="page-6-6"></span><span id="page-6-5"></span>AEAD Authenticated Encryption with Associated Data – Encryption

AES Advanced Encryption Standard – A block cipher for the symmetric encryption of electronic data.

<span id="page-6-9"></span>ASN.1 Abstract Syntax Notation One, as defined in the ASN.1 standards

BLOB Binary Large Object – A Binary Large OBject (BLOB) is a collec-

<span id="page-6-8"></span>CA Certificate Authority or Certification Authority is an entity that issues digital certificates. CBC Cipher Block Chaining Mode – A mode of operation for symmetric

CBC-MAC Cipher Block Chaining Message Authentication Mode – A mode

CCM Counter Mode with CBC-MAC – An AEAD operation mode (encryption and authentication) for AES.

CMAC Cipher-based Message Authentication Code – A mode of opera-

<span id="page-6-3"></span>CRL Certificate Revocation Lists is a list of digital certificates that have

<span id="page-6-12"></span>CTL Certificate Trust List is a list of digital certificates that are explic-

ECC Elliptic Curve Cryptography – Public-key cryptography based on the structure of elliptic curves. ECDH Elliptic Curve Diffie-Hellman – An ECC based DH key exchange with perfect forward secrecy. ECDSA Elliptic Curve Digital Signature Algorithm – An ECC based signa-

ECIES Elliptic Curve Integrated Encryption Scheme – An ECC based en-

7 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

tion of binary data stored as a single entity.

ciphers (e.g. AES) that supports encryption.

and is similar but advanced to CBC-MAC.

numbers of the explicitly trusted certificates.

crypted data.

thentication.

CMP X.509 Certificate Management Provider.

revoked data.

<span id="page-6-11"></span>DER Distinguished Encoding Rules as defined in [\[2\]](#page-10-3)

ture scheme.

cryption scheme.

DH Diffie-Hellman (key exchange method)

<span id="page-6-4"></span>COUID Cryptographic Object Unique Identifier

ARA Autosar Runtime Environment for Adaptive Applications

scheme which simultaneously provides confidentiality and authenticity of data as well as additional authenticated but not en-

of operation for symmetric ciphers (e.g. AES) that supports au-

tion for symmetric ciphers (e.g. AES) that supports authentication

been revoked before their expiration date was reached. This list contains all the serial numbers of the revoked certificates and the

itly trusted in this environment. This list contains all the serial

**Abbreviation / Acronym: Description:**

gamma linear recurrent sequence

<span id="page-7-20"></span>IKE Internet Key Exchange IPC Inter-Process Communication

<span id="page-7-12"></span>IV Initialization Vector

<span id="page-7-5"></span>KSP Key Storage Provider

<span id="page-7-4"></span><span id="page-7-3"></span>PDP Policy Decision Point PEP Policy Enforcement Point PEM Privacy-Enhanced Mail

<span id="page-7-10"></span>RA Registration Authority RNG Random Number Generator

<span id="page-7-16"></span>KEM Key Encapsulation Mechanism

<span id="page-7-6"></span>MAC Message Authentication Code

PKCS Public Key Cryptography Standard.

SecOC Secure Onboard Communication

<span id="page-7-14"></span>SHE Secure Hardware Extension

work.

<span id="page-7-8"></span><span id="page-7-7"></span><span id="page-7-1"></span>HMAC Hashed Message Authentication Code IAM Identity and Access Management IETF Internet Engineering Task Force

<span id="page-7-0"></span>FC Crypto Functional cluster Cryptography. This is the AUTOSAR cluster,

GCM Galois Counter Mode – An AEAD operation mode (encryption and authentication) for AES. GMAC Galois MAC – A mode of operation for symmetric ciphers (e.g. AES) that supports authentication. HSM Hardware Security Module – Hardware security module, used to

<span id="page-7-18"></span>IPsec Internet Protocol Security (IPsec) is a secure network protocol

<span id="page-7-11"></span>KDF Key Derivation Function – A function to derive one or more keys

<span id="page-7-15"></span>KEK Key encryption key – A key that is used to encrypt another key

MGF Mask Generation Function – A cryptographic function similar to

<span id="page-7-9"></span>the output appears random. OCSP Online Certificate Status Protocol – Internet protocol used to ob-

<span id="page-7-17"></span><span id="page-7-2"></span>PKI Public Key Infrastructure – A system that issues, distributes, and checks digital certificates.

RSA Rivest, Shamir, Adleman – RSA is an algorithm for public-key

Shamir and Leonard Adleman.

<span id="page-7-19"></span>TLS Transport Layer Security (TLS) is a cryptographic protocol de-

8 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

tion, faster and more secure as SHA-2.

<span id="page-7-13"></span>SHA-1 Secure Hash Algorithm (version 1) – Hash functions family. SHA-2 Secure Hash Algorithm (version 2) – Hash functions family with different hash value length. SHA-3 Secure Hash Algorithm (version 3) – New hash function genera-

tain revocation status of X.509 certificates.

from a secret value.

over an Internet Protocol network.

which provides all important functionality related to cryptograhic,

store cryptographic credentials and secure run-time environment

suite that authenticates and encrypts the packets of data to provide secure encrypted communication between two computers

a hash function. It takes a variable length input and an output length l to generate an output of length l. If the input is unknown,

cryptography; It is named after its inventors Ronald L. Rivest, Adi

signed to provide communications security over a computer net-

for transportation or storage in an unsecure environment

key management, and certificate handling needs.

**Abbreviation / Acronym: Description:**

UID Unique Identifier

**Terms: Description:**

<span id="page-8-5"></span>X.509 Standard for certificates

<span id="page-8-17"></span>TPM The Trusted Platform Module is defined in [\[3\]](#page-10-4) and is a secure

<span id="page-8-2"></span>Adaptive Application An adaptive application is a part of application SW in the archi-

<span id="page-8-9"></span>Adaptive Platform Services Adaptive Platform Services are located below the ARA. They pro-

<span id="page-8-13"></span>Asymmetric Key An asymmetric key describes a pair of two keys (public and pri-

<span id="page-8-11"></span>Block Cipher A symmetric encryption that encrypts plaintext blocks of fixed

<span id="page-8-16"></span>certificate serial number An integer value, unique within the issuing authority, which is un-

<span id="page-8-8"></span>Certificate Slot Secure storage of certificate material. Certificate slots define the

<span id="page-8-14"></span>certification path An ordered list of one or more public-key certificates, starting

<span id="page-8-12"></span><span id="page-8-1"></span>Ciphertext A ciphertext is an encrypted text, which is the result of encryption performed on plaintext. CryptoAPI The set of all interfaces that are provided by FC Crypto to con-

<span id="page-8-15"></span>Distinguished name is originally defined in X.501 [\[4\]](#page-10-5) as a representation of a directory

<span id="page-8-0"></span>from among a set of all objects. Functional Cluster The SW functionality of ARA is divided into functional clusters.

Instance Specifier Crypto provider can have more than one instance. To distinguish

<span id="page-8-7"></span>Key Slot Secure storage of key material. Key slots define the access to

9 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

application or functional cluster.

a crypto provider.

A functional cluster of adaptive AUTOSAR.

<span id="page-8-10"></span><span id="page-8-4"></span>Crypto Provider A structural element that organizes cryptographic primitives. Cryptographic primitives Well-established, low-level cryptographic algorithms that are fre-

tecture of Adaptive AUTOSAR. An adaptive application runs on top of ARA and accesses AUTOSAR functional clusters through

vate key). A cipher text created by one key cannot be decrypted with this key. Encryption is only possible with the other key of this

ambiguously associated with a certificate issued by that authority.

access to the stored certificate material and may grant the access

with a public-key certificate signed by the trust anchor, and ending with the public key certificate to be validated. All intermediate public-key certificates, if any, are CA-certificates in which the subject of the preceding certificate is the issuer of the following

quently used to build cryptographic protocols for computer secu-

name, defined as a construct that identifies a particular object

Functional clusters provide APIs and can communicate with each

between instances the spcific instance is addressed with an instance specifier. An instance specifier identifies one instance of

the stored key material and grant the access only to authorized

only to authorized application or functional cluster.

vide platform standard services of Adaptive AUTOSAR.

cryptoprocessor.

UCM Update and Configuration Management

ARA.

pair.

length.

certificate.

sumers.

other.

<span id="page-8-3"></span>Key Material public keys, private keys, seeds.

<span id="page-8-6"></span>Identity and Access Manage-

ment

rity systems.

**Terms: Description:**

<span id="page-9-0"></span>Key Storage Provider A structural element that organizes and manages cryptographic

<span id="page-9-5"></span>Message Authentication Code A cryptographic function similar to a hash function. It takes a

<span id="page-9-9"></span>Nonce A nonce is a random or semi-random number that is generated

<span id="page-9-2"></span><span id="page-9-1"></span>Plaintext A plaintext is ordinary readable text before being encrypted into ciphertext or after being decrypted. Policy Decision Point A PDP defines which item (process, application, function) can

<span id="page-9-4"></span>Policy Enforcement Point A PEP is the point a policy decision is used to grant or deny the

<span id="page-9-10"></span><span id="page-9-8"></span>Random Number Generator A program that generates random numbers or pseudo random numbers in a given range. Salt A salt is a random or semi-random number which is created for

SecretSeed A secret value that is used as an initial value to start encryp-

<span id="page-9-6"></span>Stream Cipher A symmetric encryption that calculates cipher text out of stream-

<span id="page-9-3"></span>X.509 Provider Domain SW for X.509 certificates parsing, verification, storage

10 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-9-7"></span>needed as status result. Symmetric Key In a symmetric encryption the same key (symmetric key) is used

must be kept secret.

and search.

tion/decryption.

message of variable length and a secret key as input to generate a hash value, the MAC value. The MAC value is attached to the message to be sent. The receiver of the message can recalculate

for cryptographic topics. A nonce can be used as an input to a hash algorithm so that the hash algorithm computes a hash value out of two inputs: plaintext and nonce. Usage of nonces

decide if a requested access to resources may be granted or not.

passwords. When a password is edited for a user/account also a salt is created for this user/account. A hash algorithm creates a hash value of password and salt. Salts increase the security

ing plaintext and the status result of the encryption of previous streamed plaintext. For the first part of encryption a start value is

to encrypt plaintext into cipher text and to decode cipher text into plaintext. A symmetric key is also called secret key because it

the MAC value to check if the message is authentic.

enhances security against brute force attacks.

against brute force password guessing attacks.

keys.

access.

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<https://www.itu.int/rec/T-REC-X.690>

<https://www.itu.int/rec/T-REC-X.501>

<span id="page-10-6"></span>[5] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_RS\_General

<span id="page-10-8"></span>[7] Requirements on Cryptography AUTOSAR\_RS\_Cryptography

Number Generators (AIS)

[\\_\\_blob=publicationFile\[5\]](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen /AIS_20_Functionality_Classes_Evaluation_Methodology_DRNG_e.pdf? __blob=publicationFile[5])

arithm Cryptography

[2011+\(R2017\).pdf](https://webstore.ansi.org/preview-pages/ASCX9/preview_ANSI+X9.63-2011+(R2017).pdf)

<span id="page-10-13"></span>[12] Elliptic Curve Cryptography

<https://www.secg.org/sec1-v2.pdf>

<span id="page-10-7"></span>[6] General Requirements specific to Adaptive Platform

Key Stransport Using Elliptic Curve Cryptography

coding Rules (DER)

Part 1: Architecture <http://www.iso.org>

<span id="page-10-2"></span>[1] Glossary

Models

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-3"></span>[2] X.690 : Information technology - ASN.1 encoding rules: Specification of Basic Encoding Rules (BER), Canonical Encoding Rules (CER) and Distinguished En-

<span id="page-10-4"></span>[3] ISO/IEC 11889-1:2015 Information technology - Trusted platform module library -

<span id="page-10-5"></span>[4] X.501 : Information technology - Open Systems Interconnection - The Directory:

<span id="page-10-9"></span>[8] BSI: Functionality Classes and Evaluation Methodology for Deterministic Random

<span id="page-10-10"></span>[9] Recommendation for Pair-Wise Key-Establishment Schemes Using Discrete Log-

<https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-56Ar3.pdf>

<span id="page-10-11"></span>[10] Public Key Cryptography for the Financial Services Industry Key Agreement and

[https://webstore.ansi.org/preview-pages/ASCX9/preview\\_ANSI+X9.63-](https://webstore.ansi.org/preview-pages/ASCX9/preview_ANSI+X9.63-2011+(R2017).pdf)

<span id="page-10-12"></span>[11] Recommendation for Key Derivation Using Pseudorandom Functions (Revised) <https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-108.pdf>

<span id="page-10-14"></span>[13] ISO IEC 9797-3:2011 Amd 1:2020(en) Information technology - Security tech-

11 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[/AIS\\_20\\_Functionality\\_Classes\\_Evaluation\\_Methodology\\_DRNG\\_e.pdf?](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen /AIS_20_Functionality_Classes_Evaluation_Methodology_DRNG_e.pdf? __blob=publicationFile[5])

[https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretat](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen /AIS_20_Functionality_Classes_Evaluation_Methodology_DRNG_e.pdf? __blob=publicationFile[5])ionen

niques - Message Authentication Codes (MAC)

<span id="page-11-0"></span>[14] HMAC: Keyed-Hashing for Message Authentication

Key Exchange version 02 (IKEv2) Protocol

<span id="page-11-1"></span>[15] Updated Security Considerations the MD5 Message-Digest and the HMAC-MD5

<span id="page-11-2"></span>[16] Using Advanced Encryption Standard Counter Mode (AES-CTR) with the Internet

<span id="page-11-3"></span>[17] ChaCha20-Poly1305 Cipher Suites for Transport Layer Security (TLS)

<http://citeseerx.ist.psu.edu/viewdoc/summary?doi=10.1.1.59.9030>

<span id="page-11-5"></span>[19] PKCS #5: Password-Based Cryptography Specification Version 2.0

<span id="page-11-6"></span>[20] PKCS #5: Password-Based Cryptography Specification Version 2.1

<span id="page-11-9"></span><span id="page-11-8"></span>[22] Financial institution encryption of wholesale financial messages: X9.23

<span id="page-11-10"></span>[24] Advanced Encryption Standard (AES) Key Wrap with Padding Algorithm

<span id="page-11-11"></span>[25] ISO/IEC 9796-2:2010 Information technology - Security techniques - Digital signature schemes giving message recovery - Part 2: Integer factorization based

<span id="page-11-12"></span>[26] Use of Elliptic Curve Cryptography (ECC) Algorithms in Cryptographic Message

<span id="page-11-13"></span>[27] Use of Elliptic Curve Cryptography (ECC) Algorithms in Cryptographic Message

<span id="page-11-14"></span>[28] IEEE P1363: A Standard for RSA, Diffie-Hellman, and Elliptic-Curve Cryptogra-

12 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-11-7"></span>[21] PKCS #7: Cryptographic Message Syntax Version 1.5

[23] Advanced Encryption Standard (AES) Key Wrap Algorithm

<https://tools.ietf.org/html/rfc2104>

<https://tools.ietf.org/html/rfc6151>

<https://rfc-editor.org/rfc/rfc5930.txt>

<https://rfc-editor.org/rfc/rfc7905.txt>

<https://rfc-editor.org/rfc/rfc2898.txt>

<https://rfc-editor.org/rfc/rfc8018.txt>

<https://rfc-editor.org/rfc/rfc2315.txt>

<https://tools.ietf.org/html/rfc3394>

<https://tools.ietf.org/html/rfc5649>

<https://rfc-editor.org/rfc/rfc3278.txt>

<https://rfc-editor.org/rfc/rfc5753.txt>

mechanisms <http://www.iso.org>

Syntax (CMS)

Syntax (CMS)

phy (Abstract)

<http://www.iso.org>

<span id="page-11-4"></span>[18] TRIVIUM Specifications

Algorithms

<span id="page-12-0"></span>[29] New directions in cryptography

<span id="page-12-3"></span>[32] Standard X.509

(CRL) Profile

(CRMF)

<span id="page-12-1"></span>[30] Guide for Internet Standards Writers <https://tools.ietf.org/html/rfc2360>

<https://rfc-editor.org/rfc/rfc6960.txt>

<https://rfc-editor.org/rfc/rfc5280.txt>

<https://tools.ietf.org/html/rfc2986>

<https://tools.ietf.org/html/rfc2511>

<https://tools.ietf.org/html/rfc4211>

Specification Version 1.2

cation of basic notation

straint specification

<span id="page-12-9"></span>[38] S/MIME Version 2 Message Specification <https://tools.ietf.org/html/rfc2311>

<https://rfc-editor.org/rfc/rfc5208.txt>

<https://tools.ietf.org/html/rfc7292>

<https://www.itu.int/rec/T-REC-X.680>

<https://www.itu.int/rec/T-REC-X.682>

eterization of ASN.1 specifications <https://www.itu.int/rec/T-REC-X.683>

<https://tools.ietf.org/html/rfc6518>

<span id="page-12-7"></span>[36] Internet X.509 Certificate Request Message Format

<span id="page-12-11"></span>[40] PKCS #12: Personal Information Exchange Syntax v1.1

<span id="page-12-6"></span>[35] The application/pkcs10 Media Type <https://tools.ietf.org/html/rfc5967>

<https://www.itu.int/rec/T-REC-X.509/en>

<https://ieeexplore.ieee.org/document/1055638>

<span id="page-12-2"></span>[31] X.509 Internet Public Key Infrastructure Online Certificate Status Protocol - OCSP

<span id="page-12-4"></span>[33] Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List

<span id="page-12-8"></span>[37] Internet X.509 Public Key Infrastructure Certificate Request Message Format

<span id="page-12-10"></span>[39] Public-Key Cryptography Standards (PKCS) #8: Private-Key Information Syntax

<span id="page-12-12"></span>[41] X.680 : Information technology - Abstract Syntax Notation One (ASN.1): Specifi-

<span id="page-12-13"></span>[42] X.682 : Information technology - Abstract Syntax Notation One (ASN.1): Con-

<span id="page-12-14"></span>[43] X.683 : Information technology - Abstract Syntax Notation One (ASN.1): Param-

13 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-12-15"></span>[44] Keying and Authentication for Routing Protocols (KARP) Design Guidelines

<span id="page-12-5"></span>[34] PKCS #10: Certification Request Syntax Specification Version 1.7

<span id="page-13-1"></span>[45] Internationalized Email Addresses in X.509 Certificates

<span id="page-13-5"></span>[49] The Transport Layer Security (TLS) Protocol Version 1.3

<span id="page-13-3"></span>[47] Transport Layer Security (TLS) Extensions: Extension Definitions

<span id="page-13-4"></span>[48] The Transport Layer Security (TLS) Multiple Certificate Status Request Extension

AUTOSAR provides a core specification [\[5,](#page-10-6) SWS AdaptivePlatformCore] which is also applicable for FC Crypto. The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification

14 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<https://tools.ietf.org/html/rfc8398>

<https://tools.ietf.org/html/rfc6066>

<https://tools.ietf.org/html/rfc6961>

<https://tools.ietf.org/html/rfc8446>

for implementation of FC Crypto.

<span id="page-13-0"></span>**3.2 Further applicable specification**

<span id="page-13-2"></span>[46] Internationalization Updates to RFC 5280 <https://tools.ietf.org/html/rfc8399>

<span id="page-14-0"></span>**4 Constraints and assumptions**

could also be layered on top of the API.

For the design of the [FC Crypto](#page-7-0) and the [CryptoAPI](#page-8-1) the following constraints were

• Support the independence of application software components from a specific

• Make the API as lean as possible, no specific use cases are supported, which

The [Adaptive Application](#page-8-2) and [Functional Cluster](#page-8-0) should not have direct access to keys within its own process. The [FC Crypto](#page-7-0) and its building blocks mediates for [Adaptive Application](#page-8-2) and [Functional Cluster](#page-8-0) access and usage of secret [Key Material](#page-8-3). Therefore, the [FC Crypto](#page-7-0) verifies whether an application or functional cluster is allowed to access a specific cryptographic object, which is stored in the infrastructure of the [FC Crypto](#page-7-0). This access control mechanism is realized in

combination with [IAM](#page-7-1), where the [FC Crypto](#page-7-0) acts as a policy enforcment point.

[Crypto](#page-7-0) also allows to store data persistent in an encrypted manner.

• **Full X.509 certificate support incl. OCSP and OCSP stabling**

Beside the support of applications and [Functional Clusters](#page-8-0), the [FC Crypto](#page-7-0) provides mechanism to ensure secure communication. The [FC Crypto](#page-7-0) helps [Adaptive](#page-8-2) [Application](#page-8-2) and [Functional Cluster](#page-8-0) to establish secure channels. The [FC](#page-7-0)

The following functional domains and descriptions are still missing in the current ver-

Currently there is only a synchronous API specification and asynchronous behavior (if required) should be implemented on the consumer application level. It can be done via utilization of dedicated execution threads for long-time operations.

[CryptoAPI](#page-8-1) doesn't provide complete specification of the X.509 certificates man-

15 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

• Offer a "comfort layer" to enable the use of C++11/14 features.

• Support the integration into cyber security relevant systems.

• Support the integration into safety relevant systems.

<span id="page-14-1"></span>**4.1 Constraints**

<span id="page-14-2"></span>**4.2 Assumptions**

<span id="page-14-3"></span>**4.3 Known limitations**

sion of Crypto API specification:

• **Asynchronous interfaces**

platform implementation.

applied:

agement on the client (ECU) side yet. Current version of Crypto API specifies only minimal subset of interfaces responsible for basic X.509 functionality and related on utilization of cryptographic algorithms. Current API supports extraction and parsing of only basic attributes of X.509 certificates and certification requests. An extension of the API specification by additional interfaces dedicated for complete support of X.509 extensions is planned for the next release of this specification. **Note:** Generally current specification of the X.509 Provider API is preliminary

Current version of [CryptoAPI](#page-8-1) has minimal support of well-known cryptographic formats encoding/decoding: support of only DER and PEM encoding for X.509 certificates and certificate signing requests is required from any implementation of [CryptoAPI](#page-8-1). For other cryptographic objects an implementation can support only "raw" formats. Following extension of the [CryptoAPI](#page-8-1) by unified interfaces for encoding/decoding of complex objects to standard formats is planned for the

16 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

and subject for extensions and changes.

• **Formats of certificate objects**

next release of this specification.

<span id="page-15-0"></span>**4.4 Applicability to car domains**

No restrictions to applicability.

<span id="page-16-0"></span>**5 Dependencies to other functional clusters**

<span id="page-16-1"></span>**5.1 Protocol layer dependencies**

There are currently no dependencies to protocol layers.

There is a dependency to IAM that concerns PEP and PDP. For details see [7.2.1.](#page-43-0)

17 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_19900\]](#page-314-0)

[\[SWS\\_CRYPT\\_20745\]](#page-138-0) [\[SWS\\_CRYPT\\_20746\]](#page-142-0) [\[SWS\\_CRYPT\\_20747\]](#page-140-0) [\[SWS\\_CRYPT\\_20748\]](#page-141-0) [\[SWS\\_CRYPT\\_20750\]](#page-139-0) [\[SWS\\_CRYPT\\_20751\]](#page-138-1) [\[SWS\\_CRYPT\\_20752\]](#page-142-1) [\[SWS\\_CRYPT\\_20753\]](#page-141-1) [\[SWS\\_CRYPT\\_20754\]](#page-143-0) [\[SWS\\_CRYPT\\_20755\]](#page-142-2) [\[SWS\\_CRYPT\\_20756\]](#page-145-0) [\[SWS\\_CRYPT\\_20757\]](#page-146-0) [\[SWS\\_CRYPT\\_20758\]](#page-140-1) [\[SWS\\_CRYPT\\_20760\]](#page-144-0) [\[SWS\\_CRYPT\\_20761\]](#page-139-1)

[\[SWS\\_CRYPT\\_00007\]](#page-50-2) [\[SWS\\_CRYPT\\_20733\]](#page-153-0) [\[SWS\\_CRYPT\\_20762\]](#page-155-0) [\[SWS\\_CRYPT\\_20763\]](#page-155-1) [\[SWS\\_CRYPT\\_20764\]](#page-154-0) [\[SWS\\_CRYPT\\_20765\]](#page-155-2) [\[SWS\\_CRYPT\\_20810\]](#page-160-0) [\[SWS\\_CRYPT\\_21010\]](#page-164-0) [\[SWS\\_CRYPT\\_21313\]](#page-173-0) [\[SWS\\_CRYPT\\_21413\]](#page-176-0) [\[SWS\\_CRYPT\\_21525\]](#page-182-0) [\[SWS\\_CRYPT\\_21815\]](#page-184-0) [\[SWS\\_CRYPT\\_22118\]](#page-187-0) [\[SWS\\_CRYPT\\_22211\]](#page-192-0) [\[SWS\\_CRYPT\\_22913\]](#page-196-0) [\[SWS\\_CRYPT\\_23211\]](#page-202-0) [\[SWS\\_CRYPT\\_23515\]](#page-205-0) [\[SWS\\_CRYPT\\_23623\]](#page-215-0) [\[SWS\\_CRYPT\\_23710\]](#page-219-0) [\[SWS\\_CRYPT\\_23800\]](#page-121-0) [\[SWS\\_CRYPT\\_23911\]](#page-125-0) [\[SWS\\_CRYPT\\_24018\]](#page-221-0) [\[SWS\\_CRYPT\\_24115\]](#page-224-0)

<span id="page-17-0"></span>**6 Requirements Tracing**

<span id="page-17-3"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-17-2"></span>**[RS\_AP\_00144]** Availability of a named

<span id="page-17-1"></span>**[RS\_CRYPTO\_-**

**02001]**

environment.

constructor.

The following tables reference the requirements specified in [\[6\]](#page-10-7) and [\[7\]](#page-10-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

shall represent a rich and modern programming

The Crypto Stack shall conceal symmetric keys from the users

18 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_00007\]](#page-50-2) [\[SWS\\_CRYPT\\_10305\]](#page-98-1) [\[SWS\\_CRYPT\\_20733\]](#page-153-0) [\[SWS\\_CRYPT\\_20762\]](#page-155-0) [\[SWS\\_CRYPT\\_20763\]](#page-155-1) [\[SWS\\_CRYPT\\_20764\]](#page-154-0) [\[SWS\\_CRYPT\\_20765\]](#page-155-2) [\[SWS\\_CRYPT\\_22500\]](#page-117-0)

[\[SWS\\_CRYPT\\_20512\]](#page-133-0) [\[SWS\\_CRYPT\\_20721\]](#page-150-0) [\[SWS\\_CRYPT\\_20722\]](#page-149-0) [\[SWS\\_CRYPT\\_20810\]](#page-160-0) [\[SWS\\_CRYPT\\_21010\]](#page-164-0) [\[SWS\\_CRYPT\\_21313\]](#page-173-0) [\[SWS\\_CRYPT\\_21413\]](#page-176-0) [\[SWS\\_CRYPT\\_21525\]](#page-182-0) [\[SWS\\_CRYPT\\_21815\]](#page-184-0) [\[SWS\\_CRYPT\\_22118\]](#page-187-0) [\[SWS\\_CRYPT\\_22211\]](#page-192-0) [\[SWS\\_CRYPT\\_22913\]](#page-196-0) [\[SWS\\_CRYPT\\_23211\]](#page-202-0) [\[SWS\\_CRYPT\\_23515\]](#page-205-0) [\[SWS\\_CRYPT\\_23623\]](#page-215-0) [\[SWS\\_CRYPT\\_23710\]](#page-219-0) [\[SWS\\_CRYPT\\_23911\]](#page-125-0) [\[SWS\\_CRYPT\\_24018\]](#page-221-0) [\[SWS\\_CRYPT\\_24115\]](#page-224-0)

[\[SWS\\_CRYPT\\_00102\]](#page-40-4) [\[SWS\\_CRYPT\\_00103\]](#page-40-5) [\[SWS\\_CRYPT\\_04202\]](#page-92-0) [\[SWS\\_CRYPT\\_04203\]](#page-93-0) [\[SWS\\_CRYPT\\_04204\]](#page-94-0) [\[SWS\\_CRYPT\\_04205\]](#page-94-1) [\[SWS\\_CRYPT\\_04207\]](#page-95-1) [\[SWS\\_CRYPT\\_04208\]](#page-95-2) [\[SWS\\_CRYPT\\_04209\]](#page-95-3) [\[SWS\\_CRYPT\\_10000\]](#page-96-0) [\[SWS\\_CRYPT\\_10016\]](#page-307-0) [\[SWS\\_CRYPT\\_10018\]](#page-313-1) [\[SWS\\_CRYPT\\_10019\]](#page-311-0) [\[SWS\\_CRYPT\\_10031\]](#page-309-0) [\[SWS\\_CRYPT\\_10033\]](#page-308-0) [\[SWS\\_CRYPT\\_10701\]](#page-311-1) [\[SWS\\_CRYPT\\_10710\]](#page-329-0) [\[SWS\\_CRYPT\\_10750\]](#page-341-0) [\[SWS\\_CRYPT\\_10751\]](#page-341-1) [\[SWS\\_CRYPT\\_10752\]](#page-341-2) [\[SWS\\_CRYPT\\_10753\]](#page-341-3) [\[SWS\\_CRYPT\\_10800\]](#page-313-2) [\[SWS\\_CRYPT\\_10810\]](#page-319-0) [\[SWS\\_CRYPT\\_10811\]](#page-320-0)

**Requirement Description Satisfied by**

the users

their lifetime

artifacts

The Crypto Stack shall conceal asymmetric private keys from

The Crypto Stack shall support management of non-persistent session/ephemeral keys during

The Crypto Stack shall support secure storage of cryptographic

19 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-18-1"></span>**[RS\_CRYPTO\_-**

<span id="page-18-2"></span>**[RS\_CRYPTO\_-**

<span id="page-18-0"></span>**[RS\_CRYPTO\_-**

**02004]**

**02002]**

**02003]**

[\[SWS\\_CRYPT\\_10818\]](#page-321-0) [\[SWS\\_CRYPT\\_10821\]](#page-323-0) [\[SWS\\_CRYPT\\_10822\]](#page-321-1) [\[SWS\\_CRYPT\\_10823\]](#page-323-1) [\[SWS\\_CRYPT\\_10850\]](#page-314-1) [\[SWS\\_CRYPT\\_10851\]](#page-331-0) [\[SWS\\_CRYPT\\_10852\]](#page-311-2) [\[SWS\\_CRYPT\\_10853\]](#page-332-0) [\[SWS\\_CRYPT\\_20517\]](#page-134-0) [\[SWS\\_CRYPT\\_30010\]](#page-253-0) [\[SWS\\_CRYPT\\_30011\]](#page-253-1) [\[SWS\\_CRYPT\\_30101\]](#page-252-0) [\[SWS\\_CRYPT\\_30110\]](#page-246-0) [\[SWS\\_CRYPT\\_30115\]](#page-246-1) [\[SWS\\_CRYPT\\_30123\]](#page-245-0) [\[SWS\\_CRYPT\\_30124\]](#page-245-1) [\[SWS\\_CRYPT\\_30125\]](#page-247-0) [\[SWS\\_CRYPT\\_30126\]](#page-247-1) [\[SWS\\_CRYPT\\_30200\]](#page-240-1) [\[SWS\\_CRYPT\\_30201\]](#page-253-2) [\[SWS\\_CRYPT\\_30202\]](#page-323-2) [\[SWS\\_CRYPT\\_30203\]](#page-323-3) [\[SWS\\_CRYPT\\_30204\]](#page-331-1) [\[SWS\\_CRYPT\\_30205\]](#page-331-2) [\[SWS\\_CRYPT\\_30206\]](#page-332-1) [\[SWS\\_CRYPT\\_30207\]](#page-332-2) [\[SWS\\_CRYPT\\_30209\]](#page-135-0) [\[SWS\\_CRYPT\\_30210\]](#page-250-0) [\[SWS\\_CRYPT\\_30211\]](#page-250-1) [\[SWS\\_CRYPT\\_30212\]](#page-136-0) [\[SWS\\_CRYPT\\_30213\]](#page-136-1) [\[SWS\\_CRYPT\\_30214\]](#page-130-0) [\[SWS\\_CRYPT\\_30215\]](#page-130-1) [\[SWS\\_CRYPT\\_30216\]](#page-157-0) [\[SWS\\_CRYPT\\_30217\]](#page-157-1) [\[SWS\\_CRYPT\\_30218\]](#page-167-1) [\[SWS\\_CRYPT\\_30219\]](#page-167-2) [\[SWS\\_CRYPT\\_30220\]](#page-244-0) [\[SWS\\_CRYPT\\_30221\]](#page-244-1) [\[SWS\\_CRYPT\\_30222\]](#page-248-0) [\[SWS\\_CRYPT\\_30223\]](#page-248-1) [\[SWS\\_CRYPT\\_30224\]](#page-251-0) [\[SWS\\_CRYPT\\_30225\]](#page-251-1) [\[SWS\\_CRYPT\\_30226\]](#page-289-0) [\[SWS\\_CRYPT\\_30227\]](#page-289-1) [\[SWS\\_CRYPT\\_30404\]](#page-242-0) [\[SWS\\_CRYPT\\_30406\]](#page-244-2) [\[SWS\\_CRYPT\\_30408\]](#page-241-0)

**Requirement Description Satisfied by**

20 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_30409\]](#page-243-0) [\[SWS\\_CRYPT\\_40947\]](#page-91-0) [\[SWS\\_CRYPT\\_40948\]](#page-91-1) [\[SWS\\_CRYPT\\_40949\]](#page-91-2) [\[SWS\\_CRYPT\\_40950\]](#page-91-3) [\[SWS\\_CRYPT\\_40951\]](#page-91-4) [\[SWS\\_CRYPT\\_40952\]](#page-91-5) [\[SWS\\_CRYPT\\_40953\]](#page-92-1) [\[SWS\\_CRYPT\\_40954\]](#page-92-2) [\[SWS\\_CRYPT\\_40955\]](#page-92-3) [\[SWS\\_CRYPT\\_40956\]](#page-92-4) [\[SWS\\_CRYPT\\_40957\]](#page-92-5) [\[SWS\\_CRYPT\\_40959\]](#page-95-4)

[\[SWS\\_CRYPT\\_10100\]](#page-308-1) [\[SWS\\_CRYPT\\_10150\]](#page-324-0) [\[SWS\\_CRYPT\\_10151\]](#page-324-1) [\[SWS\\_CRYPT\\_10152\]](#page-325-0) [\[SWS\\_CRYPT\\_10153\]](#page-325-1) [\[SWS\\_CRYPT\\_10154\]](#page-325-2) [\[SWS\\_CRYPT\\_10155\]](#page-326-0) [\[SWS\\_CRYPT\\_10306\]](#page-98-2) [\[SWS\\_CRYPT\\_10400\]](#page-312-0) [\[SWS\\_CRYPT\\_10411\]](#page-332-3) [\[SWS\\_CRYPT\\_10412\]](#page-342-0) [\[SWS\\_CRYPT\\_10413\]](#page-342-1) [\[SWS\\_CRYPT\\_10808\]](#page-135-1) [\[SWS\\_CRYPT\\_20500\]](#page-114-0) [\[SWS\\_CRYPT\\_20501\]](#page-230-0) [\[SWS\\_CRYPT\\_20502\]](#page-229-0) [\[SWS\\_CRYPT\\_20503\]](#page-131-0) [\[SWS\\_CRYPT\\_20504\]](#page-229-1) [\[SWS\\_CRYPT\\_20505\]](#page-131-1) [\[SWS\\_CRYPT\\_20506\]](#page-238-0) [\[SWS\\_CRYPT\\_20507\]](#page-238-1) [\[SWS\\_CRYPT\\_20513\]](#page-133-1) [\[SWS\\_CRYPT\\_20514\]](#page-132-0) [\[SWS\\_CRYPT\\_20515\]](#page-133-2) [\[SWS\\_CRYPT\\_20518\]](#page-131-2) [\[SWS\\_CRYPT\\_20600\]](#page-114-1) [\[SWS\\_CRYPT\\_20641\]](#page-230-1) [\[SWS\\_CRYPT\\_20643\]](#page-230-2) [\[SWS\\_CRYPT\\_20644\]](#page-230-3) [\[SWS\\_CRYPT\\_20703\]](#page-231-0) [\[SWS\\_CRYPT\\_20724\]](#page-151-0) [\[SWS\\_CRYPT\\_20725\]](#page-151-1) [\[SWS\\_CRYPT\\_20726\]](#page-136-2) [\[SWS\\_CRYPT\\_20727\]](#page-137-0) [\[SWS\\_CRYPT\\_20733\]](#page-153-0) [\[SWS\\_CRYPT\\_20760\]](#page-144-0) [\[SWS\\_CRYPT\\_20761\]](#page-139-1) [\[SWS\\_CRYPT\\_30500\]](#page-251-2)

**Requirement Description Satisfied by**

The Crypto Stack shall support

21 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

unique identification of cryptographic objects

<span id="page-20-0"></span>**[RS\_CRYPTO\_-**

**02005]**

[\[SWS\\_CRYPT\\_04213\]](#page-93-1) [\[SWS\\_CRYPT\\_10100\]](#page-308-1) [\[SWS\\_CRYPT\\_10101\]](#page-239-0) [\[SWS\\_CRYPT\\_10102\]](#page-340-0) [\[SWS\\_CRYPT\\_10111\]](#page-318-0) [\[SWS\\_CRYPT\\_10112\]](#page-317-0) [\[SWS\\_CRYPT\\_10113\]](#page-317-1) [\[SWS\\_CRYPT\\_10114\]](#page-318-1) [\[SWS\\_CRYPT\\_10115\]](#page-318-2) [\[SWS\\_CRYPT\\_20102\]](#page-122-0) [\[SWS\\_CRYPT\\_20703\]](#page-231-0) [\[SWS\\_CRYPT\\_20724\]](#page-151-0) [\[SWS\\_CRYPT\\_20725\]](#page-151-1) [\[SWS\\_CRYPT\\_20726\]](#page-136-2) [\[SWS\\_CRYPT\\_20727\]](#page-137-0) [\[SWS\\_CRYPT\\_20733\]](#page-153-0) [\[SWS\\_CRYPT\\_20760\]](#page-144-0) [\[SWS\\_CRYPT\\_20761\]](#page-139-1) [\[SWS\\_CRYPT\\_20802\]](#page-158-0) [\[SWS\\_CRYPT\\_21002\]](#page-162-0) [\[SWS\\_CRYPT\\_21102\]](#page-168-0) [\[SWS\\_CRYPT\\_21302\]](#page-173-1) [\[SWS\\_CRYPT\\_21402\]](#page-175-0) [\[SWS\\_CRYPT\\_21517\]](#page-179-0) [\[SWS\\_CRYPT\\_21802\]](#page-182-1) [\[SWS\\_CRYPT\\_22102\]](#page-186-0) [\[SWS\\_CRYPT\\_22210\]](#page-190-0) [\[SWS\\_CRYPT\\_22902\]](#page-195-0) [\[SWS\\_CRYPT\\_23210\]](#page-200-0) [\[SWS\\_CRYPT\\_23510\]](#page-205-1) [\[SWS\\_CRYPT\\_23602\]](#page-210-0) [\[SWS\\_CRYPT\\_23702\]](#page-216-0) [\[SWS\\_CRYPT\\_24002\]](#page-220-0) [\[SWS\\_CRYPT\\_24102\]](#page-224-1) [\[SWS\\_CRYPT\\_40958\]](#page-93-2)

[\[SWS\\_CRYPT\\_00102\]](#page-40-4) [\[SWS\\_CRYPT\\_10401\]](#page-99-2) [\[SWS\\_CRYPT\\_20723\]](#page-150-1) [\[SWS\\_CRYPT\\_21311\]](#page-172-0) [\[SWS\\_CRYPT\\_21411\]](#page-175-1) [\[SWS\\_CRYPT\\_21516\]](#page-178-0) [\[SWS\\_CRYPT\\_21810\]](#page-183-0) [\[SWS\\_CRYPT\\_23000\]](#page-118-0) [\[SWS\\_CRYPT\\_23001\]](#page-235-0) [\[SWS\\_CRYPT\\_23002\]](#page-235-1) [\[SWS\\_CRYPT\\_23003\]](#page-239-1) [\[SWS\\_CRYPT\\_23011\]](#page-197-0) [\[SWS\\_CRYPT\\_23012\]](#page-198-0) [\[SWS\\_CRYPT\\_23013\]](#page-198-1) [\[SWS\\_CRYPT\\_23014\]](#page-198-2) [\[SWS\\_CRYPT\\_23015\]](#page-199-0) [\[SWS\\_CRYPT\\_23016\]](#page-199-1) [\[SWS\\_CRYPT\\_24015\]](#page-223-0)

**Requirement Description Satisfied by**

objects

The Crypto Stack shall support a version control mechanism and distinguish "versions" and "origin sources" of cryptographic

The Crypto Stack shall provide means for secure handling of

22 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

"secret seeds"

<span id="page-21-1"></span>**[RS\_CRYPTO\_-**

<span id="page-21-0"></span>**[RS\_CRYPTO\_-**

**02007]**

**02006]**

[\[SWS\\_CRYPT\\_10004\]](#page-97-1) [\[SWS\\_CRYPT\\_10819\]](#page-319-1) [\[SWS\\_CRYPT\\_20400\]](#page-113-2) [\[SWS\\_CRYPT\\_20401\]](#page-129-0) [\[SWS\\_CRYPT\\_20402\]](#page-229-2) [\[SWS\\_CRYPT\\_20411\]](#page-129-1) [\[SWS\\_CRYPT\\_21521\]](#page-180-0) [\[SWS\\_CRYPT\\_24800\]](#page-118-1) [\[SWS\\_CRYPT\\_24801\]](#page-235-2) [\[SWS\\_CRYPT\\_24811\]](#page-197-1) [\[SWS\\_CRYPT\\_29046\]](#page-165-0)

[\[SWS\\_CRYPT\\_10003\]](#page-96-1) [\[SWS\\_CRYPT\\_10004\]](#page-97-1) [\[SWS\\_CRYPT\\_30208\]](#page-134-1) [\[SWS\\_CRYPT\\_30300\]](#page-252-1) [\[SWS\\_CRYPT\\_30405\]](#page-240-2)

[\[SWS\\_CRYPT\\_00601\]](#page-51-0) [\[SWS\\_CRYPT\\_00603\]](#page-59-2) [\[SWS\\_CRYPT\\_00608\]](#page-59-3) [\[SWS\\_CRYPT\\_00609\]](#page-60-0) [\[SWS\\_CRYPT\\_00610\]](#page-60-1) [\[SWS\\_CRYPT\\_00611\]](#page-60-2) [\[SWS\\_CRYPT\\_00622\]](#page-60-3) [\[SWS\\_CRYPT\\_03300\]](#page-87-1) [\[SWS\\_CRYPT\\_03311\]](#page-87-2) [\[SWS\\_CRYPT\\_10300\]](#page-98-3) [\[SWS\\_CRYPT\\_10301\]](#page-98-4) [\[SWS\\_CRYPT\\_10303\]](#page-98-5) [\[SWS\\_CRYPT\\_10304\]](#page-98-6) [\[SWS\\_CRYPT\\_20721\]](#page-150-0) [\[SWS\\_CRYPT\\_20722\]](#page-149-0) [\[SWS\\_CRYPT\\_40944\]](#page-60-4) [\[SWS\\_CRYPT\\_40945\]](#page-61-1) [\[SWS\\_CRYPT\\_40946\]](#page-61-2) [\[SWS\\_CRYPT\\_40962\]](#page-56-0) [\[SWS\\_CRYPT\\_40969\]](#page-56-1)

[\[SWS\\_CRYPT\\_00102\]](#page-40-4) [\[SWS\\_CRYPT\\_03312\]](#page-87-3) [\[SWS\\_CRYPT\\_10014\]](#page-307-1) [\[SWS\\_CRYPT\\_20721\]](#page-150-0) [\[SWS\\_CRYPT\\_20722\]](#page-149-0) [\[SWS\\_CRYPT\\_21412\]](#page-174-0) [\[SWS\\_CRYPT\\_21512\]](#page-177-0) [\[SWS\\_CRYPT\\_21513\]](#page-177-1) [\[SWS\\_CRYPT\\_21515\]](#page-178-1) [\[SWS\\_CRYPT\\_21523\]](#page-181-0) [\[SWS\\_CRYPT\\_21813\]](#page-183-1)

**Requirement Description Satisfied by**

seeds"

The Crypto Stack shall support restrictions of the allowed usage scope for keys and "secret

The Crypto stack shall support separation of applications" access rights for each cryptographic object slot

The Crypto Stack shall provide

The Crypto Stack shall prevent keys from being used in incompatible or insecure ways

23 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

interfaces to generate cryptographic keys for all supported primitives

<span id="page-22-3"></span>**[RS\_CRYPTO\_-**

<span id="page-22-2"></span>**[RS\_CRYPTO\_-**

<span id="page-22-1"></span>**[RS\_CRYPTO\_-**

<span id="page-22-0"></span>**[RS\_CRYPTO\_-**

**02102]**

**02009]**

**02101]**

**02008]**

[\[SWS\\_CRYPT\\_03313\]](#page-88-0) [\[SWS\\_CRYPT\\_10402\]](#page-99-3) [\[SWS\\_CRYPT\\_20748\]](#page-141-0) [\[SWS\\_CRYPT\\_21500\]](#page-116-0) [\[SWS\\_CRYPT\\_21501\]](#page-233-0) [\[SWS\\_CRYPT\\_21519\]](#page-179-1) [\[SWS\\_CRYPT\\_21520\]](#page-180-1) [\[SWS\\_CRYPT\\_21522\]](#page-181-1)

[\[SWS\\_CRYPT\\_03301\]](#page-88-1) [\[SWS\\_CRYPT\\_20743\]](#page-146-1) [\[SWS\\_CRYPT\\_20752\]](#page-142-1) [\[SWS\\_CRYPT\\_20753\]](#page-141-1) [\[SWS\\_CRYPT\\_20758\]](#page-140-1) [\[SWS\\_CRYPT\\_21300\]](#page-116-1) [\[SWS\\_CRYPT\\_21301\]](#page-233-1) [\[SWS\\_CRYPT\\_21400\]](#page-116-2) [\[SWS\\_CRYPT\\_21401\]](#page-233-2) [\[SWS\\_CRYPT\\_21800\]](#page-117-1) [\[SWS\\_CRYPT\\_24000\]](#page-121-1)

[\[SWS\\_CRYPT\\_03302\]](#page-89-3) [\[SWS\\_CRYPT\\_03303\]](#page-89-0) [\[SWS\\_CRYPT\\_03304\]](#page-89-4) [\[SWS\\_CRYPT\\_04200\]](#page-90-2) [\[SWS\\_CRYPT\\_10403\]](#page-99-4) [\[SWS\\_CRYPT\\_10700\]](#page-314-2) [\[SWS\\_CRYPT\\_20728\]](#page-148-0) [\[SWS\\_CRYPT\\_20729\]](#page-148-1) [\[SWS\\_CRYPT\\_20730\]](#page-153-1) [\[SWS\\_CRYPT\\_20731\]](#page-147-0) [\[SWS\\_CRYPT\\_20732\]](#page-152-0)

[\[SWS\\_CRYPT\\_10004\]](#page-97-1)

[\[SWS\\_CRYPT\\_01501\]](#page-68-1) [\[SWS\\_CRYPT\\_01506\]](#page-69-0) [\[SWS\\_CRYPT\\_01508\]](#page-69-1) [\[SWS\\_CRYPT\\_01651\]](#page-70-0) [\[SWS\\_CRYPT\\_02123\]](#page-76-0) [\[SWS\\_CRYPT\\_10014\]](#page-307-1) [\[SWS\\_CRYPT\\_13000\]](#page-333-0) [\[SWS\\_CRYPT\\_13001\]](#page-333-1) [\[SWS\\_CRYPT\\_13002\]](#page-333-2) [\[SWS\\_CRYPT\\_13003\]](#page-334-0) [\[SWS\\_CRYPT\\_20710\]](#page-147-1) [\[SWS\\_CRYPT\\_20721\]](#page-150-0) [\[SWS\\_CRYPT\\_20722\]](#page-149-0) [\[SWS\\_CRYPT\\_21512\]](#page-177-0) [\[SWS\\_CRYPT\\_21513\]](#page-177-1) [\[SWS\\_CRYPT\\_21515\]](#page-178-1) [\[SWS\\_CRYPT\\_21523\]](#page-181-0) [\[SWS\\_CRYPT\\_40964\]](#page-53-0)

**Requirement Description Satisfied by**

primitives to derive

a base key material

primitive to exchange

entity

The Crypto Stack shall support

cryptographic key material from

The Crypto Stack shall support a

cryptographic keys with another

Symmetric keys and asymmetric private keys shall be imported and exported in a secure format.

The Crypto Stack shall provide interfaces for secure processing

The Crypto Stack shall support the algorithm specification in any key generation or derivation

24 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

of passwords

request

<span id="page-23-1"></span>**[RS\_CRYPTO\_-**

<span id="page-23-2"></span>**[RS\_CRYPTO\_-**

<span id="page-23-3"></span>**[RS\_CRYPTO\_-**

<span id="page-23-4"></span>**[RS\_CRYPTO\_-**

<span id="page-23-0"></span>**[RS\_CRYPTO\_-**

**02106]**

**02107]**

**02105]**

**02103]**

**02104]**

[\[SWS\\_CRYPT\\_20414\]](#page-125-1) [\[SWS\\_CRYPT\\_20721\]](#page-150-0) [\[SWS\\_CRYPT\\_20722\]](#page-149-0) [\[SWS\\_CRYPT\\_21314\]](#page-173-2) [\[SWS\\_CRYPT\\_21412\]](#page-174-0) [\[SWS\\_CRYPT\\_21414\]](#page-176-1) [\[SWS\\_CRYPT\\_21512\]](#page-177-0) [\[SWS\\_CRYPT\\_21513\]](#page-177-1) [\[SWS\\_CRYPT\\_21515\]](#page-178-1) [\[SWS\\_CRYPT\\_21523\]](#page-181-0) [\[SWS\\_CRYPT\\_21524\]](#page-179-2) [\[SWS\\_CRYPT\\_21813\]](#page-183-1) [\[SWS\\_CRYPT\\_21816\]](#page-184-1) [\[SWS\\_CRYPT\\_22120\]](#page-187-1) [\[SWS\\_CRYPT\\_22212\]](#page-192-1) [\[SWS\\_CRYPT\\_22511\]](#page-193-1) [\[SWS\\_CRYPT\\_23212\]](#page-202-1) [\[SWS\\_CRYPT\\_23516\]](#page-205-2) [\[SWS\\_CRYPT\\_23627\]](#page-214-0) [\[SWS\\_CRYPT\\_23712\]](#page-219-1) [\[SWS\\_CRYPT\\_24019\]](#page-221-1) [\[SWS\\_CRYPT\\_24116\]](#page-224-2) [\[SWS\\_CRYPT\\_24414\]](#page-260-0)

[\[SWS\\_CRYPT\\_10017\]](#page-308-2) [\[SWS\\_CRYPT\\_10801\]](#page-312-1) [\[SWS\\_CRYPT\\_10802\]](#page-312-2) [\[SWS\\_CRYPT\\_10814\]](#page-322-0) [\[SWS\\_CRYPT\\_10815\]](#page-322-1) [\[SWS\\_CRYPT\\_10816\]](#page-321-2) [\[SWS\\_CRYPT\\_10817\]](#page-320-1) [\[SWS\\_CRYPT\\_20701\]](#page-231-1) [\[SWS\\_CRYPT\\_30099\]](#page-315-0) [\[SWS\\_CRYPT\\_30100\]](#page-240-3)

[\[SWS\\_CRYPT\\_00101\]](#page-40-6) [\[SWS\\_CRYPT\\_10812\]](#page-320-2) [\[SWS\\_CRYPT\\_10813\]](#page-319-2) [\[SWS\\_CRYPT\\_10818\]](#page-321-0) [\[SWS\\_CRYPT\\_30300\]](#page-252-1) [\[SWS\\_CRYPT\\_30301\]](#page-243-1) [\[SWS\\_CRYPT\\_30302\]](#page-252-2) [\[SWS\\_CRYPT\\_30305\]](#page-256-0) [\[SWS\\_CRYPT\\_30306\]](#page-255-0) [\[SWS\\_CRYPT\\_30307\]](#page-257-1) [\[SWS\\_CRYPT\\_30308\]](#page-257-2) [\[SWS\\_CRYPT\\_30309\]](#page-255-1) [\[SWS\\_CRYPT\\_30310\]](#page-255-2) [\[SWS\\_CRYPT\\_30311\]](#page-256-1) [\[SWS\\_CRYPT\\_30312\]](#page-256-2) [\[SWS\\_CRYPT\\_30313\]](#page-255-3) [\[SWS\\_CRYPT\\_30350\]](#page-248-2) [\[SWS\\_CRYPT\\_30351\]](#page-249-0) [\[SWS\\_CRYPT\\_30407\]](#page-242-1)

**Requirement Description Satisfied by**

domain parameters

The Crypto Stack shall provide interfaces for management and usage of algorithm-specific

The Crypto Stack shall support

The Crypto Stack shall support

application-exclusive key slot

25 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

interfaces for a unified Machine-wide storage and retrieval of different crypto

objects

prototyping of

resources

<span id="page-24-1"></span>**[RS\_CRYPTO\_-**

<span id="page-24-2"></span>**[RS\_CRYPTO\_-**

<span id="page-24-0"></span>**[RS\_CRYPTO\_-**

**02110]**

**02109]**

**02108]**

[\[SWS\\_CRYPT\\_10015\]](#page-306-1) [\[SWS\\_CRYPT\\_13100\]](#page-339-0) [\[SWS\\_CRYPT\\_13101\]](#page-334-1) [\[SWS\\_CRYPT\\_13102\]](#page-334-2) [\[SWS\\_CRYPT\\_13103\]](#page-339-1) [\[SWS\\_CRYPT\\_13104\]](#page-340-1) [\[SWS\\_CRYPT\\_13105\]](#page-338-0) [\[SWS\\_CRYPT\\_13106\]](#page-338-1) [\[SWS\\_CRYPT\\_13107\]](#page-339-2) [\[SWS\\_CRYPT\\_13108\]](#page-338-2) [\[SWS\\_CRYPT\\_13109\]](#page-338-3) [\[SWS\\_CRYPT\\_13110\]](#page-339-3) [\[SWS\\_CRYPT\\_13111\]](#page-337-0) [\[SWS\\_CRYPT\\_13112\]](#page-335-0) [\[SWS\\_CRYPT\\_13113\]](#page-334-3) [\[SWS\\_CRYPT\\_13114\]](#page-337-1) [\[SWS\\_CRYPT\\_13115\]](#page-337-2) [\[SWS\\_CRYPT\\_13116\]](#page-336-0) [\[SWS\\_CRYPT\\_13117\]](#page-335-1) [\[SWS\\_CRYPT\\_13118\]](#page-335-2) [\[SWS\\_CRYPT\\_13119\]](#page-336-1) [\[SWS\\_CRYPT\\_13120\]](#page-336-2) [\[SWS\\_CRYPT\\_13121\]](#page-335-3) [\[SWS\\_CRYPT\\_13122\]](#page-336-3) [\[SWS\\_CRYPT\\_20721\]](#page-150-0) [\[SWS\\_CRYPT\\_20722\]](#page-149-0) [\[SWS\\_CRYPT\\_21512\]](#page-177-0) [\[SWS\\_CRYPT\\_21513\]](#page-177-1) [\[SWS\\_CRYPT\\_21515\]](#page-178-1) [\[SWS\\_CRYPT\\_21523\]](#page-181-0) [\[SWS\\_CRYPT\\_30500\]](#page-251-2) [\[SWS\\_CRYPT\\_30501\]](#page-254-0) [\[SWS\\_CRYPT\\_30503\]](#page-253-3) [\[SWS\\_CRYPT\\_30505\]](#page-254-1) [\[SWS\\_CRYPT\\_30506\]](#page-254-2) [\[SWS\\_CRYPT\\_30508\]](#page-254-3) [\[SWS\\_CRYPT\\_30510\]](#page-241-1) [\[SWS\\_CRYPT\\_30511\]](#page-251-3) [\[SWS\\_CRYPT\\_30550\]](#page-249-1) [\[SWS\\_CRYPT\\_30551\]](#page-250-2)

**Requirement Description Satisfied by**

The Crypto Stack shall provide applications a possibility to define usage restrictions of any new generated or derived key

26 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-25-0"></span>**[RS\_CRYPTO\_-**

**02111]**

[\[SWS\\_CRYPT\\_04200\]](#page-90-2) [\[SWS\\_CRYPT\\_10200\]](#page-97-2) [\[SWS\\_CRYPT\\_10451\]](#page-326-1) [\[SWS\\_CRYPT\\_10452\]](#page-326-2) [\[SWS\\_CRYPT\\_10453\]](#page-327-0) [\[SWS\\_CRYPT\\_10454\]](#page-327-1) [\[SWS\\_CRYPT\\_10455\]](#page-328-0) [\[SWS\\_CRYPT\\_10456\]](#page-328-1) [\[SWS\\_CRYPT\\_10711\]](#page-330-0) [\[SWS\\_CRYPT\\_10712\]](#page-330-1) [\[SWS\\_CRYPT\\_20005\]](#page-102-0) [\[SWS\\_CRYPT\\_20728\]](#page-148-0) [\[SWS\\_CRYPT\\_20729\]](#page-148-1) [\[SWS\\_CRYPT\\_20730\]](#page-153-1) [\[SWS\\_CRYPT\\_20731\]](#page-147-0) [\[SWS\\_CRYPT\\_20732\]](#page-152-0)

[\[SWS\\_CRYPT\\_04200\]](#page-90-2)

[\[SWS\\_CRYPT\\_03305\]](#page-89-1) [\[SWS\\_CRYPT\\_20721\]](#page-150-0) [\[SWS\\_CRYPT\\_20722\]](#page-149-0) [\[SWS\\_CRYPT\\_21312\]](#page-171-0) [\[SWS\\_CRYPT\\_21315\]](#page-174-1) [\[SWS\\_CRYPT\\_21412\]](#page-174-0) [\[SWS\\_CRYPT\\_21515\]](#page-178-1) [\[SWS\\_CRYPT\\_21523\]](#page-181-0) [\[SWS\\_CRYPT\\_21813\]](#page-183-1) [\[SWS\\_CRYPT\\_22511\]](#page-193-1) [\[SWS\\_CRYPT\\_24016\]](#page-222-0) [\[SWS\\_CRYPT\\_24017\]](#page-222-1)

[\[SWS\\_CRYPT\\_30300\]](#page-252-1)

**Requirement Description Satisfied by**

information

object

procedure

The Crypto Stack shall execute export/import of a key value together with its meta

The Crypto Stack interfaces shall support control of the exportability property of a key

The Crypto Stack shall enforce assigning required domain parameters to a key in its generation or derivation

The Crypto Stack shall support version control of key objects kept in the Key Storage

27 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-26-1"></span>**[RS\_CRYPTO\_-**

<span id="page-26-2"></span>**[RS\_CRYPTO\_-**

<span id="page-26-0"></span>**[RS\_CRYPTO\_-**

<span id="page-26-3"></span>**[RS\_CRYPTO\_-**

**02116]**

**02113]**

**02115]**

**02112]**

[\[SWS\\_CRYPT\\_01501\]](#page-68-1) [\[SWS\\_CRYPT\\_01502\]](#page-68-2) [\[SWS\\_CRYPT\\_01503\]](#page-69-2) [\[SWS\\_CRYPT\\_01504\]](#page-69-3) [\[SWS\\_CRYPT\\_01506\]](#page-69-0) [\[SWS\\_CRYPT\\_01508\]](#page-69-1) [\[SWS\\_CRYPT\\_01651\]](#page-70-0) [\[SWS\\_CRYPT\\_01653\]](#page-71-0) [\[SWS\\_CRYPT\\_01654\]](#page-71-1) [\[SWS\\_CRYPT\\_01655\]](#page-72-0) [\[SWS\\_CRYPT\\_01656\]](#page-72-1) [\[SWS\\_CRYPT\\_01657\]](#page-73-1) [\[SWS\\_CRYPT\\_01658\]](#page-70-1) [\[SWS\\_CRYPT\\_01659\]](#page-70-2) [\[SWS\\_CRYPT\\_01660\]](#page-70-3) [\[SWS\\_CRYPT\\_01661\]](#page-71-2) [\[SWS\\_CRYPT\\_01662\]](#page-71-3) [\[SWS\\_CRYPT\\_02123\]](#page-76-0) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20742\]](#page-146-2) [\[SWS\\_CRYPT\\_20744\]](#page-145-1) [\[SWS\\_CRYPT\\_23600\]](#page-120-0) [\[SWS\\_CRYPT\\_23601\]](#page-237-0) [\[SWS\\_CRYPT\\_23700\]](#page-120-1) [\[SWS\\_CRYPT\\_23701\]](#page-237-1) [\[SWS\\_CRYPT\\_23716\]](#page-217-0) [\[SWS\\_CRYPT\\_23717\]](#page-218-0) [\[SWS\\_CRYPT\\_23801\]](#page-237-2) [\[SWS\\_CRYPT\\_23802\]](#page-239-2) [\[SWS\\_CRYPT\\_24001\]](#page-237-3) [\[SWS\\_CRYPT\\_24011\]](#page-220-1) [\[SWS\\_CRYPT\\_24012\]](#page-220-2) [\[SWS\\_CRYPT\\_24013\]](#page-219-2) [\[SWS\\_CRYPT\\_24014\]](#page-223-1) [\[SWS\\_CRYPT\\_40963\]](#page-52-0) [\[SWS\\_CRYPT\\_40964\]](#page-53-0)

**Requirement Description Satisfied by**

primitives

The Crypto Stack shall provide interfaces to use symmetric encryption and decryption

28 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-27-0"></span>**[RS\_CRYPTO\_-**

**02201]**

[\[SWS\\_CRYPT\\_02700\]](#page-82-1) [\[SWS\\_CRYPT\\_02701\]](#page-82-2) [\[SWS\\_CRYPT\\_02702\]](#page-83-0) [\[SWS\\_CRYPT\\_02703\]](#page-83-1) [\[SWS\\_CRYPT\\_02704\]](#page-83-2) [\[SWS\\_CRYPT\\_02705\]](#page-83-3) [\[SWS\\_CRYPT\\_02706\]](#page-83-4) [\[SWS\\_CRYPT\\_02726\]](#page-83-5) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20750\]](#page-139-0) [\[SWS\\_CRYPT\\_20751\]](#page-138-1) [\[SWS\\_CRYPT\\_20754\]](#page-143-0) [\[SWS\\_CRYPT\\_20755\]](#page-142-2) [\[SWS\\_CRYPT\\_20800\]](#page-115-0) [\[SWS\\_CRYPT\\_20801\]](#page-231-2) [\[SWS\\_CRYPT\\_20811\]](#page-159-0) [\[SWS\\_CRYPT\\_20812\]](#page-158-1) [\[SWS\\_CRYPT\\_20813\]](#page-159-1) [\[SWS\\_CRYPT\\_21000\]](#page-115-1) [\[SWS\\_CRYPT\\_21001\]](#page-232-0) [\[SWS\\_CRYPT\\_21011\]](#page-163-0) [\[SWS\\_CRYPT\\_21012\]](#page-162-1) [\[SWS\\_CRYPT\\_21013\]](#page-162-2) [\[SWS\\_CRYPT\\_22200\]](#page-117-2) [\[SWS\\_CRYPT\\_22700\]](#page-118-2) [\[SWS\\_CRYPT\\_22701\]](#page-234-0) [\[SWS\\_CRYPT\\_22702\]](#page-238-2) [\[SWS\\_CRYPT\\_22711\]](#page-193-0) [\[SWS\\_CRYPT\\_22712\]](#page-194-0) [\[SWS\\_CRYPT\\_22713\]](#page-194-1) [\[SWS\\_CRYPT\\_23200\]](#page-119-0) [\[SWS\\_CRYPT\\_23201\]](#page-236-0) [\[SWS\\_CRYPT\\_23215\]](#page-201-0) [\[SWS\\_CRYPT\\_23216\]](#page-202-2) [\[SWS\\_CRYPT\\_40966\]](#page-54-0)

**Requirement Description Satisfied by**

primitives

The Crypto Stack shall provide interfaces to use asymmetric encryption and decryption

29 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-28-0"></span>**[RS\_CRYPTO\_-**

**02202]**

[\[SWS\\_CRYPT\\_01200\]](#page-52-1) [\[SWS\\_CRYPT\\_01201\]](#page-65-0) [\[SWS\\_CRYPT\\_01202\]](#page-65-1) [\[SWS\\_CRYPT\\_01203\]](#page-66-0) [\[SWS\\_CRYPT\\_01204\]](#page-66-1) [\[SWS\\_CRYPT\\_01207\]](#page-66-2) [\[SWS\\_CRYPT\\_01208\]](#page-67-0) [\[SWS\\_CRYPT\\_01209\]](#page-67-1) [\[SWS\\_CRYPT\\_01210\]](#page-67-2) [\[SWS\\_CRYPT\\_01211\]](#page-67-3) [\[SWS\\_CRYPT\\_01213\]](#page-67-4) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20319\]](#page-121-2) [\[SWS\\_CRYPT\\_20746\]](#page-142-0) [\[SWS\\_CRYPT\\_22100\]](#page-117-3) [\[SWS\\_CRYPT\\_22101\]](#page-234-1) [\[SWS\\_CRYPT\\_22115\]](#page-185-0) [\[SWS\\_CRYPT\\_22116\]](#page-186-1) [\[SWS\\_CRYPT\\_22117\]](#page-186-2) [\[SWS\\_CRYPT\\_22119\]](#page-185-1) [\[SWS\\_CRYPT\\_23300\]](#page-119-1) [\[SWS\\_CRYPT\\_23301\]](#page-236-1) [\[SWS\\_CRYPT\\_23302\]](#page-239-3) [\[SWS\\_CRYPT\\_23311\]](#page-203-0)

[\[SWS\\_CRYPT\\_00902\]](#page-62-0) [\[SWS\\_CRYPT\\_02400\]](#page-53-1) [\[SWS\\_CRYPT\\_02408\]](#page-54-1) [\[SWS\\_CRYPT\\_02409\]](#page-54-2) [\[SWS\\_CRYPT\\_02410\]](#page-54-3) [\[SWS\\_CRYPT\\_02411\]](#page-77-1) [\[SWS\\_CRYPT\\_02412\]](#page-77-2) [\[SWS\\_CRYPT\\_02413\]](#page-78-2) [\[SWS\\_CRYPT\\_02414\]](#page-78-3) [\[SWS\\_CRYPT\\_02415\]](#page-79-0) [\[SWS\\_CRYPT\\_02416\]](#page-79-1) [\[SWS\\_CRYPT\\_02417\]](#page-80-0) [\[SWS\\_CRYPT\\_02418\]](#page-80-1) [\[SWS\\_CRYPT\\_02419\]](#page-81-1) [\[SWS\\_CRYPT\\_02420\]](#page-81-2) [\[SWS\\_CRYPT\\_02421\]](#page-81-3) [\[SWS\\_CRYPT\\_02422\]](#page-81-4) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20003\]](#page-101-0) [\[SWS\\_CRYPT\\_20319\]](#page-121-2) [\[SWS\\_CRYPT\\_20754\]](#page-143-0) [\[SWS\\_CRYPT\\_20755\]](#page-142-2) [\[SWS\\_CRYPT\\_20756\]](#page-145-0) [\[SWS\\_CRYPT\\_20757\]](#page-146-0)

**Requirement Description Satisfied by**

The Crypto Stack shall provide interfaces to use message authentication code primitives

The Crypto Stack shall provide

30 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

interfaces to use digital signature primitives

<span id="page-29-0"></span>**[RS\_CRYPTO\_-**

<span id="page-29-1"></span>**[RS\_CRYPTO\_-**

**02204]**

**02203]**

[\[SWS\\_CRYPT\\_22119\]](#page-185-1) [\[SWS\\_CRYPT\\_22200\]](#page-117-2) [\[SWS\\_CRYPT\\_22201\]](#page-234-2) [\[SWS\\_CRYPT\\_22215\]](#page-191-0) [\[SWS\\_CRYPT\\_22216\]](#page-192-2) [\[SWS\\_CRYPT\\_23200\]](#page-119-0) [\[SWS\\_CRYPT\\_23201\]](#page-236-0) [\[SWS\\_CRYPT\\_23300\]](#page-119-1) [\[SWS\\_CRYPT\\_23301\]](#page-236-1) [\[SWS\\_CRYPT\\_23302\]](#page-239-3) [\[SWS\\_CRYPT\\_23311\]](#page-203-0) [\[SWS\\_CRYPT\\_23500\]](#page-120-2) [\[SWS\\_CRYPT\\_23501\]](#page-236-2) [\[SWS\\_CRYPT\\_23511\]](#page-206-0) [\[SWS\\_CRYPT\\_23512\]](#page-206-1) [\[SWS\\_CRYPT\\_23513\]](#page-207-0) [\[SWS\\_CRYPT\\_23514\]](#page-207-1) [\[SWS\\_CRYPT\\_24100\]](#page-121-3) [\[SWS\\_CRYPT\\_24101\]](#page-228-0) [\[SWS\\_CRYPT\\_24111\]](#page-225-0) [\[SWS\\_CRYPT\\_24112\]](#page-226-0) [\[SWS\\_CRYPT\\_24113\]](#page-226-1) [\[SWS\\_CRYPT\\_24114\]](#page-227-0) [\[SWS\\_CRYPT\\_40961\]](#page-55-0)

[\[SWS\\_CRYPT\\_00901\]](#page-51-1) [\[SWS\\_CRYPT\\_00903\]](#page-62-1) [\[SWS\\_CRYPT\\_00905\]](#page-63-0) [\[SWS\\_CRYPT\\_00906\]](#page-63-1) [\[SWS\\_CRYPT\\_00907\]](#page-64-2) [\[SWS\\_CRYPT\\_00908\]](#page-62-2) [\[SWS\\_CRYPT\\_00909\]](#page-63-2) [\[SWS\\_CRYPT\\_00910\]](#page-64-3) [\[SWS\\_CRYPT\\_00919\]](#page-64-0) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20747\]](#page-140-0) [\[SWS\\_CRYPT\\_21100\]](#page-116-3) [\[SWS\\_CRYPT\\_21101\]](#page-232-1) [\[SWS\\_CRYPT\\_21115\]](#page-167-0) [\[SWS\\_CRYPT\\_21116\]](#page-168-1) [\[SWS\\_CRYPT\\_21117\]](#page-168-2) [\[SWS\\_CRYPT\\_23300\]](#page-119-1) [\[SWS\\_CRYPT\\_23301\]](#page-236-1) [\[SWS\\_CRYPT\\_23302\]](#page-239-3) [\[SWS\\_CRYPT\\_23311\]](#page-203-0) [\[SWS\\_CRYPT\\_40960\]](#page-52-2)

**Requirement Description Satisfied by**

The Crypto Stack shall provide interfaces to use hashing

31 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

primitives

<span id="page-30-0"></span>**[RS\_CRYPTO\_-**

**02205]**

[\[SWS\\_CRYPT\\_00500\]](#page-50-3) [\[SWS\\_CRYPT\\_00501\]](#page-57-1) [\[SWS\\_CRYPT\\_00502\]](#page-58-0) [\[SWS\\_CRYPT\\_00503\]](#page-58-1) [\[SWS\\_CRYPT\\_00504\]](#page-58-2) [\[SWS\\_CRYPT\\_00505\]](#page-58-3) [\[SWS\\_CRYPT\\_00506\]](#page-51-2) [\[SWS\\_CRYPT\\_00507\]](#page-59-4) [\[SWS\\_CRYPT\\_00508\]](#page-59-5) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20741\]](#page-143-1) [\[SWS\\_CRYPT\\_22900\]](#page-118-3) [\[SWS\\_CRYPT\\_22901\]](#page-235-3) [\[SWS\\_CRYPT\\_22911\]](#page-196-1) [\[SWS\\_CRYPT\\_22912\]](#page-196-2) [\[SWS\\_CRYPT\\_22914\]](#page-195-1) [\[SWS\\_CRYPT\\_22915\]](#page-195-2) [\[SWS\\_CRYPT\\_30098\]](#page-316-0) [\[SWS\\_CRYPT\\_40983\]](#page-59-0)

[\[SWS\\_CRYPT\\_01800\]](#page-74-0) [\[SWS\\_CRYPT\\_01801\]](#page-74-1) [\[SWS\\_CRYPT\\_01802\]](#page-74-2) [\[SWS\\_CRYPT\\_01803\]](#page-74-3) [\[SWS\\_CRYPT\\_01804\]](#page-74-4) [\[SWS\\_CRYPT\\_01805\]](#page-74-5) [\[SWS\\_CRYPT\\_01806\]](#page-53-2) [\[SWS\\_CRYPT\\_01807\]](#page-74-6) [\[SWS\\_CRYPT\\_01808\]](#page-74-7) [\[SWS\\_CRYPT\\_01811\]](#page-75-1) [\[SWS\\_CRYPT\\_01820\]](#page-78-0) [\[SWS\\_CRYPT\\_01821\]](#page-78-1) [\[SWS\\_CRYPT\\_01822\]](#page-78-4) [\[SWS\\_CRYPT\\_01823\]](#page-79-2) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20100\]](#page-113-3) [\[SWS\\_CRYPT\\_20101\]](#page-228-1) [\[SWS\\_CRYPT\\_20316\]](#page-122-1) [\[SWS\\_CRYPT\\_20745\]](#page-138-0)

[\[SWS\\_CRYPT\\_02104\]](#page-76-1) [\[SWS\\_CRYPT\\_02105\]](#page-76-2) [\[SWS\\_CRYPT\\_02106\]](#page-76-3) [\[SWS\\_CRYPT\\_02107\]](#page-77-3) [\[SWS\\_CRYPT\\_02108\]](#page-77-4) [\[SWS\\_CRYPT\\_02109\]](#page-77-5) [\[SWS\\_CRYPT\\_02121\]](#page-75-2) [\[SWS\\_CRYPT\\_02122\]](#page-75-3) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20743\]](#page-146-1) [\[SWS\\_CRYPT\\_24000\]](#page-121-1) [\[SWS\\_CRYPT\\_40965\]](#page-53-3)

**Requirement Description Satisfied by**

The Crypto Stack shall provide interfaces to configure and use random number generation

The Crypto Stack shall provide interfaces to use authenticated symmetric encryption and decryption primitives

The Crypto Stack shall provide interfaces to use symmetric key

32 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

wrapping primitives

<span id="page-31-0"></span>**[RS\_CRYPTO\_-**

<span id="page-31-1"></span>**[RS\_CRYPTO\_-**

<span id="page-31-2"></span>**[RS\_CRYPTO\_-**

**02208]**

**02207]**

**02206]**

[\[SWS\\_CRYPT\\_03000\]](#page-84-1) [\[SWS\\_CRYPT\\_03002\]](#page-84-2) [\[SWS\\_CRYPT\\_03003\]](#page-85-0) [\[SWS\\_CRYPT\\_03004\]](#page-85-1) [\[SWS\\_CRYPT\\_03005\]](#page-86-0) [\[SWS\\_CRYPT\\_03006\]](#page-86-1) [\[SWS\\_CRYPT\\_03007\]](#page-86-2) [\[SWS\\_CRYPT\\_03008\]](#page-86-3) [\[SWS\\_CRYPT\\_03009\]](#page-87-4) [\[SWS\\_CRYPT\\_10042\]](#page-307-2) [\[SWS\\_CRYPT\\_20752\]](#page-142-1) [\[SWS\\_CRYPT\\_20753\]](#page-141-1) [\[SWS\\_CRYPT\\_21400\]](#page-116-2) [\[SWS\\_CRYPT\\_21800\]](#page-117-1) [\[SWS\\_CRYPT\\_21801\]](#page-233-3) [\[SWS\\_CRYPT\\_40967\]](#page-55-1) [\[SWS\\_CRYPT\\_40968\]](#page-55-2)

[\[SWS\\_CRYPT\\_20099\]](#page-315-1) [\[SWS\\_CRYPT\\_30099\]](#page-315-0) [\[SWS\\_CRYPT\\_40099\]](#page-316-1)

[\[SWS\\_CRYPT\\_10701\]](#page-311-1) [\[SWS\\_CRYPT\\_10710\]](#page-329-0) [\[SWS\\_CRYPT\\_10750\]](#page-341-0) [\[SWS\\_CRYPT\\_10751\]](#page-341-1) [\[SWS\\_CRYPT\\_10752\]](#page-341-2) [\[SWS\\_CRYPT\\_10753\]](#page-341-3) [\[SWS\\_CRYPT\\_20312\]](#page-126-0) [\[SWS\\_CRYPT\\_20313\]](#page-127-0) [\[SWS\\_CRYPT\\_20314\]](#page-127-1) [\[SWS\\_CRYPT\\_21110\]](#page-169-0) [\[SWS\\_CRYPT\\_21111\]](#page-170-0) [\[SWS\\_CRYPT\\_21112\]](#page-170-1) [\[SWS\\_CRYPT\\_21113\]](#page-171-1) [\[SWS\\_CRYPT\\_21114\]](#page-171-2) [\[SWS\\_CRYPT\\_21115\]](#page-167-0) [\[SWS\\_CRYPT\\_21118\]](#page-169-1) [\[SWS\\_CRYPT\\_22110\]](#page-188-0) [\[SWS\\_CRYPT\\_22111\]](#page-188-1) [\[SWS\\_CRYPT\\_22112\]](#page-189-0) [\[SWS\\_CRYPT\\_22113\]](#page-189-1) [\[SWS\\_CRYPT\\_22114\]](#page-190-1) [\[SWS\\_CRYPT\\_22115\]](#page-185-0) [\[SWS\\_CRYPT\\_23614\]](#page-212-0) [\[SWS\\_CRYPT\\_23615\]](#page-212-1)

**Requirement Description Satisfied by**

encapsulation primitives

The Crypto Stack API shall provide a standardized header

The Crypto Stack API shall support a streaming approach

33 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

files structure

The Crypto Stack shall provide interfaces to use asymmetric key

<span id="page-32-0"></span>**[RS\_CRYPTO\_-**

<span id="page-32-2"></span>**[RS\_CRYPTO\_-**

<span id="page-32-1"></span>**[RS\_CRYPTO\_-**

**02301]**

**02302]**

**02209]**

[\[SWS\\_CRYPT\\_23616\]](#page-213-0) [\[SWS\\_CRYPT\\_23617\]](#page-213-1) [\[SWS\\_CRYPT\\_23618\]](#page-209-0) [\[SWS\\_CRYPT\\_23619\]](#page-210-1) [\[SWS\\_CRYPT\\_23620\]](#page-208-0) [\[SWS\\_CRYPT\\_23621\]](#page-208-1) [\[SWS\\_CRYPT\\_23622\]](#page-209-1) [\[SWS\\_CRYPT\\_23625\]](#page-215-1) [\[SWS\\_CRYPT\\_23626\]](#page-216-1) [\[SWS\\_CRYPT\\_23634\]](#page-123-0) [\[SWS\\_CRYPT\\_23635\]](#page-124-0) [\[SWS\\_CRYPT\\_23715\]](#page-218-1) [\[SWS\\_CRYPT\\_24714\]](#page-125-2) [\[SWS\\_CRYPT\\_24715\]](#page-126-1)

[\[SWS\\_CRYPT\\_23613\]](#page-214-1)

[\[SWS\\_CRYPT\\_00004\]](#page-50-4) [\[SWS\\_CRYPT\\_00006\]](#page-50-5) [\[SWS\\_CRYPT\\_10000\]](#page-96-0) [\[SWS\\_CRYPT\\_20700\]](#page-114-2) [\[SWS\\_CRYPT\\_30100\]](#page-240-3)

[\[SWS\\_CRYPT\\_20001\]](#page-100-0) [\[SWS\\_CRYPT\\_20002\]](#page-100-1) [\[SWS\\_CRYPT\\_20003\]](#page-101-0) [\[SWS\\_CRYPT\\_20004\]](#page-101-1) [\[SWS\\_CRYPT\\_20005\]](#page-102-0) [\[SWS\\_CRYPT\\_20006\]](#page-102-1) [\[SWS\\_CRYPT\\_20007\]](#page-102-2) [\[SWS\\_CRYPT\\_20009\]](#page-102-3) [\[SWS\\_CRYPT\\_20010\]](#page-102-4) [\[SWS\\_CRYPT\\_20011\]](#page-102-5) [\[SWS\\_CRYPT\\_20301\]](#page-103-1) [\[SWS\\_CRYPT\\_20302\]](#page-103-2) [\[SWS\\_CRYPT\\_20303\]](#page-103-3) [\[SWS\\_CRYPT\\_20304\]](#page-104-1) [\[SWS\\_CRYPT\\_20601\]](#page-104-2) [\[SWS\\_CRYPT\\_20602\]](#page-104-3) [\[SWS\\_CRYPT\\_20603\]](#page-105-0) [\[SWS\\_CRYPT\\_20611\]](#page-106-0) [\[SWS\\_CRYPT\\_20612\]](#page-106-1) [\[SWS\\_CRYPT\\_20613\]](#page-106-2) [\[SWS\\_CRYPT\\_20614\]](#page-106-3) [\[SWS\\_CRYPT\\_20615\]](#page-106-4) [\[SWS\\_CRYPT\\_20616\]](#page-107-1) [\[SWS\\_CRYPT\\_20617\]](#page-107-2)

**Requirement Description Satisfied by**

The Crypto Stack API should support the possibility to move a state of a "counter mode" stream cipher to a random position

The Crypto Stack design shall separate cryptographic API from

The Crypto Stack shall support integration with a Public Key

34 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

key access API

Infrastructure (PKI)

<span id="page-33-2"></span>**[RS\_CRYPTO\_-**

<span id="page-33-0"></span>**[RS\_CRYPTO\_-**

<span id="page-33-1"></span>**[RS\_CRYPTO\_-**

**02304]**

**02305]**

**02306]**

[\[SWS\\_CRYPT\\_20618\]](#page-107-3) [\[SWS\\_CRYPT\\_20619\]](#page-107-4) [\[SWS\\_CRYPT\\_20901\]](#page-107-5) [\[SWS\\_CRYPT\\_20902\]](#page-107-6) [\[SWS\\_CRYPT\\_20903\]](#page-108-0) [\[SWS\\_CRYPT\\_20904\]](#page-108-1) [\[SWS\\_CRYPT\\_20905\]](#page-108-2) [\[SWS\\_CRYPT\\_20906\]](#page-108-3) [\[SWS\\_CRYPT\\_20907\]](#page-108-4) [\[SWS\\_CRYPT\\_20908\]](#page-108-5) [\[SWS\\_CRYPT\\_20909\]](#page-109-0) [\[SWS\\_CRYPT\\_20910\]](#page-109-1) [\[SWS\\_CRYPT\\_22501\]](#page-234-3) [\[SWS\\_CRYPT\\_22503\]](#page-238-3) [\[SWS\\_CRYPT\\_24414\]](#page-260-0) [\[SWS\\_CRYPT\\_24415\]](#page-262-0) [\[SWS\\_CRYPT\\_40001\]](#page-298-0) [\[SWS\\_CRYPT\\_40002\]](#page-297-0) [\[SWS\\_CRYPT\\_40099\]](#page-316-1) [\[SWS\\_CRYPT\\_40100\]](#page-257-3) [\[SWS\\_CRYPT\\_40101\]](#page-295-1) [\[SWS\\_CRYPT\\_40111\]](#page-264-0) [\[SWS\\_CRYPT\\_40112\]](#page-263-0) [\[SWS\\_CRYPT\\_40113\]](#page-263-1) [\[SWS\\_CRYPT\\_40114\]](#page-263-2) [\[SWS\\_CRYPT\\_40115\]](#page-262-1) [\[SWS\\_CRYPT\\_40150\]](#page-306-2) [\[SWS\\_CRYPT\\_40151\]](#page-304-0) [\[SWS\\_CRYPT\\_40152\]](#page-306-3) [\[SWS\\_CRYPT\\_40153\]](#page-305-0) [\[SWS\\_CRYPT\\_40154\]](#page-304-1) [\[SWS\\_CRYPT\\_40155\]](#page-305-1) [\[SWS\\_CRYPT\\_40156\]](#page-305-2) [\[SWS\\_CRYPT\\_40157\]](#page-304-2) [\[SWS\\_CRYPT\\_40158\]](#page-305-3) [\[SWS\\_CRYPT\\_40159\]](#page-304-3) [\[SWS\\_CRYPT\\_40200\]](#page-258-0) [\[SWS\\_CRYPT\\_40201\]](#page-296-0) [\[SWS\\_CRYPT\\_40202\]](#page-296-1) [\[SWS\\_CRYPT\\_40203\]](#page-295-2) [\[SWS\\_CRYPT\\_40211\]](#page-267-0) [\[SWS\\_CRYPT\\_40212\]](#page-265-0) [\[SWS\\_CRYPT\\_40213\]](#page-266-0) [\[SWS\\_CRYPT\\_40214\]](#page-266-1) [\[SWS\\_CRYPT\\_40215\]](#page-264-1) [\[SWS\\_CRYPT\\_40216\]](#page-266-2) [\[SWS\\_CRYPT\\_40217\]](#page-264-2) [\[SWS\\_CRYPT\\_40218\]](#page-267-1)

**Requirement Description Satisfied by**

35 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_40219\]](#page-267-2) [\[SWS\\_CRYPT\\_40220\]](#page-265-1) [\[SWS\\_CRYPT\\_40221\]](#page-265-2) [\[SWS\\_CRYPT\\_40300\]](#page-258-1) [\[SWS\\_CRYPT\\_40301\]](#page-296-2) [\[SWS\\_CRYPT\\_40302\]](#page-297-1) [\[SWS\\_CRYPT\\_40311\]](#page-268-0) [\[SWS\\_CRYPT\\_40313\]](#page-268-1) [\[SWS\\_CRYPT\\_40314\]](#page-269-0) [\[SWS\\_CRYPT\\_40315\]](#page-268-2) [\[SWS\\_CRYPT\\_40400\]](#page-259-0) [\[SWS\\_CRYPT\\_40401\]](#page-300-0) [\[SWS\\_CRYPT\\_40402\]](#page-299-0) [\[SWS\\_CRYPT\\_40403\]](#page-299-1) [\[SWS\\_CRYPT\\_40411\]](#page-271-0) [\[SWS\\_CRYPT\\_40412\]](#page-273-0) [\[SWS\\_CRYPT\\_40413\]](#page-270-0) [\[SWS\\_CRYPT\\_40414\]](#page-272-0) [\[SWS\\_CRYPT\\_40415\]](#page-270-1) [\[SWS\\_CRYPT\\_40416\]](#page-272-1) [\[SWS\\_CRYPT\\_40417\]](#page-271-1) [\[SWS\\_CRYPT\\_40418\]](#page-271-2) [\[SWS\\_CRYPT\\_40500\]](#page-259-1) [\[SWS\\_CRYPT\\_40501\]](#page-300-1) [\[SWS\\_CRYPT\\_40511\]](#page-273-1) [\[SWS\\_CRYPT\\_40600\]](#page-260-1) [\[SWS\\_CRYPT\\_40601\]](#page-301-0) [\[SWS\\_CRYPT\\_40602\]](#page-301-1) [\[SWS\\_CRYPT\\_40603\]](#page-306-4) [\[SWS\\_CRYPT\\_40604\]](#page-289-2) [\[SWS\\_CRYPT\\_40611\]](#page-277-0) [\[SWS\\_CRYPT\\_40612\]](#page-274-0) [\[SWS\\_CRYPT\\_40613\]](#page-279-0) [\[SWS\\_CRYPT\\_40614\]](#page-284-0) [\[SWS\\_CRYPT\\_40615\]](#page-276-0) [\[SWS\\_CRYPT\\_40616\]](#page-282-0) [\[SWS\\_CRYPT\\_40617\]](#page-283-0) [\[SWS\\_CRYPT\\_40618\]](#page-287-0) [\[SWS\\_CRYPT\\_40619\]](#page-287-1) [\[SWS\\_CRYPT\\_40620\]](#page-281-0) [\[SWS\\_CRYPT\\_40621\]](#page-281-1) [\[SWS\\_CRYPT\\_40622\]](#page-285-0) [\[SWS\\_CRYPT\\_40624\]](#page-286-0) [\[SWS\\_CRYPT\\_40625\]](#page-286-1) [\[SWS\\_CRYPT\\_40626\]](#page-278-0) [\[SWS\\_CRYPT\\_40627\]](#page-278-1) [\[SWS\\_CRYPT\\_40628\]](#page-284-1) [\[SWS\\_CRYPT\\_40629\]](#page-274-1)

**Requirement Description Satisfied by**

36 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_40630\]](#page-274-2) [\[SWS\\_CRYPT\\_40631\]](#page-279-1) [\[SWS\\_CRYPT\\_40632\]](#page-279-2) [\[SWS\\_CRYPT\\_40633\]](#page-280-0) [\[SWS\\_CRYPT\\_40634\]](#page-280-1) [\[SWS\\_CRYPT\\_40635\]](#page-275-0) [\[SWS\\_CRYPT\\_40636\]](#page-277-1) [\[SWS\\_CRYPT\\_40637\]](#page-286-2) [\[SWS\\_CRYPT\\_40638\]](#page-285-1) [\[SWS\\_CRYPT\\_40639\]](#page-275-1) [\[SWS\\_CRYPT\\_40640\]](#page-276-1) [\[SWS\\_CRYPT\\_40641\]](#page-282-1) [\[SWS\\_CRYPT\\_40700\]](#page-258-2) [\[SWS\\_CRYPT\\_40701\]](#page-297-2) [\[SWS\\_CRYPT\\_40702\]](#page-297-3) [\[SWS\\_CRYPT\\_40711\]](#page-269-1) [\[SWS\\_CRYPT\\_40800\]](#page-258-3) [\[SWS\\_CRYPT\\_40801\]](#page-298-1) [\[SWS\\_CRYPT\\_40802\]](#page-298-2) [\[SWS\\_CRYPT\\_40811\]](#page-269-2) [\[SWS\\_CRYPT\\_40900\]](#page-259-2) [\[SWS\\_CRYPT\\_40912\]](#page-105-1) [\[SWS\\_CRYPT\\_40913\]](#page-105-2) [\[SWS\\_CRYPT\\_40914\]](#page-288-0) [\[SWS\\_CRYPT\\_40915\]](#page-288-1) [\[SWS\\_CRYPT\\_40916\]](#page-293-0) [\[SWS\\_CRYPT\\_40917\]](#page-293-1) [\[SWS\\_CRYPT\\_40918\]](#page-294-0) [\[SWS\\_CRYPT\\_40919\]](#page-294-1) [\[SWS\\_CRYPT\\_40920\]](#page-290-0) [\[SWS\\_CRYPT\\_40921\]](#page-291-0) [\[SWS\\_CRYPT\\_40922\]](#page-290-1) [\[SWS\\_CRYPT\\_40923\]](#page-292-0) [\[SWS\\_CRYPT\\_40924\]](#page-291-1) [\[SWS\\_CRYPT\\_40925\]](#page-292-1) [\[SWS\\_CRYPT\\_40926\]](#page-295-3) [\[SWS\\_CRYPT\\_40927\]](#page-293-2) [\[SWS\\_CRYPT\\_40928\]](#page-291-2) [\[SWS\\_CRYPT\\_40929\]](#page-290-2) [\[SWS\\_CRYPT\\_40930\]](#page-294-2) [\[SWS\\_CRYPT\\_40931\]](#page-292-2) [\[SWS\\_CRYPT\\_40932\]](#page-260-2) [\[SWS\\_CRYPT\\_40933\]](#page-302-0) [\[SWS\\_CRYPT\\_40934\]](#page-302-1) [\[SWS\\_CRYPT\\_40935\]](#page-301-2) [\[SWS\\_CRYPT\\_40936\]](#page-302-2) [\[SWS\\_CRYPT\\_40937\]](#page-303-0) [\[SWS\\_CRYPT\\_40938\]](#page-303-1)

**Requirement Description Satisfied by**

37 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_40939\]](#page-303-2) [\[SWS\\_CRYPT\\_40940\]](#page-302-3) [\[SWS\\_CRYPT\\_40941\]](#page-301-3) [\[SWS\\_CRYPT\\_40942\]](#page-303-3) [\[SWS\\_CRYPT\\_40943\]](#page-103-4) [\[SWS\\_CRYPT\\_40972\]](#page-109-2) [\[SWS\\_CRYPT\\_40973\]](#page-109-3) [\[SWS\\_CRYPT\\_40974\]](#page-109-4) [\[SWS\\_CRYPT\\_40975\]](#page-109-5) [\[SWS\\_CRYPT\\_40976\]](#page-109-6) [\[SWS\\_CRYPT\\_40977\]](#page-109-7) [\[SWS\\_CRYPT\\_40978\]](#page-109-8) [\[SWS\\_CRYPT\\_40979\]](#page-109-9) [\[SWS\\_CRYPT\\_40980\]](#page-109-10) [\[SWS\\_CRYPT\\_40981\]](#page-295-0)

[\[SWS\\_CRYPT\\_20000\]](#page-99-5) [\[SWS\\_CRYPT\\_20700\]](#page-114-2) [\[SWS\\_CRYPT\\_24400\]](#page-259-3) [\[SWS\\_CRYPT\\_24401\]](#page-300-2) [\[SWS\\_CRYPT\\_24410\]](#page-262-2)

[\[SWS\\_CRYPT\\_03904\]](#page-90-3) [\[SWS\\_CRYPT\\_03905\]](#page-90-4) [\[SWS\\_CRYPT\\_03906\]](#page-90-5) [\[SWS\\_CRYPT\\_03910\]](#page-110-1) [\[SWS\\_CRYPT\\_20651\]](#page-135-2) [\[SWS\\_CRYPT\\_20711\]](#page-137-1) [\[SWS\\_CRYPT\\_20712\]](#page-138-2) [\[SWS\\_CRYPT\\_40970\]](#page-56-2) [\[SWS\\_CRYPT\\_40971\]](#page-56-3)

[\[SWS\\_CRYPT\\_20103\]](#page-123-1) [\[SWS\\_CRYPT\\_20412\]](#page-129-2) [\[SWS\\_CRYPT\\_20516\]](#page-132-1) [\[SWS\\_CRYPT\\_20652\]](#page-135-3) [\[SWS\\_CRYPT\\_21415\]](#page-176-2) [\[SWS\\_CRYPT\\_21416\]](#page-175-2) [\[SWS\\_CRYPT\\_21514\]](#page-178-2) [\[SWS\\_CRYPT\\_21715\]](#page-123-2) [\[SWS\\_CRYPT\\_21817\]](#page-183-2) [\[SWS\\_CRYPT\\_21818\]](#page-182-2) [\[SWS\\_CRYPT\\_22213\]](#page-190-2) [\[SWS\\_CRYPT\\_22214\]](#page-191-1) [\[SWS\\_CRYPT\\_23213\]](#page-200-1) [\[SWS\\_CRYPT\\_23214\]](#page-201-1) [\[SWS\\_CRYPT\\_23312\]](#page-203-1) [\[SWS\\_CRYPT\\_23611\]](#page-211-0) [\[SWS\\_CRYPT\\_23612\]](#page-211-1) [\[SWS\\_CRYPT\\_23624\]](#page-211-2) [\[SWS\\_CRYPT\\_23711\]](#page-217-1) [\[SWS\\_CRYPT\\_23712\]](#page-219-1) [\[SWS\\_CRYPT\\_24411\]](#page-261-0) [\[SWS\\_CRYPT\\_24412\]](#page-261-1) [\[SWS\\_CRYPT\\_24413\]](#page-261-2) [\[SWS\\_CRYPT\\_29000\]](#page-119-2)

**Requirement Description Satisfied by**

The Crypto Stack design shall separate cryptographic API from

The Crypto Stack shall support a unified cryptographic primitives naming convention, common for

The Crypto Stack API shall support the run-time configurable usage style

38 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

the PKI API

all suppliers

<span id="page-37-2"></span>**[RS\_CRYPTO\_-**

<span id="page-37-0"></span>**[RS\_CRYPTO\_-**

<span id="page-37-1"></span>**[RS\_CRYPTO\_-**

**02307]**

**02308]**

**02309]**

[\[SWS\\_CRYPT\\_29001\]](#page-236-3) [\[SWS\\_CRYPT\\_29002\]](#page-204-0) [\[SWS\\_CRYPT\\_29003\]](#page-204-1) [\[SWS\\_CRYPT\\_29004\]](#page-204-2) [\[SWS\\_CRYPT\\_29010\]](#page-115-2) [\[SWS\\_CRYPT\\_29011\]](#page-232-2) [\[SWS\\_CRYPT\\_29012\]](#page-161-0) [\[SWS\\_CRYPT\\_29013\]](#page-160-1) [\[SWS\\_CRYPT\\_29014\]](#page-161-1) [\[SWS\\_CRYPT\\_29015\]](#page-161-2) [\[SWS\\_CRYPT\\_29020\]](#page-114-3) [\[SWS\\_CRYPT\\_29021\]](#page-156-0) [\[SWS\\_CRYPT\\_29022\]](#page-157-2) [\[SWS\\_CRYPT\\_29023\]](#page-156-1) [\[SWS\\_CRYPT\\_29024\]](#page-231-3) [\[SWS\\_CRYPT\\_29030\]](#page-113-4) [\[SWS\\_CRYPT\\_29031\]](#page-229-3) [\[SWS\\_CRYPT\\_29032\]](#page-128-0) [\[SWS\\_CRYPT\\_29033\]](#page-128-1) [\[SWS\\_CRYPT\\_29034\]](#page-129-3) [\[SWS\\_CRYPT\\_29035\]](#page-128-2) [\[SWS\\_CRYPT\\_29040\]](#page-115-3) [\[SWS\\_CRYPT\\_29041\]](#page-164-1) [\[SWS\\_CRYPT\\_29042\]](#page-232-3) [\[SWS\\_CRYPT\\_29043\]](#page-166-0) [\[SWS\\_CRYPT\\_29044\]](#page-165-1) [\[SWS\\_CRYPT\\_29045\]](#page-164-2) [\[SWS\\_CRYPT\\_29047\]](#page-165-2) [\[SWS\\_CRYPT\\_29048\]](#page-166-1) [\[SWS\\_CRYPT\\_29049\]](#page-166-2) [\[SWS\\_CRYPT\\_40984\]](#page-81-0) [\[SWS\\_CRYPT\\_40985\]](#page-90-0)

[\[SWS\\_CRYPT\\_00104\]](#page-41-1) [\[SWS\\_CRYPT\\_10099\]](#page-309-1) [\[SWS\\_CRYPT\\_19902\]](#page-329-1) [\[SWS\\_CRYPT\\_19903\]](#page-312-3) [\[SWS\\_CRYPT\\_19904\]](#page-313-3) [\[SWS\\_CRYPT\\_19905\]](#page-314-3) [\[SWS\\_CRYPT\\_19906\]](#page-200-2) [\[SWS\\_CRYPT\\_19950\]](#page-329-2) [\[SWS\\_CRYPT\\_19951\]](#page-315-2) [\[SWS\\_CRYPT\\_19953\]](#page-329-3) [\[SWS\\_CRYPT\\_19954\]](#page-328-2)

**Requirement Description Satisfied by**

The Crypto Stack API shall support an efficient mechanism of error states notification

39 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-38-0"></span>**[RS\_CRYPTO\_-**

**02310]**

[\[SWS\\_CRYPT\\_00005\]](#page-50-6) [\[SWS\\_CRYPT\\_00006\]](#page-50-5) [\[SWS\\_CRYPT\\_00009\]](#page-50-7) [\[SWS\\_CRYPT\\_10017\]](#page-308-2) [\[SWS\\_CRYPT\\_20098\]](#page-317-2) [\[SWS\\_CRYPT\\_20099\]](#page-315-1) [\[SWS\\_CRYPT\\_20654\]](#page-130-2) [\[SWS\\_CRYPT\\_20700\]](#page-114-2) [\[SWS\\_CRYPT\\_30001\]](#page-310-0) [\[SWS\\_CRYPT\\_30002\]](#page-340-2) [\[SWS\\_CRYPT\\_30003\]](#page-340-3) [\[SWS\\_CRYPT\\_30099\]](#page-315-0) [\[SWS\\_CRYPT\\_30100\]](#page-240-3) [\[SWS\\_CRYPT\\_30130\]](#page-247-2) [\[SWS\\_CRYPT\\_30131\]](#page-246-2) [\[SWS\\_CRYPT\\_30403\]](#page-242-2) [\[SWS\\_CRYPT\\_40911\]](#page-273-2)

[\[SWS\\_CRYPT\\_22500\]](#page-117-0) [\[SWS\\_CRYPT\\_23800\]](#page-121-0) [\[SWS\\_CRYPT\\_24802\]](#page-228-2)

[\[SWS\\_CRYPT\\_10005\]](#page-97-3) [\[SWS\\_CRYPT\\_30400\]](#page-240-4) [\[SWS\\_CRYPT\\_30401\]](#page-241-2) [\[SWS\\_CRYPT\\_30402\]](#page-252-3)

**Requirement Description Satisfied by**

The Crypto Stack should support a joint usage of multiple back-end cryptography providers

The Crypto Stack shall support isolating keys and requests

The Crypto Stack shall support the key slots identification in a way independent from a concrete deployment

40 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

including ones with non-extractable keys

<span id="page-39-0"></span>**[RS\_CRYPTO\_-**

<span id="page-39-2"></span>**[RS\_CRYPTO\_-**

<span id="page-39-1"></span>**[RS\_CRYPTO\_-**

**02403]**

**02405]**

**02401]**

<span id="page-40-0"></span>**7 Functional specification**

The AUTOSAR Adaptive architecture organizes the software of the AUTOSAR Adaptive foundation as [Functional Clusters](#page-8-0). These clusters offer common functionality as services to the applications. The [Functional Cluster](#page-8-0) Cryptography ([FC](#page-7-0)

The [FC Crypto](#page-7-0) provides the infrastructure to access multiple implementations of cryptographic operations through a standardized interface, [CryptoAPI](#page-8-1). Operations provided by [FC Crypto](#page-7-0) are grouped into different *providers*, each of them implements

This specification includes the syntax of the [API](#page-6-1), the relationship of the [API](#page-6-1) to the

Using ara::core::Intitialize and ara::core::Deinitialize, the application can initialize and deinitialize [FC Crypto](#page-7-0) resources allocated to the application.

<span id="page-40-6"></span>**[SWS\_CRYPT\_00101]**{DRAFT} dWhen ara::core::Intitialize is called, the [FC Crypto](#page-7-0) shall read in the manifest information and prepare the access structures

Hint: Access structures may encompass the communication channel between the application process and the stack process or other resource required by the [CryptoAPI](#page-8-1).

<span id="page-40-4"></span>**[SWS\_CRYPT\_00102]**{DRAFT} dWhen ara::core::Deinitialize is called, the [FC Crypto](#page-7-0) shall ensure that all open contexts are closed and all occupied ressources

[ara::crypto::cryp::CryptoObject::CryptoObject](#page-131-3), [ara::crypto::-](#page-113-5)

<span id="page-40-5"></span>**[SWS\_CRYPT\_00103]**{DRAFT} dWhen ara::core::Deinitialize is called, the [FC Crypto](#page-7-0) shall ensure that all associated persist operations in this context of this

41 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

are freed.c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02007,](#page-21-0) [RS\\_CRYPTO\\_02102\)](#page-22-0)*

to [CryptoProvider](#page-347-0) and [CryptoKeySlot](#page-345-0) that are defined in the manifest.

[Crypto](#page-7-0)) is part of the AUTOSAR Adaptive Platform Foundation.

specific domain of cryptography-related functionality:

• [X.509](#page-8-5) Certificate Management Provider

<span id="page-40-1"></span>**7.1 Functional Cluster Lifecycle**

• [Crypto Provider](#page-8-4)

• [Key Storage Provider](#page-9-0)

model and describes semantics.

<span id="page-40-2"></span>**7.1.1 Startup**

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

<span id="page-40-3"></span>**7.1.2 Shutdown**

[cryp::CryptoContext](#page-113-5)

application are executed successfully and no new persist operations are started.c*[\(RS\\_-](#page-18-0)*

Note: the application is expected not to call any API of [FC Crypto](#page-7-0) before ara::-

<span id="page-41-1"></span>**[SWS\_CRYPT\_00104]**{DRAFT} dAll functions of [FC Crypto](#page-7-0) and all methods of its classes shall return the error [kUnknownIdentifier](#page-309-2) when they are called after static initialization but before ara::core::Intitialize was called or after ara:-

The [FC Crypto](#page-7-0) offers applications and other Adaptive AUTOSAR [Functional](#page-8-0) [Clusters](#page-8-0) a standardized interface, which provides operations for cryptographic and related calculations. These operations include cryptographic operations, key management and certificate handling. [FC Crypto](#page-7-0) handles the actual implementation of all operations, including all necessary configuration and brokering of operations between requesting-application and [FC Crypto](#page-7-0)-provided implementation. The standardized

The [FC Crypto](#page-7-0) and its [CryptoAPI](#page-8-1) support both public-key and symmetric-key cryptography. It allows applications to use mechanisms such as authentication, encryption

The interfaces defined by [FC Crypto](#page-7-0) are designed to enable integraton of 3rd party cryptographic libraries and hardware-based elements. This facilitates implementation of a security "trust anchor" or acceleration of cryptographic transformations in situations, where the [FC Crypto](#page-7-0)"s default crypto-library will not provide the necessary

[CryptoAPI](#page-8-1) provides a set of methods, which enable application and system developer to store and transmit information while safeguarding it from intruders. [CryptoAPI](#page-8-1) provides cryptographic methods to keep critical information in confidential and / or authentic form, and to communicate in a way such that only the intended recipient can read the message. Therefore, [FC Crypto](#page-7-0) provides mechanisms for building applications

• Authentication: [FC Crypto](#page-7-0) provides mechanisms that allow [Adaptive Ap](#page-8-2)[plications](#page-8-2) or [Functional Clusters](#page-8-0) to prove their identity to other appli-

• Non-Repudiation: [FC Crypto](#page-7-0) supports the concept of non-repudiation, where

• Confidentiality: [FC Crypto](#page-7-0) allows to keep information private. Cryptographic systems were originally developed to function in this capacity. Whether it be system or user specific data sent during system debugging or tracing, or storing

42 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

core::Intitialize or after ara::core::Deinitialize.

:core::Deinitialize was called.c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

<span id="page-41-0"></span>**7.2 Architectural concepts**

interface is exposed by the [CryptoAPI](#page-8-1).

and decryption for automotive services.

that ensure the following security goals:

cations or [Functional Clusters](#page-8-0).

someone cannot deny the validity of something.

primitives or hardware acceleration is needed.

*[CRYPTO\\_02004\)](#page-18-0)*

confidential vehicle / [ECU](#page-6-2) data, encryption can assure that only users who have

• Integrity: [FC Crypto](#page-7-0) ensures that secured data is not altered during storage or transmission without the receiver detecting this altering. Additionally, [FC Crypto](#page-7-0) allows applications to build functionality, which guarantees the integrity of ele-

access to the appropriate key will get read access to the data [Plaintext](#page-9-1).

The [FC Crypto](#page-7-0) shall take care not to leak any information about the message it has

Additionally, the [FC Crypto](#page-7-0) integrates a [Key Storage Provider](#page-9-0). The purpose of this element is secure persistent storage of any supported cryptographic objects and programmatic access to them via a unified interface, independently from actual physical storage implementations. A single logical Key Storage can aggregate multiple software or hardware-based physical storage managed by the correspondent [Crypto](#page-8-4) [Providers](#page-8-4). This is done transparent for the user of the Key Storage interface. Guaranteeing correct access to the keys, [CryptoAPI](#page-8-1) restricts access to this material.

[CryptoAPI](#page-8-1) allows to manage [PKI](#page-7-2) certificates. These interfaces are grouped in a certificate management namespace. Here, all typical certificate handling mechanism, such as issuing, revocation, and replacement, are handled. Additionally, certificate management [API](#page-6-1) provides a kind of permanent storage where all certificates are stored. All operations on certificates are done by certificate management, which enforces access permissions by implementing the [Policy Enforcement Point](#page-9-2).

The definition and implementation of [FC Crypto](#page-7-0) shall be implemented according to its parts as described above. The architectural overview shows all parts, such as [X.509 Provider](#page-9-3) for certificate handling, [Crypto Provider](#page-8-4) and [Key Storage](#page-9-0) [Provider](#page-9-0). Figure [7.1](#page-43-1) depicts the high-level architecture of [FC Crypto](#page-7-0) including the

43 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

read from a stream, until the decryption process has finished without error.

ments or services.

previously described elements.

<span id="page-43-1"></span>**Figure 7.1: High-level [CryptoAPI](#page-8-1) architecture**

To enable access control the [FC Crypto](#page-7-0) shall implement a [Policy Enforcement](#page-9-2) [Point](#page-9-2) ([PEP](#page-7-3)) to enforce the policy decision obtained from the [Policy Decision](#page-9-4) [Point](#page-9-4) ([PDP](#page-7-4)) as specified by [Identity and Access Management](#page-8-6) ([IAM](#page-7-1)). Thus, an interaction is needed between [FC Crypto](#page-7-0) ([PEP](#page-7-3)) and some entity that implements the

Since only key- and certificate-slots are subject to access control it makes sense to embed the [PEP](#page-7-3) within the [Key Storage Provider](#page-9-0) and the [X.509 Provider](#page-9-3). One possible implementation is illustrated in figure [7.2:](#page-43-2) a [PDP](#page-7-4) interface ([IAM](#page-7-1) unit) obtains policy information and decides whether access is granted; this decision is enforced by a [PEP](#page-7-3) functional unit. Both units may be implemented as part of the [Key Storage](#page-9-0)

<span id="page-43-2"></span>**Figure 7.2: Interaction with [IAM](#page-7-1)**

44 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-43-0"></span>**7.2.1 Integration with Identity and Access Management**

[PDP](#page-7-4).

[Provider](#page-9-0).

[IAM](#page-7-1) enables access control to modeled entities or resources. Currently, [FC Crypto](#page-7-0) considers access control only for two types of resources: [Key Slot](#page-8-7) (read/write) and [Certificate Slot](#page-8-8) (write). To simplify IAM configuration [FC Crypto](#page-7-0) specifies the exclusive-access-model, which states that access to a key-slot can only be granted to

Clarification: key-slots and certificate-slots are non-volatile in nature, i.e. there is no

Note: [Functional Cluster](#page-8-0) access to a [Key Slot](#page-8-7) assigned under exlusive-access to an [Adaptive Application](#page-8-2) is not ruled out by this model (see sub-chapter [7.2.2\)](#page-45-0)!

To enable and synchronize concurrent update and usage of the same key-slot, the [Key Storage Provider](#page-9-0) specifies dedicated interfaces and mechanisms, which are subject to access control based on the addressed [Key Slot](#page-8-7). Figure [7.3](#page-45-1) showcases this scenario: the [Adaptive Application](#page-8-2) has exclusive-access to a [Key Slot](#page-8-7), which is used by a library providing cryptographic services to a higher layer (business logic). At the same time another library independently manages [Key Slot](#page-8-7) content

45 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

use case for allocating volatile key-slot or certificate-slot instances.

a single [Adaptive Application](#page-8-2) (exclusive).

(e.g. crypto-keys).

<span id="page-45-1"></span>**Figure 7.3: Concurrent access to a single [Key Slot](#page-8-7)**

The required [Key Slots](#page-8-7) are described in the manifest of the application. This infor-

The overall architecture is described in chapter [7.2.](#page-41-0) The [FC Crypto](#page-7-0) provides its service to all AUTOSAR elements, such as untrusted [Adap](#page-8-2)[tive Applications](#page-8-2) or trusted system services ([Functional Clusters](#page-8-0)). From cryptographic service point of view both could be treated equally.

46 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

mation is stored by [IAM](#page-7-1), e.g. in a database.

<span id="page-45-0"></span>**7.2.2 Integration into AUTOSAR**

The integraton of FC Crypto into AUTOSAR is described in Figure [7.4.](#page-46-0)

<span id="page-46-0"></span>**Figure 7.4: Integration into AUTOSAR**

Their differential treatment is due to the underlying trust-model: system services ([Functional Clusters](#page-8-0)) are the trusted foundation while [Adaptive Applica](#page-8-2)[tions](#page-8-2) are untrusted additions. To ensure secure access from application side the trust-model, in the form of IAM, is designed for and applied only to [Adaptive Ap](#page-8-2)[plications](#page-8-2). Similarly, the exclusive-access-model aims at protecting an application's own resources against access by other applications, but additionally also against access by [Functional Clusters](#page-8-0) other than [FC Crypto](#page-7-0). On the other hand some [Functional Clusters](#page-8-0) specify their own key-slots, which contain key-material to be used when implementing certain system services (e.g. secure data storage, secure diagnostics or secure communication such as SecOC). Because key-management of [Key Slots](#page-8-7) used by [Functional Clusters](#page-8-0) should be possible from an [Adap](#page-8-2)[tive Application](#page-8-2) (e.g. OEM key manager), the exclusive-access-model defines

• **application**: the application has exclusive access to this key slot. It is able to import/export, update/delete and use the contained key-material. No other appli-

• **machine**: this type of [Key Slot](#page-8-7) is defined by the adaptive machine and may be used by the [Functional Cluster](#page-8-0) for which it is configured. Additionally, the [Key Slot](#page-8-7) may be assigned to a single [Adaptive Application](#page-8-2) that is then

Figure [7.5](#page-47-1) gives an example for the use of machine and application [Key Slots](#page-8-7).

47 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

cation or [Functional Cluster](#page-8-0) may access this [Key Slot](#page-8-7).

able to manage the contained key-material.

two types of [Key Slots](#page-8-7):

<span id="page-47-1"></span>**Figure 7.5: [Key Slot](#page-8-7) types and usages**

The [FC Crypto](#page-7-0) has been primarily designed to enable [Adaptive Applications](#page-8-2) to access cryptographic services, for a majority of which cryptographic key-material is needed. Therefore, an application may define the required [Key Slots](#page-8-7), [Crypto](#page-8-4) [Providers](#page-8-4) and certificates. These information are represented in the design model. The [CryptoKeySlotInterface](#page-346-0) describes the needed [Key Material](#page-8-3) for an appli-

When a specified [Key Slot](#page-8-7) is of slotType *application*, the application expects **exclusive** access to this key-slot. During Integration a key-slot resource must be allocated

When an [Adaptive Application](#page-8-2) specifies a [Key Slot](#page-8-7) of slotType *machine*, it expresses a wish to **manage** a platform [Key Slot](#page-8-7) with the configured properties. Note: the attribute cryptoKeyName of [CryptoKeySlotInterface](#page-346-0) is used to match

An [Adaptive Application](#page-8-2) that uses a [Crypto Provider](#page-8-4) without keys (e.g. Hashing, Random Number Generation) or only session keys may use the [Crypto-](#page-348-0)[ProviderInterface](#page-348-0). Additionally, if the application requires certificates, this can be configured using the [CryptoCertificateInterface](#page-344-1). Figure [7.6](#page-48-2) shows the model elements that are used to configure access from an [Adaptive Application](#page-8-2) to ele-

48 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

platform [Key Slots](#page-8-7) and application-manifest specified *machine* [Key Slots](#page-8-7).

<span id="page-47-0"></span>**7.2.3 Application level**

cation.

on the machine.

ments of [FC Crypto](#page-7-0).

«enumeration» CryptoKeySlotTypeEnum machine application

ARElement AtpBlueprint AtpBlueprintable AtpType

CryptoCertificateInterface CryptoProviderInterface

+ writeAccess: Boolean [0..1] CryptoTrustMasterInterface

«enumeration» CryptoKeySlotUsageEnum verification

PortInterface

CryptoInterface

+ isPrivate: Boolean [0..1]

<span id="page-48-2"></span>CryptoKeySlotContentAllowedUsage + allowedKeyslotUsage: String [0..1]

**Figure 7.6: Application interface**

Some [Adaptive Platform Services](#page-8-9) such as update and configuration, communication, persistency or diagnostics also require cryptographic services as part of their functionality. If key-material is needed and must be configurable by an [Adaptive](#page-8-2) [Application](#page-8-2) (e.g. OEM key manager), the platform shall specify a [Key Slot](#page-8-7) of slotType *machine*. To manage the [Key Material](#page-8-3) a dedicated [Adaptive Appli](#page-8-2)[cation](#page-8-2) (key-manager) may specify the same [Key Slot](#page-8-7) (i.e. same parameters and slotType *machine*). During Integration this machine type key-slot resource must be

One major design decision of [FC Crypto](#page-7-0) is to separate to the extent possible the three domains dealing with cryptography (crypto::cryp), key management (crypto::keys) and certificate management (crypto::x509). To simplify interaction between domains and abstract interfaces from the actual object the IOInterface interface has been introduced as an intermediate layer between the persistent resource and the runtime object. The IOInterface represents a smart wrapper providing access to and meta-data on the content it is encapsulating. For example, it can be used by an application to instantiate a runtime crypto-object from its persistent storage location (read-access). Or it can be used by an application to store a runtime crypto-object into a persistent storage

49 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

0..\* +keySlotContentAllowedUsage

«isOfType» +requiredInterface

{redefines atpType}

0..1

AbstractRequiredPortPrototype RPortPrototype

> «enumeration» CryptoObjectTypeEnum Undefined SymmetricKey PrivateKey PublicKey Signature SecretSeed

CryptoKeySlotAllowedModification + allowContentTypeChange: Boolean [0..1] + exportability: Boolean [0..1]

+ maxNumberOfAllowedUpdates: PositiveInteger [0..1]

+ restrictUpdate: Boolean [0..1]

<span id="page-48-0"></span>**7.2.4 System service level**

linked to the key-manager.

location (write-access).

<span id="page-48-1"></span>**7.2.5 Bridging domains: the IOInterface**

CryptoKeySlotInterface + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

encryption +keySlotAllowedModification 0..1

<span id="page-49-0"></span>**7.3 Crypto API structure**

cess from "external world".

tionality:

type.

[CryptoAPI](#page-8-1) provided by [FC Crypto](#page-7-0) to consumers is presented by three different Provider types, each of them implements specific domain of cryptography-related func-

1. **Crypto Provider** (CP, namespace ara::crypto::cryp) is responsible for implementation of all supported [Cryptographic primitives](#page-8-10). [FC Crypto](#page-7-0) may support multiple instances of the [Crypto Providers](#page-8-4). Each instance of [Crypto Provider](#page-8-4) represents single holistic software- or hardware-based implementation of some set of cryptographic algorithms. Each [Crypto Provider](#page-8-4) must isolate all [Key Material](#page-8-3) used during processing from unauthorized ac-

2. **Key Storage Provider** ([KSP](#page-7-5), namespace ara::crypto::keys) is responsible for secure (confidential and/or authentic) storage of different type [Key Mate](#page-8-3)[rial](#page-8-3) (public/private/secret keys, seeds) and other security critical cryptographic objects (digital signatures, hash, [MAC](#page-7-6)/[HMAC](#page-7-7) tags). [CryptoAPI](#page-8-1) consumers work with logically single [KSP](#page-7-5) that is used for access to all crypto objects independently from their physical hosting on the [ECU](#page-6-2). But from the stack supplier point of view, each [HSM](#page-7-8) may support own back-end [KSP](#page-7-5) responsible for access control to internally stored cryptographic objects. All back-end [KSP](#page-7-5) are hidden from the consumers (under public [CryptoAPI](#page-8-1)). [KSP](#page-7-5) implementation (similar to [Crypto](#page-8-4) [Provider](#page-8-4)) must ensure confidentiality and authenticity of processed and stored objects, i.e. its implementation must be isolated from the consumers' code space.

3. **X.509 Certificate Management Provider** (CMP, namespace ara::crypto::x509) is responsible for [X.509](#page-8-5) certificates parsing, verification, authentic storage and local searching by different attributes. Also CMP is responsible for storage, management and processing of Certificate Revocation Lists ([CRLs](#page-6-3)) and Delta [CRLs](#page-6-3). CMP supports of requests preparation and responses parsing for On-line Certificate Status Protocol ([OCSP](#page-7-9)). [FC Crypto](#page-7-0) supports only single instance of the CMP and it is completely independent from [Crypto Provider](#page-8-4) and [KSP](#page-7-5) implementation details, therefore CMP and [Crypto Provider](#page-8-4)/[KSP](#page-7-5) may be provided by completely independent suppliers.

**Note:** Public [APIs](#page-6-1) of each Provider type is common for consumers code and components suppliers. It is a mandatory part of API. But [Crypto Provider](#page-8-4) and back-end [KSP](#page-7-5) from single supplier may use internal "private" [APIs](#page-6-1) for intercommunication. Also [FC Crypto](#page-7-0) may specify additional "protected" [APIs](#page-6-1) expected from specific provider

50 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

**Note:** CMP works with non-confidential objects only.

<span id="page-50-0"></span>**7.4 Crypto API elements**

implementation.c*[\(RS\\_CRYPTO\\_02305\)](#page-33-0)*

documented and communicated to the user.

*[02305,](#page-33-0) [RS\\_CRYPTO\\_02401\)](#page-39-0)*

*[CRYPTO\\_02002\)](#page-18-1)*

A [Crypto Provider](#page-8-4) is a structural element that organizes [Cryptographic prim](#page-8-10)[itives](#page-8-10). Every [Crypto Provider](#page-8-4) represents exactly either one hardware element, e.g., trusted platform module (TPM) or hardware security module (HSM), or one software element, e.g., cryptographic library. As a general rule, the stack vendor is expected to provide at least one [Crypto Provider](#page-8-4) for each hardware and/or software

<span id="page-50-4"></span>**[SWS\_CRYPT\_00004]**{DRAFT} dEach derived implementation of the interface class [ara::crypto::cryp::CryptoProvider](#page-114-4) shall encapsulate cryptographic transformations and associated resources, such as [ara::crypto::cryp::CryptoObject](#page-114-5) and [Cryptographic primitives](#page-8-10), of a single software or hardware cryptography

Note: a [Crypto Provider](#page-8-4) may expose only a subset of all available transformations or primitives of the underlying software or hardware cryptography implementation (e.g. in case of weak or outdated primitives). However, this implementation detail shall be

<span id="page-50-6"></span>**[SWS\_CRYPT\_00005]**{DRAFT} dThe global factory method [ara::crypto::Load-](#page-315-3)[CryptoProvider](#page-315-3) shall instantiate a [ara::crypto::cryp::CryptoProvider](#page-114-4) identified by the provided ara::core::InstanceSpecifier.c*[\(RS\\_CRYPTO\\_-](#page-39-0)*

<span id="page-50-5"></span>**[SWS\_CRYPT\_00006]**{DRAFT} dEach instance of a [Crypto Provider](#page-8-4) shall implement one coherent representation of either software based cryptographic algorithms, i.e. library, or hardware based cryptographic algorithms, e.g., [HSM](#page-7-8).c*[\(RS\\_CRYPTO\\_-](#page-33-0)*

<span id="page-50-2"></span>**[SWS\_CRYPT\_00007]**{DRAFT} dDerived implementations of the interface class [ara::crypto::cryp::CryptoProvider](#page-114-4) shall isolate all non-session [Key Ma](#page-8-3)[terial](#page-8-3) from the user ([Adaptive Application](#page-8-2)).c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_-](#page-18-1)*

<span id="page-50-7"></span>**[SWS\_CRYPT\_00009]**{DRAFT} dThe [ara::crypto::cryp::CryptoProvider](#page-114-4) shall be identified during runtime via call to [ara::crypto::LoadCryptoProvider](#page-315-3) with ara::core::InstanceSpecifier as an input parameter. Here ara:: core::InstanceSpecifier represents a path to [RPortPrototype](#page-350-0) mapped to

<span id="page-50-3"></span>**[SWS\_CRYPT\_00500]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-143-2)[Provider::CreateRandomGeneratorCtx](#page-143-2) shall return an instance of [ara::](#page-118-4) [crypto::cryp::RandomGeneratorCtx](#page-118-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The instantiated [ara:-](#page-118-4) [:crypto::cryp::RandomGeneratorCtx](#page-118-4) shall only be seeded, if a local-state

51 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

referenced [ara::crypto::cryp::CryptoProvider](#page-114-4).c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

element that is available in a project specific environment.

<span id="page-50-1"></span>**7.4.1 Crypto Provider**

*[02401\)](#page-39-0)*

[ara::crypto::cryp::RandomGeneratorCtx](#page-118-4) shall be created and the optional boolean parameter initialize is not provided or set to TRUE. The interface shall return

[toProvider](#page-114-4) does not support random number generation.

ported but does not refer to random number generation.

trigger the seeding of any global-state RandomGeneratorCtx.

ported but does not refer to key derivation.

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

shall return

supported.

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

supported.

tion of its state.c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

• [kBusyResource](#page-309-3), if seeding is requested but cannot be provided.

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not supported or equals [kAlgIdDefault](#page-333-3) but the [ara::crypto::cryp::Cryp-](#page-114-4)

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

While this enables applications to create a ready-to-go RandomGeneratorCtx, it cannot be guaranteed that seeding of the RandomGeneratorCtx is possible at this point in time, e.g., due to a lack of entropy.As applications shall be prevented from modifying the state of global-state RandomGeneratorCtx, applications shall also not be able to

<span id="page-51-2"></span>**[SWS\_CRYPT\_00506]**{DRAFT} dIf [ara::crypto::cryp::CryptoProvider::-](#page-143-2) [CreateRandomGeneratorCtx](#page-143-2) is called to create a global-state [ara::crypto:-](#page-118-4) [:cryp::RandomGeneratorCtx](#page-118-4), the optional boolean parameter initialize shall be ignored and the requested RandomGeneratorCtx shall be returned without modifica-

<span id="page-51-0"></span>**[SWS\_CRYPT\_00601]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-141-2)[Provider::CreateKeyDerivationFunctionCtx](#page-141-2) shall return an instance of [ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

This context needs an identifier to specify the used cryptographic algorithm. This identifier is encoded with the common name as defined in chapter [7.5.](#page-110-0) This context will also be used in different areas to derive keys, such as Key Agreement or Key Encapsulation.

<span id="page-51-1"></span>**[SWS\_CRYPT\_00901]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-140-2)[Provider::CreateHashFunctionCtx](#page-140-2) shall return an instance of [ara::](#page-116-5) [crypto::cryp::HashFunctionCtx](#page-116-5) implementing the algorithm specified by the

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

52 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

The [ara::crypto::CryptoAlgId](#page-307-3) identifier represents the common name as de-

<span id="page-52-2"></span>**[SWS\_CRYPT\_40960]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-139-2)[Provider::CreateHashDigest](#page-139-2) shall return an instance of [ara::crypto::](#page-119-3) [cryp::Signature](#page-119-3) initialized according to the provided [ara::crypto::Cryp](#page-307-3)[toAlgId](#page-307-3) and hash data (ara::crypto::ReadOnlyMemRegion value). The interface shall

• [kUnknownIdentifier](#page-309-2) , if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4) , if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

• [kInvalidInputSize](#page-309-5) , if the size of hash data provided is not compatible with

<span id="page-52-1"></span>**[SWS\_CRYPT\_01200]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-142-3)[Provider::CreateMessageAuthnCodeCtx](#page-142-3) shall return an instance of [ara::](#page-117-4) [crypto::cryp::MessageAuthnCodeCtx](#page-117-4) implementing the algorithm specified by

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is supported but does not refer to [Message Authentication Code](#page-9-5) generation or

<span id="page-52-0"></span>**[SWS\_CRYPT\_40963]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-146-3)[Provider::CreateSymmetricBlockCipherCtx](#page-146-3) shall return an instance of [ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

53 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ported but does not refer to symmetric [Block Cipher](#page-8-11) en/decryption.

only support ara::crypto::CryptoAlgIds of hash primitives and return

ported but does not refer to hashing.

ported but does not refer to hashing.

the provided [ara::crypto::CryptoAlgId](#page-307-3).

the provided parameter [ara::crypto::CryptoAlgId](#page-307-3).

c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

fined in chapter [7.5.](#page-110-0)

supported.

c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

supported.

verification.

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

supported.

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

shall return

<span id="page-53-0"></span>**[SWS\_CRYPT\_40964]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-145-2)[Provider::CreateStreamCipherCtx](#page-145-2) shall return an instance of [ara::](#page-120-4) [crypto::cryp::StreamCipherCtx](#page-120-4) implementing the algorithm specified by the

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return

ported but does not refer to symmetric [Stream Cipher](#page-9-6) en/decryption

rameter [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return

ported but does not refer to symmetric key-wrapping.

provided parameter [ara::crypto::CryptoAlgId](#page-307-3).

ported but does not refer to signature verification.

ported but does not refer to authenticated encryption/decryption.

<span id="page-53-2"></span>**[SWS\_CRYPT\_01806]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-138-3)[Provider::CreateAuthCipherCtx](#page-138-3) shall return an instance of [ara::crypto:-](#page-113-6) [:cryp::AuthCipherCtx](#page-113-6) implementing the algorithm specified by the provided pa-

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

<span id="page-53-3"></span>**[SWS\_CRYPT\_40965]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-146-4)[Provider::CreateSymmetricKeyWrapperCtx](#page-146-4) shall return an instance of [ara:-](#page-121-4) [:crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface shall

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

<span id="page-53-1"></span>**[SWS\_CRYPT\_02400]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-146-5)[Provider::CreateVerifierPublicCtx](#page-146-5) shall return an instance of [ara::](#page-121-5) [crypto::cryp::VerifierPublicCtx](#page-121-5) implementing the algorithm specified by the

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

54 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

supported.

supported.

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

supported.

c*[\(RS\\_CRYPTO\\_02208\)](#page-31-2)*

supported.

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

return

c*[\(RS\\_CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02201\)](#page-27-0)*

<span id="page-54-1"></span>**[SWS\_CRYPT\_02408]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-145-3)[Provider::CreateSignerPrivateCtx](#page-145-3) shall return an instance of [ara::](#page-120-5) [crypto::cryp::SignerPrivateCtx](#page-120-5) implementing the primitive specified by the

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

<span id="page-54-2"></span>**[SWS\_CRYPT\_02409]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-143-3)[Provider::CreateSigEncodePrivateCtx](#page-143-3) shall return an instance of [ara::](#page-119-4) [crypto::cryp::SigEncodePrivateCtx](#page-119-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

ported but does not refer signature generation with message encoding.

<span id="page-54-3"></span>**[SWS\_CRYPT\_02410]**{DRAFT} dThe interface [ara::crypto::cryp::Cryp](#page-142-4)[toProvider::CreateMsgRecoveryPublicCtx](#page-142-4) shall return an instance of ara::crypto::cryp:: [ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3).

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

ported but does not refer to signature verification with message recovery.

<span id="page-54-0"></span>**[SWS\_CRYPT\_40966]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-139-3)[Provider::CreateEncryptorPublicCtx](#page-139-3) shall return an instance of [ara::](#page-115-4) [crypto::cryp::EncryptorPublicCtx](#page-115-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

55 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ported but does not refer but does not refer to assymetric encryption.

provided algorithm [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return

ported but does not refer to signature generation..

supported.

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

supported.

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

The interface shall return

supported.

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

supported.

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

<span id="page-55-1"></span>**[SWS\_CRYPT\_40967]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-142-5)[Provider::CreateKeyEncapsulatorPublicCtx](#page-142-5) shall return an instance of [ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

<span id="page-55-2"></span>**[SWS\_CRYPT\_40968]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-141-3)[Provider::CreateKeyDecapsulatorPrivateCtx](#page-141-3) shall return an instance of [ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The in-

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

<span id="page-55-0"></span>**[SWS\_CRYPT\_40961]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-144-1)[Provider::CreateSignature](#page-144-1) shall return an instance of [ara::crypto::](#page-119-3) [cryp::Signature](#page-119-3) initialized according to the provided primary [ara::crypto:-](#page-307-3) [:CryptoAlgId](#page-307-3), authentication tag (ara::crypto::ReadOnlyMemRegion value), the provided [ara::crypto::cryp::RestrictedUseObject](#page-118-5) key and optionally a secondary [ara::crypto::CryptoAlgId](#page-307-3) of the hash function used with the primary digital signature algorithm. The interface shall only support primary ara::crypto::CryptoAlgIds of digital signature and [Message Authentication Code](#page-9-5)

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided CryptoAlgIds are supported but do not refer

• [kInvalidInputSize](#page-309-5), if the size of the authentication tag provided is not com-

• [kIncompatibleArguments](#page-309-6), if the primary and secondary [ara::crypto:-](#page-307-3) [:CryptoAlgId](#page-307-3)s are incompatible or if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::RestrictedUseObject](#page-118-5) is incompatible

with either the primary and secondary [ara::crypto::CryptoAlgId](#page-307-3).

56 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

to digital signature or [Message Authentication Code](#page-9-5) primitives.

patible with the provided primary [ara::crypto::CryptoAlgId](#page-307-3).

ported but does not refer to key encapsulation.

ported but does not refer to key decapsulation.

shall return

supported.

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

terface shall return

supported.

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

primitives and return

supported.

<span id="page-56-0"></span>**[SWS\_CRYPT\_40962]**{DRAFT} dThe interfaces [ara::crypto::cryp::-](#page-149-1) [CryptoProvider::GeneratePrivateKey](#page-149-1),[ara::crypto::cryp::Crypto-](#page-150-2)[Provider::GenerateSeed](#page-150-2) and [ara::crypto::cryp::CryptoProvider:-](#page-150-3) [:GenerateSymmetricKey](#page-150-3) shall generate secret key-material according to the provided [ara::crypto::CryptoAlgId](#page-307-3) return an instance of [ara::crypto::](#page-117-7) [cryp::PrivateKey](#page-117-7), [ara::crypto::cryp::SecretSeed](#page-118-6) or [ara::crypto::](#page-121-6) [cryp::SymmetricKey](#page-121-6) respectively. Each function shall initialize the object according to the provided [ara::crypto::AllowedUsageFlags](#page-306-5) and boolean attributes isSession and isExportable, e.g. as [isSession](#page-150-4) or [isExportable](#page-150-5). The interface shall

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

ported but does not refer to primitive that the interfaces shall generate.

<span id="page-56-1"></span>**[SWS\_CRYPT\_40969]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-140-3)[Provider::CreateKeyAgreementPrivateCtx](#page-140-3) shall return an instance of [ara:-](#page-116-7) [:crypto::cryp::KeyAgreementPrivateCtx](#page-116-7) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-307-3). The interface shall

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

<span id="page-56-2"></span>**[SWS\_CRYPT\_40970]**{DRAFT} **Translation of common name to vendor identifier** dThe interface [ara::crypto::cryp::CryptoProvider::ConvertToAlgId](#page-137-2) shall convert the provided primitive name from its string representation according to NamingConvention into a vendor specific [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return [kAlgIdUndefined](#page-333-4), if the provided primitive name is not supported.c

<span id="page-56-3"></span>**[SWS\_CRYPT\_40971]**{DRAFT} **Translation of identifier to name** dThe [ara::](#page-138-4) [crypto::cryp::CryptoProvider::ConvertToAlgName](#page-138-4) shall convert a vendor

The interface [ara::crypto::cryp::CryptoProvider::ConvertToAlgName](#page-138-4) shall convert the provided vendor specific [ara::crypto::CryptoAlgId](#page-307-3) into a primitive name according to NamingConvention. The interface shall return a ara::core::StringView of the converted primitive name or [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not supported.c*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

57 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

specific algorithm identifier to the common name of the cryptographic algorithm.

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

supported.

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

supported.

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

ported but does not refer to key agreement.

return

return

Note: generation of strong key-material is the foundation that underpins all security properties of further cryptographic transformations or protocols. It is the stack vendor's responsibility to ensure strong key-material is generated. The user of the above mentioned generate interfaces provides additional restrictions of how the generated key-material may be used, e.g. restricting usage of a [Symmetric Key](#page-9-7) only to message authentication, forbidding the key-material to be exported or to be persistently

The [ara::crypto::CryptoAlgId](#page-307-3) is the implementation specific identifier that represents the algorithm name, as described in chapter NamingConvention. With this identifier the context is setup matching the requested algorithm. Here, the setup can influence the organization of the cryptographic material, the provided internal buffers for keys, input, or output data and the buffers length. Some cryptographic algorithms need specific initialization parameters. All the specific needs of an algorithm are specified by the corresponding standards, and provide details on how to internally setup the

Generating randomness or pseudo randomness is required for many operations such as creating [Salts](#page-9-8) or [Nonces](#page-9-9). In order to enable applications to perform these opera-

Randomness can be generated by True [Random Number Generators](#page-9-10) (TRNGs) or by Cryptographically Secure Pseudo [Random Number Generators](#page-9-10) (CSPRNGs). CSPRNGs hold an internal state that needs to be securely seeded with sufficient entropy. This entropy is used to generate a deterministic but unpredictable stream of random data. More information on the desired properties of CSPRNGs can be found in [\[8,](#page-10-9) BSIDRNG: Functionality Classes and Evaluation Methodology for Deterministic

<span id="page-57-1"></span>**[SWS\_CRYPT\_00501]**{DRAFT} dIf a [Crypto Provider](#page-8-4) provides one or more random generator implementations, one random generator implementation shall be documented as the default and a corresponding RandomGeneratorCtx shall be returned when [ara::crypto::cryp::CryptoProvider::CreateRandomGener-](#page-143-2)

If a [Crypto Provider](#page-8-4) provides one or more [RNG](#page-7-10) implementations, one [RNG](#page-7-10) implementation shall be documented as the default. If [ara::crypto::cryp::Cryp](#page-143-2)[toProvider::CreateRandomGeneratorCtx](#page-143-2) is called with the [algId](#page-143-4) parameter equal to kAlgIdDefault , it shall return the default [RNG](#page-7-10) implementation context.c

The definition of the default [RNG](#page-7-10) and its implementation is not specified in this docu-

Each [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4) may either rely on state local to the [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4) instance only, or may rely

58 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[Crypto Provider](#page-8-4) and its supported [Cryptographic primitives](#page-8-10).

tions, [CryptoAPI](#page-8-1) provides an interface to generate random data.

<span id="page-57-0"></span>**7.4.1.1 Random Number Generator (RNG)**

[Random Number Generators](#page-9-10)].

*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

ment.

[atorCtx](#page-143-2) is called with [algId](#page-143-4) == kAlgIdDefault.

stored (session keys).

on global state shared among different [ara::crypto::cryp::RandomGenera](#page-118-4)[torCtx](#page-118-4)'s instances. In order to prevent malicious applications from being able to predict random data generated for other processes, it is important to ensure that applications must not modify the global state of any [ara::crypto::cryp::Random-](#page-118-4)

<span id="page-58-0"></span>**[SWS\_CRYPT\_00502]**{DRAFT} dIf a [ara::crypto::cryp::RandomGenera](#page-118-4)[torCtx](#page-118-4) uses global state or local state without support for user-provided seed/entropy, calls to its methods [ara::crypto::cryp::RandomGeneratorCtx::Seed](#page-196-3), [ara::crypto::cryp::RandomGeneratorCtx::SetKey](#page-196-4) and [ara::crypto::](#page-195-3) [cryp::RandomGeneratorCtx::AddEntropy](#page-195-3) shall return false without modifying

<span id="page-58-1"></span>**[SWS\_CRYPT\_00503]**{DRAFT} d[ara::crypto::cryp::RandomGenera](#page-196-3)[torCtx::Seed](#page-196-3), and [ara::crypto::cryp::RandomGeneratorCtx::SetKey](#page-196-4) shall return false without modifying the state, if they are called with a [Symmetric](#page-9-7) [Key](#page-9-7) or a [ara::crypto::cryp::SecretSeed](#page-118-6) without the allowed usage flag

How global-state [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4)s are seeded is stack-vendor and/or project specific and out of scope of this specification. Local-state [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4)'s may be seeded by [FC Crypto](#page-7-0).

<span id="page-58-2"></span>**[SWS\_CRYPT\_00504]**{DRAFT} dIf [ara::crypto::cryp::CryptoProvider::-](#page-143-2) [CreateRandomGeneratorCtx](#page-143-2) is called to create a local-state [ara::crypto::](#page-118-4) [cryp::RandomGeneratorCtx](#page-118-4) with [initialize](#page-143-5) set to true, the internal state of the created [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4) shall be seeded by [FC](#page-7-0)

While this enables applications to create a ready-to-go [ara::crypto::cryp::Ran](#page-118-4)[domGeneratorCtx](#page-118-4), it cannot be guaranteed that seeding of the [ara::crypto::](#page-118-4) [cryp::RandomGeneratorCtx](#page-118-4) is possible at this point in time, e.g., due to a lack of

<span id="page-58-3"></span>**[SWS\_CRYPT\_00505]**{DRAFT} dIf [ara::crypto::cryp::CryptoProvider::-](#page-143-2) [CreateRandomGeneratorCtx](#page-143-2) is called to create a local-state [ara::crypto::](#page-118-4) [cryp::RandomGeneratorCtx](#page-118-4) with [initialize](#page-143-5) set to true but the context currently cannot be seeded, [ara::crypto::cryp::CryptoProvider::CreateRandom-](#page-143-2)

As applications shall be prevented from modifying the state of global-state [ara::](#page-118-4) [crypto::cryp::RandomGeneratorCtx](#page-118-4), applications shall also not be able to trigger the seeding of any global-state [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4).

A [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4) may have insufficient entropy to serve a request for random data, e.g., because it has not been seeded or because it ran out of entropy. In these cases, [ara::crypto::cryp::RandomGeneratorCtx::-](#page-195-4)

59 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[GeneratorCtx](#page-143-2) shall return [kBusyResource](#page-309-3).c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

the global state or local state.c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

kAllowRngInit.c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

[Crypto](#page-7-0) before returning.c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

[GeneratorCtx](#page-118-4).

entropy.

[Generate](#page-195-4) shall return errors.

<span id="page-59-4"></span>**[SWS\_CRYPT\_00507]**{DRAFT} dIf a call to [ara::crypto::cryp::RandomGener](#page-195-4)[atorCtx::Generate](#page-195-4) of a global-state [ara::crypto::cryp::RandomGenera](#page-118-4)[torCtx](#page-118-4) cannot be served with the requested number of random bytes, [kBusyRe-](#page-309-3)

<span id="page-59-5"></span>**[SWS\_CRYPT\_00508]**{DRAFT} dIf a call to [ara::crypto::cryp::RandomGen](#page-195-4)[eratorCtx::Generate](#page-195-4) of a local-state [ara::crypto::cryp::RandomGenera](#page-118-4)[torCtx](#page-118-4) cannot be served with the requested number of random bytes, [kUninitial-](#page-310-1)

These errors represent the possible handling of the error by applications: For a globalstate [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4) the application has to wait, whereas for a local-state [ara::crypto::cryp::RandomGeneratorCtx](#page-118-4) the appli-

<span id="page-59-0"></span>**[SWS\_CRYPT\_40983]**{DRAFT} dThe function [ara::crypto::GenerateRandom-](#page-316-2)[Data](#page-316-2) shall return random data generated from the default random data source of FC Crypto or [kBusyResource](#page-309-3) if the requested number of random bytes cannot be pro-

According to [\[9\]](#page-10-10), [\[10\]](#page-10-11), [\[11\]](#page-10-12), and [\[12\]](#page-10-13) the Key Derivation Function ([KDF](#page-7-11)) shall prevent that an attacker, when a derived key was obtained, will gather information about the master secret value or other derived keys. It is also important to strengthen the derived key to prevent an attacker to guess or to brute force the derived key. Therefore, good keys are derived by adding a [Salt](#page-9-8), which avoids dictionary attacks, and a number of

<span id="page-59-2"></span>**[SWS\_CRYPT\_00603]**{DRAFT} **Symmetric encryption based [KDF](#page-7-11)** dBeside the usage of hashes, the [FC Crypto](#page-7-0) shall allow to parametrize symmetric encryption algorithms as the used key derivation function. This is done by the algorithm identifier as

<span id="page-59-3"></span>**[SWS\_CRYPT\_00608]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-177-2)[DerivationFunctionCtx::AddSalt](#page-177-2) shall add a [Salt](#page-9-8) value stored in the

• [ara::crypto::cryp::KeyDerivationFunctionCtx::AddSalt](#page-177-2) shall return a [kInvalidInputSize](#page-309-5) error, if the size of the provided [Salt](#page-9-8) is not supported by the [ara::crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

The [CryptoAPI](#page-8-1) provides the [ara::crypto::cryp::KeyDerivationFunc](#page-177-2)[tionCtx::AddSalt](#page-177-2) interface in the [KDF](#page-7-11) context. Deriving the key is done by the given target symmetric algorithm identifier, which also defines a length of derived key.

60 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

provided non-secret ReadOnlyMemRegion for subsequent key derivation

[izedContext](#page-310-1) shall be returned.c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

cation has to provide additional entropy.

<span id="page-59-1"></span>**7.4.1.2 Key Derivation Function (KDF)**

iterations, which increase the guessing delay.

vided.c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

well.c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

[source](#page-309-3) shall be returned.

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

<span id="page-60-0"></span>**[SWS\_CRYPT\_00609]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-177-3)[DerivationFunctionCtx::AddSecretSalt](#page-177-3) shall add a secret [Salt](#page-9-8) value stored in the provided [ara::crypto::cryp::SecretSeed](#page-118-6) for subsequent key derivation

• [ara::crypto::cryp::KeyDerivationFunctionCtx::AddSecretSalt](#page-177-3) shall return a [kInvalidInputSize](#page-309-5) error, if the size of the provided secret [Salt](#page-9-8) is not supported by the [ara::crypto::CryptoAlgId](#page-307-3) used to instantiate this

<span id="page-60-1"></span>**[SWS\_CRYPT\_00610]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-178-3)[DerivationFunctionCtx::ConfigIterations](#page-178-3) shall configure the number of iterations for subsequent key derivation. If the provided number of iterations is smaller or larger than the implementation of this interface supports, the interface shall return the actual number of iterations applied otherwise the interface shall return the provided

The stack vendor may restrict the maximum number of iterations to avoid overloading the system. The stack vendor may enforce a minimum number of itertions needed to

<span id="page-60-2"></span>**[SWS\_CRYPT\_00611]**{DRAFT} dThe interfaces [ara::crypto::cryp::Key-](#page-178-4)[DerivationFunctionCtx::DeriveKey](#page-178-4) and [ara::crypto::cryp::Key-](#page-178-5)[DerivationFunctionCtx::DeriveSeed](#page-178-5) shall apply the configured key derivation algorithm for the provided context configuration. The interface shall return the derived [Key Material](#page-8-3) as a [ara::crypto::cryp::SymmetricKey](#page-121-6) or [ara::crypto::](#page-118-6) [cryp::SecretSeed](#page-118-6) respectively. The returned objects shall be configured according to the provided flags [isSession](#page-178-6) or [isExportable](#page-178-7) and [isSession](#page-178-8) or [isEx](#page-179-3)[portable](#page-179-3). If the flags are not provided the object instance shall be session and not exportable. The interface shall return [kUninitializedContext](#page-310-1), if the configured key derivation algorithm requires more context configuration than provided.c

<span id="page-60-3"></span>**[SWS\_CRYPT\_00622]**{DRAFT} **Signalization of error** dBy conventions, if any algo-

<span id="page-60-4"></span>**[SWS\_CRYPT\_40944]**{DRAFT} dThe interfaces [ara::crypto::cryp::Key-](#page-182-3)[DerivationFunctionCtx::SetSourceKeyMaterial](#page-182-3) and [ara::crypto::](#page-182-3) [cryp::KeyDerivationFunctionCtx::SetSourceKeyMaterial](#page-182-3) shall deploy the provided data ([ara::crypto::cryp::RestrictedUseObject](#page-118-5) or ara:: crypto::cryp::ReadOnlyMemRegion) as source input for key derivation. The

• [kUsageViolation](#page-310-2) error, if the allowed usage flag[kAllowKdfMaterial](#page-338-4) of the

provided [ara::crypto::cryp::RestrictedUseObject](#page-118-5) is not set.

61 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

• If the input or output lengths exceed some (very large) implementation defined

rithm fails the [FC Crypto](#page-7-0) shall provide a distinct error. The context will fail:

context.

derive a secure key.

*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

bound.

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

interface shall return

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

number of iterations.c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

• [kIncompatibleObject](#page-310-3) error, if the provided [ara::crypto::cryp::Re](#page-118-5)[strictedUseObject](#page-118-5) belongs to a different [ara::crypto::cryp::Crypto-](#page-114-4)

• [kBruteForceRisk](#page-310-4) error, if the provided source material is below a implemen-

<span id="page-61-1"></span>**[SWS\_CRYPT\_40945]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-181-2)[DerivationFunctionCtx::Init](#page-181-2) shall configure the key derivation by setting the provided [targetKeyId](#page-181-3), the optionally provided [ara::crypto::CryptoAlgId](#page-307-3),

• [kUsageViolation](#page-310-2) error, if a [ara::crypto::cryp::RestrictedUseOb](#page-118-5)[ject](#page-118-5) has been provided as source [Key Material](#page-8-3) and its allowed usage flags

• [kIncompatibleArguments](#page-309-6) error, if the provided [targetAlgId](#page-181-4) is incompatible with the size of the [Key Material](#page-8-3) derived by the configured key derivation

are more restrictive than the allowed usage flags provided by this interface.

<span id="page-61-2"></span>**[SWS\_CRYPT\_40946]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-180-2)[DerivationFunctionCtx::GetTargetAllowedUsage](#page-180-2) shall return the allowed

• If the context has not yet been configured by a call to [ara::crypto::cryp:-](#page-181-2) [:KeyDerivationFunctionCtx::Init](#page-181-2) and a [ara::crypto::cryp::Re](#page-118-5)[strictedUseObject](#page-118-5) has been provided as source [Key Material](#page-8-3), the al-

• If the context has not yet been configured by a call to [ara::crypto::cryp:-](#page-181-2) [:KeyDerivationFunctionCtx::Init](#page-181-2) and no [ara::crypto::cryp::Re](#page-118-5)[strictedUseObject](#page-118-5) has been provided as source [Key Material](#page-8-3), [kAl-](#page-336-4)

• If the context has been configured by a call to [ara::crypto::cryp::Key-](#page-181-2)[DerivationFunctionCtx::Init](#page-181-2), the provided [ara::crypto::Allowe](#page-306-5)[dUsageFlags](#page-306-5) shall be returned or [kAllowKdfMaterialAnyUsage](#page-336-4) in case

A hash-function is a one-way function and maps an arbitrary string of bits to a fixedlength string of bits. Due to its nature the bit string result is practical infeasible to [i](#page-7-0)nvert. Hash-functions are basic elements of cryptography functions. Therefore, the

62 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

lowed usage flags of the source key-material shall be returned.

[ara::crypto::AllowedUsageFlags](#page-306-5) have not been provided.

[lowKdfMaterialAnyUsage](#page-336-4) shall be returned.

usage flags and context label of the derived key. The interface shall return:

[Provider](#page-114-4) instance.

tation defined size

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

algorithm.

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

<span id="page-61-0"></span>**7.4.1.3 Hashing**

usage flags of the derived key.

[FC Crypto](#page-7-0) allows application and [Functional Clusters](#page-8-0) to use common hashfunctions and expose access via the [CryptoAPI](#page-8-1) to the user. The [FC Crypto](#page-7-0) ensures that the typical properties of modern hash-functions are met and not altered by third

• Determinism: the same input to the hash-function generates always the same

• Correlation freedom: a small change to the input changes the output significant

<span id="page-62-0"></span>**[SWS\_CRYPT\_00902]**{DRAFT} dThe [ara::crypto::cryp::HashFunctionCtx](#page-116-5)

<span id="page-62-1"></span>**[SWS\_CRYPT\_00903]**{DRAFT} dThe [ara::crypto::cryp::HashFunctionCtx](#page-116-5) shall store the calculated hash value until this [ara::crypto::cryp::HashFunc](#page-116-5)[tionCtx](#page-116-5) object is destroyed or the function [ara::crypto::cryp::HashFunc-](#page-169-2)

<span id="page-62-2"></span>**[SWS\_CRYPT\_00908]**{DRAFT} **Start** dThe functions [ara::crypto::cryp::Hash-](#page-169-2)[FunctionCtx::Start](#page-169-2), [ara::crypto::cryp::HashFunctionCtx::Start](#page-170-2), [ara::crypto::cryp::HashFunctionCtx::Start](#page-169-3) shall clear the current hash

• [ara::crypto::cryp::HashFunctionCtx::Start](#page-169-2), [ara::crypto::-](#page-169-3)

• [kInvalidInputSize](#page-309-5) error, if the size of the provided [IV](#page-7-12) is not supported by

• [ara::crypto::cryp::HashFunctionCtx::Start](#page-169-2), [ara::crypto::](#page-169-3) [cryp::HashFunctionCtx::Start](#page-169-3) shall return a [kUnsupported](#page-310-5) error, if the configured context [ara::crypto::CryptoAlgId](#page-307-3) does not support an [IV](#page-7-12).

• [ara::crypto::cryp::HashFunctionCtx::Start](#page-170-2) shall return a

Note, Start method can be called after Update method. In this case the [ara::](#page-116-5) [crypto::cryp::HashFunctionCtx](#page-116-5) will not return an error, instead Start method

63 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[kMissingArgument](#page-310-6) error, if the configured context [ara::crypto::-](#page-307-3)

parties. The typical properties of modern hash-functions are:

• No revert: the result is infeasible to revert to the input.

• Collision freedom: two different inputs generate different output.

• Speed: results are quick to compute.

without providing a correlation of all parts.

[tionCtx::Start](#page-169-2) is called again.c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

[cryp::HashFunctionCtx::Start](#page-169-3) shall return a

the configured context [ara::crypto::CryptoAlgId](#page-307-3).

[CryptoAlgId](#page-307-3) expected an [IV](#page-7-12) but none was provided.

value and initialize the context with the provided [IV](#page-7-12).

result.

shall implement hashing.

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

will start a new hash value calculation.

Some [Cryptographic primitives](#page-8-10) require an Initialization Vector to guarantee randomness or freshness during the data processing. When an application or [Func](#page-8-0)[tional Cluster](#page-8-0) specifies a cryptographic primitive, which requires an [IV](#page-7-12), the caller

Hash-function calculation can be resource intensive when the input data has an arbitrary length, which may exceed some (very large) implementation defined bound. A solution is to generate hashes incrementally by presenting parts of the input data,

• Commonly in practice the entire hash object is not in one contiguous segment available. Instead, often parts are used independently as given by the [HMAC](#page-7-7) function for example. Here, the inner hash is some preprocessed keying material, followed by the message being [MAC](#page-7-6)'ed. Therefore, a temporary buffer consisting of the [HMAC](#page-7-7) inner key ("ipad") and the message can be created. However, this is

• The incrementally creation allows to run the hash implementation in memory complexity O(1). The needed memory space for calculation is independent of input size. This is very easy to do with current hash function, such as [SHA-2](#page-7-13) and [SHA-3](#page-7-14), where, with a small amount of side memory, the hashing processes the

When an application or [Functional Cluster](#page-8-0) uses the hash-function of [FC](#page-7-0) [Crypto](#page-7-0), it expects that the Crypto Provider supports this elementary characteris-

<span id="page-63-0"></span>**[SWS\_CRYPT\_00905]**{DRAFT} **Update** dThe functions [ara::crypto::cryp::-](#page-170-3) [HashFunctionCtx::Update](#page-170-3), [ara::crypto::cryp::HashFunctionCtx::Up](#page-171-3)[date](#page-171-3), [ara::crypto::cryp::HashFunctionCtx::Update](#page-171-4) shall implement the

<span id="page-63-2"></span>**[SWS\_CRYPT\_00909]**{DRAFT} **Update** dThe user application shall be able to call Update multiple times, each time providing a new chunk of data. Update shall update the hash value calculation with each new chunk. Update shall return a CryptoError-Domain::kProcessingNotStarted error, if Start has not been called before.c

With the support of the incrementally creation characteristics the [FC Crypto](#page-7-0) lost the possibility to know when the input data ends. Therefore, the application or [Func](#page-8-0)[tional Cluster](#page-8-0) needs the possibility to inform the [Crypto Provider](#page-8-4) that all parts of the input was provided and no further input must be processed. The [CryptoAPI](#page-8-1)

<span id="page-63-1"></span>**[SWS\_CRYPT\_00906]**{DRAFT} **Finish** dThe function [ara::crypto::cryp::-](#page-167-3) [HashFunctionCtx::Finish](#page-167-3) shall finalize the hash value calculation and return the

64 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

tic and the [CryptoAPI](#page-8-1) exposes the corresponding interface.

configured hash algorithm calculation.c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

supports this signaling with a corresponding interface.

hash value, i.e. no more data may be provided by Update.

which is hashed. This elementary characteristic is based on two reasons:

must provide the [IV](#page-7-12).

an overhead.

*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

message in pieces.

• [ara::crypto::cryp::HashFunctionCtx::Finish](#page-167-3) shall return a CryptoErrorDomain::kProcessingNotStarted error, if Start has not been

• [ara::crypto::cryp::HashFunctionCtx::Finish](#page-167-3) shall return a CryptoErrorDomain::kInvalidUsageOrder error, if Update has not been

<span id="page-64-3"></span>**[SWS\_CRYPT\_00910]**{DRAFT} dIf Finish is called multiple times for the same hash value calculation, then only the first call shall apply the finalizations step; i.e. all other

If the signature object is produced by a plain hash-function, then the dependent [COUID](#page-6-4) of the signature should be set to [COUID](#page-6-4) of context. However, the hash algorithm ID field of the signature shall be set according to the used algorithm ID. If the signature object is produced by a keyed [MAC](#page-7-6)/[HMAC](#page-7-7)/[AE](#page-6-5)/[AEAD](#page-6-6) algorithm, then the dependence [COUID](#page-6-4) of the signature should be set to [COUID](#page-6-4) of used [Symmetric Key](#page-9-7). Instead, the

<span id="page-64-2"></span>**[SWS\_CRYPT\_00907]**{DRAFT} **Retrieving the hash value** dThe functions [ara:-](#page-168-3) [:crypto::cryp::HashFunctionCtx::GetDigest](#page-168-3), [ara::crypto::cryp::-](#page-168-4) [HashFunctionCtx::GetDigest](#page-168-4) shall return the finalized hash value or part of the hash value, if the application requested an offset. The offset specifies the first byte that

<span id="page-64-0"></span>**[SWS\_CRYPT\_00919]**{DRAFT} **Signalization of missing finalization error** dThe functions [ara::crypto::cryp::HashFunctionCtx::GetDigest](#page-168-3), [ara::](#page-168-4) [crypto::cryp::HashFunctionCtx::GetDigest](#page-168-4) shall return a [kProcessing-](#page-310-7)[NotFinished](#page-310-7) error, if [ara::crypto::cryp::HashFunctionCtx::Finish](#page-167-3) has

According to the ISO-9797 [\[13\]](#page-10-14) [Message Authentication Code](#page-9-5) ([MAC](#page-7-6)) algorithms are data integrity mechanisms that compute a short string (the Message Authentication Code or MAC) as a complex function of every bit of the data and of a secret key. Their main security property is unforgeability: someone who does not know the secret key

[MAC](#page-7-6) algorithms can be used to provide data integrity, as defined in defined in [\[14\]](#page-11-0) and in [\[15\]](#page-11-1). Their purpose is the detection of any unauthorized modification of the data such as deletion, insertion, or transportation of items within data. This includes both malicious and accidental modifications. [MAC](#page-7-6) algorithms can also provide data origin authentication. This means that they can provide assurance that a message has been

65 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

not been called for the current hash value calculation.c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

hash algorithm ID field of the signature shall be set to an unknown algorithm ID.

shall be included in the returned buffer.c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

should not be able to predict the MAC on any new data string.

originated by an entity in possession of a specific secret key.

<span id="page-64-1"></span>**7.4.1.4 Message Authentication Code (MAC)**

subsequent calls shall only return the hash value.c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

successfully called before.

c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

called successfully after the last call to Start.

In order to support these mechanism, the [FC Crypto](#page-7-0) must provide three basic build-

The FC Crypto shall support [Message Authentication Code](#page-9-5) generation as de-

This identifier is encoded with the common name as defined in chapter [7.5.](#page-110-0) [MAC](#page-7-6) algorithms can be constructed from other [Cryptographic primitives](#page-8-10), like cryptographic hash functions (as in the case of HMAC), which are specified in chapter [7.4.1.3,](#page-61-0) or from [Block Cipher](#page-8-11) algorithms, as defined in chapter [7.4.1.5.1.](#page-68-3) Both variants are supported by the [FC Crypto](#page-7-0). However, the [Crypto Provider](#page-8-4) can either directly access the cryptographic algorithm or use the exposed interfaces provided by the

The context handles two different use cases, when an application or [Functional](#page-8-0)

• The context was fresh initialized. No former data was stored in the context, so the [Crypto Provider](#page-8-4) can start the calculation on the new data stream (depending

• The context was used previously. Thus, previous stored content will be deleted, the context is rest to a fresh initialization state, and the calculation is started on

Some [Cryptographic primitives](#page-8-10) require an Initialization Vector to guarantee randomness or freshness during the data processing. When an application or [Func](#page-8-0)[tional Cluster](#page-8-0) specifies a cryptographic primitive, which requires an [IV](#page-7-12), as [MAC](#page-7-6) algorithms, the caller must provide the [IV](#page-7-12). Otherwise the [Crypto Provider](#page-8-4) will throw

<span id="page-65-1"></span>**[SWS\_CRYPT\_01202]**{DRAFT} dAt initialization phase the context allows to specify an optional Initialization Vector ([IV](#page-7-12)) or [Nonce](#page-9-9) value. If [IV](#page-7-12) size is greater than maximally by the algorithm supported length, then an [FC Crypto](#page-7-0) uses the leading bytes only.c

<span id="page-65-0"></span>**[SWS\_CRYPT\_01201]**{DRAFT} dThe function [ara::crypto::cryp::MessageAu](#page-188-2)[thnCodeCtx::Start](#page-188-2) shall initialize the context for a new data stream processing or

• [kUninitializedContext](#page-310-1) error, if the context was not initialized by deploying

• [kInvalidInputSize](#page-309-5) error, if the size of provided IV is not supported (i.e. if it is

66 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

generation (depending on the the primitive). The function shall return:

[Cluster](#page-8-0) start processing or generation of the hash-value:

ing blocks:

[CryptoAPI](#page-8-1).

an error.

*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

a key.

• A key generation algorithm

• An signing algorithm

• A verifying algorithm

from the primitive).

the new given data stream.

not enough for the initialization).

scribed in [\[14\]](#page-11-0) and in [\[15\]](#page-11-1).

• [kUnsupported](#page-310-5) error, if if the base algorithm (or its current implementation) principally does not support the IV variation, but provided IV value is not empty.

<span id="page-66-0"></span>**[SWS\_CRYPT\_01203]**{DRAFT} **Start** dThe function [ara::crypto::cryp::Mes](#page-188-3)[sageAuthnCodeCtx::Start](#page-188-3) shall initialize the context for a new data stream processing or generation (depending on the primitive) with a secret seed. If the size of the secret seed size is greater than maximum supported by the algorithm then an implementation may use the leading bytes only from the sequence. The function shall

• [kUninitializedContext](#page-310-1) error, if the context was not initialized by deploying

• [kInvalidInputSize](#page-309-5) error, if the size of provided secret seed is not supported

• [kUnsupported](#page-310-5) if the base algorithm (or its current implementation) principally

• [kUsageViolation](#page-310-2) error, if this transformation type is prohibited by the "allowed

<span id="page-66-1"></span>**[SWS\_CRYPT\_01204]**{DRAFT} **Update** dThe functions [ara::crypto::cryp:-](#page-189-2) [:MessageAuthnCodeCtx::Update](#page-189-2), [ara::crypto::cryp::MessageAuthn-](#page-189-3)[CodeCtx::Update](#page-189-3), [ara::crypto::cryp::MessageAuthnCodeCtx::Update](#page-190-3) shall update the digest calculation context by a new part of the message. The functions

• [kProcessingNotStarted](#page-310-8) error, if the digest calculation was not initiated by a call of the [ara::crypto::cryp::MessageAuthnCodeCtx::Start](#page-188-3) method.

<span id="page-66-2"></span>**[SWS\_CRYPT\_01207]**{DRAFT} **Finish** dThe function [ara::crypto::cryp::Mes](#page-185-2)[sageAuthnCodeCtx::Finish](#page-185-2) shall finalize the hash value calculation, return the hash value and optionally produce the "signature" object. After the call of this function no more data can be provided by calling[ara::crypto::cryp::MessageAuthn-](#page-189-3)

• [kProcessingNotStarted](#page-310-8) error, if [ara::crypto::cryp::MessageAuthn-](#page-188-3)

• [kUsageViolation](#page-310-2) error, if [ara::crypto::cryp::MessageAuthn-](#page-189-2)[CodeCtx::Update](#page-189-2), [ara::crypto::cryp::MessageAuthnCodeCtx:-](#page-189-3) [:Update](#page-189-3), [ara::crypto::cryp::MessageAuthnCodeCtx::Update](#page-190-3) has not been called successfully after the last call to [ara::crypto::cryp::Mes-](#page-188-3)

67 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[CodeCtx::Start](#page-188-3) has not been successfully called before.

(i.e. if it is not enough for the initialization).

does not support the secret seed variation.

[CodeCtx::Update](#page-189-3). The function shall return:

[sageAuthnCodeCtx::Start](#page-188-3).

usage" restrictions of the provided Secret Seed object.

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

return:

a key.

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

shall return:

<span id="page-67-0"></span>**[SWS\_CRYPT\_01208]**{DRAFT} dIf the signature object is produced by a plain hashfunction then the dependence [COUID](#page-6-4) of the "signature" should be set to [COUID](#page-6-4) of the used context. But the hash algorithm ID field of the signature should be set according

<span id="page-67-1"></span>**[SWS\_CRYPT\_01209]**{DRAFT} dIf the signature object is produced by a keyed [MAC](#page-7-6)[/](#page-7-7) [HMAC](#page-7-7)/[AE](#page-6-5)/[AEAD](#page-6-6) algorithm, then the dependent [COUID](#page-6-4) of the signature should be set to [COUID](#page-6-4) of the used [Symmetric Key](#page-9-7). However, the hash algorithm ID field of the

<span id="page-67-2"></span>**[SWS\_CRYPT\_01210]**{DRAFT} **GetDigest** dThe functions [ara::crypto::cryp:-](#page-186-3) [:MessageAuthnCodeCtx::GetDigest](#page-186-3), [ara::crypto::cryp::MessageAuth](#page-186-4)[nCodeCtx::GetDigest](#page-186-4) shall provide the hashed output. The [CryptoAPI](#page-8-1) allows also to specific an offset. This offset informs the Crypto Provider where the position of first byte of digest is that should be placed to the output buffer. The functions

• [kProcessingNotFinished](#page-310-7) error, if the digest calculation was not finished by

• [kUsageViolation](#page-310-2) error, if the buffered digest belongs to a MAC/H-MAC/AE/AEAD context initialized by a key without [kAllowSignature](#page-339-4) permis-

The [Key Storage Provider](#page-9-0) generates and manages the key as described in chapter [7.4.2.2.](#page-98-0) The key can either be generated or configured in the context of the application or [Functional Cluster](#page-8-0). When the [FC Crypto](#page-7-0) provides the context no key is given. The application or [Functional Cluster](#page-8-0) will provide the key. The key itself contains also the encoding as an attribute and will not provided by the application or

<span id="page-67-3"></span>**[SWS\_CRYPT\_01211]**{DRAFT} **SetKey** dThe function [ara::crypto::cryp::Mes](#page-187-2)[sageAuthnCodeCtx::SetKey](#page-187-2) shall set (deploy) a key to [ara::crypto::cryp:-](#page-117-4)

• [kIncompatibleObject](#page-310-3) error, if the provided key object is incompatible with

• [kUsageViolation](#page-310-2) error, if the transformation type associated with this context (taking into account the direction specified by transform) is prohibited by the "al-

<span id="page-67-4"></span>**[SWS\_CRYPT\_01213]**{DRAFT} **Verify** dThe [CryptoAPI](#page-8-1) shall [ara::crypto::](#page-185-3) [cryp::MessageAuthnCodeCtx::Check](#page-185-3) if previous calculated and internally stored [MAC](#page-7-6) is valid to an expected "signature" object. Validation is successful, if value and

68 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

shall return:

sion.

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

to the used algorithm ID.c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

a call of the Finish() method.

signature should be set to unknown.c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

[Functional Cluster](#page-8-0) in the call of the [CryptoAPI](#page-8-1) method.

[:MessageAuthnCodeCtx](#page-117-4). The function shall return:

lowed usage"restrictions of provided key object.

this [Symmetric Key](#page-9-7) context.

meta-information of the provided "signature" object is identical to calculated digest and

Symmetric encryption uses a shared secret (e.g., share key) to encrypt and / or decrypt an information. Without knowing the key, the information cannot be understood by

1. [Block Cipher](#page-8-11): Data with a fixed length is transformed (en/decrypted). The system can only process complete blocks of data held in its internal memory.

2. [Stream Cipher](#page-9-6): Information is encrypted as it streams instead of being re-

The encryption method, [Block Cipher](#page-8-11), applies an algorithm with a [Symmetric Key](#page-9-7) to encrypt an input data. [Block Ciphers](#page-8-11) are commonly used to protect data at rest,

<span id="page-68-2"></span>**[SWS\_CRYPT\_01502]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-219-3)[ricBlockCipherCtx::SetKey](#page-219-3) shall configure this context for encryption or decryption according to the provided [ara::crypto::CryptoTransform](#page-311-3) and ensure that the provided [ara::crypto::cryp::SymmetricKey](#page-121-6) is used for the following en/de-

• SetKey shall return a CryptoErrorDomain::kIncompatibleObject error, if the provided [Symmetric Key](#page-9-7) belongs to a different ara::crypto::cryp:-

• SetKey shall return a CryptoErrorDomain::kUsageViolation error, if the provided transformation direction (CryptoTransform::kEncrypt or CryptoTransform::kDecrypt) does not match the ara::crypto::AllowedUsageFlags (kAllowDataEncryption or kAllowDataDecryption, re-

<span id="page-68-1"></span>**[SWS\_CRYPT\_01501]**{DRAFT} dOnly the key and transformation direction specified by the last valid call of [ara::crypto::cryp::SymmetricBlockCipherCtx::-](#page-219-3) [SetKey](#page-219-3) shall be used for the subsequent encryption or decryption operation.c*[\(RS\\_-](#page-23-0)*

69 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

anyone. Symmetric cryptography can be categorized by two algorithm classes:

current configuration of the context.c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

<span id="page-68-0"></span>**7.4.1.5 Symmetric encryption**

tained in the system's memory.

:CryptoProvider instance.

*[CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02201\)](#page-27-0)*

spectively) of the provided [Symmetric Key](#page-9-7).

<span id="page-68-3"></span>**7.4.1.5.1 Block cipher**

such as on file systems.

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

cryption.

<span id="page-69-1"></span>**[SWS\_CRYPT\_01508]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-217-2)[ricBlockCipherCtx::GetTransformation](#page-217-2) shall return the [ara::crypto::-](#page-311-3) [CryptoTransform](#page-311-3) that was provided in the last valid call to [ara::crypto::cryp:-](#page-219-3)

• GetTransformation shall return a CryptoErrorDomain::kUninitializedContext error, if [ara::crypto::cryp::SymmetricBlockCi-](#page-219-3)

<span id="page-69-0"></span>**[SWS\_CRYPT\_01506]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-216-2)[ricBlockCipherCtx::GetCryptoService](#page-216-2) shall return a unique pointer to the [ara::crypto::cryp::CryptoService](#page-114-6) associated with this context.c*[\(RS\\_-](#page-23-0)*

<span id="page-69-2"></span>**[SWS\_CRYPT\_01503]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-218-2)[ricBlockCipherCtx::ProcessBlock](#page-218-2) shall apply the configured transformation (encryption or decryption) to the provided ara::crypto::ReadOnlyMemRegion and return the result. Note: ProcessBlock shall not apply padding, but instead the

• ProcessBlock shall return a CryptoErrorDomain::kUninitialized-Context error, if [ara::crypto::cryp::SymmetricBlockCipherCtx::-](#page-219-3)

• ProcessBlock shall return a CryptoErrorDomain::kInvalidInputSize

<span id="page-69-3"></span>**[SWS\_CRYPT\_01504]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-218-3)[ricBlockCipherCtx::ProcessBlocks](#page-218-3) shall apply the configured transformation (encryption or decryption) to the provided [ara::crypto::ReadOnlyMemRegion](#page-308-3) and return the result. Note: ProcessBlocks shall not apply padding, but instead

• ProcessBlock shall return a CryptoErrorDomain::kUninitialized-Context error, if [ara::crypto::cryp::SymmetricBlockCipherCtx::-](#page-219-3)

• ProcessBlock shall return a CryptoErrorDomain::kInvalidInputSize

70 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

error, if the size of the input buffer is not a multiple of the block-size.

error, if the size of the input buffer is not equal to the block-size.

the size of the input buffer must be a multiple of the block-size.

[:SymmetricBlockCipherCtx::SetKey](#page-219-3).

[pherCtx::SetKey](#page-219-3) was never called.

size of the input buffer must be equal to the block-size.

c*[\(RS\\_CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02201\)](#page-27-0)*

*[CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02201\)](#page-27-0)*

[SetKey](#page-219-3) was never called.

[SetKey](#page-219-3) was never called.

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

**7.4.1.5.2 Stream Cipher**

*[CRYPTO\\_02201\)](#page-27-0)*

size (and continue processing).

:CryptoProvider instance.

provided [Symmetric Key](#page-9-7).

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

[pherCtx::SetKey](#page-215-2).

such as encrypting data on the network.

rently held in the context cache.c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

A [Stream Cipher](#page-9-6) is used for [Symmetric Key](#page-9-7) cryptography, or when the same key is used to encrypt and decrypt data. [Stream Ciphers](#page-9-6) encrypt pseudo-random sequences with bits of plain-text in order to generate cipher-text, usually with XOR. [Stream Ciphers](#page-9-6) are good for fast implementations with low resource consumption. These two features help the defender implement resistance strategies in devices that may not have the resources for a [Block Cipher](#page-8-11) implementation. [Stream Ciphers](#page-9-6) can be broadly classified into those that work better in hardware and those that work better in software. [Stream Ciphers](#page-9-6) are commonly used to protect data in motion,

<span id="page-70-0"></span>**[SWS\_CRYPT\_01651]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-210-2)[pherCtx::GetBlockService](#page-210-2) shall return a unique pointer to the [ara::crypto:-](#page-113-7) [:cryp::BlockService](#page-113-7) associated with this context.c*[\(RS\\_CRYPTO\\_02107,](#page-23-0) [RS\\_-](#page-27-0)*

<span id="page-70-1"></span>**[SWS\_CRYPT\_01658]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-208-2)[pherCtx::CountBytesInCache](#page-208-2) shall return the number of input data bytes cur-

Note, that the above requirement applies only to block-wise modes when the user supplied input data that is not a multiple of the block-size. In this case the last data chunk, which cannot be processed because it is less than the block-size, must be cached until the next data processing call adds sufficient data to complete the block-

<span id="page-70-2"></span>**[SWS\_CRYPT\_01659]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-215-2)[pherCtx::SetKey](#page-215-2) shall configure this context for encryption or decryption according to the provided [ara::crypto::CryptoTransform](#page-311-3) and ensure that the provided [ara::crypto::cryp::SymmetricKey](#page-121-6) is used for the following en/decryption.

• SetKey shall return a CryptoErrorDomain::kIncompatibleObject error, if the provided [Symmetric Key](#page-9-7) belongs to a different ara::crypto::cryp:-

• SetKey shall return a CryptoErrorDomain::kUsageViolation error, if the provided transformation direction (CryptoTransform::kEncrypt or CryptoTransform::kDecrypt) does not match the ara::crypto::AllowedUsageFlags (kAllowDataEncryption or kAllowDataDecryption) of the

<span id="page-70-3"></span>**[SWS\_CRYPT\_01660]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-211-3)[pherCtx::GetTransformation](#page-211-3) shall return the [ara::crypto::CryptoTrans](#page-311-3)[form](#page-311-3) that was provided in the last valid call to [ara::crypto::cryp::StreamCi-](#page-215-2)

71 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

• GetTransformation shall return a CryptoErrorDomain::kUninitializedContext error, if [ara::crypto::cryp::StreamCipherCtx::SetKey](#page-215-2)

<span id="page-71-2"></span>**[SWS\_CRYPT\_01661]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-211-4)[pherCtx::IsBytewiseMode](#page-211-4) shall return TRUE, if the algorithm specified during context creation supports updating data byte-wise. It shall return FALSE, if the algorithm can process only data in multiples of the block-size.c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

Some operation modes of specific [Stream Ciphers](#page-9-6) are seekable, e.g., [\[16,](#page-11-2) CTR], [\[17,](#page-11-3) Salsa20], or [\[18,](#page-11-4) Trivium], and others are not. Seekable means that the user can efficiently seek to any position in the data stream in constant time. If the user needs such functionality and it is unclear if the chosen algorithm provides this kind of

<span id="page-71-3"></span>**[SWS\_CRYPT\_01662]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-211-5)[pherCtx::IsSeekableMode](#page-211-5) shall return TRUE, if the algorithm specified during

<span id="page-71-0"></span>**[SWS\_CRYPT\_01653]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-214-2)[pherCtx::Seek](#page-214-2) shall increment/decrement the position of the next byte to process according to the provided offset. If the second and optional boolean parameter

• Seek shall return a CryptoErrorDomain::kUnsupported error, if this con-

• Seek shall return a CryptoErrorDomain::kProcessingNotStarted error, if processing was not started by successfully calling Start or has already been

• Seek shall return a CryptoErrorDomain::kBelowBoundary error, if the ab-

• Seek shall return a CryptoErrorDomain::kInvalidArgument error, if the interface [ara::crypto::cryp::StreamCipherCtx::IsBytewiseMode](#page-211-4) re-

<span id="page-71-1"></span>**[SWS\_CRYPT\_01654]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-215-3)[pherCtx::Start](#page-215-3) shall initialize the context either with an optional [ara::crypto::-](#page-308-3) [ReadOnlyMemRegion](#page-308-3) or a mandatory [ara::crypto::cryp::SecretSeed](#page-118-6). If the size of initialization data is larger than required by the context, only the leading bytes

• Start shall return a CryptoErrorDomain::kUninitializedContext er-

72 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

turns FALSE and the offset is not aligned on the block boundary.

functionality, the support of such a mode can be queried.

text does not support seeking.

solute seek position is negative.

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

shall be used.

context creation supports seek operations.c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

equals TRUE, offset shall be counted from the start of the stream.

terminated by successfully calling FinishBytes.

ror, if SetKey was never called on this context.

was never called.

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

• Start shall return a CryptoErrorDomain::kInvalidInputSize error, if

• Start shall return a CryptoErrorDomain::kUnsupported error, if the algorithm selected during context creation does not support initialization but initializa-

• Start shall return a CryptoErrorDomain::kUsageViolation error, if the transformation direction provided by a call to [ara::crypto::cryp::Stream-](#page-215-2)[CipherCtx::SetKey](#page-215-2) (CryptoTransform::kEncrypt or CryptoTransform::kDecrypt) does not match the ara::crypto::AllowedUsageFlags (kAllowDataEncryption or kAllowDataDecryption) of the provided

Start can be called even if processing has already been started by calling for example ProcessBlocks. In this case Start will cancel the previous transformation and discard the intermediate result, and re-initialize the context for the new transformation.

Note: [ara::crypto::cryp::StreamCipherCtx::Start](#page-215-3) must be called even if the selected algorithm does not support initialization. In this case an empty [ara::-](#page-308-3)

<span id="page-72-0"></span>**[SWS\_CRYPT\_01655]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-212-2)[pherCtx::ProcessBlocks](#page-212-2) shall apply the configured transformation (encryption or decryption) to the provided data. If the data has been provided as a [ara::crypto:-](#page-308-3) [:ReadOnlyMemRegion](#page-308-3), ProcessBlock shall return the processed data. If the data was provided as a [ara::crypto::ReadWriteMemRegion](#page-309-7), the input data shall be overwritten with the processed data. Note: the size of the input or input and output

• ProcessBlock shall return a CryptoErrorDomain::kInvalidUsageOrder error, if this interface is called after [ara::crypto::-](#page-213-2)

• ProcessBlock shall return a CryptoErrorDomain::kInvalidInputSize

• ProcessBlock shall return a CryptoErrorDomain::kProcessingNot-Started error, if processing was not started by successfully calling Start or

<span id="page-72-1"></span>**[SWS\_CRYPT\_01656]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-213-2)[pherCtx::ProcessBytes](#page-213-2) shall apply the configured transformation (encryption or decryption) to the provided data and return the result. Note: the size of the input buffer does not need to be a multiple of the block-size. Therefore, if IsBytewiseMode equals FALSE, ProcessBytes shall keep an internal buffer equal in size to the blocksize and only process full blocks of data. If a call to this interface left unprocessed data

73 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[cryp::StreamCipherCtx::ProcessBytes](#page-213-2) has been called.

error, if the size of the input buffer is not a multiple of the block-size.

has already been terminated by successfully calling FinishBytes.

not enough initialization data has been provided.

tion data has been provided nonetheless.

[ara::crypto::cryp::SecretSeed](#page-118-6).

[crypto::ReadOnlyMemRegion](#page-308-3) must be provided.

buffer must be a multiple of the block-size.

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

in the buffer, the subsequent call's input data shall continue filling the buffer until it can

<span id="page-73-1"></span>**[SWS\_CRYPT\_01657]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-209-2)[pherCtx::FinishBytes](#page-209-2) shall apply the configured transformation (encryption or decryption) to the provided data for the last and final time, and return the result. If IsBytewiseMode equals FALSE and the provided data is insufficient to end processing with a completely filled internal block-size buffer (cache), then padding shall be applied according to the algorithm selected when creating this context. For decryption

• FinishBytes shall return a CryptoErrorDomain::kProcessingNot-Started error, if processing was not started by successfully calling Start or

Some [Stream Cipher](#page-9-6) need an exact multiple of the block length in byte. If the length of the data to be encrypted is not an exact multiple, it must be padded to make it so. Available padding schemes are for example, [\[19,](#page-11-5) PKCS5], [\[20,](#page-11-6) PKCS5], [\[21,](#page-11-7) PKCS7],

Authenticated Encryption ([AE](#page-6-5)) or Authenticated Encryption with Associated Data [\(](#page-6-6) [AEAD](#page-6-6)) provide confidentiality and data authenticity simultaneously. [AEAD](#page-6-6) adds the ability to check the integrity and authenticity of some Associated Data (AD), also called "additional authenticated data". Additionally, this mechanism adds an [Message Authen](#page-9-5)[tication Code](#page-9-5) ([MAC](#page-7-6)), as described in chapter [7.4.1.4,](#page-64-1) to conform that encrypted

Note: the class ara::crypto::cryp::AuthCipherCtx provides authenticity and confidentiality only for well known algorithm-protocols that derive both their properties from a single [Symmetric Key](#page-9-7) (e.g. ChaCha20-Poly1305, aead/gimli24v1 or AES-GCM). To implement a custom authenticated-encryption protocol (following a pattern of Encrypt-then-Mac, Mac-then-encrypt or Encrypt-and-Mac) the classes ara:- :crypto::cryp::StreamCipherCtx and ara::crypto::cryp::MessageAu-

74 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

has already been terminated by successfully calling FinishBytes.

has already been terminated by successfully calling FinishBytes.

the padding shall be removed before returning the processed data.

• ProcessBlock shall return a CryptoErrorDomain::kProcessingNot-Started error, if processing was not started by successfully calling Start or

be processed.

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

or [\[22,](#page-11-8) ANSI X9.23].

data is authentic.

thnCodeCtx can be used.

<span id="page-73-0"></span>**7.4.1.6 Authenticated Encryption**

<span id="page-74-0"></span>**[SWS\_CRYPT\_01800]**{DRAFT} dThe functions [ara::crypto::cryp::Au](#page-126-2)[thCipherCtx::UpdateAssociatedData](#page-126-2), [ara::crypto::cryp::Auth-](#page-127-2)[CipherCtx::UpdateAssociatedData](#page-127-2), [ara::crypto::cryp::AuthCi](#page-127-3)[pherCtx::UpdateAssociatedData](#page-127-3) shall return a CryptoErrorDomain::kInvalidUsageOrder error, if ProcessConfidentialData has already been called.c

<span id="page-74-1"></span>**[SWS\_CRYPT\_01801]**{DRAFT} dIf associated data is provided by calling [ara::](#page-126-2) [crypto::cryp::AuthCipherCtx::UpdateAssociatedData](#page-126-2), [ara::crypto:-](#page-127-2) [:cryp::AuthCipherCtx::UpdateAssociatedData](#page-127-2), [ara::crypto::cryp::-](#page-127-3) [AuthCipherCtx::UpdateAssociatedData](#page-127-3), the [MAC](#page-7-6) calculation must be updated

<span id="page-74-2"></span>**[SWS\_CRYPT\_01802]**{DRAFT} dCalling UpdateAssociatedData is optional for the user. In this case the [MAC](#page-7-6) shall be calculated over the confidential data only.c*[\(RS\\_-](#page-31-1)*

<span id="page-74-3"></span>**[SWS\_CRYPT\_01803]**{DRAFT} dThe function [ara::crypto::cryp::AuthCi](#page-123-3)[pherCtx::ProcessConfidentialData](#page-123-3) shall update the calculation of the [MAC](#page-7-6) with

<span id="page-74-4"></span>**[SWS\_CRYPT\_01804]**{DRAFT} dIf the transformation direction ([ara::crypto::](#page-123-4) [cryp::AuthCipherCtx::GetTransformation](#page-123-4))is [kEncrypt](#page-311-4), [ara::crypto::](#page-123-3) [cryp::AuthCipherCtx::ProcessConfidentialData](#page-123-3) shall also encrypt the pro-

<span id="page-74-5"></span>**[SWS\_CRYPT\_01805]**{DRAFT} dIf the transformation direction is [kDecrypt](#page-311-5), [ara:-](#page-124-1) [:crypto::cryp::AuthCipherCtx::ProcessConfidentialData](#page-124-1) shall also decrypt the provided [Plaintext](#page-9-1) data and return the [Plaintext](#page-9-1), only if the calculated [MAC](#page-7-6) matches the provided expectedTag. If the calculated [MAC](#page-7-6) does not match the provided expectedTag, CryptoErrorDomain::kAuthTagNotValid error shall

<span id="page-74-6"></span>**[SWS\_CRYPT\_01807]**{DRAFT} dThe [ara::crypto::cryp::AuthCipherCtx::-](#page-125-3) [SetKey](#page-125-3) interface of the AuthCipherCtx shall check the allowed-usage flags of the

• a [kUsageViolation](#page-310-2) error, if [kAllowDataEncryption](#page-334-4) is not set and the

• a [kUsageViolation](#page-310-2) error, if [kAllowDataEncryption](#page-334-4) is not set and the

<span id="page-74-7"></span>**[SWS\_CRYPT\_01808]**{DRAFT} dThe function [ara::crypto::cryp::AuthCi](#page-125-4)[pherCtx::Start](#page-125-4) shall initialize the transformation using the provided [IV](#page-7-12) or [Nonce](#page-9-9).

75 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

transformation direction is CryptoTransform::kEncrypt.

transformation direction is CryptoTransform::kDecrypt.

*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

*[CRYPTO\\_02207\)](#page-31-1)*

the confidential data.

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

The function shall return:

with the associated data.c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

vided [Plaintext](#page-9-1) data and return the [Ciphertext](#page-8-12).

be returned instead.c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

key parameter provided.The function shall return

• a [kUninitializedContext](#page-310-1) error, if [ara::crypto::cryp::AuthCi-](#page-125-3)

• a [kUnsupported](#page-310-5) error, if the [ara::crypto::CryptoAlgId](#page-307-3) specified does

• a [kUsageViolation](#page-310-2) error, if a [ara::crypto::cryp::SecretSeed](#page-118-6) instance has been provided as the [IV](#page-7-12) or [Nonce](#page-9-9) and its allowed usage flags ([kAllow-](#page-334-4)[DataEncryption](#page-334-4) or [kAllowDataDecryption](#page-334-5)) do not match the transformation direction set by the [ara::crypto::cryp::AuthCipherCtx::SetKey](#page-125-3)

<span id="page-75-1"></span>**[SWS\_CRYPT\_01811]**{DRAFT} dThe [ara::crypto::cryp::AuthCipherCtx::-](#page-122-2) [GetDigest](#page-122-2) function shall return the calculated [MAC](#page-7-6) as raw data only after the ProcessConfidentialData has been successfully executed.c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

Key Wrapping (as defined in [\[23\]](#page-11-9) and [\[24\]](#page-11-10)) encapsulates [Key Material](#page-8-3), which is used for example to store a key in an unsecure environment or transport a key by an unsecure channel. Wrapping a key is a kind of encryption of the key and contributes to

Wrapping a key requires a [KEK](#page-7-15). With the call of the [CryptoAPI](#page-8-1) interface the [KEK](#page-7-15) is set (deployed) to the key wrapper algorithm context. Additionally, a "direction" indicator is used to define the transformation direction, such as wrapping, unwrapping, signature

<span id="page-75-2"></span>**[SWS\_CRYPT\_02121]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-219-4)[ricKeyWrapperCtx::CalculateWrappedKeySize](#page-219-4) shall calculate the size of the wrapped key based on the provided keyLength of the key to wrap and return the

<span id="page-75-3"></span>**[SWS\_CRYPT\_02122]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-221-2)[ricKeyWrapperCtx::SetKey](#page-221-2) shall configure this context for encryption or decryption according to the provided [ara::crypto::CryptoTransform](#page-311-3) and ensure the provided [ara::crypto::cryp::SymmetricKey](#page-121-6) is used as the key-encryption-key

• SetKey shall return a CryptoErrorDomain::kIncompatibleObject error, if the provided [Symmetric Key](#page-9-7) belongs to a different ara::crypto::cryp:-

76 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[pherCtx::SetKey](#page-125-3) has not been called before.

not support an [IV](#page-7-12) or a [Nonce](#page-9-9).

function [kEncrypt](#page-311-4) or [kDecrypt](#page-311-5).

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

<span id="page-75-0"></span>**7.4.1.7 Key Wrapping**

calculation, or signature verification.

(KEK) for subsequent processing in this context.

:CryptoProvider instance.

result.c*[\(RS\\_CRYPTO\\_02208\)](#page-31-2)*

confidentiality.

• a [kInvalidInputSize](#page-309-5) error, if the provided data is insufficient.

• SetKey shall return a CryptoErrorDomain::kUsageViolation error, if the provided transformation direction (CryptoTransform::kEncrypt or CryptoTransform::kDecrypt) does not match the ara::crypto::AllowedUsageFlags (kAllowKeyExporting or kAllowKeyImporting) of the pro-

<span id="page-76-0"></span>**[SWS\_CRYPT\_02123]**{DRAFT} dOnly the key and transformation direction specified by the last valid call of [ara::crypto::cryp::SymmetricKeyWrapperCtx::-](#page-221-2) [SetKey](#page-221-2) shall be used for the subsequent encryption or decryption operation.c*[\(RS\\_-](#page-23-0)*

<span id="page-76-1"></span>**[SWS\_CRYPT\_02104]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-220-3)[ricKeyWrapperCtx::GetMaxTargetKeyLength](#page-220-3) shall return the maximum bitlength of the payload (key-material) that can be protected by the algorithm specified

<span id="page-76-3"></span>**[SWS\_CRYPT\_02106]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-220-4)[ricKeyWrapperCtx::GetTargetKeyGranularity](#page-220-4) shall return the granularity in Bytes of the payload (key-material) that can be protected by the algorithm specified

The granularity of key-material refers to the minimum key-size that can be protected

<span id="page-76-2"></span>**[SWS\_CRYPT\_02105]**{DRAFT} **wrap** dThe interface [ara::crypto::cryp::Sym](#page-223-2)[metricKeyWrapperCtx::WrapKeyMaterial](#page-223-2) shall execute the key-wrap operation on the key-material of the provided ara::crypto::RestrictedUseObject and re-

• WrapKeyMaterial shall return a CryptoErrorDomain::kInvalidInput-Size error, if the length of the provided ara::crypto::RestrictedUseOb-

• WrapKeyMaterial shall return a CryptoErrorDomain::kUninitializedContext error, if [ara::crypto::cryp::SymmetricKeyWrap-](#page-221-2)

• WrapKeyMaterial shall return a CryptoErrorDomain::kUsageViolation error, if the kAllowExport flag is not set in the ara::crypto::AllowedUsageFlags of the provided ara::crypto::RestrictedUseObject, or if the kAllowKeyExporting flag of the ara::crypto::AllowedUsageFlags

The flags ara::crypto::AllowedUsageFlags (kAllowKeyExporting or kAl-

77 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Note: this interface was designed to support for example RFC3394 or RFC5649.

ject is unsupported by the algorithm specified during context creation.

is not set for the SymmetricKey specified in the SetKey call.

lowKeyImporting) are set for the provided [Symmetric Key](#page-9-7).

and implies that the actual key-size has to be a multiple of this value.

vided SymmetricKey.

*[CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02201\)](#page-27-0)*

during context creation.c*[\(RS\\_CRYPTO\\_02208\)](#page-31-2)*

during context creation.c*[\(RS\\_CRYPTO\\_02208\)](#page-31-2)*

[perCtx::SetKey](#page-221-2) was never called.

c*[\(RS\\_CRYPTO\\_02208\)](#page-31-2)*

turn the result.

c*[\(RS\\_CRYPTO\\_02208\)](#page-31-2)*

<span id="page-77-3"></span>**[SWS\_CRYPT\_02107]**{DRAFT} **unwrap** dThe interface [ara::crypto::cryp::-](#page-222-2) [SymmetricKeyWrapperCtx::UnwrapKey](#page-222-2) shall execute the key-unwrap operation on the provided [ara::crypto::ReadOnlyMemRegion](#page-308-3) and return a unique smart pointer to the instantiated ara::crypto::RestrictedUseObject. UnwrapKey shall also apply the provided ara::crypto::AllowedUsageFlags and ara:: crypto::CryptoAlgId to the created RestrictedUseObject.c*[\(RS\\_CRYPTO\\_-](#page-31-2)*

<span id="page-77-4"></span>**[SWS\_CRYPT\_02108]**{DRAFT} **unwrap** dThe interface [ara::crypto::cryp::-](#page-223-3) [SymmetricKeyWrapperCtx::UnwrapSeed](#page-223-3) shall execute the key-unwrap operation on the provided [ara::crypto::ReadOnlyMemRegion](#page-308-3) and return a unique smart pointer to the instantiated ara::crypto::SecretSeed. UnwrapSeed shall also apply the provided ara::crypto::AllowedUsageFlags and ara:- :crypto::CryptoAlgId to the created [ara::crypto::cryp::SecretSeed](#page-118-6).c

<span id="page-77-5"></span>**[SWS\_CRYPT\_02109]**{DRAFT} **error handling during unwrap** dThe interfaces [ara::crypto::cryp::SymmetricKeyWrapperCtx::UnwrapSeed](#page-223-3) and [ara::-](#page-222-2)

• return a CryptoErrorDomain::kInvalidInputSize error, if the length of the provided ara::crypto::ReadOnlyMemRegion is unsupported by the al-

• return a CryptoErrorDomain::kUninitializedContext error, if [ara::](#page-221-2) [crypto::cryp::SymmetricKeyWrapperCtx::SetKey](#page-221-2) was never called.

• return a CryptoErrorDomain::kUsageViolation error, if the kAllowKey-Importing flag of the ara::crypto::AllowedUsageFlags is not set for the

Digital signature contributes to goal authenticity when information is transferred. Guaranteeing the authenticity of the information asymmetric cryptography is used, where the information is signed by a private key and verified later by using the matching public key. When the verification is successful, the receiver of the information can be sure

<span id="page-77-1"></span>**[SWS\_CRYPT\_02411]**{DRAFT} dThe [ara::crypto::cryp::MsgRecoveryPub](#page-117-5)[licCtx](#page-117-5) shall implement digital signature verification with message recovery according

<span id="page-77-2"></span>**[SWS\_CRYPT\_02412]**{DRAFT} dThe [ara::crypto::cryp::SigEncodePriva](#page-119-4)[teCtx](#page-119-4) shall implement digital signature generation with message encoding according

78 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[crypto::cryp::SymmetricKeyWrapperCtx::UnwrapKey](#page-222-2) shall

gorithm specified during context creation.

[Symmetric Key](#page-9-7) specified in the SetKey call.

that the owner of the private key is the sender of the information.

*[02208\)](#page-31-2)*

*[\(RS\\_CRYPTO\\_02208\)](#page-31-2)*

c*[\(RS\\_CRYPTO\\_02208\)](#page-31-2)*

<span id="page-77-0"></span>**7.4.1.8 Digital signatures**

to [\[25\]](#page-11-11).c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

to [\[25\]](#page-11-11).c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

<span id="page-78-2"></span>**[SWS\_CRYPT\_02413]**{DRAFT} dThe [ara::crypto::cryp::SignerPrivateCtx](#page-120-5)

<span id="page-78-3"></span>**[SWS\_CRYPT\_02414]**{DRAFT} dThe [ara::crypto::cryp::VerifierPublic-](#page-121-5)

<span id="page-78-0"></span>**[SWS\_CRYPT\_01820]**{DRAFT} dThe interface ara::crypto::cryp::Signer-PrivateCtx::SetKey shall ensure the provided [ara::crypto::cryp::Pri-](#page-117-7)

• [kUsageViolation](#page-310-2) error, if the allowed usage flag [kAllowSignature](#page-339-4) of the

• [kIncompatibleObject](#page-310-3) error, if the provided [ara::crypto::cryp::Pri](#page-117-7)[vateKey](#page-117-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4) in-

• [kIncompatibleObject](#page-310-3) error, if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PrivateKey](#page-117-7) is not compatible with the

<span id="page-78-1"></span>**[SWS\_CRYPT\_01821]**{DRAFT} dThe interface [ara::crypto::cryp::Verifier-](#page-224-3)[PublicCtx::SetKey](#page-224-3) shall ensure the provided [ara::crypto::cryp::Pub-](#page-118-7)

• [kUsageViolation](#page-310-2) error, if the allowed usage flag [kAllowVerification](#page-340-4) of

• [kIncompatibleObject](#page-310-3) error, if the provided [ara::crypto::cryp::Pub](#page-118-7)[licKey](#page-118-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4) in-

• [kIncompatibleObject](#page-310-3) error, if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PublicKey](#page-118-7) is not compatible with the [ara:-](#page-307-3)

<span id="page-78-4"></span>**[SWS\_CRYPT\_01822]**{DRAFT} dThe interface [ara::crypto::cryp::SigEn](#page-202-3)[codePrivateCtx::SetKey](#page-202-3) shall ensure the provided [ara::crypto::cryp::-](#page-117-7) [PrivateKey](#page-117-7) is used in the following signature generation with message encoding.

• [kUsageViolation](#page-310-2) error, if the allowed usage flag [kAllowSignature](#page-339-4) of the

• [kIncompatibleObject](#page-310-3) error, if the provided [ara::crypto::cryp::Pri](#page-117-7)[vateKey](#page-117-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4) in-

79 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[licKey](#page-118-7) is used in the following signature verification. The interface shall return

the provided [ara::crypto::cryp::PublicKey](#page-118-7) is not set.

[:crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

provided [ara::crypto::cryp::PrivateKey](#page-117-7) is not set.

[vateKey](#page-117-7) is used in the following signature generation. The interface shall return

shall implement digital signature generation.c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

[Ctx](#page-121-5) shall implement digital signature verification.c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

provided [ara::crypto::cryp::PrivateKey](#page-117-7) is not set.

[ara::crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

stance.

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

stance.

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

The interface shall return

stance.

• [kIncompatibleObject](#page-310-3) error, if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PrivateKey](#page-117-7) is not compatible with the

<span id="page-79-2"></span>**[SWS\_CRYPT\_01823]**{DRAFT} dThe interface [ara::crypto::cryp::MsgRecov](#page-192-3)[eryPublicCtx::SetKey](#page-192-3) shall ensure the provided [ara::crypto::cryp::Pub](#page-118-7)[licKey](#page-118-7) is used in the following signature verification with message decoding. The

• [kUsageViolation](#page-310-2) error, if the allowed usage flag [kAllowVerification](#page-340-4) of

• [kIncompatibleObject](#page-310-3)error, if the provided [ara::crypto::cryp::Pub](#page-118-7)[licKey](#page-118-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4) in-

• [kIncompatibleObject](#page-310-3) error, if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PublicKey](#page-118-7) is not compatible with the [ara:-](#page-307-3)

<span id="page-79-0"></span>**[SWS\_CRYPT\_02415]**{DRAFT} **Pre-hashed signing** dThe interfaces [ara::](#page-206-2) [crypto::cryp::SignerPrivateCtx::SignPreHashed](#page-206-2) and [ara::crypto::](#page-207-2) [cryp::SignerPrivateCtx::SignPreHashed](#page-207-2) shall implement the signing algorithm configured for this context without hashing. Note: hashing has already been

• [kProcessingNotFinished](#page-310-7) , if a [ara::crypto::cryp::HashFunc](#page-116-5)[tionCtx](#page-116-5) has been supplied and the hash value computation has not been fin-

• [kUninitializedContext](#page-310-1) , if [ara::crypto::cryp::SignerPrivate-](#page-205-3)

• [kInvalidInputSize](#page-309-5) , if the supplied [ara::crypto::ReadOnlyMemRegion](#page-308-3) parameter, [hashValue](#page-225-1) or [context](#page-225-2) is incompatible with the configured signature

• [kInvalidArgument](#page-309-4) , if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::HashFunctionCtx](#page-116-5) or the directly provided [ara::](#page-307-3) [crypto::CryptoAlgId](#page-307-3) is incompatible with the configured signature algo-

<span id="page-79-1"></span>**[SWS\_CRYPT\_02416]**{DRAFT} **Signing** dThe interface [ara::crypto::cryp::-](#page-206-3) [SignerPrivateCtx::Sign](#page-206-3) shall implement the signing algorithm configured for this

80 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[ara::crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

the provided [ara::crypto::cryp::PublicKey](#page-118-7) is not set.

[:crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

interface shall return

stance.

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

ished.

algorithm.

rithm.

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

context. The interface shall return

applied by the user. Both interfaces shall return

[Ctx::SetKey](#page-205-3) was not called before.

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::SignerPrivate-](#page-205-3)

• [kInvalidInputSize](#page-309-5), if a supplied [ara::crypto::ReadOnlyMemRegion](#page-308-3)

parameter's size is incompatible with the configured signature algorithm.

<span id="page-80-0"></span>**[SWS\_CRYPT\_02417]**{DRAFT} **Pre-hashed verification** dThe functions [ara::](#page-225-3) [crypto::cryp::VerifierPublicCtx::VerifyPrehashed](#page-225-3), [ara::crypto::](#page-226-2) [cryp::VerifierPublicCtx::VerifyPrehashed](#page-226-2) and [ara::crypto::cryp:-](#page-227-1) [:VerifierPublicCtx::VerifyPrehashed](#page-227-1) shall implement the verification algorithm configured for this context without hashing. Note: hashing has already been

• [kProcessingNotFinished](#page-310-7), if a [ara::crypto::cryp::HashFunc](#page-116-5)[tionCtx](#page-116-5) has been supplied and the hash value computation has not been

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::VerifierPublic-](#page-224-3)

• [kInvalidInputSize](#page-309-5), if the supplied [ara::crypto::ReadOnlyMemRegion](#page-308-3) parameter [hashValue](#page-225-1) or [context](#page-225-2) or [signature](#page-225-4) is incompatible with the con-

• [kInvalidArgument](#page-309-4), if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::HashFunctionCtx](#page-116-5) or the directly provided [ara::](#page-307-3) [crypto::CryptoAlgId](#page-307-3) is incompatible with the configured signature algo-

• [kIncompatibleObject](#page-310-3), if the [ara::crypto::CryptoAlgId](#page-307-3) of this context does not match the [ara::crypto::CryptoAlgId](#page-307-3) of signature; or the required [ara::crypto::CryptoAlgId](#page-307-3) of the hash is not [kAlgIdDefault](#page-333-3) and the required hash [ara::crypto::CryptoAlgId](#page-307-3) of this context does not match

• [kIncompatibleArguments](#page-309-6), if the provided hash [ara::crypto::Cryp](#page-307-3)[toAlgId](#page-307-3) is not [kAlgIdDefault](#page-333-3) and the [ara::crypto::CryptoAlgId](#page-307-3) of the provided signature object does not match the provided hash [ara::-](#page-307-3)

• [kBadObjectReference](#page-310-9), if the provided signature object does not reference the public key loaded to the context, i.e. if the COUID of the public key in the context

<span id="page-80-1"></span>**[SWS\_CRYPT\_02418]**{DRAFT} **Truncation of hash value** dThe functions [ara::crypto::cryp::VerifierPublicCtx::VerifyPrehashed](#page-225-3) and [ara::](#page-206-2) [crypto::cryp::SignerPrivateCtx::SignPreHashed](#page-206-2) shall truncate the provided hash value, if the bitlength of the provided hash value is larger than the bitlength

81 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[hashAlgId](#page-225-5) or the hash [ara::crypto::CryptoAlgId](#page-307-3) of signature.

is not equal to the COUID referenced from the signature object.

[Ctx::SetKey](#page-205-3) was not called before.

applied by the user. All interfaces shall return

[Ctx::SetKey](#page-224-3) was not called before.

figured signature algorithm.

[crypto::CryptoAlgId](#page-307-3).

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

finished.

rithm.

used for signing/verification or if the configured algorithm [ara::crypto::Cryp](#page-307-3)[toAlgId](#page-307-3) used to instantiate this context) allows the use of a hash-value with the

<span id="page-81-1"></span>**[SWS\_CRYPT\_02419]**{DRAFT} **Signing** dThe interface [ara::crypto::cryp::-](#page-226-3) [VerifierPublicCtx::Verify](#page-226-3) shall implement the verification algorithm configured

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::VerifierPublic-](#page-224-3)

• [kInvalidInputSize](#page-309-5), if a supplied [ara::crypto::ReadOnlyMemRegion](#page-308-3)

parameter's size is incompatible with the configured signature algorithm.

<span id="page-81-3"></span>**[SWS\_CRYPT\_02421]**{DRAFT} dThe interface [ara::crypto::cryp::MsgRecov](#page-191-2)[eryPublicCtx::DecodeAndVerify](#page-191-2) shall decode the message from the provided signature and return the message after successful verification according to the config-

Note: algorithms that compute a signature over a short message allow to embedd the message inside of the signature. Similarly, the reverse algorithms first decode the

<span id="page-81-2"></span>**[SWS\_CRYPT\_02420]**{DRAFT} dThe interface [ara::crypto::cryp::SigEn](#page-201-2)[codePrivateCtx::SignAndEncode](#page-201-2) shall sign the provided input buffer (message) and encode the message into the generated signature according to the algorithm configured for this context. The interface shall return this signature with encoded message

• [kInvalidInputSize](#page-309-5), if the provided message data is larger than allowed by

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::SigEncodePrivate-](#page-202-3)

<span id="page-81-0"></span>**[SWS\_CRYPT\_40984]**{DRAFT} dThe interface [ara::crypto::cryp::SigEn](#page-200-3)[codePrivateCtx::GetMaxInputSize](#page-200-3) shall return the maximum byte-length of the message that can be signed while also encoding it into the generated signature. If the provided parameter [suppressPadding](#page-200-4) equals TRUE, only the number of Bytes available for the message shall be returned. If [suppressPadding](#page-200-4) equals FALSE, the

<span id="page-81-4"></span>**[SWS\_CRYPT\_02422]**{DRAFT} dThe interface [ara::crypto::cryp::MsgRecov](#page-191-2)[eryPublicCtx::DecodeAndVerify](#page-191-2) shall decode the message from the provided signature and return the message only after successful verification according to the

82 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

returned number shall equal the supported block size.c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

algorithm configured for this context. The interface shall return

provided bitlength and specifies a truncation.c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

ured context [ara::crypto::CryptoAlgId](#page-307-3).c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

the configured context [ara::crypto::CryptoAlgId](#page-307-3).

message and return it only after successful verification.

[Ctx::SetKey](#page-202-3) has not been called before.

for this context. The interface shall return

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

as a vector of bytes or

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

[Ctx::SetKey](#page-224-3) was not called before.

• [kInvalidInputSize](#page-309-5), if the provided signature data is incomplete. Note: the configured context [ara::crypto::CryptoAlgId](#page-307-3) expects more data than pro-

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::MsgRecoveryPub-](#page-192-3)

[licCtx::SetKey](#page-192-3) has not been called before.

• [kAuthTagNotValid](#page-309-8), if decoded message could not be verified.

The context is generated with an algorithm identifier as specified in chapter [7.5.](#page-110-0)

Asymmetric encryption, asymmetric cryptography, or public key cryptography is a system, which is based on a pair of keys, public key and private key. As the name suggest, a public key can be distributed public to everyone without losing secrecy. Instead, a private key must be kept secret. Compared to symmetric cryptography, every user, who possesses the public key, can encrypt information, but only the user with the private

<span id="page-82-1"></span>**[SWS\_CRYPT\_02700]**{DRAFT} **Separation of asymmetric transformation directions** dThe [ara::crypto::cryp::EncryptorPublicCtx](#page-115-4) shall implement the asymmetric encryption operation of a [Plaintext](#page-9-1) to a [Ciphertext](#page-8-12). The [ara::](#page-115-5) [crypto::cryp::DecryptorPrivateCtx](#page-115-5) shall implement the asymmetric decryption operation of a [Ciphertext](#page-8-12) to a [Plaintext](#page-9-1). It shall be possible to use both

The separation of the encryption and decryption context allows an application or [Func](#page-8-0)[tional Cluster](#page-8-0) to encrypt or decrypt independently based on their needs. When an application or [Functional Cluster](#page-8-0) need both, encryption and decryption, it has

<span id="page-82-2"></span>**[SWS\_CRYPT\_02701]**{DRAFT} **Creation of DecryptorPrivateCtx and Encryptor-PublicCtx** dThe interface [ara::crypto::cryp::CryptoProvider::CreateDe](#page-138-5)[cryptorPrivateCtx](#page-138-5) shall return an instance of [ara::crypto::cryp::Decryp](#page-115-5)[torPrivateCtx](#page-115-5) implementing the algorithm specified by the provided parameter

• [kUnknownIdentifier](#page-309-2), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is not

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::CryptoAlgId](#page-307-3) is sup-

The [ara::crypto::CryptoAlgId](#page-307-3) is the implementation specific identifier that represents the algorithm name, as described in chapter [7.5.](#page-110-0) With this identifier the context

83 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

vided.

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

<span id="page-82-0"></span>**7.4.1.9 Asymmetric encryption**

key can decrypt the information.

to setup both contexts.

supported.

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

contexts independently.c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

[ara::crypto::CryptoAlgId](#page-307-3). The interface shall return

ported but does not refer assymetric decryption hashing.

is setup matching the asymmetric algorithm. Here, the setup can influence the organization of the cryptographic material, the provided internal buffers for keys, input, or output data and the buffers length. Some asymmetric cryptographic algorithms need specific initialization parameters. All the specific needs of an asymmetric algorithm, the corresponding standards gives detailed insights how to setup internally the [Crypto](#page-8-4)

The [Key Storage Provider](#page-9-0) generates and manages the key as described in chapter [7.4.2.2.](#page-98-0) The key can either be generated or configured in the context of the application or [Functional Cluster](#page-8-0). When the [FC Crypto](#page-7-0) provides the context no key is given. The application or [Functional Cluster](#page-8-0) will provide the key. The key itself contains also the encoding as an attribute and will not provided by the application or

<span id="page-83-0"></span>**[SWS\_CRYPT\_02702]**{DRAFT} dThe [ara::crypto::cryp::EncryptorPublic-](#page-164-3)[Ctx::SetKey](#page-164-3) shall check the allowed-usage flags of the key parameter provided. If [kAllowDataEncryption](#page-334-4) is not set, a [kUsageViolation](#page-310-2) error shall be returned.

<span id="page-83-1"></span>**[SWS\_CRYPT\_02703]**{DRAFT} dThe [ara::crypto::cryp::DecryptorPriva](#page-160-2)[teCtx::SetKey](#page-160-2) shall check the allowed-usage flags of the key parameter provided. If [kAllowDataDecryption](#page-334-5) is not set, a [kUsageViolation](#page-310-2) error shall be returned.c

<span id="page-83-2"></span>**[SWS\_CRYPT\_02704]**{DRAFT} **Encrypting** dThe interfaces [ara::crypto:-](#page-162-3) [:cryp::EncryptorPublicCtx::ProcessBlock](#page-162-3), [ara::crypto::cryp::En](#page-162-4)[cryptorPublicCtx::ProcessBlock](#page-162-4) shall execute the encryption operation using

<span id="page-83-3"></span>**[SWS\_CRYPT\_02705]**{DRAFT} **Decrypting** dThe interface [ara::crypto:-](#page-159-2) [:cryp::DecryptorPrivateCtx::ProcessBlock](#page-159-2), [ara::crypto::cryp::De](#page-158-2)[cryptorPrivateCtx::ProcessBlock](#page-158-2) shall execute the decryption operation us-

<span id="page-83-4"></span>**[SWS\_CRYPT\_02706]**{DRAFT} dIf the parameter [suppressPadding](#page-162-5) is set to FALSE, the interface [ara::crypto::cryp::EncryptorPublicCtx::Process-](#page-162-4)[Block](#page-162-4) shall add padding as specified by the [ara::crypto::CryptoAlgId](#page-307-3). If the parameter [suppressPadding](#page-162-5) is set to TRUE, the interface [ara::crypto::](#page-162-4) [cryp::EncryptorPublicCtx::ProcessBlock](#page-162-4) shall not add any padding.c*[\(RS\\_-](#page-28-0)*

If a padding shall be applied or how the padding layout looks like, this is encoded in the

<span id="page-83-5"></span>**[SWS\_CRYPT\_02726]**{DRAFT} **Errors of ProcessBlock** dThe functions [ara:-](#page-159-2) [:crypto::cryp::DecryptorPrivateCtx::ProcessBlock](#page-159-2), [ara::crypto::-](#page-158-2)

• [kUninitializedContext](#page-310-1) error, if [ara::crypto::cryp::EncryptorPub-](#page-164-3)

84 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[cryp::DecryptorPrivateCtx::ProcessBlock](#page-158-2) shall return

[licCtx::SetKey](#page-164-3) was not called before.

[Provider](#page-8-4) and its supported [Cryptographic primitives](#page-8-10).

[Functional Cluster](#page-8-0) in the call of the [CryptoAPI](#page-8-1) method.

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*[CRYPTO\\_02202\)](#page-28-0)*

the deployed public key.c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

ing the deployed public key.c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

common name, as described in chapter [7.5.](#page-110-0)

• [kInvalidInputSize](#page-309-5) error, if [suppressPadding](#page-159-3) is set to TRUE and the user

Briefly, a key encapsulation mechanism ([KEM](#page-7-16)) works just like a public-key encryption scheme, except that the encryption algorithm takes no input other than another key. Therefore, the [KEM](#page-7-16) uses randomly generated [Key Material](#page-8-3), the key encryption key ([KEK](#page-7-15)), to encapsulate an input, in this situation a key. The input is encapsulated with an encryption with a target public key, as given in [\[26\]](#page-11-12), [\[27\]](#page-11-13), and [\[28\]](#page-11-14). The [KEK](#page-7-15) can be derived from the encapsulated [Key Material](#page-8-3) or from randomly generated data by

<span id="page-84-1"></span>**[SWS\_CRYPT\_03000]**{DRAFT} **Keying-Data** dThe interface [ara::crypto::](#page-183-3) [cryp::KeyEncapsulatorPublicCtx::AddKeyingData](#page-183-3) shall set the provided [ara::crypto::cryp::RestrictedUseObject](#page-118-5) as payload to be encapsulated

• [kUsageViolation](#page-310-2), if the allowed usage flag kAllowExport of the provided

• [kIncompatibleObject](#page-310-3), if the provided [ara::crypto::cryp::Restrict](#page-118-5)[edUseObject](#page-118-5) belongs to a different [ara::crypto::cryp::Crypto-](#page-114-4)

• [kInvalidInputSize](#page-309-5), if the size of the provided [ara::crypto::cryp::-](#page-118-5) [RestrictedUseObject](#page-118-5) is not supported by the configured [ara::crypto:-](#page-307-3)

<span id="page-84-2"></span>**[SWS\_CRYPT\_03002]**{DRAFT} **Encapsulation** dThe interface [ara::crypto:-](#page-183-4) [:cryp::KeyEncapsulatorPublicCtx::Encapsulate](#page-183-4) shall execute keyencapsulation according to the configured [ara::crypto::CryptoAlgId](#page-307-3) of this context. If the context allows specifying the used key-derivation function and/or the key-encapsulation-key (KEK) primitive, the interface shall override the initial context configuration with the provided [ara::crypto::cryp::KeyDerivation-](#page-116-4)[FunctionCtx](#page-116-4) and [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return a

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::KeyEncapsulator-](#page-184-2)[PublicCtx::SetKey](#page-184-2) and [ara::crypto::cryp::KeyEncapsulatorPub-](#page-183-3)

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::cryp::KeyDeriva](#page-116-4)[tionFunctionCtx](#page-116-4) or [ara::crypto::CryptoAlgId](#page-307-3) are incompatible with

85 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[licCtx::AddKeyingData](#page-183-3) have not been called successfully before.

the configured [ara::crypto::CryptoAlgId](#page-307-3) of this context.

[ara::crypto::cryp::RestrictedUseObject](#page-118-5) is not set.

provided insufficient data.

(keying-data). The interface shall return

[:CryptoAlgId](#page-307-3) of this context.

byte-vector containing the encapsulated keying-data or

[Provider](#page-114-4) instance.

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

<span id="page-84-0"></span>**7.4.1.10 Key Encapsulation Mechanism (KEM)**

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

application of a [KDF](#page-7-11).

<span id="page-85-0"></span>**[SWS\_CRYPT\_03003]**{DRAFT} **Key Decapsulation** dThe interface [ara::crypto:-](#page-174-2) [:cryp::KeyDecapsulatorPrivateCtx::DecapsulateKey](#page-174-2) shall execute keydecapsulation on the provided [ara::crypto::ReadOnlyMemRegion](#page-308-3) according to the configured [ara::crypto::CryptoAlgId](#page-307-3) of this context. If the context allows specifying the used key-derivation function and/or the key-encapsulation-key (KEK) primitive, the interface shall override the initial context configuration with the provided [ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4) and [ara::](#page-307-3) [crypto::CryptoAlgId](#page-307-3) (kekAlgId). The interface shall return a non-exportable, nonstorable instance of [ara::crypto::cryp::SymmetricKey](#page-121-6) representing the decapsulated keying-data with usage restrictions set according to the provided [ara:-](#page-306-5) [:crypto::AllowedUsageFlags](#page-306-5) or [kAllowKdfMaterialAnyUsage](#page-336-4), if [ara::](#page-306-5) [crypto::AllowedUsageFlags](#page-306-5) are not provided. The returned object's [ara::](#page-307-3) [crypto::CryptoAlgId](#page-307-3) shall be set to the provided [ara::crypto::CryptoAlgId](#page-307-3)

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::KeyEncapsulator-](#page-184-2)

• [kInvalidArgument](#page-309-4), if the provided [ara::crypto::cryp::KeyDeriva](#page-116-4)[tionFunctionCtx](#page-116-4) or [ara::crypto::CryptoAlgId](#page-307-3) are incompatible with

• [kInvalidInputSize](#page-309-5), if the size of the provided [ara::crypto::ReadOnly-](#page-308-3)[MemRegion](#page-308-3) is not supported by the configured [ara::crypto::CryptoAlgId](#page-307-3)

<span id="page-85-1"></span>**[SWS\_CRYPT\_03004]**{DRAFT} **Seed Decapsulation** dThe interface [ara::](#page-175-3) [crypto::cryp::KeyDecapsulatorPrivateCtx::DecapsulateSeed](#page-175-3) shall execute key-decapsulation on the provided [ara::crypto::ReadOnlyMemRegion](#page-308-3) according to the configured [ara::crypto::CryptoAlgId](#page-307-3) of this context. The interface shall return a non-exportable, non-storable instance of [ara::crypto::cryp:-](#page-118-6) [:SecretSeed](#page-118-6) representing the decapsulated keying-data with usage restrictions set according to the provided [ara::crypto::AllowedUsageFlags](#page-306-5) or [kAllowKdfMa](#page-336-4)[terialAnyUsage](#page-336-4), if [ara::crypto::AllowedUsageFlags](#page-306-5) are not provided. The returned object's [ara::crypto::CryptoAlgId](#page-307-3) shall be set to the [ara::crypto:-](#page-307-3)

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::KeyEncapsulator-](#page-184-2)

• [kInvalidInputSize](#page-309-5), if the size of the provided [ara::crypto::ReadOnly-](#page-308-3)[MemRegion](#page-308-3) is not supported by the configured [ara::crypto::CryptoAlgId](#page-307-3)

86 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[PublicCtx::SetKey](#page-184-2) has not been called successfully before.

[PublicCtx::SetKey](#page-184-2) has not been called successfully before.

the configured [ara::crypto::CryptoAlgId](#page-307-3) of this context.

[:CryptoAlgId](#page-307-3) of this context. The interface shall return

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

of this context.

of this context.

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

(keyingDataAlgId). The interface shall return

<span id="page-86-0"></span>**[SWS\_CRYPT\_03005]**{DRAFT} dThe interface [ara::crypto::cryp::KeyDecap](#page-176-3)[sulatorPrivateCtx::SetKey](#page-176-3) shall ensure the provided [ara::crypto::cryp:-](#page-117-7) [:PrivateKey](#page-117-7) is used in the following key decapsulation. The interface shall return

• [kUsageViolation](#page-310-2), if the allowed usage flag [kAllowKeyImporting](#page-339-5) of the

• [kIncompatibleObject](#page-310-3), if the provided [ara::crypto::cryp::Pri](#page-117-7)[vateKey](#page-117-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4)

• [kIncompatibleObject](#page-310-3), if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PrivateKey](#page-117-7) is not compatible with the [ara:-](#page-307-3)

<span id="page-86-1"></span>**[SWS\_CRYPT\_03006]**{DRAFT} dThe interface [ara::crypto::cryp::KeyEncap](#page-184-2)[sulatorPublicCtx::SetKey](#page-184-2) shall ensure the provided [ara::crypto::cryp:-](#page-118-7) [:PublicKey](#page-118-7) is used in the following key encapsulation. The interface shall return

• [kUsageViolation](#page-310-2), if the allowed usage flag [kAllowKeyExporting](#page-338-5) of the

• [kIncompatibleObject](#page-310-3), if the provided [ara::crypto::cryp::PublicKey](#page-118-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4) instance.

• [kIncompatibleObject](#page-310-3), if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PublicKey](#page-118-7) is not compatible with the [ara::-](#page-307-3)

<span id="page-86-2"></span>**[SWS\_CRYPT\_03007]**{DRAFT} dThe interfaces [ara::crypto::cryp::KeyEn](#page-183-5)[capsulatorPublicCtx::GetKekEntropy](#page-183-5) and [ara::crypto::cryp::KeyDe](#page-176-4)[capsulatorPrivateCtx::GetKekEntropy](#page-176-4) shall return the entropy of the key encapsulation key (KEK) in bits, if a KEK is available or the expected entropy can be computed before KEK generation. The interfaces shall return 0 otherwise.c*[\(RS\\_CRYPTO\\_-](#page-32-0)*

<span id="page-86-3"></span>**[SWS\_CRYPT\_03008]**{DRAFT} dThe interfaces [ara::crypto::cryp::KeyEn](#page-182-4)[capsulatorPublicCtx::GetEncapsulatedSize](#page-182-4) and [ara::crypto::cryp:-](#page-175-4) [:KeyDecapsulatorPrivateCtx::GetEncapsulatedSize](#page-175-4) shall return the size of the encapsulated keying-data in Bytes. The interfaces shall return 0, if the size

87 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

provided [ara::crypto::cryp::PrivateKey](#page-117-7) is not set.

[:crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

provided [ara::crypto::cryp::PublicKey](#page-118-7) is not set.

[crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

• the configured KEM algorithm does not specify a fixed size.

• the encapsulated data has not been provided yet (decapsulation).

• the keying-data has not been set yet (encapsulation).

instance.

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

is unknown at this time, because

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

*[02209\)](#page-32-0)*

<span id="page-87-4"></span>**[SWS\_CRYPT\_03009]**{DRAFT} dThe interfaces [ara::crypto::cryp::KeyEn](#page-182-5)[capsulatorPublicCtx::GetExtensionService](#page-182-5) and [ara::crypto::cryp:-](#page-175-5) [:KeyDecapsulatorPrivateCtx::GetExtensionService](#page-175-5) shall return an instance of [ara::crypto::cryp::ExtensionService](#page-115-6) that provides information on the configuration of this context at the time the interface was called.c*[\(RS\\_CRYPTO\\_-](#page-32-0)*

<span id="page-87-0"></span>**7.4.1.11 Key Exchange Protocol, Key Exchange Mechanism, and Key Exchange**

[Key Material](#page-8-3) is an essential element of cryptographic algorithms. Therefore, [Key](#page-8-3) [Material](#page-8-3) must either be ephemeral (i.e. only temporary) or must be stored persistently in confidential form to ensure it is kept secret. This avoids exposure and missuse. However, there are situations when [Key Material](#page-8-3) must be exchanged without actually transmitting the secret (key-material) itself. One example for this is secure communication using symmetric cryptography in the presence of untrusted communication networks and dynamic connections (i.e. communication partners are not known in advance). In such situations the Diffie-Hellman key exchange scheme [\[29\]](#page-12-0) is the

<span id="page-87-2"></span>**[SWS\_CRYPT\_03311]**{DRAFT} **Encryption algorithm** dThe [FC Crypto](#page-7-0) shall provide an encryption algorithm, which matches the chosen public-private key pair and

<span id="page-87-1"></span>**[SWS\_CRYPT\_03300]**{DRAFT} **Ephemeral key usage** dThe interface [ara:-](#page-149-1) [:crypto::cryp::CryptoProvider::GeneratePrivateKey](#page-149-1) shall support the generation of [ara::crypto::cryp::PrivateKey](#page-117-7) instances of primitive types matching the [ara::crypto::CryptoAlgId](#page-307-3) provided as part of a successful call to [ara::crypto::cryp::CryptoProvider::CreateKeyAgreementPrivate-](#page-140-3)

Note: if a specific algorithm for key agreement is supported by the stack, then also the generation of matching key-material shall be supported to enable ephemeral usage of

The [Key Storage Provider](#page-9-0) generates and manages the key as described in chap-

<span id="page-87-3"></span>**[SWS\_CRYPT\_03312]**{DRAFT} **SetKey** dThe interface [ara::crypto::cryp::-](#page-173-3) [KeyAgreementPrivateCtx::SetKey](#page-173-3) shall ensure the provided [ara::crypto:-](#page-117-7) [:cryp::PrivateKey](#page-117-7) is used in the following key agreement. The interface shall

• [kUsageViolation](#page-310-2), if the allowed usage flag [kAllowKeyAgreement](#page-338-6) of the

88 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

provided [ara::crypto::cryp::PrivateKey](#page-117-7) is not set.

*[02209\)](#page-32-0)*

**Scheme**

[Ctx](#page-140-3).c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

this scheme.

ter [7.4.2.2.](#page-98-0)

return

common used key agreement mechanism.

the key exchange schema.c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

• [kIncompatibleObject](#page-310-3), if the provided [ara::crypto::cryp::Pri](#page-117-7)[vateKey](#page-117-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4)

• [kIncompatibleObject](#page-310-3), if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PrivateKey](#page-117-7) is not compatible with the [ara:-](#page-307-3)

<span id="page-88-0"></span>**[SWS\_CRYPT\_03313]**{DRAFT} dThe interface [ara::crypto::cryp::KeyAgree](#page-173-4)[mentPrivateCtx::GetExtensionService](#page-173-4) shall return an instance of [ara::](#page-115-6) [crypto::cryp::ExtensionService](#page-115-6) that provides information on the configuration

Key agreement requires as input the public key of the communication partner (other side). To retrieve an instance of [ara::crypto::cryp::PublicKey](#page-118-7) representing the public key received from the communication partner, the interface [ara::](#page-152-1) [crypto::cryp::CryptoProvider::ImportPublicObject](#page-152-1) can be used. Similarly, the communication partner requires the public key of the local application. To send this public data the interface [ara::crypto::Serializable::ExportPub](#page-330-2)[licly](#page-330-2) can be used to retrieve the raw data of the public key. Each [ara::crypto::-](#page-118-7)

While the scheme specified here is termed "key agreement", what is actually agreed (or exchanged) is a common shared secret. How this secret data is obtained and used is up to the application. Therefore, the [ara::crypto::cryp::KeyAgreementPri](#page-116-7)[vateCtx](#page-116-7) provides two dedicated interfaces to generate a shared secret used for secret

<span id="page-88-1"></span>**[SWS\_CRYPT\_03301]**{DRAFT} **Seed agreement** dThe interface [ara::crypto::](#page-172-1) [cryp::KeyAgreementPrivateCtx::AgreeSeed](#page-172-1) shall execute the key agreement scheme specified at the creation of this context using the provided [ara::crypto:-](#page-118-7) [:cryp::PublicKey](#page-118-7). The interface shall return a non-exportable, non-storable instance of [ara::crypto::cryp::SecretSeed](#page-118-6) representing the calculated shared secret and restrict the object allowed usage according to the provided allowed usage flags or to [kAllowKdfMaterialAnyUsage](#page-336-4), in case allowed usage flags are not provided. The returned object's [ara::crypto::CryptoAlgId](#page-307-3) shall be set to the

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::KeyAgreementPri-](#page-173-3)

• [kIncompatibleObject](#page-310-3), if the provided [ara::crypto::cryp::PublicKey](#page-118-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4) instance.

• [kIncompatibleObject](#page-310-3), if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PublicKey](#page-118-7) is not compatible with the [ara::-](#page-307-3)

89 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[ara::crypto::CryptoAlgId](#page-307-3) of this context. The interface shall return

[vateCtx::SetKey](#page-173-3) was not successfully called before.

[crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

[:crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

of this context at the time the interface was called.c*[\(RS\\_CRYPTO\\_02103\)](#page-23-1)*

[cryp::PublicKey](#page-118-7) instance provides this interface.

instance.

c*[\(RS\\_CRYPTO\\_02102\)](#page-22-0)*

seeding or as key-material.

c*[\(RS\\_CRYPTO\\_02104\)](#page-23-2)*

<span id="page-89-3"></span>**[SWS\_CRYPT\_03302]**{DRAFT} **Key agreement** dThe interface [ara::crypto::](#page-171-5) [cryp::KeyAgreementPrivateCtx::AgreeKey](#page-171-5) shall execute the key agreement scheme specified at the creation of this context using the provided [ara::crypto:-](#page-118-7) [:cryp::PublicKey](#page-118-7) and return a non-exportable, non-storable instance of [ara::](#page-121-6) [crypto::cryp::SymmetricKey](#page-121-6). The returned [ara::crypto::cryp::Symmet](#page-121-6)[ricKey](#page-121-6) shall be restricted according to the provided allowed usage flags as well as to

• [kUninitializedContext](#page-310-1), if [ara::crypto::cryp::KeyAgreementPri-](#page-173-3)

• [kIncompatibleObject](#page-310-3), if the provided [ara::crypto::cryp::PublicKey](#page-118-7) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-114-4) instance.

• [kIncompatibleObject](#page-310-3), if the [ara::crypto::CryptoAlgId](#page-307-3) of the provided [ara::crypto::cryp::PublicKey](#page-118-7) is not compatible with the [ara::-](#page-307-3)

<span id="page-89-0"></span>**[SWS\_CRYPT\_03303]**{DRAFT} **Key agreement - no KDF** dIf the transformation specified by the AlgId used to create this context does not include a KDF and no [ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4) is explicitly provided by calling [ara::crypto::cryp::KeyAgreementPrivateCtx::SetKDF](#page-174-3), the interface [ara::crypto::cryp::KeyAgreementPrivateCtx::AgreeKey](#page-171-5) and [ara:-](#page-172-1) [:crypto::cryp::KeyAgreementPrivateCtx::AgreeSeed](#page-172-1) shall return the calculated shared secret. Otherwise the output of key-derivation using the shared secret

<span id="page-89-4"></span>**[SWS\_CRYPT\_03304]**{DRAFT} **Key agreement - optional call parameters** dThe interface [ara::crypto::cryp::KeyAgreementPrivateCtx::AgreeKey](#page-171-5) shall only process the optionally provided parameters [ara::crypto::ReadOnlyMemRe](#page-308-3)[gion](#page-308-3) [Salt](#page-9-8) and [ara::crypto::ReadOnlyMemRegion](#page-308-3) ctxLabel, if required by the configured [ara::crypto::CryptoAlgId](#page-307-3) of this context. If such parameters are re-

<span id="page-89-1"></span>**[SWS\_CRYPT\_03305]**{DRAFT} **Key agreement - KDF** dThe interface [ara::](#page-174-3) [crypto::cryp::KeyAgreementPrivateCtx::SetKDF](#page-174-3) shall configure this context to derive the final [ara::crypto::cryp::SymmetricKey](#page-121-6) or [ara::crypto::](#page-118-6) [cryp::SecretSeed](#page-118-6) using the provided [ara::crypto::cryp::KeyDerivation-](#page-116-4)

[Cryptographic primitives](#page-8-10) are the basic building blocks of cryptographic systems. These well-established and frequently used elements can be implemented in hardware or software. Every implementation can be independent from each other [a](#page-8-4)nd provided by different vendors. Implementations are represented by [Crypto](#page-8-4)

90 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

quired, but not provided, an empty value shall be used.c*[\(RS\\_CRYPTO\\_02105\)](#page-23-3)*

[FunctionCtx](#page-116-4) from the computed shared secret.c*[\(RS\\_CRYPTO\\_02115\)](#page-26-0)*

<span id="page-89-2"></span>**7.4.1.12 Identification of cryptographic primitives and using one**

the provided [ara::crypto::CryptoAlgId](#page-307-3). The interface shall return

[vateCtx::SetKey](#page-173-3) was not successfully called before.

[crypto::CryptoAlgId](#page-307-3) used to instantiate this context.

as input shall be returned.c*[\(RS\\_CRYPTO\\_02105\)](#page-23-3)*

c*[\(RS\\_CRYPTO\\_02105\)](#page-23-3)*

[Provider](#page-8-4). This kind of decoupling provides some negative impacts. Every vendor can choose the [Cryptographic primitives](#page-8-10) and their names independently. Then, during development phase of application or [Functional Cluster](#page-8-0), it is not clear how to access the needed algorithm. Therefore, a common name is specified, which allows to develop functionality independent from [FC Crypto](#page-7-0). The common name of the algorithm is given in chapter [7.5.](#page-110-0) With this common name, it is possible to bind the application or function cluster to the [FC Crypto](#page-7-0) during integration phase. However, this approaches needs both, the interface to translate the common name to

<span id="page-90-3"></span>**[SWS\_CRYPT\_03904]**{DRAFT} dThe [ara::crypto::cryp::CryptoContext::-](#page-129-4) [GetCryptoPrimitiveId](#page-129-4) shall return a [ara::crypto::cryp::CryptoPrimi-](#page-114-7)

<span id="page-90-4"></span>**[SWS\_CRYPT\_03905]**{DRAFT} dThe [ara::crypto::cryp::CryptoPrimi](#page-135-4)[tiveId::GetPrimitiveName](#page-135-4) shall return the common name of the current used

<span id="page-90-5"></span>**[SWS\_CRYPT\_03906]**{DRAFT} dThe [ara::crypto::cryp::CryptoPrimi](#page-135-5)[tiveId::GetPrimitiveId](#page-135-5) shall return the [ara::crypto::cryp::Crypto-](#page-114-7)[PrimitiveId](#page-114-7) of the current used cryptographic algorithm.c*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

This allows a decoupling of the vendor specific implementation and the using applica-

<span id="page-90-0"></span>**[SWS\_CRYPT\_40985]**{DRAFT} dThe interface [ara::crypto::cryp::Cryp](#page-156-2)[toService::GetMaxInputSize](#page-156-2) shall return the maximum byte-length of data that the cryptographic context associated with this [ara::crypto::cryp::CryptoSer](#page-114-6)[vice](#page-114-6) expects as input for applying its cryptographic transformation. If the provided parameter [suppressPadding](#page-156-3) equals TRUE, only the number of Bytes available for the payload shall be returned. If [suppressPadding](#page-156-3) equals FALSE, the returned

Note, several encryption algorithms require a certain number of bytes to be added as

padding to improve cryptographic properties (e.g. RSA encryption PKCS1 v1.5)

<span id="page-90-1"></span>**7.4.1.13 Support on internal elements (Loading, Update, Import, and Export)**

<span id="page-90-2"></span>**[SWS\_CRYPT\_04200]**{DRAFT} **Loading cryptographic material** dThe load interfaces [ara::crypto::cryp::CryptoProvider::LoadObject](#page-153-2), [ara::](#page-155-3) [crypto::cryp::CryptoProvider::LoadSymmetricKey](#page-155-3), [ara::crypto::](#page-155-4) [cryp::CryptoProvider::LoadPublicKey](#page-155-4), [ara::crypto::cryp::Crypto-](#page-154-1)[Provider::LoadPrivateKey](#page-154-1), [ara::crypto::cryp::CryptoProvider::-](#page-155-5) [LoadSecretSeed](#page-155-5) shall load the content from the location pointed to by the provided IOInterface and return an instance of type CryptoObject, [Symmetric Key](#page-9-7), PublicKey,

91 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[tiveId](#page-114-7) of the current used cryptographic algorithm.c*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

tion. With this freedom a late binding during integration phase is realized.

number shall equal the supported block size.c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

PrivateKey and SecretSeed respectively. The load interface shall return

a vendor specific name and the support from the [FC Crypto](#page-7-0).

cryptographic algorithm.c*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

• [kEmptyContainer](#page-310-10), if the underlying resource this IOInterface points to is empty.

• [kResourceFault](#page-309-9) , if the underlying resource this IOInterface points to is faulty.

• [kModifiedResource](#page-309-10) , if the underlying resource has been modified after the

• [kIncompatibleObject](#page-310-3) , if the underlying resource belongs to another incompatible CryptoProvider or if the type of the crypto object to be returned by the respective interface does not match the type contained in the underlying resource.

<span id="page-91-0"></span>**[SWS\_CRYPT\_40947]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-319-3) [GetAllowedUsage](#page-319-3) shall return the allowed usage flags of the underlying CryptoObject this IOInterface points to. If the content that the IOInterface points to is empty,

<span id="page-91-1"></span>**[SWS\_CRYPT\_40948]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-319-4) [GetCapacity](#page-319-4) shall return capacity of the underlying resource in bytes.c*[\(RS\\_-](#page-18-0)*

Note: IOInterfaces always point to an underlying resource to store CryptoObjects such as the RAM buffer of a VolatileTrustedContainer or the persistent memory of a KeySlot. In both cases the underlying resource has a maximum capacity to store a CryptoObject

<span id="page-91-2"></span>**[SWS\_CRYPT\_40949]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-320-3) [GetCryptoObjectType](#page-320-3) shall return the CryptoObjectType of the underlying CryptoObject this IOInterface points to. In case the underlying resource this IOInterface

<span id="page-91-3"></span>**[SWS\_CRYPT\_40950]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-320-4) [GetPayloadSize](#page-320-4) shall return size of the underlying CryptoObject's key-material this IOInterface points to in bytes. The interface shall return 0, if the container is empty.c

<span id="page-91-4"></span>**[SWS\_CRYPT\_40951]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-321-3) [GetPrimitiveId](#page-321-3) shall return the vendor specific [ara::crypto::CryptoAlgId](#page-307-3) of the underlying CryptoObject this IOInterface points to. If the underlying resource this IOInterface points to is empty, [kAlgIdUndefined](#page-333-4) shall be returned.c*[\(RS\\_CRYPTO\\_-](#page-18-0)*

<span id="page-91-5"></span>**[SWS\_CRYPT\_40952]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-321-4) [GetTypeRestriction](#page-321-4) shall return the CryptoObjectType that is allwed to be stored in the underlying resource this IOInterface points to. The interface shall return [kUnde-](#page-307-4)

• if this IOInterface points to a [Key Slot](#page-8-7) and the KeySlot's [mAllowContent-](#page-255-4)

92 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

• if this IOInterface points to a VolatileTrustedContainer.

[TypeChange](#page-255-4) flag is set to TRUE.

points to is empty, [kUndefined](#page-307-4) shall be returned.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

IOInterface has been opened, i.e., the IOInterface has been invalidated.

c*[\(RS\\_CRYPTO\\_02105,](#page-23-3) [RS\\_CRYPTO\\_02112,](#page-26-1) [RS\\_CRYPTO\\_02113\)](#page-26-2)*

[kAllowPrototypedOnly](#page-339-6) shall be returned.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*[CRYPTO\\_02004\)](#page-18-0)*

and the content may be empty.

*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*[02004\)](#page-18-0)*

[fined](#page-307-4)

<span id="page-92-1"></span>**[SWS\_CRYPT\_40953]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-321-5) [IsObjectExportable](#page-321-5) shall only return TRUE, if kAllowExport is set in the allowed usage flags of the CryptoObject stored in the underlying resource this IOInter-

<span id="page-92-2"></span>**[SWS\_CRYPT\_40954]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-322-2) [IsObjectSession](#page-322-2) shall return TRUE, if the CryptoObject stored in the underlying resource this IOInterface points to is volatile and cannot be persisted (session flag set). The interface shall return FALSE, if the underlying resource this IOInterface points to

<span id="page-92-3"></span>**[SWS\_CRYPT\_40955]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-323-4) [IsValid](#page-323-4) shall only return TRUE, if the underlying resource this IOInterface points to is a VolatileTrustedContainer or a KeySlot that has not been modified since this IOInterface has been obtained by calling [ara::crypto::keys::KeySlot::Open](#page-243-2) on the

<span id="page-92-4"></span>**[SWS\_CRYPT\_40956]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-322-3) [IsVolatile](#page-322-3) shall only return TRUE, if this IOInterface points to a VolatileTrusted-

<span id="page-92-5"></span>**[SWS\_CRYPT\_40957]**{DRAFT} dThe interface [ara::crypto::IOInterface::-](#page-323-5) [IsWritable](#page-323-5) shall only return TRUE, if this IOInterface points to a VolatileTrusted-Container or this IOInterface has been obtained by calling [ara::crypto::keys::-](#page-243-2)

The serialization format for exporting/importing is not yet standardized in AUTOSAR.

Therefore it is the responsibility of the platform vendor to adequately de-/serialize CryptoObjects including all relevant meta-data such that CryptoObjects can be transferred between adaptive machines (of the same vendor) without loss of information and func-

<span id="page-92-0"></span>**[SWS\_CRYPT\_04202]**{DRAFT} **Exporting secure objects** dThe function [ara::](#page-148-2) [crypto::cryp::CryptoProvider::ExportSecuredObject](#page-148-2) shall serialize the provided CryptoObject and apply the transformation specified by the provided SymmetricKeyWrapperCtx. The function shall return the serialized data as a vector of bytes

• [kIncompatibleObject](#page-310-3) if the object cannot be exported due to [ara::-](#page-133-3)

[crypto::cryp::CryptoObject::IsExportable](#page-133-3) returning FALSE.

93 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[KeySlot::Open](#page-243-2) with the writable flag set to TRUE.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

• is a [Key Slot](#page-8-7).

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

• is is empty.

tionality.

or

face points to.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

• is volatile but can be persisted.

Container.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

loaded KeySlot instance.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

• [kIncompleteArgState](#page-310-11) if the provided SymmetricKeyWrapperCtx is not fully

• [kIncompatibleObject](#page-310-3) if the flag kAllowKeyExporting of the [Symmetric Key](#page-9-7)

<span id="page-93-1"></span>**[SWS\_CRYPT\_04213]**{DRAFT} dThe function [ara::crypto::cryp::Crypto-](#page-148-3)[Provider::ExportSecuredObject](#page-148-3) shall serialize the CryptoObject contained in the storage location pointed to by the provided IOInterface after applying the transformation specified by the provided SymmetricKeyWrapperCtx. The function shall return

• [kEmptyContainer](#page-310-10) if the underlying resource this IOInterface points to is empty

• [kIncompleteArgState](#page-310-11) if the provided SymmetricKeyWrapperCtx is not fully

• [kIncompatibleObject](#page-310-3) if the flag kAllowKeyExporting of the [Symmetric Key](#page-9-7)

• [kModifiedResource](#page-309-10) if this IOInterface points to an instance of a KeySlot that

<span id="page-93-0"></span>**[SWS\_CRYPT\_04203]**{DRAFT} **Exporting public objects** dThe function [ara:-](#page-147-2) [:crypto::cryp::CryptoProvider::ExportPublicObject](#page-147-2) shall serialize the CryptoObject contained in the storage location pointed to by the provided IOInterface.

• [kEmptyContainer](#page-310-10) if the underlying resource this IOInterface points to is empty.

• [kUnexpectedValue](#page-310-12) if the underlying resource this IOInterface points contains

• [kModifiedResource](#page-309-10) if this IOInterface points to an instance of a KeySlot that

Both ExportSecuredObject interfaces can export internal objects in a secure manner. This allows exchanging cryptographic objects between platforms or different applica-

<span id="page-93-2"></span>**[SWS\_CRYPT\_40958]**{DRAFT} dThe function [ara::crypto::cryp::CryptoOb](#page-133-3)[ject::IsExportable](#page-133-3) shall only return TRUE, if kAllowExport is set in the allowed

94 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

set in the provided SymmetricKeyWrapperCtx is not set

has been modified after the IOInterface has been opened.

The function shall return the serialized data as a vector of bytes or

has been modified after the IOInterface has been opened.

set in the provided SymmetricKeyWrapperCtx is not set to TRUE

initialized.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

initialized

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

a RestrictedUseObject.

tions without exposing them to third parties.

usage flags of this CryptoObject.c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

the serialized data as a vector of bytes or

<span id="page-94-0"></span>**[SWS\_CRYPT\_04204]**{DRAFT} **Importing secure objects** dThe function [ara:-](#page-153-3) [:crypto::cryp::CryptoProvider::ImportSecuredObject](#page-153-3) shall unwrap securely serialized data provided by the application according to the specified SymmetricKeyWrapperCtx. The unwrapped CryptoObject shall be deserialized and saved to the persistent or volatile storage represented by the provided IOInterface. The function

• [kUnexpectedValue](#page-310-12) if the payload (serialized CryptoObject) contains invalid data (errors in the cipher-text or plain-text), or the unwrapping operation failed.

• [kBadObjectType](#page-310-13) if the contained CryptoObject does not match the provided

• [kIncompleteArgState](#page-310-11) if the provided SymmetricKeyWrapperCtx is not fully

• [kUsageViolation](#page-310-2) if the flag kAllowKeyImporting of the [Symmetric Key](#page-9-7) set

• [kInsufficientCapacity](#page-309-11) if the capacity of the underlying resource pointed to by the provided IOInterface is insufficient to hold the deserialized CryptoObject.

<span id="page-94-1"></span>**[SWS\_CRYPT\_04205]**{DRAFT} **Importing public objects** dThe function [ara::](#page-152-1) [crypto::cryp::CryptoProvider::ImportPublicObject](#page-152-1) shall deserialize the provided serialized data and save the contained CryptoObject to the persistent or volatile storage represented by the provided IOInterface. The function shall return

• [kUnexpectedValue](#page-310-12) if the payload (serialized CryptoObject and associated

• [kBadObjectType](#page-310-13) if the contained CryptoObject does not match the provided

• [kInsufficientCapacity](#page-309-11) if the capacity of the underlying resource pointed to by the provided IOInterface is insufficient to hold the deserialized CryptoObject.

Vulnerability notice: using the interface [ara::crypto::cryp::Crypto-](#page-152-1)[Provider::ImportPublicObject](#page-152-1) to import secret key-material without confi-

This is an obvious attack path and may compromise security of the whole platform. It is assumed that all parties involved in such a setup are aware of the risk and implement

95 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

• [kUnreservedResource](#page-309-12) if the IOInterface is not opened writable.

in the provided SymmetricKeyWrapperCtx is not set to TRUE.

• [kUnreservedResource](#page-309-12) if the IOInterface is not opened writable.

shall return

CryptoObjectType.

initialized.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

sufficient countermeasures.

meta-data) contains invalid data.

dentiality protection is strongly discouraged.

exptected CryptoObjectType.

<span id="page-95-1"></span>**[SWS\_CRYPT\_04207]**{DRAFT} dThe function [ara::crypto::cryp::Crypto-](#page-151-2)[Provider::GetPayloadStorageSize](#page-151-2) shall return the minimum required capacity of a KeySlot for storing a CryptoObject defined by the provided [ara::crypto::-](#page-307-3)

• [kUnknownIdentifier](#page-309-2) if the provided [ara::crypto::CryptoAlgId](#page-307-3) is unsupported or the provided [ara::crypto::CryptoAlgId](#page-307-3) equals [kUndefined](#page-307-4).

• [kIncompatibleArguments](#page-309-6) if the provided pair of [ara::crypto::Cryp](#page-307-3)[toAlgId](#page-307-3) and CryptoObjectType represents an unsupported combination.

<span id="page-95-2"></span>**[SWS\_CRYPT\_04208]**{DRAFT} dThe function [ara::crypto::cryp::Crypto-](#page-136-3)[Provider::AllocVolatileContainer](#page-136-3) shall allocate a volatile buffer with sufficient size to hold cryptographic data of the provided capacity and the meta-data associated with each CryptoObject. The function shall return an instance of VolatileTrustedContainer representing the allocated buffer or [kInsufficientResource](#page-309-13), if not

This type of containers could be used for execution of import operations described

<span id="page-95-4"></span>**[SWS\_CRYPT\_40959]**{DRAFT} dThe function [ara::crypto::cryp::Crypto-](#page-137-3)[Provider::AllocVolatileContainer](#page-137-3) shall allocate a volatile buffer with sufficient size to hold cryptographic data and the meta-data associated with each CryptoObject. The necessary size of cryptographic data shall be computed from the provided pair of [ara::crypto::CryptoAlgId](#page-307-3) and CryptoObjectType. The function shall return an instance of VolatileTrustedContainer representing the allocated buffer

• [kInsufficientResource](#page-309-13), if not enough volatile memory is available for allo-

• [kInvalidArgument](#page-309-4) if the provided pair of [ara::crypto::CryptoAlgId](#page-307-3) and

<span id="page-95-3"></span>**[SWS\_CRYPT\_04209]**{DRAFT} dThe [CryptoAPI](#page-8-1) shall document all importing or exporting by a logging mechanism. This information can be queried.c*[\(RS\\_CRYPTO\\_-](#page-18-0)*

The Key Storage Provider ([KSP](#page-7-5), namespace ara::crypto::keys) is responsible for secure (confidential and or authentic) storage of different type [Key Material](#page-8-3) (public, private, secret keys, or seeds) and other security critical cryptographic objects (digital

96 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

enough volatile memory is available for allocation.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

CryptoObjectType represents an unsupported combination.

[CryptoAlgId](#page-307-3) and CryptoObjectType. The function shall return

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

above.

or

*[02004\)](#page-18-0)*

cation

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-95-0"></span>**7.4.2 Key Storage Provider**

signatures, hash, [MAC](#page-7-6) HMAC tags). These cryptographic objects are represented as

[Key Slots](#page-8-7) used by application are defined by the integrator in the manifest via [Cryp-](#page-345-0)

<span id="page-96-0"></span>**[SWS\_CRYPT\_10000]**{DRAFT} dThe [FC Crypto](#page-7-0) shall provide access to the [Cryp](#page-345-0)[toKeySlot](#page-345-0)s for every [AdaptiveApplicationSwComponentType](#page-344-2). Every [Cryp](#page-345-0)[toKeySlot](#page-345-0) is represented by [RPortPrototype](#page-350-0) typed by [CryptoKeySlotInter-](#page-346-0)

Assignment of [CryptoKeySlot](#page-345-0)s to a [CryptoProvider](#page-347-0) is described in the manifest. So with the usage of a [RPortPrototype](#page-350-0) that is typed by a [CryptoKeySlotInter-](#page-346-0)

<span id="page-96-1"></span>**[SWS\_CRYPT\_10003]**{DRAFT} dThe [CryptoAPI](#page-8-1) shall provide a function to obtain [Crypto Provider](#page-8-4). With a call of [ara::crypto::cryp::CryptoContext::-](#page-130-3) [MyProvider](#page-130-3) the [FC Crypto](#page-7-0) provides the correspinding [Crypto Provider](#page-8-4) of a

The manifest contains separate deployment data for each [Process](#page-349-0). The class [Cryp](#page-347-1)[toKeySlotToPortPrototypeMapping](#page-347-1) defines the mapping between a [Process](#page-349-0), a [CryptoKeySlot](#page-345-0), and an [RPortPrototype](#page-350-0). Furthermore, the class [Crypto-](#page-348-1)[ProviderToPortPrototypeMapping](#page-348-1) defines the mapping between a [Process](#page-349-0), a [CryptoProvider](#page-347-0), and an [RPortPrototype](#page-350-0). Figure [7.7](#page-96-2) shows the relevant model

Application Design

Deployment

**Figure 7.7: Key deployment**

97 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoKeySlot + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

CryptoProviderInterface

«isOfType»

{redefines atpType}

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

<span id="page-96-2"></span>«instanceRef»

Identifiable

UploadablePackageElement CryptoProviderToPortPrototypeMapping

+requiredInterface 0..1

> Identifiable CryptoProvider

> > 0..1

ARElement

Documentation

+cryptoProviderDocumentation 0..1

ARElement AtpBlueprint AtpBlueprintable AtpType

PortInterface

+keySlot 0..\*

«atpSplitable»

+cryptoProvider

CryptoInterface

[CryptoKeySlotInterface](#page-346-0) and [CryptoKeySlotToPortPrototypeMapping](#page-347-1)

[face](#page-346-0) in application design.c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02305\)](#page-33-0)*

elements. Additional model elements and links are only shown for context.

[face](#page-346-0) the assignment to [CryptoProvider](#page-347-0) is established.

[Key Slot](#page-8-7).c*[\(RS\\_CRYPTO\\_02009\)](#page-22-2)*

UploadablePackageElement CryptoKeySlotToPortPrototypeMapping

Process + functionClusterAffiliation: String [0..1] + numberOfRestartAttempts: PositiveInteger [0..1]

+ preMapping: Boolean [0..1]

+process 0..1

+portPrototype 0..1

0..1

+portPrototype

«instanceRef»

AbstractExecutionContext

CryptoKeySlotInterface + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

> AbstractRequiredPortPrototype RPortPrototype

> > +keySlot 0..1

> > > +process 0..1

a [Key Slots](#page-8-7).

[toKeySlot](#page-345-0).

<span id="page-97-3"></span>**[SWS\_CRYPT\_10005]**{DRAFT} dThe [Key Slot](#page-8-7) shall be identified during runtime. The [CryptoAPI](#page-8-1) provides an interface with a call to [ara::crypto::keys::-](#page-246-3) [KeyStorageProvider::LoadKeySlot](#page-246-3) to support this. The interface needs an ara::core::InstanceSpecifier as an input parameter. Here, ara::core:- :InstanceSpecifier represents a path to [RPortPrototype](#page-350-0) mapped to needed

[CryptoAPI](#page-8-1) consumers work with logically single [KSP](#page-7-5) that is used for access to all cryptographic objects independently from their physical hosting on the [ECU](#page-6-2). However, from the stack supplier point of view, each [HSM](#page-7-8) may support own back-end [KSP](#page-7-5) responsible for access control to internally stored cryptographic objects. All back-end

<span id="page-97-1"></span>**[SWS\_CRYPT\_10004]**{DRAFT} dThe [FC Crypto](#page-7-0) shall ensure confidentiality and authenticity of processed and stored objects with a correct [KSP](#page-7-5) implementation (similar to Classic Platform). Thus, its implementation shall be isolated from the consumers' code space.c*[\(RS\\_CRYPTO\\_02008,](#page-22-3) [RS\\_CRYPTO\\_02009,](#page-22-2) [RS\\_CRYPTO\\_02106\)](#page-23-4)*

2. Certificate Management Provider API completely (namespace crypto::x509).

3. Key Material Generation, Secured Export, Public/Secured Import and auxiliary API (via methods of crypto::cryp::CryptoProvider interface). These methods represent all actions that need implementation of cryptographic transformations of keys. The usage of [HSM](#page-7-8) is implemented in hardware and thus may not support

4. Generic serialization of public cryptographic objects (via crypto::Serializable interface). Taking into account the deep dependence of 3rd category of the "Key Management" sub-API from other cryptographic functionality, possibility to reuse some functional blocks (including mechanisms of access control to [Key Mate](#page-8-3)[rial](#page-8-3) in [HSM](#page-7-8) realms), there is no practical sense to separate this sub-API from

Key Storage & Certificate Management are realized by separated interfaces, because they can be implemented completely independent. This allows to combine both pro-

<span id="page-97-2"></span>**[SWS\_CRYPT\_10200]**{DRAFT} dThe [CryptoAPI](#page-8-1) shall provide an interfaces [ara::crypto::Serializable::ExportPublicly](#page-330-2), [ara::crypto::Serial](#page-330-3)[izable::ExportPublicly](#page-330-3) for exporting of any public (by nature) objects, where additional integrity or confidentiality protection are not needed.c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

98 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[KSP](#page-7-5) are hidden from the consumers (under public [CryptoAPI](#page-8-1)).

The "Key Management" functionality is split into four parts:

all APIs as software solutions would.

[Crypto Provider](#page-8-4) [API](#page-6-1).

vided by different vendors.

<span id="page-97-0"></span>**7.4.2.1 Serializable interface**

1. Key Storage Provider API (namespace crypto::keys).

[CryptoKeySlot](#page-345-0).c*[\(RS\\_CRYPTO\\_02405\)](#page-39-1)*

Interfaces of all public (non-confidential) cryptographic objects and certificates that principally support serialization in plain (non-encrypted and non-authenticated) form

Key Generation is the process of generating cryptographic keys. There are two types

1. Symmetric Algorithms: A symmetric system consists of a key, which is shared

<span id="page-98-3"></span>**[SWS\_CRYPT\_10300]**{DRAFT} **Symmetric cryptography** dThe [FC Crypto](#page-7-0)

<span id="page-98-4"></span>**[SWS\_CRYPT\_10301]**{DRAFT} dThe [FC Crypto](#page-7-0) shall allocate a new [Sym](#page-9-7)[metric Key](#page-9-7) object by a call of function [ara::crypto::cryp::Crypto-](#page-150-3)[Provider::GenerateSymmetricKey](#page-150-3) and fill it by a new randomly generated

• [kUnknownIdentifier](#page-309-2) error, if the [ara::crypto::CryptoAlgId](#page-307-3) has

• [kIncompatibleArguments](#page-309-6) error, if [allowedUsage](#page-150-6) is incompatible with

target algorithm specified by [ara::crypto::CryptoAlgId](#page-307-3).

shall support asymmetric cryptography.c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*.

shared for both private and public keys.c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

2. Asymmetric Algorithms: Asymmetric systems consist of public and private key, which are generated. The public key is used for encryption, key encapsulation, or signature verification. The private key is used for decryption, key encapsulation,

<span id="page-98-5"></span>**[SWS\_CRYPT\_10303]**{DRAFT} **Asymmetric cryptography** dThe [FC Crypto](#page-7-0)

<span id="page-98-6"></span>**[SWS\_CRYPT\_10304]**{DRAFT} dThe [FC Crypto](#page-7-0) shall support the [Asymmet](#page-8-13)[ric Key](#page-8-13) generation. The [CryptoAPI](#page-8-1) provide such functionality. The private key is generated by calling [ara::crypto::cryp::CryptoProvider::Gen-](#page-149-1)

<span id="page-98-1"></span>**[SWS\_CRYPT\_10305]**{DRAFT} dThe corresponding public key can be obtained from a private key object by [ara::crypto::cryp::PrivateKey::GetPub-](#page-193-2)

<span id="page-98-2"></span>**[SWS\_CRYPT\_10306]**{DRAFT} dAs private and public key are tightly coupled which each other, they should have the same [COUID](#page-6-4). A common [COUID](#page-6-4) shall be

[licKey](#page-193-2). This function is part of the [CryptoAPI](#page-8-1).c*[\(RS\\_CRYPTO\\_02002\)](#page-18-1)*

99 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

are derived from the [ara::crypto::Serializable](#page-314-4) interface.

of Key Generation based on the used cryptographic algorithms:

<span id="page-98-0"></span>**7.4.2.2 Key Generation**

between the different parties.

value. The function shall return

an unsupported value.

key exchange, or digital signature calculation.

[eratePrivateKey](#page-149-1).c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*

c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*.

Actually, this interface provides only one serialization method [formatId](#page-330-4).

shall support symmetric cryptography.c*[\(RS\\_CRYPTO\\_02101\)](#page-22-1)*.

<span id="page-99-0"></span>**7.4.2.3 Exporting and Importing of Key Material**

contexts contains two building blocks:

setup the correct context.c*[\(RS\\_CRYPTO\\_02105\)](#page-23-3)*

<span id="page-99-1"></span>**7.4.3 Certificate handling (X.509 Provider)**

• The encryption algorithm

• The decryption algorithm

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

[7.4.1.13.](#page-90-1)

Exporting of [Key Material](#page-8-3) is sometimes necessary. This is useful during the setup of communication channels, for example. Importing [Key Material](#page-8-3) is also important for a later use. Export and Import facilities of [Crypto Provider](#page-8-4) are described in

Another use case to export and import [Key Material](#page-8-3) is the confidential delivery of [Symmetric Keys](#page-9-7), e.g., transport keys. This technique is called data encapsulation mechanism and provides a "crypto envelope" or "digital envelope" that protects the secrecy and integrity of data using symmetric-key cryptographic techniques concept. The [FC Crypto](#page-7-0) provides two contexts, [ara::crypto::cryp::KeyAgreementPriva](#page-116-7)[teCtx](#page-116-7) and [ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6), which implements the data encapsulation mechanism. Additionally, it is possible to assure nonrepudiation by adding a digital signature. This is provided via the [ara::crypto::](#page-116-5) [cryp::HashFunctionCtx](#page-116-5) and [ara::crypto::cryp::SignerPrivateCtx](#page-120-5). All

<span id="page-99-4"></span>**[SWS\_CRYPT\_10403]**{DRAFT} dThe [FC Crypto](#page-7-0) shall provide private key agreement functionality by a specific context. This context is the [ara::crypto::cryp::KeyA](#page-116-7)[greementPrivateCtx](#page-116-7). The [CryptoAPI](#page-8-1) generates this context via an interface. This interface needs an identifier of the target key-agreement cryptographic algorithm to

<span id="page-99-2"></span>**[SWS\_CRYPT\_10401]**{DRAFT} dKey agreement private context shall provide function-

<span id="page-99-3"></span>**[SWS\_CRYPT\_10402]**{DRAFT} dKey agreement private context shall provide function-

[X.509](#page-8-5) Certificate Management Provider ([X.509 Provider](#page-9-3)) is responsible for [X.-](#page-8-5) [509](#page-8-5) certificates parsing, verification, authentic storage and local searching by different attributes. In addition, [X.509 Provider](#page-9-3) is responsible for storage, management, and processing of Certificate Revocation Lists ([CRLs](#page-6-3)) and Delta [CRLs](#page-6-3). The [X.509](#page-9-3) [Provider](#page-9-3) supports the preparation of requests, responses, and parsing according to

<span id="page-99-5"></span>**[SWS\_CRYPT\_20000]**{DRAFT} d[FC Crypto](#page-7-0) supports only a single instance of the [ara::crypto::x509::X509Provider](#page-260-3). As the [X.509 Provider](#page-9-3) is completely

100 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ality to produce a common secret seed [ara::crypto::cryp::SecretSeed](#page-118-6).

ality to produce a common symmetric key.c*[\(RS\\_CRYPTO\\_02103\)](#page-23-1)*

the Online Certificate Status Protocol ([OCSP](#page-7-9)) as defined in [\[30\]](#page-12-1) and [\[31\]](#page-12-2).

independent from [ara::crypto::cryp::CryptoProvider](#page-114-4) and [ara::crypto:-](#page-240-5) [:keys::KeyStorageProvider](#page-240-5) implementation details, it is possible that different vendors provide [X.509 Provider](#page-9-3) and [Crypto Provider](#page-8-4) / [Key Storage](#page-9-0) [Provider](#page-9-0). Therefore, the standardized [CryptoAPI](#page-8-1) guarantees interoperability between these independent building blocks. Applications or [Functional Clusters](#page-8-0) can access certificates by [CryptoCertificateInterface](#page-344-1), which is provided by

Any [FC Crypto](#page-7-0) implementation shall include a single [X.509 Provider](#page-9-3). Responsibility of this provider is the support of Public Key Infrastructure ([PKI](#page-7-2)) as defined in [\[32\]](#page-12-3).

1. Storages of certificates, certification signing requests ([CSRs](#page-6-7)), and certificate re-

2. Complete parsing of [X.509](#page-8-5) certificates and certificate signing requests ([CSR](#page-6-7)).

3. Encoding of all public components of certificate signing requests (e.g. Distin-

4. Verification of certificates and certification chains (according to current set of

7. Automatic building of the trust chains according to saved certificates, [CRLs](#page-6-3), and

<span id="page-100-0"></span>**[SWS\_CRYPT\_20001]**{DRAFT} dThe [CryptoAPI](#page-8-1) provides a secure local access to specific information. The minimal information, which shall be accessable, are the specific system name, the private key, which is associated with the caller, the name of the [CA](#page-6-8), which is used as a trust authority, and the [ara::crypto::x509::-](#page-259-4) [X509PublicKeyInfo](#page-259-4) (or a fingerprint of the public key where a self-certified version

<span id="page-100-1"></span>**[SWS\_CRYPT\_20002]**{DRAFT} dThe [ara::crypto::x509::X509Provider](#page-260-3) shall store and provide the root [ara::crypto::x509::Certificate](#page-258-4) and all needed [CAs](#page-6-8) along the [certification path](#page-8-14), together with the reference to the corresponding public and private keys, which are handled by the [ara::crypto::keys::-](#page-240-5) [KeyStorageProvider](#page-240-5). All elements, which are relevant for the [certification](#page-8-14) [path](#page-8-14), shall be stored with local access either hard-coded into the software or in a persistent and tamper-proof manner. The decision how to store the elements is based

• Updatability of certificates: When certificates shall be exchangeable or revocable, then these are stored in a volatile but persistent storage. Fixed certificates, which

101 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

stay forever for example, can be stored hard-coded.

6. Search of certificates in local storage based on different parameters.

A [PKI](#page-7-2) contains a root certificate and one or many certificates. Main feature are:

[X.509 Provider](#page-9-3).c*[\(RS\\_CRYPTO\\_02307\)](#page-37-2)*

guished Names and [X.509](#page-8-5) Extensions).

5. Trust management of the stored certificates.

is available elsewhere).c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

vocation lists ([CRLs](#page-6-3)).

trusted certificates).

trust configuration.

on:

• Use case specific: An application or [Functional Cluster](#page-8-0) can have preconfigured certificates, which are stored along side the configuration, e.g. in

<span id="page-101-0"></span>**[SWS\_CRYPT\_20003]**{DRAFT} dThe [FC Crypto](#page-7-0) shall provide all cryptographic algorithms to generate, validate, and process certificates, which are used in the system. Depending on the certificate the [X.509 Provider](#page-9-3) uses the corresponding [Crypto Provider](#page-8-4). However, the [X.509 Provider](#page-9-3) can either directly access the cryptographic algorithm or use the exposed interfaces provided by the [CryptoAPI](#page-8-1).c

<span id="page-101-1"></span>**[SWS\_CRYPT\_20004]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall support [ASN.1](#page-6-9) parsing. Thus it provides an [ASN.1](#page-6-9) parser to read the specific syntax of [X.509](#page-8-5) certificates. Typical [X.509](#page-8-5) certificates must follow the definition given in [\[32\]](#page-12-3) and [\[33,](#page-12-4) RFC 5280]:

(b) [ara::crypto::x509::Certificate::SerialNumber](#page-266-3)

i. [ara::crypto::x509::Certificate::StartTime](#page-266-5)

Theses certificates are described by [CryptoServiceCertificate](#page-348-2) with all ele-

102 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ii. [ara::crypto::x509::Certificate::EndTime](#page-264-3)

(f) [ara::crypto::x509::BasicCertInfo::SubjectDn](#page-263-3)

(d) [ara::crypto::x509::Certificate::IssuerDn](#page-266-4)

ARXML.

1. Certificate

(a) Version Number

(e) Validity period

(c) Signature Algorithm ID

(g) Subject Public Key Info

(j) Extensions (optional)

2. Certificate Signature Algorithm

3. Certificate Signature

ments.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

i. Public Key Algorithm

(h) Issuer Unique Identifier (optional)

(i) Subject Unique Identifier (optional)

ii. Subject Public Key

• Project specific

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*[\(RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_CRYPTO\\_02306\)](#page-33-1)*

The [X.509 Provider](#page-9-3) parses certificates when an application or [Functional](#page-8-0) [Cluster](#page-8-0) uses the [CryptoAPI](#page-8-1) interfaces for importing, storing, or verifying of [CSRs](#page-6-7) and certificates. This can be problematic when cross-certification or cross-signing is used. Cross-certification allows to trust one entity in another [PKI](#page-7-2). Here, one part of the [PKI](#page-7-2) tree signs a part of another [PKI](#page-7-2) tree and vice verse. The [X.509 Provider](#page-9-3) shall handle this cross-signing in a correct manner, transparent for the application or

<span id="page-102-0"></span>**[SWS\_CRYPT\_20005]**{DRAFT} **Freedom of interference during update** dIt must be possible to regularly update any key pair of certificates, which are part of a [PKI](#page-7-2) tree, without affecting any other key pair of related certificates, which can be also part of the same [PKI](#page-7-2) tree or part of an independent tree.c*[\(RS\\_CRYPTO\\_02112,](#page-26-1) [RS\\_CRYPTO\\_-](#page-33-1)*

<span id="page-102-1"></span>**[SWS\_CRYPT\_20006]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall generate certificates, so called self-signed certificates, and [CSRs](#page-6-7) based on standardized cryptographic algorithms. A specific algorithm can be chosen by the application or the [Functional](#page-8-0) [Cluster](#page-8-0) in the generation call. It shall be ensured that the [Crypto Provider](#page-8-4) exposes the needed algorithms. During the [CSR](#page-6-7) generation a key pair, public and private key, is generated as well. These keys are stored, by the [Key Storage Provider](#page-9-0). Therefore, the [X.509 Provider](#page-9-3) shall use either internally or via exposed interfaces the functionality of the [Key Storage Provider](#page-9-0) to create, store, and manage the

1. "Persistent" storage is dedicated for [X.509](#page-8-5) artifacts that should survive after [ECU](#page-6-2)

2. "Volatile" (or "Session") is dedicated for [X.509](#page-8-5) artifacts, that are valuable only in scope of current session of an application or [Functional Cluster](#page-8-0), importing

<span id="page-102-2"></span>**[SWS\_CRYPT\_20007]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall store issued certifi-

<span id="page-102-3"></span>**[SWS\_CRYPT\_20009]**{DRAFT} dWhen a certificates expires, the [X.509 Provider](#page-9-3) shall replace the certificate with a new certificate. Additionally, the [X.509 Provider](#page-9-3) may add the certificate on revocation list. The [X.509 Provider](#page-9-3) shall update the

<span id="page-102-4"></span>**[SWS\_CRYPT\_20010]**{DRAFT} d[X.509 Provider](#page-9-3) implementation shall require especial capability "Trust Master" from applications that will set specific certificate as a root of trust [ara::crypto::x509::X509Provider::SetAsRootOfTrust](#page-286-3).c*[\(RS\\_-](#page-33-1)*

<span id="page-102-5"></span>**[SWS\_CRYPT\_20011]**{DRAFT} d[X.509 Provider](#page-9-3) shall support the Proof-Of-

103 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[X.509 Provider](#page-9-3) supports two variants of long-term storage types:

[Functional Cluster](#page-8-0).

keys.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

restart / shutdown.

*[CRYPTO\\_02306\)](#page-33-1)*

these artifacts to the storage.

cates in a persistent manner.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

internal state to reflect this change.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

Possession (POP) of the private key.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*[02306\)](#page-33-1)*

<span id="page-103-4"></span>**[SWS\_CRYPT\_40943]**{DRAFT} dThe functions [ara::crypto::x509::-](#page-288-2) [X509Provider::ParseCustomCertExtensions](#page-288-2), [ara::crypto::x509:-](#page-288-3) [:X509Provider::ParseCustomCertExtensions](#page-288-3) shall parse the extension identified by the parameter oid of the provided Certificate and call the functions of the provided callback class customExtensionsParser in the order of occurence of the ASN.1 elements in the parsed certificate. If the parameter oid is not given, then

• If the parameter oid is given but the certificate does not contain an extension with the given oid, then ParseCustomCertExtensions shall return CryptoErrorDo-

• If a function of the callback class customExtensionsParser returns any error, then ParseCustomCertExtensions shall stop parsing the certificate and return Crypto-

<span id="page-103-1"></span>**[SWS\_CRYPT\_20301]**{DRAFT} dThe [X.509 Provider](#page-9-3) produces the Certificate Signing Request by [ara::crypto::x509::X509Provider::CreateCertSign-](#page-276-2)[Request](#page-276-2). This is done in a specific context, which needs an identifier of the target asymmetric cryptographic algorithm and the corresponding public-private key pair. The [ara::crypto::x509::CertSignRequest](#page-258-5)(CSR) is signed by the private key and contains the public key.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)* The identification of the used algorithm

The [X.509 Provider](#page-9-3) delegates the [CSR](#page-6-7) self-signature creation to the corresponding context, which is also responsible for processing of the correspondent private key.

<span id="page-103-2"></span>**[SWS\_CRYPT\_20302]**{DRAFT} d[X.509 Provider](#page-9-3) shall encode all metainformation ([Distinguished name](#page-8-15) and [X.509](#page-8-5) Extensions). This meta-information is added during the [CSR](#page-6-7) generation to the [CSR](#page-6-7) before the signature is generated. The [Distinguished name](#page-8-15) and [X.509](#page-8-5) Extensions, can be either global or locally defined. The specific context is given either during the interface call (locally defined) or specified in the configuration (global). However, the specific local settings shall overwrite the global ones during the [CSR](#page-6-7) generation. If no meta-information is

<span id="page-103-3"></span>**[SWS\_CRYPT\_20303]**{DRAFT} dAll meta-information shall be encoded according to the [X.509](#page-8-5) specification (as given in [\[32\]](#page-12-3), [\[34\]](#page-12-5), [\[35\]](#page-12-6), [\[36\]](#page-12-7), [\[37\]](#page-12-8), [\[38\]](#page-12-9), and [\[2\]](#page-10-3)).c*[\(RS\\_-](#page-33-1)*

1. "New" - the [CSR](#page-6-7) is created, but is not yet sent to the Certification Authority ([CA](#page-6-8)).

104 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

provided, the global ones shall be used as default.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

ParseCustomCertExtensions shall parse all extensions of the certificate.

main::kUnexpectedValue.

ErrorDomain::kRuntimeFault.

<span id="page-103-0"></span>**7.4.3.1 Certificate Signing Request**

is done by the common name, as specified in [7.5.](#page-110-0)

[X.509 Provider](#page-9-3) distinguishes three states of a [CSR](#page-6-7):

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*[CRYPTO\\_02306\)](#page-33-1)*

2. "Pending" - the [CSR](#page-6-7) was already sent to the [CA](#page-6-8), but the internal was not yet

3. "Retrieved" - the [CSR](#page-6-7) was returned from the [CA](#page-6-8), and is either processed or the

When a signed [CSR](#page-6-7) is retrieved, the [X.509 Provider](#page-9-3) will import the [CSR](#page-6-7) and starts

<span id="page-104-1"></span>**[SWS\_CRYPT\_20304]**{DRAFT} dEach [CSR](#page-6-7) is an artifact produced by the [X.509](#page-9-3) [Provider](#page-9-3) and is stored locally. The [CryptoAPI](#page-8-1) provides an interface to allow an application or [Functional Cluster](#page-8-0) to trigger the storing.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-104-2"></span>**[SWS\_CRYPT\_20601]**{DRAFT}**Importing / Installation** dThe [X.509 Provider](#page-9-3) provides a mechanism for applications or [Functional Clusters](#page-8-0) to import [ara::](#page-281-2) [crypto::x509::X509Provider::Import](#page-281-2) or install certificates, parts of [certi-](#page-8-14)

This allows the user to integrate certificates into the system, especially when these are generated outside the system itself. Therefore, the [CryptoAPI](#page-8-1) provides an interface to import certificates. This interface can be configured during the integration phase by using the [PortInterface](#page-349-1), as shown in [7.8,](#page-105-3) or the specific API call. When a certificate is imported, the [X.509 Provider](#page-9-3) validates the certificate or the [certi](#page-8-14)[fication paths](#page-8-14) with the corresponding [PKI](#page-7-2). Additionally, the [X.509 Provider](#page-9-3) checks if all [Distinguished names](#page-8-15) and [X.509](#page-8-5) Extensions are matching the preconfigured meta-information (global information) or specified ones (local information). Specific meta-information is provided by the application or [Functional Cluster](#page-8-0) via the interface call. If no specific meta-information is provided, the global ones are used as default. Importing can be done either via a file, which is stored on the system, or as an [ASN.1](#page-6-9) encoded information directly. If an internal error occurred or the internal

<span id="page-104-3"></span>**[SWS\_CRYPT\_20602]**{DRAFT} **Exporting** dThe [X.509 Provider](#page-9-3) exports a certificate, a bundle of certificates, a part of a [certification path](#page-8-14), or a full [certi](#page-8-14)[fication path](#page-8-14). The private key of the corresponding export is not included in the

The export is done in [ASN.1](#page-6-9) encoding according to [X.509](#page-8-5) standard. The application or [Functional Cluster](#page-8-0) can define the certificate format, such as [BER](#page-6-10), [DER](#page-6-11), or [PEM](#page-7-17), and specify if the export shall be stored as file or provided directly. The used meta-information, [Distinguished name](#page-8-15) and [X.509](#page-8-5) Extension, ca be provided locally during the export, or provided globally, as configured. However, the local ones will overwrite the global ones. If no meta-information is given, the global ones are used as default. Revoked certificated are not exported. In this case or the exporting cannot be done, either an internal error occurred or the internal policy prohibits it, the caller will

105 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[fication paths](#page-8-14), or full [certification paths](#page-8-14).c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

policy prohibits the importing, the caller will be informed by an error.

updated. Either the [CSR](#page-6-7) was not returned or was not processed.

processing was not started yet.

the processing.

<span id="page-104-0"></span>**7.4.3.2 Using Certificates**

export.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

be informed by an error.

<span id="page-105-0"></span>**[SWS\_CRYPT\_20603]**{DRAFT} **Getting or Querying** dWhen an application or a [Functional Cluster](#page-8-0) needs a specific certificate, it can either use a configured one (this is provided via the [CryptoCertificateInterface](#page-344-1) ) or can get a certificate via the [X.509 Provider](#page-9-3) mechanism. If the user knows, which certificate it wnts to access, it can do this by providing the direct handle or the [COUID](#page-6-4). However, it occurs that the user does not know exactly which certificate is needed. Therefore, the [X.509](#page-9-3) [Provider](#page-9-3) allows to query the certificate. The application or [Functional Cluster](#page-8-0) then can provide either certificate information, such as [certificate serial num](#page-8-16)[ber](#page-8-16) or issuer, the meta-information, part of the meta-information, the environment the certificate is used for (e.g., [IPsec](#page-7-18) or [TLS](#page-7-19)), or provide parts of the [certification](#page-8-14) [path](#page-8-14). In this case the [X.509 Provider](#page-9-3) provides a list of all matching certificates [ara::crypto::x509::BasicCertInfo](#page-257-4) or an error, when no matching certificate was found or the caller has not the corresponding access rights for the found certifi-

<span id="page-105-1"></span>**[SWS\_CRYPT\_40912]**{DRAFT} **Querying with wildcards** dWhen an instance of class [ara::crypto::x509::X509DN](#page-259-5) is created all attributes of this instance shall be none-initialized. None-initialized attributes shall serve as wildcards.c*[\(RS\\_CRYPTO\\_-](#page-33-1)*

<span id="page-105-2"></span>**[SWS\_CRYPT\_40913]**{DRAFT} **Sets of certificates** dThe function [ara::crypto:-](#page-279-3) [:x509::X509Provider::FindCertByDn](#page-279-3) shall provide a set of all certificates that match the attributes of parameter subjectDn. The function findCertByDn shall ignore none-initialized attributes of parameter subjectDn for the search for certificates.c*[\(RS\\_-](#page-33-1)*

Figure [7.8](#page-105-3) shows the model elements that are relevant for the deployment of certifi-

ApplicationDesign

Deployment

«isOfType»

CryptoCertificateToCryptoKeySlotMapping

**Figure 7.8: Certificate deployment**

106 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-105-3"></span>AbstractExecutionContext Process

Identifiable

+cryptoCertificate

0..\*

CryptoCertificate

0..1

+cryptoCertificate

+process 0..1

+ isPrivate: Boolean [0..1]

AbstractRequiredPortPrototype RPortPrototype

CryptoCertificateInterface + isPrivate: Boolean [0..1] + writeAccess: Boolean [0..1]

UploadablePackageElement CryptoCertificateToPortPrototypeMapping + writeAccess: Boolean [0..1]

CryptoKeySlot + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

+requiredInterface 0..1

{redefines atpType}

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

+certificateToKeySlotMapping 0..\*

+cryptoKeySlot 0..2

«atpSplitable»

Identifiable

«atpSplitable»

PortInterface

CryptoInterface

ARElement AtpBlueprint AtpBlueprintable AtpType

«atpSplitable»

+keySlot 0..\*

Identifiable CryptoProvider

NonOsModuleInstantiation CryptoModuleInstantiation

+cryptoProvider 0..\*

«atpSplitable»

cates.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*[02306\)](#page-33-1)*

cates.

*[CRYPTO\\_02306\)](#page-33-1)*

«instanceRef»

+cryptoCertificate 0..1

+portPrototype 0..1

<span id="page-106-0"></span>**[SWS\_CRYPT\_20611]**{DRAFT} **Validation of [certification path](#page-8-14)** dWhen a certificate is installed, the whole certificate chain must be validated based on the whole tree path up to the root certificate (e.g., vehicle root) by [ara::crypto::x509::-](#page-274-3) [X509Provider::CheckCertStatus](#page-274-3), [ara::crypto::x509::X509Provider:-](#page-274-4) [:CheckCertStatus](#page-274-4), [ara::crypto::x509::X509Provider::CountCertsIn-](#page-276-3)[Chain](#page-276-3), [ara::crypto::x509::X509Provider::ParseCertChain](#page-282-2), [ara::](#page-283-1) [crypto::x509::X509Provider::ParseCertChain](#page-283-1), [ara::crypto::x509:-](#page-287-2) [:X509Provider::VerifyCertChain](#page-287-2). Only certificates, which are not root

Root certificates are not checked, because these are the trust anchors of the system. Because root certificates play this special role, root certificate shall be stored in a tamper proof manner to avoid malicious manipulation. How this is done is not part of

<span id="page-106-1"></span>**[SWS\_CRYPT\_20612]**{DRAFT} dSupporting a full certificate life-cycle, the [FC](#page-7-0) [Crypto](#page-7-0) provides functionality to generate certificate signing request, where the needed encoding (i.e., [DER](#page-6-11) or [PEM](#page-7-17)) can be specified and the correct setting is ensured. The [CryptoAPI](#page-8-1) provides this interface for CSR generation. Additionally, the [CryptoAPI](#page-8-1) offers the specific interfaces to generate certificates and certificate chains,

The [PKI](#page-7-2) contains the certificates of the vehicle side, i.e. all certificates or artifacts that are part of the vehicle. It is structured based on functions on the [CA](#page-6-8) level (level 2) and on distributed issuers on the Sub-CA level (level 3). The top level is defined by the vehicle root certificate, which is provided by every OEM and serves as a trust anchor. Also [X.509 Provider](#page-9-3) may keep root certificates of 3rd party trusted [CAs](#page-6-8) in order to

<span id="page-106-2"></span>**[SWS\_CRYPT\_20613]**{DRAFT} dThe [FC Crypto](#page-7-0) allows to encode and decode [ASN.1](#page-6-9)-based standard formats (like [\[39,](#page-12-10) PKCS#8], [\[40,](#page-12-11) PKCS#12]), as specified in [\[41,](#page-12-12) X.680], [\[42,](#page-12-13) X.682], and [\[43,](#page-12-14) X.683]. The [CryptoAPI](#page-8-1) allows an application or

<span id="page-106-3"></span>**[SWS\_CRYPT\_20614]**{DRAFT} dThe [CryptoAPI](#page-8-1) provide all required [X.509](#page-8-5) functionality related with access to the certification target private key (used for signature of own certificate request, via top-level context interface). The target private key can have a type different from signature (e.g., decryption or key-agreement). This is specified by the connection between [CryptoCertificate](#page-344-3) and [CryptoKeySlot](#page-345-0). This connection is done by a mapping.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)* The mapping is provided by

<span id="page-106-4"></span>**[SWS\_CRYPT\_20615]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall verify self-signed certificates besides [PKI](#page-7-2) based signatures. The [CryptoAPI](#page-8-1) provides methods to specify the certificate and the used cryptographic algorithm. Based on the algorithm the [X.-](#page-9-3) [509 Provider](#page-9-3) compares the given signature with the calculated one. If both are matching, the certificate is valid. Otherwise, the [X.509 Provider](#page-9-3) will return an er-

107 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[Functional Cluster](#page-8-0) to select the encoding.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

[CryptoCertificateToCryptoKeySlotMapping](#page-345-1) as shown in [7.8.](#page-105-3)

which can then be used by other protocols, i.e., [IKE](#page-7-20).c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

certificates, are checked.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

communicate with external service providers.

ror.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

this standard.

<span id="page-107-1"></span>**[SWS\_CRYPT\_20616]**{DRAFT} dThe access to the [PKI](#page-7-2)-client's private key shall be used only internally and indirectly via the [X.509 Provider](#page-9-3) interface. The private key

<span id="page-107-2"></span>**[SWS\_CRYPT\_20617]**{DRAFT} d[X.509 Provider](#page-9-3) is using the base cryptographic functions provided by the [Crypto Provider](#page-8-4). [CryptoAPI](#page-8-1) provides related functions to store, retrieve, enumerate, verify, and use the information stored in the certificates.c

<span id="page-107-3"></span>**[SWS\_CRYPT\_20618]**{DRAFT} dIn the [CryptoAPI](#page-8-1) context, the certificate store is protected from unauthorized access and tampering. This can be done by cryptographic mechanism, such as providing an [MAC](#page-7-6), or by storing the certificates in a secure storage,

<span id="page-107-4"></span>**[SWS\_CRYPT\_20619]**{DRAFT} dDuring the initialization of the FC Crypto, all needed steps for service instantiation is done. This includes importing a root [CA](#page-6-8) public key, setting up the [certification path](#page-8-14) with all public keys along the path, checking the revocation status of certificates, updating the X.509 Provider internal management structure with certificate status, and the certificate ecosystem.c*[\(RS\\_CRYPTO\\_-](#page-33-1)*

The [X.509 Provider](#page-9-3) supports the revocation of certificates. This is done by using standard mechanism, such as certificate revocation lists ([CRLs](#page-6-3)) and certificate trust lists ([CTLs](#page-6-12)). The [X.509 Provider](#page-9-3) is the organizational part of the [FC Crypto](#page-7-0), which handles and stores during run-time these [CRLs](#page-6-3) and [CTLs](#page-6-12). The [CryptoAPI](#page-8-1) provides interfaces, which allow application and [Functional Clusters](#page-8-0) to import,

<span id="page-107-5"></span>**[SWS\_CRYPT\_20901]**{DRAFT} **[CRL](#page-6-3) and [CTL](#page-6-12) usage** dThe [X.509 Provider](#page-9-3) shall support [CRL](#page-6-3) and [CTL](#page-6-12). The format of [CRL](#page-6-3) and [CTL](#page-6-12) are defined in [\[33,](#page-12-4) RFC 5280], [\[44,](#page-12-15) RFC 6518], [\[45,](#page-13-1) RFC 8398], and [\[46,](#page-13-2) RFC 8399] and is not part of this standard. The [X.509 Provider](#page-9-3) can store the CRL and the CTL in an own internal used structure. However, the [X.509 Provider](#page-9-3) can also use the provided information to update the corresponding elements. The update can be either the deletion of the element or

[CRL](#page-6-3) is a list of digital certificates that have been revoked before their expiration date was reached. This list contains all the serial numbers of the revoked certificates and

<span id="page-107-6"></span>**[SWS\_CRYPT\_20902]**{DRAFT} dGiven in [\[33\]](#page-12-4) the [CRL](#page-6-3) can contain two different states:

108 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

setting a mark that the element was revoked.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

1. Revoked: certificates that are irreversibly revoked.

2. Hold: certificates that are marked as temporally invalid.

will never leave the boundary of the [FC Crypto](#page-7-0).c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*[02306\)](#page-33-1)*

such as a [TPM](#page-8-17).c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-107-0"></span>**7.4.3.3 Revocation of certificates**

export, and manage these lists.

the revoked data.

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

[CryptoAPI](#page-8-1) shall provide two ways to get [CRL](#page-6-3):

vided via an application or [Functional Cluster](#page-8-0).

mode to get and update [CRL](#page-6-3).c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

[Provider](#page-9-3).

[toAPI](#page-8-1).c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

internally.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

(online mode):

1. Offline: An application or [Functional Cluster](#page-8-0) provides a [CRL](#page-6-3) to the [X.509](#page-9-3)

2. Online: [X.509 Provider](#page-9-3) opens a secure channel to a backend system. After a successful established connection, the [X.509 Provider](#page-9-3) gets the matching [CRL](#page-6-3). The location of the specific backend system can either configured or pro-

<span id="page-108-0"></span>**[SWS\_CRYPT\_20903]**{DRAFT} **Import** dThe [X.509 Provider](#page-9-3) allows to import [ara::crypto::x509::X509Provider::ImportCrl](#page-281-3) and update the [CRL](#page-6-3). These [CRL](#page-6-3) can be either stored in the [X.509 Provider](#page-9-3) separately or in combination with the certificate. The application or [Functional Cluster](#page-8-0) can call the interface [ara:-](#page-281-3) [:crypto::x509::X509Provider::ImportCrl](#page-281-3), which is provided by the [Cryp-](#page-8-1)

<span id="page-108-1"></span>**[SWS\_CRYPT\_20904]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall support the online

<span id="page-108-2"></span>**[SWS\_CRYPT\_20905]**{DRAFT} **Verify** dThe function [ara::crypto::x509::-](#page-287-3) [X509Provider::VerifyCert](#page-287-3) shall verify if a certificate is valid. Therefore, the [X.509 Provider](#page-9-3) checks additionally if a certificate was revoked, The revocation of the certificate is given via the [CRL](#page-6-3). This check can either be done via a call by an application or [Functional Cluster](#page-8-0) (offline mode) or via a connection to a backend

• In offline mode: An application or [Functional Cluster](#page-8-0) provides the [CRL](#page-6-3) to the [X.509 Provider](#page-9-3) via an interface, which is exposed by the CryptoAPI.

• in online mode: The [X.509 Provider](#page-9-3) uses a provided location to get the [CRL](#page-6-3).

The location was provided by configuration or given in the interface call.

In both cases, the [X.509 Provider](#page-9-3) uses the [CRL](#page-6-3) to check if one of the internal stored certificate is listed. Is a certificate listed the [X.509 Provider](#page-9-3) revokes the certificate

<span id="page-108-3"></span>**[SWS\_CRYPT\_20906]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall support the standard protocol, [ara::crypto::x509::OcspResponse](#page-258-6) (as defined in [\[31,](#page-12-2) RFC 6960]) and [OCSP](#page-7-9) Stapling (as defined in [\[47,](#page-13-3) RFC 6066], [\[48,](#page-13-4) RFC 6961], and [\[49,](#page-13-5) RFC 8446]), to

<span id="page-108-4"></span>**[SWS\_CRYPT\_20907]**{DRAFT} dThe [CryptoAPI](#page-8-1) provides methods [ara::](#page-278-2) [crypto::x509::X509Provider::CreateOcspRequest](#page-278-2), [ara::crypto::](#page-278-3) [x509::X509Provider::CreateOcspRequest](#page-278-3) to generate an [ara::crypto::](#page-258-7) [x509::OcspRequest](#page-258-7) request, which is defined in [\[31,](#page-12-2) RFC 6960]. The method can

<span id="page-108-5"></span>**[SWS\_CRYPT\_20908]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall support request gener-

109 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

be used by an application or [Functional Cluster](#page-8-0).c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

check if a certificate is revoked. [OCSP](#page-7-9) is an alternative to [CRLs](#page-6-3).

ation for the revocation of certificates.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-109-0"></span>**[SWS\_CRYPT\_20909]**{DRAFT} **Signalization of revoked certificate by application or functional cluster** dDedicated applications are allowed to inform the X.509 Provider of a misuse or of the invalidity of certificates. The [X.509 Provider](#page-9-3) stores this information by revoking internally the specified certificate. This can either be done in the internal structure where certificates are stored or by updating the stored revocation list. When the X.509 Provider generates a CRL, it uses its internal information.c

<span id="page-109-1"></span>**[SWS\_CRYPT\_20910]**{DRAFT} **Internal signalization of revoked certificate** dThe X.509 Provider shall mark certificates in its internal structure or update the stored revocation list as revoked, when the X.509 Provider recognizes that a certificate is not valid anymore and thus shall be revoked. This can occur during [certification](#page-8-14)

<span id="page-109-2"></span>**[SWS\_CRYPT\_40972]**{DRAFT} **Configuration Options** dThe FC Crypto shall provide two configuration options. A configuration field contains either the URL or the identifier to specify either the URL for the backend (local / stack usage) or the required service

<span id="page-109-3"></span>**[SWS\_CRYPT\_40973]**{DRAFT} dThe FC Crypto shall report an error by calling the online functions if the configuration is empty, not performed or the configuration parameter is not a matching combination. This allows the application to react on the

<span id="page-109-4"></span>**[SWS\_CRYPT\_40974]**{DRAFT} dThe FC Crypto shall handle the additional behavior to send or request OCSP tickets via the configured mechanism.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-109-5"></span>**[SWS\_CRYPT\_40975]**{DRAFT} dThe FC Crypto shall inform the application via an return value that the CRL was updated via configured mechanism.c*[\(RS\\_CRYPTO\\_-](#page-33-1)*

<span id="page-109-6"></span>**[SWS\_CRYPT\_40976]**{DRAFT} dThe FC Crypto shall inform the application via an return value, that the online information was sent to the configured mechanism.c*[\(RS\\_-](#page-33-1)*

<span id="page-109-7"></span>**[SWS\_CRYPT\_40977]**{DRAFT} dThe FC Crypto shall inform the application via an return value, that the validity of a given certificate was checked online via the configured

<span id="page-109-8"></span>**[SWS\_CRYPT\_40978]**{DRAFT} dThe FC Crypto shall provide a mechanism, which is used via the calling user (FC Crypto itself or application), allowing to get the last

<span id="page-109-9"></span>**[SWS\_CRYPT\_40979]**{DRAFT} dThe FC Crypto shall update the internal state of a certificate, if the certificate was invalidated via a given OCSP ticket and if the certificate

<span id="page-109-10"></span>**[SWS\_CRYPT\_40980]**{DRAFT} dThe FC Crypto shall point to the successor of an invalidated certificate, if the OCSP ticket provides a successor.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

110 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

is handled via the internal certificates management.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

[path](#page-8-14) validation or verification of a certificate.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

interface.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*[02306\)](#page-33-1)*

*[CRYPTO\\_02306\)](#page-33-1)*

existing problem.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

mechanism.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

received OCSP ticket.c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-110-0"></span>**7.5 Cryptographic Primitives Naming Convention**

• They serve as identifiers to cryptographic algorithms.

1. The string names contains only Latin alphanumeric characters.

algorithms in accompanying documentation.

The string names are used for the following:

be always case insensitive.

structures:

where

fication):

boundary.

rules:

rithm, which is provided by [FC Crypto](#page-7-0).

algorithms it is just their name.

rithm(s) including key length andor block length.

[Crypto Providers](#page-8-4) transforms the specific needed algorithm, which was configured during integration phase, into the by [FC Crypto](#page-7-0) provided vendor specific algorithm. Supporting this decoupling of configuration from instantiation and enabling the support of future upcoming cryptographic algorithm, this specification does not provide a concrete list of cryptographic algorithms' identifiers and does not suppose usage of numerical identifiers. Instead of this, the vendor shall provide string names of supported

• They are used as parameters by interface functions of a [Crypto Provider](#page-8-4).

• The [Crypto Provider](#page-8-4) interprets the string names and matches it to the algo-

<span id="page-110-1"></span>**[SWS\_CRYPT\_03910]**{DRAFT} **Configuration format for cryptographic algorithms** dThe string names to identify cryptographic algorithms shall satisfy the following

2. The string names contain up to 6 delimiters for cryptographic algorithm definition.

3. The string names is case insensitive. Thus, all comparisons of the identifiers shall

4. The string names to identify cryptographic algorithms shall satisfy the following

"{TargetTransformation(Mode)} / {SupportingAlgorithms} / {Encoding&Padding}"

• "{TargetTransformation(Mode)}" – a specifier of target transformation: for complex transformations it is a mode name, but for fully-defined

• "{SupportingAlgorithms}" – a specifier of basic cryptographic algo-

• "{Encoding&Padding}" – a specifier of encoding and/or padding method. It can support following predefined name (equal to empty speci-

111 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

**–** "Zero" – a default encoding & padding method: if data are already aligned to the block boundary then it doesn't add anything, but if they are not aligned then applies a padding by '\0' bytes up to the block

• '/' – separator between main components of the whole algorithm specification.

• '\_' – separator instead of general separation characters (e.g.: ' ', '.', ':', '-', '') in original name of standard. This delimiter can be applied

• '-' – separator between a base algorithm name and its precise specifiers that

• '+' – separator between a few base algorithms' specifications for a cascade

• ',' – separator between a few base algorithms' specifications for a case if the

• '.' – separator between a common name of a standard and its specific part or

Examples of well-known algorithm names: "ECDSA-256", "ECDH-256", "AES-128", "Camellia-256", "3DES-168", "ChaCha20", "GOST28147\_89",

Examples of well-known modes names: "ECB", "OFB", "CFB", "CBC",

Examples of the encoding and padding names: "ANSI\_X923", "ISO10126",

• "ECDSA-384" means ECDSA signature algorithm with private key-length 384

• "ECDH-512" means ECDH key agreement algorithm with private key-length 512

• "CTRAES-256" means a CTR-mode stream cipher based on AES algorithm with

• "CBCAES-192+Camellia-192/PKCS7" means CBC-mode cipher based on cascade application of AES-192 and Camellia-192 with padding of last block ac-

112 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

"PCBC", "CTR", "HMAC", "CBC\_MAC", "OMAC1", "OMAC2", "VMAC", "Poly1305", "CCM", "GCM", "OCB", "CWC", "EAX", "KDF1", "KDF2",

"PKCS7", "ISO\_IEC7816\_4", "PKCS1.v1\_5", "OAEP", "OAEPplus",

"SAEP", "SAEPplus", "PSS", "EME", "EMSA".

• "HMACSHA-256" means HMAC based on SHA-256.

Examples of fully defined transformations:

whole algorithm is based on a few types of basic transformations.

its version that precises a specification of concrete transformation.

"SHA1", "SHA2-256", "GOSTR3410.94", "GOSTR3410.2001",

Allowed delimiters:

between two digits or two letters only!

define key-length or block-length in bits.

transformation definition.

c*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

"GOSTR3410.2012-512".

"KDF3", "MGF1".

bit.

bit.

key-length 256 bit.

cording to PKCS#7.

If an algorithm support a few variable length parameters then they shall be specified in

key, IO-block or output digest, IV or input block (e.g.: "Kalyna-512-256" means

If a transformation is based on a few basic cryptographic algorithms then they shall be specified in an order corresponding to the level of their application (see example below

• "SIG" – signature primitive (e.g., "SIGRSA-2048,SHA-

• "VER" – verification primitive (e.g., "VERRSA-2048,SHA-

• "ENC" – encryption primitive (e.g., "ENCRSA-2048,MGF1,SHA-160PKCS1.v1\_5,EME", "ENCRSA-4096,MGF1,SHA2-256OAEP,EME")

• "DEC" – decryption primitive (e.g., "DECRSA-2048,MGF1,SHA-160PKCS1.v1\_5,EME", "DECRSA-4096,MGF1,SHA2-256OAEP,EME")

• "KEM" – Key Encapsulation Mechanism (e.g., "KEM/RSA-2048,AES-

A supplier should strive to use shortest names of algorithms, sufficient for their unam-

113 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Following Mode specifications can be used for RSA-based algorithms:

block cipher Kalina with 512-bit key and 256-bit block).

160PKCS1.v1\_5,EMSA")

160PKCS1.v1\_5,EMSA")

128,KDF3,SHA-256")

biguous identification.

following order:

for RSA).

<span id="page-113-0"></span>**8 API specification**

<span id="page-113-3"></span>**[SWS\_CRYPT\_20100]**{DRAFT} d

*Symbol:* AuthCipherCtx

*Base class:* CryptoContext

*Scope:* namespace ara::crypto::cryp

*Kind:* class

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

*Kind:* class *Symbol:* BlockService

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

<span id="page-113-4"></span>**[SWS\_CRYPT\_29030]**{DRAFT} d

*Base class:* ExtensionService

<span id="page-113-2"></span>**[SWS\_CRYPT\_20400]**{DRAFT} d

*Symbol:* CryptoContext

*Scope:* namespace ara::crypto::cryp

*Header file:* #include "ara/crypto/cryp/crypto\_context.h"

<span id="page-113-5"></span>object.

*Scope:* namespace ara::crypto::cryp

{...}; *Header file:* #include "ara/crypto/cryp/block\_service.h"

*Description:* Extension meta-information service for block cipher contexts.

*Syntax:* class ara::crypto::cryp::CryptoContext {...};

<span id="page-113-1"></span>**8.1 C++ language binding Crypto Provider**

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Syntax:* class ara::crypto::cryp::AuthCipherCtx : public CryptoContext {...};

*Description:* Generalized Authenticated Cipher Context interface. Methods of the derived interface Buffered

message. The data processing must be executed in following order:

<span id="page-113-7"></span>decrypted data can be used only after successful MAC verification!

*Syntax:* class ara::crypto::cryp::BlockService : public ExtensionService

*Description:* A common interface of a mutable cryptographic context, i.e. that is not binded to a single crypto

114 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-113-6"></span>Digest are used for authentication of associated public data. Methods of the derived interface StreamCipherCtx are used for encryption/decryption and authentication of confidential part of

Call one of the Start() methods. Process all associated public data via calls of Update() methods. Process the confidential part of the message via calls of ProcessBlocks(), Process Bytes() (and optionally FinishBytes()) methods. Call the Finish() method due to finalize the authentication code calculation (and get it optionally). Copy of the calculated MAC may be extracted (by GetDigest()) or compared internally (by Compare()). Receiver side should not use decrypted data before finishing of the whole decryption and authentication process! I.e.

<span id="page-114-0"></span>**[SWS\_CRYPT\_20500]**{DRAFT} d

*Scope:* namespace ara::crypto::cryp

*Syntax:* class ara::crypto::cryp::CryptoObject {...};

<span id="page-114-7"></span>temporary transformation context.

*Syntax:* class ara::crypto::cryp::CryptoPrimitiveId {...};

*Syntax:* class ara::crypto::cryp::CryptoProvider {...};

<span id="page-114-6"></span>counter of the Crypto Primitive.

*Description:* Extension meta-information service for cryptographic contexts.

c*[\(RS\\_CRYPTO\\_02305,](#page-33-0) [RS\\_CRYPTO\\_02307,](#page-37-2) [RS\\_CRYPTO\\_02401\)](#page-39-0)*

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Description:* A common interface for all cryptograhic objects recognizable by the Crypto Provider. This

*Description:* Common interface for identification of all Crypto Primitives and their keys & parameters.

*Description:* Crypto Provider is a "factory" interface of all supported Crypto Primitives and a "trusted

*Syntax:* class ara::crypto::cryp::CryptoService : public ExtensionService

115 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-114-4"></span>environmet" for internal communications between them. All Crypto Primitives should have an actual reference to their parent Crypto Provider. A Crypto Provider can be destroyed only after destroying of all its daughterly Crypto Primitives. Each method of this interface that creates a Crypto Primitive instance is non-constant, because any such creation increases a references

<span id="page-114-5"></span>interface (or any its derivative) represents a non-mutable (after completion) object loadable to a

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Kind:* class *Symbol:* CryptoObject

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* class

<span id="page-114-1"></span>**[SWS\_CRYPT\_20600]**{DRAFT} d

*Symbol:* CryptoPrimitiveId

<span id="page-114-2"></span>**[SWS\_CRYPT\_20700]**{DRAFT} d

*Symbol:* CryptoProvider

<span id="page-114-3"></span>**[SWS\_CRYPT\_29020]**{DRAFT} d

*Symbol:* CryptoService

*Base class:* ExtensionService

*Scope:* namespace ara::crypto::cryp

{...}; *Header file:* #include "ara/crypto/cryp/crypto\_service.h"

*Kind:* class

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Scope:* namespace ara::crypto::cryp

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Scope:* namespace ara::crypto::cryp

<span id="page-115-0"></span>**[SWS\_CRYPT\_20800]**{DRAFT} d

*Symbol:* DecryptorPrivateCtx

*Base class:* CryptoContext

<span id="page-115-2"></span>**[SWS\_CRYPT\_29010]**{DRAFT} d

*Base class:* BlockService

<span id="page-115-1"></span>**[SWS\_CRYPT\_21000]**{DRAFT} d

*Symbol:* EncryptorPublicCtx

*Base class:* CryptoContext

<span id="page-115-3"></span>**[SWS\_CRYPT\_29040]**{DRAFT} d

*Symbol:* ExtensionService

*Scope:* namespace ara::crypto::cryp

*Scope:* namespace ara::crypto::cryp

<span id="page-115-6"></span><span id="page-115-4"></span>{...};

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h" *Description:* Asymmetric Encryption Public key Context interface.

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Description:* Basic meta-information service for all contexts.

*Syntax:* class ara::crypto::cryp::ExtensionService {...};

*Scope:* namespace ara::crypto::cryp

*Header file:* #include "ara/crypto/cryp/digest\_service.h"

*Description:* Extension meta-information service for digest producing contexts.

*Scope:* namespace ara::crypto::cryp

<span id="page-115-7"></span><span id="page-115-5"></span>{...};

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h" *Description:* Asymmetric Decryption Private key Context interface.

*Syntax:* class ara::crypto::cryp::DecryptorPrivateCtx : public CryptoContext

*Syntax:* class ara::crypto::cryp::DigestService : public BlockService {...};

*Syntax:* class ara::crypto::cryp::EncryptorPublicCtx : public CryptoContext

116 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* class

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Kind:* class *Symbol:* DigestService

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-116-3"></span>**[SWS\_CRYPT\_21100]**{DRAFT} d

*Symbol:* HashFunctionCtx

*Base class:* CryptoContext

*Scope:* namespace ara::crypto::cryp

*Description:* Hash function interface.

*Symbol:* KeyAgreementPrivateCtx *Scope:* namespace ara::crypto::cryp

<span id="page-116-1"></span>**[SWS\_CRYPT\_21300]**{DRAFT} d

*Base class:* CryptoContext

<span id="page-116-2"></span>**[SWS\_CRYPT\_21400]**{DRAFT} d

*Base class:* CryptoContext

<span id="page-116-0"></span>**[SWS\_CRYPT\_21500]**{DRAFT} d

*Base class:* CryptoContext

*Symbol:* KeyDerivationFunctionCtx *Scope:* namespace ara::crypto::cryp

*Description:* Key Derivation Function interface.

*Kind:* class

c*[\(RS\\_CRYPTO\\_02103\)](#page-23-1)*

*Symbol:* KeyDecapsulatorPrivateCtx *Scope:* namespace ara::crypto::cryp

<span id="page-116-7"></span><span id="page-116-5"></span>{...};

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

Context {...}; *Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

<span id="page-116-6"></span><span id="page-116-4"></span>Context {...};

Context {...}; *Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

c*[\(RS\\_CRYPTO\\_02104,](#page-23-2) [RS\\_CRYPTO\\_02209\)](#page-32-0)*

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

*Syntax:* class ara::crypto::cryp::HashFunctionCtx : public CryptoContext

*Syntax:* class ara::crypto::cryp::KeyAgreementPrivateCtx : public Crypto

*Description:* Key Agreement Private key Context interface (Diffie Hellman or conceptually similar).

*Syntax:* class ara::crypto::cryp::KeyDecapsulatorPrivateCtx : public Crypto

*Syntax:* class ara::crypto::cryp::KeyDerivationFunctionCtx : public Crypto

117 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Asymmetric Key Encapsulation Mechanism (KEM) Private key Context interface.

*Kind:* class

c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02104\)](#page-23-2)*

*Kind:* class

<span id="page-117-1"></span>**[SWS\_CRYPT\_21800]**{DRAFT} d

*Base class:* CryptoContext

<span id="page-117-3"></span>**[SWS\_CRYPT\_22100]**{DRAFT} d

*Base class:* CryptoContext

<span id="page-117-2"></span>**[SWS\_CRYPT\_22200]**{DRAFT} d

*Base class:* CryptoContext

<span id="page-117-0"></span>**[SWS\_CRYPT\_22500]**{DRAFT} d

*Kind:* class *Symbol:* PrivateKey

*Symbol:* MsgRecoveryPublicCtx *Scope:* namespace ara::crypto::cryp

*Symbol:* MessageAuthnCodeCtx *Scope:* namespace ara::crypto::cryp

*Kind:* class

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

*Kind:* class

*Symbol:* KeyEncapsulatorPublicCtx *Scope:* namespace ara::crypto::cryp

<span id="page-117-6"></span>Context {...};

c*[\(RS\\_CRYPTO\\_02104,](#page-23-2) [RS\\_CRYPTO\\_02209\)](#page-32-0)*

<span id="page-117-4"></span>{...};

<span id="page-117-5"></span>{...};

c*[\(RS\\_CRYPTO\\_02202,](#page-28-0) [RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Scope:* namespace ara::crypto::cryp *Base class:* RestrictedUseObject

<span id="page-117-7"></span>{...};

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

the input message-block is violated.

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Syntax:* class ara::crypto::cryp::KeyEncapsulatorPublicCtx : public Crypto

*Syntax:* class ara::crypto::cryp::MessageAuthnCodeCtx : public CryptoContext

*Syntax:* class ara::crypto::cryp::MsgRecoveryPublicCtx : public CryptoContext

*Description:* A public key context for asymmetric recovery of a short message and its signature verification

*Syntax:* class ara::crypto::cryp::PrivateKey : public RestrictedUseObject

5

118 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

(RSA-like). Restricted groups of trusted subscribers can use this primitive for simultaneous provisioning of confidentiality, authenticity and non-repudiation of short messages, if the public key is generated appropriately and kept in secret. If (0 == BlockCryptor::ProcessBlock(...)) then

*Description:* Keyed Message Authentication Code Context interface definition (MAC/HMAC).

*Description:* Asymmetric Key Encapsulation Mechanism (KEM) Public key Context interface.

*Kind:* class

<span id="page-118-7"></span>4

*Syntax:* class ara::crypto::cryp::PublicKey : public RestrictedUseObject

*Syntax:* class ara::crypto::cryp::RandomGeneratorCtx : public CryptoContext

*Syntax:* class ara::crypto::cryp::RestrictedUseObject : public CryptoObject

<span id="page-118-6"></span>5

119 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Header file:* #include "ara/crypto/cryp/cryobj/private\_key.h" *Description:* Generalized Asymmetric Private Key interface.

c*[\(RS\\_CRYPTO\\_02002,](#page-18-1) [RS\\_CRYPTO\\_02403\)](#page-39-2)*

*Scope:* namespace ara::crypto::cryp *Base class:* RestrictedUseObject

{...}; *Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h" *Description:* General Asymmetric Public Key interface.

<span id="page-118-4"></span>{...};

<span id="page-118-5"></span>{...};

*Header file:* #include "ara/crypto/cryp/cryobj/restricted\_use\_object.h"

*Description:* A common interface for all objects supporting the usage restriction.

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Description:* Interface of Random Number Generator Context.

<span id="page-118-2"></span>**[SWS\_CRYPT\_22700]**{DRAFT} d

*Kind:* class *Symbol:* PublicKey

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

*Kind:* class *Symbol:* SecretSeed

<span id="page-118-3"></span>**[SWS\_CRYPT\_22900]**{DRAFT} d

*Base class:* CryptoContext

<span id="page-118-1"></span>**[SWS\_CRYPT\_24800]**{DRAFT} d

*Symbol:* RestrictedUseObject *Scope:* namespace ara::crypto::cryp

*Base class:* CryptoObject

<span id="page-118-0"></span>**[SWS\_CRYPT\_23000]**{DRAFT} d

*Scope:* namespace ara::crypto::cryp

*Symbol:* RandomGeneratorCtx *Scope:* namespace ara::crypto::cryp

4

*Description:* Secret Seed object interface. This object contains a raw bit sequence of specific length (without

*Syntax:* class ara::crypto::cryp::SigEncodePrivateCtx : public CryptoContext

*Syntax:* class ara::crypto::cryp::SignatureService : public ExtensionService

*Syntax:* class ara::crypto::cryp::Signature : public CryptoObject {...};

<span id="page-119-3"></span>5

120 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* A private key context for asymmetric signature calculation and short message encoding

<span id="page-119-5"></span>key is generated appropriately and kept in secret.

any filtering of allowed/disallowed values)! The secret seed value can be loaded only to a non-key input of a cryptographic transformation context (like IV/salt/nonce)! Bit length of the secret seed is specific to concret crypto algorithm and corresponds to maximum of its input/

(RSA-like). Restricted groups of trusted subscribers can use this primitive for simultaneous provisioning of confidentiality, authenticity and non-repudiation of short messages, if the public

*Syntax:* class ara::crypto::cryp::SecretSeed : public RestrictedUseObject

*Base class:* RestrictedUseObject

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* class

<span id="page-119-0"></span>**[SWS\_CRYPT\_23200]**{DRAFT} d

*Symbol:* SigEncodePrivateCtx *Scope:* namespace ara::crypto::cryp

<span id="page-119-4"></span>{...};

c*[\(RS\\_CRYPTO\\_02202,](#page-28-0) [RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

*Base class:* CryptoContext

<span id="page-119-2"></span>**[SWS\_CRYPT\_29000]**{DRAFT} d

*Symbol:* SignatureService

*Base class:* ExtensionService

<span id="page-119-1"></span>**[SWS\_CRYPT\_23300]**{DRAFT} d

*Base class:* CryptoObject

*Scope:* namespace ara::crypto::cryp

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

*Scope:* namespace ara::crypto::cryp

{...}; *Header file:* #include "ara/crypto/cryp/signature\_service.h"

*Description:* Extension meta-information service for signature contexts.

*Kind:* class

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* class *Symbol:* Signature

{...};

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

output/salt block-length.

4 *Description:* Signature container interface This interface is applicable for keeping the Digital Signature, Hash

obtained by a call of CryptoObject::HasDependence()!

*Syntax:* class ara::crypto::cryp::SignerPrivateCtx : public CryptoContext

*Syntax:* class ara::crypto::cryp::StreamCipherCtx : public CryptoContext

*Syntax:* class ara::crypto::cryp::SymmetricBlockCipherCtx : public Crypto

121 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Generalized Stream Cipher Context interface (it covers all modes of operation).

c*[\(RS\\_CRYPTO\\_02203,](#page-29-0) [RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_CRYPTO\\_02205\)](#page-30-0)*

<span id="page-120-2"></span>**[SWS\_CRYPT\_23500]**{DRAFT} d

*Symbol:* SignerPrivateCtx

*Base class:* CryptoContext

<span id="page-120-0"></span>**[SWS\_CRYPT\_23600]**{DRAFT} d

*Symbol:* StreamCipherCtx

*Base class:* CryptoContext

<span id="page-120-1"></span>**[SWS\_CRYPT\_23700]**{DRAFT} d

*Base class:* CryptoContext

*Symbol:* SymmetricBlockCipherCtx *Scope:* namespace ara::crypto::cryp

*Scope:* namespace ara::crypto::cryp

<span id="page-120-4"></span><span id="page-120-3"></span>{...};

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

Context {...}; *Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Description:* Interface of a Symmetric Block Cipher Context with padding.

*Scope:* namespace ara::crypto::cryp

<span id="page-120-5"></span>{...};

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h" *Description:* Signature Private key Context interface.

*Kind:* class

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

Digest, (Hash-based) Message Authentication Code (MAC/HMAC). In case of a keyed signature (Digital Signature or MAC/HMAC) a COUID of the signature verification key can be

<span id="page-121-0"></span>**[SWS\_CRYPT\_23800]**{DRAFT} d

*Symbol:* SymmetricKey

*Scope:* namespace ara::crypto::cryp *Base class:* RestrictedUseObject

*Description:* Symmetric Key interface.

*Symbol:* SymmetricKeyWrapperCtx *Scope:* namespace ara::crypto::cryp

<span id="page-121-1"></span>**[SWS\_CRYPT\_24000]**{DRAFT} d

*Base class:* CryptoContext

<span id="page-121-3"></span>**[SWS\_CRYPT\_24100]**{DRAFT} d

*Symbol:* VerifierPublicCtx

*Base class:* CryptoContext

<span id="page-121-2"></span>**[SWS\_CRYPT\_20319]**{DRAFT} d

*Scope:* namespace ara::crypto::cryp

<span id="page-121-5"></span>{...};

*Symbol:* Check(const Signature &expected) *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Description:* Signature Verification Public key Context interface.

*Kind:* class

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Kind:* function

*Kind:* class

<span id="page-121-6"></span>{...};

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02403\)](#page-39-2)*

c*[\(RS\\_CRYPTO\\_02104,](#page-23-2) [RS\\_CRYPTO\\_02208\)](#page-31-2)*

*Header file:* #include "ara/crypto/cryp/cryobj/symmetric\_key.h"

Context {...}; *Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Syntax:* class ara::crypto::cryp::SymmetricKey : public RestrictedUseObject

*Syntax:* class ara::crypto::cryp::SymmetricKeyWrapperCtx : public Crypto

*Description:* Context of a symmetric key wrap algorithm (for AES it should be compatible with RFC3394 or

*Syntax:* class ara::crypto::cryp::VerifierPublicCtx : public CryptoContext

5

122 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ImportSecuredObject(), but without compliance to RFC3394 or RFC5649.

<span id="page-121-4"></span>RFC5649). The public interface of this context is dedicated for raw key material wrapping/ unwrapping, i.e. without any meta-information assigned to the key material in source crypto object. But additionally this context type should support some "hidden" low-level methods suitable for whole crypto object exporting/importing. Key Wrapping of a whole crypto object (including associated meta-information) can be done by methods: ExportSecuredObject() and

*Kind:* class

"signature" object is identical to calculated digest and current configuration of the context respectively;

if the digest calculation was not finished by a call of

if the provided "signature" object was produced by

4

*Parameters (in):* expected the signature object containing an expected digest

*Return value:* ara::core::Result< bool > true if value and meta-information of the provided

*Description:* Check the calculated digest against an expected "signature" object. Entire digest value is kept

*Syntax:* virtual [DigestService::Uptr](#page-232-4) ara::crypto::cryp::AuthCipherCtx::Get

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* offset position of the first byte of digest that should be

5

123 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::crypto::cryp::AuthCipherCtx::GetDigest (std::size\_t offset=0)

<span id="page-122-2"></span>placed to the output buffer

fragment or the full digest

the Finish() method

an output buffer storing the requested digest

if the digest calculation was not finished by a call of

DigestService () const noexcept=0;

Ctx::Check (const [Signature](#page-119-3) &expected) const noexcept=0;

value

but false otherwise

the Finish() method

in the context up to next call Start(), therefore it can be verified again or extracted. This method

can be implemented as "inline" after standartization of function ara::core::memcmp().

another crypto primitive type

*Syntax:* virtual ara::core::Result<bool> ara::crypto::cryp::AuthCipher

CryptoErrorDomain::kProcessingNot

CryptoErrorDomain::kIncompatible

Finished

Object

c*[\(RS\\_CRYPTO\\_02203,](#page-29-0) [RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* DigestService::Uptr –

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

const noexcept=0;

ara::core::Byte > >

*Description:* Get DigestService instance.

*Symbol:* GetDigest(std::size\_t offset=0) *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< ara::core::Vector<

*Errors:* CryptoErrorDomain::kProcessingNot Finished

<span id="page-122-1"></span>**[SWS\_CRYPT\_20316]**{DRAFT} d

<span id="page-122-0"></span>**[SWS\_CRYPT\_20102]**{DRAFT} d

*Symbol:* GetDigestService()

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

AEAD context initialized by a key without kAllow

if the transformation direction of this context is configurable during an initialization, but the context

was not initialized yet

4

*Description:* Retrieve the calculated digest. The entire digest value is kept in the context until the next call of

<span id="page-123-4"></span>after standardization of function ara::core::memcpy().

*Syntax:* virtual ara::core::Result<CryptoTransform> ara::crypto::cryp::Auth CipherCtx::GetTransformation () const noexcept=0;

*Description:* Get the kind of transformation configured for this context: kEncrypt or kDecrypt.

*Syntax:* virtual std::uint64\_t ara::crypto::cryp::AuthCipherCtx::GetMax AssociatedDataSize () const noexcept=0;

*Return value:* std::uint64\_t maximal supported size of associated public data in

*Symbol:* ProcessConfidentialData(ReadOnlyMemRegion in, ara::core::Optional< ReadOnlyMemRegion

5

124 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

bytes

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

<span id="page-123-0"></span>**[SWS\_CRYPT\_23634]**{DRAFT} d

<span id="page-123-1"></span>**[SWS\_CRYPT\_20103]**{DRAFT} d

*Symbol:* GetMaxAssociatedDataSize()

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

<span id="page-123-3"></span>> expectedTag)

*Description:* Get maximal supported size of associated public data.

<span id="page-123-2"></span>**[SWS\_CRYPT\_21715]**{DRAFT} d

*Symbol:* GetTransformation()

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Errors:* CryptoErrorDomain::kUninitialized Context

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Return value:* ara::core::Result< CryptoTransform > CryptoTransform

CryptoErrorDomain::kUsageViolation if the buffered digest belongs to a MAC/HMAC/AE/

Start(). Therefore, the digest can be re-checked or extracted at any time. If the offset is larger than the digest, an empty buffer shall be returned. This method can be implemented as "inline"

Signature permission

4

ara::crypto::cryp::AuthCipherCtx::ProcessConfidentialData (ReadOnlyMem Region in, ara::core::Optional< ReadOnlyMemRegion > expectedTag)

expectedTag optional pointer to read only mem region containing

CryptoErrorDomain::kInvalidInputSize if size of the input buffer is not divisible by the block

CryptoErrorDomain::kAuthTagNotValid if the processed data cannot be authenticated

processed message. This function is the final call, i.e. all associated data must have been already provided. Hence, the function will check the authentication tag and only return the

Start() method

the auth-tag for verification.

size (see GetBlockSize())

if the data processing was not started by a call of the

the processed data

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* in the input buffer containing the full message

*Description:* Process confidential data and return result. The input buffer will be overwritten by the

*Symbol:* ProcessConfidentialData(ReadWriteMemRegion inOut, ara::core::Optional< ReadOnlyMem

Ctx::ProcessConfidentialData (ReadWriteMemRegion inOut,

ara::core::Optional< ReadOnlyMemRegion > expectedTag) noexcept=0;

expectedTag optional pointer to read only mem region containing

CryptoErrorDomain::kInvalidInputSize if size of the input buffer is not divisible by the block

CryptoErrorDomain::kAuthTagNotValid if the processed data cannot be authenticated

buffer will be overwritten by the processed message After this method is called no additional

Start() method

the auth-tag for verification.

size (see GetBlockSize())

if the data processing was not started by a call of the

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::AuthCipher

*Parameters (in):* inOut the input buffer containing the full message

*Description:* Process confidential data and update the input buffer with the processed message. The input

125 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< ara::core::Vector<

Started

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Errors:*

<span id="page-124-0"></span>**[SWS\_CRYPT\_23635]**{DRAFT} d

*Errors:*

noexcept=0;

ara::core::Byte > >

CryptoErrorDomain::kProcessingNot

processed data, if the tag is valid.

<span id="page-124-1"></span>Region > expectedTag)

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< void > –

Started

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

CryptoErrorDomain::kProcessingNot

associated data may be updated.

<span id="page-125-1"></span>**[SWS\_CRYPT\_20414]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Symbol:* Start(ReadOnlyMemRegion iv=ReadOnlyMemRegion())

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< void > –

<span id="page-125-2"></span>**[SWS\_CRYPT\_24714]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Description:* Clear the crypto context. .

<span id="page-125-0"></span>**[SWS\_CRYPT\_23911]**{DRAFT} d

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::AuthCipher

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform=CryptoTransform::kEncrypt)

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::AuthCipherCtx::Set

Transform::kEncrypt) noexcept=0;

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

*Description:* Set (deploy) a key to the authenticated cipher symmetric algorithm context.

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::AuthCipher

*Parameters (in):* iv an optional Initialization Vector (IV) or "nonce" value

5

126 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Key (const [SymmetricKey](#page-121-6) &key, CryptoTransform transform=Crypto

transform the "direction" indicator: deploy the key for

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

Ctx::Start (ReadOnlyMemRegion iv=ReadOnlyMemRegion()) noexcept=0;

<span id="page-125-3"></span>encryption (if true) or for decryption (if false)

if the provided key object is incompatible with this

context (taking into account the direction specified by transform) is prohibited by the "allowed usage"

symmetric key context

<span id="page-125-4"></span>restrictions of provided key object

Ctx::Reset () noexcept=0;

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

if the context was not initialized

not enough for the initialization)

if the context was not initialized

not enough for the initialization)

principally doesn't support the IV variation

"allowed usage" restrictions of the provided Secret

CryptoErrorDomain::kInvalidInputSize if the size of provided IV is not supported (i.e. if it is

CryptoErrorDomain::kUnsupported if the base algorithm (or its current implementation)

Seed object

IV size is greater than maximally supported by the algorithm then an implementation may use

Ctx::UpdateAssociatedData (const [RestrictedUseObject](#page-118-5) &in) noexcept=0;

CryptoErrorDomain::kUsageViolation if this transformation type is prohibited by the

*Description:* Initialize the context for a new data processing or generation (depending from the primitive). If

principally doesn't support the IV variation, but provided IV value is not empty, i.e. if (iv.empty() ==

CryptoErrorDomain::kInvalidInputSize if the size of provided IV is not supported (i.e. if it is

CryptoErrorDomain::kUnsupported if the base algorithm (or its current implementation)

false)

IV size is greater than maximally supported by the algorithm then an implementation may use

4

*Description:* Initialize the context for a new data processing or generation (depending from the primitive). If

CryptoErrorDomain::kUninitialized

the leading bytes only from the sequence.

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::AuthCipher Ctx::Start (const [SecretSeed](#page-118-6) &iv) noexcept=0; *Parameters (in):* iv the Initialization Vector (IV) or "nonce" object

Context

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Errors:*

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

<span id="page-126-0"></span>**[SWS\_CRYPT\_20312]**{DRAFT} d

*Errors:*

<span id="page-126-1"></span>**[SWS\_CRYPT\_24715]**{DRAFT} d

*Symbol:* Start(const SecretSeed &iv)

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

Context

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Symbol:* UpdateAssociatedData(const RestrictedUseObject &in)

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< void > –

CryptoErrorDomain::kUninitialized

the leading bytes only from the sequence.

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::AuthCipher

*Parameters (in):* in a part of input message that should be processed

<span id="page-126-2"></span>5

127 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

if the digest calculation was not initiated by a call of

if ProcessConfidentialData has already been called

if the digest calculation was not initiated by a call of

if ProcessConfidentialData has already been called

<span id="page-127-3"></span>if the digest calculation was not initiated by a call of

if ProcessConfidentialData has already been called

the Start() method

4

*Description:* Update the digest calculation by the specified RestrictedUseObject. This method is dedicated for cases then the RestrictedUseObject is a part of the "message".

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::AuthCipher

*Parameters (in):* in a part of the input message that should be

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::AuthCipher

*Parameters (in):* in a byte value that is a part of input message

*Description:* Update the digest calculation by the specified Byte. This method is convenient for processing of

128 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Ctx::UpdateAssociatedData (std::uint8\_t in) noexcept=0;

CryptoErrorDomain::kProcessingNot

CryptoErrorDomain::kInvalidUsage

*Description:* Update the digest calculation by a new chunk of associated data.

CryptoErrorDomain::kProcessingNot

CryptoErrorDomain::kInvalidUsage

Ctx::UpdateAssociatedData (ReadOnlyMemRegion in) noexcept=0;

<span id="page-127-2"></span>processed

the Start() method

the Start() method

CryptoErrorDomain::kProcessingNot

CryptoErrorDomain::kInvalidUsage

Started

Order

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Symbol:* UpdateAssociatedData(ReadOnlyMemRegion in)

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

Started

Order

*Symbol:* UpdateAssociatedData(std::uint8\_t in) *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

constant tags.

Started

Order

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-127-1"></span>**[SWS\_CRYPT\_20314]**{DRAFT} d

<span id="page-127-0"></span>**[SWS\_CRYPT\_20313]**{DRAFT} d

*Errors:*

*Errors:*

*Errors:*

IV object now loaded to the context. If the context was initialized by a SecretSeed object then the output buffer \*ivUid must be filled by COUID of this loaded IV object, in other cases \*ivUid must be filled

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function *Symbol:* GetBlockSize()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function *Symbol:* GetIvSize()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-128-0"></span>**[SWS\_CRYPT\_29032]**{DRAFT} d

<span id="page-128-1"></span>**[SWS\_CRYPT\_29033]**{DRAFT} d

<span id="page-128-2"></span>**[SWS\_CRYPT\_29035]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::BlockService](#page-113-7)

noexcept=0;

*Header file:* #include "ara/crypto/cryp/block\_service.h"

*Scope:* [class ara::crypto::cryp::BlockService](#page-113-7)

*Header file:* #include "ara/crypto/cryp/block\_service.h"

*Scope:* [class ara::crypto::cryp::BlockService](#page-113-7)

*Header file:* #include "ara/crypto/cryp/block\_service.h"

*Description:* Get actual bit-length of an IV loaded to the context.

const noexcept=0;

*Description:* Get block (or internal buffer) size of the base algorithm.

const noexcept=0;

*Return value:* std::size\_t size of the block in bytes

*Symbol:* GetActualIvBitLength(ara::core::Optional< CryptoObjectUid > ivUid)

*Syntax:* virtual std::size\_t ara::crypto::cryp::BlockService::GetActualIvBit

*Return value:* std::size\_t actual length of the IV (now set to the algorithm

*Syntax:* virtual std::size\_t ara::crypto::cryp::BlockService::GetBlockSize ()

*Syntax:* virtual std::size\_t ara::crypto::cryp::BlockService::GetIvSize ()

129 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* std::size\_t default expected size of IV in bytes

*Description:* Get default expected size of the Initialization Vector (IV) or nonce.

*Parameters (in):* ivUid optional pointer to a buffer for saving an COUID of a

Length (ara::core::Optional< CryptoObjectUid > ivUid) const

by all zeros.

context) in bits

algorithm and false otherwise

<span id="page-129-3"></span>**[SWS\_CRYPT\_29034]**{DRAFT} d

*Symbol:* IsValidIvSize(std::size\_t ivSize) *Scope:* [class ara::crypto::cryp::BlockService](#page-113-7)

*Header file:* #include "ara/crypto/cryp/block\_service.h"

*Scope:* [class ara::crypto::cryp::CryptoContext](#page-113-5)

*Header file:* #include "ara/crypto/cryp/crypto\_context.h"

*Description:* Verify validity of specific Initialization Vector (IV) length.

noexcept=default;

*Syntax:* virtual bool ara::crypto::cryp::BlockService::IsValidIvSize (std::size\_t ivSize) const noexcept=0;

*Syntax:* virtual ara::crypto::cryp::CryptoContext::~CryptoContext ()

*Syntax:* virtual [CryptoPrimitiveId::Uptr](#page-230-4) ara::crypto::cryp::CryptoContext::Get

5

130 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-129-4"></span>CryptoPrimitiveId () const noexcept=0;

*Description:* Return CryptoPrimitivId instance containing instance identification.

*Return value:* bool true if provided IV length is supported by the

*Parameters (in):* ivSize the length of the IV in bytes

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-129-1"></span>**[SWS\_CRYPT\_20411]**{DRAFT} d

*Symbol:* GetCryptoPrimitiveId()

*Scope:* [class ara::crypto::cryp::CryptoContext](#page-113-5)

*Return value:* CryptoPrimitiveId::Uptr –

*Header file:* #include "ara/crypto/cryp/crypto\_context.h"

*Scope:* [class ara::crypto::cryp::CryptoContext](#page-113-5)

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-129-2"></span>**[SWS\_CRYPT\_20412]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

*Kind:* function *Symbol:* IsInitialized()

<span id="page-129-0"></span>**[SWS\_CRYPT\_20401]**{DRAFT} d

*Symbol:* ~CryptoContext()

ready to use, and false otherwise

4 *Syntax:* virtual bool ara::crypto::cryp::CryptoContext::IsInitialized () const

*Return value:* bool true if the crypto context is completely initialized and

*Description:* Check if the crypto context is already initialized and ready to use. It checks all required values,

*Syntax:* [CryptoContext&](#page-113-5) ara::crypto::cryp::CryptoContext::operator= (const

*Syntax:* [CryptoContext&](#page-113-5) ara::crypto::cryp::CryptoContext::operator= [\(Crypto](#page-113-5)

*Syntax:* virtual [CryptoProvider&](#page-114-4) ara::crypto::cryp::CryptoContext::MyProvider

5

131 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

provides this context

*Return value:* CryptoProvider & a reference to Crypto Provider instance that

*Return value:* CryptoContext & \*this, containing the contents of other

*Return value:* CryptoContext & \*this, containing the contents of other

[CryptoContext](#page-113-5) &other)=default;

*Parameters (in):* other the other instance

[Context](#page-113-5) &&other)=default; *Parameters (in):* other the other instance

noexcept=0;

*Header file:* #include "ara/crypto/cryp/crypto\_context.h"

*Symbol:* operator=(const CryptoContext &other) *Scope:* [class ara::crypto::cryp::CryptoContext](#page-113-5)

*Header file:* #include "ara/crypto/cryp/crypto\_context.h"

*Symbol:* operator=(CryptoContext &&other) *Scope:* [class ara::crypto::cryp::CryptoContext](#page-113-5)

*Header file:* #include "ara/crypto/cryp/crypto\_context.h"

*Scope:* [class ara::crypto::cryp::CryptoContext](#page-113-5)

*Description:* Move-assign another CryptoContext to this instance.

<span id="page-130-3"></span>() const noexcept=0;

*Description:* Copy-assign another CryptoContext to this instance.

including: key value, IV/seed, etc.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function *Symbol:* MyProvider()

<span id="page-130-2"></span>**[SWS\_CRYPT\_20654]**{DRAFT} d

*Kind:* function

<span id="page-130-1"></span>**[SWS\_CRYPT\_30215]**{DRAFT} d

*Kind:* function

<span id="page-130-0"></span>**[SWS\_CRYPT\_30214]**{DRAFT} d

4

*Syntax:* virtual ara::crypto::cryp::CryptoObject::~CryptoObject ()

static ara::core::Result<typename ConcreteObject::Uptrc> ara::crypto::cryp::CryptoObject::Downcast [\(CryptoObject::Uptrc](#page-229-4)

downcasting

Object interface

ConcreteObject

unique smart pointer to downcasted constant

interface of specified derived type

*Template param:* ConcreteObject target type (derived from CryptoObject) for

*Parameters (in):* object unique smart pointer to the constant generic Crypto

*Errors:* CryptoErrorDomain::kBadObjectType if an actual type of the object is not the specified

*Description:* Downcast and move unique smart pointer from the generic CryptoObject interface to concrete

5

132 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

*Kind:* function *Symbol:* ~CryptoObject()

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-131-2"></span>**[SWS\_CRYPT\_20518]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function

<span id="page-131-1"></span>**[SWS\_CRYPT\_20505]**{DRAFT} d

*Symbol:* GetCryptoPrimitiveId()

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

<span id="page-131-0"></span>**[SWS\_CRYPT\_20503]**{DRAFT} d

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Description:* Get a reference to Crypto Provider of this context.

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

<span id="page-131-3"></span>noexcept=default;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Symbol:* Downcast(CryptoObject::Uptrc &&object) *Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5) *Syntax:* template <class ConcreteObject>

*Return value:* ara::core::Result< typename Concrete Object::Uptrc >

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

derived object.

&&object) noexcept;

and COUID (or an empty COUID, if this object is not

4 *Syntax:* virtual [CryptoPrimitiveId::Uptr](#page-230-4) ara::crypto::cryp::CryptoObject::Get

*Syntax:* virtual [COIdentifier](#page-229-5) ara::crypto::cryp::CryptoObject::GetObjectId ()

*Return value:* COIdentifier the object's COIdentifier including the object's type

*Description:* Return the object's COIdentifier, which includes the object's type and UID. An object that has no

combination of COUID and object type must be unique always!

*Syntax:* virtual std::size\_t ara::crypto::cryp::CryptoObject::GetPayloadSize ()

*Return value:* std::size\_t size in bytes of the object's payload required for its

*Description:* Return actual size of the object's payload. Returned value always must be less than or equal to

133 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

meta-information automatically, according to their implementation details.

identifiable).

assigned COUID cannot be (securely) serialized / exported or saved to a non-volatile storage. An object should not have a COUID if it is session and non-exportable simultaneously A few related objects of different types can share a single COUID (e.g. private and public keys), but a

storage

the maximum payload size expected for this primitive and object type, it is available via call: My Provider().GetPayloadStorageSize(GetObjectType(), GetPrimitiveId()).Value(); Returned value does not take into account the object's meta-information properties, but their size is fixed and common for all crypto objects independently from their actual type. During an allocation of a TrustedContainer, Crypto Providers (and Key Storage Providers) reserve space for an object's

CryptoPrimitiveId () const noexcept=0;

*Return value:* CryptoPrimitiveId::Uptr –

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

const noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h" *Description:* Return the CryptoPrimitivId of this CryptoObject.

*Exception Safety:* noexcept

<span id="page-132-0"></span>**[SWS\_CRYPT\_20514]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function *Symbol:* GetObjectId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-132-1"></span>**[SWS\_CRYPT\_20516]**{DRAFT} d

*Symbol:* GetPayloadSize()

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

const noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

CryptoObjectType::kUnknown and empty COUID, if the current object does not depend on another

exported outside the trusted environment of the

limited by the current session only)

<span id="page-133-2"></span>**[SWS\_CRYPT\_20515]**{DRAFT} d

*Symbol:* HasDependence()

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

const noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

CryptoObjectType.

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

<span id="page-133-3"></span>noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

COUID (see GetObjectId()).

*Syntax:* virtual [COIdentifier](#page-229-5) ara::crypto::cryp::CryptoObject::HasDependence ()

CryptoObject

objects this method must return a reference to correspondent signature verification public key! Unambiguous identification of a CryptoObject requires both components: CryptoObjectUid and

Crypto Provider)

*Return value:* COIdentifier target COIdentifier of the existing dependence or

*Description:* Return the COIdentifier of the CryptoObject that this CryptoObject depends on. For signatures

*Syntax:* virtual bool ara::crypto::cryp::CryptoObject::IsExportable () const

*Description:* Get the exportability attribute of the crypto object. An exportable object must have an assigned

*Syntax:* virtual bool ara::crypto::cryp::CryptoObject::IsSession () const

*Return value:* bool true if the object is temporay (i.e. its life time is

5

134 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* bool true if the object is exportable (i.e. if it can be

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function *Symbol:* IsExportable()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function *Symbol:* IsSession()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-133-0"></span>**[SWS\_CRYPT\_20512]**{DRAFT} d

<span id="page-133-1"></span>**[SWS\_CRYPT\_20513]**{DRAFT} d

if the object is "session", but the IOInterface

if the object doesn't satisfy the slot restrictions (

if the capacity of the target container is not enough, i.e. if (container.Capacity() < this->StorageSize())

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the IOInterface is not opened writeable.

represents a KeySlot.

4 *Description:* Return the "session" (or "temporary") attribute of the object. A temporary object cannot be

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::CryptoObject::Save (IOInterface &container) const noexcept=0; *Parameters (in):* container IOInterface representing underlying storage

*Description:* Save itself to provided IOInterface A CryptoObject with property "session" cannot be saved in a

*Syntax:* [CryptoObject&](#page-114-5) ara::crypto::cryp::CryptoObject::operator= (const [Crypto](#page-114-5)

135 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* CryptoObject & \*this, containing the contents of other

assigned COUID (see GetObjectId()).

CryptoErrorDomain::kIncompatible

CryptoErrorDomain::kContent

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kModified

CryptoErrorDomain::kUnreserved

[Object](#page-114-5) &other)=default; *Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h" *Description:* Copy-assign another CryptoObject to this instance.

c*[\(RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02009\)](#page-22-2)*

*Kind:* function

<span id="page-134-1"></span>**[SWS\_CRYPT\_30208]**{DRAFT} d

*Errors:*

<span id="page-134-0"></span>**[SWS\_CRYPT\_20517]**{DRAFT} d

*Symbol:* Save(IOInterface &container) *Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

*Return value:* ara::core::Result< void > –

Object

Restrictions

Capacity

Resource

Resource

KeySlot.

*Symbol:* operator=(const CryptoObject &other) *Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

saved to a persistent storage location pointed to by an IOInterface! A temporary object will be securely destroyed together with this interface instance! A non-session object must have an

<span id="page-135-0"></span>**[SWS\_CRYPT\_30209]**{DRAFT} d

*Symbol:* operator=(CryptoObject &&other) *Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

&&other)=default; *Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h" *Description:* Move-assign another CryptoObject to this instance.

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-114-7)

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-114-7)

*Description:* Get vendor specific ID of the primitive.

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-114-7)

<span id="page-135-5"></span>const noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Return value:* AlgId the binary Crypto Primitive ID

noexcept=default;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Syntax:* [CryptoObject&](#page-114-5) ara::crypto::cryp::CryptoObject::operator= [\(CryptoObject](#page-114-5)

*Syntax:* virtual ara::crypto::cryp::CryptoPrimitiveId::~CryptoPrimitiveId ()

*Syntax:* virtual [AlgId](#page-230-5) ara::crypto::cryp::CryptoPrimitiveId::GetPrimitiveId ()

*Syntax:* virtual const ara::core::StringView ara::crypto::cryp::CryptoPrimitive Id::GetPrimitiveName () const noexcept=0; *Return value:* const ara::core::StringView the unified name of the crypto primitive

<span id="page-135-4"></span>5

136 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* CryptoObject & \*this, containing the contents of other

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-135-3"></span>**[SWS\_CRYPT\_20652]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function *Symbol:* GetPrimitiveId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

<span id="page-135-2"></span>**[SWS\_CRYPT\_20651]**{DRAFT} d

*Symbol:* GetPrimitiveName()

<span id="page-135-1"></span>**[SWS\_CRYPT\_10808]**{DRAFT} d

*Symbol:* ~CryptoPrimitiveId()

4

*Description:* Get a unified name of the primitive. The crypto primitive name can be fully or partially specified

*Syntax:* [CryptoPrimitiveId&](#page-114-7) ara::crypto::cryp::CryptoPrimitiveId::operator= (const [CryptoPrimitiveId](#page-114-7) &other)=default;

*Syntax:* [CryptoPrimitiveId&](#page-114-7) ara::crypto::cryp::CryptoPrimitiveId::operator= [\(](#page-114-7)

[CryptoPrimitiveId](#page-114-7) &&other)=default;

*Return value:* CryptoPrimitiveId & \*this, containing the contents of other

*Syntax:* virtual ara::core::Result<VolatileTrustedContainer::Uptr>

*Parameters (in):* capacity the capacity required for this volatile trusted

5

137 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

capacity=0) noexcept=0;

ara::crypto::cryp::CryptoProvider::AllocVolatileContainer (std::size\_t

container

<span id="page-136-3"></span>container (in bytes)

unique smart pointer to an allocated volatile trusted

*Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h" *Description:* Move-assign another CryptoPrimitiveId to this instance.

*Symbol:* AllocVolatileContainer(std::size\_t capacity=0) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

Container::Uptr >

*Return value:* ara::core::Result< VolatileTrusted

*Return value:* CryptoPrimitiveId & \*this, containing the contents of other

(see "Crypto Primitives Naming Convention" for more details). The life-time of the returned StringView instance should not exceed the life-time of this CryptoPrimitiveId instance!

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Symbol:* operator=(const CryptoPrimitiveId &other) *Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-114-7)

*Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h" *Description:* Copy-assign another CryptoPrimitiveId to this instance.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-136-2"></span>**[SWS\_CRYPT\_20726]**{DRAFT} d

*Kind:* function

<span id="page-136-1"></span>**[SWS\_CRYPT\_30213]**{DRAFT} d

*Symbol:* operator=(CryptoPrimitiveId &&other) *Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-114-7)

*Kind:* function

<span id="page-136-0"></span>**[SWS\_CRYPT\_30212]**{DRAFT} d

4

Volatile Trusted Container can be used for execution of the import operations. Current process obtains the "Owner" rights for allocated Container. If (capacity == 0) then the capacity of the container will be selected automatically according to a maximal size of supported crypto objects. A few volatile (temporary) containers can coexist at same time without any affecting

ara::crypto::cryp::CryptoProvider::AllocVolatileContainer (std::pair<

container

required capacity for hosting of any listed object. The Volatile Trusted Container can be used for execution of the import operations. Current process obtains the "Owner" rights for allocated Container. Real container capacity is calculated as a maximal storage size of all listed objects.

supported

<span id="page-137-3"></span>trusted container

algorithm ID presents in the list

unique smart pointer to an allocated volatile trusted

<span id="page-137-2"></span>Primitives Naming Convention" for more details)

Undefined if a primitive with provided name is not

*Description:* Allocate a Volatile (virtual) Trusted Container according to directly specified capacity. The

*Symbol:* AllocVolatileContainer(std::pair< AlgId, CryptoObjectType > theObjectDef)

*Syntax:* virtual ara::core::Result<VolatileTrustedContainer::Uptr>

[AlgId,](#page-231-4) CryptoObjectType > theObjectDef) noexcept=0; *Parameters (in):* theObjectDef the list of objects that can be stored to this volatile

*Errors:* CryptoErrorDomain::kInvalidArgument if unsupported combination of object type and

*Description:* Allocate a Volatile (virtual) Trusted Container according to indirect specification of a minimal

*Syntax:* virtual [AlgId](#page-231-4) ara::crypto::cryp::CryptoProvider::ConvertToAlgId (

*Return value:* AlgId vendor specific binary algorithm ID or kAlgId

*Description:* Convert a common name of crypto algorithm to a correspondent vendor specific binary

138 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::core::StringView primitiveName) const noexcept=0; *Parameters (in):* primitiveName the unified name of the crypto primitive (see "Crypto

*Thread Safety:* Thread-safe

<span id="page-137-0"></span>**[SWS\_CRYPT\_20727]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

each-other.

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< VolatileTrusted

Container::Uptr >

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* ConvertToAlgId(ara::core::StringView primitiveName)

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

algorithm ID.

<span id="page-137-1"></span>**[SWS\_CRYPT\_20711]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

<span id="page-138-4"></span>"Crypto Primitives Naming Convention" for more

if algId argument has an unsupported value

<span id="page-138-3"></span>unique smart pointer to the created context

different from symmetric authenticated stream

if algId argument has an unsupported value

<span id="page-138-2"></span>**[SWS\_CRYPT\_20712]**{DRAFT} d

*Symbol:* ConvertToAlgName(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Errors:* CryptoErrorDomain::kUnknown Identifier

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

algorithm.

*Symbol:* CreateAuthCipherCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

noexcept=0;

*Return value:* ara::core::Result< AuthCipherCtx::Uptr >

Identifier

*Symbol:* CreateDecryptorPrivateCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

c*[\(RS\\_CRYPTO\\_02207,](#page-31-1) [RS\\_AP\\_00144\)](#page-17-2)*

<span id="page-138-1"></span>**[SWS\_CRYPT\_20751]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a symmetric authenticated cipher context.

*Syntax:* virtual ara::core::Result[<AuthCipherCtx::Uptr>](#page-228-3)

*Parameters (in):* algId identifier of the target crypto algorithm

CryptoErrorDomain::kInvalidArgument –

<span id="page-138-5"></span>5

139 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kUnknown

*Syntax:* virtual ara::core::Result<ara::core::String> ara::crypto::cryp::Crypto

*Return value:* ara::core::Result< ara::core::String > the common name of the crypto algorithm (see

*Description:* Convert a vendor specific binary algorithm ID to a correspondent common name of the crypto

*Parameters (in):* algId the vendor specific binary algorithm ID

Provider::ConvertToAlgName [\(AlgId](#page-231-4) algId) const noexcept=0;

details)

ara::crypto::cryp::CryptoProvider::CreateAuthCipherCtx [\(AlgId](#page-231-4) algId)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

cipher

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02308\)](#page-37-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-138-0"></span>**[SWS\_CRYPT\_20745]**{DRAFT} d

4

*Parameters (in):* algId identifier of the target asymmetric encryption/

ara::crypto::cryp::CryptoProvider::CreateDecryptorPrivateCtx [\(AlgId](#page-231-4)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateEncryptorPublicCtx [\(AlgId](#page-231-4) alg

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

Provider::CreateHashDigest [\(AlgId](#page-231-4) hashAlgId, ReadOnlyMemRegion value)

<span id="page-139-2"></span>algorithm

<span id="page-139-3"></span>decryption algorithm

decryption algorithm

unique smart pointer to the created context

different from asymmetric encryption/decryption

if algId argument has an unsupported value

unique smart pointer to the created context

different from asymmetric encryption/decryption

if algId argument has an unsupported value

*Syntax:* virtual ara::core::Result[<DecryptorPrivateCtx::Uptr>](#page-231-5)

algId) noexcept=0;

CryptoErrorDomain::kUnknown

*Syntax:* virtual ara::core::Result[<EncryptorPublicCtx::Uptr>](#page-232-5)

CryptoErrorDomain::kUnknown

*Symbol:* CreateHashDigest(AlgId hashAlgId, ReadOnlyMemRegion value)

*Syntax:* virtual ara::core::Result[<Signature::Uptrc>](#page-236-4) ara::crypto::cryp::Crypto

5

140 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* hashAlgId identifier of an applied hash function crypto

*Parameters (in):* algId identifier of the target asymmetric encryption/

*Return value:* ara::core::Result< DecryptorPrivate Ctx::Uptr >

Identifier

*Symbol:* CreateEncryptorPublicCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< EncryptorPublic Ctx::Uptr >

Identifier

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

noexcept=0;

c*[\(RS\\_CRYPTO\\_02202,](#page-28-0) [RS\\_AP\\_00144\)](#page-17-2)*

<span id="page-139-1"></span>**[SWS\_CRYPT\_20761]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create an encryption public key context.

Id) noexcept=0;

c*[\(RS\\_CRYPTO\\_02202,](#page-28-0) [RS\\_AP\\_00144\)](#page-17-2)*

<span id="page-139-0"></span>**[SWS\_CRYPT\_20750]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a decryption private key context.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

if hashAlgId argument has unsupported value

incompatible with the hashAlgId argument)

<span id="page-140-2"></span>unique smart pointer to the created context

if algId argument has an unsupported value

unique smart pointer to the created context

different from hash function

different from a hash function

4

*Return value:* ara::core::Result< Signature::Uptrc > unique smart pointer to the created Signature object

CryptoErrorDomain::kUnknown

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02006,](#page-21-1) [RS\\_AP\\_00144\)](#page-17-2)*

*Syntax:* virtual ara::core::Result[<HashFunctionCtx::Uptr>](#page-232-6)

CryptoErrorDomain::kUnknown

*Syntax:* virtual ara::core::Result[<KeyAgreementPrivateCtx::Uptr>](#page-233-4)

*Parameters (in):* algId identifier of the target key-agreement crypto

5

141 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Construct Signature object from directly provided components of a hash digest.

*Parameters (in):* algId identifier of the target crypto algorithm

Identifier

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* CreateHashFunctionCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< HashFunction Ctx::Uptr >

Identifier

*Description:* Create a hash function context.

c*[\(RS\\_CRYPTO\\_02205,](#page-30-0) [RS\\_AP\\_00144\)](#page-17-2)*

<span id="page-140-1"></span>**[SWS\_CRYPT\_20758]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* CreateKeyAgreementPrivateCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< KeyAgreement

algId) noexcept=0;

PrivateCtx::Uptr >

noexcept=0;

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-140-0"></span>**[SWS\_CRYPT\_20747]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

value raw BLOB value of the hash digest

CryptoErrorDomain::kInvalidArgument if hashAlgId argument specifies crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateHashFunctionCtx [\(AlgId](#page-231-4) algId)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateKeyAgreementPrivateCtx [\(AlgId](#page-231-4)

<span id="page-140-3"></span>algorithm

CryptoErrorDomain::kInvalidInputSize if the value argument has invalid size (i.e.

4

CryptoErrorDomain::kUnknown

*Syntax:* virtual ara::core::Result[<KeyDecapsulatorPrivateCtx::Uptr>](#page-233-5)

*Parameters (in):* algId identifier of the target KEM crypto algorithm

*Description:* Create a key-decapsulator private key context of a Key Encapsulation Mechanism (KEM).

*Syntax:* virtual ara::core::Result[<KeyDerivationFunctionCtx::Uptr>](#page-233-6)

*Parameters (in):* algId identifier of the target crypto algorithm

142 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[AlgId](#page-231-4) algId) noexcept=0;

CryptoErrorDomain::kUnknown

c*[\(RS\\_CRYPTO\\_02104,](#page-23-2) [RS\\_CRYPTO\\_02209,](#page-32-0) [RS\\_AP\\_00144\)](#page-17-2)*

[Id](#page-231-4) algId) noexcept=0;

CryptoErrorDomain::kUnknown

FunctionCtx::Uptr >

Identifier

c*[\(RS\\_CRYPTO\\_02104,](#page-23-2) [RS\\_AP\\_00144\)](#page-17-2)*

<span id="page-141-1"></span>**[SWS\_CRYPT\_20753]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-141-0"></span>**[SWS\_CRYPT\_20748]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a key-agreement private key context.

*Symbol:* CreateKeyDecapsulatorPrivateCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

PrivateCtx::Uptr >

*Return value:* ara::core::Result< KeyDecapsulator

Identifier

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* CreateKeyDerivationFunctionCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< KeyDerivation

Identifier

c*[\(RS\\_CRYPTO\\_02103,](#page-23-1) [RS\\_AP\\_00144\)](#page-17-2)*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a key derivation function context.

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateKeyDecapsulatorPrivateCtx [\(](#page-231-4)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateKeyDerivationFunctionCtx [\(Alg](#page-231-4)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

different from key-agreement

if algId argument has an unsupported value

<span id="page-141-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-141-2"></span>unique smart pointer to the created context

different from key derivation function

if algId argument has an unsupported value

different from asymmetric KEM

*Thread Safety:* Thread-safe

*Errors:*

*Errors:*

*Errors:*

<span id="page-142-1"></span>**[SWS\_CRYPT\_20752]**{DRAFT} d

*Symbol:* CreateKeyEncapsulatorPublicCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

PublicCtx::Uptr >

*Return value:* ara::core::Result< KeyEncapsulator

Identifier

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* CreateMessageAuthnCodeCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< MessageAuthnCode Ctx::Uptr >

Identifier

c*[\(RS\\_CRYPTO\\_02203,](#page-29-0) [RS\\_AP\\_00144\)](#page-17-2)*

<span id="page-142-2"></span>**[SWS\_CRYPT\_20755]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* CreateMsgRecoveryPublicCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

algId) noexcept=0;

CryptoErrorDomain::kUnknown

*Description:* Create a symmetric message authentication code context.

[Id](#page-231-4) algId) noexcept=0;

CryptoErrorDomain::kUnknown

c*[\(RS\\_CRYPTO\\_02104,](#page-23-2) [RS\\_CRYPTO\\_02209,](#page-32-0) [RS\\_AP\\_00144\)](#page-17-2)*

*Syntax:* virtual ara::core::Result[<MessageAuthnCodeCtx::Uptr>](#page-234-4)

*Parameters (in):* algId identifier of the target crypto algorithm

<span id="page-142-4"></span>5

143 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result[<KeyEncapsulatorPublicCtx::Uptr>](#page-233-7)

*Parameters (in):* algId identifier of the target KEM crypto algorithm

*Description:* Create a key-encapsulator public key context of a Key Encapsulation Mechanism (KEM).

ara::crypto::cryp::CryptoProvider::CreateKeyEncapsulatorPublicCtx [\(Alg](#page-231-4)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateMessageAuthnCodeCtx [\(AlgId](#page-231-4)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

code

<span id="page-142-5"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-142-3"></span>unique smart pointer to the created context

different from symmetric message authentication

if algId argument has an unsupported value

different from asymmetric KEM

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-142-0"></span>**[SWS\_CRYPT\_20746]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

unique smart pointer to the created context

different from asymmetric signature encoding with

if algId argument has an unsupported value

4

*Parameters (in):* algId identifier of the target asymmetric crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateMsgRecoveryPublicCtx [\(AlgId](#page-231-4)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

message recovery

ara::crypto::cryp::CryptoProvider::CreateRandomGeneratorCtx [\(AlgId](#page-231-4) alg

<span id="page-143-2"></span>given, the default RNG is returned

initialized (i.e., seeded) by the stack

not provide any RandomGeneratorCtx

be seeded (e.g., due to a lack of entropy)

unique smart pointer to the created RNG context

if algId argument has an unsupported value or if (alg Id == kAlgIdDefault) and the CryptoProvider does

<span id="page-143-4"></span>algId identifier of target RNG algorithm. If no algId is

<span id="page-143-5"></span>initialize indicates whether the returned context shall be

CryptoErrorDomain::kBusyResource if (initialize == true) but the context currently cannot

Id=kAlgIdDefault, bool initialize=true) noexcept=0;

<span id="page-143-3"></span>5

144 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result[<MsgRecoveryPublicCtx::Uptr>](#page-234-5)

algId) noexcept=0;

CryptoErrorDomain::kUnknown

c*[\(RS\\_CRYPTO\\_02202,](#page-28-0) [RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_AP\\_00144\)](#page-17-2)*

*Symbol:* CreateRandomGeneratorCtx(AlgId algId=kAlgIdDefault, bool initialize=true)

*Syntax:* virtual ara::core::Result[<RandomGeneratorCtx::Uptr>](#page-235-4)

CryptoErrorDomain::kUnknown

*Return value:* ara::core::Result< MsgRecoveryPublic Ctx::Uptr >

Identifier

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< RandomGenerator Ctx::Uptr >

Identifier

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* CreateSigEncodePrivateCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Description:* Create a Random Number Generator (RNG) context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a message recovery public key context.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-143-1"></span>**[SWS\_CRYPT\_20741]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

*Kind:* function

<span id="page-143-0"></span>**[SWS\_CRYPT\_20754]**{DRAFT} d

*Parameters (in):*

*Errors:*

*Errors:*

unique smart pointer to the created context

different from asymmetric signature encoding with

Id) applied for the sign or MAC/AE/AEAD operation

together with the signature algorithm

if signAlgId or hashAlgId arguments have

algorithms different from the signature/MAC/AE/ AEAD and message digest respectively

if signAlgId and hashAlgId arguments specify incompatible algorithms (if signAlgId includes hash function specification) or if a crypto primitive associated with the key argument is incompatible with provided signAlgId or hashAlgId arguments

incompatible with the signAlgId argument)

if algId argument has an unsupported value

4

*Parameters (in):* algId identifier of the target asymmetric crypto algorithm

*Symbol:* CreateSignature(AlgId signAlgId, ReadOnlyMemRegion value, const RestrictedUseObject

*Syntax:* virtual ara::core::Result[<Signature::Uptrc>](#page-236-4) ara::crypto::cryp::Crypto

*Return value:* ara::core::Result< Signature::Uptrc > unique smart pointer to the created Signature object

5

145 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::crypto::cryp::CryptoProvider::CreateSigEncodePrivateCtx [\(AlgId](#page-231-4)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

Provider::CreateSignature [\(AlgId](#page-231-4) signAlgId, ReadOnlyMemRegion value,

signAlgId identifier of an applied signature/MAC/AE/AEAD

key symmetric or asymmetric key (according to signAlg

CryptoErrorDomain::kInvalidArgument if signAlgId or hashAlgId arguments specify crypto

CryptoErrorDomain::kInvalidInputSize if the value argument has invalid size (i.e.

hashAlgId identifier of a hash function algorithm applied

<span id="page-144-1"></span>crypto algorithm

unsupported values

const [RestrictedUseObject](#page-118-5) &key, [AlgId](#page-231-4) hashAlgId=kAlgIdNone)

value raw BLOB value of the signature/MAC

message recovery

*Syntax:* virtual ara::core::Result[<SigEncodePrivateCtx::Uptr>](#page-236-5)

algId) noexcept=0;

CryptoErrorDomain::kUnknown

c*[\(RS\\_CRYPTO\\_02202,](#page-28-0) [RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_AP\\_00144\)](#page-17-2)*

&key, AlgId hashAlgId=kAlgIdNone)

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kIncompatible

*Return value:* ara::core::Result< SigEncodePrivate Ctx::Uptr >

Identifier

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

Identifier

Arguments

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

noexcept=0;

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a signature encoding private key context.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-144-0"></span>**[SWS\_CRYPT\_20760]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Parameters (in):*

*Errors:*

*Errors:*

4 *Description:* Construct Signature object from directly provided components of a digital signature/MAC or

*Parameters (in):* algId identifier of the target signature crypto algorithm

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02006,](#page-21-1) [RS\\_AP\\_00144\)](#page-17-2)*

*Syntax:* virtual ara::core::Result[<SignerPrivateCtx::Uptr>](#page-236-6)

CryptoErrorDomain::kUnknown

*Syntax:* virtual ara::core::Result[<StreamCipherCtx::Uptr>](#page-237-4)

CryptoErrorDomain::kUnknown

*Parameters (in):* algId identifier of the target crypto algorithm

146 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Id) noexcept=0;

<span id="page-145-0"></span>**[SWS\_CRYPT\_20756]**{DRAFT} d

*Symbol:* CreateSignerPrivateCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< SignerPrivate Ctx::Uptr >

Identifier

*Symbol:* CreateStreamCipherCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< StreamCipher Ctx::Uptr >

Identifier

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a symmetric stream cipher context.

noexcept=0;

c*[\(RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_AP\\_00144\)](#page-17-2)*

<span id="page-145-1"></span>**[SWS\_CRYPT\_20744]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a signature private key context.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

authenticated encryption (AE/AEAD). All integers inside a digital signature BLOB value are always presented in Big Endian bytes order (i.e. MSF - Most Significant byte First).

ara::crypto::cryp::CryptoProvider::CreateSignerPrivateCtx [\(AlgId](#page-231-4) alg

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateStreamCipherCtx [\(AlgId](#page-231-4) algId)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

<span id="page-145-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-145-2"></span>unique smart pointer to the created context

different from symmetric stream cipher

if algId argument has an unsupported value

different from private key signature

<span id="page-146-2"></span>**[SWS\_CRYPT\_20742]**{DRAFT} d

*Symbol:* CreateSymmetricBlockCipherCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

CipherCtx::Uptr >

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a symmetric block cipher context.

*Symbol:* CreateSymmetricKeyWrapperCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< SymmetricKey

Identifier

c*[\(RS\\_CRYPTO\\_02104,](#page-23-2) [RS\\_CRYPTO\\_02208\)](#page-31-2)*

*Symbol:* CreateVerifierPublicCtx(AlgId algId) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

<span id="page-146-0"></span>**[SWS\_CRYPT\_20757]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a symmetric key-wrap algorithm context.

algId) noexcept=0;

CryptoErrorDomain::kUnknown

*Syntax:* virtual ara::core::Result[<VerifierPublicCtx::Uptr>](#page-228-4)

*Parameters (in):* algId identifier of the target signature crypto algorithm 5

147 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Id) noexcept=0;

WrapperCtx::Uptr >

*Return value:* ara::core::Result< SymmetricBlock

*Errors:* CryptoErrorDomain::kUnknown Identifier

[Id](#page-231-4) algId) noexcept=0;

*Syntax:* virtual ara::core::Result[<SymmetricBlockCipherCtx::Uptr>](#page-237-5)

*Syntax:* virtual ara::core::Result[<SymmetricKeyWrapperCtx::Uptr>](#page-237-6)

*Parameters (in):* algId identifier of the target crypto algorithm

*Parameters (in):* algId identifier of the target crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateSymmetricBlockCipherCtx [\(Alg](#page-231-4)

ara::crypto::cryp::CryptoProvider::CreateSymmetricKeyWrapperCtx [\(AlgId](#page-231-4)

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

ara::crypto::cryp::CryptoProvider::CreateVerifierPublicCtx [\(AlgId](#page-231-4) alg

<span id="page-146-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-146-4"></span>unique smart pointer to the created context

different from symmetric key-wrapping

<span id="page-146-5"></span>if algId argument has an unsupported value

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-146-1"></span>**[SWS\_CRYPT\_20743]**{DRAFT} d

unique smart pointer to the created context

different from public key signature verification

if algId argument has an unsupported value

4

CryptoErrorDomain::kInvalidArgument if algId argument specifies a crypto algorithm

*Return value:* ara::core::Result< VerifierPublic Ctx::Uptr >

Identifier

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< ara::core::Vector<

Value

Capacity

Resource

ara::core::Byte > >

noexcept=default;

c*[\(RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_AP\\_00144\)](#page-17-2)*

<span id="page-147-1"></span>**[SWS\_CRYPT\_20710]**{DRAFT} d

*Symbol:* ~CryptoProvider()

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-147-0"></span>**[SWS\_CRYPT\_20731]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02107\)](#page-23-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Create a signature verification public key context.

CryptoErrorDomain::kUnknown

*Syntax:* virtual ara::crypto::cryp::CryptoProvider::~CryptoProvider ()

*Symbol:* ExportPublicObject(const IOInterface &container, Serializable::FormatId format

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

Id=Serializable::kFormatDefault) noexcept=0; *Parameters (in):* container the IOInterface that contains an object for export

CryptoErrorDomain::kEmptyContainer if the container is empty

5

148 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::crypto::cryp::CryptoProvider::ExportPublicObject (const IOInterface &container, Serializable::FormatId format

formatId the CryptoProvider specific identifier of the output format

actual capacity required for the serialized data

if the container contains a secret crypto object

enough for storing result

if (serialized.empty() == false), but its capacity is not

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

<span id="page-147-2"></span>Id=Serializable::kFormatDefault)

CryptoErrorDomain::kUnexpected

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kModified

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

transport key (allowed usage: kAllowKeyExporting)

if a key loaded to the transportContext doesn't have required attributes (note: it is an optional error

transport key (allowed usage: kAllowKeyExporting)

actual capacity required for the serialized data

the wrapped crypto object data

Exportable() returning flase

condition for this method)

if the object cannot be exported due to Is

if the transportContext is not initialized

4

*Description:* Export publicly an object from a IOInterface (i.e. without an intermediate creation of a crypto

*Symbol:* ExportSecuredObject(const CryptoObject &object, SymmetricKeyWrapperCtx &transport

*Description:* Export a crypto object in a secure manner. if (serialized.empty() == true) then the method

*Symbol:* ExportSecuredObject(const IOInterface &container, SymmetricKeyWrapperCtx &transport

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* container the IOInterface that refers an object for export

5

149 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-148-2"></span>ara::crypto::cryp::CryptoProvider::ExportSecuredObject (const [Crypto](#page-114-5) [Object](#page-114-5) &object, [SymmetricKeyWrapperCtx](#page-121-4) &transportContext) noexcept=0;

transportContext the symmetric key wrap context initialized by a

returns required size only, but content of the transportContext stays unchanged! Only an

<span id="page-148-3"></span>ara::crypto::cryp::CryptoProvider::ExportSecuredObject (const IOInterface &container, [SymmetricKeyWrapperCtx](#page-121-4) &transportContext)

transportContext the symmetric key wrap context initialized by a

exportable and completed object (i.e. that have a UUID) can be exported!

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* object the crypto object for export

CryptoErrorDomain::kIncompatible

CryptoErrorDomain::kIncompleteArg

CryptoErrorDomain::kIncompatible

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

object).

c*[\(RS\\_CRYPTO\\_02105,](#page-23-3) [RS\\_CRYPTO\\_02112\)](#page-26-1)*

Context) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< ara::core::Vector<

Object

State

Object

c*[\(RS\\_CRYPTO\\_02105,](#page-23-3) [RS\\_CRYPTO\\_02112\)](#page-26-1)*

Context) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< ara::core::Vector<

noexcept=0;

ara::core::Byte > >

<span id="page-148-1"></span>**[SWS\_CRYPT\_20729]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

ara::core::Byte > >

<span id="page-148-0"></span>**[SWS\_CRYPT\_20728]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

if size of the serialized buffer is not enough for

if a key loaded to the transportContext doesn't have required attributes (note: it is an optional error

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

types in which the target key can be used (see constants in scope of RestrictedUseObject)

if allowedUsage argument is incompatible with target algorithm algId (note: it is an optional error

condition for this method)

if the transportContext is not initialized

saving the output data

condition for this method)

crypto object). if (serialized == nullptr) then the method returns required size only, but content of the transportContext stays unchanged. This method can be used for re-exporting of just

Provider::GeneratePrivateKey [\(AlgId](#page-231-4) algId, AllowedUsageFlags allowed Usage, bool isSession=false, bool isExportable=false) noexcept=0; algId the identifier of target public-private key crypto algorithm allowedUsage the flags that define a list of allowed transformations'

isSession the "session" (or "temporary") attribute for the target key (if true)

isExportable the exportability attribute of the target key (if true)

object

randomly. A common COUID should be shared for both private and public keys. Any serializable (i.e. savable/non-session or exportable) key must generate own COUID!

4

CryptoErrorDomain::kEmptyContainer if the container is empty

*Description:* Export securely an object directly from an IOInterface (i.e. without an intermediate creation of a

*Symbol:* GeneratePrivateKey(AlgId algId, AllowedUsageFlags allowedUsage, bool isSession=false, bool

*Syntax:* virtual ara::core::Result[<PrivateKey::Uptrc>](#page-234-6) ara::crypto::cryp::Crypto

*Return value:* ara::core::Result< PrivateKey::Uptrc > smart unique pointer to the created private key

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kIncompatible

*Errors:* if algId has an unsupported value

*Description:* Allocate a new private key context of correspondent type and generates the key value

*[02107,](#page-23-0) [RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_02111,](#page-25-0) [RS\\_CRYPTO\\_02115\)](#page-26-0)*

c*[\(RS\\_CRYPTO\\_02003,](#page-18-2) [RS\\_CRYPTO\\_02101,](#page-22-1) [RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_-](#page-23-0)*

150 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kIncompleteArg

CryptoErrorDomain::kIncompatible

imported object but on another transport key.

CryptoErrorDomain::kModified

Capacity

State

Object

Resource

c*[\(RS\\_CRYPTO\\_02105,](#page-23-3) [RS\\_CRYPTO\\_02112\)](#page-26-1)*

<span id="page-149-0"></span>**[SWS\_CRYPT\_20722]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Parameters (in):*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

<span id="page-149-1"></span>isExportable=false)

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

Identifier

Arguments

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Thread Safety:* Thread-safe

*Errors:*

types in which the target seed can be used (see constants in scope of RestrictedUseObject)

if allowedUsage argument is incompatible with target algorithm algId (note: it is an optional error

types in which the target key can be used (see constants in scope of RestrictedUseObject)

smart unique pointer to the created symmetric key

if algId has an unsupported value

condition for this method)

<span id="page-150-1"></span>**[SWS\_CRYPT\_20723]**{DRAFT} d

<span id="page-150-2"></span>Exportable=false)

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

Identifier

Arguments

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* GenerateSeed(AlgId algId, SecretSeed::Usage allowedUsage, bool isSession=true, bool is

*Return value:* ara::core::Result< SecretSeed::Uptrc > unique smart pointer to generated SecretSeed

*Symbol:* GenerateSymmetricKey(AlgId algId, AllowedUsageFlags allowedUsage, bool isSession=true,

5

151 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kIncompatible

*Description:* Generate a random Secret Seed object of requested algorithm.

<span id="page-150-3"></span>bool isExportable=false)

*Syntax:* virtual ara::core::Result[<SymmetricKey::Uptrc>](#page-237-7)

Exportable=false) noexcept=0;

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< Symmetric

*Errors:* CryptoErrorDomain::kUnknown Identifier

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

Key::Uptrc >

*Errors:* if algId has an unsupported value

*Syntax:* virtual ara::core::Result[<SecretSeed::Uptrc>](#page-235-5) ara::crypto::cryp::Crypto

bool isSession=true, bool isExportable=false) noexcept=0; algId the identifier of target crypto algorithm

Provider::GenerateSeed [\(AlgId](#page-231-4) algId, SecretSeed::Usage allowedUsage,

allowedUsage the lags that define a list of allowed transformations'

<span id="page-150-4"></span>isSession the "session" (or "temporary") attribute of the target seed (if true)

<span id="page-150-5"></span>isExportable the exportability attribute of the target seed (if true)

object

ara::crypto::cryp::CryptoProvider::GenerateSymmetricKey [\(AlgId](#page-231-4) algId,

<span id="page-150-6"></span>algId the identifier of target symmetric crypto algorithm allowedUsage the flags that define a list of allowed transformations'

isSession the "session" (or "temporary") attribute of the target key (if true)

isExportable the exportability attribute of the target key (if true)

object

AllowedUsageFlags allowedUsage, bool isSession=true, bool is

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Parameters (in):*

*Kind:* function

<span id="page-150-0"></span>**[SWS\_CRYPT\_20721]**{DRAFT} d

*Parameters (in):*

if allowedUsage argument is incompatible with target algorithm algId (note: it is an optional error

condition for this method)

serializable (i.e. savable/non-session or exportable) key must generate own COUID! By default Crypto Provider should use an internal instance of a best from all supported RNG (ideally

Provider::GetPayloadStorageSize (CryptoObjectType cryptoObjectType,

algId a CryptoProvider algorithm ID of the target object

value does not take into account the object's meta-information properties, but their size is fixed and common for all crypto objects independently from their actual type. During an allocation of a TrustedContainer, Crypto Providers (and Key Storage Providers) reserve space for an object's

Provider::GetSerializedSize (CryptoObjectType cryptoObjectType, [AlgId](#page-231-4) algId, Serializable::FormatId formatId=Serializable::kFormatDefault)

algId the Crypto Provider algorithm ID of the target object

<span id="page-151-2"></span>TrustedContainer (persistent or volatile)

if the arguments are incompatible

4

c*[\(RS\\_CRYPTO\\_02003,](#page-18-2) [RS\\_CRYPTO\\_02101,](#page-22-1) [RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_-](#page-23-0)*

*Description:* Allocate a new symmetric key object and fill it by a new randomly generated value. Any

*[02107,](#page-23-0) [RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_02111,](#page-25-0) [RS\\_CRYPTO\\_02115\)](#page-26-0)*

*Symbol:* GetPayloadStorageSize(CryptoObjectType cryptoObjectType, AlgId algId)

[AlgId](#page-231-4) algId) const noexcept=0; *Parameters (in):* cryptoObjectType the type of the target object

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kIncompatible

*Syntax:* virtual ara::core::Result<std::size\_t> ara::crypto::cryp::Crypto

*Return value:* ara::core::Result< std::size\_t > minimal size required for storing of the object in a

*Errors:* if any argument has an unsupported value

*Description:* Return minimally required capacity of a key slot for saving of the object's payload. Returned

*Symbol:* GetSerializedSize(CryptoObjectType cryptoObjectType, AlgId algId, Serializable::FormatId

*Syntax:* virtual ara::core::Result<std::size\_t> ara::crypto::cryp::Crypto

5

152 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

formatId=Serializable::kFormatDefault)

*Parameters (in):* cryptoObjectType the type of the target object

meta-information automatically, according to their implementation details.

CryptoErrorDomain::kIncompatible

Arguments

TRNG).

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

Identifier

Arguments

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

const noexcept=0;

<span id="page-151-0"></span>**[SWS\_CRYPT\_20724]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

<span id="page-151-1"></span>**[SWS\_CRYPT\_20725]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

4

*Return value:* ara::core::Result< std::size\_t > size required for storing of the object serialized in

*Errors:* if any argument has an unsupported value

*Symbol:* ImportPublicObject(IOInterface &container, ReadOnlyMemRegion serialized, CryptoObject Type expectedObject=CryptoObjectType::kUndefined)

*Parameters (out):* container the IOInterface for storing of the imported object

*Description:* Import publicly serialized object to a storage location pointed to by an IOInterface for following

153 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

serialized contains incorrect data then this method fails.

Provider::ImportPublicObject (IOInterface &container, ReadOnlyMem Region serialized, CryptoObjectType expectedObject=CryptoObjectType::k

serialized the memory region that contains a securely

CryptoErrorDomain::kBadObjectType if (expectedObject != CryptoObjectType::k

expected one

processing (without allocation of a crypto object). If (expectedObject != CryptoObjectType::k Unknown) and an actual object type differs from the expected one then this method fails. If the

de-serialized object

IOInterface

expectedObject the expected object type (default value CryptoObject

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::Crypto

Undefined) noexcept=0;

CryptoErrorDomain::kUnexpected

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kModified

CryptoErrorDomain::kUnreserved

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kIncompatible

*Description:* Return required buffer size for serialization of an object in specific format.

Identifier

Arguments

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< void > –

Value

Capacity

Resource

Resource

c*[\(RS\\_CRYPTO\\_02105,](#page-23-3) [RS\\_CRYPTO\\_02112\)](#page-26-1)*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

<span id="page-152-0"></span>**[SWS\_CRYPT\_20732]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Parameters (in):*

*Errors:*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

formatId the Crypto Provider specific identifier of the output format

the specified format

if any pair of the arguments are incompatible

<span id="page-152-1"></span>serialized object that should be imported to the

Type::kUnknown means without check)

if the serialized contains incorrect data

Unknown), but the actual object type differs from the

if capacity of the container is not enough to save the

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the IOInterface is not opened writable.

<span id="page-153-3"></span>serialized object that should be imported to the

Type::kUnknown means without check)

if the serialized contains incorrect data

if the transportContext is not initialized

condition for this method)

deserialized object

transport key (allowed usage: kAllowKeyImporting)

Unknown), but the actual object type differs from the

if a key loaded to the transportContext doesn't have required attributes (note: it is an optional error

if capacity of the container is not enough to save the

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the IOInterface is not opened writeable.

<span id="page-153-1"></span>**[SWS\_CRYPT\_20730]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Return value:* ara::core::Result< void > –

Value

State

Object

Capacity

Resource

Resource

c*[\(RS\\_CRYPTO\\_02105,](#page-23-3) [RS\\_CRYPTO\\_02112\)](#page-26-1)*

*Symbol:* LoadObject(const IOInterface &container) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

<span id="page-153-0"></span>**[SWS\_CRYPT\_20733]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* ImportSecuredObject(IOInterface &container, ReadOnlyMemRegion serialized, SymmetricKey

*Parameters (out):* container the IOInterface for storing of the imported object

Object=CryptoObjectType::kUndefined)

Undefined) noexcept=0;

CryptoErrorDomain::kUnexpected

CryptoErrorDomain::kIncompleteArg

CryptoErrorDomain::kIncompatible

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kModified

CryptoErrorDomain::kUnreserved

IOInterface for following processing.

*Description:* Import securely serialized object to the persistent or volatile storage represented by an

<span id="page-153-2"></span>5

154 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::Crypto

WrapperCtx &transportContext, bool isExportable=false, CryptoObjectType expected

Provider::ImportSecuredObject (IOInterface &container, ReadOnlyMem Region serialized, [SymmetricKeyWrapperCtx](#page-121-4) &transportContext, bool is Exportable=false, CryptoObjectType expectedObject=CryptoObjectType::k

serialized the memory region that contains a securely

isExportable the exportability attribute of the target object

CryptoErrorDomain::kBadObjectType if (expectedObject != CryptoObjectType::k

expected one

IOInterface transportContext the symmetric key wrap context initialized by a

expectedObject the expected object type (default value CryptoObject

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Parameters (in):*

*Errors:*

4

*Parameters (in):* container the IOInterface that contains the crypto object for

CryptoErrorDomain::kEmptyContainer if the container is empty

*Notes:* This method is one of the "binding" methods between a CryptoProvider and the Key Storage

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02002,](#page-18-1) [RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_-](#page-21-1)*

*Syntax:* virtual ara::core::Result[<PrivateKey::Uptrc>](#page-234-6) ara::crypto::cryp::Crypto

CryptoErrorDomain::kEmptyContainer if the container is empty

155 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kResourceFault if the container content is damaged

*Parameters (in):* container the IOInterface that contains the crypto object for

*Return value:* ara::core::Result< PrivateKey::Uptrc > unique smart pointer to the PrivateKey

CryptoErrorDomain::kModified

CryptoErrorDomain::kIncompatible

Resource

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02002\)](#page-18-1)*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Load a private key from the IOInterface provided.

Provider::LoadPrivateKey (const IOInterface &container) noexcept=0;

<span id="page-154-1"></span>loading

CryptoErrorDomain::kResourceFault if the container content is damaged

ara::crypto::cryp::CryptoProvider::LoadObject (const IOInterface

loading

unique smart pointer to the created object

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource belongs to another,

incompatible CryptoProvider

if the underlying resource belongs to another,

incompatible CryptoProvider

*Syntax:* virtual ara::core::Result[<CryptoObject::Uptrc>](#page-229-4)

&container) noexcept=0;

CryptoErrorDomain::kModified

CryptoErrorDomain::kIncompatible

*Return value:* ara::core::Result< CryptoObject::Uptrc >

Resource

Object

Provider.

<span id="page-154-0"></span>**[SWS\_CRYPT\_20764]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* LoadPrivateKey(const IOInterface &container) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Description:* Load any crypto object from the IOInterface provided.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*[02006\)](#page-21-1)*

*Errors:*

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource belongs to another,

incompatible CryptoProvider

if the underlying resource belongs to another,

incompatible CryptoProvider

<span id="page-155-1"></span>**[SWS\_CRYPT\_20763]**{DRAFT} d

*Symbol:* LoadPublicKey(const IOInterface &container) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

Resource

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02002\)](#page-18-1)*

<span id="page-155-2"></span>**[SWS\_CRYPT\_20765]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Load a public key from the IOInterface provided.

*Symbol:* LoadSecretSeed(const IOInterface &container)

CryptoErrorDomain::kModified

CryptoErrorDomain::kIncompatible

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

Resource

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02002\)](#page-18-1)*

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

<span id="page-155-0"></span>**[SWS\_CRYPT\_20762]**{DRAFT} d

*Kind:* function

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Load secret seed from the IOInterface provided.

*Symbol:* LoadSymmetricKey(const IOInterface &container)

*Syntax:* virtual ara::core::Result[<PublicKey::Uptrc>](#page-234-7) ara::crypto::cryp::Crypto

*Parameters (in):* container the IOInterface that contains the crypto object for

CryptoErrorDomain::kEmptyContainer if the container is empty

*Syntax:* virtual ara::core::Result[<SecretSeed::Uptrc>](#page-235-5) ara::crypto::cryp::Crypto

CryptoErrorDomain::kEmptyContainer if the container is empty

<span id="page-155-3"></span>5

156 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kResourceFault if the container content is damaged

*Parameters (in):* container the IOInterface that contains the crypto object for

*Return value:* ara::core::Result< SecretSeed::Uptrc > unique smart pointer to the SecretSeed

Provider::LoadSecretSeed (const IOInterface &container) noexcept=0;

<span id="page-155-5"></span>loading

CryptoErrorDomain::kResourceFault if the container content is damaged

*Return value:* ara::core::Result< PublicKey::Uptrc > unique smart pointer to the PublicKey

CryptoErrorDomain::kModified

CryptoErrorDomain::kIncompatible

Provider::LoadPublicKey (const IOInterface &container) noexcept=0;

<span id="page-155-4"></span>loading

*Kind:* function

*Exception Safety:* noexcept

*Errors:*

*Errors:*

unique smart pointer to the SymmetricKey

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

<span id="page-156-3"></span><span id="page-156-2"></span>case when the whole space of the plain data block is

used for the payload only

if the underlying resource belongs to another,

incompatible CryptoProvider

4

*Parameters (in):* container the IOInterface that contains the crypto object for

CryptoErrorDomain::kEmptyContainer if the container is empty

*Syntax:* virtual std::size\_t ara::crypto::cryp::CryptoService::GetBlockSize ()

*Description:* Get block (or internal buffer) size of the base algorithm. For digest, byte-wise stream cipher and

*Syntax:* virtual std::size\_t ara::crypto::cryp::CryptoService::GetMaxInputSize (bool suppressPadding=false) const noexcept=0; *Parameters (in):* suppressPadding if true then the method calculates the size for the

*Return value:* std::size\_t maximum size of the input data block in bytes

*Description:* Get maximum expected size of the input data block. suppressPadding argument and it will be

157 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

RNG contexts it is an informative method, intended only for optimization of the interface usage.

CryptoErrorDomain::kResourceFault if the container content is damaged

ara::crypto::cryp::CryptoProvider::LoadSymmetricKey (const IOInterface

loading

*Syntax:* virtual ara::core::Result[<SymmetricKey::Uptrc>](#page-237-7)

&container) noexcept=0;

CryptoErrorDomain::kModified

CryptoErrorDomain::kIncompatible

*Return value:* ara::core::Result< Symmetric

*Exception Safety:* noexcept

*Errors:*

Key::Uptrc >

Resource

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02002\)](#page-18-1)*

*Scope:* [class ara::crypto::cryp::CryptoService](#page-114-6)

*Header file:* #include "ara/crypto/cryp/crypto\_service.h"

*Symbol:* GetMaxInputSize(bool suppressPadding=false)

*Scope:* [class ara::crypto::cryp::CryptoService](#page-114-6)

*Header file:* #include "ara/crypto/cryp/crypto\_service.h"

equal to the block size.

<span id="page-156-1"></span>**[SWS\_CRYPT\_29023]**{DRAFT} d

*Kind:* function *Symbol:* GetBlockSize()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-156-0"></span>**[SWS\_CRYPT\_29021]**{DRAFT} d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Description:* Load a symmetric key from the IOInterface provided.

const noexcept=0;

*Return value:* std::size\_t size of the block in bytes

case when the whole space of the plain data block is

used for the payload only

returned by this method is independent from the suppressPadding argument and will be equal

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

<span id="page-157-1"></span>**[SWS\_CRYPT\_30217]**{DRAFT} d

*Kind:* function

<span id="page-157-0"></span>**[SWS\_CRYPT\_30216]**{DRAFT} d

<span id="page-157-2"></span>**[SWS\_CRYPT\_29022]**{DRAFT} d

*Symbol:* GetMaxOutputSize(bool suppressPadding=false)

*Syntax:* virtual std::size\_t ara::crypto::cryp::CryptoService::GetMaxOutputSize (bool suppressPadding=false) const noexcept=0; *Parameters (in):* suppressPadding if true then the method calculates the size for the

*Return value:* std::size\_t maximum size of the output data block in bytes

*Description:* Get maximum possible size of the output data block. If (IsEncryption() == true) then a value

*Syntax:* [CryptoProvider&](#page-114-4) ara::crypto::cryp::CryptoProvider::operator= (const

*Syntax:* [CryptoProvider&](#page-114-4) ara::crypto::cryp::CryptoProvider::operator= [\(Crypto](#page-114-4)

158 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* CryptoProvider & \*this, containing the contents of other

[CryptoProvider](#page-114-4) &other)=default;

*Return value:* CryptoProvider & \*this, containing the contents of other

*Parameters (in):* other the other instance

[Provider](#page-114-4) &&other)=default; *Parameters (in):* other the other instance

*Scope:* [class ara::crypto::cryp::CryptoService](#page-114-6)

*Header file:* #include "ara/crypto/cryp/crypto\_service.h"

to the block size.

*Symbol:* operator=(const CryptoProvider &other) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Symbol:* operator=(CryptoProvider &&other) *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

*Description:* Move-assign another CryptoProvider to this instance.

*Description:* Copy-assign another CryptoProvider to this instance.

<span id="page-158-0"></span>**[SWS\_CRYPT\_20802]**{DRAFT} d

*Symbol:* GetCryptoService()

*Description:* Get CryptoService instance.

<span id="page-158-1"></span>**[SWS\_CRYPT\_20812]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-115-5)

*Return value:* CryptoService::Uptr –

*Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-115-5)

*Return value:* ara::core::Result< ara::core::Vector<

Size

Capacity

Context

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h"

(defined by the algorithm)!

ara::core::Byte > >

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h"

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUninitialized

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. Encryption

159 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::crypto::cryp::DecryptorPrivateCtx::ProcessBlock (ReadOnlyMem

suppressPadding if true then the method doesn't apply the padding,

plain data

violated

with (suppressPadding == true) expects that: in.size() == GetMaxInputSize(true) && out.size() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects that: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.size() >= GetMaxOutputSize(false). Decryption expects that: in.size() == GetMaxInputSize() && out.size() >= GetMaxOutput Size(suppressPadding). The case (out.size() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppress Padding == true) the actual size of plain text should be equal to full size of the plain data block

transformation result

<span id="page-158-2"></span>but the payload should fill the whole block of the

actual size of output data (it always <= out.size()) or 0 if the input data block has incorrect content

if the mentioned above rules about the input size is

if the out.size() is not enough to store the

if the context was not initialized by a key value

Region in, bool suppressPadding=false) const noexcept=0;

*Syntax:* virtual [CryptoService::Uptr](#page-231-6) ara::crypto::cryp::DecryptorPrivate Ctx::GetCryptoService () const noexcept=0;

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Errors:*

<span id="page-159-2"></span>but the payload should fill the whole block of the

if the mentioned above rules about the input size is

the managed container for output block

if the out.size() is not enough to store the

if the context was not initialized by a key value

<span id="page-159-1"></span>**[SWS\_CRYPT\_20813]**{DRAFT} d

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Syntax:* template <typename Alloc = <implementation-defined>>

Padding=false) const noexcept;

*Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUninitialized

data block (defined by the algorithm)!

Ctx::Reset () noexcept=0;

*Template param:* Alloc a custom allocator type of the output container

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. This method

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::DecryptorPrivate

160 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::Decryptor PrivateCtx::ProcessBlock (ReadOnlyMemRegion in, bool suppress

<span id="page-159-3"></span>suppressPadding if true then the method doesn't apply the padding,

plain data

violated

sets the size of the output container according to actually saved value! Encryption with (suppressPadding == true) expects what: in.size() == GetMaxInputSize(true) && out.capacity() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects what: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.capacity() >= GetMaxOutput Size(false). Decryption expects what: in.size() == GetMaxInputSize() && out.capacity() >= Get MaxOutputSize(suppressPadding). The case (out.capacity() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppressPadding == true) the actual size of plain text should be equal to full size of the plain

transformation result

*Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-115-5)

*Return value:* ara::core::Result< ByteVector< Alloc > >

Size

Capacity

Context

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-115-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Description:* Clear the crypto context.

<span id="page-159-0"></span>**[SWS\_CRYPT\_20811]**{DRAFT} d

*Errors:*

<span id="page-160-2"></span>if the provided key object is incompatible with this

context is prohibited by the "allowed usage" restrictions of provided key object

symmetric key context

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

Service::Compare (ReadOnlyMemRegion expected, std::size\_t offset=0)

expected the memory region containing an expected digest value

offset position of the first byte in calculated digest for the

CryptoErrorDomain::kBruteForceRisk if the buffered digest belongs to a MAC/HMAC/AE/

context up to next call Start(), therefore any its part can be verified again or extracted. If (full\_ digest\_size <= offset) || (expected.size() == 0) then return false; else comparison\_size = min(expected.size(), (full\_digest\_size - offset)) bytes. This method can be implemented as

comparison starting

the Finish() method

first bytes of calculated digest

if the digest calculation was not finished by a call of

AEAD context, which was initialized by a key without kAllowSignature permission, but actual size of requested digest is less than 8 bytes (it is a protection from the brute-force attack)

<span id="page-160-0"></span>**[SWS\_CRYPT\_20810]**{DRAFT} d

*Symbol:* SetKey(const PrivateKey &key)

*Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-115-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h"

*Description:* Set (deploy) a key to the decryptor private algorithm context.

*Symbol:* Compare(ReadOnlyMemRegion expected, std::size\_t offset=0)

CryptoErrorDomain::kProcessingNot

const noexcept=0;

*Syntax:* virtual ara::core::Result<bool> ara::crypto::cryp::Digest

*Return value:* ara::core::Result< bool > true if the expected bytes sequence is identical to

*Description:* Compare the calculated digest against an expected value. Entire digest value is kept in the

"inline" after standartization of function ara::core::memcmp().

161 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Scope:* [class ara::crypto::cryp::DigestService](#page-115-7)

Finished

*Header file:* #include "ara/crypto/cryp/digest\_service.h"

<span id="page-160-1"></span>**[SWS\_CRYPT\_29013]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Parameters (in):*

*Errors:*

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::DecryptorPrivate Ctx::SetKey (const [PrivateKey](#page-117-7) &key) noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

finished by a call of the Finish() or FinishBytes()

Start() methods and was not finished yet

<span id="page-161-0"></span>**[SWS\_CRYPT\_29012]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::DigestService](#page-115-7)

*Header file:* #include "ara/crypto/cryp/digest\_service.h"

*Scope:* [class ara::crypto::cryp::DigestService](#page-115-7)

noexcept=0;

*Header file:* #include "ara/crypto/cryp/digest\_service.h"

*Scope:* [class ara::crypto::cryp::DigestService](#page-115-7)

noexcept=0;

*Header file:* #include "ara/crypto/cryp/digest\_service.h"

*Description:* Check current status of the stream processing: started or no.

*Description:* Check current status of the stream processing: finished or no.

*Description:* Get the output digest size.

<span id="page-161-2"></span>**[SWS\_CRYPT\_29015]**{DRAFT} d

const noexcept=0;

*Syntax:* virtual std::size\_t ara::crypto::cryp::DigestService::GetDigestSize ()

bytes

methods

*Return value:* std::size\_t size of the full output from this digest-function in

*Syntax:* virtual bool ara::crypto::cryp::DigestService::IsFinished () const

*Syntax:* virtual bool ara::crypto::cryp::DigestService::IsStarted () const

*Return value:* bool true if the processing was start by a call of the

162 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* bool true if a previously started stream processing was

*Kind:* function *Symbol:* GetDigestSize()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function *Symbol:* IsFinished()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function *Symbol:* IsStarted()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-161-1"></span>**[SWS\_CRYPT\_29014]**{DRAFT} d

<span id="page-162-0"></span>**[SWS\_CRYPT\_21002]**{DRAFT} d

*Symbol:* GetCryptoService()

*Description:* Get CryptoService instance.

<span id="page-162-1"></span>**[SWS\_CRYPT\_21012]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-115-4)

*Return value:* CryptoService::Uptr –

*Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-115-4)

*Return value:* ara::core::Result< ara::core::Vector<

Size

Context

ara::core::Byte > >

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h"

(defined by the algorithm)!

*Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-115-4)

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h"

*Syntax:* virtual [CryptoService::Uptr](#page-231-6) ara::crypto::cryp::EncryptorPublicCtx::Get

CryptoService () const noexcept=0;

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kUninitialized

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

in, bool suppressPadding=false) const noexcept=0;

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. Encryption

<span id="page-162-3"></span>5

163 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::crypto::cryp::EncryptorPublicCtx::ProcessBlock (ReadOnlyMemRegion

<span id="page-162-5"></span>suppressPadding if true then the method doesn't apply the padding,

plain data

violated

with (suppressPadding == true) expects that: in.size() == GetMaxInputSize(true) && out.size() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects that: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.size() >= GetMaxOutputSize(false). Decryption expects that: in.size() == GetMaxInputSize() && out.size() >= GetMaxOutput Size(suppressPadding). The case (out.size() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppress Padding == true) the actual size of plain text should be equal to full size of the plain data block

<span id="page-162-4"></span>but the payload should fill the whole block of the

actual size of output data (it always <= out.size()) or 0 if the input data block has incorrect content

if the mentioned above rules about the input size is

if the context was not initialized by a key value

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Kind:* function

<span id="page-162-2"></span>**[SWS\_CRYPT\_21013]**{DRAFT} d

*Errors:*

but the payload should fill the whole block of the

if the mentioned above rules about the input size is

the managed container for output block

if the out.size() is not enough to store the

if the context was not initialized by a key value

4

*Template param:* Alloc a custom allocator type of the output container

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. This method

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::EncryptorPublic

164 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::Encryptor PublicCtx::ProcessBlock (ReadOnlyMemRegion in, bool suppress

suppressPadding if true then the method doesn't apply the padding,

plain data

violated

sets the size of the output container according to actually saved value! Encryption with (suppressPadding == true) expects what: in.size() == GetMaxInputSize(true) && out.capacity() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects what: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.capacity() >= GetMaxOutput Size(false). Decryption expects what: in.size() == GetMaxInputSize() && out.capacity() >= Get MaxOutputSize(suppressPadding). The case (out.capacity() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppressPadding == true) the actual size of plain text should be equal to full size of the plain

transformation result

*Syntax:* template <typename Alloc = <implementation-defined>>

Padding=false) const noexcept;

*Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUninitialized

data block (defined by the algorithm)!

Ctx::Reset () noexcept=0;

*Return value:* ara::core::Result< ByteVector< Alloc > >

Size

Capacity

Context

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h"

*Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-115-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h"

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Description:* Clear the crypto context.

<span id="page-163-0"></span>**[SWS\_CRYPT\_21011]**{DRAFT} d

*Errors:*

<span id="page-164-3"></span>if the provided key object is incompatible with this

context is prohibited by the "allowed usage" restrictions of provided key object

symmetric key context

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

<span id="page-164-0"></span>**[SWS\_CRYPT\_21010]**{DRAFT} d

*Symbol:* SetKey(const PublicKey &key)

*Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-115-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h"

*Description:* Set (deploy) a key to the encryptor public algorithm context.

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

noexcept=default;

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

<span id="page-164-1"></span>**[SWS\_CRYPT\_29041]**{DRAFT} d

*Symbol:* ~ExtensionService()

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-164-2"></span>**[SWS\_CRYPT\_29045]**{DRAFT} d

*Symbol:* GetActualKeyBitLength()

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

returned.

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::EncryptorPublic Ctx::SetKey (const [PublicKey](#page-118-7) &key) noexcept=0;

*Syntax:* virtual ara::crypto::cryp::ExtensionService::~ExtensionService ()

*Syntax:* virtual std::size\_t ara::crypto::cryp::ExtensionService::GetActualKey

*Description:* Get actual bit-length of a key loaded to the context. If no key was set to the context yet then 0 is

165 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

context) in bits

*Return value:* std::size\_t actual length of a key (now set to the algorithm

BitLength () const noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-165-2"></span>**[SWS\_CRYPT\_29047]**{DRAFT} d

*Symbol:* GetActualKeyCOUID()

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Description:* Get maximal supported key length in bits.

Length () const noexcept=0;

*Syntax:* virtual CryptoObjectUid ara::crypto::cryp::ExtensionService::GetActual

*Description:* Get the COUID of the key deployed to the context this extension service is attached to. If no key was set to the context yet then an empty COUID (Nil) is returned.

*Syntax:* virtual AllowedUsageFlags ara::crypto::cryp::ExtensionService::Get

*Return value:* AllowedUsageFlags a combination of bit-flags that specifies allowed

*Description:* Get allowed usages of this context (according to the key object attributes loaded to this context).

*Syntax:* virtual std::size\_t ara::crypto::cryp::ExtensionService::GetMaxKeyBit

166 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* std::size\_t maximal supported length of the key in bits

usages of the context

If the context is not initialized by a key object yet then zero (all flags are reset) must be returned.

AllowedUsage () const noexcept=0;

KeyCOUID () const noexcept=0; *Return value:* CryptoObjectUid the COUID of the CryptoObject

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-165-1"></span>**[SWS\_CRYPT\_29044]**{DRAFT} d

*Symbol:* GetMaxKeyBitLength()

<span id="page-165-0"></span>**[SWS\_CRYPT\_29046]**{DRAFT} d

*Symbol:* GetAllowedUsage()

<span id="page-166-0"></span>**[SWS\_CRYPT\_29043]**{DRAFT} d

*Symbol:* GetMinKeyBitLength()

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Description:* Get minimal supported key length in bits.

*Symbol:* IsKeyBitLengthSupported(std::size\_t keyBitLength)

*Parameters (in):* keyBitLength length of the key in bits

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

const noexcept=0;

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Description:* Check if a key has been set to this context.

*Return value:* bool FALSE if no key has been set

*Description:* Verify supportness of specific key length by the context.

Length () const noexcept=0;

*Syntax:* virtual std::size\_t ara::crypto::cryp::ExtensionService::GetMinKeyBit

*Return value:* std::size\_t minimal supported length of the key in bits

*Syntax:* virtual bool ara::crypto::cryp::ExtensionService::IsKeyBitLength

*Return value:* bool true if provided value of the key length is supported

*Syntax:* virtual bool ara::crypto::cryp::ExtensionService::IsKeyAvailable ()

167 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Supported (std::size\_t keyBitLength) const noexcept=0;

by the context

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function *Symbol:* IsKeyAvailable()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-166-2"></span>**[SWS\_CRYPT\_29049]**{DRAFT} d

<span id="page-166-1"></span>**[SWS\_CRYPT\_29048]**{DRAFT} d

<span id="page-167-1"></span>**[SWS\_CRYPT\_30218]**{DRAFT} d

*Symbol:* operator=(const ExtensionService &other) *Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

*Symbol:* operator=(ExtensionService &&other) *Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

ara::core::Byte > >

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

CryptoErrorDomain::kProcessingNot

CryptoErrorDomain::kInvalidUsage

*Return value:* ara::core::Result< ara::core::Vector<

Started

Order

c*[\(RS\\_CRYPTO\\_02302,](#page-32-1) [RS\\_CRYPTO\\_02205\)](#page-30-0)*

*Parameters (in):* other the other instance

*Description:* Copy-assign another ExtensionService to this instance.

*Syntax:* [ExtensionService&](#page-115-6) ara::crypto::cryp::ExtensionService::operator= (const [ExtensionService](#page-115-6) &other)=default;

*Syntax:* [ExtensionService&](#page-115-6) ara::crypto::cryp::ExtensionService::operator= [\(](#page-115-6)

[ExtensionService](#page-115-6) &&other)=default;

*Return value:* ExtensionService & \*this, containing the contents of other

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Errors:* if Start() has not been successfully called before.

*Description:* Finish the digest calculation and optionally produce the "signature" object. Only after call of this method the digest can be signed, verified, extracted or compared.

168 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-167-3"></span>ara::crypto::cryp::HashFunctionCtx::Finish () noexcept=0;

output data buffer

last call to Start()

if Update() has not been called successfully after the

*Parameters (in):* other the other instance

*Description:* Move-assign another ExtensionService to this instance.

*Return value:* ExtensionService & \*this, containing the contents of other

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function *Symbol:* Finish()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-167-0"></span>**[SWS\_CRYPT\_21115]**{DRAFT} d

*Kind:* function

<span id="page-167-2"></span>**[SWS\_CRYPT\_30219]**{DRAFT} d

<span id="page-168-0"></span>**[SWS\_CRYPT\_21102]**{DRAFT} d

*Symbol:* GetDigestService()

*Description:* Get DigestService instance.

*Symbol:* GetDigest(std::size\_t offset=0)

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* ara::core::Result< ara::core::Vector<

*Errors:* CryptoErrorDomain::kProcessingNot Finished

const noexcept=0;

ara::core::Byte > >

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

ara::core::memcpy().

<span id="page-168-1"></span>**[SWS\_CRYPT\_21116]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* DigestService::Uptr –

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

*Syntax:* virtual [DigestService::Uptr](#page-232-4) ara::crypto::cryp::HashFunctionCtx::Get

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* offset position of the first byte of digest that should be

*Description:* Get requested part of calculated digest. Entire digest value is kept in the context up to next call

ara::crypto::cryp::HashFunctionCtx::GetDigest (std::size\_t offset=0)

<span id="page-168-3"></span>placed to the output buffer

below as return\_size)

the Finish() method

Start(), therefore any its part can be extracted again or verified. If (full\_digest\_size <= offset) then return\_size = 0 bytes; else return\_size = min(output.size(), (full\_digest\_size - offset)) bytes. This method can be implemented as "inline" after standartization of function

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::HashFunction

–

<span id="page-168-4"></span>to the output buffer

Ctx::GetDigest (std::size\_t offset=0) const noexcept;

*Template param:* Alloc a custom allocator type of the output container *Parameters (in):* offset position of first byte of digest that should be placed

5

169 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

number of digest bytes really stored to the output buffer (they are always <= output.size() and denoted

if the digest calculation was not finished by a call of

DigestService () const noexcept=0;

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

*Kind:* function

<span id="page-168-2"></span>**[SWS\_CRYPT\_21117]**{DRAFT} d

*Symbol:* GetDigest(std::size\_t offset=0)

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* ara::core::Result< ByteVector< Alloc > >

*Syntax:* template <typename Alloc = <implementation-defined>>

if the digest calculation was not finished by a call of

AEAD context initialized by a key without kAllow

the configured hash function expected an IV

the Finish() method

Signature permission

CryptoErrorDomain::kUsageViolation if the buffered digest belongs to a MAC/HMAC/AE/

the size of the output container according to actually saved value. Entire digest value is kept in the context up to next call Start(), therefore any its part can be extracted again or verified. If (full\_digest\_size <= offset) then return\_size = 0 bytes; else return\_size = min(output.capacity(),

4

*Description:* Get requested part of calculated digest to pre-reserved managed container. This method sets

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::HashFunction

*Description:* Initialize the context for a new data stream processing or generation (depending on the

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::HashFunction Ctx::Start (ReadOnlyMemRegion iv) noexcept=0; *Parameters (in):* iv an optional Initialization Vector (IV) or "nonce" value

5

170 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kInvalidInputSize if the size of provided IV is not supported (i.e. if it is

CryptoErrorDomain::kUnsupported if the base algorithm (or its current implementation)

false)

<span id="page-169-2"></span>not enough for the initialization)

principally doesn't support the IV variation, but provided IV value is not empty, i.e. if (iv.empty() ==

CryptoErrorDomain::kProcessingNot

(full\_digest\_size - offset)) bytes.

<span id="page-169-3"></span>Ctx::Start () noexcept=0;

Finished

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

primitive) without IV.

*Errors:* CryptoErrorDomain::kMissing Argument

*Symbol:* Start(ReadOnlyMemRegion iv)

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

*Kind:* function *Symbol:* Start()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-169-0"></span>**[SWS\_CRYPT\_21110]**{DRAFT} d

<span id="page-169-1"></span>**[SWS\_CRYPT\_21118]**{DRAFT} d

*Errors:*

4

<span id="page-170-2"></span>implementation may use the leading bytes only from the sequence.

primitive). If IV size is greater than maximally supported by the algorithm then an

CryptoErrorDomain::kInvalidInputSize if the size of provided IV is not supported (i.e. if it is

CryptoErrorDomain::kUnsupported if the base algorithm (or its current implementation)

primitive). If IV size is greater than maximally supported by the algorithm then an

not enough for the initialization)

principally doesn't support the IV variation

<span id="page-170-3"></span>if the digest calculation was not initiated by a call of

the Start() method

*Description:* Initialize the context for a new data stream processing or generation (depending on the

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::HashFunction Ctx::Start (const [SecretSeed](#page-118-6) &iv) noexcept=0; *Parameters (in):* iv the Initialization Vector (IV) or "nonce" object

*Description:* Initialize the context for a new data stream processing or generation (depending on the

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::HashFunction

*Parameters (in):* in a part of input message that should be processed

*Description:* Update the digest calculation context by a new part of the message. This method is dedicated for cases then the RestrictedUseObject is a part of the "message".

171 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Ctx::Update (const [RestrictedUseObject](#page-118-5) &in) noexcept=0;

implementation may use the leading bytes only from the sequence.

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

<span id="page-170-1"></span>**[SWS\_CRYPT\_21112]**{DRAFT} d

*Errors:*

<span id="page-170-0"></span>**[SWS\_CRYPT\_21111]**{DRAFT} d

*Symbol:* Start(const SecretSeed &iv)

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

*Symbol:* Update(const RestrictedUseObject &in) *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

*Errors:* CryptoErrorDomain::kProcessingNot Started

if the digest calculation was not initiated by a call of

<span id="page-171-4"></span>if the digest calculation was not initiated by a call of

<span id="page-171-1"></span>**[SWS\_CRYPT\_21113]**{DRAFT} d

*Symbol:* Update(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

for processing of constant tags.

<span id="page-171-5"></span>OnlyMemRegion > ctxLabel)

*Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-116-7)

*Errors:* CryptoErrorDomain::kProcessingNot Started

*Description:* Update the digest calculation context by a new part of the message.

*Errors:* CryptoErrorDomain::kProcessingNot Started

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::HashFunction Ctx::Update (ReadOnlyMemRegion in) noexcept=0; *Parameters (in):* in a part of the input message that should be

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::HashFunction Ctx::Update (std::uint8\_t in) noexcept=0; *Parameters (in):* in a byte value that is a part of input message

*Description:* Update the digest calculation context by a new part of the message. This method is convenient

*Symbol:* AgreeKey(const PublicKey &otherSideKey, CryptoAlgId targetAlgId, AllowedUsageFlags

*Syntax:* virtual ara::core::Result[<SymmetricKey::Uptrc>](#page-237-7) ara::crypto::cryp::Key

ReadOnlyMemRegion > ctxLabel) const noexcept=0;

5

172 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* otherSideKey the public key of the other side of the

AlgId targetAlgId, AllowedUsageFlags allowedUsage,

<span id="page-171-3"></span>processed

the Start() method

the Start() method

allowedUsage, ara::core::Optional< ReadOnlyMemRegion > salt, ara::core::Optional< Read

AgreementPrivateCtx::AgreeKey (const [PublicKey](#page-118-7) &otherSideKey, Crypto

ara::core::Optional< ReadOnlyMemRegion > salt, ara::core::Optional<

Key-Agreement

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

<span id="page-171-0"></span>**[SWS\_CRYPT\_21312]**{DRAFT} d

<span id="page-171-2"></span>**[SWS\_CRYPT\_21114]**{DRAFT} d

*Symbol:* Update(std::uint8\_t in)

4

*Errors:* CryptoErrc::kUninitializedContext if the context was not initialized by a key value

*Description:* Produce a common symmetric key via execution of the key-agreement algorithm between this

*Symbol:* AgreeSeed(const PublicKey &otherSideKey, ara::core::Optional< AllowedUsageFlags > allowed

*Syntax:* virtual ara::core::Result[<SecretSeed::Uptrc>](#page-235-5) ara::crypto::cryp::Key

*Return value:* ara::core::Result< SecretSeed::Uptrc > unique pointer to SecretSeed object, which contains

*Errors:* CryptoErrc::kUninitializedContext if the context was not initialized by a key value

*Description:* Produce a common secret seed via execution of the key-agreement algorithm between this

173 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

key, without creation of the intermediate SecretSeed object.

*Return value:* ara::core::Result< Symmetric

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02115\)](#page-26-0)*

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

<span id="page-172-0"></span>**[SWS\_CRYPT\_21311]**{DRAFT} d

<span id="page-172-1"></span>Usage)

*Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-116-7)

noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

Key::Uptrc >

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

targetAlgId identifier of the target symmetric algorithm (also

salt an optional salt value (if used, it should be unique

ctxLabel an optional application specific "context label" (it can

CryptoErrc::kIncompatibleObject if the public and private keys correspond to different algorithms

private key and a public key of another side. Produced SymmetricKey object has following attributes: session, non-exportable. This method can be used for direct production of the target

AgreementPrivateCtx::AgreeSeed (const [PublicKey](#page-118-7) &otherSideKey, ara::core::Optional< AllowedUsageFlags > allowedUsage) const

allowedUsage the allowed usage scope of the target seed

Key-Agreement

algorithm

CryptoErrc::kIncompatibleObject if the public and private keys correspond to different algorithms

private key and a public key of another side. Produced SecretSeed object has following

attributes: session, non-exportable, AlgID (this Key-Agreement Algorithm ID).

the key material produced by the Key-Agreement

otherSideKey the public key of the other side of the

allowedUsage the allowed usage scope of the target key

defines a target key-length)

communication parties)

for each instance of the target key)

identify purpose of the target key and/or

produced by the Key-Agreement algorithm

a unique pointer to SymmetricKey object, which contains the computed shared secret or key material

<span id="page-173-1"></span>**[SWS\_CRYPT\_21302]**{DRAFT} d

<span id="page-173-4"></span>*Symbol:* GetExtensionService()

*Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-116-7)

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-116-7)

*Return value:* ara::core::Result< void > –

Ctx::Reset () noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

*Syntax:* virtual [ExtensionService::Uptr](#page-232-7) ara::crypto::cryp::KeyAgreementPrivate Ctx::GetExtensionService () const noexcept=0;

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyAgreementPrivate

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyAgreementPrivate Ctx::SetKey (const [PrivateKey](#page-117-7) &key) noexcept=0;

174 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrc::kIncompatibleObject if the provided key object is incompatible with this

CryptoErrc::kUsageViolation if the transformation type associated with this

<span id="page-173-3"></span>private key context

context is prohibited by the "allowed usage" restrictions of provided key object

*Kind:* function

*Exception Safety:* noexcept

<span id="page-173-2"></span>**[SWS\_CRYPT\_21314]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Description:* Clear the crypto context.

*Symbol:* SetKey(const PrivateKey &key)

*Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-116-7)

*Return value:* ara::core::Result< void > –

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Parameters (in):* key the source key object

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

*Description:* Set (deploy) a key to the key agreement private algorithm context.

<span id="page-173-0"></span>**[SWS\_CRYPT\_21313]**{DRAFT} d

<span id="page-174-3"></span>derive the final SymmetricKey or SecretSeed.

<span id="page-174-1"></span>**[SWS\_CRYPT\_21315]**{DRAFT} d

*Symbol:* SetKDF(const KeyDerivationFunctionCtx &kdf) *Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-116-7)

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

must be replaced.

<span id="page-174-2"></span>Usage)

*Return value:* ara::core::Result< Symmetric

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

Key::Uptrc >

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

non-exportable.

*Description:* Decapsulate the keying data to be used for subsequent processing (e.g. secure

c*[\(RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_02115\)](#page-26-0)*

*Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6)

const noexcept=0;

*Syntax:* virtual void ara::crypto::cryp::KeyAgreementPrivateCtx::SetKDF (const [KeyDerivationFunctionCtx](#page-116-4) &kdf) const noexcept=0; *Parameters (in):* kdf the KeyDerivationFunctionCtx that shall be used to

*Description:* This interface may be used to provide a KDF in case no KDF was specified during context

*Symbol:* DecapsulateKey(ReadOnlyMemRegion input, CryptoAlgId keyingDataAlgId, KeyDerivation

*Syntax:* virtual ara::core::Result[<SymmetricKey::Uptrc>](#page-237-7) ara::crypto::cryp::Key

kekAlgId an algorithm ID of the KEK

creation or the default parameters of the specified KDF are insufficient or the specified KDF

FunctionCtx &kdf, CryptoAlgId kekAlgId, ara::core::Optional< AllowedUsageFlags > allowed

DecapsulatorPrivateCtx::DecapsulateKey (ReadOnlyMemRegion input, CryptoAlgId keyingDataAlgId, [KeyDerivationFunctionCtx](#page-116-4) &kdf, CryptoAlg Id kekAlgId, ara::core::Optional< AllowedUsageFlags > allowedUsage)

input an input buffer (its size should be equal Get

keyingDataAlgId algorithm ID of the returned symmetric key

kdf a context of a key derivation function, which should

allowedUsage the allowed usage scope of the returned symmetric

CryptoErrc::kUninitializedContext if the context was not initialized by a private key value CryptoErrc::kInvalidArgument if kekAlgId or kdf are incompatible with this context

CryptoErrc::kInvalidInputSize if this context does not support the size of input

communication). Produced SymmetricKey object has following attributes: session,

175 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

EncapsulatedSize() bytes)

be used for KEK production

key object (default = kAllowKdfMaterialAnyUsage)

unique smart pointer of the symmetric key object instantiated from the decapsulated keying data

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02115\)](#page-26-0)*

*Parameters (in):*

*Errors:*

*Kind:* function

<span id="page-174-0"></span>**[SWS\_CRYPT\_21412]**{DRAFT} d

<span id="page-175-1"></span>**[SWS\_CRYPT\_21411]**{DRAFT} d

allowedUsage) *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6)

noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6)

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

*Description:* Get fixed size of the encapsulated data block.

*Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6)

*Return value:* ExtensionService::Uptr –

<span id="page-175-4"></span>non-exportable, AlgID = this KEM AlgID.

*Symbol:* DecapsulateSeed(ReadOnlyMemRegion input, ara::core::Optional< AllowedUsageFlags >

*Syntax:* virtual ara::core::Result[<SecretSeed::Uptrc>](#page-235-5) ara::crypto::cryp::Key

*Return value:* ara::core::Result< SecretSeed::Uptrc > unique smart pointer to SecretSeed object, which

*Description:* Decapsulate key material. Produced SecretSeed object has following attributes: session,

*Syntax:* virtual std::size\_t ara::crypto::cryp::KeyDecapsulatorPrivateCtx::Get

*Syntax:* virtual [ExtensionService::Uptr](#page-232-7) ara::crypto::cryp::KeyDecapsulator

PrivateCtx::GetExtensionService () const noexcept=0;

<span id="page-175-5"></span>5

176 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

EncapsulatedSize () const noexcept=0; *Return value:* std::size\_t size of the encapsulated data block in bytes

<span id="page-175-3"></span>DecapsulatorPrivateCtx::DecapsulateSeed (ReadOnlyMemRegion input, ara::core::Optional< AllowedUsageFlags > allowedUsage) const

input a buffer with the encapsulated seed (its size should

allowedUsage the allowed usage scope of the target seed (default

buffer

CryptoErrc::kUninitializedContext if the context was not initialized by a private key value

CryptoErrc::kInvalidInputSize if this context does not support the size of input

be equal GetEncapsulatedSize() bytes)

keeps the key material decapsulated from the input

= kAllowKdfMaterialAnyUsage)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-175-0"></span>**[SWS\_CRYPT\_21402]**{DRAFT} d

*Symbol:* GetExtensionService()

<span id="page-175-2"></span>**[SWS\_CRYPT\_21416]**{DRAFT} d

*Symbol:* GetEncapsulatedSize()

*Parameters (in):*

*Errors:*

<span id="page-176-4"></span>4

*Syntax:* virtual std::size\_t ara::crypto::cryp::KeyDecapsulatorPrivateCtx::Get

*Description:* Get entropy (bit-length) of the key encryption key (KEK) material. For RSA system the returned

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyDecapsulator

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyDecapsulator

<span id="page-176-3"></span>5

177 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

PrivateCtx::SetKey (const [PrivateKey](#page-117-7) &key) noexcept=0;

PrivateCtx::Reset () noexcept=0;

value corresponds to the length of module N (minus 1). For DH-like system the returned value

KekEntropy () const noexcept=0; *Return value:* std::size\_t entropy of the KEK material in bits

corresponds to the length of module q (minus 1).

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6)

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6)

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6)

*Return value:* ara::core::Result< void > –

*Parameters (in):* key the source key object

*Return value:* ara::core::Result< void > –

*Description:* Get ExtensionService instance.

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function *Symbol:* GetKekEntropy()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Description:* Clear the crypto context.

*Symbol:* SetKey(const PrivateKey &key)

<span id="page-176-0"></span>**[SWS\_CRYPT\_21413]**{DRAFT} d

<span id="page-176-1"></span>**[SWS\_CRYPT\_21414]**{DRAFT} d

<span id="page-176-2"></span>**[SWS\_CRYPT\_21415]**{DRAFT} d

4

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyDerivation

*Parameters (in):* salt a salt value (if used, it should be unique for each

c*[\(RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_-](#page-25-0)*

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyDerivation

*Parameters (in):* salt a salt value (if used, it should be unique for each

c*[\(RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_-](#page-25-0)*

178 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

FunctionCtx::AddSecretSalt (const [SecretSeed](#page-118-6) &salt) noexcept=0;

FunctionCtx::AddSalt (ReadOnlyMemRegion salt) noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Symbol:* AddSalt(ReadOnlyMemRegion salt)

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Return value:* ara::core::Result< void > –

*Symbol:* AddSecretSalt(const SecretSeed &salt)

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Description:* Add a secret salt value stored in a SecretSeed object.

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Description:* Add a salt value stored in a (non-secret) ReadOnlyMemRegion.

<span id="page-177-0"></span>**[SWS\_CRYPT\_21512]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-177-1"></span>**[SWS\_CRYPT\_21513]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Description:* Set (deploy) a key to the key decapsulator private algorithm context.

*Errors:*

*[02111\)](#page-25-0)*

*[02111\)](#page-25-0)*

CryptoErrc::kIncompatibleObject if the provided key object is incompatible with this

CryptoErrc::kUsageViolation if the transformation type associated with this

private key context

<span id="page-177-2"></span>instance of the target key)

<span id="page-177-3"></span>instance of the target key)

context is prohibited by the "allowed usage" restrictions of provided key object

<span id="page-178-3"></span>function (0 means implementation default number)

<span id="page-178-4"></span>unique smart pointer to the created instance of

if the context was not sufficiently initialized

context now (after this method call)

<span id="page-178-2"></span>**[SWS\_CRYPT\_21514]**{DRAFT} d

*Symbol:* ConfigIterations(std::uint32\_t iterations=0) *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Symbol:* DeriveKey(bool isSession=true, bool isExportable=false) *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Symbol:* DeriveSeed(bool isSession=true, bool isExportable=false)

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Syntax:* virtual std::uint32\_t ara::crypto::cryp::KeyDerivationFunction

*Parameters (in):* iterations the required number of iterations of the base

*Return value:* std::uint32\_t actual number of the iterations configured in the

*Description:* Configure the number of iterations that will be applied by default. Implementation can restrict minimal and/or maximal value of the iterations number.

*Syntax:* virtual ara::core::Result[<SymmetricKey::Uptrc>](#page-237-7) ara::crypto::cryp::Key

*Description:* Derive a symmetric key from the provided key material and provided context configuration.

*Syntax:* virtual ara::core::Result[<SecretSeed::Uptrc>](#page-235-5) ara::crypto::cryp::Key

*Parameters (in):* isSession the "session" (or "temporary") attribute for the target

5

179 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-178-8"></span>Exportable=false) const noexcept=0;

DerivationFunctionCtx::DeriveSeed (bool isSession=true, bool is

<span id="page-178-5"></span>key (if true)

c*[\(RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_-](#page-25-0)*

Exportable=false) const noexcept=0;

DerivationFunctionCtx::DeriveKey (bool isSession=true, bool is

<span id="page-178-6"></span>isSession the "session" (or "temporary") attribute for the target key (if true)

<span id="page-178-7"></span>isExportable the exportability attribute for the target key (if true)

derived symmetric key

Ctx::ConfigIterations (std::uint32\_t iterations=0) noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*[02111,](#page-25-0) [RS\\_CRYPTO\\_02115\)](#page-26-0)*

*Kind:* function

<span id="page-178-0"></span>**[SWS\_CRYPT\_21516]**{DRAFT} d

<span id="page-178-1"></span>**[SWS\_CRYPT\_21515]**{DRAFT} d

*Return value:* ara::core::Result< Symmetric

*Errors:* CryptoErrorDomain::kUninitialized Context

Key::Uptrc >

if the context was not sufficiently initialized

4

*Return value:* ara::core::Result< SecretSeed::Uptrc > unique smart pointer to the created SecretSeed

*Description:* Derive a "slave" key material (secret seed) from the provided "master" key material and

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyDerivation

*Syntax:* virtual [ExtensionService::Uptr](#page-232-7) ara::crypto::cryp::KeyDerivation

*Syntax:* virtual std::size\_t ara::crypto::cryp::KeyDerivationFunctionCtx::Get

5

180 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

KeyIdSize () const noexcept=0;

FunctionCtx::GetExtensionService () const noexcept=0;

FunctionCtx::Reset () noexcept=0;

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-179-1"></span>**[SWS\_CRYPT\_21519]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function *Symbol:* GetKeyIdSize()

*Description:* Clear the crypto context.

<span id="page-179-0"></span>**[SWS\_CRYPT\_21517]**{DRAFT} d

*Symbol:* GetExtensionService()

<span id="page-179-2"></span>**[SWS\_CRYPT\_21524]**{DRAFT} d

*Errors:* CryptoErrorDomain::kUninitialized Context

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

*Return value:* ara::core::Result< void > –

provided context configuration.

<span id="page-179-3"></span>isExportable the exportability attribute for the target key (if true)

object

configured by the last call of the Init() method

4

*Description:* Get the fixed size of the target key ID required by diversification algorithm. Returned value is

*Syntax:* virtual AlgId ara::crypto::cryp::KeyDerivationFunctionCtx::GetTarget

*Description:* Get the symmetric algorithm ID of target (slave) key. If the context was not configured yet by a call of the Init() method then kAlgIdUndefined should be.

*Syntax:* virtual AllowedUsageFlags ara::crypto::cryp::KeyDerivationFunction Ctx::GetTargetAllowedUsage () const noexcept=0;

*Return value:* AllowedUsageFlags allowed key usage bit-flags of target keys

*Description:* Get allowed key usage of target (slave) key. The returned value depends on the source

181 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-180-2"></span>key-material allowed usage flags and the argument allowedUsage of last call of the Init() method. If the context has not yet been configured by a call of the Init() method, the allowed usage flags of the source key-material shall be returned. If the context has not yet been configured by a call of the Init() method and no source key-material has been set either, kAllow

*Return value:* AlgId the symmetric algorithm ID of the target key,

constant for each instance of the interface, i.e. independent from configuration by.

Returned value is constant for this instance of the key derivation context, i.e. independent from

returned.

*Return value:* std::size\_t size of the key ID in bytes the @c Init() call.

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

configuration by

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

AlgId () const noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

KdfMaterialAnyUsage shall be returned.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02103\)](#page-23-1)*

*Kind:* function *Symbol:* GetTargetAlgId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02103\)](#page-23-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

<span id="page-180-0"></span>**[SWS\_CRYPT\_21521]**{DRAFT} d

*Symbol:* GetTargetAllowedUsage()

<span id="page-180-1"></span>**[SWS\_CRYPT\_21520]**{DRAFT} d

<span id="page-181-1"></span>**[SWS\_CRYPT\_21522]**{DRAFT} d

*Symbol:* GetTargetKeyBitLength()

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Syntax:* virtual std::size\_t ara::crypto::cryp::KeyDerivationFunctionCtx::Get TargetKeyBitLength () const noexcept=0;

*Return value:* std::size\_t the length of target (diversified) key in bits the @c

*Description:* Get the bit-length of target (diversified) keys. Returned value is configured by the context factory method, i.e. independent from configuration by.

*Symbol:* Init(ReadOnlyMemRegion targetKeyId, AlgId targetAlgId=kAlgIdAny, AllowedUsageFlags

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyDerivation

<span id="page-181-3"></span>targetKeyId ID of the target key

*Description:* Initialize this context by setting at least the target key ID. The byte sequence provided via

c*[\(RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_02107,](#page-23-0) [RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_-](#page-25-0)*

182 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Init() calls.

allowedUsage=kAllowKdfMaterialAnyUsage, ReadOnlyMemRegion ctxLabel=ReadOnlyMem

FunctionCtx::Init (ReadOnlyMemRegion targetKeyId, AlgId targetAlgId=k AlgIdAny, AllowedUsageFlags allowedUsage=kAllowKdfMaterialAnyUsage,

ctxLabel an optional application specific "context label" (this

CryptoErrorDomain::kUsageViolation if allowedUsage specifies more usages of the

allows

argument ctxLabel can include a few fields with different meaning separated by single 0x00 byte. If (targetAlgId == kAlgIdAny) then a diversified key can be loaded to any symmetric context that supports the same key length (if the "allowed usage" flags are also satisfied)!

communication parties)

to GetTargetKeyBitLength();

types in which the target key may be used

can identify the purpose of the target key and/or

if targetAlgId specifies a cryptographic algorithm different from a symmetric one with key length equal

derived key-material than the source key-material, i.e. usage of the derived key-material may not be expanded beyond what the source key-material

ReadOnlyMemRegion ctxLabel=ReadOnlyMemRegion()) noexcept=0;

<span id="page-181-4"></span>targetAlgId the identifier of the target symmetric crypto algorithm allowedUsage bit-flags that define a list of allowed transformations'

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02103\)](#page-23-1)*

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*[02111,](#page-25-0) [RS\\_CRYPTO\\_02115\)](#page-26-0)*

<span id="page-181-0"></span>**[SWS\_CRYPT\_21523]**{DRAFT} d

<span id="page-181-2"></span>Region())

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

*Return value:* ara::core::Result< void > –

Arguments

CryptoErrorDomain::kIncompatible

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

<span id="page-182-3"></span>if the provided key object is incompatible with this

restrictions of the provided source key-material

<span id="page-182-0"></span>**[SWS\_CRYPT\_21525]**{DRAFT} d

*Symbol:* SetSourceKeyMaterial(const RestrictedUseObject &sourceKM)

*Parameters (in):* sourceKM the source key-material

CryptoErrorDomain::kIncompatible

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6)

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Description:* Get fixed size of the encapsulated data block.

*Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6)

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

*Description:* Set (deploy) key-material to the key derivation algorithm context.

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyDerivation

*Syntax:* virtual std::size\_t ara::crypto::cryp::KeyEncapsulatorPublicCtx::Get

*Syntax:* virtual [ExtensionService::Uptr](#page-232-7) ara::crypto::cryp::KeyEncapsulator

<span id="page-182-5"></span>PublicCtx::GetExtensionService () const noexcept=0;

183 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

EncapsulatedSize () const noexcept=0; *Return value:* std::size\_t size of the encapsulated data block in bytes

FunctionCtx::SetSourceKeyMaterial (const [RestrictedUseObject](#page-118-5) &source

CryptoErrorDomain::kUsageViolation if deriving a key is prohibited by the "allowed usage"

CryptoErrorDomain::kBruteForceRisk if key length of the sourceKm is below of an

symmetric key context

<span id="page-182-4"></span>internally defined limitation

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4)

KM) noexcept=0;

*Return value:* ara::core::Result< void > –

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

<span id="page-182-2"></span>**[SWS\_CRYPT\_21818]**{DRAFT} d

*Symbol:* GetEncapsulatedSize()

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

<span id="page-182-1"></span>**[SWS\_CRYPT\_21802]**{DRAFT} d

*Symbol:* GetExtensionService()

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-183-2"></span>**[SWS\_CRYPT\_21817]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6)

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Symbol:* AddKeyingData(const RestrictedUseObject &keyingData) *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6)

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Symbol:* Encapsulate(KeyDerivationFunctionCtx &kdf, CryptoAlgId kekAlgId)

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6)

*Parameters (in):* keyingData the payload to be protected

noexcept=0;

*Return value:* ara::core::Result< void > –

*Syntax:* virtual std::size\_t ara::crypto::cryp::KeyEncapsulatorPublicCtx::Get

*Description:* Get entropy (bit-length) of the key encryption key (KEK) material. For RSA system the returned

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyEncapsulator

*Description:* Add the content to be encapsulated (payload) according to RFC 5990 ("keying data"). At the moment only SymmetricKey and SecretSeed objects are supported.

<span id="page-183-5"></span>value corresponds to the length of module N (minus 1). For DH-like system the returned value

PublicCtx::AddKeyingData (const [RestrictedUseObject](#page-118-5) &keyingData)

CryptoErrc::kUsageViolation if the keyingData cannot be exported due to Crypto

CryptoErrc::kInvalidInputSize if this context does not support the size of the keying Data

CryptoErrc::kIncompatibleObject if the keyingData belongs to a different Crypto Provider

ara::crypto::cryp::KeyEncapsulatorPublicCtx::Encapsulate [\(Key](#page-116-4) [DerivationFunctionCtx](#page-116-4) &kdf, CryptoAlgId kekAlgId) const noexcept=0; kdf a context of a key derivation function, which should

kekAlgId an algorithm ID of the target KEK

5

184 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-183-3"></span>Object::IsExportable() returning FALSE

<span id="page-183-4"></span>be used for the target KEK production

KekEntropy () const noexcept=0; *Return value:* std::size\_t entropy of the KEK material in bits

corresponds to the length of module q (minus 1).

*Kind:* function *Symbol:* GetKekEntropy()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Parameters (in):*

*Kind:* function

<span id="page-183-1"></span>**[SWS\_CRYPT\_21813]**{DRAFT} d

*Errors:*

<span id="page-183-0"></span>**[SWS\_CRYPT\_21810]**{DRAFT} d

the encapsulated data as a byte-vector

4

*Errors:* CryptoErrc::kUninitializedContext if the context was not initialized by a public key value

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyEncapsulator

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::KeyEncapsulator

<span id="page-184-2"></span>PublicCtx::SetKey (const [PublicKey](#page-118-7) &key) noexcept=0;

185 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrc::kIncompatibleObject if the provided key object is incompatible with this

CryptoErrc::kUsageViolation if the transformation type associated with this

symmetric key context

context is prohibited by the "allowed usage" restrictions of provided key object

CryptoErrc::kInvalidArgument if kekAlgId or kdf are incompatible with this context

*Return value:* ara::core::Result< ara::core::Vector<

*Description:* Encapsulate the last set keying-data.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-184-1"></span>**[SWS\_CRYPT\_21816]**{DRAFT} d

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Description:* Clear the crypto context.

*Symbol:* SetKey(const PublicKey &key)

<span id="page-184-0"></span>**[SWS\_CRYPT\_21815]**{DRAFT} d

ara::core::Byte > >

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6)

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6)

*Return value:* ara::core::Result< void > –

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Parameters (in):* key the source key object

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Description:* Set (deploy) a key to the key encapsulator public algorithm context.

*Return value:* ara::core::Result< void > –

c*[\(RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_02115\)](#page-26-0)*

PublicCtx::Reset () noexcept=0;

"signature" object is identical to calculated digest and current configuration of the context respectively;

if the digest calculation was not finished by a call of

if the provided "signature" object was produced by

<span id="page-185-1"></span>**[SWS\_CRYPT\_22119]**{DRAFT} d

*Symbol:* Check(const Signature &expected)

Finished

Object

c*[\(RS\\_CRYPTO\\_02203,](#page-29-0) [RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Symbol:* Finish(bool makeSignatureObject=false) *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

Started

c*[\(RS\\_CRYPTO\\_02302,](#page-32-1) [RS\\_CRYPTO\\_02203\)](#page-29-0)*

<span id="page-185-0"></span>**[SWS\_CRYPT\_22115]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Syntax:* virtual ara::core::Result<bool> ara::crypto::cryp::MessageAuthnCode

*Parameters (in):* expected the signature object containing an expected digest

*Return value:* ara::core::Result< bool > true if value and meta-information of the provided

*Description:* Check the calculated digest against an expected "signature" object. Entire digest value is kept

*Syntax:* virtual ara::core::Result[<Signature::Uptrc>](#page-236-4) ara::crypto::cryp::Message

*Parameters (in):* makeSignatureObject if this argument is true then the method will also

*Return value:* ara::core::Result< Signature::Uptrc > unique smart pointer to created signature object, if

*Description:* Finish the digest calculation and optionally produce the "signature" object. Only after call of this

186 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

"signature" should be set to COUID of used symmetric key.

CryptoErrorDomain::kProcessingNot

CryptoErrorDomain::kIncompatible

CryptoErrorDomain::kProcessingNot

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

Ctx::Check (const [Signature](#page-119-3) &expected) const noexcept=0;

<span id="page-185-3"></span>value

but false otherwise

the Finish() method

in the context up to next call Start(), therefore it can be verified again or extracted. This method

can be implemented as "inline" after standartization of function ara::core::memcmp().

AuthnCodeCtx::Finish (bool makeSignatureObject=false) noexcept=0;

another crypto primitive type

<span id="page-185-2"></span>produce the signature object

SignatureObject == false)

the Start() method

CryptoErrorDomain::kUsageViolation if the buffered digest belongs to a MAC/HMAC/AE/

true)

method the digest can be signed, verified, extracted or compared! If the signature object produced by a keyed MAC/HMAC/AE/AEAD algorithm then the dependence COUID of the

(makeSignatureObject == true) or nullptr if (make

if the digest calculation was not initiated by a call of

AEAD context initialized by a key without kAllow Signature permission, but (makeSignatureObject ==

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

<span id="page-186-0"></span>**[SWS\_CRYPT\_22102]**{DRAFT} d

*Symbol:* GetDigestService()

*Description:* Get DigestService instance.

*Symbol:* GetDigest(std::size\_t offset=0)

*Return value:* ara::core::Result< ara::core::Vector<

Finished

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

ara::core::Byte > >

<span id="page-186-1"></span>**[SWS\_CRYPT\_22116]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Return value:* DigestService::Uptr –

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Syntax:* virtual [DigestService::Uptr](#page-232-4) ara::crypto::cryp::MessageAuthnCode Ctx::GetDigestService () const noexcept=0;

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* offset position of the first byte of digest that should be

*Description:* Get requested part of calculated digest to existing memory buffer. Entire digest value is kept in

standartization of function ara::core::memcpy().

*Syntax:* template <typename Alloc = <implementation-defined>>

offset=0) const noexcept=0;

CryptoErrorDomain::kProcessingNot

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

ara::crypto::cryp::MessageAuthnCodeCtx::GetDigest (std::size\_t

<span id="page-186-3"></span>placed to the output buffer

below as return\_size)

the Finish() method

Signature permission

CryptoErrorDomain::kUsageViolation if the buffered digest belongs to a MAC/HMAC/AE/

the context up to next call Start(), therefore any its part can be extracted again or verified. If (full\_digest\_size <= offset) then return\_size = 0 bytes; else return\_size = min(output.size(), (full\_digest\_size - offset)) bytes. This method can be implemented as "inline" after

<span id="page-186-4"></span>ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::MessageAuthn

CodeCtx::GetDigest (std::size\_t offset=0) const noexcept;

*Template param:* Alloc a custom allocator type of the output container 5

187 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

number of digest bytes really stored to the output buffer (they are always <= output.size() and denoted

if the digest calculation was not finished by a call of

AEAD context initialized by a key without kAllow

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

*Kind:* function

<span id="page-186-2"></span>**[SWS\_CRYPT\_22117]**{DRAFT} d

*Symbol:* GetDigest(std::size\_t offset=0)

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Errors:*

if the digest calculation was not finished by a call of

AEAD context initialized by a key without kAllow

4 *Parameters (in):* offset position of first byte of digest that should be placed

*Description:* Get requested part of calculated digest to pre-reserved managed container. This method sets

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MessageAuthnCode

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform=CryptoTransform::kMac

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MessageAuthnCode

5

188 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Transform::kMacGenerate) noexcept=0;

*Parameters (in):* key the source key object

<span id="page-187-2"></span>Ctx::SetKey (const [SymmetricKey](#page-121-6) &key, CryptoTransform transform=Crypto

transform the "direction" indicator: deploy the key for direct

transformation (if true) or for reverse one (if false)

*Return value:* ara::core::Result< ByteVector< Alloc > >

Finished

CryptoErrorDomain::kProcessingNot

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Return value:* ara::core::Result< void > –

Generate) *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

(full\_digest\_size - offset)) bytes.

Ctx::Reset () noexcept=0;

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Description:* Clear the crypto context.

<span id="page-187-0"></span>**[SWS\_CRYPT\_22118]**{DRAFT} d

<span id="page-187-1"></span>**[SWS\_CRYPT\_22120]**{DRAFT} d

*Errors:*

to the output buffer

the Finish() method

Signature permission

CryptoErrorDomain::kUsageViolation if the buffered digest belongs to a MAC/HMAC/AE/

the size of the output container according to actually saved value. Entire digest value is kept in the context up to next call Start(), therefore any its part can be extracted again or verified. If (full\_digest\_size <= offset) then return\_size = 0 bytes; else return\_size = min(output.capacity(),

–

if the provided key object is incompatible with this

context (taking into account the direction specified by transform) is prohibited by the "allowed usage"

if the context was not initialized by deploying a key

principally doesn't support the IV variation, but provided IV value is not empty, i.e. if (iv.empty() ==

<span id="page-188-3"></span>if the context was not initialized by deploying a key

not enough for the initialization)

symmetric key context

<span id="page-188-2"></span>restrictions of provided key object

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

Ctx::Start (ReadOnlyMemRegion iv=ReadOnlyMemRegion()) noexcept=0;

CryptoErrorDomain::kInvalidInputSize if the size of provided IV is not supported (i.e. if it is

CryptoErrorDomain::kUnsupported if the base algorithm (or its current implementation)

false)

primitive). If IV size is greater than maximally supported by the algorithm then an

4

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MessageAuthnCode

*Description:* Initialize the context for a new data stream processing or generation (depending from the

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MessageAuthnCode Ctx::Start (const [SecretSeed](#page-118-6) &iv) noexcept=0; *Parameters (in):* iv the Initialization Vector (IV) or "nonce" object

5

189 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

implementation may use the leading bytes only from the sequence.

*Parameters (in):* iv an optional Initialization Vector (IV) or "nonce" value

CryptoErrorDomain::kIncompatible

*Description:* Set (deploy) a key to the message authn code algorithm context.

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Symbol:* Start(ReadOnlyMemRegion iv=ReadOnlyMemRegion())

CryptoErrorDomain::kUninitialized

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Return value:* ara::core::Result< void > –

Context

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

<span id="page-188-0"></span>**[SWS\_CRYPT\_22110]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-188-1"></span>**[SWS\_CRYPT\_22111]**{DRAFT} d

*Symbol:* Start(const SecretSeed &iv)

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Return value:* ara::core::Result< void > –

*Errors:* CryptoErrorDomain::kUninitialized Context

*Errors:*

*Errors:*

4

*Description:* Initialize the context for a new data stream processing or generation (depending from the

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MessageAuthnCode

*Parameters (in):* in a part of input message that should be processed

*Description:* Update the digest calculation context by a new part of the message. This method is dedicated for cases then the RestrictedUseObject is a part of the "message".

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MessageAuthnCode Ctx::Update (ReadOnlyMemRegion in) noexcept=0; *Parameters (in):* in a part of the input message that should be

190 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Ctx::Update (const [RestrictedUseObject](#page-118-5) &in) noexcept=0;

implementation may use the leading bytes only from the sequence.

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

<span id="page-189-1"></span>**[SWS\_CRYPT\_22113]**{DRAFT} d

<span id="page-189-0"></span>**[SWS\_CRYPT\_22112]**{DRAFT} d

*Symbol:* Update(const RestrictedUseObject &in) *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Errors:* CryptoErrorDomain::kProcessingNot Started

*Symbol:* Update(ReadOnlyMemRegion in)

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Description:* Update the digest calculation context by a new part of the message.

*Errors:* CryptoErrorDomain::kProcessingNot Started

CryptoErrorDomain::kInvalidInputSize if the size of provided IV is not supported (i.e. if it is

CryptoErrorDomain::kUnsupported if the base algorithm (or its current implementation)

Seed object

CryptoErrorDomain::kUsageViolation if this transformation type is prohibited by the

primitive). If IV size is greater than maximally supported by the algorithm then an

not enough for the initialization)

principally doesn't support the IV variation

"allowed usage" restrictions of the provided Secret

<span id="page-189-2"></span>if the digest calculation was not initiated by a call of

if the digest calculation was not initiated by a call of

the Start() method

<span id="page-189-3"></span>processed

the Start() method

<span id="page-190-3"></span>if the digest calculation was not initiated by a call of

case when the whole space of the plain data block is

used for the payload only

returned by this method is independent from the suppressPadding argument and it will be equal

the Start() method

<span id="page-190-1"></span>**[SWS\_CRYPT\_22114]**{DRAFT} d

*Symbol:* Update(std::uint8\_t in)

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5)

*Return value:* ExtensionService::Uptr –

*Symbol:* GetMaxInputSize(bool suppressPadding=false) *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5)

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

to the block size.

*Description:* Get ExtensionService instance.

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

for processing of constant tags.

*Errors:* CryptoErrorDomain::kProcessingNot Started

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MessageAuthnCode Ctx::Update (std::uint8\_t in) noexcept=0; *Parameters (in):* in a byte value that is a part of input message

*Description:* Update the digest calculation context by a new part of the message. This method is convenient

*Syntax:* virtual [ExtensionService::Uptr](#page-232-7) ara::crypto::cryp::MsgRecoveryPublic Ctx::GetExtensionService () const noexcept=0;

*Syntax:* virtual std::size\_t ara::crypto::cryp::MsgRecoveryPublicCtx::GetMax

*Parameters (in):* suppressPadding if true then the method calculates the size for the

*Return value:* std::size\_t maximum size of the input data block in bytes

*Description:* Get maximum expected size of the input data block. If (IsEncryption() == false) then a value

191 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

InputSize (bool suppressPadding=false) const noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-190-2"></span>**[SWS\_CRYPT\_22213]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-190-0"></span>**[SWS\_CRYPT\_22210]**{DRAFT} d

*Symbol:* GetExtensionService()

case when the whole space of the plain data block is

<span id="page-191-2"></span>the output buffer actual size of output data (it always <= out.size()) or 0 if the input data block has

if the mentioned above rules about the input size is

if the context was not initialized by a key value

used for the payload only

returned by this method is independent from the suppressPadding argument and will be equal

ara::crypto::cryp::MsgRecoveryPublicCtx::DecodeAndVerify (ReadOnlyMem

violated

with (suppressPadding == true) expects that: in.size() == GetMaxInputSize(true) && out.size() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects that: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.size() >= GetMaxOutputSize(false). Decryption expects that: in.size() == GetMaxInputSize() && out.size() >= GetMaxOutput Size(suppressPadding). The case (out.size() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppress Padding == true) the actual size of plain text should be equal to full size of the plain data block

incorrect content

<span id="page-191-1"></span>**[SWS\_CRYPT\_22214]**{DRAFT} d

*Symbol:* GetMaxOutputSize(bool suppressPadding=false) *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5)

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

to the block size.

*Symbol:* DecodeAndVerify(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5)

*Return value:* ara::core::Result< ara::core::Vector<

Size

Context

ara::core::Byte > >

*Syntax:* virtual std::size\_t ara::crypto::cryp::MsgRecoveryPublicCtx::GetMax

*Parameters (in):* suppressPadding if true then the method calculates the size for the

*Return value:* std::size\_t maximum size of the output data block in bytes

*Description:* Get maximum possible size of the output data block. If (IsEncryption() == true) then a value

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. Encryption

192 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Region in) const noexcept=0; *Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kUninitialized

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

(defined by the algorithm)!

OutputSize (bool suppressPadding=false) const noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Errors:*

<span id="page-191-0"></span>**[SWS\_CRYPT\_22215]**{DRAFT} d

<span id="page-192-2"></span>**[SWS\_CRYPT\_22216]**{DRAFT} d

*Symbol:* DecodeAndVerify(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5)

*Return value:* ara::core::Result< ByteVector< Alloc > >

Size

Context

*Syntax:* template <typename Alloc = <implementation-defined>>

*Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kUninitialized

data block (defined by the algorithm)!

Ctx::Reset () noexcept=0;

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

*Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

*Template param:* Alloc a custom allocator type of the output container

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. This method

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MsgRecoveryPublic

<span id="page-192-3"></span>5

193 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::MsgRecovery PublicCtx::DecodeAndVerify (ReadOnlyMemRegion in) const noexcept;

violated

sets the size of the output container according to actually saved value! Encryption with (suppressPadding == true) expects what: in.size() == GetMaxInputSize(true) && out.capacity() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects what: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.capacity() >= GetMaxOutput Size(false). Decryption expects what: in.size() == GetMaxInputSize() && out.capacity() >= Get MaxOutputSize(suppressPadding). The case (out.capacity() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppressPadding == true) the actual size of plain text should be equal to full size of the plain

the managed container for output block

if the mentioned above rules about the input size is

if the context was not initialized by a key value

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Description:* Clear the crypto context.

*Symbol:* SetKey(const PublicKey &key)

*Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5)

<span id="page-192-0"></span>**[SWS\_CRYPT\_22211]**{DRAFT} d

<span id="page-192-1"></span>**[SWS\_CRYPT\_22212]**{DRAFT} d

*Errors:*

if the provided key object is incompatible with this

context is prohibited by the "allowed usage" restrictions of provided key object

<span id="page-193-2"></span>correspondent to this private key

required check: strong (if true) or fast (if false)

symmetric key context

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

4 *Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::MsgRecoveryPublic Ctx::SetKey (const [PublicKey](#page-118-7) &key) noexcept=0;

*Syntax:* virtual ara::core::Result[<PublicKey::Uptrc>](#page-234-7) ara::crypto::cryp::Private

Key::GetPublicKey () const noexcept=0; *Return value:* ara::core::Result< PublicKey::Uptrc > unique smart pointer to the public key

*Syntax:* virtual bool ara::crypto::cryp::PublicKey::CheckKey (bool strong

*Parameters (in):* strongCheck the severeness flag that indicates type of the

194 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Check=true) const noexcept=0;

*Return value:* bool true if the key is correct

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

*Description:* Set (deploy) a key to the msg recovery public algorithm context.

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

*Return value:* ara::core::Result< void > –

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Scope:* [class ara::crypto::cryp::PrivateKey](#page-117-7)

*Header file:* #include "ara/crypto/cryp/cryobj/private\_key.h" *Description:* Get the public key correspondent to this private key.

c*[\(RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_02115\)](#page-26-0)*

*Symbol:* CheckKey(bool strongCheck=true) *Scope:* [class ara::crypto::cryp::PublicKey](#page-118-7)

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

*Description:* Check the key for its correctness.

<span id="page-193-0"></span>**[SWS\_CRYPT\_22711]**{OBSOLETE} d

<span id="page-193-1"></span>**[SWS\_CRYPT\_22511]**{DRAFT} d

*Kind:* function *Symbol:* GetPublicKey()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

a buffer preallocated for the resulting hash value

if size of the hash buffer is not enough for storing of

pre-reserved managed container for the resulting

if capacity of the hash buffer is not enough for

if the hashFunc context is not initialized

if the hashFunc context is not initialized

<span id="page-194-0"></span>**[SWS\_CRYPT\_22712]**{DRAFT} d

*Symbol:* HashPublicKey(HashFunctionCtx &hashFunc)

ara::core::Byte > >

Func) const noexcept=0;

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kIncompleteArg

*Syntax:* template <typename Alloc = <implementation-defined>>

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kIncompleteArg

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* hashFunc a hash-function instance that should be used the

*Description:* Calculate hash of the Public Key value. The original public key value BLOB is available via the

*Template param:* Alloc a custom allocator type of the output container *Parameters (in):* hashFunc a hash-function instance that should be used the

*Description:* Calculate hash of the Public Key value. This method sets the size of the output container

195 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::crypto::cryp::PublicKey::HashPublicKey [\(HashFunctionCtx](#page-116-5) &hash

hashing

the result

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::Public Key::HashPublicKey [\(HashFunctionCtx](#page-116-5) &hashFunc) const noexcept;

hashing

according to actually saved value! The original public key value BLOB is available via the

hash value

storing of the result

*Scope:* [class ara::crypto::cryp::PublicKey](#page-118-7)

*Return value:* ara::core::Result< ara::core::Vector<

Capacity

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

*Symbol:* HashPublicKey(HashFunctionCtx &hashFunc)

*Scope:* [class ara::crypto::cryp::PublicKey](#page-118-7)

*Return value:* ara::core::Result< ByteVector< Alloc > >

Capacity

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

Serializable interface.

State

Serializable interface.

State

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

<span id="page-194-1"></span>**[SWS\_CRYPT\_22713]**{DRAFT} d

*Errors:*

*Errors:*

<span id="page-195-1"></span>**[SWS\_CRYPT\_22914]**{DRAFT} d

*Symbol:* AddEntropy(ReadOnlyMemRegion entropy) *Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-118-4)

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h"

provided entropy for future use.

*Syntax:* virtual bool ara::crypto::cryp::RandomGeneratorCtx::AddEntropy (Read

*Parameters (in):* entropy a memory region with the additional entropy value *Return value:* bool true if the method is supported and the entropy has

*Description:* Update the internal state of the RNG by mixing it with the provided additional entropy. This

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Return an allocated buffer with a generated random sequence of the requested size.

5

196 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* count number of random bytes to generate

<span id="page-195-3"></span>been updated successfully

method is optional for implementation. An implementation of this method may "accumulate"

ara::crypto::cryp::RandomGeneratorCtx::Generate (std::uint32\_t count)

CryptoErrorDomain::kBusyResource if this context implements a global RNG (i.e., the

random bytes

<span id="page-195-4"></span>a buffer filled with the generated random sequence

if this context implements a local RNG (i.e., the RNG state is controlled by the application), and has to be seeded by the application because it either has not already been seeded or ran out of entropy.

RNG state is controlled by the stack and not the application) that is currently out-of-entropy and therefore cannot provide the requested number of

OnlyMemRegion entropy) noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

*Kind:* function

<span id="page-195-0"></span>**[SWS\_CRYPT\_22902]**{DRAFT} d

*Symbol:* GetExtensionService()

*Errors:*

<span id="page-195-2"></span>**[SWS\_CRYPT\_22915]**{DRAFT} d

*Symbol:* Generate(std::uint32\_t count)

*Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-118-4)

noexcept=0;

ara::core::Byte > >

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h"

*Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-118-4)

CryptoErrorDomain::kUninitialized

*Return value:* ara::core::Result< ara::core::Vector<

Context

4

*Syntax:* virtual bool ara::crypto::cryp::RandomGeneratorCtx::Seed (ReadOnlyMem

*Return value:* bool true if the method is supported and the state has

*Syntax:* virtual bool ara::crypto::cryp::RandomGeneratorCtx::Seed (const [Secret](#page-118-6)

*Return value:* bool true if the method is supported and the state has

<span id="page-196-4"></span>5

197 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* seed a memory region with the seed value

been set successfully

<span id="page-196-3"></span>been set successfully

*Parameters (in):* seed a memory region with the seed value

*Syntax:* virtual [ExtensionService::Uptr](#page-232-7) ara::crypto::cryp::RandomGenerator Ctx::GetExtensionService () const noexcept=0;

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

*Symbol:* Seed(ReadOnlyMemRegion seed)

*Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-118-4)

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Description:* Set the internal state of the RNG using the provided seed.

Region seed) noexcept=0;

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h"

*Exception Safety:* noexcept

<span id="page-196-1"></span>**[SWS\_CRYPT\_22911]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

*Kind:* function

<span id="page-196-0"></span>**[SWS\_CRYPT\_22913]**{DRAFT} d

*Symbol:* SetKey(const SymmetricKey &key)

*Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-118-4)

<span id="page-196-2"></span>**[SWS\_CRYPT\_22912]**{DRAFT} d

*Symbol:* Seed(const SecretSeed &seed)

*Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-118-4)

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Description:* Set the internal state of the RNG using the provided seed.

[Seed](#page-118-6) &seed) noexcept=0;

4

*Syntax:* virtual bool ara::crypto::cryp::RandomGeneratorCtx::SetKey (const

*Parameters (in):* key a SymmetricKey with the key used as seed value *Return value:* bool true if the method is supported and the key has

*Syntax:* virtual [Usage](#page-235-6) ara::crypto::cryp::RestrictedUseObject::GetAllowedUsage

*Syntax:* virtual ara::core::Result[<SecretSeed::Uptr>](#page-235-7) ara::crypto::cryp::Secret

*Parameters (in):* xorDelta optional "delta" value that must be XOR-ed with the

*Return value:* ara::core::Result< SecretSeed::Uptr > unique smart pointer to "cloned" session Secret

*Description:* Clone this Secret Seed object to new session object. Created object instance is session and

value size of this seed then extra bytes of the xorDelta should be ignored.

198 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Seed::Clone (ReadOnlyMemRegion xorDelta=ReadOnlyMemRegion()) const

Seed object

non-exportable, AllowedUsageFlags attribute of the "cloned" object is identical to this attribute of the source object! If size of the xorDelta argument is less than the value size of this seed then only correspondent number of leading bytes of the original seed should be XOR-ed, but the rest should be copied without change. If size of the xorDelta argument is larger than the

*Return value:* Usage a combination of bit-flags that specifies allowed

been set successfully

applications of the object

"cloned" copy of the original seed

[SymmetricKey](#page-121-6) &key) noexcept=0;

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Description:* Set the internal state of the RNG using the provided seed.

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Description:* Get allowed usages of this object.

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6)

noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Scope:* [class ara::crypto::cryp::RestrictedUseObject](#page-118-5)

() const noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/restricted\_use\_object.h"

*Symbol:* Clone(ReadOnlyMemRegion xorDelta=ReadOnlyMemRegion())

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-197-1"></span>**[SWS\_CRYPT\_24811]**{DRAFT} d

*Symbol:* GetAllowedUsage()

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

<span id="page-197-0"></span>**[SWS\_CRYPT\_23011]**{DRAFT} d

if this object and the from argument are associated with incompatible cryptographic algorithms

<span id="page-198-0"></span>**[SWS\_CRYPT\_23012]**{OBSOLETE} d

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6)

Object

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Symbol:* JumpFrom(const SecretSeed &from, std::int64\_t steps)

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SecretSeed::Jump

*Description:* Set value of this seed object as a "jump" from an initial state to specified number of steps,

*Syntax:* virtual [SecretSeed&](#page-118-6) ara::crypto::cryp::SecretSeed::Jump (std::int64\_t

*Parameters (in):* steps number of "steps" for jumping (forward or backward)

*Description:* Set value of this seed object as a "jump" from it's current state to specified number of steps,

*Syntax:* virtual [SecretSeed&](#page-118-6) ara::crypto::cryp::SecretSeed::Next () noexcept=0; 5

199 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* SecretSeed & reference to this updated object

*Return value:* ara::core::Result< void > reference to this updated object

CryptoErrorDomain::kIncompatible

From (const [SecretSeed](#page-118-6) &from, std::int64\_t steps) noexcept=0;

steps number of steps for the "jump"

from source object that keeps the initial value for jumping from

CryptoErrorDomain::kInvalidInputSize if value size of the from seed is less then value size of this one

according to "counting" expression defined by a cryptographic algorithm associated with this object. steps may have positive and negative values that correspond to forward and backward direction of the "jump" respectively, but 0 value means only copy from value to this seed object.

from the current state

according to "counting" expression defined by a cryptographic algorithm associated with this object. steps may have positive and negative values that correspond to forward and backward direction of the "jump" respectively, but 0 value means no changes of the current seed value.

Seed size of the from argument always must be greater or equal of this seed size.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* function *Symbol:* Next()

<span id="page-198-2"></span>**[SWS\_CRYPT\_23014]**{OBSOLETE} d

*Symbol:* Jump(std::int64\_t steps)

<span id="page-198-1"></span>**[SWS\_CRYPT\_23013]**{OBSOLETE} d

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6)

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6)

steps) noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Parameters (in):*

*Errors:*

4

*Description:* Set next value of the secret seed according to "counting" expression defined by a cryptographic

*Syntax:* virtual [SecretSeed&](#page-118-6) ara::crypto::cryp::SecretSeed::operatorˆ= (const

*Description:* XOR value of this seed object with another one and save result to this object. If seed sizes in

*Syntax:* virtual [SecretSeed&](#page-118-6) ara::crypto::cryp::SecretSeed::operatorˆ= (Read

*Description:* XOR value of this seed object with provided memory region and save result to this object. If

number of leading bytes of this seed object should be updated.

200 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

seed sizes in this object and in the source argument are different then only correspondent

[SecretSeed](#page-118-6) &source) noexcept=0;

bytes in this seed object should be updated.

OnlyMemRegion source) noexcept=0; *Parameters (in):* source right argument for the XOR operation *Return value:* SecretSeed & reference to this updated object

*Parameters (in):* source right argument for the XOR operation *Return value:* SecretSeed & reference to this updated object

(little-endian notation, i.e. first byte is least significant). .

algorithm associated with this object. If the associated cryptographic algorithm doesn't specify a "counting" expression then generic increment operation must be implemented as default

this object and in the source argument are different then only correspondent number of leading

*Return value:* SecretSeed & –

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Symbol:* operatorˆ=(const SecretSeed &source) *Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6)

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Symbol:* operatorˆ=(ReadOnlyMemRegion source) *Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6)

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

<span id="page-199-1"></span>**[SWS\_CRYPT\_23016]**{DRAFT} d

<span id="page-199-0"></span>**[SWS\_CRYPT\_23015]**{DRAFT} d

<span id="page-200-2"></span>**[SWS\_CRYPT\_19906]**{DRAFT} d

*Symbol:* CryptoException(ara::core::ErrorCode err) *Scope:* [class ara::crypto::CryptoException](#page-314-5)

*Parameters (in):* err the ErrorCode

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h" *Description:* Construct a new CryptoException from an ErrorCode.

*Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-119-4)

*Return value:* ExtensionService::Uptr –

*Description:* Extension service member class.

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

*Symbol:* GetMaxInputSize(bool suppressPadding=false) *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-119-4)

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

to the block size.

*Syntax:* explicit ara::crypto::CryptoException::CryptoException ( ara::core::ErrorCode err) noexcept;

*Syntax:* virtual [ExtensionService::Uptr](#page-232-7) ara::crypto::cryp::SigEncodePrivate Ctx::GetExtensionService () const noexcept=0;

*Syntax:* virtual std::size\_t ara::crypto::cryp::SigEncodePrivateCtx::GetMax

*Parameters (in):* suppressPadding if true then the method calculates the size for the

*Return value:* std::size\_t maximum size of the input data block in bytes

*Description:* Get maximum expected size of the input data block. If (IsEncryption() == false) then a value

201 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-200-4"></span>InputSize (bool suppressPadding=false) const noexcept=0;

<span id="page-200-3"></span>case when the whole space of the plain data block is

used for the payload only

returned by this method is independent from the suppressPadding argument and it will be equal

*Kind:* function

*Exception Safety:* noexcept

<span id="page-200-0"></span>**[SWS\_CRYPT\_23210]**{DRAFT} d

*Symbol:* GetExtensionService()

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-200-1"></span>**[SWS\_CRYPT\_23213]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

case when the whole space of the plain data block is

<span id="page-201-2"></span>the output buffer actual size of output data (it always <= out.size()) or 0 if the input data block has

if the mentioned above rules about the input size is

if the context was not initialized by a key value

used for the payload only

returned by this method is independent from the suppressPadding argument and will be equal

ara::crypto::cryp::SigEncodePrivateCtx::SignAndEncode (ReadOnlyMem

incorrect content

violated

with (suppressPadding == true) expects that: in.size() == GetMaxInputSize(true) && out.size() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects that: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.size() >= GetMaxOutputSize(false). Decryption expects that: in.size() == GetMaxInputSize() && out.size() >= GetMaxOutput Size(suppressPadding). The case (out.size() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppress Padding == true) the actual size of plain text should be equal to full size of the plain data block

<span id="page-201-1"></span>**[SWS\_CRYPT\_23214]**{DRAFT} d

*Symbol:* GetMaxOutputSize(bool suppressPadding=false) *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-119-4)

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

to the block size.

*Symbol:* SignAndEncode(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-119-4)

*Return value:* ara::core::Result< ara::core::Vector<

Size

Context

ara::core::Byte > >

*Syntax:* virtual std::size\_t ara::crypto::cryp::SigEncodePrivateCtx::GetMax

*Parameters (in):* suppressPadding if true then the method calculates the size for the

*Return value:* std::size\_t maximum size of the output data block in bytes

*Description:* Get maximum possible size of the output data block. If (IsEncryption() == true) then a value

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. Encryption

202 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Region in) const noexcept=0; *Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kUninitialized

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

(defined by the algorithm)!

OutputSize (bool suppressPadding=false) const noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Errors:*

<span id="page-201-0"></span>**[SWS\_CRYPT\_23215]**{DRAFT} d

<span id="page-202-2"></span>**[SWS\_CRYPT\_23216]**{DRAFT} d

*Symbol:* SignAndEncode(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-119-4)

*Return value:* ara::core::Result< ByteVector< Alloc > >

Size

Context

*Syntax:* template <typename Alloc = <implementation-defined>>

*Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kUninitialized

data block (defined by the algorithm)!

Ctx::Reset () noexcept=0;

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-119-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

*Template param:* Alloc a custom allocator type of the output container

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. This method

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SigEncodePrivate

<span id="page-202-3"></span>5

203 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::SigEncode PrivateCtx::SignAndEncode (ReadOnlyMemRegion in) const noexcept;

violated

sets the size of the output container according to actually saved value! Encryption with (suppressPadding == true) expects what: in.size() == GetMaxInputSize(true) && out.capacity() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects what: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.capacity() >= GetMaxOutput Size(false). Decryption expects what: in.size() == GetMaxInputSize() && out.capacity() >= Get MaxOutputSize(suppressPadding). The case (out.capacity() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppressPadding == true) the actual size of plain text should be equal to full size of the plain

the managed container for output block

if the mentioned above rules about the input size is

if the context was not initialized by a key value

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Description:* Clear the crypto context.

*Symbol:* SetKey(const PrivateKey &key)

*Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-119-4)

<span id="page-202-0"></span>**[SWS\_CRYPT\_23211]**{DRAFT} d

<span id="page-202-1"></span>**[SWS\_CRYPT\_23212]**{DRAFT} d

*Errors:*

if the provided key object is incompatible with this

context is prohibited by the "allowed usage" restrictions of provided key object

symmetric key context

algorithm specification)

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

4 *Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SigEncodePrivate Ctx::SetKey (const [PrivateKey](#page-117-7) &key) noexcept=0;

*Syntax:* virtual [CryptoPrimitiveId::AlgId](#page-230-5) ara::crypto::cryp::Signature::GetHash

*Return value:* CryptoPrimitiveId::AlgId ID of used hash algorithm only (without signature

*Syntax:* virtual std::size\_t ara::crypto::cryp::Signature::GetRequiredHashSize

204 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

*Description:* Set (deploy) a key to the sig encode private algorithm context.

AlgId () const noexcept=0;

*Description:* Get an ID of hash algorithm used for this signature object production.

c*[\(RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_CRYPTO\\_02203,](#page-29-0) [RS\\_CRYPTO\\_02205\)](#page-30-0)*

*Return value:* std::size\_t required hash size in bytes

() const noexcept=0;

*Description:* Get the hash size required by current signature algorithm.

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Scope:* [class ara::crypto::cryp::Signature](#page-119-3)

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

<span id="page-203-0"></span>**[SWS\_CRYPT\_23311]**{DRAFT} d

*Kind:* function *Symbol:* GetHashAlgId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-203-1"></span>**[SWS\_CRYPT\_23312]**{DRAFT} d

*Symbol:* GetRequiredHashSize()

*Scope:* [class ara::crypto::cryp::Signature](#page-119-3)

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

signature algorithm specification does not include a

concrete hash function

<span id="page-204-1"></span>**[SWS\_CRYPT\_29003]**{DRAFT} d

*Symbol:* GetRequiredHashAlgId()

*Scope:* [class ara::crypto::cryp::SignatureService](#page-119-5)

*Header file:* #include "ara/crypto/cryp/signature\_service.h"

*Description:* Get an ID of hash algorithm required by current signature algorithm.

HashSize () const noexcept=0; *Return value:* std::size\_t required hash size in bytes

*Syntax:* virtual [CryptoPrimitiveId::AlgId](#page-230-5) ara::crypto::cryp::Signature

*Return value:* CryptoPrimitiveId::AlgId required hash algorithm ID or kAlgIdAny if the

*Syntax:* virtual std::size\_t ara::crypto::cryp::SignatureService::GetRequired

*Syntax:* virtual std::size\_t ara::crypto::cryp::SignatureService::GetSignature

205 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Service::GetRequiredHashAlgId () const noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-204-2"></span>**[SWS\_CRYPT\_29004]**{DRAFT} d

*Symbol:* GetSignatureSize()

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-204-0"></span>**[SWS\_CRYPT\_29002]**{DRAFT} d

*Symbol:* GetRequiredHashSize()

*Scope:* [class ara::crypto::cryp::SignatureService](#page-119-5)

*Header file:* #include "ara/crypto/cryp/signature\_service.h"

*Scope:* [class ara::crypto::cryp::SignatureService](#page-119-5)

*Header file:* #include "ara/crypto/cryp/signature\_service.h"

*Description:* Get the hash size required by current signature algorithm.

Size () const noexcept=0;

*Return value:* std::size\_t size of the signature value in bytes

*Description:* Get size of the signature value produced and required by the current algorithm.

<span id="page-205-3"></span>if the provided key object is incompatible with this

context is prohibited by /// the "allowed usage"

restrictions of provided key object

symmetric key context

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

<span id="page-205-1"></span>**[SWS\_CRYPT\_23510]**{DRAFT} d

*Symbol:* GetSignatureService()

*Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-120-5)

*Return value:* SignatureService::Uptr –

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-120-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

*Description:* Get SignatureService instance.

*Syntax:* virtual [SignatureService::Uptr](#page-236-7) ara::crypto::cryp::SignerPrivate Ctx::GetSignatureService () const noexcept=0;

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SignerPrivate

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SignerPrivate Ctx::SetKey (const [PrivateKey](#page-117-7) &key) noexcept=0;

206 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Ctx::Reset () noexcept=0;

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

*Kind:* function

*Exception Safety:* noexcept

<span id="page-205-2"></span>**[SWS\_CRYPT\_23516]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Description:* Clear the crypto context.

*Symbol:* SetKey(const PrivateKey &key)

*Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-120-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

*Description:* Set (deploy) a key to the signer private algorithm context.

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

<span id="page-205-0"></span>**[SWS\_CRYPT\_23515]**{DRAFT} d

<span id="page-206-0"></span>**[SWS\_CRYPT\_23511]**{DRAFT} d

MemRegion()) *Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-120-5)

*Symbol:* SignPreHashed(const HashFunctionCtx &hashFn, ReadOnlyMemRegion context=ReadOnly

*Syntax:* virtual ara::core::Result[<Signature::Uptrc>](#page-236-4) ara::crypto::cryp::Signer

*Return value:* ara::core::Result< Signature::Uptrc > unique smart pointer to serialized signature

*Description:* Sign a provided digest value stored in the hash-function context. This method must put the

*Symbol:* Sign(ReadOnlyMemRegion value, ReadOnlyMemRegion context=ReadOnlyMemRegion())

5

207 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

CryptoErrorDomain::kProcessingNot

CryptoErrorDomain::kUninitialized

Finished

Context

*Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-120-5)

*Return value:* ara::core::Result< ara::core::Vector<

Context

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

ara::core::Byte > >

CryptoErrorDomain::kUninitialized

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

value must be supplied!

Region context=ReadOnlyMemRegion()) const noexcept=0;

<span id="page-206-2"></span>PrivateCtx::SignPreHashed (const [HashFunctionCtx](#page-116-5) &hashFn, ReadOnlyMem

digest value ready for sign

depends from concrete algorithm)

signature algorithm specification of this context

this context was not initialized by a key value

if the method hash.Finish() was not called before the

hashFn a finalized hash-function context that contains a

context an optional user supplied "context" (its support

CryptoErrorDomain::kInvalidArgument if hash-function algorithm does not comply with the

hash-function algorithm ID and a COUID of the used key-pair to the resulting signature object! The user supplied context may be used for such algorithms as: Ed25519ctx, Ed25519ph, Ed448ph. If the target algorithm doesn't support the context argument then the empty (default)

ara::crypto::cryp::SignerPrivateCtx::Sign (ReadOnlyMemRegion value, ReadOnlyMemRegion context=ReadOnlyMemRegion()) const noexcept=0; value the (pre-)hashed or direct message value that

context an optional user supplied "context" (its support

<span id="page-206-3"></span>should be signed

output buffer

incorrect / unsupported

CryptoErrorDomain::kInvalidInputSize if size of the input value or context arguments are

depends from concrete algorithm)

actual size of the signature value stored to the

if the context was not initialized by a key value

unsupported) size

call of this method

CryptoErrorDomain::kInvalidInputSize if the user supplied context has incorrect (or

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-206-1"></span>**[SWS\_CRYPT\_23512]**{DRAFT} d

*Parameters (in):*

*Errors:*

4 *Description:* Sign a directly provided hash or message value. This method can be used for implementation

*Symbol:* SignPreHashed(AlgId hashAlgId, ReadOnlyMemRegion hashValue, ReadOnlyMemRegion

*Syntax:* virtual ara::core::Result[<Signature::Uptrc>](#page-236-4) ara::crypto::cryp::Signer

*Return value:* ara::core::Result< Signature::Uptrc > unique smart pointer to serialized signature

*Description:* Sign a directly provided digest value and create the Signature object. This method must put the

*Symbol:* Sign(ReadOnlyMemRegion value, ReadOnlyMemRegion context=ReadOnlyMemRegion())

*Template param:* Alloc a custom allocator type of the output container 5

208 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* template <typename Alloc = <implementation-defined>>

MemRegion()) const noexcept;

hashAlgId hash function algorithm ID

<span id="page-207-2"></span>context=ReadOnlyMemRegion())

CryptoErrorDomain::kUninitialized

supplied!

*Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-120-5)

noexcept=0;

Context

*Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-120-5)

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

value must be supplied!

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Kind:* function

<span id="page-207-1"></span>**[SWS\_CRYPT\_23514]**{DRAFT} d

<span id="page-207-0"></span>**[SWS\_CRYPT\_23513]**{DRAFT} d

of the "multiple passes" signature algorithms that process a message directly, i.e. without "pre-hashing" (like Ed25519ctx). But also this method is suitable for implementation of the traditional signature schemes with pre-hashing (like Ed25519ph, Ed448ph, ECDSA). If the target algorithm doesn't support the context argument then the empty (default) value must be

PrivateCtx::SignPreHashed (AlgId hashAlgId, ReadOnlyMemRegion hash Value, ReadOnlyMemRegion context=ReadOnlyMemRegion()) const

hashValue hash function value (resulting digest without any truncations)

context an optional user supplied "context" (its support

CryptoErrorDomain::kInvalidArgument if hash-function algorithm does not comply with the

hash-function algorithm ID and a COUID of the used key-pair to the resulting signature object! The user supplied context may be used for such algorithms as: Ed25519ctx, Ed25519ph, Ed448ph. If the target algorithm doesn't support the context argument then the empty (default)

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::SignerPrivate Ctx::Sign (ReadOnlyMemRegion value, ReadOnlyMemRegion context=ReadOnly

unsupported) size

CryptoErrorDomain::kInvalidInputSize if the user supplied context has incorrect (or

depends from concrete algorithm)

signature algorithm specification of this context

this context was not initialized by a key value

4

*Description:* Sign a directly provided hash or message value. This method can be used for implementation

*Syntax:* virtual std::size\_t ara::crypto::cryp::StreamCipherCtx::CountBytesIn

*Description:* Count number of bytes now kept in the context cache. In block-wise modes if an application has

*Syntax:* std::size\_t ara::crypto::cryp::StreamCipherCtx::EstimateMaxInputSize (std::size\_t outputCapacity) const noexcept;

5

209 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* outputCapacity capacity of the output buffer *Return value:* std::size\_t maximum number of input bytes

supplied input data chunks with incomplete last block then the context saves the rest part of the last (incomplete) block to internal "cache" memory and wait a next call for additional input to

*Return value:* std::size\_t number of bytes now kept in the context cache

*Parameters (in):*

*Errors:*

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

<span id="page-208-1"></span>**[SWS\_CRYPT\_23621]**{DRAFT} d

<span id="page-208-0"></span>**[SWS\_CRYPT\_23620]**{DRAFT} d

*Symbol:* CountBytesInCache()

*Return value:* ara::core::Result< ByteVector< Alloc > >

Capacity

Context

supplied!

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

complete this block.

*Symbol:* EstimateMaxInputSize(std::size\_t outputCapacity)

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUninitialized

<span id="page-208-2"></span>Cache () const noexcept=0;

value the (pre-)hashed or direct message value that

context an optional user supplied "context" (its support

–

CryptoErrorDomain::kInvalidInputSize if size of the input value or context arguments are

enough

of the "multiple passes" signature algorithms that process a message directly, i.e. without "pre-hashing" (like Ed25519ctx). But also this method is suitable for implementation of the traditional signature schemes with pre-hashing (like Ed25519ph, Ed448ph, ECDSA). This method sets the size of the output container according to actually saved value! If the target algorithm doesn't support the context argument then the empty (default) value must be

should be signed

incorrect / unsupported

depends from concrete algorithm)

if capacity of the output signature container is not

if the context was not initialized by a key value

4

*Description:* Estimate maximal number of input bytes that may be processed for filling of an output buffer

*Syntax:* std::size\_t ara::crypto::cryp::StreamCipherCtx::EstimateRequired

*Return value:* std::size\_t required capacity of the output buffer (in bytes)

*Description:* Estimate minimal required capacity of the output buffer, which is enough for saving a result of

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

5

210 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Capacity (std::size\_t inputSize, bool isFinal=false) const noexcept;

isFinal flag that indicates processing of the last data chunk (if true)

ara::crypto::cryp::StreamCipherCtx::FinishBytes (ReadOnlyMemRegion in)

<span id="page-209-2"></span>an output data buffer

Start() method

if capacity of the output buffer is not enough

if data processing was not started by a call of the

if the input and output buffers intersect

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-209-0"></span>**[SWS\_CRYPT\_23618]**{DRAFT} d

<span id="page-209-1"></span>**[SWS\_CRYPT\_23622]**{DRAFT} d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

without overflow.

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Symbol:* FinishBytes(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* ara::core::Result< ara::core::Vector<

Capacity

Intersect

Started

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

noexcept=0;

ara::core::Byte > >

*Parameters (in):* in an input data buffer

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kInOutBuffers

CryptoErrorDomain::kProcessingNot

input data processing.

*Symbol:* EstimateRequiredCapacity(std::size\_t inputSize, bool isFinal=false)

*Parameters (in):* inputSize size of input data

4 *Description:* Processe the final part of message (that may be not aligned to the block-size boundary). If (Is

((CryptoTransform::kEncrypt == GetTransformation().Value()) ? 2 : 1)

Ctx::FinishBytes (ReadOnlyMemRegion in) noexcept; *Template param:* Alloc a custom allocator type of the output container *Parameters (in):* in an input data buffer The input buffer must not point

*Description:* Processe the final part of message (that may be not aligned to the block-size boundary). This

*Syntax:* virtual [BlockService::Uptr](#page-229-6) ara::crypto::cryp::StreamCipherCtx::Get

5

211 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-210-2"></span>BlockService () const noexcept=0;

used for processing of a whole message in a single call (in any mode)!

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

<span id="page-210-0"></span>**[SWS\_CRYPT\_23602]**{DRAFT} d

*Symbol:* GetBlockService()

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* BlockService::Uptr –

*Errors:*

<span id="page-210-1"></span>**[SWS\_CRYPT\_23619]**{DRAFT} d

*Symbol:* FinishBytes(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* ara::core::Result< ByteVector< Alloc > >

Capacity

Intersect

Started

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Syntax:* template <typename Alloc = <implementation-defined>>

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kInOutBuffers

CryptoErrorDomain::kProcessingNot

BytewiseMode() == false) then it must be: bs = GetBlockSize(), out.size() >= (((in.size() + bs \*

1) / bs) \* bs) If (IsBytewiseMode() == true) then it must be: out.size() >= in.size() The input and output buffers must not intersect! Usage of this method is mandatory for processing of the last data chunk in block-wise modes! This method may be used for processing of a whole message in a single call (in any mode)! in an input data buffer an output data buffer CryptoError Domain::kInsufficientCapacity if capacity of the output buffer is not enough CryptoError Domain::kInOutBuffersIntersect if the input and output buffers intersect CryptoErrorDomain::k ProcessingNotStarted if data processing was not started by a call ofthe Start() method

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::StreamCipher

Start() method

method sets the size of the output container according to actually saved value. If (IsBytewise Mode() == false) then it must be: bs = GetBlockSize(), out.capacity() >= (((in.size() + bs \* ((CryptoTransform::kEncrypt == GetTransformation.Value()) ? 2 : 1) - 1) / bs) \* bs) If (Is BytewiseMode() == true) then it must be: out.capacity() >= in.size() Usage of this method is mandatory for processing of the last data chunk in block-wise modes! This method may be

inside the output container!

a managed container for output data

if the input and output buffers intersect

if capacity of the output container is not enough

if data processing was not started by a call of the

byte-by-byte (without padding up to the block boundary) and false if only the block-by-block (only full blocks can be processed, the padding is

<span id="page-211-3"></span>if the transformation direction of this context is configurable during an initialization, but the context

was not initialized yet

mandatory)

4

*Syntax:* virtual bool ara::crypto::cryp::StreamCipherCtx::IsBytewiseMode ()

*Syntax:* virtual ara::core::Result<CryptoTransform> ara::crypto::cryp::Stream CipherCtx::GetTransformation () const noexcept=0;

<span id="page-211-5"></span>5

212 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Get the kind of transformation configured for this context: kEncrypt or kDecrypt.

*Return value:* bool true if the mode can process messages the

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

<span id="page-211-1"></span>**[SWS\_CRYPT\_23612]**{DRAFT} d

*Symbol:* IsSeekableMode()

<span id="page-211-2"></span>**[SWS\_CRYPT\_23624]**{DRAFT} d

*Symbol:* GetTransformation()

*Description:* Get BlockService instance.

<span id="page-211-0"></span>**[SWS\_CRYPT\_23611]**{DRAFT} d

*Symbol:* IsBytewiseMode()

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

<span id="page-211-4"></span>const noexcept=0;

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Description:* Check the operation mode for the bytewise property.

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Errors:* CryptoErrorDomain::kUninitialized Context

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* ara::core::Result< CryptoTransform > CryptoTransform

4 *Syntax:* virtual bool ara::crypto::cryp::StreamCipherCtx::IsSeekableMode ()

*Return value:* bool true the seek operation is supported in the current

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

ara::crypto::cryp::StreamCipherCtx::ProcessBlocks (ReadOnlyMemRegion

CryptoErrorDomain::kInvalidInputSize if size of the input buffer is not divisible by the block

Start() method

method that doesn't use the internal cache buffer! It can be used only before processing of any non-aligned to the block-size boundary data. Pointers to the input and output buffers must be aligned to the block-size boundary! The input and output buffers may completely coincide, but

<span id="page-212-2"></span>an output data buffer

size (see GetBlockSize())

if sizes of the input and output buffers are not equal

if the input and output buffers partially intersect

if the data processing was not started by a call of the

if this method is called after processing of non-aligned data (to the block-size boundary)

mode and false otherwise

const noexcept=0;

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Symbol:* ProcessBlocks(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* ara::core::Result< ara::core::Vector<

Arguments

Intersect

Order

Started

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Symbol:* ProcessBlocks(ReadWriteMemRegion inOut) *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

in) noexcept=0;

ara::core::Byte > >

*Parameters (in):* in an input data buffer

CryptoErrorDomain::kIncompatible

CryptoErrorDomain::kInOutBuffers

CryptoErrorDomain::kInvalidUsage

CryptoErrorDomain::kProcessingNot

they must not partially intersect!

*Description:* Processe initial parts of message aligned to the block-size boundary. It is a copy-optimized

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::StreamCipher

5

213 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Ctx::ProcessBlocks (ReadWriteMemRegion inOut) noexcept=0;

*Description:* Check if the seek operation is supported in the current mode.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

<span id="page-212-1"></span>**[SWS\_CRYPT\_23615]**{DRAFT} d

*Errors:*

<span id="page-212-0"></span>**[SWS\_CRYPT\_23614]**{DRAFT} d

4 *Parameters (inout):* inOut an input and output data buffer, i.e. the whole buffer

*Description:* Processe initial parts of message aligned to the block-size boundary. It is a copy-optimized

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Processe a non-final part of message (that is not aligned to the block-size boundary). If (Is

5

214 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* ara::core::Result< void > –

Order

Started

*Symbol:* ProcessBytes(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* ara::core::Result< ara::core::Vector<

Capacity

Intersect

Started

*Symbol:* ProcessBytes(ReadOnlyMemRegion in) *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

in) noexcept=0;

ara::core::Byte > >

*Parameters (in):* in an input data buffer

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kInOutBuffers

CryptoErrorDomain::kProcessingNot

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

CryptoErrorDomain::kInvalidUsage

CryptoErrorDomain::kProcessingNot

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

<span id="page-213-1"></span>**[SWS\_CRYPT\_23617]**{DRAFT} d

*Errors:*

<span id="page-213-0"></span>**[SWS\_CRYPT\_23616]**{DRAFT} d

*Errors:*

should be updated

size (see GetBlockSize())

if this method is called after processing of non-aligned data (to the block-size boundary)

if the data processing was not started by a call of the

CryptoErrorDomain::kInvalidInputSize if size of the inOut buffer is not divisible by the block

Start() method

method that doesn't use internal cache buffer! It can be used up to first non-block aligned data processing. Pointer to the input-output buffer must be aligned to the block-size boundary!

ara::crypto::cryp::StreamCipherCtx::ProcessBytes (ReadOnlyMemRegion

<span id="page-213-2"></span>an output data buffer

Start() method

BytewiseMode() == false) then it must be: bs = GetBlockSize(), out.size() >= (((in.size() + bs - 1) / bs) \* bs) If (IsBytewiseMode() == true) then it must be: out.size() >= in.size() The input and output buffers must not intersect! This method is "copy inefficient", therefore it should be used only in conditions when an application cannot control the chunking of the original message!

if the output buffer has capacity insufficient for

if data processing was not started by a call of the

placing of the transformation result

if the input and output buffers intersect

4

Ctx::ProcessBytes (ReadOnlyMemRegion in) noexcept;

*Template param:* Alloc a custom allocator type of the output container

*Description:* Processes a non-final part of message (that is not aligned to the block-size boundary). This

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::StreamCipher

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::StreamCipher

5

215 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Ctx::Seek (std::int64\_t offset, bool fromBegin=true) noexcept=0; offset the offset value in bytes, relative to begin or current

fromBegin the starting point for positioning within the stream:

<span id="page-214-2"></span>position in the gamma stream

from begin (if true) or from current position (if false)

Ctx::Reset () noexcept=0;

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::StreamCipher

output container

: CryptoErrorDomain::kProcessingNotStarted if data

method

method sets size of the output container according to actually saved value. If (IsBytewiseMode() == false) then it must be: bs = GetBlockSize(), out.capacity() >= (((in.size() + bs - 1) / bs) \* bs) If (IsBytewiseMode() == true) then it must be: out.capacity() >= in.size() This method is "copy inefficient", therefore it should be used only in conditions when an application cannot control the chunking of the original message! The input buffer must not point inside the output container!

a managed container for the output data

if capacity of the output container is not enough

if the input buffer points inside of the preallocated

processing was not started by a call of the Start()

*Syntax:* template <typename Alloc = <implementation-defined>>

*Parameters (in):* in an input data buffer

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kInOutBuffers

*Return value:* ara::core::Result< ByteVector< Alloc > >

Capacity

Intersect

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Symbol:* Seek(std::int64\_t offset, bool fromBegin=true) *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Parameters (in):*

*Kind:* function

*Description:* Clear the crypto context.

<span id="page-214-1"></span>**[SWS\_CRYPT\_23613]**{DRAFT} d

<span id="page-214-0"></span>**[SWS\_CRYPT\_23627]**{DRAFT} d

*Errors:*

if the data processing was not started by a call of the

fromBegin argument), i.e. it points before begin of the stream (note: it is an optional error condition)

<span id="page-215-2"></span>transformation (if true) or for reverse one (if false)

if the provided key object is incompatible with this

context (taking into account the direction specified by transform) is prohibited by the "allowed usage"

4

*Description:* Set the position of the next byte within the stream of the encryption/decryption gamma.

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform=CryptoTransform::kEncrypt)

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::StreamCipher

Transform::kEncrypt) noexcept=0;

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

CryptoErrorDomain::kUnsupported if the seek operation is not supported by the current mode

CryptoErrorDomain::kInvalidArgument if the offset is not aligned to the required boundary

Ctx::SetKey (const [SymmetricKey](#page-121-6) &key, CryptoTransform transform=Crypto

transform the "direction" indicator: deploy the key for direct

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

Ctx::Start (ReadOnlyMemRegion iv=ReadOnlyMemRegion()) noexcept=0;

symmetric key context

<span id="page-215-3"></span>restrictions of provided key object

Start() method CryptoErrorDomain::kBelowBoundary if the offset value is incorrect (in context of the the

(see IsBytewiseMode())

*Return value:* ara::core::Result< void > –

Started

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Description:* Set (deploy) a key to the stream chiper algorithm context.

*Symbol:* Start(ReadOnlyMemRegion iv=ReadOnlyMemRegion())

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::StreamCipher

*Parameters (in):* iv an optional Initialization Vector (IV) or "nonce" value 5

216 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

<span id="page-215-1"></span>**[SWS\_CRYPT\_23625]**{DRAFT} d

*Kind:* function

CryptoErrorDomain::kProcessingNot

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02304\)](#page-33-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-215-0"></span>**[SWS\_CRYPT\_23623]**{DRAFT} d

*Errors:*

if the context was not initialized by deploying a key

principally doesn't support the IV variation, but provided IV value is not empty, i.e. if (iv.empty() ==

if the context was not initialized by deploying a key

"allowed usage" restrictions of the provided Secret

not enough for the initialization)

principally doesn't support the IV variation

not enough for the initialization)

4

*Description:* Initialize the context for a new data stream processing or generation (depending from the

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::StreamCipher Ctx::Start (const [SecretSeed](#page-118-6) &iv) noexcept=0; *Parameters (in):* iv the Initialization Vector (IV) or "nonce" object

*Description:* Initialize the context for a new data stream processing or generation (depending from the

*Syntax:* virtual [CryptoService::Uptr](#page-231-6) ara::crypto::cryp::SymmetricBlockCipher Ctx::GetCryptoService () const noexcept=0; 5

217 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-216-2"></span>implementation may use the leading bytes only from the sequence.

implementation may use the leading bytes only from the sequence.

CryptoErrorDomain::kInvalidInputSize if the size of provided IV is not supported (i.e. if it is

CryptoErrorDomain::kUnsupported if the base algorithm (or its current implementation)

false)

CryptoErrorDomain::kInvalidInputSize if the size of provided IV is not supported (i.e. if it is

CryptoErrorDomain::kUnsupported if the base algorithm (or its current implementation)

Seed object

CryptoErrorDomain::kUsageViolation if this transformation type is prohibited by the

primitive). If IV size is greater than maximally supported by the algorithm then an

primitive). If IV size is greater than maximally supported by the algorithm then an

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

Context

CryptoErrorDomain::kUninitialized

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Kind:* function

<span id="page-216-0"></span>**[SWS\_CRYPT\_23702]**{DRAFT} d

*Symbol:* GetCryptoService()

*Errors:*

<span id="page-216-1"></span>**[SWS\_CRYPT\_23626]**{DRAFT} d

*Symbol:* Start(const SecretSeed &iv)

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3)

Context

CryptoErrorDomain::kUninitialized

*Errors:*

4

<span id="page-217-2"></span>ara::crypto::cryp::SymmetricBlockCipherCtx::GetTransformation () const

ara::crypto::cryp::SymmetricBlockCipherCtx::ProcessBlock (ReadOnlyMem

: CryptoErrorDomain::kInvalidInputSize if the boolean

the block-size.

suppressPadding if true then this method doesn't apply padding,

Region in, bool suppressPadding=false) const noexcept=0;

if SetKey() has not been called yet.

hence the input buffer be of the same size as the block-size, i.e. either the data to be processed exactly fits the block-size or the user must apply

the output buffer containing the transformation result

parameter \ARApiRef{suppressPadding} was set to TRUE and the provided input buffer does not match

if the context was not initialized by calling SetKey()

padding to the same effect.

*Return value:* CryptoService::Uptr –

*Description:* Get CryptoService instance.

<span id="page-217-1"></span>**[SWS\_CRYPT\_23711]**{DRAFT} d

*Symbol:* GetTransformation()

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3) *Syntax:* virtual ara::core::Result<CryptoTransform>

*Return value:* ara::core::Result< CryptoTransform > CryptoTransform

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3)

*Return value:* ara::core::Result< ara::core::Vector<

Context

ara::core::Byte > >

*Description:* Get the kind of transformation configured for this context: kEncrypt or kDecrypt.

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Parameters (in):* in the input data block

CryptoErrorDomain::kUninitialized

*Description:* Process (encrypt / decrypt) an input block according to the configuration.

218 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h"

noexcept=0;

*Errors:* CryptoErrorDomain::kUninitialized Context,

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Errors:*

<span id="page-217-0"></span>**[SWS\_CRYPT\_23716]**{DRAFT} d

<span id="page-218-2"></span>but the payload should fill the whole block of the

if the mentioned above rules about the input size is

the managed container for output block

if the out.size() is not enough to store the

if the context was not initialized by a key value

<span id="page-218-0"></span>**[SWS\_CRYPT\_23717]**{DRAFT} d

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Syntax:* template <typename Alloc = <implementation-defined>>

Padding=false) const noexcept;

*Parameters (in):* in the input data block

CryptoErrorDomain::kIncorrectInput

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUninitialized

*Description:* Process (encrypt / decrypt) an input block according to the configuration.

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Errors:* if the context was not initialized by a key value

*Description:* Process (encrypt / decrypt) an input block according to the configuration. The in must have a

219 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Region in) const noexcept=0; *Parameters (in):* in an input data buffer

CryptoErrorDomain::kUninitialized

be aligned to the block-size boundary!

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h"

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h"

*Template param:* Alloc a custom allocator type of the output container

ara::core::Result<ByteVector<Alloc> > ara::crypto::cryp::Symmetric BlockCipherCtx::ProcessBlock (ReadOnlyMemRegion in, bool suppress

suppressPadding if true then the method doesn't apply the padding,

plain data

violated

ara::crypto::cryp::SymmetricBlockCipherCtx::ProcessBlocks (ReadOnlyMem

CryptoErrorDomain::kInvalidInputSize if size of the input buffer is not divisible by the block

size that is divisible by the block size (see GetBlockSize()). The pointer to the input buffer must

<span id="page-218-3"></span>an output data buffer

size (see GetBlockSize())

transformation result

*Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3)

*Return value:* ara::core::Result< ByteVector< Alloc > >

Size

Capacity

Context

*Symbol:* ProcessBlocks(ReadOnlyMemRegion in)

*Return value:* ara::core::Result< ara::core::Vector<

Context

*Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3)

ara::core::Byte > >

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-32-1)*

<span id="page-218-1"></span>**[SWS\_CRYPT\_23715]**{DRAFT} d

*Errors:*

of input data and false otherwise

was not initialized yet

if the transformation direction of this context is configurable during an initialization, but the context

<span id="page-219-3"></span>transformation (if true) or for reverse one (if false)

if the provided key object belongs to a different

context (taking into account the direction specified by transform) is prohibited by the "allowed usage"

CryptoProvider instance

restrictions of provided key object

<span id="page-219-1"></span>**[SWS\_CRYPT\_23712]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3)

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h"

Clear the crypto context.

*Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3)

*Return value:* ara::core::Result< void > –

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

<span id="page-219-2"></span>**[SWS\_CRYPT\_24013]**{DRAFT} d

*Kind:* function

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Description:* Set (deploy) a key to the symmetric algorithm context.

*Symbol:* CalculateWrappedKeySize(std::size\_t keyLength) *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

*Syntax:* virtual std::size\_t ara::crypto::cryp::SymmetricKeyWrapper

<span id="page-219-4"></span>5

220 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Errors:* CryptoErrorDomain::kUninitialized Context

c*[\(RS\\_CRYPTO\\_02309,](#page-37-1) [RS\\_CRYPTO\\_02108\)](#page-24-1)*

<span id="page-219-0"></span>**[SWS\_CRYPT\_23710]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SymmetricBlock

*Return value:* ara::core::Result< void > true if the transformation requires the maximum size

*Description:* Indicate that the currently configured transformation accepts only complete blocks of input data.

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform=CryptoTransform::kEncrypt)

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SymmetricBlock

transform=CryptoTransform::kEncrypt) noexcept=0;

CipherCtx::SetKey (const [SymmetricKey](#page-121-6) &key, CryptoTransform

transform the "direction" indicator: deploy the key for direct

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

Ctx::CalculateWrappedKeySize (std::size\_t keyLength) const noexcept=0;

CipherCtx::Reset () noexcept=0;

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

4

*Description:* Calculate size of the wrapped key in bytes from original key length in bits. This method can be useful for some implementations different from RFC3394 / RFC5649.

*Syntax:* virtual [ExtensionService::Uptr](#page-232-7) ara::crypto::cryp::SymmetricKeyWrapper Ctx::GetExtensionService () const noexcept=0;

*Syntax:* virtual std::size\_t ara::crypto::cryp::SymmetricKeyWrapperCtx::GetMax

*Description:* Get maximum length of the target key supported by the implementation. This method can be useful for some implementations different from RFC3394 / RFC5649.

*Syntax:* virtual std::size\_t ara::crypto::cryp::SymmetricKeyWrapperCtx::Get TargetKeyGranularity () const noexcept=0;

<span id="page-220-4"></span>5

221 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

TargetKeyLength () const noexcept=0; *Return value:* std::size\_t maximum length of the target key in bits

*Parameters (in):* keyLength original key length in bits *Return value:* std::size\_t size of the wrapped key in bytes

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

*Return value:* std::size\_t size of the block in bytes

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-220-2"></span>**[SWS\_CRYPT\_24012]**{DRAFT} d

<span id="page-220-3"></span>*Symbol:* GetMaxTargetKeyLength()

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-220-1"></span>**[SWS\_CRYPT\_24011]**{DRAFT} d

*Symbol:* GetTargetKeyGranularity()

<span id="page-220-0"></span>**[SWS\_CRYPT\_24002]**{DRAFT} d

*Symbol:* GetExtensionService()

4

*Description:* Get expected granularity of the target key (block size). If the class implements RFC3394 (KW

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SymmetricKeyWrapper

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::SymmetricKeyWrapper

222 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Ctx::SetKey (const [SymmetricKey](#page-121-6) &key, CryptoTransform transform)

transform the "direction" indicator: deploy the key for direct

CryptoErrorDomain::kUsageViolation if the transformation type associated with this

symmetric key context

restrictions of provided key object

<span id="page-221-2"></span>transformation (if true) or for reverse one (if false)

if the provided key object is incompatible with this

context (taking into account the direction specified by transform) is prohibited by the "allowed usage"

without padding) then this method should return 8 (i.e. 8 octets = 64 bits). If the class

implements RFC5649 (KW with padding) then this method should return 1 (i.e. 1 octet = 8 bits).

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

*Return value:* ara::core::Result< void > –

Ctx::Reset () noexcept=0;

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform)

*Parameters (in):* key the source key object

CryptoErrorDomain::kIncompatible

*Description:* Set (deploy) a key to the symmetric key wrapper algorithm context.

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

noexcept=0;

*Return value:* ara::core::Result< void > –

Object

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Thread Safety:* Thread-safe

<span id="page-221-1"></span>**[SWS\_CRYPT\_24019]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Description:* Clear the crypto context.

<span id="page-221-0"></span>**[SWS\_CRYPT\_24018]**{DRAFT} d

<span id="page-222-1"></span>**[SWS\_CRYPT\_24017]**{DRAFT} d

allowedUsage) *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4) *Syntax:* template <typename ExpectedKey>

noexcept;

*Return value:* ara::core::Result< typename Expected Key::Uptrc >

Context

<span id="page-222-2"></span>Usage)

*Return value:* ara::core::Result< RestrictedUse

Context

*Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

noexcept=0;

Object::Uptrc >

CryptoErrorDomain::kUninitialized

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Symbol:* UnwrapConcreteKey(ReadOnlyMemRegion wrappedKey, AlgId algId, AllowedUsageFlags

ara::core::Result<typename ExpectedKey::Uptrc>

*Errors:* CryptoErrorDomain::kInvalidInputSize if the size of provided wrapped key is unsupported

*Description:* Execute the "key unwrap" operation for provided BLOB and produce a Key object of expected

*Symbol:* UnwrapKey(ReadOnlyMemRegion wrappedKey, AlgId algId, AllowedUsageFlags allowed

*Errors:* CryptoErrorDomain::kInvalidInputSize if the size of provided wrapped key is unsupported

5

223 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Template param:* ExpectedKey the expected type of concrete key

CryptoErrorDomain::kUninitialized

type. For additional details see UnwrapKey()

*Syntax:* virtual ara::core::Result[<RestrictedUseObject::Uptrc>](#page-228-5)

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

ara::crypto::cryp::SymmetricKeyWrapperCtx::UnwrapConcreteKey (ReadOnly MemRegion wrappedKey, AlgId algId, AllowedUsageFlags allowedUsage)

algId an identifier of the target symmetric crypto algorithm

allowedUsage bit-flags that define a list of allowed transformations'

types in which the target key can be used

keeps unwrapped key material

unique smart pointer to ExpectedKey object, which

if the context was not initialized by a key value

types in which the target key can be used

unique smart pointer to Key object, which keeps

if the context was not initialized by a key value

wrappedKey a memory region that contains wrapped key

ara::crypto::cryp::SymmetricKeyWrapperCtx::UnwrapKey (ReadOnlyMem Region wrappedKey, AlgId algId, AllowedUsageFlags allowedUsage) const

wrappedKey a memory region that contains wrapped key

algId an identifier of the target symmetric crypto algorithm

allowedUsage bit-flags that define a list of allowed transformations'

unwrapped key material

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02115\)](#page-26-0)*

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-222-0"></span>**[SWS\_CRYPT\_24016]**{DRAFT} d

*Parameters (in):*

4 *Description:* Execute the "key unwrap" operation for provided BLOB and produce Key object. This method

*Symbol:* UnwrapSeed(ReadOnlyMemRegion wrappedSeed, AlgId targetAlgId, SecretSeed::Usage

*Return value:* ara::core::Result< SecretSeed::Uptrc > unique smart pointer to SecretSeed object, which

*Errors:* CryptoErrorDomain::kInvalidInputSize if the size of provided wrapped seed is unsupported

*Description:* Execute the "key unwrap" operation for provided BLOB and produce SecretSeed object. This

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* key a key that should be wrapped

[RestrictedUseObject](#page-118-5) &key) const noexcept=0;

5

224 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

from the target one!

allowedUsage) *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

*Syntax:* virtual ara::core::Result[<SecretSeed::Uptrc>](#page-235-5)

CryptoErrorDomain::kUninitialized

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Symbol:* WrapKeyMaterial(const RestrictedUseObject &key) *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4)

ara::core::Byte > >

*Return value:* ara::core::Result< ara::core::Vector<

Context

const noexcept=0;

c*[\(RS\\_CRYPTO\\_02115\)](#page-26-0)*

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-223-1"></span>**[SWS\_CRYPT\_24014]**{DRAFT} d

<span id="page-223-0"></span>**[SWS\_CRYPT\_24015]**{DRAFT} d

should be compliant to RFC3394 or RFC5649, if implementation is based on the AES block cipher and applied to an AES key. The created Key object has following attributes: session and non-exportable (because it was imported without meta-information)! SymmetricKey may be unwrapped in following way: SymmetricKey::Uptrc key = SymmetricKey::Cast(Unwrap Key(wrappedKey, ...)); PrivateKey may be unwrapped in following way: PrivateKey::Uptrc key = PrivateKey::Cast(UnwrapKey(wrappedKey, ...)); In both examples the Cast() method may additionally throw the BadObjectTypeException if an actual type of the unwrapped key differs

<span id="page-223-3"></span>ara::crypto::cryp::SymmetricKeyWrapperCtx::UnwrapSeed (ReadOnlyMem Region wrappedSeed, AlgId targetAlgId, SecretSeed::Usage allowedUsage)

wrappedSeed a memory region that contains wrapped seed targetAlgId the target symmetric algorithm identifier (also

method should be compliant to RFC3394 or RFC5649, if implementation is based on the AES block cipher and applied to an AES key material. The created SecretSeed object has following attributes: session and non-exportable (because it was imported without meta-information).

ara::crypto::cryp::SymmetricKeyWrapperCtx::WrapKeyMaterial (const

<span id="page-223-2"></span>–

allowedUsage allowed usage scope of the target seed

defines a target seed-length)

keeps unwrapped key material

if the context was not initialized by a key value

if the size of the wrapped buffer is not enough for

if the context was not initialized by a key value

storing the result

compliant to RFC3394 or RFC5649, if an implementation is based on the AES block cipher and applied to an AES key. Method CalculateWrappedKeySize() can be used for size calculation of

CryptoErrorDomain::kInvalidInputSize if the key object has an unsupported length

4

*Description:* Execute the "key wrap" operation for the provided key material. This method should be

*Syntax:* virtual [SignatureService::Uptr](#page-236-7) ara::crypto::cryp::VerifierPublic Ctx::GetSignatureService () const noexcept=0;

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::VerifierPublic

*Syntax:* virtual ara::core::Result<void> ara::crypto::cryp::VerifierPublic Ctx::SetKey (const [PublicKey](#page-118-7) &key) noexcept=0; 5

225 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-224-3"></span>Ctx::Reset () noexcept=0;

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUninitialized

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

the required output buffer.

Capacity

Context

*Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-224-2"></span>**[SWS\_CRYPT\_24116]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function *Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-24-1)*

*Kind:* function

*Description:* Clear the crypto context.

*Symbol:* SetKey(const PublicKey &key)

*Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-121-5)

<span id="page-224-0"></span>**[SWS\_CRYPT\_24115]**{DRAFT} d

<span id="page-224-1"></span>**[SWS\_CRYPT\_24102]**{DRAFT} d

*Symbol:* GetSignatureService()

*Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-121-5)

*Return value:* SignatureService::Uptr –

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

*Description:* Extension service member class.

*Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-121-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

*Errors:*

4

*Symbol:* VerifyPrehashed(CryptoAlgId hashAlgId, ReadOnlyMemRegion hashValue, const Signature &signature, ReadOnlyMemRegion context=ReadOnlyMemRegion())

*Syntax:* virtual ara::core::Result<bool> ara::crypto::cryp::VerifierPublic

<span id="page-225-5"></span>hashAlgId hash function algorithm ID

*Return value:* ara::core::Result< bool > true if the signature was verified successfully and

*Description:* Verify signature by a digest value stored in the hash-function context. This is a pass-through

amd then calls the verify() interface from SWS\_CRYPT\_24113.

226 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-225-4"></span>signature the signature object for verification

MemRegion()) const noexcept=0;

CryptoErrc::kIncompatibleObject if the provided key object is incompatible with this

CryptoErrc::kUsageViolation if the transformation type associated with this

Ctx::VerifyPrehashed (CryptoAlgId hashAlgId, ReadOnlyMemRegion hash Value, const [Signature](#page-119-3) &signature, ReadOnlyMemRegion context=ReadOnly

<span id="page-225-1"></span>hashValue hash function value (resulting digest without any truncations)

<span id="page-225-2"></span>context an optional user supplied "context" (its support

false otherwise

AlgId of this context

CryptoErrc::kProcessingNotFinished if the method hashFn.Finish() was not called before this method call CryptoErrc::kInvalidArgument if the CryptoAlgId of hashFn differs from the Crypto

CryptoErrc::kInvalidInputSize if the size of the supplied context is incompatible

interface to SWS\_CRYPT\_24113 for developer convenience, i.e. it adds additional input checks

depends from concrete algorithm)

with the configured signature algorithm.

symmetric key context

<span id="page-225-3"></span>context is prohibited by the "allowed usage" restrictions of provided key object

*Parameters (in):* key the source key object

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

c*[\(RS\\_CRYPTO\\_02001,](#page-17-1) [RS\\_CRYPTO\\_02003\)](#page-18-2)*

*Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-121-5)

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

<span id="page-225-0"></span>**[SWS\_CRYPT\_24111]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Parameters (in):*

*Errors:*

*Description:* Set (deploy) a key to the verifier public algorithm context.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-226-0"></span>**[SWS\_CRYPT\_24112]**{DRAFT} d

*Symbol:* Verify(ReadOnlyMemRegion value, ReadOnlyMemRegion signature, ReadOnlyMemRegion

*Syntax:* virtual ara::core::Result<bool> ara::crypto::cryp::VerifierPublic

*Return value:* ara::core::Result< bool > true if the signature was verified successfully and

*Errors:* CryptoErrc::kUninitializedContext if the context was not initialized by a key value

as: Ed25519ctx, Ed25519ph, Ed448ph.

Region context=ReadOnlyMemRegion())

*Description:* Verify signature BLOB by a directly provided hash or message value. This method can be used

*Symbol:* VerifyPrehashed(const HashFunctionCtx &hashFn, const Signature &signature, ReadOnlyMem

5

227 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result<bool> ara::crypto::cryp::VerifierPublic

Ctx::Verify (ReadOnlyMemRegion value, ReadOnlyMemRegion signature, ReadOnlyMemRegion context=ReadOnlyMemRegion()) const noexcept=0; value the (pre-)hashed or direct message value that

signature the signature BLOB for the verification (the BLOB

bytes)

false otherwise

context an optional user supplied "context" (its support

CryptoErrc::kInvalidInputSize if the context argument has unsupported size

for implementation of the "multiple passes" signature algorithms that process a message directly, i.e. without "pre-hashing" (like Ed25519ctx). But also this method is suitable for implementation of the traditional signature schemes with pre-hashing (like Ed25519ph, Ed448ph, ECDSA). If the target algorithm doesn't support the context argument then the empty (default) value must be supplied! The user supplied context may be used for such algorithms

Ctx::VerifyPrehashed (const [HashFunctionCtx](#page-116-5) &hashFn, const [Signature](#page-119-3) &signature, ReadOnlyMemRegion context=ReadOnlyMemRegion()) const

context an optional user supplied "context" (its support

<span id="page-226-2"></span>depends from concrete algorithm)

hashFn hash function to be used for hashing signature the signature object for the verification

<span id="page-226-3"></span>should be verified

contains a plain sequence of the digital signature components located in fixed/maximum length fields defined by the algorithm specification, and each component is presented by a raw bytes sequence padded by zeroes to full length of the field; e.g. in case of (EC)DSA-256 (i.e. length of the q module is 256 bits) the signature BLOB must have two fixed-size fields: 32 + 32 bytes, for R and S components respectively, i.e. total BLOB size is 64

depends from concrete algorithm)

context=ReadOnlyMemRegion())

*Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-121-5)

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

*Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-121-5)

noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Parameters (in):*

*Kind:* function

<span id="page-226-1"></span>**[SWS\_CRYPT\_24113]**{DRAFT} d

*Parameters (in):*

CryptoAlgId of signature; or the required CryptoAlg Id of the hash is not kAlgIdDefault and the required hash CryptoAlgId of this context does not match hashAlgId or the hash CryptoAlgId of signature

the CryptoAlgId of the provided signature object does not match the provided hashAlgId

the public key loaded to the context, i.e. if the COUID of the public key in the context is not equal to the COUID referenced from the signature object.

incompatible with the configured signature

4 *Return value:* ara::core::Result< bool > true if the signature was verified successfully and

*Description:* Verify signature by a digest value stored in the hash-function context. This is a pass-through

*Symbol:* VerifyPrehashed(const HashFunctionCtx &hashFn, ReadOnlyMemRegion signature, ReadOnly

*Syntax:* virtual ara::core::Result<bool> ara::crypto::cryp::VerifierPublic

amd then calls the default verify() interface.

MemRegion context=ReadOnlyMemRegion())

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-227-0"></span>**[SWS\_CRYPT\_24114]**{DRAFT} d

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

*Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-121-5)

noexcept=0;

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

*Errors:*

false otherwise

CryptoErrc::kIncompatibleObject if the CryptoAlgId of this context does not match the

CryptoErrc::kIncompatibleArguments if the provided hashAlgId is not kAlgIdDefault and

CryptoErrc::kBadObjectReference if the provided signature object does not reference

CryptoErrc::kInvalidInputSize if the size of the supplied context or hashValue is

algorithm.

interface to SWS\_CRYPT\_24112 for developer convenience, i.e. it adds additional input checks

Ctx::VerifyPrehashed (const [HashFunctionCtx](#page-116-5) &hashFn, ReadOnlyMemRegion signature, ReadOnlyMemRegion context=ReadOnlyMemRegion()) const

context an optional user supplied "context" (its support

false otherwise

AlgId of this context

CryptoErrc::kProcessingNotFinished if the method hashFn.Finish() was not called before this method call CryptoErrc::kInvalidArgument if the CryptoAlgId of hashFn differs from the Crypto

CryptoErrc::kInvalidInputSize if the size of the supplied context or signature is

algorithm.

<span id="page-227-1"></span>depends from concrete algorithm)

incompatible with the configured signature

hashFn hash function to be used for hashing

signature the data BLOB to be verified

*Return value:* ara::core::Result< bool > true if the signature was verified successfully and

5

228 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

4 *Description:* Verify signature by a digest value stored in the hash-function context. This is a pass-through

amd then calls the default verify() interface.

*Syntax:* using ara::crypto::cryp::VerifierPublicCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::AuthCipherCtx::Uptr = std::unique\_ptr<Auth

*Syntax:* using ara::crypto::cryp::RestrictedUseObject::Uptrc = std::unique\_

229 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-228-5"></span>ptr<const RestrictedUseObject>;

*Header file:* #include "ara/crypto/cryp/cryobj/restricted\_use\_object.h"

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

c*[\(RS\\_CRYPTO\\_02207\)](#page-31-1)*

c*[\(RS\\_CRYPTO\\_02403\)](#page-39-2)*

<span id="page-228-2"></span>**[SWS\_CRYPT\_24802]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

<span id="page-228-1"></span>**[SWS\_CRYPT\_20101]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-228-0"></span>**[SWS\_CRYPT\_24101]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-121-5) *Derived from:* std::unique\_ptr<VerifierPublicCtx>

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-113-6) *Derived from:* std::unique\_ptr<AuthCipherCtx>

CipherCtx>; *Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::RestrictedUseObject](#page-118-5) *Derived from:* std::unique\_ptr<const RestrictedUseObject>

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

<span id="page-228-4"></span><span id="page-228-3"></span>ptr<VerifierPublicCtx>;

*Kind:* type alias *Symbol:* Uptr

interface to SWS\_CRYPT\_24112 for developer convenience, i.e. it adds additional input checks

<span id="page-229-3"></span>**[SWS\_CRYPT\_29031]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::BlockService](#page-113-7) *Derived from:* std::unique\_ptr<BlockService>

Service>; *Header file:* #include "ara/crypto/cryp/block\_service.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::CryptoContext](#page-113-5)

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5)

*Description:* Unique identifier of this CryptoObject.

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5) *Derived from:* std::unique\_ptr<const CryptoObject>

CryptoObject>; *Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h" *Description:* Unique smart pointer of the constant interface.

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Header file:* #include "ara/crypto/cryp/crypto\_context.h"

*Description:* Type definition of vendor specific binary Crypto Primitive ID.

*Syntax:* using ara::crypto::cryp::BlockService::Uptr = std::unique\_ptr<Block

*Syntax:* using ara::crypto::cryp::CryptoContext::AlgId = CryptoAlgId;

*Syntax:* struct ara::crypto::cryp::CryptoObject::COIdentifier {...};

*Syntax:* using ara::crypto::cryp::CryptoObject::Uptrc = std::unique\_ptr<const

230 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-229-6"></span>*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-229-2"></span>**[SWS\_CRYPT\_20402]**{DRAFT} d

*Kind:* type alias *Symbol:* AlgId

*Derived from:* CryptoAlgId

<span id="page-229-1"></span>**[SWS\_CRYPT\_20504]**{DRAFT} d

<span id="page-229-0"></span>**[SWS\_CRYPT\_20502]**{DRAFT} d

<span id="page-229-4"></span>*Kind:* type alias *Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

<span id="page-229-5"></span>*Kind:* struct *Symbol:* COIdentifier

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

<span id="page-230-0"></span>**[SWS\_CRYPT\_20501]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-114-5) *Derived from:* std::unique\_ptr<CryptoObject>

Object>; *Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-114-7)

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-114-7) *Derived from:* std::unique\_ptr<const CryptoPrimitiveId>

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-114-7) *Derived from:* std::unique\_ptr<CryptoPrimitiveId>

*Description:* type definition pointer to const

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h" *Description:* Type definition of vendor specific binary Crypto Primitive ID.

*Description:* Unique smart pointer of the interface.

*Syntax:* using ara::crypto::cryp::CryptoObject::Uptr = std::unique\_ptr<Crypto

*Syntax:* using ara::crypto::cryp::CryptoPrimitiveId::AlgId = CryptoAlgId;

*Syntax:* using ara::crypto::cryp::CryptoPrimitiveId::Uptrc = std::unique\_

*Syntax:* using ara::crypto::cryp::CryptoPrimitiveId::Uptr = std::unique\_

231 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-230-6"></span><span id="page-230-4"></span>ptr<const CryptoPrimitiveId>;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

ptr<CryptoPrimitiveId>; *Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

<span id="page-230-1"></span>**[SWS\_CRYPT\_20641]**{DRAFT} d

<span id="page-230-5"></span>*Kind:* type alias *Symbol:* AlgId

*Derived from:* CryptoAlgId

<span id="page-230-3"></span>**[SWS\_CRYPT\_20644]**{DRAFT} d

*Description:* type definition pointer

<span id="page-230-2"></span>**[SWS\_CRYPT\_20643]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

*Kind:* type alias *Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

<span id="page-231-0"></span>**[SWS\_CRYPT\_20703]**{DRAFT} d

*Derived from:* CryptoPrimitiveId::AlgId

<span id="page-231-1"></span>**[SWS\_CRYPT\_20701]**{DRAFT} d

<span id="page-231-7"></span>*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02109\)](#page-24-2)*

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

<span id="page-231-2"></span>**[SWS\_CRYPT\_20801]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-231-3"></span>**[SWS\_CRYPT\_29024]**{DRAFT} d

<span id="page-231-6"></span>*Kind:* type alias *Symbol:* Uptr

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4)

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Scope:* [class ara::crypto::cryp::CryptoProvider](#page-114-4) *Derived from:* std::unique\_ptr<CryptoProvider>

*Scope:* [class ara::crypto::cryp::CryptoService](#page-114-6) *Derived from:* std::unique\_ptr<CryptoService>

Service>; *Header file:* #include "ara/crypto/cryp/crypto\_service.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-115-5) *Derived from:* std::unique\_ptr<DecryptorPrivateCtx>

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h"

<span id="page-231-5"></span>ptr<DecryptorPrivateCtx>;

Provider>; *Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* Shared smart pointer of the interface.

Id::AlgId; *Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Description:* A short alias for Algorithm ID type definition.

*Syntax:* using ara::crypto::cryp::CryptoProvider::AlgId = CryptoPrimitive

*Syntax:* using ara::crypto::cryp::CryptoProvider::Uptr = std::unique\_ptr<Crypto

*Syntax:* using ara::crypto::cryp::CryptoService::Uptr = std::unique\_ptr<Crypto

*Syntax:* using ara::crypto::cryp::DecryptorPrivateCtx::Uptr = std::unique\_

232 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-231-4"></span>*Kind:* type alias *Symbol:* AlgId

<span id="page-232-2"></span>**[SWS\_CRYPT\_29011]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::DigestService](#page-115-7) *Derived from:* std::unique\_ptr<DigestService>

Service>; *Header file:* #include "ara/crypto/cryp/digest\_service.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-115-4) *Derived from:* std::unique\_ptr<EncryptorPublicCtx>

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::ExtensionService](#page-115-6) *Derived from:* std::unique\_ptr<ExtensionService>

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-116-5) *Derived from:* std::unique\_ptr<HashFunctionCtx>

*Description:* Unique smart pointer of the interface.

FunctionCtx>; *Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h"

<span id="page-232-5"></span>ptr<EncryptorPublicCtx>;

<span id="page-232-7"></span><span id="page-232-6"></span>ptr<ExtensionService>;

*Syntax:* using ara::crypto::cryp::DigestService::Uptr = std::unique\_ptr<Digest

*Syntax:* using ara::crypto::cryp::EncryptorPublicCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::ExtensionService::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::HashFunctionCtx::Uptr = std::unique\_ptr<Hash

233 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-232-4"></span>*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

c*[\(RS\\_CRYPTO\\_02205\)](#page-30-0)*

<span id="page-232-1"></span>**[SWS\_CRYPT\_21101]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-232-3"></span>**[SWS\_CRYPT\_29042]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-232-0"></span>**[SWS\_CRYPT\_21001]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-233-1"></span>**[SWS\_CRYPT\_21301]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-116-7) *Derived from:* std::unique\_ptr<KeyAgreementPrivateCtx>

*Description:* Unique smart pointer of this interface.

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-116-6) *Derived from:* std::unique\_ptr<KeyDecapsulatorPrivateCtx>

*Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-116-4) *Derived from:* std::unique\_ptr<KeyDerivationFunctionCtx>

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-117-6) *Derived from:* std::unique\_ptr<KeyEncapsulatorPublicCtx>

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

<span id="page-233-6"></span>ptr<KeyDerivationFunctionCtx>;

<span id="page-233-7"></span>ptr<KeyEncapsulatorPublicCtx>;

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

<span id="page-233-5"></span><span id="page-233-4"></span>ptr<KeyAgreementPrivateCtx>;

*Syntax:* using ara::crypto::cryp::KeyDecapsulatorPrivateCtx::Uptr = std::unique\_ptr<KeyDecapsulatorPrivateCtx>;

*Syntax:* using ara::crypto::cryp::KeyDerivationFunctionCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::KeyEncapsulatorPublicCtx::Uptr = std::unique\_

234 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* using ara::crypto::cryp::KeyAgreementPrivateCtx::Uptr = std::unique\_

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02104\)](#page-23-2)*

c*[\(RS\\_CRYPTO\\_02104\)](#page-23-2)*

c*[\(RS\\_CRYPTO\\_02103\)](#page-23-1)*

c*[\(RS\\_CRYPTO\\_02209\)](#page-32-0)*

<span id="page-233-3"></span>**[SWS\_CRYPT\_21801]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-233-0"></span>**[SWS\_CRYPT\_21501]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-233-2"></span>**[SWS\_CRYPT\_21401]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-234-1"></span>**[SWS\_CRYPT\_22101]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-117-4) *Derived from:* std::unique\_ptr<MessageAuthnCodeCtx>

*Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-117-5) *Derived from:* std::unique\_ptr<MsgRecoveryPublicCtx>

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::PrivateKey](#page-117-7) *Derived from:* std::unique\_ptr<const PrivateKey>

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::PublicKey](#page-118-7) *Derived from:* std::unique\_ptr<const PublicKey>

PublicKey>; *Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h" *Description:* Unique smart pointer of the interface.

PrivateKey>; *Header file:* #include "ara/crypto/cryp/cryobj/private\_key.h"

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

*Description:* Unique smart pointer of the interface.

<span id="page-234-4"></span>ptr<MessageAuthnCodeCtx>;

<span id="page-234-6"></span><span id="page-234-5"></span>ptr<MsgRecoveryPublicCtx>;

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Syntax:* using ara::crypto::cryp::MessageAuthnCodeCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::MsgRecoveryPublicCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::PrivateKey::Uptrc = std::unique\_ptr<const

*Syntax:* using ara::crypto::cryp::PublicKey::Uptrc = std::unique\_ptr<const

235 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02203\)](#page-29-0)*

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

<span id="page-234-0"></span>**[SWS\_CRYPT\_22701]**{DRAFT} d

<span id="page-234-7"></span>*Kind:* type alias *Symbol:* Uptrc

<span id="page-234-3"></span>**[SWS\_CRYPT\_22501]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

<span id="page-234-2"></span>**[SWS\_CRYPT\_22201]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-235-3"></span>**[SWS\_CRYPT\_22901]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-118-4) *Derived from:* std::unique\_ptr<RandomGeneratorCtx>

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h"

*Description:* Shared smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::RestrictedUseObject](#page-118-5)

*Header file:* #include "ara/crypto/cryp/cryobj/restricted\_use\_object.h"

*Description:* Alias to the container type for bit-flags of allowed usages of the object.

<span id="page-235-6"></span><span id="page-235-5"></span>Flags;

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6) *Derived from:* std::unique\_ptr<const SecretSeed>

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6) *Derived from:* std::unique\_ptr<SecretSeed>

<span id="page-235-7"></span>Seed>;

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h" *Description:* Unique smart pointer of a volatile interface instance.

SecretSeed>; *Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h" *Description:* Unique smart pointer of a constant interface instance.

<span id="page-235-4"></span>ptr<RandomGeneratorCtx>;

*Syntax:* using ara::crypto::cryp::RandomGeneratorCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::RestrictedUseObject::Usage = AllowedUsage

*Syntax:* using ara::crypto::cryp::SecretSeed::Uptrc = std::unique\_ptr<const

*Syntax:* using ara::crypto::cryp::SecretSeed::Uptr = std::unique\_ptr<Secret

236 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

<span id="page-235-1"></span>**[SWS\_CRYPT\_23002]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-235-2"></span>**[SWS\_CRYPT\_24801]**{DRAFT} d

*Derived from:* AllowedUsageFlags

<span id="page-235-0"></span>**[SWS\_CRYPT\_23001]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

*Kind:* type alias *Symbol:* Usage

<span id="page-236-0"></span>**[SWS\_CRYPT\_23201]**{DRAFT} d

<span id="page-236-3"></span>**[SWS\_CRYPT\_29001]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-236-1"></span>**[SWS\_CRYPT\_23301]**{DRAFT} d

<span id="page-236-2"></span>**[SWS\_CRYPT\_23501]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02204\)](#page-29-1)*

*Kind:* type alias *Symbol:* Uptrc

*Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-119-4) *Derived from:* std::unique\_ptr<SigEncodePrivateCtx>

*Description:* Unique smart pointer of the interface.

c*[\(RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Scope:* [class ara::crypto::cryp::SignatureService](#page-119-5) *Derived from:* std::unique\_ptr<SignatureService>

*Header file:* #include "ara/crypto/cryp/signature\_service.h"

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::Signature](#page-119-3) *Derived from:* std::unique\_ptr<const Signature>

Signature>; *Header file:* #include "ara/crypto/cryp/cryobj/signature.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-120-5) *Derived from:* std::unique\_ptr<SignerPrivateCtx>

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

<span id="page-236-5"></span>ptr<SigEncodePrivateCtx>;

<span id="page-236-7"></span><span id="page-236-4"></span>ptr<SignatureService>;

*Syntax:* using ara::crypto::cryp::SigEncodePrivateCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::SignatureService::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::Signature::Uptrc = std::unique\_ptr<const

*Syntax:* using ara::crypto::cryp::SignerPrivateCtx::Uptr = std::unique\_

237 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

c*[\(RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_CRYPTO\\_02203,](#page-29-0) [RS\\_CRYPTO\\_02205\)](#page-30-0)*

<span id="page-236-6"></span>ptr<SignerPrivateCtx>;

*Kind:* type alias *Symbol:* Uptr

<span id="page-237-0"></span>**[SWS\_CRYPT\_23601]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-120-4) *Derived from:* std::unique\_ptr<StreamCipherCtx>

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::SymmetricKey](#page-121-6) *Derived from:* std::unique\_ptr<const SymmetricKey>

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

SymmetricKey>; *Header file:* #include "ara/crypto/cryp/cryobj/symmetric\_key.h"

*Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-121-4) *Derived from:* std::unique\_ptr<SymmetricKeyWrapperCtx>

<span id="page-237-6"></span>ptr<SymmetricKeyWrapperCtx>;

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

*Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-120-3) *Derived from:* std::unique\_ptr<SymmetricBlockCipherCtx>

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h"

<span id="page-237-7"></span><span id="page-237-5"></span>ptr<SymmetricBlockCipherCtx>;

<span id="page-237-4"></span>ptr<StreamCipherCtx>;

*Syntax:* using ara::crypto::cryp::StreamCipherCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::SymmetricBlockCipherCtx::Uptr = std::unique\_

*Syntax:* using ara::crypto::cryp::SymmetricKey::Uptrc = std::unique\_ptr<const

*Syntax:* using ara::crypto::cryp::SymmetricKeyWrapperCtx::Uptr = std::unique\_

238 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

<span id="page-237-3"></span>**[SWS\_CRYPT\_24001]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-237-2"></span>**[SWS\_CRYPT\_23801]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

<span id="page-237-1"></span>**[SWS\_CRYPT\_23701]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-238-0"></span>**[SWS\_CRYPT\_20506]**{DRAFT} d

*Type:* CryptoObjectType

*Description:* type of objext

<span id="page-238-1"></span>**[SWS\_CRYPT\_20507]**{DRAFT} d

*Type:* CryptoObjectUid

*Description:* object identifier

<span id="page-238-3"></span>**[SWS\_CRYPT\_22503]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::PrivateKey](#page-117-7)

*Scope:* [class ara::crypto::cryp::PublicKey](#page-118-7)

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

*Type:* const CryptoObjectType

*Description:* const object type

c*[\(RS\\_CRYPTO\\_02202\)](#page-28-0)*

*Header file:* #include "ara/crypto/cryp/cryobj/private\_key.h"

*Type:* const CryptoObjectType

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* variable *Symbol:* kObjectType

<span id="page-238-2"></span>**[SWS\_CRYPT\_22702]**{DRAFT} d

*Kind:* variable *Symbol:* kObjectType

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* variable *Symbol:* mCouid

*Scope:* [struct ara::crypto::cryp::CryptoObject::COIdentifier](#page-229-5)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Scope:* [struct ara::crypto::cryp::CryptoObject::COIdentifier](#page-229-5)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

COType;

*Syntax:* CryptoObjectType ara::crypto::cryp::CryptoObject::COIdentifier::m

*Syntax:* CryptoObjectUid ara::crypto::cryp::CryptoObject::COIdentifier::mCouid;

*Syntax:* static const CryptoObjectType ara::crypto::cryp::PrivateKey::kObject

*Syntax:* static const CryptoObjectType ara::crypto::cryp::PublicKey::kObject

239 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Type = CryptoObjectType::kPublicKey;

Type = CryptoObjectType::kPrivateKey;

*Description:* Static mapping of this interface to specific value of CryptoObjectType enumeration.

*Kind:* variable *Symbol:* mCOType

<span id="page-239-1"></span>**[SWS\_CRYPT\_23003]**{DRAFT} d

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-118-6)

*Scope:* [class ara::crypto::cryp::Signature](#page-119-3)

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

*Scope:* [class ara::crypto::cryp::SymmetricKey](#page-121-6)

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-308-4)

*Header file:* #include "ara/crypto/cryp/cryobj/symmetric\_key.h"

*Syntax:* Uuid ara::crypto::CryptoObjectUid::mGeneratorUid;

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

physical host/ECU or VM.

*Type:* const CryptoObjectType

*Description:* Signature object initialized.

<span id="page-239-2"></span>**[SWS\_CRYPT\_23802]**{DRAFT} d

*Type:* const CryptoObjectType

*Description:* const object type

<span id="page-239-0"></span>**[SWS\_CRYPT\_10101]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02201\)](#page-27-0)*

*Kind:* variable *Symbol:* mGeneratorUid

*Type:* [Uuid](#page-312-4)

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* variable *Symbol:* kObjectType

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Syntax:* static const CryptoObjectType ara::crypto::cryp::SecretSeed::kObject

*Syntax:* static const CryptoObjectType ara::crypto::cryp::Signature::kObject

*Syntax:* static const CryptoObjectType ara::crypto::cryp::SymmetricKey::kObject

*Description:* UUID of a generator that has produced this COUID. This UUID can be associated with HSM,

240 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Type = CryptoObjectType::kSymmetricKey;

Type = CryptoObjectType::kSignature;

c*[\(RS\\_CRYPTO\\_02204,](#page-29-1) [RS\\_CRYPTO\\_02203,](#page-29-0) [RS\\_CRYPTO\\_02205\)](#page-30-0)*

Type = CryptoObjectType::kSecretSeed;

*Description:* Static mapping of this interface to specific value of CryptoObjectType enumeration.

*Type:* const CryptoObjectType

*Kind:* variable *Symbol:* kObjectType

c*[\(RS\\_CRYPTO\\_02007\)](#page-21-0)*

*Kind:* variable *Symbol:* kObjectType

<span id="page-239-3"></span>**[SWS\_CRYPT\_23302]**{DRAFT} d

<span id="page-240-0"></span>**8.2 C++ language binding Key Storage Provider**

*Syntax:* class ara::crypto::keys::KeySlot {...};

*Description:* Key slot port-prototype interface. This class enables access to a physicl key-slot.

*Syntax:* class ara::crypto::keys::KeyStorageProvider {...};

key slot if they support same format.

*Syntax:* class ara::crypto::keys::UpdatesObserver {...};

*Header file:* #include "ara/crypto/keys/updates\_observer.h" *Description:* Definition of an "updates observer" interface.

c*[\(RS\\_CRYPTO\\_02109,](#page-24-2) [RS\\_CRYPTO\\_02305,](#page-33-0) [RS\\_CRYPTO\\_02401\)](#page-39-0)*

*Description:* Key Storage Provider interface. Any object is uniquely identified by the combination of its UUID

*Syntax:* virtual ara::core::Result<void> ara::crypto::keys::KeySlot::Clear ()

5

241 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-240-5"></span>and type. HSMs/TPMs implementing the concept of "non-extractable keys" should use own copies of externally supplied crypto objects. A few software Crypto Providers can share single

<span id="page-240-7"></span>The "updates observer" interface should be implemented by a consumer application, if a software developer would like to get notifications about the slots' content update events.

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

<span id="page-240-4"></span>**[SWS\_CRYPT\_30400]**{DRAFT} d

<span id="page-240-3"></span>**[SWS\_CRYPT\_30100]**{DRAFT} d

*Symbol:* KeyStorageProvider

<span id="page-240-1"></span>**[SWS\_CRYPT\_30200]**{DRAFT} d

*Symbol:* UpdatesObserver

<span id="page-240-2"></span>**[SWS\_CRYPT\_30405]**{DRAFT} d

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

noexcept=0; *Return value:* ara::core::Result< void > –

*Scope:* namespace ara::crypto::keys

*Kind:* class

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function *Symbol:* Clear()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Scope:* namespace ara::crypto::keys

*Scope:* namespace ara::crypto::keys

*Header file:* #include "ara/crypto/keys/keyslot.h"

<span id="page-240-6"></span>*Kind:* class *Symbol:* KeySlot

c*[\(RS\\_CRYPTO\\_02405\)](#page-39-1)*

*Kind:* class

if the target slot is not opened writeable.

4

*Description:* Clear the content of this key-slot. This method must perform a secure cleanup without the

*Syntax:* ara::crypto::keys::KeySlotContentProps::KeySlotContentProps

*Syntax:* virtual ara::crypto::keys::KeySlot::~KeySlot () noexcept=default;

*Syntax:* virtual ara::core::Result[<KeySlotContentProps>](#page-251-4) ara::crypto::keys::Key Slot::GetContentProps () const noexcept=0;

*Description:* Get an actual properties of a content in the key slot. If this method called by a "User" Actor then

242 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

–

CryptoErrorDomain::kAccessViolation if this method is called by an Actor, which has no

any ("Owner" or "User") access rights to the key slot

ability to restore the object data! This method may be used for atomic update of a key slot scoped to some transaction. In such case the the slot will be updated only after correspondent

*Errors:* CryptoErrorDomain::kUnreserved Resource

*Header file:* #include "ara/crypto/keys/keyslot.h"

c*[\(RS\\_CRYPTO\\_02009\)](#page-22-2)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* function *Symbol:* ~KeySlot()

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-241-0"></span>**[SWS\_CRYPT\_30408]**{DRAFT} d

*Symbol:* GetContentProps()

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

*Return value:* ara::core::Result< KeySlotContent Props >

*Header file:* #include "ara/crypto/keys/keyslot.h"

*Errors:* CryptoErrorDomain::kEmptyContainer if the slot is empty

always: props.exportability == false.

c*[\(RS\\_CRYPTO\\_02405\)](#page-39-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

<span id="page-241-1"></span>**[SWS\_CRYPT\_30510]**{DRAFT} d

*Symbol:* KeySlotContentProps()

*Description:* set content properties

<span id="page-241-2"></span>**[SWS\_CRYPT\_30401]**{DRAFT} d

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

*Header file:* #include "ara/crypto/keys/keyslot.h"

call of CommitTransaction().

*Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-251-4)

()=default; *Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

a unique\_pointer to the CryptoProvider to be used

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function *Symbol:* MyProvider()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* function *Symbol:* IsEmpty()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-242-0"></span>**[SWS\_CRYPT\_30404]**{DRAFT} d

<span id="page-242-1"></span>**[SWS\_CRYPT\_30407]**{DRAFT} d

*Symbol:* GetPrototypedProps()

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

*Return value:* ara::core::Result< KeySlotPrototype Props >

*Header file:* #include "ara/crypto/keys/keyslot.h"

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

*Header file:* #include "ara/crypto/keys/keyslot.h" *Description:* Check the slot for emptiness.

*Description:* Get the prototyped properties of the key slot.

<span id="page-242-2"></span>**[SWS\_CRYPT\_30403]**{DRAFT} d

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

*Return value:* ara::core::Result< cryp::Crypto

*Header file:* #include "ara/crypto/keys/keyslot.h"

Provider::Uptr >

*Syntax:* virtual ara::core::Result<cryp::CryptoProvider::Uptr>

ara::crypto::keys::KeySlot::MyProvider () const noexcept=0;

*Description:* Retrieve an instance of the CryptoProvider that owns this KeySlot. Any key slot always has an

*Syntax:* virtual bool ara::crypto::keys::KeySlot::IsEmpty () const noexcept=0;

243 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* bool true if the slot is empty or false otherwise

mentioned HSMs and the software implementation. .

*Syntax:* virtual ara::core::Result[<KeySlotPrototypeProps>](#page-252-4)

with this KeySlot

associated default Crypto Provider that can serve this key slot. In the simplest case all key slots can be served by a single Crypto Provider installed on the Adaptive Platform. But in a more complicated case a few different Crypto Providers may coexist in the system, for example if ECU has one or a few HSMs and software cryptography implementation too, and each of them has own physical key storage. In such case different dedicated Crypto Providers may serve

ara::crypto::keys::KeySlot::GetPrototypedProps () const noexcept=0;

–

<span id="page-243-0"></span>**[SWS\_CRYPT\_30409]**{DRAFT} d

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

Order

Resource

*Header file:* #include "ara/crypto/keys/keyslot.h"

*Symbol:* Open(bool subscribeForUpdates=false, bool writeable=false)

CryptoErrorDomain::kInvalidUsage

CryptoErrorDomain::kModified

const noexcept=0;

*Syntax:* virtual ara::core::Result<IOInterface::Uptr> ara::crypto::keys::Key

*Return value:* ara::core::Result< IOInterface::Uptr > an unique smart pointer to the IOInterface

*Description:* Open this key slot and return an IOInterface to its content. If the UpdatesObserver interface

*Syntax:* ara::crypto::keys::KeySlotPrototypeProps::KeySlotPrototypeProps

244 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Slot::Open (bool subscribeForUpdates=false, bool writeable=false)

writeable indicates whether the key-slot shall be opened

CryptoErrorDomain::kBusyResource if the specified slot is busy because writeable ==

transaction

was provided to the call of RegisterObserver() then the UpdatesObserver::OnUpdate() method should be called by Key Storage engine (in a dedicated thread) every time when this slot is updated (and become visible for "Users"). Monitoring of the opened key slot will be continued even after destruction of the returned TrustedContainer, because content of the slot may be loaded to volatile memory (as a CryptoObject or to a CryptoContext of a crypto primitive), but the TrustedContainer may be destroyed after this. Therefore if you need to terminate monitoring of the key slot then you should directly call method UnsubscribeObserver(SlotNumber).

Slot has been opened

subscribeForUpdates if this flag is true then the UpdatesObserver instance

of the opened key slot

<span id="page-243-2"></span>(previously registered by a call of the method RegisterObserver()) will be subscribed for updates

if (true == subscribeForUpdates), but there is no registered instance of the UpdatesObserver in the

true but (a) the keyslot is already opened writable, and/or (b) the keyslot is in scope of another ongoing

if the specified slot has been modified after the Key

read-only (default) or with write access

associated with the slot content

Key Storage Provider context

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* function

<span id="page-243-1"></span>**[SWS\_CRYPT\_30301]**{DRAFT} d

*Symbol:* KeySlotPrototypeProps()

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

()=default;

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Parameters (in):*

*Errors:*

if the source object has property "session" or if the source IOInterface references a KeySlot from a

if the source object doesn't satisfy the slot restrictions (including version control)

if the target slot is not opened writeable.

different CryptoProvider

<span id="page-244-2"></span>**[SWS\_CRYPT\_30406]**{DRAFT} d

*Symbol:* SaveCopy(const IOInterface &container)

*Syntax:* virtual ara::core::Result<void> ara::crypto::keys::KeySlot::SaveCopy (const IOInterface &container) noexcept=0;

*Description:* Save the content of a provided source IOInterface to this key-slot. The source container may

after correspondent call of CommitTransaction().

*Syntax:* [KeySlot&](#page-240-6) ara::crypto::keys::KeySlot::operator= (const [KeySlot](#page-240-6)

*Return value:* KeySlot & \*this, containing the contents of other

*Syntax:* [KeySlot&](#page-240-6) ara::crypto::keys::KeySlot::operator= [\(KeySlot](#page-240-6)

*Return value:* KeySlot & \*this, containing the contents of other

245 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kEmptyContainer if the source IOInterface is empty

represent a volatile trusted container or another KeySlot This method may be used for atomic update of a key slot scoped to some transaction. In such case the the slot will be updated only

*Parameters (in):* container the source IOInterface *Return value:* ara::core::Result< void > true if successfully saved

CryptoErrorDomain::kIncompatible

CryptoErrorDomain::kContent

CryptoErrorDomain::kUnreserved

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

Object

Restrictions

Resource

*Header file:* #include "ara/crypto/keys/keyslot.h"

*Symbol:* operator=(const KeySlot &other) *Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

*Header file:* #include "ara/crypto/keys/keyslot.h"

*Description:* Copy-assign another KeySlot to this instance.

&&other)=default; *Parameters (in):* other the other instance

&other)=default;

*Parameters (in):* other the other instance

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

<span id="page-244-1"></span>**[SWS\_CRYPT\_30221]**{DRAFT} d

*Symbol:* operator=(KeySlot &&other) *Scope:* [class ara::crypto::keys::KeySlot](#page-240-6)

*Header file:* #include "ara/crypto/keys/keyslot.h"

*Description:* Move-assign another KeySlot to this instance.

*Kind:* function

<span id="page-244-0"></span>**[SWS\_CRYPT\_30220]**{DRAFT} d

*Errors:*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-245-1"></span>**[SWS\_CRYPT\_30124]**{DRAFT} d

*Symbol:* CommitTransaction(TransactionId id) *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

*Errors:*

<span id="page-245-0"></span>**[SWS\_CRYPT\_30123]**{DRAFT} d

*Symbol:* BeginTransaction(const TransactionScope &targetSlots)

CryptoErrorDomain::kUnreserved

*Syntax:* virtual ara::core::Result[<TransactionId>](#page-253-4) ara::crypto::keys::KeyStorage

*Parameters (in):* targetSlots a list of KeySlots that should be updated during this

*Description:* Begin new transaction for key slots update. In order for a keyslot to be part of a transaction

*Syntax:* virtual ara::core::Result<void> ara::crypto::keys::KeyStorage

*Parameters (in):* id an ID of a transaction that should be commited

*Errors:* CryptoErrorDomain::kInvalidArgument if provided id is invalid, i.e. this ID is unknown or

*Description:* Commit changes of the transaction to Key Storage. Any changes of key slots made during a

246 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

all changes made during the transaction in Key Storage.

function. Any changes to the slots in scope are executed by calling commit().

Provider::CommitTransaction [\(TransactionId](#page-253-4) id) noexcept=0;

*Return value:* ara::core::Result< TransactionId > a unique ID assigned to this transaction

Provider::BeginTransaction (const [TransactionScope](#page-253-5) &targetSlots)

transaction.

the manifest

writing mode

scope, the reserveSpareSlot model parameter of the keyslot has to be set to true. A transaction is dedicated for updating related key slots simultaneously (in an atomic, all-or-nothing, way). All key slots that should be updated by the transaction have to be opened and provided to this

CryptoErrorDomain::kBusyResource if targetSlots list has key slots that are already

if targetSlots list has a slot that has not been configured with the reserveSpareSlot parameter in

involved to another pending transaction or opened in

correspondent transaction already was finished

(commited or rolled back)

transaction are invisible up to the commit execution. The commit command permanently saves

*Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

noexcept=0;

Resource

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

interface (copy of an internal unique pointer is returned, i.e. the Key Storage provider continues to

<span id="page-246-3"></span>if the InstanceSpecifier is incorrect (the slot is not

keep the ownership)

<span id="page-246-0"></span>**[SWS\_CRYPT\_30110]**{DRAFT} d

*Symbol:* ~KeyStorageProvider()

*Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

*Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

been registered yet!

*Symbol:* LoadKeySlot(ara::core::InstanceSpecifier &iSpecify)

*Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

noexcept=0;

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

*Errors:* CryptoErrorDomain::kUnreserved Resource

object.

noexcept=default;

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

*Syntax:* virtual ara::crypto::keys::KeyStorageProvider::~KeyStorageProvider ()

*Syntax:* virtual [UpdatesObserver::Uptr](#page-253-6) ara::crypto::keys::KeyStorage

Provider::GetRegisteredObserver () const noexcept=0; *Return value:* UpdatesObserver::Uptr unique pointer to the registered Updates Observer

*Description:* Get pointer of registered Updates Observer. The method returns nullptr if no observers have

*Syntax:* virtual ara::core::Result[<KeySlot::Uptr>](#page-252-5) ara::crypto::keys::KeyStorage

*Parameters (in):* iSpecify the target key-slot instance specifier

*Return value:* ara::core::Result< KeySlot::Uptr > an unique smart pointer to allocated key slot

*Description:* Load a key slot. The functions loads the information associated with a KeySlot into a KeySlot

247 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Provider::LoadKeySlot (ara::core::InstanceSpecifier &iSpecify)

allocated)

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-246-2"></span>**[SWS\_CRYPT\_30131]**{DRAFT} d

*Symbol:* GetRegisteredObserver()

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-246-1"></span>**[SWS\_CRYPT\_30115]**{DRAFT} d

Observer instance that should be registered inside Key Storage implementation and called every time, when an opened for usage/loading key slot is updated externally (by its "Owner" application)

Observer interface (the pointer ownership is "moved

correspondent transaction already was finished

(commited or rolled back)

<span id="page-247-2"></span>**[SWS\_CRYPT\_30130]**{DRAFT} d

*Symbol:* RegisterObserver(UpdatesObserver::Uptr observer=nullptr)

*Syntax:* virtual [UpdatesObserver::Uptr](#page-253-6) ara::crypto::keys::KeyStorage

*Parameters (in):* observer optional pointer to a client-supplied Updates

*Return value:* UpdatesObserver::Uptr unique pointer to previously registered Updates

*Description:* Register consumer Updates Observer. Only one instance of the UpdatesObserver may be

*Syntax:* virtual ara::core::Result<void> ara::crypto::keys::KeyStorage

*Parameters (in):* id an ID of a transaction that should be rolled back

*Errors:* CryptoErrorDomain::kInvalidArgument if provided id is invalid, i.e. this ID is unknown or

*Description:* Rollback all changes executed during the transaction in Key Storage. The rollback command

5

248 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

transaction is completely invisible for all applications.

Provider::RollbackTransaction [\(TransactionId](#page-253-4) id) noexcept=0;

permanently cancels all changes made during the transaction in Key Storage. A rolled back

Provider::RegisterObserver [\(UpdatesObserver::Uptr](#page-253-6) observer=nullptr)

out" to the caller code)

registered by an application process, therefore this method always unregister previous observer and return its unique pointer. If (nullptr == observer) then the method only unregister the previous observer! The method returns nullptr if no observers have been registered yet!

*Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

noexcept=0;

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

<span id="page-247-1"></span>**[SWS\_CRYPT\_30126]**{DRAFT} d

*Symbol:* UnsubscribeObserver(KeySlot &slot) *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

<span id="page-247-0"></span>**[SWS\_CRYPT\_30125]**{DRAFT} d

*Symbol:* RollbackTransaction(TransactionId id) *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

was not successfully opened via OpenAsUser() or it was already unsubscribed by this method)

4

*Parameters (in):* slot number of a slot that should be unsubscribed from

*Errors:* CryptoErrorDomain::kInvalidArgument if the specified slot is not monitored now (i.e. if it

*Syntax:* [KeyStorageProvider&](#page-240-5) ara::crypto::keys::KeyStorageProvider::operator= (const [KeyStorageProvider](#page-240-5) &other)=default;

*Syntax:* [KeyStorageProvider&](#page-240-5) ara::crypto::keys::KeyStorageProvider::operator= [\(](#page-240-5)

[KeyStorageProvider](#page-240-5) &&other)=default;

*Return value:* KeyStorageProvider & \*this, containing the contents of other

*Symbol:* operator==(const KeySlotPrototypeProps &lhs, const KeySlotPrototypeProps &rhs)

5

249 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* other the other instance

*Description:* Move-assign another KeyStorageProvider to this instance.

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

*Return value:* KeyStorageProvider & \*this, containing the contents of other

*Description:* Unsubscribe the Update Observer from changes monitoring of the specified slot.

Provider::UnsubscribeObserver [\(KeySlot](#page-240-6) &slot) noexcept=0;

the updates observing

*Syntax:* virtual ara::core::Result<void> ara::crypto::keys::KeyStorage

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

*Symbol:* operator=(const KeyStorageProvider &other) *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

*Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Description:* Copy-assign another KeyStorageProvider to this instance.

*Symbol:* operator=(KeyStorageProvider &&other) *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

<span id="page-248-2"></span>**[SWS\_CRYPT\_30350]**{DRAFT} d

*Scope:* namespace ara::crypto::keys

*Kind:* function

<span id="page-248-1"></span>**[SWS\_CRYPT\_30223]**{DRAFT} d

*Kind:* function

<span id="page-248-0"></span>**[SWS\_CRYPT\_30222]**{DRAFT} d

equal to correspondent member of rhs, and false

4 *Syntax:* constexpr bool ara::crypto::keys::operator== (const [KeySlotPrototype](#page-252-4)

rhs right-hand side operand *Return value:* bool true if all members' values of lhs is equal to rhs, and

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "equal" for KeySlotPrototypeProps operands.

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "not equal" for KeySlotPrototypeProps operands.

*Symbol:* operator==(const KeySlotContentProps &lhs, const KeySlotContentProps &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "equal" for KeySlotContentProps operands.

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

*Syntax:* constexpr bool ara::crypto::keys::operator== (const [KeySlotContent](#page-251-4)

[Props](#page-251-4) &lhs, const [KeySlotContentProps](#page-251-4) &rhs) noexcept;

rhs right-hand side operand *Return value:* bool true if all members' values of lhs is equal to rhs, and

250 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Symbol:* operator!=(const KeySlotPrototypeProps &lhs, const KeySlotPrototypeProps &rhs)

*Syntax:* constexpr bool ara::crypto::keys::operator!= (const [KeySlotPrototype](#page-252-4)

rhs right-hand side operand *Return value:* bool true if at least one member of lhs has a value not

[Props](#page-252-4) &lhs, const [KeySlotPrototypeProps](#page-252-4) &rhs) noexcept;

otherwise

false otherwise

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

<span id="page-249-1"></span>**[SWS\_CRYPT\_30550]**{DRAFT} d

*Scope:* namespace ara::crypto::keys

<span id="page-249-0"></span>**[SWS\_CRYPT\_30351]**{DRAFT} d

*Scope:* namespace ara::crypto::keys

[Props](#page-252-4) &lhs, const [KeySlotPrototypeProps](#page-252-4) &rhs) noexcept;

false otherwise

equal to correspondent member of rhs, and false

<span id="page-250-2"></span>**[SWS\_CRYPT\_30551]**{DRAFT} d

*Scope:* namespace ara::crypto::keys

*Symbol:* operator!=(const KeySlotContentProps &lhs, const KeySlotContentProps &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "not equal" for KeySlotContentProps operands.

*Syntax:* virtual ara::crypto::keys::UpdatesObserver::~UpdatesObserver ()

*Syntax:* virtual void ara::crypto::keys::UpdatesObserver::OnUpdate (const [TransactionScope](#page-253-5) &updatedSlots) noexcept=0; *Parameters (in):* updatedSlots List of monitored slots that were updated after

*Description:* Notification method that should be called if content of specified slots was changed. Key Storage

251 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

*Syntax:* constexpr bool ara::crypto::keys::operator!= (const [KeySlotContent](#page-251-4)

[Props](#page-251-4) &lhs, const [KeySlotContentProps](#page-251-4) &rhs) noexcept;

otherwise

opening (for reading)

engine should call this method in a dedicated thread. The provided list may include only slots subscribed for observing (during openning with the "User" permissions, i.e. for "reading" via a call of the method OpenAsUser()). Each slot number may present in the provided list only one

rhs right-hand side operand *Return value:* bool true if at least one member of lhs has a value not

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-250-1"></span>**[SWS\_CRYPT\_30211]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-250-0"></span>**[SWS\_CRYPT\_30210]**{DRAFT} d

*Symbol:* ~UpdatesObserver()

*Scope:* [class ara::crypto::keys::UpdatesObserver](#page-240-7)

noexcept=default;

*Header file:* #include "ara/crypto/keys/updates\_observer.h"

*Symbol:* OnUpdate(const TransactionScope &updatedSlots)

*Scope:* [class ara::crypto::keys::UpdatesObserver](#page-240-7)

*Header file:* #include "ara/crypto/keys/updates\_observer.h"

time!

<span id="page-251-0"></span>**[SWS\_CRYPT\_30224]**{DRAFT} d

*Symbol:* operator=(const UpdatesObserver &other) *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-240-7)

*Header file:* #include "ara/crypto/keys/updates\_observer.h"

*Symbol:* operator=(UpdatesObserver &&other) *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-240-7)

*Syntax:* [UpdatesObserver&](#page-240-7) ara::crypto::keys::UpdatesObserver::operator= (const

[UpdatesObserver](#page-240-7) &other)=default;

*Return value:* UpdatesObserver & \*this, containing the contents of other

*Syntax:* [UpdatesObserver&](#page-240-7) ara::crypto::keys::UpdatesObserver::operator= [\(](#page-240-7)

[UpdatesObserver](#page-240-7) &&other)=default;

*Syntax:* struct ara::crypto::keys::KeySlotContentProps {...};

*Description:* Properties of current Key Slot Content, i.e. of a current instance stored to the Key Slot. A value

*Syntax:* using ara::crypto::keys::KeySlotContentProps::Uptr = std::unique\_

252 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

the usage flags defined by the UserPermissions prototype for current "Actor".

<span id="page-251-4"></span>of the mAllowedUsage field is bitwise AND of the common usage flags defined at run-time and

*Return value:* UpdatesObserver & \*this, containing the contents of other

*Parameters (in):* other the other instance

*Description:* Move-assign another UpdatesObserver to this instance.

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-251-4) *Derived from:* std::unique\_ptr<KeySlotContentProps>

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

ptr<KeySlotContentProps>;

*Header file:* #include "ara/crypto/keys/updates\_observer.h"

*Parameters (in):* other the other instance

*Description:* Copy-assign another UpdatesObserver to this instance.

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* struct

<span id="page-251-2"></span>**[SWS\_CRYPT\_30500]**{DRAFT} d

<span id="page-251-3"></span>**[SWS\_CRYPT\_30511]**{DRAFT} d

*Description:* shared pointer of interface

*Kind:* type alias *Symbol:* Uptr

*Symbol:* KeySlotContentProps *Scope:* namespace ara::crypto::keys

*Kind:* function

<span id="page-251-1"></span>**[SWS\_CRYPT\_30225]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* struct

<span id="page-252-1"></span>**[SWS\_CRYPT\_30300]**{DRAFT} d

<span id="page-252-2"></span>**[SWS\_CRYPT\_30302]**{DRAFT} d

<span id="page-252-3"></span>**[SWS\_CRYPT\_30402]**{DRAFT} d

*Scope:* [class ara::crypto::keys::KeySlot](#page-240-6) *Derived from:* std::unique\_ptr<KeySlot>

*Header file:* #include "ara/crypto/keys/keyslot.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-240-5) *Derived from:* std::unique\_ptr<KeyStorageProvider>

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

<span id="page-252-6"></span>ptr<KeyStorageProvider>;

*Kind:* type alias *Symbol:* Uptr

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

c*[\(RS\\_CRYPTO\\_02405\)](#page-39-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-252-0"></span>**[SWS\_CRYPT\_30101]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-252-4"></span>*Symbol:* KeySlotPrototypeProps *Scope:* namespace ara::crypto::keys

*Description:* Prototyped Properties of a Key Slot.

*Syntax:* struct ara::crypto::keys::KeySlotPrototypeProps {...};

c*[\(RS\\_CRYPTO\\_02009,](#page-22-2) [RS\\_CRYPTO\\_02110,](#page-24-0) [RS\\_CRYPTO\\_02116\)](#page-26-3)*

<span id="page-252-5"></span>ptr<KeySlotPrototypeProps>;

*Syntax:* using ara::crypto::keys::KeySlotPrototypeProps::Uptr = std::unique\_

*Syntax:* using ara::crypto::keys::KeySlot::Uptr = std::unique\_ptr<KeySlot>;

*Syntax:* using ara::crypto::keys::KeyStorageProvider::Uptr = std::unique\_

253 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4) *Derived from:* std::unique\_ptr<KeySlotPrototypeProps>

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

<span id="page-253-0"></span>**[SWS\_CRYPT\_30010]**{DRAFT} d

*Scope:* namespace ara::crypto::keys

*Header file:* #include "ara/crypto/keys/elementary\_types.h"

*Syntax:* using ara::crypto::keys::TransactionId = std::uint64\_t;

*Description:* Definition of a transaction identifier type. The zero value should be reserved for especial cases.

*Syntax:* using ara::crypto::keys::TransactionScope = ara::core::Vector<Key

*Syntax:* using ara::crypto::keys::UpdatesObserver::Uptr = std::unique\_

*Syntax:* CryptoAlgId ara::crypto::keys::KeySlotContentProps::mAlgId;

254 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Definition of a "transaction scope" type. The "transaction scope" defines a list of key slots that

<span id="page-253-4"></span>*Kind:* type alias *Symbol:* TransactionId

*Derived from:* std::uint64\_t

<span id="page-253-1"></span>**[SWS\_CRYPT\_30011]**{DRAFT} d

*Symbol:* TransactionScope

<span id="page-253-2"></span>**[SWS\_CRYPT\_30201]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

*Scope:* namespace ara::crypto::keys *Derived from:* ara::core::Vector<KeySlot>

<span id="page-253-5"></span>Slot>;

*Scope:* [class ara::crypto::keys::UpdatesObserver](#page-240-7) *Derived from:* std::unique\_ptr<UpdatesObserver>

*Header file:* #include "ara/crypto/keys/updates\_observer.h"

*Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-251-4)

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Description:* Cryptoalgorithm of actual object stored to the slot.

*Description:* Shared smart pointer of the interface.

<span id="page-253-6"></span>ptr<UpdatesObserver>;

*Header file:* #include "ara/crypto/keys/elementary\_types.h"

are target for update in a transaction.

*Kind:* type alias

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* variable *Symbol:* mAlgId

*Type:* CryptoAlgId

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

<span id="page-253-3"></span>**[SWS\_CRYPT\_30503]**{DRAFT} d

<span id="page-254-1"></span>**[SWS\_CRYPT\_30505]**{DRAFT} d

*Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-251-4)

*Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-251-4)

*Description:* Actual type of an object stored to the slot.

*Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-251-4)

*Description:* UID of a Crypto Object stored to the slot.

*Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-251-4)

AllowedUsage; *Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Description:* Actual size of an object currently stored to the slot.

*Syntax:* std::size\_t ara::crypto::keys::KeySlotContentProps::mObjectSize;

*Syntax:* CryptoObjectType ara::crypto::keys::KeySlotContentProps::mObjectType;

*Syntax:* CryptoObjectUid ara::crypto::keys::KeySlotContentProps::mObjectUid;

*Syntax:* AllowedUsageFlags ara::crypto::keys::KeySlotContentProps::mContent

255 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Actual usage restriction flags of an object stored to the slot for the current "Actor".

*Kind:* variable *Symbol:* mObjectSize

*Type:* std::size\_t

<span id="page-254-3"></span>**[SWS\_CRYPT\_30508]**{DRAFT} d

*Type:* CryptoObjectType

<span id="page-254-0"></span>**[SWS\_CRYPT\_30501]**{DRAFT} d

*Type:* CryptoObjectUid

<span id="page-254-2"></span>**[SWS\_CRYPT\_30506]**{DRAFT} d

*Symbol:* mContentAllowedUsage

*Type:* AllowedUsageFlags

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* variable

*Kind:* variable *Symbol:* mObjectUid

*Kind:* variable *Symbol:* mObjectType

<span id="page-255-0"></span>**[SWS\_CRYPT\_30306]**{DRAFT} d

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

stored in this key-slot).

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

AllowedUsage; *Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

<span id="page-255-4"></span>Change;

KeySlot.

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Syntax:* CryptoAlgId ara::crypto::keys::KeySlotPrototypeProps::mAlgId;

*Description:* Cryptoalgorithm restriction (kAlgIdAny means without restriction). The algorithm can be specified partially: family & length, mode, padding.

*Syntax:* bool ara::crypto::keys::KeySlotPrototypeProps::mAllocateSpareSlot;

*Description:* Indicates whether FC Crypto shall allocate sufficient storage space for a shadow copy of this

*Syntax:* bool ara::crypto::keys::KeySlotPrototypeProps::mAllowContentType

*Description:* Indicates whether the content of this key-slot may be changed, e.g. from storing a symmetric

*Syntax:* AllowedUsageFlags ara::crypto::keys::KeySlotPrototypeProps::mContent

5

256 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

key to storing an RSA key If this is set to false, then the mObjectType of this KeySlotPrototype Props must be a) valid and b) cannot be changed ( i.e. only objects of mObjectType may be

*Kind:* variable *Symbol:* mAlgId

*Type:* CryptoAlgId

<span id="page-255-1"></span>**[SWS\_CRYPT\_30309]**{DRAFT} d

*Symbol:* mAllocateSpareSlot

<span id="page-255-2"></span>**[SWS\_CRYPT\_30310]**{DRAFT} d

*Symbol:* mAllowContentTypeChange

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* variable

*Type:* bool

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* variable

*Type:* bool

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* variable

<span id="page-255-3"></span>**[SWS\_CRYPT\_30313]**{DRAFT} d

*Symbol:* mContentAllowedUsage

*Type:* AllowedUsageFlags

4

the object to be stored in this key-slot has it's AllowedUsageFlags set to kAllowPrototypedOnly. In this case this attribute must be observed when loading the content into a runtime instance (e.g. the AllowedUsageFlags of a SymmetricKey object should be set according to this attribute) mMaxUpdatesAllowed==0, in this case the content is provided during production while the AllowedUsageFlags is modeled using this attribute when this key-slot is flexibly updated the runtime object's AllowedUsageFlags override this attribute upon a later loading

*Description:* Indicates how the content may be used. The following use cases of this attribute are

*Syntax:* bool ara::crypto::keys::KeySlotPrototypeProps::mExportAllowed;

*Syntax:* std::int32\_t ara::crypto::keys::KeySlotPrototypeProps::mMaxUpdate

*Syntax:* KeySlotType ara::crypto::keys::KeySlotPrototypeProps::mSlotType;

5

257 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

a value of 0 means the key-slot content will be pre-set during production a value of 1 means the key-slot content can be updated only once ("OTP") a negative value means the key-slot content

considered:

from this key-slot

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Description:* Specifies how many times this key-slot may be updated, e.g.:

can be updated inifinitely

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

Allowed;

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Description:* Indicates whether the key-slot content may be exported.

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* variable *Symbol:* mExportAllowed

*Type:* bool

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* variable

*Type:* std::int32\_t

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* variable *Symbol:* mSlotType

*Type:* KeySlotType

<span id="page-256-0"></span>**[SWS\_CRYPT\_30305]**{DRAFT} d

<span id="page-256-1"></span>**[SWS\_CRYPT\_30311]**{DRAFT} d

*Symbol:* mMaxUpdateAllowed

<span id="page-256-2"></span>**[SWS\_CRYPT\_30312]**{DRAFT} d

4 *Description:* Key-slot type configuration: all key-slots used by the adaptive machine to provide serives such

*Syntax:* std::size\_t ara::crypto::keys::KeySlotPrototypeProps::mSlotCapacity;

*Syntax:* CryptoObjectType ara::crypto::keys::KeySlotPrototypeProps::mObject

*Description:* Restriction of an object type that can be stored the slot. If this field contains CryptoObject Type::kUnknown then without restriction of the type.

<span id="page-257-0"></span>**8.3 C++ language binding X509 Certificate Management Provider**

*Syntax:* class ara::crypto::x509::BasicCertInfo : public X509Object {...};

258 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* variable *Symbol:* mSlotCapacity

*Type:* std::size\_t

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

<span id="page-257-4"></span>*Kind:* class *Symbol:* BasicCertInfo

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Base class:* X509Object

*Kind:* variable *Symbol:* mObjectType

*Description:* Capacity of the slot in bytes.

<span id="page-257-2"></span>**[SWS\_CRYPT\_30308]**{DRAFT} d

*Type:* CryptoObjectType

<span id="page-257-3"></span>**[SWS\_CRYPT\_40100]**{DRAFT} d

*Scope:* namespace ara::crypto::x509

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Description:* Basic Certificate Information interface.

<span id="page-257-1"></span>**[SWS\_CRYPT\_30307]**{DRAFT} d

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

*Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-252-4)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

Type;

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

integrator must match a corresponding machine key-slot to be managed.

as secure communication, diagnostics, updates, secure storage etc. shall use the type k Machine. All key-slots that will be used by the adaptive user application must use kApplication. A key-manager user application may define kMachine key-slots as well; in this case the

<span id="page-258-0"></span>**[SWS\_CRYPT\_40200]**{DRAFT} d

*Base class:* BasicCertInfo

<span id="page-258-1"></span>**[SWS\_CRYPT\_40300]**{DRAFT} d

*Symbol:* CertSignRequest

<span id="page-258-2"></span>**[SWS\_CRYPT\_40700]**{DRAFT} d

*Scope:* namespace ara::crypto::x509

*Header file:* #include "ara/crypto/x509/ocsp\_request.h" *Description:* On-line Certificate Status Protocol Request.

*Header file:* #include "ara/crypto/x509/ocsp\_response.h" *Description:* On-line Certificate Status Protocol Response.

*Base class:* BasicCertInfo

*Scope:* namespace ara::crypto::x509

<span id="page-258-5"></span>{...};

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h"

<span id="page-258-7"></span>parsing of the request content.

*Scope:* namespace ara::crypto::x509

*Description:* X.509 Certificate interface.

*Header file:* #include "ara/crypto/x509/certificate.h"

*Syntax:* class ara::crypto::x509::Certificate : public BasicCertInfo {...};

*Syntax:* class ara::crypto::x509::CertSignRequest : public BasicCertInfo

*Description:* Certificate Signing Request (CSR) object interface This interface is dedicated for complete

*Syntax:* class ara::crypto::x509::OcspRequest : public X509Object {...};

*Syntax:* class ara::crypto::x509::OcspResponse : public X509Object {...};

259 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-258-4"></span>*Kind:* class *Symbol:* Certificate

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* class *Symbol:* OcspRequest

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Base class:* X509Object

<span id="page-258-3"></span>**[SWS\_CRYPT\_40800]**{DRAFT} d

<span id="page-258-6"></span>*Symbol:* OcspResponse

*Base class:* X509Object

*Scope:* namespace ara::crypto::x509

<span id="page-259-3"></span>**[SWS\_CRYPT\_24400]**{DRAFT} d

<span id="page-259-4"></span>*Symbol:* X509PublicKeyInfo

<span id="page-259-0"></span>**[SWS\_CRYPT\_40400]**{DRAFT} d

*Scope:* namespace ara::crypto::x509

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Description:* Interface of X.509 Distinguished Name (DN).

*Scope:* namespace ara::crypto::x509 *Base class:* ara::crypto::Serializable

*Syntax:* class ara::crypto::x509::X509PublicKeyInfo : public ara::crypto::Serializable {...};

*Syntax:* class ara::crypto::x509::X509DN : public X509Object {...};

*Syntax:* class ara::crypto::x509::X509Extensions : public X509Object {...};

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h"

*Description:* X.509 Public Key Information interface.

*Kind:* class

c*[\(RS\\_CRYPTO\\_02307\)](#page-37-2)*

<span id="page-259-5"></span>*Kind:* class *Symbol:* X509DN

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* class *Symbol:* X509Object

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Base class:* X509Object

<span id="page-259-1"></span>**[SWS\_CRYPT\_40500]**{DRAFT} d

<span id="page-259-6"></span>*Symbol:* X509Extensions

<span id="page-259-2"></span>**[SWS\_CRYPT\_40900]**{DRAFT} d

*Base class:* X509Object

*Scope:* namespace ara::crypto::x509

*Description:* Interface of X.509 Extensions.

*Scope:* namespace ara::crypto::x509 *Base class:* ara::crypto::Serializable

*Header file:* #include "ara/crypto/x509/x509\_object.h"

*Header file:* #include "ara/crypto/x509/x509\_extensions.h"

*Syntax:* class ara::crypto::x509::X509Object : public

*Description:* Common interface of all objects created by X.509 Provider.

<span id="page-259-7"></span>ara::crypto::Serializable {...};

260 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-260-1"></span>**[SWS\_CRYPT\_40600]**{DRAFT} d

*Scope:* namespace ara::crypto::x509

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

Provider.

*Symbol:* X509CustomExtensionsParser *Scope:* namespace ara::crypto::x509

*Syntax:* class ara::crypto::x509::X509Provider {...};

*Description:* X.509 Provider interface. The X.509 Provider supports two internal storages: volatile (or

*Syntax:* class ara::crypto::x509::X509CustomExtensionsParser {...};

*Description:* X.509 custom extensions parser Callback class to be implemented by user. Implemented

*Syntax:* virtual ara::core::Result[<ara::crypto::cryp::PublicKey::Uptrc>](#page-234-7)

*Description:* Get public key object of the subject. Created PublicKey object is session and non-exportable,

261 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ara::crypto::cryp::PublicKey::Uptrc >

ara::crypto::x509::X509PublicKeyInfo::GetPublicKey () const

subject

because generic X.509 certificate or certificate signing request (CSR) doesn't have COUID of the public key, therefore it should be saved or transmitted only as a part of correspondent

unique smart pointer to the created public key of the

If any function of this class returns an error, the parsing will stop.

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

<span id="page-260-3"></span>session) and persistent. All X.509 objects created by the provider should have an actual reference to their parent X.509 Provider. The X.509 Provider can be destroyed only after destroying of all its daughterly objects. Each method of this interface that creates a X.509 object is non-constant, because any such creation increases a references counter of the X.509

<span id="page-260-4"></span>functions get called by X509Provider::ParseCustomCertExtensions when parsing a certificate.

*Kind:* class *Symbol:* X509Provider

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* GetPublicKey()

<span id="page-260-0"></span>**[SWS\_CRYPT\_24414]**{DRAFT} d

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-259-4)

noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h"

certificate or CSR.

c*[\(RS\\_CRYPTO\\_02108,](#page-24-1) [RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-260-2"></span>**[SWS\_CRYPT\_40932]**{DRAFT} d

signature algorithm specification does not include a

concrete hash function

<span id="page-261-1"></span>**[SWS\_CRYPT\_24412]**{DRAFT} d

*Symbol:* GetRequiredHashAlgId()

*Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-259-4)

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h"

*Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-259-4)

*Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-259-4)

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h"

Size () const noexcept=0;

*Return value:* std::size\_t size of the signature value in bytes

*Description:* Get size of the signature value produced and required by the current algorithm.

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Description:* Get the hash size required by current signature algorithm.

*Syntax:* virtual CryptoAlgId ara::crypto::x509::X509PublicKeyInfo::GetRequired

*Syntax:* virtual std::size\_t ara::crypto::x509::X509PublicKeyInfo::GetRequired

*Syntax:* virtual std::size\_t ara::crypto::x509::X509PublicKeyInfo::GetSignature

262 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* CryptoAlgId required hash algorithm ID or kAlgIdAny if the

HashAlgId () const noexcept=0;

*Description:* Get an ID of hash algorithm required by current signature algorithm.

HashSize () const noexcept=0; *Return value:* std::size\_t required hash size in bytes

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-261-2"></span>**[SWS\_CRYPT\_24413]**{DRAFT} d

*Symbol:* GetSignatureSize()

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-37-1)*

<span id="page-261-0"></span>**[SWS\_CRYPT\_24411]**{DRAFT} d

*Symbol:* GetRequiredHashSize()

provided by the argument are identical and false

<span id="page-262-2"></span>**[SWS\_CRYPT\_24410]**{DRAFT} d

*Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-259-4)

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Description:* Get the CryptoPrimitiveId instance of this class.

*Symbol:* IsSameKey(const ara::crypto::cryp::PublicKey &publicKey)

*Syntax:* virtual bool ara::crypto::x509::X509PublicKeyInfo::IsSameKey (const

*Return value:* bool true if values of the stored public key and object

*Description:* Verify the sameness of the provided and kept public keys. This method compare the public key

*Parameters (in):* publicKey the public key object for comparison

*Syntax:* virtual [KeyConstraints](#page-295-4) ara::crypto::x509::BasicCertInfo::Get Constraints () const noexcept=0;

263 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Get the key constraints for the key associated with this PKCS#10 object.

[ara::crypto::cryp::PublicKey](#page-118-7) &publicKey) const noexcept=0;

otherwise

*Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-259-4)

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h"

values only.

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Return value:* KeyConstraints key constraints

*Return value:* ara::crypto::cryp::CryptoPrimitive Id::Uptrc

*Syntax:* virtual [ara::crypto::cryp::CryptoPrimitiveId::Uptrc](#page-230-6)

ara::crypto::x509::X509PublicKeyInfo::GetAlgorithmId ()=0;

–

*Kind:* function *Symbol:* GetAlgorithmId()

c*[\(RS\\_CRYPTO\\_02307\)](#page-37-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* GetConstraints()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-262-1"></span>**[SWS\_CRYPT\_40115]**{DRAFT} d

<span id="page-262-0"></span>**[SWS\_CRYPT\_24415]**{DRAFT} d

<span id="page-263-2"></span>**[SWS\_CRYPT\_40114]**{DRAFT} d

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

noexcept=0;

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

const noexcept=0; *Return value:* const X509DN & subject DN

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

() const noexcept=0;

*Return value:* std::uint32\_t certification path length limit

*Description:* Get the constraint on the path length defined in the Basic Constraints extension.

*Syntax:* virtual bool ara::crypto::x509::BasicCertInfo::IsCa () const

*Return value:* bool true if it is a CA request and false otherwise

*Description:* Check whether the CA attribute of X509v3 Basic Constraints is true (i.e. pathlen=0).

*Syntax:* virtual const [X509DN&](#page-259-5) ara::crypto::x509::BasicCertInfo::SubjectDn ()

264 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* virtual std::uint32\_t ara::crypto::x509::BasicCertInfo::GetPathLimit

*Kind:* function *Symbol:* GetPathLimit()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* IsCa()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-263-3"></span>*Kind:* function *Symbol:* SubjectDn()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Description:* Get the subject DN.

<span id="page-263-0"></span>**[SWS\_CRYPT\_40112]**{DRAFT} d

<span id="page-263-1"></span>**[SWS\_CRYPT\_40113]**{DRAFT} d

<span id="page-264-0"></span>**[SWS\_CRYPT\_40111]**{DRAFT} d

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

Crypto Provider.

*Symbol:* SubjectPubKey(cryp::CryptoProvider::Uptr cryptoProvider=nullptr)

*Syntax:* virtual const [X509PublicKeyInfo&](#page-259-4) ara::crypto::x509::BasicCert

Provider=nullptr) const noexcept=0;

Info::SubjectPubKey (cryp::CryptoProvider::Uptr crypto

public key will be used

Provider == nullptr) then X509PublicKeyInfo object will be loaded in realm of the Stack-default

ara::crypto::x509::Certificate::AuthorityKeyId () const noexcept=0;

bytes

storing the output value

size of the DER encoded AuthorityKeyIdentifier in

if (id.empty() == false), but its size is not enough for

*Parameters (in):* cryptoProvider unique pointer of a target Crypto Provider, where the

*Return value:* const X509PublicKeyInfo & constant reference of the subject public key interface

*Description:* Load the subject public key information object to realm of specified crypto provider. If (crypto

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Get the DER encoded AuthorityKeyIdentifier of this certificate. If (id.empty() == true) then this method only returns required size of the output buffer.

*Syntax:* virtual time\_t ara::crypto::x509::Certificate::EndTime () const

265 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* time\_t "Not After" of the certificate

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* AuthorityKeyId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* EndTime()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-264-1"></span>**[SWS\_CRYPT\_40215]**{DRAFT} d

<span id="page-264-2"></span>**[SWS\_CRYPT\_40217]**{DRAFT} d

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

*Return value:* ara::core::Result< ara::core::Vector<

*Errors:* CryptoErrorDomain::kInsufficient Capacity

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

<span id="page-264-3"></span>noexcept=0;

*Header file:* #include "ara/crypto/x509/certificate.h" *Description:* Get the "Not After" of the certificate.

*Header file:* #include "ara/crypto/x509/certificate.h"

ara::core::Byte > >

<span id="page-265-1"></span>**[SWS\_CRYPT\_40220]**{DRAFT} d

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

*Errors:* CryptoErrorDomain::kIncompleteArg State

*Header file:* #include "ara/crypto/x509/certificate.h"

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

noexcept=0;

*Header file:* #include "ara/crypto/x509/certificate.h" *Description:* Return last verification status of the certificate.

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

noexcept=0;

*Header file:* #include "ara/crypto/x509/certificate.h"

*Description:* Check whether this certificate belongs to a root CA.

buffer will be updated.

*Syntax:* virtual ara::core::Result<std::size\_t>

*Symbol:* GetFingerprint(ReadWriteMemRegion fingerprint, cryp::HashFunctionCtx &hashCtx)

*Return value:* ara::core::Result< std::size\_t > number of bytes actually saved to the output buffer

*Description:* Calculate a fingerprint from the whole certificate. The produced fingerprint value saved to the

*Syntax:* virtual [Status](#page-295-5) ara::crypto::x509::Certificate::GetStatus () const

*Return value:* Status the certificate verification status

*Syntax:* virtual bool ara::crypto::x509::Certificate::IsRoot () const

*Return value:* bool true if the TrustMaster has set this certificate as root

266 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* hashCtx an initialized hash function context *Parameters (out):* fingerprint output buffer for the fingerprint storage

ara::crypto::x509::Certificate::GetFingerprint (ReadWriteMemRegion fingerprint, cryp::HashFunctionCtx &hashCtx) const noexcept=0;

output buffer starting from leading bytes of the hash value. If the capacity of the output buffer is less than the digest size then the digest will be truncated and only leading bytes will be saved. If the capacity of the output buffer is higher than the digest size then only leading bytes of the

if the hashCtx context is not initialized

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* GetStatus()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* IsRoot()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-265-0"></span>**[SWS\_CRYPT\_40212]**{DRAFT} d

<span id="page-265-2"></span>**[SWS\_CRYPT\_40221]**{DRAFT} d

<span id="page-266-0"></span>**[SWS\_CRYPT\_40213]**{DRAFT} d

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

<span id="page-266-4"></span>const =0;

*Header file:* #include "ara/crypto/x509/certificate.h"

*Description:* Get the issuer certificate DN.

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

*Return value:* ara::core::Result< ara::core::Vector<

*Errors:* CryptoErrorDomain::kInsufficient Capacity

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

<span id="page-266-5"></span>noexcept=0;

*Header file:* #include "ara/crypto/x509/certificate.h" *Description:* Get the "Not Before" of the certificate.

*Header file:* #include "ara/crypto/x509/certificate.h"

ara::core::Byte > >

required size of the output buffer.

*Syntax:* virtual const [X509DN&](#page-259-5) ara::crypto::x509::Certificate::IssuerDn ()

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Get the serial number of this certificate. If (sn.empty() == true) then this method only returns

*Syntax:* virtual time\_t ara::crypto::x509::Certificate::StartTime () const

267 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* time\_t "Not Before" of the certificate

<span id="page-266-3"></span>ara::crypto::x509::Certificate::SerialNumber () const noexcept=0;

size of the certificate serial number in bytes

storing the output value

if (sn.empty() == false), but its size is not enough for

*Return value:* const X509DN & Issuer DN of this certificate

*Kind:* function *Symbol:* IssuerDn()

*Thread Safety:* Thread-safe

<span id="page-266-2"></span>**[SWS\_CRYPT\_40216]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* SerialNumber()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* StartTime()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-266-1"></span>**[SWS\_CRYPT\_40214]**{DRAFT} d

size of the DER encoded SubjectKeyIdentifier in

if (id.empty() == false), but its size is not enough for

certificate used for signature of the current one

<span id="page-267-1"></span>**[SWS\_CRYPT\_40218]**{DRAFT} d

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

*Return value:* ara::core::Result< ara::core::Vector<

*Errors:* CryptoErrorDomain::kInsufficient Capacity

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

noexcept=0;

*Header file:* #include "ara/crypto/x509/certificate.h"

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

*Header file:* #include "ara/crypto/x509/certificate.h" *Description:* Get the X.509 version of this certificate object.

certificate of a root CA.

const noexcept=0; *Return value:* std::uint32\_t X.509 version

*Header file:* #include "ara/crypto/x509/certificate.h"

ara::core::Byte > >

*Symbol:* VerifyMe(ara::core::Optional< const Certificate::Uptr > caCert)

*Syntax:* virtual bool ara::crypto::x509::Certificate::VerifyMe (

*Parameters (in):* caCert the optional pointer to a Certification Authority

*Description:* Verify signature of the certificate. Call with (caCert == nullptr) is applicable only if this is a

*Syntax:* virtual std::uint32\_t ara::crypto::x509::Certificate::X509Version ()

268 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* bool true if this certificate was verified successfully and

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Get the DER encoded SubjectKeyIdentifier of this certificate. If (id.empty() == true) then this method only returns required size of the output buffer.

ara::crypto::x509::Certificate::SubjectKeyId () const noexcept=0;

ara::core::Optional< const [Certificate::Uptr](#page-296-3) > caCert) const

false otherwise

bytes

storing the output value

*Kind:* function *Symbol:* SubjectKeyId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* X509Version()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-267-0"></span>**[SWS\_CRYPT\_40211]**{DRAFT} d

<span id="page-267-2"></span>**[SWS\_CRYPT\_40219]**{DRAFT} d

<span id="page-268-0"></span>**[SWS\_CRYPT\_40311]**{DRAFT} d

*Scope:* [class ara::crypto::x509::CertSignRequest](#page-258-5)

noexcept=0;

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Description:* Verifies self-signed signature of the certificate request.

*Syntax:* virtual bool ara::crypto::x509::CertSignRequest::Verify () const

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Description:* Export this certificate signing request in DER encoded ASN1 format. Note: this is the CSR that

*Syntax:* virtual const [ara::crypto::cryp::Signature&](#page-119-3) ara::crypto::x509::Cert SignRequest::GetSignature () const noexcept=0;

269 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* const ara::crypto::cryp::Signature & signature object of the request

can be sent to the CA for obtaining the certificate.

ara::crypto::x509::CertSignRequest::ExportASN1CertSignRequest ()

a buffer with the formatted CSR

information has been provided

this error will be returned in case not all required

*Return value:* bool true if the signature is correct

*Kind:* function *Symbol:* Verify()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* GetSignature()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-268-2"></span>**[SWS\_CRYPT\_40315]**{DRAFT} d

<span id="page-268-1"></span>**[SWS\_CRYPT\_40313]**{DRAFT} d

*Symbol:* ExportASN1CertSignRequest()

*Scope:* [class ara::crypto::x509::CertSignRequest](#page-258-5)

noexcept=0;

ara::core::Byte > >

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h"

*Scope:* [class ara::crypto::x509::CertSignRequest](#page-258-5)

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h"

*Description:* Return signature object of the request.

*Return value:* ara::core::Result< ara::core::Vector<

*Errors:* CryptoErrorDomain::kInvalidUsage Order

<span id="page-269-0"></span>**[SWS\_CRYPT\_40314]**{DRAFT} d

*Scope:* [class ara::crypto::x509::CertSignRequest](#page-258-5)

noexcept=0;

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Description:* Return format version of the certificate request.

*Scope:* [class ara::crypto::x509::OcspRequest](#page-258-7)

noexcept=0;

*Header file:* #include "ara/crypto/x509/ocsp\_request.h" *Description:* Get version of the OCSP request format.

*Scope:* [class ara::crypto::x509::OcspResponse](#page-258-6)

*Header file:* #include "ara/crypto/x509/ocsp\_response.h" *Description:* Get version of the OCSP response format.

const noexcept=0;

*Syntax:* virtual unsigned ara::crypto::x509::CertSignRequest::Version () const

*Syntax:* virtual std::uint32\_t ara::crypto::x509::OcspRequest::Version () const

*Syntax:* virtual std::uint32\_t ara::crypto::x509::OcspResponse::Version ()

270 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* std::uint32\_t OCSP response format version

*Return value:* std::uint32\_t OCSP request format version

*Return value:* unsigned format version of the certificate request

*Kind:* function *Symbol:* Version()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* Version()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* Version()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-269-2"></span>**[SWS\_CRYPT\_40811]**{DRAFT} d

<span id="page-269-1"></span>**[SWS\_CRYPT\_40711]**{DRAFT} d

if (attribute != nullptr), but attribute->capacity() is less than required for storing of the output

if the id argument has unsupported value

if (attribute != nullptr), but attribute->capacity() is less than required for storing of the output

and the index value is greater than or equal to the actual number of components in the specified

<span id="page-270-0"></span>**[SWS\_CRYPT\_40413]**{DRAFT} d

*Symbol:* GetAttribute(AttributeId id) *Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

*Syntax:* virtual ara::core::Result<ara::core::String>

*Return value:* ara::core::Result< ara::core::String > String of the attribute

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kInsufficient

*Parameters (in):* id the identifier of required attribute

*Errors:* if the id argument has unsupported value

*Description:* Get DN attribute by its ID (this method is applicale to all attributes except kOrgUnit and k

If (attribute == nullptr) then method only returns required buffer capacity.

noexcept=0;

Identifier

Capacity

*Header file:* #include "ara/crypto/x509/x509\_dn.h"

*Symbol:* GetAttribute(AttributeId id, unsigned index)

Identifier

Capacity

*Header file:* #include "ara/crypto/x509/x509\_dn.h"

*Syntax:* virtual ara::core::Result<ara::core::String>

index) const noexcept=0;

*Return value:* ara::core::Result< ara::core::String > String of the attribute

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kInsufficient

*Parameters (in):* id the identifier of required attribute

*Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

ara::crypto::x509::X509DN::GetAttribute [\(AttributeId](#page-299-2) id) const

DomainComponent). Capacity of the output string must be enough for storing the output value!

ara::crypto::x509::X509DN::GetAttribute [\(AttributeId](#page-299-2) id, unsigned

index the zero-based index of required component of the attribute

CryptoErrorDomain::kInvalidArgument if (id != kOrgUnit) && (id != kDomainComponent) && (index > 0)

CryptoErrorDomain::kAboveBoundary if ((id == kOrgUnit) || (id == kDomainComponent))

attribute

Unit and kDomainComponent). Capacity of the output string must be enough for storing the output value! If (attribute == nullptr) then method only returns required buffer capacity.

*Description:* Return DN attribute by its ID and sequential index (this method is applicale to attributes kOrg

271 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Errors:*

<span id="page-270-1"></span>**[SWS\_CRYPT\_40415]**{DRAFT} d

if (dn != nullptr), but dn->capacity() is less than

required for the output value storing

<span id="page-271-0"></span>**[SWS\_CRYPT\_40411]**{DRAFT} d

*Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

*Errors:* CryptoErrorDomain::kInsufficient Capacity

*Header file:* #include "ara/crypto/x509/x509\_dn.h"

*Symbol:* operator==(const X509DN &other) *Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

*Header file:* #include "ara/crypto/x509/x509\_dn.h"

*Symbol:* operator!=(const X509DN &other) *Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

noexcept;

*Header file:* #include "ara/crypto/x509/x509\_dn.h"

buffer capacity.

*Syntax:* virtual ara::core::Result<ara::core::String>

*Return value:* ara::core::Result< ara::core::String > String of the whole DN string

ara::crypto::x509::X509DN::GetDnString () const noexcept=0;

be enough for storing the output value! If (dn == nullptr) then method only returns required

false otherwise

and false otherwise

*Description:* Get the whole Distinguished Name (DN) as a single string. Capacity of the output string must

*Syntax:* virtual bool ara::crypto::x509::X509DN::operator== (const [X509DN](#page-259-5)

*Return value:* bool true if the provided DN is identical to this one and

*Syntax:* bool ara::crypto::x509::X509DN::operator!= (const [X509DN](#page-259-5) &other) const

*Return value:* bool true if the provided DN is not identical to this one

272 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* other another instance of DN for comparison

*Description:* Check for inequality of this and another Distinguished Name (DN) objects.

*Parameters (in):* other another instance of DN for comparison

*Description:* Check for equality of this and another Distinguished Name (DN) objects.

&other) const noexcept=0;

*Kind:* function *Symbol:* GetDnString()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-271-2"></span>**[SWS\_CRYPT\_40418]**{DRAFT} d

<span id="page-271-1"></span>**[SWS\_CRYPT\_40417]**{DRAFT} d

if the attribute string contains incorrect characters or

it has unsupported length

<span id="page-272-0"></span>**[SWS\_CRYPT\_40414]**{DRAFT} d

*Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

noexcept=0;

*Return value:* ara::core::Result< void > –

Identifier

Value

*Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

*Return value:* ara::core::Result< void > –

Identifier

Value

*Header file:* #include "ara/crypto/x509/x509\_dn.h"

*Header file:* #include "ara/crypto/x509/x509\_dn.h"

DomainComponent).

*Symbol:* SetAttribute(AttributeId id, ara::core::StringView attribute)

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kUnexpected

*Symbol:* SetAttribute(AttributeId id, unsigned index, ara::core::StringView attribute)

attribute) noexcept=0;

CryptoErrorDomain::kUnknown

and kDomainComponent).

CryptoErrorDomain::kUnexpected

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509DN::Set

attribute the attribute value

*Description:* Set DN attribute by its ID and sequential index (this method is applicale to attributes kOrgUnit

273 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Attribute [\(AttributeId](#page-299-2) id, unsigned index, ara::core::StringView

index the zero-based index of required component of the attribute

CryptoErrorDomain::kInvalidArgument if (id != kOrgUnit) && (id != kDomainComponent) && (index > 0)

CryptoErrorDomain::kAboveBoundary if ((id == kOrgUnit) || (id == kDomainComponent))

if the id argument has unsupported value

it has unsupported length

if the attribute string contains incorrect characters or

and the index value is greater than the current number of components in the specified attribute

id the identifier of required attribute

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509DN::Set

*Errors:* if the id argument has unsupported value

*Description:* Set DN attribute by its ID (this method is applicale to all attributes except kOrgUnit and k

attribute the attribute value

*Parameters (in):* id the identifier of required attributet

Attribute [\(AttributeId](#page-299-2) id, ara::core::StringView attribute)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-272-1"></span>**[SWS\_CRYPT\_40416]**{DRAFT} d

<span id="page-273-0"></span>**[SWS\_CRYPT\_40412]**{DRAFT} d

*Symbol:* SetDn(ara::core::StringView dn) *Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/x509/x509\_dn.h"

*Scope:* [class ara::crypto::x509::X509Extensions](#page-259-6)

noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_extensions.h" *Description:* Count number of elements in the sequence.

*Scope:* [class ara::crypto::x509::X509Object](#page-259-7)

*Header file:* #include "ara/crypto/x509/x509\_object.h" *Description:* Get a reference to X.509 Provider of this object.

const noexcept=0;

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509DN::SetDn ( ara::core::StringView dn) noexcept=0;

*Description:* Set whole Distinguished Name (DN) from a single string. [Error]: CryptoErrorDomain::k UnexpectedValue if the dn string has incorrect syntax.

*Syntax:* virtual std::size\_t ara::crypto::x509::X509Extensions::Count () const

*Syntax:* virtual [X509Provider&](#page-260-3) ara::crypto::x509::X509Object::MyProvider ()

*Return value:* X509Provider & a reference to X.509 Provider instance that provides

274 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

this object

*Return value:* std::size\_t number of elements in the sequence

*Parameters (in):* dn the single string containing the whole DN value in

text format

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* Count()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* MyProvider()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

<span id="page-273-2"></span>**[SWS\_CRYPT\_40911]**{DRAFT} d

<span id="page-273-1"></span>**[SWS\_CRYPT\_40511]**{DRAFT} d

<span id="page-274-0"></span>**[SWS\_CRYPT\_40612]**{DRAFT} d

*Symbol:* BuildDn(ara::core::StringView dn) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Syntax:* virtual ara::core::Result[<X509DN::Uptrc>](#page-299-3)

noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

Response) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

with the certificate.

ara::crypto::x509::X509Provider::BuildDn (ara::core::StringView dn)

CryptoErrorDomain::kInvalidInputSize if the dn argument has unsupported length (too large)

CertStatus [\(Certificate](#page-258-4) &cert, const [OcspResponse](#page-258-6) &ocspResponse) const

<span id="page-274-3"></span>false otherwise

implementation of the "OCSP stapling". This method updates the Certificate::Status associated

*Parameters (in):* dn string representation of the Distinguished Name *Return value:* ara::core::Result< X509DN::Uptrc > unique smart pointer for the created X509DN object

*Description:* Create completed X.500 Distinguished Name structure from the provided string representation.

*Syntax:* virtual ara::core::Result<bool> ara::crypto::x509::X509Provider::Check

ocspResponse an OCSP response *Return value:* ara::core::Result< bool > true if the certificate is verified successfully and

*Description:* Check certificate status by directly provided OCSP response. This method may be used for

*Symbol:* CheckCertStatus(const ara::core::Vector< Certificate \* > &certList, const OcspResponse &ocsp

<span id="page-274-4"></span>5

275 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kRuntimeFault if the ocspResponse is invalid

*Errors:* CryptoErrorDomain::kInvalidArgument if the dn argument has incorrect format

*Symbol:* CheckCertStatus(Certificate &cert, const OcspResponse &ocspResponse)

*Parameters (in):* cert a certificate that should be verified

*Errors:* CryptoErrorDomain::kInvalidArgument if the cert is invalid

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

<span id="page-274-2"></span>**[SWS\_CRYPT\_40630]**{DRAFT} d

<span id="page-274-1"></span>**[SWS\_CRYPT\_40629]**{DRAFT} d

4 *Syntax:* virtual ara::core::Result<bool> ara::crypto::x509::X509Provider::Check

[OcspResponse](#page-258-6) &ocspResponse) const noexcept=0;

ocspResponse an OCSP response *Return value:* ara::core::Result< bool > true if the certificates list is verified successfully and

*Description:* Check status of a certificates list by directly provided OCSP response. This method may be

CryptoErrorDomain::kRuntimeFault if the ocspResponse is invalid

*Parameters (in):* certList a certificates list that should be verified

*Errors:* CryptoErrorDomain::kInvalidArgument if the provided certificates are invalid

associated with the certificates in the list.

*Syntax:* virtual ara::core::Result[<Certificate::Status>](#page-295-5)

*Parameters (in):* cert a certificate that should be verified *Return value:* ara::core::Result< Certificate::Status > certificate status This method updates the

*Errors:* CryptoErrorDomain::kInvalidArgument if the provided certificate is invalid

*Syntax:* virtual void ara::crypto::x509::X509Provider::CleanupVolatileStorage

5

276 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Check certificate status via On-line Certificate Status Protocol (OCSP).

&cert) noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Symbol:* CheckCertStatusOnline(Certificate &cert) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-275-0"></span>**[SWS\_CRYPT\_40635]**{DRAFT} d

*Symbol:* CleanupVolatileStorage()

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

() noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

<span id="page-275-1"></span>**[SWS\_CRYPT\_40639]**{DRAFT} d

CertStatus (const ara::core::Vector< Certificate \* > &certList, const

used for implementation of the "OCSP stapling". This method updates the Certificate::Status

ara::crypto::x509::X509Provider::CheckCertStatusOnline [\(Certificate](#page-258-4)

CryptoErrorDomain::kNoConnection if a connection to the OCSP responder cannot be established

Certificate::Status associated with the certificate.

false otherwise

4

previously imported to the volatile storage cannot be found by a search, but it doesn't influence

<span id="page-276-2"></span>SubjectDN, ReadOnlyMemRegion x509Extensions=ReadOnlyMemRegion(), unsigned

ara::crypto::x509::X509Provider::CreateCertSignRequest (cryp::Signer PrivateCtx::Uptr signerCtx, ReadOnlyMemRegion derSubjectDN, ReadOnly MemRegion x509Extensions=ReadOnlyMemRegion(), unsigned version=1)

signerCtx the fully-configured SignerPrivateCtx to be used for

derSubjectDN the DER-encoded subject distinguished name (DN)

x509Extensions the DER-encoded X.509 Extensions that should be

version the format version of the target certification request

ara::crypto::x509::X509Provider::CountCertsInChain (ReadOnlyMemRegion certChain, Serializable::FormatId formatId=Serializable::kFormat

certChain DER/PEM-encoded certificate chain (in form of a single BLOB)

formatId input format identifier (kFormatDefault means auto-detect)

signing this certificate request

included to the certification request

unique smart pointer to created certification request

if any of arguments has incorrect/unsupported value

of the private key owner

*Description:* Cleanup the volatile certificates storage. After execution of this command the certificates

*Symbol:* CreateCertSignRequest(cryp::SignerPrivateCtx::Uptr signerCtx, ReadOnlyMemRegion der

to already loaded Certificate instances! .

*Syntax:* virtual ara::core::Result[<CertSignRequest::Uptrc>](#page-296-4)

const noexcept=0;

Request::Uptrc >

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Description:* Create certification request for a private key loaded to the context.

<span id="page-276-3"></span>Id=Serializable::kFormatDefault)

Default) const noexcept=0;

*Return value:* ara::core::Result< std::size\_t > number of certificates in the chain

5

277 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result<std::size\_t>

*Symbol:* CountCertsInChain(ReadOnlyMemRegion certChain, Serializable::FormatId format

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Parameters (in):*

*Kind:* function

<span id="page-276-1"></span>**[SWS\_CRYPT\_40640]**{DRAFT} d

version=1) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Return value:* ara::core::Result< CertSign

*Errors:* CryptoErrorDomain::kUnexpected Value

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-276-0"></span>**[SWS\_CRYPT\_40615]**{DRAFT} d

if the formatId argument has unknown value

content of the target X509DN object

content of the target X509Extensions object

Shared smart pointer to created empty

X509X509Extensions object

4

*Errors:* CryptoErrorDomain::kInvalidArgument if the certChain argument cannot be pre-parsed

*Description:* Count number of certificates in a serialized certificate chain represented by a single BLOB.

*Parameters (in):* capacity number of bytes that should be reserved for the

*Return value:* ara::core::Result< X509DN::Uptr > Unique smart pointer to created empty X509DN

*Description:* Create an empty X.500 Distinguished Name (DN) structure. If (0 == capacity) then a maximally supported (by the implementation) capacity must be reserved.

*Parameters (in):* capacity number of bytes that should be reserved for the

*Description:* Create an empty X.509 Extensions structure. If (0 == capacity) then a maximally supported (by

278 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

the implementation) capacity must be reserved.

ara::crypto::x509::X509Provider::CreateEmptyDn (std::size\_t

object

ara::crypto::x509::X509Provider::CreateEmptyExtensions (std::size\_t

CryptoErrorDomain::kUnknown

Identifier

*Symbol:* CreateEmptyDn(std::size\_t capacity=0) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Symbol:* CreateEmptyExtensions(std::size\_t capacity=0)

*Syntax:* virtual ara::core::Result[<X509Extensions::Uptr>](#page-300-4)

capacity=0) noexcept=0;

X509Extensions::Uptr >

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Syntax:* virtual ara::core::Result[<X509DN::Uptr>](#page-300-3)

capacity=0) noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

<span id="page-277-1"></span>**[SWS\_CRYPT\_40636]**{DRAFT} d

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-277-0"></span>**[SWS\_CRYPT\_40611]**{DRAFT} d

<span id="page-278-0"></span>**[SWS\_CRYPT\_40626]**{DRAFT} d

<span id="page-278-2"></span>Ctx::Uptr > signer)

*Syntax:* virtual ara::core::Result[<OcspRequest::Uptrc>](#page-297-4)

*Parameters (in):* cert a certificate that should be verified

*Errors:* CryptoErrorDomain::kInvalidArgument if the provided certificate is invalid

*Symbol:* CreateOcspRequest(const ara::core::Vector< const Certificate \* > &certList,

*Parameters (in):* certList a certificates' list that should be verified

*Errors:* CryptoErrorDomain::kInvalidArgument if the provided certificates are invalid

*Description:* Create OCSP request for specified list of certificates. This method may be used for

279 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kIncompleteArg

implementation of the "OCSP stapling".

*Syntax:* virtual ara::core::Result[<OcspRequest::Uptrc>](#page-297-4)

*Description:* Create OCSP request for specified certificate. This method may be used for implementation of

ara::core::Optional< const cryp::SignerPrivateCtx::Uptr > signer)

ara::crypto::x509::X509Provider::CreateOcspRequest (const ara::core::Vector< const Certificate \* > &certList,

ara::core::Optional< const cryp::SignerPrivateCtx::Uptr > signer)

signer an optional pointer to initialized signer context (if the

<span id="page-278-3"></span>request should be signed)

unique smart pointer to the created OCSP request

if the signer context is not initialized by a key

CryptoErrorDomain::kIncompleteArg

signer) noexcept=0;

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Return value:* ara::core::Result< OcspRequest::Uptrc >

State

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

noexcept=0;

*Return value:* ara::core::Result< OcspRequest::Uptrc >

State

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

the "OCSP stapling".

*Symbol:* CreateOcspRequest(const Certificate &cert, ara::core::Optional< const cryp::SignerPrivate

ara::crypto::x509::X509Provider::CreateOcspRequest (const [Certificate](#page-258-4) &cert, ara::core::Optional< const cryp::SignerPrivateCtx::Uptr >

signer an optional pointer to initialized signer context (if the

request should be signed)

unique smart pointer to the created OCSP request

if the signer context is not initialized by a key

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-278-1"></span>**[SWS\_CRYPT\_40627]**{DRAFT} d

<span id="page-279-0"></span>**[SWS\_CRYPT\_40613]**{DRAFT} d

Default) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Syntax:* virtual ara::core::Result[<X509DN::Uptrc>](#page-299-3)

noexcept=0;

Identifier

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

Region > authorityKeyId)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Symbol:* DecodeDn(ReadOnlyMemRegion dn, Serializable::FormatId formatId=Serializable::kFormat

*Return value:* ara::core::Result< X509DN::Uptrc > unique smart pointer for the created X509DN object

*Symbol:* FindCertByDn(const X509DN &subjectDn, const X509DN &issuerDn, time\_t validityTimePoint)

*Return value:* ara::core::Vector< Certificate::Uptrc > a vector of unique smart pointers to found

*Symbol:* FindCertByKeyIds(ReadOnlyMemRegion subjectKeyId, ara::core::Optional< ReadOnlyMem

5

280 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Find a certificate by the subject and issuer Distinguished Names (DN).

*Errors:* CryptoErrorDomain::kInvalidArgument if the dn argument cannot be parsed

*Description:* Decode X.500 Distinguished Name structure from the provided serialized format.

CryptoErrorDomain::kUnknown

*Syntax:* virtual ara::core::Vector[<Certificate::Uptrc>](#page-296-5)

ara::crypto::x509::X509Provider::DecodeDn (ReadOnlyMemRegion dn, Serializable::FormatId formatId=Serializable::kFormatDefault)

dn DER/PEM-encoded representation of the

formatId input format identifier (kFormatDefault means auto-detect)

ara::crypto::x509::X509Provider::FindCertByDn (const [X509DN](#page-259-5) &subject Dn, const [X509DN](#page-259-5) &issuerDn, time\_t validityTimePoint) noexcept=0;

validityTimePoint a time point when the target certificate should be valid

subjectDn subject DN of the target certificate issuerDn issuer DN of the target certificate

Distinguished Name

<span id="page-279-3"></span>if the formatId argument has unknown value

certificates; the vector is empty, if nothing is found

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

<span id="page-279-2"></span>**[SWS\_CRYPT\_40632]**{DRAFT} d

<span id="page-279-1"></span>**[SWS\_CRYPT\_40631]**{DRAFT} d

*Parameters (in):*

certificates; the vector is empty, if nothing is found k

4

ara::crypto::x509::X509Provider::FindCertByKeyIds (ReadOnlyMemRegion subjectKeyId, ara::core::Optional< ReadOnlyMemRegion > authorityKeyId)

ara::crypto::x509::X509Provider::FindCertBySn (ReadOnlyMemRegion sn,

ara::crypto::x509::X509Provider::ParseCertSignRequest (ReadOnlyMem

cannot be found

if the specified certificate could not be found

issuerDn authority's Distinguished Names (DN)

*Return value:* ara::core::Result< Certificate::Uptrc > the specified certificate or an error, if the certificate

UnknownIdentifier

authorityKeyId optional authority key identifier (AKID)

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

<span id="page-280-1"></span>**[SWS\_CRYPT\_40634]**{DRAFT} d

<span id="page-280-0"></span>**[SWS\_CRYPT\_40633]**{DRAFT} d

noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Description:* Find a certificate by its SKID & AKID.

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Errors:* CryptoErrorDomain::kUnknown Identifier

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Description:* Find a certificate by its serial number and issue DN.

*Syntax:* virtual ara::core::Vector[<Certificate::Uptrc>](#page-296-5)

*Parameters (in):* subjectKeyId subject key identifier (SKID)

*Symbol:* FindCertBySn(ReadOnlyMemRegion sn, const X509DN &issuerDn)

const [X509DN](#page-259-5) &issuerDn) noexcept=0; *Parameters (in):* sn serial number of the target certificate

*Symbol:* ParseCertSignRequest(ReadOnlyMemRegion csr, bool withMetaData=true)

Region csr, bool withMetaData=true) noexcept=0; *Parameters (in):* csr the buffer containing a certificate signing request 5

281 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result[<CertSignRequest::Uptrc>](#page-296-4)

*Syntax:* virtual ara::core::Result[<Certificate::Uptrc>](#page-296-5)

*Return value:* ara::core::Vector< Certificate::Uptrc > a vector of unique smart pointers to found

means the object has been previously serialized by using the Serializable interface; FALSE means the

Request::ExportASN1CertSignRequest() interface

unique smart pointer to the certificate signing

is returned in case the provided buffer does not

CSR was exported using the CertSign

contain the expected format

4

*Return value:* ara::core::Result< CertSign

*Errors:* CryptoErrorDomain::kUnsupported Format

*Symbol:* ImportCrl(ReadOnlyMemRegion crl) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3) *Syntax:* virtual ara::core::Result<bool>

Value

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3) *Syntax:* virtual ara::core::Result<void>

noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

its closing otherwise).

noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Description:* Parse a certificate signing request (CSR) provided by the user.

CryptoErrorDomain::kUnexpected

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

<span id="page-281-1"></span>**[SWS\_CRYPT\_40621]**{DRAFT} d

<span id="page-281-0"></span>**[SWS\_CRYPT\_40620]**{DRAFT} d

Request::Uptrc >

withMetaData specifies the format of the buffer content: TRUE

request

ara::crypto::x509::X509Provider::ImportCrl (ReadOnlyMemRegion crl)

<span id="page-281-3"></span>expired

CRL lists some certificates kept in the persistent or volatile storages then their status must be automatically updated to Status::kInvalid. If some of these certificates were already openned during this operation, then this status change becomes available immediately (via method call Certificate::GetStatus())! All certificates with the status kInvalid should be automatically removed from correspondent storages (immediately if a certificate not in use now or just after

ara::crypto::x509::X509Provider::Import (const [Certificate](#page-258-4) &cert, ara::core::Optional< ara::core::InstanceSpecifier > iSpecify)

*Parameters (in):* crl serialized CRL or Delta CRL (in form of a BLOB) *Return value:* ara::core::Result< bool > true if the CRL is valid and false if it is already

*Errors:* if the provided BLOB is not a CRL/DeltaCRL

*Description:* Import Certificate Revocation List (CRL) or Delta CRL from a memory BLOB. If the imported

*Symbol:* Import(const Certificate &cert, ara::core::Optional< ara::core::InstanceSpecifier > iSpecify)

<span id="page-281-2"></span>5

282 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CryptoErrorDomain::kRuntimeFault if the CRL validation has failed

that points to a CertificateSlot for persistent storage of the certificate, otherwise the certificate shall be

if provided certificate has partial collision with a

if the provided certificate already exists in the

if the InstanceSpecifier is incorrect (the certificate

stored in volatile (session) storage

matched CSR in the storage

which the application may only read

4

CryptoErrorDomain::kInvalidArgument if the provided certificate is invalid

*Description:* Import the certificate to volatile or persistent storage. Only imported certificate may be found by

*Return value:* ara::core::Result< Certificate::Uptr > an unique smart pointer to the instantiated certificate

*Symbol:* ParseCertChain(ara::core::Vector< Certificate::Uptr > &outcome, ReadOnlyMemRegion cert Chain, Serializable::FormatId formatId=Serializable::kFormatDefault)

<span id="page-282-2"></span>5

283 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

iSpecify optionally a valid InstanceSpecifier can be provided

storage

CryptoErrorDomain::kAccessViolation if the InstanceSpecifier points to a CertificateSlot,

a search and applied for automatic verifications! A certificate can be imported to only one of storage: volatile or persistent. Therefore if you import a certificate already kept in the persistent storage to the volatile one then nothing changes. But if you import a certificate already kept in the volatile storage to the persistent one then it is "moved" to the persistent realm. If an application successfully imports a certificate that correspond to a CSR existing in the storage

ara::crypto::x509::X509Provider::LoadCertificate (ara::core::Instance

cannot be found)

*Parameters (in):* cert a valid certificate that should be imported

*Return value:* ara::core::Result< void > –

Object

Duplication

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

CryptoErrorDomain::kIncompatible

then this CSR should be removed.

*Symbol:* LoadCertificate(ara::core::InstanceSpecifier &iSpecify)

*Syntax:* virtual ara::core::Result[<Certificate::Uptr>](#page-296-3)

Specifier &iSpecify) noexcept=0; *Parameters (in):* iSpecify the target certificate instance specifier

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Errors:* CryptoErrorDomain::kUnreserved Resource

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Description:* Load a certificate from the persistent certificate storage.

CryptoErrorDomain::kContent

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

<span id="page-282-0"></span>**[SWS\_CRYPT\_40616]**{DRAFT} d

<span id="page-282-1"></span>**[SWS\_CRYPT\_40641]**{DRAFT} d

*Errors:*

if the capacity of outcome vector is less than actual

<span id="page-283-1"></span>certificate is presented by a separate BLOB in the

if capacity of the outcome vector is less than number

if the formatId argument has unknown value

of elements in the certChain

if the formatId argument has unknown value

number of certificates in the chain

4 *Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Provider::Parse

*Parameters (out):* outcome an output vector for imported certificates

*Description:* Parse a serialized representation of the certificate chain and create their instances. Off-line

index) to the final end-entity certificate (last used index of the vector).

*Symbol:* ParseCertChain(ara::core::Vector< Certificate::Uptr > &outcome, const ara::core::Vector< Read

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Provider::Parse

*Parameters (out):* outcome output vector of imported certificates

ara::core::Vector< ReadOnlyMemRegion > &certChain,

5

284 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

FormatDefault) noexcept=0;

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUnknown

*Return value:* ara::core::Result< void > –

Capacity

Identifier

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

noexcept=0;

*Return value:* ara::core::Result< void > –

Capacity

Identifier

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUnknown

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Parameters (in):*

*Errors:*

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-283-0"></span>**[SWS\_CRYPT\_40617]**{DRAFT} d

CertChain (ara::core::Vector< [Certificate::Uptr](#page-296-3) > &outcome, ReadOnly MemRegion certChain, Serializable::FormatId formatId=Serializable::k

certChain DER/PEM-encoded certificate chain (in form of a single BLOB)

formatId input format identifier (kFormatDefault means auto-detect)

CryptoErrorDomain::kInvalidArgument if the certChain argument cannot be parsed

validation of the parsed certification chain may be done via call VerifyCertChainByCrl(). After validation the certificates may be saved to the session or persistent storage for following search and usage. If the certificates are not imported then they will be lost after destroy of the returned instances! Only imported certificates may be found by a search and applied for automatic verifications! Certificates in the outcome vector will be placed from the root CA certificate (zero

OnlyMemRegion > &certChain, Serializable::FormatId formatId=Serializable::kFormatDefault)

CertChain (ara::core::Vector< [Certificate::Uptr](#page-296-3) > &outcome, const

Serializable::FormatId formatId=Serializable::kFormatDefault)

certChain DER/PEM-encoded certificates chain (each

formatId input format identifier (kFormatDefault means auto-detect)

CryptoErrorDomain::kInvalidArgument if an element of certChain argument cannot be parsed

input vector)

4

index) to the final end-entity certificate (last used index of the vector).

*Symbol:* ParseCert(ReadOnlyMemRegion cert, Serializable::FormatId formatId=Serializable::kFormat

validation of the parsed certification chain may be done via call VerifyCertChainByCrl(). After validation the certificates may be imported to the session or persistent storage for following search and usage. Capacity of the outcome vector must be equal to the size of the certChain vector. If the certificates are not imported then they will be lost after destroy of the returned instances! Only imported certificates may be found by a search and applied for automatic verifications! Certificates in the outcome vector will be placed from the root CA certificate (zero

ara::crypto::x509::X509Provider::ParseCert (ReadOnlyMemRegion cert, Serializable::FormatId formatId=Serializable::kFormatDefault)

formatId input format identifier (kFormatDefault means auto-detect)

the parsed certificate may be done via call VerifyCertByCrl(). After validation the certificate may be imported to the session or persistent storage for following search and usage. If the parsed certificate is not imported then it will be lost after destroy of the returned instance! Only imported certificate may be found by a search and applied for automatic verifications!

instance

if the formatId argument has unknown value

*Description:* Parse a serialized representation of the certificate chain and create their instances. Off-line

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

Default) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

noexcept=0;

Identifier

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Syntax:* virtual ara::core::Result[<Certificate::Uptr>](#page-296-3)

CryptoErrorDomain::kUnknown

*Symbol:* ParseOcspResponse(ReadOnlyMemRegion response)

*Parameters (in):* response a serialized OCSP response

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Parameters (in):* cert DER/PEM-encoded certificate

*Return value:* ara::core::Result< Certificate::Uptr > unique smart pointer to created certificate

*Errors:* CryptoErrorDomain::kInvalidArgument if the cert argument cannot be parsed

*Description:* Parse a serialized representation of the certificate and create its instance. Off-line validation of

*Syntax:* virtual [OcspResponse::Uptrc](#page-298-3) ara::crypto::x509::X509Provider::ParseOcsp Response (ReadOnlyMemRegion response) const noexcept=0;

*Return value:* OcspResponse::Uptrc unique smart pointer to the created OCSP response

5

285 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-284-1"></span>**[SWS\_CRYPT\_40628]**{DRAFT} d

<span id="page-284-0"></span>**[SWS\_CRYPT\_40614]**{DRAFT} d

if the provided BLOB response doesn't keep an

OCSP response

removed

the storage, false if it was not found

the volatile (session) storage, otherwise to the

4

*Description:* Parse serialized OCSP response and create correspondent interface instance. This method may be used for implementation of the "OCSP stapling".

*Parameters (in):* cert a unique smart pointer to a certificate that should be

*Return value:* bool true if the certificate was found and removed from

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Provider::Send

*Parameters (in):* request a valid certificate request that should be send to CA

*Errors:* CryptoErrorDomain::kInvalidArgument if the provided certification request is invalid

*Description:* Send prepared certificate request to CA and save it to volatile or persistent storage.

286 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Request (const [CertSignRequest](#page-258-5) &request, bool toVolatile=true)

toVolatile if this flag true then the request should be saved to

CryptoErrorDomain::kNoConnection if connection to the CA cannot be established

persistent storage

*Description:* Remove specified certificate from the storage (volatile or persistent) and destroy it.

*Symbol:* SendRequest(const CertSignRequest &request, bool toVolatile=true)

*Syntax:* virtual bool ara::crypto::x509::X509Provider::Remove [\(](#page-296-5) [Certificate::Uptrc](#page-296-5) &&cert) noexcept=0;

*Errors:* CryptoErrorDomain::kUnexpected Value

*Symbol:* Remove(Certificate::Uptrc &&cert) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

noexcept=0;

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-285-1"></span>**[SWS\_CRYPT\_40638]**{DRAFT} d

<span id="page-285-0"></span>**[SWS\_CRYPT\_40622]**{DRAFT} d

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

<span id="page-286-3"></span>if provided certificate doesn't belong to a CA

<span id="page-286-1"></span>**[SWS\_CRYPT\_40625]**{DRAFT} d

*Symbol:* SetAsRootOfTrust(const Certificate &caCert) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Return value:* ara::core::Result< void > –

Object

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Symbol:* SetPendingStatus(const CertSignRequest &request)

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Symbol:* UpdateCrlOnline(const Certificate &caCert) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

CryptoErrorDomain::kIncompatible

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Provider::SetAs RootOfTrust (const [Certificate](#page-258-4) &caCert) noexcept=0;

CryptoErrorDomain::kInvalidArgument if the provided certificate is invalid

CryptoErrorDomain::kAccessViolation if the method called by an application without the

persistent storage may be marked as the "root of trust"! Only CA certificate can be a "root of trust"! Multiple certificates on an ECU may be marked as the "root of trust". Only an application

"Trust Master" permission

*Parameters (in):* caCert a valid CA certificate that should be trusted

*Description:* Set specified CA certificate as a "root of trust". Only a certificate saved to the volatile or

with permissions "Trust Master" has the right to call this method!

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Provider::Set

*Parameters (in):* request certificate signing request that should be marked as

*Errors:* CryptoErrorDomain::kAccessViolation if the method called by an application without the

*Description:* Set the "pending" status associated to the CSR that means that the CSR already sent to CA.

permissions "CA Connector" has the right to call this method!

5

287 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

PendingStatus (const [CertSignRequest](#page-258-5) &request) noexcept=0;

"pending"

This method do nothing if the CSR already marked as "pending". Only an application with

"CA Connector" permission

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

<span id="page-286-2"></span>**[SWS\_CRYPT\_40637]**{DRAFT} d

<span id="page-286-0"></span>**[SWS\_CRYPT\_40624]**{DRAFT} d

*Errors:*

4

*Return value:* ara::core::Result< bool > true if the CRL was updated succesfully and false if

*Description:* Get Certificate Revocation List (CRL) or Delta CRL via on-line connection. CRL Distribution Point (CRL DP) should be extracted from the provided CA certificate.

*Syntax:* virtual [Certificate::Status](#page-295-5) ara::crypto::x509::X509Provider::Verify

*Return value:* Certificate::Status verification status of the provided certificate

*Description:* Verify status of the provided certificate by locally stored CA certificates and CRLs only. This method updates the Certificate::Status associated with the certificate.

*Symbol:* VerifyCertChain(ara::core::Span< const Certificate::Uptr > chain, Certificate::Uptr my

*Parameters (in):* chain target certificate chain for verification

*Syntax:* virtual [Certificate::Status](#page-295-5) ara::crypto::x509::X509Provider::Verify

*Return value:* Certificate::Status verification status of the provided certificate chain

5

288 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

[Certificate::Uptr](#page-296-3) myRoot=nullptr) const noexcept=0;

<span id="page-287-2"></span>CertChain (ara::core::Span< const [Certificate::Uptr](#page-296-3) > chain,

myRoot root certificate to be used for verification - if this is

*Errors:* CryptoErrorDomain::kInvalidArgument if the provided certificate is invalid

ara::crypto::x509::X509Provider::UpdateCrlOnline (const [Certificate](#page-258-4)

CryptoErrorDomain::kNoConnection if the connection cannot be established

Cert [\(Certificate](#page-258-4) &cert, [Certificate::Uptr](#page-296-3) myRoot=nullptr) noexcept=0;

myRoot root certificate to be used for verification - if this is

<span id="page-287-3"></span>nullptr, use machine root certificates

nullptr, use machine root certificates

there is no fresh updates

*Syntax:* virtual ara::core::Result<bool>

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

Root=nullptr) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-287-1"></span>**[SWS\_CRYPT\_40619]**{DRAFT} d

<span id="page-287-0"></span>**[SWS\_CRYPT\_40618]**{DRAFT} d

&caCert) noexcept=0; *Parameters (in):* caCert valid CA certificate

*Symbol:* VerifyCert(Certificate &cert, Certificate::Uptr myRoot=nullptr)

*Parameters (in):* cert target certificate for verification

4

*Description:* Verify status of the provided certification chain by locally stored CA certificates and CRLs only.

*Symbol:* ParseCustomCertExtensions(const Certificate &cert, std::unique\_ptr< X509CustomExtensions

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Provider::Parse

*Errors:* CryptoErrorDomain::kRuntimeFault If parsing the extensions fails or calling one of the

*Symbol:* ParseCustomCertExtensions(const Certificate &cert, std::unique\_ptr< X509CustomExtensions

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Provider::Parse

[ExtensionsParser::Oid](#page-303-4) oid) const noexcept=0;

Parser > customExtensionsParser, X509CustomExtensionsParser::Oid oid)

cert Certificate object to be parsed

oid extension object identifier

5

289 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

CustomCertExtensions (const [Certificate](#page-258-4) &cert, std::unique\_ptr< [X509CustomExtensionsParser](#page-260-4) > customExtensionsParser, [X509Custom](#page-303-4)

customExtensionsParser Custom extensions parser that implements the callbacks

*Description:* Parse the custom X.509 extensions This method parses the extensions of the provided

CustomCertExtensions (const [Certificate](#page-258-4) &cert, std::unique\_ptr< [X509CustomExtensionsParser](#page-260-4) > customExtensionsParser) const noexcept=0;

customExtensionsParser Custom extensions parser that implements the callbacks

certificate and calls the corresponding callbacks of the provided customExtensionsParser for each parsed ASN.1 element. If any call to one of the callbacks returns an error, the parsing stops and returns kRuntimeFault. Parsing starts at the first extension of the certificate and

<span id="page-288-2"></span>callback returns an error.

associated with the certificates in the chain.

<span id="page-288-3"></span>Parser > customExtensionsParser)

*Parameters (in):* cert Certificate object to be parsed

parses all extensions of the certificate.

Verification status of the certificate chain is Certificate::Status::kValid only if all certificates in the chain have such status! Certificates in the chain (presented by container vector) must be placed from the root CA certificate (zero index) to the target end-entity certificate (last used index of the vector). Verification is executed in same order. If the chain verification is failed then status of the first failed certificate is returned. This method updates the Certificate::Status

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Return value:* ara::core::Result< void > –

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-288-1"></span>**[SWS\_CRYPT\_40915]**{DRAFT} d

<span id="page-288-0"></span>**[SWS\_CRYPT\_40914]**{DRAFT} d

4

*Description:* Parse the custom X.509 extensions This method parses the extension identified by the

CryptoErrorDomain::kUnexpected

extension identified by the oid is parsed.

*Syntax:* virtual ara::crypto::x509::X509Provider::~X509Provider ()

*Syntax:* [X509Provider&](#page-260-3) ara::crypto::x509::X509Provider::operator= (const

*Syntax:* [X509Provider&](#page-260-3) ara::crypto::x509::X509Provider::operator= [\(X509Provider](#page-260-3)

5

290 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* X509Provider & \*this, containing the contents of other

*Return value:* X509Provider & \*this, containing the contents of other

[X509Provider](#page-260-3) &other)=default; *Parameters (in):* other the other instance

CryptoErrorDomain::kRuntimeFault If parsing the extensions fails or calling one of the

provided oid of the provided certificate and calls the corresponding callbacks of the provided customExtensionsParser for each parsed ASN.1 element. If any call to one of the callbacks returns an error, the parsing stops and returns kRuntimeFault. Only the sequence of the

callback returns an error.

the provided Oid.

If the certificate doesn't contain an extension with

*Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* ~X509Provider()

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-289-0"></span>**[SWS\_CRYPT\_30226]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

<span id="page-289-1"></span>**[SWS\_CRYPT\_30227]**{DRAFT} d

*Kind:* function

<span id="page-289-2"></span>**[SWS\_CRYPT\_40604]**{DRAFT} d

Value

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Symbol:* operator=(const X509Provider &other) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Symbol:* operator=(X509Provider &&other) *Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Description:* Copy-assign another X509Provider to this instance.

&&other)=default; *Parameters (in):* other the other instance

noexcept=default;

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Errors:*

4

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

ExtensionsParser::OnBool (bool parsed\_bool) noexcept=0;

ExtensionsParser::OnBitString [\(BitString](#page-301-4) parsed\_bit\_string)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Symbol:* OnBitString(BitString parsed\_bit\_string)

noexcept=0;

*Return value:* ara::core::Result< void > –

*Description:* Called when a bit string is encountered.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-290-2"></span>**[SWS\_CRYPT\_40929]**{DRAFT} d

<span id="page-290-0"></span>**[SWS\_CRYPT\_40920]**{DRAFT} d

*Symbol:* OnBool(bool parsed\_bool)

<span id="page-290-1"></span>**[SWS\_CRYPT\_40922]**{DRAFT} d

*Description:* Move-assign another X509Provider to this instance.

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Parameters (in):* parsed\_bit\_string Parsed bit string value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Return value:* ara::core::Result< void > –

*Description:* Called when a boolean is encountered.

*Parameters (in):* parsed\_bool Parsed boolean value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Symbol:* OnGeneralizedTime(GeneralizedTime parsed\_generalized\_time)

generalized\_time) noexcept=0; *Parameters (in):* parsed\_generalized\_time Parsed generalized time value

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

5

291 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ExtensionsParser::OnGeneralizedTime [\(GeneralizedTime](#page-301-5) parsed\_

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Return value:* ara::core::Result< void > –

4 *Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Description:* Called when a generalized time is encountered.

*Symbol:* OnIa5String(Ia5String parsed\_ia5\_string)

noexcept=0;

*Return value:* ara::core::Result< void > –

*Description:* Called when an IA5 string is encountered.

*Symbol:* OnInteger(Integer parsed\_integer)

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Parameters (in):* parsed\_ia5\_string Parsed IA5 string value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Return value:* ara::core::Result< void > –

*Description:* Called when an integer is encountered.

*Parameters (in):* parsed\_integer Parsed integer value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Return value:* ara::core::Result< void > –

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom ExtensionsParser::OnNull () noexcept=0;

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing 5

292 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ExtensionsParser::OnIa5String [\(Ia5String](#page-302-4) parsed\_ia5\_string)

ExtensionsParser::OnInteger [\(Integer](#page-302-5) parsed\_integer) noexcept=0;

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* OnNull()

*Exception Safety:* noexcept

<span id="page-291-1"></span>**[SWS\_CRYPT\_40924]**{DRAFT} d

<span id="page-291-0"></span>**[SWS\_CRYPT\_40921]**{DRAFT} d

<span id="page-291-2"></span>**[SWS\_CRYPT\_40928]**{DRAFT} d

4

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom ExtensionsParser::OnParsingEnd () noexcept=0;

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

293 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ExtensionsParser::OnOid [\(Oid](#page-303-4) parsed\_oid) noexcept=0;

*Parameters (in):* parsed\_octet\_string Parsed octet string value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Return value:* ara::core::Result< void > –

*Description:* Called when an oid is encountered.

*Parameters (in):* parsed\_oid Parsed oid value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Return value:* ara::core::Result< void > –

*Description:* Called when the parsing is completed.

ExtensionsParser::OnOctetString [\(OctetString](#page-302-6) parsed\_octet\_string)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Description:* Called when a NULL is encountered.

*Symbol:* OnOctetString(OctetString parsed\_octet\_string) *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

noexcept=0;

*Return value:* ara::core::Result< void > –

*Description:* Called when an octet string is encountered.

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* OnParsingEnd()

*Exception Safety:* noexcept

<span id="page-292-2"></span>**[SWS\_CRYPT\_40931]**{DRAFT} d

<span id="page-292-1"></span>**[SWS\_CRYPT\_40925]**{DRAFT} d

*Symbol:* OnOid(Oid parsed\_oid)

<span id="page-292-0"></span>**[SWS\_CRYPT\_40923]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-293-0"></span>**[SWS\_CRYPT\_40916]**{DRAFT} d

*Symbol:* OnSequenceStart()

<span id="page-293-1"></span>**[SWS\_CRYPT\_40917]**{DRAFT} d

*Symbol:* OnSequenceEnd()

<span id="page-293-2"></span>**[SWS\_CRYPT\_40927]**{DRAFT} d

*Symbol:* OnPrintableString(PrintableString parsed\_printable\_string) *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

string) noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Return value:* ara::core::Result< void > –

*Description:* Called when a sequence starts.

*Return value:* ara::core::Result< void > –

*Description:* Called when a sequence ends.

*Return value:* ara::core::Result< void > –

*Description:* Called when a printable string is encountered.

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom ExtensionsParser::OnSequenceEnd () noexcept=0;

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

ExtensionsParser::OnSequenceStart () noexcept=0;

294 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Parameters (in):* parsed\_printable\_string Parsed printable string value

ExtensionsParser::OnPrintableString [\(PrintableString](#page-303-5) parsed\_printable\_

<span id="page-294-1"></span>**[SWS\_CRYPT\_40919]**{DRAFT} d

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Return value:* ara::core::Result< void > –

*Symbol:* OnUtcTime(UtcTime parsed\_utc\_time)

*Return value:* ara::core::Result< void > –

*Description:* Called when a UTC time is encountered.

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Parameters (in):* parsed\_utc\_time Parsed UTC time value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Return value:* ara::core::Result< void > –

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom ExtensionsParser::OnSetEnd () noexcept=0;

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom ExtensionsParser::OnSetStart () noexcept=0;

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

295 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ExtensionsParser::OnUtcTime [\(UtcTime](#page-303-6) parsed\_utc\_time) noexcept=0;

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Kind:* function *Symbol:* OnSetEnd()

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function *Symbol:* OnSetStart()

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Description:* Called when a set starts.

<span id="page-294-2"></span>**[SWS\_CRYPT\_40930]**{DRAFT} d

*Description:* Called when a set ends.

<span id="page-294-0"></span>**[SWS\_CRYPT\_40918]**{DRAFT} d

<span id="page-295-3"></span>**[SWS\_CRYPT\_40926]**{DRAFT} d

*Symbol:* OnUtf8String(Utf8String parsed\_utf8\_string)

noexcept=0;

*Return value:* ara::core::Result< void > –

*Description:* Called when an UTF8 string is encountered.

*Symbol:* ~X509CustomExtensionsParser()

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Description:* X.509 v3 Key Constraints type definition.

<span id="page-295-4"></span>t;

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4)

*Syntax:* enum class Status : std::uint32\_t {...};

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Syntax:* virtual ara::core::Result<void> ara::crypto::x509::X509Custom

*Errors:* CryptoErrorDomain::kRuntimeFault Indicates an error to the parser to stop parsing

*Syntax:* virtual ara::crypto::x509::X509CustomExtensionsParser::~X509Custom ExtensionsParser () noexcept=default;

*Syntax:* using ara::crypto::x509::BasicCertInfo::KeyConstraints = std::uint32\_

<span id="page-295-5"></span>5

296 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* parsed\_utf8\_string Parsed UTF8 string value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

ExtensionsParser::OnUtf8String [\(Utf8String](#page-303-7) parsed\_utf8\_string)

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

*Kind:* type alias *Symbol:* KeyConstraints

*Derived from:* std::uint32\_t

<span id="page-295-2"></span>**[SWS\_CRYPT\_40203]**{DRAFT} d

*Kind:* enumeration *Symbol:* Status

*Underlying type:* std::uint32\_t

<span id="page-295-1"></span>**[SWS\_CRYPT\_40101]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-295-0"></span>**[SWS\_CRYPT\_40981]**{DRAFT} d

4 kValid= 0 The certificate is valid. kInvalid= 1 The certificate is invalid.

*Syntax:* using ara::crypto::x509::Certificate::Uptrc = std::unique\_ptr<const

*Syntax:* using ara::crypto::x509::Certificate::Uptr = std::unique\_

*Syntax:* using ara::crypto::x509::CertSignRequest::Uptrc = std::unique\_

297 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-296-4"></span>ptr<const CertSignRequest>;

*Header file:* #include "ara/crypto/x509/certificate.h"

*Description:* Certificate verification status.

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4) *Derived from:* std::unique\_ptr<const Certificate>

*Header file:* #include "ara/crypto/x509/certificate.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::x509::Certificate](#page-258-4) *Derived from:* std::unique\_ptr<Certificate>

*Header file:* #include "ara/crypto/x509/certificate.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::x509::CertSignRequest](#page-258-5) *Derived from:* std::unique\_ptr<const CertSignRequest>

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Description:* Unique smart pointer of the constant interface.

<span id="page-296-3"></span>ptr<Certificate>;

<span id="page-296-5"></span>Certificate>;

<span id="page-296-1"></span>**[SWS\_CRYPT\_40202]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-296-2"></span>**[SWS\_CRYPT\_40301]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

<span id="page-296-0"></span>**[SWS\_CRYPT\_40201]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

*Values:*

kUnknown= 2 Status of the certificate is unknown yet.

kNoTrust= 3 The certificate has correct signature, but the ECU

kExpired= 4 The certificate has correct signature, but it is already

kFuture= 5 The certificate has correct signature, but its validity

has no a root of trust for this certificate.

expired (its validity period has ended)

period is not started yet.

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-297-2"></span>**[SWS\_CRYPT\_40701]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-297-3"></span>**[SWS\_CRYPT\_40702]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

*Values:*

<span id="page-297-0"></span>**[SWS\_CRYPT\_40002]**{DRAFT} d

*Scope:* namespace ara::crypto::x509

*Header file:* #include "ara/crypto/x509/ocsp\_response.h"

*Scope:* [class ara::crypto::x509::OcspRequest](#page-258-7) *Derived from:* std::unique\_ptr<const OcspRequest>

*Scope:* [class ara::crypto::x509::OcspRequest](#page-258-7)

OcspRequest>; *Header file:* #include "ara/crypto/x509/ocsp\_request.h" *Description:* Shared smart pointer of the interface.

*Kind:* enumeration *Symbol:* OcspCertStatus

*Underlying type:* std::uint32\_t

<span id="page-297-1"></span>**[SWS\_CRYPT\_40302]**{DRAFT} d

*Scope:* [class ara::crypto::x509::CertSignRequest](#page-258-5) *Derived from:* std::unique\_ptr<CertSignRequest>

*Description:* Unique smart pointer of the interface.

SignRequest>; *Header file:* #include "ara/crypto/x509/cert\_sign\_request.h"

*Syntax:* enum class OcspCertStatus : std::uint32\_t {...};

*Description:* On-line Certificate Status Protocol (OCSP) Certificate Status.

*Syntax:* using ara::crypto::x509::CertSignRequest::Uptr = std::unique\_ptr<Cert

kGood= 0 The certificate is not revoked.

*Syntax:* using ara::crypto::x509::OcspRequest::Uptrc = std::unique\_ptr<const

5

298 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

kRevoked= 1 The certificate has been revoked (either

<span id="page-297-4"></span>kUnknown= 2 The responder doesn't know about the certificate

being requested.

permanantly or temporarily (on hold))

*Kind:* type alias *Symbol:* Uptr

4

kSuccessful= 0 Response has valid confirmations. kMalformedRequest= 1 Illegal confirmation request. kInternalError= 2 Internal error in issuer. kTryLater= 3 Try again later. kSigRequired= 5 Must sign the request.

<span id="page-298-3"></span>kUnauthorized= 6 Request unauthorized.

*Syntax:* using ara::crypto::x509::OcspResponse::Uptrc = std::unique\_ptr<const

*Syntax:* using ara::crypto::x509::OcspResponse::Uptr = std::unique\_ptr<Ocsp

5

299 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* using ara::crypto::x509::OcspRequest::Uptr = std::unique\_ptr<Ocsp

*Syntax:* enum class OcspResponseStatus : std::uint32\_t {...};

*Derived from:* std::unique\_ptr<OcspRequest>

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-298-1"></span>**[SWS\_CRYPT\_40801]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-298-2"></span>**[SWS\_CRYPT\_40802]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

*Values:*

<span id="page-298-0"></span>**[SWS\_CRYPT\_40001]**{DRAFT} d

*Symbol:* OcspResponseStatus *Scope:* namespace ara::crypto::x509

*Kind:* enumeration

*Underlying type:* std::uint32\_t

Request>; *Header file:* #include "ara/crypto/x509/ocsp\_request.h" *Description:* Shared smart pointer of the interface.

*Header file:* #include "ara/crypto/x509/ocsp\_response.h"

*Scope:* [class ara::crypto::x509::OcspResponse](#page-258-6) *Derived from:* std::unique\_ptr<const OcspResponse>

*Scope:* [class ara::crypto::x509::OcspResponse](#page-258-6) *Derived from:* std::unique\_ptr<OcspResponse>

Response>;

OcspResponse>; *Header file:* #include "ara/crypto/x509/ocsp\_response.h" *Description:* Shared smart pointer of the interface.

*Description:* On-line Certificate Status Protocol (OCSP) Response Status.

4

<span id="page-299-2"></span>kCommonName= 0 Common Name. kCountry= 1 Country. kState= 2 State. kLocality= 3 Locality. kOrganization= 4 Organization. kOrgUnit= 5 Organization Unit.

kGenerationQualifier= 13 Generation Qualifier. kDomainComponent= 14 Domain Component.

kDnQualifier= 15 Distinguished Name Qualifier.

kHostName= 19 Host Name (UNSTRUCTUREDNAME) kIpAddress= 20 IP Address (UNSTRUCTUREDADDRESS)

kStreet= 6 Street. kPostalCode= 7 Postal Code. kTitle= 8 Title. kSurname= 9 Surname. kGivenName= 10 Given Name. kInitials= 11 Initials. kPseudonym= 12 Pseudonym.

kEmail= 16 E-mail. kUri= 17 URI. kDns= 18 DNS.

kSerialNumbers= 21 Serial Numbers.

<span id="page-299-3"></span>5

300 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

kUserId= 22 User ID.

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Description:* Enumeration of DN attributes' identifiers.

*Scope:* [class ara::crypto::x509::X509DN](#page-259-5) *Derived from:* std::unique\_ptr<const X509DN>

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-299-0"></span>**[SWS\_CRYPT\_40402]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

*Header file:* #include "ara/crypto/x509/ocsp\_response.h" *Description:* Shared smart pointer of the interface.

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Values:*

<span id="page-299-1"></span>**[SWS\_CRYPT\_40403]**{DRAFT} d

*Scope:* [class ara::crypto::x509::X509DN](#page-259-5)

*Syntax:* enum class AttributeId : std::uint32\_t {...};

*Kind:* enumeration *Symbol:* AttributeId

*Underlying type:* std::uint32\_t

4

*Syntax:* using ara::crypto::x509::X509DN::Uptrc = std::unique\_ptr<const

*Syntax:* using ara::crypto::x509::X509DN::Uptr = std::unique\_ptr<X509DN>;

*Syntax:* using ara::crypto::x509::X509Extensions::Uptr = std::unique\_

*Syntax:* using ara::crypto::x509::X509PublicKeyInfo::Uptrc = std::unique\_

301 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ptr<const X509PublicKeyInfo>;

X509DN>; *Header file:* #include "ara/crypto/x509/x509\_dn.h"

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02307\)](#page-37-2)*

<span id="page-300-2"></span>**[SWS\_CRYPT\_24401]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptrc

<span id="page-300-1"></span>**[SWS\_CRYPT\_40501]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-300-0"></span>**[SWS\_CRYPT\_40401]**{DRAFT} d

*Scope:* [class ara::crypto::x509::X509DN](#page-259-5) *Derived from:* std::unique\_ptr<X509DN>

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::x509::X509Extensions](#page-259-6) *Derived from:* std::unique\_ptr<X509Extensions>

*Header file:* #include "ara/crypto/x509/x509\_extensions.h"

*Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-259-4) *Derived from:* std::unique\_ptr<const X509PublicKeyInfo>

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h"

*Description:* Shared smart pointer of the interface.

<span id="page-300-4"></span>ptr<X509Extensions>;

<span id="page-300-3"></span>*Kind:* type alias *Symbol:* Uptr

*Description:* Unique smart pointer of the constant interface.

<span id="page-301-0"></span>**[SWS\_CRYPT\_40601]**{DRAFT} d

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3) *Derived from:* std::unique\_ptr<X509Provider>

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Description:* Shared smart pointer of the interface.

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

*Description:* Type of an internal index inside the certificate storage.

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

ara::core::StringView; *Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Derived from:* std::pair<ara::crypto::ReadOnlyMemRegion, NumberOfUnusedBits>

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::BitString =

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::GeneralizedTime =

302 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-301-5"></span><span id="page-301-4"></span>std::pair<ara::crypto::ReadOnlyMemRegion, NumberOfUnusedBits>;

<span id="page-301-6"></span>ptr<X509Provider>;

*Syntax:* using ara::crypto::x509::X509Provider::Uptr = std::unique\_

*Syntax:* using ara::crypto::x509::X509Provider::StorageIndex = std::size\_t;

*Kind:* type alias *Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-301-1"></span>**[SWS\_CRYPT\_40602]**{DRAFT} d

*Kind:* type alias *Symbol:* StorageIndex

*Derived from:* std::size\_t

<span id="page-301-2"></span>**[SWS\_CRYPT\_40935]**{DRAFT} d

*Kind:* type alias *Symbol:* BitString

*Description:* Type alias.

*Kind:* type alias *Symbol:* GeneralizedTime

*Description:* Type alias.

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-301-3"></span>**[SWS\_CRYPT\_40941]**{DRAFT} d

*Derived from:* ara::core::StringView

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-302-3"></span>**[SWS\_CRYPT\_40940]**{DRAFT} d

*Derived from:* ara::core::StringView

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

Bits = std::uint8\_t; *Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Derived from:* ara::crypto::ReadOnlyMemRegion

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Derived from:* ara::crypto::ReadOnlyMemRegion

ara::core::StringView; *Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::Ia5String =

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::Integer =

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::NumberOfUnused

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::OctetString =

303 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-302-6"></span>ara::crypto::ReadOnlyMemRegion;

<span id="page-302-5"></span>ara::crypto::ReadOnlyMemRegion;

<span id="page-302-4"></span>*Kind:* type alias *Symbol:* Ia5String

*Description:* Type alias.

*Kind:* type alias *Symbol:* Integer

*Description:* Type alias.

*Kind:* type alias

*Derived from:* std::uint8\_t

*Description:* Type alias.

*Kind:* type alias *Symbol:* OctetString

*Description:* Type alias.

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-302-2"></span>**[SWS\_CRYPT\_40936]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-302-1"></span>**[SWS\_CRYPT\_40934]**{DRAFT} d

*Symbol:* NumberOfUnusedBits

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-302-0"></span>**[SWS\_CRYPT\_40933]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-303-0"></span>**[SWS\_CRYPT\_40937]**{DRAFT} d

*Derived from:* ara::core::StringView

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-260-4)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Derived from:* ara::crypto::ReadOnlyMemRegion

ara::core::StringView; *Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

ara::core::StringView; *Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

ara::core::StringView; *Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::Oid =

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::PrintableString =

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::UtcTime =

*Syntax:* using ara::crypto::x509::X509CustomExtensionsParser::Utf8String =

304 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-303-7"></span>ara::crypto::ReadOnlyMemRegion;

<span id="page-303-4"></span>*Kind:* type alias *Symbol:* Oid

*Description:* Type alias.

<span id="page-303-5"></span>*Kind:* type alias *Symbol:* PrintableString

*Description:* Type alias.

<span id="page-303-6"></span>*Kind:* type alias *Symbol:* UtcTime

*Description:* Type alias.

*Kind:* type alias *Symbol:* Utf8String

*Description:* Type alias.

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-303-1"></span>**[SWS\_CRYPT\_40938]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-303-3"></span>**[SWS\_CRYPT\_40942]**{DRAFT} d

*Derived from:* ara::core::StringView

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-303-2"></span>**[SWS\_CRYPT\_40939]**{DRAFT} d

*Derived from:* ara::core::StringView

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

<span id="page-304-2"></span>**[SWS\_CRYPT\_40157]**{DRAFT} d

*Type:* const KeyConstraints

<span id="page-304-1"></span>**[SWS\_CRYPT\_40154]**{DRAFT} d

*Symbol:* kConstrDataEncipherment

*Type:* const KeyConstraints

<span id="page-304-3"></span>**[SWS\_CRYPT\_40159]**{DRAFT} d

*Symbol:* kConstrDecipherOnly

*Type:* const KeyConstraints

<span id="page-304-0"></span>**[SWS\_CRYPT\_40151]**{DRAFT} d

*Symbol:* kConstrDigitalSignature

*Type:* const KeyConstraints

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Description:* The key can be used for digital signature production.

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Description:* The key can be used for data encipherment.

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

CrlSign = 0x0200;

*Description:* The key can be used for Certificates Revokation Lists (CRL) signing.

DataEncipherment = 0x1000;

DecipherOnly = 0x0080;

DigitalSignature = 0x8000;

*Description:* The enciphermet key can be used for deciphering only.

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

305 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* variable *Symbol:* kConstrCrlSign

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* variable

*Kind:* variable

*Kind:* variable

<span id="page-305-3"></span>**[SWS\_CRYPT\_40158]**{DRAFT} d

*Symbol:* kConstrEncipherOnly

*Type:* const KeyConstraints

<span id="page-305-1"></span>**[SWS\_CRYPT\_40155]**{DRAFT} d

*Symbol:* kConstrKeyAgreement

*Type:* const KeyConstraints

<span id="page-305-2"></span>**[SWS\_CRYPT\_40156]**{DRAFT} d

*Symbol:* kConstrKeyCertSign

*Type:* const KeyConstraints

<span id="page-305-0"></span>**[SWS\_CRYPT\_40153]**{DRAFT} d

*Symbol:* kConstrKeyEncipherment

*Type:* const KeyConstraints

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Description:* The key can be used for key encipherment.

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Description:* The key can be used for certificates signing.

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

EncipherOnly = 0x0100;

KeyAgreement = 0x0800;

*Description:* The key can be used for a key agreement protocol execution.

KeyCertSign = 0x0400;

KeyEncipherment = 0x2000;

*Description:* The enciphermet key can be used for enciphering only.

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

306 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* variable

*Kind:* variable

*Kind:* variable

<span id="page-306-3"></span>**[SWS\_CRYPT\_40152]**{DRAFT} d

*Symbol:* kConstrNonRepudiation

*Type:* const KeyConstraints

<span id="page-306-2"></span>**[SWS\_CRYPT\_40150]**{DRAFT} d

*Type:* const KeyConstraints

*Description:* No key constraints.

<span id="page-306-4"></span>**[SWS\_CRYPT\_40603]**{DRAFT} d

*Type:* const StorageIndex

<span id="page-306-0"></span>**8.4 API Common Data Types**

<span id="page-306-1"></span>**[SWS\_CRYPT\_10015]**{DRAFT} d

*Symbol:* AllowedUsageFlags *Scope:* namespace ara::crypto

*Kind:* type alias

*Derived from:* std::uint32\_t

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Scope:* [class ara::crypto::x509::BasicCertInfo](#page-257-4)

*Scope:* [class ara::crypto::x509::X509Provider](#page-260-3)

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

None = 0; *Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

NonRepudiation = 0x4000;

*Description:* The key can be used in cases requiring the "non-repudiation" guarantee.

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

*Syntax:* static const KeyConstraints ara::crypto::x509::BasicCertInfo::kConstr

*Syntax:* static const StorageIndex ara::crypto::x509::X509Provider::kInvalid Index = static\_cast<std::size\_t>(-1LL);

<span id="page-306-5"></span>5

307 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Reserved "invalid index" value for navigation inside the certificate storage.

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-33-1)*

*Kind:* variable *Symbol:* kInvalidIndex

*Kind:* variable *Symbol:* kConstrNone

4

*Description:* A container type and constant bit-flags of allowed usages of a key or a secret seed object. Only

*Syntax:* using ara::crypto::ByteVector = ara::core::Vector<std::uint8\_t,

c*[\(RS\\_CRYPTO\\_02201,](#page-27-0) [RS\\_CRYPTO\\_02202,](#page-28-0) [RS\\_CRYPTO\\_02203,](#page-29-0) [RS\\_CRYPTO\\_-](#page-29-1) [02204,](#page-29-1) [RS\\_CRYPTO\\_02205,](#page-30-0) [RS\\_CRYPTO\\_02206,](#page-31-0) [RS\\_CRYPTO\\_02207,](#page-31-1) [RS\\_-](#page-31-2)*

*Template param:* Alloc custom allocator of bytes sequences

directly specified usages of a key are allowed, all other are prohibited! Similar set of flags are defined for the usage restrictions of original key/seed and for a symmetric key or seed that potentially can be derived from the original one. A symmetric key or secret seed can be derived from the original one, only if it supports kAllowKeyAgreement or kAllowKeyDiversify or kAllow

*Syntax:* using ara::crypto::AllowedUsageFlags = std::uint32\_t;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

KeyDerivation!

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

<span id="page-307-2"></span>**[SWS\_CRYPT\_10042]**{DRAFT} d

*Scope:* namespace ara::crypto

*[CRYPTO\\_02208,](#page-31-2) [RS\\_CRYPTO\\_02209\)](#page-32-0)*

<span id="page-307-1"></span>**[SWS\_CRYPT\_10014]**{DRAFT} d

*Scope:* namespace ara::crypto

<span id="page-307-3"></span>*Kind:* type alias *Symbol:* CryptoAlgId

*Derived from:* std::uint64\_t

<span id="page-307-0"></span>**[SWS\_CRYPT\_10016]**{DRAFT} d

*Kind:* enumeration *Symbol:* CryptoObjectType *Scope:* namespace ara::crypto

*Underlying type:* std::uint32\_t

*Values:*

*Derived from:* ara::core::Vector<std::uint8\_t, Alloc>

<span id="page-307-6"></span>Alloc>;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Description:* Alias of a bytes' vector template with customizable allocator.

*Syntax:* using ara::crypto::CryptoAlgId = std::uint64\_t;

*Syntax:* enum class CryptoObjectType : std::uint32\_t {...};

<span id="page-307-5"></span><span id="page-307-4"></span>kUndefined= 0 Object type is currently not defined (empty

kSymmetricKey= 1 cryp::SymmetricKey object 5

308 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

container)

*Header file:* #include "ara/crypto/common/base\_id\_types.h" *Description:* Container type of the Crypto Algorithm Identifier.

c*[\(RS\\_CRYPTO\\_02102,](#page-22-0) [RS\\_CRYPTO\\_02107\)](#page-23-0)*

*Kind:* type alias *Symbol:* ByteVector

4 kPrivateKey= 2 cryp::PrivateKey object kPublicKey= 3 cryp::PublicKey object

*Description:* Enumeration of all types of crypto objects, i.e. types of content that can be stored to a key slot.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* struct ara::crypto::CryptoObjectUid {...}; *Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Description:* Definition of Crypto Object Unique Identifier (COUID) type.

*Syntax:* enum class ProviderType : std::uint32\_t {...};

*Header file:* #include "ara/crypto/common/base\_id\_types.h" *Description:* Enumeration of all known Provider types.

c*[\(RS\\_CRYPTO\\_02401,](#page-39-0) [RS\\_CRYPTO\\_02109\)](#page-24-2)*

*Derived from:* ara::core::Span<const std::uint8\_t>

std::uint8\_t>; *Header file:* #include "ara/crypto/common/mem\_region.h"

*Description:* Read-Only Memory Region (intended for [in] arguments)

<span id="page-308-0"></span>**[SWS\_CRYPT\_10033]**{DRAFT} d

*Symbol:* ReadOnlyMemRegion *Scope:* namespace ara::crypto

*Kind:* type alias

c*[\(RS\\_CRYPTO\\_02005,](#page-20-0) [RS\\_CRYPTO\\_02006\)](#page-21-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* struct

<span id="page-308-1"></span>**[SWS\_CRYPT\_10100]**{DRAFT} d

*Symbol:* CryptoObjectUid *Scope:* namespace ara::crypto

<span id="page-308-2"></span>**[SWS\_CRYPT\_10017]**{DRAFT} d

*Scope:* namespace ara::crypto

*Kind:* enumeration *Symbol:* ProviderType

*Underlying type:* std::uint32\_t

*Values:*

kSignature= 4 cryp::Signature object (asymmetric digital signature

kUndefinedProvider= 0 Undefined/Unknown Provider type (or applicable for

kCryptoProvider= 1 Cryptography Provider. kKeyStorageProvider= 2 Key Storage Provider.

<span id="page-308-3"></span>kX509Provider= 3 X.509 Provider.

*Syntax:* using ara::crypto::ReadOnlyMemRegion = ara::core::Span<const

309 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

the whole Crypto Stack)

<span id="page-308-4"></span>kSecretSeed= 5 cryp::SecretSeed object. Note: the seed cannot

or symmetric MAC/HMAC or hash digest)

have an associated crypto algorithm!

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Values:*

<span id="page-309-1"></span>**[SWS\_CRYPT\_10099]**{DRAFT} d

*Scope:* namespace ara::crypto

*Underlying type:* ara::core::ErrorDomain::CodeType

<span id="page-309-13"></span>+ 2

<span id="page-309-10"></span>4

<span id="page-309-2"></span>+ 1

<span id="page-309-5"></span>3

6

7

<span id="page-309-8"></span>8

<span id="page-309-12"></span>Fault + 3

<span id="page-309-4"></span>ErrorSubClass

<span id="page-309-11"></span>Argument + 2

<span id="page-309-6"></span>Argument + 4

Argument + 5

*Kind:* enumeration *Symbol:* CryptoErrc

<span id="page-309-0"></span>**[SWS\_CRYPT\_10031]**{DRAFT} d

<span id="page-309-7"></span>*Symbol:* ReadWriteMemRegion *Scope:* namespace ara::crypto *Derived from:* ara::core::Span<std::uint8\_t>

*Header file:* #include "ara/crypto/common/mem\_region.h"

*Description:* Read-Write Memory Region (intended for [in/out] arguments)

*Syntax:* using ara::crypto::ReadWriteMemRegion = ara::core::Span<std::uint8\_t>;

*Syntax:* enum class CryptoErrc : ara::core::ErrorDomain::CodeType {...};

kInsufficientResource= kResourceFault

kModifiedResource= kResourceFault +

kInvalidArgument= kLogicFault + 1 \* k

kUnknownIdentifier= kInvalidArgument

kInvalidInputSize= kInvalidArgument +

kBelowBoundary= kInvalidArgument +

kAboveBoundary= kInvalidArgument +

kAuthTagNotValid= kInvalidArgument +

5

310 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

kIncompatibleArguments= kInvalid

kInOutBuffersIntersect= kInvalid

kInsufficientCapacity= kInvalid

kUnreservedResource= kResource

kErrorClass= 0x1000000 Reserved (a multiplier of error class IDs) kErrorSubClass= 0x10000 Reserved (a multiplier of error sub-class IDs) kErrorSubSubClass= 0x100 Reserved (a multiplier of error sub-sub-class IDs) kResourceFault= 1 \* kErrorClass ResourceException: Generic resource fault! kBusyResource= kResourceFault + 1 ResourceException: Specified resource is busy!

<span id="page-309-9"></span><span id="page-309-3"></span>ResourceException: Insufficient capacity of

ResourceException: Specified resource was not

ResourceException: Specified resource has been

InvalidArgumentException: An invalid argument

InvalidArgumentException: Unknown identifier is

InvalidArgumentException: Insufficient capacity of

InvalidArgumentException: Invalid size of an input

InvalidArgumentException: Input and output buffers

InvalidArgumentException: Provided value is below

InvalidArgumentException: Provided value is above

AuthTagNotValidException: Provided authentication-tag cannot be verified!

InvalidArgumentException: Provided values of

specified resource!

value is provided!

the output buffer!

arguments are incompatible!

reserved!

modified!

provided!

buffer!

are intersect!

the lower boundary!

the upper boundary!

kLogicFault= 2 \* kErrorClass LogicException: Generic logic fault!

*Kind:* type alias

UnsupportedException: Unsupported request (due

InvalidUsageOrderException: Invalid usage order of

InvalidUsageOrderException: Data processing was

InvalidUsageOrderException: Data processing was

RuntimeException: Unsupported serialization

RuntimeException: The operation violates content

RuntimeException: Incorrect reference between

RuntimeException: Provided content already exists

UnexpectedValueException: Unexpected value of

UnexpectedValueException: The provided object is incompatible with requested operation or its

UnexpectedValueException: Incomplete state of an

UnexpectedValueException: Specified container is

kMissingArgumentException: Expected argument,

BadObjectTypeException: Provided object has

UsageViolationException: Violation of allowed

AccessViolationException: Access rights violation!

InvalidUsageOrderException: Context of the

to limitations of the implementation)!

interface was not initialized!

<span id="page-310-4"></span>format for this object type!

risk of a brute force attack!

in the target storage!

configuration!

but none provided!

<span id="page-310-13"></span>unexpected type!

usage for the object!

argument!

empty!

an argument is provided!

restrictions of the target container!

the interface!

not started yet!

not finished yet!

kBruteForceRisk= kRuntimeFault + 2 RuntimeException: Operation is prohibitted due to a

objects!

kRuntimeFault= 3 \* kErrorClass RuntimeException: Generic runtime fault!

<span id="page-310-5"></span>4

kUnsupported= kInvalidArgument + 1 \*

kInvalidUsageOrder= kLogicFault + 2 \*

kUninitializedContext= kInvalidUsage

<span id="page-310-8"></span>kProcessingNotStarted= kInvalidUsage

kProcessingNotFinished= kInvalid

kUnsupportedFormat= kRuntimeFault

kContentRestrictions= kRuntimeFault +

kBadObjectReference= kRuntimeFault

kContentDuplication= kRuntimeFault +

kUnexpectedValue= kRuntimeFault + 1

kIncompatibleObject= kUnexpected

kIncompleteArgState= kUnexpected

kEmptyContainer= kUnexpectedValue

kMissingArgument= kUnexpectedValue

kBadObjectType= kUnexpectedValue +

kUsageViolation= kRuntimeFault + 2 \*

kAccessViolation= kRuntimeFault + 3 \*

*Description:* Enumeration of all Crypto Error Code values that may be reported by ara::crypto.

*Description:* 128 bit secure counter made up of most significant and least significant quad-word of the

311 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

1 \* kErrorSubSubClass

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Syntax:* struct ara::crypto::SecureCounter {...};

*Header file:* #include "ara/crypto/common/entry\_point.h"

<span id="page-310-14"></span>hardware counter.

<span id="page-310-2"></span>kErrorSubClass

kErrorSubClass

kErrorSubSubClass

kErrorSubClass

<span id="page-310-7"></span>UsageOrder + 3

<span id="page-310-1"></span>Order + 1

Order + 2

+ 1

3

<span id="page-310-9"></span>+ 4

6

<span id="page-310-12"></span>\* kErrorSubClass

<span id="page-310-3"></span>Value + 1

<span id="page-310-11"></span>Value + 2

<span id="page-310-10"></span>+ 3

<span id="page-310-6"></span>+ 4

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

*Kind:* struct

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

<span id="page-310-0"></span>**[SWS\_CRYPT\_30001]**{DRAFT} d

*Symbol:* SecureCounter *Scope:* namespace ara::crypto

<span id="page-311-1"></span>**[SWS\_CRYPT\_10701]**{DRAFT} d

*Scope:* [class ara::crypto::Serializable](#page-314-4)

*Header file:* #include "ara/crypto/common/serializable.h" *Description:* A container type for the encoding format identifiers.

*Header file:* #include "ara/crypto/common/base\_id\_types.h" *Description:* Enumeration of cryptographic transformations.

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-314-6) *Derived from:* std::unique\_ptr<VolatileTrustedContainer>

*Description:* Unique smart pointer of the interface.

c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Syntax:* using ara::crypto::Serializable::FormatId = std::uint32\_t;

*Syntax:* enum class CryptoTransform : std::uint32\_t {...};

<span id="page-311-5"></span><span id="page-311-4"></span><span id="page-311-3"></span>kEncrypt= 1 encryption kDecrypt= 2 decryption kMacVerify= 3 MAC verification. kMacGenerate= 4 MAC generation. kWrap= 5 key wrapping kUnwrap= 6 key unwrapping kSigVerify= 7 signature verification

kSigGenerate= 8 signature generation

*Syntax:* using ara::crypto::VolatileTrustedContainer::Uptr = std::unique\_

312 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

ptr<VolatileTrustedContainer>;

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

<span id="page-311-6"></span>*Kind:* type alias *Symbol:* FormatId

*Derived from:* std::uint32\_t

<span id="page-311-0"></span>**[SWS\_CRYPT\_10019]**{DRAFT} d

*Kind:* enumeration *Symbol:* CryptoTransform *Scope:* namespace ara::crypto

*Underlying type:* std::uint32\_t

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-311-2"></span>**[SWS\_CRYPT\_10852]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

*Values:*

<span id="page-312-0"></span>**[SWS\_CRYPT\_10400]**{DRAFT} d

*Scope:* namespace ara::crypto

*Syntax:* struct ara::crypto::Uuid {...}; *Header file:* #include "ara/crypto/common/uuid.h"

bit!

*Scope:* [class ara::crypto::IOInterface](#page-313-4) *Derived from:* std::unique\_ptr<IOInterface>

*Header file:* #include "ara/crypto/common/io\_interface.h" *Description:* Unique smart pointer of the interface.

IOInterface>; *Header file:* #include "ara/crypto/common/io\_interface.h" *Description:* Unique smart pointer of the constant interface.

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-314-7)

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Description:* Definition of Universally Unique Identifier (UUID) type. Independently from internal definition

*Syntax:* using ara::crypto::IOInterface::Uptr = std::unique\_ptr<IOInterface>;

*Syntax:* using ara::crypto::IOInterface::Uptrc = std::unique\_ptr<const

*Syntax:* using ara::crypto::CryptoErrorDomain::Errc = CryptoErrc;

313 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-312-4"></span>details of this structure, it's size must be 16 bytes and entropy of this ID should be close to 128

*Kind:* struct *Symbol:* Uuid

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

c*[\(RS\\_CRYPTO\\_02109\)](#page-24-2)*

c*[\(RS\\_CRYPTO\\_02109\)](#page-24-2)*

<span id="page-312-3"></span>**[SWS\_CRYPT\_19903]**{DRAFT} d

<span id="page-312-5"></span>*Kind:* type alias *Symbol:* Errc

*Derived from:* CryptoErrc

*Description:* crypto error

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

<span id="page-312-2"></span>**[SWS\_CRYPT\_10802]**{DRAFT} d

*Scope:* [class ara::crypto::IOInterface](#page-313-4) *Derived from:* std::unique\_ptr<const IOInterface>

*Kind:* type alias *Symbol:* Uptrc

<span id="page-312-1"></span>**[SWS\_CRYPT\_10801]**{DRAFT} d

*Kind:* type alias *Symbol:* Uptr

<span id="page-313-3"></span>**[SWS\_CRYPT\_19904]**{DRAFT} d

*Derived from:* CryptoException

<span id="page-313-1"></span>**[SWS\_CRYPT\_10018]**{DRAFT} d

*Scope:* namespace ara::crypto

*Kind:* enumeration *Symbol:* KeySlotType

*Underlying type:* std::uint32\_t

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-314-7)

*Description:* Alias for the exception base class.

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Syntax:* enum class KeySlotType : std::uint32\_t {...};

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* class ara::crypto::IOInterface {...}; *Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* using ara::crypto::CryptoErrorDomain::Exception = CryptoException;

kMachine= 1 machine type key-slot - can be managed by

kApplication= 2 application exclusive type key-slot

*Description:* Enumeration of key-slot types; currently only machine and applicaiton key-slots are defined.

*Description:* Formal interface of an IOInterface is used for saving and loading of security objects. Actual

314 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

are compressed i.e. have a minimal size optimized for.

<span id="page-313-4"></span>saving and loading should be implemented by internal methods known to a trusted pair of Crypto Provider and Storage Provider. Each object should be uniquely identified by its type and Crypto Object Unique Identifier (COUID). This interface suppose that objects in the container

application

*Kind:* type alias *Symbol:* Exception

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-313-0"></span>**8.5 API Reference**

*Kind:* class *Symbol:* IOInterface

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-313-2"></span>**[SWS\_CRYPT\_10800]**{DRAFT} d

*Scope:* namespace ara::crypto

*Values:*

<span id="page-314-2"></span>**[SWS\_CRYPT\_10700]**{DRAFT} d

<span id="page-314-1"></span>**[SWS\_CRYPT\_10850]**{DRAFT} d

*Symbol:* VolatileTrustedContainer *Scope:* namespace ara::crypto

*Scope:* namespace ara::crypto

*Description:* Serializable object interface.

*Syntax:* class ara::crypto::Serializable {...}; *Header file:* #include "ara/crypto/common/serializable.h"

*Syntax:* class ara::crypto::VolatileTrustedContainer {...};

*Description:* This explicit interface of a volatile Trusted Container is used for buffering CryptoAPI objects in

can be used for querying meta-data of the buffer content.

*Syntax:* class ara::crypto::CryptoException : public ara::core::Exception

*Syntax:* class ara::crypto::CryptoErrorDomain final : public ara::core::Error

5

315 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-314-6"></span>RAM. This class represents a "smart buffer" in that it provides access to the IOInterface, which

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

<span id="page-314-4"></span>*Kind:* class *Symbol:* Serializable

c*[\(RS\\_CRYPTO\\_02105\)](#page-23-3)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

*Kind:* class

<span id="page-314-3"></span>**[SWS\_CRYPT\_19905]**{DRAFT} d

*Symbol:* CryptoException *Scope:* namespace ara::crypto *Base class:* ara::core::Exception

<span id="page-314-0"></span>**[SWS\_CRYPT\_19900]**{DRAFT} d

*Symbol:* CryptoErrorDomain *Scope:* namespace ara::crypto *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0801

<span id="page-314-5"></span>{...};

*Description:* Exception type thrown for CRYPTO errors.

<span id="page-314-7"></span>Domain {...};

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

4 *Description:* Crypto Error Domain class that provides interfaces as defined by ara::core::ErrorDomain such

*Symbol:* MakeErrorCode(CryptoErrorDomain::Errc code, ara::core::ErrorDomain::SupportDataType

*Return value:* ara::core::ErrorCode an instance of ErrorCode created according the

*Description:* Makes Error Code instances from the Crypto Error Domain. The returned ErrorCode instance

*Syntax:* [ara::crypto::cryp::CryptoProvider::Uptr](#page-231-7) ara::crypto::LoadCrypto

*Parameters (in):* iSpecify the globally unique identifier of required Crypto

*Return value:* ara::crypto::cryp::CryptoProvider::Uptr unique smart pointer to loaded Crypto Provider

*Description:* Factory that creates or return existing single instance of specific Crypto Provider. If (providerUid == nullptr) then platform default provider should be loaded.

5

316 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* constexpr ara::core::ErrorCode ara::crypto::MakeErrorCode [\(CryptoError](#page-312-5)

[Domain::Errc](#page-312-5) code, ara::core::ErrorDomain::SupportDataType data)

code an error code identifier from the CryptoErrc

data supplementary data for the error description

Provider (const ara::core::InstanceSpecifier &iSpecify) noexcept;

<span id="page-315-3"></span>Provider

enumeration

arguments

namespace. .

data)

noexcept;

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

always references to CryptoErrorDomain.

*Symbol:* LoadCryptoProvider(const ara::core::InstanceSpecifier &iSpecify)

c*[\(RS\\_AP\\_00130\)](#page-17-3)*

*Parameters (in):*

<span id="page-315-2"></span>**[SWS\_CRYPT\_19951]**{DRAFT} d

*Scope:* namespace ara::crypto

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-315-0"></span>**[SWS\_CRYPT\_30099]**{DRAFT} d

*Symbol:* LoadKeyStorageProvider() *Scope:* namespace ara::crypto

*Kind:* function

<span id="page-315-1"></span>**[SWS\_CRYPT\_20099]**{DRAFT} d

*Scope:* namespace ara::crypto

*Header file:* #include "ara/crypto/common/entry\_point.h"

c*[\(RS\\_CRYPTO\\_02401,](#page-39-0) [RS\\_CRYPTO\\_02301\)](#page-32-2)*

as a name of the Crypto Error Domain or messages for each error code. This class represents an error domain responsible for all errors that may be reported by public APIs in ara::crypto

unique smart pointer to loaded Key Storage Provider

4

*Syntax:* [ara::crypto::keys::KeyStorageProvider::Uptr](#page-252-6) ara::crypto::LoadKey

*Errors:* CryptoErrorDomain::kRuntimeFault if the Key Storage Provider instance cannot be

*Syntax:* [ara::crypto::x509::X509Provider::Uptr](#page-301-6) ara::crypto::LoadX509Provider ()

*Return value:* ara::crypto::x509::X509Provider::Uptr unique smart pointer to loaded X.509 Provider

*Description:* Factory that creates or return existing single instance of the X.509 Provider. X.509 Provider

*Errors:* CryptoErrorDomain::kRuntimeFault if the X.509 Provider cannot be loaded

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* count number of random bytes to generate

*Errors:* CryptoErrorDomain::kBusyResource if the used RNG is currently out-of-entropy and

*Description:* Return an allocated buffer with a generated random sequence of the requested size.

317 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* Factory that creates or return existing single instance of the Key Storage Provider.

c*[\(RS\\_CRYPTO\\_02109,](#page-24-2) [RS\\_CRYPTO\\_02401,](#page-39-0) [RS\\_CRYPTO\\_02301\)](#page-32-2)*

created

should use the default Crypto Provider for hashing and signature verification! Therefore when

you load the X.509 Provider, in background it loads the default Crypto Provider too.

ara::crypto::GenerateRandomData (std::uint32\_t count) noexcept;

random bytes

<span id="page-316-2"></span>a buffer filled with the generated random sequence

therefore cannot provide the requested number of

StorageProvider () noexcept;

*Return value:* ara::crypto::keys::KeyStorage

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-316-1"></span>**[SWS\_CRYPT\_40099]**{DRAFT} d

*Symbol:* LoadX509Provider() *Scope:* namespace ara::crypto

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

Provider::Uptr

*Header file:* #include "ara/crypto/common/entry\_point.h"

noexcept;

*Header file:* #include "ara/crypto/common/entry\_point.h"

c*[\(RS\\_CRYPTO\\_02306,](#page-33-1) [RS\\_CRYPTO\\_02301\)](#page-32-2)*

*Symbol:* GenerateRandomData(std::uint32\_t count)

*Return value:* ara::core::Result< ara::core::Vector<

ara::core::Byte > >

*Header file:* #include "ara/crypto/common/entry\_point.h"

<span id="page-316-0"></span>**[SWS\_CRYPT\_30098]**{DRAFT} d

*Scope:* namespace ara::crypto

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-31-0)*

unsigned 64 bit values (LSQW and MSQW)

Stack implementation on this Platform

CryptoErrorDomain::kUnsupported if the Secure Counter is unsupported by the Crypto

CryptoErrorDomain::kAccessViolation if current Actor has no permission to call this routine

a non-rollover monotonic counter that ensures incrementation of its value for each following call. The Secure Counter is presented by two 64 bit components: Most Significant Quadword (MSQW) and Least Significant Quadword (LSQW). During normal operation of the Crypto Stack, the MSQW value is fixed (unchangeable) and only LSQW should be incremented. The LSQW counter can be implemented in the "low-power" (always-powered-up) domain of the main CPU, but the MSQW in the Flash/EEPROM storage. But the MSQW must be incremented if the LSQW reaches the maximum value of all ones. Also the MSQW must be incremented during reinitialisation of the whole Crypto Stack (e.g. if the "low-power" supply was interrupted by some reason). Permission to execute this routine is subject of Identity and Access

anotherId

<span id="page-317-2"></span>**[SWS\_CRYPT\_20098]**{DRAFT} d

*Symbol:* GetSecureCounter() *Scope:* namespace ara::crypto

noexcept;

*Header file:* #include "ara/crypto/common/entry\_point.h"

*Symbol:* HasEarlierVersionThan(const CryptoObjectUid &anotherId)

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Symbol:* HasLaterVersionThan(const CryptoObjectUid &anotherId)

*Syntax:* ara::core::Result[<SecureCounter>](#page-310-14) ara::crypto::GetSecureCounter ()

*Return value:* ara::core::Result< SecureCounter > a SecureCounter struct made up of the two

*Description:* Get current value of 128 bit Secure Counter supported by the Crypto Stack. Secure Counter is

Management control and may be restricted by application manifest!

*Syntax:* constexpr bool ara::crypto::CryptoObjectUid::HasEarlierVersionThan (const CryptoObjectUid &anotherId) const noexcept;

*Return value:* bool true if this identifier was generated earlier than the

*Description:* Check whether this identifier was generated earlier than the one provided by the argument.

5

318 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* anotherId another identifier for the comparison

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

<span id="page-317-1"></span>**[SWS\_CRYPT\_10113]**{DRAFT} d

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-308-4)

<span id="page-317-0"></span>**[SWS\_CRYPT\_10112]**{DRAFT} d

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-308-4)

*Errors:*

4

(const CryptoObjectUid &anotherId) const noexcept;

anotherId

value of the mGeneratorUid field)

*Syntax:* constexpr bool ara::crypto::CryptoObjectUid::HasLaterVersionThan

*Return value:* bool true if this identifier was generated later than the

*Description:* Check whether this identifier was generated later than the one provided by the argument.

*Syntax:* constexpr bool ara::crypto::CryptoObjectUid::HasSameSourceAs (const CryptoObjectUid &anotherId) const noexcept;

*Return value:* bool true if both identifiers has common source (identical

*Description:* Check whether this identifier has a common source with the one provided by the argument.

*Parameters (in):* anotherId another identifier for the comparison

*Syntax:* bool ara::crypto::CryptoObjectUid::IsNil () const noexcept;

*Return value:* bool true if this identifier is "Nil" and false otherwise

5

319 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Parameters (in):* anotherId another identifier for the comparison

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Symbol:* HasSameSourceAs(const CryptoObjectUid &anotherId)

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-308-4)

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function *Symbol:* IsNil()

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function *Symbol:* SourceIsNil()

<span id="page-318-2"></span>**[SWS\_CRYPT\_10115]**{DRAFT} d

<span id="page-318-1"></span>**[SWS\_CRYPT\_10114]**{DRAFT} d

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-308-4)

*Description:* Check whether this identifier is "Nil".

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-308-4)

<span id="page-318-0"></span>**[SWS\_CRYPT\_10111]**{DRAFT} d

4

*Syntax:* bool ara::crypto::CryptoObjectUid::SourceIsNil () const noexcept; *Return value:* bool true if this identifier is "Nil" and false otherwise

*Syntax:* virtual ara::crypto::IOInterface::~IOInterface () noexcept=default;

*Syntax:* virtual [AllowedUsageFlags](#page-306-5) ara::crypto::IOInterface::GetAllowedUsage ()

*Description:* Return actual allowed key/seed usage flags defined by the key slot prototype for this "Actor"

*Syntax:* virtual std::size\_t ara::crypto::IOInterface::GetCapacity () const

*Return value:* std::size\_t capacity of the underlying buffer of this IOInterface

5

320 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

useful for empty permanent prototyped containers.

and current content of the container. Volatile containers don't have any prototyped restrictions, but can have restrictions defined at run-time for a current instance of object. A value returned by this method is bitwise AND of the common usage flags defined at run-time and the usage flags defined by the UserPermissions prototype for current "Actor". This method is especially

(in bytes)

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h" *Description:* Check whether this object's generator identifier is "Nil".

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

*Kind:* function *Symbol:* ~IOInterface()

*Exception Safety:* noexcept

*Description:* Destructor.

<span id="page-319-1"></span>**[SWS\_CRYPT\_10819]**{DRAFT} d

*Symbol:* GetAllowedUsage()

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02008\)](#page-22-3)*

*Kind:* function *Symbol:* GetCapacity()

<span id="page-319-2"></span>**[SWS\_CRYPT\_10813]**{DRAFT} d

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

<span id="page-319-4"></span>noexcept=0;

<span id="page-319-0"></span>**[SWS\_CRYPT\_10810]**{DRAFT} d

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

*Header file:* #include "ara/crypto/common/io\_interface.h"

<span id="page-319-3"></span>const noexcept=0;

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Return value:* AllowedUsageFlags allowed key/seed usage flags

4

*Syntax:* virtual [CryptoObjectType](#page-307-5) ara::crypto::IOInterface::GetCryptoObjectType

*Return value:* CryptoObjectType the CryptoObjectType stored inside the referenced

*Syntax:* virtual [CryptoObjectUid](#page-308-4) ara::crypto::IOInterface::GetObjectId () const

*Description:* Return COUID of an object stored to this IOInterface. If the container is empty then this method

*Syntax:* virtual std::size\_t ara::crypto::IOInterface::GetPayloadSize () const

*Return value:* std::size\_t size of an object payload stored in the underlying

5

321 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

both components: CryptoObjectUid and CryptoObjectType.

*Return value:* CryptoObjectUid type of the content stored in the container

resource

returns CryptoObjectType::KUndefined. Unambiguous identification of a crypto object requires

buffer of this IOInterface (in bytes)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-24-0)*

*Kind:* function *Symbol:* GetObjectId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

<span id="page-320-1"></span>**[SWS\_CRYPT\_10817]**{DRAFT} d

*Symbol:* GetPayloadSize()

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

<span id="page-320-0"></span>**[SWS\_CRYPT\_10811]**{DRAFT} d

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

<span id="page-320-2"></span>**[SWS\_CRYPT\_10812]**{DRAFT} d

*Symbol:* GetCryptoObjectType() *Scope:* [class ara::crypto::IOInterface](#page-313-4)

*Header file:* #include "ara/crypto/common/io\_interface.h" *Description:* Return capacity of the underlying resource.

<span id="page-320-3"></span>() const noexcept=0;

*Description:* Return the CryptoObjectType of the object referenced by this IOInterface.

*Header file:* #include "ara/crypto/common/io\_interface.h"

noexcept=0;

*Header file:* #include "ara/crypto/common/io\_interface.h"

<span id="page-320-4"></span>noexcept=0;

4

container is empty then this method returns 0. Returned value does not take into account the object's meta-information properties, but their size is fixed and common for all crypto objects independently from their actual type. space for an object's meta-information automatically,

*Description:* Return size of an object payload stored in the underlying buffer of this IOInterface. If the

*Syntax:* virtual [CryptoAlgId](#page-307-3) ara::crypto::IOInterface::GetPrimitiveId () const

*Syntax:* virtual [CryptoObjectType](#page-307-5) ara::crypto::IOInterface::GetTypeRestriction

Type::kUndefined means without restriction)

*Return value:* CryptoObjectType an object type of allowed content (CryptoObject

*Description:* Return content type restriction of this IOInterface. If KeySlotPrototypeProps::mAllowContent

<span id="page-321-5"></span>5

322 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

TypeChange==TRUE, then kUndefined shall be returned. If a container has a type restriction different from CryptoObjectType::kUndefined then only objects of the mentioned type can be saved to this container. Volatile containers don't have any content type restrictions.

according to their implementation details.

*Return value:* CryptoAlgId the binary Crypto Primitive ID

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02109\)](#page-24-2)*

*Kind:* function *Symbol:* GetPrimitiveId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-321-0"></span>**[SWS\_CRYPT\_10818]**{DRAFT} d

*Symbol:* GetTypeRestriction()

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

<span id="page-321-1"></span>**[SWS\_CRYPT\_10822]**{DRAFT} d

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

<span id="page-321-3"></span>noexcept=0;

*Header file:* #include "ara/crypto/common/io\_interface.h" *Description:* Get vendor specific ID of the primitive.

<span id="page-321-4"></span>() const noexcept=0;

*Header file:* #include "ara/crypto/common/io\_interface.h"

c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02110\)](#page-24-0)*

<span id="page-321-2"></span>**[SWS\_CRYPT\_10816]**{DRAFT} d

*Symbol:* IsObjectExportable()

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

*Kind:* function

*Header file:* #include "ara/crypto/common/io\_interface.h"

4 *Syntax:* virtual bool ara::crypto::IOInterface::IsObjectExportable () const

*Return value:* bool true if an object stored to the container has set the

*Description:* Return the "exportable" attribute of an object stored to the container. The exportability of an object doesn't depend from the volatility of its container.

*Syntax:* virtual bool ara::crypto::IOInterface::IsObjectSession () const

*Description:* Return the "session" (or "temporary") attribute of an object as set e.g. by KeyDerivation

<span id="page-322-3"></span>If this IOInterface is linked to a KeySlot this returns always false.

*Syntax:* virtual bool ara::crypto::IOInterface::IsVolatile () const noexcept=0; *Return value:* bool true if the container has a volatile nature (i.e.

*Description:* Return volatility of the the underlying buffer of this IOInterface. A "session" object can be stored

323 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* bool true if the object referenced by this IOInterface has

"exportable" attribute

set the "session" attribute

"temporary" or "in RAM") or false otherwise

FunctionCtx::DeriveKey(). A "session" object can be stored to a VolatileTrustedContainer only!

to a "volatile" container only. A content of a "volatile" container will be destroyed together with

noexcept=0;

*Header file:* #include "ara/crypto/common/io\_interface.h"

<span id="page-322-2"></span>noexcept=0;

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Header file:* #include "ara/crypto/common/io\_interface.h"

the interface instance.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02109\)](#page-24-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02109\)](#page-24-2)*

*Kind:* function *Symbol:* IsVolatile()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02109\)](#page-24-2)*

<span id="page-322-0"></span>**[SWS\_CRYPT\_10814]**{DRAFT} d

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

<span id="page-322-1"></span>**[SWS\_CRYPT\_10815]**{DRAFT} d

*Symbol:* IsObjectSession()

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

<span id="page-323-1"></span>**[SWS\_CRYPT\_10823]**{DRAFT} d

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Symbol:* operator=(const IOInterface &other) *Scope:* [class ara::crypto::IOInterface](#page-313-4)

&other)=default;

*Header file:* #include "ara/crypto/common/io\_interface.h" *Description:* Copy-assign another IOInterface to this instance.

*Parameters (in):* other the other instance

<span id="page-323-5"></span>Container always return true.

*Syntax:* virtual bool ara::crypto::IOInterface::IsValid () const noexcept=0; *Return value:* bool true if the underlying resource can be valid, false

*Description:* Get whether the underlying KeySlot is valid. An IOInterface is invalidated if the underlying resource has been modified after the IOInterface has been opened.

*Syntax:* virtual bool ara::crypto::IOInterface::IsWritable () const noexcept=0; *Return value:* bool true if the underlying resource can be written

*Description:* Get whether the underlying KeySlot is writable - if this IOInterface is linked to a VolatileTrusted

*Syntax:* [IOInterface&](#page-313-4) ara::crypto::IOInterface::operator= (const [IOInterface](#page-313-4)

5

324 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* IOInterface & \*this, containing the contents of other

otherwise

<span id="page-323-4"></span>*Kind:* function *Symbol:* IsValid()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function *Symbol:* IsWritable()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

<span id="page-323-3"></span>**[SWS\_CRYPT\_30203]**{DRAFT} d

*Symbol:* operator=(IOInterface &&other) *Scope:* [class ara::crypto::IOInterface](#page-313-4)

*Kind:* function

<span id="page-323-2"></span>**[SWS\_CRYPT\_30202]**{DRAFT} d

<span id="page-323-0"></span>**[SWS\_CRYPT\_10821]**{DRAFT} d

*Scope:* [class ara::crypto::IOInterface](#page-313-4)

4

*Syntax:* [IOInterface&](#page-313-4) ara::crypto::IOInterface::operator= [\(IOInterface](#page-313-4)

*Return value:* IOInterface & \*this, containing the contents of other

*Symbol:* operator==(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Parameters (in):* lhs left-hand side operand

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Description:* Comparison operator "equal" for CryptoObjectUid operands.

*Symbol:* operator<(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "less than" for CryptoObjectUid operands.

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Syntax:* constexpr bool ara::crypto::operator< (const [CryptoObjectUid](#page-308-4) &lhs, const [CryptoObjectUid](#page-308-4) &rhs) noexcept;

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is less than rhs,

325 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Syntax:* constexpr bool ara::crypto::operator== (const [CryptoObjectUid](#page-308-4) &lhs,

rhs right-hand side operand *Return value:* bool true if all members' values of lhs is equal to rhs, and

false otherwise

and false otherwise

const [CryptoObjectUid](#page-308-4) &rhs) noexcept;

&&other)=default; *Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/common/io\_interface.h" *Description:* Move-assign another IOInterface to this instance.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

<span id="page-324-1"></span>**[SWS\_CRYPT\_10151]**{DRAFT} d

*Scope:* namespace ara::crypto

<span id="page-324-0"></span>**[SWS\_CRYPT\_10150]**{DRAFT} d

*Scope:* namespace ara::crypto

<span id="page-325-0"></span>**[SWS\_CRYPT\_10152]**{DRAFT} d

*Scope:* namespace ara::crypto

*Symbol:* operator>(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "greater than" for CryptoObjectUid operands.

*Symbol:* operator!=(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "not equal" for CryptoObjectUid operands.

*Symbol:* operator<=(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Parameters (in):* lhs left-hand side operand

*Syntax:* constexpr bool ara::crypto::operator<= (const [CryptoObjectUid](#page-308-4) &lhs,

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is less than or

5

326 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

const [CryptoObjectUid](#page-308-4) &rhs) noexcept;

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Syntax:* constexpr bool ara::crypto::operator!= (const [CryptoObjectUid](#page-308-4) &lhs,

rhs right-hand side operand *Return value:* bool true if at least one member of lhs has a value not

otherwise

const [CryptoObjectUid](#page-308-4) &rhs) noexcept;

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Syntax:* constexpr bool ara::crypto::operator> (const [CryptoObjectUid](#page-308-4) &lhs, const [CryptoObjectUid](#page-308-4) &rhs) noexcept;

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is greater than

rhs, and false otherwise

equal to correspondent member of rhs, and false

equal to rhs, and false otherwise

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

<span id="page-325-2"></span>**[SWS\_CRYPT\_10154]**{DRAFT} d

*Scope:* namespace ara::crypto

<span id="page-325-1"></span>**[SWS\_CRYPT\_10153]**{DRAFT} d

*Scope:* namespace ara::crypto

4

*Syntax:* constexpr bool ara::crypto::operator>= (const [CryptoObjectUid](#page-308-4) &lhs,

*Syntax:* constexpr bool ara::crypto::operator== (const [Uuid](#page-312-4) &lhs, const [Uuid](#page-312-4)

*Syntax:* constexpr bool ara::crypto::operator< (const [Uuid](#page-312-4) &lhs, const [Uuid](#page-312-4)

5

327 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is equal to rhs,

and false otherwise

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is greater than

or equal to rhs, and false otherwise

const [CryptoObjectUid](#page-308-4) &rhs) noexcept;

*Description:* Comparison operator "greater than or equal" for CryptoObjectUid operands.

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

*Kind:* function

<span id="page-326-2"></span>**[SWS\_CRYPT\_10452]**{DRAFT} d

*Scope:* namespace ara::crypto

<span id="page-326-1"></span>**[SWS\_CRYPT\_10451]**{DRAFT} d

*Scope:* namespace ara::crypto

<span id="page-326-0"></span>**[SWS\_CRYPT\_10155]**{DRAFT} d

*Scope:* namespace ara::crypto

*Description:* Comparison operator "less than or equal" for CryptoObjectUid operands.

*Symbol:* operator>=(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Parameters (in):* lhs left-hand side operand

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Symbol:* operator==(const Uuid &lhs, const Uuid &rhs)

*Header file:* #include "ara/crypto/common/uuid.h"

*Description:* Comparison operator "equal" for Uuid operands.

*Symbol:* operator<(const Uuid &lhs, const Uuid &rhs)

&rhs) noexcept;

*Parameters (in):* lhs left-hand side operand

&rhs) noexcept;

*Parameters (in):* lhs left-hand side operand

4 rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is less than rhs,

*Syntax:* constexpr bool ara::crypto::operator> (const [Uuid](#page-312-4) &lhs, const [Uuid](#page-312-4)

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is greater than

*Syntax:* constexpr bool ara::crypto::operator!= (const [Uuid](#page-312-4) &lhs, const [Uuid](#page-312-4)

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is not equal to

328 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

<span id="page-327-1"></span>**[SWS\_CRYPT\_10454]**{DRAFT} d

*Scope:* namespace ara::crypto

<span id="page-327-0"></span>**[SWS\_CRYPT\_10453]**{DRAFT} d

*Scope:* namespace ara::crypto

*Header file:* #include "ara/crypto/common/uuid.h"

*Description:* Comparison operator "less than" for Uuid operands.

*Symbol:* operator>(const Uuid &lhs, const Uuid &rhs)

*Header file:* #include "ara/crypto/common/uuid.h"

*Symbol:* operator!=(const Uuid &lhs, const Uuid &rhs)

*Header file:* #include "ara/crypto/common/uuid.h"

&rhs) noexcept;

*Description:* Comparison operator "not equal" for Uuid operands.

*Parameters (in):* lhs left-hand side operand

&rhs) noexcept;

*Description:* Comparison operator "greater than" for Uuid operands.

*Parameters (in):* lhs left-hand side operand

and false otherwise

rhs, and false otherwise

rhs, and false otherwise

equal to rhs, and false otherwise

or equal to rhs, and false otherwise

<span id="page-328-0"></span>**[SWS\_CRYPT\_10455]**{DRAFT} d

*Scope:* namespace ara::crypto

*Symbol:* operator<=(const Uuid &lhs, const Uuid &rhs)

*Header file:* #include "ara/crypto/common/uuid.h"

*Symbol:* operator>=(const Uuid &lhs, const Uuid &rhs)

*Header file:* #include "ara/crypto/common/uuid.h"

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-314-7)

*Description:* throws exception of error code

&rhs) noexcept;

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "greater than or equal" for Uuid operands.

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Syntax:* void ara::crypto::CryptoErrorDomain::ThrowAsException (const

*Parameters (in):* errorCode an error code identifier from the CryptoErrc

ara::core::ErrorCode &errorCode) const override;

329 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

enumeration

&rhs) noexcept;

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "less than or equal" for Uuid operands.

*Syntax:* constexpr bool ara::crypto::operator<= (const [Uuid](#page-312-4) &lhs, const [Uuid](#page-312-4)

*Syntax:* constexpr bool ara::crypto::operator>= (const [Uuid](#page-312-4) &lhs, const [Uuid](#page-312-4)

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is greater than

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is less than or

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

*Kind:* function

*Return value:* None

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

<span id="page-328-2"></span>**[SWS\_CRYPT\_19954]**{DRAFT} d

<span id="page-328-1"></span>**[SWS\_CRYPT\_10456]**{DRAFT} d

*Scope:* namespace ara::crypto

<span id="page-329-1"></span>**[SWS\_CRYPT\_19902]**{DRAFT} d

*Symbol:* CryptoErrorDomain()

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-314-7)

*Description:* Ctor of the CryptoErrorDomain.

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-314-7)

override;

*Return value:* const char \* "Crypto" text

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Symbol:* Message(ara::core::ErrorDomain::CodeType errorCode)

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h" *Description:* Translate an error code value into a text message.

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-314-7)

noexcept;

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Syntax:* constexpr ara::crypto::CryptoErrorDomain::CryptoErrorDomain ()

*Syntax:* const char\* ara::crypto::CryptoErrorDomain::Name () const noexcept

*Syntax:* const char\* ara::crypto::CryptoErrorDomain::Message (ara::core::Error Domain::CodeType errorCode) const noexcept override;

*Syntax:* virtual ara::crypto::Serializable::~Serializable () noexcept=default;

5

330 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

enumeration

*Parameters (in):* errorCode an error code identifier from the CryptoErrc

*Return value:* const char \* message text of error code

*Kind:* function

*Exception Safety:* noexcept

<span id="page-329-2"></span>**[SWS\_CRYPT\_19950]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-329-0"></span>**[SWS\_CRYPT\_10710]**{DRAFT} d

*Scope:* [class ara::crypto::Serializable](#page-314-4)

c*[\(RS\\_CRYPTO\\_02310\)](#page-38-0)*

*Kind:* function *Symbol:* ~Serializable()

*Exception Safety:* noexcept

*Description:* returns Text "Crypto"

<span id="page-329-3"></span>**[SWS\_CRYPT\_19953]**{DRAFT} d

4

*Syntax:* virtual ara::core::Result<ara::core::Vector<ara::core::Byte> >

*Parameters (in):* formatId the Crypto Provider specific identifier of the output

ara::crypto::Serializable::ExportPublicly [\(FormatId](#page-311-6) formatId=kFormat

<span id="page-330-2"></span>format

than required

object type

ara::crypto::Serializable::ExportPublicly [\(FormatId](#page-311-6) formatId=kFormat

<span id="page-330-3"></span>format

output

a buffer with the serialized object

if an unknown format ID was specified

if (output.empty() == false), but it's capacity is less

if the specified format ID is not supported for this

pre-reserved managed container for the serialization

if an unknown format ID was specified

*Header file:* #include "ara/crypto/common/serializable.h"

*Symbol:* ExportPublicly(FormatId formatId=kFormatDefault)

ara::core::Byte > >

Default) const noexcept=0;

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUnknown

CryptoErrorDomain::kUnsupported

*Syntax:* template <typename Alloc = <implementation-defined>> ara::core::Result[<ByteVector<](#page-307-6)Alloc> >

*Template param:* Alloc custom allocator type of the output container *Parameters (in):* formatId the Crypto Provider specific identifier of the output

*Errors:* if capacity of the output buffer is less than required

5

331 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-330-4"></span>Default) const noexcept;

CryptoErrorDomain::kInsufficient

CryptoErrorDomain::kUnknown

c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Scope:* [class ara::crypto::Serializable](#page-314-4)

*Return value:* ara::core::Result< ara::core::Vector<

Capacity

Identifier

Format

*Description:* Serialize itself publicly.

<span id="page-330-1"></span>**[SWS\_CRYPT\_10712]**{DRAFT} d

*Scope:* [class ara::crypto::Serializable](#page-314-4)

*Return value:* ara::core::Result< ByteVector< Alloc > >

Capacity

Identifier

*Header file:* #include "ara/crypto/common/serializable.h"

*Symbol:* ExportPublicly(FormatId formatId=kFormatDefault)

*Description:* Destructor.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-330-0"></span>**[SWS\_CRYPT\_10711]**{DRAFT} d

if the specified format ID is not supported for this

4

*Description:* Serialize itself publicly. This method sets the size of the output container according to actually

*Syntax:* [Serializable&](#page-314-4) ara::crypto::Serializable::operator= (const [Serializable](#page-314-4)

*Return value:* Serializable & \*this, containing the contents of other

*Syntax:* [Serializable&](#page-314-4) ara::crypto::Serializable::operator= [\(Serializable](#page-314-4)

*Return value:* Serializable & \*this, containing the contents of other

*Syntax:* virtual ara::crypto::VolatileTrustedContainer::~VolatileTrusted

332 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Container () noexcept=default;

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

object type

CryptoErrorDomain::kUnsupported

Format

*Symbol:* operator=(const Serializable &other) *Scope:* [class ara::crypto::Serializable](#page-314-4)

&other)=default;

&&other)=default; *Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/common/serializable.h" *Description:* Move-assign another Serializable to this instance.

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-314-6)

*Header file:* #include "ara/crypto/common/serializable.h" *Description:* Copy-assign another Serializable to this instance.

*Parameters (in):* other the other instance

c*[\(RS\\_CRYPTO\\_02112\)](#page-26-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function

*Exception Safety:* noexcept

*Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

<span id="page-331-0"></span>**[SWS\_CRYPT\_10851]**{DRAFT} d

*Symbol:* ~VolatileTrustedContainer()

*Kind:* function

<span id="page-331-2"></span>**[SWS\_CRYPT\_30205]**{DRAFT} d

*Symbol:* operator=(Serializable &&other) *Scope:* [class ara::crypto::Serializable](#page-314-4)

*Kind:* function

<span id="page-331-1"></span>**[SWS\_CRYPT\_30204]**{DRAFT} d

*Header file:* #include "ara/crypto/common/serializable.h"

saved value!

<span id="page-332-0"></span>**[SWS\_CRYPT\_10853]**{DRAFT} d

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-314-6)

*Syntax:* virtual [IOInterface&](#page-313-4) ara::crypto::VolatileTrustedContainer::Get

*Return value:* IOInterface & a reference to the IOInterface of this container

IOInterface () const noexcept=0;

*Description:* Retrieve the IOInterface used for importing/exporting objects into this container.

*Syntax:* [VolatileTrustedContainer&](#page-314-6) ara::crypto::VolatileTrusted

*Syntax:* [VolatileTrustedContainer&](#page-314-6) ara::crypto::VolatileTrusted

*Return value:* VolatileTrustedContainer & \*this, containing the contents of other

*Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h" *Description:* Move-assign another VolatileTrustedContainer to this instance.

*Syntax:* bool ara::crypto::Uuid::IsNil () const noexcept;

*Return value:* bool true if this identifier is "Nil" and false otherwise

5

333 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Return value:* VolatileTrustedContainer & \*this, containing the contents of other

*Parameters (in):* other the other instance

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h" *Description:* Copy-assign another VolatileTrustedContainer to this instance.

Container::operator= (const [VolatileTrustedContainer](#page-314-6) &other)=default;

Container::operator= [\(VolatileTrustedContainer](#page-314-6) &&other)=default;

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Symbol:* operator=(const VolatileTrustedContainer &other) *Scope:* [class ara::crypto::VolatileTrustedContainer](#page-314-6)

*Symbol:* operator=(VolatileTrustedContainer &&other) *Scope:* [class ara::crypto::VolatileTrustedContainer](#page-314-6)

*Kind:* function *Symbol:* GetIOInterface()

*Exception Safety:* noexcept

<span id="page-332-1"></span>**[SWS\_CRYPT\_30206]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-0)*

*Kind:* function *Symbol:* IsNil()

*Exception Safety:* noexcept

<span id="page-332-3"></span>**[SWS\_CRYPT\_10411]**{DRAFT} d

*Scope:* [struct ara::crypto::Uuid](#page-312-4)

*Kind:* function

<span id="page-332-2"></span>**[SWS\_CRYPT\_30207]**{DRAFT} d

*Kind:* function

4

*Description:* Algorithm ID is undefined. Also this value may be used in meanings: Any or Default algorithm,

they have different meaning specific for concrete application of the constant.

Effective values of Crypto Algorithm IDs are specific for concrete Crypto Stack implementation. But the zero value is reserved for especial purposes, that can differ depending from a usage context. This group defines a few constant names of the single zero value, but semantically

*Description:* Check whether this identifier is the "Nil UUID" (according to RFC4122).

*Syntax:* const CryptoAlgId ara::crypto::kAlgIdUndefined = 0u;

*Syntax:* const CryptoAlgId ara::crypto::kAlgIdAny = kAlgIdUndefined;

*Syntax:* const CryptoAlgId ara::crypto::kAlgIdDefault = kAlgIdUndefined;

334 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

<span id="page-333-4"></span>None of algorithms.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h" *Description:* Default Algorithm ID (in current context/primitive).

*Thread Safety:* Thread-safe

<span id="page-333-0"></span>**[SWS\_CRYPT\_13000]**{DRAFT} d

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

c*[\(RS\\_CRYPTO\\_02107\)](#page-23-0)*

c*[\(RS\\_CRYPTO\\_02107\)](#page-23-0)*

c*[\(RS\\_CRYPTO\\_02107\)](#page-23-0)*

<span id="page-333-3"></span>*Kind:* variable *Symbol:* kAlgIdDefault

*Kind:* variable *Symbol:* kAlgIdAny

<span id="page-333-1"></span>**[SWS\_CRYPT\_13001]**{DRAFT} d

*Scope:* namespace ara::crypto *Type:* const CryptoAlgId

*Description:* Any Algorithm ID is allowed.

<span id="page-333-2"></span>**[SWS\_CRYPT\_13002]**{DRAFT} d

*Scope:* namespace ara::crypto *Type:* const CryptoAlgId

*Kind:* variable *Symbol:* kAlgIdUndefined *Scope:* namespace ara::crypto *Type:* const CryptoAlgId

*Header file:* #include "ara/crypto/common/uuid.h"

<span id="page-334-0"></span>**[SWS\_CRYPT\_13003]**{DRAFT} d

*Scope:* namespace ara::crypto *Type:* const CryptoAlgId

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

asymmetric algorithms).

AllowDataDecryption << 16;

*Description:* A derived seed or symmetric key can be used for data decryption.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

<span id="page-334-5"></span><span id="page-334-4"></span>asymmetric algorithms).

*Syntax:* const CryptoAlgId ara::crypto::kAlgIdNone = kAlgIdUndefined;

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDataDecryption = 0x0002;

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDataEncryption = 0x0001;

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedDataDecryption = k

335 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* The key/seed can be used for data encryption initialization (applicable to symmetric and

*Description:* The key/seed can be used for data decryption initialization (applicable to symmetric and

*Description:* None of Algorithm ID (i.e. an algorithm definition is not applicable).

*Kind:* variable *Symbol:* kAlgIdNone

c*[\(RS\\_CRYPTO\\_02107\)](#page-23-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* variable

<span id="page-334-3"></span>**[SWS\_CRYPT\_13113]**{DRAFT} d

*Symbol:* kAllowDerivedDataDecryption *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-334-1"></span>**[SWS\_CRYPT\_13101]**{DRAFT} d

*Symbol:* kAllowDataEncryption *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-334-2"></span>**[SWS\_CRYPT\_13102]**{DRAFT} d

*Symbol:* kAllowDataDecryption *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

<span id="page-335-0"></span>**[SWS\_CRYPT\_13112]**{DRAFT} d

*Symbol:* kAllowDerivedDataEncryption *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedDataEncryption = k

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedRngInit = kAllowRng

*Description:* A derived seed or symmetric key can be used for seeding of a RandomGeneratorContext.

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedExactModeOnly = k

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedKdfMaterial = kAllow

336 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* A derived seed or symmetric key can be used as a RestrictedUseObject for slave-keys derivation via a Key Derivation Function (KDF).

symmetric key can be used only for the mode directly specified by Key::AlgId.

*Description:* Restrict usage of derived objects to specified operation mode only. A derived seed or

AllowExactModeOnly << 16;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

KdfMaterial << 16; *Header file:* #include "ara/crypto/common/base\_id\_types.h"

AllowDataEncryption << 16;

*Description:* A derived seed or symmetric key can be used for data encryption.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

Init << 16; *Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* variable

<span id="page-335-2"></span>**[SWS\_CRYPT\_13118]**{DRAFT} d

*Symbol:* kAllowDerivedKdfMaterial *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-335-3"></span>**[SWS\_CRYPT\_13121]**{DRAFT} d

*Symbol:* kAllowDerivedExactModeOnly *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-335-1"></span>**[SWS\_CRYPT\_13117]**{DRAFT} d

*Symbol:* kAllowDerivedRngInit *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

<span id="page-336-3"></span>**[SWS\_CRYPT\_13122]**{DRAFT} d

*Symbol:* kAllowKdfMaterialAnyUsage *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowKdfMaterialAnyUsage = k

*Description:* Allow usage of the object as a key material for KDF and any usage of derived objects. The

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedKeyDiversify = k

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedKeyExporting = k

*Description:* A derived seed or symmetric key can be used as a "transport" one for Key-Wrap transformation.

5

337 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

AllowKeyDiversify << 16;

AllowKeyExporting << 16;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Description:* A derived seed or symmetric key can be used for slave-keys diversification.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

(KDF) and the derived "slave" keys can be used without limitations.

<span id="page-336-4"></span>AllowKdfMaterial | kAllowDerivedDataEncryption | kAllowDerivedData Decryption | kAllowDerivedSignature | kAllowDerivedVerification | k AllowDerivedKeyDiversify | kAllowDerivedRngInit | kAllowDerivedKdf Material | kAllowDerivedKeyExporting | kAllowDerivedKeyImporting;

seed or symmetric key can be used as a RestrictedUseObject for a Key Derivation Function

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* variable

<span id="page-336-2"></span>**[SWS\_CRYPT\_13120]**{DRAFT} d

*Symbol:* kAllowDerivedKeyImporting *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-336-1"></span>**[SWS\_CRYPT\_13119]**{DRAFT} d

*Symbol:* kAllowDerivedKeyExporting *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-336-0"></span>**[SWS\_CRYPT\_13116]**{DRAFT} d

*Symbol:* kAllowDerivedKeyDiversify *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

4 *Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedKeyImporting = k

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedSignature = kAllow

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowDerivedVerification = k

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowExactModeOnly = 0x8000;

338 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* A derived seed or symmetric key can be used for MAC/HMAC production.

AllowVerification << 16;

*Description:* A derived seed or symmetric key can be used for MAC/HMAC verification.

*Description:* The key can be used only for the mode directly specified by Key::AlgId.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Description:* A derived seed or symmetric key can be used as a "transport" one for Key-Unwrap

AllowKeyImporting << 16;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

transformation.

Signature << 16; *Header file:* #include "ara/crypto/common/base\_id\_types.h"

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* variable

<span id="page-337-0"></span>**[SWS\_CRYPT\_13111]**{DRAFT} d

*Symbol:* kAllowExactModeOnly *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-337-2"></span>**[SWS\_CRYPT\_13115]**{DRAFT} d

*Symbol:* kAllowDerivedVerification *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-337-1"></span>**[SWS\_CRYPT\_13114]**{DRAFT} d

*Symbol:* kAllowDerivedSignature *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

<span id="page-338-2"></span>**[SWS\_CRYPT\_13108]**{DRAFT} d

*Symbol:* kAllowKdfMaterial *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

<span id="page-338-0"></span>**[SWS\_CRYPT\_13105]**{DRAFT} d

*Symbol:* kAllowKeyAgreement *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowKdfMaterial = 0x0080;

*Description:* The object can be used as an input key material to KDF. The seed or symmetric key can be

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowKeyAgreement = 0x0010;

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowKeyDiversify = 0x0020;

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowKeyExporting = 0x0100;

*Description:* The key can be used as "transport" one for Key-Wrap or Encapsulate transformations (applicable to symmetric and asymmetric keys).

339 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Description:* The seed or symmetric key can be used for slave-keys diversification.

*Description:* The seed or asymmetric key can be used for key-agreement protocol execution.

<span id="page-338-6"></span><span id="page-338-4"></span>used as a RestrictedUseObject for slave-keys derivation via a Key Derivation Function (KDF).

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* variable

*Kind:* variable

<span id="page-338-1"></span>**[SWS\_CRYPT\_13106]**{DRAFT} d

*Symbol:* kAllowKeyDiversify *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

<span id="page-338-3"></span>**[SWS\_CRYPT\_13109]**{DRAFT} d

<span id="page-338-5"></span>*Symbol:* kAllowKeyExporting *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-339-3"></span>**[SWS\_CRYPT\_13110]**{DRAFT} d

*Symbol:* kAllowKeyImporting *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

<span id="page-339-0"></span>**[SWS\_CRYPT\_13100]**{DRAFT} d

*Symbol:* kAllowPrototypedOnly *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

after reloading from the slot).

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowKeyImporting = 0x0200;

*Description:* The key can be used as "transport" one for Key-Unwrap or Decapsulate transformations

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowPrototypedOnly = 0;

*Description:* This group contains list of constant 1-bit values predefined for Allowed Usage flags.

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowRngInit = 0x0040;

*Description:* The seed or symmetric key can be used for seeding of a RandomGeneratorCtx.

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowSignature = 0x0004;

*Description:* The key/seed can be used for digital signature or MAC/HMAC production (applicable to

340 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

<span id="page-339-4"></span>symmetric and asymmetric algorithms).

The key/seed usage will be fully specified by a key slot prototype (the object can be used only

<span id="page-339-6"></span><span id="page-339-5"></span>(applicable to symmetric and asymmetric keys).

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

*Kind:* variable *Symbol:* kAllowSignature *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

<span id="page-339-1"></span>**[SWS\_CRYPT\_13103]**{DRAFT} d

*Kind:* variable *Symbol:* kAllowRngInit

<span id="page-339-2"></span>**[SWS\_CRYPT\_13107]**{DRAFT} d

*Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

*Kind:* variable

<span id="page-340-1"></span>**[SWS\_CRYPT\_13104]**{DRAFT} d

*Symbol:* kAllowVerification *Scope:* namespace ara::crypto *Type:* const AllowedUsageFlags

<span id="page-340-0"></span>**[SWS\_CRYPT\_10102]**{DRAFT} d

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-308-4)

*Scope:* [struct ara::crypto::SecureCounter](#page-310-14)

*Scope:* [struct ara::crypto::SecureCounter](#page-310-14)

*Header file:* #include "ara/crypto/common/entry\_point.h"

*Header file:* #include "ara/crypto/common/entry\_point.h"

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Syntax:* std::uint64\_t ara::crypto::SecureCounter::mLSQW;

*Syntax:* std::uint64\_t ara::crypto::SecureCounter::mMSQW;

341 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

Crypto Object.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* const AllowedUsageFlags ara::crypto::kAllowVerification = 0x0008;

*Description:* The key/seed can be used for digital signature or MAC/HMAC verification (applicable to

*Syntax:* std::uint64\_t ara::crypto::CryptoObjectUid::mVersionStamp = 0u;

*Description:* Sequential value of a steady timer or simple counter, representing version of correspondent

<span id="page-340-4"></span>symmetric and asymmetric algorithms).

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-25-0)*

c*[\(RS\\_CRYPTO\\_02006\)](#page-21-1)*

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

c*[\(RS\\_CRYPTO\\_02401\)](#page-39-0)*

*Kind:* variable *Symbol:* mMSQW

*Type:* std::uint64\_t

*Description:* most significant 64 bits

*Kind:* variable *Symbol:* mLSQW

*Type:* std::uint64\_t

*Description:* least significant 64 bits

<span id="page-340-3"></span>**[SWS\_CRYPT\_30003]**{DRAFT} d

*Kind:* variable *Symbol:* mVersionStamp

*Type:* std::uint64\_t

<span id="page-340-2"></span>**[SWS\_CRYPT\_30002]**{DRAFT} d

<span id="page-341-0"></span>**[SWS\_CRYPT\_10750]**{DRAFT} d

*Type:* const FormatId

<span id="page-341-2"></span>**[SWS\_CRYPT\_10752]**{DRAFT} d

*Symbol:* kFormatDerEncoded

*Type:* const FormatId

<span id="page-341-3"></span>**[SWS\_CRYPT\_10753]**{DRAFT} d

*Type:* const FormatId

<span id="page-341-1"></span>**[SWS\_CRYPT\_10751]**{DRAFT} d

*Type:* const FormatId

*Symbol:* kFormatRawValueOnly *Scope:* [class ara::crypto::Serializable](#page-314-4)

1;

*Description:* Export only raw value of an object.

c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Header file:* #include "ara/crypto/common/serializable.h"

*Kind:* variable

*Symbol:* kFormatPemEncoded *Scope:* [class ara::crypto::Serializable](#page-314-4)

*Kind:* variable

*Scope:* [class ara::crypto::Serializable](#page-314-4)

2;

c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02302\)](#page-32-1)*

3;

c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Header file:* #include "ara/crypto/common/serializable.h" *Description:* Export PEM-encoded value of an object.

*Header file:* #include "ara/crypto/common/serializable.h" *Description:* Export DER-encoded value of an object.

*Kind:* variable

*Scope:* [class ara::crypto::Serializable](#page-314-4)

*Description:* Default serialization format.

c*[\(RS\\_CRYPTO\\_02004,](#page-18-0) [RS\\_CRYPTO\\_02302\)](#page-32-1)*

*Header file:* #include "ara/crypto/common/serializable.h"

*Syntax:* static const FormatId ara::crypto::Serializable::kFormatDefault = 0;

*Syntax:* static const FormatId ara::crypto::Serializable::kFormatDerEncoded =

*Syntax:* static const FormatId ara::crypto::Serializable::kFormatPemEncoded =

*Syntax:* static const FormatId ara::crypto::Serializable::kFormatRawValueOnly =

342 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* variable *Symbol:* kFormatDefault

<span id="page-342-0"></span>**[SWS\_CRYPT\_10412]**{DRAFT} d

*Scope:* [struct ara::crypto::Uuid](#page-312-4)

*Description:* Less significant QWORD.

<span id="page-342-1"></span>**[SWS\_CRYPT\_10413]**{DRAFT} d

*Scope:* [struct ara::crypto::Uuid](#page-312-4)

*Description:* Most significant QWORD.

*Header file:* #include "ara/crypto/common/uuid.h"

*Header file:* #include "ara/crypto/common/uuid.h"

*Syntax:* std::uint64\_t ara::crypto::Uuid::mQwordLs = 0u;

*Syntax:* std::uint64\_t ara::crypto::Uuid::mQwordMs = 0u;

343 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Kind:* variable *Symbol:* mQwordLs

*Type:* std::uint64\_t

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

c*[\(RS\\_CRYPTO\\_02005\)](#page-20-0)*

*Kind:* variable *Symbol:* mQwordMs

*Type:* std::uint64\_t

<span id="page-343-0"></span>**9 Service Interfaces**

No content defined.

<span id="page-343-1"></span>**9.1 Type definitions**

No types are defined for service interfaces.

<span id="page-343-2"></span>**9.2 Provided Service Interfaces**

<span id="page-343-3"></span>**9.3 Required Service Interfaces**

344 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

No service interfaces are provided.

No service interfaces are required.

<span id="page-343-4"></span>**9.4 Application Errors**

No application errors are defined.

<span id="page-344-0"></span>**A Mentioned Manifest Elements**

*Class* **AdaptiveApplicationSwComponentType**

*Attribute Type Mult. Kind Note*

Chapter is generated.

*Aggregated by* ARPackage.element

internalBehavior AdaptiveSwcInternal Behavior

*Class* **CryptoCertificate**

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Note* This meta-class represents the ability to support the formal modeling of application software on the

**Tags:**atp.recommendedPackage=AdaptiveApplicationSwComponentTypes *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

adaptive platform.

**Tags:**

<span id="page-344-3"></span>**Table A.1: AdaptiveApplicationSwComponentType**

isPrivate Boolean 0..1 attr This attribute controls the possibility to access the content

<span id="page-344-1"></span>**Table A.2: CryptoCertificate**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

345 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

X509 Provider.

*CryptoInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-349-1)*, *Referrable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to model a cryptographic certificate.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CryptoDesign *Note* This meta-class provides the ability to define a PortInterface for a CryptoCertificate.

atp.recommendedPackage=CryptoInterfaces

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Aggregated by* CryptoModuleInstantiation.cryptoCertificate

*Class* **CryptoCertificateInterface**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=candidate

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

<span id="page-344-2"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalBehavior.shortName, internal

of the CryptoCertificateSlot by Find() interfaces of the

AdaptiveApplicationSwComponentType for the AUTOSAR

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*, *SwComponentType*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

of the CryptoCertificateSlot by Find() interfaces of the

write-access to the CryptoCertificate (True) or only

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

provided and larger then 0. **Tags:**atp.Status=candidate

contains "Undefined" then mSlotCapacity must be

4

isPrivate Boolean 0..1 attr This attribute controls the possibility to access the content

**Table A.3: CryptoCertificateInterface**

writeAccess Boolean 0..1 attr This attribute defines whether the application has

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a mapping between a CryptoKeySlot and a Crypto

cryptoKeySlot [CryptoKeySlot](#page-345-0) 0..2 ref This reference represents the mapped cryptoKeySlot. **Table A.4: CryptoCertificateToCryptoKeySlotMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

X509 Provider.

<span id="page-345-0"></span>[CryptoCertificate](#page-344-3) 0..1 ref This reference represents the mapped cryptoCertificate.

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

5

346 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

**Tags:**atp.Status=candidate

<span id="page-345-1"></span>read-access (False). **Tags:**atp.Status=candidate

*Class* **CryptoCertificateInterface**

*Class* **CryptoCertificateToCryptoKeySlotMapping**

*Aggregated by* CryptoModuleInstantiation.certificateToKeySlotMapping *Attribute Type Mult. Kind Note*

**Tags:**atp.ManifestKind=MachineManifest *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

Certificate.

*Base ARObject*

*Class* **CryptoKeySlot**

*Aggregated by* [CryptoProvider](#page-347-0)[.keySlot](#page-347-2)

crypto Certificate

allocateShadow

cryptoObject Type

Copy

4

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

<span id="page-346-0"></span>**Table A.5: CryptoKeySlot**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

*CryptoInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-349-1)*, *Referrable*

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

**Tags:**atp.Status=candidate

of cryptography for Adaptive Platform.

contains "Undefined" then mSlotCapacity must be

**Tags:**atp.Status=candidate

provided and larger then 0 **Tags:**atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=candidate

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

5

347 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CryptoDesign *Note* This meta-class provides the ability to define a PortInterface for Crypto Key Slots.

atp.recommendedPackage=CryptoInterfaces

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=candidate

**Tags:**atp.Status=candidate

Type and cryptoAlgId.

**Tags:**atp.Status=candidate

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

*Class* **CryptoKeySlot**

slotType CryptoKeySlotType Enum

*Class* **CryptoKeySlotInterface**

**Tags:**

*Aggregated by* ARPackage.element

allocateShadow

cryptoObject Type

keySlotAllowed Modification

Copy

atp.Status=candidate

CryptoKeySlotAllowed

Modification

*Attribute Type Mult. Kind Note*

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

keySlotAllowed Modification

keySlotContent AllowedUsage

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

**InstanceRef implemented by:**RPortPrototypeIn

ExecutableInstanceRef

for the mapping.

Documentation 0..1 ref Documentation of the CryptoProvider that describes the

implemented cryptographic primitives.

**Tags:**atp.Splitkey=keySlot.shortName

allocated by the CryptoProvider. **Stereotypes:** atpSplitable

**Tags:**atp.Status=candidate

Type and cryptoAlgId. **Tags:**atp.Status=candidate

<span id="page-347-1"></span>**Tags:**atp.Status=candidate

4

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

**Table A.6: CryptoKeySlotInterface**

*Note* This meta-class represents the ability to define a mapping between a CryptoKeySlot on deployment level

keySlot [CryptoKeySlot](#page-345-0) 0..1 ref This reference represents the mapped CryptoKeySlot. portPrototype [RPortPrototype](#page-350-0) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-349-0) 0..1 ref This reference represents the process required as context

<span id="page-347-0"></span>**Table A.7: CryptoKeySlotToPortPrototypeMapping**

*Note* CryptoProvider implements cryptographic primitives (algorithms) supported by the stack. Implementation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

<span id="page-347-2"></span>keySlot [CryptoKeySlot](#page-345-0) \* aggr This aggregation represents the key slots that are

**Table A.8: CryptoProvider**

348 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

of this component may be software or hardware based (HSM/TPM).

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

**Tags:**atp.recommendedPackage=CryptoKeySlotToPortPrototypeMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

to a given PortPrototype that is typed by a CryptoKeySlotInterface.

*Element*, *Referrable*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Aggregated by* CryptoModuleInstantiation.cryptoProvider

*Class* **CryptoKeySlotInterface**

slotType CryptoKeySlotType Enum

*Aggregated by* ARPackage.element

*Class* **CryptoProvider**

cryptoProvider Documentation CryptoKeySlotContent AllowedUsage

*Class* **CryptoKeySlotToPortPrototypeMapping**

keySlotContent AllowedUsage

*Class* **CryptoProviderInterface**

<span id="page-348-0"></span>**Tags:**

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

*Class* **CryptoServiceCertificate**

*Aggregated by* ARPackage.element

format CryptoCertificateFormat Enum

> [CryptoService](#page-348-2) [Certificate](#page-348-2)

algorithmFamily CryptoCertificate

maximum Length

nextHigher Certificate

*Element*, *Referrable*

AlgorithmFamilyEnum

*Attribute Type Mult. Kind Note*

atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Class* **CryptoProviderToPortPrototypeMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CryptoDesign *Note* This meta-class provides the ability to define a PortInterface for a CryptoProvider.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-348-1"></span>**Table A.9: CryptoProviderInterface**

*Note* This meta-class represents the ability to define a mapping between a CryptoProvider on deployment level

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

**Tags:**atp.recommendedPackage=CryptoProviderToPortPrototypeMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

cryptoProvider [CryptoProvider](#page-347-0) 0..1 ref This reference represents the mapped cryptoProvider. portPrototype [RPortPrototype](#page-350-0) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-349-0) 0..1 ref This reference represents the process required as context

<span id="page-348-2"></span>**Table A.10: CryptoProviderToPortPrototypeMapping**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

PositiveInteger 0..1 attr This attribute represents the ability to define the

5

349 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

certificate chain.

**InstanceRef implemented by:**RPortPrototypeIn

ExecutableInstanceRef

0..1 attr This attribute represents a description of the family of

0..1 attr This attribute can be used to provide information about the format used to create the certificate

0..1 ref The reference identifies the next higher certificate in the

maximum length of the certificate in bytes.

crypto algorithm used to generate public key and signature of the cryptographic certificate.

for the mapping.

to a given PortPrototype that is typed by a CryptoProviderInterface.

*Element*, *Referrable*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class represents the ability to model a cryptographic certificate. **Tags:**atp.recommendedPackage=CryptoServiceCertificates

*CryptoInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-349-1)*, *Referrable*

atp.recommendedPackage=CryptoInterfaces

hosts multiple servers (on the same port), each of them

If the client sends the SNI to the Server in the client hello, the server looks the SNI up in its certificate list and uses

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

4

<span id="page-349-1"></span>**Table A.11: CryptoServiceCertificate**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

EventReportInterface, ServiceInterface, *StateManagementPortInterface*, TriggerInterface

**Table A.12: PortInterface**

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, LogAndTrace Interface, ModeSwitchInterface, *PersistencyInterface*, *PlatformHealthManagementInterface*, Security

SymbolProps \* aggr This represents the SymbolProps used for the definition

**Tags:**

atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=namespace.shortName

String 0..1 attr Server Name Indication (SNI) is needed if the IP address

using a different certificate.

the certificate identified by the SNI.

*Class* **CryptoServiceCertificate**

*Class PortInterface* (abstract)

*Aggregated by* ARPackage.element

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-349-0"></span>**Tags:**atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable Executable \* ref Reference to executable that is executed in the process.

5

350 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadablePackageElement*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

process is affiliated with.

restarted if the start fails.

serverName Identification

namespace (ordered)

4

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-350-0"></span>**Table A.13: Process**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

[PortInterface](#page-349-1) 0..1 tref The interface that this port requires.

**Table A.14: RPortPrototype**

351 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

**Tags:**

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

**Stereotypes:** isOfType

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

that can be reported by the enclosing SoftwareCluster.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

*Class* **Process**

ModeDeclarationGroup

StateDependentStartup

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *PortPrototype*, *Referrable*

Prototype

Config

*Class* **RPortPrototype**

processState Machine

stateDependent StartupConfig

required Interface

<span id="page-351-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between [Functional Clusters](#page-8-0) (on platform-level only), to allow efficient implementations,

This chapter provides informative guidelines how the interaction between [Functional](#page-8-0) [Clusters](#page-8-0) looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-113-0) and [9\)](#page-343-0) can

The goal is to provide a clear understanding of [Functional Cluster](#page-8-0) boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different [Functional Clusters](#page-8-0) and supports parallel implementation of different [Functional Clusters](#page-8-0). Details of the interfaces are up to the platform provider. Additional interfaces, parameters and return values can be

352 of 352 Document ID 883: AUTOSAR\_SWS\_Cryptography

which might depend e.g. on the used Operating System.

also be used for interaction between [Functional Clusters](#page-8-0).

<span id="page-351-1"></span>**B.1 Overview**

added.

<span id="page-351-2"></span>**B.2 Interface Tables**

No content defined.