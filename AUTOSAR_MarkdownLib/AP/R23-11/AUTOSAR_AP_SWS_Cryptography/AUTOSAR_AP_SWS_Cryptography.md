**Document Title** Specification of Cryptography

**Document Change History**

clusters

• Updated:

• Updated API:

5

1 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_40981\]](#page-284-0) [\[SWS\\_CRYPT\\_20746\]](#page-134-0) [\[SWS\\_CRYPT\\_21115\]](#page-159-0) [\[SWS\\_CRYPT\\_21312\]](#page-163-0) [\[SWS\\_CRYPT\\_22711\]](#page-185-0) [\[SWS\\_CRYPT\\_23012\]](#page-189-0)

5

• Added:

• Improved Crypto API Functional specification in Chapter 7

• Improved Chapter 8. API specification

• Added initial version from Chapter 5. Dependencies to other functional

[\[SWS\\_CRYPT\\_40984\]](#page-70-0) [\[SWS\\_CRYPT\\_40985\]](#page-79-0)

[\[SWS\\_CRYPT\\_00502\]](#page-46-0) [\[SWS\\_CRYPT\\_00503\]](#page-46-1) [\[SWS\\_CRYPT\\_40983\]](#page-47-0) [\[SWS\\_CRYPT\\_01820\]](#page-66-0) [\[SWS\\_CRYPT\\_01821\]](#page-67-0) [\[SWS\\_CRYPT\\_00919\]](#page-52-0) [\[SWS\\_CRYPT\\_03303\]](#page-78-0) [\[SWS\\_CRYPT\\_03305\]](#page-78-1) [\[SWS\\_CRYPT\\_04204\]](#page-82-0) [\[SWS\\_CRYPT\\_01821\]](#page-67-0) [\[SWS\\_CRYPT\\_00919\]](#page-52-0)

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 883

4

• Reworked SWS items in chapter 7 to

• Improved traceability between chapters

• Rewrote the document to align with

• Update of Crypto API according to

• "Direct" prefix of Crypto API is removed,

• All bugs found after R18-03 are fixed

• Crypto API is converted for usage of

• Crypto API is converted for support of the "Exception-less" approach

• Detalization of Crypto API specification

• Removed crypto API introduced in

• Crypto API introduced at previous release is renamed to Modeled API,

• Added specification of additional Direct

[\[SWS\\_CRYPT\\_23013\]](#page-190-0) [\[SWS\\_CRYPT\\_23014\]](#page-189-1)

• Editorial changes

improve testability

AUTOSAR standard

WG-SEC feedback

because now it is single

basic ara::core types

is extended

release 17-10

• Initial release

2 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

chapter 7 is updated

Crypto API (chapter 9)

7 and 8

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-03-29 R19-03

2018-08-20 R18-10

2018-03-29 R18-03

2017-10-27 R17-10

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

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

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-28-0) 29

[7.1 Functional Cluster Lifecycle](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.1 Startup](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.2 Shutdown](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2 Architectural concepts](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.1 Integration with Identity and Access Management](#page-31-0) . . . . . . 32 [7.2.2 Integration into AUTOSAR](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [7.2.3 Application level](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.4 System service level](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [7.2.5 Bridging domains: the IOInterface](#page-36-1) . . . . . . . . . . . . . . . 37 [7.3 Crypto API structure](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.4 Crypto API elements](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.4.1 Crypto Provider](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.4.1.1 Random Number Generator \(RNG\)](#page-45-0) . . . . . . . . . . 46 [7.4.1.2 Key Derivation Function \(KDF\)](#page-47-1) . . . . . . . . . . . . 48 [7.4.1.3 Hashing](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.4.1.4 Message Authentication Code \(MAC\)](#page-52-1) . . . . . . . . . 53 [7.4.1.5 Symmetric encryption](#page-56-0) . . . . . . . . . . . . . . . . . 57 [7.4.1.6 Authenticated Encryption](#page-62-0) . . . . . . . . . . . . . . . 63 [7.4.1.7 Key Wrapping](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . 64 [7.4.1.8 Digital signatures](#page-66-1) . . . . . . . . . . . . . . . . . . . . 67 [7.4.1.9 Asymmetric encryption](#page-70-1) . . . . . . . . . . . . . . . . . 71 [7.4.1.10 Key Encapsulation Mechanism \(KEM\)](#page-72-0) . . . . . . . . 73

[7.4.1.11 Key Exchange Protocol, Key Exchange Mechanism,](#page-76-0)

4 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[and Key Exchange Scheme](#page-76-0) . . . . . . . . . . . . . . 77

[5.1 Provided Interfaces](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 Required Interfaces](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Further applicable specification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Constraints](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Assumptions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.3 Known limitations](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.4 Applicability to car domains](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[7.4.1.12 Identification of cryptographic primitives and using one](#page-78-2) 79

[port, and Export\)](#page-79-1) . . . . . . . . . . . . . . . . . . . . 80

[7.4.1.13 Support on internal elements \(Loading, Update, Im-](#page-79-1)

[7.4.2 Key Storage Provider](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . 86 [7.4.2.1 Serializable interface](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [7.4.2.2 Exporting and Importing of Key Material](#page-87-1) . . . . . . . 88 [7.4.3 Certificate handling \(X.509 Provider\)](#page-88-0) . . . . . . . . . . . . . . 89 [7.4.3.1 Certificate Signing Request](#page-91-0) . . . . . . . . . . . . . . 92 [7.4.3.2 Using Certificates](#page-92-0) . . . . . . . . . . . . . . . . . . . . 93 [7.4.3.3 Revocation of certificates](#page-96-0) . . . . . . . . . . . . . . . 97

[7.5 Cryptographic Primitives Naming Convention](#page-99-0) . . . . . . . . . . . . . . 100

[8.1 C++ language binding Crypto Provider](#page-102-1) . . . . . . . . . . . . . . . . . . 103 [8.2 C++ language binding Key Storage Provider](#page-228-0) . . . . . . . . . . . . . . . 229 [8.3 C++ language binding X509 Certificate Management Provider](#page-248-0) . . . . . 249 [8.4 API Common Data Types](#page-296-0) . . . . . . . . . . . . . . . . . . . . . . . . . 297 [8.5 API Reference](#page-302-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 303

[8 API specification](#page-102-0) 103

[9 Service Interfaces](#page-334-0) 335

[A Mentioned Manifest Elements](#page-335-0) 336

[B Interfaces to other Functional Clusters \(informative\)](#page-342-0) 343

[C Change history of AUTOSAR traceable items](#page-343-0) 344

5 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[C.1 Traceable item history of this document according to AUTOSAR Re-](#page-343-1)

[B.1 Overview](#page-342-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 343 [B.2 Interface Tables](#page-342-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 343

[lease R23-11](#page-343-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 344 [C.1.1 Added Specification Items in R23-11](#page-343-2) . . . . . . . . . . . . . . 344 [C.1.2 Changed Specification Items in R23-11](#page-343-3) . . . . . . . . . . . . 344 [C.1.3 Deleted Specification Items in R23-11](#page-344-0) . . . . . . . . . . . . . 345

[9.1 Type definitions](#page-334-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 335 [9.2 Provided Service Interfaces](#page-334-2) . . . . . . . . . . . . . . . . . . . . . . . . 335 [9.3 Required Service Interfaces](#page-334-3) . . . . . . . . . . . . . . . . . . . . . . . . 335 [9.4 Application Errors](#page-334-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 335

<span id="page-5-0"></span>**1 Introduction and functional overview**

and decryption for automotive services.

[toAPI](#page-8-1), which is part of the AUTOSAR Adaptive Platform Foundation.

implementations. The standardized interface is exposed by the [CryptoAPI](#page-8-1).

This specification describes the functionality and the configuration for the Adaptive AUTOSAR [Functional Cluster](#page-8-0) Cryptography ([FC Crypto](#page-7-0)) and its API ([Cryp-](#page-8-1)

The [FC Crypto](#page-7-0) offers applications and other Adaptive AUTOSAR [Functional](#page-8-0) [Clusters](#page-8-0) a standardized interface, which provides operations for cryptographic and related calculations. These operations include cryptographic operations, key management, and certificate handling. [FC Crypto](#page-7-0) manages the actual implementations of all operations, the configuration, and the brokering of operations from applications to

The [FC Crypto](#page-7-0) and its [CryptoAPI](#page-8-1) supports both public-key and symmetric-key cryptography. It allows applications to use mechanisms such as authentication, encryption,

6 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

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

7 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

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

8 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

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

<span id="page-8-16"></span>TPM The Trusted Platform Module is defined in [\[3\]](#page-10-4) and is a secure

<span id="page-8-2"></span>Adaptive Application An adaptive application is a part of application SW in the archi-

<span id="page-8-9"></span>Adaptive Platform Services Adaptive Platform Services are located below the ARA. They pro-

Asymmetric Key An asymmetric key describes a pair of two keys (public and pri-

<span id="page-8-11"></span>Block Cipher A symmetric encryption that encrypts plaintext blocks of fixed

<span id="page-8-15"></span>certificate serial number An integer value, unique within the issuing authority, which is un-

<span id="page-8-8"></span>Certificate Slot Secure storage of certificate material. Certificate slots define the

<span id="page-8-13"></span>certification path An ordered list of one or more public-key certificates, starting

<span id="page-8-12"></span><span id="page-8-1"></span>Ciphertext A ciphertext is an encrypted text, which is the result of encryption performed on plaintext. CryptoAPI The set of all interfaces that are provided by FC Crypto to con-

<span id="page-8-14"></span>Distinguished name is originally defined in X.501 [\[4\]](#page-10-5) as a representation of a directory

<span id="page-8-0"></span>from among a set of all objects. Functional Cluster The SW functionality of ARA is divided into functional clusters.

Instance Specifier Crypto provider can have more than one instance. To distinguish

<span id="page-8-7"></span>Key Slot Secure storage of key material. Key slots define the access to

9 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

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

<span id="page-9-11"></span>SecretSeed A secret value that is used as an initial value to start encryp-

<span id="page-9-6"></span>Stream Cipher A symmetric encryption that calculates cipher text out of stream-

<span id="page-9-3"></span>X.509 Provider Domain SW for X.509 certificates parsing, verification, storage

10 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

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

AUTOSAR\_FO\_TR\_Glossary

<https://www.itu.int/rec/T-REC-X.690>

<https://www.itu.int/rec/T-REC-X.501>

<span id="page-10-6"></span>[5] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-10-7"></span>[6] Explanation of Adaptive Platform Software Architecture

<span id="page-10-8"></span>[7] General Requirements specific to Adaptive Platform

Key Stransport Using Elliptic Curve Cryptography

AUTOSAR\_AP\_SWS\_Core

AUTOSAR\_AP\_RS\_General

<span id="page-10-9"></span>[8] Requirements on Cryptography

Number Generators (AIS)

[blob=publicationFile\[5\]](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen /AIS_20_Functionality_Classes_Evaluation_Methodology_DRNG_e.pdf? __blob=publicationFile[5])

arithm Cryptography

[2011+\(R2017\).pdf](https://webstore.ansi.org/preview-pages/ASCX9/preview_ANSI+X9.63-2011+(R2017).pdf)

<span id="page-10-14"></span>[13] Elliptic Curve Cryptography

AUTOSAR\_AP\_RS\_Cryptography

<span id="page-10-2"></span>[1] Glossary

Models

ing Rules (DER)

Part 1:Architecture <https://www.iso.org>

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-3"></span>[2] X.690 :Information technology - ASN.1 encoding rules:Specification of Basic Encoding Rules (BER), Canonical Encoding Rules (CER) and Distinguished Encod-

<span id="page-10-4"></span>[3] ISO/IEC 11889-1:2015 Information technology - Trusted platform module library -

<span id="page-10-5"></span>[4] X.501 :Information technology - Open Systems Interconnection - The Directory:

<span id="page-10-10"></span>[9] BSI:Functionality Classes and Evaluation Methodology for Deterministic Random

<span id="page-10-11"></span>[10] Recommendation for Pair-Wise Key-Establishment Schemes Using Discrete Log-

<https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-56Ar3.pdf>

<span id="page-10-12"></span>[11] Public Key Cryptography for the Financial Services Industry Key Agreement and

[https://webstore.ansi.org/preview-pages/ASCX9/preview\\_ANSI+X9.63-](https://webstore.ansi.org/preview-pages/ASCX9/preview_ANSI+X9.63-2011+(R2017).pdf)

<span id="page-10-13"></span>[12] Recommendation for Key Derivation Using Pseudorandom Functions (Revised) <https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-108.pdf>

11 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[/AIS\\_20\\_Functionality\\_Classes\\_Evaluation\\_Methodology\\_DRNG\\_e.pdf? \\_\\_](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen /AIS_20_Functionality_Classes_Evaluation_Methodology_DRNG_e.pdf? __blob=publicationFile[5])

[https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretat](https://www.bsi.bund.de/SharedDocs/Downloads/DE/BSI/Zertifizierung/Interpretationen /AIS_20_Functionality_Classes_Evaluation_Methodology_DRNG_e.pdf? __blob=publicationFile[5])ionen

<https://www.secg.org/sec1-v2.pdf>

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

anisms

<https://www.iso.org>

Syntax (CMS)

Syntax (CMS)

<https://www.iso.org>

<span id="page-11-5"></span>[19] TRIVIUM Specifications

Algorithms

niques - Message Authentication Codes (MAC)

<span id="page-11-1"></span>[15] HMAC:Keyed-Hashing for Message Authentication

Key Exchange version 02 (IKEv2) Protocol

<span id="page-11-0"></span>[14] ISO IEC 9797-3:2011 Amd 1:2020(en) Information technology - Security tech-

<span id="page-11-2"></span>[16] Updated Security Considerations the MD5 Message-Digest and the HMAC-MD5

<span id="page-11-3"></span>[17] Using Advanced Encryption Standard Counter Mode (AES-CTR) with the Internet

<span id="page-11-4"></span>[18] ChaCha20-Poly1305 Cipher Suites for Transport Layer Security (TLS)

<http://citeseerx.ist.psu.edu/viewdoc/summary?doi=10.1.1.59.9030>

<span id="page-11-6"></span>[20] PKCS #5:Password-Based Cryptography Specification Version 2.0

<span id="page-11-7"></span>[21] PKCS #5:Password-Based Cryptography Specification Version 2.1

<span id="page-11-10"></span><span id="page-11-9"></span>[23] Financial institution encryption of wholesale financial messages:X9.23

<span id="page-11-11"></span>[25] Advanced Encryption Standard (AES) Key Wrap with Padding Algorithm

<span id="page-11-12"></span>[26] ISO/IEC 9796-2:2010 Information technology - Security techniques - Digital signature schemes giving message recovery - Part 2:Integer factorization based mech-

<span id="page-11-13"></span>[27] Use of Elliptic Curve Cryptography (ECC) Algorithms in Cryptographic Message

<span id="page-11-14"></span>[28] Use of Elliptic Curve Cryptography (ECC) Algorithms in Cryptographic Message

12 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-11-8"></span>[22] PKCS #7:Cryptographic Message Syntax Version 1.5

[24] Advanced Encryption Standard (AES) Key Wrap Algorithm

<span id="page-12-0"></span>[29] IEEE P1363:A Standard for RSA, Diffie-Hellman, and Elliptic-Curve Cryptography

<span id="page-12-4"></span>[33] X.509 Internet Public Key Infrastructure Online Certificate Status Protocol - OCSP

<span id="page-12-6"></span>[35] Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List

<span id="page-12-10"></span>[39] Internet X.509 Public Key Infrastructure Certificate Request Message Format

<span id="page-12-12"></span>[41] Public-Key Cryptography Standards (PKCS) #8:Private-Key Information Syntax

<span id="page-12-14"></span>[43] X.680 :Information technology - Abstract Syntax Notation One (ASN.1):Specifica-

<span id="page-12-15"></span>[44] X.682 :Information technology - Abstract Syntax Notation One (ASN.1):Constraint

13 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-12-7"></span>[36] PKCS #10:Certification Request Syntax Specification Version 1.7

<span id="page-12-9"></span>[38] Internet X.509 Certificate Request Message Format

<span id="page-12-13"></span>[42] PKCS #12:Personal Information Exchange Syntax v1.1

(Abstract)

<span id="page-12-5"></span>[34] Standard X.509

(CRL) Profile

(CRMF)

<span id="page-12-1"></span>[30] New directions in cryptography

<span id="page-12-3"></span>[32] Guide for Internet Standards Writers <https://tools.ietf.org/html/rfc2360>

<https://rfc-editor.org/rfc/rfc6960.txt>

<https://rfc-editor.org/rfc/rfc5280.txt>

<https://tools.ietf.org/html/rfc2986>

<https://tools.ietf.org/html/rfc2511>

<https://tools.ietf.org/html/rfc4211>

Specification Version 1.2

tion of basic notation

specification

<span id="page-12-11"></span>[40] S/MIME Version 2 Message Specification <https://tools.ietf.org/html/rfc2311>

<https://rfc-editor.org/rfc/rfc5208.txt>

<https://tools.ietf.org/html/rfc7292>

<https://www.itu.int/rec/T-REC-X.680>

<https://www.itu.int/rec/T-REC-X.682>

<span id="page-12-8"></span>[37] The application/pkcs10 Media Type <https://tools.ietf.org/html/rfc5967>

<https://www.itu.int/rec/T-REC-X.509/en>

<https://ieeexplore.ieee.org/document/1055638>

AUTOSAR\_FO\_TR\_SecureHardwareExtensions

<span id="page-12-2"></span>[31] Specification of Secure Hardware Extensions

<span id="page-13-1"></span>[45] X.683 :Information technology - Abstract Syntax Notation One (ASN.1):Parame-

<span id="page-13-6"></span>[50] The Transport Layer Security (TLS) Multiple Certificate Status Request Extension

AUTOSAR provides a core specification [\[5,](#page-10-6) SWS AdaptivePlatformCore] which is also applicable for FC Crypto. The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification

14 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-13-2"></span>[46] Keying and Authentication for Routing Protocols (KARP) Design Guidelines

terization of ASN.1 specifications <https://www.itu.int/rec/T-REC-X.683>

<https://tools.ietf.org/html/rfc6518>

<https://tools.ietf.org/html/rfc8398>

<https://tools.ietf.org/html/rfc6066>

<https://tools.ietf.org/html/rfc6961>

<https://tools.ietf.org/html/rfc8446>

for implementation of FC Crypto.

<span id="page-13-0"></span>**3.2 Further applicable specification**

<span id="page-13-4"></span>[48] Internationalization Updates to RFC 5280 <https://tools.ietf.org/html/rfc8399>

<span id="page-13-3"></span>[47] Internationalized Email Addresses in X.509 Certificates

<span id="page-13-7"></span>[51] The Transport Layer Security (TLS) Protocol Version 1.3

<span id="page-13-5"></span>[49] Transport Layer Security (TLS) Extensions:Extension Definitions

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

15 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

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

16 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

and subject for extensions and changes.

• **Formats of certificate objects**

next release of this specification.

<span id="page-15-0"></span>**4.4 Applicability to car domains**

No restrictions to applicability.

<span id="page-16-0"></span>**5 Dependencies to other functional clusters**

[Interfaces"](#page-17-0) lists the interfaces required by Cryptography.

«aapFunctionalClust... Diagnostic Management daemon-based

required e.g., to access a certain key or to calculate a checksum.

<span id="page-16-3"></span>*Interface Functional Cluster Purpose*

Intrusion Detection System

Manager

«aapFunctionalCluster» Update and Configuration Management daemon-based

provided in [\[6\]](#page-10-7).

<span id="page-16-1"></span>**5.1 Provided Interfaces**

«aapFunctionalClust... Persistency

<span id="page-16-2"></span>daemon-based

CryptoStack

This chapter provides an overview of the dependencies to other Functional Clusters in the AUTOSAR Adaptive Platform. Section [5.1](#page-16-1) ["Provided Interfaces"](#page-16-1) lists the interfaces provided by Cryptography to other Functional Clusters. Section [5.2](#page-17-0) ["Required](#page-17-0)

A detailed technical architecture documentation of the AUTOSAR Adaptive Platform is

«aapFunctionalCluster» Vehicle Update and Configuration Management daemon-based

«aapAPI,aapNativeInterface» CryptoStack

«use» «use» «use» «use» «use» «use» «use»

«aapFunctionalCluster» Communication Management daemon-based

Communication Management This interface may be used e.g., to establish encrypted

Diagnostic Management This interface may be used e.g., to access keys for secure diagnostics.

Persistency This interface may be used to ensure confidentiality and

integrity of the persisted data.

connections and generate / verify checksums (MAC).

uses this interface to sign security events.

Adaptive Intrusion Detection System Manager

«aapFunctionalCluster» Raw Data Stream

> «aapFunctionalClust... Intrusion Detection System Manager daemon-based

«aapFunctionalCluster» Cryptography

**Figure 5.1: Interfaces provided by Cryptography to other Functional Clusters**

Figure [5.1](#page-16-2) shows interfaces assumed to be provided by Cryptography to other Functional Clusters within the AUTOSAR Adaptive Platform. [Table](#page-16-3) [5.1](#page-16-3) provides a list of interfaces assumed to be provided to other Functional Clusters within the AUTOSAR Adaptive Platform. Please note that for brevity only a placeholder interface CryptoStack is used instead of the many different standardized interfaces that would be

5

17 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

This interface may be used e.g., to verify the integrity and

This interface may be used e.g., to verify the integrity and

authenticity of Software Packages.

authenticity of Vehicle Packages.

4

**Table 5.1: Interfaces provided to other Functional Clusters**

[Table](#page-17-1) [5.2](#page-17-1) provides a list of interfaces assumed to be required from other Functional

**Table 5.2: Interfaces required from other Functional Clusters**

18 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Raw Data Stream This interface may be used to establish encrypted connections.

*Interface Functional Cluster Purpose*

Management

Management

Clusters within the AUTOSAR Adaptive Platform.

<span id="page-17-1"></span>*Functional Cluster Interface Purpose*

<span id="page-17-0"></span>**5.2 Required Interfaces**

No required interfaces

Update and Configuration

Vehicle Update and Configuration

<span id="page-18-0"></span>**6 Requirements Tracing**

<span id="page-18-6"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

<span id="page-18-2"></span>**[RS\_CRYPTO\_02001]** The Crypto Stack shall conceal

<span id="page-18-3"></span>**[RS\_CRYPTO\_02002]** The Crypto Stack shall conceal

<span id="page-18-4"></span>**[RS\_CRYPTO\_02003]** The Crypto Stack shall support

<span id="page-18-1"></span>**[RS\_CRYPTO\_02004]** The Crypto Stack shall support

artifacts

users

lifetime

The following tables reference the requirements specified in [\[7\]](#page-10-8) and [\[8\]](#page-10-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_CRYPT\\_19900\]](#page-304-0)

[\[SWS\\_CRYPT\\_20761\]](#page-131-1)

[\[SWS\\_CRYPT\\_24115\]](#page-213-0)

[\[SWS\\_CRYPT\\_24115\]](#page-213-0)

[\[SWS\\_CRYPT\\_20747\]](#page-132-0) [\[SWS\\_CRYPT\\_20748\]](#page-133-0) [\[SWS\\_CRYPT\\_20750\]](#page-131-0) [\[SWS\\_CRYPT\\_20751\]](#page-130-1) [\[SWS\\_CRYPT\\_20752\]](#page-134-1) [\[SWS\\_CRYPT\\_20753\]](#page-133-1) [\[SWS\\_CRYPT\\_20754\]](#page-136-0) [\[SWS\\_CRYPT\\_20755\]](#page-135-0) [\[SWS\\_CRYPT\\_20756\]](#page-137-0) [\[SWS\\_CRYPT\\_20757\]](#page-139-0) [\[SWS\\_CRYPT\\_20758\]](#page-132-1) [\[SWS\\_CRYPT\\_20760\]](#page-136-1)

[\[SWS\\_CRYPT\\_00007\]](#page-38-2) [\[SWS\\_CRYPT\\_20733\]](#page-146-0) [\[SWS\\_CRYPT\\_20762\]](#page-148-0) [\[SWS\\_CRYPT\\_20763\]](#page-147-0) [\[SWS\\_CRYPT\\_20764\]](#page-146-1) [\[SWS\\_CRYPT\\_20765\]](#page-147-1) [\[SWS\\_CRYPT\\_20810\]](#page-152-0) [\[SWS\\_CRYPT\\_21010\]](#page-155-0) [\[SWS\\_CRYPT\\_21313\]](#page-164-0) [\[SWS\\_CRYPT\\_21413\]](#page-168-0) [\[SWS\\_CRYPT\\_21525\]](#page-173-0) [\[SWS\\_CRYPT\\_21815\]](#page-176-0) [\[SWS\\_CRYPT\\_22118\]](#page-179-0) [\[SWS\\_CRYPT\\_22211\]](#page-184-0) [\[SWS\\_CRYPT\\_22913\]](#page-188-0) [\[SWS\\_CRYPT\\_23211\]](#page-193-0) [\[SWS\\_CRYPT\\_23515\]](#page-196-0) [\[SWS\\_CRYPT\\_23623\]](#page-204-0) [\[SWS\\_CRYPT\\_23710\]](#page-208-0) [\[SWS\\_CRYPT\\_23800\]](#page-111-0) [\[SWS\\_CRYPT\\_23911\]](#page-115-0) [\[SWS\\_CRYPT\\_24018\]](#page-210-0)

[\[SWS\\_CRYPT\\_00007\]](#page-38-2) [\[SWS\\_CRYPT\\_10305\]](#page-85-1) [\[SWS\\_CRYPT\\_20733\]](#page-146-0) [\[SWS\\_CRYPT\\_20762\]](#page-148-0) [\[SWS\\_CRYPT\\_20763\]](#page-147-0) [\[SWS\\_CRYPT\\_20764\]](#page-146-1) [\[SWS\\_CRYPT\\_20765\]](#page-147-1) [\[SWS\\_CRYPT\\_22500\]](#page-107-0)

[\[SWS\\_CRYPT\\_20512\]](#page-124-0) [\[SWS\\_CRYPT\\_20721\]](#page-142-0) [\[SWS\\_CRYPT\\_20722\]](#page-141-0) [\[SWS\\_CRYPT\\_20810\]](#page-152-0) [\[SWS\\_CRYPT\\_21010\]](#page-155-0) [\[SWS\\_CRYPT\\_21313\]](#page-164-0) [\[SWS\\_CRYPT\\_21413\]](#page-168-0) [\[SWS\\_CRYPT\\_21525\]](#page-173-0) [\[SWS\\_CRYPT\\_21815\]](#page-176-0) [\[SWS\\_CRYPT\\_22118\]](#page-179-0) [\[SWS\\_CRYPT\\_22211\]](#page-184-0) [\[SWS\\_CRYPT\\_22913\]](#page-188-0) [\[SWS\\_CRYPT\\_23211\]](#page-193-0) [\[SWS\\_CRYPT\\_23515\]](#page-196-0) [\[SWS\\_CRYPT\\_23623\]](#page-204-0) [\[SWS\\_CRYPT\\_23710\]](#page-208-0) [\[SWS\\_CRYPT\\_23911\]](#page-115-0) [\[SWS\\_CRYPT\\_24018\]](#page-210-0)

[\[SWS\\_CRYPT\\_00102\]](#page-28-4) [\[SWS\\_CRYPT\\_00103\]](#page-28-5) [\[SWS\\_CRYPT\\_04202\]](#page-81-0) [\[SWS\\_CRYPT\\_04203\]](#page-82-1) [\[SWS\\_CRYPT\\_04204\]](#page-82-0) [\[SWS\\_CRYPT\\_04205\]](#page-83-0) [\[SWS\\_CRYPT\\_04207\]](#page-84-0) [\[SWS\\_CRYPT\\_04208\]](#page-84-1) [\[SWS\\_CRYPT\\_04209\]](#page-84-2) [\[SWS\\_CRYPT\\_10000\]](#page-85-2) [\[SWS\\_CRYPT\\_10016\]](#page-296-1) [\[SWS\\_CRYPT\\_10018\]](#page-302-1) [\[SWS\\_CRYPT\\_10019\]](#page-300-0) [\[SWS\\_CRYPT\\_10031\]](#page-298-0) [\[SWS\\_CRYPT\\_10033\]](#page-297-0) [\[SWS\\_CRYPT\\_10701\]](#page-300-1) [\[SWS\\_CRYPT\\_10710\]](#page-320-0) [\[SWS\\_CRYPT\\_10750\]](#page-332-0) [\[SWS\\_CRYPT\\_10751\]](#page-333-0) [\[SWS\\_CRYPT\\_10752\]](#page-332-1) [\[SWS\\_CRYPT\\_10753\]](#page-333-1) [\[SWS\\_CRYPT\\_10800\]](#page-302-2) [\[SWS\\_CRYPT\\_10810\]](#page-308-0) [\[SWS\\_CRYPT\\_10811\]](#page-310-0) [\[SWS\\_CRYPT\\_10818\]](#page-311-0) [\[SWS\\_CRYPT\\_10821\]](#page-312-0) [\[SWS\\_CRYPT\\_10822\]](#page-310-1) [\[SWS\\_CRYPT\\_10823\]](#page-312-1) [\[SWS\\_CRYPT\\_10850\]](#page-303-0) [\[SWS\\_CRYPT\\_10851\]](#page-321-0) [\[SWS\\_CRYPT\\_10852\]](#page-300-2) [\[SWS\\_CRYPT\\_10853\]](#page-322-0) 5

requirement this means that this requirement is not fulfilled by this document.

<span id="page-18-5"></span>**[RS\_AP\_00144]** Availability of a named constructor. [\[SWS\\_CRYPT\\_20745\]](#page-130-0) [\[SWS\\_CRYPT\\_20746\]](#page-134-0)

**Requirement Description Satisfied by**

represent a rich and modern programming environment.

symmetric keys from the users

asymmetric private keys from the

management of non-persistent session/ephemeral keys during their

secure storage of cryptographic

5

19 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

4 [\[SWS\\_CRYPT\\_20517\]](#page-125-0) [\[SWS\\_CRYPT\\_30010\]](#page-243-0) [\[SWS\\_CRYPT\\_30011\]](#page-243-1) [\[SWS\\_CRYPT\\_30101\]](#page-243-2) [\[SWS\\_CRYPT\\_30110\]](#page-235-0) [\[SWS\\_CRYPT\\_30115\]](#page-235-1) [\[SWS\\_CRYPT\\_30123\]](#page-234-0) [\[SWS\\_CRYPT\\_30124\]](#page-234-1) [\[SWS\\_CRYPT\\_30125\]](#page-236-0) [\[SWS\\_CRYPT\\_30126\]](#page-237-0) [\[SWS\\_CRYPT\\_30200\]](#page-229-0) [\[SWS\\_CRYPT\\_30201\]](#page-244-0) [\[SWS\\_CRYPT\\_30202\]](#page-313-0) [\[SWS\\_CRYPT\\_30203\]](#page-313-1) [\[SWS\\_CRYPT\\_30204\]](#page-320-1) [\[SWS\\_CRYPT\\_30205\]](#page-321-1) [\[SWS\\_CRYPT\\_30206\]](#page-322-1) [\[SWS\\_CRYPT\\_30207\]](#page-322-2) [\[SWS\\_CRYPT\\_30209\]](#page-125-1) [\[SWS\\_CRYPT\\_30210\]](#page-240-0) [\[SWS\\_CRYPT\\_30211\]](#page-240-1) [\[SWS\\_CRYPT\\_30212\]](#page-127-0) [\[SWS\\_CRYPT\\_30213\]](#page-127-1) [\[SWS\\_CRYPT\\_30214\]](#page-120-0) [\[SWS\\_CRYPT\\_30215\]](#page-121-0) [\[SWS\\_CRYPT\\_30216\]](#page-149-0) [\[SWS\\_CRYPT\\_30217\]](#page-149-1) [\[SWS\\_CRYPT\\_30218\]](#page-158-0) [\[SWS\\_CRYPT\\_30219\]](#page-158-1) [\[SWS\\_CRYPT\\_30220\]](#page-233-0) [\[SWS\\_CRYPT\\_30221\]](#page-233-1) [\[SWS\\_CRYPT\\_30222\]](#page-237-1) [\[SWS\\_CRYPT\\_30223\]](#page-237-2) [\[SWS\\_CRYPT\\_30224\]](#page-240-2) [\[SWS\\_CRYPT\\_30225\]](#page-241-0) [\[SWS\\_CRYPT\\_30226\]](#page-278-0) [\[SWS\\_CRYPT\\_30227\]](#page-278-1) [\[SWS\\_CRYPT\\_30404\]](#page-231-0) [\[SWS\\_CRYPT\\_30406\]](#page-232-0) [\[SWS\\_CRYPT\\_30408\]](#page-230-0) [\[SWS\\_CRYPT\\_30409\]](#page-231-1) [\[SWS\\_CRYPT\\_40947\]](#page-80-0) [\[SWS\\_CRYPT\\_40948\]](#page-80-1) [\[SWS\\_CRYPT\\_40949\]](#page-80-2) [\[SWS\\_CRYPT\\_40950\]](#page-80-3) [\[SWS\\_CRYPT\\_40951\]](#page-80-4) [\[SWS\\_CRYPT\\_40952\]](#page-80-5) [\[SWS\\_CRYPT\\_40953\]](#page-80-6) [\[SWS\\_CRYPT\\_40954\]](#page-80-7) [\[SWS\\_CRYPT\\_40955\]](#page-81-1) [\[SWS\\_CRYPT\\_40956\]](#page-81-2) [\[SWS\\_CRYPT\\_40957\]](#page-81-3) [\[SWS\\_CRYPT\\_40959\]](#page-84-3) [\[SWS\\_CRYPT\\_40995\]](#page-313-2) [\[SWS\\_CRYPT\\_40996\]](#page-314-0) [\[SWS\\_CRYPT\\_40997\]](#page-321-2) [\[SWS\\_CRYPT\\_40998\]](#page-321-3) [\[SWS\\_CRYPT\\_40999\]](#page-322-3) [\[SWS\\_CRYPT\\_41000\]](#page-323-0) [\[SWS\\_CRYPT\\_41001\]](#page-126-0) [\[SWS\\_CRYPT\\_41002\]](#page-126-1) [\[SWS\\_CRYPT\\_41003\]](#page-121-1) [\[SWS\\_CRYPT\\_41004\]](#page-121-2) [\[SWS\\_CRYPT\\_41005\]](#page-150-0) [\[SWS\\_CRYPT\\_41006\]](#page-150-1) [\[SWS\\_CRYPT\\_41007\]](#page-158-2) [\[SWS\\_CRYPT\\_41008\]](#page-159-1) [\[SWS\\_CRYPT\\_41009\]](#page-233-2) [\[SWS\\_CRYPT\\_41010\]](#page-234-2) [\[SWS\\_CRYPT\\_41011\]](#page-238-0) [\[SWS\\_CRYPT\\_41012\]](#page-238-1) [\[SWS\\_CRYPT\\_41013\]](#page-278-2) [\[SWS\\_CRYPT\\_41014\]](#page-278-3) [\[SWS\\_CRYPT\\_41015\]](#page-241-1) [\[SWS\\_CRYPT\\_41016\]](#page-241-2) [\[SWS\\_CRYPT\\_41017\]](#page-127-2)

[\[SWS\\_CRYPT\\_41018\]](#page-128-0)

[\[SWS\\_CRYPT\\_10100\]](#page-297-1) [\[SWS\\_CRYPT\\_10150\]](#page-314-1) [\[SWS\\_CRYPT\\_10151\]](#page-314-2) [\[SWS\\_CRYPT\\_10152\]](#page-315-0) [\[SWS\\_CRYPT\\_10153\]](#page-315-1) [\[SWS\\_CRYPT\\_10154\]](#page-315-2) [\[SWS\\_CRYPT\\_10155\]](#page-316-0) [\[SWS\\_CRYPT\\_10306\]](#page-85-3) [\[SWS\\_CRYPT\\_10400\]](#page-301-0) [\[SWS\\_CRYPT\\_10411\]](#page-323-1) [\[SWS\\_CRYPT\\_10412\]](#page-333-2) [\[SWS\\_CRYPT\\_10413\]](#page-333-3) [\[SWS\\_CRYPT\\_10808\]](#page-126-2) [\[SWS\\_CRYPT\\_20500\]](#page-103-0) [\[SWS\\_CRYPT\\_20501\]](#page-218-0) [\[SWS\\_CRYPT\\_20502\]](#page-217-0) [\[SWS\\_CRYPT\\_20503\]](#page-122-0) [\[SWS\\_CRYPT\\_20504\]](#page-217-1) [\[SWS\\_CRYPT\\_20505\]](#page-122-1) [\[SWS\\_CRYPT\\_20506\]](#page-226-0) [\[SWS\\_CRYPT\\_20507\]](#page-226-1) [\[SWS\\_CRYPT\\_20513\]](#page-124-1) [\[SWS\\_CRYPT\\_20514\]](#page-123-0) [\[SWS\\_CRYPT\\_20515\]](#page-123-1) [\[SWS\\_CRYPT\\_20518\]](#page-122-2) [\[SWS\\_CRYPT\\_20600\]](#page-103-1) [\[SWS\\_CRYPT\\_20641\]](#page-218-1) [\[SWS\\_CRYPT\\_20643\]](#page-218-2) [\[SWS\\_CRYPT\\_20644\]](#page-218-3) [\[SWS\\_CRYPT\\_20703\]](#page-219-0) [\[SWS\\_CRYPT\\_20724\]](#page-144-0) [\[SWS\\_CRYPT\\_20725\]](#page-143-0) [\[SWS\\_CRYPT\\_20726\]](#page-128-1) [\[SWS\\_CRYPT\\_20727\]](#page-128-2) [\[SWS\\_CRYPT\\_20733\]](#page-146-0) [\[SWS\\_CRYPT\\_20760\]](#page-136-1) [\[SWS\\_CRYPT\\_20761\]](#page-131-1) [\[SWS\\_CRYPT\\_30500\]](#page-241-3)

4

**Requirement Description Satisfied by**

<span id="page-19-0"></span>**[RS\_CRYPTO\_02005]** The Crypto Stack shall support

objects

unique identification of cryptographic

5

20 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_04213\]](#page-81-4) [\[SWS\\_CRYPT\\_10100\]](#page-297-1) [\[SWS\\_CRYPT\\_10101\]](#page-228-1) [\[SWS\\_CRYPT\\_10102\]](#page-331-0) [\[SWS\\_CRYPT\\_10111\]](#page-307-0) [\[SWS\\_CRYPT\\_10112\]](#page-307-1) [\[SWS\\_CRYPT\\_10113\]](#page-307-2) [\[SWS\\_CRYPT\\_10114\]](#page-308-1) [\[SWS\\_CRYPT\\_10115\]](#page-308-2) [\[SWS\\_CRYPT\\_20102\]](#page-112-0) [\[SWS\\_CRYPT\\_20703\]](#page-219-0) [\[SWS\\_CRYPT\\_20724\]](#page-144-0) [\[SWS\\_CRYPT\\_20725\]](#page-143-0) [\[SWS\\_CRYPT\\_20726\]](#page-128-1) [\[SWS\\_CRYPT\\_20727\]](#page-128-2) [\[SWS\\_CRYPT\\_20733\]](#page-146-0) [\[SWS\\_CRYPT\\_20760\]](#page-136-1) [\[SWS\\_CRYPT\\_20761\]](#page-131-1) [\[SWS\\_CRYPT\\_20802\]](#page-150-2) [\[SWS\\_CRYPT\\_21002\]](#page-154-0) [\[SWS\\_CRYPT\\_21102\]](#page-159-2) [\[SWS\\_CRYPT\\_21302\]](#page-164-1) [\[SWS\\_CRYPT\\_21402\]](#page-167-0) [\[SWS\\_CRYPT\\_21517\]](#page-171-0) [\[SWS\\_CRYPT\\_21802\]](#page-174-0) [\[SWS\\_CRYPT\\_22102\]](#page-178-0) [\[SWS\\_CRYPT\\_22210\]](#page-182-0) [\[SWS\\_CRYPT\\_22902\]](#page-186-0) [\[SWS\\_CRYPT\\_23210\]](#page-191-0) [\[SWS\\_CRYPT\\_23510\]](#page-195-0) [\[SWS\\_CRYPT\\_23602\]](#page-200-0) [\[SWS\\_CRYPT\\_23702\]](#page-206-0) [\[SWS\\_CRYPT\\_24002\]](#page-209-0) [\[SWS\\_CRYPT\\_24102\]](#page-212-0)

[\[SWS\\_CRYPT\\_00102\]](#page-28-4) [\[SWS\\_CRYPT\\_10401\]](#page-88-1) [\[SWS\\_CRYPT\\_20723\]](#page-142-1) [\[SWS\\_CRYPT\\_21311\]](#page-163-1) [\[SWS\\_CRYPT\\_21411\]](#page-166-0) [\[SWS\\_CRYPT\\_21516\]](#page-170-0) [\[SWS\\_CRYPT\\_21810\]](#page-175-0) [\[SWS\\_CRYPT\\_23000\]](#page-108-0) [\[SWS\\_CRYPT\\_23001\]](#page-223-0) [\[SWS\\_CRYPT\\_23002\]](#page-223-1) [\[SWS\\_CRYPT\\_23003\]](#page-227-0) [\[SWS\\_CRYPT\\_23011\]](#page-188-1) [\[SWS\\_CRYPT\\_23012\]](#page-189-0) [\[SWS\\_CRYPT\\_23013\]](#page-190-0) [\[SWS\\_CRYPT\\_23014\]](#page-189-1) [\[SWS\\_CRYPT\\_23015\]](#page-190-1) [\[SWS\\_CRYPT\\_23016\]](#page-191-1) [\[SWS\\_CRYPT\\_24015\]](#page-211-0)

[\[SWS\\_CRYPT\\_10004\]](#page-86-0) [\[SWS\\_CRYPT\\_10819\]](#page-309-0) [\[SWS\\_CRYPT\\_20400\]](#page-102-2) [\[SWS\\_CRYPT\\_20401\]](#page-119-0) [\[SWS\\_CRYPT\\_20402\]](#page-217-2) [\[SWS\\_CRYPT\\_20411\]](#page-120-1) [\[SWS\\_CRYPT\\_21521\]](#page-172-0) [\[SWS\\_CRYPT\\_24800\]](#page-108-1) [\[SWS\\_CRYPT\\_24801\]](#page-223-2) [\[SWS\\_CRYPT\\_24811\]](#page-188-2)

[\[SWS\\_CRYPT\\_10003\]](#page-38-3) [\[SWS\\_CRYPT\\_10004\]](#page-86-0) [\[SWS\\_CRYPT\\_30208\]](#page-125-2) [\[SWS\\_CRYPT\\_30300\]](#page-242-0)

[\[SWS\\_CRYPT\\_00601\]](#page-39-0) [\[SWS\\_CRYPT\\_00603\]](#page-47-2) [\[SWS\\_CRYPT\\_00608\]](#page-48-0) [\[SWS\\_CRYPT\\_00609\]](#page-48-1) [\[SWS\\_CRYPT\\_00610\]](#page-48-2) [\[SWS\\_CRYPT\\_00611\]](#page-48-3) [\[SWS\\_CRYPT\\_03300\]](#page-76-1) [\[SWS\\_CRYPT\\_03311\]](#page-76-2) [\[SWS\\_CRYPT\\_20721\]](#page-142-0) [\[SWS\\_CRYPT\\_20722\]](#page-141-0) [\[SWS\\_CRYPT\\_40944\]](#page-48-4) [\[SWS\\_CRYPT\\_40945\]](#page-49-0) [\[SWS\\_CRYPT\\_40946\]](#page-49-1) [\[SWS\\_CRYPT\\_40962\]](#page-44-0)

[\[SWS\\_CRYPT\\_00102\]](#page-28-4) [\[SWS\\_CRYPT\\_03312\]](#page-76-3) [\[SWS\\_CRYPT\\_10014\]](#page-296-2) [\[SWS\\_CRYPT\\_20721\]](#page-142-0) [\[SWS\\_CRYPT\\_20722\]](#page-141-0) [\[SWS\\_CRYPT\\_21412\]](#page-165-0) [\[SWS\\_CRYPT\\_21512\]](#page-168-1) [\[SWS\\_CRYPT\\_21513\]](#page-169-0) [\[SWS\\_CRYPT\\_21515\]](#page-170-1) [\[SWS\\_CRYPT\\_21523\]](#page-173-1)

[\[SWS\\_CRYPT\\_03313\]](#page-76-4) [\[SWS\\_CRYPT\\_10402\]](#page-88-2) [\[SWS\\_CRYPT\\_20748\]](#page-133-0) [\[SWS\\_CRYPT\\_21500\]](#page-106-0) [\[SWS\\_CRYPT\\_21501\]](#page-221-0) [\[SWS\\_CRYPT\\_21519\]](#page-171-1) [\[SWS\\_CRYPT\\_21520\]](#page-171-2) [\[SWS\\_CRYPT\\_21522\]](#page-172-1)

[\[SWS\\_CRYPT\\_40958\]](#page-82-2)

[\[SWS\\_CRYPT\\_29046\]](#page-156-0)

[\[SWS\\_CRYPT\\_30405\]](#page-229-1)

[\[SWS\\_CRYPT\\_40969\]](#page-44-1)

[\[SWS\\_CRYPT\\_21813\]](#page-175-1)

4

**Requirement Description Satisfied by**

version control mechanism and distinguish "versions" and "origin sources" of cryptographic objects

means for secure handling of "secret

restrictions of the allowed usage scope for keys and "secret seeds"

separation of applications" access rights for each cryptographic object

interfaces to generate cryptographic keys for all supported primitives

from being used in incompatible or

primitives to derive cryptographic key material from a base key material

5

21 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-20-5"></span>**[RS\_CRYPTO\_02006]** The Crypto Stack shall support a

<span id="page-20-0"></span>**[RS\_CRYPTO\_02007]** The Crypto Stack shall provide

<span id="page-20-6"></span>**[RS\_CRYPTO\_02008]** The Crypto Stack shall support

<span id="page-20-2"></span>**[RS\_CRYPTO\_02009]** The Crypto stack shall support

slot

<span id="page-20-3"></span>**[RS\_CRYPTO\_02101]** The Crypto Stack shall provide

<span id="page-20-1"></span>**[RS\_CRYPTO\_02102]** The Crypto Stack shall prevent keys

<span id="page-20-4"></span>**[RS\_CRYPTO\_02103]** The Crypto Stack shall support

insecure ways

seeds"

[\[SWS\\_CRYPT\\_03301\]](#page-77-0) [\[SWS\\_CRYPT\\_20743\]](#page-138-0) [\[SWS\\_CRYPT\\_20752\]](#page-134-1) [\[SWS\\_CRYPT\\_20753\]](#page-133-1) [\[SWS\\_CRYPT\\_20758\]](#page-132-1) [\[SWS\\_CRYPT\\_21300\]](#page-105-0) [\[SWS\\_CRYPT\\_21301\]](#page-221-1) [\[SWS\\_CRYPT\\_21400\]](#page-106-1) [\[SWS\\_CRYPT\\_21401\]](#page-221-2) [\[SWS\\_CRYPT\\_21800\]](#page-106-2)

[\[SWS\\_CRYPT\\_03302\]](#page-77-1) [\[SWS\\_CRYPT\\_03303\]](#page-78-0) [\[SWS\\_CRYPT\\_03304\]](#page-78-3) [\[SWS\\_CRYPT\\_04200\]](#page-79-2) [\[SWS\\_CRYPT\\_10403\]](#page-88-3) [\[SWS\\_CRYPT\\_10700\]](#page-303-1) [\[SWS\\_CRYPT\\_20728\]](#page-140-0) [\[SWS\\_CRYPT\\_20729\]](#page-141-1) [\[SWS\\_CRYPT\\_20730\]](#page-145-0) [\[SWS\\_CRYPT\\_20731\]](#page-139-1)

[\[SWS\\_CRYPT\\_01501\]](#page-57-0) [\[SWS\\_CRYPT\\_01506\]](#page-57-1) [\[SWS\\_CRYPT\\_01508\]](#page-57-2) [\[SWS\\_CRYPT\\_01651\]](#page-58-0) [\[SWS\\_CRYPT\\_02123\]](#page-64-0) [\[SWS\\_CRYPT\\_10014\]](#page-296-2) [\[SWS\\_CRYPT\\_13000\]](#page-323-2) [\[SWS\\_CRYPT\\_13001\]](#page-324-0) [\[SWS\\_CRYPT\\_13002\]](#page-324-1) [\[SWS\\_CRYPT\\_13003\]](#page-324-2) [\[SWS\\_CRYPT\\_20710\]](#page-139-2) [\[SWS\\_CRYPT\\_20721\]](#page-142-0) [\[SWS\\_CRYPT\\_20722\]](#page-141-0) [\[SWS\\_CRYPT\\_21512\]](#page-168-1) [\[SWS\\_CRYPT\\_21513\]](#page-169-0) [\[SWS\\_CRYPT\\_21515\]](#page-170-1) [\[SWS\\_CRYPT\\_21523\]](#page-173-1) [\[SWS\\_CRYPT\\_40964\]](#page-41-0)

[\[SWS\\_CRYPT\\_20414\]](#page-115-1) [\[SWS\\_CRYPT\\_20721\]](#page-142-0) [\[SWS\\_CRYPT\\_20722\]](#page-141-0) [\[SWS\\_CRYPT\\_21314\]](#page-164-2) [\[SWS\\_CRYPT\\_21412\]](#page-165-0) [\[SWS\\_CRYPT\\_21414\]](#page-168-2) [\[SWS\\_CRYPT\\_21512\]](#page-168-1) [\[SWS\\_CRYPT\\_21513\]](#page-169-0) [\[SWS\\_CRYPT\\_21515\]](#page-170-1) [\[SWS\\_CRYPT\\_21523\]](#page-173-1) [\[SWS\\_CRYPT\\_21524\]](#page-170-2) [\[SWS\\_CRYPT\\_21813\]](#page-175-1) [\[SWS\\_CRYPT\\_21816\]](#page-176-1) [\[SWS\\_CRYPT\\_22120\]](#page-179-1) [\[SWS\\_CRYPT\\_22212\]](#page-183-0) [\[SWS\\_CRYPT\\_22511\]](#page-184-1) [\[SWS\\_CRYPT\\_23212\]](#page-193-1) [\[SWS\\_CRYPT\\_23516\]](#page-196-1) [\[SWS\\_CRYPT\\_23627\]](#page-203-0) [\[SWS\\_CRYPT\\_23712\]](#page-207-0) [\[SWS\\_CRYPT\\_24019\]](#page-210-1) [\[SWS\\_CRYPT\\_24116\]](#page-213-1)

[\[SWS\\_CRYPT\\_10017\]](#page-297-2) [\[SWS\\_CRYPT\\_10801\]](#page-301-1) [\[SWS\\_CRYPT\\_10802\]](#page-301-2) [\[SWS\\_CRYPT\\_10814\]](#page-312-2) [\[SWS\\_CRYPT\\_10815\]](#page-311-1) [\[SWS\\_CRYPT\\_10816\]](#page-311-2) [\[SWS\\_CRYPT\\_10817\]](#page-310-2) [\[SWS\\_CRYPT\\_20701\]](#page-219-1) [\[SWS\\_CRYPT\\_30099\]](#page-305-0) [\[SWS\\_CRYPT\\_30100\]](#page-228-2)

[\[SWS\\_CRYPT\\_00101\]](#page-28-6) [\[SWS\\_CRYPT\\_10812\]](#page-309-1) [\[SWS\\_CRYPT\\_10813\]](#page-309-2) [\[SWS\\_CRYPT\\_10818\]](#page-311-0) [\[SWS\\_CRYPT\\_30300\]](#page-242-0) [\[SWS\\_CRYPT\\_30301\]](#page-232-1) [\[SWS\\_CRYPT\\_30302\]](#page-242-1) [\[SWS\\_CRYPT\\_30305\]](#page-247-0) [\[SWS\\_CRYPT\\_30306\]](#page-245-0) [\[SWS\\_CRYPT\\_30307\]](#page-247-1) [\[SWS\\_CRYPT\\_30308\]](#page-248-1) [\[SWS\\_CRYPT\\_30309\]](#page-245-1) [\[SWS\\_CRYPT\\_30310\]](#page-246-0) [\[SWS\\_CRYPT\\_30311\]](#page-247-2) [\[SWS\\_CRYPT\\_30312\]](#page-246-1) [\[SWS\\_CRYPT\\_30313\]](#page-246-2) [\[SWS\\_CRYPT\\_30350\]](#page-238-2) [\[SWS\\_CRYPT\\_30351\]](#page-239-0)

[\[SWS\\_CRYPT\\_24000\]](#page-111-1)

[\[SWS\\_CRYPT\\_20732\]](#page-144-1)

[\[SWS\\_CRYPT\\_10004\]](#page-86-0)

[\[SWS\\_CRYPT\\_24414\]](#page-251-0)

[\[SWS\\_CRYPT\\_30407\]](#page-231-2)

5

22 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

4

**Requirement Description Satisfied by**

keys with another entity

primitive to exchange cryptographic

private keys shall be imported and exported in a secure format.

interfaces for secure processing of

algorithm specification in any key generation or derivation request

interfaces for management and usage of algorithm-specific domain

interfaces for a unified Machine-wide storage and retrieval of different

prototyping of application-exclusive

<span id="page-21-2"></span>**[RS\_CRYPTO\_02104]** The Crypto Stack shall support a

<span id="page-21-3"></span>**[RS\_CRYPTO\_02105]** Symmetric keys and asymmetric

<span id="page-21-4"></span>**[RS\_CRYPTO\_02106]** The Crypto Stack shall provide

<span id="page-21-5"></span>**[RS\_CRYPTO\_02108]** The Crypto Stack shall provide

<span id="page-21-6"></span>**[RS\_CRYPTO\_02109]** The Crypto Stack shall support

<span id="page-21-0"></span>**[RS\_CRYPTO\_02110]** The Crypto Stack shall support

crypto objects

key slot resources

parameters

passwords

<span id="page-21-1"></span>**[RS\_CRYPTO\_02107]** The Crypto Stack shall support the

[\[SWS\\_CRYPT\\_10015\]](#page-296-3) [\[SWS\\_CRYPT\\_13100\]](#page-330-0) [\[SWS\\_CRYPT\\_13101\]](#page-325-0) [\[SWS\\_CRYPT\\_13102\]](#page-324-3) [\[SWS\\_CRYPT\\_13103\]](#page-331-1) [\[SWS\\_CRYPT\\_13104\]](#page-331-2) [\[SWS\\_CRYPT\\_13105\]](#page-329-0) [\[SWS\\_CRYPT\\_13106\]](#page-329-1) [\[SWS\\_CRYPT\\_13107\]](#page-330-1) [\[SWS\\_CRYPT\\_13108\]](#page-328-0) [\[SWS\\_CRYPT\\_13109\]](#page-329-2) [\[SWS\\_CRYPT\\_13110\]](#page-330-2) [\[SWS\\_CRYPT\\_13111\]](#page-328-1) [\[SWS\\_CRYPT\\_13112\]](#page-325-1) [\[SWS\\_CRYPT\\_13113\]](#page-325-2) [\[SWS\\_CRYPT\\_13114\]](#page-328-2) [\[SWS\\_CRYPT\\_13115\]](#page-328-3) [\[SWS\\_CRYPT\\_13116\]](#page-327-0) [\[SWS\\_CRYPT\\_13117\]](#page-325-3) [\[SWS\\_CRYPT\\_13118\]](#page-326-0) [\[SWS\\_CRYPT\\_13119\]](#page-327-1) [\[SWS\\_CRYPT\\_13120\]](#page-327-2) [\[SWS\\_CRYPT\\_13121\]](#page-326-1) [\[SWS\\_CRYPT\\_13122\]](#page-326-2) [\[SWS\\_CRYPT\\_20721\]](#page-142-0) [\[SWS\\_CRYPT\\_20722\]](#page-141-0) [\[SWS\\_CRYPT\\_21512\]](#page-168-1) [\[SWS\\_CRYPT\\_21513\]](#page-169-0) [\[SWS\\_CRYPT\\_21515\]](#page-170-1) [\[SWS\\_CRYPT\\_21523\]](#page-173-1) [\[SWS\\_CRYPT\\_30500\]](#page-241-3) [\[SWS\\_CRYPT\\_30501\]](#page-245-2) [\[SWS\\_CRYPT\\_30503\]](#page-244-1) [\[SWS\\_CRYPT\\_30505\]](#page-244-2) [\[SWS\\_CRYPT\\_30506\]](#page-245-3) [\[SWS\\_CRYPT\\_30508\]](#page-244-3) [\[SWS\\_CRYPT\\_30510\]](#page-229-2) [\[SWS\\_CRYPT\\_30511\]](#page-242-2) [\[SWS\\_CRYPT\\_30550\]](#page-239-1) [\[SWS\\_CRYPT\\_30551\]](#page-239-2)

[\[SWS\\_CRYPT\\_04200\]](#page-79-2) [\[SWS\\_CRYPT\\_10200\]](#page-87-2) [\[SWS\\_CRYPT\\_10451\]](#page-316-1) [\[SWS\\_CRYPT\\_10452\]](#page-316-2) [\[SWS\\_CRYPT\\_10453\]](#page-317-0) [\[SWS\\_CRYPT\\_10454\]](#page-317-1) [\[SWS\\_CRYPT\\_10455\]](#page-318-0) [\[SWS\\_CRYPT\\_10456\]](#page-318-1) [\[SWS\\_CRYPT\\_10711\]](#page-320-2) [\[SWS\\_CRYPT\\_20005\]](#page-90-0) [\[SWS\\_CRYPT\\_20728\]](#page-140-0) [\[SWS\\_CRYPT\\_20729\]](#page-141-1) [\[SWS\\_CRYPT\\_20730\]](#page-145-0) [\[SWS\\_CRYPT\\_20731\]](#page-139-1)

[\[SWS\\_CRYPT\\_03305\]](#page-78-1) [\[SWS\\_CRYPT\\_20721\]](#page-142-0) [\[SWS\\_CRYPT\\_20722\]](#page-141-0) [\[SWS\\_CRYPT\\_21312\]](#page-163-0) [\[SWS\\_CRYPT\\_21315\]](#page-165-1) [\[SWS\\_CRYPT\\_21412\]](#page-165-0) [\[SWS\\_CRYPT\\_21515\]](#page-170-1) [\[SWS\\_CRYPT\\_21523\]](#page-173-1) [\[SWS\\_CRYPT\\_21813\]](#page-175-1) [\[SWS\\_CRYPT\\_22511\]](#page-184-1)

[\[SWS\\_CRYPT\\_01501\]](#page-57-0) [\[SWS\\_CRYPT\\_01502\]](#page-56-1) [\[SWS\\_CRYPT\\_01503\]](#page-57-3) [\[SWS\\_CRYPT\\_01504\]](#page-58-1) [\[SWS\\_CRYPT\\_01506\]](#page-57-1) [\[SWS\\_CRYPT\\_01508\]](#page-57-2) [\[SWS\\_CRYPT\\_01651\]](#page-58-0) [\[SWS\\_CRYPT\\_01653\]](#page-59-0) [\[SWS\\_CRYPT\\_01654\]](#page-60-0) [\[SWS\\_CRYPT\\_01655\]](#page-60-1) [\[SWS\\_CRYPT\\_01656\]](#page-61-0) [\[SWS\\_CRYPT\\_01657\]](#page-61-1) [\[SWS\\_CRYPT\\_01658\]](#page-58-2) [\[SWS\\_CRYPT\\_01659\]](#page-59-1) [\[SWS\\_CRYPT\\_01660\]](#page-59-2) [\[SWS\\_CRYPT\\_01661\]](#page-59-3) [\[SWS\\_CRYPT\\_01662\]](#page-59-4) [\[SWS\\_CRYPT\\_02123\]](#page-64-0) [\[SWS\\_CRYPT\\_20742\]](#page-138-1) [\[SWS\\_CRYPT\\_20744\]](#page-137-1) [\[SWS\\_CRYPT\\_23600\]](#page-110-0) [\[SWS\\_CRYPT\\_23601\]](#page-225-0) [\[SWS\\_CRYPT\\_23700\]](#page-110-1) [\[SWS\\_CRYPT\\_23701\]](#page-225-1) [\[SWS\\_CRYPT\\_23716\]](#page-206-1) [\[SWS\\_CRYPT\\_23801\]](#page-225-2) [\[SWS\\_CRYPT\\_23802\]](#page-227-1) [\[SWS\\_CRYPT\\_24001\]](#page-225-3) [\[SWS\\_CRYPT\\_24011\]](#page-209-1) [\[SWS\\_CRYPT\\_24012\]](#page-209-2) [\[SWS\\_CRYPT\\_24013\]](#page-208-1) [\[SWS\\_CRYPT\\_24014\]](#page-212-1) [\[SWS\\_CRYPT\\_40963\]](#page-40-0) [\[SWS\\_CRYPT\\_40964\]](#page-41-0)

[\[SWS\\_CRYPT\\_40991\]](#page-330-3)

[\[SWS\\_CRYPT\\_20732\]](#page-144-1)

[\[SWS\\_CRYPT\\_04200\]](#page-79-2)

[\[SWS\\_CRYPT\\_24016\]](#page-210-2)

[\[SWS\\_CRYPT\\_30300\]](#page-242-0)

4

**Requirement Description Satisfied by**

applications a possibility to define usage restrictions of any new generated or derived key

export/import of a key value together

support control of the exportability

version control of key objects kept in

5

23 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

with its meta information

property of a key object

or derivation procedure

the Key Storage

assigning required domain parameters to a key in its generation

interfaces to use symmetric encryption and decryption primitives

<span id="page-22-4"></span>**[RS\_CRYPTO\_02111]** The Crypto Stack shall provide

<span id="page-22-2"></span>**[RS\_CRYPTO\_02112]** The Crypto Stack shall execute

<span id="page-22-3"></span>**[RS\_CRYPTO\_02113]** The Crypto Stack interfaces shall

<span id="page-22-1"></span>**[RS\_CRYPTO\_02115]** The Crypto Stack shall enforce

<span id="page-22-5"></span>**[RS\_CRYPTO\_02116]** The Crypto Stack shall support

<span id="page-22-0"></span>**[RS\_CRYPTO\_02201]** The Crypto Stack shall provide

[\[SWS\\_CRYPT\\_02700\]](#page-71-0) [\[SWS\\_CRYPT\\_02701\]](#page-71-1) [\[SWS\\_CRYPT\\_02702\]](#page-71-2) [\[SWS\\_CRYPT\\_02703\]](#page-72-1) [\[SWS\\_CRYPT\\_02704\]](#page-72-2) [\[SWS\\_CRYPT\\_02705\]](#page-72-3) [\[SWS\\_CRYPT\\_02706\]](#page-72-4) [\[SWS\\_CRYPT\\_02726\]](#page-72-5) [\[SWS\\_CRYPT\\_20750\]](#page-131-0) [\[SWS\\_CRYPT\\_20751\]](#page-130-1) [\[SWS\\_CRYPT\\_20754\]](#page-136-0) [\[SWS\\_CRYPT\\_20755\]](#page-135-0) [\[SWS\\_CRYPT\\_20800\]](#page-104-0) [\[SWS\\_CRYPT\\_20801\]](#page-219-2) [\[SWS\\_CRYPT\\_20811\]](#page-151-0) [\[SWS\\_CRYPT\\_20812\]](#page-151-1) [\[SWS\\_CRYPT\\_21000\]](#page-104-1) [\[SWS\\_CRYPT\\_21001\]](#page-220-0) [\[SWS\\_CRYPT\\_21011\]](#page-155-1) [\[SWS\\_CRYPT\\_21012\]](#page-154-1) [\[SWS\\_CRYPT\\_22200\]](#page-107-1) [\[SWS\\_CRYPT\\_22700\]](#page-107-2) [\[SWS\\_CRYPT\\_22701\]](#page-222-0) [\[SWS\\_CRYPT\\_22702\]](#page-226-2) [\[SWS\\_CRYPT\\_22711\]](#page-185-0) [\[SWS\\_CRYPT\\_22712\]](#page-185-1) [\[SWS\\_CRYPT\\_23200\]](#page-109-0) [\[SWS\\_CRYPT\\_23201\]](#page-224-0) [\[SWS\\_CRYPT\\_23215\]](#page-192-0) [\[SWS\\_CRYPT\\_40966\]](#page-42-0)

[\[SWS\\_CRYPT\\_01200\]](#page-40-1) [\[SWS\\_CRYPT\\_01201\]](#page-54-0) [\[SWS\\_CRYPT\\_01202\]](#page-53-0) [\[SWS\\_CRYPT\\_01203\]](#page-54-1) [\[SWS\\_CRYPT\\_01204\]](#page-54-2) [\[SWS\\_CRYPT\\_01207\]](#page-54-3) [\[SWS\\_CRYPT\\_01208\]](#page-55-0) [\[SWS\\_CRYPT\\_01209\]](#page-55-1) [\[SWS\\_CRYPT\\_01210\]](#page-55-2) [\[SWS\\_CRYPT\\_01211\]](#page-56-2) [\[SWS\\_CRYPT\\_01213\]](#page-56-3) [\[SWS\\_CRYPT\\_20319\]](#page-112-1) [\[SWS\\_CRYPT\\_20746\]](#page-134-0) [\[SWS\\_CRYPT\\_22100\]](#page-106-3) [\[SWS\\_CRYPT\\_22101\]](#page-222-1) [\[SWS\\_CRYPT\\_22115\]](#page-177-0) [\[SWS\\_CRYPT\\_22116\]](#page-178-1) [\[SWS\\_CRYPT\\_22119\]](#page-176-2) [\[SWS\\_CRYPT\\_23300\]](#page-109-1) [\[SWS\\_CRYPT\\_23301\]](#page-224-1) [\[SWS\\_CRYPT\\_23302\]](#page-227-2) [\[SWS\\_CRYPT\\_23311\]](#page-194-0) [\[SWS\\_CRYPT\\_40986\]](#page-55-3) [\[SWS\\_CRYPT\\_40987\]](#page-177-1)

[\[SWS\\_CRYPT\\_00902\]](#page-50-1) [\[SWS\\_CRYPT\\_02400\]](#page-41-1) [\[SWS\\_CRYPT\\_02408\]](#page-42-1) [\[SWS\\_CRYPT\\_02409\]](#page-42-2) [\[SWS\\_CRYPT\\_02410\]](#page-42-3) [\[SWS\\_CRYPT\\_02411\]](#page-66-2) [\[SWS\\_CRYPT\\_02412\]](#page-66-3) [\[SWS\\_CRYPT\\_02413\]](#page-66-4) [\[SWS\\_CRYPT\\_02414\]](#page-66-5) [\[SWS\\_CRYPT\\_02415\]](#page-68-0) [\[SWS\\_CRYPT\\_02416\]](#page-68-1) [\[SWS\\_CRYPT\\_02417\]](#page-68-2) [\[SWS\\_CRYPT\\_02418\]](#page-69-0) [\[SWS\\_CRYPT\\_02419\]](#page-69-1) [\[SWS\\_CRYPT\\_02420\]](#page-70-2) [\[SWS\\_CRYPT\\_02421\]](#page-69-2) [\[SWS\\_CRYPT\\_02422\]](#page-70-3) [\[SWS\\_CRYPT\\_20003\]](#page-89-0) [\[SWS\\_CRYPT\\_20319\]](#page-112-1) [\[SWS\\_CRYPT\\_20754\]](#page-136-0) [\[SWS\\_CRYPT\\_20755\]](#page-135-0) [\[SWS\\_CRYPT\\_20756\]](#page-137-0) [\[SWS\\_CRYPT\\_20757\]](#page-139-0) [\[SWS\\_CRYPT\\_22119\]](#page-176-2) [\[SWS\\_CRYPT\\_22200\]](#page-107-1) [\[SWS\\_CRYPT\\_22201\]](#page-222-2) [\[SWS\\_CRYPT\\_22215\]](#page-183-1) [\[SWS\\_CRYPT\\_23200\]](#page-109-0) [\[SWS\\_CRYPT\\_23201\]](#page-224-0) [\[SWS\\_CRYPT\\_23300\]](#page-109-1) [\[SWS\\_CRYPT\\_23301\]](#page-224-1) [\[SWS\\_CRYPT\\_23302\]](#page-227-2) [\[SWS\\_CRYPT\\_23311\]](#page-194-0) [\[SWS\\_CRYPT\\_23500\]](#page-110-2) [\[SWS\\_CRYPT\\_23501\]](#page-224-2) [\[SWS\\_CRYPT\\_23511\]](#page-196-2) [\[SWS\\_CRYPT\\_23512\]](#page-197-0) [\[SWS\\_CRYPT\\_23513\]](#page-198-0) [\[SWS\\_CRYPT\\_24100\]](#page-111-2) [\[SWS\\_CRYPT\\_24101\]](#page-216-0) [\[SWS\\_CRYPT\\_24111\]](#page-213-2) [\[SWS\\_CRYPT\\_24112\]](#page-214-0) [\[SWS\\_CRYPT\\_24113\]](#page-215-0) [\[SWS\\_CRYPT\\_24114\]](#page-215-1)

[\[SWS\\_CRYPT\\_40961\]](#page-43-0)

[\[SWS\\_CRYPT\\_40960\]](#page-40-2)

5

24 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_00901\]](#page-39-1) [\[SWS\\_CRYPT\\_00903\]](#page-50-2) [\[SWS\\_CRYPT\\_00905\]](#page-51-0) [\[SWS\\_CRYPT\\_00906\]](#page-52-2) [\[SWS\\_CRYPT\\_00907\]](#page-52-3) [\[SWS\\_CRYPT\\_00908\]](#page-50-3) [\[SWS\\_CRYPT\\_00909\]](#page-51-1) [\[SWS\\_CRYPT\\_00910\]](#page-52-4) [\[SWS\\_CRYPT\\_00919\]](#page-52-0) [\[SWS\\_CRYPT\\_20747\]](#page-132-0) [\[SWS\\_CRYPT\\_21100\]](#page-105-1) [\[SWS\\_CRYPT\\_21101\]](#page-220-1) [\[SWS\\_CRYPT\\_21115\]](#page-159-0) [\[SWS\\_CRYPT\\_21116\]](#page-160-0) [\[SWS\\_CRYPT\\_23300\]](#page-109-1) [\[SWS\\_CRYPT\\_23301\]](#page-224-1) [\[SWS\\_CRYPT\\_23302\]](#page-227-2) [\[SWS\\_CRYPT\\_23311\]](#page-194-0)

4

**Requirement Description Satisfied by**

interfaces to use asymmetric encryption and decryption primitives

interfaces to use message authentication code primitives

interfaces to use digital signature

interfaces to use hashing primitives

<span id="page-23-3"></span>**[RS\_CRYPTO\_02202]** The Crypto Stack shall provide

<span id="page-23-1"></span>**[RS\_CRYPTO\_02203]** The Crypto Stack shall provide

<span id="page-23-2"></span>**[RS\_CRYPTO\_02204]** The Crypto Stack shall provide

<span id="page-23-0"></span>**[RS\_CRYPTO\_02205]** The Crypto Stack shall provide

primitives

[\[SWS\\_CRYPT\\_00500\]](#page-38-4) [\[SWS\\_CRYPT\\_00501\]](#page-45-1) [\[SWS\\_CRYPT\\_00502\]](#page-46-0) [\[SWS\\_CRYPT\\_00503\]](#page-46-1) [\[SWS\\_CRYPT\\_00504\]](#page-46-2) [\[SWS\\_CRYPT\\_00505\]](#page-46-3) [\[SWS\\_CRYPT\\_00506\]](#page-39-2) [\[SWS\\_CRYPT\\_00507\]](#page-47-3) [\[SWS\\_CRYPT\\_00508\]](#page-47-4) [\[SWS\\_CRYPT\\_20741\]](#page-135-1) [\[SWS\\_CRYPT\\_22900\]](#page-108-2) [\[SWS\\_CRYPT\\_22901\]](#page-223-3) [\[SWS\\_CRYPT\\_22911\]](#page-187-0) [\[SWS\\_CRYPT\\_22912\]](#page-187-1) [\[SWS\\_CRYPT\\_22914\]](#page-185-2) [\[SWS\\_CRYPT\\_22915\]](#page-186-1) [\[SWS\\_CRYPT\\_30098\]](#page-306-0) [\[SWS\\_CRYPT\\_40983\]](#page-47-0) [\[SWS\\_CRYPT\\_40988\]](#page-46-4) [\[SWS\\_CRYPT\\_40989\]](#page-46-5)

[\[SWS\\_CRYPT\\_01800\]](#page-62-1) [\[SWS\\_CRYPT\\_01801\]](#page-62-2) [\[SWS\\_CRYPT\\_01802\]](#page-62-3) [\[SWS\\_CRYPT\\_01803\]](#page-62-4) [\[SWS\\_CRYPT\\_01804\]](#page-62-5) [\[SWS\\_CRYPT\\_01805\]](#page-63-1) [\[SWS\\_CRYPT\\_01806\]](#page-41-2) [\[SWS\\_CRYPT\\_01807\]](#page-63-2) [\[SWS\\_CRYPT\\_01808\]](#page-63-3) [\[SWS\\_CRYPT\\_01811\]](#page-63-4) [\[SWS\\_CRYPT\\_01820\]](#page-66-0) [\[SWS\\_CRYPT\\_01821\]](#page-67-0) [\[SWS\\_CRYPT\\_01822\]](#page-67-1) [\[SWS\\_CRYPT\\_01823\]](#page-67-2) [\[SWS\\_CRYPT\\_20100\]](#page-102-3) [\[SWS\\_CRYPT\\_20101\]](#page-216-1) [\[SWS\\_CRYPT\\_20316\]](#page-112-2) [\[SWS\\_CRYPT\\_20745\]](#page-130-0)

[\[SWS\\_CRYPT\\_02104\]](#page-64-1) [\[SWS\\_CRYPT\\_02105\]](#page-65-0) [\[SWS\\_CRYPT\\_02106\]](#page-64-2) [\[SWS\\_CRYPT\\_02107\]](#page-65-1) [\[SWS\\_CRYPT\\_02108\]](#page-65-2) [\[SWS\\_CRYPT\\_02109\]](#page-65-3) [\[SWS\\_CRYPT\\_02121\]](#page-64-3) [\[SWS\\_CRYPT\\_02122\]](#page-64-4) [\[SWS\\_CRYPT\\_20743\]](#page-138-0) [\[SWS\\_CRYPT\\_24000\]](#page-111-1)

[\[SWS\\_CRYPT\\_03000\]](#page-72-6) [\[SWS\\_CRYPT\\_03002\]](#page-73-0) [\[SWS\\_CRYPT\\_03003\]](#page-73-1) [\[SWS\\_CRYPT\\_03004\]](#page-74-0) [\[SWS\\_CRYPT\\_03005\]](#page-74-1) [\[SWS\\_CRYPT\\_03006\]](#page-75-0) [\[SWS\\_CRYPT\\_03007\]](#page-75-1) [\[SWS\\_CRYPT\\_03008\]](#page-75-2) [\[SWS\\_CRYPT\\_03009\]](#page-75-3) [\[SWS\\_CRYPT\\_20752\]](#page-134-1) [\[SWS\\_CRYPT\\_20753\]](#page-133-1) [\[SWS\\_CRYPT\\_21400\]](#page-106-1) [\[SWS\\_CRYPT\\_21800\]](#page-106-2) [\[SWS\\_CRYPT\\_21801\]](#page-221-3) [\[SWS\\_CRYPT\\_40967\]](#page-43-1) [\[SWS\\_CRYPT\\_40968\]](#page-43-2)

[\[SWS\\_CRYPT\\_20099\]](#page-305-1) [\[SWS\\_CRYPT\\_30099\]](#page-305-0)

[\[SWS\\_CRYPT\\_10701\]](#page-300-1) [\[SWS\\_CRYPT\\_10710\]](#page-320-0) [\[SWS\\_CRYPT\\_10750\]](#page-332-0) [\[SWS\\_CRYPT\\_10751\]](#page-333-0) [\[SWS\\_CRYPT\\_10752\]](#page-332-1) [\[SWS\\_CRYPT\\_10753\]](#page-333-1) [\[SWS\\_CRYPT\\_20312\]](#page-117-0) [\[SWS\\_CRYPT\\_20313\]](#page-117-1) [\[SWS\\_CRYPT\\_20314\]](#page-117-2) [\[SWS\\_CRYPT\\_21110\]](#page-160-1) [\[SWS\\_CRYPT\\_21111\]](#page-161-0) [\[SWS\\_CRYPT\\_21112\]](#page-161-1) [\[SWS\\_CRYPT\\_21113\]](#page-162-0) [\[SWS\\_CRYPT\\_21114\]](#page-162-1) [\[SWS\\_CRYPT\\_21115\]](#page-159-0) [\[SWS\\_CRYPT\\_21118\]](#page-160-2) [\[SWS\\_CRYPT\\_22110\]](#page-179-2) [\[SWS\\_CRYPT\\_22111\]](#page-180-0) [\[SWS\\_CRYPT\\_22112\]](#page-181-0) [\[SWS\\_CRYPT\\_22113\]](#page-181-1) [\[SWS\\_CRYPT\\_22114\]](#page-181-2) [\[SWS\\_CRYPT\\_22115\]](#page-177-0) [\[SWS\\_CRYPT\\_23614\]](#page-201-0) [\[SWS\\_CRYPT\\_23615\]](#page-202-0) [\[SWS\\_CRYPT\\_23616\]](#page-202-1) [\[SWS\\_CRYPT\\_23618\]](#page-199-0) [\[SWS\\_CRYPT\\_23620\]](#page-198-1) [\[SWS\\_CRYPT\\_23621\]](#page-199-1) [\[SWS\\_CRYPT\\_23622\]](#page-199-2) [\[SWS\\_CRYPT\\_23625\]](#page-204-1) [\[SWS\\_CRYPT\\_23626\]](#page-205-0) [\[SWS\\_CRYPT\\_23634\]](#page-114-0) [\[SWS\\_CRYPT\\_23635\]](#page-114-1) [\[SWS\\_CRYPT\\_23715\]](#page-207-1) [\[SWS\\_CRYPT\\_24714\]](#page-116-0) [\[SWS\\_CRYPT\\_24715\]](#page-116-1)

[\[SWS\\_CRYPT\\_40990\]](#page-46-6)

[\[SWS\\_CRYPT\\_40965\]](#page-41-3)

[\[SWS\\_CRYPT\\_40099\]](#page-305-2)

[\[SWS\\_CRYPT\\_40987\]](#page-177-1)

[\[SWS\\_CRYPT\\_23613\]](#page-203-1)

4

**Requirement Description Satisfied by**

interfaces to configure and use random number generation

interfaces to use authenticated symmetric encryption and decryption

interfaces to use symmetric key

interfaces to use asymmetric key encapsulation primitives

standardized header files structure

the possibility to move a state of a "counter mode" stream cipher to a

5

25 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

wrapping primitives

<span id="page-24-0"></span>**[RS\_CRYPTO\_02206]** The Crypto Stack shall provide

<span id="page-24-1"></span>**[RS\_CRYPTO\_02207]** The Crypto Stack shall provide

<span id="page-24-2"></span>**[RS\_CRYPTO\_02208]** The Crypto Stack shall provide

<span id="page-24-3"></span>**[RS\_CRYPTO\_02209]** The Crypto Stack shall provide

<span id="page-24-6"></span>**[RS\_CRYPTO\_02301]** The Crypto Stack API shall provide a

<span id="page-24-4"></span>**[RS\_CRYPTO\_02302]** The Crypto Stack API shall support a

<span id="page-24-5"></span>**[RS\_CRYPTO\_02304]** The Crypto Stack API should support

random position

streaming approach

primitives

[\[SWS\\_CRYPT\\_00004\]](#page-38-5) [\[SWS\\_CRYPT\\_00006\]](#page-38-6) [\[SWS\\_CRYPT\\_10000\]](#page-85-2) [\[SWS\\_CRYPT\\_20700\]](#page-103-2)

[\[SWS\\_CRYPT\\_20001\]](#page-89-1) [\[SWS\\_CRYPT\\_20002\]](#page-89-2) [\[SWS\\_CRYPT\\_20003\]](#page-89-0) [\[SWS\\_CRYPT\\_20004\]](#page-89-3) [\[SWS\\_CRYPT\\_20005\]](#page-90-0) [\[SWS\\_CRYPT\\_20006\]](#page-90-1) [\[SWS\\_CRYPT\\_20007\]](#page-91-1) [\[SWS\\_CRYPT\\_20009\]](#page-91-2) [\[SWS\\_CRYPT\\_20010\]](#page-91-3) [\[SWS\\_CRYPT\\_20011\]](#page-91-4) [\[SWS\\_CRYPT\\_20301\]](#page-91-5) [\[SWS\\_CRYPT\\_20302\]](#page-92-1) [\[SWS\\_CRYPT\\_20303\]](#page-92-2) [\[SWS\\_CRYPT\\_20304\]](#page-92-3) [\[SWS\\_CRYPT\\_20601\]](#page-92-4) [\[SWS\\_CRYPT\\_20602\]](#page-93-0) [\[SWS\\_CRYPT\\_20603\]](#page-93-1) [\[SWS\\_CRYPT\\_20611\]](#page-94-0) [\[SWS\\_CRYPT\\_20612\]](#page-94-1) [\[SWS\\_CRYPT\\_20613\]](#page-95-0) [\[SWS\\_CRYPT\\_20614\]](#page-95-1) [\[SWS\\_CRYPT\\_20615\]](#page-95-2) [\[SWS\\_CRYPT\\_20616\]](#page-95-3) [\[SWS\\_CRYPT\\_20617\]](#page-95-4) [\[SWS\\_CRYPT\\_20618\]](#page-95-5) [\[SWS\\_CRYPT\\_20619\]](#page-95-6) [\[SWS\\_CRYPT\\_20901\]](#page-96-1) [\[SWS\\_CRYPT\\_20902\]](#page-96-2) [\[SWS\\_CRYPT\\_20903\]](#page-96-3) [\[SWS\\_CRYPT\\_20904\]](#page-96-4) [\[SWS\\_CRYPT\\_20905\]](#page-96-5) [\[SWS\\_CRYPT\\_20906\]](#page-97-0) [\[SWS\\_CRYPT\\_20907\]](#page-98-0) [\[SWS\\_CRYPT\\_20908\]](#page-98-1) [\[SWS\\_CRYPT\\_20909\]](#page-98-2) [\[SWS\\_CRYPT\\_20910\]](#page-98-3) [\[SWS\\_CRYPT\\_22501\]](#page-222-3) [\[SWS\\_CRYPT\\_22503\]](#page-226-3) [\[SWS\\_CRYPT\\_24414\]](#page-251-0) [\[SWS\\_CRYPT\\_24415\]](#page-253-0) [\[SWS\\_CRYPT\\_40001\]](#page-287-0) [\[SWS\\_CRYPT\\_40002\]](#page-286-0) [\[SWS\\_CRYPT\\_40099\]](#page-305-2) [\[SWS\\_CRYPT\\_40100\]](#page-248-2) [\[SWS\\_CRYPT\\_40101\]](#page-285-0) [\[SWS\\_CRYPT\\_40111\]](#page-255-0) [\[SWS\\_CRYPT\\_40112\]](#page-254-0) [\[SWS\\_CRYPT\\_40113\]](#page-254-1) [\[SWS\\_CRYPT\\_40114\]](#page-254-2) [\[SWS\\_CRYPT\\_40115\]](#page-253-1) [\[SWS\\_CRYPT\\_40150\]](#page-295-0) [\[SWS\\_CRYPT\\_40151\]](#page-294-0) [\[SWS\\_CRYPT\\_40152\]](#page-295-1) [\[SWS\\_CRYPT\\_40153\]](#page-295-2) [\[SWS\\_CRYPT\\_40154\]](#page-293-0) [\[SWS\\_CRYPT\\_40155\]](#page-294-1) [\[SWS\\_CRYPT\\_40156\]](#page-294-2) [\[SWS\\_CRYPT\\_40157\]](#page-293-1) [\[SWS\\_CRYPT\\_40158\]](#page-294-3) [\[SWS\\_CRYPT\\_40159\]](#page-293-2) [\[SWS\\_CRYPT\\_40200\]](#page-248-3) [\[SWS\\_CRYPT\\_40201\]](#page-286-1) [\[SWS\\_CRYPT\\_40202\]](#page-285-1) [\[SWS\\_CRYPT\\_40203\]](#page-285-2) [\[SWS\\_CRYPT\\_40211\]](#page-258-0) [\[SWS\\_CRYPT\\_40213\]](#page-256-0) [\[SWS\\_CRYPT\\_40214\]](#page-257-0) [\[SWS\\_CRYPT\\_40215\]](#page-256-1) [\[SWS\\_CRYPT\\_40216\]](#page-257-1) [\[SWS\\_CRYPT\\_40217\]](#page-255-1) [\[SWS\\_CRYPT\\_40218\]](#page-257-2) [\[SWS\\_CRYPT\\_40220\]](#page-256-2) [\[SWS\\_CRYPT\\_40300\]](#page-249-0) [\[SWS\\_CRYPT\\_40301\]](#page-286-2) [\[SWS\\_CRYPT\\_40302\]](#page-286-3) [\[SWS\\_CRYPT\\_40311\]](#page-258-1) [\[SWS\\_CRYPT\\_40313\]](#page-258-2) [\[SWS\\_CRYPT\\_40314\]](#page-259-0) [\[SWS\\_CRYPT\\_40315\]](#page-259-1) [\[SWS\\_CRYPT\\_40400\]](#page-250-0) [\[SWS\\_CRYPT\\_40401\]](#page-289-0) [\[SWS\\_CRYPT\\_40402\]](#page-289-1) [\[SWS\\_CRYPT\\_40403\]](#page-288-0) [\[SWS\\_CRYPT\\_40411\]](#page-261-0) [\[SWS\\_CRYPT\\_40412\]](#page-263-0) [\[SWS\\_CRYPT\\_40413\]](#page-260-0) [\[SWS\\_CRYPT\\_40414\]](#page-262-0) [\[SWS\\_CRYPT\\_40415\]](#page-261-1) [\[SWS\\_CRYPT\\_40416\]](#page-263-1) [\[SWS\\_CRYPT\\_40417\]](#page-262-1) [\[SWS\\_CRYPT\\_40418\]](#page-262-2) [\[SWS\\_CRYPT\\_40500\]](#page-250-1) [\[SWS\\_CRYPT\\_40501\]](#page-290-0) [\[SWS\\_CRYPT\\_40511\]](#page-264-0) [\[SWS\\_CRYPT\\_40600\]](#page-251-1) [\[SWS\\_CRYPT\\_40601\]](#page-290-1) [\[SWS\\_CRYPT\\_40604\]](#page-277-0) [\[SWS\\_CRYPT\\_40611\]](#page-268-0) [\[SWS\\_CRYPT\\_40612\]](#page-265-0) [\[SWS\\_CRYPT\\_40613\]](#page-269-0) [\[SWS\\_CRYPT\\_40614\]](#page-274-0) [\[SWS\\_CRYPT\\_40615\]](#page-267-0) [\[SWS\\_CRYPT\\_40616\]](#page-273-0) [\[SWS\\_CRYPT\\_40617\]](#page-274-1) [\[SWS\\_CRYPT\\_40618\]](#page-276-0) [\[SWS\\_CRYPT\\_40619\]](#page-276-1) [\[SWS\\_CRYPT\\_40620\]](#page-272-0) [\[SWS\\_CRYPT\\_40621\]](#page-272-1) [\[SWS\\_CRYPT\\_40622\]](#page-275-0) [\[SWS\\_CRYPT\\_40626\]](#page-268-1) [\[SWS\\_CRYPT\\_40627\]](#page-269-1) [\[SWS\\_CRYPT\\_40628\]](#page-275-1) [\[SWS\\_CRYPT\\_40629\]](#page-265-1) [\[SWS\\_CRYPT\\_40630\]](#page-266-0) [\[SWS\\_CRYPT\\_40631\]](#page-270-0) [\[SWS\\_CRYPT\\_40632\]](#page-270-1) [\[SWS\\_CRYPT\\_40633\]](#page-271-0) [\[SWS\\_CRYPT\\_40634\]](#page-271-1) 5

[\[SWS\\_CRYPT\\_30100\]](#page-228-2)

4

5

26 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Requirement Description Satisfied by**

integration with a Public Key Infrastructure (PKI)

separate cryptographic API from key

<span id="page-25-0"></span>**[RS\_CRYPTO\_02305]** The Crypto Stack design shall

<span id="page-25-1"></span>**[RS\_CRYPTO\_02306]** The Crypto Stack shall support

access API

4 [\[SWS\\_CRYPT\\_40635\]](#page-266-1) [\[SWS\\_CRYPT\\_40636\]](#page-268-2) [\[SWS\\_CRYPT\\_40640\]](#page-266-2) [\[SWS\\_CRYPT\\_40641\]](#page-273-1) [\[SWS\\_CRYPT\\_40700\]](#page-249-1) [\[SWS\\_CRYPT\\_40701\]](#page-287-1) [\[SWS\\_CRYPT\\_40702\]](#page-287-2) [\[SWS\\_CRYPT\\_40711\]](#page-260-1) [\[SWS\\_CRYPT\\_40800\]](#page-249-2) [\[SWS\\_CRYPT\\_40801\]](#page-288-1) [\[SWS\\_CRYPT\\_40802\]](#page-288-2) [\[SWS\\_CRYPT\\_40811\]](#page-260-2) [\[SWS\\_CRYPT\\_40900\]](#page-250-2) [\[SWS\\_CRYPT\\_40912\]](#page-93-2) [\[SWS\\_CRYPT\\_40913\]](#page-93-3) [\[SWS\\_CRYPT\\_40914\]](#page-276-2) [\[SWS\\_CRYPT\\_40915\]](#page-277-1) [\[SWS\\_CRYPT\\_40916\]](#page-283-0) [\[SWS\\_CRYPT\\_40917\]](#page-282-0) [\[SWS\\_CRYPT\\_40918\]](#page-283-1) [\[SWS\\_CRYPT\\_40919\]](#page-283-2) [\[SWS\\_CRYPT\\_40920\]](#page-279-0) [\[SWS\\_CRYPT\\_40921\]](#page-280-0) [\[SWS\\_CRYPT\\_40922\]](#page-279-1) [\[SWS\\_CRYPT\\_40923\]](#page-281-0) [\[SWS\\_CRYPT\\_40924\]](#page-281-1) [\[SWS\\_CRYPT\\_40925\]](#page-281-2) [\[SWS\\_CRYPT\\_40926\]](#page-284-1) [\[SWS\\_CRYPT\\_40927\]](#page-282-1) [\[SWS\\_CRYPT\\_40928\]](#page-280-1) [\[SWS\\_CRYPT\\_40929\]](#page-279-2) [\[SWS\\_CRYPT\\_40930\]](#page-284-2) [\[SWS\\_CRYPT\\_40931\]](#page-282-2) [\[SWS\\_CRYPT\\_40932\]](#page-251-2) [\[SWS\\_CRYPT\\_40933\]](#page-291-0) [\[SWS\\_CRYPT\\_40934\]](#page-291-1) [\[SWS\\_CRYPT\\_40935\]](#page-290-2) [\[SWS\\_CRYPT\\_40936\]](#page-292-0) [\[SWS\\_CRYPT\\_40937\]](#page-292-1) [\[SWS\\_CRYPT\\_40938\]](#page-293-3) [\[SWS\\_CRYPT\\_40939\]](#page-292-2) [\[SWS\\_CRYPT\\_40940\]](#page-291-2) [\[SWS\\_CRYPT\\_40941\]](#page-291-3) [\[SWS\\_CRYPT\\_40942\]](#page-292-3) [\[SWS\\_CRYPT\\_40943\]](#page-91-6) [\[SWS\\_CRYPT\\_40972\]](#page-98-4) [\[SWS\\_CRYPT\\_40973\]](#page-98-5) [\[SWS\\_CRYPT\\_40974\]](#page-98-6) [\[SWS\\_CRYPT\\_40975\]](#page-98-7) [\[SWS\\_CRYPT\\_40976\]](#page-98-8) [\[SWS\\_CRYPT\\_40977\]](#page-98-9) [\[SWS\\_CRYPT\\_40978\]](#page-99-1) [\[SWS\\_CRYPT\\_40979\]](#page-99-2) [\[SWS\\_CRYPT\\_40980\]](#page-99-3) [\[SWS\\_CRYPT\\_40981\]](#page-284-0) [\[SWS\\_CRYPT\\_40992\]](#page-97-1) [\[SWS\\_CRYPT\\_40993\]](#page-97-2) [\[SWS\\_CRYPT\\_40994\]](#page-97-3)

[\[SWS\\_CRYPT\\_20000\]](#page-88-4) [\[SWS\\_CRYPT\\_20700\]](#page-103-2) [\[SWS\\_CRYPT\\_24400\]](#page-250-3) [\[SWS\\_CRYPT\\_24401\]](#page-290-3)

[\[SWS\\_CRYPT\\_03904\]](#page-78-4) [\[SWS\\_CRYPT\\_03905\]](#page-79-3) [\[SWS\\_CRYPT\\_03906\]](#page-79-4) [\[SWS\\_CRYPT\\_03910\]](#page-99-4) [\[SWS\\_CRYPT\\_20651\]](#page-127-3) [\[SWS\\_CRYPT\\_20711\]](#page-129-0) [\[SWS\\_CRYPT\\_20712\]](#page-129-1) [\[SWS\\_CRYPT\\_40970\]](#page-44-2)

[\[SWS\\_CRYPT\\_20103\]](#page-113-0) [\[SWS\\_CRYPT\\_20412\]](#page-120-2) [\[SWS\\_CRYPT\\_20516\]](#page-123-2) [\[SWS\\_CRYPT\\_20652\]](#page-126-3) [\[SWS\\_CRYPT\\_21415\]](#page-167-1) [\[SWS\\_CRYPT\\_21416\]](#page-167-2) [\[SWS\\_CRYPT\\_21514\]](#page-169-1) [\[SWS\\_CRYPT\\_21715\]](#page-113-1) [\[SWS\\_CRYPT\\_21817\]](#page-174-1) [\[SWS\\_CRYPT\\_21818\]](#page-174-2) [\[SWS\\_CRYPT\\_22213\]](#page-182-1) [\[SWS\\_CRYPT\\_22214\]](#page-183-2) [\[SWS\\_CRYPT\\_23213\]](#page-192-1) [\[SWS\\_CRYPT\\_23214\]](#page-192-2) [\[SWS\\_CRYPT\\_23312\]](#page-194-1) [\[SWS\\_CRYPT\\_23611\]](#page-200-1) [\[SWS\\_CRYPT\\_23612\]](#page-201-1) [\[SWS\\_CRYPT\\_23624\]](#page-201-2) [\[SWS\\_CRYPT\\_23711\]](#page-206-2) [\[SWS\\_CRYPT\\_23712\]](#page-207-0) [\[SWS\\_CRYPT\\_24411\]](#page-252-0) [\[SWS\\_CRYPT\\_24412\]](#page-252-1) [\[SWS\\_CRYPT\\_24413\]](#page-252-2) [\[SWS\\_CRYPT\\_29000\]](#page-109-2) [\[SWS\\_CRYPT\\_29001\]](#page-224-3) [\[SWS\\_CRYPT\\_29002\]](#page-195-1) [\[SWS\\_CRYPT\\_29003\]](#page-194-2) [\[SWS\\_CRYPT\\_29004\]](#page-195-2) [\[SWS\\_CRYPT\\_29010\]](#page-104-2) [\[SWS\\_CRYPT\\_29011\]](#page-220-2) [\[SWS\\_CRYPT\\_29012\]](#page-153-0) [\[SWS\\_CRYPT\\_29013\]](#page-152-1) [\[SWS\\_CRYPT\\_29014\]](#page-153-1) [\[SWS\\_CRYPT\\_29015\]](#page-153-2) [\[SWS\\_CRYPT\\_29020\]](#page-104-3) [\[SWS\\_CRYPT\\_29021\]](#page-148-1) [\[SWS\\_CRYPT\\_29022\]](#page-149-2) [\[SWS\\_CRYPT\\_29023\]](#page-148-2) [\[SWS\\_CRYPT\\_29024\]](#page-219-3) [\[SWS\\_CRYPT\\_29030\]](#page-102-4) [\[SWS\\_CRYPT\\_29031\]](#page-217-3) [\[SWS\\_CRYPT\\_29032\]](#page-119-1) [\[SWS\\_CRYPT\\_29033\]](#page-118-0) [\[SWS\\_CRYPT\\_29034\]](#page-119-2) [\[SWS\\_CRYPT\\_29035\]](#page-118-1) [\[SWS\\_CRYPT\\_29040\]](#page-105-2) [\[SWS\\_CRYPT\\_29041\]](#page-155-2) [\[SWS\\_CRYPT\\_29042\]](#page-220-3) 5

[\[SWS\\_CRYPT\\_24410\]](#page-253-2)

[\[SWS\\_CRYPT\\_40971\]](#page-44-3)

4

**Requirement Description Satisfied by**

<span id="page-26-2"></span>**[RS\_CRYPTO\_02307]** The Crypto Stack design shall

PKI API

suppliers

<span id="page-26-1"></span>**[RS\_CRYPTO\_02309]** The Crypto Stack API shall support

<span id="page-26-0"></span>**[RS\_CRYPTO\_02308]** The Crypto Stack shall support a

separate cryptographic API from the

the run-time configurable usage style

5

27 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

unified cryptographic primitives naming convention, common for all

4 [\[SWS\\_CRYPT\\_29043\]](#page-157-0) [\[SWS\\_CRYPT\\_29044\]](#page-157-1) [\[SWS\\_CRYPT\\_29045\]](#page-156-1) [\[SWS\\_CRYPT\\_29047\]](#page-156-2) [\[SWS\\_CRYPT\\_29048\]](#page-157-2) [\[SWS\\_CRYPT\\_29049\]](#page-158-3) [\[SWS\\_CRYPT\\_40984\]](#page-70-0) [\[SWS\\_CRYPT\\_40985\]](#page-79-0)

[\[SWS\\_CRYPT\\_00104\]](#page-29-1) [\[SWS\\_CRYPT\\_10099\]](#page-298-1) [\[SWS\\_CRYPT\\_19902\]](#page-319-0) [\[SWS\\_CRYPT\\_19903\]](#page-302-3) [\[SWS\\_CRYPT\\_19904\]](#page-302-4) [\[SWS\\_CRYPT\\_19905\]](#page-303-2) [\[SWS\\_CRYPT\\_19906\]](#page-191-2) [\[SWS\\_CRYPT\\_19950\]](#page-319-1) [\[SWS\\_CRYPT\\_19951\]](#page-304-1) [\[SWS\\_CRYPT\\_19953\]](#page-319-2)

[\[SWS\\_CRYPT\\_00005\]](#page-38-7) [\[SWS\\_CRYPT\\_00006\]](#page-38-6) [\[SWS\\_CRYPT\\_00009\]](#page-38-8) [\[SWS\\_CRYPT\\_10017\]](#page-297-2) [\[SWS\\_CRYPT\\_20098\]](#page-306-1) [\[SWS\\_CRYPT\\_20099\]](#page-305-1) [\[SWS\\_CRYPT\\_20654\]](#page-121-3) [\[SWS\\_CRYPT\\_20700\]](#page-103-2) [\[SWS\\_CRYPT\\_30001\]](#page-299-0) [\[SWS\\_CRYPT\\_30002\]](#page-332-2) [\[SWS\\_CRYPT\\_30003\]](#page-332-3) [\[SWS\\_CRYPT\\_30099\]](#page-305-0) [\[SWS\\_CRYPT\\_30100\]](#page-228-2) [\[SWS\\_CRYPT\\_30130\]](#page-236-1) [\[SWS\\_CRYPT\\_30131\]](#page-235-2) [\[SWS\\_CRYPT\\_30403\]](#page-230-1)

[\[SWS\\_CRYPT\\_22500\]](#page-107-0) [\[SWS\\_CRYPT\\_23800\]](#page-111-0)

[\[SWS\\_CRYPT\\_10005\]](#page-86-1) [\[SWS\\_CRYPT\\_30400\]](#page-228-3) [\[SWS\\_CRYPT\\_30401\]](#page-230-2) [\[SWS\\_CRYPT\\_30402\]](#page-243-3)

[\[SWS\\_CRYPT\\_19954\]](#page-318-2)

[\[SWS\\_CRYPT\\_40911\]](#page-264-1)

[\[SWS\\_CRYPT\\_24802\]](#page-216-2)

[\[SWS\\_CRYPT\\_19952\]](#page-304-2)

4

**Table 6.1: RequirementsTracing**

28 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Requirement Description Satisfied by**

an efficient mechanism of error states

joint usage of multiple back-end cryptography providers including ones with non-extractable keys

isolating keys and requests

key slots identification in a way independent from a concrete

<span id="page-27-0"></span>**[RS\_CRYPTO\_02310]** The Crypto Stack API shall support

<span id="page-27-1"></span>**[RS\_CRYPTO\_02401]** The Crypto Stack should support a

<span id="page-27-3"></span>**[RS\_CRYPTO\_02403]** The Crypto Stack shall support

<span id="page-27-2"></span>**[RS\_CRYPTO\_02405]** The Crypto Stack shall support the

<span id="page-27-4"></span>**[SWS\_CORE\_10980]** ErrorDomain subclass accessor function

deployment

notification

<span id="page-28-0"></span>**7 Functional specification**

The AUTOSAR Adaptive architecture organizes the software of the AUTOSAR Adaptive foundation as [Functional Clusters](#page-8-0). These clusters offer common functionality as services to the applications. The [Functional Cluster](#page-8-0) Cryptography ([FC](#page-7-0)

The [FC Crypto](#page-7-0) provides the infrastructure to access multiple implementations of cryptographic operations through a standardized interface, [CryptoAPI](#page-8-1). Operations provided by [FC Crypto](#page-7-0) are grouped into different *providers*, each of them implements

This specification includes the syntax of the [API](#page-6-1), the relationship of the [API](#page-6-1) to the

Using ara::core::Intitialize and ara::core::Deinitialize, the application can initialize and deinitialize [FC Crypto](#page-7-0) resources allocated to the application.

<span id="page-28-6"></span>**[SWS\_CRYPT\_00101]**{DRAFT} dWhen ara::core::Intitialize is called, the [FC Crypto](#page-7-0) shall read in the manifest information and prepare the access structures

Hint: Access structures may encompass the communication channel between the application process and the stack process or other resource required by the [CryptoAPI](#page-8-1).

<span id="page-28-4"></span>**[SWS\_CRYPT\_00102]**{DRAFT} dWhen ara::core::Deinitialize is called, the [FC Crypto](#page-7-0) shall ensure that all open contexts are closed and all occupied ressources

[ara::crypto::cryp::CryptoObject::CryptoObject](#page-122-3), [ara::crypto::](#page-102-5)

<span id="page-28-5"></span>**[SWS\_CRYPT\_00103]**{DRAFT} dWhen ara::core::Deinitialize is called, the [FC Crypto](#page-7-0) shall ensure that all associated persist operations in this context of this

29 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

are freed.c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02007,](#page-20-0) [RS\\_CRYPTO\\_02102\)](#page-20-1)*

to [CryptoProvider](#page-338-0) and [CryptoKeySlot](#page-336-0) that are defined in the manifest.

[Crypto](#page-7-0)) is part of the AUTOSAR Adaptive Platform Foundation.

specific domain of cryptography-related functionality:

• [X.509](#page-8-5) Certificate Management Provider

<span id="page-28-1"></span>**7.1 Functional Cluster Lifecycle**

• [Crypto Provider](#page-8-4)

• [Key Storage Provider](#page-9-0)

model and describes semantics.

<span id="page-28-2"></span>**7.1.1 Startup**

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

<span id="page-28-3"></span>**7.1.2 Shutdown**

[cryp::CryptoContext](#page-102-5)

application are executed successfully and no new persist operations are started.c*[\(RS\\_-](#page-18-1)*

Note: the application is expected not to call any API of [FC Crypto](#page-7-0) before ara::

<span id="page-29-1"></span>**[SWS\_CRYPT\_00104]**{DRAFT} dAll functions of [FC Crypto](#page-7-0) and all methods of its classes shall return the error [kUnknownIdentifier](#page-298-2) when they are called after static initialization but before ara::core::Intitialize was called or after ara::

The [FC Crypto](#page-7-0) offers applications and other Adaptive AUTOSAR [Functional](#page-8-0) [Clusters](#page-8-0) a standardized interface, which provides operations for cryptographic and related calculations. These operations include cryptographic operations, key management and certificate handling. [FC Crypto](#page-7-0) handles the actual implementation of all operations, including all necessary configuration and brokering of operations between requesting-application and [FC Crypto](#page-7-0)-provided implementation. The standardized

The [FC Crypto](#page-7-0) and its [CryptoAPI](#page-8-1) support both public-key and symmetric-key cryptography. It allows applications to use mechanisms such as authentication, encryption

The interfaces defined by [FC Crypto](#page-7-0) are designed to enable integraton of 3rd party cryptographic libraries and hardware-based elements. This facilitates implementation of a security "trust anchor" or acceleration of cryptographic transformations in situations, where the [FC Crypto](#page-7-0)"s default crypto-library will not provide the necessary

[CryptoAPI](#page-8-1) provides a set of methods, which enable application and system developer to store and transmit information while safeguarding it from intruders. [CryptoAPI](#page-8-1) provides cryptographic methods to keep critical information in confidential and / or authentic form, and to communicate in a way such that only the intended recipient can read the message. Therefore, [FC Crypto](#page-7-0) provides mechanisms for building applications

• Authentication: [FC Crypto](#page-7-0) provides mechanisms that allow [Adaptive Ap](#page-8-2)[plications](#page-8-2) or [Functional Clusters](#page-8-0) to prove their identity to other appli-

• Non-Repudiation: [FC Crypto](#page-7-0) supports the concept of non-repudiation, where

• Confidentiality: [FC Crypto](#page-7-0) allows to keep information private. Cryptographic systems were originally developed to function in this capacity. Whether it be system or user specific data sent during system debugging or tracing, or storing

30 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

core::Intitialize or after ara::core::Deinitialize.

core::Deinitialize was called.c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

<span id="page-29-0"></span>**7.2 Architectural concepts**

interface is exposed by the [CryptoAPI](#page-8-1).

and decryption for automotive services.

that ensure the following security goals:

cations or [Functional Clusters](#page-8-0).

someone cannot deny the validity of something.

primitives or hardware acceleration is needed.

*[CRYPTO\\_02004\)](#page-18-1)*

confidential vehicle / [ECU](#page-6-2) data, encryption can assure that only users who have

• Integrity: [FC Crypto](#page-7-0) ensures that secured data is not altered during storage or transmission without the receiver detecting this altering. Additionally, [FC Crypto](#page-7-0) allows applications to build functionality, which guarantees the integrity of ele-

access to the appropriate key will get read access to the data [Plaintext](#page-9-1).

The [FC Crypto](#page-7-0) shall take care not to leak any information about the message it has

Additionally, the [FC Crypto](#page-7-0) integrates a [Key Storage Provider](#page-9-0). The purpose of this element is secure persistent storage of any supported cryptographic objects and programmatic access to them via a unified interface, independently from actual physical storage implementations. A single logical Key Storage can aggregate multiple software or hardware-based physical storage managed by the correspondent [Crypto](#page-8-4) [Providers](#page-8-4). This is done transparent for the user of the Key Storage interface. Guaranteeing correct access to the keys, [CryptoAPI](#page-8-1) restricts access to this material.

[CryptoAPI](#page-8-1) allows to manage [PKI](#page-7-2) certificates. These interfaces are grouped in a certificate management namespace. Here, all typical certificate handling mechanism, such as issuing, revocation, and replacement, are handled. Additionally, certificate management [API](#page-6-1) provides a kind of permanent storage where all certificates are stored. All operations on certificates are done by certificate management, which enforces access permissions by implementing the [Policy Enforcement Point](#page-9-2).

The definition and implementation of [FC Crypto](#page-7-0) shall be implemented according to its parts as described above. The architectural overview shows all parts, such as [X.509 Provider](#page-9-3) for certificate handling, [Crypto Provider](#page-8-4) and [Key Storage](#page-9-0) [Provider](#page-9-0). Figure [7.1](#page-31-1) depicts the high-level architecture of [FC Crypto](#page-7-0) including the

31 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

read from a stream, until the decryption process has finished without error.

ments or services.

previously described elements.

<span id="page-31-1"></span>**Figure 7.1: High-level [CryptoAPI](#page-8-1) architecture**

To enable access control the [FC Crypto](#page-7-0) shall implement a [Policy Enforcement](#page-9-2) [Point](#page-9-2) ([PEP](#page-7-3)) to enforce the policy decision obtained from the [Policy Decision](#page-9-4) [Point](#page-9-4) ([PDP](#page-7-4)) as specified by [Identity and Access Management](#page-8-6) ([IAM](#page-7-1)). Thus, an interaction is needed between [FC Crypto](#page-7-0) ([PEP](#page-7-3)) and some entity that implements the

Since only key- and certificate-slots are subject to access control it makes sense to embed the [PEP](#page-7-3) within the [Key Storage Provider](#page-9-0) and the [X.509 Provider](#page-9-3). One possible implementation is illustrated in figure [7.2:](#page-31-2) a [PDP](#page-7-4) interface ([IAM](#page-7-1) unit) obtains policy information and decides whether access is granted; this decision is enforced by a [PEP](#page-7-3) functional unit. Both units may be implemented as part of the [Key Storage](#page-9-0)

<span id="page-31-2"></span>**Figure 7.2: Interaction with [IAM](#page-7-1)**

32 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-31-0"></span>**7.2.1 Integration with Identity and Access Management**

[PDP](#page-7-4).

[Provider](#page-9-0).

[IAM](#page-7-1) enables access control to modeled entities or resources. Currently, [FC Crypto](#page-7-0) considers access control only for two types of resources: [Key Slot](#page-8-7) (read/write) and [Certificate Slot](#page-8-8) (write). To simplify IAM configuration [FC Crypto](#page-7-0) specifies the exclusive-access-model, which states that access to a key-slot can only be granted to

Clarification: key-slots and certificate-slots are non-volatile in nature, i.e. there is no

Note: [Functional Cluster](#page-8-0) access to a [Key Slot](#page-8-7) assigned under exlusive-access to an [Adaptive Application](#page-8-2) is not ruled out by this model (see sub-chapter [7.2.2\)](#page-33-0)!

To enable and synchronize concurrent update and usage of the same key-slot, the [Key Storage Provider](#page-9-0) specifies dedicated interfaces and mechanisms, which are subject to access control based on the addressed [Key Slot](#page-8-7). Figure [7.3](#page-33-1) showcases this scenario: the [Adaptive Application](#page-8-2) has exclusive-access to a [Key Slot](#page-8-7), which is used by a library providing cryptographic services to a higher layer (business logic). At the same time another library independently manages [Key Slot](#page-8-7) content

33 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

use case for allocating volatile key-slot or certificate-slot instances.

a single [Adaptive Application](#page-8-2) (exclusive).

(e.g. crypto-keys).

<span id="page-33-1"></span>**Figure 7.3: Concurrent access to a single [Key Slot](#page-8-7)**

The required [Key Slots](#page-8-7) are described in the manifest of the application. This infor-

The overall architecture is described in chapter [7.2.](#page-29-0) The [FC Crypto](#page-7-0) provides its service to all AUTOSAR elements, such as untrusted [Adap](#page-8-2)[tive Applications](#page-8-2) or trusted system services ([Functional Clusters](#page-8-0)). From cryptographic service point of view both could be treated equally.

34 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

mation is stored by [IAM](#page-7-1), e.g. in a database.

<span id="page-33-0"></span>**7.2.2 Integration into AUTOSAR**

The integraton of FC Crypto into AUTOSAR is described in Figure [7.4.](#page-34-0)

<span id="page-34-0"></span>**Figure 7.4: Integration into AUTOSAR**

Their differential treatment is due to the underlying trust-model: system services ([Functional Clusters](#page-8-0)) are the trusted foundation while [Adaptive Applica](#page-8-2)[tions](#page-8-2) are untrusted additions. To ensure secure access from application side the trust-model, in the form of IAM, is designed for and applied only to [Adaptive Ap](#page-8-2)[plications](#page-8-2). Similarly, the exclusive-access-model aims at protecting an application's own resources against access by other applications, but additionally also against access by [Functional Clusters](#page-8-0) other than [FC Crypto](#page-7-0). On the other hand some [Functional Clusters](#page-8-0) specify their own key-slots, which contain key-material to be used when implementing certain system services (e.g. secure data storage, secure diagnostics or secure communication such as SecOC). Because key-management of [Key Slots](#page-8-7) used by [Functional Clusters](#page-8-0) should be possible from an [Adap](#page-8-2)[tive Application](#page-8-2) (e.g. OEM key manager), the exclusive-access-model defines

• **application**: the application has exclusive access to this key slot. It is able to import/export, update/delete and use the contained key-material. No other appli-

• **machine**: this type of [Key Slot](#page-8-7) is defined by the adaptive machine and may be used by the [Functional Cluster](#page-8-0) for which it is configured. Additionally, the [Key Slot](#page-8-7) may be assigned to a single [Adaptive Application](#page-8-2) that is then

Figure [7.5](#page-35-1) gives an example for the use of machine and application [Key Slots](#page-8-7).

35 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

cation or [Functional Cluster](#page-8-0) may access this [Key Slot](#page-8-7).

able to manage the contained key-material.

two types of [Key Slots](#page-8-7):

<span id="page-35-1"></span>**Figure 7.5: [Key Slot](#page-8-7) types and usages**

The [FC Crypto](#page-7-0) has been primarily designed to enable [Adaptive Applications](#page-8-2) to access cryptographic services, for a majority of which cryptographic key-material is needed. Therefore, an application may define the required [Key Slots](#page-8-7), [Crypto](#page-8-4) [Providers](#page-8-4) and certificates. These information are represented in the design model. The [CryptoKeySlotInterface](#page-337-0) describes the needed [Key Material](#page-8-3) for an appli-

When a specified [Key Slot](#page-8-7) is of slotType *application*, the application expects **exclusive** access to this key-slot. During Integration a key-slot resource must be allocated

When an [Adaptive Application](#page-8-2) specifies a [Key Slot](#page-8-7) of slotType *machine*, it expresses a wish to **manage** a platform [Key Slot](#page-8-7) with the configured properties. Note: the attribute cryptoKeyName of [CryptoKeySlotInterface](#page-337-0) is used to match

An [Adaptive Application](#page-8-2) that uses a [Crypto Provider](#page-8-4) without keys (e.g. Hashing, Random Number Generation) or only session keys may use the [Crypto-](#page-338-1)[ProviderInterface](#page-338-1). Additionally, if the application requires certificates, this can be configured using the [CryptoCertificateInterface](#page-335-1). Figure [7.6](#page-36-2) shows the model elements that are used to configure access from an [Adaptive Application](#page-8-2) to ele-

36 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

platform [Key Slots](#page-8-7) and application-manifest specified *machine* [Key Slots](#page-8-7).

<span id="page-35-0"></span>**7.2.3 Application level**

cation.

on the machine.

ments of [FC Crypto](#page-7-0).

CryptoCertificateInterface CryptoProviderInterface

+ writeAccess: Boolean [0..1] CryptoTrustMasterInterface

«enumeration» CryptoKeySlotUsageEnum verification encryption

CryptoInterface

ARElement AtpBlueprint AtpBlueprintable AtpType

<span id="page-36-2"></span>CryptoKeySlotContentAllowedUsage + allowedKeyslotUsage: String [0..1]

**Figure 7.6: Application interface**

Some [Adaptive Platform Services](#page-8-9) such as update and configuration, communication, persistency or diagnostics also require cryptographic services as part of their functionality. If key-material is needed and must be configurable by an [Adaptive](#page-8-2) [Application](#page-8-2) (e.g. OEM key manager), the platform shall specify a [Key Slot](#page-8-7) of slotType *machine*. To manage the [Key Material](#page-8-3) a dedicated [Adaptive Appli](#page-8-2)[cation](#page-8-2) (key-manager) may specify the same [Key Slot](#page-8-7) (i.e. same parameters and slotType *machine*). During Integration this machine type key-slot resource must be

One major design decision of [FC Crypto](#page-7-0) is to separate to the extent possible the three domains dealing with cryptography (crypto::cryp), key management (crypto::keys) and certificate management (crypto::x509). To simplify interaction between domains and abstract interfaces from the actual object the IOInterface interface has been introduced as an intermediate layer between the persistent resource and the runtime object. The IOInterface represents a smart wrapper providing access to and meta-data on the content it is encapsulating. For example, it can be used by an application to instantiate a runtime crypto-object from its persistent storage location (read-access). Or it can be used by an application to store a runtime crypto-object into a persistent storage

37 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

0..\* +keySlotContentAllowedUsage

+ isPrivate: Boolean [0..1]

PortInterface

CryptoKeySlotInterface + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

{redefines atpType}

+requiredInterface 0..1

«isOfType»

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

CryptoKeySlotAllowedModification + allowContentTypeChange: Boolean [0..1] + exportability: Boolean [0..1]

+ maxNumberOfAllowedUpdates: PositiveInteger [0..1]

+ restrictUpdate: Boolean [0..1]

<span id="page-36-0"></span>**7.2.4 System service level**

linked to the key-manager.

location (write-access).

<span id="page-36-1"></span>**7.2.5 Bridging domains: the IOInterface**

+keySlotAllowedModification 0..1

AbstractRequiredPortPrototype RPortPrototype

«enumeration» CryptoObjectTypeEnum Undefined SymmetricKey PrivateKey PublicKey Signature SecretSeed

AUTOSAR AP R23-11

«enumeration» CryptoKeySlotTypeEnum machine application

<span id="page-37-0"></span>**7.3 Crypto API structure**

cess from "external world".

tionality:

type.

[CryptoAPI](#page-8-1) provided by [FC Crypto](#page-7-0) to consumers is presented by three different Provider types, each of them implements specific domain of cryptography-related func-

1. **Crypto Provider** (CP, namespace ara::crypto::cryp) is responsible for implementation of all supported [Cryptographic primitives](#page-8-10). [FC Crypto](#page-7-0) may support multiple instances of the [Crypto Providers](#page-8-4). Each instance of [Crypto Provider](#page-8-4) represents single holistic software- or hardware-based implementation of some set of cryptographic algorithms. Each [Crypto Provider](#page-8-4) must isolate all [Key Material](#page-8-3) used during processing from unauthorized ac-

2. **Key Storage Provider** ([KSP](#page-7-5), namespace ara::crypto::keys) is responsible for secure (confidential and/or authentic) storage of different type [Key Mate](#page-8-3)[rial](#page-8-3) (public/private/secret keys, seeds) and other security critical cryptographic objects (digital signatures, hash, [MAC](#page-7-6)/[HMAC](#page-7-7) tags). [CryptoAPI](#page-8-1) consumers work with logically single [KSP](#page-7-5) that is used for access to all crypto objects independently from their physical hosting on the [ECU](#page-6-2). But from the stack supplier point of view, each [HSM](#page-7-8) may support own back-end [KSP](#page-7-5) responsible for access control to internally stored cryptographic objects. All back-end [KSP](#page-7-5) are hidden from the consumers (under public [CryptoAPI](#page-8-1)). [KSP](#page-7-5) implementation (similar to [Crypto](#page-8-4) [Provider](#page-8-4)) must ensure confidentiality and authenticity of processed and stored objects, i.e. its implementation must be isolated from the consumers' code space.

3. **X.509 Certificate Management Provider** (CMP, namespace ara::crypto::x509) is responsible for [X.509](#page-8-5) certificates parsing, verification, authentic storage and local searching by different attributes. Also CMP is responsible for storage, management and processing of Certificate Revocation Lists ([CRLs](#page-6-3)) and Delta [CRLs](#page-6-3). CMP supports of requests preparation and responses parsing for On-line Certificate Status Protocol ([OCSP](#page-7-9)). [FC Crypto](#page-7-0) supports only single instance of the CMP and it is completely independent from [Crypto Provider](#page-8-4) and [KSP](#page-7-5) implementation details, therefore CMP and [Crypto Provider](#page-8-4)/[KSP](#page-7-5) may be provided by completely independent suppliers.

**Note:** Public [APIs](#page-6-1) of each Provider type is common for consumers code and components suppliers. It is a mandatory part of API. But [Crypto Provider](#page-8-4) and back-end [KSP](#page-7-5) from single supplier may use internal "private" [APIs](#page-6-1) for intercommunication. Also [FC Crypto](#page-7-0) may specify additional "protected" [APIs](#page-6-1) expected from specific provider

38 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Note:** CMP works with non-confidential objects only.

<span id="page-38-0"></span>**7.4 Crypto API elements**

implementation.c*[\(RS\\_CRYPTO\\_02305\)](#page-25-0)*

documented and communicated to the user.

*[02305,](#page-25-0) [RS\\_CRYPTO\\_02401\)](#page-27-1)*

*[CRYPTO\\_02002\)](#page-18-3)*

A [Crypto Provider](#page-8-4) is a structural element that organizes [Cryptographic prim](#page-8-10)[itives](#page-8-10). Every [Crypto Provider](#page-8-4) represents exactly either one hardware element, e.g., trusted platform module (TPM) or hardware security module (HSM), or one software element, e.g., cryptographic library. As a general rule, the stack vendor is expected to provide at least one [Crypto Provider](#page-8-4) for each hardware and/or software

<span id="page-38-5"></span>**[SWS\_CRYPT\_00004]**{DRAFT} dEach derived implementation of the interface class [ara::crypto::cryp::CryptoProvider](#page-103-3) shall encapsulate cryptographic transformations and associated resources, such as [ara::crypto::cryp::CryptoObject](#page-103-4) and [Cryptographic primitives](#page-8-10), of a single software or hardware cryptography

Note: a [Crypto Provider](#page-8-4) may expose only a subset of all available transformations or primitives of the underlying software or hardware cryptography implementation (e.g. in case of weak or outdated primitives). However, this implementation detail shall be

<span id="page-38-7"></span>**[SWS\_CRYPT\_00005]**{DRAFT} dThe global factory method [ara::crypto::Load-](#page-305-3)[CryptoProvider](#page-305-3) shall instantiate a [ara::crypto::cryp::CryptoProvider](#page-103-3) identified by the provided ara::core::InstanceSpecifier.c*[\(RS\\_CRYPTO\\_-](#page-27-1)*

<span id="page-38-6"></span>**[SWS\_CRYPT\_00006]**{DRAFT} dEach instance of a [Crypto Provider](#page-8-4) shall implement one coherent representation of either software based cryptographic algorithms, i.e. library, or hardware based cryptographic algorithms, e.g., [HSM](#page-7-8).c*[\(RS\\_CRYPTO\\_-](#page-25-0)*

<span id="page-38-2"></span>**[SWS\_CRYPT\_00007]**{DRAFT} dDerived implementations of the interface class [ara::crypto::cryp::CryptoProvider](#page-103-3) shall isolate all non-session [Key Ma](#page-8-3)[terial](#page-8-3) from the user ([Adaptive Application](#page-8-2)).c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_-](#page-18-3)*

<span id="page-38-8"></span>**[SWS\_CRYPT\_00009]**{DRAFT} dThe [ara::crypto::cryp::CryptoProvider](#page-103-3) shall be identified during runtime via call to [ara::crypto::LoadCryptoProvider](#page-305-3) with ara::core::InstanceSpecifier as an input parameter. Here ara:: core::InstanceSpecifier represents a path to [RPortPrototype](#page-341-0) mapped to ref-

<span id="page-38-3"></span>**[SWS\_CRYPT\_10003]**{DRAFT} dAll derived classes of [ara::crypto::cryp::](#page-102-5) [CryptoContext](#page-102-5) shall implement the interface [ara::crypto::cryp::Crypto-](#page-121-4)[Context::MyProvider](#page-121-4), which shall return a reference to the CryptoProvider

<span id="page-38-4"></span>**[SWS\_CRYPT\_00500]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-135-2)[Provider::CreateRandomGeneratorCtx](#page-135-2) shall return an instance of [ara::](#page-108-3)

39 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

erenced [ara::crypto::cryp::CryptoProvider](#page-103-3).c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

used to create a concrete instance of such a class.c*[\(RS\\_CRYPTO\\_02009\)](#page-20-2)*

element that is available in a project specific environment.

<span id="page-38-1"></span>**7.4.1 Crypto Provider**

*[02401\)](#page-27-1)*

[crypto::cryp::RandomGeneratorCtx](#page-108-3) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The instantiated [ara::](#page-108-3) [crypto::cryp::RandomGeneratorCtx](#page-108-3) shall only be seeded, if a local-state [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3) shall be created and the optional boolean parameter initialize is not provided or set to TRUE. The interface shall return

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not supported or equals [kAlgIdDefault](#page-324-4) but the [ara::crypto::cryp::Cryp-](#page-103-3)

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

While this enables applications to create a ready-to-go RandomGeneratorCtx, it cannot be guaranteed that seeding of the RandomGeneratorCtx is possible at this point in time, e.g., due to a lack of entropy.As applications shall be prevented from modifying the state of global-state RandomGeneratorCtx, applications shall also not be able to

<span id="page-39-2"></span>**[SWS\_CRYPT\_00506]**{DRAFT} dIf [ara::crypto::cryp::CryptoProvider::](#page-135-2) [CreateRandomGeneratorCtx](#page-135-2) is called to create a global-state [ara::crypto::](#page-108-3) [cryp::RandomGeneratorCtx](#page-108-3), the optional boolean parameter initialize shall be ignored and the requested RandomGeneratorCtx shall be returned without modification

<span id="page-39-0"></span>**[SWS\_CRYPT\_00601]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-133-2)[Provider::CreateKeyDerivationFunctionCtx](#page-133-2) shall return an instance of [ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

This context needs an identifier to specify the used cryptographic algorithm. This identifier is encoded with the common name as defined in chapter [7.5.](#page-99-0) This context will also be used in different areas to derive keys, such as Key Agreement or Key Encapsulation.

<span id="page-39-1"></span>**[SWS\_CRYPT\_00901]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-132-2)[Provider::CreateHashFunctionCtx](#page-132-2) shall return an instance of [ara::](#page-105-3) [crypto::cryp::HashFunctionCtx](#page-105-3) implementing the algorithm specified by the

40 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

[toProvider](#page-103-3) does not support random number generation.

ported but does not refer to random number generation.

trigger the seeding of any global-state RandomGeneratorCtx.

ported but does not refer to key derivation.

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

of its state.c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

shall return

supported.

c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

• [kBusyResource](#page-298-3), if seeding is requested but cannot be provided.

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

The [ara::crypto::CryptoAlgId](#page-296-4) identifier represents the common name as de-

<span id="page-40-2"></span>**[SWS\_CRYPT\_40960]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-131-2)[Provider::CreateHashDigest](#page-131-2) shall return an instance of [ara::crypto::](#page-109-3) [cryp::Signature](#page-109-3) initialized according to the provided [ara::crypto::Cryp](#page-296-4)[toAlgId](#page-296-4) and hash data (ara::crypto::ReadOnlyMemRegion value). The interface shall

• [kUnknownIdentifier](#page-298-2) , if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4) , if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

• [kInvalidInputSize](#page-298-5) , if the size of hash data provided is not compatible with

<span id="page-40-1"></span>**[SWS\_CRYPT\_01200]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-134-2)[Provider::CreateMessageAuthnCodeCtx](#page-134-2) shall return an instance of [ara::](#page-107-3) [crypto::cryp::MessageAuthnCodeCtx](#page-107-3) implementing the algorithm specified by

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is supported but does not refer to [Message Authentication Code](#page-9-5) generation or

<span id="page-40-0"></span>**[SWS\_CRYPT\_40963]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-138-2)[Provider::CreateSymmetricBlockCipherCtx](#page-138-2) shall return an instance of [ara::crypto::cryp::SymmetricBlockCipherCtx](#page-110-3) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

41 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ported but does not refer to symmetric [Block Cipher](#page-8-11) en/decryption.

only support ara::crypto::CryptoAlgIds of hash primitives and return

supported.

c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

fined in chapter [7.5.](#page-99-0)

supported.

c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

supported.

verification.

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

supported.

shall return

ported but does not refer to hashing.

ported but does not refer to hashing.

the provided [ara::crypto::CryptoAlgId](#page-296-4).

the provided parameter [ara::crypto::CryptoAlgId](#page-296-4).

<span id="page-41-0"></span>**[SWS\_CRYPT\_40964]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-137-2)[Provider::CreateStreamCipherCtx](#page-137-2) shall return an instance of [ara::](#page-110-4) [crypto::cryp::StreamCipherCtx](#page-110-4) implementing the algorithm specified by the

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

ported but does not refer to symmetric [Stream Cipher](#page-9-6) en/decryption

rameter [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

ported but does not refer to symmetric key-wrapping.

provided parameter [ara::crypto::CryptoAlgId](#page-296-4).

ported but does not refer to signature verification.

ported but does not refer to authenticated encryption/decryption.

<span id="page-41-2"></span>**[SWS\_CRYPT\_01806]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-130-2)[Provider::CreateAuthCipherCtx](#page-130-2) shall return an instance of [ara::crypto::](#page-102-6) [cryp::AuthCipherCtx](#page-102-6) implementing the algorithm specified by the provided pa-

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

<span id="page-41-3"></span>**[SWS\_CRYPT\_40965]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-138-3)[Provider::CreateSymmetricKeyWrapperCtx](#page-138-3) shall return an instance of [ara::](#page-111-3) [crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

<span id="page-41-1"></span>**[SWS\_CRYPT\_02400]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-139-3)[Provider::CreateVerifierPublicCtx](#page-139-3) shall return an instance of [ara::](#page-111-4) [crypto::cryp::VerifierPublicCtx](#page-111-4) implementing the algorithm specified by the

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

42 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

supported.

supported.

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

supported.

c*[\(RS\\_CRYPTO\\_02208\)](#page-24-2)*

supported.

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

c*[\(RS\\_CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02201\)](#page-22-0)*

<span id="page-42-1"></span>**[SWS\_CRYPT\_02408]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-137-3)[Provider::CreateSignerPrivateCtx](#page-137-3) shall return an instance of [ara::](#page-110-5) [crypto::cryp::SignerPrivateCtx](#page-110-5) implementing the primitive specified by the

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

<span id="page-42-2"></span>**[SWS\_CRYPT\_02409]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-136-2)[Provider::CreateSigEncodePrivateCtx](#page-136-2) shall return an instance of [ara::](#page-109-4) [crypto::cryp::SigEncodePrivateCtx](#page-109-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

ported but does not refer signature generation with message encoding.

<span id="page-42-3"></span>**[SWS\_CRYPT\_02410]**{DRAFT} dThe interface [ara::crypto::cryp::Cryp](#page-135-3)[toProvider::CreateMsgRecoveryPublicCtx](#page-135-3) shall return an instance of ara::crypto::cryp:: [ara::crypto::cryp::MsgRecoveryPublicCtx](#page-107-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4).

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

ported but does not refer to signature verification with message recovery.

<span id="page-42-0"></span>**[SWS\_CRYPT\_40966]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-131-3)[Provider::CreateEncryptorPublicCtx](#page-131-3) shall return an instance of [ara::](#page-105-4) [crypto::cryp::EncryptorPublicCtx](#page-105-4) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

43 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ported but does not refer but does not refer to assymetric encryption.

provided algorithm [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

ported but does not refer to signature generation..

supported.

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

supported.

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

The interface shall return

supported.

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

supported.

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

<span id="page-43-1"></span>**[SWS\_CRYPT\_40967]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-134-3)[Provider::CreateKeyEncapsulatorPublicCtx](#page-134-3) shall return an instance of [ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

<span id="page-43-2"></span>**[SWS\_CRYPT\_40968]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-133-3)[Provider::CreateKeyDecapsulatorPrivateCtx](#page-133-3) shall return an instance of [ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The in-

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

<span id="page-43-0"></span>**[SWS\_CRYPT\_40961]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-136-3)[Provider::CreateSignature](#page-136-3) shall return an instance of [ara::crypto::](#page-109-3) [cryp::Signature](#page-109-3) initialized according to the provided primary [ara::crypto::](#page-296-4) [CryptoAlgId](#page-296-4), authentication tag (ara::crypto::ReadOnlyMemRegion value), the provided [ara::crypto::cryp::RestrictedUseObject](#page-108-4) key and optionally a secondary [ara::crypto::CryptoAlgId](#page-296-4) of the hash function used with the primary digital signature algorithm. The interface shall only support primary ara::crypto::CryptoAlgIds of digital signature and [Message Authentication Code](#page-9-5)

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided CryptoAlgIds are supported but do not refer

• [kInvalidInputSize](#page-298-5), if the size of the authentication tag provided is not com-

• [kIncompatibleArguments](#page-298-6), if the primary and secondary [ara::crypto::](#page-296-4) [CryptoAlgId](#page-296-4)s are incompatible or if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::RestrictedUseObject](#page-108-4) is incompatible

with either the primary and secondary [ara::crypto::CryptoAlgId](#page-296-4).

44 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

to digital signature or [Message Authentication Code](#page-9-5) primitives.

patible with the provided primary [ara::crypto::CryptoAlgId](#page-296-4).

ported but does not refer to key encapsulation.

ported but does not refer to key decapsulation.

shall return

supported.

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

terface shall return

supported.

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

primitives and return

supported.

<span id="page-44-0"></span>**[SWS\_CRYPT\_40962]**{DRAFT} dThe interfaces [ara::crypto::cryp::Cryp-](#page-141-2)

[Provider::GenerateSeed](#page-142-2) and [ara::crypto::cryp::CryptoProvider::](#page-142-3) [GenerateSymmetricKey](#page-142-3) shall generate secret key-material according to the provided [ara::crypto::CryptoAlgId](#page-296-4) return an instance of [ara::crypto::cryp::](#page-107-5) [PrivateKey](#page-107-5), [ara::crypto::cryp::SecretSeed](#page-108-5) or [ara::crypto::cryp::](#page-111-5) [SymmetricKey](#page-111-5) respectively. Each function shall initialize the object according to the provided [ara::crypto::AllowedUsageFlags](#page-296-5) and boolean attribute isSession,

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

ported but does not refer to primitive that the interfaces shall generate.

<span id="page-44-1"></span>**[SWS\_CRYPT\_40969]**{DRAFT} dThe interface [ara::crypto::cryp::Crypto-](#page-132-3)[Provider::CreateKeyAgreementPrivateCtx](#page-132-3) shall return an instance of [ara::](#page-105-5) [crypto::cryp::KeyAgreementPrivateCtx](#page-105-5) implementing the algorithm specified by the provided parameter [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

<span id="page-44-2"></span>**[SWS\_CRYPT\_40970]**{DRAFT} **Translation of common name to vendor identifier** dThe interface [ara::crypto::cryp::CryptoProvider::ConvertToAlgId](#page-129-2) shall convert the provided primitive name from its string representation according to NamingConvention into a vendor specific [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return [kAlgIdUndefined](#page-323-3), if the provided primitive name is not supported.c

<span id="page-44-3"></span>**[SWS\_CRYPT\_40971]**{DRAFT} **Translation of identifier to name** dThe [ara::](#page-129-3) [crypto::cryp::CryptoProvider::ConvertToAlgName](#page-129-3) shall convert a vendor

The interface [ara::crypto::cryp::CryptoProvider::ConvertToAlgName](#page-129-3) shall convert the provided vendor specific [ara::crypto::CryptoAlgId](#page-296-4) into a primitive name according to NamingConvention. The interface shall return a ara::core::StringView of the converted primitive name or [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not supported.c*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

45 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

specific algorithm identifier to the common name of the cryptographic algorithm.

[toProvider::GeneratePrivateKey](#page-141-2),[ara::crypto::cryp::Crypto-](#page-142-2)

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

supported.

c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

supported.

c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

e.g. as [isSession](#page-142-4). The interface shall return

ported but does not refer to key agreement.

Note: generation of strong key-material is the foundation that underpins all security properties of further cryptographic transformations or protocols. It is the stack vendor's responsibility to ensure strong key-material is generated. The user of the above mentioned generate interfaces provides additional restrictions of how the generated key-material may be used, e.g. restricting usage of a [Symmetric Key](#page-9-7) only to message authentication, forbidding the key-material to be exported or to be persistently

The [ara::crypto::CryptoAlgId](#page-296-4) is the implementation specific identifier that represents the algorithm name, as described in chapter NamingConvention. With this identifier the context is setup matching the requested algorithm. Here, the setup can influence the organization of the cryptographic material, the provided internal buffers for keys, input, or output data and the buffers length. Some cryptographic algorithms need specific initialization parameters. All the specific needs of an algorithm are specified by the corresponding standards, and provide details on how to internally setup the

Generating randomness or pseudo randomness is required for many operations such as creating [Salts](#page-9-8) or [Nonces](#page-9-9). In order to enable applications to perform these opera-

Randomness can be generated by True [Random Number Generators](#page-9-10) (TRNGs) or by Cryptographically Secure Pseudo [Random Number Generators](#page-9-10) (CSPRNGs). CSPRNGs hold an internal state that needs to be securely seeded with sufficient entropy. This entropy is used to generate a deterministic but unpredictable stream of random data. More information on the desired properties of CSPRNGs can be found in [\[9,](#page-10-10) BSIDRNG: Functionality Classes and Evaluation Methodology for Deterministic

<span id="page-45-1"></span>**[SWS\_CRYPT\_00501]**{DRAFT} dIf a [Crypto Provider](#page-8-4) provides one or more random generator implementations, one random generator implementation shall be documented as the default and a corresponding RandomGeneratorCtx shall be returned when [ara::crypto::cryp::CryptoProvider::CreateRandomGener-](#page-135-2)

If a [Crypto Provider](#page-8-4) provides one or more [RNG](#page-7-10) implementations, one [RNG](#page-7-10) implementation shall be documented as the default. If [ara::crypto::cryp::Cryp](#page-135-2)[toProvider::CreateRandomGeneratorCtx](#page-135-2) is called with the [algId](#page-135-4) parameter equal to kAlgIdDefault , it shall return the default [RNG](#page-7-10) implementation context.c

The definition of the default [RNG](#page-7-10) and its implementation is not specified in this docu-

Each [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3) may either rely on state local to the [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3) instance only, or may rely

46 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[Crypto Provider](#page-8-4) and its supported [Cryptographic primitives](#page-8-10).

tions, [CryptoAPI](#page-8-1) provides an interface to generate random data.

<span id="page-45-0"></span>**7.4.1.1 Random Number Generator (RNG)**

[Random Number Generators](#page-9-10)].

*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

ment.

[atorCtx](#page-135-2) is called with [algId](#page-135-4) == kAlgIdDefault.

stored (session keys).

on global state shared among different [ara::crypto::cryp::RandomGenera](#page-108-3)[torCtx](#page-108-3)'s instances. In order to prevent malicious applications from being able to predict random data generated for other processes, it is important to ensure that applications must not modify the global state of any [ara::crypto::cryp::Random-](#page-108-3)

<span id="page-46-0"></span>**[SWS\_CRYPT\_00502]**{DRAFT} dIf a [ara::crypto::cryp::RandomGenera](#page-108-3)[torCtx](#page-108-3) uses global state or local state without support for user-provided seed/entropy, calls to its methods [ara::crypto::cryp::RandomGeneratorCtx::Seed](#page-187-2), [ara::crypto::cryp::RandomGeneratorCtx::SetKey](#page-188-3) and [ara::crypto::](#page-185-3) [cryp::RandomGeneratorCtx::AddEntropy](#page-185-3) shall return [kUnsupported](#page-298-7) without

<span id="page-46-1"></span>**[SWS\_CRYPT\_00503]**{DRAFT} d[ara::crypto::cryp::RandomGenera](#page-187-2)[torCtx::Seed](#page-187-2), and [ara::crypto::cryp::RandomGeneratorCtx::SetKey](#page-188-3) shall return [kUsageViolation](#page-299-1) without modifying the state, if they are called with a [Symmetric Key](#page-9-7) or a [SecretSeed](#page-9-11) without the allowed usage flag kAllowRngInit.c

<span id="page-46-4"></span>**[SWS\_CRYPT\_40988]**{DRAFT} dThe interface [ara::crypto::cryp::Random-](#page-187-2)[GeneratorCtx::Seed](#page-187-2) shall apply the provided data as a seed value for random

<span id="page-46-5"></span>**[SWS\_CRYPT\_40989]**{DRAFT} dIf a [ara::crypto::cryp::RandomGenera](#page-108-3)[torCtx](#page-108-3) instance supports keyed random number generation, the interface [ara::](#page-188-3) [crypto::cryp::RandomGeneratorCtx::SetKey](#page-188-3) shall use the provided key-

<span id="page-46-6"></span>**[SWS\_CRYPT\_40990]**{DRAFT} dThe interface [ara::crypto::cryp::Random-](#page-185-3)[GeneratorCtx::AddEntropy](#page-185-3) shall use the provided data as additional entropy for

How global-state [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3)s are seeded is stack-vendor and/or project specific and out of scope of this specification. Local-state [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3)'s may be seeded by [FC Crypto](#page-7-0).

<span id="page-46-2"></span>**[SWS\_CRYPT\_00504]**{DRAFT} dIf [ara::crypto::cryp::CryptoProvider::](#page-135-2) [CreateRandomGeneratorCtx](#page-135-2) is called to create a local-state [ara::crypto::](#page-108-3) [cryp::RandomGeneratorCtx](#page-108-3) with [initialize](#page-135-5) set to true, the internal state of the created [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3) shall be seeded by [FC](#page-7-0)

While this enables applications to create a ready-to-go [ara::crypto::cryp::Ran](#page-108-3)[domGeneratorCtx](#page-108-3), it cannot be guaranteed that seeding of the [ara::crypto::](#page-108-3) [cryp::RandomGeneratorCtx](#page-108-3) is possible at this point in time, e.g., due to a lack of

<span id="page-46-3"></span>**[SWS\_CRYPT\_00505]**{DRAFT} dIf [ara::crypto::cryp::CryptoProvider::](#page-135-2) [CreateRandomGeneratorCtx](#page-135-2) is called to create a local-state [ara::crypto::](#page-108-3) [cryp::RandomGeneratorCtx](#page-108-3) with [initialize](#page-135-5) set to true but the context currently

47 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

modifying the global state or local state.c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

material for random number generation.c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

random number generation.c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

[Crypto](#page-7-0) before returning.c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

[GeneratorCtx](#page-108-3).

*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

entropy.

number generation.c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

cannot be seeded, [ara::crypto::cryp::CryptoProvider::CreateRandom-](#page-135-2)

As applications shall be prevented from modifying the state of global-state [ara::](#page-108-3) [crypto::cryp::RandomGeneratorCtx](#page-108-3), applications shall also not be able to trigger the seeding of any global-state [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3).

A [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3) may have insufficient entropy to serve a request for random data, e.g., because it has not been seeded or because it ran out of entropy. In these cases, [ara::crypto::cryp::RandomGeneratorCtx::](#page-186-2)

<span id="page-47-3"></span>**[SWS\_CRYPT\_00507]**{DRAFT} dIf a call to [ara::crypto::cryp::RandomGener](#page-186-2)[atorCtx::Generate](#page-186-2) of a global-state [ara::crypto::cryp::RandomGenera](#page-108-3)[torCtx](#page-108-3) cannot be served with the requested number of random bytes, [kBusyRe-](#page-298-3)

<span id="page-47-4"></span>**[SWS\_CRYPT\_00508]**{DRAFT} dIf a call to [ara::crypto::cryp::RandomGen](#page-186-2)[eratorCtx::Generate](#page-186-2) of a local-state [ara::crypto::cryp::RandomGenera](#page-108-3)[torCtx](#page-108-3) cannot be served with the requested number of random bytes, [kUninitial-](#page-299-2)

These errors represent the possible handling of the error by applications: For a globalstate [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3) the application has to wait, whereas for a local-state [ara::crypto::cryp::RandomGeneratorCtx](#page-108-3) the appli-

<span id="page-47-0"></span>**[SWS\_CRYPT\_40983]**{DRAFT} dThe function [ara::crypto::GenerateRandom-](#page-306-2)[Data](#page-306-2) shall return random data generated from the default random data source of FC Crypto or [kBusyResource](#page-298-3) if the requested number of random bytes cannot be pro-

According to [\[10\]](#page-10-11), [\[11\]](#page-10-12), [\[12\]](#page-10-13), and [\[13\]](#page-10-14) the Key Derivation Function ([KDF](#page-7-11)) shall prevent that an attacker, when a derived key was obtained, will gather information about the master secret value or other derived keys. It is also important to strengthen the derived key to prevent an attacker to guess or to brute force the derived key. Therefore, good keys are derived by adding a [Salt](#page-9-8), which avoids dictionary attacks, and a number of

<span id="page-47-2"></span>**[SWS\_CRYPT\_00603]**{DRAFT} **Symmetric encryption based [KDF](#page-7-11)** dBeside the usage of hashes, the [FC Crypto](#page-7-0) shall allow to parametrize symmetric encryption algorithms as the used key derivation function. This is done by the algorithm identifier as

48 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[izedContext](#page-299-2) shall be returned.c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

cation has to provide additional entropy.

<span id="page-47-1"></span>**7.4.1.2 Key Derivation Function (KDF)**

iterations, which increase the guessing delay.

vided.c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

well.c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

[GeneratorCtx](#page-135-2) shall return [kBusyResource](#page-298-3).c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

[Generate](#page-186-2) shall return errors.

[source](#page-298-3) shall be returned.

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

<span id="page-48-0"></span>**[SWS\_CRYPT\_00608]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-168-3)[DerivationFunctionCtx::AddSalt](#page-168-3) shall add a [Salt](#page-9-8) value stored in the

• [ara::crypto::cryp::KeyDerivationFunctionCtx::AddSalt](#page-168-3) shall return a [kInvalidInputSize](#page-298-5) error, if the size of the provided [Salt](#page-9-8) is not supported by the [ara::crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

The [CryptoAPI](#page-8-1) provides the [ara::crypto::cryp::KeyDerivationFunc](#page-168-3)[tionCtx::AddSalt](#page-168-3) interface in the [KDF](#page-7-11) context. Deriving the key is done by the given target symmetric algorithm identifier, which also defines a length of derived key.

<span id="page-48-1"></span>**[SWS\_CRYPT\_00609]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-169-2)[DerivationFunctionCtx::AddSecretSalt](#page-169-2) shall add a secret [Salt](#page-9-8) value stored in the provided [ara::crypto::cryp::SecretSeed](#page-108-5) for subsequent key derivation

• [ara::crypto::cryp::KeyDerivationFunctionCtx::AddSecretSalt](#page-169-2) shall return a [kInvalidInputSize](#page-298-5) error, if the size of the provided secret [Salt](#page-9-8) is not supported by the [ara::crypto::CryptoAlgId](#page-296-4) used to instantiate this

<span id="page-48-2"></span>**[SWS\_CRYPT\_00610]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-169-3)[DerivationFunctionCtx::ConfigIterations](#page-169-3) shall configure the number of iterations for subsequent key derivation. If the provided number of iterations is smaller or larger than the implementation of this interface supports, the interface shall return the actual number of iterations applied otherwise the interface shall return the provided

The stack vendor may restrict the maximum number of iterations to avoid overloading the system. The stack vendor may enforce a minimum number of itertions needed to

<span id="page-48-3"></span>**[SWS\_CRYPT\_00611]**{DRAFT} dThe interfaces [ara::crypto::cryp::Key-](#page-170-3)[DerivationFunctionCtx::DeriveKey](#page-170-3) and [ara::crypto::cryp::Key-](#page-170-4)[DerivationFunctionCtx::DeriveSeed](#page-170-4) shall apply the configured key derivation algorithm for the provided context configuration. The interface shall return the derived [Key Material](#page-8-3) as a [ara::crypto::cryp::SymmetricKey](#page-111-5) or [ara::crypto::](#page-108-5) [cryp::SecretSeed](#page-108-5) respectively. The returned objects shall be configured according to the provided flags [isSession](#page-170-5) or [isExportable](#page-170-6) and [isSession](#page-170-7) or [isExportable](#page-170-8). If the flags are not provided the object instance shall be session and not exportable. The interface shall return [kUninitializedContext](#page-299-2), if the configured key derivation algorithm requires more context configuration than provided.c

<span id="page-48-4"></span>**[SWS\_CRYPT\_40944]**{DRAFT} dThe interfaces [ara::crypto::cryp::Key-](#page-173-2)[DerivationFunctionCtx::SetSourceKeyMaterial](#page-173-2) and [ara::crypto::](#page-173-2) [cryp::KeyDerivationFunctionCtx::SetSourceKeyMaterial](#page-173-2) shall deploy

49 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

provided non-secret ReadOnlyMemRegion for subsequent key derivation

c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

context.

derive a secure key.

*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

number of iterations.c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

the provided data ([ara::crypto::cryp::RestrictedUseObject](#page-108-4) or [ara::](#page-297-3) [crypto::ReadOnlyMemRegion](#page-297-3) as source input for key derivation. The interface

• [kUsageViolation](#page-299-1) error, if the allowed usage flag[kAllowKdfMaterial](#page-328-4) of the

• [kUsageViolation](#page-299-1) error, if the allowed usage flags of the provided [ara::](#page-108-4) [crypto::cryp::RestrictedUseObject](#page-108-4) are more restrictive than the allowed usage flags previously set by [ara::crypto::cryp::KeyDerivation-](#page-173-3)

• [kIncompatibleObject](#page-299-3) error, if the provided [ara::crypto::cryp::Re](#page-108-4)[strictedUseObject](#page-108-4) belongs to a different [ara::crypto::cryp::Crypto-](#page-103-3)

• [kBruteForceRisk](#page-299-4) error, if the provided source material is below a implemen-

<span id="page-49-0"></span>**[SWS\_CRYPT\_40945]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-173-3)[DerivationFunctionCtx::Init](#page-173-3) shall configure the key derivation by setting the provided [targetKeyId](#page-173-4), [ara::crypto::CryptoAlgId](#page-296-4), and optionally usage flags and context label of the derived key. If no usage flags are provided,

• [kUsageViolation](#page-299-1) error, if a [ara::crypto::cryp::RestrictedUseOb](#page-108-4)[ject](#page-108-4) has been provided as source [Key Material](#page-8-3) and its allowed usage flags

• [kInvalidArgument](#page-298-4) error, if the provided [targetAlgId](#page-173-5) does not specify a

are more restrictive than the allowed usage flags provided by this interface.

<span id="page-49-1"></span>**[SWS\_CRYPT\_40946]**{DRAFT} dThe interface [ara::crypto::cryp::Key-](#page-172-2)[DerivationFunctionCtx::GetTargetAllowedUsage](#page-172-2) shall return the allowed

• If the context has not yet been configured by a call to [ara::crypto::cryp::](#page-173-3) [KeyDerivationFunctionCtx::Init](#page-173-3) and a [ara::crypto::cryp::Re](#page-108-4)[strictedUseObject](#page-108-4) has been provided as source [Key Material](#page-8-3), the al-

• If the context has not yet been configured by a call to [ara::crypto::cryp::](#page-173-3) [KeyDerivationFunctionCtx::Init](#page-173-3) and no [ara::crypto::cryp::Re](#page-108-4)[strictedUseObject](#page-108-4) has been provided as source [Key Material](#page-8-3), [kAl-](#page-326-3)

50 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

lowed usage flags of the source key-material shall be returned.

[lowKdfMaterialAnyUsage](#page-326-3) shall be returned.

kAllowKdfMaterialAnyUsage shall be used instead. The interface shall return:

provided [ara::crypto::cryp::RestrictedUseObject](#page-108-4) is not set.

shall return

[FunctionCtx::Init](#page-173-3).

[Provider](#page-103-3) instance.

tation defined size

symmetric key algorithm.

c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

usage flags of the derived key.

c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

• If the context has been configured by a call to [ara::crypto::cryp::Key-](#page-173-3)[DerivationFunctionCtx::Init](#page-173-3), the provided [ara::crypto::Allowe](#page-296-5)[dUsageFlags](#page-296-5) shall be returned or [kAllowKdfMaterialAnyUsage](#page-326-3) in case

A hash-function is a one-way function and maps an arbitrary string of bits to a fixedlength string of bits. Due to its nature the bit string result is practical infeasible to invert. Hash-functions are basic elements of cryptography functions. Therefore, the [FC Crypto](#page-7-0) allows application and [Functional Clusters](#page-8-0) to use common hashfunctions and expose access via the [CryptoAPI](#page-8-1) to the user. The [FC Crypto](#page-7-0) ensures that the typical properties of modern hash-functions are met and not altered by third

• Determinism: the same input to the hash-function generates always the same

• Correlation freedom: a small change to the input changes the output significant

<span id="page-50-1"></span>**[SWS\_CRYPT\_00902]**{DRAFT} dThe [ara::crypto::cryp::HashFunctionCtx](#page-105-3)

<span id="page-50-2"></span>**[SWS\_CRYPT\_00903]**{DRAFT} dThe [ara::crypto::cryp::HashFunctionCtx](#page-105-3) shall store the calculated hash value until this [ara::crypto::cryp::HashFunc](#page-105-3)[tionCtx](#page-105-3) object is destroyed or the function [ara::crypto::cryp::HashFunc-](#page-160-3)

<span id="page-50-3"></span>**[SWS\_CRYPT\_00908]**{DRAFT} **Start** dThe functions [ara::crypto::cryp::Hash-](#page-160-3)[FunctionCtx::Start](#page-160-3), [ara::crypto::cryp::HashFunctionCtx::Start](#page-161-2), [ara::crypto::cryp::HashFunctionCtx::Start](#page-160-4) shall clear the current hash

• [ara::crypto::cryp::HashFunctionCtx::Start](#page-160-3), [ara::crypto::](#page-160-4)

• [kInvalidInputSize](#page-298-5) error, if the size of the provided [IV](#page-7-12) is not supported by

51 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[ara::crypto::AllowedUsageFlags](#page-296-5) have not been provided.

parties. The typical properties of modern hash-functions are:

• No revert: the result is infeasible to revert to the input.

• Collision freedom: two different inputs generate different output.

• Speed: results are quick to compute.

without providing a correlation of all parts.

[tionCtx::Start](#page-160-3) is called again.c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

[cryp::HashFunctionCtx::Start](#page-160-4) shall return a

the configured context [ara::crypto::CryptoAlgId](#page-296-4).

value and initialize the context with the provided [IV](#page-7-12).

c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

<span id="page-50-0"></span>**7.4.1.3 Hashing**

result.

shall implement hashing.

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

• [ara::crypto::cryp::HashFunctionCtx::Start](#page-160-3), [ara::crypto::](#page-160-4) [cryp::HashFunctionCtx::Start](#page-160-4) shall return a [kUnsupported](#page-298-7) error, if the configured context [ara::crypto::CryptoAlgId](#page-296-4) does not support an [IV](#page-7-12).

• [ara::crypto::cryp::HashFunctionCtx::Start](#page-161-2) shall return a

Note, Start method can be called after Update method. In this case the [ara::](#page-105-3) [crypto::cryp::HashFunctionCtx](#page-105-3) will not return an error, instead Start method

Some [Cryptographic primitives](#page-8-10) require an Initialization Vector to guarantee randomness or freshness during the data processing. When an application or [Func](#page-8-0)[tional Cluster](#page-8-0) specifies a cryptographic primitive, which requires an [IV](#page-7-12), the caller

Hash-function calculation can be resource intensive when the input data has an arbitrary length, which may exceed some (very large) implementation defined bound. A solution is to generate hashes incrementally by presenting parts of the input data,

• Commonly in practice the entire hash object is not in one contiguous segment available. Instead, often parts are used independently as given by the [HMAC](#page-7-7) function for example. Here, the inner hash is some preprocessed keying material, followed by the message being [MAC](#page-7-6)'ed. Therefore, a temporary buffer consisting of the [HMAC](#page-7-7) inner key ("ipad") and the message can be created. However, this is

• The incrementally creation allows to run the hash implementation in memory complexity O(1). The needed memory space for calculation is independent of input size. This is very easy to do with current hash function, such as [SHA-2](#page-7-13) and [SHA-3](#page-7-14), where, with a small amount of side memory, the hashing processes the

When an application or [Functional Cluster](#page-8-0) uses the hash-function of [FC](#page-7-0) [Crypto](#page-7-0), it expects that the Crypto Provider supports this elementary characteris-

<span id="page-51-0"></span>**[SWS\_CRYPT\_00905]**{DRAFT} **Update** dThe functions [ara::crypto::cryp::](#page-161-3) [HashFunctionCtx::Update](#page-161-3), [ara::crypto::cryp::HashFunctionCtx::Up](#page-162-2)[date](#page-162-2), [ara::crypto::cryp::HashFunctionCtx::Update](#page-162-3) shall implement the

<span id="page-51-1"></span>**[SWS\_CRYPT\_00909]**{DRAFT} **Update** dThe user application shall be able to call Update multiple times, each time providing a new chunk of data. Update shall update the hash value calculation with each new chunk. Update shall return a CryptoError-Domain::kProcessingNotStarted error, if Start has not been called before.c

52 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

tic and the [CryptoAPI](#page-8-1) exposes the corresponding interface.

configured hash algorithm calculation.c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

which is hashed. This elementary characteristic is based on two reasons:

[toAlgId](#page-296-4) expected an [IV](#page-7-12) but none was provided.

c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

must provide the [IV](#page-7-12).

an overhead.

*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

message in pieces.

will start a new hash value calculation.

[kMissingArgument](#page-299-5) error, if the configured context [ara::crypto::Cryp-](#page-296-4)

With the support of the incrementally creation characteristics the [FC Crypto](#page-7-0) lost the possibility to know when the input data ends. Therefore, the application or [Func](#page-8-0)[tional Cluster](#page-8-0) needs the possibility to inform the [Crypto Provider](#page-8-4) that all parts of the input was provided and no further input must be processed. The [CryptoAPI](#page-8-1)

<span id="page-52-2"></span>**[SWS\_CRYPT\_00906]**{DRAFT} **Finish** dThe function [ara::crypto::cryp::](#page-159-3) [HashFunctionCtx::Finish](#page-159-3) shall finalize the hash value calculation and return the

• [ara::crypto::cryp::HashFunctionCtx::Finish](#page-159-3) shall return a CryptoErrorDomain::kProcessingNotStarted error, if Start has not been

• [ara::crypto::cryp::HashFunctionCtx::Finish](#page-159-3) shall return a CryptoErrorDomain::kInvalidUsageOrder error, if Update has not been

<span id="page-52-4"></span>**[SWS\_CRYPT\_00910]**{DRAFT} dIf Finish is called multiple times for the same hash value calculation, then only the first call shall apply the finalizations step; i.e. all other

If the signature object is produced by a plain hash-function, then the dependent [COUID](#page-6-4) of the signature should be set to [COUID](#page-6-4) of context. However, the hash algorithm ID field of the signature shall be set according to the used algorithm ID. If the signature object is produced by a keyed [MAC](#page-7-6)/[HMAC](#page-7-7)/[AE](#page-6-5)/[AEAD](#page-6-6) algorithm, then the dependence [COUID](#page-6-4) of the signature should be set to [COUID](#page-6-4) of used [Symmetric Key](#page-9-7). Instead, the

<span id="page-52-3"></span>**[SWS\_CRYPT\_00907]**{DRAFT} **Retrieving the hash value** dThe functions [ara::](#page-160-5) [crypto::cryp::HashFunctionCtx::GetDigest](#page-160-5), ara::crypto::cryp:: HashFunctionCtx::GetDigest shall return the finalized hash value or part of the hash value, if the application requested an offset. The offset specifies the first byte

<span id="page-52-0"></span>**[SWS\_CRYPT\_00919]**{DRAFT} **Signalization of missing finalization error** dThe functions [ara::crypto::cryp::HashFunctionCtx::GetDigest](#page-160-5), ara:: crypto::cryp::HashFunctionCtx::GetDigest shall return a [kProcessing-](#page-299-6)[NotFinished](#page-299-6) error, if [ara::crypto::cryp::HashFunctionCtx::Finish](#page-159-3) has

According to the ISO-9797 [\[14\]](#page-11-0) [Message Authentication Code](#page-9-5) ([MAC](#page-7-6)) algorithms are data integrity mechanisms that compute a short string (the Message Authentication Code or MAC) as a complex function of every bit of the data and of a secret key. Their

53 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

not been called for the current hash value calculation.c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

hash algorithm ID field of the signature shall be set to an unknown algorithm ID.

that shall be included in the returned buffer.c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

<span id="page-52-1"></span>**7.4.1.4 Message Authentication Code (MAC)**

subsequent calls shall only return the hash value.c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

supports this signaling with a corresponding interface.

successfully called before.

c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

hash value, i.e. no more data may be provided by Update.

called successfully after the last call to Start.

main security property is unforgeability: someone who does not know the secret key

[MAC](#page-7-6) algorithms can be used to provide data integrity, as defined in defined in [\[15\]](#page-11-1) and in [\[16\]](#page-11-2). Their purpose is the detection of any unauthorized modification of the data such as deletion, insertion, or transportation of items within data. This includes both malicious and accidental modifications. [MAC](#page-7-6) algorithms can also provide data origin authentication. This means that they can provide assurance that a message has been

In order to support these mechanism, the [FC Crypto](#page-7-0) must provide three basic build-

The FC Crypto shall support [Message Authentication Code](#page-9-5) generation as de-

This identifier is encoded with the common name as defined in chapter [7.5.](#page-99-0) [MAC](#page-7-6) algorithms can be constructed from other [Cryptographic primitives](#page-8-10), like cryptographic hash functions (as in the case of HMAC), which are specified in chapter [7.4.1.3,](#page-50-0) or from [Block Cipher](#page-8-11) algorithms, as defined in chapter [7.4.1.5.1.](#page-56-4) Both variants are supported by the [FC Crypto](#page-7-0). However, the [Crypto Provider](#page-8-4) can either directly access the cryptographic algorithm or use the exposed interfaces provided by the

The context handles two different use cases, when an application or [Functional](#page-8-0)

• The context was fresh initialized. No former data was stored in the context, so the [Crypto Provider](#page-8-4) can start the calculation on the new data stream (depending

• The context was used previously. Thus, previous stored content will be deleted, the context is rest to a fresh initialization state, and the calculation is started on

Some [Cryptographic primitives](#page-8-10) require an Initialization Vector to guarantee randomness or freshness during the data processing. When an application or [Func](#page-8-0)[tional Cluster](#page-8-0) specifies a cryptographic primitive, which requires an [IV](#page-7-12), as [MAC](#page-7-6) algorithms, the caller must provide the [IV](#page-7-12). Otherwise the [Crypto Provider](#page-8-4) will throw

<span id="page-53-0"></span>**[SWS\_CRYPT\_01202]**{DRAFT} dAt initialization phase the context allows to specify an optional Initialization Vector ([IV](#page-7-12)) or [Nonce](#page-9-9) value. If [IV](#page-7-12) size is greater than maximally by the algorithm supported length, then an [FC Crypto](#page-7-0) uses the leading bytes only.c

54 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

should not be able to predict the MAC on any new data string.

originated by an entity in possession of a specific secret key.

[Cluster](#page-8-0) start processing or generation of the hash-value:

ing blocks:

[CryptoAPI](#page-8-1).

an error.

*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

• A key generation algorithm

• An signing algorithm

• A verifying algorithm

from the primitive).

the new given data stream.

scribed in [\[15\]](#page-11-1) and in [\[16\]](#page-11-2).

<span id="page-54-0"></span>**[SWS\_CRYPT\_01201]**{DRAFT} dThe function [ara::crypto::cryp::MessageAu](#page-179-3)[thnCodeCtx::Start](#page-179-3) shall initialize the context for a new data stream processing or

• [kUninitializedContext](#page-299-2) error, if the context was not initialized by deploying

• [kInvalidInputSize](#page-298-5) error, if the size of provided IV is not supported (i.e. if it is

• [kUnsupported](#page-298-7) error, if if the base algorithm (or its current implementation) principally does not support the IV variation, but provided IV value is not empty.

<span id="page-54-1"></span>**[SWS\_CRYPT\_01203]**{DRAFT} **Start** dThe function [ara::crypto::cryp::Mes](#page-180-1)[sageAuthnCodeCtx::Start](#page-180-1) shall initialize the context for a new data stream processing or generation (depending on the primitive) with a secret seed. If the size of the secret seed size is greater than maximum supported by the algorithm then an implementation may use the leading bytes only from the sequence. The function shall

• [kUninitializedContext](#page-299-2) error, if the context was not initialized by deploying

• [kInvalidInputSize](#page-298-5) error, if the size of provided secret seed is not supported

• [kUnsupported](#page-298-7) if the base algorithm (or its current implementation) principally

• [kUsageViolation](#page-299-1) error, if this transformation type is prohibited by the "allowed

<span id="page-54-2"></span>**[SWS\_CRYPT\_01204]**{DRAFT} **Update** dThe functions [ara::crypto::cryp::](#page-181-3) [MessageAuthnCodeCtx::Update](#page-181-3), [ara::crypto::cryp::MessageAuthn-](#page-181-4)[CodeCtx::Update](#page-181-4), [ara::crypto::cryp::MessageAuthnCodeCtx::Update](#page-181-5) shall update the digest calculation context by a new part of the message. The functions

• [kProcessingNotStarted](#page-299-7) error, if the digest calculation was not initiated by a call of the [ara::crypto::cryp::MessageAuthnCodeCtx::Start](#page-180-1) method.

<span id="page-54-3"></span>**[SWS\_CRYPT\_01207]**{DRAFT} **Finish** dThe function [ara::crypto::cryp::Mes](#page-177-2)[sageAuthnCodeCtx::Finish](#page-177-2) shall finalize the MAC calculation, After the call of this function no more data can be provided by calling[ara::crypto::cryp::Mes-](#page-181-4)

55 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

generation (depending on the the primitive). The function shall return:

a key.

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

return:

a key.

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

shall return:

not enough for the initialization).

(i.e. if it is not enough for the initialization).

does not support the secret seed variation.

usage" restrictions of the provided Secret Seed object.

[sageAuthnCodeCtx::Update](#page-181-4). The function shall return:

• [kProcessingNotStarted](#page-299-7) error, if [ara::crypto::cryp::MessageAuthn-](#page-180-1)

• [kUsageViolation](#page-299-1) error, if [ara::crypto::cryp::MessageAuthn-](#page-181-3)[CodeCtx::Update](#page-181-3), [ara::crypto::cryp::MessageAuthnCodeCtx::](#page-181-4) [Update](#page-181-4), [ara::crypto::cryp::MessageAuthnCodeCtx::Update](#page-181-5) has not been called successfully after the last call to [ara::crypto::cryp::](#page-180-1)

<span id="page-55-3"></span>**[SWS\_CRYPT\_40986]**{DRAFT} dThe function [ara::crypto::cryp::MessageAu](#page-177-3)[thnCodeCtx::MakeSignature](#page-177-3) shall create a Signature object that includes the computed message authentication code (MAC), the AlgId configured for this MessageAuthnCodeCtx and all information required by the CryptoObject interface. The function shall return [kProcessingNotFinished](#page-299-6), if a MAC is not yet available.c*[\(RS\\_-](#page-23-1)*

<span id="page-55-0"></span>**[SWS\_CRYPT\_01208]**{DRAFT} dIf the signature object is produced by a plain hashfunction then the dependence [COUID](#page-6-4) of the "signature" should be set to [COUID](#page-6-4) of the used context. But the hash algorithm ID field of the signature should be set according

<span id="page-55-1"></span>**[SWS\_CRYPT\_01209]**{DRAFT} dIf the signature object is produced by a keyed [MAC](#page-7-6)[/](#page-7-7) [HMAC](#page-7-7)/[AE](#page-6-5)/[AEAD](#page-6-6) algorithm, then the dependent [COUID](#page-6-4) of the signature should be set to [COUID](#page-6-4) of the used [Symmetric Key](#page-9-7). However, the hash algorithm ID field of the

<span id="page-55-2"></span>**[SWS\_CRYPT\_01210]**{DRAFT} **GetDigest** dThe functions [ara::crypto::cryp::](#page-178-2) [MessageAuthnCodeCtx::GetDigest](#page-178-2), ara::crypto::cryp::MessageAuthn-CodeCtx::GetDigest shall provide the hashed output. The [CryptoAPI](#page-8-1) allows also to specific an offset. This offset informs the Crypto Provider where the position of first byte of digest is that should be placed to the output buffer. The functions shall

• [kProcessingNotFinished](#page-299-6) error, if the digest calculation was not finished by

• [kUsageViolation](#page-299-1) error, if the buffered digest belongs to a MAC/H-MAC/AE/AEAD context initialized by a key without [kAllowSignature](#page-331-3) permis-

The key can either be generated or configured in the context of the application or [Functional Cluster](#page-8-0). When the [FC Crypto](#page-7-0) provides the context no key is given. The application or [Functional Cluster](#page-8-0) will provide the key. The key itself contains also the encoding as an attribute and will not provided by the application or [Func-](#page-8-0)

56 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[CodeCtx::Start](#page-180-1) has not been successfully called before.

[MessageAuthnCodeCtx::Start](#page-180-1).

to the used algorithm ID.c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

a call of the Finish() method.

signature should be set to unknown.c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

[tional Cluster](#page-8-0) in the call of the [CryptoAPI](#page-8-1) method.

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

*[CRYPTO\\_02203\)](#page-23-1)*

return:

sion.

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

<span id="page-56-2"></span>**[SWS\_CRYPT\_01211]**{DRAFT} **SetKey** dThe function [ara::crypto::cryp::Mes](#page-179-4)[sageAuthnCodeCtx::SetKey](#page-179-4) shall set (deploy) a key to [ara::crypto::cryp::](#page-107-3)

• [kIncompatibleObject](#page-299-3) error, if the provided key object is incompatible with

• [kUsageViolation](#page-299-1) error, if the transformation type associated with this context (taking into account the direction specified by transform) is prohibited by the "al-

• [kInvalidArgument](#page-298-4) error, if the provided transformation direction is not allowed

<span id="page-56-3"></span>**[SWS\_CRYPT\_01213]**{DRAFT} **Verify** dThe [CryptoAPI](#page-8-1) shall [ara::crypto::](#page-177-4) [cryp::MessageAuthnCodeCtx::Check](#page-177-4) if previous calculated and internally stored [MAC](#page-7-6) is valid to an expected "signature" object. Validation is successful, if value and meta-information of the provided "signature" object is identical to calculated digest and

Symmetric encryption uses a shared secret (e.g., share key) to encrypt and / or decrypt an information. Without knowing the key, the information cannot be understood by

1. [Block Cipher](#page-8-11): Data with a fixed length is transformed (en/decrypted). The system can only process complete blocks of data held in its internal memory.

2. [Stream Cipher](#page-9-6): Information is encrypted as it streams instead of being re-

The encryption method, [Block Cipher](#page-8-11), applies an algorithm with a [Symmetric Key](#page-9-7) to encrypt an input data. [Block Ciphers](#page-8-11) are commonly used to protect data at rest,

<span id="page-56-1"></span>**[SWS\_CRYPT\_01502]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-208-2)[ricBlockCipherCtx::SetKey](#page-208-2) shall configure this context for encryption or decryption according to the provided [ara::crypto::CryptoTransform](#page-300-3) and ensure that the provided [ara::crypto::cryp::SymmetricKey](#page-111-5) is used for the following en/de-

57 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

anyone. Symmetric cryptography can be categorized by two algorithm classes:

[MessageAuthnCodeCtx](#page-107-3). The function shall return:

lowed usage"restrictions of provided key object.

current configuration of the context.c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

in Message Authn Code algorithm context

this [Symmetric Key](#page-9-7) context.

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

<span id="page-56-0"></span>**7.4.1.5 Symmetric encryption**

tained in the system's memory.

<span id="page-56-4"></span>**7.4.1.5.1 Block cipher**

such as on file systems.

cryption.

• SetKey shall return a [kIncompatibleObject](#page-299-3) error, if the provided [Symmet](#page-9-7)[ric Key](#page-9-7) belongs to a different ara::crypto::cryp::CryptoProvider in-

• SetKey shall return a [kUsageViolation](#page-299-1) error, if the provided transformation direction (CryptoTransform::kEncrypt or CryptoTransform::kDecrypt) does not match the ara::crypto::AllowedUsageFlags (kAllow-DataEncryption or kAllowDataDecryption, respectively) of the provided

• SetKey shall return a [kInvalidArgument](#page-298-4) error, if the provided transformation

<span id="page-57-0"></span>**[SWS\_CRYPT\_01501]**{DRAFT} dOnly the key and transformation direction specified by the last valid call of [ara::crypto::cryp::SymmetricBlockCipherCtx::](#page-208-2) [SetKey](#page-208-2) shall be used for the subsequent encryption or decryption operation.c*[\(RS\\_-](#page-21-1)*

<span id="page-57-2"></span>**[SWS\_CRYPT\_01508]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-206-3)[ricBlockCipherCtx::GetTransformation](#page-206-3) shall return the [ara::crypto::](#page-300-3) [CryptoTransform](#page-300-3) that was provided in the last valid call to [ara::crypto::cryp::](#page-208-2)

• GetTransformation shall return a CryptoErrorDomain::kUninitializedContext error, if [ara::crypto::cryp::SymmetricBlockCi-](#page-208-2)

<span id="page-57-1"></span>**[SWS\_CRYPT\_01506]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-206-4)[ricBlockCipherCtx::GetCryptoService](#page-206-4) shall return a unique pointer to the [ara::crypto::cryp::CryptoService](#page-104-4) associated with this context.c*[\(RS\\_-](#page-21-1)*

<span id="page-57-3"></span>**[SWS\_CRYPT\_01503]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-206-5)[ricBlockCipherCtx::ProcessBlock](#page-206-5) shall apply the configured transformation (encryption or decryption) to the provided [ara::crypto::ReadOnlyMemRe](#page-297-3)[gion](#page-297-3) and return the result. Note: [ara::crypto::cryp::SymmetricBlockCi](#page-206-5)[pherCtx::ProcessBlock](#page-206-5) shall not apply padding, but instead the size of the input buffer must be equal to the block-size. [ara::crypto::cryp::SymmetricBlock-](#page-206-5)

• [kUninitializedContext](#page-299-2) error, if [ara::crypto::cryp::Symmet-](#page-208-2)

• [kInvalidInputSize](#page-298-5) error, if the boolean parameter suppressPadding was set to TRUE or the context was created without specifying a padding scheme, and

58 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

direction is not allowed in Symmetric BlockCipher algorithm context.

stance.

[Symmetric Key](#page-9-7).

*[CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02201\)](#page-22-0)*

[SymmetricBlockCipherCtx::SetKey](#page-208-2).

[pherCtx::SetKey](#page-208-2) was never called.

c*[\(RS\\_CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02201\)](#page-22-0)*

*[CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02201\)](#page-22-0)*

[CipherCtx::ProcessBlock](#page-206-5) shall return:

[ricBlockCipherCtx::SetKey](#page-208-2) was never called.

the provided input buffer is less than the block-size.

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

• [kInvalidInputSize](#page-298-5) error, if the size of the provided input buffer is greater than

• [kInvalidInputSize](#page-298-5) error, if [kDecrypt](#page-300-4) is configured and the size of the pro-

<span id="page-58-1"></span>**[SWS\_CRYPT\_01504]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-207-2)[ricBlockCipherCtx::ProcessBlocks](#page-207-2) shall apply the configured transformation (encryption or decryption) to the provided [ara::crypto::ReadOnlyMemRegion](#page-297-3) and return the result. Note: ProcessBlocks shall not apply padding, but instead

• ProcessBlock shall return a CryptoErrorDomain::kUninitialized-Context error, if [ara::crypto::cryp::SymmetricBlockCipherCtx::](#page-208-2)

• ProcessBlock shall return a CryptoErrorDomain::kInvalidInputSize

A [Stream Cipher](#page-9-6) is used for [Symmetric Key](#page-9-7) cryptography, or when the same key is used to encrypt and decrypt data. [Stream Ciphers](#page-9-6) encrypt pseudo-random sequences with bits of plain-text in order to generate cipher-text, usually with XOR. [Stream Ciphers](#page-9-6) are good for fast implementations with low resource consumption. These two features help the defender implement resistance strategies in devices that may not have the resources for a [Block Cipher](#page-8-11) implementation. [Stream Ciphers](#page-9-6) can be broadly classified into those that work better in hardware and those that work better in software. [Stream Ciphers](#page-9-6) are commonly used to protect data in motion,

<span id="page-58-0"></span>**[SWS\_CRYPT\_01651]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-200-2)[pherCtx::GetBlockService](#page-200-2) shall return a unique pointer to the [ara::crypto::](#page-102-7) [cryp::BlockService](#page-102-7) associated with this context.c*[\(RS\\_CRYPTO\\_02107,](#page-21-1) [RS\\_-](#page-22-0)*

<span id="page-58-2"></span>**[SWS\_CRYPT\_01658]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-198-2)[pherCtx::CountBytesInCache](#page-198-2) shall return the number of input data bytes cur-

Note, that the above requirement applies only to block-wise modes when the user supplied input data that is not a multiple of the block-size. In this case the last data chunk, which cannot be processed because it is less than the block-size, must be cached until the next data processing call adds sufficient data to complete the block-

59 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

error, if the size of the input buffer is not a multiple of the block-size.

vided input buffer is not equal to the block-size.

the size of the input buffer must be a multiple of the block-size.

the block-size.

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

**7.4.1.5.2 Stream Cipher**

*[CRYPTO\\_02201\)](#page-22-0)*

size (and continue processing).

[SetKey](#page-208-2) was never called.

such as encrypting data on the network.

rently held in the context cache.c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

<span id="page-59-1"></span>**[SWS\_CRYPT\_01659]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-204-2)[pherCtx::SetKey](#page-204-2) shall configure this context for encryption or decryption according to the provided [ara::crypto::CryptoTransform](#page-300-3) and ensure that the provided [ara::crypto::cryp::SymmetricKey](#page-111-5) is used for the following en/decryption.

• SetKey shall return a [kIncompatibleObject](#page-299-3) error, if the provided [Symmet](#page-9-7)[ric Key](#page-9-7) belongs to a different ara::crypto::cryp::CryptoProvider in-

• SetKey shall return a [kUsageViolation](#page-299-1) error, if the provided transformation direction (CryptoTransform::kEncrypt or CryptoTransform::kDecrypt) does not match the ara::crypto::AllowedUsageFlags (kAllow-DataEncryption or kAllowDataDecryption) of the provided [Symmetric](#page-9-7)

• SetKey shall return a [kInvalidArgument](#page-298-4) error, if the provided transformation

<span id="page-59-2"></span>**[SWS\_CRYPT\_01660]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-201-3)[pherCtx::GetTransformation](#page-201-3) shall return the [ara::crypto::CryptoTrans](#page-300-3)[form](#page-300-3) that was provided in the last valid call to [ara::crypto::cryp::StreamCi-](#page-204-2)

• GetTransformation shall return a CryptoErrorDomain::kUninitializedContext error, if [ara::crypto::cryp::StreamCipherCtx::SetKey](#page-204-2)

<span id="page-59-3"></span>**[SWS\_CRYPT\_01661]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-200-3)[pherCtx::IsBytewiseMode](#page-200-3) shall return TRUE, if the algorithm specified during context creation supports updating data byte-wise. It shall return FALSE, if the algorithm can process only data in multiples of the block-size.c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

Some operation modes of specific [Stream Ciphers](#page-9-6) are seekable, e.g., [\[17,](#page-11-3) CTR], [\[18,](#page-11-4) Salsa20], or [\[19,](#page-11-5) Trivium], and others are not. Seekable means that the user can efficiently seek to any position in the data stream in constant time. If the user needs such functionality and it is unclear if the chosen algorithm provides this kind of

<span id="page-59-4"></span>**[SWS\_CRYPT\_01662]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-201-4)[pherCtx::IsSeekableMode](#page-201-4) shall return TRUE, if the algorithm specified during

<span id="page-59-0"></span>**[SWS\_CRYPT\_01653]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-203-2)[pherCtx::Seek](#page-203-2) shall increment/decrement the position of the next byte to process according to the provided offset. If the second and optional boolean parameter

60 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

functionality, the support of such a mode can be queried.

context creation supports seek operations.c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

equals TRUE, offset shall be counted from the start of the stream.

direction is not allowed in StreamCipher algorithm context.

stance.

[Key](#page-9-7).

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

[pherCtx::SetKey](#page-204-2).

was never called.

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

• Seek shall return a CryptoErrorDomain::kUnsupported error, if this con-

• Seek shall return a CryptoErrorDomain::kProcessingNotStarted error, if processing was not started by successfully calling Start or has already been

• Seek shall return a CryptoErrorDomain::kBelowBoundary error, if the ab-

• Seek shall return a CryptoErrorDomain::kInvalidArgument error, if the interface [ara::crypto::cryp::StreamCipherCtx::IsBytewiseMode](#page-200-3) re-

<span id="page-60-0"></span>**[SWS\_CRYPT\_01654]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-205-1)[pherCtx::Start](#page-205-1) shall initialize the context either with an optional [ara::crypto::](#page-297-3) [ReadOnlyMemRegion](#page-297-3) or a mandatory [ara::crypto::cryp::SecretSeed](#page-108-5). If the size of initialization data is larger than required by the context, only the leading bytes

• Start shall return a CryptoErrorDomain::kUninitializedContext er-

• Start shall return a CryptoErrorDomain::kInvalidInputSize error, if

• Start shall return a CryptoErrorDomain::kUnsupported error, if the algorithm selected during context creation does not support initialization but initializa-

• Start shall return a CryptoErrorDomain::kUsageViolation error, if the transformation direction provided by a call to [ara::crypto::cryp::Stream-](#page-204-2)[CipherCtx::SetKey](#page-204-2) (CryptoTransform::kEncrypt or CryptoTransform::kDecrypt) does not match the ara::crypto::AllowedUsageFlags (kAllowDataEncryption or kAllowDataDecryption) of the provided

Start can be called even if processing has already been started by calling for example ProcessBlocks. In this case Start will cancel the previous transformation and discard the intermediate result, and re-initialize the context for the new transformation.

Note: [ara::crypto::cryp::StreamCipherCtx::Start](#page-205-1) must be called even if the selected algorithm does not support initialization. In this case an empty [ara::](#page-297-3)

<span id="page-60-1"></span>**[SWS\_CRYPT\_01655]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-201-5)[pherCtx::ProcessBlocks](#page-201-5) shall apply the configured transformation (encryption or [d](#page-297-3)ecryption) to the provided data. If the data has been provided as a [ara::crypto::](#page-297-3)

61 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

turns FALSE and the offset is not aligned on the block boundary.

text does not support seeking.

solute seek position is negative.

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

shall be used.

terminated by successfully calling FinishBytes.

ror, if SetKey was never called on this context.

not enough initialization data has been provided.

tion data has been provided nonetheless.

[ara::crypto::cryp::SecretSeed](#page-108-5).

[crypto::ReadOnlyMemRegion](#page-297-3) must be provided.

[ReadOnlyMemRegion](#page-297-3), ProcessBlock shall return the processed data. If the data was provided as a [ara::crypto::ReadWriteMemRegion](#page-298-8), the input data shall be overwritten with the processed data. Note: the size of the input or input and output

• ProcessBlock shall return a CryptoErrorDomain::kInvalidUsageOrder error, if this interface is called after [ara::crypto::](#page-202-2)

• ProcessBlock shall return a CryptoErrorDomain::kInvalidInputSize

• ProcessBlock shall return a CryptoErrorDomain::kProcessingNot-Started error, if processing was not started by successfully calling Start or

<span id="page-61-0"></span>**[SWS\_CRYPT\_01656]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-202-2)[pherCtx::ProcessBytes](#page-202-2) shall apply the configured transformation (encryption or decryption) to the provided data and return the result. Note: the size of the input buffer does not need to be a multiple of the block-size. Therefore, if IsBytewiseMode equals FALSE, ProcessBytes shall keep an internal buffer equal in size to the blocksize and only process full blocks of data. If a call to this interface left unprocessed data in the buffer, the subsequent call's input data shall continue filling the buffer until it can

• ProcessBlock shall return a CryptoErrorDomain::kProcessingNot-Started error, if processing was not started by successfully calling Start or

<span id="page-61-1"></span>**[SWS\_CRYPT\_01657]**{DRAFT} dThe interface [ara::crypto::cryp::StreamCi](#page-199-3)[pherCtx::FinishBytes](#page-199-3) shall apply the configured transformation (encryption or decryption) to the provided data for the last and final time, and return the result. If IsBytewiseMode equals FALSE and the provided data is insufficient to end processing with a completely filled internal block-size buffer (cache), then padding shall be applied according to the algorithm selected when creating this context. For decryption

• FinishBytes shall return a CryptoErrorDomain::kProcessingNot-Started error, if processing was not started by successfully calling Start or

Some [Stream Cipher](#page-9-6) need an exact multiple of the block length in byte. If the length of the data to be encrypted is not an exact multiple, it must be padded to make it so.

62 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

has already been terminated by successfully calling FinishBytes.

has already been terminated by successfully calling FinishBytes.

the padding shall be removed before returning the processed data.

[cryp::StreamCipherCtx::ProcessBytes](#page-202-2) has been called.

error, if the size of the input buffer is not a multiple of the block-size.

has already been terminated by successfully calling FinishBytes.

buffer must be a multiple of the block-size.

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

be processed.

Available padding schemes are for example, [\[20,](#page-11-6) PKCS5], [\[21,](#page-11-7) PKCS5], [\[22,](#page-11-8) PKCS7],

Authenticated Encryption ([AE](#page-6-5)) or Authenticated Encryption with Associated Data [\(](#page-6-6) [AEAD](#page-6-6)) provide confidentiality and data authenticity simultaneously. [AEAD](#page-6-6) adds the ability to check the integrity and authenticity of some Associated Data (AD), also called "additional authenticated data". Additionally, this mechanism adds an [Message Authen](#page-9-5)[tication Code](#page-9-5) ([MAC](#page-7-6)), as described in chapter [7.4.1.4,](#page-52-1) to conform that encrypted

Note: the class ara::crypto::cryp::AuthCipherCtx provides authenticity and confidentiality only for well known algorithm-protocols that derive both their properties from a single [Symmetric Key](#page-9-7) (e.g. ChaCha20-Poly1305, aead/gimli24v1 or AES-GCM). To implement a custom authenticated-encryption protocol (following a pattern of Encrypt-then-Mac, Mac-then-encrypt or Encrypt-and-Mac) the classes ara::crypto::cryp::StreamCipherCtx and ara::crypto::cryp::

<span id="page-62-1"></span>**[SWS\_CRYPT\_01800]**{DRAFT} dThe functions [ara::crypto::cryp::Au](#page-117-3)[thCipherCtx::UpdateAssociatedData](#page-117-3), [ara::crypto::cryp::Auth-](#page-117-4)[CipherCtx::UpdateAssociatedData](#page-117-4), [ara::crypto::cryp::AuthCi](#page-117-5)[pherCtx::UpdateAssociatedData](#page-117-5) shall return a CryptoErrorDomain:: kInvalidUsageOrder error, if ProcessConfidentialData has already been

<span id="page-62-2"></span>**[SWS\_CRYPT\_01801]**{DRAFT} dIf associated data is provided by calling [ara::](#page-117-3) [crypto::cryp::AuthCipherCtx::UpdateAssociatedData](#page-117-3), [ara::crypto::](#page-117-4) [cryp::AuthCipherCtx::UpdateAssociatedData](#page-117-4), [ara::crypto::cryp::](#page-117-5) [AuthCipherCtx::UpdateAssociatedData](#page-117-5), the [MAC](#page-7-6) calculation must be updated

<span id="page-62-3"></span>**[SWS\_CRYPT\_01802]**{DRAFT} dCalling UpdateAssociatedData is optional for the user. In this case the [MAC](#page-7-6) shall be calculated over the confidential data only.c*[\(RS\\_-](#page-24-1)*

<span id="page-62-4"></span>**[SWS\_CRYPT\_01803]**{DRAFT} dThe function [ara::crypto::cryp::AuthCi](#page-114-2)[pherCtx::ProcessConfidentialData](#page-114-2) shall update the calculation of the [MAC](#page-7-6) with

<span id="page-62-5"></span>**[SWS\_CRYPT\_01804]**{DRAFT} dIf the transformation direction ([ara::crypto::](#page-113-2) [cryp::AuthCipherCtx::GetTransformation](#page-113-2))is [kEncrypt](#page-300-5), [ara::crypto::](#page-114-2) [cryp::AuthCipherCtx::ProcessConfidentialData](#page-114-2) shall also encrypt the pro-

63 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

or [\[23,](#page-11-9) ANSI X9.23].

data is authentic.

<span id="page-62-0"></span>**7.4.1.6 Authenticated Encryption**

MessageAuthnCodeCtx can be used.

with the associated data.c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

vided [Plaintext](#page-9-1) data and return the [Ciphertext](#page-8-12).

called.c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

*[CRYPTO\\_02207\)](#page-24-1)*

the confidential data.

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

<span id="page-63-1"></span>**[SWS\_CRYPT\_01805]**{DRAFT} dIf the transformation direction is [kDecrypt](#page-300-4), [ara::](#page-114-3) [crypto::cryp::AuthCipherCtx::ProcessConfidentialData](#page-114-3) shall also decrypt the provided [Plaintext](#page-9-1) data and return the [Plaintext](#page-9-1), only if the calculated [MAC](#page-7-6) matches the provided expectedTag. If the calculated [MAC](#page-7-6) does not match the provided expectedTag, CryptoErrorDomain::kAuthTagNotValid error shall

<span id="page-63-2"></span>**[SWS\_CRYPT\_01807]**{DRAFT} dThe [ara::crypto::cryp::AuthCipherCtx::](#page-115-2) [SetKey](#page-115-2) interface of the AuthCipherCtx shall check the allowed-usage flags of the

• a [kUsageViolation](#page-299-1) error, if [kAllowDataEncryption](#page-325-4) is not set and the

• a [kUsageViolation](#page-299-1) error, if [kAllowDataEncryption](#page-325-4) is not set and the

• a [kInvalidArgument](#page-298-4) error, if the provided transformation direction is not al-

<span id="page-63-3"></span>**[SWS\_CRYPT\_01808]**{DRAFT} dThe function [ara::crypto::cryp::AuthCi](#page-116-2)[pherCtx::Start](#page-116-2) shall initialize the transformation using the provided [IV](#page-7-12) or [Nonce](#page-9-9).

• a [kUninitializedContext](#page-299-2) error, if [ara::crypto::cryp::AuthCi-](#page-115-2)

• a [kUnsupported](#page-298-7) error, if the [ara::crypto::CryptoAlgId](#page-296-4) specified does

• a [kUsageViolation](#page-299-1) error, if a [ara::crypto::cryp::SecretSeed](#page-108-5) instance has been provided as the [IV](#page-7-12) or [Nonce](#page-9-9) and its allowed usage flags ([kAllow-](#page-325-4)[DataEncryption](#page-325-4) or [kAllowDataDecryption](#page-324-5)) do not match the transformation direction set by the [ara::crypto::cryp::AuthCipherCtx::SetKey](#page-115-2)

<span id="page-63-4"></span>**[SWS\_CRYPT\_01811]**{DRAFT} dThe [ara::crypto::cryp::AuthCipherCtx::](#page-112-3) [GetDigest](#page-112-3) function shall return the calculated [MAC](#page-7-6) as raw data only after the ProcessConfidentialData has been successfully executed.c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

Key Wrapping (as defined in [\[24\]](#page-11-10) and [\[25\]](#page-11-11)) encapsulates [Key Material](#page-8-3), which is used for example to store a key in an unsecure environment or transport a key by an

64 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

transformation direction is CryptoTransform::kEncrypt.

transformation direction is CryptoTransform::kDecrypt.

lowed in authenticated cipher symmetric algorithm context.

• a [kInvalidInputSize](#page-298-5) error, if the provided data is insufficient.

[pherCtx::SetKey](#page-115-2) has not been called before.

not support an [IV](#page-7-12) or a [Nonce](#page-9-9).

function [kEncrypt](#page-300-5) or [kDecrypt](#page-300-4).

be returned instead.c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

The function shall return:

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

<span id="page-63-0"></span>**7.4.1.7 Key Wrapping**

key parameter provided.The function shall return

unsecure channel. Wrapping a key is a kind of encryption of the key and contributes to

Wrapping a key requires a [KEK](#page-7-15). With the call of the [CryptoAPI](#page-8-1) interface the [KEK](#page-7-15) is set (deployed) to the key wrapper algorithm context. Additionally, a "direction" indicator is used to define the transformation direction, such as wrapping, unwrapping, signature

<span id="page-64-3"></span>**[SWS\_CRYPT\_02121]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-208-3)[ricKeyWrapperCtx::CalculateWrappedKeySize](#page-208-3) shall calculate the size of the wrapped key based on the provided keyLength of the key to wrap and return the

<span id="page-64-4"></span>**[SWS\_CRYPT\_02122]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-210-3)[ricKeyWrapperCtx::SetKey](#page-210-3) shall configure this context for encryption or decryption according to the provided [ara::crypto::CryptoTransform](#page-300-3) and ensure the provided [ara::crypto::cryp::SymmetricKey](#page-111-5) is used as the key-encryption-key

• SetKey shall return a [kIncompatibleObject](#page-299-3) error, if the provided [Symmet](#page-9-7)[ric Key](#page-9-7) belongs to a different ara::crypto::cryp::CryptoProvider in-

• SetKey shall return a [kUsageViolation](#page-299-1) error, if the provided transformation direction (CryptoTransform::kWrap or CryptoTransform::kUnwrap) does not match the ara::crypto::AllowedUsageFlags (kAllowKeyEx-

• SetKey shall return a [kInvalidArgument](#page-298-4) error, if the provided transformation

<span id="page-64-0"></span>**[SWS\_CRYPT\_02123]**{DRAFT} dOnly the key and transformation direction specified by the last valid call of [ara::crypto::cryp::SymmetricKeyWrapperCtx::](#page-210-3) [SetKey](#page-210-3) shall be used for the subsequent encryption or decryption operation.c*[\(RS\\_-](#page-21-1)*

<span id="page-64-1"></span>**[SWS\_CRYPT\_02104]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-209-3)[ricKeyWrapperCtx::GetMaxTargetKeyLength](#page-209-3) shall return the maximum bitlength of the payload (key-material) that can be protected by the algorithm specified

<span id="page-64-2"></span>**[SWS\_CRYPT\_02106]**{DRAFT} dThe interface [ara::crypto::cryp::Symmet](#page-209-4)[ricKeyWrapperCtx::GetTargetKeyGranularity](#page-209-4) shall return the granularity in Bytes of the payload (key-material) that can be protected by the algorithm specified

The granularity of key-material refers to the minimum key-size that can be protected

65 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

and implies that the actual key-size has to be a multiple of this value.

porting or kAllowKeyImporting) of the provided SymmetricKey.

direction is not allowed in Symmetric Key wrapper algorithm context.

confidentiality.

calculation, or signature verification.

(KEK) for subsequent processing in this context.

result.c*[\(RS\\_CRYPTO\\_02208\)](#page-24-2)*

stance.

c*[\(RS\\_CRYPTO\\_02208\)](#page-24-2)*

*[CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02201\)](#page-22-0)*

during context creation.c*[\(RS\\_CRYPTO\\_02208\)](#page-24-2)*

during context creation.c*[\(RS\\_CRYPTO\\_02208\)](#page-24-2)*

<span id="page-65-0"></span>**[SWS\_CRYPT\_02105]**{DRAFT} **wrap** dThe interface [ara::crypto::cryp::Sym](#page-212-2)[metricKeyWrapperCtx::WrapKeyMaterial](#page-212-2) shall execute the key-wrap operation on the key-material of the provided ara::crypto::RestrictedUseObject and re-

• WrapKeyMaterial shall return a CryptoErrorDomain::kInvalidInput-Size error, if the length of the provided ara::crypto::RestrictedUseOb-

• WrapKeyMaterial shall return a CryptoErrorDomain::kUninitializedContext error, if [ara::crypto::cryp::SymmetricKeyWrap-](#page-210-3)

• WrapKeyMaterial shall return a CryptoErrorDomain::kUsageViolation error, if the kAllowExport flag is not set in the ara::crypto::AllowedUsageFlags of the provided ara::crypto::RestrictedUseObject, or if the kAllowKeyExporting flag of the ara::crypto::AllowedUsageFlags

The flags ara::crypto::AllowedUsageFlags (kAllowKeyExporting or kAl-

<span id="page-65-1"></span>**[SWS\_CRYPT\_02107]**{DRAFT} **unwrap** dThe interface [ara::crypto::cryp::](#page-210-4) [SymmetricKeyWrapperCtx::UnwrapKey](#page-210-4) shall execute the key-unwrap operation on the provided [ara::crypto::ReadOnlyMemRegion](#page-297-3) and return a unique smart pointer to the instantiated ara::crypto::RestrictedUseObject. UnwrapKey shall also apply the provided ara::crypto::AllowedUsageFlags and ara:: crypto::CryptoAlgId to the created RestrictedUseObject.c*[\(RS\\_CRYPTO\\_-](#page-24-2)*

<span id="page-65-2"></span>**[SWS\_CRYPT\_02108]**{DRAFT} **unwrap** dThe interface [ara::crypto::cryp::](#page-211-1) [SymmetricKeyWrapperCtx::UnwrapSeed](#page-211-1) shall execute the key-unwrap operation on the provided [ara::crypto::ReadOnlyMemRegion](#page-297-3) and return a unique smart pointer to the instantiated ara::crypto::SecretSeed. UnwrapSeed shall also apply the provided ara::crypto::AllowedUsageFlags and ara:: crypto::CryptoAlgId to the created [ara::crypto::cryp::SecretSeed](#page-108-5).c

<span id="page-65-3"></span>**[SWS\_CRYPT\_02109]**{DRAFT} **error handling during unwrap** dThe interfaces [ara::crypto::cryp::SymmetricKeyWrapperCtx::UnwrapSeed](#page-211-1) and [ara::](#page-210-4)

• return a CryptoErrorDomain::kInvalidInputSize error, if the length of the provided ara::crypto::ReadOnlyMemRegion is unsupported by the al-

66 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[crypto::cryp::SymmetricKeyWrapperCtx::UnwrapKey](#page-210-4) shall

gorithm specified during context creation.

Note: this interface was designed to support for example RFC3394 or RFC5649.

ject is unsupported by the algorithm specified during context creation.

is not set for the SymmetricKey specified in the SetKey call.

lowKeyImporting) are set for the provided [Symmetric Key](#page-9-7).

[perCtx::SetKey](#page-210-3) was never called.

turn the result.

c*[\(RS\\_CRYPTO\\_02208\)](#page-24-2)*

*[\(RS\\_CRYPTO\\_02208\)](#page-24-2)*

*[02208\)](#page-24-2)*

• return a CryptoErrorDomain::kUninitializedContext error, if [ara::](#page-210-3) [crypto::cryp::SymmetricKeyWrapperCtx::SetKey](#page-210-3) was never called.

• return a CryptoErrorDomain::kUsageViolation error, if the kAllowKey-Importing flag of the ara::crypto::AllowedUsageFlags is not set for the

Digital signature contributes to goal authenticity when information is transferred. Guaranteeing the authenticity of the information asymmetric cryptography is used, where the information is signed by a private key and verified later by using the matching public key. When the verification is successful, the receiver of the information can be sure

<span id="page-66-2"></span>**[SWS\_CRYPT\_02411]**{DRAFT} dThe [ara::crypto::cryp::MsgRecoveryPub](#page-107-4)[licCtx](#page-107-4) shall implement digital signature verification with message recovery according

<span id="page-66-3"></span>**[SWS\_CRYPT\_02412]**{DRAFT} dThe [ara::crypto::cryp::SigEncodePriva](#page-109-4)[teCtx](#page-109-4) shall implement digital signature generation with message encoding according

<span id="page-66-4"></span>**[SWS\_CRYPT\_02413]**{DRAFT} dThe [ara::crypto::cryp::SignerPrivateCtx](#page-110-5)

<span id="page-66-5"></span>**[SWS\_CRYPT\_02414]**{DRAFT} dThe [ara::crypto::cryp::VerifierPublic-](#page-111-4)

<span id="page-66-0"></span>**[SWS\_CRYPT\_01820]**{DRAFT} dThe interface ara::crypto::cryp::Signer-PrivateCtx::SetKey shall ensure the provided [ara::crypto::cryp::Pri-](#page-107-5)

• [kUsageViolation](#page-299-1) error, if the allowed usage flag [kAllowSignature](#page-331-3) of the

• [kIncompatibleObject](#page-299-3) error, if the provided [ara::crypto::cryp::Pri](#page-107-5)[vateKey](#page-107-5) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3) in-

• [kIncompatibleObject](#page-299-3) error, if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PrivateKey](#page-107-5) is not compatible with the

67 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[vateKey](#page-107-5) is used in the following signature generation. The interface shall return

[Symmetric Key](#page-9-7) specified in the SetKey call.

that the owner of the private key is the sender of the information.

shall implement digital signature generation.c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

[Ctx](#page-111-4) shall implement digital signature verification.c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

provided [ara::crypto::cryp::PrivateKey](#page-107-5) is not set.

[ara::crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

c*[\(RS\\_CRYPTO\\_02208\)](#page-24-2)*

<span id="page-66-1"></span>**7.4.1.8 Digital signatures**

to [\[26\]](#page-11-12).c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

to [\[26\]](#page-11-12).c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

stance.

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

<span id="page-67-0"></span>**[SWS\_CRYPT\_01821]**{DRAFT} dThe interface [ara::crypto::cryp::Verifier-](#page-213-3)[PublicCtx::SetKey](#page-213-3) shall ensure the provided [ara::crypto::cryp::Pub-](#page-107-6)

• [kUsageViolation](#page-299-1) error, if the allowed usage flag [kAllowVerification](#page-331-4) of

• [kIncompatibleObject](#page-299-3) error, if the provided [ara::crypto::cryp::Pub](#page-107-6)[licKey](#page-107-6) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3) in-

• [kIncompatibleObject](#page-299-3) error, if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PublicKey](#page-107-6) is not compatible with the [ara::](#page-296-4)

<span id="page-67-1"></span>**[SWS\_CRYPT\_01822]**{DRAFT} dThe interface [ara::crypto::cryp::SigEn](#page-193-2)[codePrivateCtx::SetKey](#page-193-2) shall ensure the provided [ara::crypto::cryp::](#page-107-5) [PrivateKey](#page-107-5) is used in the following signature generation with message encoding.

• [kUsageViolation](#page-299-1) error, if the allowed usage flag [kAllowSignature](#page-331-3) of the

• [kIncompatibleObject](#page-299-3) error, if the provided [ara::crypto::cryp::Pri](#page-107-5)[vateKey](#page-107-5) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3) in-

• [kIncompatibleObject](#page-299-3) error, if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PrivateKey](#page-107-5) is not compatible with the

<span id="page-67-2"></span>**[SWS\_CRYPT\_01823]**{DRAFT} dThe interface [ara::crypto::cryp::MsgRecov](#page-184-2)[eryPublicCtx::SetKey](#page-184-2) shall ensure the provided [ara::crypto::cryp::Pub](#page-107-6)[licKey](#page-107-6) is used in the following signature verification with message decoding. The

• [kUsageViolation](#page-299-1) error, if the allowed usage flag [kAllowVerification](#page-331-4) of

• [kIncompatibleObject](#page-299-3)error, if the provided [ara::crypto::cryp::Pub](#page-107-6)[licKey](#page-107-6) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3) in-

• [kIncompatibleObject](#page-299-3) error, if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PublicKey](#page-107-6) is not compatible with the [ara::](#page-296-4)

68 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[licKey](#page-107-6) is used in the following signature verification. The interface shall return

the provided [ara::crypto::cryp::PublicKey](#page-107-6) is not set.

[crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

provided [ara::crypto::cryp::PrivateKey](#page-107-5) is not set.

[ara::crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

the provided [ara::crypto::cryp::PublicKey](#page-107-6) is not set.

[crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

stance.

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

The interface shall return

stance.

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

interface shall return

stance.

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

<span id="page-68-0"></span>**[SWS\_CRYPT\_02415]**{DRAFT} **Pre-hashed signing** dThe interfaces [ara::](#page-196-3) [crypto::cryp::SignerPrivateCtx::SignPreHashed](#page-196-3) and [ara::crypto::](#page-198-3) [cryp::SignerPrivateCtx::SignPreHashed](#page-198-3) shall implement the signing algorithm configured for this context without hashing. Note: hashing has already been

• [kProcessingNotFinished](#page-299-6) , if a [ara::crypto::cryp::HashFunc](#page-105-3)[tionCtx](#page-105-3) has been supplied and the hash value computation has not been fin-

• [kUninitializedContext](#page-299-2) , if [ara::crypto::cryp::SignerPrivate-](#page-196-4)

• [kInvalidInputSize](#page-298-5) , if the supplied [ara::crypto::ReadOnlyMemRegion](#page-297-3) parameter, [hashValue](#page-213-4) or [context](#page-214-1) is incompatible with the configured signature

• [kInvalidArgument](#page-298-4) , if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::HashFunctionCtx](#page-105-3) or the directly provided [ara::](#page-296-4) [crypto::CryptoAlgId](#page-296-4) is incompatible with the configured signature algo-

<span id="page-68-1"></span>**[SWS\_CRYPT\_02416]**{DRAFT} **Signing** dThe interface [ara::crypto::cryp::](#page-197-1) [SignerPrivateCtx::Sign](#page-197-1) shall implement the signing algorithm configured for this

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::SignerPrivate-](#page-196-4)

• [kInvalidInputSize](#page-298-5), if a supplied [ara::crypto::ReadOnlyMemRegion](#page-297-3)

parameter's size is incompatible with the configured signature algorithm.

<span id="page-68-2"></span>**[SWS\_CRYPT\_02417]**{DRAFT} **Pre-hashed verification** dThe functions [ara::](#page-213-5) [crypto::cryp::VerifierPublicCtx::VerifyPrehashed](#page-213-5), [ara::crypto::](#page-215-2) [cryp::VerifierPublicCtx::VerifyPrehashed](#page-215-2) and [ara::crypto::cryp::](#page-215-3) [VerifierPublicCtx::VerifyPrehashed](#page-215-3) shall implement the verification algorithm configured for this context without hashing. Note: hashing has already been

• [kProcessingNotFinished](#page-299-6), if a [ara::crypto::cryp::HashFunc](#page-105-3)[tionCtx](#page-105-3) has been supplied and the hash value computation has not been

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::VerifierPublic-](#page-213-3)

69 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

applied by the user. Both interfaces shall return

[Ctx::SetKey](#page-196-4) was not called before.

[Ctx::SetKey](#page-196-4) was not called before.

applied by the user. All interfaces shall return

[Ctx::SetKey](#page-213-3) was not called before.

ished.

algorithm.

rithm.

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

finished.

context. The interface shall return

• [kInvalidInputSize](#page-298-5), if the supplied [ara::crypto::ReadOnlyMemRegion](#page-297-3) parameter [hashValue](#page-213-4) or [context](#page-214-1) or [signature](#page-213-6) is incompatible with the con-

• [kInvalidArgument](#page-298-4), if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::HashFunctionCtx](#page-105-3) or the directly provided [ara::](#page-296-4) [crypto::CryptoAlgId](#page-296-4) is incompatible with the configured signature algo-

• [kIncompatibleObject](#page-299-3), if the [ara::crypto::CryptoAlgId](#page-296-4) of this context does not match the [ara::crypto::CryptoAlgId](#page-296-4) of signature; or the required [ara::crypto::CryptoAlgId](#page-296-4) of the hash is not [kAlgIdDefault](#page-324-4) and the required hash [ara::crypto::CryptoAlgId](#page-296-4) of this context does not match

• [kIncompatibleArguments](#page-298-6), if the provided hash [ara::crypto::Cryp](#page-296-4)[toAlgId](#page-296-4) is not [kAlgIdDefault](#page-324-4) and the [ara::crypto::CryptoAlgId](#page-296-4) of the provided signature object does not match the provided hash [ara::](#page-296-4)

• [kBadObjectReference](#page-299-8), if the provided signature object does not reference the public key loaded to the context, i.e. if the COUID of the public key in the context

<span id="page-69-0"></span>**[SWS\_CRYPT\_02418]**{DRAFT} **Truncation of hash value** dThe functions [ara::crypto::cryp::VerifierPublicCtx::VerifyPrehashed](#page-213-5) and [ara::](#page-196-3) [crypto::cryp::SignerPrivateCtx::SignPreHashed](#page-196-3) shall truncate the provided hash value, if the bitlength of the provided hash value is larger than the bitlength used for signing/verification or if the configured algorithm [ara::crypto::Cryp](#page-296-4)[toAlgId](#page-296-4) used to instantiate this context) allows the use of a hash-value with the

<span id="page-69-1"></span>**[SWS\_CRYPT\_02419]**{DRAFT} **Signing** dThe interface [ara::crypto::cryp::](#page-214-2) [VerifierPublicCtx::Verify](#page-214-2) shall implement the verification algorithm configured

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::VerifierPublic-](#page-213-3)

• [kInvalidInputSize](#page-298-5), if a supplied [ara::crypto::ReadOnlyMemRegion](#page-297-3)

parameter's size is incompatible with the configured signature algorithm.

<span id="page-69-2"></span>**[SWS\_CRYPT\_02421]**{DRAFT} dThe interface [ara::crypto::cryp::MsgRecov](#page-183-3)[eryPublicCtx::DecodeAndVerify](#page-183-3) shall decode the message from the provided signature and return the message after successful verification according to the config-

70 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[hashAlgId](#page-213-7) or the hash [ara::crypto::CryptoAlgId](#page-296-4) of signature.

is not equal to the COUID referenced from the signature object.

provided bitlength and specifies a truncation.c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

ured context [ara::crypto::CryptoAlgId](#page-296-4).c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

figured signature algorithm.

[crypto::CryptoAlgId](#page-296-4).

for this context. The interface shall return

[Ctx::SetKey](#page-213-3) was not called before.

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

rithm.

Note: algorithms that compute a signature over a short message allow to embedd the message inside of the signature. Similarly, the reverse algorithms first decode the

<span id="page-70-2"></span>**[SWS\_CRYPT\_02420]**{DRAFT} dThe interface [ara::crypto::cryp::SigEn](#page-192-3)[codePrivateCtx::SignAndEncode](#page-192-3) shall sign the provided input buffer (message) and encode the message into the generated signature according to the algorithm configured for this context. The interface shall return this signature with encoded message

• [kInvalidInputSize](#page-298-5), if the provided message data is larger than allowed by

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::SigEncodePrivate-](#page-193-2)

<span id="page-70-0"></span>**[SWS\_CRYPT\_40984]**{DRAFT} dThe interface [ara::crypto::cryp::SigEn](#page-192-4)[codePrivateCtx::GetMaxInputSize](#page-192-4) shall return the maximum byte-length of the message that can be signed while also encoding it into the generated signature. If the provided parameter [suppressPadding](#page-192-5) equals TRUE, only the number of Bytes available for the message shall be returned. If [suppressPadding](#page-192-5) equals FALSE, the

<span id="page-70-3"></span>**[SWS\_CRYPT\_02422]**{DRAFT} dThe interface [ara::crypto::cryp::MsgRecov](#page-183-3)[eryPublicCtx::DecodeAndVerify](#page-183-3) shall decode the message from the provided signature and return the message only after successful verification according to the

• [kInvalidInputSize](#page-298-5), if the provided signature data is incomplete. Note: the configured context [ara::crypto::CryptoAlgId](#page-296-4) expects more data than pro-

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::MsgRecoveryPub-](#page-184-2)

returned number shall equal the supported block size.c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

• [kAuthTagNotValid](#page-298-9), if decoded message could not be verified.

The context is generated with an algorithm identifier as specified in chapter [7.5.](#page-99-0)

Asymmetric encryption, asymmetric cryptography, or public key cryptography is a system, which is based on a pair of keys, public key and private key. As the name suggest, a public key can be distributed public to everyone without losing secrecy. Instead, a private key must be kept secret. Compared to symmetric cryptography, every user, who

71 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

algorithm configured for this context. The interface shall return

[licCtx::SetKey](#page-184-2) has not been called before.

message and return it only after successful verification.

[Ctx::SetKey](#page-193-2) has not been called before.

the configured context [ara::crypto::CryptoAlgId](#page-296-4).

as a vector of bytes or

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

vided.

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

<span id="page-70-1"></span>**7.4.1.9 Asymmetric encryption**

possesses the public key, can encrypt information, but only the user with the private

<span id="page-71-0"></span>**[SWS\_CRYPT\_02700]**{DRAFT} **Separation of asymmetric transformation directions** dThe [ara::crypto::cryp::EncryptorPublicCtx](#page-105-4) shall implement the asymmetric encryption operation of a [Plaintext](#page-9-1) to a [Ciphertext](#page-8-12). The [ara::](#page-104-5) [crypto::cryp::DecryptorPrivateCtx](#page-104-5) shall implement the asymmetric decryption operation of a [Ciphertext](#page-8-12) to a [Plaintext](#page-9-1). It shall be possible to use both

The separation of the encryption and decryption context allows an application or [Func](#page-8-0)[tional Cluster](#page-8-0) to encrypt or decrypt independently based on their needs. When an application or [Functional Cluster](#page-8-0) need both, encryption and decryption, it has

<span id="page-71-1"></span>**[SWS\_CRYPT\_02701]**{DRAFT} **Creation of DecryptorPrivateCtx and Encryptor-PublicCtx** dThe interface [ara::crypto::cryp::CryptoProvider::CreateDe](#page-130-3)[cryptorPrivateCtx](#page-130-3) shall return an instance of [ara::crypto::cryp::Decryp](#page-104-5)[torPrivateCtx](#page-104-5) implementing the algorithm specified by the provided parameter

• [kUnknownIdentifier](#page-298-2), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is not

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::CryptoAlgId](#page-296-4) is sup-

The [ara::crypto::CryptoAlgId](#page-296-4) is the implementation specific identifier that represents the algorithm name, as described in chapter [7.5.](#page-99-0) With this identifier the context is setup matching the asymmetric algorithm. Here, the setup can influence the organization of the cryptographic material, the provided internal buffers for keys, input, or output data and the buffers length. Some asymmetric cryptographic algorithms need specific initialization parameters. All the specific needs of an asymmetric algorithm, the corresponding standards gives detailed insights how to setup internally the [Crypto](#page-8-4)

The key can either be generated or configured in the context of the application or [Functional Cluster](#page-8-0). When the [FC Crypto](#page-7-0) provides the context no key is given. The application or [Functional Cluster](#page-8-0) will provide the key. The key itself contains also the encoding as an attribute and will not provided by the application or [Func-](#page-8-0)

<span id="page-71-2"></span>**[SWS\_CRYPT\_02702]**{DRAFT} dThe [ara::crypto::cryp::EncryptorPublic-](#page-155-3)[Ctx::SetKey](#page-155-3) shall check the allowed-usage flags of the key parameter provided. If [kAllowDataEncryption](#page-325-4) is not set, a [kUsageViolation](#page-299-1) error shall be returned.

72 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

key can decrypt the information.

to setup both contexts.

supported.

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

contexts independently.c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

[ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

ported but does not refer assymetric decryption hashing.

[Provider](#page-8-4) and its supported [Cryptographic primitives](#page-8-10).

[tional Cluster](#page-8-0) in the call of the [CryptoAPI](#page-8-1) method.

<span id="page-72-1"></span>**[SWS\_CRYPT\_02703]**{DRAFT} dThe [ara::crypto::cryp::DecryptorPriva](#page-152-2)[teCtx::SetKey](#page-152-2) shall check the allowed-usage flags of the key parameter provided. If [kAllowDataDecryption](#page-324-5) is not set, a [kUsageViolation](#page-299-1) error shall be returned.c

<span id="page-72-2"></span>**[SWS\_CRYPT\_02704]**{DRAFT} **Encrypting** dThe interfaces ara::crypto:: cryp::EncryptorPublicCtx::ProcessBlock, [ara::crypto::cryp::En](#page-154-2)[cryptorPublicCtx::ProcessBlock](#page-154-2) shall execute the encryption operation using

<span id="page-72-3"></span>**[SWS\_CRYPT\_02705]**{DRAFT} **Decrypting** dThe interface ara::crypto::cryp:: DecryptorPrivateCtx::ProcessBlock, [ara::crypto::cryp::Decryptor-](#page-151-2)[PrivateCtx::ProcessBlock](#page-151-2) shall execute the decryption operation using the de-

<span id="page-72-4"></span>**[SWS\_CRYPT\_02706]**{DRAFT} dIf the parameter [suppressPadding](#page-154-3) is set to FALSE, the interface [ara::crypto::cryp::EncryptorPublicCtx::Process-](#page-154-2)[Block](#page-154-2) shall add padding as specified by the [ara::crypto::CryptoAlgId](#page-296-4). If the parameter [suppressPadding](#page-154-3) is set to TRUE, the interface [ara::crypto::](#page-154-2) [cryp::EncryptorPublicCtx::ProcessBlock](#page-154-2) shall not add any padding.c*[\(RS\\_-](#page-23-3)*

If a padding shall be applied or how the padding layout looks like, this is encoded in the

<span id="page-72-5"></span>**[SWS\_CRYPT\_02726]**{DRAFT} **Errors of ProcessBlock** dThe functions ara:: crypto::cryp::DecryptorPrivateCtx::ProcessBlock, [ara::crypto::](#page-151-2)

• [kUninitializedContext](#page-299-2) error, if [ara::crypto::cryp::EncryptorPub-](#page-155-3)

• [kInvalidInputSize](#page-298-5) error, if suppressPadding is set to TRUE and the user

Briefly, a key encapsulation mechanism ([KEM](#page-7-16)) works just like a public-key encryption scheme, except that the encryption algorithm takes no input other than another key. Therefore, the [KEM](#page-7-16) uses randomly generated [Key Material](#page-8-3), the key encryption key ([KEK](#page-7-15)), to encapsulate an input, in this situation a key. The input is encapsulated with an encryption with a target public key, as given in [\[27\]](#page-11-13), [\[28\]](#page-11-14), and [\[29\]](#page-12-0). The [KEK](#page-7-15) can be derived from the encapsulated [Key Material](#page-8-3) or from randomly generated data by

<span id="page-72-6"></span>**[SWS\_CRYPT\_03000]**{DRAFT} **Keying-Data** dThe interface [ara::crypto::](#page-175-2) [cryp::KeyEncapsulatorPublicCtx::AddKeyingData](#page-175-2) shall set the provided

73 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[cryp::DecryptorPrivateCtx::ProcessBlock](#page-151-2) shall return

[licCtx::SetKey](#page-155-3) was not called before.

<span id="page-72-0"></span>**7.4.1.10 Key Encapsulation Mechanism (KEM)**

*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*[CRYPTO\\_02202\)](#page-23-3)*

the deployed public key.c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

ployed public key.c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

common name, as described in chapter [7.5.](#page-99-0)

provided insufficient data.

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

application of a [KDF](#page-7-11).

[ara::crypto::cryp::RestrictedUseObject](#page-108-4) as payload to be encapsulated

• [kUsageViolation](#page-299-1), if the allowed usage flag kAllowExport of the provided

• [kIncompatibleObject](#page-299-3), if the provided [ara::crypto::cryp::Restrict](#page-108-4)[edUseObject](#page-108-4) belongs to a different [ara::crypto::cryp::Crypto-](#page-103-3)

• [kInvalidInputSize](#page-298-5), if the size of the provided [ara::crypto::cryp::Re](#page-108-4)[strictedUseObject](#page-108-4) is not supported by the configured [ara::crypto::](#page-296-4)

<span id="page-73-0"></span>**[SWS\_CRYPT\_03002]**{DRAFT} **Encapsulation** dThe interface [ara::crypto::](#page-175-3) [cryp::KeyEncapsulatorPublicCtx::Encapsulate](#page-175-3) shall execute keyencapsulation according to the configured [ara::crypto::CryptoAlgId](#page-296-4) of this context. If the context allows specifying the used key-derivation function and/or the key-encapsulation-key (KEK) primitive, the interface shall override the initial context configuration with the provided [ara::crypto::cryp::KeyDerivation-](#page-106-4)[FunctionCtx](#page-106-4) and [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return a

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::KeyEncapsulator-](#page-176-3)[PublicCtx::SetKey](#page-176-3) and [ara::crypto::cryp::KeyEncapsulatorPub-](#page-175-2)

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::cryp::KeyDeriva](#page-106-4)[tionFunctionCtx](#page-106-4) or [ara::crypto::CryptoAlgId](#page-296-4) are incompatible with

<span id="page-73-1"></span>**[SWS\_CRYPT\_03003]**{DRAFT} **Key Decapsulation** dThe interface [ara::crypto::](#page-165-2) [cryp::KeyDecapsulatorPrivateCtx::DecapsulateKey](#page-165-2) shall execute keydecapsulation on the provided [ara::crypto::ReadOnlyMemRegion](#page-297-3) according to the configured [ara::crypto::CryptoAlgId](#page-296-4) of this context. If the context allows specifying the used key-derivation function and/or the key-encapsulationkey (KEK) primitive, the interface shall override the initial context configuration with the provided [ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4) and [ara::crypto::CryptoAlgId](#page-296-4) (kekAlgId). The interface shall return a nonexportable, non-storable instance of [ara::crypto::cryp::SymmetricKey](#page-111-5) representing the decapsulated keying-data with usage restrictions set according to the provided [ara::crypto::AllowedUsageFlags](#page-296-5) or [kAllowKdfMaterialAnyUsage](#page-326-3), if [ara::crypto::AllowedUsageFlags](#page-296-5) are not provided. The returned object's [ara::crypto::CryptoAlgId](#page-296-4) shall be set to the provided [ara::crypto::Cryp-](#page-296-4)

74 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[licCtx::AddKeyingData](#page-175-2) have not been called successfully before.

the configured [ara::crypto::CryptoAlgId](#page-296-4) of this context.

[ara::crypto::cryp::RestrictedUseObject](#page-108-4) is not set.

(keying-data). The interface shall return

[CryptoAlgId](#page-296-4) of this context.

byte-vector containing the encapsulated keying-data or

[toAlgId](#page-296-4) (keyingDataAlgId). The interface shall return

[Provider](#page-103-3) instance.

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::KeyEncapsulator-](#page-176-3)

• [kInvalidArgument](#page-298-4), if the provided [ara::crypto::cryp::KeyDeriva](#page-106-4)[tionFunctionCtx](#page-106-4) or [ara::crypto::CryptoAlgId](#page-296-4) are incompatible with

• [kInvalidInputSize](#page-298-5), if the size of the provided [ara::crypto::ReadOnly-](#page-297-3)[MemRegion](#page-297-3) is not supported by the configured [ara::crypto::CryptoAlgId](#page-296-4)

<span id="page-74-0"></span>**[SWS\_CRYPT\_03004]**{DRAFT} **Seed Decapsulation** dThe interface [ara::](#page-166-1) [crypto::cryp::KeyDecapsulatorPrivateCtx::DecapsulateSeed](#page-166-1) shall execute key-decapsulation on the provided [ara::crypto::ReadOnlyMemRegion](#page-297-3) according to the configured [ara::crypto::CryptoAlgId](#page-296-4) of this context. The interface shall return a non-exportable, non-storable instance of [ara::crypto::cryp::](#page-108-5) [SecretSeed](#page-108-5) representing the decapsulated keying-data with usage restrictions set according to the provided [ara::crypto::AllowedUsageFlags](#page-296-5) or [kAllowKdfMa](#page-326-3)[terialAnyUsage](#page-326-3), if [ara::crypto::AllowedUsageFlags](#page-296-5) are not provided. The returned object's [ara::crypto::CryptoAlgId](#page-296-4) shall be set to the [ara::crypto::](#page-296-4)

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::KeyEncapsulator-](#page-176-3)

• [kInvalidInputSize](#page-298-5), if the size of the provided [ara::crypto::ReadOnly-](#page-297-3)[MemRegion](#page-297-3) is not supported by the configured [ara::crypto::CryptoAlgId](#page-296-4)

<span id="page-74-1"></span>**[SWS\_CRYPT\_03005]**{DRAFT} dThe interface [ara::crypto::cryp::KeyDecap](#page-168-4)[sulatorPrivateCtx::SetKey](#page-168-4) shall ensure the provided [ara::crypto::cryp::](#page-107-5) [PrivateKey](#page-107-5) is used in the following key decapsulation. The interface shall return

• [kUsageViolation](#page-299-1), if the allowed usage flag [kAllowKeyImporting](#page-330-4) of the

• [kIncompatibleObject](#page-299-3), if the provided [ara::crypto::cryp::Pri](#page-107-5)[vateKey](#page-107-5) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3)

• [kIncompatibleObject](#page-299-3), if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PrivateKey](#page-107-5) is not compatible with the [ara::](#page-296-4)

75 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[PublicCtx::SetKey](#page-176-3) has not been called successfully before.

provided [ara::crypto::cryp::PrivateKey](#page-107-5) is not set.

[crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

[PublicCtx::SetKey](#page-176-3) has not been called successfully before.

the configured [ara::crypto::CryptoAlgId](#page-296-4) of this context.

[CryptoAlgId](#page-296-4) of this context. The interface shall return

of this context.

of this context.

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

instance.

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

<span id="page-75-0"></span>**[SWS\_CRYPT\_03006]**{DRAFT} dThe interface [ara::crypto::cryp::KeyEncap](#page-176-3)[sulatorPublicCtx::SetKey](#page-176-3) shall ensure the provided [ara::crypto::cryp::](#page-107-6) [PublicKey](#page-107-6) is used in the following key encapsulation. The interface shall return

• [kUsageViolation](#page-299-1), if the allowed usage flag [kAllowKeyExporting](#page-329-3) of the

• [kIncompatibleObject](#page-299-3), if the provided [ara::crypto::cryp::PublicKey](#page-107-6) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3) instance.

• [kIncompatibleObject](#page-299-3), if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PublicKey](#page-107-6) is not compatible with the [ara::](#page-296-4)

<span id="page-75-1"></span>**[SWS\_CRYPT\_03007]**{DRAFT} dThe interfaces [ara::crypto::cryp::KeyEn](#page-174-3)[capsulatorPublicCtx::GetKekEntropy](#page-174-3) and [ara::crypto::cryp::KeyDe](#page-167-3)[capsulatorPrivateCtx::GetKekEntropy](#page-167-3) shall return the entropy of the key encapsulation key (KEK) in bits, if a KEK is available or the expected entropy can be computed before KEK generation. The interfaces shall return 0 otherwise.c*[\(RS\\_CRYPTO\\_-](#page-24-3)*

<span id="page-75-2"></span>**[SWS\_CRYPT\_03008]**{DRAFT} dThe interfaces [ara::crypto::cryp::KeyEn](#page-174-4)[capsulatorPublicCtx::GetEncapsulatedSize](#page-174-4) and [ara::crypto::cryp::](#page-167-4) [KeyDecapsulatorPrivateCtx::GetEncapsulatedSize](#page-167-4) shall return the size of the encapsulated keying-data in Bytes. The interfaces shall return 0, if the size is

<span id="page-75-3"></span>**[SWS\_CRYPT\_03009]**{DRAFT} dThe interfaces [ara::crypto::cryp::KeyEn](#page-174-5)[capsulatorPublicCtx::GetExtensionService](#page-174-5) and [ara::crypto::cryp::](#page-167-5) [KeyDecapsulatorPrivateCtx::GetExtensionService](#page-167-5) shall return an instance of [ara::crypto::cryp::ExtensionService](#page-105-6) that provides information on the configuration of this context at the time the interface was called.c*[\(RS\\_CRYPTO\\_-](#page-24-3)*

76 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

provided [ara::crypto::cryp::PublicKey](#page-107-6) is not set.

[crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

• the configured KEM algorithm does not specify a fixed size.

• the encapsulated data has not been provided yet (decapsulation).

• the keying-data has not been set yet (encapsulation).

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

unknown at this time, because

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

*[02209\)](#page-24-3)*

*[02209\)](#page-24-3)*

<span id="page-76-0"></span>**7.4.1.11 Key Exchange Protocol, Key Exchange Mechanism, and Key Exchange**

[Key Material](#page-8-3) is an essential element of cryptographic algorithms. Therefore, [Key](#page-8-3) [Material](#page-8-3) must either be ephemeral (i.e. only temporary) or must be stored persistently in confidential form to ensure it is kept secret. This avoids exposure and missuse. However, there are situations when [Key Material](#page-8-3) must be exchanged without actually transmitting the secret (key-material) itself. One example for this is secure communication using symmetric cryptography in the presence of untrusted communication networks and dynamic connections (i.e. communication partners are not known in advance). In such situations the Diffie-Hellman key exchange scheme [\[30\]](#page-12-1) is the

<span id="page-76-2"></span>**[SWS\_CRYPT\_03311]**{DRAFT} **Encryption algorithm** dThe [FC Crypto](#page-7-0) shall provide an encryption algorithm, which matches the chosen public-private key pair and

<span id="page-76-1"></span>**[SWS\_CRYPT\_03300]**{DRAFT} **Ephemeral key usage** dThe interface [ara::](#page-141-2) [crypto::cryp::CryptoProvider::GeneratePrivateKey](#page-141-2) shall support the generation of [ara::crypto::cryp::PrivateKey](#page-107-5) instances of primitive types matching the [ara::crypto::CryptoAlgId](#page-296-4) provided as part of a successful call to [ara::crypto::cryp::CryptoProvider::CreateKeyAgreementPrivate-](#page-132-3)

Note: if a specific algorithm for key agreement is supported by the stack, then also the generation of matching key-material shall be supported to enable ephemeral usage of

<span id="page-76-3"></span>**[SWS\_CRYPT\_03312]**{DRAFT} **SetKey** dThe interface [ara::crypto::cryp::](#page-164-3) [KeyAgreementPrivateCtx::SetKey](#page-164-3) shall ensure the provided [ara::crypto::](#page-107-5) [cryp::PrivateKey](#page-107-5) is used in the following key agreement. The interface shall re-

• [kUsageViolation](#page-299-1), if the allowed usage flag [kAllowKeyAgreement](#page-329-4) of the

• [kIncompatibleObject](#page-299-3), if the provided [ara::crypto::cryp::Pri](#page-107-5)[vateKey](#page-107-5) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3)

• [kIncompatibleObject](#page-299-3), if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PrivateKey](#page-107-5) is not compatible with the [ara::](#page-296-4)

<span id="page-76-4"></span>**[SWS\_CRYPT\_03313]**{DRAFT} dThe interface [ara::crypto::cryp::KeyAgree](#page-164-4)[mentPrivateCtx::GetExtensionService](#page-164-4) shall return an instance of [ara::](#page-105-6) [crypto::cryp::ExtensionService](#page-105-6) that provides information on the configura-

77 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

tion of this context at the time the interface was called.c*[\(RS\\_CRYPTO\\_02103\)](#page-20-4)*

provided [ara::crypto::cryp::PrivateKey](#page-107-5) is not set.

[crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

**Scheme**

[Ctx](#page-132-3).c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

this scheme.

instance.

c*[\(RS\\_CRYPTO\\_02102\)](#page-20-1)*

turn

common used key agreement mechanism.

the key exchange schema.c*[\(RS\\_CRYPTO\\_02101\)](#page-20-3)*

Key agreement requires as input the public key of the communication partner (other side). To retrieve an instance of [ara::crypto::cryp::PublicKey](#page-107-6) representing the public key received from the communication partner, the interface [ara::](#page-144-2) [crypto::cryp::CryptoProvider::ImportPublicObject](#page-144-2) can be used. Similarly, the communication partner requires the public key of the local application. To send this public data the interface [ara::crypto::Serializable::ExportPub](#page-320-3)[licly](#page-320-3) can be used to retrieve the raw data of the public key. Each [ara::crypto::](#page-107-6)

While the scheme specified here is termed "key agreement", what is actually agreed (or exchanged) is a common shared secret. How this secret data is obtained and used is up to the application. Therefore, the [ara::crypto::cryp::KeyAgreementPri](#page-105-5)[vateCtx](#page-105-5) provides two dedicated interfaces to generate a shared secret used for secret

<span id="page-77-0"></span>**[SWS\_CRYPT\_03301]**{DRAFT} **Seed agreement** dThe interface [ara::crypto::](#page-163-2) [cryp::KeyAgreementPrivateCtx::AgreeSeed](#page-163-2) shall execute the key agreement scheme specified at the creation of this context using the provided [ara::crypto::](#page-107-6) [cryp::PublicKey](#page-107-6). The interface shall return a non-exportable, non-storable instance of [ara::crypto::cryp::SecretSeed](#page-108-5) representing the calculated shared secret and restrict the object allowed usage according to the provided allowed usage flags or to [kAllowKdfMaterialAnyUsage](#page-326-3), in case allowed usage flags are not provided. The returned object's [ara::crypto::CryptoAlgId](#page-296-4) shall be set to the [ara::](#page-296-4)

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::KeyAgreementPri-](#page-164-3)

• [kIncompatibleObject](#page-299-3), if the provided [ara::crypto::cryp::PublicKey](#page-107-6) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3) instance.

• [kIncompatibleObject](#page-299-3), if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PublicKey](#page-107-6) is not compatible with the [ara::](#page-296-4)

<span id="page-77-1"></span>**[SWS\_CRYPT\_03302]**{DRAFT} **Key agreement** dThe interface [ara::crypto::](#page-163-3) [cryp::KeyAgreementPrivateCtx::AgreeKey](#page-163-3) shall execute the key agreement scheme specified at the creation of this context using the provided [ara::crypto::](#page-107-6) [cryp::PublicKey](#page-107-6) and return a non-exportable, non-storable instance of [ara::](#page-111-5) [crypto::cryp::SymmetricKey](#page-111-5). The returned [ara::crypto::cryp::Symmet](#page-111-5)[ricKey](#page-111-5) shall be restricted according to the provided allowed usage flags as well as to

• [kUninitializedContext](#page-299-2), if [ara::crypto::cryp::KeyAgreementPri-](#page-164-3)

• [kIncompatibleObject](#page-299-3), if the provided [ara::crypto::cryp::PublicKey](#page-107-6) belongs to a different [ara::crypto::cryp::CryptoProvider](#page-103-3) instance.

78 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[crypto::CryptoAlgId](#page-296-4) of this context. The interface shall return

[vateCtx::SetKey](#page-164-3) was not successfully called before.

[crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

the provided [ara::crypto::CryptoAlgId](#page-296-4). The interface shall return

[vateCtx::SetKey](#page-164-3) was not successfully called before.

[cryp::PublicKey](#page-107-6) instance provides this interface.

seeding or as key-material.

c*[\(RS\\_CRYPTO\\_02104\)](#page-21-2)*

• [kIncompatibleObject](#page-299-3), if the [ara::crypto::CryptoAlgId](#page-296-4) of the provided [ara::crypto::cryp::PublicKey](#page-107-6) is not compatible with the [ara::](#page-296-4)

<span id="page-78-0"></span>**[SWS\_CRYPT\_03303]**{DRAFT} **Key agreement - no KDF** dIf the transformation specified by the AlgId used to create this context does not include a KDF and no [ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4) is explicitly provided by calling [ara::crypto::cryp::KeyAgreementPrivateCtx::SetKDF](#page-165-3), the interface [ara::crypto::cryp::KeyAgreementPrivateCtx::AgreeKey](#page-163-3) and [ara::](#page-163-2) [crypto::cryp::KeyAgreementPrivateCtx::AgreeSeed](#page-163-2) shall return the calculated shared secret. Otherwise the output of key-derivation using the shared secret as

<span id="page-78-3"></span>**[SWS\_CRYPT\_03304]**{DRAFT} **Key agreement - optional call parameters** dThe interface [ara::crypto::cryp::KeyAgreementPrivateCtx::AgreeKey](#page-163-3) shall only process the optionally provided parameters [ara::crypto::ReadOnlyMemRe](#page-297-3)[gion](#page-297-3) [Salt](#page-9-8) and [ara::crypto::ReadOnlyMemRegion](#page-297-3) ctxLabel, if required by the configured [ara::crypto::CryptoAlgId](#page-296-4) of this context. If such parameters are re-

<span id="page-78-1"></span>**[SWS\_CRYPT\_03305]**{DRAFT} **Key agreement - KDF** dThe interface [ara::](#page-165-3) [crypto::cryp::KeyAgreementPrivateCtx::SetKDF](#page-165-3) shall configure this context to derive the final [ara::crypto::cryp::SymmetricKey](#page-111-5) or [ara::crypto::](#page-108-5) [cryp::SecretSeed](#page-108-5) using the provided [ara::crypto::cryp::KeyDerivation-](#page-106-4)

[Cryptographic primitives](#page-8-10) are the basic building blocks of cryptographic systems. These well-established and frequently used elements can be implemented in hardware or software. Every implementation can be independent from each other and provided by different vendors. Implementations are represented by [Crypto](#page-8-4) [Provider](#page-8-4). This kind of decoupling provides some negative impacts. Every vendor can choose the [Cryptographic primitives](#page-8-10) and their names independently. Then, during development phase of application or [Functional Cluster](#page-8-0), it is not clear how to access the needed algorithm. Therefore, a common name is specified, which allows to develop functionality independent from [FC Crypto](#page-7-0). The common name of the algorithm is given in chapter [7.5.](#page-99-0) With this common name, it is possible to bind the application or function cluster to the [FC Crypto](#page-7-0) during integration phase. However, this approaches needs both, the interface to translate the common name to

<span id="page-78-4"></span>**[SWS\_CRYPT\_03904]**{DRAFT} dThe [ara::crypto::cryp::CryptoContext::](#page-120-3) [GetCryptoPrimitiveId](#page-120-3) shall return a [ara::crypto::cryp::CryptoPrimi-](#page-103-5)

79 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[tiveId](#page-103-5) of the current used cryptographic algorithm.c*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

quired, but not provided, an empty value shall be used.c*[\(RS\\_CRYPTO\\_02105\)](#page-21-3)*

[FunctionCtx](#page-106-4) from the computed shared secret.c*[\(RS\\_CRYPTO\\_02115\)](#page-22-1)*

<span id="page-78-2"></span>**7.4.1.12 Identification of cryptographic primitives and using one**

a vendor specific name and the support from the [FC Crypto](#page-7-0).

[crypto::CryptoAlgId](#page-296-4) used to instantiate this context.

c*[\(RS\\_CRYPTO\\_02105\)](#page-21-3)*

input shall be returned.c*[\(RS\\_CRYPTO\\_02105\)](#page-21-3)*

<span id="page-79-3"></span>**[SWS\_CRYPT\_03905]**{DRAFT} dThe [ara::crypto::cryp::CryptoPrimi](#page-127-4)[tiveId::GetPrimitiveName](#page-127-4) shall return the common name of the current used

<span id="page-79-4"></span>**[SWS\_CRYPT\_03906]**{DRAFT} dThe [ara::crypto::cryp::CryptoPrimi](#page-126-4)[tiveId::GetPrimitiveId](#page-126-4) shall return the [ara::crypto::cryp::Crypto-](#page-103-5)[PrimitiveId](#page-103-5) of the current used cryptographic algorithm.c*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

This allows a decoupling of the vendor specific implementation and the using applica-

<span id="page-79-0"></span>**[SWS\_CRYPT\_40985]**{DRAFT} dThe interface [ara::crypto::cryp::Cryp](#page-148-3)[toService::GetMaxInputSize](#page-148-3) shall return the maximum byte-length of data that the cryptographic context associated with this [ara::crypto::cryp::CryptoSer](#page-104-4)[vice](#page-104-4) expects as input for applying its cryptographic transformation. If the provided parameter [suppressPadding](#page-149-3) equals TRUE, only the number of Bytes available for the payload shall be returned. If [suppressPadding](#page-149-3) equals FALSE, the returned

Note, several encryption algorithms require a certain number of bytes to be added as

padding to improve cryptographic properties (e.g. RSA encryption PKCS1 v1.5)

<span id="page-79-1"></span>**7.4.1.13 Support on internal elements (Loading, Update, Import, and Export)**

<span id="page-79-2"></span>**[SWS\_CRYPT\_04200]**{DRAFT} **Loading cryptographic material** dThe load interfaces [ara::crypto::cryp::CryptoProvider::LoadObject](#page-146-2), [ara::crypto::](#page-148-4) [cryp::CryptoProvider::LoadSymmetricKey](#page-148-4), [ara::crypto::cryp::Cryp](#page-147-2)[toProvider::LoadPublicKey](#page-147-2), [ara::crypto::cryp::CryptoProvider::](#page-146-3) [LoadPrivateKey](#page-146-3), [ara::crypto::cryp::CryptoProvider::LoadSecret-](#page-147-3)[Seed](#page-147-3) shall load the content from the location pointed to by the provided IOInterface and return an instance of type CryptoObject, [Symmetric Key](#page-9-7), PublicKey, PrivateKey

• [kEmptyContainer](#page-299-9), if the underlying resource this IOInterface points to is empty.

• [kResourceFault](#page-298-10) , if the underlying resource this IOInterface points to is faulty.

• [kModifiedResource](#page-298-11) , if the underlying resource has been modified after the

• [kIncompatibleObject](#page-299-3) , if the underlying resource belongs to another incompatible CryptoProvider or if the type of the crypto object to be returned by the respective interface does not match the type contained in the underlying resource.

80 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

IOInterface has been opened, i.e., the IOInterface has been invalidated.

c*[\(RS\\_CRYPTO\\_02105,](#page-21-3) [RS\\_CRYPTO\\_02112,](#page-22-2) [RS\\_CRYPTO\\_02113\)](#page-22-3)*

tion. With this freedom a late binding during integration phase is realized.

number shall equal the supported block size.c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

and SecretSeed respectively. The load interface shall return

cryptographic algorithm.c*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

<span id="page-80-0"></span>**[SWS\_CRYPT\_40947]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-309-3) [GetAllowedUsage](#page-309-3) shall return the allowed usage flags of the underlying CryptoObject this IOInterface points to. If the content that the IOInterface points to is empty,

<span id="page-80-1"></span>**[SWS\_CRYPT\_40948]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-309-4) [GetCapacity](#page-309-4) shall return capacity of the underlying resource in bytes.c*[\(RS\\_-](#page-18-1)*

Note: IOInterfaces always point to an underlying resource to store CryptoObjects such as the RAM buffer of a VolatileTrustedContainer or the persistent memory of a KeySlot. In both cases the underlying resource has a maximum capacity to store a CryptoObject

<span id="page-80-2"></span>**[SWS\_CRYPT\_40949]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-309-5) [GetCryptoObjectType](#page-309-5) shall return the CryptoObjectType of the underlying CryptoObject this IOInterface points to. In case the underlying resource this IOInterface

<span id="page-80-3"></span>**[SWS\_CRYPT\_40950]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-310-3) [GetPayloadSize](#page-310-3) shall return size of the underlying CryptoObject's key-material this IOInterface points to in bytes. The interface shall return 0, if the container is empty.c

<span id="page-80-4"></span>**[SWS\_CRYPT\_40951]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-310-4) [GetPrimitiveId](#page-310-4) shall return the vendor specific [ara::crypto::CryptoAlgId](#page-296-4) of the underlying CryptoObject this IOInterface points to. If the underlying resource this IOInterface points to is empty, [kAlgIdUndefined](#page-323-3) shall be returned.c*[\(RS\\_CRYPTO\\_-](#page-18-1)*

<span id="page-80-5"></span>**[SWS\_CRYPT\_40952]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-311-3) [GetTypeRestriction](#page-311-3) shall return the CryptoObjectType that is allwed to be stored in the underlying resource this IOInterface points to. The interface shall return [kUnde-](#page-296-6)

• if this IOInterface points to a [Key Slot](#page-8-7) and the KeySlot's [mAllowContent-](#page-246-3)

<span id="page-80-6"></span>**[SWS\_CRYPT\_40953]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-311-4) [IsObjectExportable](#page-311-4) shall only return TRUE, if kAllowExport is set in the allowed usage flags of the CryptoObject stored in the underlying resource this IOInter-

<span id="page-80-7"></span>**[SWS\_CRYPT\_40954]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-311-5) [IsObjectSession](#page-311-5) shall return TRUE, if the CryptoObject stored in the underlying resource this IOInterface points to is volatile and cannot be persisted (session flag set). The interface shall return FALSE, if the underlying resource this IOInterface points to

81 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

• if this IOInterface points to a VolatileTrustedContainer.

[TypeChange](#page-246-3) flag is set to TRUE.

face points to.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

points to is empty, [kUndefined](#page-296-6) shall be returned.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

[kAllowPrototypedOnly](#page-330-5) shall be returned.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*[CRYPTO\\_02004\)](#page-18-1)*

and the content may be empty.

*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*[02004\)](#page-18-1)*

[fined](#page-296-6)

• is a [Key Slot](#page-8-7).

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

• is volatile but can be persisted.

Container.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

loaded KeySlot instance.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

<span id="page-81-1"></span>**[SWS\_CRYPT\_40955]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-312-3) [IsValid](#page-312-3) shall only return TRUE, if the underlying resource this IOInterface points to is a VolatileTrustedContainer or a KeySlot that has not been modified since this IOInterface has been obtained by calling [ara::crypto::keys::KeySlot::Open](#page-231-3) on the

<span id="page-81-2"></span>**[SWS\_CRYPT\_40956]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-312-4) [IsVolatile](#page-312-4) shall only return TRUE, if this IOInterface points to a VolatileTrusted-

<span id="page-81-3"></span>**[SWS\_CRYPT\_40957]**{DRAFT} dThe interface [ara::crypto::IOInterface::](#page-312-5) [IsWritable](#page-312-5) shall only return TRUE, if this IOInterface points to a VolatileTrusted-Container or this IOInterface has been obtained by calling [ara::crypto::keys::](#page-231-3)

The serialization format for exporting/importing is not yet standardized in AUTOSAR.

Therefore it is the responsibility of the platform vendor to adequately de-/serialize CryptoObjects including all relevant meta-data such that CryptoObjects can be transferred between adaptive machines (of the same vendor) without loss of information and func-

<span id="page-81-0"></span>**[SWS\_CRYPT\_04202]**{DRAFT} **Exporting secure objects** dThe function [ara::](#page-140-1) [crypto::cryp::CryptoProvider::ExportSecuredObject](#page-140-1) shall serialize the provided CryptoObject and apply the transformation specified by the provided SymmetricKeyWrapperCtx. The function shall return the serialized data as a vector of bytes

• [kIncompatibleObject](#page-299-3) if the object cannot be exported due to [ara::](#page-124-2)

• [kIncompleteArgState](#page-299-10) if the provided SymmetricKeyWrapperCtx is not fully

• [kIncompatibleObject](#page-299-3) if the flag kAllowKeyExporting of the [Symmetric Key](#page-9-7)

<span id="page-81-4"></span>**[SWS\_CRYPT\_04213]**{DRAFT} dThe function [ara::crypto::cryp::Crypto-](#page-141-3)[Provider::ExportSecuredObject](#page-141-3) shall serialize the CryptoObject contained in the storage location pointed to by the provided IOInterface after applying the transformation specified by the provided SymmetricKeyWrapperCtx. The function shall return

82 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[crypto::cryp::CryptoObject::IsExportable](#page-124-2) returning FALSE.

set in the provided SymmetricKeyWrapperCtx is not set to TRUE

[KeySlot::Open](#page-231-3) with the writable flag set to TRUE.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

• is is empty.

tionality.

or

initialized.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

the serialized data as a vector of bytes or

• [kEmptyContainer](#page-299-9) if the underlying resource this IOInterface points to is empty

• [kIncompleteArgState](#page-299-10) if the provided SymmetricKeyWrapperCtx is not fully

• [kIncompatibleObject](#page-299-3) if the flag kAllowKeyExporting of the [Symmetric Key](#page-9-7)

• [kModifiedResource](#page-298-11) if this IOInterface points to an instance of a KeySlot that

<span id="page-82-1"></span>**[SWS\_CRYPT\_04203]**{DRAFT} **Exporting public objects** dThe function [ara::](#page-139-4) [crypto::cryp::CryptoProvider::ExportPublicObject](#page-139-4) shall serialize the CryptoObject contained in the storage location pointed to by the provided IOInterface.

• [kEmptyContainer](#page-299-9) if the underlying resource this IOInterface points to is empty.

• [kUnexpectedValue](#page-299-11) if the underlying resource this IOInterface points contains

• [kModifiedResource](#page-298-11) if this IOInterface points to an instance of a KeySlot that

Both ExportSecuredObject interfaces can export internal objects in a secure manner. This allows exchanging cryptographic objects between platforms or different applica-

<span id="page-82-2"></span>**[SWS\_CRYPT\_40958]**{DRAFT} dThe function [ara::crypto::cryp::CryptoOb](#page-124-2)[ject::IsExportable](#page-124-2) shall only return TRUE, if kAllowExport is set in the allowed

<span id="page-82-0"></span>**[SWS\_CRYPT\_04204]**{DRAFT} **Importing secure objects** dThe function [ara::](#page-145-1) [crypto::cryp::CryptoProvider::ImportSecuredObject](#page-145-1) shall unwrap securely serialized data provided by the application according to the specified SymmetricKeyWrapperCtx. The unwrapped CryptoObject shall be deserialized and saved to the persistent or volatile storage represented by the provided IOInterface. The function shall return a byte-vector according to the secure protocol specified by the provided

• [kUnexpectedValue](#page-299-11) if the payload (serialized CryptoObject) contains invalid data (errors in the cipher-text or plain-text), or the unwrapping operation failed.

• [kBadObjectType](#page-299-12) if the contained CryptoObject does not match the provided

• [kIncompleteArgState](#page-299-10) if the provided SymmetricKeyWrapperCtx is not fully

83 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

set in the provided SymmetricKeyWrapperCtx is not set

has been modified after the IOInterface has been opened.

The function shall return the serialized data as a vector of bytes or

has been modified after the IOInterface has been opened.

initialized

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

SymmetricKeyWrapperCtx or

CryptoObjectType.

initialized.

a RestrictedUseObject.

tions without exposing them to third parties.

usage flags of this CryptoObject.c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

• [kUsageViolation](#page-299-1) if the flag kAllowKeyImporting of the [Symmetric Key](#page-9-7) set

• [kInsufficientCapacity](#page-298-12) if the capacity of the underlying resource pointed to by the provided IOInterface is insufficient to hold the deserialized CryptoObject.

Note: if the secure wrapping protocol does not specify a return value, an empty bytevector can be returned. For example this is the case with "AES-KeyWrap". Other protocols, such as "SHE/LOADKEY" require a response to be returned that can be sequentially serialized as a byte-vector. In case of "SHE/LOADKEY" the byte-vector

The input parameter serialized (ReadOnlyMemRegion) is used to input the confidential data of the secure protocol used. The format of this input data is currently stackvendor or project specific. The unwrapping scheme however must be specified by the provided SymmetricKeyWrapperCtx (transportContext), e.g. "AES-KeyWrap" or

In case of secure protocols that specify both format and wrapping scheme, such as "SHE/LOADKEY", the input parameter serialized can be used to input the wrapped data (M1 M2 M3). To support additional banks (SHE+), the bank number can be additionally concatenated at the end of this parameter, e.g. (M1 M2 M3 BANK). An alternative could be to specify the bank as part of the AlgId used to create the provided

The supported secure protocol and its usage for key-import is defined by the stack-

The contents of M4 and M5 are described in document [\[31,](#page-12-2) AUTOSAR SecureHard-

<span id="page-83-0"></span>**[SWS\_CRYPT\_04205]**{DRAFT} **Importing public objects** dThe function [ara::](#page-144-2) [crypto::cryp::CryptoProvider::ImportPublicObject](#page-144-2) shall deserialize the provided serialized data and save the contained CryptoObject to the persistent or volatile storage represented by the provided IOInterface. The function shall return

• [kUnexpectedValue](#page-299-11) if the payload (serialized CryptoObject and associated

• [kBadObjectType](#page-299-12) if the contained CryptoObject does not match the provided

• [kInsufficientCapacity](#page-298-12) if the capacity of the underlying resource pointed to by the provided IOInterface is insufficient to hold the deserialized CryptoObject.

84 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

• [kUnreservedResource](#page-298-13) if the IOInterface is not opened writable.

in the provided SymmetricKeyWrapperCtx is not set to TRUE.

• [kUnreservedResource](#page-298-13) if the IOInterface is not opened writable.

may consist of concatenated messages M4 and M5.

SymmetricKeyWrapperCtx, e.g. "SHE/LOADKEY/BANK-3".

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

"SHE/LOADKEY".

wareExtensions].

vendor supplied CryptoProvider(s).

meta-data) contains invalid data.

exptected CryptoObjectType.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

Vulnerability notice: using the interface [ara::crypto::cryp::Crypto-](#page-144-2)[Provider::ImportPublicObject](#page-144-2) to import secret key-material without confi-

This is an obvious attack path and may compromise security of the whole platform. It is assumed that all parties involved in such a setup are aware of the risk and implement

<span id="page-84-0"></span>**[SWS\_CRYPT\_04207]**{DRAFT} dThe function [ara::crypto::cryp::Crypto-](#page-143-1)[Provider::GetPayloadStorageSize](#page-143-1) shall return the minimum required capacity of a KeySlot for storing a CryptoObject defined by the provided [ara::crypto::](#page-296-4)

• [kUnknownIdentifier](#page-298-2) if the provided [ara::crypto::CryptoAlgId](#page-296-4) is unsupported or the provided [ara::crypto::CryptoAlgId](#page-296-4) equals [kUndefined](#page-296-6).

• [kIncompatibleArguments](#page-298-6) if the provided pair of [ara::crypto::Cryp](#page-296-4)[toAlgId](#page-296-4) and CryptoObjectType represents an unsupported combination.

<span id="page-84-1"></span>**[SWS\_CRYPT\_04208]**{DRAFT} dThe function [ara::crypto::cryp::Crypto-](#page-128-3)[Provider::AllocVolatileContainer](#page-128-3) shall allocate a volatile buffer with sufficient size to hold cryptographic data of the provided capacity and the meta-data associated with each CryptoObject. The function shall return an instance of VolatileTrustedContainer representing the allocated buffer or kInsufficientResource, if not

This type of containers could be used for execution of import operations described

<span id="page-84-3"></span>**[SWS\_CRYPT\_40959]**{DRAFT} dThe function [ara::crypto::cryp::Crypto-](#page-128-4)[Provider::AllocVolatileContainer](#page-128-4) shall allocate a volatile buffer with sufficient size to hold cryptographic data and the meta-data associated with each CryptoObject. The necessary size of cryptographic data shall be computed from the provided pair of [ara::crypto::CryptoAlgId](#page-296-4) and CryptoObjectType. The function shall return an instance of VolatileTrustedContainer representing the allocated buffer

• kInsufficientResource, if not enough volatile memory is available for allo-

• [kInvalidArgument](#page-298-4) if the provided pair of [ara::crypto::CryptoAlgId](#page-296-4) and

<span id="page-84-2"></span>**[SWS\_CRYPT\_04209]**{DRAFT} dThe [CryptoAPI](#page-8-1) shall document all importing or exporting by a logging mechanism. This information can be queried.c*[\(RS\\_CRYPTO\\_-](#page-18-1)*

85 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

enough volatile memory is available for allocation.c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

CryptoObjectType represents an unsupported combination.

[CryptoAlgId](#page-296-4) and CryptoObjectType. The function shall return

dentiality protection is strongly discouraged.

sufficient countermeasures.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

above.

or

*[02004\)](#page-18-1)*

cation

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

<span id="page-85-1"></span>**[SWS\_CRYPT\_10305]**{DRAFT} dThe interface [ara::crypto::cryp::Pri](#page-184-3)[vateKey::GetPublicKey](#page-184-3) shall return an instance of PublicKey corresponding to

<span id="page-85-3"></span>**[SWS\_CRYPT\_10306]**{DRAFT} dThe [ara::crypto::CryptoObjectUid](#page-297-4)s of corresponding PrivateKey and PublicKey instances shall be the same.c*[\(RS\\_CRYPTO\\_-](#page-19-0)*

As private and public key are tightly coupled which each other, they should have the same [COUID](#page-6-4). A common [COUID](#page-6-4) shall be shared for both private and public keys.

The Key Storage Provider ([KSP](#page-7-5), namespace ara::crypto::keys) is responsible for secure (confidential and or authentic) storage of different type [Key Material](#page-8-3) (public, private, secret keys, or seeds) and other security critical cryptographic objects (digital signatures, hash, [MAC](#page-7-6) HMAC tags). These cryptographic objects are represented as

[Key Slots](#page-8-7) used by application are defined by the integrator in the manifest via [Cryp-](#page-336-0)

<span id="page-85-2"></span>**[SWS\_CRYPT\_10000]**{DRAFT} d[FC Crypto](#page-7-0) shall grant a runtime process read/write access to a key-slot, if a [CryptoKeySlotToPortPrototypeMapping](#page-338-2) exists that

[CryptoKeySlotInterface](#page-337-0) and [CryptoKeySlotToPortPrototypeMapping](#page-338-2)

• The [CryptoKeySlot](#page-336-0) representing the key-slot resource to be accessed.

Assignment of [CryptoKeySlot](#page-336-0)s to a [CryptoProvider](#page-338-0) is described in the manifest. So with the usage of a [RPortPrototype](#page-341-0) that is typed by a [CryptoKeySlotInter-](#page-337-0)

The manifest contains separate deployment data for each [Process](#page-340-0). The class [Cryp](#page-338-2)[toKeySlotToPortPrototypeMapping](#page-338-2) defines the mapping between a [Process](#page-340-0), a [CryptoKeySlot](#page-336-0), and an [RPortPrototype](#page-341-0). Furthermore, the class [Crypto-](#page-339-0)[ProviderToPortPrototypeMapping](#page-339-0) defines the mapping between a [Process](#page-340-0), a [CryptoProvider](#page-338-0), and an [RPortPrototype](#page-341-0). Figure [7.7](#page-86-2) shows the relevant model

86 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

• The modelled Process, which was used to start this runtime process.

elements. Additional model elements and links are only shown for context.

c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02305\)](#page-25-0)*

[face](#page-337-0) the assignment to [CryptoProvider](#page-338-0) is established.

this PrivateKey.c*[\(RS\\_CRYPTO\\_02002\)](#page-18-3)*

<span id="page-85-0"></span>**7.4.2 Key Storage Provider**

*[02005\)](#page-19-0)*

a [Key Slots](#page-8-7).

[toKeySlot](#page-336-0).

links:

ARElement AtpBlueprint AtpBlueprintable AtpType

PortInterface

+keySlot 0..\*

CryptoInterface

Deployment

**Figure 7.7: Key deployment**

<span id="page-86-1"></span>**[SWS\_CRYPT\_10005]**{DRAFT} dThe interface [ara::crypto::keys::KeyStor](#page-235-3)[ageProvider::LoadKeySlot](#page-235-3) shall return the KeySlot instance that represents the key slot resource identified by the provided ara::core::InstanceSpecifier, or return [kAccessViolation](#page-299-13), if SWS\_CRYPT\_10000 is not fulfilled.c*[\(RS\\_CRYPTO\\_-](#page-27-2)*

[CryptoAPI](#page-8-1) consumers work with logically single [KSP](#page-7-5) that is used for access to all cryptographic objects independently from their physical hosting on the [ECU](#page-6-2). However, from the stack supplier point of view, each [HSM](#page-7-8) may support own back-end [KSP](#page-7-5) responsible for access control to internally stored cryptographic objects. All back-end

<span id="page-86-0"></span>**[SWS\_CRYPT\_10004]**{DRAFT} dThe [FC Crypto](#page-7-0) shall ensure confidentiality and authenticity of processed and stored objects with a correct [KSP](#page-7-5) implementation (similar to Classic Platform). Thus, its implementation shall be isolated from the consumers' code space.c*[\(RS\\_CRYPTO\\_02008,](#page-20-6) [RS\\_CRYPTO\\_02009,](#page-20-2) [RS\\_CRYPTO\\_02106\)](#page-21-4)*

2. Certificate Management Provider API completely (namespace crypto::x509).

3. Key Material Generation, Secured Export, Public/Secured Import and auxiliary API (via methods of crypto::cryp::CryptoProvider interface). These methods represent all actions that need implementation of cryptographic transformations of keys. The usage of [HSM](#page-7-8) is implemented in hardware and thus may not support

87 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

UploadableDeploymentElement CryptoKeySlotToPortPrototypeMapping

Process + functionClusterAffiliation: String [0..1] + numberOfRestartAttempts: PositiveInteger [0..1]

+ preMapping: Boolean [0..1]

+process 0..1

+portPrototype

+portPrototype 0..1

«instanceRef»

*[02405\)](#page-27-2)*

0..1

AbstractExecutionContext

CryptoKeySlotInterface + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

> AbstractRequiredPortPrototype RPortPrototype

> > +keySlot 0..1

[KSP](#page-7-5) are hidden from the consumers (under public [CryptoAPI](#page-8-1)).

The "Key Management" functionality is split into four parts:

all APIs as software solutions would.

1. Key Storage Provider API (namespace crypto::keys).

+process 0..1

CryptoKeySlot + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

CryptoProviderInterface

«isOfType»

{redefines atpType}

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

<span id="page-86-2"></span>«instanceRef»

UploadableDeploymentElement CryptoProviderToPortPrototypeMapping

+requiredInterface 0..1

Identifiable

Application Design

AUTOSAR AP R23-11

Identifiable CryptoProvider

0..1

ARElement

UploadableDesignElement Documentation

+cryptoProviderDocumentation 0..1

+cryptoProvider

«atpSplitable»

4. Generic serialization of public cryptographic objects (via crypto::Serializable interface). Taking into account the deep dependence of 3rd category of the "Key Management" sub-API from other cryptographic functionality, possibility to reuse some functional blocks (including mechanisms of access control to [Key Mate](#page-8-3)[rial](#page-8-3) in [HSM](#page-7-8) realms), there is no practical sense to separate this sub-API from

Key Storage & Certificate Management are realized by separated interfaces, because they can be implemented completely independent. This allows to combine both pro-

<span id="page-87-2"></span>**[SWS\_CRYPT\_10200]**{DRAFT} dThe [CryptoAPI](#page-8-1) shall provide an interfaces [ara::crypto::Serializable::ExportPublicly](#page-320-3), ara::crypto::Serializable::ExportPublicly for exporting of any public (by nature) objects, where additional integrity or confidentiality protection are not needed.c*[\(RS\\_CRYPTO\\_02112\)](#page-22-2)*

Interfaces of all public (non-confidential) cryptographic objects and certificates that principally support serialization in plain (non-encrypted and non-authenticated) form

Exporting of [Key Material](#page-8-3) is sometimes necessary. This is useful during the setup of communication channels, for example. Importing [Key Material](#page-8-3) is also important for a later use. Export and Import facilities of [Crypto Provider](#page-8-4) are described in

Another use case to export and import [Key Material](#page-8-3) is the confidential delivery of [Symmetric Keys](#page-9-7), e.g., transport keys. This technique is called data encapsulation mechanism and provides a "crypto envelope" or "digital envelope" that protects the secrecy and integrity of data using symmetric-key cryptographic techniques concept. The [FC Crypto](#page-7-0) provides two contexts, [ara::crypto::cryp::KeyAgreementPriva](#page-105-5)[teCtx](#page-105-5) and [ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5), which implements the data encapsulation mechanism. Additionally, it is possible to assure nonrepudiation by adding a digital signature. This is provided via the [ara::crypto::](#page-105-3) [cryp::HashFunctionCtx](#page-105-3) and [ara::crypto::cryp::SignerPrivateCtx](#page-110-5). All

88 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

are derived from the [ara::crypto::Serializable](#page-303-3) interface.

<span id="page-87-1"></span>**7.4.2.2 Exporting and Importing of Key Material**

contexts contains two building blocks:

• The encryption algorithm

• The decryption algorithm

Actually, this interface provides only one serialization method formatId.

[Crypto Provider](#page-8-4) [API](#page-6-1).

vided by different vendors.

[7.4.1.13.](#page-79-1)

<span id="page-87-0"></span>**7.4.2.1 Serializable interface**

<span id="page-88-3"></span>**[SWS\_CRYPT\_10403]**{DRAFT} dThe [FC Crypto](#page-7-0) shall provide private key agreement functionality by a specific context. This context is the [ara::crypto::cryp::KeyA](#page-105-5)[greementPrivateCtx](#page-105-5). The [CryptoAPI](#page-8-1) generates this context via an interface. This interface needs an identifier of the target key-agreement cryptographic algorithm to

<span id="page-88-1"></span>**[SWS\_CRYPT\_10401]**{DRAFT} dKey agreement private context shall provide function-

<span id="page-88-2"></span>**[SWS\_CRYPT\_10402]**{DRAFT} dKey agreement private context shall provide function-

[X.509](#page-8-5) Certificate Management Provider ([X.509 Provider](#page-9-3)) is responsible for [X.-](#page-8-5) [509](#page-8-5) certificates parsing, verification, authentic storage and local searching by different attributes. In addition, [X.509 Provider](#page-9-3) is responsible for storage, management, and processing of Certificate Revocation Lists ([CRLs](#page-6-3)) and Delta [CRLs](#page-6-3). The [X.509](#page-9-3) [Provider](#page-9-3) supports the preparation of requests, responses, and parsing according to

<span id="page-88-4"></span>**[SWS\_CRYPT\_20000]**{DRAFT} d[FC Crypto](#page-7-0) supports only a single instance of the [ara::crypto::x509::X509Provider](#page-251-3). As the [X.509 Provider](#page-9-3) is completely independent from [ara::crypto::cryp::CryptoProvider](#page-103-3) and [ara::crypto::](#page-228-4) [keys::KeyStorageProvider](#page-228-4) implementation details, it is possible that different vendors provide [X.509 Provider](#page-9-3) and [Crypto Provider](#page-8-4) / [Key Storage](#page-9-0) [Provider](#page-9-0). Therefore, the standardized [CryptoAPI](#page-8-1) guarantees interoperability between these independent building blocks. Applications or [Functional Clusters](#page-8-0) can access certificates by [CryptoCertificateInterface](#page-335-1), which is provided by

Any [FC Crypto](#page-7-0) implementation shall include a single [X.509 Provider](#page-9-3). Responsibility of this provider is the support of Public Key Infrastructure ([PKI](#page-7-2)) as defined in [\[34\]](#page-12-5).

1. Storages of certificates, certification signing requests ([CSRs](#page-6-7)), and certificate re-

2. Complete parsing of [X.509](#page-8-5) certificates and certificate signing requests ([CSR](#page-6-7)).

3. Encoding of all public components of certificate signing requests (e.g. Distin-

4. Verification of certificates and certification chains (according to current set of

89 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

A [PKI](#page-7-2) contains a root certificate and one or many certificates. Main feature are:

ality to produce a common secret seed [ara::crypto::cryp::SecretSeed](#page-108-5).

ality to produce a common symmetric key.c*[\(RS\\_CRYPTO\\_02103\)](#page-20-4)*

the Online Certificate Status Protocol ([OCSP](#page-7-9)) as defined in [\[32\]](#page-12-3) and [\[33\]](#page-12-4).

setup the correct context.c*[\(RS\\_CRYPTO\\_02105\)](#page-21-3)*

<span id="page-88-0"></span>**7.4.3 Certificate handling (X.509 Provider)**

[X.509 Provider](#page-9-3).c*[\(RS\\_CRYPTO\\_02307\)](#page-26-2)*

guished Names and [X.509](#page-8-5) Extensions).

5. Trust management of the stored certificates.

vocation lists ([CRLs](#page-6-3)).

trusted certificates).

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

6. Search of certificates in local storage based on different parameters.

trust configuration.

on:

ARXML.

1. Certificate

(a) Version Number

(c) Signature Algorithm ID

• Project specific

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*[\(RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_CRYPTO\\_02306\)](#page-25-1)*

is available elsewhere).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

7. Automatic building of the trust chains according to saved certificates, [CRLs](#page-6-3), and

<span id="page-89-1"></span>**[SWS\_CRYPT\_20001]**{DRAFT} dThe [CryptoAPI](#page-8-1) provides a secure local access to specific information. The minimal information, which shall be accessable, are the specific system name, the private key, which is associated with the caller, the name of the [CA](#page-6-8), which is used as a trust authority, and the [ara::crypto::x509::](#page-250-4) [X509PublicKeyInfo](#page-250-4) (or a fingerprint of the public key where a self-certified version

<span id="page-89-2"></span>**[SWS\_CRYPT\_20002]**{DRAFT} dThe [ara::crypto::x509::X509Provider](#page-251-3) shall store and provide the root [ara::crypto::x509::Certificate](#page-248-4) and all needed [CAs](#page-6-8) along the [certification path](#page-8-13), together with the reference to the corresponding public and private keys, which are handled by the [ara::crypto::keys::](#page-228-4) [KeyStorageProvider](#page-228-4). All elements, which are relevant for the [certification](#page-8-13) [path](#page-8-13), shall be stored with local access either hard-coded into the software or in a persistent and tamper-proof manner. The decision how to store the elements is based

• Updatability of certificates: When certificates shall be exchangeable or revocable, then these are stored in a volatile but persistent storage. Fixed certificates, which

• Use case specific: An application or [Functional Cluster](#page-8-0) can have preconfigured certificates, which are stored along side the configuration, e.g. in

<span id="page-89-0"></span>**[SWS\_CRYPT\_20003]**{DRAFT} dThe [FC Crypto](#page-7-0) shall provide all cryptographic algorithms to generate, validate, and process certificates, which are used in the system. Depending on the certificate the [X.509 Provider](#page-9-3) uses the corresponding [Crypto Provider](#page-8-4). However, the [X.509 Provider](#page-9-3) can either directly access the cryptographic algorithm or use the exposed interfaces provided by the [CryptoAPI](#page-8-1).c

<span id="page-89-3"></span>**[SWS\_CRYPT\_20004]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall support [ASN.1](#page-6-9) parsing. Thus it provides an [ASN.1](#page-6-9) parser to read the specific syntax of [X.509](#page-8-5) certificates. Typical [X.509](#page-8-5) certificates must follow the definition given in [\[34\]](#page-12-5) and [\[35,](#page-12-6) RFC 5280]:

90 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

(b) [ara::crypto::x509::Certificate::SerialNumber](#page-257-3)

stay forever for example, can be stored hard-coded.

(d) [ara::crypto::x509::Certificate::IssuerDn](#page-256-3)

i. [ara::crypto::x509::Certificate::StartTime](#page-257-4)

Theses certificates are described by [CryptoServiceCertificate](#page-339-1) with all ele-

The [X.509 Provider](#page-9-3) parses certificates when an application or [Functional](#page-8-0) [Cluster](#page-8-0) uses the [CryptoAPI](#page-8-1) interfaces for importing, storing, or verifying of [CSRs](#page-6-7) and certificates. This can be problematic when cross-certification or cross-signing is used. Cross-certification allows to trust one entity in another [PKI](#page-7-2). Here, one part of the [PKI](#page-7-2) tree signs a part of another [PKI](#page-7-2) tree and vice verse. The [X.509 Provider](#page-9-3) shall handle this cross-signing in a correct manner, transparent for the application or

<span id="page-90-0"></span>**[SWS\_CRYPT\_20005]**{DRAFT} **Freedom of interference during update** dIt must be possible to regularly update any key pair of certificates, which are part of a [PKI](#page-7-2) tree, without affecting any other key pair of related certificates, which can be also part of the same [PKI](#page-7-2) tree or part of an independent tree.c*[\(RS\\_CRYPTO\\_02112,](#page-22-2) [RS\\_CRYPTO\\_-](#page-25-1)*

<span id="page-90-1"></span>**[SWS\_CRYPT\_20006]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall generate certificates, so called self-signed certificates, and [CSRs](#page-6-7) based on standardized cryptographic algorithms. A specific algorithm can be chosen by the application or the [Functional](#page-8-0) [Cluster](#page-8-0) in the generation call. It shall be ensured that the [Crypto Provider](#page-8-4) exposes the needed algorithms. During the [CSR](#page-6-7) generation a key pair, public and private key, is generated as well. These keys are stored, by the [Key Storage Provider](#page-9-0). Therefore, the [X.509 Provider](#page-9-3) shall use either internally or via exposed interfaces the functionality of the [Key Storage Provider](#page-9-0) to create, store, and manage the

91 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[X.509 Provider](#page-9-3) supports two variants of long-term storage types:

ii. [ara::crypto::x509::Certificate::EndTime](#page-256-4)

(f) [ara::crypto::x509::BasicCertInfo::SubjectDn](#page-254-3)

(e) Validity period

(g) Subject Public Key Info

(j) Extensions (optional)

2. Certificate Signature Algorithm

3. Certificate Signature

ments.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

[Functional Cluster](#page-8-0).

keys.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*[02306\)](#page-25-1)*

i. Public Key Algorithm

(h) Issuer Unique Identifier (optional)

(i) Subject Unique Identifier (optional)

ii. Subject Public Key

1. "Persistent" storage is dedicated for [X.509](#page-8-5) artifacts that should survive after [ECU](#page-6-2)

2. "Volatile" (or "Session") is dedicated for [X.509](#page-8-5) artifacts, that are valuable only in scope of current session of an application or [Functional Cluster](#page-8-0), importing

<span id="page-91-1"></span>**[SWS\_CRYPT\_20007]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall store issued certifi-

<span id="page-91-2"></span>**[SWS\_CRYPT\_20009]**{DRAFT} dWhen a certificates expires, the [X.509 Provider](#page-9-3) shall replace the certificate with a new certificate. Additionally, the [X.509 Provider](#page-9-3) may add the certificate on revocation list. The [X.509 Provider](#page-9-3) shall update the

<span id="page-91-3"></span>**[SWS\_CRYPT\_20010]**{DRAFT} d[X.509 Provider](#page-9-3) implementation shall require especial capability "Trust Master" from applications that will set specific certificate as a root of trust ara::crypto::x509::X509Provider::SetAsRootOfTrust.c*[\(RS\\_-](#page-25-1)*

<span id="page-91-4"></span>**[SWS\_CRYPT\_20011]**{DRAFT} d[X.509 Provider](#page-9-3) shall support the Proof-Of-

<span id="page-91-6"></span>**[SWS\_CRYPT\_40943]**{DRAFT} dThe functions [ara::crypto::x509::](#page-277-2) [X509Provider::ParseCustomCertExtensions](#page-277-2), [ara::crypto::x509::](#page-276-3) [X509Provider::ParseCustomCertExtensions](#page-276-3) shall parse the extension identified by the parameter oid of the provided Certificate and call the functions of the provided callback class customExtensionsParser in the order of occurence of the ASN.1 elements in the parsed certificate. If the parameter oid is not given, then

• If the parameter oid is given but the certificate does not contain an extension with the given oid, then ParseCustomCertExtensions shall return CryptoErrorDo-

• If a function of the callback class customExtensionsParser returns any error, then ParseCustomCertExtensions shall stop parsing the certificate and return Crypto-

<span id="page-91-5"></span>**[SWS\_CRYPT\_20301]**{DRAFT} dThe [X.509 Provider](#page-9-3) produces the Certificate Signing Request by [ara::crypto::x509::X509Provider::CreateCertSign-](#page-267-1)[Request](#page-267-1). This is done in a specific context, which needs an identifier of the target asymmetric cryptographic algorithm and the corresponding public-private key pair. The [ara::crypto::x509::CertSignRequest](#page-249-3)(CSR) is signed by the private key and

92 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

restart / shutdown.

*[CRYPTO\\_02306\)](#page-25-1)*

these artifacts to the storage.

main::kUnexpectedValue.

ErrorDomain::kRuntimeFault.

<span id="page-91-0"></span>**7.4.3.1 Certificate Signing Request**

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

cates in a persistent manner.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

internal state to reflect this change.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

Possession (POP) of the private key.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

ParseCustomCertExtensions shall parse all extensions of the certificate.

contains the public key.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)* The identification of the used algorithm

The [X.509 Provider](#page-9-3) delegates the [CSR](#page-6-7) self-signature creation to the corresponding context, which is also responsible for processing of the correspondent private key.

<span id="page-92-1"></span>**[SWS\_CRYPT\_20302]**{DRAFT} d[X.509 Provider](#page-9-3) shall encode all metainformation ([Distinguished name](#page-8-14) and [X.509](#page-8-5) Extensions). This meta-information is added during the [CSR](#page-6-7) generation to the [CSR](#page-6-7) before the signature is generated. The [Distinguished name](#page-8-14) and [X.509](#page-8-5) Extensions, can be either global or locally defined. The specific context is given either during the interface call (locally defined) or specified in the configuration (global). However, the specific local settings shall overwrite the global ones during the [CSR](#page-6-7) generation. If no meta-information is

<span id="page-92-2"></span>**[SWS\_CRYPT\_20303]**{DRAFT} dAll meta-information shall be encoded according to the [X.509](#page-8-5) specification (as given in [\[34\]](#page-12-5), [\[36\]](#page-12-7), [\[37\]](#page-12-8), [\[38\]](#page-12-9), [\[39\]](#page-12-10), [\[40\]](#page-12-11), and [\[2\]](#page-10-3)).c*[\(RS\\_-](#page-25-1)*

1. "New" - the [CSR](#page-6-7) is created, but is not yet sent to the Certification Authority ([CA](#page-6-8)).

2. "Pending" - the [CSR](#page-6-7) was already sent to the [CA](#page-6-8), but the internal was not yet

3. "Retrieved" - the [CSR](#page-6-7) was returned from the [CA](#page-6-8), and is either processed or the

When a signed [CSR](#page-6-7) is retrieved, the [X.509 Provider](#page-9-3) will import the [CSR](#page-6-7) and starts

<span id="page-92-3"></span>**[SWS\_CRYPT\_20304]**{DRAFT} dEach [CSR](#page-6-7) is an artifact produced by the [X.509](#page-9-3) [Provider](#page-9-3) and is stored locally. The [CryptoAPI](#page-8-1) provides an interface to allow an application or [Functional Cluster](#page-8-0) to trigger the storing.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-92-4"></span>**[SWS\_CRYPT\_20601]**{DRAFT}**Importing / Installation** dThe [X.509 Provider](#page-9-3) provides a mechanism for applications or [Functional Clusters](#page-8-0) to import [ara::](#page-272-2) [crypto::x509::X509Provider::Import](#page-272-2) or install certificates, parts of [certi-](#page-8-13)

This allows the user to integrate certificates into the system, especially when these are generated outside the system itself. Therefore, the [CryptoAPI](#page-8-1) provides an interface to import certificates. This interface can be configured during the integration phase by using the [PortInterface](#page-339-2), as shown in [7.8,](#page-94-2) or the specific API call. When a certificate is imported, the [X.509 Provider](#page-9-3) validates the certificate or the [certi](#page-8-13)[fication paths](#page-8-13) with the corresponding [PKI](#page-7-2). Additionally, the [X.509 Provider](#page-9-3)

93 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[fication paths](#page-8-13), or full [certification paths](#page-8-13).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

provided, the global ones shall be used as default.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

updated. Either the [CSR](#page-6-7) was not returned or was not processed.

is done by the common name, as specified in [7.5.](#page-99-0)

[X.509 Provider](#page-9-3) distinguishes three states of a [CSR](#page-6-7):

processing was not started yet.

*[CRYPTO\\_02306\)](#page-25-1)*

the processing.

<span id="page-92-0"></span>**7.4.3.2 Using Certificates**

checks if all [Distinguished names](#page-8-14) and [X.509](#page-8-5) Extensions are matching the preconfigured meta-information (global information) or specified ones (local information). Specific meta-information is provided by the application or [Functional Cluster](#page-8-0) via the interface call. If no specific meta-information is provided, the global ones are used as default. Importing can be done either via a file, which is stored on the system, or as an [ASN.1](#page-6-9) encoded information directly. If an internal error occurred or the internal

<span id="page-93-0"></span>**[SWS\_CRYPT\_20602]**{DRAFT} **Exporting** dThe [X.509 Provider](#page-9-3) exports a certificate, a bundle of certificates, a part of a [certification path](#page-8-13), or a full [certi](#page-8-13)[fication path](#page-8-13). The private key of the corresponding export is not included in the

The export is done in [ASN.1](#page-6-9) encoding according to [X.509](#page-8-5) standard. The application or [Functional Cluster](#page-8-0) can define the certificate format, such as [BER](#page-6-10), [DER](#page-6-11), or [PEM](#page-7-17), and specify if the export shall be stored as file or provided directly. The used meta-information, [Distinguished name](#page-8-14) and [X.509](#page-8-5) Extension, ca be provided locally during the export, or provided globally, as configured. However, the local ones will overwrite the global ones. If no meta-information is given, the global ones are used as default. Revoked certificated are not exported. In this case or the exporting cannot be done, either an internal error occurred or the internal policy prohibits it, the caller will

<span id="page-93-1"></span>**[SWS\_CRYPT\_20603]**{DRAFT} **Getting or Querying** dWhen an application or a [Functional Cluster](#page-8-0) needs a specific certificate, it can either use a configured one (this is provided via the [CryptoCertificateInterface](#page-335-1) ) or can get a certificate via the [X.509 Provider](#page-9-3) mechanism. If the user knows, which certificate it wnts to access, it can do this by providing the direct handle or the [COUID](#page-6-4). However, it occurs that the user does not know exactly which certificate is needed. Therefore, the [X.509](#page-9-3) [Provider](#page-9-3) allows to query the certificate. The application or [Functional Cluster](#page-8-0) then can provide either certificate information, such as [certificate serial num](#page-8-15)[ber](#page-8-15) or issuer, the meta-information, part of the meta-information, the environment the certificate is used for (e.g., [IPsec](#page-7-18) or [TLS](#page-7-19)), or provide parts of the [certification](#page-8-13) [path](#page-8-13). In this case the [X.509 Provider](#page-9-3) provides a list of all matching certificates [ara::crypto::x509::BasicCertInfo](#page-248-5) or an error, when no matching certificate was found or the caller has not the corresponding access rights for the found certifi-

<span id="page-93-2"></span>**[SWS\_CRYPT\_40912]**{DRAFT} **Querying with wildcards** dWhen an instance of class [ara::crypto::x509::X509DN](#page-250-5) is created all attributes of this instance shall be none-initialized. None-initialized attributes shall serve as wildcards.c*[\(RS\\_CRYPTO\\_-](#page-25-1)*

<span id="page-93-3"></span>**[SWS\_CRYPT\_40913]**{DRAFT} **Sets of certificates** dThe function [ara::crypto::](#page-270-2) [x509::X509Provider::FindCertByDn](#page-270-2) shall provide a set of all certificates that match the attributes of parameter subjectDn. The function findCertByDn shall ignore none-initialized attributes of parameter subjectDn for the search for certificates.c*[\(RS\\_-](#page-25-1)*

94 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

policy prohibits the importing, the caller will be informed by an error.

export.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

be informed by an error.

cates.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*[02306\)](#page-25-1)*

*[CRYPTO\\_02306\)](#page-25-1)*

Identifiable

«atpSplitable»

PortInterface

CryptoInterface

ARElement AtpBlueprint AtpBlueprintable AtpType

«atpSplitable»

+keySlot 0..\*

Figure [7.8](#page-94-2) shows the model elements that are relevant for the deployment of certifi-

ApplicationDesign

Deployment

«isOfType»

CryptoCertificateToCryptoKeySlotMapping

**Figure 7.8: Certificate deployment**

<span id="page-94-0"></span>**[SWS\_CRYPT\_20611]**{DRAFT} **Validation of [certification path](#page-8-13)** dWhen a certificate is installed, the whole certificate chain must be validated based on the whole tree path up to the root certificate (e.g., vehicle root) by [ara::crypto::x509::](#page-265-2) [X509Provider::CheckCertStatus](#page-265-2), [ara::crypto::x509::X509Provider::](#page-266-3) [CheckCertStatus](#page-266-3), [ara::crypto::x509::X509Provider::CountCertsIn-](#page-267-2)[Chain](#page-267-2), [ara::crypto::x509::X509Provider::ParseCertChain](#page-273-2), [ara::](#page-274-2) [crypto::x509::X509Provider::ParseCertChain](#page-274-2), [ara::crypto::x509::](#page-276-4) [X509Provider::VerifyCertChain](#page-276-4). Only certificates, which are not root certifi-

Root certificates are not checked, because these are the trust anchors of the system. Because root certificates play this special role, root certificate shall be stored in a tamper proof manner to avoid malicious manipulation. How this is done is not part of

<span id="page-94-1"></span>**[SWS\_CRYPT\_20612]**{DRAFT} dSupporting a full certificate life-cycle, the [FC](#page-7-0) [Crypto](#page-7-0) provides functionality to generate certificate signing request, where the needed encoding (i.e., [DER](#page-6-11) or [PEM](#page-7-17)) can be specified and the correct setting is ensured. The [CryptoAPI](#page-8-1) provides this interface for CSR generation. Additionally, the [CryptoAPI](#page-8-1) offers the specific interfaces to generate certificates and certificate chains,

The [PKI](#page-7-2) contains the certificates of the vehicle side, i.e. all certificates or artifacts that are part of the vehicle. It is structured based on functions on the [CA](#page-6-8) level (level 2) and

95 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

which can then be used by other protocols, i.e., [IKE](#page-7-20).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-94-2"></span>AbstractExecutionContext Process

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

UploadableDeploymentElement CryptoCertificateToPortPrototypeMapping + writeAccess: Boolean [0..1]

cates, are checked.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

+cryptoCertificate 0..1

«instanceRef»

this standard.

+portPrototype 0..1

> CryptoKeySlot + allocateShadowCopy: Boolean [0..1] + cryptoAlgId: String [0..1]

+requiredInterface 0..1

{redefines atpType}

+ cryptoObjectType: CryptoObjectTypeEnum [0..1] + slotCapacity: PositiveInteger [0..1] + slotType: CryptoKeySlotTypeEnum [0..1]

+certificateToKeySlotMapping 0..\*

«atpSplitable»

+cryptoKeySlot 0..2

cates.

AUTOSAR AP R23-11

Identifiable CryptoProvider

NonOsModuleInstantiation CryptoModuleInstantiation

+cryptoProvider 0..\*

«atpSplitable»

on distributed issuers on the Sub-CA level (level 3). The top level is defined by the vehicle root certificate, which is provided by every OEM and serves as a trust anchor. Also [X.509 Provider](#page-9-3) may keep root certificates of 3rd party trusted [CAs](#page-6-8) in order to

<span id="page-95-0"></span>**[SWS\_CRYPT\_20613]**{DRAFT} dThe [FC Crypto](#page-7-0) allows to encode and decode [ASN.1](#page-6-9)-based standard formats (like [\[41,](#page-12-12) PKCS#8], [\[42,](#page-12-13) PKCS#12]), as specified in [\[43,](#page-12-14) X.680], [\[44,](#page-12-15) X.682], and [\[45,](#page-13-1) X.683]. The [CryptoAPI](#page-8-1) allows an application or

<span id="page-95-1"></span>**[SWS\_CRYPT\_20614]**{DRAFT} dThe [CryptoAPI](#page-8-1) provide all required [X.509](#page-8-5) functionality related with access to the certification target private key (used for signature of own certificate request, via top-level context interface). The target private key can have a type different from signature (e.g., decryption or key-agreement). This is specified by the connection between [CryptoCertificate](#page-335-2) and [CryptoKeySlot](#page-336-0). This connection is done by a mapping.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)* The mapping is provided by

<span id="page-95-2"></span>**[SWS\_CRYPT\_20615]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall verify self-signed certificates besides [PKI](#page-7-2) based signatures. The [CryptoAPI](#page-8-1) provides methods to specify the certificate and the used cryptographic algorithm. Based on the algorithm the [X.-](#page-9-3) [509 Provider](#page-9-3) compares the given signature with the calculated one. If both are matching, the certificate is valid. Otherwise, the [X.509 Provider](#page-9-3) will return an er-

<span id="page-95-3"></span>**[SWS\_CRYPT\_20616]**{DRAFT} dThe access to the [PKI](#page-7-2)-client's private key shall be used only internally and indirectly via the [X.509 Provider](#page-9-3) interface. The private key

<span id="page-95-4"></span>**[SWS\_CRYPT\_20617]**{DRAFT} d[X.509 Provider](#page-9-3) is using the base cryptographic functions provided by the [Crypto Provider](#page-8-4). [CryptoAPI](#page-8-1) provides related functions to store, retrieve, enumerate, verify, and use the information stored in the certificates.c

<span id="page-95-5"></span>**[SWS\_CRYPT\_20618]**{DRAFT} dIn the [CryptoAPI](#page-8-1) context, the certificate store is protected from unauthorized access and tampering. This can be done by cryptographic mechanism, such as providing an [MAC](#page-7-6), or by storing the certificates in a secure storage,

<span id="page-95-6"></span>**[SWS\_CRYPT\_20619]**{DRAFT} dDuring the initialization of the FC Crypto, all needed steps for service instantiation is done. This includes importing a root [CA](#page-6-8) public key, setting up the [certification path](#page-8-13) with all public keys along the path, checking the revocation status of certificates, updating the X.509 Provider internal management structure with certificate status, and the certificate ecosystem.c*[\(RS\\_CRYPTO\\_-](#page-25-1)*

96 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[Functional Cluster](#page-8-0) to select the encoding.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

[CryptoCertificateToCryptoKeySlotMapping](#page-336-1) as shown in [7.8.](#page-94-2)

will never leave the boundary of the [FC Crypto](#page-7-0).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

communicate with external service providers.

ror.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*[02306\)](#page-25-1)*

such as a [TPM](#page-8-16).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-96-0"></span>**7.4.3.3 Revocation of certificates**

export, and manage these lists.

the revoked data.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

[Provider](#page-9-3).

[toAPI](#page-8-1).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

The [X.509 Provider](#page-9-3) supports the revocation of certificates. This is done by using standard mechanism, such as certificate revocation lists ([CRLs](#page-6-3)) and certificate trust lists ([CTLs](#page-6-12)). The [X.509 Provider](#page-9-3) is the organizational part of the [FC Crypto](#page-7-0), which handles and stores during run-time these [CRLs](#page-6-3) and [CTLs](#page-6-12). The [CryptoAPI](#page-8-1) provides interfaces, which allow application and [Functional Clusters](#page-8-0) to import,

<span id="page-96-1"></span>**[SWS\_CRYPT\_20901]**{DRAFT} **[CRL](#page-6-3) and [CTL](#page-6-12) usage** dThe [X.509 Provider](#page-9-3) shall support [CRL](#page-6-3) and [CTL](#page-6-12). The format of [CRL](#page-6-3) and [CTL](#page-6-12) are defined in [\[35,](#page-12-6) RFC 5280], [\[46,](#page-13-2) RFC 6518], [\[47,](#page-13-3) RFC 8398], and [\[48,](#page-13-4) RFC 8399] and is not part of this standard. The [X.509 Provider](#page-9-3) can store the CRL and the CTL in an own internal used structure. However, the [X.509 Provider](#page-9-3) can also use the provided information to update the corresponding elements. The update can be either the deletion of the element or

[CRL](#page-6-3) is a list of digital certificates that have been revoked before their expiration date was reached. This list contains all the serial numbers of the revoked certificates and

<span id="page-96-2"></span>**[SWS\_CRYPT\_20902]**{DRAFT} dGiven in [\[35\]](#page-12-6) the [CRL](#page-6-3) can contain two different states:

1. Offline: An application or [Functional Cluster](#page-8-0) provides a [CRL](#page-6-3) to the [X.509](#page-9-3)

2. Online: [X.509 Provider](#page-9-3) opens a secure channel to a backend system. After a successful established connection, the [X.509 Provider](#page-9-3) gets the matching [CRL](#page-6-3). The location of the specific backend system can either configured or pro-

<span id="page-96-3"></span>**[SWS\_CRYPT\_20903]**{DRAFT} **Import** dThe [X.509 Provider](#page-9-3) allows to import [ara::crypto::x509::X509Provider::ImportCrl](#page-272-3) and update the [CRL](#page-6-3). These [CRL](#page-6-3) can be either stored in the [X.509 Provider](#page-9-3) separately or in combination with the certificate. The application or [Functional Cluster](#page-8-0) can call the interface [ara::](#page-272-3) [crypto::x509::X509Provider::ImportCrl](#page-272-3), which is provided by the [Cryp-](#page-8-1)

<span id="page-96-4"></span>**[SWS\_CRYPT\_20904]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall support the online

<span id="page-96-5"></span>**[SWS\_CRYPT\_20905]**{DRAFT} **Verify** dThe function [ara::crypto::x509::](#page-276-5) [X509Provider::VerifyCert](#page-276-5) shall verify if a certificate is valid. Therefore, the [X.509 Provider](#page-9-3) checks additionally if a certificate was revoked, The revocation of

97 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

setting a mark that the element was revoked.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

1. Revoked: certificates that are irreversibly revoked.

[CryptoAPI](#page-8-1) shall provide two ways to get [CRL](#page-6-3):

2. Hold: certificates that are marked as temporally invalid.

vided via an application or [Functional Cluster](#page-8-0).

mode to get and update [CRL](#page-6-3).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

the certificate is given via the [CRL](#page-6-3). This check can either be done via a call by an application or [Functional Cluster](#page-8-0) (offline mode) or via a connection to a backend

• In offline mode: An application or [Functional Cluster](#page-8-0) provides the [CRL](#page-6-3) to the [X.509 Provider](#page-9-3) via an interface, which is exposed by the CryptoAPI.

• in online mode: The [X.509 Provider](#page-9-3) uses a provided location to get the [CRL](#page-6-3).

The location was provided by configuration or given in the interface call.

In both cases, the [X.509 Provider](#page-9-3) uses the [CRL](#page-6-3) to check if one of the internal stored certificate is listed. Is a certificate listed the [X.509 Provider](#page-9-3) revokes the certificate

<span id="page-97-3"></span>**[SWS\_CRYPT\_40994]**{DRAFT} dThe function [ara::crypto::x509::](#page-276-5) [X509Provider::VerifyCert](#page-276-5) shall check validity of the provided certificate against the provided root certificate according to [\[35,](#page-12-6) RFC 5280] including CRL

• [kExpired](#page-285-3), if the end validity of the provided certificate lies in the past.

• [kFuture](#page-285-4), if the start validity of the provided certificate lies in the future.

• [kInvalid](#page-285-5), if the signature of the provided certificate cannot be verified by the

• [kNotAvailable](#page-285-6), if the provided root certificate is not referenced from the pro-

<span id="page-97-1"></span>**[SWS\_CRYPT\_40992]**{DRAFT} dCRL If the provided certificate is found on one of the certificate revocation lists available to FC Crypto, [ara::crypto::x509::](#page-276-5) [X509Provider::VerifyCert](#page-276-5) shall stop further processing and return [kRevoked](#page-285-7).c

<span id="page-97-2"></span>**[SWS\_CRYPT\_40993]**{DRAFT} dCertificate chain verification The function [ara::](#page-276-4) [crypto::x509::X509Provider::VerifyCertChain](#page-276-4) shall check validity of the provided certificate chain according to [\[35,](#page-12-6) RFC 5280] including CRL verification. The

• [kExpired](#page-285-3), if the end validity of any of the provided certificates lies in the past.

• [kFuture](#page-285-4), if the start validity of any of the provided certificates lies in the future.

• [kInvalid](#page-285-5), if the signature of any of the provided certificates cannot be verified

<span id="page-97-0"></span>**[SWS\_CRYPT\_20906]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall support the standard protocol, [ara::crypto::x509::OcspResponse](#page-249-4) (as defined in [\[33,](#page-12-4) RFC 6960]) and

98 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

verification. The function shall stop further processing and return

(online mode):

internally.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

provided root certificate.

vided certificate to verify.

function shall stop further processing and return

by the referenced intermediate/root certificate.

• [kNotAvailable](#page-285-6), if the certificate chain is broken.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

[OCSP](#page-7-9) Stapling (as defined in [\[49,](#page-13-5) RFC 6066], [\[50,](#page-13-6) RFC 6961], and [\[51,](#page-13-7) RFC 8446]), to check if a certificate is revoked. [OCSP](#page-7-9) is an alternative to [CRLs](#page-6-3).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-98-0"></span>**[SWS\_CRYPT\_20907]**{DRAFT} dThe [CryptoAPI](#page-8-1) provides methods [ara::](#page-268-3) [crypto::x509::X509Provider::CreateOcspRequest](#page-268-3), [ara::crypto::](#page-269-2) [x509::X509Provider::CreateOcspRequest](#page-269-2) to generate an [ara::crypto::](#page-249-5) [x509::OcspRequest](#page-249-5) request, which is defined in [\[33,](#page-12-4) RFC 6960]. The method can

<span id="page-98-1"></span>**[SWS\_CRYPT\_20908]**{DRAFT} dThe [X.509 Provider](#page-9-3) shall support request gener-

<span id="page-98-2"></span>**[SWS\_CRYPT\_20909]**{DRAFT} **Signalization of revoked certificate by application or functional cluster** dDedicated applications are allowed to inform the X.509 Provider of a misuse or of the invalidity of certificates. The [X.509 Provider](#page-9-3) stores this information by revoking internally the specified certificate. This can either be done in the internal structure where certificates are stored or by updating the stored revocation list. When the X.509 Provider generates a CRL, it uses its internal information.c

<span id="page-98-3"></span>**[SWS\_CRYPT\_20910]**{DRAFT} **Internal signalization of revoked certificate** dThe X.509 Provider shall mark certificates in its internal structure or update the stored revocation list as revoked, when the X.509 Provider recognizes that a certificate is not valid anymore and thus shall be revoked. This can occur during [certification](#page-8-13)

<span id="page-98-4"></span>**[SWS\_CRYPT\_40972]**{DRAFT} **Configuration Options** dThe FC Crypto shall provide two configuration options. A configuration field contains either the URL or the identifier to specify either the URL for the backend (local / stack usage) or the required service

<span id="page-98-5"></span>**[SWS\_CRYPT\_40973]**{DRAFT} dThe FC Crypto shall report an error by calling the online functions if the configuration is empty, not performed or the configuration parameter is not a matching combination. This allows the application to react on the

<span id="page-98-6"></span>**[SWS\_CRYPT\_40974]**{DRAFT} dThe FC Crypto shall handle the additional behavior to send or request OCSP tickets via the configured mechanism.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-98-7"></span>**[SWS\_CRYPT\_40975]**{DRAFT} dThe FC Crypto shall inform the application via an return value that the CRL was updated via configured mechanism.c*[\(RS\\_CRYPTO\\_-](#page-25-1)*

<span id="page-98-8"></span>**[SWS\_CRYPT\_40976]**{DRAFT} dThe FC Crypto shall inform the application via an return value, that the online information was sent to the configured mechanism.c*[\(RS\\_-](#page-25-1)*

<span id="page-98-9"></span>**[SWS\_CRYPT\_40977]**{DRAFT} dThe FC Crypto shall inform the application via an return value, that the validity of a given certificate was checked online via the configured

99 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[path](#page-8-13) validation or verification of a certificate.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

be used by an application or [Functional Cluster](#page-8-0).c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

ation for the revocation of certificates.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

interface.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*[02306\)](#page-25-1)*

*[CRYPTO\\_02306\)](#page-25-1)*

existing problem.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

mechanism.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-99-1"></span>**[SWS\_CRYPT\_40978]**{DRAFT} dThe FC Crypto shall provide a mechanism, which is used via the calling user (FC Crypto itself or application), allowing to get the last

<span id="page-99-2"></span>**[SWS\_CRYPT\_40979]**{DRAFT} dThe FC Crypto shall update the internal state of a certificate, if the certificate was invalidated via a given OCSP ticket and if the certificate

<span id="page-99-3"></span>**[SWS\_CRYPT\_40980]**{DRAFT} dThe FC Crypto shall point to the successor of an invalidated certificate, if the OCSP ticket provides a successor.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

[Crypto Providers](#page-8-4) transforms the specific needed algorithm, which was configured during integration phase, into the by [FC Crypto](#page-7-0) provided vendor specific algorithm. Supporting this decoupling of configuration from instantiation and enabling the support of future upcoming cryptographic algorithm, this specification does not provide a concrete list of cryptographic algorithms' identifiers and does not suppose usage of numerical identifiers. Instead of this, the vendor shall provide string names of supported

• They are used as parameters by interface functions of a [Crypto Provider](#page-8-4).

• The [Crypto Provider](#page-8-4) interprets the string names and matches it to the algo-

<span id="page-99-4"></span>**[SWS\_CRYPT\_03910]**{DRAFT} **Configuration format for cryptographic algorithms** dThe string names to identify cryptographic algorithms shall satisfy the following

2. The string names contain up to 6 delimiters for cryptographic algorithm definition.

3. The string names is case insensitive. Thus, all comparisons of the identifiers shall

4. The string names to identify cryptographic algorithms shall satisfy the following

100 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

"{TargetTransformation(Mode)} / {SupportingAlgorithms} / {Encoding&Padding}"

is handled via the internal certificates management.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-99-0"></span>**7.5 Cryptographic Primitives Naming Convention**

• They serve as identifiers to cryptographic algorithms.

1. The string names contains only Latin alphanumeric characters.

received OCSP ticket.c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

algorithms in accompanying documentation.

The string names are used for the following:

be always case insensitive.

structures:

where

rules:

rithm, which is provided by [FC Crypto](#page-7-0).

• "{TargetTransformation(Mode)}" – a specifier of target transformation: for complex transformations it is a mode name, but for fully-defined

• "{SupportingAlgorithms}" – a specifier of basic cryptographic algo-

• "{Encoding&Padding}" – a specifier of encoding and/or padding method. It can support following predefined name (equal to empty speci-

• '/' – separator between main components of the whole algorithm specification.

• '\_' – separator instead of general separation characters (e.g.: ' ', '.', ':', '-', '') in original name of standard. This delimiter can be applied

• '-' – separator between a base algorithm name and its precise specifiers that

• '+' – separator between a few base algorithms' specifications for a cascade

• ',' – separator between a few base algorithms' specifications for a case if the

• '.' – separator between a common name of a standard and its specific part or

Examples of well-known algorithm names: "ECDSA-256", "ECDH-256", "AES-128", "Camellia-256", "3DES-168", "ChaCha20", "GOST28147\_89",

Examples of well-known modes names: "ECB", "OFB", "CFB", "CBC",

Examples of the encoding and padding names: "ANSI\_X923", "ISO10126",

101 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

"PCBC", "CTR", "HMAC", "CBC\_MAC", "OMAC1", "OMAC2", "VMAC", "Poly1305", "CCM", "GCM", "OCB", "CWC", "EAX", "KDF1", "KDF2",

"PKCS7", "ISO\_IEC7816\_4", "PKCS1.v1\_5", "OAEP", "OAEPplus",

"SAEP", "SAEPplus", "PSS", "EME", "EMSA".

Examples of fully defined transformations:

whole algorithm is based on a few types of basic transformations.

its version that precises a specification of concrete transformation.

"SHA1", "SHA2-256", "GOSTR3410.94", "GOSTR3410.2001",

**–** "Zero" – a default encoding & padding method: if data are already aligned to the block boundary then it doesn't add anything, but if they are not aligned then applies a padding by '\0' bytes up to the block

algorithms it is just their name.

fication):

Allowed delimiters:

boundary.

transformation definition.

c*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

"GOSTR3410.2012-512".

"KDF3", "MGF1".

between two digits or two letters only!

define key-length or block-length in bits.

rithm(s) including key length andor block length.

• "ECDSA-384" means ECDSA signature algorithm with private key-length 384

• "ECDH-512" means ECDH key agreement algorithm with private key-length 512

• "CTRAES-256" means a CTR-mode stream cipher based on AES algorithm with

• "CBCAES-192+Camellia-192/PKCS7" means CBC-mode cipher based on cascade application of AES-192 and Camellia-192 with padding of last block ac-

If an algorithm support a few variable length parameters then they shall be specified in

key, IO-block or output digest, IV or input block (e.g.: "Kalyna-512-256" means

If a transformation is based on a few basic cryptographic algorithms then they shall be specified in an order corresponding to the level of their application (see example below

• "SIG" – signature primitive (e.g., "SIGRSA-2048,SHA-

• "VER" – verification primitive (e.g., "VERRSA-2048,SHA-

• "ENC" – encryption primitive (e.g., "ENCRSA-2048,MGF1,SHA-160PKCS1.v1\_5,EME", "ENCRSA-4096,MGF1,SHA2-256OAEP,EME")

• "DEC" – decryption primitive (e.g., "DECRSA-2048,MGF1,SHA-160PKCS1.v1\_5,EME", "DECRSA-4096,MGF1,SHA2-256OAEP,EME")

• "KEM" – Key Encapsulation Mechanism (e.g., "KEM/RSA-2048,AES-

A supplier should strive to use shortest names of algorithms, sufficient for their unam-

102 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

• "HMACSHA-256" means HMAC based on SHA-256.

Following Mode specifications can be used for RSA-based algorithms:

block cipher Kalina with 512-bit key and 256-bit block).

bit.

bit.

following order:

for RSA).

key-length 256 bit.

cording to PKCS#7.

160PKCS1.v1\_5,EMSA")

160PKCS1.v1\_5,EMSA")

128,KDF3,SHA-256")

biguous identification.

<span id="page-102-0"></span>**8 API specification**

*Kind:* class

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* class

*Symbol:* CryptoContext

<span id="page-102-7"></span>*Symbol:* BlockService *Base class:* ExtensionService

**Service** d

**Context** d

*Symbol:* AuthCipherCtx *Base class:* CryptoContext

**pherCtx** d

<span id="page-102-1"></span>**8.1 C++ language binding Crypto Provider**

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h"

*Header file:* #include "ara/crypto/cryp/block\_service.h" *Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Header file:* #include "ara/crypto/cryp/crypto\_context.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Syntax:* class AuthCipherCtx : public CryptoContext {...};

*Syntax:* class BlockService : public ExtensionService {...};

*Description:* Extension meta-information service for block cipher contexts.

*Description:* Generalized Authenticated Cipher Context interface. Methods of the derived interface

<span id="page-102-4"></span>**[SWS\_CRYPT\_29030]**{DRAFT} **Definition of API class ara::crypto::cryp::Block**

<span id="page-102-2"></span>**[SWS\_CRYPT\_20400]**{DRAFT} **Definition of API class ara::crypto::cryp::Crypto**

<span id="page-102-5"></span>5

103 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-102-6"></span>BufferedDigest are used for authentication of associated public data. Methods of the derived interface StreamCipherCtx are used for encryption/decryption and authentication of confidential part of message. The data processing must be executed in following order: Call one of the Start() methods. Process all associated public data via calls of Update() methods. Process the confidential part of the message via calls of ProcessBlocks(), ProcessBytes() (and optionally FinishBytes()) methods. Call the Finish() method due to finalize the authentication code calculation (and get it optionally). Copy of the calculated MAC may be extracted (by GetDigest()) or compared internally (by Compare()). Receiver side should not use decrypted data before finishing of the whole decryption and authentication process! I.e. decrypted data can be used only after successful MAC verification!

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

<span id="page-102-3"></span>**[SWS\_CRYPT\_20100]**{DRAFT} **Definition of API class ara::crypto::cryp::AuthCi-**

4

*Description:* A common interface of a mutable cryptographic context, i.e. that is not binded to a single crypto

<span id="page-103-0"></span>**[SWS\_CRYPT\_20500]**{DRAFT} **Definition of API class ara::crypto::cryp::Crypto**

*Description:* A common interface for all cryptograhic objects recognizable by the Crypto Provider. This

<span id="page-103-1"></span>**[SWS\_CRYPT\_20600]**{DRAFT} **Definition of API class ara::crypto::cryp::Crypto**

*Description:* Common interface for identification of all Crypto Primitives and their keys & parameters.

*Description:* Crypto Provider is a "factory" interface of all supported Crypto Primitives and a "trusted

104 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-103-3"></span>environmet" for internal communications between them. All Crypto Primitives should have an actual reference to their parent Crypto Provider. A Crypto Provider can be destroyed only after destroying of all its daughterly Crypto Primitives. Each method of this interface that creates a Crypto Primitive instance is non-constant, because any such creation increases a references

<span id="page-103-2"></span>**[SWS\_CRYPT\_20700]**{DRAFT} **Definition of API class ara::crypto::cryp::Crypto**

<span id="page-103-4"></span>interface (or any its derivative) represents a non-mutable (after completion) object loadable to a

*Syntax:* class CryptoContext {...};

object.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Syntax:* class CryptoObject {...};

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Syntax:* class CryptoPrimitiveId {...};

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h"

counter of the Crypto Primitive.

c*[\(RS\\_CRYPTO\\_02305,](#page-25-0) [RS\\_CRYPTO\\_02307,](#page-26-2) [RS\\_CRYPTO\\_02401\)](#page-27-1)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Syntax:* class CryptoProvider {...};

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

<span id="page-103-5"></span>temporary transformation context.

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* class

*Symbol:* CryptoProvider

*Symbol:* CryptoPrimitiveId

**PrimitiveId** d

**Provider** d

*Symbol:* CryptoObject

**Object** d

<span id="page-104-3"></span>**[SWS\_CRYPT\_29020]**{DRAFT} **Definition of API class ara::crypto::cryp::Crypto**

<span id="page-104-0"></span>**[SWS\_CRYPT\_20800]**{DRAFT} **Definition of API class**

<span id="page-104-2"></span>**[SWS\_CRYPT\_29010]**{DRAFT} **Definition of API class ara::crypto::cryp::Digest**

<span id="page-104-1"></span>**[SWS\_CRYPT\_21000]**{DRAFT} **Definition of API class**

5

105 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Service** d

*Kind:* class

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* class

<span id="page-104-6"></span>*Symbol:* DigestService *Base class:* BlockService

**Service** d

<span id="page-104-4"></span>*Symbol:* CryptoService *Base class:* ExtensionService

*Header file:* #include "ara/crypto/cryp/crypto\_service.h"

*Syntax:* class CryptoService : public ExtensionService {...};

*Syntax:* class DecryptorPrivateCtx : public CryptoContext {...};

*Syntax:* class DigestService : public BlockService {...}; *Description:* Extension meta-information service for digest producing contexts.

*Description:* Extension meta-information service for cryptographic contexts.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

**ara::crypto::cryp::DecryptorPrivateCtx** d

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

<span id="page-104-5"></span>*Symbol:* DecryptorPrivateCtx *Base class:* CryptoContext

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h"

*Description:* Asymmetric Decryption Private key Context interface.

*Header file:* #include "ara/crypto/cryp/digest\_service.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

**ara::crypto::cryp::EncryptorPublicCtx** d

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h"

<span id="page-105-4"></span>4

<span id="page-105-2"></span>**[SWS\_CRYPT\_29040]**{DRAFT} **Definition of API class**

<span id="page-105-1"></span>**[SWS\_CRYPT\_21100]**{DRAFT} **Definition of API class ara::crypto::cryp::Hash**

<span id="page-105-0"></span>**[SWS\_CRYPT\_21300]**{DRAFT} **Definition of API class ara::crypto::cryp::Key**

106 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* class KeyAgreementPrivateCtx : public CryptoContext {...}; *Description:* Key Agreement Private key Context interface (Diffie Hellman or conceptually similar).

*Syntax:* class EncryptorPublicCtx : public CryptoContext {...};

*Description:* Asymmetric Encryption Public key Context interface.

*Header file:* #include "ara/crypto/cryp/extension\_service.h"

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h"

*Syntax:* class HashFunctionCtx : public CryptoContext {...};

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* KeyAgreementPrivateCtx

*Scope:* namespace ara::crypto::cryp

**ara::crypto::cryp::ExtensionService** d

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Syntax:* class ExtensionService {...}; *Description:* Basic meta-information service for all contexts.

*Symbol:* EncryptorPublicCtx *Base class:* CryptoContext

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

**AgreementPrivateCtx** d

*Kind:* class

c*[\(RS\\_CRYPTO\\_02104\)](#page-21-2)*

<span id="page-105-5"></span>*Base class:* CryptoContext

<span id="page-105-3"></span>*Symbol:* HashFunctionCtx *Base class:* CryptoContext

*Description:* Hash function interface.

**FunctionCtx** d

<span id="page-105-6"></span>*Symbol:* ExtensionService

<span id="page-106-1"></span>**[SWS\_CRYPT\_21400]**{DRAFT} **Definition of API class ara::crypto::cryp::KeyDe-**

*Syntax:* class KeyDecapsulatorPrivateCtx : public CryptoContext {...}; *Description:* Asymmetric Key Encapsulation Mechanism (KEM) Private key Context interface.

*Syntax:* class KeyDerivationFunctionCtx : public CryptoContext {...};

*Syntax:* class KeyEncapsulatorPublicCtx : public CryptoContext {...}; *Description:* Asymmetric Key Encapsulation Mechanism (KEM) Public key Context interface.

<span id="page-106-3"></span>**[SWS\_CRYPT\_22100]**{DRAFT} **Definition of API class ara::crypto::cryp::Message**

<span id="page-106-5"></span>5

107 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-106-2"></span>**[SWS\_CRYPT\_21800]**{DRAFT} **Definition of API class ara::crypto::cryp::KeyEn-**

<span id="page-106-0"></span>**[SWS\_CRYPT\_21500]**{DRAFT} **Definition of API class ara::crypto::cryp::Key**

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h"

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h"

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h"

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* KeyDecapsulatorPrivateCtx

c*[\(RS\\_CRYPTO\\_02104,](#page-21-2) [RS\\_CRYPTO\\_02209\)](#page-24-3)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* KeyDerivationFunctionCtx

*Description:* Key Derivation Function interface.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* KeyEncapsulatorPublicCtx

c*[\(RS\\_CRYPTO\\_02104,](#page-21-2) [RS\\_CRYPTO\\_02209\)](#page-24-3)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

**capsulatorPrivateCtx** d

*Kind:* class

<span id="page-106-6"></span>*Base class:* CryptoContext

**DerivationFunctionCtx** d

*Kind:* class

c*[\(RS\\_CRYPTO\\_02103\)](#page-20-4)*

**capsulatorPublicCtx** d

*Kind:* class

**AuthnCodeCtx** d

*Kind:* class

*Base class:* CryptoContext

<span id="page-106-4"></span>*Base class:* CryptoContext

<span id="page-107-3"></span>4

<span id="page-107-1"></span>**[SWS\_CRYPT\_22200]**{DRAFT} **Definition of API class ara::crypto::cryp::MsgRe-**

*Syntax:* class MessageAuthnCodeCtx : public CryptoContext {...}; *Description:* Keyed Message Authentication Code Context interface definition (MAC/HMAC).

*Syntax:* class MsgRecoveryPublicCtx : public CryptoContext {...};

*Syntax:* class PrivateKey : public RestrictedUseObject {...};

*Description:* A public key context for asymmetric recovery of a short message and its signature verification

<span id="page-107-0"></span>**[SWS\_CRYPT\_22500]**{DRAFT} **Definition of API class ara::crypto::cryp::Private**

<span id="page-107-2"></span>**[SWS\_CRYPT\_22700]**{DRAFT} **Definition of API class ara::crypto::cryp::Public**

<span id="page-107-6"></span>5

108 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Block(...)) then the input message-block is violated.

<span id="page-107-4"></span>(RSA-like). Restricted groups of trusted subscribers can use this primitive for simultaneous provisioning of confidentiality, authenticity and non-repudiation of short messages, if the public key is generated appropriately and kept in secret. If (0 == BlockCryptor::Process

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* MsgRecoveryPublicCtx

c*[\(RS\\_CRYPTO\\_02202,](#page-23-3) [RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Header file:* #include "ara/crypto/cryp/cryobj/private\_key.h"

*Description:* Generalized Asymmetric Private Key interface.

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

c*[\(RS\\_CRYPTO\\_02002,](#page-18-3) [RS\\_CRYPTO\\_02403\)](#page-27-3)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Scope:* namespace ara::crypto::cryp *Symbol:* MessageAuthnCodeCtx

*Base class:* CryptoContext

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

*Kind:* class

*Kind:* class

<span id="page-107-5"></span>*Symbol:* PrivateKey

*Kind:* class

*Symbol:* PublicKey

*Base class:* RestrictedUseObject

*Base class:* CryptoContext

**coveryPublicCtx** d

**Key** d

**Key** d

4

<span id="page-108-2"></span>**[SWS\_CRYPT\_22900]**{DRAFT} **Definition of API class ara::crypto::cryp::Random**

<span id="page-108-1"></span>**[SWS\_CRYPT\_24800]**{DRAFT} **Definition of API class**

<span id="page-108-0"></span>**[SWS\_CRYPT\_23000]**{DRAFT} **Definition of API class ara::crypto::cryp::Secret**

<span id="page-108-5"></span>5

109 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* class PublicKey : public RestrictedUseObject {...};

*Syntax:* class RandomGeneratorCtx : public CryptoContext {...};

*Syntax:* class RestrictedUseObject : public CryptoObject {...}; *Description:* A common interface for all objects supporting the usage restriction.

*Syntax:* class SecretSeed : public RestrictedUseObject {...};

*Base class:* RestrictedUseObject

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Kind:* class

*Symbol:* SecretSeed

*Base class:* RestrictedUseObject

**Seed** d

**GeneratorCtx** d

*Description:* General Asymmetric Public Key interface.

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h"

*Description:* Interface of Random Number Generator Context.

*Header file:* #include "ara/crypto/cryp/cryobj/restricted\_use\_object.h"

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

<span id="page-108-3"></span>*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* RandomGeneratorCtx *Base class:* CryptoContext

**ara::crypto::cryp::RestrictedUseObject** d

<span id="page-108-4"></span>*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* RestrictedUseObject *Base class:* CryptoObject

4 *Description:* Secret Seed object interface. This object contains a raw bit sequence of specific length (without

<span id="page-109-0"></span>**[SWS\_CRYPT\_23200]**{DRAFT} **Definition of API class ara::crypto::cryp::SigEn-**

output/salt block-length.

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h"

*Syntax:* class SigEncodePrivateCtx : public CryptoContext {...};

<span id="page-109-5"></span>key is generated appropriately and kept in secret.

*Syntax:* class SignatureService : public ExtensionService {...};

*Description:* Extension meta-information service for signature contexts.

*Syntax:* class Signature : public CryptoObject {...};

*Description:* A private key context for asymmetric signature calculation and short message encoding

<span id="page-109-2"></span>**[SWS\_CRYPT\_29000]**{DRAFT} **Definition of API class**

<span id="page-109-1"></span>**[SWS\_CRYPT\_23300]**{DRAFT} **Definition of API class**

<span id="page-109-3"></span>5

110 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* SigEncodePrivateCtx *Base class:* CryptoContext

c*[\(RS\\_CRYPTO\\_02202,](#page-23-3) [RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Header file:* #include "ara/crypto/cryp/signature\_service.h"

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

**ara::crypto::cryp::SignatureService** d

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* class

*Kind:* class

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* class

*Symbol:* Signature *Base class:* CryptoObject

*Symbol:* SignatureService *Base class:* ExtensionService

**ara::crypto::cryp::Signature** d

**codePrivateCtx** d

any filtering of allowed/disallowed values)! The secret seed value can be loaded only to a non-key input of a cryptographic transformation context (like IV/salt/nonce)! Bit length of the secret seed is specific to concret crypto algorithm and corresponds to maximum of its input/

<span id="page-109-4"></span>(RSA-like). Restricted groups of trusted subscribers can use this primitive for simultaneous provisioning of confidentiality, authenticity and non-repudiation of short messages, if the public

4 *Description:* Signature container interface This interface is applicable for keeping the Digital Signature, Hash

<span id="page-110-2"></span>**[SWS\_CRYPT\_23500]**{DRAFT} **Definition of API class ara::crypto::cryp::Signer**

<span id="page-110-0"></span>**[SWS\_CRYPT\_23600]**{DRAFT} **Definition of API class ara::crypto::cryp::Stream**

<span id="page-110-1"></span>**[SWS\_CRYPT\_23700]**{DRAFT} **Definition of API class**

111 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-110-5"></span>a call of CryptoObject::HasDependence()!

c*[\(RS\\_CRYPTO\\_02203,](#page-23-1) [RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_CRYPTO\\_02205\)](#page-23-0)*

*Syntax:* class SignerPrivateCtx : public CryptoContext {...};

*Syntax:* class StreamCipherCtx : public CryptoContext {...};

*Description:* Generalized Stream Cipher Context interface (it covers all modes of operation).

*Syntax:* class SymmetricBlockCipherCtx : public CryptoContext {...};

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Description:* Signature Private key Context interface.

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h"

**ara::crypto::cryp::SymmetricBlockCipherCtx** d

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* SymmetricBlockCipherCtx

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h"

*Description:* Interface of a Symmetric Block Cipher Context with padding.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

**PrivateCtx** d

*Kind:* class

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

<span id="page-110-3"></span>*Base class:* CryptoContext

<span id="page-110-4"></span>*Symbol:* StreamCipherCtx *Base class:* CryptoContext

**CipherCtx** d

*Symbol:* SignerPrivateCtx *Base class:* CryptoContext

Digest, (Hash-based) Message Authentication Code (MAC/HMAC). In case of a keyed signature (Digital Signature or MAC/HMAC) a COUID of the signature verification key can be obtained by

<span id="page-111-0"></span>**[SWS\_CRYPT\_23800]**{DRAFT} **Definition of API class**

<span id="page-111-1"></span>**[SWS\_CRYPT\_24000]**{DRAFT} **Definition of API class**

**ara::crypto::cryp::SymmetricKey** d

*Header file:* #include "ara/crypto/cryp/cryobj/symmetric\_key.h"

*Syntax:* class SymmetricKey : public RestrictedUseObject {...};

*Syntax:* class SymmetricKeyWrapperCtx : public CryptoContext {...};

*Syntax:* class VerifierPublicCtx : public CryptoContext {...};

*Description:* Context of a symmetric key wrap algorithm (for AES it should be compatible with RFC3394 or

<span id="page-111-2"></span>**[SWS\_CRYPT\_24100]**{DRAFT} **Definition of API class ara::crypto::cryp::Verifier**

112 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-111-3"></span>RFC5649). The public interface of this context is dedicated for raw key material wrapping/ unwrapping, i.e. without any meta-information assigned to the key material in source crypto object. But additionally this context type should support some "hidden" low-level methods suitable for whole crypto object exporting/importing. Key Wrapping of a whole crypto object (including associated meta-information) can be done by methods: ExportSecuredObject()

<span id="page-111-4"></span>and ImportSecuredObject(), but without compliance to RFC3394 or RFC5649.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02403\)](#page-27-3)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp *Symbol:* SymmetricKeyWrapperCtx

c*[\(RS\\_CRYPTO\\_02104,](#page-21-2) [RS\\_CRYPTO\\_02208\)](#page-24-2)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::cryp

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h"

*Description:* Signature Verification Public key Context interface.

**ara::crypto::cryp::SymmetricKeyWrapperCtx** d

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h"

*Kind:* class

*Kind:* class

**PublicCtx** d

*Kind:* class

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Symbol:* VerifierPublicCtx *Base class:* CryptoContext

*Base class:* CryptoContext

<span id="page-111-5"></span>*Symbol:* SymmetricKey *Base class:* RestrictedUseObject

*Description:* Symmetric Key interface.

is identical to calculated digest and current configuration of the

if the digest calculation was not finished by a call of the Finish()

if the provided "signature" object was produced by another crypto

context respectively; but false otherwise

the context up to next call Start(), therefore it can be verified again or extracted. This method can be implemented as "inline" after standartization of function ara::core::memcmp().

<span id="page-112-1"></span>**[SWS\_CRYPT\_20319]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Syntax:* virtual ara::core::Result< bool > Check (const [Signature](#page-109-3) &expected)

*Return value:* ara::core::Result< bool > true if value and meta-information of the provided "signature" object

method

primitive type *Description:* Check the calculated digest against an expected "signature" object. Entire digest value is kept in

<span id="page-112-0"></span>**[SWS\_CRYPT\_20102]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Syntax:* virtual [DigestService::Uptr](#page-220-4) GetDigestService () const noexcept=0;

<span id="page-112-2"></span>**[SWS\_CRYPT\_20316]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

<span id="page-112-3"></span>*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > Get Digest (std::size\_t offset=0) const noexcept=0; *Parameters (in):* offset position of the first byte of digest that should be placed to the output buffer 5

113 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* expected the signature object containing an expected digest value

**CipherCtx::Check** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6) *Symbol:* Check(const Signature &expected)

const noexcept=0;

ara::crypto::CryptoErrc::k ProcessingNotFinished

ara::crypto::CryptoErrc::k IncompatibleObject

c*[\(RS\\_CRYPTO\\_02203,](#page-23-1) [RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6) *Symbol:* GetDigest(std::size\_t offset=0)

**CipherCtx::GetDigestService** d

*Symbol:* GetDigestService()

*Return value:* DigestService::Uptr –

*Description:* Get DigestService instance.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

**CipherCtx::GetDigest** d

*Kind:* function

an output buffer storing the requested digest fragment or the full

if the digest calculation was not finished by a call of the Finish()

if the buffered digest belongs to a MAC/HMAC/AE/AEAD context

if the transformation direction of this context is configurable during

an initialization, but the context was not initialized yet

initialized by a key without kAllowSignature permission

Start(). Therefore, the digest can be re-checked or extracted at any time. If the offset is larger than the digest, an empty buffer shall be returned. This method can be implemented as "inline"

4

digest

method

*Description:* Retrieve the calculated digest. The entire digest value is kept in the context until the next call of

<span id="page-113-1"></span>**[SWS\_CRYPT\_21715]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

after standardization of function ara::core::memcpy().

*Syntax:* virtual ara::core::Result< CryptoTransform > GetTransformation ()

*Description:* Get the kind of transformation configured for this context: kEncrypt or kDecrypt.

<span id="page-113-2"></span>CryptoTransform

<span id="page-113-0"></span>**[SWS\_CRYPT\_20103]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Syntax:* virtual std::uint64\_t GetMaxAssociatedDataSize () const noexcept=0; *Return value:* std::uint64\_t maximal supported size of associated public data in bytes

114 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

**CipherCtx::GetTransformation** d

*Symbol:* GetTransformation()

*Return value:* ara::core::Result< Crypto

*Errors:* ara::crypto::CryptoErrc::k

**CipherCtx::GetMaxAssociatedDataSize** d

*Symbol:* GetMaxAssociatedDataSize()

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

*Description:* Get maximal supported size of associated public data.

*Errors:*

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k ProcessingNotFinished

ara::crypto::CryptoErrc::k

UsageViolation

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

Transform >

const noexcept=0;

UninitializedContext

<span id="page-114-0"></span>**[SWS\_CRYPT\_23634]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Symbol:* ProcessConfidentialData(ReadOnlyMemRegion in, ara::core::Optional< ReadOnlyMemRegion >

verification.

BlockSize())

*Description:* Process confidential data and return result. The input buffer will be overwritten by the processed

<span id="page-114-1"></span>**[SWS\_CRYPT\_23635]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Symbol:* ProcessConfidentialData(ReadWriteMemRegion inOut, ara::core::Optional< ReadOnlyMem

*Syntax:* virtual ara::core::Result< void > ProcessConfidentialData (ReadWrite

<span id="page-114-3"></span>verification.

BlockSize())

5

115 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* inOut the input buffer containing the full message

the processed data

ProcessConfidentialData (ReadOnlyMemRegion in, ara::core::Optional<

expectedTag optional pointer to read only mem region containing the auth-tag for

if the processed data cannot be authenticated

message. This function is the final call, i.e. all associated data must have been already provided. Hence, the function will check the authentication tag and only return the processed data, if the

MemRegion inOut, ara::core::Optional< ReadOnlyMemRegion > expectedTag)

expectedTag optional pointer to read only mem region containing the auth-tag for

if size of the input buffer is not divisible by the block size (see Get

if the data processing was not started by a call of the Start() method

if size of the input buffer is not divisible by the block size (see Get

if the data processing was not started by a call of the Start() method

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

ReadOnlyMemRegion > expectedTag) noexcept=0;

*Parameters (in):* in the input buffer containing the full message

**CipherCtx::ProcessConfidentialData** d

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

<span id="page-114-2"></span>expectedTag)

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k ProcessingNotStarted

ara::crypto::CryptoErrc::k AuthTagNotValid

tag is valid.

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

noexcept=0;

*Return value:* ara::core::Result< void > –

Region > expectedTag)

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k ProcessingNotStarted

**CipherCtx::ProcessConfidentialData** d

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

4

*Description:* Process confidential data and update the input buffer with the processed message. The input

<span id="page-115-1"></span>**[SWS\_CRYPT\_20414]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

<span id="page-115-0"></span>**[SWS\_CRYPT\_23911]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform=CryptoTransform::kEncrypt) *Syntax:* virtual ara::core::Result< void > SetKey (const [SymmetricKey](#page-111-5) &key,

transform the transformation type "direction indicator"

context

116 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

CryptoTransform transform=CryptoTransform::kEncrypt) noexcept=0;

<span id="page-115-2"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context (taking into account the direction specified by transform) is prohibited by the

"allowed usage" restrictions of provided key object

if the provided transformation direction is not allowed in authenticated cipher symmetric algorithm context.

if the processed data cannot be authenticated

buffer will be overwritten by the processed message After this method is called no additional

ara::crypto::CryptoErrc::k AuthTagNotValid

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

*Parameters (in):* key the source key object

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k InvalidArgument

*Description:* Set (deploy) a key to the authenticated cipher symmetric algorithm context.

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Return value:* ara::core::Result< void > –

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context. .

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

**CipherCtx::SetKey** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

**CipherCtx::Reset** d

associated data may be updated.

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

<span id="page-116-0"></span>**[SWS\_CRYPT\_24714]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Syntax:* virtual ara::core::Result< void > Start (ReadOnlyMemRegion iv=ReadOnly

<span id="page-116-2"></span>if the context was not initialized

i.e. if (iv.empty() == false)

size is greater than maximally supported by the algorithm then an implementation may use the

if the context was not initialized

doesn't support the IV variation

size is greater than maximally supported by the algorithm then an implementation may use the

the initialization)

*Description:* Initialize the context for a new data processing or generation (depending from the primitive). If IV

117 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

the initialization)

*Description:* Initialize the context for a new data processing or generation (depending from the primitive). If IV

<span id="page-116-1"></span>**[SWS\_CRYPT\_24715]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Syntax:* virtual ara::core::Result< void > Start (const [SecretSeed](#page-108-5) &iv)

*Parameters (in):* iv the Initialization Vector (IV) or "nonce" object

if the size of provided IV is not supported (i.e. if it is not enough for

if the size of provided IV is not supported (i.e. if it is not enough for

if the base algorithm (or its current implementation) principally

if this transformation type is prohibited by the "allowed usage"

restrictions of the provided SecretSeed object

if the base algorithm (or its current implementation) principally doesn't support the IV variation, but provided IV value is not empty,

*Parameters (in):* iv an optional Initialization Vector (IV) or "nonce" value

**CipherCtx::Start** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Errors:*

**CipherCtx::Start** d

*Errors:*

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

*Return value:* ara::core::Result< void > –

*Symbol:* Start(ReadOnlyMemRegion iv=ReadOnlyMemRegion())

ara::crypto::CryptoErrc::k UninitializedContext

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k

leading bytes only from the sequence.

Unsupported

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

noexcept=0;

ara::crypto::CryptoErrc::k UninitializedContext

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k

leading bytes only from the sequence.

Unsupported

UsageViolation

*Symbol:* Start(const SecretSeed &iv)

*Return value:* ara::core::Result< void > –

MemRegion()) noexcept=0;

<span id="page-117-3"></span>if the digest calculation was not initiated by a call of the Start()

<span id="page-117-4"></span>if the digest calculation was not initiated by a call of the Start()

if ProcessConfidentialData has already been called

if ProcessConfidentialData has already been called

<span id="page-117-0"></span>**[SWS\_CRYPT\_20312]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Syntax:* virtual ara::core::Result< void > UpdateAssociatedData (const [RestrictedUseObject](#page-108-4) &in) noexcept=0; *Parameters (in):* in a part of input message that should be processed

method

*Description:* Update the digest calculation by the specified RestrictedUseObject. This method is dedicated for cases then the RestrictedUseObject is a part of the "message".

<span id="page-117-1"></span>**[SWS\_CRYPT\_20313]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

*Syntax:* virtual ara::core::Result< void > UpdateAssociatedData (ReadOnlyMem

method

<span id="page-117-2"></span>**[SWS\_CRYPT\_20314]**{DRAFT} **Definition of API function ara::crypto::cryp::Auth**

<span id="page-117-5"></span>5

118 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* in a part of the input message that should be processed

**CipherCtx::UpdateAssociatedData** d

*Return value:* ara::core::Result< void > –

**CipherCtx::UpdateAssociatedData** d

*Return value:* ara::core::Result< void > –

**CipherCtx::UpdateAssociatedData** d

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6) *Symbol:* UpdateAssociatedData(std::uint8\_t in)

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

*Symbol:* UpdateAssociatedData(ReadOnlyMemRegion in)

Region in) noexcept=0;

ara::crypto::CryptoErrc::k ProcessingNotStarted

ara::crypto::CryptoErrc::k InvalidUsageOrder

*Description:* Update the digest calculation by a new chunk of associated data.

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

*Symbol:* UpdateAssociatedData(const RestrictedUseObject &in)

ara::crypto::CryptoErrc::k ProcessingNotStarted

ara::crypto::CryptoErrc::k InvalidUsageOrder

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Errors:*

*Errors:*

if the digest calculation was not initiated by a call of the Start()

loaded to the context. If the context was initialized by a SecretSeed object then the output buffer \*ivUid must be filled by COUID of this loaded IV object, in other cases \*ivUid must be filled by all zeros.

if ProcessConfidentialData has already been called

4 *Syntax:* virtual ara::core::Result< void > UpdateAssociatedData (std::uint8\_t

method

*Description:* Update the digest calculation by the specified Byte. This method is convenient for processing of

<span id="page-118-1"></span>**[SWS\_CRYPT\_29035]**{DRAFT} **Definition of API function ara::crypto::cryp::Block**

*Syntax:* virtual std::size\_t GetActualIvBitLength (ara::core::Optional< Crypto

*Parameters (in):* ivUid optional pointer to a buffer for saving an COUID of a IV object now

*Return value:* std::size\_t actual length of the IV (now set to the algorithm context) in bits

<span id="page-118-0"></span>**[SWS\_CRYPT\_29033]**{DRAFT} **Definition of API function ara::crypto::cryp::Block**

119 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

in) noexcept=0;

ara::crypto::CryptoErrc::k ProcessingNotStarted

ara::crypto::CryptoErrc::k InvalidUsageOrder

constant tags.

*Header file:* #include "ara/crypto/cryp/block\_service.h" *Scope:* [class ara::crypto::cryp::BlockService](#page-102-7)

*Description:* Get actual bit-length of an IV loaded to the context.

*Header file:* #include "ara/crypto/cryp/block\_service.h" *Scope:* [class ara::crypto::cryp::BlockService](#page-102-7)

*Return value:* std::size\_t size of the block in bytes

*Description:* Get block (or internal buffer) size of the base algorithm.

*Symbol:* GetActualIvBitLength(ara::core::Optional< CryptoObjectUid > ivUid)

ObjectUid > ivUid) const noexcept=0;

*Syntax:* virtual std::size\_t GetBlockSize () const noexcept=0;

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

**Service::GetBlockSize** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Symbol:* GetBlockSize()

**Service::GetActualIvBitLength** d

*Errors:*

*Parameters (in):* in a byte value that is a part of input message

<span id="page-119-1"></span>**[SWS\_CRYPT\_29032]**{DRAFT} **Definition of API function ara::crypto::cryp::Block**

<span id="page-119-2"></span>**[SWS\_CRYPT\_29034]**{DRAFT} **Definition of API function ara::crypto::cryp::Block**

*Syntax:* virtual bool IsValidIvSize (std::size\_t ivSize) const noexcept=0;

*Return value:* bool true if provided IV length is supported by the algorithm and false otherwise

<span id="page-119-0"></span>**[SWS\_CRYPT\_20401]**{DRAFT} **Definition of API function**

120 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Service::GetIvSize** d

*Kind:* function

*Symbol:* GetIvSize()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

**Service::IsValidIvSize** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Symbol:* ~CryptoContext()

*Header file:* #include "ara/crypto/cryp/block\_service.h" *Scope:* [class ara::crypto::cryp::BlockService](#page-102-7)

*Header file:* #include "ara/crypto/cryp/block\_service.h" *Scope:* [class ara::crypto::cryp::BlockService](#page-102-7) *Symbol:* IsValidIvSize(std::size\_t ivSize)

*Parameters (in):* ivSize the length of the IV in bytes

*Description:* Verify validity of specific Initialization Vector (IV) length.

**ara::crypto::cryp::CryptoContext::~CryptoContext** d

*Syntax:* virtual ~CryptoContext () noexcept=default;

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5)

*Syntax:* virtual std::size\_t GetIvSize () const noexcept=0; *Return value:* std::size\_t default expected size of IV in bytes

*Description:* Get default expected size of the Initialization Vector (IV) or nonce.

<span id="page-120-1"></span>**[SWS\_CRYPT\_20411]**{DRAFT} **Definition of API function**

<span id="page-120-2"></span>**[SWS\_CRYPT\_20412]**{DRAFT} **Definition of API function**

*Return value:* bool true if the crypto context is completely initialized and ready to use,

*Description:* Check if the crypto context is already initialized and ready to use. It checks all required values,

<span id="page-120-0"></span>**[SWS\_CRYPT\_30214]**{DRAFT} **Definition of API function**

121 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [CryptoContext](#page-102-5) & operator= (const [CryptoContext](#page-102-5) &other)=delete;

and false otherwise

*Syntax:* virtual [CryptoPrimitiveId::Uptr](#page-218-4) GetCryptoPrimitiveId () const

**ara::crypto::cryp::CryptoContext::GetCryptoPrimitiveId** d

*Description:* Return CryptoPrimitivId instance containing instance identification.

*Syntax:* virtual bool IsInitialized () const noexcept=0;

including: key value, IV/seed, etc.

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5)

<span id="page-120-3"></span>noexcept=0;

**ara::crypto::cryp::CryptoContext::IsInitialized** d

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5)

**ara::crypto::cryp::CryptoContext::operator=** d

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5) *Symbol:* operator=(const CryptoContext &other)

*Description:* Copy-assign another CryptoContext to this instance.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Kind:* function

*Symbol:* IsInitialized()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Symbol:* GetCryptoPrimitiveId()

*Return value:* CryptoPrimitiveId::Uptr –

<span id="page-121-0"></span>**[SWS\_CRYPT\_30215]**{DRAFT} **Definition of API function**

<span id="page-121-1"></span>**[SWS\_CRYPT\_41003]**{DRAFT} **Definition of API function**

<span id="page-121-2"></span>**[SWS\_CRYPT\_41004]**{DRAFT} **Definition of API function**

<span id="page-121-3"></span>**[SWS\_CRYPT\_20654]**{DRAFT} **Definition of API function**

*Return value:* CryptoProvider & a reference to Crypto Provider instance that provides this context

122 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual [CryptoProvider](#page-103-3) & MyProvider () const noexcept=0;

*Syntax:* [CryptoContext](#page-102-5) & operator= [\(CryptoContext](#page-102-5) &&other)=delete;

**ara::crypto::cryp::CryptoContext::operator=** d

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5) *Symbol:* operator=(CryptoContext &&other)

*Description:* Move-assign another CryptoContext to this instance.

**ara::crypto::cryp::CryptoContext::CryptoContext** d

**ara::crypto::cryp::CryptoContext::CryptoContext** d

*Syntax:* CryptoContext (CryptoContext &&)=delete;

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5) *Symbol:* CryptoContext(CryptoContext &&)

**ara::crypto::cryp::CryptoContext::MyProvider** d

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5)

*Description:* Get a reference to Crypto Provider of this context.

*Syntax:* CryptoContext (const CryptoContext &)=delete;

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5) *Symbol:* CryptoContext(const CryptoContext &)

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

<span id="page-121-4"></span>*Symbol:* MyProvider()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

*Description:* Copy-Constructor.

*Description:* Move-Constructor.

<span id="page-122-0"></span>**[SWS\_CRYPT\_20503]**{DRAFT} **Definition of API function**

<span id="page-122-2"></span>**[SWS\_CRYPT\_20518]**{DRAFT} **Definition of API function**

*Parameters (in):* object unique smart pointer to the constant generic CryptoObject interface

derived type

*Description:* Downcast and move unique smart pointer from the generic CryptoObject interface to

*Syntax:* virtual [CryptoPrimitiveId::Uptr](#page-218-4) GetCryptoPrimitiveId () const

<span id="page-122-1"></span>**[SWS\_CRYPT\_20505]**{DRAFT} **Definition of API function**

123 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[CryptoObject::Uptrc](#page-217-4) &&object) noexcept; *Template param:* ConcreteObject target type (derived from CryptoObject) for downcasting

static ara::core::Result< typename ConcreteObject::Uptrc > Downcast [\(](#page-217-4)

unique smart pointer to downcasted constant interface of specified

if an actual type of the object is not the specified ConcreteObject

**ara::crypto::cryp::CryptoObject::~CryptoObject** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Syntax:* virtual ~CryptoObject () noexcept=default;

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

**ara::crypto::cryp::CryptoObject::Downcast** d

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4) *Symbol:* Downcast(CryptoObject::Uptrc &&object) *Syntax:* template <class ConcreteObject>

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

typename Concrete Object::Uptrc >

BadObjectType

concrete derived object.

**ara::crypto::cryp::CryptoObject::GetCryptoPrimitiveId** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

noexcept=0;

*Description:* Return the CryptoPrimitivId of this CryptoObject.

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

*Symbol:* GetCryptoPrimitiveId()

*Return value:* CryptoPrimitiveId::Uptr –

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

<span id="page-122-3"></span>*Symbol:* ~CryptoObject()

<span id="page-123-0"></span>**[SWS\_CRYPT\_20514]**{DRAFT} **Definition of API function**

*Return value:* COIdentifier the object's COIdentifier including the object's type and COUID (or

*Description:* Return the object's COIdentifier, which includes the object's type and UID.An object that has no

combination of COUID and object type must be unique always!

<span id="page-123-2"></span>**[SWS\_CRYPT\_20516]**{DRAFT} **Definition of API function**

an empty COUID, if this object is not identifiable).

assigned COUID cannot be (securely) serialized / exported or saved to a non-volatile storage. An object should not have a COUID if it is session and non-exportable simultaneously A few related objects of different types can share a single COUID (e.g. private and public keys), but a

the maximum payload size expected for this primitive and object type, it is available via call: My

Provider().GetPayloadStorageSize(GetObjectType(), GetPrimitive Id()).Value(); Returned value does not take into account the object's meta-information properties, but their size is fixed and common for all crypto objects independently from their actual type. During an allocation of a TrustedContainer, Crypto Providers (and Key Storage Providers) reserve space for an object's meta-information automatically, according to their

**ara::crypto::cryp::CryptoObject::GetObjectId** d

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

**ara::crypto::cryp::CryptoObject::GetPayloadSize** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

implementation details.

**ara::crypto::cryp::CryptoObject::HasDependence** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

*Syntax:* virtual [COIdentifier](#page-217-5) GetObjectId () const noexcept=0;

*Syntax:* virtual std::size\_t GetPayloadSize () const noexcept=0;

*Syntax:* virtual [COIdentifier](#page-217-5) HasDependence () const noexcept=0;

*Return value:* std::size\_t size in bytes of the object's payload required for its storage

*Description:* Return actual size of the object's payload. Returned value always must be less than or equal to

<span id="page-123-1"></span>**[SWS\_CRYPT\_20515]**{DRAFT} **Definition of API function**

5

124 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Kind:* function

*Symbol:* GetObjectId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Symbol:* HasDependence()

*Symbol:* GetPayloadSize()

Type::kUnknown and empty COUID, if the current object does not

4 *Return value:* COIdentifier target COIdentifier of the existing dependence or CryptoObject

*Description:* Return the COIdentifier of the CryptoObject that this CryptoObject depends on. For signatures

<span id="page-124-1"></span>**[SWS\_CRYPT\_20513]**{DRAFT} **Definition of API function**

*Return value:* bool true if the object is exportable (i.e. if it can be exported outside the

*Description:* Get the exportability attribute of the crypto object. An exportable object must have an assigned

<span id="page-124-0"></span>**[SWS\_CRYPT\_20512]**{DRAFT} **Definition of API function**

*Return value:* bool true if the object is temporay (i.e. its life time is limited by the

*Description:* Return the "session" (or "temporary") attribute of the object. A temporary object cannot be saved

125 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

current session only)

to a persistent storage location pointed to by an IOInterface! A temporary object will be securely destroyed together with this interface instance! A non-session object must have an assigned

and CryptoObjectType.

**ara::crypto::cryp::CryptoObject::IsExportable** d

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

**ara::crypto::cryp::CryptoObject::IsSession** d

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Syntax:* virtual bool IsSession () const noexcept=0;

COUID (see GetObjectId()).

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Syntax:* virtual bool IsExportable () const noexcept=0;

COUID (see GetObjectId()).

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Symbol:* IsExportable()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Symbol:* IsSession()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02003\)](#page-18-4)*

depend on another CryptoObject

objects this method **must** return a reference to correspondent signature verification public key! Unambiguous identification of a CryptoObject requires both components: CryptoObjectUid

<span id="page-124-2"></span>trusted environment of the Crypto Provider)

if the object is "session", but the IOInterface represents a KeySlot.

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the object doesn't satisfy the slot restrictions (

(container.Capacity() <this->StorageSize())

if the IOInterface is not opened writeable.

if the capacity of the target container is not enough, i.e. if

<span id="page-125-0"></span>**[SWS\_CRYPT\_20517]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > Save (IOInterface &container) const

*Description:* Save itself to provided IOInterface A CryptoObject with property "session" cannot be saved in a

<span id="page-125-2"></span>**[SWS\_CRYPT\_30208]**{DRAFT} **Definition of API function**

<span id="page-125-1"></span>**[SWS\_CRYPT\_30209]**{DRAFT} **Definition of API function**

126 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [CryptoObject](#page-103-4) & operator= (const [CryptoObject](#page-103-4) &other)=delete;

*Syntax:* [CryptoObject](#page-103-4) & operator= [\(CryptoObject](#page-103-4) &&other)=delete;

*Parameters (in):* container IOInterface representing underlying storage

**ara::crypto::cryp::CryptoObject::Save** d

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4) *Symbol:* Save(IOInterface &container)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

noexcept=0;

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k ContentRestrictions

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k ModifiedResource

ara::crypto::CryptoErrc::k UnreservedResource

KeySlot.

**ara::crypto::cryp::CryptoObject::operator=** d

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4) *Symbol:* operator=(const CryptoObject &other)

**ara::crypto::cryp::CryptoObject::operator=** d

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4) *Symbol:* operator=(CryptoObject &&other)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Description:* Move-assign another CryptoObject to this instance.

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Description:* Copy-assign another CryptoObject to this instance.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02009\)](#page-20-2)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Errors:*

<span id="page-126-0"></span>**[SWS\_CRYPT\_41001]**{DRAFT} **Definition of API function**

<span id="page-126-1"></span>**[SWS\_CRYPT\_41002]**{DRAFT} **Definition of API function**

<span id="page-126-2"></span>**[SWS\_CRYPT\_10808]**{DRAFT} **Definition of API function**

<span id="page-126-3"></span>**[SWS\_CRYPT\_20652]**{DRAFT} **Definition of API function**

127 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::cryp::CryptoObject::CryptoObject** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

**ara::crypto::cryp::CryptoObject::CryptoObject** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Syntax:* CryptoObject (CryptoObject &&)=delete;

**ara::crypto::cryp::CryptoPrimitiveId::~CryptoPrimitiveId** d

*Syntax:* virtual ~CryptoPrimitiveId () noexcept=default;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

**ara::crypto::cryp::CryptoPrimitiveId::GetPrimitiveId** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Syntax:* virtual [AlgId](#page-218-5) GetPrimitiveId () const noexcept=0;

*Return value:* AlgId the binary Crypto Primitive ID

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5)

*Description:* Get vendor specific ID of the primitive.

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5)

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4) *Symbol:* CryptoObject(CryptoObject &&)

*Syntax:* CryptoObject (const CryptoObject &)=delete;

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4) *Symbol:* CryptoObject(const CryptoObject &)

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

<span id="page-126-4"></span>*Symbol:* GetPrimitiveId()

*Description:* Copy-Constructor.

*Description:* Move-Constructor.

*Symbol:* ~CryptoPrimitiveId()

<span id="page-127-3"></span>**[SWS\_CRYPT\_20651]**{DRAFT} **Definition of API function**

<span id="page-127-4"></span>the unified name of the crypto primitive

(see "Crypto Primitives Naming Convention" for more details). The life-time of the returned StringView instance should not exceed the life-time of this CryptoPrimitiveId instance!

*Syntax:* virtual const ara::core::StringView GetPrimitiveName () const

*Description:* Get a unified name of the primitive. The crypto primitive name can be fully or partially specified

<span id="page-127-0"></span>**[SWS\_CRYPT\_30212]**{DRAFT} **Definition of API function**

*Syntax:* [CryptoPrimitiveId](#page-103-5) & operator= (const [CryptoPrimitiveId](#page-103-5) &other)=delete;

<span id="page-127-1"></span>**[SWS\_CRYPT\_30213]**{DRAFT} **Definition of API function**

*Syntax:* [CryptoPrimitiveId](#page-103-5) & operator= [\(CryptoPrimitiveId](#page-103-5) &&other)=delete;

<span id="page-127-2"></span>**[SWS\_CRYPT\_41017]**{DRAFT} **Definition of API function**

5

128 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::cryp::CryptoPrimitiveId::GetPrimitiveName** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5)

noexcept=0;

**ara::crypto::cryp::CryptoPrimitiveId::operator=** d

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5) *Symbol:* operator=(const CryptoPrimitiveId &other)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Description:* Copy-assign another CryptoPrimitiveId to this instance.

**ara::crypto::cryp::CryptoPrimitiveId::operator=** d

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5) *Symbol:* operator=(CryptoPrimitiveId &&other)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Description:* Move-assign another CryptoPrimitiveId to this instance.

**ara::crypto::cryp::CryptoPrimitiveId::CryptoPrimitiveId** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Symbol:* GetPrimitiveName()

*Return value:* const ara::core::String

View

4

<span id="page-128-0"></span>**[SWS\_CRYPT\_41018]**{DRAFT} **Definition of API function**

<span id="page-128-1"></span>**[SWS\_CRYPT\_20726]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< VolatileTrustedContainer::Uptr > Alloc

*Parameters (in):* capacity the capacity required for this volatile trusted container (in bytes)

*Description:* Allocate a Volatile (virtual) Trusted Container according to directly specified capacity. The Volatile

<span id="page-128-2"></span>**[SWS\_CRYPT\_20727]**{DRAFT} **Definition of API function**

<span id="page-128-4"></span>5

129 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Trusted Container can be used for execution of the import operations. Current process obtains the "Owner" rights for allocated Container. If (capacity == 0) then the capacity of the container will be selected automatically according to a maximal size of supported crypto objects. A few volatile (temporary) containers can coexist at same time without any affecting each-other.

VolatileContainer (std::size\_t capacity=0) noexcept=0;

<span id="page-128-3"></span>unique smart pointer to an allocated volatile trusted container

*Syntax:* CryptoPrimitiveId (const CryptoPrimitiveId &)=delete;

**ara::crypto::cryp::CryptoPrimitiveId::CryptoPrimitiveId** d

*Syntax:* CryptoPrimitiveId (CryptoPrimitiveId &&)=delete;

**ara::crypto::cryp::CryptoProvider::AllocVolatileContainer** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5) *Symbol:* CryptoPrimitiveId(CryptoPrimitiveId &&)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* AllocVolatileContainer(std::size\_t capacity=0)

> VolatileTrusted Container::Uptr >

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

**ara::crypto::cryp::CryptoProvider::AllocVolatileContainer** d

*Symbol:* AllocVolatileContainer(std::pair< AlgId, CryptoObjectType > theObjectDef)

*Symbol:* CryptoPrimitiveId(const CryptoPrimitiveId &)

*Description:* Copy-Constructor.

*Description:* Move-Constructor.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

4

*Parameters (in):* theObjectDef the list of objects that can be stored to this volatile trusted container

presents in the list

*Description:* Allocate a Volatile (virtual) Trusted Container according to indirect specification of a minimal

<span id="page-129-0"></span>**[SWS\_CRYPT\_20711]**{DRAFT} **Definition of API function**

*Syntax:* virtual [AlgId](#page-219-4) ConvertToAlgId (ara::core::StringView primitiveName)

*Parameters (in):* primitiveName the unified name of the crypto primitive (see "Crypto Primitives

*Description:* Convert a common name of crypto algorithm to a correspondent vendor specific binary

*Return value:* AlgId vendor specific binary algorithm ID or kAlgIdUndefined if a primitive

<span id="page-129-1"></span>**[SWS\_CRYPT\_20712]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::String > ConvertToAlgName [\(AlgId](#page-219-4)

5

130 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

VolatileContainer (std::pair< [AlgId,](#page-219-4) CryptoObjectType > theObjectDef)

required capacity for hosting of any listed object. The Volatile Trusted Container can be used for execution of the import operations. Current process obtains the "Owner" rights for allocated Container. Real container capacity is calculated as a maximal storage size of all listed objects.

<span id="page-129-2"></span>Naming Convention" for more details)

with provided name is not supported

Naming Convention" for more details)

<span id="page-129-3"></span>the common name of the crypto algorithm (see "Crypto Primitives

unique smart pointer to an allocated volatile trusted container

if unsupported combination of object type and algorithm ID

*Syntax:* virtual ara::core::Result< VolatileTrustedContainer::Uptr > Alloc

noexcept=0;

VolatileTrusted Container::Uptr >

InvalidArgument

**ara::crypto::cryp::CryptoProvider::ConvertToAlgId** d

*Symbol:* ConvertToAlgId(ara::core::StringView primitiveName)

const noexcept=0;

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

algorithm ID.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* ConvertToAlgName(AlgId algId)

ara::core::String >

**ara::crypto::cryp::CryptoProvider::ConvertToAlgName** d

algId) const noexcept=0; *Parameters (in):* algId the vendor specific binary algorithm ID

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept

4

*Description:* Convert a vendor specific binary algorithm ID to a correspondent common name of the crypto

<span id="page-130-0"></span>**[SWS\_CRYPT\_20745]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [AuthCipherCtx::Uptr](#page-216-3) > CreateAuthCipherCtx [\(](#page-219-4)

–

<span id="page-130-1"></span>**[SWS\_CRYPT\_20751]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [DecryptorPrivateCtx::Uptr](#page-219-5) > CreateDecryptor

*Parameters (in):* algId identifier of the target asymmetric encryption/decryption algorithm

5

131 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

if algId argument has an unsupported value

<span id="page-130-2"></span>unique smart pointer to the created context

symmetric authenticated stream cipher

if algId argument has an unsupported value

<span id="page-130-3"></span>unique smart pointer to the created context

asymmetric encryption/decryption

if algId argument specifies a crypto algorithm different from

if algId argument specifies a crypto algorithm different from

*Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02308\)](#page-26-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Return value:* ara::core::Result< Auth

c*[\(RS\\_CRYPTO\\_02207,](#page-24-1) [RS\\_AP\\_00144\)](#page-18-5)*

*Errors:* ara::crypto::CryptoErrc::k

UnknownIdentifier

**ara::crypto::cryp::CryptoProvider::CreateAuthCipherCtx** d

[AlgId](#page-219-4) algId) noexcept=0; *Parameters (in):* algId identifier of the target crypto algorithm

algorithm.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateAuthCipherCtx(AlgId algId)

CipherCtx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::cryp::CryptoProvider::CreateDecryptorPrivateCtx** d

PrivateCtx [\(AlgId](#page-219-4) algId) noexcept=0;

*Description:* Create a symmetric authenticated cipher context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateDecryptorPrivateCtx(AlgId algId)

> DecryptorPrivate Ctx::Uptr >

InvalidArgument

4

<span id="page-131-0"></span>**[SWS\_CRYPT\_20750]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [EncryptorPublicCtx::Uptr](#page-220-5) > CreateEncryptor

*Parameters (in):* algId identifier of the target asymmetric encryption/decryption algorithm

<span id="page-131-1"></span>**[SWS\_CRYPT\_20761]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [Signature::Uptrc](#page-224-4) > CreateHashDigest [\(AlgId](#page-219-4) hashAlgId, ReadOnlyMemRegion value) noexcept=0;

value raw BLOB value of the hash digest

hash function

5

132 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

hashAlgId argument)

*Parameters (in):* hashAlgId identifier of an applied hash function crypto algorithm

if algId argument has an unsupported value

<span id="page-131-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-131-2"></span>unique smart pointer to the created Signature object

if hashAlgId argument specifies crypto algorithm different from a

if the value argument has invalid size (i.e. incompatible with the

if hashAlgId argument has unsupported value

asymmetric encryption/decryption

if algId argument specifies a crypto algorithm different from

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::cryp::CryptoProvider::CreateEncryptorPublicCtx** d

PublicCtx [\(AlgId](#page-219-4) algId) noexcept=0;

*Description:* Create a decryption private key context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateEncryptorPublicCtx(AlgId algId)

EncryptorPublicCtx::Uptr

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::cryp::CryptoProvider::CreateHashDigest** d

*Symbol:* CreateHashDigest(AlgId hashAlgId, ReadOnlyMemRegion value)

*Description:* Create an encryption public key context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

Signature::Uptrc >

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k InvalidInputSize

c*[\(RS\\_CRYPTO\\_02202,](#page-23-3) [RS\\_AP\\_00144\)](#page-18-5)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

>

c*[\(RS\\_CRYPTO\\_02202,](#page-23-3) [RS\\_AP\\_00144\)](#page-18-5)*

4

<span id="page-132-0"></span>**[SWS\_CRYPT\_20747]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [HashFunctionCtx::Uptr](#page-220-6) > CreateHashFunction

function

<span id="page-132-1"></span>**[SWS\_CRYPT\_20758]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [KeyAgreementPrivateCtx::Uptr](#page-221-4) > CreateKey AgreementPrivateCtx [\(AlgId](#page-219-4) algId) noexcept=0; *Parameters (in):* algId identifier of the target key-agreement crypto algorithm

key-agreement

133 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::cryp::CryptoProvider::CreateKeyAgreementPrivateCtx** d

<span id="page-132-2"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-132-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

if algId argument specifies a crypto algorithm different from

if algId argument specifies a crypto algorithm different from hash

*Description:* Construct Signature object from directly provided components of a hash digest.

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02006,](#page-20-5) [RS\\_AP\\_00144\)](#page-18-5)*

**ara::crypto::cryp::CryptoProvider::CreateHashFunctionCtx** d

Ctx [\(AlgId](#page-219-4) algId) noexcept=0; *Parameters (in):* algId identifier of the target crypto algorithm

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateHashFunctionCtx(AlgId algId)

FunctionCtx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

*Return value:* ara::core::Result< Hash

*Description:* Create a hash function context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateKeyAgreementPrivateCtx(AlgId algId)

> AgreementPrivate Ctx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

*Description:* Create a key-agreement private key context.

c*[\(RS\\_CRYPTO\\_02104,](#page-21-2) [RS\\_AP\\_00144\)](#page-18-5)*

c*[\(RS\\_CRYPTO\\_02205,](#page-23-0) [RS\\_AP\\_00144\)](#page-18-5)*

*Return value:* ara::core::Result< Key

<span id="page-133-1"></span>**[SWS\_CRYPT\_20753]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [KeyDecapsulatorPrivateCtx::Uptr](#page-221-5) > CreateKey DecapsulatorPrivateCtx [\(AlgId](#page-219-4) algId) noexcept=0;

asymmetric KEM

*Description:* Create a key-decapsulator private key context of a Key Encapsulation Mechanism (KEM).

**ara::crypto::cryp::CryptoProvider::CreateKeyDerivationFunctionCtx** d

<span id="page-133-0"></span>**[SWS\_CRYPT\_20748]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [KeyDerivationFunctionCtx::Uptr](#page-221-6) > CreateKey DerivationFunctionCtx [\(AlgId](#page-219-4) algId) noexcept=0;

derivation function

134 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-133-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-133-2"></span>unique smart pointer to the created context

if algId argument has an unsupported value

if algId argument specifies a crypto algorithm different from key

if algId argument specifies a crypto algorithm different from

**ara::crypto::cryp::CryptoProvider::CreateKeyDecapsulatorPrivateCtx** d

*Parameters (in):* algId identifier of the target KEM crypto algorithm

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Return value:* ara::core::Result< Key

*Errors:*

*Errors:*

*Return value:* ara::core::Result< Key

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateKeyDecapsulatorPrivateCtx(AlgId algId)

> DecapsulatorPrivate Ctx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateKeyDerivationFunctionCtx(AlgId algId)

> DerivationFunction Ctx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

*Description:* Create a key derivation function context.

c*[\(RS\\_CRYPTO\\_02103,](#page-20-4) [RS\\_AP\\_00144\)](#page-18-5)*

c*[\(RS\\_CRYPTO\\_02104,](#page-21-2) [RS\\_CRYPTO\\_02209,](#page-24-3) [RS\\_AP\\_00144\)](#page-18-5)*

*Parameters (in):* algId identifier of the target crypto algorithm

<span id="page-134-1"></span>**[SWS\_CRYPT\_20752]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [KeyEncapsulatorPublicCtx::Uptr](#page-221-7) > CreateKey EncapsulatorPublicCtx [\(AlgId](#page-219-4) algId) noexcept=0;

asymmetric KEM

*Description:* Create a key-encapsulator public key context of a Key Encapsulation Mechanism (KEM).

<span id="page-134-0"></span>**[SWS\_CRYPT\_20746]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [MessageAuthnCodeCtx::Uptr](#page-222-4) > CreateMessage

135 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

AuthnCodeCtx [\(AlgId](#page-219-4) algId) noexcept=0;

*Parameters (in):* algId identifier of the target crypto algorithm

<span id="page-134-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-134-2"></span>unique smart pointer to the created context

symmetric message authentication code

if algId argument has an unsupported value

if algId argument specifies a crypto algorithm different from

if algId argument specifies a crypto algorithm different from

**ara::crypto::cryp::CryptoProvider::CreateKeyEncapsulatorPublicCtx** d

*Parameters (in):* algId identifier of the target KEM crypto algorithm

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

c*[\(RS\\_CRYPTO\\_02203,](#page-23-1) [RS\\_AP\\_00144\)](#page-18-5)*

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

*Return value:* ara::core::Result< Key

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateKeyEncapsulatorPublicCtx(AlgId algId)

> EncapsulatorPublic Ctx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateMessageAuthnCodeCtx(AlgId algId)

> MessageAuthnCode Ctx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

*Description:* Create a symmetric message authentication code context.

c*[\(RS\\_CRYPTO\\_02104,](#page-21-2) [RS\\_CRYPTO\\_02209,](#page-24-3) [RS\\_AP\\_00144\)](#page-18-5)*

**ara::crypto::cryp::CryptoProvider::CreateMessageAuthnCodeCtx** d

<span id="page-135-0"></span>**[SWS\_CRYPT\_20755]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [MsgRecoveryPublicCtx::Uptr](#page-222-5) > CreateMsg RecoveryPublicCtx [\(AlgId](#page-219-4) algId) noexcept=0; *Parameters (in):* algId identifier of the target asymmetric crypto algorithm

<span id="page-135-1"></span>**[SWS\_CRYPT\_20741]**{DRAFT} **Definition of API function**

<span id="page-135-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

if algId argument specifies a crypto algorithm different from asymmetric signature encoding with message recovery

**ara::crypto::cryp::CryptoProvider::CreateMsgRecoveryPublicCtx** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateMsgRecoveryPublicCtx(AlgId algId)

RecoveryPublicCtx::Uptr

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

c*[\(RS\\_CRYPTO\\_02202,](#page-23-3) [RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_AP\\_00144\)](#page-18-5)*

**ara::crypto::cryp::CryptoProvider::CreateRandomGeneratorCtx** d

*Symbol:* CreateRandomGeneratorCtx(AlgId algId=kAlgIdDefault, bool initialize=true)

*Syntax:* virtual ara::core::Result< [RandomGeneratorCtx::Uptr](#page-223-4) > CreateRandom

GeneratorCtx [\(AlgId](#page-219-4) algId=kAlgIdDefault, bool initialize=true)

<span id="page-135-2"></span>RNG is returned

GeneratorCtx

136 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

seeded) by the stack

<span id="page-135-4"></span>algId identifier of target RNG algorithm. If no algId is given, the default

unique smart pointer to the created RNG context

if algId argument has an unsupported value or if (algId == kAlgId Default) and the CryptoProvider does not provide any Random

if (initialize == true) but the context currently cannot be seeded

<span id="page-135-5"></span>initialize indicates whether the returned context shall be initialized (i.e.,

(e.g., due to a lack of entropy)

*Description:* Create a message recovery public key context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

noexcept=0;

RandomGenerator Ctx::Uptr >

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k

*Description:* Create a Random Number Generator (RNG) context.

BusyResource

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

*Parameters (in):*

*Errors:*

*Errors:*

*Return value:* ara::core::Result< Msg

>

<span id="page-136-0"></span>**[SWS\_CRYPT\_20754]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [SigEncodePrivateCtx::Uptr](#page-224-5) > CreateSigEncode

<span id="page-136-1"></span>**[SWS\_CRYPT\_20760]**{DRAFT} **Definition of API function**

*Symbol:* CreateSignature(AlgId signAlgId, ReadOnlyMemRegion value, const RestrictedUseObject &key,

value raw BLOB value of the signature/MAC

*Errors:* if signAlgId or hashAlgId arguments have unsupported values

respectively 5

137 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

signAlgId, ReadOnlyMemRegion value, const [RestrictedUseObject](#page-108-4) &key,

signAlgId identifier of an applied signature/MAC/AE/AEAD crypto algorithm

key symmetric or asymmetric key (according to signAlgId) applied for the sign or MAC/AE/AEAD operation

hashAlgId identifier of a hash function algorithm applied together with the

unique smart pointer to the created Signature object

if signAlgId or hashAlgId arguments specify crypto algorithms different from the signature/MAC/AE/AEAD and message digest

signature algorithm

*Syntax:* virtual ara::core::Result< [Signature::Uptrc](#page-224-4) > CreateSignature [\(AlgId](#page-219-4)

[AlgId](#page-219-4) hashAlgId=kAlgIdNone) noexcept=0;

<span id="page-136-2"></span>unique smart pointer to the created context

if algId argument has an unsupported value

if algId argument specifies a crypto algorithm different from asymmetric signature encoding with message recovery

**ara::crypto::cryp::CryptoProvider::CreateSigEncodePrivateCtx** d

PrivateCtx [\(AlgId](#page-219-4) algId) noexcept=0; *Parameters (in):* algId identifier of the target asymmetric crypto algorithm

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateSigEncodePrivateCtx(AlgId algId)

EncodePrivateCtx::Uptr

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::cryp::CryptoProvider::CreateSignature** d

<span id="page-136-3"></span>AlgId hashAlgId=kAlgIdNone)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

Signature::Uptrc >

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k InvalidArgument

c*[\(RS\\_CRYPTO\\_02202,](#page-23-3) [RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_AP\\_00144\)](#page-18-5)*

*Description:* Create a signature encoding private key context.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Parameters (in):*

*Errors:*

*Return value:* ara::core::Result< Sig

>

if signAlgId and hashAlgId arguments specify incompatible algorithms (if signAlgId includes hash function specification) or if a crypto primitive associated with the key argument is incompatible

if the value argument has invalid size (i.e. incompatible with the

with provided signAlgId or hashAlgId arguments

4

*Description:* Construct Signature object from directly provided components of a digital signature/MAC or

<span id="page-137-0"></span>**[SWS\_CRYPT\_20756]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [SignerPrivateCtx::Uptr](#page-224-6) > CreateSigner PrivateCtx [\(AlgId](#page-219-4) algId) noexcept=0; *Parameters (in):* algId identifier of the target signature crypto algorithm

key signature

<span id="page-137-1"></span>**[SWS\_CRYPT\_20744]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [StreamCipherCtx::Uptr](#page-225-4) > CreateStreamCipher

5

138 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

signAlgId argument)

authenticated encryption (AE/AEAD). All integers inside a digital signature BLOB value are always presented in Big Endian bytes order (i.e. MSF - Most Significant byte First).

<span id="page-137-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-137-2"></span>unique smart pointer to the created context

symmetric stream cipher

if algId argument specifies a crypto algorithm different from

if algId argument specifies a crypto algorithm different from private

ara::crypto::CryptoErrc::k IncompatibleArguments

ara::crypto::CryptoErrc::k InvalidInputSize

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02006,](#page-20-5) [RS\\_AP\\_00144\)](#page-18-5)*

**ara::crypto::cryp::CryptoProvider::CreateSignerPrivateCtx** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateSignerPrivateCtx(AlgId algId)

PrivateCtx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::cryp::CryptoProvider::CreateStreamCipherCtx** d

Ctx [\(AlgId](#page-219-4) algId) noexcept=0; *Parameters (in):* algId identifier of the target crypto algorithm

StreamCipherCtx::Uptr >

InvalidArgument

*Description:* Create a signature private key context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateStreamCipherCtx(AlgId algId)

c*[\(RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_AP\\_00144\)](#page-18-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Return value:* ara::core::Result< Signer

4

<span id="page-138-1"></span>**[SWS\_CRYPT\_20742]**{DRAFT} **Definition of API function**

**ara::crypto::cryp::CryptoProvider::CreateSymmetricBlockCipherCtx** d

*Syntax:* virtual ara::core::Result< [SymmetricBlockCipherCtx::Uptr](#page-225-5) > Create SymmetricBlockCipherCtx [\(AlgId](#page-219-4) algId) noexcept=0;

<span id="page-138-0"></span>**[SWS\_CRYPT\_20743]**{DRAFT} **Definition of API function**

**ara::crypto::cryp::CryptoProvider::CreateSymmetricKeyWrapperCtx** d

*Syntax:* virtual ara::core::Result< [SymmetricKeyWrapperCtx::Uptr](#page-225-6) > Create SymmetricKeyWrapperCtx [\(AlgId](#page-219-4) algId) noexcept=0;

*Parameters (in):* algId identifier of the target crypto algorithm

SymmetricKeyWrapper

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

*Description:* Create a symmetric key-wrap algorithm context.

c*[\(RS\\_CRYPTO\\_02104,](#page-21-2) [RS\\_CRYPTO\\_02208\)](#page-24-2)*

Ctx::Uptr >

*Parameters (in):* algId identifier of the target crypto algorithm

SymmetricBlockCipher

UnknownIdentifier

*Description:* Create a symmetric block cipher context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateSymmetricKeyWrapperCtx(AlgId algId)

Ctx::Uptr >

if algId argument has an unsupported value

<span id="page-138-2"></span>unique smart pointer to the created context

if algId argument has an unsupported value

<span id="page-138-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

symmetric key-wrapping

139 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

if algId argument specifies a crypto algorithm different from

ara::crypto::CryptoErrc::k UnknownIdentifier

*Description:* Create a symmetric stream cipher context.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateSymmetricBlockCipherCtx(AlgId algId)

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

<span id="page-139-0"></span>**[SWS\_CRYPT\_20757]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [VerifierPublicCtx::Uptr](#page-216-4) > CreateVerifier

<span id="page-139-3"></span>unique smart pointer to the created context

if algId argument has an unsupported value

key signature verification

<span id="page-139-2"></span>**[SWS\_CRYPT\_20710]**{DRAFT} **Definition of API function**

<span id="page-139-1"></span>**[SWS\_CRYPT\_20731]**{DRAFT} **Definition of API function**

*Symbol:* ExportPublicObject(const IOInterface &container, Serializable::FormatId formatId=Serializable::k

Id formatId=Serializable::kFormatDefault) noexcept=0;

5

140 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ExportPublicObject (const IOInterface &container, Serializable::Format

formatId the CryptoProvider specific identifier of the output format

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

*Parameters (in):* container the IOInterface that contains an object for export

if algId argument specifies a crypto algorithm different from public

PublicCtx [\(AlgId](#page-219-4) algId) noexcept=0; *Parameters (in):* algId identifier of the target signature crypto algorithm

**ara::crypto::cryp::CryptoProvider::CreateVerifierPublicCtx** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CreateVerifierPublicCtx(AlgId algId)

VerifierPublicCtx::Uptr >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::cryp::CryptoProvider::~CryptoProvider** d

*Syntax:* virtual ~CryptoProvider () noexcept=default;

**ara::crypto::cryp::CryptoProvider::ExportPublicObject** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

<span id="page-139-4"></span>FormatDefault)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

*Description:* Create a signature verification public key context.

*Kind:* function

*Return value:* ara::core::Result<

c*[\(RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_AP\\_00144\)](#page-18-5)*

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02107\)](#page-21-1)*

*Kind:* function

*Symbol:* ~CryptoProvider()

*Errors:*

4

if the container is empty

storing result

*Description:* Export publicly an object from a IOInterface (i.e. without an intermediate creation of a crypto

<span id="page-140-0"></span>**[SWS\_CRYPT\_20728]**{DRAFT} **Definition of API function**

*Symbol:* ExportSecuredObject(const CryptoObject &object, SymmetricKeyWrapperCtx &transport

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

flase

*Description:* Export a crypto object in a secure manner. if (serialized.empty() == true) then the

141 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[Ctx](#page-111-3) &transportContext) noexcept=0;

ExportSecuredObject (const [CryptoObject](#page-103-4) &object, [SymmetricKeyWrapper](#page-111-3)

transportContext the symmetric key wrap context initialized by a transport key (allowed usage: kAllowKeyExporting)

the wrapped crypto object data

if the transportContext is not initialized

method returns required size only, but content of the transportContext stays unchanged!

Only an exportable and completed object (i.e. that have a UUID) can be exported!

actual capacity required for the serialized data

if the container contains a secret crypto object

if (serialized.empty() == false), but its capacity is not enough for

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the object cannot be exported due to IsExportable() returning

if a key loaded to the transportContext doesn't have required attributes (note: it is an optional error condition for this method)

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Errors:*

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k EmptyContainer

ara::crypto::CryptoErrc::k UnexpectedValue

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k ModifiedResource

**ara::crypto::cryp::CryptoProvider::ExportSecuredObject** d

*Parameters (in):* object the crypto object for export

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k IncompleteArgState

ara::crypto::CryptoErrc::k IncompatibleObject

c*[\(RS\\_CRYPTO\\_02105,](#page-21-3) [RS\\_CRYPTO\\_02112\)](#page-22-2)*

ara::core::Vector< ara::core::Byte > >

object).

c*[\(RS\\_CRYPTO\\_02105,](#page-21-3) [RS\\_CRYPTO\\_02112\)](#page-22-2)*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

<span id="page-140-1"></span>Context)

<span id="page-141-1"></span>**[SWS\_CRYPT\_20729]**{DRAFT} **Definition of API function**

*Symbol:* ExportSecuredObject(const IOInterface &container, SymmetricKeyWrapperCtx &transport

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

data

*Description:* Export securely an object directly from an IOInterface (i.e. without an intermediate creation of a

<span id="page-141-0"></span>**[SWS\_CRYPT\_20722]**{DRAFT} **Definition of API function**

*Symbol:* GeneratePrivateKey(AlgId algId, AllowedUsageFlags allowedUsage, bool isSession=false) *Syntax:* virtual ara::core::Result< [PrivateKey::Uptrc](#page-222-6) > GeneratePrivateKey [\(Alg](#page-219-4)

UseObject)

5

142 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[Id](#page-219-4) algId, AllowedUsageFlags allowedUsage, bool isSession=false)

algId the identifier of target public-private key crypto algorithm

allowedUsage the flags that define a list of allowed transformations' types in which

isSession the "session" (or "temporary") attribute for the target key (if true)

<span id="page-141-2"></span>the target key can be used (see constants in scope of Restricted

smart unique pointer to the created private key object

[Ctx](#page-111-3) &transportContext) noexcept=0; *Parameters (in):* container the IOInterface that refers an object for export

ExportSecuredObject (const IOInterface &container, [SymmetricKeyWrapper](#page-111-3)

actual capacity required for the serialized data

if size of the serialized buffer is not enough for saving the output

if a key loaded to the transportContext doesn't have required attributes (note: it is an optional error condition for this method)

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

transportContext the symmetric key wrap context initialized by a transport key (allowed usage: kAllowKeyExporting)

if the container is empty

if the transportContext is not initialized

crypto object). This method can be used for re-exporting of just imported object but on another

**ara::crypto::cryp::CryptoProvider::ExportSecuredObject** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

> ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k EmptyContainer

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k IncompleteArgState

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k ModifiedResource

**ara::crypto::cryp::CryptoProvider::GeneratePrivateKey** d

transport key.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

noexcept=0;

PrivateKey::Uptrc >

c*[\(RS\\_CRYPTO\\_02105,](#page-21-3) [RS\\_CRYPTO\\_02112\)](#page-22-2)*

<span id="page-141-3"></span>Context)

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Parameters (in):*

*Errors:*

if allowedUsage argument is incompatible with target algorithm alg

<span id="page-142-2"></span>the target seed can be used (see constants in scope of Restricted

if allowedUsage argument is incompatible with target algorithm alg

Id (note: it is an optional error condition for this method)

unique smart pointer to generated SecretSeed object

Id (note: it is an optional error condition for this method)

4

*Description:* Allocate a new private key context of correspondent type and generates the key value randomly.

savable/non-session or exportable) key must generate own COUID!

c*[\(RS\\_CRYPTO\\_02003,](#page-18-4) [RS\\_CRYPTO\\_02101,](#page-20-3) [RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_-](#page-21-1)*

<span id="page-142-1"></span>**[SWS\_CRYPT\_20723]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [SecretSeed::Uptrc](#page-223-5) > GenerateSeed [\(AlgId](#page-219-4) alg

algId the identifier of target crypto algorithm

UseObject)

<span id="page-142-0"></span>**[SWS\_CRYPT\_20721]**{DRAFT} **Definition of API function**

*Symbol:* GenerateSymmetricKey(AlgId algId, AllowedUsageFlags allowedUsage, bool isSession=true) *Syntax:* virtual ara::core::Result< [SymmetricKey::Uptrc](#page-225-7) > GenerateSymmetricKey

<span id="page-142-3"></span>5

143 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* algId the identifier of target symmetric crypto algorithm

[\(AlgId](#page-219-4) algId, AllowedUsageFlags allowedUsage, bool isSession=true)

*[02107,](#page-21-1) [RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_02111,](#page-22-4) [RS\\_CRYPTO\\_02115\)](#page-22-1)*

*Symbol:* GenerateSeed(AlgId algId, SecretSeed::Usage allowedUsage, bool isSession=true)

A common COUID should be shared for both private and public keys. Any serializable (i.e.

Id, SecretSeed::Usage allowedUsage, bool isSession=true) noexcept=0;

allowedUsage the lags that define a list of allowed transformations' types in which

<span id="page-142-4"></span>isSession the "session" (or "temporary") attribute of the target seed (if true)

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k IncompatibleArguments

**ara::crypto::cryp::CryptoProvider::GenerateSeed** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

Seed::Uptrc >

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

noexcept=0;

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k IncompatibleArguments

*Errors:* if algId has an unsupported value

*Description:* Generate a random Secret Seed object of requested algorithm.

**ara::crypto::cryp::CryptoProvider::GenerateSymmetricKey** d

*Errors:* if algId has an unsupported value

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result< Secret

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

*Parameters (in):*

4

UseObject)

*Description:* Allocate a new symmetric key object and fill it by a new randomly generated value. Any

*[02107,](#page-21-1) [RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_02111,](#page-22-4) [RS\\_CRYPTO\\_02115\)](#page-22-1)*

**ara::crypto::cryp::CryptoProvider::GetPayloadStorageSize** d

*Parameters (in):* cryptoObjectType the type of the target object

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k IncompatibleArguments

*Symbol:* GetPayloadStorageSize(CryptoObjectType cryptoObjectType, AlgId algId)

*Errors:* if any argument has an unsupported value

c*[\(RS\\_CRYPTO\\_02003,](#page-18-4) [RS\\_CRYPTO\\_02101,](#page-20-3) [RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_-](#page-21-1)*

<span id="page-143-0"></span>**[SWS\_CRYPT\_20725]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< std::size\_t > GetPayloadStorageSize (Crypto

*Description:* Return minimally required capacity of a key slot for saving of the object's payload. Returned

144 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ObjectType cryptoObjectType, [AlgId](#page-219-4) algId) const noexcept=0;

algId a CryptoProvider algorithm ID of the target object

(persistent or volatile)

if the arguments are incompatible

value does not take into account the object's meta-information properties, but their size is fixed and common for all crypto objects independently from their actual type. During an allocation of a TrustedContainer, Crypto Providers (and Key Storage Providers) reserve space for an object's meta-information automatically, according to their implementation details.

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

SymmetricKey::Uptrc >

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k IncompatibleArguments

TRNG).

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

std::size\_t >

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Errors:* if algId has an unsupported value

allowedUsage the flags that define a list of allowed transformations' types in which

isSession the "session" (or "temporary") attribute of the target key (if true)

serializable (i.e. savable/non-session or exportable) key must generate own COUID! By default Crypto Provider should use an internal instance of a best from all supported RNG (ideally

the target key can be used (see constants in scope of Restricted

if allowedUsage argument is incompatible with target algorithm alg

<span id="page-143-1"></span>minimal size required for storing of the object in a TrustedContainer

smart unique pointer to the created symmetric key object

Id (note: it is an optional error condition for this method)

<span id="page-144-0"></span>**[SWS\_CRYPT\_20724]**{DRAFT} **Definition of API function**

*Symbol:* GetSerializedSize(CryptoObjectType cryptoObjectType, AlgId algId, Serializable::FormatId

*Syntax:* virtual ara::core::Result< std::size\_t > GetSerializedSize (Crypto

format

<span id="page-144-1"></span>**[SWS\_CRYPT\_20732]**{DRAFT} **Definition of API function**

*Symbol:* ImportPublicObject(IOInterface &container, ReadOnlyMemRegion serialized, CryptoObjectType

Object=CryptoObjectType::kUndefined) noexcept=0;

object 5

145 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

&container, ReadOnlyMemRegion serialized, CryptoObjectType expected

serialized the memory region that contains a securely serialized object that should be imported to the IOInterface

<span id="page-144-2"></span>if the serialized contains incorrect data

object type differs from the expected one

if (expectedObject != CryptoObjectType::kUnknown), but the actual

if capacity of the container is not enough to save the de-serialized

expectedObject the expected object type (default value CryptoObjectType::k Unknown means without check)

*Syntax:* virtual ara::core::Result< void > ImportPublicObject (IOInterface

expectedObject=CryptoObjectType::kUndefined)

*Parameters (out):* container the IOInterface for storing of the imported object

cryptoObjectType the type of the target object

ObjectType cryptoObjectType, [AlgId](#page-219-4) algId, Serializable::FormatId

formatId the Crypto Provider specific identifier of the output format

if any pair of the arguments are incompatible

size required for storing of the object serialized in the specified

formatId=Serializable::kFormatDefault) const noexcept=0;

algId the Crypto Provider algorithm ID of the target object

**ara::crypto::cryp::CryptoProvider::GetSerializedSize** d

formatId=Serializable::kFormatDefault)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

std::size\_t >

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

*Return value:* ara::core::Result< void > –

ara::crypto::CryptoErrc::k UnexpectedValue

ara::crypto::CryptoErrc::k BadObjectType

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k IncompatibleArguments

**ara::crypto::cryp::CryptoProvider::ImportPublicObject** d

*Errors:* if any argument has an unsupported value

*Description:* Return required buffer size for serialization of an object in specific format.

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Parameters (in):*

*Errors:*

*Parameters (in):*

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the IOInterface is not opened writable.

processing (without allocation of a crypto object). If (expectedObject != CryptoObject Type::kUnknown) and an actual object type differs from the expected one then this method

<span id="page-145-1"></span>WrapperCtx &transportContext, CryptoObjectType expectedObject=CryptoObjectType::k

serialized, [SymmetricKeyWrapperCtx](#page-111-3) &transportContext, CryptoObjectType

serialized the memory region that contains a securely serialized object that should be imported to the IOInterface transportContext the symmetric key wrap context initialized by a transport key (allowed usage: kAllowKeyImporting)

expectedObject the expected object type (default value CryptoObjectType::k Unknown means without check)

TR\_SecureHardwareExtensions.

if the serialized contains incorrect data

object type differs from the expected one

if the IOInterface is not opened writeable.

if the transportContext is not initialized

a byte-vector containing the (optional) response to the caller, e.g. empty Vector or messages M4 and M5 as specified by AUTOSAR\_

if (expectedObject != CryptoObjectType::kUnknown), but the actual

if a key loaded to the transportContext doesn't have required attributes (note: it is an optional error condition for this method)

if capacity of the container is not enough to save the deserialized

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

ImportSecuredObject (IOInterface &container, ReadOnlyMemRegion

expectedObject=CryptoObjectType::kUndefined) noexcept=0;

4

*Description:* Import publicly serialized object to a storage location pointed to by an IOInterface for following

fails. If the serialized contains incorrect data then this method fails.

<span id="page-145-0"></span>**[SWS\_CRYPT\_20730]**{DRAFT} **Definition of API function**

*Symbol:* ImportSecuredObject(IOInterface &container, ReadOnlyMemRegion serialized, SymmetricKey

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

*Parameters (out):* container the IOInterface for storing of the imported object

object

*Description:* Import securely serialized object to the persistent or volatile storage represented by an

146 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ara::crypto::CryptoErrc::k ModifiedResource

ara::crypto::CryptoErrc::k UnreservedResource

**ara::crypto::cryp::CryptoProvider::ImportSecuredObject** d

c*[\(RS\\_CRYPTO\\_02105,](#page-21-3) [RS\\_CRYPTO\\_02112\)](#page-22-2)*

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

Undefined)

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k UnexpectedValue

ara::crypto::CryptoErrc::k BadObjectType

ara::crypto::CryptoErrc::k IncompleteArgState

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k ModifiedResource

ara::crypto::CryptoErrc::k UnreservedResource

c*[\(RS\\_CRYPTO\\_02105,](#page-21-3) [RS\\_CRYPTO\\_02112\)](#page-22-2)*

IOInterface for following processing.

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Parameters (in):*

*Errors:*

<span id="page-146-0"></span>**[SWS\_CRYPT\_20733]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [CryptoObject::Uptrc](#page-217-4) > LoadObject (const

Provider

*Notes:* This method is one of the "binding" methods between a CryptoProvider and the Key Storage

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02002,](#page-18-3) [RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_-](#page-20-5)*

<span id="page-146-1"></span>**[SWS\_CRYPT\_20764]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [PrivateKey::Uptrc](#page-222-6) > LoadPrivateKey (const

Provider

147 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* container the IOInterface that contains the crypto object for loading

IOInterface &container) noexcept=0;

<span id="page-146-2"></span>unique smart pointer to the created object

if the container is empty

if the container content is damaged

<span id="page-146-3"></span>unique smart pointer to the PrivateKey

if the container content is damaged

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource belongs to another, incompatible Crypto

if the container is empty

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource belongs to another, incompatible Crypto

*Parameters (in):* container the IOInterface that contains the crypto object for loading

IOInterface &container) noexcept=0;

**ara::crypto::cryp::CryptoProvider::LoadObject** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* LoadObject(const IOInterface &container)

Object::Uptrc >

ResourceFault

Provider.

ara::crypto::CryptoErrc::k EmptyContainer

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k ModifiedResource

ara::crypto::CryptoErrc::k IncompatibleObject

*Description:* Load any crypto object from the IOInterface provided.

**ara::crypto::cryp::CryptoProvider::LoadPrivateKey** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* LoadPrivateKey(const IOInterface &container)

PrivateKey::Uptrc >

ara::crypto::CryptoErrc::k EmptyContainer

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k ModifiedResource

ara::crypto::CryptoErrc::k IncompatibleObject

*Description:* Load a private key from the IOInterface provided.

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02002\)](#page-18-3)*

ResourceFault

*Return value:* ara::core::Result< Crypto

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept

*Errors:*

*[02006\)](#page-20-5)*

*Errors:*

<span id="page-147-0"></span>**[SWS\_CRYPT\_20763]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [PublicKey::Uptrc](#page-222-7) > LoadPublicKey (const

Provider

<span id="page-147-1"></span>**[SWS\_CRYPT\_20765]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [SecretSeed::Uptrc](#page-223-5) > LoadSecretSeed (const

Provider

148 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* container the IOInterface that contains the crypto object for loading

IOInterface &container) noexcept=0;

<span id="page-147-2"></span>unique smart pointer to the PublicKey

if the container content is damaged

<span id="page-147-3"></span>unique smart pointer to the SecretSeed

if the container content is damaged

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource belongs to another, incompatible Crypto

if the container is empty

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource belongs to another, incompatible Crypto

if the container is empty

*Parameters (in):* container the IOInterface that contains the crypto object for loading

IOInterface &container) noexcept=0;

**ara::crypto::cryp::CryptoProvider::LoadPublicKey** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* LoadPublicKey(const IOInterface &container)

Key::Uptrc >

ResourceFault

ara::crypto::CryptoErrc::k EmptyContainer

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k ModifiedResource

ara::crypto::CryptoErrc::k IncompatibleObject

**ara::crypto::cryp::CryptoProvider::LoadSecretSeed** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

Seed::Uptrc >

ResourceFault

ara::crypto::CryptoErrc::k EmptyContainer

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k ModifiedResource

ara::crypto::CryptoErrc::k IncompatibleObject

*Description:* Load secret seed from the IOInterface provided.

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02002\)](#page-18-3)*

*Symbol:* LoadSecretSeed(const IOInterface &container)

*Description:* Load a public key from the IOInterface provided.

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02002\)](#page-18-3)*

*Kind:* function

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept

*Errors:*

*Return value:* ara::core::Result< Secret

*Errors:*

*Return value:* ara::core::Result< Public

<span id="page-148-0"></span>**[SWS\_CRYPT\_20762]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [SymmetricKey::Uptrc](#page-225-7) > LoadSymmetricKey (const IOInterface &container) noexcept=0; *Parameters (in):* container the IOInterface that contains the crypto object for loading

Provider

<span id="page-148-2"></span>**[SWS\_CRYPT\_29023]**{DRAFT} **Definition of API function**

*Description:* Get block (or internal buffer) size of the base algorithm. For digest, byte-wise stream cipher and

<span id="page-148-1"></span>**[SWS\_CRYPT\_29021]**{DRAFT} **Definition of API function**

*Syntax:* virtual std::size\_t GetMaxInputSize (bool suppressPadding=false) const

<span id="page-148-3"></span>5

149 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

RNG contexts it is an informative method, intended only for optimization of the interface usage.

<span id="page-148-4"></span>unique smart pointer to the SymmetricKey

if the container content is damaged

if the underlying resource has been modified after the IOInterface has been opened, i.e., the IOInterface has been invalidated.

if the underlying resource belongs to another, incompatible Crypto

if the container is empty

**ara::crypto::cryp::CryptoProvider::LoadSymmetricKey** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

*Symbol:* LoadSymmetricKey(const IOInterface &container)

SymmetricKey::Uptrc >

ara::crypto::CryptoErrc::k EmptyContainer

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k ModifiedResource

ara::crypto::CryptoErrc::k IncompatibleObject

*Description:* Load a symmetric key from the IOInterface provided.

**ara::crypto::cryp::CryptoService::GetBlockSize** d

*Header file:* #include "ara/crypto/cryp/crypto\_service.h" *Scope:* [class ara::crypto::cryp::CryptoService](#page-104-4)

*Return value:* std::size\_t size of the block in bytes

**ara::crypto::cryp::CryptoService::GetMaxInputSize** d

*Header file:* #include "ara/crypto/cryp/crypto\_service.h" *Scope:* [class ara::crypto::cryp::CryptoService](#page-104-4)

*Symbol:* GetMaxInputSize(bool suppressPadding=false)

noexcept=0;

*Syntax:* virtual std::size\_t GetBlockSize () const noexcept=0;

ResourceFault

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02002\)](#page-18-3)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Symbol:* GetBlockSize()

*Errors:*

<span id="page-149-3"></span>whole space of the plain data block is used for the payload only

whole space of the plain data block is used for the payload only

4 *Parameters (in):* suppressPadding if true then the method calculates the size for the case when the

*Description:* Get maximum expected size of the input data block. suppressPadding argument and it will be

<span id="page-149-2"></span>**[SWS\_CRYPT\_29022]**{DRAFT} **Definition of API function**

*Syntax:* virtual std::size\_t GetMaxOutputSize (bool suppressPadding=false)

*Return value:* std::size\_t maximum size of the output data block in bytes

*Parameters (in):* suppressPadding if true then the method calculates the size for the case when the

*Description:* Get maximum possible size of the output data block. If (IsEncryption() == true) then a

<span id="page-149-0"></span>**[SWS\_CRYPT\_30216]**{DRAFT} **Definition of API function**

*Syntax:* [CryptoProvider](#page-103-3) & operator= (const [CryptoProvider](#page-103-3) &other)=delete;

<span id="page-149-1"></span>**[SWS\_CRYPT\_30217]**{DRAFT} **Definition of API function**

5

150 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

value returned by this method is independent from the suppressPadding argument and will be

*Return value:* std::size\_t maximum size of the input data block in bytes

equal to the block size.

**ara::crypto::cryp::CryptoService::GetMaxOutputSize** d

*Header file:* #include "ara/crypto/cryp/crypto\_service.h" *Scope:* [class ara::crypto::cryp::CryptoService](#page-104-4)

*Symbol:* GetMaxOutputSize(bool suppressPadding=false)

const noexcept=0;

equal to the block size.

**ara::crypto::cryp::CryptoProvider::operator=** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* operator=(const CryptoProvider &other)

**ara::crypto::cryp::CryptoProvider::operator=** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* operator=(CryptoProvider &&other)

*Description:* Copy-assign another CryptoProvider to this instance.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

4

<span id="page-150-0"></span>**[SWS\_CRYPT\_41005]**{DRAFT} **Definition of API function**

<span id="page-150-1"></span>**[SWS\_CRYPT\_41006]**{DRAFT} **Definition of API function**

<span id="page-150-2"></span>**[SWS\_CRYPT\_20802]**{DRAFT} **Definition of API function**

*Syntax:* virtual [CryptoService::Uptr](#page-219-6) GetCryptoService () const noexcept=0;

151 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [CryptoProvider](#page-103-3) & operator= [\(CryptoProvider](#page-103-3) &&other)=delete;

*Description:* Move-assign another CryptoProvider to this instance.

**ara::crypto::cryp::CryptoProvider::CryptoProvider** d

**ara::crypto::cryp::CryptoProvider::CryptoProvider** d

*Syntax:* CryptoProvider (CryptoProvider &&)=delete;

**ara::crypto::cryp::DecryptorPrivateCtx::GetCryptoService** d

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-104-5)

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CryptoProvider(CryptoProvider &&)

*Syntax:* CryptoProvider (const CryptoProvider &)=delete;

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3) *Symbol:* CryptoProvider(const CryptoProvider &)

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Description:* Copy-Constructor.

*Description:* Move-Constructor.

*Symbol:* GetCryptoService()

*Return value:* CryptoService::Uptr –

*Description:* Get CryptoService instance.

<span id="page-151-1"></span>**[SWS\_CRYPT\_20812]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. Encryption with

<span id="page-151-0"></span>**[SWS\_CRYPT\_20811]**{DRAFT} **Definition of API function**

152 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ProcessBlock (ReadOnlyMemRegion in, bool suppressPadding=false) const

suppressPadding if true then the method doesn't apply the padding, but the payload should fill the whole block of the plain data

data block has incorrect content

<span id="page-151-2"></span>actual size of output data (it always <= out.size()) or 0 if the input

if the mentioned above rules about the input size is violated

if the context was not initialized by a key value

(suppressPadding == true) expects that: in.size() == GetMaxInputSize(true) && out.size() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects that: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.size() >= GetMaxOutputSize(false). Decryption expects that: in.size() == GetMaxInputSize() && out.size() >= GetMaxOutputSize(suppress

Padding). The case (out.size() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppressPadding == true) the actual size of plain text should be equal to full size of the plain data block (defined

if the out.size() is not enough to store the transformation result

**ara::crypto::cryp::DecryptorPrivateCtx::ProcessBlock** d

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-104-5)

noexcept=0; *Parameters (in):* in the input data block

> ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k UninitializedContext

by the algorithm)!

**ara::crypto::cryp::DecryptorPrivateCtx::Reset** d

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context.

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-104-5)

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Errors:*

<span id="page-152-2"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

if the digest calculation was not finished by a call of the Finish()

if the buffered digest belongs to a MAC/HMAC/AE/AEAD context, which was initialized by a key without kAllowSignature permission, but actual size of requested digest is less than 8 bytes (it is a

<span id="page-152-0"></span>**[SWS\_CRYPT\_20810]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > SetKey (const [PrivateKey](#page-107-5) &key)

context

<span id="page-152-1"></span>**[SWS\_CRYPT\_29013]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< bool > Compare (ReadOnlyMemRegion expected,

starting *Return value:* ara::core::Result< bool > true if the expected bytes sequence is identical to first bytes of

method

*Description:* Compare the calculated digest against an expected value. Entire digest value is kept in the

153 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

calculated digest

offset position of the first byte in calculated digest for the comparison

protection from the brute-force attack)

context up to next call Start(), therefore any its part can be verified again or extracted. If (full\_digest\_size <= offset) || (expected.size() == 0) then return false; else comparison\_size = min(expected.size(), (full\_digest\_size - offset))

bytes. This method can be implemented as "inline" after standartization of function

std::size\_t offset=0) const noexcept=0; *Parameters (in):* expected the memory region containing an expected digest value

**ara::crypto::cryp::DecryptorPrivateCtx::SetKey** d

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-104-5)

> ara::crypto::CryptoErrc::k IncompatibleObject

> ara::crypto::CryptoErrc::k

*Description:* Set (deploy) a key to the decryptor private algorithm context.

*Symbol:* Compare(ReadOnlyMemRegion expected, std::size\_t offset=0)

ara::crypto::CryptoErrc::k ProcessingNotFinished

ara::crypto::CryptoErrc::k BruteForceRisk

ara::core::memcmp().

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

**ara::crypto::cryp::DigestService::Compare** d

*Header file:* #include "ara/crypto/cryp/digest\_service.h" *Scope:* [class ara::crypto::cryp::DigestService](#page-104-6)

noexcept=0; *Parameters (in):* key the source key object

*Symbol:* SetKey(const PrivateKey &key)

*Return value:* ara::core::Result< void > –

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Errors:*

*Errors:*

<span id="page-153-0"></span>**[SWS\_CRYPT\_29012]**{DRAFT} **Definition of API function**

<span id="page-153-2"></span>**[SWS\_CRYPT\_29015]**{DRAFT} **Definition of API function**

*Return value:* bool true if a previously started stream processing was finished by a call

<span id="page-153-1"></span>**[SWS\_CRYPT\_29014]**{DRAFT} **Definition of API function**

*Return value:* bool true if the processing was start by a call of the Start() methods and

154 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

was not finished yet

of the Finish() or FinishBytes() methods

*Syntax:* virtual std::size\_t GetDigestSize () const noexcept=0;

*Return value:* std::size\_t size of the full output from this digest-function in bytes

**ara::crypto::cryp::DigestService::GetDigestSize** d

*Header file:* #include "ara/crypto/cryp/digest\_service.h" *Scope:* [class ara::crypto::cryp::DigestService](#page-104-6)

**ara::crypto::cryp::DigestService::IsFinished** d

*Header file:* #include "ara/crypto/cryp/digest\_service.h" *Scope:* [class ara::crypto::cryp::DigestService](#page-104-6)

**ara::crypto::cryp::DigestService::IsStarted** d

*Header file:* #include "ara/crypto/cryp/digest\_service.h" *Scope:* [class ara::crypto::cryp::DigestService](#page-104-6)

*Syntax:* virtual bool IsFinished () const noexcept=0;

*Description:* Check current status of the stream processing: finished or no.

*Syntax:* virtual bool IsStarted () const noexcept=0;

*Description:* Check current status of the stream processing: started or no.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Symbol:* IsFinished()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Symbol:* IsStarted()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Symbol:* GetDigestSize()

*Description:* Get the output digest size.

<span id="page-154-0"></span>**[SWS\_CRYPT\_21002]**{DRAFT} **Definition of API function**

*Syntax:* virtual [CryptoService::Uptr](#page-219-6) GetCryptoService () const noexcept=0;

<span id="page-154-1"></span>**[SWS\_CRYPT\_21012]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

*Errors:* if the mentioned above rules about the input size is violated

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration. Encryption with

155 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ProcessBlock (ReadOnlyMemRegion in, bool suppressPadding=false) const

suppressPadding if true then the method doesn't apply the padding, but the payload should fill the whole block of the plain data

if the context was not initialized by a key value

(suppressPadding == true) expects that: in.size() == GetMaxInputSize(true) && out.size() >= GetMaxOutputSize(true). Encryption with (suppressPadding == false) expects that: in.size() <= GetMaxInputSize(false) && in.size() > 0 && out.size() >= GetMaxOutputSize(false). Decryption expects that: in.size() == GetMaxInputSize() && out.size() >= GetMaxOutputSize(suppress

Padding). The case (out.size() < GetMaxOutputSize()) should be used with caution, only if you are strictly certain about the size of the output data! In case of (suppressPadding == true) the actual size of plain text should be equal to full size of the plain data block (defined

data block has incorrect content

<span id="page-154-3"></span><span id="page-154-2"></span>actual size of output data (it always <= out.size()) or 0 if the input

**ara::crypto::cryp::EncryptorPublicCtx::GetCryptoService** d

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-105-4)

**ara::crypto::cryp::EncryptorPublicCtx::ProcessBlock** d

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-105-4)

noexcept=0; *Parameters (in):* in the input data block

> ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

by the algorithm)!

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Symbol:* GetCryptoService()

*Return value:* CryptoService::Uptr –

*Description:* Get CryptoService instance.

<span id="page-155-1"></span>**[SWS\_CRYPT\_21011]**{DRAFT} **Definition of API function**

<span id="page-155-0"></span>**[SWS\_CRYPT\_21010]**{DRAFT} **Definition of API function**

<span id="page-155-3"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

*Syntax:* virtual ara::core::Result< void > SetKey (const [PublicKey](#page-107-6) &key)

context

<span id="page-155-2"></span>**[SWS\_CRYPT\_29041]**{DRAFT} **Definition of API function**

156 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::cryp::EncryptorPublicCtx::Reset** d

*Return value:* ara::core::Result< void > –

*Symbol:* SetKey(const PublicKey &key)

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context.

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-105-4)

**ara::crypto::cryp::EncryptorPublicCtx::SetKey** d

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-105-4)

noexcept=0; *Parameters (in):* key the source key object

> ara::crypto::CryptoErrc::k IncompatibleObject

> ara::crypto::CryptoErrc::k

*Description:* Set (deploy) a key to the encryptor public algorithm context.

**ara::crypto::cryp::ExtensionService::~ExtensionService** d

*Syntax:* virtual ~ExtensionService () noexcept=default;

UsageViolation

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Symbol:* ~ExtensionService()

*Errors:*

<span id="page-156-1"></span>**[SWS\_CRYPT\_29045]**{DRAFT} **Definition of API function**

*Syntax:* virtual std::size\_t GetActualKeyBitLength () const noexcept=0; *Return value:* std::size\_t actual length of a key (now set to the algorithm context) in bits

*Description:* Get actual bit-length of a key loaded to the context. If no key was set to the context yet then 0 is

<span id="page-156-2"></span>**[SWS\_CRYPT\_29047]**{DRAFT} **Definition of API function**

*Description:* Get the COUID of the key deployed to the context this extension service is attached to. If no key was set to the context yet then an empty COUID (Nil) is returned.

<span id="page-156-0"></span>**[SWS\_CRYPT\_29046]**{DRAFT} **Definition of API function**

*Description:* Get allowed usages of this context (according to the key object attributes loaded to this context).

157 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

If the context is not initialized by a key object yet then zero (all flags are reset) must be returned.

*Syntax:* virtual AllowedUsageFlags GetAllowedUsage () const noexcept=0; *Return value:* AllowedUsageFlags a combination of bit-flags that specifies allowed usages of the context

*Syntax:* virtual CryptoObjectUid GetActualKeyCOUID () const noexcept=0;

**ara::crypto::cryp::ExtensionService::GetActualKeyBitLength** d

**ara::crypto::cryp::ExtensionService::GetActualKeyCOUID** d

*Return value:* CryptoObjectUid the COUID of the CryptoObject

**ara::crypto::cryp::ExtensionService::GetAllowedUsage** d

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

returned.

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Symbol:* GetAllowedUsage()

*Symbol:* GetActualKeyCOUID()

*Symbol:* GetActualKeyBitLength()

<span id="page-157-1"></span>**[SWS\_CRYPT\_29044]**{DRAFT} **Definition of API function**

<span id="page-157-0"></span>**[SWS\_CRYPT\_29043]**{DRAFT} **Definition of API function**

<span id="page-157-2"></span>**[SWS\_CRYPT\_29048]**{DRAFT} **Definition of API function**

*Syntax:* virtual bool IsKeyBitLengthSupported (std::size\_t keyBitLength) const

*Return value:* bool true if provided value of the key length is supported by the context

158 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::cryp::ExtensionService::GetMaxKeyBitLength** d

*Syntax:* virtual std::size\_t GetMaxKeyBitLength () const noexcept=0;

*Syntax:* virtual std::size\_t GetMinKeyBitLength () const noexcept=0;

*Return value:* std::size\_t minimal supported length of the key in bits

**ara::crypto::cryp::ExtensionService::IsKeyBitLengthSupported** d

*Return value:* std::size\_t maximal supported length of the key in bits

**ara::crypto::cryp::ExtensionService::GetMinKeyBitLength** d

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

*Description:* Get maximal supported key length in bits.

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

*Description:* Get minimal supported key length in bits.

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

noexcept=0; *Parameters (in):* keyBitLength length of the key in bits

*Symbol:* IsKeyBitLengthSupported(std::size\_t keyBitLength)

*Description:* Verify supportness of specific key length by the context.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Symbol:* GetMinKeyBitLength()

*Symbol:* GetMaxKeyBitLength()

<span id="page-158-3"></span>**[SWS\_CRYPT\_29049]**{DRAFT} **Definition of API function**

<span id="page-158-0"></span>**[SWS\_CRYPT\_30218]**{DRAFT} **Definition of API function**

*Syntax:* [ExtensionService](#page-105-6) & operator= (const [ExtensionService](#page-105-6) &other)=delete;

<span id="page-158-1"></span>**[SWS\_CRYPT\_30219]**{DRAFT} **Definition of API function**

<span id="page-158-2"></span>**[SWS\_CRYPT\_41007]**{DRAFT} **Definition of API function**

159 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [ExtensionService](#page-105-6) & operator= [\(ExtensionService](#page-105-6) &&other)=delete;

**ara::crypto::cryp::ExtensionService::IsKeyAvailable** d

*Syntax:* virtual bool IsKeyAvailable () const noexcept=0; *Return value:* bool FALSE if no key has been set

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

*Description:* Check if a key has been set to this context.

**ara::crypto::cryp::ExtensionService::operator=** d

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6) *Symbol:* operator=(const ExtensionService &other)

**ara::crypto::cryp::ExtensionService::operator=** d

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6) *Symbol:* operator=(ExtensionService &&other)

*Description:* Move-assign another ExtensionService to this instance.

**ara::crypto::cryp::ExtensionService::ExtensionService** d

*Syntax:* ExtensionService (const ExtensionService &)=delete;

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6) *Symbol:* ExtensionService(const ExtensionService &)

*Description:* Copy-assign another ExtensionService to this instance.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Description:* Copy-Constructor.

*Symbol:* IsKeyAvailable()

<span id="page-159-1"></span>**[SWS\_CRYPT\_41008]**{DRAFT} **Definition of API function**

<span id="page-159-0"></span>**[SWS\_CRYPT\_21115]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

Start() *Description:* Finish the digest calculation Only after call of this method the digest can be signed, verified,

<span id="page-159-2"></span>**[SWS\_CRYPT\_21102]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

*Syntax:* virtual [DigestService::Uptr](#page-220-4) GetDigestService () const noexcept=0;

160 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Errors:* if Start() has not been successfully called before.

output data buffer

if Update() has not been called successfully after the last call to

**ara::crypto::cryp::ExtensionService::ExtensionService** d

*Syntax:* ExtensionService (ExtensionService &&)=delete;

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6) *Symbol:* ExtensionService(ExtensionService &&)

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3)

> ara::core::Vector< ara::core::Byte > >

<span id="page-159-3"></span>Finish () noexcept=0;

ara::crypto::CryptoErrc::k ProcessingNotStarted

ara::crypto::CryptoErrc::k InvalidUsageOrder

extracted or compared.

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3)

c*[\(RS\\_CRYPTO\\_02302,](#page-24-4) [RS\\_CRYPTO\\_02205\)](#page-23-0)*

**FunctionCtx::GetDigestService** d

*Symbol:* GetDigestService()

*Return value:* DigestService::Uptr –

*Description:* Get DigestService instance.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

**FunctionCtx::Finish** d

*Kind:* function

*Symbol:* Finish()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Return value:* ara::core::Result<

*Description:* Move-Constructor.

<span id="page-160-5"></span>Vector of bytes storing the requested digest fragment (or fully)

if the digest calculation was not finished by a call of the Finish()

<span id="page-160-0"></span>**[SWS\_CRYPT\_21116]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > Get Digest (std::size\_t offset=0) const noexcept=0; *Parameters (in):* offset position of the first byte of digest that should be placed to the output buffer

method *Description:* Get requested part of calculated digest. Entire digest value is kept in the context up to next call

<span id="page-160-2"></span>**[SWS\_CRYPT\_21118]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

*Description:* Initialize the context for a new data stream processing or generation (depending on the primitive)

<span id="page-160-1"></span>**[SWS\_CRYPT\_21110]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

<span id="page-160-3"></span>5

161 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result< void > Start (ReadOnlyMemRegion iv)

Start(), therefore any its part can be extracted again or verified. This method can be implemented as "inline" after standartization of function ara::core::memcpy().

the configured hash function expected an IV

**FunctionCtx::GetDigest** d

*Kind:* function

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3)

> ara::core::Vector< ara::core::Byte > >

ProcessingNotFinished

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3)

<span id="page-160-4"></span>MissingArgument

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3)

noexcept=0;

*Symbol:* Start(ReadOnlyMemRegion iv)

without IV.

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

*Syntax:* virtual ara::core::Result< void > Start () noexcept=0;

*Symbol:* GetDigest(std::size\_t offset=0)

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

**FunctionCtx::Start** d

*Kind:* function

*Symbol:* Start()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

**FunctionCtx::Start** d

*Kind:* function

if the size of provided IV is not supported (i.e. if it is not enough for

<span id="page-161-2"></span>if the size of provided IV is not supported (i.e. if it is not enough for

if the base algorithm (or its current implementation) principally

if the base algorithm (or its current implementation) principally doesn't support the IV variation, but provided IV value is not empty,

4

the initialization)

i.e. if (iv.empty() == false)

primitive). If IV size is greater than maximally supported by the algorithm then an

*Parameters (in):* iv an optional Initialization Vector (IV) or "nonce" value

*Description:* Initialize the context for a new data stream processing or generation (depending on the

*Syntax:* virtual ara::core::Result< void > Start (const [SecretSeed](#page-108-5) &iv)

*Description:* Initialize the context for a new data stream processing or generation (depending on the

implementation may use the leading bytes only from the sequence.

<span id="page-161-1"></span>**[SWS\_CRYPT\_21112]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

*Syntax:* virtual ara::core::Result< void > Update (const [RestrictedUseObject](#page-108-4)

<span id="page-161-3"></span>5

162 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* in a part of input message that should be processed

*Parameters (in):* iv the Initialization Vector (IV) or "nonce" object

implementation may use the leading bytes only from the sequence.

<span id="page-161-0"></span>**[SWS\_CRYPT\_21111]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

the initialization)

doesn't support the IV variation

primitive). If IV size is greater than maximally supported by the algorithm then an

*Return value:* ara::core::Result< void > –

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k

Unsupported

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3)

noexcept=0;

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k

Unsupported

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3) *Symbol:* Update(const RestrictedUseObject &in)

&in) noexcept=0;

*Return value:* ara::core::Result< void > –

*Symbol:* Start(const SecretSeed &iv)

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

**FunctionCtx::Start** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

**FunctionCtx::Update** d

*Kind:* function

*Exception Safety:* noexcept

*Errors:*

*Errors:*

if the digest calculation was not initiated by a call of the Start()

<span id="page-162-2"></span>if the digest calculation was not initiated by a call of the Start()

<span id="page-162-3"></span>if the digest calculation was not initiated by a call of the Start()

4

method *Description:* Update the digest calculation context by a new part of the message. This method is dedicated for cases then the RestrictedUseObject is a part of the "message".

<span id="page-162-0"></span>**[SWS\_CRYPT\_21113]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

*Syntax:* virtual ara::core::Result< void > Update (ReadOnlyMemRegion in)

method

<span id="page-162-1"></span>**[SWS\_CRYPT\_21114]**{DRAFT} **Definition of API function ara::crypto::cryp::Hash**

*Syntax:* virtual ara::core::Result< void > Update (std::uint8\_t in) noexcept=0;

method *Description:* Update the digest calculation context by a new part of the message. This method is convenient

163 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* in a part of the input message that should be processed

*Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

**FunctionCtx::Update** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

**FunctionCtx::Update** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Symbol:* Update(std::uint8\_t in)

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

*Errors:* ara::crypto::CryptoErrc::k

ProcessingNotStarted

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3) *Symbol:* Update(ReadOnlyMemRegion in)

noexcept=0;

ProcessingNotStarted

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3)

ProcessingNotStarted

for processing of constant tags.

*Description:* Update the digest calculation context by a new part of the message.

*Parameters (in):* in a byte value that is a part of input message

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

<span id="page-163-0"></span>**[SWS\_CRYPT\_21312]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Symbol:* AgreeKey(const PublicKey &otherSideKey, CryptoAlgId targetAlgId, AllowedUsageFlags allowed

key-length) allowedUsage the allowed usage scope of the target key

of the target key)

*Syntax:* virtual ara::core::Result< [SymmetricKey::Uptrc](#page-225-7) > AgreeKey (const

Usage, ara::core::Optional< ReadOnlyMemRegion > salt, ara::core::Optional< ReadOnlyMem

[PublicKey](#page-107-6) &otherSideKey, CryptoAlgId targetAlgId, AllowedUsageFlags allowedUsage, ara::core::Optional< ReadOnlyMemRegion > salt,

ara::core::Optional< ReadOnlyMemRegion > ctxLabel) const noexcept=0;

targetAlgId identifier of the target symmetric algorithm (also defines a target

salt an optional salt value (if used, it should be unique for each instance

purpose of the target key and/or communication parties)

a unique pointer to SymmetricKey object, which contains the computed shared secret or key material produced by the

if the public and private keys correspond to different algorithms

ctxLabel an optional application specific "context label" (it can identify

private key and a public key of another side. Produced SymmetricKey object has following attributes: session, non-exportable. This method can be used for direct production of the target

[Key](#page-107-6) &otherSideKey, ara::core::Optional< AllowedUsageFlags > allowed

unique pointer to SecretSeed object, which contains the key material produced by the Key-Agreement algorithm

Key-Agreement algorithm

otherSideKey the public key of the other side of the Key-Agreement

**AgreementPrivateCtx::AgreeKey** d

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02115\)](#page-22-1)*

*Kind:* function

*Exception Safety:* noexcept

**AgreementPrivateCtx::AgreeSeed** d

*Return value:* ara::core::Result< Secret

<span id="page-163-2"></span>Usage)

Seed::Uptrc >

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-105-5)

<span id="page-163-3"></span>Region > ctxLabel)

SymmetricKey::Uptrc >

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-105-5)

Usage) const noexcept=0;

*Errors:* if the context was not initialized by a key value

*Description:* Produce a common symmetric key via execution of the key-agreement algorithm between this

<span id="page-163-1"></span>**[SWS\_CRYPT\_21311]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Symbol:* AgreeSeed(const PublicKey &otherSideKey, ara::core::Optional< AllowedUsageFlags > allowed

*Syntax:* virtual ara::core::Result< [SecretSeed::Uptrc](#page-223-5) > AgreeSeed (const [Public](#page-107-6)

allowedUsage the allowed usage scope of the target seed

5

164 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* otherSideKey the public key of the other side of the Key-Agreement

key, without creation of the intermediate SecretSeed object.

CryptoErrc::k UninitializedContext

CryptoErrc::k IncompatibleObject

*Kind:* function

*Parameters (in):*

if the public and private keys correspond to different algorithms

4

*Description:* Produce a common secret seed via execution of the key-agreement algorithm between this

<span id="page-164-1"></span>**[SWS\_CRYPT\_21302]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-164-2"></span>**[SWS\_CRYPT\_21314]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-164-0"></span>**[SWS\_CRYPT\_21313]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-164-3"></span>5

165 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual [ExtensionService::Uptr](#page-220-7) GetExtensionService () const

private key and a public key of another side. Produced SecretSeed object has following

attributes: session, non-exportable, AlgID (this Key-Agreement Algorithm ID).

*Errors:* if the context was not initialized by a key value

*Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept

**AgreementPrivateCtx::Reset** d

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Symbol:* GetExtensionService()

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

*Return value:* ara::core::Result< void > –

*Symbol:* SetKey(const PrivateKey &key)

*Description:* Clear the crypto context.

**AgreementPrivateCtx::SetKey** d

CryptoErrc::k UninitializedContext

CryptoErrc::k IncompatibleObject

**AgreementPrivateCtx::GetExtensionService** d

<span id="page-164-4"></span>noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-105-5)

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-105-5)

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-105-5)

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

if the provided key object is incompatible with this private key

if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

4

context

<span id="page-165-1"></span>**[SWS\_CRYPT\_21315]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual void SetKDF (const [KeyDerivationFunctionCtx](#page-106-4) &kdf) const

*Parameters (in):* kdf the KeyDerivationFunctionCtx that shall be used to derive the final

*Description:* This interface may be used to provide a KDF in case no KDF was specified during context

<span id="page-165-0"></span>**[SWS\_CRYPT\_21412]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Symbol:* DecapsulateKey(ReadOnlyMemRegion input, CryptoAlgId keyingDataAlgId, KeyDerivation

*Syntax:* virtual ara::core::Result< [SymmetricKey::Uptrc](#page-225-7) > DecapsulateKey (Read

UsageFlags > allowedUsage) const noexcept=0;

bytes)

keyingDataAlgId algorithm ID of the returned symmetric key 5

166 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-165-3"></span>SymmetricKey or SecretSeed.

creation or the default parameters of the specified KDF are insufficient or the specified KDF

FunctionCtx &kdf, CryptoAlgId kekAlgId, ara::core::Optional< AllowedUsageFlags > allowed

input an input buffer (its size should be equal GetEncapsulatedSize()

OnlyMemRegion input, CryptoAlgId keyingDataAlgId, [KeyDerivation](#page-106-4) [FunctionCtx](#page-106-4) &kdf, CryptoAlgId kekAlgId, ara::core::Optional< Allowed

*Syntax:* virtual ara::core::Result< void > SetKey (const [PrivateKey](#page-107-5) &key)

noexcept=0; *Parameters (in):* key the source key object

> CryptoErrc::k IncompatibleObject

Violation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

**AgreementPrivateCtx::SetKDF** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02115\)](#page-22-1)*

*Kind:* function

*Parameters (in):*

CryptoErrc::kUsage

*Description:* Set (deploy) a key to the key agreement private algorithm context.

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-105-5) *Symbol:* SetKDF(const KeyDerivationFunctionCtx &kdf)

noexcept=0;

must be replaced.

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6)

**DecapsulatorPrivateCtx::DecapsulateKey** d

<span id="page-165-2"></span>Usage)

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

4

*Description:* Decapsulate the keying data to be used for subsequent processing (e.g. secure communication).

<span id="page-166-0"></span>**[SWS\_CRYPT\_21411]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Symbol:* DecapsulateSeed(ReadOnlyMemRegion input, ara::core::Optional< AllowedUsageFlags >

*Syntax:* virtual ara::core::Result< [SecretSeed::Uptrc](#page-223-5) > DecapsulateSeed (Read

*Errors:* if the context was not initialized by a private key value

*Description:* Decapsulate key material. Produced SecretSeed object has following attributes: session,

167 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Produced SymmetricKey object has following attributes: session, non-exportable.

OnlyMemRegion input, ara::core::Optional< AllowedUsageFlags > allowed

input a buffer with the encapsulated seed (its size should be equal Get EncapsulatedSize() bytes)

allowedUsage the allowed usage scope of the target seed (default = kAllowKdf

material decapsulated from the input buffer

if this context does not support the size of input

unique smart pointer to SecretSeed object, which keeps the key

MaterialAnyUsage)

kekAlgId an algorithm ID of the KEK

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Parameters (in):*

*Errors:*

SymmetricKey::Uptrc >

CryptoErrc::k UninitializedContext

Size

**DecapsulatorPrivateCtx::DecapsulateSeed** d

<span id="page-166-1"></span>allowedUsage)

Seed::Uptrc >

CryptoErrc::k UninitializedContext

Size

CryptoErrc::kInvalidInput

non-exportable, AlgID = this KEM AlgID.

*Return value:* ara::core::Result< Secret

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

CryptoErrc::kInvalid Argument

CryptoErrc::kInvalidInput

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6)

Usage) const noexcept=0;

c*[\(RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_02115\)](#page-22-1)*

KEK production

kdf a context of a key derivation function, which should be used for

allowedUsage the allowed usage scope of the returned symmetric key object (default = kAllowKdfMaterialAnyUsage)

the decapsulated keying data

unique smart pointer of the symmetric key object instantiated from

if the context was not initialized by a private key value

if kekAlgId or kdf are incompatible with this context

if this context does not support the size of input

<span id="page-167-2"></span>**[SWS\_CRYPT\_21416]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-167-0"></span>**[SWS\_CRYPT\_21402]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-167-1"></span>**[SWS\_CRYPT\_21415]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Description:* Get entropy (bit-length) of the key encryption key (KEK) material. For RSA system the returned

168 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-167-3"></span>value corresponds to the length of module N (minus 1). For DH-like system the returned value

*Syntax:* virtual std::size\_t GetEncapsulatedSize () const noexcept=0;

*Syntax:* virtual [ExtensionService::Uptr](#page-220-7) GetExtensionService () const

*Return value:* std::size\_t size of the encapsulated data block in bytes

**DecapsulatorPrivateCtx::GetEncapsulatedSize** d

*Description:* Get fixed size of the encapsulated data block.

**DecapsulatorPrivateCtx::GetExtensionService** d

<span id="page-167-5"></span>noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6)

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6)

*Return value:* std::size\_t entropy of the KEK material in bits

*Syntax:* virtual std::size\_t GetKekEntropy () const noexcept=0;

corresponds to the length of module q (minus 1).

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Symbol:* GetKekEntropy()

*Symbol:* GetExtensionService()

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

**DecapsulatorPrivateCtx::GetKekEntropy** d

<span id="page-167-4"></span>*Symbol:* GetEncapsulatedSize()

<span id="page-168-2"></span>**[SWS\_CRYPT\_21414]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-168-0"></span>**[SWS\_CRYPT\_21413]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual ara::core::Result< void > SetKey (const [PrivateKey](#page-107-5) &key)

context

<span id="page-168-1"></span>**[SWS\_CRYPT\_21512]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual ara::core::Result< void > AddSalt (ReadOnlyMemRegion salt)

*Parameters (in):* salt a salt value (if used, it should be unique for each instance of the target key)

<span id="page-168-3"></span>5

169 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-168-4"></span>if the provided key object is incompatible with this private key

if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

**DecapsulatorPrivateCtx::Reset** d

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context.

**DecapsulatorPrivateCtx::SetKey** d

*Symbol:* SetKey(const PrivateKey &key)

*Return value:* ara::core::Result< void > –

noexcept=0; *Parameters (in):* key the source key object

> CryptoErrc::k IncompatibleObject

Violation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Symbol:* AddSalt(ReadOnlyMemRegion salt)

*Return value:* ara::core::Result< void > –

noexcept=0;

**DerivationFunctionCtx::AddSalt** d

*Kind:* function

*Exception Safety:* noexcept

CryptoErrc::kUsage

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Description:* Set (deploy) a key to the key decapsulator private algorithm context.

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6)

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6)

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

4

c*[\(RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_-](#page-22-4)*

<span id="page-169-0"></span>**[SWS\_CRYPT\_21513]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual ara::core::Result< void > AddSecretSalt (const [SecretSeed](#page-108-5)

*Parameters (in):* salt a salt value (if used, it should be unique for each instance of the target key)

c*[\(RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_-](#page-22-4)*

<span id="page-169-1"></span>**[SWS\_CRYPT\_21514]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual std::uint32\_t ConfigIterations (std::uint32\_t iterations=0)

*Parameters (in):* iterations the required number of iterations of the base function (0 means

*Return value:* std::uint32\_t actual number of the iterations configured in the context now (after this method call)

*Description:* Configure the number of iterations that will be applied by default. Implementation can restrict minimal and/or maximal value of the iterations number.

170 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-169-3"></span>implementation default number)

*Description:* Add a salt value stored in a (non-secret) ReadOnlyMemRegion.

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

<span id="page-169-2"></span>&salt) noexcept=0;

*Description:* Add a secret salt value stored in a SecretSeed object.

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4) *Symbol:* ConfigIterations(std::uint32\_t iterations=0)

noexcept=0;

*Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

**DerivationFunctionCtx::AddSecretSalt** d

*Return value:* ara::core::Result< void > –

**DerivationFunctionCtx::ConfigIterations** d

*Symbol:* AddSecretSalt(const SecretSeed &salt)

*[02111\)](#page-22-4)*

*[02111\)](#page-22-4)*

<span id="page-170-1"></span>**[SWS\_CRYPT\_21515]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual ara::core::Result< [SymmetricKey::Uptrc](#page-225-7) > DeriveKey (bool is

*Parameters (in):* isSession the "session" (or "temporary") attribute for the target key (if true)

key

*Description:* Derive a symmetric key from the provided key material and provided context configuration.

c*[\(RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_-](#page-22-4)*

<span id="page-170-0"></span>**[SWS\_CRYPT\_21516]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual ara::core::Result< [SecretSeed::Uptrc](#page-223-5) > DeriveSeed (bool is

*Parameters (in):* isSession the "session" (or "temporary") attribute for the target key (if true)

*Description:* Derive a "slave" key material (secret seed) from the provided "master" key material and provided

<span id="page-170-2"></span>**[SWS\_CRYPT\_21524]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

5

171 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-170-7"></span>Session=true, bool isExportable=false) const noexcept=0;

<span id="page-170-8"></span>isExportable the exportability attribute for the target key (if true)

<span id="page-170-4"></span>unique smart pointer to the created SecretSeed object

if the context was not sufficiently initialized

<span id="page-170-5"></span>Session=true, bool isExportable=false) const noexcept=0;

<span id="page-170-6"></span>isExportable the exportability attribute for the target key (if true)

if the context was not sufficiently initialized

<span id="page-170-3"></span>unique smart pointer to the created instance of derived symmetric

**DerivationFunctionCtx::DeriveKey** d

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4) *Symbol:* DeriveKey(bool isSession=true, bool isExportable=false)

SymmetricKey::Uptrc >

UninitializedContext

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Symbol:* DeriveSeed(bool isSession=true, bool isExportable=false)

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

**DerivationFunctionCtx::DeriveSeed** d

*Return value:* ara::core::Result< Secret

*Errors:* ara::crypto::CryptoErrc::k

**DerivationFunctionCtx::Reset** d

Seed::Uptrc >

UninitializedContext

context configuration.

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*[02111,](#page-22-4) [RS\\_CRYPTO\\_02115\)](#page-22-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

4

<span id="page-171-0"></span>**[SWS\_CRYPT\_21517]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-171-1"></span>**[SWS\_CRYPT\_21519]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Return value:* std::size\_t size of the key ID in bytes configured by the last call of the Init() call.

*Description:* Get the fixed size of the target key ID required by diversification algorithm. Returned value is

<span id="page-171-2"></span>**[SWS\_CRYPT\_21520]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

5

172 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

constant for each instance of the interface, i.e. independent from configuration.

*Syntax:* virtual [ExtensionService::Uptr](#page-220-7) GetExtensionService () const

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02103\)](#page-20-4)*

*Kind:* function

*Symbol:* GetTargetAlgId()

*Symbol:* GetKeyIdSize()

*Return value:* ara::core::Result< void > –

**DerivationFunctionCtx::GetExtensionService** d

noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Syntax:* virtual std::size\_t GetKeyIdSize () const noexcept=0;

*Description:* Clear the crypto context.

*Symbol:* GetExtensionService()

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

**DerivationFunctionCtx::GetKeyIdSize** d

**DerivationFunctionCtx::GetTargetAlgId** d

4

*Return value:* AlgId the symmetric algorithm ID of the target key, configured by the last

*Description:* Get the symmetric algorithm ID of target (slave) key. If the context was not configured yet by a call of the Init() method then kAlgIdUndefined should be returned.

<span id="page-172-0"></span>**[SWS\_CRYPT\_21521]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual AllowedUsageFlags GetTargetAllowedUsage () const noexcept=0;

*Description:* Get allowed key usage of target (slave) key. The returned value depends on the source

<span id="page-172-1"></span>**[SWS\_CRYPT\_21522]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Description:* Get the bit-length of target (diversified) keys. Returned value is configured by the context factory method, i.e. independent from configuration by the Init() calls.

173 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual std::size\_t GetTargetKeyBitLength () const noexcept=0;

*Return value:* std::size\_t the length of target (diversified) key in bits

<span id="page-172-2"></span>key-material allowed usage flags and the argument allowedUsage of last call of the Init() method. If the context has not yet been configured by a call of the Init() method, the allowed usage flags of the source key-material shall be returned. If the context has not yet been configured by a call of the Init() method and no source key-material has been set either, k

call of the Init() method

*Syntax:* virtual AlgId GetTargetAlgId () const noexcept=0;

**DerivationFunctionCtx::GetTargetAllowedUsage** d

**DerivationFunctionCtx::GetTargetKeyBitLength** d

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Return value:* AllowedUsageFlags allowed key usage bit-flags of target keys

AllowKdfMaterialAnyUsage shall be returned.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02103\)](#page-20-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02103\)](#page-20-4)*

*Symbol:* GetTargetKeyBitLength()

*Symbol:* GetTargetAllowedUsage()

<span id="page-173-1"></span>**[SWS\_CRYPT\_21523]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Symbol:* Init(ReadOnlyMemRegion targetKeyId, AlgId targetAlgId, ara::core::Optional< AllowedUsage

<span id="page-173-4"></span>targetKeyId ID of the target key

*Syntax:* virtual ara::core::Result< void > Init (ReadOnlyMemRegion targetKeyId,

<span id="page-173-3"></span>used with.

*Errors:* if targetAlgId is not a valid AlgId of a symmetric cryptographic key

*Description:* Initialize this context by setting at least the target key ID. The byte sequence provided via

c*[\(RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_02107,](#page-21-1) [RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_-](#page-22-4)*

<span id="page-173-0"></span>**[SWS\_CRYPT\_21525]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

Flags > allowedUsage, ara::core::Optional< ReadOnlyMemRegion > ctxLabel)

AlgId targetAlgId, ara::core::Optional< AllowedUsageFlags > allowed Usage, ara::core::Optional< ReadOnlyMemRegion > ctxLabel) noexcept=0;

<span id="page-173-5"></span>targetAlgId the identifier of the symmetric crypto algorithm this key shall be

the target key may be used

allowedUsage bit-flags that define a list of allowed transformations' types in which

ctxLabel an optional application specific "context label" (this can identify the

argument ctxLabel can include a few fields with different meaning separated by single 0x00

purpose of the target key and/or communication parties)

if allowedUsage specifies more usages of the derived key-material than the source key-material, i.e. usage of the derived key-material may not be expanded beyond what the source key-material allows

<span id="page-173-2"></span>if the provided key object is incompatible with this symmetric key

if deriving a key is prohibited by the "allowed usage" restrictions of

if key length of the sourceKm is below of an internally defined

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

> ara::crypto::CryptoErrc::k InvalidArgument

> ara::crypto::CryptoErrc::k

UsageViolation

**DerivationFunctionCtx::SetSourceKeyMaterial** d

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Parameters (in):* sourceKM the source key-material

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k BruteForceRisk

UsageViolation

*Return value:* ara::core::Result< void > –

*Symbol:* SetSourceKeyMaterial(const RestrictedUseObject &sourceKM)

*Syntax:* virtual ara::core::Result< void > SetSourceKeyMaterial (const [RestrictedUseObject](#page-108-4) &sourceKM) noexcept=0;

context

limitation 5

174 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

the provided source key-material

byte.

**DerivationFunctionCtx::Init** d

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*[02111,](#page-22-4) [RS\\_CRYPTO\\_02115\)](#page-22-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Kind:* function

*Parameters (in):*

<span id="page-174-4"></span>4

<span id="page-174-2"></span>**[SWS\_CRYPT\_21818]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-174-0"></span>**[SWS\_CRYPT\_21802]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-174-1"></span>**[SWS\_CRYPT\_21817]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-174-3"></span>5

175 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual std::size\_t GetEncapsulatedSize () const noexcept=0;

*Syntax:* virtual [ExtensionService::Uptr](#page-220-7) GetExtensionService () const

*Return value:* std::size\_t size of the encapsulated data block in bytes

*Description:* Set (deploy) key-material to the key derivation algorithm context.

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Symbol:* GetKekEntropy()

*Symbol:* GetExtensionService()

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

**EncapsulatorPublicCtx::GetKekEntropy** d

*Symbol:* GetEncapsulatedSize()

**EncapsulatorPublicCtx::GetEncapsulatedSize** d

*Description:* Get fixed size of the encapsulated data block.

**EncapsulatorPublicCtx::GetExtensionService** d

<span id="page-174-5"></span>noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5)

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5)

*Syntax:* virtual std::size\_t GetKekEntropy () const noexcept=0;

*Return value:* std::size\_t entropy of the KEK material in bits

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5)

4 *Description:* Get entropy (bit-length) of the key encryption key (KEK) material. For RSA system the returned

<span id="page-175-0"></span>**[SWS\_CRYPT\_21810]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual ara::core::Result< void > AddKeyingData (const [RestrictedUse](#page-108-4)

*Description:* Add the content to be encapsulated (payload) according to RFC 5990 ("keying data"). At the moment only SymmetricKey and SecretSeed objects are supported.

<span id="page-175-1"></span>**[SWS\_CRYPT\_21813]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

kekAlgId an algorithm ID of the target KEK

5

176 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

corresponds to the length of module q (minus 1).

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe *Errors:* CryptoErrc::k

*Parameters (in):*

*Errors:*

**EncapsulatorPublicCtx::AddKeyingData** d

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5) *Symbol:* AddKeyingData(const RestrictedUseObject &keyingData)

*Parameters (in):* keyingData the payload to be protected

CryptoErrc::kUsage

CryptoErrc::kInvalidInput

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5)

const noexcept=0;

ara::core::Vector< ara::core::Byte > >

UninitializedContext

*Symbol:* Encapsulate(KeyDerivationFunctionCtx &kdf, CryptoAlgId kekAlgId)

Violation

Size

**EncapsulatorPublicCtx::Encapsulate** d

CryptoErrc::k IncompatibleObject

[Object](#page-108-4) &keyingData) noexcept=0;

value corresponds to the length of module N (minus 1). For DH-like system the returned value

<span id="page-175-2"></span>if the keyingData cannot be exported due to CryptoObject::Is

if the keyingData belongs to a different CryptoProvider

if this context does not support the size of the keyingData

Exportable() returning FALSE

Encapsulate [\(KeyDerivationFunctionCtx](#page-106-4) &kdf, CryptoAlgId kekAlgId)

<span id="page-175-3"></span>target KEK production

kdf a context of a key derivation function, which should be used for the

the encapsulated data as a byte-vector

if the context was not initialized by a public key value

4

<span id="page-176-1"></span>**[SWS\_CRYPT\_21816]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

<span id="page-176-0"></span>**[SWS\_CRYPT\_21815]**{DRAFT} **Definition of API function ara::crypto::cryp::Key**

*Syntax:* virtual ara::core::Result< void > SetKey (const [PublicKey](#page-107-6) &key)

context

<span id="page-176-2"></span>**[SWS\_CRYPT\_22119]**{DRAFT} **Definition of API function**

5

177 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

if kekAlgId or kdf are incompatible with this context

<span id="page-176-3"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

CryptoErrc::kInvalid Argument

c*[\(RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_02115\)](#page-22-1)*

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5)

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5)

*Description:* Encapsulate the last set keying-data.

**EncapsulatorPublicCtx::Reset** d

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context.

**EncapsulatorPublicCtx::SetKey** d

*Symbol:* SetKey(const PublicKey &key)

*Return value:* ara::core::Result< void > –

noexcept=0; *Parameters (in):* key the source key object

> CryptoErrc::k IncompatibleObject

Violation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

CryptoErrc::kUsage

**ara::crypto::cryp::MessageAuthnCodeCtx::Check** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

*Description:* Set (deploy) a key to the key encapsulator public algorithm context.

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Errors:*

is identical to calculated digest and current configuration of the

if the digest calculation was not finished by a call of the Finish()

if the provided "signature" object was produced by another crypto

if the digest calculation was not initiated by a call of the Start()

if the key deployed to this context does not have the kAllow

<span id="page-177-3"></span>unique smart pointer to created Signature object

context respectively; but false otherwise

the context up to next call Start(), therefore it can be verified again or extracted. This method can be implemented as "inline" after standartization of function ara::core::memcmp().

<span id="page-177-4"></span>4

*Return value:* ara::core::Result< bool > true if value and meta-information of the provided "signature" object

method

primitive type *Description:* Check the calculated digest against an expected "signature" object. Entire digest value is kept in

<span id="page-177-0"></span>**[SWS\_CRYPT\_22115]**{DRAFT} **Definition of API function**

method

*Description:* Finish the MAC calculation. The MAC can only be verified, extracted or compared after this

<span id="page-177-1"></span>**[SWS\_CRYPT\_40987]**{DRAFT} **Definition of API function**

5

178 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result< [Signature::Uptrc](#page-224-4) > MakeSignature ()

Signature permission

*Syntax:* virtual ara::core::Result< bool > Check (const [Signature](#page-109-3) &expected)

*Parameters (in):* expected the signature object containing an expected digest value

*Symbol:* Check(const Signature &expected)

c*[\(RS\\_CRYPTO\\_02203,](#page-23-1) [RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Symbol:* Finish()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Symbol:* MakeSignature()

*Return value:* ara::core::Result<

*Errors:*

*Errors:*

const noexcept=0;

ara::crypto::CryptoErrc::k ProcessingNotFinished

ara::crypto::CryptoErrc::k IncompatibleObject

**ara::crypto::cryp::MessageAuthnCodeCtx::Finish** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

> <span id="page-177-2"></span>ara::crypto::CryptoErrc::k ProcessingNotStarted

> ara::crypto::CryptoErrc::k

method has been called.

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

noexcept=0;

Signature::Uptrc >

**ara::crypto::cryp::MessageAuthnCodeCtx::MakeSignature** d

UsageViolation

c*[\(RS\\_CRYPTO\\_02302,](#page-24-4) [RS\\_CRYPTO\\_02203\)](#page-23-1)*

*Syntax:* virtual ara::core::Result< void > Finish () noexcept=0;

if the MAC calculation was not completed by a call of the Finish()

<span id="page-178-2"></span>Vector of bytes storing the requested digest fragment (or fully)

if the digest calculation was not finished by a call of the Finish()

if the buffered digest belongs to a MAC/HMAC/AE/AEAD context

initialized by a key without kAllowSignature permission

the context up to next call Start(), therefore any its part can be extracted again or verified.

4

method *Description:* Create a Signature object for this MAC. The dependence COUID of this object shall be set to the

<span id="page-178-0"></span>**[SWS\_CRYPT\_22102]**{DRAFT} **Definition of API function**

*Syntax:* virtual [DigestService::Uptr](#page-220-4) GetDigestService () const noexcept=0;

<span id="page-178-1"></span>**[SWS\_CRYPT\_22116]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > Get Digest (std::size\_t offset=0) const noexcept=0; *Parameters (in):* offset position of the first byte of digest that should be placed to the output buffer

method

*Description:* Get requested part of calculated digest to existing memory buffer. Entire digest value is kept in

179 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

This method can be implemented as "inline" after standartization of function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Symbol:* GetDigestService()

*Return value:* DigestService::Uptr –

*Description:* Get DigestService instance.

*Symbol:* GetDigest(std::size\_t offset=0)

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

*Errors:*

*Errors:* ara::crypto::CryptoErrc::k

c*[\(RS\\_CRYPTO\\_02302,](#page-24-4) [RS\\_CRYPTO\\_02203\)](#page-23-1)*

ProcessingNotFinished

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

**ara::crypto::cryp::MessageAuthnCodeCtx::GetDigest** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

> ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k ProcessingNotFinished

ara::crypto::CryptoErrc::k

ara::core::memcpy().

UsageViolation

symmetric key used to generate the MAC.

**ara::crypto::cryp::MessageAuthnCodeCtx::GetDigestService** d

<span id="page-179-1"></span>**[SWS\_CRYPT\_22120]**{DRAFT} **Definition of API function**

<span id="page-179-0"></span>**[SWS\_CRYPT\_22118]**{DRAFT} **Definition of API function**

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform=CryptoTransform::kMac

*Syntax:* virtual ara::core::Result< void > SetKey (const [SymmetricKey](#page-111-5) &key,

transform the transformation type "direction indicator"

context

<span id="page-179-2"></span>**[SWS\_CRYPT\_22110]**{DRAFT} **Definition of API function**

<span id="page-179-3"></span>5

180 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

CryptoTransform transform=CryptoTransform::kMacGenerate) noexcept=0;

Authn Code algorithm context

if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context (taking into account the direction specified by transform) is prohibited by the

if the provided transformation direction is not allowed in Message

"allowed usage" restrictions of provided key object

**ara::crypto::cryp::MessageAuthnCodeCtx::Reset** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

**ara::crypto::cryp::MessageAuthnCodeCtx::SetKey** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

*Parameters (in):* key the source key object

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k InvalidArgument

*Description:* Set (deploy) a key to the message authn code algorithm context.

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

**ara::crypto::cryp::MessageAuthnCodeCtx::Start** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

*Symbol:* Start(ReadOnlyMemRegion iv=ReadOnlyMemRegion())

<span id="page-179-4"></span>Generate)

*Return value:* ara::core::Result< void > –

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Errors:*

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context.

4 *Syntax:* virtual ara::core::Result< void > Start (ReadOnlyMemRegion iv=ReadOnly

the initialization)

*Description:* Initialize the context for a new data stream processing or generation (depending from the

implementation may use the leading bytes only from the sequence.

<span id="page-180-0"></span>**[SWS\_CRYPT\_22111]**{DRAFT} **Definition of API function**

the initialization)

*Description:* Initialize the context for a new data stream processing or generation (depending from the

implementation may use the leading bytes only from the sequence.

181 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

doesn't support the IV variation

primitive). If IV size is greater than maximally supported by the algorithm then an

*Syntax:* virtual ara::core::Result< void > Start (const [SecretSeed](#page-108-5) &iv)

*Parameters (in):* iv the Initialization Vector (IV) or "nonce" object

i.e. if (iv.empty() == false)

primitive). If IV size is greater than maximally supported by the algorithm then an

if the context was not initialized by deploying a key

<span id="page-180-1"></span>if the context was not initialized by deploying a key

restrictions of the provided SecretSeed object

if the size of provided IV is not supported (i.e. if it is not enough for

if the base algorithm (or its current implementation) principally

if this transformation type is prohibited by the "allowed usage"

if the size of provided IV is not supported (i.e. if it is not enough for

if the base algorithm (or its current implementation) principally doesn't support the IV variation, but provided IV value is not empty,

*Parameters (in):* iv an optional Initialization Vector (IV) or "nonce" value

MemRegion()) noexcept=0;

ara::crypto::CryptoErrc::k UninitializedContext

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k

Unsupported

**ara::crypto::cryp::MessageAuthnCodeCtx::Start** d

noexcept=0;

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

> ara::crypto::CryptoErrc::k UninitializedContext

> ara::crypto::CryptoErrc::k InvalidInputSize

> ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k

Unsupported

UsageViolation

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Errors:*

*Symbol:* Start(const SecretSeed &iv)

*Return value:* ara::core::Result< void > –

*Errors:*

<span id="page-181-3"></span>if the digest calculation was not initiated by a call of the Start()

<span id="page-181-4"></span>if the digest calculation was not initiated by a call of the Start()

<span id="page-181-0"></span>**[SWS\_CRYPT\_22112]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > Update (const [RestrictedUseObject](#page-108-4)

method *Description:* Update the digest calculation context by a new part of the message. This method is dedicated for cases then the RestrictedUseObject is a part of the "message".

<span id="page-181-1"></span>**[SWS\_CRYPT\_22113]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > Update (ReadOnlyMemRegion in)

method

<span id="page-181-2"></span>**[SWS\_CRYPT\_22114]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > Update (std::uint8\_t in) noexcept=0;

<span id="page-181-5"></span>5

182 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* in a part of the input message that should be processed

*Parameters (in):* in a part of input message that should be processed

**ara::crypto::cryp::MessageAuthnCodeCtx::Update** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3) *Symbol:* Update(const RestrictedUseObject &in)

&in) noexcept=0;

ProcessingNotStarted

**ara::crypto::cryp::MessageAuthnCodeCtx::Update** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

*Symbol:* Update(ReadOnlyMemRegion in)

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

noexcept=0;

ProcessingNotStarted

**ara::crypto::cryp::MessageAuthnCodeCtx::Update** d

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

*Description:* Update the digest calculation context by a new part of the message.

*Parameters (in):* in a byte value that is a part of input message

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Symbol:* Update(std::uint8\_t in)

*Return value:* ara::core::Result< void > –

if the digest calculation was not initiated by a call of the Start()

whole space of the plain data block is used for the payload only

4

method *Description:* Update the digest calculation context by a new part of the message. This method is convenient

<span id="page-182-0"></span>**[SWS\_CRYPT\_22210]**{DRAFT} **Definition of API function ara::crypto::cryp::Msg**

<span id="page-182-1"></span>**[SWS\_CRYPT\_22213]**{DRAFT} **Definition of API function ara::crypto::cryp::Msg**

*Syntax:* virtual std::size\_t GetMaxInputSize (bool suppressPadding=false) const

*Parameters (in):* suppressPadding if true then the method calculates the size for the case when the

*Description:* Get maximum expected size of the input data block. If (IsEncryption() == false) then a

183 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

value returned by this method is independent from the suppressPadding argument and it will

*Return value:* std::size\_t maximum size of the input data block in bytes

*Syntax:* virtual [ExtensionService::Uptr](#page-220-7) GetExtensionService () const

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Symbol:* GetExtensionService()

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

**RecoveryPublicCtx::GetMaxInputSize** d

*Errors:* ara::crypto::CryptoErrc::k

**RecoveryPublicCtx::GetExtensionService** d

ProcessingNotStarted

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-107-4)

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-107-4) *Symbol:* GetMaxInputSize(bool suppressPadding=false)

be equal to the block size.

noexcept=0;

noexcept=0;

for processing of constant tags.

whole space of the plain data block is used for the payload only

<span id="page-183-3"></span>the output buffer actual size of output data (it always <= out.size())

if the input is not match with the required size for the defined

or 0 if the input data block has incorrect content

if the context was not initialized by a key value

<span id="page-183-2"></span>**[SWS\_CRYPT\_22214]**{DRAFT} **Definition of API function ara::crypto::cryp::Msg**

*Syntax:* virtual std::size\_t GetMaxOutputSize (bool suppressPadding=false)

*Return value:* std::size\_t maximum size of the output data block in bytes

*Parameters (in):* suppressPadding if true then the method calculates the size for the case when the

*Description:* Get maximum possible size of the output data block. If (IsEncryption() == true) then a

<span id="page-183-1"></span>**[SWS\_CRYPT\_22215]**{DRAFT} **Definition of API function ara::crypto::cryp::Msg**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

DecodeAndVerify (ReadOnlyMemRegion in) const noexcept=0;

algorithm.

<span id="page-183-0"></span>**[SWS\_CRYPT\_22212]**{DRAFT} **Definition of API function ara::crypto::cryp::Msg**

5

184 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration.

value returned by this method is independent from the suppressPadding argument and will be

**RecoveryPublicCtx::GetMaxOutputSize** d

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-107-4) *Symbol:* GetMaxOutputSize(bool suppressPadding=false)

const noexcept=0;

equal to the block size.

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-107-4) *Symbol:* DecodeAndVerify(ReadOnlyMemRegion in)

*Parameters (in):* in the input data block

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-107-4)

**RecoveryPublicCtx::DecodeAndVerify** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

**RecoveryPublicCtx::Reset** d

*Kind:* function

*Symbol:* Reset()

*Errors:*

<span id="page-184-2"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

unique smart pointer to the public key correspondent to this private

4

<span id="page-184-0"></span>**[SWS\_CRYPT\_22211]**{DRAFT} **Definition of API function ara::crypto::cryp::Msg**

*Syntax:* virtual ara::core::Result< void > SetKey (const [PublicKey](#page-107-6) &key)

context

<span id="page-184-1"></span>**[SWS\_CRYPT\_22511]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [PublicKey::Uptrc](#page-222-7) > GetPublicKey () const

key

185 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-107-4)

> ara::crypto::CryptoErrc::k IncompatibleObject

> ara::crypto::CryptoErrc::k

*Description:* Set (deploy) a key to the msg recovery public algorithm context.

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Scope:* [class ara::crypto::cryp::PrivateKey](#page-107-5)

**ara::crypto::cryp::PrivateKey::GetPublicKey** d

*Header file:* #include "ara/crypto/cryp/cryobj/private\_key.h"

<span id="page-184-3"></span>noexcept=0;

Key::Uptrc >

c*[\(RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_02115\)](#page-22-1)*

*Description:* Get the public key correspondent to this private key.

noexcept=0; *Parameters (in):* key the source key object

*Return value:* ara::core::Result< void > –

*Symbol:* SetKey(const PublicKey &key)

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

**RecoveryPublicCtx::SetKey** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Symbol:* GetPublicKey()

*Return value:* ara::core::Result< Public

*Errors:*

<span id="page-185-0"></span>**[SWS\_CRYPT\_22711]**{OBSOLETE} **Definition of API function**

<span id="page-185-1"></span>**[SWS\_CRYPT\_22712]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > Hash PublicKey [\(HashFunctionCtx](#page-105-3) &hashFunc) const noexcept=0;

a buffer preallocated for the resulting hash value

if the hashFunc context is not initialized

*Parameters (in):* hashFunc a hash-function instance that should be used the hashing

*Errors:* if size of the hash buffer is not enough for storing of the result

*Description:* Calculate hash of the Public Key value. The original public key value BLOB is available via the

<span id="page-185-2"></span>**[SWS\_CRYPT\_22914]**{DRAFT} **Definition of API function**

<span id="page-185-3"></span>5

186 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result< void > AddEntropy (ReadOnlyMemRegion

strong (if true) or fast (if false)

*Syntax:* virtual bool CheckKey (bool strongCheck=true) const noexcept=0; *Parameters (in):* strongCheck the severeness flag that indicates type of the required check:

**ara::crypto::cryp::PublicKey::CheckKey** d

*Scope:* [class ara::crypto::cryp::PublicKey](#page-107-6) *Symbol:* CheckKey(bool strongCheck=true)

*Description:* Check the key for its correctness.

*Scope:* [class ara::crypto::cryp::PublicKey](#page-107-6)

**ara::crypto::cryp::PublicKey::HashPublicKey** d

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

*Symbol:* HashPublicKey(HashFunctionCtx &hashFunc)

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k IncompleteArgState

Serializable interface.

**ara::crypto::cryp::RandomGeneratorCtx::AddEntropy** d

entropy) noexcept=0;

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-108-3) *Symbol:* AddEntropy(ReadOnlyMemRegion entropy)

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

*Return value:* bool true if the key is correct

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Kind:* function

if the RandomGeneratorContext does not support adding entropy.

4

*Return value:* ara::core::Result< void > true if the method is supported and the entropy has been updated successfully

*Description:* Update the internal state of the RNG by mixing it with the provided additional entropy. This

<span id="page-186-1"></span>**[SWS\_CRYPT\_22915]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > Generate (std::uint32\_t count) noexcept=0;

out of entropy.

of random bytes

<span id="page-186-0"></span>**[SWS\_CRYPT\_22902]**{DRAFT} **Definition of API function**

5

187 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* Return an allocated buffer with a generated random sequence of the requested size.

**ara::crypto::cryp::RandomGeneratorCtx::GetExtensionService** d

*Syntax:* virtual [ExtensionService::Uptr](#page-220-7) GetExtensionService () const

method is optional for implementation. An implementation of this method may "accumulate"

<span id="page-186-2"></span>a buffer filled with the generated random sequence

if this context implements a local RNG (i.e., the RNG state is controlled by the application), and has to be seeded by the application because it either has not already been seeded or ran

if this context implements a global RNG (i.e., the RNG state is controlled by the stack and not the application) that is currently out-of-entropy and therefore cannot provide the requested number

*Parameters (in):* entropy a memory region with the additional entropy value

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

*Kind:* function

*Errors:* ara::crypto::CryptoErrc::k

*Symbol:* Generate(std::uint32\_t count)

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

*Kind:* function

*Symbol:* GetExtensionService()

*Return value:* ExtensionService::Uptr –

*Errors:*

Unsupported

provided entropy for future use.

**ara::crypto::cryp::RandomGeneratorCtx::Generate** d

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-108-3)

> ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k UninitializedContext

ara::crypto::CryptoErrc::k

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-108-3)

noexcept=0;

BusyResource

*Parameters (in):* count number of random bytes to generate

4

<span id="page-187-0"></span>**[SWS\_CRYPT\_22911]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > Seed (ReadOnlyMemRegion seed)

*Return value:* ara::core::Result< void > true if the method is supported and the state has been set

successfully

<span id="page-187-1"></span>**[SWS\_CRYPT\_22912]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > Seed (const [SecretSeed](#page-108-5) &seed)

*Return value:* ara::core::Result< void > true if the method is supported and the state has been set

<span id="page-187-2"></span>successfully

*Errors:* if the provided SecretSeed is not allowed to be used for seeding.

188 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

if the RandomGeneratorContext does not support seeding.

if the RandomGeneratorContext does not support seeding.

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

*Errors:* ara::crypto::CryptoErrc::k

*Description:* Get ExtensionService instance.

*Symbol:* Seed(ReadOnlyMemRegion seed)

**ara::crypto::cryp::RandomGeneratorCtx::Seed** d

noexcept=0;

Unsupported

**ara::crypto::cryp::RandomGeneratorCtx::Seed** d

noexcept=0;

UsageViolation

Unsupported

*Symbol:* Seed(const SecretSeed &seed)

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-108-3)

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k

*Description:* Set the internal state of the RNG using the provided seed.

*Parameters (in):* seed a memory region with the seed value

*Description:* Set the internal state of the RNG using the provided seed.

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-108-3)

*Parameters (in):* seed a memory region with the seed value

<span id="page-188-0"></span>**[SWS\_CRYPT\_22913]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > SetKey (const [SymmetricKey](#page-111-5) &key)

<span id="page-188-3"></span>successfully

*Errors:* if the provided SymmetricKey is not allowed to be used for seeding.

<span id="page-188-2"></span>**[SWS\_CRYPT\_24811]**{DRAFT} **Definition of API function**

*Return value:* Usage a combination of bit-flags that specifies allowed applications of the object

<span id="page-188-1"></span>**[SWS\_CRYPT\_23011]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [SecretSeed::Uptr](#page-223-7) > Clone (ReadOnlyMemRegion xorDelta=ReadOnlyMemRegion()) const noexcept=0; *Parameters (in):* xorDelta optional "delta" value that must be XOR-ed with the "cloned" copy

5

189 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

of the original seed

secret key-material.

if the RandomGeneratorContext does not support seeding by

*Parameters (in):* key a SymmetricKey with the key used as seed value *Return value:* ara::core::Result< void > true if the method is supported and the key has been set

**ara::crypto::cryp::RandomGeneratorCtx::SetKey** d

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-108-3)

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k

*Description:* Set the internal state of the RNG using the provided seed.

**ara::crypto::cryp::RestrictedUseObject::GetAllowedUsage** d

*Syntax:* virtual [Usage](#page-223-6) GetAllowedUsage () const noexcept=0;

*Header file:* #include "ara/crypto/cryp/cryobj/restricted\_use\_object.h"

*Scope:* [class ara::crypto::cryp::RestrictedUseObject](#page-108-4)

*Description:* Get allowed usages of this object.

**ara::crypto::cryp::SecretSeed::Clone** d

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5)

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Symbol:* Clone(ReadOnlyMemRegion xorDelta=ReadOnlyMemRegion())

*Symbol:* SetKey(const SymmetricKey &key)

noexcept=0;

UsageViolation

Unsupported

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Kind:* function

*Symbol:* GetAllowedUsage()

unique smart pointer to "cloned" session SecretSeed object

if this object and the from argument are associated with

if value size of the from seed is less then value size of this one

incompatible cryptographic algorithms

according to "counting" expression defined by a cryptographic algorithm associated with this object. steps may have positive and negative values that correspond to forward and backward direction of the "jump" respectively, but 0 value means only copy from value to this seed object.

Seed size of the from argument always must be greater or equal of this seed size.

4

*Description:* Clone this Secret Seed object to new session object. Created object instance is session and

<span id="page-189-0"></span>**[SWS\_CRYPT\_23012]**{OBSOLETE} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > JumpFrom (const [SecretSeed](#page-108-5) &from,

*Parameters (in):* from source object that keeps the initial value for jumping from steps number of steps for the "jump"

*Description:* Set value of this seed object as a "jump" from an initial state to specified number of steps,

<span id="page-189-1"></span>**[SWS\_CRYPT\_23014]**{OBSOLETE} **Definition of API function**

*Syntax:* virtual [SecretSeed](#page-108-5) & Jump (std::int64\_t steps) noexcept=0;

*Parameters (in):* steps number of "steps" for jumping (forward or backward) from the current state

5

190 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

non-exportable, AllowedUsageFlags attribute of the "cloned" object is identical to this attribute of the source object! If size of the xorDelta argument is less than the value size of this seed then only correspondent number of leading bytes of the original seed should be XOR-ed, but the rest should be copied without change. If size of the xorDelta argument is larger than the value size of this seed then extra bytes of the xorDelta should be ignored.

*Return value:* ara::core::Result< Secret

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept

**ara::crypto::cryp::SecretSeed::Jump** d

*Symbol:* Jump(std::int64\_t steps)

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5)

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Return value:* SecretSeed & reference to this updated object

*Errors:*

Seed::Uptr >

**ara::crypto::cryp::SecretSeed::JumpFrom** d

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5)

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Symbol:* JumpFrom(const SecretSeed &from, std::int64\_t steps)

*Return value:* ara::core::Result< void > reference to this updated object

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k InvalidInputSize

std::int64\_t steps) noexcept=0;

4

<span id="page-190-0"></span>**[SWS\_CRYPT\_23013]**{OBSOLETE} **Definition of API function**

*Description:* Set next value of the secret seed according to "counting" algorithm associated with this object. If

<span id="page-190-1"></span>**[SWS\_CRYPT\_23015]**{DRAFT} **Definition of API function**

*Syntax:* virtual [SecretSeed](#page-108-5) & operatorˆ= (const [SecretSeed](#page-108-5) &source) noexcept=0;

*Description:* XOR value of this seed object with another one and save result to this object. If seed sizes in

191 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

the associated cryptographic algorithm doesn't specify a "counting" expression then generic increment operation must be implemented as default (little-endian notation, i.e. first byte is least

this object and in the source argument are different then only correspondent number of leading

according to "counting" expression defined by a cryptographic algorithm associated with this object. steps may have positive and negative values that correspond to forward and backward direction of the "jump" respectively, but 0 value means no changes of the current seed value.

*Description:* Set value of this seed object as a "jump" from it's current state to specified number of steps,

*Thread Safety:* Thread-safe

**ara::crypto::cryp::SecretSeed::Next** d

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5)

significant). .

**ara::crypto::cryp::SecretSeed::operatorˆ=** d

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5) *Symbol:* operatorˆ=(const SecretSeed &source)

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Parameters (in):* source right argument for the XOR operation *Return value:* SecretSeed & reference to this updated object

bytes in this seed object should be updated.

*Return value:* SecretSeed & –

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Syntax:* virtual [SecretSeed](#page-108-5) & Next () noexcept=0;

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

*Symbol:* Next()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

<span id="page-191-1"></span>**[SWS\_CRYPT\_23016]**{DRAFT} **Definition of API function**

*Syntax:* virtual [SecretSeed](#page-108-5) & operatorˆ= (ReadOnlyMemRegion source) noexcept=0;

*Description:* XOR value of this seed object with provided memory region and save result to this object. If

number of leading bytes of this seed object should be updated.

<span id="page-191-2"></span>**[SWS\_CRYPT\_19906]**{DRAFT} **Definition of API function ara::crypto::CryptoEx-**

<span id="page-191-0"></span>**[SWS\_CRYPT\_23210]**{DRAFT} **Definition of API function ara::crypto::cryp::Sig**

192 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* explicit CryptoException (ara::core::ErrorCode err) noexcept;

*Syntax:* virtual [ExtensionService::Uptr](#page-220-7) GetExtensionService () const

seed sizes in this object and in the source argument are different then only correspondent

**ara::crypto::cryp::SecretSeed::operatorˆ=** d

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5) *Symbol:* operatorˆ=(ReadOnlyMemRegion source)

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Parameters (in):* source right argument for the XOR operation *Return value:* SecretSeed & reference to this updated object

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Description:* Construct a new CryptoException from an ErrorCode.

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-109-4)

noexcept=0;

*Scope:* [class ara::crypto::CryptoException](#page-303-4) *Symbol:* CryptoException(ara::core::ErrorCode err)

**EncodePrivateCtx::GetExtensionService** d

*Parameters (in):* err the ErrorCode

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

**ception::CryptoException** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Symbol:* GetExtensionService()

*Return value:* ExtensionService::Uptr –

*Description:* Extension service member class.

<span id="page-192-5"></span><span id="page-192-4"></span>whole space of the plain data block is used for the payload only

whole space of the plain data block is used for the payload only

<span id="page-192-1"></span>**[SWS\_CRYPT\_23213]**{DRAFT} **Definition of API function ara::crypto::cryp::Sig**

*Syntax:* virtual std::size\_t GetMaxInputSize (bool suppressPadding=false) const

*Parameters (in):* suppressPadding if true then the method calculates the size for the case when the

*Description:* Get maximum expected size of the input data block. If (IsEncryption() == false) then a

<span id="page-192-2"></span>**[SWS\_CRYPT\_23214]**{DRAFT} **Definition of API function ara::crypto::cryp::Sig**

*Syntax:* virtual std::size\_t GetMaxOutputSize (bool suppressPadding=false)

*Return value:* std::size\_t maximum size of the output data block in bytes

*Parameters (in):* suppressPadding if true then the method calculates the size for the case when the

*Description:* Get maximum possible size of the output data block. If (IsEncryption() == true) then a

<span id="page-192-0"></span>**[SWS\_CRYPT\_23215]**{DRAFT} **Definition of API function ara::crypto::cryp::Sig**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > Sign AndEncode (ReadOnlyMemRegion in) const noexcept=0;

<span id="page-192-3"></span>5

193 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

value returned by this method is independent from the suppressPadding argument and it will

value returned by this method is independent from the suppressPadding argument and will be

*Return value:* std::size\_t maximum size of the input data block in bytes

**EncodePrivateCtx::GetMaxInputSize** d

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-109-4) *Symbol:* GetMaxInputSize(bool suppressPadding=false)

be equal to the block size.

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-109-4) *Symbol:* GetMaxOutputSize(bool suppressPadding=false)

const noexcept=0;

equal to the block size.

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-109-4) *Symbol:* SignAndEncode(ReadOnlyMemRegion in)

*Parameters (in):* in the input data block

**EncodePrivateCtx::GetMaxOutputSize** d

noexcept=0;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

**EncodePrivateCtx::SignAndEncode** d

the output buffer actual size of output data (it always <= out.size())

if the input is not match with the required size for the defined

<span id="page-193-2"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

or 0 if the input data block has incorrect content

if the context was not initialized by a key value

4

algorithm.

<span id="page-193-1"></span>**[SWS\_CRYPT\_23212]**{DRAFT} **Definition of API function ara::crypto::cryp::Sig**

<span id="page-193-0"></span>**[SWS\_CRYPT\_23211]**{DRAFT} **Definition of API function ara::crypto::cryp::Sig**

*Syntax:* virtual ara::core::Result< void > SetKey (const [PrivateKey](#page-107-5) &key)

context

194 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* Process (encrypt / decrypt) an input block according to the cryptor configuration.

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

**EncodePrivateCtx::Reset** d

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

**EncodePrivateCtx::SetKey** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

*Return value:* ara::core::Result< void > –

*Symbol:* SetKey(const PrivateKey &key)

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context.

*Errors:*

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-109-4)

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-109-4)

> ara::crypto::CryptoErrc::k IncompatibleObject

> ara::crypto::CryptoErrc::k

*Description:* Set (deploy) a key to the sig encode private algorithm context.

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

noexcept=0; *Parameters (in):* key the source key object

<span id="page-194-0"></span>**[SWS\_CRYPT\_23311]**{DRAFT} **Definition of API function**

*Syntax:* virtual [CryptoPrimitiveId::AlgId](#page-218-5) GetHashAlgId () const noexcept=0; *Return value:* CryptoPrimitiveId::AlgId ID of used hash algorithm only (without signature algorithm

*Description:* Get an ID of hash algorithm used for this signature object production.

c*[\(RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_CRYPTO\\_02203,](#page-23-1) [RS\\_CRYPTO\\_02205\)](#page-23-0)*

*Syntax:* virtual std::size\_t GetRequiredHashSize () const noexcept=0;

**ara::crypto::cryp::Signature::GetRequiredHashSize** d

*Return value:* std::size\_t required hash size in bytes

*Description:* Get the hash size required by current signature algorithm.

**ara::crypto::cryp::SignatureService::GetRequiredHashAlgId** d

*Description:* Get an ID of hash algorithm required by current signature algorithm.

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

*Header file:* #include "ara/crypto/cryp/signature\_service.h" *Scope:* [class ara::crypto::cryp::SignatureService](#page-109-5)

noexcept=0;

*Scope:* [class ara::crypto::cryp::Signature](#page-109-3)

*Symbol:* GetRequiredHashSize()

specification)

<span id="page-194-1"></span>**[SWS\_CRYPT\_23312]**{DRAFT} **Definition of API function**

<span id="page-194-2"></span>**[SWS\_CRYPT\_29003]**{DRAFT} **Definition of API function**

*Syntax:* virtual [CryptoPrimitiveId::AlgId](#page-218-5) GetRequiredHashAlgId () const

*Return value:* CryptoPrimitiveId::AlgId required hash algorithm ID or kAlgIdAny if the signature algorithm

195 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

specification does not include a concrete hash function

**ara::crypto::cryp::Signature::GetHashAlgId** d

*Scope:* [class ara::crypto::cryp::Signature](#page-109-3)

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Symbol:* GetRequiredHashAlgId()

*Symbol:* GetHashAlgId()

<span id="page-195-1"></span>**[SWS\_CRYPT\_29002]**{DRAFT} **Definition of API function**

<span id="page-195-2"></span>**[SWS\_CRYPT\_29004]**{DRAFT} **Definition of API function**

<span id="page-195-0"></span>**[SWS\_CRYPT\_23510]**{DRAFT} **Definition of API function**

196 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual std::size\_t GetRequiredHashSize () const noexcept=0;

*Syntax:* virtual std::size\_t GetSignatureSize () const noexcept=0;

*Description:* Get size of the signature value produced and required by the current algorithm.

*Syntax:* virtual [SignatureService::Uptr](#page-224-7) GetSignatureService () const

*Return value:* std::size\_t size of the signature value in bytes

**ara::crypto::cryp::SignerPrivateCtx::GetSignatureService** d

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-110-5)

noexcept=0;

**ara::crypto::cryp::SignatureService::GetRequiredHashSize** d

*Header file:* #include "ara/crypto/cryp/signature\_service.h" *Scope:* [class ara::crypto::cryp::SignatureService](#page-109-5)

*Return value:* std::size\_t required hash size in bytes

*Description:* Get the hash size required by current signature algorithm.

**ara::crypto::cryp::SignatureService::GetSignatureSize** d

*Header file:* #include "ara/crypto/cryp/signature\_service.h" *Scope:* [class ara::crypto::cryp::SignatureService](#page-109-5)

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Symbol:* GetSignatureService()

*Return value:* SignatureService::Uptr –

*Description:* Get SignatureService instance.

*Symbol:* GetSignatureSize()

*Symbol:* GetRequiredHashSize()

<span id="page-196-1"></span>**[SWS\_CRYPT\_23516]**{DRAFT} **Definition of API function**

<span id="page-196-0"></span>**[SWS\_CRYPT\_23515]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > SetKey (const [PrivateKey](#page-107-5) &key)

context

<span id="page-196-2"></span>**[SWS\_CRYPT\_23511]**{DRAFT} **Definition of API function**

*Symbol:* SignPreHashed(const HashFunctionCtx &hashFn, ReadOnlyMemRegion context=ReadOnly

*Parameters (in):* hashFn a finalized hash-function context that contains a digest value ready for sign 5

197 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[HashFunctionCtx](#page-105-3) &hashFn, ReadOnlyMemRegion context=ReadOnlyMem

*Syntax:* virtual ara::core::Result< [Signature::Uptrc](#page-224-4) > SignPreHashed (const

<span id="page-196-4"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

**ara::crypto::cryp::SignerPrivateCtx::Reset** d

*Return value:* ara::core::Result< void > –

**ara::crypto::cryp::SignerPrivateCtx::SetKey** d

*Symbol:* SetKey(const PrivateKey &key)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-110-5)

noexcept=0; *Parameters (in):* key the source key object

> ara::crypto::CryptoErrc::k IncompatibleObject

> ara::crypto::CryptoErrc::k

**ara::crypto::cryp::SignerPrivateCtx::SignPreHashed** d

Region()) const noexcept=0;

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-110-5)

<span id="page-196-3"></span>MemRegion())

*Description:* Set (deploy) a key to the signer private algorithm context.

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Description:* Clear the crypto context.

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-110-5)

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Errors:*

4

method

*Description:* Sign a provided digest value stored in the hash-function context. This method must put the

<span id="page-197-0"></span>**[SWS\_CRYPT\_23512]**{DRAFT} **Definition of API function**

*Symbol:* Sign(ReadOnlyMemRegion value, ReadOnlyMemRegion context=ReadOnlyMemRegion()) *Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > Sign

*Parameters (in):* value the (pre-)hashed or direct message value that should be signed

(ReadOnlyMemRegion value, ReadOnlyMemRegion context=ReadOnlyMem

context an optional user supplied "context" (its support depends from

the "multiple passes" signature algorithms that process a message directly, i.e. without "pre-hashing" (like Ed25519ctx). But also this method is suitable for implementation of the traditional signature schemes with pre-hashing (like Ed25519ph, Ed448ph, ECDSA). If the target algorithm doesn't support the context argument then the empty (default) value must be

actual size of the signature value stored to the output buffer

if size of the input value or context arguments are incorrect /

if the context was not initialized by a key value

<span id="page-197-1"></span>concrete algorithm)

unsupported

*Description:* Sign a directly provided hash or message value. This method can be used for implementation of

198 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Errors:*

*Errors:*

Signature::Uptrc >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k ProcessingNotFinished

ara::crypto::CryptoErrc::k UninitializedContext

**ara::crypto::cryp::SignerPrivateCtx::Sign** d

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-110-5)

> ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

supplied!

(default) value must be supplied!

Region()) const noexcept=0;

concrete algorithm)

context an optional user supplied "context" (its support depends from

unique smart pointer to serialized signature

algorithm specification of this context

hash-function algorithm ID and a COUID of the used key-pair to the resulting signature object! The user supplied context may be used for such algorithms as: Ed25519ctx, Ed25519ph, Ed448ph. If the target algorithm doesn't support the context argument then the empty

this context was not initialized by a key value

if hash-function algorithm does not comply with the signature

if the user supplied context has incorrect (or unsupported) size

if the method hash.Finish() was not called before the call of this

<span id="page-198-0"></span>**[SWS\_CRYPT\_23513]**{DRAFT} **Definition of API function**

*Symbol:* SignPreHashed(AlgId hashAlgId, ReadOnlyMemRegion hashValue, ReadOnlyMemRegion

*Syntax:* virtual ara::core::Result< [Signature::Uptrc](#page-224-4) > SignPreHashed (AlgId

hashAlgId hash function algorithm ID

OnlyMemRegion()) const noexcept=0;

hashAlgId, ReadOnlyMemRegion hashValue, ReadOnlyMemRegion context=Read

hashValue hash function value (resulting digest without any truncations)

context an optional user supplied "context" (its support depends from

unique smart pointer to serialized signature

algorithm specification of this context

the hash-function algorithm ID and a COUID of the used key-pair to the resulting signature object! The user supplied context may be used for such algorithms as: Ed25519ctx, Ed25519ph, Ed448ph. If the target algorithm doesn't support the context argument then the

this context was not initialized by a key value

if hash-function algorithm does not comply with the signature

if the user supplied context has incorrect (or unsupported) size

<span id="page-198-3"></span>concrete algorithm)

*Description:* Sign a directly provided digest value and create the Signature object. This method must put

<span id="page-198-1"></span>**[SWS\_CRYPT\_23620]**{DRAFT} **Definition of API function**

*Description:* Count number of bytes now kept in the context cache. In block-wise modes if an application has

199 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-198-2"></span>supplied input data chunks with incomplete last block then the context saves the rest part of the last (incomplete) block to internal "cache" memory and wait a next call for additional input to

**ara::crypto::cryp::SignerPrivateCtx::SignPreHashed** d

context=ReadOnlyMemRegion())

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-110-5)

Signature::Uptrc >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

empty (default) value must be supplied!

**ara::crypto::cryp::StreamCipherCtx::CountBytesInCache** d

*Syntax:* virtual std::size\_t CountBytesInCache () const noexcept=0; *Return value:* std::size\_t number of bytes now kept in the context cache

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

complete this block.

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Symbol:* CountBytesInCache()

*Parameters (in):*

*Errors:*

<span id="page-199-1"></span>**[SWS\_CRYPT\_23621]**{DRAFT} **Definition of API function**

*Syntax:* std::size\_t EstimateMaxInputSize (std::size\_t outputCapacity) const

*Description:* Estimate maximal number of input bytes that may be processed for filling of an output buffer

<span id="page-199-2"></span>**[SWS\_CRYPT\_23622]**{DRAFT} **Definition of API function**

*Syntax:* std::size\_t EstimateRequiredCapacity (std::size\_t inputSize, bool is

*Description:* Estimate minimal required capacity of the output buffer, which is enough for saving a result of

<span id="page-199-0"></span>**[SWS\_CRYPT\_23618]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > FinishBytes (ReadOnlyMemRegion in) noexcept=0;

<span id="page-199-3"></span>5

200 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

isFinal flag that indicates processing of the last data chunk (if true)

**ara::crypto::cryp::StreamCipherCtx::EstimateRequiredCapacity** d

*Symbol:* EstimateRequiredCapacity(std::size\_t inputSize, bool isFinal=false)

Final=false) const noexcept;

*Return value:* std::size\_t required capacity of the output buffer (in bytes)

**ara::crypto::cryp::StreamCipherCtx::EstimateMaxInputSize** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

*Symbol:* EstimateMaxInputSize(std::size\_t outputCapacity)

*Parameters (in):* outputCapacity capacity of the output buffer *Return value:* std::size\_t maximum number of input bytes

noexcept;

without overflow.

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

*Parameters (in):* inputSize size of input data

input data processing.

**ara::crypto::cryp::StreamCipherCtx::FinishBytes** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4) *Symbol:* FinishBytes(ReadOnlyMemRegion in)

*Parameters (in):* in an input data buffer

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

4

*Description:* Processe the final part of message (that may be not aligned to the block-size boundary). If (Is

<span id="page-200-0"></span>**[SWS\_CRYPT\_23602]**{DRAFT} **Definition of API function**

<span id="page-200-1"></span>**[SWS\_CRYPT\_23611]**{DRAFT} **Definition of API function**

*Return value:* bool true if the mode can process messages the byte-by-byte (without

mandatory)

201 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-200-3"></span>padding up to the block boundary) and false if only the block-by-block (only full blocks can be processed, the padding is

*Syntax:* virtual [BlockService::Uptr](#page-217-6) GetBlockService () const noexcept=0;

(((in.size() + bs \* ((CryptoTransform::kEncrypt == Get

an output data buffer

if capacity of the output buffer is not enough

if data processing was not started by a call of the Start() method

if the input and output buffers intersect

BytewiseMode() == false) then it **must** be: bs = GetBlockSize(), out.size() >=

Transformation().Value()) ? 2 : 1) - 1) / bs) \* bs) If (IsBytewise Mode() == true) then it **must** be: out.size() >= in.size() The input and output buffers must not intersect! Usage of this method is mandatory for processing of the last data chunk in block-wise modes! This method may be used for processing of a whole message in a

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Symbol:* IsBytewiseMode()

*Symbol:* GetBlockService()

*Return value:* BlockService::Uptr –

*Description:* Get BlockService instance.

*Errors:*

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k InOutBuffersIntersect

ara::crypto::CryptoErrc::k ProcessingNotStarted

<span id="page-200-2"></span>single call (in any mode)!

**ara::crypto::cryp::StreamCipherCtx::GetBlockService** d

**ara::crypto::cryp::StreamCipherCtx::IsBytewiseMode** d

*Syntax:* virtual bool IsBytewiseMode () const noexcept=0;

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

*Description:* Check the operation mode for the bytewise property.

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

if the transformation direction of this context is configurable during

<span id="page-201-4"></span>an initialization, but the context was not initialized yet

<span id="page-201-2"></span>**[SWS\_CRYPT\_23624]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< CryptoTransform > GetTransformation ()

*Description:* Get the kind of transformation configured for this context: kEncrypt or kDecrypt.

<span id="page-201-3"></span>CryptoTransform

<span id="page-201-1"></span>**[SWS\_CRYPT\_23612]**{DRAFT} **Definition of API function**

*Return value:* bool true the seek operation is supported in the current mode and false otherwise

<span id="page-201-0"></span>**[SWS\_CRYPT\_23614]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > ProcessBlocks (ReadOnlyMemRegion in) noexcept=0;

<span id="page-201-5"></span>an output data buffer

5

202 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::cryp::StreamCipherCtx::GetTransformation** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

const noexcept=0;

UninitializedContext

**ara::crypto::cryp::StreamCipherCtx::IsSeekableMode** d

*Syntax:* virtual bool IsSeekableMode () const noexcept=0;

*Description:* Check if the seek operation is supported in the current mode.

**ara::crypto::cryp::StreamCipherCtx::ProcessBlocks** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4) *Symbol:* ProcessBlocks(ReadOnlyMemRegion in)

*Parameters (in):* in an input data buffer

ara::core::Vector< ara::core::Byte > >

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

Transform >

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Symbol:* IsSeekableMode()

*Symbol:* GetTransformation()

*Return value:* ara::core::Result< Crypto

*Errors:* ara::crypto::CryptoErrc::k

4

BlockSize())

*Description:* Processe initial parts of message aligned to the block-size boundary. It is a copy-optimized

<span id="page-202-0"></span>**[SWS\_CRYPT\_23615]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > ProcessBlocks (ReadWriteMemRegion in

BlockSize())

*Description:* Processe initial parts of message aligned to the block-size boundary. It is a copy-optimized

<span id="page-202-1"></span>**[SWS\_CRYPT\_23616]**{DRAFT} **Definition of API function**

<span id="page-202-2"></span>5

203 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

block-size boundary)

method that doesn't use internal cache buffer! It can be used up to first non-block aligned data processing. **Pointer to the input-output buffer must be aligned to the block-size boundary!**

*Parameters (inout):* inOut an input and output data buffer, i.e. the whole buffer should be updated

block-size boundary)

if sizes of the input and output buffers are not equal

if the input and output buffers partially intersect

method that doesn't use the internal cache buffer! It can be used only before processing of any non-aligned to the block-size boundary data. **Pointers to the input and output buffers must be aligned to the block-size boundary!** The input and output buffers may completely coincide,

if size of the input buffer is not divisible by the block size (see Get

if this method is called after processing of non-aligned data (to the

if the data processing was not started by a call of the Start() method

if size of the inOut buffer is not divisible by the block size (see Get

if this method is called after processing of non-aligned data (to the

if the data processing was not started by a call of the Start() method

ara::crypto::CryptoErrc::k IncompatibleArguments

*Errors:*

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Errors:*

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k InOutBuffersIntersect

ara::crypto::CryptoErrc::k InvalidUsageOrder

ara::crypto::CryptoErrc::k ProcessingNotStarted

**ara::crypto::cryp::StreamCipherCtx::ProcessBlocks** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4) *Symbol:* ProcessBlocks(ReadWriteMemRegion inOut)

Out) noexcept=0;

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k InvalidUsageOrder

ara::crypto::CryptoErrc::k ProcessingNotStarted

**ara::crypto::cryp::StreamCipherCtx::ProcessBytes** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4) *Symbol:* ProcessBytes(ReadOnlyMemRegion in)

*Return value:* ara::core::Result< void > –

but they must not partially intersect!

4

an output data buffer

transformation result

*Description:* Processe a non-final part of message (that is not aligned to the block-size boundary). If (Is

<span id="page-203-0"></span>**[SWS\_CRYPT\_23627]**{DRAFT} **Definition of API function**

<span id="page-203-1"></span>**[SWS\_CRYPT\_23613]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > Seek (std::int64\_t offset, bool from

*Parameters (in):* offset the offset value in bytes, relative to begin or current position in the gamma stream 5

204 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

control the chunking of the original message!

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

if the input and output buffers intersect

BytewiseMode() == false) then it **must** be: bs= GetBlockSize(),out.size()>= ((in.size()+bs-1)/bs)\*bs) If (IsBytewiseMode() == true) then it **must** be: out.size() >= in.size() The input and output buffers must not intersect! This method is "copy inefficient", therefore it should be used only in conditions when an application cannot

if the output buffer has capacity insufficient for placing of the

if data processing was not started by a call of the Start() method

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > ProcessBytes (ReadOnlyMemRegion in) noexcept=0;

*Parameters (in):* in an input data buffer

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k InOutBuffersIntersect

ara::crypto::CryptoErrc::k ProcessingNotStarted

**ara::crypto::cryp::StreamCipherCtx::Reset** d

*Return value:* ara::core::Result< void > –

**ara::crypto::cryp::StreamCipherCtx::Seek** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4) *Symbol:* Seek(std::int64\_t offset, bool fromBegin=true)

<span id="page-203-2"></span>Begin=true) noexcept=0;

*Description:* Clear the crypto context.

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

*Errors:*

4

*Return value:* ara::core::Result< void > –

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k ProcessingNotStarted

ara::crypto::CryptoErrc::k BelowBoundary

ara::crypto::CryptoErrc::k InvalidArgument

Unsupported

**ara::crypto::cryp::StreamCipherCtx::SetKey** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

*Parameters (in):* key the source key object

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k InvalidArgument

*Description:* Set (deploy) a key to the stream chiper algorithm context.

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

**ara::crypto::cryp::StreamCipherCtx::Start** d

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02304\)](#page-24-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Errors:*

*Errors:*

fromBegin the starting point for positioning within the stream: from begin (if true) or from current position (if false)

optional error condition)

CryptoTransform transform=CryptoTransform::kEncrypt) noexcept=0;

cipher algorithm context

Mode()) *Description:* Set the position of the next byte within the stream of the encryption/decryption gamma.

<span id="page-204-0"></span>**[SWS\_CRYPT\_23623]**{DRAFT} **Definition of API function**

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform=CryptoTransform::kEncrypt) *Syntax:* virtual ara::core::Result< void > SetKey (const [SymmetricKey](#page-111-5) &key,

transform the transformation type "direction indicator"

context

<span id="page-204-1"></span>**[SWS\_CRYPT\_23625]**{DRAFT} **Definition of API function**

5

205 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

if the seek operation is not supported by the current mode

if the offset value is incorrect (in context of the the fromBegin argument), i.e. it points before begin of the stream (note: it is an

if the data processing was not started by a call of the Start() method

if the offset is not aligned to the required boundary (see IsBytewise

<span id="page-204-2"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context (taking into account the direction specified by transform) is prohibited by the

if the provided transformation direction is not allowed in stream

"allowed usage" restrictions of provided key object

<span id="page-205-1"></span>4

*Syntax:* virtual ara::core::Result< void > Start (ReadOnlyMemRegion iv=ReadOnly

the initialization)

*Description:* Initialize the context for a new data stream processing or generation (depending from the

implementation may use the leading bytes only from the sequence.

<span id="page-205-0"></span>**[SWS\_CRYPT\_23626]**{DRAFT} **Definition of API function**

the initialization)

*Description:* Initialize the context for a new data stream processing or generation (depending from the

implementation may use the leading bytes only from the sequence.

206 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

doesn't support the IV variation

primitive). If IV size is greater than maximally supported by the algorithm then an

*Syntax:* virtual ara::core::Result< void > Start (const [SecretSeed](#page-108-5) &iv)

*Parameters (in):* iv the Initialization Vector (IV) or "nonce" object

i.e. if (iv.empty() == false)

primitive). If IV size is greater than maximally supported by the algorithm then an

if the context was not initialized by deploying a key

if the context was not initialized by deploying a key

restrictions of the provided SecretSeed object

if the size of provided IV is not supported (i.e. if it is not enough for

if the base algorithm (or its current implementation) principally

if this transformation type is prohibited by the "allowed usage"

if the size of provided IV is not supported (i.e. if it is not enough for

if the base algorithm (or its current implementation) principally doesn't support the IV variation, but provided IV value is not empty,

*Parameters (in):* iv an optional Initialization Vector (IV) or "nonce" value

*Symbol:* Start(ReadOnlyMemRegion iv=ReadOnlyMemRegion())

ara::crypto::CryptoErrc::k UninitializedContext

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k

Unsupported

**ara::crypto::cryp::StreamCipherCtx::Start** d

*Symbol:* Start(const SecretSeed &iv)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

noexcept=0;

ara::crypto::CryptoErrc::k UninitializedContext

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k

Unsupported

UsageViolation

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Errors:*

*Errors:*

MemRegion()) noexcept=0;

<span id="page-206-0"></span>**[SWS\_CRYPT\_23702]**{DRAFT} **Definition of API function**

*Syntax:* virtual [CryptoService::Uptr](#page-219-6) GetCryptoService () const noexcept=0;

<span id="page-206-2"></span>**[SWS\_CRYPT\_23711]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< CryptoTransform > GetTransformation ()

*Description:* Get the kind of transformation configured for this context: kEncrypt or kDecrypt.

**ara::crypto::cryp::SymmetricBlockCipherCtx::ProcessBlock** d

*Symbol:* ProcessBlock(ReadOnlyMemRegion in, bool suppressPadding=false)

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-110-3)

noexcept=0; *Parameters (in):* in the input data block

<span id="page-206-3"></span>CryptoTransform

<span id="page-206-1"></span>**[SWS\_CRYPT\_23716]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

5

207 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

if SetKey() has not been called yet.

ProcessBlock (ReadOnlyMemRegion in, bool suppressPadding=false) const

suppressPadding if true then this method doesn't apply padding, hence the input

padding to the same effect.

<span id="page-206-5"></span>buffer be of the same size as the block-size, i.e. either the data to be processed exactly fits the block-size or the user must apply

**ara::crypto::cryp::SymmetricBlockCipherCtx::GetCryptoService** d

**ara::crypto::cryp::SymmetricBlockCipherCtx::GetTransformation** d

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-110-3)

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-110-3)

const noexcept=0;

UninitializedContext

Transform >

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Symbol:* GetTransformation()

*Return value:* ara::core::Result< Crypto

*Errors:* ara::crypto::CryptoErrc::k

<span id="page-206-4"></span>*Symbol:* GetCryptoService()

*Return value:* CryptoService::Uptr –

*Description:* Get CryptoService instance.

4

<span id="page-207-1"></span>**[SWS\_CRYPT\_23715]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

ProcessBlocks (ReadOnlyMemRegion in) const noexcept=0;

BlockSize()) *Description:* Process (encrypt / decrypt) an input block according to the configuration. The in must have a

<span id="page-207-0"></span>**[SWS\_CRYPT\_23712]**{DRAFT} **Definition of API function**

*Return value:* ara::core::Result< void > true if the transformation requires the maximum size of input data

5

208 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

and false otherwise

size that is divisible by the block size (see GetBlockSize()). **The pointer to the input buffer**

<span id="page-207-2"></span>an output data buffer

the output buffer containing the transformation result

if the context was not initialized by calling SetKey()

if the boolean parameter suppressPadding was set to TRUE and the provided input buffer does not match the block-size.

if size of the input buffer is not divisible by the block size (see Get

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

*Description:* Process (encrypt / decrypt) an input block according to the configuration.

**ara::crypto::cryp::SymmetricBlockCipherCtx::ProcessBlocks** d

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-110-3)

*Symbol:* ProcessBlocks(ReadOnlyMemRegion in)

*Parameters (in):* in an input data buffer

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k UninitializedContext

ara::crypto::CryptoErrc::k InvalidInputSize

**ara::crypto::cryp::SymmetricBlockCipherCtx::Reset** d

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-110-3)

*Errors:* if the context was not initialized by a key value

**must be aligned to the block-size boundary!**

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

if the transformation direction of this context is configurable during

<span id="page-208-2"></span>if the provided key object belongs to a different CryptoProvider

if the transformation type associated with this context (taking into account the direction specified by transform) is prohibited by the

if the provided transformation direction is not allowed in Symmetric

"allowed usage" restrictions of provided key object

an initialization, but the context was not initialized yet

4

*Description:* Indicate that the currently configured transformation accepts only complete blocks of input data.

<span id="page-208-0"></span>**[SWS\_CRYPT\_23710]**{DRAFT} **Definition of API function**

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform=CryptoTransform::kEncrypt) *Syntax:* virtual ara::core::Result< void > SetKey (const [SymmetricKey](#page-111-5) &key,

transform the transformation type "direction indicator"

instance

<span id="page-208-1"></span>**[SWS\_CRYPT\_24013]**{DRAFT} **Definition of API function**

**ara::crypto::cryp::SymmetricKeyWrapperCtx::CalculateWrappedKeySize** d

*Syntax:* virtual std::size\_t CalculateWrappedKeySize (std::size\_t keyLength)

*Description:* Calculate size of the wrapped key in bytes from original key length in bits. This method can be useful for some implementations different from RFC3394 / RFC5649.

209 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

CryptoTransform transform=CryptoTransform::kEncrypt) noexcept=0;

<span id="page-208-3"></span>BlockCipher algorithm context

*Errors:* ara::crypto::CryptoErrc::k

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Errors:*

UninitializedContext

c*[\(RS\\_CRYPTO\\_02309,](#page-26-1) [RS\\_CRYPTO\\_02108\)](#page-21-5)*

Clear the crypto context.

**ara::crypto::cryp::SymmetricBlockCipherCtx::SetKey** d

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-110-3)

*Parameters (in):* key the source key object

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k InvalidArgument

*Description:* Set (deploy) a key to the symmetric algorithm context.

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3) *Symbol:* CalculateWrappedKeySize(std::size\_t keyLength)

const noexcept=0; *Parameters (in):* keyLength original key length in bits *Return value:* std::size\_t size of the wrapped key in bytes

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Return value:* ara::core::Result< void > –

<span id="page-209-0"></span>**[SWS\_CRYPT\_24002]**{DRAFT} **Definition of API function**

<span id="page-209-2"></span>**[SWS\_CRYPT\_24012]**{DRAFT} **Definition of API function**

**ara::crypto::cryp::SymmetricKeyWrapperCtx::GetMaxTargetKeyLength** d

*Syntax:* virtual std::size\_t GetMaxTargetKeyLength () const noexcept=0;

*Description:* Get maximum length of the target key supported by the implementation. This method can be useful for some implementations different from RFC3394 / RFC5649.

<span id="page-209-1"></span>**[SWS\_CRYPT\_24011]**{DRAFT} **Definition of API function**

**ara::crypto::cryp::SymmetricKeyWrapperCtx::GetTargetKeyGranularity** d

*Syntax:* virtual std::size\_t GetTargetKeyGranularity () const noexcept=0;

*Description:* Get expected granularity of the target key (block size). If the class implements RFC3394 (KW

210 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-209-4"></span>without padding) then this method should return 8 (i.e. 8 octets = 64 bits). If the class

implements RFC5649 (KW with padding) then this method should return 1 (i.e. 1 octet = 8 bits).

*Return value:* std::size\_t maximum length of the target key in bits

**ara::crypto::cryp::SymmetricKeyWrapperCtx::GetExtensionService** d

*Syntax:* virtual [ExtensionService::Uptr](#page-220-7) GetExtensionService () const

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3)

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3)

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3)

*Return value:* std::size\_t size of the block in bytes

<span id="page-209-3"></span>noexcept=0;

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Symbol:* GetTargetKeyGranularity()

*Symbol:* GetExtensionService()

*Return value:* ExtensionService::Uptr –

*Description:* Get ExtensionService instance.

*Symbol:* GetMaxTargetKeyLength()

<span id="page-210-1"></span>**[SWS\_CRYPT\_24019]**{DRAFT} **Definition of API function**

<span id="page-210-0"></span>**[SWS\_CRYPT\_24018]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > SetKey (const [SymmetricKey](#page-111-5) &key, CryptoTransform transform) noexcept=0;

transform the transformation type "direction indicator"

context

<span id="page-210-2"></span>**[SWS\_CRYPT\_24016]**{DRAFT} **Definition of API function**

*Symbol:* UnwrapKey(ReadOnlyMemRegion wrappedKey, AlgId algId, AllowedUsageFlags allowedUsage) 5

211 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-210-3"></span>if the provided key object is incompatible with this symmetric key

if the transformation type associated with this context (taking into account the direction specified by transform) is prohibited by the

if the provided transformation direction is not allowed in Symmetric

"allowed usage" restrictions of provided key object

<span id="page-210-4"></span>Key wrapper algorithm context

**ara::crypto::cryp::SymmetricKeyWrapperCtx::Reset** d

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3)

**ara::crypto::cryp::SymmetricKeyWrapperCtx::SetKey** d

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3)

*Parameters (in):* key the source key object

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k InvalidArgument

*Description:* Set (deploy) a key to the symmetric key wrapper algorithm context.

**ara::crypto::cryp::SymmetricKeyWrapperCtx::UnwrapKey** d

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3)

UsageViolation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

*Return value:* ara::core::Result< void > –

*Symbol:* SetKey(const SymmetricKey &key, CryptoTransform transform)

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Errors:*

*Return value:* ara::core::Result< void > –

*Description:* Clear the crypto context.

4

wrappedKey a memory region that contains wrapped key

material

*Description:* Execute the "key unwrap" operation for provided BLOB and produce Key object. This method

<span id="page-211-0"></span>**[SWS\_CRYPT\_24015]**{DRAFT} **Definition of API function**

*Symbol:* UnwrapSeed(ReadOnlyMemRegion wrappedSeed, AlgId targetAlgId, SecretSeed::Usage

*Syntax:* virtual ara::core::Result< [SecretSeed::Uptrc](#page-223-5) > UnwrapSeed (ReadOnlyMem

wrappedSeed a memory region that contains wrapped seed

seed-length)

allowedUsage allowed usage scope of the target seed

5

212 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Errors:* if the size of provided wrapped seed is unsupported

unwrapped in following way: SymmetricKey::Uptrc key = Symmetric

*Errors:* if the size of provided wrapped key is unsupported

algId an identifier of the target symmetric crypto algorithm

the target key can be used

(ReadOnlyMemRegion wrappedKey, AlgId algId, AllowedUsageFlags allowed

allowedUsage bit-flags that define a list of allowed transformations' types in which

if the context was not initialized by a key value

should be compliant to RFC3394 or RFC5649, if implementation is based on the AES block cipher and applied to an AES key. The created Key object has following attributes: session and non-exportable (because it was imported without meta-information)! SymmetricKey may be

Key::Cast(UnwrapKey(wrappedKey, ...)); PrivateKey may be unwrapped in following way: PrivateKey::Uptrc key = PrivateKey::Cast(UnwrapKey(wrapped Key, ...)); In both examples the Cast() method may additionally **throw** the BadObject

Region wrappedSeed, AlgId targetAlgId, SecretSeed::Usage allowedUsage)

unique smart pointer to SecretSeed object, which keeps

if the context was not initialized by a key value

targetAlgId the target symmetric algorithm identifier (also defines a target

unwrapped key material

TypeException if an actual type of the unwrapped key differs from the target one!

unique smart pointer to Key object, which keeps unwrapped key

*Syntax:* virtual ara::core::Result< [RestrictedUseObject::Uptrc](#page-216-5) > UnwrapKey

Usage) const noexcept=0;

*Parameters (in):*

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02115\)](#page-22-1)*

*Kind:* function

*Parameters (in):*

RestrictedUse Object::Uptrc >

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

**ara::crypto::cryp::SymmetricKeyWrapperCtx::UnwrapSeed** d

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3)

<span id="page-211-1"></span>allowedUsage)

Seed::Uptrc >

*Return value:* ara::core::Result< Secret

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

const noexcept=0;

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

4 *Description:* Execute the "key unwrap" operation for provided BLOB and produce SecretSeed object. This

<span id="page-212-1"></span>**[SWS\_CRYPT\_24014]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > Wrap

KeyMaterial (const [RestrictedUseObject](#page-108-4) &key) const noexcept=0;

<span id="page-212-2"></span>Vector of bytes with the wrapped key

if the context was not initialized by a key value

compliant to RFC3394 or RFC5649, if an implementation is based on the AES block cipher and applied to an AES key. Method CalculateWrappedKeySize() can be used for size

**ara::crypto::cryp::SymmetricKeyWrapperCtx::WrapKeyMaterial** d

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3) *Symbol:* WrapKeyMaterial(const RestrictedUseObject &key)

*Parameters (in):* key a key that should be wrapped

ara::crypto::CryptoErrc::k InvalidInputSize

ara::crypto::CryptoErrc::k UninitializedContext

*Errors:* if the key object has an unsupported length

calculation of the required output buffer.

**ara::crypto::cryp::VerifierPublicCtx::GetSignatureService** d

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-111-4)

noexcept=0;

*Description:* Execute the "key wrap" operation for the provided key material. This method should be

*Syntax:* virtual [SignatureService::Uptr](#page-224-7) GetSignatureService () const

<span id="page-212-0"></span>**[SWS\_CRYPT\_24102]**{DRAFT} **Definition of API function**

213 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ara::core::Vector< ara::core::Byte > >

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Symbol:* GetSignatureService()

*Return value:* SignatureService::Uptr –

*Description:* Extension service member class.

method should be compliant to RFC3394 or RFC5649, if implementation is based on the AES block cipher and applied to an AES key material. The created SecretSeed object has following attributes: session and non-exportable (because it was imported without meta-information).

<span id="page-213-1"></span>**[SWS\_CRYPT\_24116]**{DRAFT} **Definition of API function**

<span id="page-213-0"></span>**[SWS\_CRYPT\_24115]**{DRAFT} **Definition of API function**

<span id="page-213-3"></span>if the provided key object is incompatible with this symmetric key

<span id="page-213-5"></span>if the transformation type associated with this context is prohibited by the "allowed usage" restrictions of provided key object

*Syntax:* virtual ara::core::Result< void > SetKey (const [PublicKey](#page-107-6) &key)

context

<span id="page-213-2"></span>**[SWS\_CRYPT\_24111]**{DRAFT} **Definition of API function**

*Symbol:* VerifyPrehashed(CryptoAlgId hashAlgId, ReadOnlyMemRegion hashValue, const Signature &signature, ReadOnlyMemRegion context=ReadOnlyMemRegion()) *Syntax:* virtual ara::core::Result< bool > VerifyPrehashed (CryptoAlgId hashAlg

> <span id="page-213-6"></span>signature the signature object for verification 5

214 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-213-7"></span>hashAlgId hash function algorithm ID

MemRegion context=ReadOnlyMemRegion()) const noexcept=0;

Id, ReadOnlyMemRegion hashValue, const [Signature](#page-109-3) &signature, ReadOnly

<span id="page-213-4"></span>hashValue hash function value (resulting digest without any truncations)

**ara::crypto::cryp::VerifierPublicCtx::Reset** d

*Return value:* ara::core::Result< void > –

**ara::crypto::cryp::VerifierPublicCtx::SetKey** d

*Symbol:* SetKey(const PublicKey &key)

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-111-4)

noexcept=0; *Parameters (in):* key the source key object

> CryptoErrc::k IncompatibleObject

Violation

c*[\(RS\\_CRYPTO\\_02001,](#page-18-2) [RS\\_CRYPTO\\_02003\)](#page-18-4)*

CryptoErrc::kUsage

*Description:* Set (deploy) a key to the verifier public algorithm context.

**ara::crypto::cryp::VerifierPublicCtx::VerifyPrehashed** d

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-111-4)

*Description:* Clear the crypto context.

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-111-4)

*Syntax:* virtual ara::core::Result< void > Reset () noexcept=0;

*Kind:* function

*Symbol:* Reset()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02108\)](#page-21-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Parameters (in):*

*Errors:*

if the method hashFn.Finish() was not called before this method call

if the CryptoAlgId of hashFn differs from the CryptoAlgId of this

if the size of the supplied context is incompatible with the

4

*Return value:* ara::core::Result< bool > true if the signature was verified successfully and false otherwise

context

*Description:* Verify signature by a digest value stored in the hash-function context. This is a pass-through

amd then calls the verify() interface from SWS\_CRYPT\_24113.

<span id="page-214-0"></span>**[SWS\_CRYPT\_24112]**{DRAFT} **Definition of API function**

*Symbol:* Verify(ReadOnlyMemRegion value, ReadOnlyMemRegion signature, ReadOnlyMemRegion

*Syntax:* virtual ara::core::Result< bool > Verify (ReadOnlyMemRegion value,

CryptoErrc::kProcessing

CryptoErrc::kInvalidInput

CryptoErrc::kInvalid Argument

NotFinished

Size

**ara::crypto::cryp::VerifierPublicCtx::Verify** d

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-111-4)

> CryptoErrc::k UninitializedContext

Size

CryptoErrc::kInvalidInput

context=ReadOnlyMemRegion())

Region()) const noexcept=0;

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Parameters (in):*

*Errors:*

concrete algorithm)

<span id="page-214-1"></span>context an optional user supplied "context" (its support depends from

configured signature algorithm.

ReadOnlyMemRegion signature, ReadOnlyMemRegion context=ReadOnlyMem

context an optional user supplied "context" (its support depends from

for implementation of the "multiple passes" signature algorithms that process a message directly, i.e. without "pre-hashing" (like Ed25519ctx). But also this method is suitable for implementation of the traditional signature schemes with pre-hashing (like Ed25519ph, Ed448ph, ECDSA). If the target algorithm doesn't support the context argument then the empty (default) value must be supplied! The user supplied context may be used for such

concrete algorithm)

*Return value:* ara::core::Result< bool > true if the signature was verified successfully and false otherwise

*Description:* Verify signature BLOB by a directly provided hash or message value. This method can be used

215 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Errors:* if the context was not initialized by a key value

algorithms as: Ed25519ctx, Ed25519ph, Ed448ph.

value the (pre-)hashed or direct message value that should be verified signature the signature BLOB for the verification (the BLOB contains a plain

respectively, i.e. total BLOB size is 64 bytes)

if the context argument has unsupported size

<span id="page-214-2"></span>sequence of the digital signature components located in fixed/ maximum length fields defined by the algorithm specification, and each component is presented by a raw bytes sequence padded by zeroes to full length of the field; e.g. in case of (EC)DSA-256 (i.e. length of the q module is 256 bits) the signature BLOB must have two fixed-size fields: 32 + 32 bytes, for R and S components

interface to SWS\_CRYPT\_24113 for developer convenience, i.e. it adds additional input checks

<span id="page-215-0"></span>**[SWS\_CRYPT\_24113]**{DRAFT} **Definition of API function**

*Symbol:* VerifyPrehashed(const HashFunctionCtx &hashFn, const Signature &signature, ReadOnlyMem

*Syntax:* virtual ara::core::Result< bool > VerifyPrehashed (const [HashFunction](#page-105-3)

*Return value:* ara::core::Result< bool > true if the signature was verified successfully and false otherwise

AlgId

object.

*Description:* Verify signature by a digest value stored in the hash-function context. This is a pass-through

<span id="page-215-1"></span>**[SWS\_CRYPT\_24114]**{DRAFT} **Definition of API function**

*Symbol:* VerifyPrehashed(const HashFunctionCtx &hashFn, ReadOnlyMemRegion signature, ReadOnly

*Syntax:* virtual ara::core::Result< bool > VerifyPrehashed (const [HashFunction](#page-105-3)

*Return value:* ara::core::Result< bool > true if the signature was verified successfully and false otherwise 5

216 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

context=ReadOnlyMemRegion()) const noexcept=0; hashFn hash function to be used for hashing

signature the data BLOB to be verified

[Ctx](#page-105-3) &hashFn, ReadOnlyMemRegion signature, ReadOnlyMemRegion

<span id="page-215-3"></span>concrete algorithm)

context an optional user supplied "context" (its support depends from

amd then calls the default verify() interface.

MemRegion context=ReadOnlyMemRegion())

context=ReadOnlyMemRegion()) const noexcept=0; hashFn hash function to be used for hashing signature the signature object for the verification

[Ctx](#page-105-3) &hashFn, const [Signature](#page-109-3) &signature, ReadOnlyMemRegion

<span id="page-215-2"></span>concrete algorithm)

context an optional user supplied "context" (its support depends from

the configured signature algorithm.

interface to SWS\_CRYPT\_24112 for developer convenience, i.e. it adds additional input checks

if the CryptoAlgId of this context does not match the CryptoAlgId of signature; or the required CryptoAlgId of the hash is not kAlgId Default and the required hash CryptoAlgId of this context does not

if the provided hashAlgId is not kAlgIdDefault and the CryptoAlgId of the provided signature object does not match the provided hash

if the provided signature object does not reference the public key loaded to the context, i.e. if the COUID of the public key in the context is not equal to the COUID referenced from the signature

if the size of the supplied context or hashValue is incompatible with

match hashAlgId or the hash CryptoAlgId of signature

**ara::crypto::cryp::VerifierPublicCtx::VerifyPrehashed** d

Region context=ReadOnlyMemRegion())

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-111-4)

> CryptoErrc::k IncompatibleObject

CryptoErrc::k

Reference

Size

IncompatibleArguments

CryptoErrc::kBadObject

CryptoErrc::kInvalidInput

**ara::crypto::cryp::VerifierPublicCtx::VerifyPrehashed** d

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-111-4)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Kind:* function

*Parameters (in):*

*Parameters (in):*

*Errors:*

if the method hashFn.Finish() was not called before this method call

if the CryptoAlgId of hashFn differs from the CryptoAlgId of this

if the size of the supplied context or signature is incompatible with

4

context

*Description:* Verify signature by a digest value stored in the hash-function context. This is a pass-through

<span id="page-216-0"></span>**[SWS\_CRYPT\_24101]**{DRAFT} **Definition of API type ara::crypto::cryp::Verifier**

<span id="page-216-1"></span>**[SWS\_CRYPT\_20101]**{DRAFT} **Definition of API type ara::crypto::cryp::AuthCi-**

<span id="page-216-2"></span>**[SWS\_CRYPT\_24802]**{DRAFT} **Definition of API type**

217 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

and then calls the default verify() interface.

*Syntax:* using Uptr = std::unique\_ptr<VerifierPublicCtx>;

the configured signature algorithm.

interface to SWS\_CRYPT\_24112 for developer convenience, i.e. it adds additional input checks

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Kind:* type alias

<span id="page-216-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Kind:* type alias

<span id="page-216-3"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02207\)](#page-24-1)*

*Kind:* type alias

<span id="page-216-5"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02403\)](#page-27-3)*

**pherCtx::Uptr** d

**PublicCtx::Uptr** d

*Errors:*

CryptoErrc::kProcessing

CryptoErrc::kInvalidInput

CryptoErrc::kInvalid Argument

*Header file:* #include "ara/crypto/cryp/verifier\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::VerifierPublicCtx](#page-111-4)

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/auth\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::AuthCipherCtx](#page-102-6)

*Description:* Unique smart pointer of the interface.

**ara::crypto::cryp::RestrictedUseObject::Uptrc** d

*Scope:* [class ara::crypto::cryp::RestrictedUseObject](#page-108-4)

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<AuthCipherCtx>;

*Header file:* #include "ara/crypto/cryp/cryobj/restricted\_use\_object.h"

*Syntax:* using Uptrc = std::unique\_ptr<const RestrictedUseObject>;

NotFinished

Size

<span id="page-217-3"></span>**[SWS\_CRYPT\_29031]**{DRAFT} **Definition of API type ara::crypto::cryp::BlockSer-**

<span id="page-217-2"></span>**[SWS\_CRYPT\_20402]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

<span id="page-217-1"></span>**[SWS\_CRYPT\_20504]**{DRAFT} **Definition of API class ara::crypto::cryp::Crypto**

<span id="page-217-0"></span>**[SWS\_CRYPT\_20502]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

218 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**vice::Uptr** d

*Kind:* type alias

<span id="page-217-6"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* type alias

*Symbol:* AlgId

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

**Object::COIdentifier** d

*Kind:* struct

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* type alias

<span id="page-217-4"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

**Object::Uptrc** d

<span id="page-217-5"></span>*Symbol:* COIdentifier

**Context::AlgId** d

*Header file:* #include "ara/crypto/cryp/block\_service.h" *Scope:* [class ara::crypto::cryp::BlockService](#page-102-7)

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/crypto\_context.h" *Scope:* [class ara::crypto::cryp::CryptoContext](#page-102-5)

*Syntax:* using AlgId = CryptoAlgId;

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

*Syntax:* struct COIdentifier {...}; *Description:* Unique identifier of this CryptoObject.

*Syntax:* using Uptr = std::unique\_ptr<BlockService>;

*Description:* Type definition of vendor specific binary Crypto Primitive ID.

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Description:* Unique smart pointer of the constant interface.

*Syntax:* using Uptrc = std::unique\_ptr<const CryptoObject>;

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

<span id="page-218-0"></span>**[SWS\_CRYPT\_20501]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

<span id="page-218-1"></span>**[SWS\_CRYPT\_20641]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

<span id="page-218-3"></span>**[SWS\_CRYPT\_20644]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

<span id="page-218-2"></span>**[SWS\_CRYPT\_20643]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

219 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Object::Uptr** d

*Kind:* type alias

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* type alias

<span id="page-218-5"></span>*Symbol:* AlgId

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* type alias

<span id="page-218-6"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* type alias

<span id="page-218-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

**PrimitiveId::Uptr** d

*Description:* type definition pointer

**PrimitiveId::Uptrc** d

**PrimitiveId::AlgId** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h"

*Syntax:* using Uptr = std::unique\_ptr<CryptoObject>;

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Description:* Type definition of vendor specific binary Crypto Primitive ID.

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_primitive\_id.h"

*Syntax:* using Uptr = std::unique\_ptr<CryptoPrimitiveId>;

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5)

*Description:* type definition pointer to const

*Syntax:* using Uptrc = std::unique\_ptr<const CryptoPrimitiveId>;

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5)

*Scope:* [class ara::crypto::cryp::CryptoPrimitiveId](#page-103-5)

*Syntax:* using AlgId = CryptoAlgId;

*Scope:* [class ara::crypto::cryp::CryptoObject](#page-103-4)

*Description:* Unique smart pointer of the interface.

<span id="page-219-0"></span>**[SWS\_CRYPT\_20703]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

<span id="page-219-1"></span>**[SWS\_CRYPT\_20701]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

<span id="page-219-3"></span>**[SWS\_CRYPT\_29024]**{DRAFT} **Definition of API type ara::crypto::cryp::Crypto**

<span id="page-219-2"></span>**[SWS\_CRYPT\_20801]**{DRAFT} **Definition of API type ara::crypto::cryp::Decryptor**

220 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Provider::AlgId** d

**Provider::Uptr** d

*Kind:* type alias

<span id="page-219-4"></span>*Symbol:* AlgId

*Kind:* type alias

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02109\)](#page-21-6)*

*Kind:* type alias

<span id="page-219-6"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* type alias

<span id="page-219-5"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

**PrivateCtx::Uptr** d

**Service::Uptr** d

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

*Description:* A short alias for Algorithm ID type definition.

*Header file:* #include "ara/crypto/cryp/crypto\_provider.h" *Scope:* [class ara::crypto::cryp::CryptoProvider](#page-103-3)

*Description:* Shared smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/crypto\_service.h" *Scope:* [class ara::crypto::cryp::CryptoService](#page-104-4)

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<CryptoProvider>;

*Syntax:* using Uptr = std::unique\_ptr<CryptoService>;

*Header file:* #include "ara/crypto/cryp/decryptor\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::DecryptorPrivateCtx](#page-104-5)

*Syntax:* using Uptr = std::unique\_ptr<DecryptorPrivateCtx>;

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Syntax:* using AlgId = CryptoPrimitiveId::AlgId;

<span id="page-220-2"></span>**[SWS\_CRYPT\_29011]**{DRAFT} **Definition of API type ara::crypto::cryp::Digest**

<span id="page-220-0"></span>**[SWS\_CRYPT\_21001]**{DRAFT} **Definition of API type ara::crypto::cryp::Encryptor**

<span id="page-220-3"></span>**[SWS\_CRYPT\_29042]**{DRAFT}**Definition of API type ara::crypto::cryp::Extension**

<span id="page-220-1"></span>**[SWS\_CRYPT\_21101]**{DRAFT} **Definition of API type ara::crypto::cryp::Hash**

221 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Service::Uptr** d

*Kind:* type alias

<span id="page-220-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* type alias

<span id="page-220-5"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Kind:* type alias

<span id="page-220-7"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

**FunctionCtx::Uptr** d

*Kind:* type alias

<span id="page-220-6"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02205\)](#page-23-0)*

**Service::Uptr** d

**PublicCtx::Uptr** d

*Header file:* #include "ara/crypto/cryp/digest\_service.h" *Scope:* [class ara::crypto::cryp::DigestService](#page-104-6)

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/encryptor\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::EncryptorPublicCtx](#page-105-4)

*Header file:* #include "ara/crypto/cryp/extension\_service.h" *Scope:* [class ara::crypto::cryp::ExtensionService](#page-105-6)

*Header file:* #include "ara/crypto/cryp/hash\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::HashFunctionCtx](#page-105-3)

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<EncryptorPublicCtx>;

*Syntax:* using Uptr = std::unique\_ptr<ExtensionService>;

*Syntax:* using Uptr = std::unique\_ptr<HashFunctionCtx>;

*Syntax:* using Uptr = std::unique\_ptr<DigestService>;

<span id="page-221-1"></span>**[SWS\_CRYPT\_21301]**{DRAFT} **Definition of API type ara::crypto::cryp::Key**

<span id="page-221-2"></span>**[SWS\_CRYPT\_21401]**{DRAFT} **Definition of API type ara::crypto::cryp::KeyDe-**

<span id="page-221-0"></span>**[SWS\_CRYPT\_21501]**{DRAFT} **Definition of API type ara::crypto::cryp::Key**

<span id="page-221-3"></span>**[SWS\_CRYPT\_21801]**{DRAFT} **Definition of API type ara::crypto::cryp::KeyEn-**

222 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Header file:* #include "ara/crypto/cryp/key\_agreement\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyAgreementPrivateCtx](#page-105-5)

*Header file:* #include "ara/crypto/cryp/key\_decapsulator\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDecapsulatorPrivateCtx](#page-106-6)

*Header file:* #include "ara/crypto/cryp/key\_derivation\_function\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyDerivationFunctionCtx](#page-106-4)

*Header file:* #include "ara/crypto/cryp/key\_encapsulator\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::KeyEncapsulatorPublicCtx](#page-106-5)

*Description:* Unique smart pointer of this interface.

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<KeyAgreementPrivateCtx>;

*Syntax:* using Uptr = std::unique\_ptr<KeyDecapsulatorPrivateCtx>;

*Syntax:* using Uptr = std::unique\_ptr<KeyDerivationFunctionCtx>;

*Syntax:* using Uptr = std::unique\_ptr<KeyEncapsulatorPublicCtx>;

**AgreementPrivateCtx::Uptr** d

*Kind:* type alias

<span id="page-221-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02104\)](#page-21-2)*

**capsulatorPrivateCtx::Uptr** d

*Kind:* type alias

<span id="page-221-5"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02104\)](#page-21-2)*

**DerivationFunctionCtx::Uptr** d

*Kind:* type alias

<span id="page-221-6"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02103\)](#page-20-4)*

**capsulatorPublicCtx::Uptr** d

*Kind:* type alias

<span id="page-221-7"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02209\)](#page-24-3)*

<span id="page-222-1"></span>**[SWS\_CRYPT\_22101]**{DRAFT} **Definition of API type ara::crypto::cryp::Message**

<span id="page-222-2"></span>**[SWS\_CRYPT\_22201]**{DRAFT} **Definition of API type ara::crypto::cryp::MsgRe-**

<span id="page-222-3"></span>**[SWS\_CRYPT\_22501]**{DRAFT} **Definition of API type ara::crypto::cryp::Private**

<span id="page-222-0"></span>**[SWS\_CRYPT\_22701]**{DRAFT} **Definition of API type ara::crypto::cryp::Public**

223 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**AuthnCodeCtx::Uptr** d

<span id="page-222-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02203\)](#page-23-1)*

**coveryPublicCtx::Uptr** d

<span id="page-222-5"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

*Kind:* type alias

<span id="page-222-6"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

<span id="page-222-7"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

**Key::Uptrc** d

**Key::Uptrc** d

*Kind:* type alias

*Kind:* type alias

*Header file:* #include "ara/crypto/cryp/message\_authn\_code\_ctx.h" *Scope:* [class ara::crypto::cryp::MessageAuthnCodeCtx](#page-107-3)

*Header file:* #include "ara/crypto/cryp/msg\_recovery\_public\_ctx.h" *Scope:* [class ara::crypto::cryp::MsgRecoveryPublicCtx](#page-107-4)

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/cryobj/private\_key.h"

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

*Scope:* [class ara::crypto::cryp::PublicKey](#page-107-6)

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::PrivateKey](#page-107-5)

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<MessageAuthnCodeCtx>;

*Syntax:* using Uptr = std::unique\_ptr<MsgRecoveryPublicCtx>;

*Syntax:* using Uptrc = std::unique\_ptr<const PrivateKey>;

*Syntax:* using Uptrc = std::unique\_ptr<const PublicKey>;

<span id="page-223-3"></span>**[SWS\_CRYPT\_22901]**{DRAFT} **Definition of API type ara::crypto::cryp::Random**

<span id="page-223-2"></span>**[SWS\_CRYPT\_24801]**{DRAFT} **Definition of API type**

<span id="page-223-0"></span>**[SWS\_CRYPT\_23001]**{DRAFT} **Definition of API type ara::crypto::cryp::Secret**

<span id="page-223-1"></span>**[SWS\_CRYPT\_23002]**{DRAFT} **Definition of API type ara::crypto::cryp::Secret**

224 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**GeneratorCtx::Uptr** d

*Kind:* type alias

<span id="page-223-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

*Kind:* type alias

<span id="page-223-6"></span>*Symbol:* Usage

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Kind:* type alias

<span id="page-223-5"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* type alias

<span id="page-223-7"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

**Seed::Uptrc** d

**Seed::Uptr** d

*Header file:* #include "ara/crypto/cryp/random\_generator\_ctx.h" *Scope:* [class ara::crypto::cryp::RandomGeneratorCtx](#page-108-3)

*Description:* Shared smart pointer of the interface.

**ara::crypto::cryp::RestrictedUseObject::Usage** d

*Scope:* [class ara::crypto::cryp::RestrictedUseObject](#page-108-4)

*Syntax:* using Usage = AllowedUsageFlags;

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Syntax:* using Uptr = std::unique\_ptr<SecretSeed>; *Description:* Unique smart pointer of a volatile interface instance.

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5)

*Description:* Unique smart pointer of a constant interface instance.

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5)

*Header file:* #include "ara/crypto/cryp/cryobj/restricted\_use\_object.h"

*Description:* Alias to the container type for bit-flags of allowed usages of the object.

*Syntax:* using Uptrc = std::unique\_ptr<const SecretSeed>;

*Syntax:* using Uptr = std::unique\_ptr<RandomGeneratorCtx>;

<span id="page-224-0"></span>**[SWS\_CRYPT\_23201]**{DRAFT} **Definition of API type ara::crypto::cryp::SigEn-**

<span id="page-224-3"></span>**[SWS\_CRYPT\_29001]**{DRAFT} **Definition of API type ara::crypto::cryp::Signature**

<span id="page-224-1"></span>**[SWS\_CRYPT\_23301]**{DRAFT} **Definition of API type**

<span id="page-224-2"></span>**[SWS\_CRYPT\_23501]**{DRAFT}**Definition of API type ara::crypto::cryp::SignerPri-**

225 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**codePrivateCtx::Uptr** d

<span id="page-224-5"></span>*Symbol:* Uptr

**Service::Uptr** d

*Kind:* type alias

*Kind:* type alias

<span id="page-224-7"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* type alias

<span id="page-224-4"></span>*Symbol:* Uptrc

*Kind:* type alias

<span id="page-224-6"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02204\)](#page-23-2)*

**vateCtx::Uptr** d

*Header file:* #include "ara/crypto/cryp/sig\_encode\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SigEncodePrivateCtx](#page-109-4)

*Description:* Unique smart pointer of the interface.

c*[\(RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_CRYPTO\\_02202\)](#page-23-3)*

*Header file:* #include "ara/crypto/cryp/signature\_service.h" *Scope:* [class ara::crypto::cryp::SignatureService](#page-109-5)

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

*Header file:* #include "ara/crypto/cryp/signer\_private\_ctx.h" *Scope:* [class ara::crypto::cryp::SignerPrivateCtx](#page-110-5)

*Description:* Unique smart pointer of the interface.

*Scope:* [class ara::crypto::cryp::Signature](#page-109-3)

*Description:* Unique smart pointer of the interface.

**ara::crypto::cryp::Signature::Uptrc** d

*Syntax:* using Uptr = std::unique\_ptr<SigEncodePrivateCtx>;

*Syntax:* using Uptr = std::unique\_ptr<SignatureService>;

*Syntax:* using Uptrc = std::unique\_ptr<const Signature>;

*Syntax:* using Uptr = std::unique\_ptr<SignerPrivateCtx>;

c*[\(RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_CRYPTO\\_02203,](#page-23-1) [RS\\_CRYPTO\\_02205\)](#page-23-0)*

<span id="page-225-0"></span>**[SWS\_CRYPT\_23601]**{DRAFT} **Definition of API type ara::crypto::cryp::Stream**

<span id="page-225-1"></span>**[SWS\_CRYPT\_23701]**{DRAFT} **Definition of API type**

<span id="page-225-2"></span>**[SWS\_CRYPT\_23801]**{DRAFT} **Definition of API type**

<span id="page-225-3"></span>**[SWS\_CRYPT\_24001]**{DRAFT} **Definition of API type**

226 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**CipherCtx::Uptr** d

*Kind:* type alias

<span id="page-225-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* type alias

<span id="page-225-5"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* type alias

<span id="page-225-7"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Kind:* type alias

<span id="page-225-6"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Header file:* #include "ara/crypto/cryp/stream\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::StreamCipherCtx](#page-110-4)

**ara::crypto::cryp::SymmetricBlockCipherCtx::Uptr** d

*Header file:* #include "ara/crypto/cryp/symmetric\_block\_cipher\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricBlockCipherCtx](#page-110-3)

*Syntax:* using Uptr = std::unique\_ptr<SymmetricBlockCipherCtx>;

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

**ara::crypto::cryp::SymmetricKey::Uptrc** d

*Scope:* [class ara::crypto::cryp::SymmetricKey](#page-111-5)

*Description:* Unique smart pointer of the interface.

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/cryp/cryobj/symmetric\_key.h"

**ara::crypto::cryp::SymmetricKeyWrapperCtx::Uptr** d

*Header file:* #include "ara/crypto/cryp/symmetric\_key\_wrapper\_ctx.h" *Scope:* [class ara::crypto::cryp::SymmetricKeyWrapperCtx](#page-111-3)

*Syntax:* using Uptr = std::unique\_ptr<SymmetricKeyWrapperCtx>;

*Syntax:* using Uptrc = std::unique\_ptr<const SymmetricKey>;

*Syntax:* using Uptr = std::unique\_ptr<StreamCipherCtx>;

<span id="page-226-0"></span>**[SWS\_CRYPT\_20506]**{DRAFT} **Definition of API variable**

<span id="page-226-1"></span>**[SWS\_CRYPT\_20507]**{DRAFT} **Definition of API variable**

<span id="page-226-3"></span>**[SWS\_CRYPT\_22503]**{DRAFT} **Definition of API variable**

*Syntax:* static const CryptoObjectType kObjectType = CryptoObjectType::kPrivate

<span id="page-226-2"></span>**[SWS\_CRYPT\_22702]**{DRAFT} **Definition of API variable ara::crypto::cryp::Public**

5

227 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* Static mapping of this interface to specific value of CryptoObjectType enumeration.

**ara::crypto::cryp::CryptoObject::COIdentifier::mCOType** d

**ara::crypto::cryp::CryptoObject::COIdentifier::mCouid** d

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h" *Scope:* [struct ara::crypto::cryp::CryptoObject::COIdentifier](#page-217-5)

*Header file:* #include "ara/crypto/cryp/cryobj/crypto\_object.h" *Scope:* [struct ara::crypto::cryp::CryptoObject::COIdentifier](#page-217-5)

*Syntax:* CryptoObjectType mCOType;

*Kind:* variable

*Symbol:* mCOType *Type:* CryptoObjectType

*Description:* type of objext

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* variable

*Symbol:* mCouid

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* variable

*Symbol:* kObjectType

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* variable

*Symbol:* kObjectType

**Key::kObjectType** d

*Type:* const CryptoObjectType

*Type:* CryptoObjectUid

*Description:* object identifier

*Syntax:* CryptoObjectUid mCouid;

**ara::crypto::cryp::PrivateKey::kObjectType** d

*Scope:* [class ara::crypto::cryp::PrivateKey](#page-107-5)

Key;

*Header file:* #include "ara/crypto/cryp/cryobj/private\_key.h"

*Header file:* #include "ara/crypto/cryp/cryobj/public\_key.h"

*Scope:* [class ara::crypto::cryp::PublicKey](#page-107-6)

*Type:* const CryptoObjectType

4 *Syntax:* static const CryptoObjectType kObjectType = CryptoObjectType::kPublic

<span id="page-227-0"></span>**[SWS\_CRYPT\_23003]**{DRAFT} **Definition of API variable ara::crypto::cryp::Secret**

*Syntax:* static const CryptoObjectType kObjectType = CryptoObjectType::kSecret

<span id="page-227-2"></span>**[SWS\_CRYPT\_23302]**{DRAFT} **Definition of API variable**

*Description:* Static mapping of this interface to specific value of CryptoObjectType enumeration.

*Syntax:* static const CryptoObjectType kObjectType = CryptoObjectType::k

*Syntax:* static const CryptoObjectType kObjectType = CryptoObjectType::k

228 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-227-1"></span>**[SWS\_CRYPT\_23802]**{DRAFT} **Definition of API variable**

c*[\(RS\\_CRYPTO\\_02204,](#page-23-2) [RS\\_CRYPTO\\_02203,](#page-23-1) [RS\\_CRYPTO\\_02205\)](#page-23-0)*

Key;

*Header file:* #include "ara/crypto/cryp/cryobj/secret\_seed.h"

*Scope:* [class ara::crypto::cryp::SecretSeed](#page-108-5)

Seed;

**ara::crypto::cryp::Signature::kObjectType** d

*Scope:* [class ara::crypto::cryp::Signature](#page-109-3)

*Type:* const CryptoObjectType

*Description:* Signature object initialized.

*Header file:* #include "ara/crypto/cryp/cryobj/signature.h"

Signature;

**ara::crypto::cryp::SymmetricKey::kObjectType** d

*Scope:* [class ara::crypto::cryp::SymmetricKey](#page-111-5)

*Header file:* #include "ara/crypto/cryp/cryobj/symmetric\_key.h"

SymmetricKey;

*Description:* const object type

c*[\(RS\\_CRYPTO\\_02202\)](#page-23-3)*

**Seed::kObjectType** d

*Kind:* variable

*Symbol:* kObjectType

c*[\(RS\\_CRYPTO\\_02007\)](#page-20-0)*

*Kind:* variable

*Symbol:* kObjectType

*Kind:* variable

*Symbol:* kObjectType

*Description:* const object type

c*[\(RS\\_CRYPTO\\_02201\)](#page-22-0)*

*Type:* const CryptoObjectType

*Type:* const CryptoObjectType

<span id="page-228-1"></span>**[SWS\_CRYPT\_10101]**{DRAFT} **Definition of API variable ara::crypto::CryptoOb-**

*Description:* UUID of a generator that has produced this COUID. This UUID can be associated with HSM,

<span id="page-228-3"></span>**[SWS\_CRYPT\_30400]**{DRAFT} **Definition of API class ara::crypto::keys::KeySlot**

<span id="page-228-2"></span>**[SWS\_CRYPT\_30100]**{DRAFT} **Definition of API class ara::crypto::keys::KeyStor-**

*Description:* Key Storage Provider interface. Any object is uniquely identified by the combination of its UUID

229 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-228-4"></span>and type. HSMs/TPMs implementing the concept of "non-extractable keys" should use own copies of externally supplied crypto objects. A few software Crypto Providers can share single

*Description:* Key slot port-prototype interface. This class enables access to a physicl key-slot.

**jectUid::mGeneratorUid** d

*Kind:* variable

*Type:* [Uuid](#page-301-3)

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* class

<span id="page-228-5"></span>*Symbol:* KeySlot

c*[\(RS\\_CRYPTO\\_02405\)](#page-27-2)*

*Kind:* class

**ageProvider** d

d

*Symbol:* mGeneratorUid

*Syntax:* Uuid mGeneratorUid;

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

physical host/ECU or VM.

<span id="page-228-0"></span>**8.2 C++ language binding Key Storage Provider**

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-297-4)

*Header file:* #include "ara/crypto/keys/keyslot.h" *Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::keys

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h"

key slot if they support same format.

c*[\(RS\\_CRYPTO\\_02109,](#page-21-6) [RS\\_CRYPTO\\_02305,](#page-25-0) [RS\\_CRYPTO\\_02401\)](#page-27-1)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::keys

*Syntax:* class KeyStorageProvider {...};

*Symbol:* KeyStorageProvider

*Syntax:* class KeySlot {...};

<span id="page-229-0"></span>**[SWS\_CRYPT\_30200]**{DRAFT} **Definition of API class ara::crypto::keys::Updates**

<span id="page-229-1"></span>**[SWS\_CRYPT\_30405]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Description:* Clear the content of this key-slot. This method must perform a secure cleanup without the ability

<span id="page-229-2"></span>**[SWS\_CRYPT\_30510]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

230 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result< void > Clear () noexcept=0;

<span id="page-229-3"></span>The "updates observer" interface should be implemented by a consumer application, if a software developer would like to get notifications about the slots' content update events.

if the target slot is not opened writeable.

to restore the object data! This method may be used for atomic update of a key slot scoped to some transaction. In such case the the slot will be updated only after correspondent call of

**Observer** d

*Kind:* class

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Symbol:* Clear()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02009\)](#page-20-2)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Symbol:* KeySlotContentProps()

*Description:* set content properties

**Slot::Clear** d

*Symbol:* UpdatesObserver

*Header file:* #include "ara/crypto/keys/updates\_observer.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::keys

*Syntax:* class UpdatesObserver {...}; *Description:* Definition of an "updates observer" interface.

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

*Return value:* ara::core::Result< void > –

**SlotContentProps::KeySlotContentProps** d

UnreservedResource

CommitTransaction().

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-242-3)

*Syntax:* KeySlotContentProps ()=default;

*Errors:* ara::crypto::CryptoErrc::k

<span id="page-230-2"></span>**[SWS\_CRYPT\_30401]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-230-0"></span>**[SWS\_CRYPT\_30408]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Syntax:* virtual ara::core::Result< [KeySlotContentProps](#page-242-3) > GetContentProps ()

<span id="page-230-1"></span>**[SWS\_CRYPT\_30403]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Syntax:* virtual ara::core::Result< cryp::CryptoProvider::Uptr > MyProvider ()

5

231 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

actual properties of a content in the key slot.

"User") access rights to the key slot

if this method is called by an Actor, which has no any("Owner" or

a unique\_pointer to the CryptoProvider to be used with this KeySlot

**Slot::~KeySlot** d

*Kind:* function

*Symbol:* ~KeySlot()

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02405\)](#page-27-2)*

**Slot::GetContentProps** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Symbol:* MyProvider()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Return value:* ara::core::Result<

**Slot::MyProvider** d

*Symbol:* GetContentProps()

*Return value:* ara::core::Result< Key

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

*Syntax:* virtual ~KeySlot () noexcept=default;

const noexcept=0;

ara::crypto::CryptoErrc::k EmptyContainer *Errors:* if the slot is empty

> ara::crypto::CryptoErrc::k AccessViolation

*Description:* Get an actual properties of a content in the key slot.

const noexcept=0;

cryp::Crypto Provider::Uptr >

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

SlotContentProps >

4 *Description:* Retrieve an instance of the CryptoProvider that owns this KeySlot. Any key slot always has an

<span id="page-231-2"></span>**[SWS\_CRYPT\_30407]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Syntax:* virtual ara::core::Result< [KeySlotPrototypeProps](#page-242-4) > GetPrototypedProps

<span id="page-231-0"></span>**[SWS\_CRYPT\_30404]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-231-1"></span>**[SWS\_CRYPT\_30409]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-231-3"></span>5

232 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

mentioned HSMs and the software implementation. .

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

**Slot::GetPrototypedProps** d

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

() const noexcept=0;

*Syntax:* virtual bool IsEmpty () const noexcept=0;

*Symbol:* Open(bool subscribeForUpdates=false, bool writeable=false)

*Return value:* bool true if the slot is empty or false otherwise

SlotPrototypeProps >

*Description:* Get the prototyped properties of the key slot.

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

*Description:* Check the slot for emptiness.

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

*Symbol:* GetPrototypedProps()

*Return value:* ara::core::Result< Key

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* function

*Symbol:* IsEmpty()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

**Slot::Open** d

**Slot::IsEmpty** d

associated default Crypto Provider that can serve this key slot. In the simplest case all key slots can be served by a single Crypto Provider installed on the Adaptive Platform. But in a more complicated case a few different Crypto Providers may coexist in the system, for example if ECU has one or a few HSMs and software cryptography implementation too, and each of them has own physical key storage. In such case different dedicated Crypto Providers may serve

the prototype properties of the key slot.

4 *Syntax:* virtual ara::core::Result< IOInterface::Uptr > Open (bool subscribeFor Updates=false, bool writeable=false) const noexcept=0;

content

opened *Description:* Open this key slot and return an IOInterface to its content. If the UpdatesObserver interface

<span id="page-232-1"></span>**[SWS\_CRYPT\_30301]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-232-0"></span>**[SWS\_CRYPT\_30406]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

5

233 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result< void > SaveCopy (const IOInterface

*Parameters (in):*

*Errors:*

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* function

**Slot::SaveCopy** d

*Symbol:* KeySlotPrototypeProps()

IOInterface::Uptr >

ara::crypto::CryptoErrc::k InvalidUsageOrder

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k ModifiedResource

Observer(SlotNumber).

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

**SlotPrototypeProps::KeySlotPrototypeProps** d

*Syntax:* KeySlotPrototypeProps ()=default;

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

*Symbol:* SaveCopy(const IOInterface &container)

&container) noexcept=0;

*Parameters (in):* container the source IOInterface *Return value:* ara::core::Result< void > true if successfully saved

BusyResource

subscribeForUpdates if this flag is true then the UpdatesObserver instance (previously

writeable indicates whether the key-slot shall be opened read-only (default)

of another ongoing transaction

was provided to the call of RegisterObserver() then the UpdatesObserver::On Update() method should be called by Key Storage engine (in a dedicated thread) every time when this slot is updated (and become visible for "Users"). Monitoring of the opened key slot will be continued even after destruction of the returned TrustedContainer, because content of the slot may be loaded to volatile memory (as a CryptoObject or to a CryptoContext of a crypto primitive), but the TrustedContainer may be destroyed after this. Therefore if you need to terminate monitoring of the key slot then you should directly call method Unsubscribe

or with write access

subscribed for updates of the opened key slot

registered by a call of the method RegisterObserver()) will be

an unique smart pointer to the IOInterface associated with the slot

if (true == subscribeForUpdates), but there is no registered instance of the UpdatesObserver in the Key Storage Provider context

if the specified slot is busy because writeable == true but (a) the keyslot is already opened writable, and/or (b) the keyslot is in scope

if the specified slot has been modified after the KeySlot has been

if the source object has property "session" or if the source IOInterface references a KeySlot from a different CryptoProvider

if the source object doesn't satisfy the slot restrictions (including

if the source IOInterface is empty

if the target slot is not opened writeable.

represent a volatile trusted container or another KeySlot This method may be used for atomic update of a key slot scoped to some transaction. In such case the the slot will be updated only

4

version control)

*Description:* Save the content of a provided source IOInterface to this key-slot. The source container may

<span id="page-233-0"></span>**[SWS\_CRYPT\_30220]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-233-1"></span>**[SWS\_CRYPT\_30221]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-233-2"></span>**[SWS\_CRYPT\_41009]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

234 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

after correspondent call of CommitTransaction().

*Syntax:* [KeySlot](#page-228-5) & operator= (const [KeySlot](#page-228-5) &other)=delete;

*Syntax:* [KeySlot](#page-228-5) & operator= [\(KeySlot](#page-228-5) &&other)=delete;

ara::crypto::CryptoErrc::k IncompatibleObject

ara::crypto::CryptoErrc::k EmptyContainer

ara::crypto::CryptoErrc::k ContentRestrictions

ara::crypto::CryptoErrc::k UnreservedResource

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Description:* Copy-Constructor.

**Slot::KeySlot** d

**Slot::operator=** d

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5) *Symbol:* operator=(const KeySlot &other)

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5) *Symbol:* operator=(KeySlot &&other)

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5) *Symbol:* KeySlot(const KeySlot &)

*Syntax:* KeySlot (const KeySlot &)=delete;

*Description:* Move-assign another KeySlot to this instance.

*Description:* Copy-assign another KeySlot to this instance.

**Slot::operator=** d

*Errors:*

<span id="page-234-2"></span>**[SWS\_CRYPT\_41010]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-234-0"></span>**[SWS\_CRYPT\_30123]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Syntax:* virtual ara::core::Result< [TransactionId](#page-243-4) > BeginTransaction (const [TransactionScope](#page-243-5) &targetSlots) noexcept=0; *Parameters (in):* targetSlots a list of KeySlots that should be updated during this transaction.

*Description:* Begin new transaction for key slots update. In order for a keyslot to be part of a transaction

function. Any changes to the slots in scope are executed by calling commit().

<span id="page-234-1"></span>**[SWS\_CRYPT\_30124]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Syntax:* virtual ara::core::Result< void > CommitTransaction [\(TransactionId](#page-243-4) id)

5

235 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* id an ID of a transaction that should be commited

a unique ID assigned to this transaction

reserveSpareSlot parameter in the manifest

pending transaction or opened in writing mode

scope, the reserveSpareSlot model parameter of the keyslot has to be set to true. A transaction is dedicated for updating related key slots simultaneously (in an atomic, all-or-nothing, way). All key slots that should be updated by the transaction have to be opened and provided to this

if targetSlots list has a slot that has not been configured with the

if targetSlots list has key slots that are already involved to another

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Errors:*

*Symbol:* KeySlot(KeySlot &&)

*Description:* Move-Constructor.

**StorageProvider::BeginTransaction** d

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

*Syntax:* KeySlot (KeySlot &&)=delete;

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4)

TransactionId >

BusyResource

**StorageProvider::CommitTransaction** d

*Return value:* ara::core::Result< void > –

*Symbol:* BeginTransaction(const TransactionScope &targetSlots)

ara::crypto::CryptoErrc::k UnreservedResource

ara::crypto::CryptoErrc::k

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4) *Symbol:* CommitTransaction(TransactionId id)

noexcept=0;

**Slot::KeySlot** d

if provided id is invalid, i.e. this ID is unknown or correspondent transaction already was finished (commited or rolled back)

of an internal unique pointer is returned, i.e. the Key Storage

provider continues to keep the ownership)

transaction are invisible up to the commit execution. The commit command permanently saves

4

*Description:* Commit changes of the transaction to Key Storage. Any changes of key slots made during a

<span id="page-235-0"></span>**[SWS\_CRYPT\_30110]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-235-2"></span>**[SWS\_CRYPT\_30131]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Return value:* UpdatesObserver::Uptr unique pointer to the registered Updates Observer interface (copy

*Description:* Get pointer of registered Updates Observer. The method returns nullptr if no observers have

<span id="page-235-1"></span>**[SWS\_CRYPT\_30115]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-235-3"></span>5

236 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual [UpdatesObserver::Uptr](#page-244-4) GetRegisteredObserver () const

all changes made during the transaction in Key Storage.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

*Kind:* function

**StorageProvider::LoadKeySlot** d

*Errors:* ara::crypto::CryptoErrc::k

**StorageProvider::~KeyStorageProvider** d

**StorageProvider::GetRegisteredObserver** d

*Symbol:* GetRegisteredObserver()

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4)

noexcept=0;

been registered yet!

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4)

*Symbol:* LoadKeySlot(ara::core::InstanceSpecifier &iSpecify)

*Symbol:* ~KeyStorageProvider()

InvalidArgument

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4)

*Syntax:* virtual ~KeyStorageProvider () noexcept=default;

4

*Description:* Load a key slot. The functions loads the information associated with a KeySlot into a KeySlot

<span id="page-236-1"></span>**[SWS\_CRYPT\_30130]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Syntax:* virtual [UpdatesObserver::Uptr](#page-244-4) RegisterObserver [\(UpdatesObserver::Uptr](#page-244-4)

*Parameters (in):* observer optional pointer to a client-supplied UpdatesObserver instance that

*Return value:* UpdatesObserver::Uptr unique pointer to previously registered Updates Observer interface

*Description:* Register consumer Updates Observer. Only one instance of the UpdatesObserver may be

<span id="page-236-0"></span>**[SWS\_CRYPT\_30125]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Syntax:* virtual ara::core::Result< void > RollbackTransaction [\(TransactionId](#page-243-4)

5

237 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* id an ID of a transaction that should be rolled back

externally (by its "Owner" application)

registered by an application process, therefore this method always unregister previous observer and return its unique pointer. If (nullptr == observer) then the method only unregister the previous observer! The method returns nullptr if no observers have been registered yet!

(ara::core::InstanceSpecifier &iSpecify) noexcept=0;

an unique smart pointer to allocated key slot

if the InstanceSpecifier is incorrect (the slot is not allocated)

should be registered inside Key Storage implementation and called every time, when an opened for usage/loading key slot is updated

(the pointer ownership is "moved out" to the caller code)

*Syntax:* virtual ara::core::Result< [KeySlot::Uptr](#page-243-6) > LoadKeySlot

*Parameters (in):* iSpecify the target key-slot instance specifier

*Return value:* ara::core::Result< Key

*Errors:* ara::crypto::CryptoErrc::k

**StorageProvider::RegisterObserver** d

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

**StorageProvider::RollbackTransaction** d

*Return value:* ara::core::Result< void > –

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4) *Symbol:* RollbackTransaction(TransactionId id)

id) noexcept=0;

Slot::Uptr >

object.

UnreservedResource

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4)

*Symbol:* RegisterObserver(UpdatesObserver::Uptr observer=nullptr)

observer=nullptr) noexcept=0;

if provided id is invalid, i.e. this ID is unknown or correspondent transaction already was finished (commited or rolled back)

if the specified slot is not monitored now (i.e. if it was not successfully opened via OpenAsUser() or it was already

unsubscribed by this method)

4

*Description:* Rollback all changes executed during the transaction in Key Storage. The rollback command

<span id="page-237-0"></span>**[SWS\_CRYPT\_30126]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

*Syntax:* virtual ara::core::Result< void > UnsubscribeObserver [\(KeySlot](#page-228-5) &slot)

*Parameters (in):* slot number of a slot that should be unsubscribed from the updates observing

<span id="page-237-1"></span>**[SWS\_CRYPT\_30222]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-237-2"></span>**[SWS\_CRYPT\_30223]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

5

238 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* Unsubscribe the Update Observer from changes monitoring of the specified slot.

*Syntax:* [KeyStorageProvider](#page-228-4) & operator= (const [KeyStorageProvider](#page-228-4)

transaction is completely invisible for all applications.

permanently cancels all changes made during the transaction in Key Storage. A rolled back

*Errors:* ara::crypto::CryptoErrc::k

**StorageProvider::UnsubscribeObserver** d

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

**StorageProvider::operator=** d

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

**StorageProvider::operator=** d

*Kind:* function

InvalidArgument

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4) *Symbol:* UnsubscribeObserver(KeySlot &slot)

noexcept=0;

InvalidArgument

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4) *Symbol:* operator=(const KeyStorageProvider &other)

&other)=delete;

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4) *Symbol:* operator=(KeyStorageProvider &&other)

*Description:* Copy-assign another KeyStorageProvider to this instance.

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

4 *Syntax:* [KeyStorageProvider](#page-228-4) & operator= [\(KeyStorageProvider](#page-228-4) &&other)=delete;

<span id="page-238-0"></span>**[SWS\_CRYPT\_41011]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-238-1"></span>**[SWS\_CRYPT\_41012]**{DRAFT} **Definition of API function ara::crypto::keys::Key**

<span id="page-238-2"></span>**[SWS\_CRYPT\_30350]**{DRAFT} **Definition of API function**

*Syntax:* constexpr bool operator== (const [KeySlotPrototypeProps](#page-242-4) &lhs, const [Key](#page-242-4)

*Return value:* bool true if all members' values of lhs is equal to rhs, and false otherwise

239 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Symbol:* operator==(const KeySlotPrototypeProps &lhs, const KeySlotPrototypeProps &rhs)

rhs right-hand side operand

[SlotPrototypeProps](#page-242-4) &rhs) noexcept;

*Description:* Comparison operator "equal" for KeySlotPrototypeProps operands.

*Description:* Move-assign another KeyStorageProvider to this instance.

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4) *Symbol:* KeyStorageProvider(const KeyStorageProvider &)

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4) *Symbol:* KeyStorageProvider(KeyStorageProvider &&)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Parameters (in):* lhs left-hand side operand

*Syntax:* KeyStorageProvider (KeyStorageProvider &&)=delete;

*Syntax:* KeyStorageProvider (const KeyStorageProvider &)=delete;

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Description:* Copy-Constructor.

*Description:* Move-Constructor.

**ara::crypto::keys::operator==** d

*Scope:* namespace ara::crypto::keys

**StorageProvider::KeyStorageProvider** d

**StorageProvider::KeyStorageProvider** d

<span id="page-239-0"></span>**[SWS\_CRYPT\_30351]**{DRAFT} **Definition of API function**

*Syntax:* constexpr bool operator!= (const [KeySlotPrototypeProps](#page-242-4) &lhs, const [Key](#page-242-4)

<span id="page-239-1"></span>**[SWS\_CRYPT\_30550]**{DRAFT} **Definition of API function**

*Syntax:* constexpr bool operator== (const [KeySlotContentProps](#page-242-3) &lhs, const [Key](#page-242-3)

*Return value:* bool true if all members' values of lhs is equal to rhs, and false otherwise

<span id="page-239-2"></span>**[SWS\_CRYPT\_30551]**{DRAFT} **Definition of API function**

*Syntax:* constexpr bool operator!= (const [KeySlotContentProps](#page-242-3) &lhs, const [Key](#page-242-3)

5

240 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

correspondent member of rhs, and false otherwise

*Symbol:* operator!=(const KeySlotPrototypeProps &lhs, const KeySlotPrototypeProps &rhs)

rhs right-hand side operand *Return value:* bool true if at least one member of lhs has a value not equal to

[SlotPrototypeProps](#page-242-4) &rhs) noexcept;

*Description:* Comparison operator "not equal" for KeySlotPrototypeProps operands.

*Symbol:* operator==(const KeySlotContentProps &lhs, const KeySlotContentProps &rhs)

rhs right-hand side operand

[SlotContentProps](#page-242-3) &rhs) noexcept;

*Description:* Comparison operator "equal" for KeySlotContentProps operands.

*Symbol:* operator!=(const KeySlotContentProps &lhs, const KeySlotContentProps &rhs)

rhs right-hand side operand

[SlotContentProps](#page-242-3) &rhs) noexcept;

**ara::crypto::keys::operator!=** d

*Scope:* namespace ara::crypto::keys

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Parameters (in):* lhs left-hand side operand

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

*Parameters (in):* lhs left-hand side operand

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

*Parameters (in):* lhs left-hand side operand

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**ara::crypto::keys::operator!=** d

*Scope:* namespace ara::crypto::keys

*Kind:* function

**ara::crypto::keys::operator==** d

*Scope:* namespace ara::crypto::keys

4

<span id="page-240-0"></span>**[SWS\_CRYPT\_30210]**{DRAFT} **Definition of API function**

<span id="page-240-1"></span>**[SWS\_CRYPT\_30211]**{DRAFT} **Definition of API function**

*Parameters (in):* updatedSlots List of monitored slots that were updated after opening (for reading)

*Description:* Notification method that should be called if content of specified slots was changed. Key Storage

<span id="page-240-2"></span>**[SWS\_CRYPT\_30224]**{DRAFT} **Definition of API function**

5

241 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

engine should call this method in a dedicated thread. The provided list may include only slots subscribed for observing (during openning with the "User" permissions, i.e. for "reading" via a call of the method OpenAsUser()). Each slot number may present in the provided list only one

*Syntax:* virtual void OnUpdate (const [TransactionScope](#page-243-5) &updatedSlots)

correspondent member of rhs, and false otherwise

*Return value:* bool true if at least one member of lhs has a value not equal to

*Description:* Comparison operator "not equal" for KeySlotContentProps operands.

**ara::crypto::keys::UpdatesObserver::~UpdatesObserver** d

*Syntax:* virtual ~UpdatesObserver () noexcept=default;

*Header file:* #include "ara/crypto/keys/updates\_observer.h" *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-229-3)

**ara::crypto::keys::UpdatesObserver::OnUpdate** d

*Header file:* #include "ara/crypto/keys/updates\_observer.h" *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-229-3)

noexcept=0;

time!

**ara::crypto::keys::UpdatesObserver::operator=** d

*Header file:* #include "ara/crypto/keys/updates\_observer.h" *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-229-3) *Symbol:* operator=(const UpdatesObserver &other)

*Symbol:* OnUpdate(const TransactionScope &updatedSlots)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Symbol:* ~UpdatesObserver()

4 *Syntax:* [UpdatesObserver](#page-229-3) & operator= (const [UpdatesObserver](#page-229-3) &other)=delete;

<span id="page-241-0"></span>**[SWS\_CRYPT\_30225]**{DRAFT} **Definition of API function**

<span id="page-241-1"></span>**[SWS\_CRYPT\_41015]**{DRAFT} **Definition of API function**

<span id="page-241-2"></span>**[SWS\_CRYPT\_41016]**{DRAFT} **Definition of API function**

<span id="page-241-3"></span>**[SWS\_CRYPT\_30500]**{DRAFT} **Definition of API class ara::crypto::keys::KeySlot**

5

242 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [UpdatesObserver](#page-229-3) & operator= [\(UpdatesObserver](#page-229-3) &&other)=delete;

*Description:* Copy-assign another UpdatesObserver to this instance.

**ara::crypto::keys::UpdatesObserver::operator=** d

*Header file:* #include "ara/crypto/keys/updates\_observer.h" *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-229-3) *Symbol:* operator=(UpdatesObserver &&other)

*Description:* Move-assign another UpdatesObserver to this instance.

**ara::crypto::keys::UpdatesObserver::UpdatesObserver** d

*Syntax:* UpdatesObserver (const UpdatesObserver &)=delete;

**ara::crypto::keys::UpdatesObserver::UpdatesObserver** d

*Syntax:* UpdatesObserver (UpdatesObserver &&)=delete;

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Header file:* #include "ara/crypto/keys/updates\_observer.h" *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-229-3) *Symbol:* UpdatesObserver(UpdatesObserver &&)

*Header file:* #include "ara/crypto/keys/updates\_observer.h" *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-229-3) *Symbol:* UpdatesObserver(const UpdatesObserver &)

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* struct

**ContentProps** d

*Description:* Copy-Constructor.

*Description:* Move-Constructor.

<span id="page-242-3"></span>4

*Description:* Properties of current Key Slot Content, i.e. of a current instance stored to the Key Slot. A value

<span id="page-242-2"></span>**[SWS\_CRYPT\_30511]**{DRAFT} **Definition of API type ara::crypto::keys::KeySlot**

<span id="page-242-0"></span>**[SWS\_CRYPT\_30300]**{DRAFT} **Definition of API class ara::crypto::keys::KeySlot**

<span id="page-242-1"></span>**[SWS\_CRYPT\_30302]**{DRAFT} **Definition of API type ara::crypto::keys::KeySlot**

243 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

of the mAllowedUsage field is bitwise AND of the common usage flags defined at run-time and

the usage flags defined by the UserPermissions prototype for current "Actor".

*Scope:* namespace ara::crypto::keys *Symbol:* KeySlotContentProps

*Syntax:* struct KeySlotContentProps {...};

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-242-3)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h"

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

<span id="page-242-4"></span>*Syntax:* struct KeySlotPrototypeProps {...};

*Syntax:* using Uptr = std::unique\_ptr<KeySlotContentProps>;

c*[\(RS\\_CRYPTO\\_02009,](#page-20-2) [RS\\_CRYPTO\\_02110,](#page-21-0) [RS\\_CRYPTO\\_02116\)](#page-22-5)*

*Syntax:* using Uptr = std::unique\_ptr<KeySlotPrototypeProps>;

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02111\)](#page-22-4)*

**ContentProps::Uptr** d

*Kind:* type alias

*Description:* shared pointer of interface

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::keys *Symbol:* KeySlotPrototypeProps

*Description:* Prototyped Properties of a Key Slot.

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* struct

**PrototypeProps::Uptr** d

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* type alias

**PrototypeProps** d

<span id="page-243-3"></span>**[SWS\_CRYPT\_30402]**{DRAFT} **Definition of API type ara::crypto::keys::Key**

<span id="page-243-2"></span>**[SWS\_CRYPT\_30101]**{DRAFT} **Definition of API type ara::crypto::keys::KeyStor-**

<span id="page-243-0"></span>**[SWS\_CRYPT\_30010]**{DRAFT} **Definition of API type**

*Description:* Definition of a transaction identifier type. The zero value should be reserved for especial cases.

<span id="page-243-1"></span>**[SWS\_CRYPT\_30011]**{DRAFT} **Definition of API type**

*Description:* Definition of a "transaction scope" type. The "transaction scope" defines a list of key slots that

244 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Slot::Uptr** d

*Kind:* type alias

<span id="page-243-6"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02405\)](#page-27-2)*

*Kind:* type alias

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* type alias

<span id="page-243-4"></span>*Symbol:* TransactionId

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* type alias

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

**ara::crypto::keys::TransactionId** d

*Scope:* namespace ara::crypto::keys

**ara::crypto::keys::TransactionScope** d

*Scope:* namespace ara::crypto::keys

*Symbol:* TransactionScope

**ageProvider::Uptr** d

*Header file:* #include "ara/crypto/keys/keyslot.h" *Scope:* [class ara::crypto::keys::KeySlot](#page-228-5)

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<KeySlot>;

*Header file:* #include "ara/crypto/keys/key\_storage\_provider.h" *Scope:* [class ara::crypto::keys::KeyStorageProvider](#page-228-4)

*Header file:* #include "ara/crypto/keys/elementary\_types.h"

*Syntax:* using TransactionId = std::uint64\_t;

*Header file:* #include "ara/crypto/keys/elementary\_types.h"

*Syntax:* using TransactionScope = ara::core::Vector<KeySlot>;

<span id="page-243-5"></span>are target for update in a transaction.

*Syntax:* using Uptr = std::unique\_ptr<KeyStorageProvider>;

<span id="page-244-0"></span>**[SWS\_CRYPT\_30201]**{DRAFT} **Definition of API type ara::crypto::keys::Updates**

<span id="page-244-1"></span>**[SWS\_CRYPT\_30503]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

<span id="page-244-2"></span>**[SWS\_CRYPT\_30505]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

<span id="page-244-3"></span>**[SWS\_CRYPT\_30508]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

245 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Observer::Uptr** d

*Kind:* type alias

<span id="page-244-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

**SlotContentProps::mAlgId** d

*Kind:* variable

*Symbol:* mAlgId *Type:* CryptoAlgId

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Symbol:* mObjectType *Type:* CryptoObjectType

*Symbol:* mObjectSize *Type:* std::size\_t

*Syntax:* CryptoAlgId mAlgId;

**SlotContentProps::mObjectSize** d

*Syntax:* std::size\_t mObjectSize;

**SlotContentProps::mObjectType** d

*Header file:* #include "ara/crypto/keys/updates\_observer.h" *Scope:* [class ara::crypto::keys::UpdatesObserver](#page-229-3)

*Description:* Shared smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<UpdatesObserver>;

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-242-3)

*Description:* Cryptoalgorithm of actual object stored to the slot.

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-242-3)

*Description:* Actual size of an object currently stored to the slot.

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-242-3)

*Syntax:* CryptoObjectType mObjectType; *Description:* Actual type of an object stored to the slot.

<span id="page-245-2"></span>**[SWS\_CRYPT\_30501]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

<span id="page-245-3"></span>**[SWS\_CRYPT\_30506]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

<span id="page-245-0"></span>**[SWS\_CRYPT\_30306]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

*Description:* Cryptoalgorithm restriction (kAlgIdAny means without restriction). The algorithm can be specified partially: family & length, mode, padding.

<span id="page-245-1"></span>**[SWS\_CRYPT\_30309]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

5

246 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* Actual usage restriction flags of an object stored to the slot for the current "Actor".

**SlotContentProps::mObjectUid** d

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-242-3)

*Syntax:* CryptoObjectUid mObjectUid; *Description:* UID of a Crypto Object stored to the slot.

**SlotContentProps::mContentAllowedUsage** d

*Header file:* #include "ara/crypto/keys/key\_slot\_content\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotContentProps](#page-242-3)

*Syntax:* AllowedUsageFlags mContentAllowedUsage;

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

*Kind:* variable

*Symbol:* mObjectUid *Type:* CryptoObjectUid

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**SlotPrototypeProps::mAlgId** d

*Syntax:* CryptoAlgId mAlgId;

**SlotPrototypeProps::mAllocateSpareSlot** d

*Kind:* variable

*Symbol:* mAlgId *Type:* CryptoAlgId

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* variable

*Type:* bool

*Symbol:* mAllocateSpareSlot

*Symbol:* mContentAllowedUsage *Type:* AllowedUsageFlags

4

<span id="page-246-0"></span>**[SWS\_CRYPT\_30310]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

*Description:* Indicates whether the content of this key-slot may be changed, e.g. from storing a symmetric key

<span id="page-246-2"></span>**[SWS\_CRYPT\_30313]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

*Description:* Indicates how the content may be used. The following use cases of this attribute are considered:

<span id="page-246-1"></span>**[SWS\_CRYPT\_30312]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

5

247 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

AllowedUsageFlags is modeled using this attribute

attribute upon a later loading from this key-slot

<span id="page-246-3"></span>to storing an RSA key If this is set to false, then the mObjectType of this KeySlotPrototypeProps must be a) valid and b) cannot be changed ( i.e. only objects of mObjectType may be stored in

• the object to be stored in this key-slot has it's AllowedUsageFlags set to kAllowPrototyped Only. In this case this attribute must be observed when loading the content into a runtime instance (e.g. the AllowedUsageFlags of a SymmetricKey object should be set according to

• mMaxUpdatesAllowed==0, in this case the content is provided during production while the

• when this key-slot is flexibly updated the runtime object's AllowedUsageFlags override this

*Description:* Indicates whether FC Crypto shall allocate sufficient storage space for a shadow copy of this

*Syntax:* bool mAllocateSpareSlot;

*Symbol:* mAllowContentTypeChange

*Syntax:* bool mAllowContentTypeChange;

this key-slot).

**SlotPrototypeProps::mContentAllowedUsage** d

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

*Syntax:* AllowedUsageFlags mContentAllowedUsage;

this attribute)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

**SlotPrototypeProps::mExportAllowed** d

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* variable

*Type:* bool

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* variable

*Symbol:* mContentAllowedUsage *Type:* AllowedUsageFlags

KeySlot.

**SlotPrototypeProps::mAllowContentTypeChange** d

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

4

<span id="page-247-2"></span>**[SWS\_CRYPT\_30311]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

• a value of 0 means the key-slot content will be pre-set during production • a value of 1 means the key-slot content can be updated only once ("OTP") • a negative value means the key-slot content can be updated inifinitely

<span id="page-247-0"></span>**[SWS\_CRYPT\_30305]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

*Description:* Key-slot type configuration: all key-slots used by the adaptive machine to provide serives such

integrator must match a corresponding machine key-slot to be managed.

<span id="page-247-1"></span>**[SWS\_CRYPT\_30307]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

5

248 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

as secure communication, diagnostics, updates, secure storage etc. shall use the type k Machine. All key-slots that will be used by the adaptive user application must use kApplication. A key-manager user application may define kMachine key-slots as well; in this case the

*Symbol:* mExportAllowed

*Syntax:* bool mExportAllowed;

**SlotPrototypeProps::mMaxUpdateAllowed** d

*Syntax:* std::int32\_t mMaxUpdateAllowed;

*Description:* Indicates whether the key-slot content may be exported.

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

*Description:* Specifies how many times this key-slot may be updated, e.g.:

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

*Type:* bool

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* variable

*Type:* std::int32\_t

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* variable

*Symbol:* mSlotType *Type:* KeySlotType

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* variable

*Symbol:* mSlotCapacity *Type:* std::size\_t

*Symbol:* mMaxUpdateAllowed

**SlotPrototypeProps::mSlotType** d

*Syntax:* KeySlotType mSlotType;

**SlotPrototypeProps::mSlotCapacity** d

4

<span id="page-248-1"></span>**[SWS\_CRYPT\_30308]**{DRAFT} **Definition of API variable ara::crypto::keys::Key**

*Description:* Restriction of an object type that can be stored the slot. If this field contains CryptoObject Type::kUnknown then without restriction of the type.

<span id="page-248-0"></span>**8.3 C++ language binding X509 Certificate Management Provider**

<span id="page-248-2"></span>**[SWS\_CRYPT\_40100]**{DRAFT} **Definition of API class ara::crypto::x509::Basic**

<span id="page-248-3"></span>**[SWS\_CRYPT\_40200]**{DRAFT} **Definition of API class**

249 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* std::size\_t mSlotCapacity; *Description:* Capacity of the slot in bytes.

*Header file:* #include "ara/crypto/keys/key\_slot\_prototype\_props.h" *Scope:* [struct ara::crypto::keys::KeySlotPrototypeProps](#page-242-4)

*Syntax:* CryptoObjectType mObjectType;

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h"

*Syntax:* class BasicCertInfo : public X509Object {...};

*Syntax:* class Certificate : public BasicCertInfo {...};

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

*Description:* Basic Certificate Information interface.

*Header file:* #include "ara/crypto/x509/certificate.h" *Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

**SlotPrototypeProps::mObjectType** d

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* class

<span id="page-248-4"></span>*Symbol:* Certificate *Base class:* BasicCertInfo

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Description:* X.509 Certificate interface.

<span id="page-248-5"></span>*Symbol:* BasicCertInfo *Base class:* X509Object

**ara::crypto::x509::Certificate** d

**CertInfo** d

*Symbol:* mObjectType *Type:* CryptoObjectType

<span id="page-249-0"></span>**[SWS\_CRYPT\_40300]**{DRAFT} **Definition of API class ara::crypto::x509::CertSign**

*Description:* Certificate Signing Request (CSR) object interface This interface is dedicated for complete

<span id="page-249-1"></span>**[SWS\_CRYPT\_40700]**{DRAFT} **Definition of API class ara::crypto::x509::OcspRe-**

<span id="page-249-2"></span>**[SWS\_CRYPT\_40800]**{DRAFT} **Definition of API class ara::crypto::x509::OcspRe-**

250 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Request** d

**quest** d

**sponse** d

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-249-4"></span>*Symbol:* OcspResponse *Base class:* X509Object

*Symbol:* OcspRequest *Base class:* X509Object

*Symbol:* CertSignRequest *Base class:* BasicCertInfo

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h"

*Header file:* #include "ara/crypto/x509/ocsp\_request.h"

*Description:* On-line Certificate Status Protocol Request.

*Header file:* #include "ara/crypto/x509/ocsp\_response.h"

*Description:* On-line Certificate Status Protocol Response.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

*Syntax:* class CertSignRequest : public BasicCertInfo {...};

<span id="page-249-5"></span><span id="page-249-3"></span>parsing of the request content.

*Syntax:* class OcspRequest : public X509Object {...};

*Syntax:* class OcspResponse : public X509Object {...};

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

<span id="page-250-3"></span>**[SWS\_CRYPT\_24400]**{DRAFT} **Definition of API class**

*Syntax:* class X509PublicKeyInfo : public ara::crypto::Serializable {...};

<span id="page-250-0"></span>**[SWS\_CRYPT\_40400]**{DRAFT} **Definition of API class ara::crypto::x509::X509DN**

<span id="page-250-1"></span>**[SWS\_CRYPT\_40500]**{DRAFT} **Definition of API class**

<span id="page-250-2"></span>**[SWS\_CRYPT\_40900]**{DRAFT} **Definition of API class**

5

251 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::x509::X509PublicKeyInfo** d

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

*Description:* X.509 Public Key Information interface.

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

*Syntax:* class X509DN : public X509Object {...};

*Description:* Interface of X.509 Distinguished Name (DN).

*Header file:* #include "ara/crypto/x509/x509\_extensions.h"

*Syntax:* class X509Extensions : public X509Object {...};

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

*Description:* Interface of X.509 Extensions.

*Header file:* #include "ara/crypto/x509/x509\_object.h" *Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

**ara::crypto::x509::X509Extensions** d

<span id="page-250-4"></span>*Symbol:* X509PublicKeyInfo *Base class:* ara::crypto::Serializable

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h"

*Kind:* class

c*[\(RS\\_CRYPTO\\_02307\)](#page-26-2)*

*Kind:* class

<span id="page-250-5"></span>*Symbol:* X509DN *Base class:* X509Object

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* class

<span id="page-250-6"></span>*Symbol:* X509Extensions *Base class:* X509Object

**ara::crypto::x509::X509Object** d

d

<span id="page-251-4"></span>4

<span id="page-251-1"></span>**[SWS\_CRYPT\_40600]**{DRAFT} **Definition of API class**

<span id="page-251-2"></span>**[SWS\_CRYPT\_40932]**{DRAFT} **Definition of API class**

*Description:* X.509 custom extensions parser Callback class to be implemented by user. Implemented

any function of this class returns an error, the parsing will stop.

<span id="page-251-0"></span>**[SWS\_CRYPT\_24414]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [ara::crypto::cryp::PublicKey::Uptrc](#page-222-7) > Get

5

252 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

PublicKey () const noexcept=0;

<span id="page-251-5"></span>functions get called by X509Provider::ParseCustomCertExtensions when parsing a certificate. If

unique smart pointer to the created public key of the subject

*Syntax:* class X509Object : public ara::crypto::Serializable {...};

*Description:* Common interface of all objects created by X.509 Provider.

*Scope:* namespace ara::crypto::x509

*Base class:* ara::crypto::Serializable

**ara::crypto::x509::X509Provider** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h"

**ara::crypto::x509::X509CustomExtensionsParser** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h"

*Syntax:* class X509CustomExtensionsParser {...};

**ara::crypto::x509::X509PublicKeyInfo::GetPublicKey** d

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-250-4)

ara::crypto::cryp::Public

Key::Uptrc >

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

*Syntax:* class X509Provider {...};

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509 *Symbol:* X509CustomExtensionsParser

*Description:* X.509 Provider interface.

*Symbol:* X509Object

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* GetPublicKey()

*Return value:* ara::core::Result<

<span id="page-251-3"></span>*Symbol:* X509Provider

4

<span id="page-252-1"></span>**[SWS\_CRYPT\_24412]**{DRAFT} **Definition of API function**

non-exportable, because generic X.509 certificate or certificate signing request (CSR) doesn't have COUID of the public key, therefore it should be saved or transmitted only as a part

specification does not include a concrete hash function

*Description:* Get public key object of the subject. Created PublicKey object is **session** and

of correspondent certificate or CSR.

**ara::crypto::x509::X509PublicKeyInfo::GetRequiredHashAlgId** d

*Description:* Get an ID of hash algorithm required by current signature algorithm.

**ara::crypto::x509::X509PublicKeyInfo::GetRequiredHashSize** d

*Syntax:* virtual std::size\_t GetRequiredHashSize () const noexcept=0;

*Syntax:* virtual std::size\_t GetSignatureSize () const noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-250-4)

*Return value:* std::size\_t required hash size in bytes

*Description:* Get the hash size required by current signature algorithm.

**ara::crypto::x509::X509PublicKeyInfo::GetSignatureSize** d

*Return value:* std::size\_t size of the signature value in bytes

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-250-4)

*Syntax:* virtual CryptoAlgId GetRequiredHashAlgId () const noexcept=0;

*Return value:* CryptoAlgId required hash algorithm ID or kAlgIdAny if the signature algorithm

<span id="page-252-0"></span>**[SWS\_CRYPT\_24411]**{DRAFT} **Definition of API function**

<span id="page-252-2"></span>**[SWS\_CRYPT\_24413]**{DRAFT} **Definition of API function**

5

253 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

c*[\(RS\\_CRYPTO\\_02108,](#page-21-5) [RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-250-4)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Symbol:* GetSignatureSize()

*Symbol:* GetRequiredHashSize()

*Symbol:* GetRequiredHashAlgId()

4

<span id="page-253-2"></span>**[SWS\_CRYPT\_24410]**{DRAFT} **Definition of API function**

*Syntax:* virtual [ara::crypto::cryp::CryptoPrimitiveId::Uptrc](#page-218-6) GetAlgorithmId

–

<span id="page-253-0"></span>**[SWS\_CRYPT\_24415]**{DRAFT} **Definition of API function**

*Syntax:* virtual bool IsSameKey (const [ara::crypto::cryp::PublicKey](#page-107-6) &publicKey)

*Return value:* bool true if values of the stored public key and object provided by the

*Description:* Verify the sameness of the provided and kept public keys. This method compare the public key

<span id="page-253-1"></span>**[SWS\_CRYPT\_40115]**{DRAFT} **Definition of API function ara::crypto::x509::Basic**

5

254 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

argument are identical and false otherwise

*Description:* Get size of the signature value produced and required by the current algorithm.

**ara::crypto::x509::X509PublicKeyInfo::GetAlgorithmId** d

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-250-4)

PrimitiveId::Uptrc

*Description:* Get the CryptoPrimitiveId instance of this class.

**ara::crypto::x509::X509PublicKeyInfo::IsSameKey** d

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-250-4)

const noexcept=0;

values only.

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Symbol:* IsSameKey(const ara::crypto::cryp::PublicKey &publicKey)

*Parameters (in):* publicKey the public key object for comparison

()=0;

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02309\)](#page-26-1)*

*Kind:* function

*Symbol:* GetAlgorithmId()

*Exception Safety:* not exception safe

c*[\(RS\\_CRYPTO\\_02307\)](#page-26-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**CertInfo::GetConstraints** d

*Kind:* function

*Symbol:* GetConstraints()

*Return value:* ara::crypto::cryp::Crypto

4

<span id="page-254-2"></span>**[SWS\_CRYPT\_40114]**{DRAFT} **Definition of API function ara::crypto::x509::Basic**

*Syntax:* virtual [KeyConstraints](#page-285-8) GetConstraints () const noexcept=0;

*Description:* Get the key constraints for the key associated with this PKCS#10 object.

*Syntax:* virtual std::uint32\_t GetPathLimit () const noexcept=0;

*Description:* Get the constraint on the path length defined in the Basic Constraints extension.

<span id="page-254-1"></span>**[SWS\_CRYPT\_40113]**{DRAFT} **Definition of API function ara::crypto::x509::Basic**

*Return value:* KeyConstraints key constraints

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Return value:* const X509DN & subject DN

*Syntax:* virtual bool IsCa () const noexcept=0;

*Return value:* bool true if it is a CA request and false otherwise

*Syntax:* virtual const [X509DN](#page-250-5) & SubjectDn () const noexcept=0;

*Description:* Check whether the CA attribute of X509v3 Basic Constraints is true (i.e. pathlen=0).

<span id="page-254-0"></span>**[SWS\_CRYPT\_40112]**{DRAFT} **Definition of API function ara::crypto::x509::Basic**

<span id="page-254-3"></span>5

255 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Return value:* std::uint32\_t certification path length limit

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**CertInfo::GetPathLimit** d

*Kind:* function

*Symbol:* GetPathLimit()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* IsCa()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**CertInfo::SubjectDn** d

*Kind:* function

*Symbol:* SubjectDn()

**CertInfo::IsCa** d

4

<span id="page-255-0"></span>**[SWS\_CRYPT\_40111]**{DRAFT} **Definition of API function ara::crypto::x509::Basic**

Provider::Uptr cryptoProvider=nullptr) const noexcept=0;

constant reference of the subject public key interface

DER encoded AuthorityKeyIdentifier of this certificate

Provider == nullptr) then X509PublicKeyInfo object will be loaded in realm of the

*Parameters (in):* cryptoProvider unique pointer of a target Crypto Provider, where the public key will be used

*Description:* Load the subject public key information object to realm of specified crypto provider. If (crypto

<span id="page-255-1"></span>**[SWS\_CRYPT\_40217]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

256 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

AuthorityKeyId () const noexcept=0;

*Exception Safety:* noexcept *Thread Safety:* Thread-safe *Description:* Get the subject DN.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**CertInfo::SubjectPubKey** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* AuthorityKeyId()

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Return value:* const X509PublicKeyInfo &

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Symbol:* SubjectPubKey(cryp::CryptoProvider::Uptr cryptoProvider=nullptr)

Stack-default Crypto Provider.

**ara::crypto::x509::Certificate::AuthorityKeyId** d

ara::core::Vector< ara::core::Byte > >

*Description:* Get the DER encoded AuthorityKeyIdentifier of this certificate.

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Syntax:* virtual const [X509PublicKeyInfo](#page-250-4) & SubjectPubKey (cryp::Crypto

<span id="page-256-1"></span>**[SWS\_CRYPT\_40215]**{DRAFT} **Definition of API function**

<span id="page-256-2"></span>**[SWS\_CRYPT\_40220]**{DRAFT} **Definition of API function**

*Symbol:* GetFingerprint(ReadWriteMemRegion fingerprint, cryp::HashFunctionCtx &hashCtx)

*Parameters (in):* hashCtx an initialized hash function context *Parameters (out):* fingerprint output buffer for the fingerprint storage

*Syntax:* virtual ara::core::Result< std::size\_t > GetFingerprint (ReadWriteMem

*Description:* Calculate a fingerprint from the whole certificate. The produced fingerprint value saved to the

<span id="page-256-0"></span>**[SWS\_CRYPT\_40213]**{DRAFT} **Definition of API function**

<span id="page-256-3"></span>5

257 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Region fingerprint, cryp::HashFunctionCtx &hashCtx) const noexcept=0;

if the hashCtx context is not initialized

output buffer starting from leading bytes of the hash value. If the capacity of the output buffer is less than the digest size then the digest will be truncated and only leading bytes will be saved. If the capacity of the output buffer is higher than the digest size then only leading bytes of the

number of bytes actually saved to the output buffer

**ara::crypto::x509::Certificate::EndTime** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Description:* Get the "Not After" of the certificate.

**ara::crypto::x509::Certificate::GetFingerprint** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

std::size\_t >

IncompleteArgState

buffer will be updated.

*Syntax:* virtual const [X509DN](#page-250-5) & IssuerDn () const =0; *Return value:* const X509DN & Issuer DN of this certificate

*Syntax:* virtual time\_t EndTime () const noexcept=0; *Return value:* time\_t "Not After" of the certificate

*Kind:* function

<span id="page-256-4"></span>*Symbol:* EndTime()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

**ara::crypto::x509::Certificate::IssuerDn** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* IssuerDn()

*Exception Safety:* not exception safe

4

<span id="page-257-1"></span>**[SWS\_CRYPT\_40216]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

<span id="page-257-0"></span>**[SWS\_CRYPT\_40214]**{DRAFT} **Definition of API function**

<span id="page-257-2"></span>**[SWS\_CRYPT\_40218]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

5

258 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

SubjectKeyId () const noexcept=0;

The serial number of this certificate.

<span id="page-257-3"></span>SerialNumber () const noexcept=0;

*Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* SerialNumber()

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

<span id="page-257-4"></span>*Symbol:* StartTime()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* SubjectKeyId()

*Description:* Get the issuer certificate DN.

**ara::crypto::x509::Certificate::SerialNumber** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

> ara::core::Vector< ara::core::Byte > >

*Description:* Get the serial number of this certificate.

**ara::crypto::x509::Certificate::StartTime** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Description:* Get the "Not Before" of the certificate.

**ara::crypto::x509::Certificate::SubjectKeyId** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Syntax:* virtual time\_t StartTime () const noexcept=0; *Return value:* time\_t "Not Before" of the certificate

4

<span id="page-258-0"></span>**[SWS\_CRYPT\_40211]**{DRAFT} **Definition of API function**

<span id="page-258-1"></span>**[SWS\_CRYPT\_40311]**{DRAFT} **Definition of API function ara::crypto::x509::Cert**

<span id="page-258-2"></span>**[SWS\_CRYPT\_40313]**{DRAFT} **Definition of API function ara::crypto::x509::Cert**

5

259 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

DER encoded SubjectKeyIdentifier of this certificate.

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* X509Version()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**SignRequest::Verify** d

*Kind:* function

*Symbol:* Verify()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

ara::core::Vector< ara::core::Byte > >

**ara::crypto::x509::Certificate::X509Version** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Return value:* std::uint32\_t X.509 version

*Description:* Get the X.509 version of this certificate object.

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Scope:* [class ara::crypto::x509::CertSignRequest](#page-249-3)

*Syntax:* virtual bool Verify () const noexcept=0; *Return value:* bool true if the signature is correct

*Description:* Verifies self-signed signature of the certificate request.

**SignRequest::ExportASN1CertSignRequest** d

*Symbol:* ExportASN1CertSignRequest()

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Scope:* [class ara::crypto::x509::CertSignRequest](#page-249-3)

*Description:* Get the DER encoded SubjectKeyIdentifier of this certificate.

*Syntax:* virtual std::uint32\_t X509Version () const noexcept=0;

4

been provided *Description:* Export this certificate signing request in DER encoded ASN1 format. Note: this is the CSR that

<span id="page-259-1"></span>**[SWS\_CRYPT\_40315]**{DRAFT} **Definition of API function ara::crypto::x509::Cert**

*Syntax:* virtual const [ara::crypto::cryp::Signature](#page-109-3) & GetSignature () const

<span id="page-259-0"></span>**[SWS\_CRYPT\_40314]**{DRAFT} **Definition of API function ara::crypto::x509::Cert**

260 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

signature object of the request

a buffer with the formatted CSR

this error will be returned in case not all required information has

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > > ExportASN1CertSignRequest () noexcept=0;

can be sent to the CA for obtaining the certificate.

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**SignRequest::GetSignature** d

*Symbol:* GetSignature()

*Kind:* function

*Return value:* const

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**SignRequest::Version** d

*Kind:* function

*Symbol:* Version()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

ara::core::Vector< ara::core::Byte > >

InvalidUsageOrder

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Scope:* [class ara::crypto::x509::CertSignRequest](#page-249-3)

noexcept=0;

&

*Description:* Return signature object of the request.

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Scope:* [class ara::crypto::x509::CertSignRequest](#page-249-3)

*Description:* Return format version of the certificate request.

*Syntax:* virtual unsigned Version () const noexcept=0; *Return value:* unsigned format version of the certificate request

ara::crypto::cryp::Signature

<span id="page-260-1"></span>**[SWS\_CRYPT\_40711]**{DRAFT} **Definition of API function ara::crypto::x509::Ocsp**

<span id="page-260-2"></span>**[SWS\_CRYPT\_40811]**{DRAFT} **Definition of API function ara::crypto::x509::Ocsp**

<span id="page-260-0"></span>**[SWS\_CRYPT\_40413]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::String > GetAttribute [\(Attribute](#page-288-3)

String of the attribute

for storing of the output

5

261 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

if (attribute != nullptr), but attribute->capacity() is less than required

**Request::Version** d

*Kind:* function

*Symbol:* Version()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**Response::Version** d

*Kind:* function

*Symbol:* Version()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Header file:* #include "ara/crypto/x509/ocsp\_request.h" *Scope:* [class ara::crypto::x509::OcspRequest](#page-249-5)

*Description:* Get version of the OCSP request format.

*Header file:* #include "ara/crypto/x509/ocsp\_response.h" *Scope:* [class ara::crypto::x509::OcspResponse](#page-249-4)

*Description:* Get version of the OCSP response format.

**ara::crypto::x509::X509DN::GetAttribute** d

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5) *Symbol:* GetAttribute(AttributeId id)

[Id](#page-288-3) id) const noexcept=0; *Parameters (in):* id the identifier of required attribute

ara::core::String >

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k InsufficientCapacity

*Errors:* if the id argument has unsupported value

*Syntax:* virtual std::uint32\_t Version () const noexcept=0;

*Syntax:* virtual std::uint32\_t Version () const noexcept=0; *Return value:* std::uint32\_t OCSP response format version

*Return value:* std::uint32\_t OCSP request format version

4 *Description:* Get DN attribute by its ID (this method is applicale to all attributes except kOrgUnit and k

<span id="page-261-1"></span>**[SWS\_CRYPT\_40415]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::String > GetAttribute [\(Attribute](#page-288-3)

index the zero-based index of required component of the attribute

if the id argument has unsupported value

if (attribute != nullptr), but attribute->capacity() is less than required

if (id != kOrgUnit) && (id != kDomainComponent) && index > 0)

if ((id == kOrgUnit) || (id == kDomainComponent)) and the index value is greater than or equal to the actual number of components

String of the attribute

for storing of the output

in the specified attribute

Unit and kDomainComponent). Capacity of the output string must be enough for storing the output value! If (attribute == nullptr) then method only returns required buffer capacity.

*Description:* Return DN attribute by its ID and sequential index (this method is applicale to attributes kOrg

<span id="page-261-0"></span>**[SWS\_CRYPT\_40411]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::String > GetDnString () const

5

262 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

String of the whole DN string

[Id](#page-288-3) id, unsigned index) const noexcept=0;

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* GetDnString()

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:*

**ara::crypto::x509::X509DN::GetAttribute** d

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5)

*Symbol:* GetAttribute(AttributeId id, unsigned index)

ara::core::String >

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k AboveBoundary

**ara::crypto::x509::X509DN::GetDnString** d

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5)

noexcept=0;

ara::core::String >

*Parameters (in):* id the identifier of required attribute

DomainComponent). Capacity of the output string must be enough for storing the output value!

If (attribute == nullptr) then method only returns required buffer capacity.

if (dn != nullptr), but dn->capacity() is less than required for the

4

*Description:* Get the whole Distinguished Name (DN) as a single string. Capacity of the output string must be

<span id="page-262-1"></span>**[SWS\_CRYPT\_40417]**{DRAFT} **Definition of API function**

*Syntax:* virtual bool operator== (const [X509DN](#page-250-5) &other) const noexcept=0;

*Return value:* bool true if the provided DN is identical to this one and false otherwise

<span id="page-262-2"></span>**[SWS\_CRYPT\_40418]**{DRAFT} **Definition of API function**

*Parameters (in):* other another instance of DN for comparison

*Description:* Check for equality of this and another Distinguished Name (DN) objects.

*Syntax:* bool operator!= (const [X509DN](#page-250-5) &other) const noexcept; *Parameters (in):* other another instance of DN for comparison

*Description:* Check for inequality of this and another Distinguished Name (DN) objects.

*Return value:* bool true if the provided DN is not identical to this one and false otherwise

<span id="page-262-0"></span>**[SWS\_CRYPT\_40414]**{DRAFT} **Definition of API function**

5

263 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

output value storing

enough for storing the output value! If (dn == nullptr) then method only returns required

*Errors:* ara::crypto::CryptoErrc::k

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

InsufficientCapacity

buffer capacity.

**ara::crypto::x509::X509DN::operator==** d

**ara::crypto::x509::X509DN::operator!=** d

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5) *Symbol:* operator!=(const X509DN &other)

**ara::crypto::x509::X509DN::SetAttribute** d

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5)

*Symbol:* SetAttribute(AttributeId id, ara::core::StringView attribute)

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5) *Symbol:* operator==(const X509DN &other)

if the attribute string contains incorrect characters or it has

4

unsupported length

unsigned index, ara::core::StringView attribute) noexcept=0;

unsupported length

specified attribute

*Description:* Set DN attribute by its ID and sequential index (this method is applicale to attributes kOrgUnit

<span id="page-263-0"></span>**[SWS\_CRYPT\_40412]**{DRAFT} **Definition of API function**

5

264 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

index the zero-based index of required component of the attribute

if the id argument has unsupported value

if the attribute string contains incorrect characters or it has

if (id != kOrgUnit) && (id != kDomainComponent) && (index > 0)

if ((id == kOrgUnit) || (id == kDomainComponent)) and the index value is greater than the current number of components in the

<span id="page-263-1"></span>**[SWS\_CRYPT\_40416]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > SetAttribute [\(AttributeId](#page-288-3) id, ara::core::StringView attribute) noexcept=0;

attribute the attribute value

*Errors:* if the id argument has unsupported value

*Description:* Set DN attribute by its ID (this method is applicale to all kDomainComponent).

*Symbol:* SetAttribute(AttributeId id, unsigned index, ara::core::StringView attribute)

attribute the attribute value

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k UnexpectedValue

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k AboveBoundary

and kDomainComponent).

*Syntax:* virtual ara::core::Result< void > SetAttribute [\(AttributeId](#page-288-3) id,

id the identifier of required attribute

*Parameters (in):* id the identifier of required attributet

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k UnexpectedValue

*Return value:* ara::core::Result< void > –

**ara::crypto::x509::X509DN::SetAttribute** d

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5)

*Return value:* ara::core::Result< void > –

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

**ara::crypto::x509::X509DN::SetDn** d

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5)

*Parameters (in):*

*Errors:*

4

*Syntax:* virtual ara::core::Result< void > SetDn (ara::core::StringView dn)

*Parameters (in):* dn the single string containing the whole DN value in text format

*Description:* Set whole Distinguished Name (DN) from a single string. [Error]: ara::crypto::CryptoErrc::k UnexpectedValue if the dn string has incorrect syntax.

<span id="page-264-0"></span>**[SWS\_CRYPT\_40511]**{DRAFT} **Definition of API function**

<span id="page-264-1"></span>**[SWS\_CRYPT\_40911]**{DRAFT} **Definition of API function**

*Return value:* X509Provider & a reference to X.509 Provider instance that provides this object

265 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Symbol:* SetDn(ara::core::StringView dn)

*Return value:* ara::core::Result< void > –

**ara::crypto::x509::X509Extensions::Count** d

*Header file:* #include "ara/crypto/x509/x509\_extensions.h" *Scope:* [class ara::crypto::x509::X509Extensions](#page-250-6)

*Description:* Count number of elements in the sequence.

**ara::crypto::x509::X509Object::MyProvider** d

*Header file:* #include "ara/crypto/x509/x509\_object.h" *Scope:* [class ara::crypto::x509::X509Object](#page-251-4)

*Description:* Get a reference to X.509 Provider of this object.

*Syntax:* virtual std::size\_t Count () const noexcept=0; *Return value:* std::size\_t number of elements in the sequence

*Syntax:* virtual [X509Provider](#page-251-3) & MyProvider () const noexcept=0;

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* Count()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* MyProvider()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

noexcept=0;

<span id="page-265-0"></span>**[SWS\_CRYPT\_40612]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [X509DN::Uptrc](#page-289-2) > BuildDn (ara::core::String

*Description:* Create completed X.500 Distinguished Name structure from the provided string representation.

<span id="page-265-1"></span>**[SWS\_CRYPT\_40629]**{DRAFT} **Definition of API function**

*Symbol:* CheckCertStatus(const Certificate &cert, const OcspResponse &ocspResponse, const

*Syntax:* virtual [Certificate::Status](#page-285-9) CheckCertStatus (const [Certificate](#page-248-4) &cert,

cert a certificate that should be verified

*Description:* Check certificate status by directly provided OCSP response. This method may be used for

266 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ocspResponse an OCSP response

rootCert root certificate *Return value:* Certificate::Status verification status of the provided certificate

implementation of the "OCSP stapling".

const [OcspResponse](#page-249-4) &ocspResponse, const [Certificate](#page-248-4) &rootCert) const

if the ocspResponse is invalid

unique smart pointer for the created X509DN object

if the dn argument has unsupported length (too large)

*Parameters (in):* dn string representation of the Distinguished Name

**ara::crypto::x509::X509Provider::BuildDn** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3) *Symbol:* BuildDn(ara::core::StringView dn)

X509DN::Uptrc >

View dn) noexcept=0;

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k InvalidInputSize

**ara::crypto::x509::X509Provider::CheckCertStatus** d

<span id="page-265-2"></span>Certificate &rootCert)

ara::crypto::CryptoErrc::k InvalidArgument *Errors:* if the cert is invalid

ara::crypto::CryptoErrc::k

RuntimeFault

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

noexcept=0;

*Errors:* if the dn argument has incorrect format

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Parameters (in):*

<span id="page-266-0"></span>**[SWS\_CRYPT\_40630]**{DRAFT} **Definition of API function**

*Symbol:* CheckCertStatus(const ara::core::Vector< Certificate \* > &certList, const OcspResponse &ocsp

*Return value:* ara::core::Result< bool > true if the certificates list is verified successfully and false otherwise

*Description:* Check status of a certificates list by directly provided OCSP response. This method may be

<span id="page-266-1"></span>**[SWS\_CRYPT\_40635]**{DRAFT} **Definition of API function**

*Description:* Cleanup the volatile certificates storage. After execution of this command the certificates

<span id="page-266-2"></span>**[SWS\_CRYPT\_40640]**{DRAFT} **Definition of API function**

5

267 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ara::core::Vector< Certificate \* > &certList, const [OcspResponse](#page-249-4) &ocsp

if the ocspResponse is invalid

previously imported to the volatile storage cannot be found by a search, but it doesn't influence

*Syntax:* virtual ara::core::Result< bool > CheckCertStatus (const

ocspResponse an OCSP response

used for implementation of the "OCSP stapling".

Response) const noexcept=0; *Parameters (in):* certList a certificates list that should be verified

*Errors:* if the provided certificates are invalid

**ara::crypto::x509::X509Provider::CleanupVolatileStorage** d

*Syntax:* virtual void CleanupVolatileStorage () noexcept=0;

to already loaded Certificate instances! .

**ara::crypto::x509::X509Provider::CreateCertSignRequest** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k

RuntimeFault

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

*Symbol:* CleanupVolatileStorage()

**ara::crypto::x509::X509Provider::CheckCertStatus** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

<span id="page-266-3"></span>Response)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

4 *Symbol:* CreateCertSignRequest(cryp::SignerPrivateCtx::Uptr signerCtx, ReadOnlyMemRegion der

*Syntax:* virtual ara::core::Result< [CertSignRequest::Uptrc](#page-286-4) > CreateCertSign

unsigned version=1) const noexcept=0;

*Description:* Create certificate signing request for a private key loaded to the context.

<span id="page-267-1"></span>version=1)

SignRequest::Uptrc >

UnexpectedValue

**ara::crypto::x509::X509Provider::CountCertsInChain** d

Id=Serializable::kFormatDefault)

FormatDefault) const noexcept=0;

*Errors:* if the certChain argument cannot be pre-parsed

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

std::size\_t >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

*Return value:* ara::core::Result< Cert

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Parameters (in):*

SubjectDN, ReadOnlyMemRegion x509Extensions=ReadOnlyMemRegion(), unsigned

Request (cryp::SignerPrivateCtx::Uptr signerCtx, ReadOnlyMemRegion der SubjectDN, ReadOnlyMemRegion x509Extensions=ReadOnlyMemRegion(),

signerCtx the fully-configured SignerPrivateCtx to be used for signing this

derSubjectDN the DER-encoded subject distinguished name (DN) of the private

x509Extensions the DER-encoded X.509 Extensions that should be included to the

unique smart pointer to created certificate signing request

if any of arguments has incorrect/unsupported value

certificate signing request

version the format version of the target certificate signing request

certificate request

key owner

<span id="page-267-0"></span>**[SWS\_CRYPT\_40615]**{DRAFT} **Definition of API function**

*Symbol:* CountCertsInChain(ReadOnlyMemRegion certChain, Serializable::FormatId format

*Syntax:* virtual ara::core::Result< std::size\_t > CountCertsInChain (ReadOnly

*Parameters (in):* certChain DER/PEM-encoded certificate chain (in form of a single BLOB)

*Description:* Count number of certificates in a serialized certificate chain represented by a single BLOB.

268 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

MemRegion certChain, Serializable::FormatId formatId=Serializable::k

formatId input format identifier (kFormatDefault means auto-detect)

<span id="page-267-2"></span>number of certificates in the chain

if the formatId argument has unknown value

<span id="page-268-0"></span>**[SWS\_CRYPT\_40611]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [X509DN::Uptr](#page-289-3) > CreateEmptyDn (std::size\_t

*Parameters (in):* capacity number of bytes that should be reserved for the content of the

*Description:* Create an empty X.500 Distinguished Name (DN) structure. If (0 == capacity) then a

*Syntax:* virtual ara::core::Result< [X509Extensions::Uptr](#page-290-4) > CreateEmpty Extensions (std::size\_t capacity=0) noexcept=0; *Parameters (in):* capacity number of bytes that should be reserved for the content of the

(by the implementation) capacity must be reserved.

maximally supported (by the implementation) capacity must be reserved.

<span id="page-268-2"></span>**[SWS\_CRYPT\_40636]**{DRAFT} **Definition of API function**

*Description:* Create an empty X.509 Extensions structure. If (0 == capacity) then a maximally supported

<span id="page-268-1"></span>**[SWS\_CRYPT\_40626]**{DRAFT} **Definition of API function**

*Symbol:* CreateOcspRequest(const Certificate &cert, ara::core::Optional< const cryp::SignerPrivate

*Syntax:* virtual ara::core::Result< [OcspRequest::Uptrc](#page-287-3) > CreateOcspRequest

5

269 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

PrivateCtx::Uptr > signer) noexcept=0;

target X509Extensions object

(const [Certificate](#page-248-4) &cert, ara::core::Optional< const cryp::Signer

Shared smart pointer to created empty X509X509Extensions object

target X509DN object

Unique smart pointer to created empty X509DN object

**ara::crypto::x509::X509Provider::CreateEmptyDn** d

capacity=0) noexcept=0;

**ara::crypto::x509::X509Provider::CreateEmptyExtensions** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3) *Symbol:* CreateEmptyDn(std::size\_t capacity=0)

X509DN::Uptr >

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

*Symbol:* CreateEmptyExtensions(std::size\_t capacity=0)

X509Extensions::Uptr >

**ara::crypto::x509::X509Provider::CreateOcspRequest** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

<span id="page-268-3"></span>Ctx::Uptr > signer)

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

4

be signed)

*Description:* Create OCSP request for specified certificate. This method may be used for implementation of

<span id="page-269-1"></span>**[SWS\_CRYPT\_40627]**{DRAFT} **Definition of API function**

*Symbol:* CreateOcspRequest(const ara::core::Vector< const Certificate \* > &certList, ara::core::Optional<

<span id="page-269-2"></span>be signed)

(const ara::core::Vector< const Certificate \* > &certList, ara::core::Optional< const cryp::SignerPrivateCtx::Uptr > signer)

signer an optional pointer to initialized signer context (if the request should

unique smart pointer to the created OCSP request

if the signer context is not initialized by a key

*Syntax:* virtual ara::core::Result< [OcspRequest::Uptrc](#page-287-3) > CreateOcspRequest

const cryp::SignerPrivateCtx::Uptr > signer)

*Parameters (in):* certList a certificates' list that should be verified

signer an optional pointer to initialized signer context (if the request should

unique smart pointer to the created OCSP request

if the signer context is not initialized by a key

*Parameters (in):* cert a certificate that should be verified

Request::Uptrc >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k IncompleteArgState

**ara::crypto::x509::X509Provider::CreateOcspRequest** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

noexcept=0;

Request::Uptrc >

**ara::crypto::x509::X509Provider::DecodeDn** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k IncompleteArgState

*Errors:* if the provided certificates are invalid

implementation of the "OCSP stapling".

*Description:* Create OCSP request for specified list of certificates. This method may be used for

<span id="page-269-0"></span>**[SWS\_CRYPT\_40613]**{DRAFT} **Definition of API function**

5

270 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Return value:* ara::core::Result< Ocsp

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

the "OCSP stapling".

*Errors:* if the provided certificate is invalid

*Return value:* ara::core::Result< Ocsp

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

4 *Symbol:* DecodeDn(ReadOnlyMemRegion dn, Serializable::FormatId formatId=Serializable::kFormat

*Syntax:* virtual ara::core::Result< [X509DN::Uptrc](#page-289-2) > DecodeDn (ReadOnlyMemRegion

*Parameters (in):* dn DER/PEM-encoded representation of the Distinguished Name

dn, Serializable::FormatId formatId=Serializable::kFormatDefault)

formatId input format identifier (kFormatDefault means auto-detect)

unique smart pointer for the created X509DN object

if the formatId argument has unknown value

[X509DN](#page-250-5) &subjectDn, const [X509DN](#page-250-5) &issuerDn, time\_t validityTimePoint)

<span id="page-270-2"></span>a vector of unique smart pointers to found certificates; the vector is

validityTimePoint a time point when the target certificate should be valid

empty, if nothing is found

Default)

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Vector<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Parameters (in):*

noexcept=0;

X509DN::Uptrc >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::x509::X509Provider::FindCertByDn** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

noexcept=0;

Certificate::Uptrc >

**ara::crypto::x509::X509Provider::FindCertByKeyIds** d

Region > authorityKeyId)

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

*Description:* Find a certificate by the subject and issuer Distinguished Names (DN).

*Errors:* if the dn argument cannot be parsed

*Description:* Decode X.500 Distinguished Name structure from the provided serialized format.

<span id="page-270-0"></span>**[SWS\_CRYPT\_40631]**{DRAFT} **Definition of API function**

*Symbol:* FindCertByDn(const X509DN &subjectDn, const X509DN &issuerDn, time\_t validityTimePoint) *Syntax:* virtual ara::core::Vector< [Certificate::Uptrc](#page-285-10) > FindCertByDn (const

> subjectDn subject DN of the target certificate issuerDn issuer DN of the target certificate

<span id="page-270-1"></span>**[SWS\_CRYPT\_40632]**{DRAFT} **Definition of API function**

*Symbol:* FindCertByKeyIds(ReadOnlyMemRegion subjectKeyId, ara::core::Optional< ReadOnlyMem

5

271 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

4 *Syntax:* virtual ara::core::Vector< [Certificate::Uptrc](#page-285-10) > FindCertByKeyIds (Read

authorityKeyId optional authority key identifier (AKID)

<span id="page-271-0"></span>**[SWS\_CRYPT\_40633]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [Certificate::Uptrc](#page-285-10) > FindCertBySn (ReadOnly MemRegion sn, const [X509DN](#page-250-5) &issuerDn) noexcept=0;

issuerDn authority's Distinguished Names (DN)

<span id="page-271-1"></span>**[SWS\_CRYPT\_40634]**{DRAFT} **Definition of API function**

authorityKeyId) noexcept=0;

*Symbol:* FindCertBySn(ReadOnlyMemRegion sn, const X509DN &issuerDn)

*Parameters (in):* sn serial number of the target certificate

*Parameters (in):* subjectKeyId subject key identifier (SKID)

Certificate::Uptrc >

**ara::crypto::x509::X509Provider::FindCertBySn** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

Certificate::Uptrc >

UnknownIdentifier

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

SignRequest::Uptrc >

*Description:* Find a certificate by its serial number and issue DN.

**ara::crypto::x509::X509Provider::ParseCertSignRequest** d

*Symbol:* ParseCertSignRequest(ReadOnlyMemRegion csr, bool withMetaData=true)

*Parameters (in):* csr the buffer containing a certificate signing request

*Syntax:* virtual ara::core::Result< [CertSignRequest::Uptrc](#page-286-4) > ParseCertSign

5

272 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* Find a certificate by its SKID & AKID.

*Return value:* ara::core::Vector<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Return value:* ara::core::Result< Cert

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

OnlyMemRegion subjectKeyId, ara::core::Optional< ReadOnlyMemRegion >

empty, if nothing is found kUnknownIdentifier

a vector of unique smart pointers to found certificates; the vector is

the specified certificate or an error, if the certificate cannot be found

if the specified certificate could not be found

Request (ReadOnlyMemRegion csr, bool withMetaData=true) noexcept=0;

withMetaData specifies the format of the buffer content: TRUE means the object

has been previously serialized by using the Serializable interface; FALSE means the CSR was exported using the CertSign Request::ExportASN1CertSignRequest() interface

unique smart pointer to the certificate signing request

is returned in case the provided buffer does not contain the

4

<span id="page-272-0"></span>**[SWS\_CRYPT\_40620]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > ImportCrl (ReadOnlyMemRegion crl)

*Description:* Import Certificate Revocation List (CRL) or Delta CRL from a memory BLOB. The CRL has to be

<span id="page-272-1"></span>**[SWS\_CRYPT\_40621]**{DRAFT} **Definition of API function**

*Symbol:* Import(const Certificate &cert, ara::core::Optional< ara::core::InstanceSpecifier > iSpecify) *Syntax:* virtual ara::core::Result< void > Import (const [Certificate](#page-248-4) &cert,

5

273 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ara::core::Optional< ara::core::InstanceSpecifier > iSpecify)

iSpecify optionally a valid InstanceSpecifier can be provided that points to a

<span id="page-272-2"></span>CertificateSlot for persistent storage of the certificate, otherwise the

certificate shall be stored in volatile (session) storage

if the provided certificate already exists in the storage

<span id="page-272-3"></span>if the CRL validation has failed

signed by a persistently stored certificate. Subsequent calls to VerifyCert() and VerifyCert

*Parameters (in):* crl serialized CRL or Delta CRL (in form of a BLOB)

*Errors:* if the provided BLOB is not a CRL/DeltaCRL

Chain() shall consider the imported CRL.

expected format

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Errors:* ara::crypto::CryptoErrc::k

UnsupportedFormat

**ara::crypto::x509::X509Provider::ImportCrl** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3) *Symbol:* ImportCrl(ReadOnlyMemRegion crl)

noexcept=0;

ara::crypto::CryptoErrc::k UnexpectedValue

ara::crypto::CryptoErrc::k

RuntimeFault

**ara::crypto::x509::X509Provider::Import** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

noexcept=0;

ContentDuplication

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

*Parameters (in):* cert a certificate that should be imported

*Return value:* ara::core::Result< void > –

*Description:* Parse a certificate signing request (CSR) provided by the user.

if the InstanceSpecifier points to a CertificateSlot, which the

an unique smart pointer to the instantiated certificate

if the InstanceSpecifier is incorrect (the certificate cannot be found)

4

*Description:* Import the certificate to volatile or persistent storage. Only imported certificate may be found by

<span id="page-273-1"></span>**[SWS\_CRYPT\_40641]**{DRAFT} **Definition of API function**

(ara::core::InstanceSpecifier &iSpecify) noexcept=0;

<span id="page-273-0"></span>**[SWS\_CRYPT\_40616]**{DRAFT} **Definition of API function**

*Symbol:* ParseCertChain(ReadOnlyMemRegion certChain, Serializable::FormatId format

*Syntax:* virtual ara::core::Result< ara::core::Vector< [Certificate::Uptr](#page-286-5) > >

formatId=Serializable::kFormatDefault) noexcept=0; *Parameters (in):* certChain DER/PEM-encoded certificate chain (in form of a single BLOB)

5

274 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

ParseCertChain (ReadOnlyMemRegion certChain, Serializable::FormatId

formatId input format identifier (kFormatDefault means auto-detect)

if the certChain argument cannot be parsed

<span id="page-273-2"></span>vector of certificates

Id=Serializable::kFormatDefault)

*Syntax:* virtual ara::core::Result< [Certificate::Uptr](#page-286-5) > LoadCertificate

application may only read

the volatile storage to the persistent one then it is "moved" to the persistent realm.

a search and applied for automatic verifications. A certificate can be imported to only one of storage: volatile or persistent. Therefore if you import a certificate already kept in the persistent storage to the volatile one then nothing changes. But if you import a certificate already kept in

ara::crypto::CryptoErrc::k AccessViolation

**ara::crypto::x509::X509Provider::LoadCertificate** d

*Symbol:* LoadCertificate(ara::core::InstanceSpecifier &iSpecify)

*Parameters (in):* iSpecify the target certificate instance specifier

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

Certificate::Uptr >

UnreservedResource

**ara::crypto::x509::X509Provider::ParseCertChain** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

> ara::core::Vector< Certificate::Uptr > >

InvalidArgument

*Description:* Load a certificate from the persistent certificate storage.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

4

*Description:* Parse a serialized representation of the certificate chain and create their instances. Certificates

<span id="page-274-1"></span>**[SWS\_CRYPT\_40617]**{DRAFT} **Definition of API function**

*Symbol:* ParseCertChain(const ara::core::Vector< ReadOnlyMemRegion > &certChain,

Serializable::FormatId formatId=Serializable::kFormatDefault) *Syntax:* virtual ara::core::Result< ara::core::Vector< [Certificate::Uptr](#page-286-5) > >

in the returned vector will be placed in the same order as provided in certChain.

ParseCertChain (const ara::core::Vector< ReadOnlyMemRegion > &cert Chain, Serializable::FormatId formatId=Serializable::kFormatDefault)

formatId input format identifier (kFormatDefault means auto-detect)

<span id="page-274-2"></span>individual certificates.

vector of certificates

*Description:* Parse a serialized representation of the certificate chain and create their instances. Certificates

<span id="page-274-0"></span>**[SWS\_CRYPT\_40614]**{DRAFT} **Definition of API function**

*Symbol:* ParseCert(ReadOnlyMemRegion cert, Serializable::FormatId formatId=Serializable::kFormat

*Syntax:* virtual ara::core::Result< [Certificate::Uptr](#page-286-5) > ParseCert (ReadOnlyMem

5

275 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Region cert, Serializable::FormatId formatId=Serializable::kFormat

formatId input format identifier (kFormatDefault means auto-detect)

unique smart pointer to created certificate

in the returned vector will be placed in the same order as provided in certChain.

certChain DER/PEM-encoded certificate chain in form of a vector containing

if the formatId argument has unknown value

if the formatId argument has unknown value

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::x509::X509Provider::ParseCertChain** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

noexcept=0;

ara::core::Vector< Certificate::Uptr > >

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::x509::X509Provider::ParseCert** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

Default) noexcept=0; *Parameters (in):* cert DER/PEM-encoded certificate

Certificate::Uptr >

Default)

*Errors:* if the certChain argument cannot be parsed

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Return value:* ara::core::Result<

*Parameters (in):*

4

<span id="page-275-1"></span>**[SWS\_CRYPT\_40628]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< [OcspResponse::Uptrc](#page-288-4) > ParseOcspResponse (ReadOnlyMemRegion response) const noexcept=0;

*Description:* Parse serialized OCSP response and create correspondent interface instance. This method may

<span id="page-275-0"></span>**[SWS\_CRYPT\_40622]**{DRAFT} **Definition of API function**

be used for implementation of the "OCSP stapling".

*Syntax:* virtual bool Remove [\(Certificate::Uptr](#page-286-5) cert) noexcept=0;

*Parameters (in):* cert a unique smart pointer to a certificate that should be removed *Return value:* bool true if the certificate was found and removed from the storage, false if it was not found

*Description:* Remove specified certificate from the storage (volatile or persistent) and clear the certificate slot

276 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

if the formatId argument has unknown value

unique smart pointer to the created OCSP response instance

if the provided BLOB response doesn't keep an OCSP response

ara::crypto::CryptoErrc::k InvalidArgument

ara::crypto::CryptoErrc::k UnknownIdentifier

**ara::crypto::x509::X509Provider::ParseOcspResponse** d

*Symbol:* ParseOcspResponse(ReadOnlyMemRegion response)

*Parameters (in):* response a serialized OCSP response

Response::Uptrc >

UnexpectedValue

**ara::crypto::x509::X509Provider::Remove** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3) *Symbol:* Remove(Certificate::Uptr cert)

it was stored in.

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

*Errors:* if the cert argument cannot be parsed

*Description:* Parse a serialized representation of the certificate and create a certificate object.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Return value:* ara::core::Result< Ocsp

*Errors:* ara::crypto::CryptoErrc::k

<span id="page-276-0"></span>**[SWS\_CRYPT\_40618]**{DRAFT} **Definition of API function**

*Syntax:* virtual [Certificate::Status](#page-285-9) VerifyCert (const [Certificate](#page-248-4) &cert, const

myRoot root certificate to be used for verification

<span id="page-276-1"></span>**[SWS\_CRYPT\_40619]**{DRAFT} **Definition of API function**

<span id="page-276-4"></span>std::reference\_wrapper< const [Certificate](#page-248-4) > > chain) const noexcept=0;

Certificate::Status::kValid only if the provided certificate chain can be validated according to

[Certificate](#page-248-4) &cert, std::unique\_ptr< [X509CustomExtensionsParser](#page-251-5) >

customExtensionsParser Custom extensions parser that implements the callbacks

*Description:* Verify the provided X509 certificate cert against the provided root certificate myRoot.

*Symbol:* VerifyCertChain(ara::core::Span< std::reference\_wrapper< const Certificate > > chain) *Syntax:* virtual [Certificate::Status](#page-285-9) VerifyCertChain (ara::core::Span<

*Description:* Verify status of the provided certification chain. Verification status of the certificate chain is

<span id="page-276-2"></span>**[SWS\_CRYPT\_40914]**{DRAFT} **Definition of API function**

*Symbol:* ParseCustomCertExtensions(const Certificate &cert, std::unique\_ptr< X509CustomExtensions

<span id="page-276-3"></span>5

277 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* virtual ara::core::Result< void > ParseCustomCertExtensions (const

customExtensionsParser) const noexcept=0;

*Return value:* Certificate::Status verification status of the provided certificate chain

*Parameters (in):* chain target certificate chain for verification

**ara::crypto::x509::X509Provider::ParseCustomCertExtensions** d

Parser > customExtensionsParser)

*Parameters (in):* cert Certificate object to be parsed

**ara::crypto::x509::X509Provider::VerifyCert** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

*Symbol:* VerifyCert(const Certificate &cert, const Certificate &myRoot)

*Parameters (in):* cert target certificate for verification

**ara::crypto::x509::X509Provider::VerifyCertChain** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

rfc5280.

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

<span id="page-276-5"></span>[Certificate](#page-248-4) &myRoot) noexcept=0;

*Return value:* Certificate::Status verification status of the provided certificate

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

If parsing the extensions fails or calling one of the callback returns

<span id="page-277-2"></span>If parsing the extensions fails or calling one of the callback returns

If the certificate doesn't contain an extension with the provided Oid.

4

an error. *Description:* Parse the custom X.509 extensions This method parses the extensions of the provided

<span id="page-277-1"></span>**[SWS\_CRYPT\_40915]**{DRAFT} **Definition of API function**

*Symbol:* ParseCustomCertExtensions(const Certificate &cert, std::unique\_ptr< X509CustomExtensions Parser > customExtensionsParser, X509CustomExtensionsParser::Oid oid)

> [Certificate](#page-248-4) &cert, std::unique\_ptr< [X509CustomExtensionsParser](#page-251-5) > customExtensionsParser, [X509CustomExtensionsParser::Oid](#page-292-4) oid) const

customExtensionsParser Custom extensions parser that implements the callbacks

oid of the provided certificate and calls the corresponding callbacks of the provided custom ExtensionsParser for each parsed ASN.1 element. If any call to one of the callbacks returns an error, the parsing stops and returns kRuntimeFault. Only the sequence of the extension

*Syntax:* virtual ara::core::Result< void > ParseCustomCertExtensions (const

cert Certificate object to be parsed

an error.

*Description:* Parse the custom X.509 extensions This method parses the extension identified by the provided

<span id="page-277-0"></span>**[SWS\_CRYPT\_40604]**{DRAFT} **Definition of API function**

5

278 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

oid extension object identifier

certificate and calls the corresponding callbacks of the provided customExtensionsParser for each parsed ASN.1 element. If any call to one of the callbacks returns an error, the parsing stops and returns kRuntimeFault. Parsing starts at the first extension of the certificate and

*Return value:* ara::core::Result< void > –

RuntimeFault

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

noexcept=0;

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k UnexpectedValue

identified by the oid is parsed.

*Syntax:* virtual ~X509Provider () noexcept=default;

**ara::crypto::x509::X509Provider::~X509Provider** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

RuntimeFault

*Return value:* ara::core::Result< void > –

parses all extensions of the certificate.

**ara::crypto::x509::X509Provider::ParseCustomCertExtensions** d

*Errors:* ara::crypto::CryptoErrc::k

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* ~X509Provider()

*Parameters (in):*

*Errors:*

4

<span id="page-278-0"></span>**[SWS\_CRYPT\_30226]**{DRAFT} **Definition of API function**

<span id="page-278-1"></span>**[SWS\_CRYPT\_30227]**{DRAFT} **Definition of API function**

<span id="page-278-2"></span>**[SWS\_CRYPT\_41013]**{DRAFT} **Definition of API function**

<span id="page-278-3"></span>**[SWS\_CRYPT\_41014]**{DRAFT} **Definition of API function**

5

279 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [X509Provider](#page-251-3) & operator= (const [X509Provider](#page-251-3) &other)=delete;

*Syntax:* [X509Provider](#page-251-3) & operator= [\(X509Provider](#page-251-3) &&other)=delete;

*Exception Safety:* noexcept *Description:* Destructor.

**ara::crypto::x509::X509Provider::operator=** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3) *Symbol:* operator=(const X509Provider &other)

**ara::crypto::x509::X509Provider::operator=** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3) *Symbol:* operator=(X509Provider &&other)

*Description:* Move-assign another X509Provider to this instance.

**ara::crypto::x509::X509Provider::X509Provider** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3) *Symbol:* X509Provider(const X509Provider &)

**ara::crypto::x509::X509Provider::X509Provider** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

*Syntax:* X509Provider (const X509Provider &)=delete;

*Description:* Copy-assign another X509Provider to this instance.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Description:* Copy-Constructor.

4

<span id="page-279-1"></span>**[SWS\_CRYPT\_40922]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > OnBitString [\(BitString](#page-290-5) parsed\_bit\_

<span id="page-279-0"></span>**[SWS\_CRYPT\_40920]**{DRAFT} **Definition of API function**

<span id="page-279-2"></span>**[SWS\_CRYPT\_40929]**{DRAFT} **Definition of API function**

5

280 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::x509::X509CustomExtensionsParser::OnGeneralizedTime** d

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

*Symbol:* X509Provider(X509Provider &&)

*Description:* Move-Constructor.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Syntax:* X509Provider (X509Provider &&)=delete;

**ara::crypto::x509::X509CustomExtensionsParser::OnBitString** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

**ara::crypto::x509::X509CustomExtensionsParser::OnBool** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Syntax:* virtual ara::core::Result< void > OnBool (bool parsed\_bool)

string) noexcept=0; *Parameters (in):* parsed\_bit\_string Parsed bit string value

*Symbol:* OnBitString(BitString parsed\_bit\_string)

RuntimeFault

*Description:* Called when a bit string is encountered.

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

*Symbol:* OnBool(bool parsed\_bool)

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

noexcept=0; *Parameters (in):* parsed\_bool Parsed boolean value

RuntimeFault

*Description:* Called when a boolean is encountered.

4

<span id="page-280-1"></span>**[SWS\_CRYPT\_40928]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > OnIa5String [\(Ia5String](#page-291-5) parsed\_ia5\_

<span id="page-280-0"></span>**[SWS\_CRYPT\_40921]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > OnInteger [\(Integer](#page-291-6) parsed\_integer)

281 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Parsed generalized time value

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

*Syntax:* virtual ara::core::Result< void > OnGeneralizedTime [\(GeneralizedTime](#page-291-4)

*Symbol:* OnGeneralizedTime(GeneralizedTime parsed\_generalized\_time)

*Parameters (in):* parsed\_generalized\_

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

time

RuntimeFault

*Symbol:* OnIa5String(Ia5String parsed\_ia5\_string)

RuntimeFault

*Description:* Called when an IA5 string is encountered.

*Symbol:* OnInteger(Integer parsed\_integer)

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

noexcept=0; *Parameters (in):* parsed\_integer Parsed integer value

RuntimeFault

*Description:* Called when an integer is encountered.

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

*Description:* Called when a generalized time is encountered.

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

parsed\_generalized\_time) noexcept=0;

**ara::crypto::x509::X509CustomExtensionsParser::OnIa5String** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

**ara::crypto::x509::X509CustomExtensionsParser::OnInteger** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

string) noexcept=0; *Parameters (in):* parsed\_ia5\_string Parsed IA5 string value

<span id="page-281-1"></span>**[SWS\_CRYPT\_40924]**{DRAFT} **Definition of API function**

<span id="page-281-0"></span>**[SWS\_CRYPT\_40923]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > OnOctetString [\(OctetString](#page-292-5) parsed\_

<span id="page-281-2"></span>**[SWS\_CRYPT\_40925]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > OnOid [\(Oid](#page-292-4) parsed\_oid) noexcept=0;

282 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

**ara::crypto::x509::X509CustomExtensionsParser::OnNull** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Syntax:* virtual ara::core::Result< void > OnNull () noexcept=0;

**ara::crypto::x509::X509CustomExtensionsParser::OnOctetString** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5) *Symbol:* OnOctetString(OctetString parsed\_octet\_string)

octet\_string) noexcept=0;

**ara::crypto::x509::X509CustomExtensionsParser::OnOid** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Parameters (in):* parsed\_octet\_string Parsed octet string value

*Return value:* ara::core::Result< void > –

RuntimeFault

*Description:* Called when an octet string is encountered.

*Parameters (in):* parsed\_oid Parsed oid value

RuntimeFault

*Description:* Called when an oid is encountered.

*Errors:* ara::crypto::CryptoErrc::k

*Symbol:* OnOid(Oid parsed\_oid)

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

*Kind:* function

*Symbol:* OnNull()

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Return value:* ara::core::Result< void > –

RuntimeFault

*Description:* Called when a NULL is encountered.

*Errors:* ara::crypto::CryptoErrc::k

<span id="page-282-2"></span>**[SWS\_CRYPT\_40931]**{DRAFT} **Definition of API function**

<span id="page-282-1"></span>**[SWS\_CRYPT\_40927]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > OnPrintableString [\(PrintableString](#page-292-6)

<span id="page-282-0"></span>**[SWS\_CRYPT\_40917]**{DRAFT} **Definition of API function**

283 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

**ara::crypto::x509::X509CustomExtensionsParser::OnParsingEnd** d

*Syntax:* virtual ara::core::Result< void > OnParsingEnd () noexcept=0;

**ara::crypto::x509::X509CustomExtensionsParser::OnPrintableString** d

parsed\_printable\_string) noexcept=0;

**ara::crypto::x509::X509CustomExtensionsParser::OnSequenceEnd** d

*Syntax:* virtual ara::core::Result< void > OnSequenceEnd () noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5) *Symbol:* OnPrintableString(PrintableString parsed\_printable\_string)

*Parameters (in):* parsed\_printable\_string Parsed printable string value

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Symbol:* OnSequenceEnd()

*Return value:* ara::core::Result< void > –

*Description:* Called when a sequence ends.

RuntimeFault

*Errors:* ara::crypto::CryptoErrc::k

*Symbol:* OnParsingEnd()

*Return value:* ara::core::Result< void > –

*Return value:* ara::core::Result< void > –

RuntimeFault

*Description:* Called when a printable string is encountered.

*Errors:* ara::crypto::CryptoErrc::k

RuntimeFault

*Description:* Called when the parsing is completed.

*Errors:* ara::crypto::CryptoErrc::k

<span id="page-283-0"></span>**[SWS\_CRYPT\_40916]**{DRAFT} **Definition of API function**

**ara::crypto::x509::X509CustomExtensionsParser::OnSequenceStart** d

*Syntax:* virtual ara::core::Result< void > OnSequenceStart () noexcept=0;

<span id="page-283-2"></span>**[SWS\_CRYPT\_40919]**{DRAFT} **Definition of API function**

<span id="page-283-1"></span>**[SWS\_CRYPT\_40918]**{DRAFT} **Definition of API function**

284 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

**ara::crypto::x509::X509CustomExtensionsParser::OnSetEnd** d

*Syntax:* virtual ara::core::Result< void > OnSetEnd () noexcept=0;

**ara::crypto::x509::X509CustomExtensionsParser::OnSetStart** d

*Syntax:* virtual ara::core::Result< void > OnSetStart () noexcept=0;

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* OnSetEnd()

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Symbol:* OnSetStart()

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Return value:* ara::core::Result< void > –

RuntimeFault

*Errors:* ara::crypto::CryptoErrc::k

*Description:* Called when a set starts.

*Symbol:* OnSequenceStart()

*Return value:* ara::core::Result< void > –

*Description:* Called when a sequence starts.

*Return value:* ara::core::Result< void > –

RuntimeFault

*Errors:* ara::crypto::CryptoErrc::k

*Description:* Called when a set ends.

RuntimeFault

*Errors:* ara::crypto::CryptoErrc::k

<span id="page-284-2"></span>**[SWS\_CRYPT\_40930]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > OnUtcTime [\(UtcTime](#page-292-7) parsed\_utc\_time)

<span id="page-284-1"></span>**[SWS\_CRYPT\_40926]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< void > OnUtf8String [\(Utf8String](#page-293-4) parsed\_

<span id="page-284-0"></span>**[SWS\_CRYPT\_40981]**{DRAFT} **Definition of API function ara::crypto::x509::X509CustomExtensionsParser::~X509CustomExtensions**

285 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::x509::X509CustomExtensionsParser::OnUtf8String** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

utf8\_string) noexcept=0; *Parameters (in):* parsed\_utf8\_string Parsed UTF8 string value

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Syntax:* virtual ~X509CustomExtensionsParser () noexcept=default;

Indicates an error to the parser to stop parsing

Indicates an error to the parser to stop parsing

**ara::crypto::x509::X509CustomExtensionsParser::OnUtcTime** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Symbol:* OnUtcTime(UtcTime parsed\_utc\_time)

*Return value:* ara::core::Result< void > –

*Errors:* ara::crypto::CryptoErrc::k

noexcept=0;

RuntimeFault

*Symbol:* OnUtf8String(Utf8String parsed\_utf8\_string)

RuntimeFault

*Description:* Called when an UTF8 string is encountered.

*Return value:* ara::core::Result< void > –

*Symbol:* ~X509CustomExtensionsParser()

*Errors:* ara::crypto::CryptoErrc::k

*Description:* Called when a UTC time is encountered.

*Parameters (in):* parsed\_utc\_time Parsed UTC time value

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**Parser** d

<span id="page-285-0"></span>**[SWS\_CRYPT\_40101]**{DRAFT}**Definition of API type ara::crypto::x509::BasicCert**

<span id="page-285-2"></span>**[SWS\_CRYPT\_40203]**{DRAFT} **Definition of API enum**

<span id="page-285-9"></span>kValid= 0 The signature of the provided certificate is successfully verified and

<span id="page-285-5"></span>on this adaptive machine (e.g. ECU). kInvalid= 1 The certificate is invalid e.g. the provided certificate can be invalid if

kNotAvailable= 3 A verification result is not available because verification could not

<span id="page-285-3"></span>kExpired= 4 The certificate has correct signature, but it is already expired (its validity period has ended).

<span id="page-285-4"></span>kFuture= 5 The certificate has correct signature, but its validity period is not

<span id="page-285-7"></span>kRevoked= 6 The certificate has been revoked i.e. the provided certificate is on

<span id="page-285-6"></span>root certificate.

started yet.

CRL list

<span id="page-285-1"></span>**[SWS\_CRYPT\_40202]**{DRAFT} **Definition of API type**

286 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

the signing certificate is a root of trust or is chained to a root of trust

the signature of the provided certificate cannot be verified by the

be executed e.g. because the provided root is not the signing

certificate or a root certificate could not be found.

**Info::KeyConstraints** d

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

<span id="page-285-8"></span>*Symbol:* KeyConstraints

*Kind:* enumeration

*Symbol:* Status *Underlying type:* std::uint32\_t

*Values:*

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Description:* X.509 v3 Key Constraints type definition.

*Header file:* #include "ara/crypto/x509/certificate.h" *Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Syntax:* enum class Status : std::uint32\_t {...};

**ara::crypto::x509::Certificate::Status** d

*Description:* Certificate verification status.

**ara::crypto::x509::Certificate::Uptrc** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptrc = std::unique\_ptr<const Certificate>;

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

<span id="page-285-10"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Syntax:* using KeyConstraints = std::uint32\_t;

<span id="page-286-1"></span>**[SWS\_CRYPT\_40201]**{DRAFT} **Definition of API type**

<span id="page-286-2"></span>**[SWS\_CRYPT\_40301]**{DRAFT} **Definition of API type ara::crypto::x509::CertSign**

<span id="page-286-3"></span>**[SWS\_CRYPT\_40302]**{DRAFT} **Definition of API type ara::crypto::x509::CertSign**

<span id="page-286-0"></span>**[SWS\_CRYPT\_40002]**{DRAFT} **Definition of API enum ara::crypto::x509::Ocsp**

5

287 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::x509::Certificate::Uptr** d

*Header file:* #include "ara/crypto/x509/certificate.h" *Scope:* [class ara::crypto::x509::Certificate](#page-248-4)

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Scope:* [class ara::crypto::x509::CertSignRequest](#page-249-3)

*Description:* Unique smart pointer of the constant interface.

*Header file:* #include "ara/crypto/x509/cert\_sign\_request.h" *Scope:* [class ara::crypto::x509::CertSignRequest](#page-249-3)

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/x509/ocsp\_response.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509

*Syntax:* using Uptr = std::unique\_ptr<CertSignRequest>;

*Syntax:* enum class OcspCertStatus : std::uint32\_t {...};

*Values:* kGood= 0 The certificate is not revoked.

*Syntax:* using Uptrc = std::unique\_ptr<const CertSignRequest>;

*Syntax:* using Uptr = std::unique\_ptr<Certificate>;

*Kind:* type alias

<span id="page-286-5"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

<span id="page-286-4"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* enumeration

*Symbol:* OcspCertStatus *Underlying type:* std::uint32\_t

**CertStatus** d

**Request::Uptr** d

**Request::Uptrc** d

4

(on hold))

<span id="page-287-2"></span>**[SWS\_CRYPT\_40702]**{DRAFT} **Definition of API type ara::crypto::x509::OcspRe-**

<span id="page-287-1"></span>**[SWS\_CRYPT\_40701]**{DRAFT} **Definition of API type ara::crypto::x509::OcspRe-**

<span id="page-287-0"></span>**[SWS\_CRYPT\_40001]**{DRAFT}**Definition of API enum ara::crypto::x509::OcspRe-**

kSuccessful= 0 Response has valid confirmations. kMalformedRequest= 1 Illegal confirmation request. kInternalError= 2 Internal error in issuer. kTryLater= 3 Try again later. kSigRequired= 5 Must sign the request.

5

288 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* On-line Certificate Status Protocol (OCSP) Certificate Status.

*Syntax:* using Uptrc = std::unique\_ptr<const OcspRequest>;

*Header file:* #include "ara/crypto/x509/ocsp\_request.h" *Scope:* [class ara::crypto::x509::OcspRequest](#page-249-5)

*Description:* Shared smart pointer of the interface.

*Header file:* #include "ara/crypto/x509/ocsp\_request.h" *Scope:* [class ara::crypto::x509::OcspRequest](#page-249-5)

*Description:* Shared smart pointer of the interface.

*Header file:* #include "ara/crypto/x509/ocsp\_response.h"

*Syntax:* enum class OcspResponseStatus : std::uint32\_t {...};

kUnauthorized= 6 Request unauthorized.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* namespace ara::crypto::x509 *Symbol:* OcspResponseStatus

*Syntax:* using Uptr = std::unique\_ptr<OcspRequest>;

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

<span id="page-287-3"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* enumeration

*Underlying type:* std::uint32\_t

**sponseStatus** d

*Values:*

**quest::Uptr** d

**quest::Uptrc** d

kRevoked= 1 The certificate has been revoked (either permanantly or temporarily

kUnknown= 2 The responder doesn't know about the certificate being requested.

4

<span id="page-288-2"></span>**[SWS\_CRYPT\_40802]**{DRAFT} **Definition of API type ara::crypto::x509::OcspRe-**

<span id="page-288-1"></span>**[SWS\_CRYPT\_40801]**{DRAFT} **Definition of API type ara::crypto::x509::OcspRe-**

<span id="page-288-0"></span>**[SWS\_CRYPT\_40403]**{DRAFT} **Definition of API enum**

5

289 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* On-line Certificate Status Protocol (OCSP) Response Status.

*Syntax:* using Uptrc = std::unique\_ptr<const OcspResponse>;

*Header file:* #include "ara/crypto/x509/ocsp\_response.h" *Scope:* [class ara::crypto::x509::OcspResponse](#page-249-4)

*Header file:* #include "ara/crypto/x509/ocsp\_response.h" *Scope:* [class ara::crypto::x509::OcspResponse](#page-249-4)

*Description:* Shared smart pointer of the interface.

**ara::crypto::x509::X509DN::AttributeId** d

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Forwarding header file:* #include "ara/crypto/crypto\_fwd.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5)

*Syntax:* using Uptr = std::unique\_ptr<OcspResponse>;

*Syntax:* enum class AttributeId : std::uint32\_t {...};

kStreet= 6 Street. kPostalCode= 7 Postal Code.

kTitle= 8 Title.

<span id="page-288-3"></span>kCommonName= 0 Common Name. kCountry= 1 Country. kState= 2 State. kLocality= 3 Locality. kOrganization= 4 Organization. kOrgUnit= 5 Organization Unit.

*Description:* Shared smart pointer of the interface.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

<span id="page-288-4"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* enumeration

*Symbol:* AttributeId *Underlying type:* std::uint32\_t

*Values:*

**sponse::Uptr** d

**sponse::Uptrc** d

4

kSurname= 9 Surname. kGivenName= 10 Given Name. kInitials= 11 Initials. kPseudonym= 12 Pseudonym.

kEmail= 16 E-mail. kUri= 17 URI. kDns= 18 DNS.

*Description:* Enumeration of DN attributes' identifiers.

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5)

*Header file:* #include "ara/crypto/x509/x509\_dn.h" *Scope:* [class ara::crypto::x509::X509DN](#page-250-5)

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<X509DN>;

*Syntax:* using Uptrc = std::unique\_ptr<const X509DN>;

*Description:* Unique smart pointer of the constant interface.

**ara::crypto::x509::X509DN::Uptrc** d

**ara::crypto::x509::X509DN::Uptr** d

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

<span id="page-289-2"></span>*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

<span id="page-289-3"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

kSerialNumbers= 21 Serial Numbers. kUserId= 22 User ID.

kGenerationQualifier= 13 Generation Qualifier. kDomainComponent= 14 Domain Component.

kDnQualifier= 15 Distinguished Name Qualifier.

kHostName= 19 Host Name (UNSTRUCTUREDNAME) kIpAddress= 20 IP Address (UNSTRUCTUREDADDRESS)

<span id="page-289-1"></span>**[SWS\_CRYPT\_40402]**{DRAFT} **Definition of API type**

<span id="page-289-0"></span>**[SWS\_CRYPT\_40401]**{DRAFT} **Definition of API type**

290 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-290-0"></span>**[SWS\_CRYPT\_40501]**{DRAFT} **Definition of API type**

<span id="page-290-3"></span>**[SWS\_CRYPT\_24401]**{DRAFT} **Definition of API type**

<span id="page-290-1"></span>**[SWS\_CRYPT\_40601]**{DRAFT} **Definition of API type**

<span id="page-290-2"></span>**[SWS\_CRYPT\_40935]**{DRAFT} **Definition of API type**

*Syntax:* using BitString = std::pair<ara::crypto::ReadOnlyMemRegion, NumberOf

291 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::x509::X509Extensions::Uptr** d

*Description:* Shared smart pointer of the interface.

**ara::crypto::x509::X509PublicKeyInfo::Uptrc** d

*Description:* Unique smart pointer of the interface.

**ara::crypto::x509::X509Provider::Uptr** d

*Header file:* #include "ara/crypto/x509/x509\_provider.h" *Scope:* [class ara::crypto::x509::X509Provider](#page-251-3)

*Description:* Unique smart pointer of the interface.

*Syntax:* using Uptr = std::unique\_ptr<X509Provider>;

**ara::crypto::x509::X509CustomExtensionsParser::BitString** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

<span id="page-290-5"></span>UnusedBits>;

*Header file:* #include "ara/crypto/x509/x509\_public\_key\_info.h" *Scope:* [class ara::crypto::x509::X509PublicKeyInfo](#page-250-4)

*Syntax:* using Uptrc = std::unique\_ptr<const X509PublicKeyInfo>;

*Header file:* #include "ara/crypto/x509/x509\_extensions.h" *Scope:* [class ara::crypto::x509::X509Extensions](#page-250-6)

*Syntax:* using Uptr = std::unique\_ptr<X509Extensions>;

*Kind:* type alias

<span id="page-290-4"></span>*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02307\)](#page-26-2)*

*Kind:* type alias

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* type alias

*Symbol:* BitString

*Description:* Type alias.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-291-3"></span>**[SWS\_CRYPT\_40941]**{DRAFT} **Definition of API type**

<span id="page-291-2"></span>**[SWS\_CRYPT\_40940]**{DRAFT} **Definition of API type**

<span id="page-291-0"></span>**[SWS\_CRYPT\_40933]**{DRAFT} **Definition of API type**

<span id="page-291-1"></span>**[SWS\_CRYPT\_40934]**{DRAFT} **Definition of API type**

292 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::x509::X509CustomExtensionsParser::NumberOfUnusedBits** d

**ara::crypto::x509::X509CustomExtensionsParser::GeneralizedTime** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Syntax:* using GeneralizedTime = ara::core::StringView;

**ara::crypto::x509::X509CustomExtensionsParser::Ia5String** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

**ara::crypto::x509::X509CustomExtensionsParser::Integer** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Syntax:* using Integer = ara::crypto::ReadOnlyMemRegion;

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Syntax:* using NumberOfUnusedBits = std::uint8\_t;

*Syntax:* using Ia5String = ara::core::StringView;

*Kind:* type alias

*Description:* Type alias.

*Kind:* type alias

<span id="page-291-5"></span>*Symbol:* Ia5String

*Description:* Type alias.

*Kind:* type alias

<span id="page-291-6"></span>*Symbol:* Integer

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Description:* Type alias.

*Kind:* type alias

*Description:* Type alias.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Symbol:* NumberOfUnusedBits

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-291-4"></span>*Symbol:* GeneralizedTime

<span id="page-292-0"></span>**[SWS\_CRYPT\_40936]**{DRAFT} **Definition of API type**

<span id="page-292-1"></span>**[SWS\_CRYPT\_40937]**{DRAFT} **Definition of API type**

<span id="page-292-2"></span>**[SWS\_CRYPT\_40939]**{DRAFT} **Definition of API type**

<span id="page-292-3"></span>**[SWS\_CRYPT\_40942]**{DRAFT} **Definition of API type**

293 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::x509::X509CustomExtensionsParser::PrintableString** d

**ara::crypto::x509::X509CustomExtensionsParser::OctetString** d

*Syntax:* using OctetString = ara::crypto::ReadOnlyMemRegion;

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

**ara::crypto::x509::X509CustomExtensionsParser::Oid** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Syntax:* using PrintableString = ara::core::StringView;

**ara::crypto::x509::X509CustomExtensionsParser::UtcTime** d

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Syntax:* using UtcTime = ara::core::StringView;

*Syntax:* using Oid = ara::core::StringView;

*Kind:* type alias

<span id="page-292-5"></span>*Symbol:* OctetString

*Description:* Type alias.

*Kind:* type alias

*Description:* Type alias.

*Kind:* type alias

<span id="page-292-6"></span>*Symbol:* PrintableString

*Description:* Type alias.

*Kind:* type alias

<span id="page-292-7"></span>*Symbol:* UtcTime

*Description:* Type alias.

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-292-4"></span>*Symbol:* Oid

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-293-3"></span>**[SWS\_CRYPT\_40938]**{DRAFT} **Definition of API type**

<span id="page-293-1"></span>**[SWS\_CRYPT\_40157]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

<span id="page-293-0"></span>**[SWS\_CRYPT\_40154]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

<span id="page-293-2"></span>**[SWS\_CRYPT\_40159]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

294 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* static const KeyConstraints kConstrDataEncipherment = 0x1000;

*Syntax:* static const KeyConstraints kConstrDecipherOnly = 0x0080;

**ara::crypto::x509::X509CustomExtensionsParser::Utf8String** d

*Syntax:* using Utf8String = ara::crypto::ReadOnlyMemRegion;

*Syntax:* static const KeyConstraints kConstrCrlSign = 0x0200; *Description:* The key can be used for Certificates Revokation Lists (CRL) signing.

*Header file:* #include "ara/crypto/x509/x509\_custom\_extension\_parser.h" *Scope:* [class ara::crypto::x509::X509CustomExtensionsParser](#page-251-5)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Description:* The key can be used for data encipherment.

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Description:* The enciphermet key can be used for deciphering only.

*Kind:* type alias

<span id="page-293-4"></span>*Symbol:* Utf8String

*Description:* Type alias.

**CertInfo::kConstrCrlSign** d

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Symbol:* kConstrCrlSign *Type:* const KeyConstraints

**CertInfo::kConstrDataEncipherment** d

*Symbol:* kConstrDataEncipherment *Type:* const KeyConstraints

**CertInfo::kConstrDecipherOnly** d

*Symbol:* kConstrDecipherOnly *Type:* const KeyConstraints

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-294-0"></span>**[SWS\_CRYPT\_40151]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

<span id="page-294-3"></span>**[SWS\_CRYPT\_40158]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

<span id="page-294-1"></span>**[SWS\_CRYPT\_40155]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

<span id="page-294-2"></span>**[SWS\_CRYPT\_40156]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

295 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* static const KeyConstraints kConstrDigitalSignature = 0x8000;

*Syntax:* static const KeyConstraints kConstrEncipherOnly = 0x0100;

*Syntax:* static const KeyConstraints kConstrKeyAgreement = 0x0800;

*Syntax:* static const KeyConstraints kConstrKeyCertSign = 0x0400;

*Description:* The key can be used for a key agreement protocol execution.

**CertInfo::kConstrDigitalSignature** d

*Symbol:* kConstrDigitalSignature *Type:* const KeyConstraints

**CertInfo::kConstrEncipherOnly** d

*Symbol:* kConstrEncipherOnly *Type:* const KeyConstraints

**CertInfo::kConstrKeyAgreement** d

*Symbol:* kConstrKeyAgreement *Type:* const KeyConstraints

**CertInfo::kConstrKeyCertSign** d

*Symbol:* kConstrKeyCertSign *Type:* const KeyConstraints

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Description:* The key can be used for certificates signing.

*Description:* The enciphermet key can be used for enciphering only.

*Description:* The key can be used for digital signature production.

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

<span id="page-295-2"></span>**[SWS\_CRYPT\_40153]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

<span id="page-295-1"></span>**[SWS\_CRYPT\_40152]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

<span id="page-295-0"></span>**[SWS\_CRYPT\_40150]**{DRAFT} **Definition of API variable ara::crypto::x509::Basic**

296 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* static const KeyConstraints kConstrKeyEncipherment = 0x2000;

*Syntax:* static const KeyConstraints kConstrNonRepudiation = 0x4000; *Description:* The key can be used in cases requiring the "non-repudiation" guarantee.

**CertInfo::kConstrKeyEncipherment** d

*Symbol:* kConstrKeyEncipherment *Type:* const KeyConstraints

**CertInfo::kConstrNonRepudiation** d

*Symbol:* kConstrNonRepudiation *Type:* const KeyConstraints

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Description:* The key can be used for key encipherment.

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Header file:* #include "ara/crypto/x509/basic\_cert\_info.h" *Scope:* [class ara::crypto::x509::BasicCertInfo](#page-248-5)

*Syntax:* static const KeyConstraints kConstrNone = 0;

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

**CertInfo::kConstrNone** d

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02306\)](#page-25-1)*

*Symbol:* kConstrNone *Type:* const KeyConstraints

*Description:* No key constraints.

<span id="page-296-0"></span>**8.4 API Common Data Types**

*Scope:* namespace ara::crypto *Symbol:* AllowedUsageFlags

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* using AllowedUsageFlags = std::uint32\_t;

<span id="page-296-4"></span>AllowKeyDerivation!

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* using CryptoAlgId = std::uint64\_t; *Description:* Container type of the Crypto Algorithm Identifier.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* enum class CryptoObjectType : std::uint32\_t {...};

kSymmetricKey= 1 cryp::SymmetricKey object kPrivateKey= 2 cryp::PrivateKey object kPublicKey= 3 cryp::PublicKey object

*Description:* Enumeration of all types of crypto objects, i.e. types of content that can be stored to a key slot.

297 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

c*[\(RS\\_CRYPTO\\_02102,](#page-20-1) [RS\\_CRYPTO\\_02107\)](#page-21-1)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Scope:* namespace ara::crypto *Symbol:* CryptoObjectType *Underlying type:* std::uint32\_t

*Kind:* type alias

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* type alias

*Symbol:* CryptoAlgId

*Kind:* enumeration

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Scope:* namespace ara::crypto

**Flags** d

**Type** d

*Values:*

<span id="page-296-3"></span>**[SWS\_CRYPT\_10015]**{DRAFT} **Definition of API type ara::crypto::AllowedUsage**

*Description:* A container type and constant bit-flags of allowed usages of a key or a secret seed object. Only

<span id="page-296-2"></span>**[SWS\_CRYPT\_10014]**{DRAFT} **Definition of API type ara::crypto::CryptoAlgId** d

<span id="page-296-1"></span>**[SWS\_CRYPT\_10016]**{DRAFT} **Definition of API enum ara::crypto::CryptoObject**

<span id="page-296-7"></span><span id="page-296-6"></span>kUndefined= 0 Object type is currently not defined (empty container)

kSignature= 4 cryp::Signature object (asymmetric digital signature or symmetric MAC/HMAC or hash digest)

kSecretSeed= 5 cryp::SecretSeed object. **Note:** the seed cannot have an associated crypto algorithm!

<span id="page-296-5"></span>directly specified usages of a key are allowed, all other are prohibited! Similar set of flags are defined for the usage restrictions of original key/seed and for a symmetric key or seed that potentially can be derived from the original one. A symmetric key or secret seed can be derived from the original one, only if it supports kAllowKeyAgreement or kAllowKeyDiversify or k

<span id="page-297-1"></span>**[SWS\_CRYPT\_10100]**{DRAFT} **Definition of API class ara::crypto::CryptoObject**

<span id="page-297-2"></span>**[SWS\_CRYPT\_10017]**{DRAFT} **Definition of API enum ara::crypto::ProviderType**

Crypto Stack)

<span id="page-297-0"></span>**[SWS\_CRYPT\_10033]**{DRAFT} **Definition of API type ara::crypto::ReadOnlyMem**

298 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* using ReadOnlyMemRegion = ara::core::Span<const std::uint8\_t>;

kCryptoProvider= 1 Cryptography Provider. kKeyStorageProvider= 2 Key Storage Provider.

<span id="page-297-3"></span>kX509Provider= 3 X.509 Provider.

kUndefinedProvider= 0 Undefined/Unknown Provider type (or applicable for the whole

**Uid** d

d

*Values:*

**Region** d

*Kind:* struct

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Description:* Definition of Crypto Object Unique Identifier (**COUID**) type.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Syntax:* struct CryptoObjectUid {...};

c*[\(RS\\_CRYPTO\\_02005,](#page-19-0) [RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Description:* Enumeration of all known Provider types.

*Header file:* #include "ara/crypto/common/mem\_region.h"

*Description:* Read-Only Memory Region (intended for [in] arguments)

c*[\(RS\\_CRYPTO\\_02401,](#page-27-1) [RS\\_CRYPTO\\_02109\)](#page-21-6)*

*Scope:* namespace ara::crypto

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* enum class ProviderType : std::uint32\_t {...};

<span id="page-297-4"></span>*Scope:* namespace ara::crypto *Symbol:* CryptoObjectUid

*Kind:* enumeration

*Symbol:* ProviderType *Underlying type:* std::uint32\_t

*Kind:* type alias

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Scope:* namespace ara::crypto *Symbol:* ReadOnlyMemRegion

<span id="page-298-0"></span>**[SWS\_CRYPT\_10031]**{DRAFT} **Definition of API type ara::crypto::ReadWriteMem**

<span id="page-298-1"></span>**[SWS\_CRYPT\_10099]**{DRAFT} **Definition of API enum ara::crypto::CryptoErrc** d

*Syntax:* enum class CryptoErrc : ara::core::ErrorDomain::CodeType {...};

incompatible!

boundary!

boundary!

verified!

5

299 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

the implementation)!

ResourceException: Generic resource fault!

<span id="page-298-3"></span>ResourceException: Specified resource is busy!

<span id="page-298-13"></span>ResourceException: Specified resource was not reserved!

<span id="page-298-11"></span>ResourceException: Specified resource has been modified!

<span id="page-298-2"></span>InvalidArgumentException: Unknown identifier is provided!

<span id="page-298-5"></span>InvalidArgumentException: Invalid size of an input buffer!

InvalidArgumentException: Provided values of arguments are

InvalidArgumentException: Provided value is below the lower

InvalidArgumentException: Provided value is above the upper

<span id="page-298-9"></span>AuthTagNotValidException: Provided authentication-tag cannot be

<span id="page-298-7"></span>UnsupportedException: Unsupported request (due to limitations of

InvalidArgumentException: Input and output buffers are intersect!

InvalidArgumentException: An invalid argument value is provided!

<span id="page-298-12"></span>InvalidArgumentException: Insufficient capacity of the output buffer!

*Syntax:* using ReadWriteMemRegion = ara::core::Span<std::uint8\_t>;

*Description:* Read-Write Memory Region (intended for [in/out] arguments)

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

<span id="page-298-10"></span>kResourceFault= 1 \* 0x1000000U

kBusyResource= k ResourceFault + 1

kUnreservedResource= kResourceFault + 3

kModifiedResource= k ResourceFault + 4

<span id="page-298-4"></span>kInvalidArgument= (2U \* 0x1000000U) + 1 \* 0x10000U

kUnknownIdentifier= k InvalidArgument + 1

kInsufficientCapacity= k InvalidArgument + 2

kInOutBuffersIntersect= kInvalidArgument + 5

kBelowBoundary= k InvalidArgument + 6

kAboveBoundary= k InvalidArgument + 7

kAuthTagNotValid= k InvalidArgument + 8

kUnsupported= kInvalid Argument + 1 \* 0x100U

kInvalidInputSize= k InvalidArgument + 3

<span id="page-298-6"></span>kIncompatible Arguments= kInvalid Argument + 4

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Underlying type:* ara::core::ErrorDomain::CodeType

*Scope:* namespace ara::crypto

**Region** d

*Values:*

*Kind:* type alias

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* enumeration

*Symbol:* CryptoErrc

<span id="page-298-8"></span>*Scope:* namespace ara::crypto *Symbol:* ReadWriteMemRegion

*Header file:* #include "ara/crypto/common/mem\_region.h"

InvalidUsageOrderException: Invalid usage order of the interface!

<span id="page-299-7"></span>InvalidUsageOrderException: Data processing was not started yet!

InvalidUsageOrderException: Data processing was not finished yet!

RuntimeException: Unsupported serialization format for this object

<span id="page-299-4"></span>RuntimeException: Operation is prohibitted due to a risk of a brute

RuntimeException: The operation violates content restrictions of

RuntimeException: Provided content already exists in the target

UnexpectedValueException: Unexpected value of an argument is

UnexpectedValueException: The provided object is incompatible

<span id="page-299-10"></span>UnexpectedValueException: Incomplete state of an argument!

<span id="page-299-9"></span>UnexpectedValueException: Specified container is empty!

kMissingArgumentException: Expected argument, but none

AccessViolationException: Access rights violation!

BadObjectTypeException: Provided object has unexpected type!

UsageViolationException: Violation of allowed usage for the object!

<span id="page-299-3"></span>with requested operation or its configuration!

<span id="page-299-8"></span>RuntimeException: Incorrect reference between objects!

<span id="page-299-2"></span>InvalidUsageOrderException: Context of the interface was not

RuntimeException: Generic runtime fault!

4

initialized!

type!

force attack!

storage!

provided!

<span id="page-299-5"></span>provided!

*Description:* Enumeration of all Crypto Error Code values that may be reported by ara::crypto.

<span id="page-299-0"></span>**[SWS\_CRYPT\_30001]**{DRAFT}**Definition of API class ara::crypto::SecureCounter**

5

300 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

the target container!

kInvalidUsageOrder= (2U \* 0x1000000U) + 2 \*

kUninitializedContext= k InvalidUsageOrder + 1

kProcessingNotStarted= kInvalidUsageOrder + 2

kProcessingNot Finished= kInvalidUsage

kRuntimeFault= 3 \* 0x1000000U

kBruteForceRisk= k RuntimeFault + 2

kUnsupportedFormat= k RuntimeFault + 1

kContentRestrictions= k RuntimeFault + 3

kBadObjectReference= k RuntimeFault + 4

kContentDuplication= k RuntimeFault + 6

<span id="page-299-11"></span>kUnexpectedValue= k RuntimeFault + 1 \* 0x10000U

kIncompatibleObject= k UnexpectedValue + 1

kIncompleteArgState= k UnexpectedValue + 2

kEmptyContainer= k UnexpectedValue + 3

kMissingArgument= k UnexpectedValue + 4

kBadObjectType= k UnexpectedValue + 1 \*

<span id="page-299-1"></span>kUsageViolation= k RuntimeFault + 2 \* 0x10000U

<span id="page-299-13"></span>kAccessViolation= k RuntimeFault + 3 \* 0x10000U

*Header file:* #include "ara/crypto/common/entry\_point.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Scope:* namespace ara::crypto

<span id="page-299-12"></span>0x100U

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

*Kind:* struct

d

<span id="page-299-6"></span>Order + 3

0x10000U

<span id="page-300-6"></span>4

<span id="page-300-1"></span>**[SWS\_CRYPT\_10701]**{DRAFT} **Definition of API type**

<span id="page-300-0"></span>**[SWS\_CRYPT\_10019]**{DRAFT} **Definition of API enum ara::crypto::CryptoTrans-**

*Description:* 128 bit secure counter made up of most significant and least significant quad-word of the

*Symbol:* SecureCounter

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

*Kind:* type alias

*Symbol:* FormatId

*Kind:* enumeration

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* type alias

**Container::Uptr** d

**form** d

*Values:*

*Syntax:* struct SecureCounter {...};

**ara::crypto::Serializable::FormatId** d

*Scope:* [class ara::crypto::Serializable](#page-303-3)

<span id="page-300-7"></span>hardware counter.

*Header file:* #include "ara/crypto/common/serializable.h"

*Syntax:* using FormatId = std::uint32\_t;

c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Scope:* namespace ara::crypto *Symbol:* CryptoTransform *Underlying type:* std::uint32\_t

*Description:* A container type for the encoding format identifiers.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Description:* Enumeration of cryptographic transformations.

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-303-5)

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Syntax:* enum class CryptoTransform : std::uint32\_t {...}; kEncrypt= 1 encryption kDecrypt= 2 decryption kMacVerify= 3 MAC verification. kMacGenerate= 4 MAC generation. kWrap= 5 key wrapping kUnwrap= 6 key unwrapping kSigVerify= 7 signature verification

<span id="page-300-5"></span><span id="page-300-4"></span><span id="page-300-3"></span>kSigGenerate= 8 signature generation

<span id="page-300-2"></span>**[SWS\_CRYPT\_10852]**{DRAFT} **Definition of API type ara::crypto::VolatileTrusted**

5

301 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

4

*Syntax:* using Uptr = std::unique\_ptr<VolatileTrustedContainer>;

<span id="page-301-0"></span>**[SWS\_CRYPT\_10400]**{DRAFT} **Definition of API class ara::crypto::Uuid** d

*Description:* Definition of Universally Unique Identifier (**UUID**) type. Independently from internal definition

<span id="page-301-1"></span>**[SWS\_CRYPT\_10801]**{DRAFT} **Definition of API type**

<span id="page-301-2"></span>**[SWS\_CRYPT\_10802]**{DRAFT} **Definition of API type**

302 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-301-3"></span>details of this structure, it's size **must** be 16 bytes and entropy of this ID should be close to 128

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* struct

*Symbol:* Uuid

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

**ara::crypto::IOInterface::Uptr** d

**ara::crypto::IOInterface::Uptrc** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

*Kind:* type alias

*Symbol:* Uptrc

c*[\(RS\\_CRYPTO\\_02109\)](#page-21-6)*

*Kind:* type alias

*Symbol:* Uptr

c*[\(RS\\_CRYPTO\\_02109\)](#page-21-6)*

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/common/uuid.h" *Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Scope:* namespace ara::crypto

*Syntax:* struct Uuid {...};

bit!

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

*Description:* Unique smart pointer of the interface.

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Description:* Unique smart pointer of the constant interface.

*Syntax:* using Uptrc = std::unique\_ptr<const IOInterface>;

*Syntax:* using Uptr = std::unique\_ptr<IOInterface>;

<span id="page-302-3"></span>**[SWS\_CRYPT\_19903]**{DRAFT} **Definition of API type ara::crypto::CryptoErrorDo-**

<span id="page-302-4"></span>**[SWS\_CRYPT\_19904]**{DRAFT} **Definition of API type ara::crypto::CryptoErrorDo-**

<span id="page-302-1"></span>**[SWS\_CRYPT\_10018]**{DRAFT} **Definition of API enum ara::crypto::KeySlotType** d

**main::Errc** d

*Kind:* type alias

*Description:* crypto error

*Kind:* type alias

*Symbol:* Exception

*Kind:* enumeration

*Symbol:* KeySlotType *Underlying type:* std::uint32\_t

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

<span id="page-302-0"></span>**8.5 API Reference**

*Kind:* class

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

<span id="page-302-5"></span>*Symbol:* Errc

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

**main::Exception** d

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-304-3)

*Description:* Alias for the exception base class.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Scope:* namespace ara::crypto

*Syntax:* using Exception = CryptoException;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Syntax:* enum class KeySlotType : std::uint32\_t {...};

*Values:* kMachine= 1 machine type key-slot - can be managed by application kApplication= 2 application exclusive type key-slot *Description:* Enumeration of key-slot types; currently only machine and applicaiton key-slots are defined.

<span id="page-302-2"></span>**[SWS\_CRYPT\_10800]**{DRAFT} **Definition of API class ara::crypto::IOInterface** d

5

303 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-304-3)

*Syntax:* using Errc = CryptoErrc;

4

*Description:* Formal interface of an IOInterface is used for saving and loading of security objects. Actual

<span id="page-303-1"></span>**[SWS\_CRYPT\_10700]**{DRAFT} **Definition of API class ara::crypto::Serializable** d

<span id="page-303-0"></span>**[SWS\_CRYPT\_10850]**{DRAFT} **Definition of API class ara::crypto::VolatileTrusted**

*Description:* This explicit interface of a volatile Trusted Container is used for buffering CryptoAPI objects in

<span id="page-303-2"></span>**[SWS\_CRYPT\_19905]**{DRAFT} **Definition of API class ara::crypto::CryptoExcep-**

304 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-303-4"></span>can be used for querying meta-data of the buffer content.

*Syntax:* class CryptoException : public ara::core::Exception {...};

<span id="page-303-5"></span>RAM. This class represents a "smart buffer" in that it provides access to the IOInterface, which

<span id="page-303-3"></span>compressed i.e. have a minimal size optimized for.

<span id="page-303-6"></span>saving and loading should be implemented by internal methods known to a trusted pair of Crypto Provider and Storage Provider. Each object should be uniquely identified by its type and Crypto Object Unique Identifier (**COUID**). This interface suppose that objects in the container are

*Scope:* namespace ara::crypto

*Syntax:* class IOInterface {...};

*Header file:* #include "ara/crypto/common/serializable.h"

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Syntax:* class VolatileTrustedContainer {...};

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Description:* Exception type thrown for CRYPTO errors.

*Scope:* namespace ara::crypto *Symbol:* CryptoException *Base class:* ara::core::Exception

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Syntax:* class Serializable {...}; *Description:* Serializable object interface.

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

*Scope:* namespace ara::crypto *Symbol:* VolatileTrustedContainer

*Scope:* namespace ara::crypto

*Symbol:* IOInterface

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02105\)](#page-21-3)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* class

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

**tion** d

**Container** d

*Symbol:* Serializable

<span id="page-304-0"></span>**[SWS\_CRYPT\_19900]**{DRAFT} **Definition of API class ara::crypto::CryptoError**

*Syntax:* class CryptoErrorDomain final : public ara::core::ErrorDomain {...};

*Description:* Crypto Error Domain class that provides interfaces as defined by ara::core::ErrorDomain such

<span id="page-304-1"></span>**[SWS\_CRYPT\_19951]**{DRAFT} **Definition of API function ara::crypto::MakeError**

*Symbol:* MakeErrorCode(CryptoErrorDomain::Errc code, ara::core::ErrorDomain::SupportDataType data) *Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(CryptoErrorDomain::Errc](#page-302-5)

data supplementary data for the error description

*Parameters (in):* code an error code identifier from the CryptoErrc enumeration

*Return value:* ara::core::ErrorCode an instance of ErrorCode created according the arguments

always references to CryptoErrorDomain.

*Description:* Makes Error Code instances from the Crypto Error Domain. The returned ErrorCode instance

<span id="page-304-2"></span>**[SWS\_CRYPT\_19952]**{DRAFT} **Definition of API function ara::crypto::GetCrypto**

*Syntax:* constexpr const ara::core::ErrorDomain & GetCryptoErrorDomain ()

305 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

the CryptoErrorDomain

code, ara::core::ErrorDomain::SupportDataType data) noexcept;

<span id="page-304-3"></span>as a name of the Crypto Error Domain or messages for each error code. This class represents an error domain responsible for all errors that may be reported by public APIs in ara::crypto

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Forwarding header file:* #include "ara/crypto/crypto\_fwd.h"

namespace. .

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Description:* Return a reference to the global CryptoErrorDomain.

noexcept;

Domain &

*Scope:* namespace ara::crypto *Symbol:* CryptoErrorDomain *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0801

**Domain** d

*Kind:* class

c*[\(RS\\_AP\\_00130\)](#page-18-6)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

*Kind:* function

*Exception Safety:* noexcept

c*[\(SWS\\_CORE\\_10980\)](#page-27-4)*

*Scope:* namespace ara::crypto *Symbol:* GetCryptoErrorDomain()

*Return value:* const ara::core::Error

**ErrorDomain** d

*Scope:* namespace ara::crypto

**Code** d

<span id="page-305-1"></span>**[SWS\_CRYPT\_20099]**{DRAFT} **Definition of API function ara::crypto::LoadCrypto**

ara::core::InstanceSpecifier &iSpecify) noexcept;

*Description:* Factory that creates or return existing single instance of specific Crypto Provider. If (provider Uid == nullptr) then platform default provider should be loaded.

<span id="page-305-0"></span>**[SWS\_CRYPT\_30099]**{DRAFT} **Definition of API function ara::crypto::LoadKey**

*Syntax:* keys::KeyStorageProvider::Uptr LoadKeyStorageProvider () noexcept;

<span id="page-305-2"></span>**[SWS\_CRYPT\_40099]**{DRAFT} **Definition of API function ara::crypto::Load**

*Description:* Factory that creates or return existing single instance of the X.509 Provider. X.509 Provider

306 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

should use the default Crypto Provider for hashing and signature verification! Therefore when

you load the X.509 Provider, in background it loads the default Crypto Provider too.

*Description:* Factory that creates or return existing single instance of the Key Storage Provider.

c*[\(RS\\_CRYPTO\\_02109,](#page-21-6) [RS\\_CRYPTO\\_02401,](#page-27-1) [RS\\_CRYPTO\\_02301\)](#page-24-6)*

*Syntax:* x509::X509Provider::Uptr LoadX509Provider () noexcept; *Return value:* ara::crypto::x509::X509Provider::Uptr unique smart pointer to loaded X.509 Provider

<span id="page-305-3"></span>unique smart pointer to loaded Crypto Provider

unique smart pointer to loaded Key Storage Provider

*Parameters (in):* iSpecify the globally unique identifier of required Crypto Provider

**Provider** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

**StorageProvider** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Scope:* namespace ara::crypto *Symbol:* LoadX509Provider()

**X509Provider** d

*Scope:* namespace ara::crypto *Symbol:* LoadKeyStorageProvider()

*Return value:* ara::crypto::keys::Key

*Scope:* namespace ara::crypto

*Return value:* ara::crypto::cryp::Crypto

*Header file:* #include "ara/crypto/common/entry\_point.h"

Provider::Uptr

c*[\(RS\\_CRYPTO\\_02401,](#page-27-1) [RS\\_CRYPTO\\_02301\)](#page-24-6)*

*Header file:* #include "ara/crypto/common/entry\_point.h"

StorageProvider::Uptr

*Header file:* #include "ara/crypto/common/entry\_point.h"

c*[\(RS\\_CRYPTO\\_02306,](#page-25-1) [RS\\_CRYPTO\\_02301\)](#page-24-6)*

*Symbol:* LoadCryptoProvider(const ara::core::InstanceSpecifier &iSpecify) *Syntax:* cryp::CryptoProvider::Uptr LoadCryptoProvider (const

<span id="page-306-0"></span>**[SWS\_CRYPT\_30098]**{DRAFT} **Definition of API function ara::crypto::Generate**

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::Byte > > Generate RandomData (std::uint32\_t count) noexcept;

*Description:* Return an allocated buffer with a generated random sequence of the requested size.

*Syntax:* ara::core::Result< [SecureCounter](#page-300-6) > GetSecureCounter () noexcept;

(LSQW and MSQW)

*Description:* Get current value of 128 bit Secure Counter supported by the Crypto Stack. Secure Counter is a

307 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

control and may be restricted by application manifest!

implementation on this Platform

non-rollover monotonic counter that ensures incrementation of its value for each following call. The Secure Counter is presented by two 64 bit components: Most Significant Quadword (MSQW) and Least Significant Quadword (LSQW). During normal operation of the Crypto Stack, the MSQW value is fixed (unchangeable) and only LSQW should be incremented. The LSQW counter can be implemented in the "low-power" (always-powered-up) domain of the main CPU, but the MSQW in the Flash/EEPROM storage. But the MSQW must be incremented if the LSQW reaches the maximum value of all ones. Also the MSQW must be incremented during reinitialisation of the whole Crypto Stack (e.g. if the "low-power" supply was interrupted by some reason). Permission to execute this routine is subject of Identity and Access Management

<span id="page-306-1"></span>**[SWS\_CRYPT\_20098]**{DRAFT} **Definition of API function ara::crypto::GetSecure**

<span id="page-306-2"></span>a buffer filled with the generated random sequence

provide the requested number of random bytes

if the used RNG is currently out-of-entropy and therefore cannot

a SecureCounter struct made up of the two unsigned 64 bit values

if the Secure Counter is unsupported by the Crypto Stack

if current Actor has no permission to call this routine

**RandomData** d

*Kind:* function

*Scope:* namespace ara::crypto

*Return value:* ara::core::Result<

*Errors:* ara::crypto::CryptoErrc::k

*Scope:* namespace ara::crypto *Symbol:* GetSecureCounter()

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02206\)](#page-24-0)*

*Kind:* function

**Counter** d

*Errors:*

*Header file:* #include "ara/crypto/common/entry\_point.h"

*Symbol:* GenerateRandomData(std::uint32\_t count)

ara::core::Vector< ara::core::Byte > >

BusyResource

*Header file:* #include "ara/crypto/common/entry\_point.h"

SecureCounter >

Unsupported

ara::crypto::CryptoErrc::k

ara::crypto::CryptoErrc::k AccessViolation

*Parameters (in):* count number of random bytes to generate

<span id="page-307-1"></span>**[SWS\_CRYPT\_10112]**{DRAFT} **Definition of API function ara::crypto::CryptoOb-**

*Syntax:* constexpr bool HasEarlierVersionThan (const CryptoObjectUid &another

*Return value:* bool true if this identifier was generated earlier than the anotherId

*Description:* Check whether this identifier was generated earlier than the one provided by the argument.

<span id="page-307-2"></span>**[SWS\_CRYPT\_10113]**{DRAFT} **Definition of API function ara::crypto::CryptoOb-**

*Syntax:* constexpr bool HasLaterVersionThan (const CryptoObjectUid &anotherId)

*Return value:* bool true if this identifier was generated later than the anotherId

*Description:* Check whether this identifier was generated later than the one provided by the argument.

*Syntax:* constexpr bool HasSameSourceAs (const CryptoObjectUid &anotherId)

*Return value:* bool true if both identifiers has common source (identical value of the m

*Description:* Check whether this identifier has a common source with the one provided by the argument.

308 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

GeneratorUid field)

<span id="page-307-0"></span>**[SWS\_CRYPT\_10111]**{DRAFT} **Definition of API function ara::crypto::CryptoOb-**

**jectUid::HasEarlierVersionThan** d

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Symbol:* HasEarlierVersionThan(const CryptoObjectUid &anotherId)

*Parameters (in):* anotherId another identifier for the comparison

Id) const noexcept;

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

const noexcept;

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

const noexcept;

*Symbol:* HasSameSourceAs(const CryptoObjectUid &anotherId)

*Parameters (in):* anotherId another identifier for the comparison

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-297-4)

*Symbol:* HasLaterVersionThan(const CryptoObjectUid &anotherId)

*Parameters (in):* anotherId another identifier for the comparison

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-297-4)

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-297-4)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

**jectUid::HasSameSourceAs** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

**jectUid::HasLaterVersionThan** d

<span id="page-308-1"></span>**[SWS\_CRYPT\_10114]**{DRAFT} **Definition of API function ara::crypto::CryptoOb-**

*Return value:* bool true if mGeneratorUid is "Nil" and mVersionStamp is 0, false otherwise

<span id="page-308-2"></span>**[SWS\_CRYPT\_10115]**{DRAFT} **Definition of API function ara::crypto::CryptoOb-**

<span id="page-308-0"></span>**[SWS\_CRYPT\_10810]**{DRAFT} **Definition of API function**

309 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**jectUid::IsNil** d

*Kind:* function

*Symbol:* IsNil()

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

**jectUid::SourceIsNil** d

*Kind:* function

*Symbol:* SourceIsNil()

*Exception Safety:* noexcept *Thread Safety:* Reentrant

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Kind:* function

*Symbol:* ~IOInterface()

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Description:* Check whether this CryptoObjectUid is not valid ("Nil").

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Syntax:* bool SourceIsNil () const noexcept;

*Description:* Check whether this object's generator identifier is "Nil".

*Return value:* bool true if this identifier is "Nil" and false otherwise

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-297-4)

**ara::crypto::IOInterface::~IOInterface** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* virtual ~IOInterface () noexcept=default;

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-297-4)

*Syntax:* bool IsNil () const noexcept;

<span id="page-309-0"></span>**[SWS\_CRYPT\_10819]**{DRAFT} **Definition of API function**

*Description:* Return actual allowed key/seed usage flags defined by the key slot prototype for this "Actor" and

<span id="page-309-2"></span>**[SWS\_CRYPT\_10813]**{DRAFT} **Definition of API function**

*Return value:* std::size\_t capacity of the underlying buffer of this IOInterface (in bytes)

<span id="page-309-1"></span>**[SWS\_CRYPT\_10812]**{DRAFT} **Definition of API function**

*Syntax:* virtual [CryptoObjectType](#page-296-7) GetCryptoObjectType () const noexcept=0; *Return value:* CryptoObjectType the CryptoObjectType stored inside the referenced resource

310 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* Return the CryptoObjectType of the object referenced by this IOInterface.

<span id="page-309-3"></span>current content of the container. Volatile containers don't have any prototyped restrictions, but can have restrictions defined at run-time for a current instance of object. A value returned by this method is bitwise AND of the common usage flags defined at run-time and the usage flags defined by the UserPermissions prototype for current "Actor". This method is especially useful

*Syntax:* virtual [AllowedUsageFlags](#page-296-5) GetAllowedUsage () const noexcept=0;

<span id="page-309-4"></span>for empty permanent prototyped containers.

*Syntax:* virtual std::size\_t GetCapacity () const noexcept=0;

**ara::crypto::IOInterface::GetAllowedUsage** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

**ara::crypto::IOInterface::GetCapacity** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Description:* Return capacity of the underlying resource.

**ara::crypto::IOInterface::GetCryptoObjectType** d

*Header file:* #include "ara/crypto/common/io\_interface.h"

<span id="page-309-5"></span>*Scope:* [class ara::crypto::IOInterface](#page-303-6) *Symbol:* GetCryptoObjectType()

*Symbol:* GetAllowedUsage()

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Return value:* AllowedUsageFlags allowed key/seed usage flags

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02008\)](#page-20-6)*

*Kind:* function

*Symbol:* GetCapacity()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02110\)](#page-21-0)*

<span id="page-310-0"></span>**[SWS\_CRYPT\_10811]**{DRAFT} **Definition of API function**

*Description:* Return COUID of an object stored to this IOInterface. Unambiguous identification of a crypto

<span id="page-310-2"></span>**[SWS\_CRYPT\_10817]**{DRAFT} **Definition of API function**

*Return value:* std::size\_t size of an object payload stored in the underlying buffer of this

*Description:* Return size of an object payload stored in the underlying buffer of this IOInterface. If the

<span id="page-310-1"></span>**[SWS\_CRYPT\_10822]**{DRAFT} **Definition of API function**

311 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-310-3"></span>IOInterface (in bytes)

container is empty then this method returns 0. Returned value does not take into account the object's meta-information properties, but their size is fixed and common for all crypto objects independently from their actual type. space for an object's meta-information automatically,

object requires both components: CryptoObjectUid and CryptoObjectType.

*Syntax:* virtual [CryptoObjectUid](#page-297-4) GetObjectId () const noexcept=0; *Return value:* CryptoObjectUid COUID of an object stored in the container

*Syntax:* virtual std::size\_t GetPayloadSize () const noexcept=0;

<span id="page-310-4"></span>according to their implementation details.

*Syntax:* virtual [CryptoAlgId](#page-296-4) GetPrimitiveId () const noexcept=0;

*Return value:* CryptoAlgId the binary Crypto Primitive ID

**ara::crypto::IOInterface::GetObjectId** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

**ara::crypto::IOInterface::GetPayloadSize** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

**ara::crypto::IOInterface::GetPrimitiveId** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Description:* Get vendor specific ID of the primitive.

*Symbol:* GetPayloadSize()

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Kind:* function

*Symbol:* GetObjectId()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02109\)](#page-21-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Symbol:* GetPrimitiveId()

<span id="page-311-0"></span>**[SWS\_CRYPT\_10818]**{DRAFT} **Definition of API function**

*Syntax:* virtual [CryptoObjectType](#page-296-7) GetTypeRestriction () const noexcept=0; *Return value:* CryptoObjectType an object type of allowed content (CryptoObjectType::kUndefined

*Description:* Return content type restriction of this IOInterface. If KeySlotPrototypeProps::mAllowContent

<span id="page-311-2"></span>**[SWS\_CRYPT\_10816]**{DRAFT} **Definition of API function**

*Return value:* bool true if an object stored to the container has set the "exportable" attribute

*Description:* Return the "exportable" attribute of an object stored to the container. The exportability of an object doesn't depend from the volatility of its container.

<span id="page-311-1"></span>**[SWS\_CRYPT\_10815]**{DRAFT} **Definition of API function**

*Return value:* bool true if the object referenced by this IOInterface has set the

<span id="page-311-5"></span>"session" attribute

5

312 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-311-3"></span>means without restriction)

TypeChange==TRUE, then kUndefined shall be returned. If a container has a type restriction different from CryptoObjectType::kUndefined then only objects of the mentioned type can

<span id="page-311-4"></span>be saved to this container. Volatile containers don't have any content type restrictions.

**ara::crypto::IOInterface::GetTypeRestriction** d

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02110\)](#page-21-0)*

**ara::crypto::IOInterface::IsObjectExportable** d

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* virtual bool IsObjectExportable () const noexcept=0;

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

**ara::crypto::IOInterface::IsObjectSession** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

*Symbol:* IsObjectSession()

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* virtual bool IsObjectSession () const noexcept=0;

*Symbol:* IsObjectExportable()

*Symbol:* GetTypeRestriction()

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02109\)](#page-21-6)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

4 *Description:* Return the "session" (or "temporary") attribute of an object as set e.g. by KeyDerivationFunction

<span id="page-312-2"></span>**[SWS\_CRYPT\_10814]**{DRAFT} **Definition of API function**

*Return value:* bool true if the container has a volatile nature (i.e. "temporary" or "in

*Description:* Return volatility of the the underlying buffer of this IOInterface. A "session" object can be stored

<span id="page-312-1"></span>**[SWS\_CRYPT\_10823]**{DRAFT} **Definition of API function**

*Return value:* bool true if the underlying resource can be valid, false otherwise

*Description:* Get whether the underlying KeySlot is valid. An IOInterface is invalidated if the underlying resource has been modified after the IOInterface has been opened.

<span id="page-312-0"></span>**[SWS\_CRYPT\_10821]**{DRAFT} **Definition of API function**

<span id="page-312-5"></span>5

313 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-312-4"></span>RAM") or false otherwise

to a "volatile" container only. A content of a "volatile" container will be destroyed together with

IOInterface is linked to a KeySlot this returns always false.

c*[\(RS\\_CRYPTO\\_02109\)](#page-21-6)*

*Kind:* function

*Symbol:* IsVolatile()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02109\)](#page-21-6)*

*Kind:* function

*Symbol:* IsValid()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Symbol:* IsWritable()

**ara::crypto::IOInterface::IsValid** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

**ara::crypto::IOInterface::IsWritable** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* virtual bool IsWritable () const noexcept=0;

*Return value:* bool true if the underlying resource can be written

**ara::crypto::IOInterface::IsVolatile** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6)

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* virtual bool IsVolatile () const noexcept=0;

<span id="page-312-3"></span>the interface instance.

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* virtual bool IsValid () const noexcept=0;

Ctx::DeriveKey(). A "session" object can be stored to a VolatileTrustedContainer only! If this

4

*Description:* Get whether the underlying KeySlot is writable - if this IOInterface is linked to a VolatileTrusted

<span id="page-313-0"></span>**[SWS\_CRYPT\_30202]**{DRAFT} **Definition of API function**

<span id="page-313-1"></span>**[SWS\_CRYPT\_30203]**{DRAFT} **Definition of API function**

<span id="page-313-2"></span>**[SWS\_CRYPT\_40995]**{DRAFT} **Definition of API function**

314 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [IOInterface](#page-303-6) & operator= (const [IOInterface](#page-303-6) &other)=delete;

*Syntax:* [IOInterface](#page-303-6) & operator= [\(IOInterface](#page-303-6) &&other)=delete;

Container always return true.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

**ara::crypto::IOInterface::operator=** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6) *Symbol:* operator=(const IOInterface &other)

**ara::crypto::IOInterface::operator=** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6) *Symbol:* operator=(IOInterface &&other)

**ara::crypto::IOInterface::IOInterface** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6) *Symbol:* IOInterface(const IOInterface &)

*Description:* Copy-Constructor.

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Description:* Copy-assign another IOInterface to this instance.

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Description:* Move-assign another IOInterface to this instance.

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* IOInterface (const IOInterface &)=delete;

<span id="page-314-0"></span>**[SWS\_CRYPT\_40996]**{DRAFT} **Definition of API function**

<span id="page-314-1"></span>**[SWS\_CRYPT\_10150]**{DRAFT} **Definition of API function ara::crypto::operator==**

*Syntax:* constexpr bool operator== (const [CryptoObjectUid](#page-297-4) &lhs, const [Crypto](#page-297-4)

*Return value:* bool true if all members' values of lhs is equal to rhs, and false otherwise

<span id="page-314-2"></span>**[SWS\_CRYPT\_10151]**{DRAFT} **Definition of API function ara::crypto::operator<** d

*Syntax:* constexpr bool operator< (const [CryptoObjectUid](#page-297-4) &lhs, const [Crypto](#page-297-4)

*Return value:* bool true if a binary representation of lhs is less than rhs, and false otherwise

315 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

rhs right-hand side operand

rhs right-hand side operand

**ara::crypto::IOInterface::IOInterface** d

*Scope:* [class ara::crypto::IOInterface](#page-303-6) *Symbol:* IOInterface(IOInterface &&)

*Description:* Move-Constructor.

*Scope:* namespace ara::crypto

*Header file:* #include "ara/crypto/common/io\_interface.h"

*Syntax:* IOInterface (IOInterface &&)=delete;

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Parameters (in):* lhs left-hand side operand

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Parameters (in):* lhs left-hand side operand

*Symbol:* operator==(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

[ObjectUid](#page-297-4) &rhs) noexcept;

*Description:* Comparison operator "equal" for CryptoObjectUid operands.

*Symbol:* operator<(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Description:* Comparison operator "less than" for CryptoObjectUid operands.

[ObjectUid](#page-297-4) &rhs) noexcept;

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Scope:* namespace ara::crypto

d

<span id="page-315-0"></span>**[SWS\_CRYPT\_10152]**{DRAFT} **Definition of API function ara::crypto::operator>** d

*Syntax:* constexpr bool operator> (const [CryptoObjectUid](#page-297-4) &lhs, const [Crypto](#page-297-4)

*Return value:* bool true if a binary representation of lhs is greater than rhs, and false otherwise

<span id="page-315-1"></span>**[SWS\_CRYPT\_10153]**{DRAFT} **Definition of API function ara::crypto::operator!=**

*Syntax:* constexpr bool operator!= (const [CryptoObjectUid](#page-297-4) &lhs, const [Crypto](#page-297-4)

<span id="page-315-2"></span>**[SWS\_CRYPT\_10154]**{DRAFT} **Definition of API function ara::crypto::operator<=**

*Syntax:* constexpr bool operator<= (const [CryptoObjectUid](#page-297-4) &lhs, const [Crypto](#page-297-4)

*Return value:* bool true if a binary representation of lhs is less than or equal to rhs, and false otherwise 5

316 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

rhs right-hand side operand

correspondent member of rhs, and false otherwise

rhs right-hand side operand *Return value:* bool true if at least one member of lhs has a value not equal to

rhs right-hand side operand

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Scope:* namespace ara::crypto

*Scope:* namespace ara::crypto

d

d

*Scope:* namespace ara::crypto

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Parameters (in):* lhs left-hand side operand

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Parameters (in):* lhs left-hand side operand

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Parameters (in):* lhs left-hand side operand

*Symbol:* operator>(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Description:* Comparison operator "greater than" for CryptoObjectUid operands.

*Symbol:* operator!=(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

*Description:* Comparison operator "not equal" for CryptoObjectUid operands.

*Symbol:* operator<=(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

[ObjectUid](#page-297-4) &rhs) noexcept;

[ObjectUid](#page-297-4) &rhs) noexcept;

[ObjectUid](#page-297-4) &rhs) noexcept;

4

<span id="page-316-0"></span>**[SWS\_CRYPT\_10155]**{DRAFT} **Definition of API function ara::crypto::operator>=**

*Syntax:* constexpr bool operator>= (const [CryptoObjectUid](#page-297-4) &lhs, const [Crypto](#page-297-4)

*Return value:* bool true if a binary representation of lhs is greater than or equal to rhs,

<span id="page-316-1"></span>**[SWS\_CRYPT\_10451]**{DRAFT} **Definition of API function ara::crypto::operator==**

*Syntax:* constexpr bool operator== (const [Uuid](#page-301-3) &lhs, const [Uuid](#page-301-3) &rhs) noexcept;

<span id="page-316-2"></span>**[SWS\_CRYPT\_10452]**{DRAFT} **Definition of API function ara::crypto::operator<** d

5

317 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

rhs right-hand side operand *Return value:* bool true if a binary representation of lhs is equal to rhs, and false otherwise

and false otherwise

rhs right-hand side operand

*Description:* Comparison operator "greater than or equal" for CryptoObjectUid operands.

*Description:* Comparison operator "less than or equal" for CryptoObjectUid operands.

*Symbol:* operator>=(const CryptoObjectUid &lhs, const CryptoObjectUid &rhs)

[ObjectUid](#page-297-4) &rhs) noexcept;

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Parameters (in):* lhs left-hand side operand

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-22-2)*

*Kind:* function

*Header file:* #include "ara/crypto/common/uuid.h"

*Symbol:* operator==(const Uuid &lhs, const Uuid &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "equal" for Uuid operands.

*Header file:* #include "ara/crypto/common/uuid.h"

*Scope:* namespace ara::crypto

*Scope:* namespace ara::crypto

*Scope:* namespace ara::crypto

d

d

4

*Syntax:* constexpr bool operator< (const [Uuid](#page-301-3) &lhs, const [Uuid](#page-301-3) &rhs) noexcept;

*Return value:* bool true if a binary representation of lhs is less than rhs, and false otherwise

<span id="page-317-0"></span>**[SWS\_CRYPT\_10453]**{DRAFT} **Definition of API function ara::crypto::operator>** d

*Syntax:* constexpr bool operator> (const [Uuid](#page-301-3) &lhs, const [Uuid](#page-301-3) &rhs) noexcept;

*Return value:* bool true if a binary representation of lhs is greater than rhs, and false otherwise

<span id="page-317-1"></span>**[SWS\_CRYPT\_10454]**{DRAFT} **Definition of API function ara::crypto::operator!=**

*Syntax:* constexpr bool operator!= (const [Uuid](#page-301-3) &lhs, const [Uuid](#page-301-3) &rhs) noexcept;

*Return value:* bool true if a binary representation of lhs is not equal to rhs, and false otherwise

318 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

rhs right-hand side operand

rhs right-hand side operand

rhs right-hand side operand

*Symbol:* operator<(const Uuid &lhs, const Uuid &rhs)

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-22-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-22-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-22-2)*

d

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "less than" for Uuid operands.

*Header file:* #include "ara/crypto/common/uuid.h"

*Header file:* #include "ara/crypto/common/uuid.h"

*Symbol:* operator!=(const Uuid &lhs, const Uuid &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "not equal" for Uuid operands.

*Scope:* namespace ara::crypto

*Symbol:* operator>(const Uuid &lhs, const Uuid &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "greater than" for Uuid operands.

*Scope:* namespace ara::crypto

<span id="page-318-0"></span>**[SWS\_CRYPT\_10455]**{DRAFT} **Definition of API function ara::crypto::operator<=**

*Syntax:* constexpr bool operator<= (const [Uuid](#page-301-3) &lhs, const [Uuid](#page-301-3) &rhs) noexcept;

*Return value:* bool true if a binary representation of lhs is less than or equal to rhs, and false otherwise

<span id="page-318-1"></span>**[SWS\_CRYPT\_10456]**{DRAFT} **Definition of API function ara::crypto::operator>=**

*Syntax:* constexpr bool operator>= (const [Uuid](#page-301-3) &lhs, const [Uuid](#page-301-3) &rhs) noexcept;

*Return value:* bool true if a binary representation of lhs is greater than or equal to rhs,

<span id="page-318-2"></span>**[SWS\_CRYPT\_19954]**{DRAFT} **Definition of API function ara::crypto::CryptoError**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

319 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* errorCode an error code identifier from the CryptoErrc enumeration

and false otherwise

rhs right-hand side operand

rhs right-hand side operand

d

d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-22-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-22-2)*

**Domain::ThrowAsException** d

*Kind:* function

*Return value:* None

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

*Exception Safety:* not exception safe

*Description:* throws exception of error code

*Header file:* #include "ara/crypto/common/uuid.h"

*Header file:* #include "ara/crypto/common/uuid.h"

*Symbol:* operator>=(const Uuid &lhs, const Uuid &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "greater than or equal" for Uuid operands.

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-304-3)

override;

*Scope:* namespace ara::crypto

*Symbol:* operator<=(const Uuid &lhs, const Uuid &rhs)

*Parameters (in):* lhs left-hand side operand

*Description:* Comparison operator "less than or equal" for Uuid operands.

*Scope:* namespace ara::crypto

<span id="page-319-0"></span>**[SWS\_CRYPT\_19902]**{DRAFT} **Definition of API function ara::crypto::CryptoError**

<span id="page-319-1"></span>**[SWS\_CRYPT\_19950]**{DRAFT} **Definition of API function ara::crypto::CryptoError**

<span id="page-319-2"></span>**[SWS\_CRYPT\_19953]**{DRAFT} **Definition of API function ara::crypto::CryptoError**

*Syntax:* const char \* Message (ara::core::ErrorDomain::CodeType errorCode)

320 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Parameters (in):* errorCode an error code identifier from the CryptoErrc enumeration

**Domain::CryptoErrorDomain** d

*Symbol:* CryptoErrorDomain()

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Syntax:* constexpr CryptoErrorDomain () noexcept;

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Header file:* #include "ara/crypto/common/crypto\_error\_domain.h"

*Symbol:* Message(ara::core::ErrorDomain::CodeType errorCode)

*Return value:* const char \* message text of error code

*Description:* Translate an error code value into a text message.

const noexcept override;

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-304-3)

*Syntax:* const char \* Name () const noexcept override;

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-304-3)

*Return value:* const char \* "Crypto" text

*Scope:* [class ara::crypto::CryptoErrorDomain](#page-304-3)

*Description:* Ctor of the CryptoErrorDomain.

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

*Kind:* function

*Symbol:* Name()

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

**Domain::Message** d

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02310\)](#page-27-0)*

*Description:* returns Text "Crypto"

**Domain::Name** d

<span id="page-320-0"></span>**[SWS\_CRYPT\_10710]**{DRAFT} **Definition of API function**

<span id="page-320-2"></span>**[SWS\_CRYPT\_10711]**{DRAFT} **Definition of API function**

*Syntax:* virtual ara::core::Result< ara::core::Vector< ara::core::Byte > >

*Parameters (in):* formatId the Crypto Provider specific identifier of the output format

<span id="page-320-1"></span>**[SWS\_CRYPT\_30204]**{DRAFT} **Definition of API function**

321 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [Serializable](#page-303-3) & operator= (const [Serializable](#page-303-3) &other)=delete;

ExportPublicly [\(FormatId](#page-300-7) formatId=kFormatDefault) const noexcept=0;

<span id="page-320-3"></span>a buffer with the serialized object

if an unknown format ID was specified

if (output.empty() == false), but it's capacity is less than required

if the specified format ID is not supported for this object type

**ara::crypto::Serializable::~Serializable** d

*Scope:* [class ara::crypto::Serializable](#page-303-3)

c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02302\)](#page-24-4)*

**ara::crypto::Serializable::ExportPublicly** d

*Scope:* [class ara::crypto::Serializable](#page-303-3)

*Return value:* ara::core::Result<

*Description:* Serialize itself publicly.

**ara::crypto::Serializable::operator=** d

*Scope:* [class ara::crypto::Serializable](#page-303-3) *Symbol:* operator=(const Serializable &other)

*Header file:* #include "ara/crypto/common/serializable.h"

*Description:* Copy-assign another Serializable to this instance.

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02112\)](#page-22-2)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Errors:*

*Header file:* #include "ara/crypto/common/serializable.h"

*Symbol:* ExportPublicly(FormatId formatId=kFormatDefault)

ara::core::Vector< ara::core::Byte > >

ara::crypto::CryptoErrc::k InsufficientCapacity

ara::crypto::CryptoErrc::k UnknownIdentifier

ara::crypto::CryptoErrc::k UnsupportedFormat

*Header file:* #include "ara/crypto/common/serializable.h"

*Syntax:* virtual ~Serializable () noexcept=default;

*Kind:* function

*Symbol:* ~Serializable()

*Exception Safety:* noexcept *Description:* Destructor.

*Kind:* function

<span id="page-321-1"></span>**[SWS\_CRYPT\_30205]**{DRAFT} **Definition of API function**

<span id="page-321-2"></span>**[SWS\_CRYPT\_40997]**{DRAFT} **Definition of API function**

<span id="page-321-3"></span>**[SWS\_CRYPT\_40998]**{DRAFT} **Definition of API function**

<span id="page-321-0"></span>**[SWS\_CRYPT\_10851]**{DRAFT} **Definition of API function ara::crypto::Volatile**

322 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [Serializable](#page-303-3) & operator= [\(Serializable](#page-303-3) &&other)=delete;

**ara::crypto::Serializable::operator=** d

*Scope:* [class ara::crypto::Serializable](#page-303-3) *Symbol:* operator=(Serializable &&other)

**ara::crypto::Serializable::Serializable** d

*Scope:* [class ara::crypto::Serializable](#page-303-3) *Symbol:* Serializable(const Serializable &)

**ara::crypto::Serializable::Serializable** d

*Scope:* [class ara::crypto::Serializable](#page-303-3) *Symbol:* Serializable(Serializable &&)

*Description:* Move-Constructor.

*Description:* Copy-Constructor.

*Header file:* #include "ara/crypto/common/serializable.h"

*Description:* Move-assign another Serializable to this instance.

*Header file:* #include "ara/crypto/common/serializable.h"

*Header file:* #include "ara/crypto/common/serializable.h"

**TrustedContainer::~VolatileTrustedContainer** d

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-303-5)

*Symbol:* ~VolatileTrustedContainer()

*Syntax:* Serializable (Serializable &&)=delete;

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Syntax:* virtual ~VolatileTrustedContainer () noexcept=default;

*Syntax:* Serializable (const Serializable &)=delete;

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Exception Safety:* noexcept *Description:* Destructor.

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

<span id="page-322-0"></span>**[SWS\_CRYPT\_10853]**{DRAFT} **Definition of API function ara::crypto::Volatile**

<span id="page-322-1"></span>**[SWS\_CRYPT\_30206]**{DRAFT} **Definition of API function ara::crypto::Volatile**

*Syntax:* [VolatileTrustedContainer](#page-303-5) & operator= (const [VolatileTrustedContainer](#page-303-5)

<span id="page-322-2"></span>**[SWS\_CRYPT\_30207]**{DRAFT} **Definition of API function ara::crypto::Volatile**

<span id="page-322-3"></span>**[SWS\_CRYPT\_40999]**{DRAFT} **Definition of API function ara::crypto::Volatile**

*Syntax:* VolatileTrustedContainer (const VolatileTrustedContainer &)=delete;

323 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* [VolatileTrustedContainer](#page-303-5) & operator= [\(VolatileTrustedContainer](#page-303-5)

**TrustedContainer::GetIOInterface** d

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Description:* Copy-assign another VolatileTrustedContainer to this instance.

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Description:* Move-assign another VolatileTrustedContainer to this instance.

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Symbol:* VolatileTrustedContainer(const VolatileTrustedContainer &)

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-303-5) *Symbol:* operator=(VolatileTrustedContainer &&other)

**TrustedContainer::VolatileTrustedContainer** d

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-303-5)

&&other)=delete;

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-303-5) *Symbol:* operator=(const VolatileTrustedContainer &other)

&other)=delete;

*Syntax:* virtual [IOInterface](#page-303-6) & GetIOInterface () const noexcept=0; *Return value:* IOInterface & a reference to the IOInterface of this container

*Description:* Retrieve the IOInterface used for importing/exporting objects into this container.

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-303-5)

*Kind:* function

*Exception Safety:* noexcept

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Symbol:* GetIOInterface()

**TrustedContainer::operator=** d

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

**TrustedContainer::operator=** d

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Description:* Copy-Constructor.

<span id="page-323-0"></span>**[SWS\_CRYPT\_41000]**{DRAFT} **Definition of API function ara::crypto::Volatile**

<span id="page-323-1"></span>**[SWS\_CRYPT\_10411]**{DRAFT} **Definition of API function ara::crypto::Uuid::IsNil**

<span id="page-323-2"></span>**[SWS\_CRYPT\_13000]**{DRAFT} **Definition of API variable ara::crypto::kAlgIdUn-**

*Description:* Algorithm ID is undefined. Also this value may be used in meanings: Any or Default algorithm,

have different meaning specific for concrete application of the constant.

324 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Effective values of Crypto Algorithm IDs are specific for concrete Crypto Stack implementation. But the zero value is reserved for especial purposes, that can differ depending from a usage context. This group defines a few constant names of the single zero value, but semantically they

*Syntax:* VolatileTrustedContainer (VolatileTrustedContainer &&)=delete;

*Return value:* bool true if this identifier is "Nil" and false otherwise

*Description:* Check whether this identifier is the "Nil UUID" (according to RFC4122).

**TrustedContainer::VolatileTrustedContainer** d

*Scope:* [class ara::crypto::VolatileTrustedContainer](#page-303-5)

*Header file:* #include "ara/crypto/common/uuid.h"

*Syntax:* bool IsNil () const noexcept;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* const CryptoAlgId kAlgIdUndefined = 0u;

<span id="page-323-3"></span>None of algorithms.

*Scope:* [struct ara::crypto::Uuid](#page-301-3)

*Header file:* #include "ara/crypto/common/volatile\_trusted\_container.h"

*Symbol:* VolatileTrustedContainer(VolatileTrustedContainer &&)

*Kind:* function

c*[\(RS\\_CRYPTO\\_02004\)](#page-18-1)*

*Kind:* function

*Symbol:* IsNil()

*Exception Safety:* noexcept *Thread Safety:* Thread-safe

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02107\)](#page-21-1)*

*Scope:* namespace ara::crypto *Symbol:* kAlgIdUndefined *Type:* const CryptoAlgId

**defined** d

d

*Description:* Move-Constructor.

<span id="page-324-0"></span>**[SWS\_CRYPT\_13001]**{DRAFT} **Definition of API variable ara::crypto::kAlgIdAny** d

<span id="page-324-1"></span>**[SWS\_CRYPT\_13002]**{DRAFT} **Definition of API variable ara::crypto::kAlgIdDe-**

<span id="page-324-2"></span>**[SWS\_CRYPT\_13003]**{DRAFT} **Definition of API variable ara::crypto::kAlgIdNone**

<span id="page-324-3"></span>**[SWS\_CRYPT\_13102]**{DRAFT} **Definition of API variable ara::crypto::kAllowData**

*Kind:* variable

*Symbol:* kAlgIdAny *Type:* const CryptoAlgId

c*[\(RS\\_CRYPTO\\_02107\)](#page-21-1)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02107\)](#page-21-1)*

*Kind:* variable

*Symbol:* kAlgIdNone *Type:* const CryptoAlgId

c*[\(RS\\_CRYPTO\\_02107\)](#page-21-1)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Scope:* namespace ara::crypto *Symbol:* kAllowDataDecryption *Type:* const AllowedUsageFlags

**Decryption** d

*Scope:* namespace ara::crypto

<span id="page-324-4"></span>*Symbol:* kAlgIdDefault *Type:* const CryptoAlgId

**fault** d

d

*Scope:* namespace ara::crypto

*Description:* Any Algorithm ID is allowed.

*Scope:* namespace ara::crypto

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Description:* Default Algorithm ID (in current context/primitive).

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

<span id="page-324-5"></span>asymmetric algorithms).

*Syntax:* const CryptoAlgId kAlgIdNone = kAlgIdUndefined; *Description:* None of Algorithm ID (i.e. an algorithm definition is not applicable).

*Syntax:* const AllowedUsageFlags kAllowDataDecryption = 0x0002;

*Description:* The key/seed can be used for data decryption initialization (applicable to symmetric and

325 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Syntax:* const CryptoAlgId kAlgIdAny = kAlgIdUndefined;

*Syntax:* const CryptoAlgId kAlgIdDefault = kAlgIdUndefined;

<span id="page-325-0"></span>**[SWS\_CRYPT\_13101]**{DRAFT} **Definition of API variable ara::crypto::kAllowData**

**Encryption** d

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**rivedDataDecryption** d

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**rivedDataEncryption** d

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedRngInit

**rivedRngInit** d

*Kind:* variable

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedDataEncryption *Type:* const AllowedUsageFlags

*Kind:* variable

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedDataDecryption *Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowDataEncryption *Type:* const AllowedUsageFlags

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

<span id="page-325-4"></span>asymmetric algorithms).

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

Decryption << 16;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

Encryption << 16;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Description:* A derived seed or symmetric key can be used for data encryption.

*Description:* A derived seed or symmetric key can be used for data decryption.

*Syntax:* const AllowedUsageFlags kAllowDataEncryption = 0x0001;

*Description:* The key/seed can be used for data encryption initialization (applicable to symmetric and

*Syntax:* const AllowedUsageFlags kAllowDerivedDataDecryption = kAllowData

*Syntax:* const AllowedUsageFlags kAllowDerivedDataEncryption = kAllowData

<span id="page-325-3"></span>**[SWS\_CRYPT\_13117]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

5

326 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-325-1"></span>**[SWS\_CRYPT\_13112]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

<span id="page-325-2"></span>**[SWS\_CRYPT\_13113]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

4

<span id="page-326-1"></span>**[SWS\_CRYPT\_13121]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

*Syntax:* const AllowedUsageFlags kAllowDerivedExactModeOnly = kAllowExactMode

*Description:* Restrict usage of derived objects to specified operation mode only. A derived seed or symmetric key can be used only for the mode directly specified by Key::AlgId.

<span id="page-326-0"></span>**[SWS\_CRYPT\_13118]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

*Syntax:* const AllowedUsageFlags kAllowDerivedKdfMaterial = kAllowKdfMaterial

*Description:* A derived seed or symmetric key can be used as a RestrictedUseObject for slave-keys

<span id="page-326-2"></span>**[SWS\_CRYPT\_13122]**{DRAFT} **Definition of API variable ara::crypto::kAllowKdf**

*Syntax:* const AllowedUsageFlags kAllowKdfMaterialAnyUsage = kAllowKdfMaterial

DerivedKeyExporting | kAllowDerivedKeyImporting; 5

327 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

<span id="page-326-3"></span>| kAllowDerivedDataEncryption | kAllowDerivedDataDecryption | kAllow DerivedSignature | kAllowDerivedVerification | kAllowDerivedKey Diversify | kAllowDerivedRngInit | kAllowDerivedKdfMaterial | kAllow

derivation via a Key Derivation Function (KDF).

*Syntax:* const AllowedUsageFlags kAllowDerivedRngInit = kAllowRngInit << 16; *Description:* A derived seed or symmetric key can be used for seeding of a RandomGeneratorContext.

*Type:* const AllowedUsageFlags

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

Only << 16;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

<< 16;

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**rivedExactModeOnly** d

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**MaterialAnyUsage** d

*Kind:* variable

*Scope:* namespace ara::crypto *Symbol:* kAllowKdfMaterialAnyUsage *Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedKdfMaterial *Type:* const AllowedUsageFlags

**rivedKdfMaterial** d

*Kind:* variable

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedExactModeOnly *Type:* const AllowedUsageFlags

4 *Description:* Allow usage of the object as a key material for KDF and any usage of derived objects. The seed

(KDF) and the derived "slave" keys can be used without limitations.

<span id="page-327-0"></span>**[SWS\_CRYPT\_13116]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

*Syntax:* const AllowedUsageFlags kAllowDerivedKeyDiversify = kAllowKeyDiversify

<span id="page-327-1"></span>**[SWS\_CRYPT\_13119]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

*Syntax:* const AllowedUsageFlags kAllowDerivedKeyExporting = kAllowKeyExporting

*Description:* A derived seed or symmetric key can be used as a "transport" one for Key-Wrap transformation.

<span id="page-327-2"></span>**[SWS\_CRYPT\_13120]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

*Syntax:* const AllowedUsageFlags kAllowDerivedKeyImporting = kAllowKeyImporting

328 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* A derived seed or symmetric key can be used as a "transport" one for Key-Unwrap

*Description:* A derived seed or symmetric key can be used for slave-keys diversification.

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**rivedKeyExporting** d

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**rivedKeyImporting** d

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedKeyImporting *Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedKeyExporting *Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedKeyDiversify *Type:* const AllowedUsageFlags

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

<< 16;

transformation.

<< 16;

<< 16;

**rivedKeyDiversify** d

or symmetric key can be used as a RestrictedUseObject for a Key Derivation Function

<span id="page-328-2"></span>**[SWS\_CRYPT\_13114]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

*Syntax:* const AllowedUsageFlags kAllowDerivedSignature = kAllowSignature <<

<span id="page-328-3"></span>**[SWS\_CRYPT\_13115]**{DRAFT} **Definition of API variable ara::crypto::kAllowDe-**

*Syntax:* const AllowedUsageFlags kAllowDerivedVerification = kAllowVerification

<span id="page-328-1"></span>**[SWS\_CRYPT\_13111]**{DRAFT}**Definition of API variable ara::crypto::kAllowExact**

<span id="page-328-0"></span>**[SWS\_CRYPT\_13108]**{DRAFT} **Definition of API variable ara::crypto::kAllowKdf**

<span id="page-328-4"></span>5

329 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* A derived seed or symmetric key can be used for MAC/HMAC production.

*Description:* A derived seed or symmetric key can be used for MAC/HMAC verification.

*Syntax:* const AllowedUsageFlags kAllowExactModeOnly = 0x8000; *Description:* The key can be used only for the mode directly specified by Key::AlgId.

**rivedSignature** d

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

*Scope:* namespace ara::crypto *Symbol:* kAllowKdfMaterial *Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowExactModeOnly *Type:* const AllowedUsageFlags

**ModeOnly** d

**Material** d

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedVerification *Type:* const AllowedUsageFlags

**rivedVerification** d

*Scope:* namespace ara::crypto *Symbol:* kAllowDerivedSignature *Type:* const AllowedUsageFlags

16;

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

<< 16;

4

*Description:* The object can be used as an input key material to KDF. The seed or symmetric key can be used

<span id="page-329-0"></span>**[SWS\_CRYPT\_13105]**{DRAFT} **Definition of API variable ara::crypto::kAllowKey**

<span id="page-329-1"></span>**[SWS\_CRYPT\_13106]**{DRAFT} **Definition of API variable ara::crypto::kAllowKey**

<span id="page-329-2"></span>**[SWS\_CRYPT\_13109]**{DRAFT} **Definition of API variable ara::crypto::kAllowKey**

<span id="page-329-4"></span>as a RestrictedUseObject for slave-keys derivation via a Key Derivation Function (KDF).

*Syntax:* const AllowedUsageFlags kAllowKdfMaterial = 0x0080;

*Syntax:* const AllowedUsageFlags kAllowKeyAgreement = 0x0010;

*Syntax:* const AllowedUsageFlags kAllowKeyDiversify = 0x0020; *Description:* The seed or symmetric key can be used for slave-keys diversification.

*Syntax:* const AllowedUsageFlags kAllowKeyExporting = 0x0100;

*Description:* The key can be used as "transport" one for Key-Wrap or Encapsulate transformations (applicable to symmetric and asymmetric keys).

330 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* The seed or asymmetric key can be used for key-agreement protocol execution.

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

<span id="page-329-3"></span>*Scope:* namespace ara::crypto *Symbol:* kAllowKeyExporting *Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowKeyDiversify *Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowKeyAgreement *Type:* const AllowedUsageFlags

**Agreement** d

**Diversify** d

**Exporting** d

<span id="page-330-2"></span>**[SWS\_CRYPT\_13110]**{DRAFT} **Definition of API variable ara::crypto::kAllowKey**

**Importing** d

**port** d

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

*Symbol:* kAllowRngInit

*Scope:* namespace ara::crypto

**Init** d

*Scope:* namespace ara::crypto *Symbol:* kAllowPrototypedOnly *Type:* const AllowedUsageFlags

**totypedOnly** d

*Symbol:* kAllowExport

*Scope:* namespace ara::crypto

*Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowKeyImporting *Type:* const AllowedUsageFlags

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Syntax:* const AllowedUsageFlags kAllowExport = 0x0400; *Description:* The key can be exported (if not set, export is not possible)

*Syntax:* const AllowedUsageFlags kAllowPrototypedOnly = 0;

<span id="page-330-5"></span>after reloading from the slot).

*Syntax:* const AllowedUsageFlags kAllowKeyImporting = 0x0200;

<span id="page-330-4"></span>(applicable to symmetric and asymmetric keys).

*Description:* The key can be used as "transport" one for Key-Unwrap or Decapsulate transformations

<span id="page-330-3"></span>**[SWS\_CRYPT\_40991]**{DRAFT} **Definition of API variable ara::crypto::kAllowEx-**

<span id="page-330-0"></span>**[SWS\_CRYPT\_13100]**{DRAFT} **Definition of API variable ara::crypto::kAllowPro-**

*Description:* The key/seed usage will be fully specified by a key slot prototype (the object can be used only

<span id="page-330-1"></span>**[SWS\_CRYPT\_13107]**{DRAFT} **Definition of API variable ara::crypto::kAllowRng**

5

331 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

This group contains list of constant 1-bit values predefined for Allowed Usage flags.

4

<span id="page-331-1"></span>**[SWS\_CRYPT\_13103]**{DRAFT} **Definition of API variable ara::crypto::kAllowSig-**

*Syntax:* const AllowedUsageFlags kAllowRngInit = 0x0040;

*Syntax:* const AllowedUsageFlags kAllowSignature = 0x0004;

<span id="page-331-3"></span>symmetric and asymmetric algorithms).

*Syntax:* const AllowedUsageFlags kAllowVerification = 0x0008;

<span id="page-331-4"></span>symmetric and asymmetric algorithms).

*Description:* The key/seed can be used for digital signature or MAC/HMAC verification (applicable to

<span id="page-331-0"></span>**[SWS\_CRYPT\_10102]**{DRAFT} **Definition of API variable ara::crypto::CryptoOb-**

*Description:* Sequential value of a steady timer or simple counter, representing version of correspondent

332 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

*Description:* The key/seed can be used for digital signature or MAC/HMAC production (applicable to

<span id="page-331-2"></span>**[SWS\_CRYPT\_13104]**{DRAFT} **Definition of API variable ara::crypto::kAllowVeri-**

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/base\_id\_types.h"

*Header file:* #include "ara/crypto/common/crypto\_object\_uid.h"

*Syntax:* std::uint64\_t mVersionStamp = 0u;

Crypto Object.

*Scope:* [struct ara::crypto::CryptoObjectUid](#page-297-4)

*Description:* The seed or symmetric key can be used for seeding of a RandomGeneratorCtx.

*Type:* const AllowedUsageFlags

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02111\)](#page-22-4)*

**jectUid::mVersionStamp** d

*Kind:* variable

c*[\(RS\\_CRYPTO\\_02006\)](#page-20-5)*

*Symbol:* mVersionStamp *Type:* std::uint64\_t

*Scope:* namespace ara::crypto *Symbol:* kAllowVerification

*Type:* const AllowedUsageFlags

*Scope:* namespace ara::crypto *Symbol:* kAllowSignature

*Type:* const AllowedUsageFlags

**nature** d

**fication** d

<span id="page-332-2"></span>**[SWS\_CRYPT\_30002]**{DRAFT} **Definition of API variable ara::crypto::Secure**

<span id="page-332-3"></span>**[SWS\_CRYPT\_30003]**{DRAFT} **Definition of API variable ara::crypto::Secure**

<span id="page-332-0"></span>**[SWS\_CRYPT\_10750]**{DRAFT} **Definition of API variable**

<span id="page-332-1"></span>**[SWS\_CRYPT\_10752]**{DRAFT} **Definition of API variable**

333 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Counter::mLSQW** d

*Kind:* variable

*Symbol:* mLSQW *Type:* std::uint64\_t

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

**Counter::mMSQW** d

*Kind:* variable

*Symbol:* mMSQW *Type:* std::uint64\_t

c*[\(RS\\_CRYPTO\\_02401\)](#page-27-1)*

*Kind:* variable

*Kind:* variable

*Symbol:* kFormatDefault *Type:* const FormatId

*Header file:* #include "ara/crypto/common/entry\_point.h"

*Header file:* #include "ara/crypto/common/entry\_point.h"

*Scope:* [struct ara::crypto::SecureCounter](#page-300-6)

**ara::crypto::Serializable::kFormatDefault** d

*Scope:* [class ara::crypto::Serializable](#page-303-3)

*Description:* Default serialization format.

*Scope:* [class ara::crypto::Serializable](#page-303-3)

*Symbol:* kFormatDerEncoded *Type:* const FormatId

c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02302\)](#page-24-4)*

**ara::crypto::Serializable::kFormatDerEncoded** d

*Header file:* #include "ara/crypto/common/serializable.h"

*Description:* Export DER-encoded value of an object.

c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Syntax:* static const FormatId kFormatDerEncoded = 2;

*Header file:* #include "ara/crypto/common/serializable.h"

*Syntax:* static const FormatId kFormatDefault = 0;

*Syntax:* std::uint64\_t mMSQW; *Description:* most significant 64 bits

*Scope:* [struct ara::crypto::SecureCounter](#page-300-6)

*Syntax:* std::uint64\_t mLSQW; *Description:* least significant 64 bits

<span id="page-333-1"></span>**[SWS\_CRYPT\_10753]**{DRAFT} **Definition of API variable**

<span id="page-333-0"></span>**[SWS\_CRYPT\_10751]**{DRAFT} **Definition of API variable**

<span id="page-333-2"></span>**[SWS\_CRYPT\_10412]**{DRAFT} **Definition of API variable ara::crypto::Uuid::m**

<span id="page-333-3"></span>**[SWS\_CRYPT\_10413]**{DRAFT} **Definition of API variable ara::crypto::Uuid::m**

334 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**ara::crypto::Serializable::kFormatPemEncoded** d

*Header file:* #include "ara/crypto/common/serializable.h"

*Description:* Export PEM-encoded value of an object.

**ara::crypto::Serializable::kFormatRawValueOnly** d

*Header file:* #include "ara/crypto/common/serializable.h"

*Scope:* [class ara::crypto::Serializable](#page-303-3) *Symbol:* kFormatRawValueOnly *Type:* const FormatId

*Description:* Export only raw value of an object.

c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Header file:* #include "ara/crypto/common/uuid.h"

*Syntax:* std::uint64\_t mQwordLs = 0u;

*Header file:* #include "ara/crypto/common/uuid.h"

*Syntax:* std::uint64\_t mQwordMs = 0u;

*Scope:* [struct ara::crypto::Uuid](#page-301-3)

*Description:* Most significant QWORD.

*Scope:* [struct ara::crypto::Uuid](#page-301-3)

*Description:* Less significant QWORD.

c*[\(RS\\_CRYPTO\\_02004,](#page-18-1) [RS\\_CRYPTO\\_02302\)](#page-24-4)*

*Syntax:* static const FormatId kFormatPemEncoded = 3;

*Syntax:* static const FormatId kFormatRawValueOnly = 1;

*Scope:* [class ara::crypto::Serializable](#page-303-3) *Symbol:* kFormatPemEncoded *Type:* const FormatId

*Kind:* variable

*Kind:* variable

*Kind:* variable

*Symbol:* mQwordLs *Type:* std::uint64\_t

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

*Kind:* variable

*Symbol:* mQwordMs *Type:* std::uint64\_t

c*[\(RS\\_CRYPTO\\_02005\)](#page-19-0)*

**QwordLs** d

**QwordMs** d

<span id="page-334-0"></span>**9 Service Interfaces**

No content defined.

<span id="page-334-1"></span>**9.1 Type definitions**

No types are defined for service interfaces.

<span id="page-334-2"></span>**9.2 Provided Service Interfaces**

<span id="page-334-3"></span>**9.3 Required Service Interfaces**

335 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

No service interfaces are provided.

No service interfaces are required.

<span id="page-334-4"></span>**9.4 Application Errors**

No application errors are defined.

of the CryptoCertificateSlot by Find() interfaces of the

of the CryptoCertificateSlot by Find() interfaces of the

write-access to the CryptoCertificate (true) or only

<span id="page-335-0"></span>**A Mentioned Manifest Elements**

Chapter is generated.

*Class* **CryptoCertificate**

directly in the scope of describing specific meta-model semantics.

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

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

isPrivate Boolean 0..1 attr This attribute controls the possibility to access the content

<span id="page-335-2"></span><span id="page-335-1"></span>**Table A.1: CryptoCertificate**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

isPrivate Boolean 0..1 attr This attribute controls the possibility to access the content

**Table A.2: CryptoCertificateInterface**

336 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

writeAccess Boolean 0..1 attr This attribute defines whether the application has

X509 Provider.

*CryptoInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-339-2)*, *Referrable*

X509 Provider.

read-access (false). **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Class* **CryptoCertificateToCryptoKeySlotMapping**

*Aggregated by* CryptoModuleInstantiation.certificateToKeySlotMapping *Attribute Type Mult. Kind Note*

**Tags:** atp.ManifestKind=MachineManifest *Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

slotType CryptoKeySlotType Enum

<span id="page-336-1"></span>Certificate.

*Base ARObject*

*Class* **CryptoKeySlot**

*Aggregated by* [CryptoProvider](#page-338-0)[.keySlot](#page-338-3)

crypto Certificate

allocateShadow

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

Copy

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a mapping between a CryptoKeySlot and a Crypto

cryptoKeySlot [CryptoKeySlot](#page-336-0) 0..2 ref This reference represents the mapped cryptoKeySlot. **Table A.3: CryptoCertificateToCryptoKeySlotMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

<span id="page-336-0"></span>[CryptoCertificate](#page-335-2) 0..1 ref This reference represents the mapped cryptoCertificate.

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

**Table A.4: CryptoKeySlot**

337 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

provided and larger then 0. **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:** atp.Status=candidate

Type and cryptoAlgId.

**Tags:** atp.Status=candidate

contains "Undefined" then mSlotCapacity must be

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

*Class* **CryptoKeySlotInterface**

<span id="page-337-0"></span>**Tags:**

*Aggregated by* ARPackage.element

allocateShadow

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

Copy

atp.Status=candidate

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

slotType CryptoKeySlotType Enum

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CryptoDesign *Note* This meta-class provides the ability to define a PortInterface for Crypto Key Slots.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

*CryptoInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-339-2)*, *Referrable*

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

**Tags:** atp.Status=candidate

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

0..1 attr This attribute defines whether the keySlot is exclusively

**Tags:** atp.Status=candidate

contains "Undefined" then mSlotCapacity must be

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

**Tags:** atp.Status=candidate

provided and larger then 0 **Tags:** atp.Status=candidate

**Tags:** atp.Status=candidate

0..1 aggr Restricts how this keySlot may be used **Tags:** atp.Status=candidate

> Type and cryptoAlgId. **Tags:** atp.Status=candidate

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

**Table A.5: CryptoKeySlotInterface**

338 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

atp.recommendedPackage=CryptoInterfaces

<span id="page-338-2"></span>**InstanceRef implemented by:** RPortPrototypeIn

ExecutableInstanceRef

for the mapping.

Documentation 0..1 ref Documentation of the CryptoProvider that describes the

*CryptoInterface*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-339-2)*, *Referrable*

implemented cryptographic primitives.

**Tags:** atp.Splitkey=keySlot.shortName

allocated by the CryptoProvider. **Stereotypes:** atpSplitable

*Class* **CryptoKeySlotToPortPrototypeMapping**

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *Referrable*

*Attribute Type Mult. Kind Note*

*Aggregated by* CryptoModuleInstantiation.cryptoProvider

*Class* **CryptoProviderInterface**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=candidate

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* ARPackage.element

*Class* **CryptoProvider**

cryptoProvider Documentation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

**Tags:** atp.recommendedPackage=CryptoKeySlotToPortPrototypeMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

keySlot [CryptoKeySlot](#page-336-0) 0..1 ref This reference represents the mapped CryptoKeySlot. portPrototype [RPortPrototype](#page-341-0) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-340-0) 0..1 ref This reference represents the process required as context

<span id="page-338-0"></span>**Table A.6: CryptoKeySlotToPortPrototypeMapping**

*Note* CryptoProvider implements cryptographic primitives (algorithms) supported by the stack. Implementation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

<span id="page-338-3"></span>keySlot [CryptoKeySlot](#page-336-0) \* aggr This aggregation represents the key slots that are

<span id="page-338-1"></span>**Table A.7: CryptoProvider**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table A.8: CryptoProviderInterface**

339 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

of this component may be software or hardware based (HSM/TPM).

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CryptoDesign *Note* This meta-class provides the ability to define a PortInterface for a CryptoProvider.

atp.recommendedPackage=CryptoInterfaces

to a given PortPrototype that is typed by a CryptoKeySlotInterface.

*Note* This meta-class represents the ability to define a mapping between a CryptoKeySlot on deployment level

<span id="page-339-0"></span>**InstanceRef implemented by:** RPortPrototypeIn

ExecutableInstanceRef

0..1 attr This attribute represents a description of the family of

0..1 attr This attribute can be used to provide information about the format used to create the certificate

0..1 ref The reference identifies the next higher certificate in the

the certificate identified by the SNI.

maximum length of the certificate in bytes.

crypto algorithm used to generate public key and signature of the cryptographic certificate.

hosts multiple servers (on the same port), each of them

If the client sends the SNI to the Server in the client hello, the server looks the SNI up in its certificate list and uses

for the mapping.

*Class* **CryptoProviderToPortPrototypeMapping**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate::SecureCommunication *Note* This meta-class represents the ability to model a cryptographic certificate. **Tags:** atp.recommendedPackage=CryptoServiceCertificates

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Attribute Type Mult. Kind Note*

AlgorithmFamilyEnum

*Aggregated by* ARPackage.element

*Class* **CryptoServiceCertificate**

*Aggregated by* ARPackage.element

format CryptoCertificateFormat Enum

*Class PortInterface* (abstract)

[CryptoService](#page-339-1) [Certificate](#page-339-1)

algorithmFamily CryptoCertificate

maximum Length

nextHigher Certificate

serverName Identification

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

**Tags:** atp.recommendedPackage=CryptoProviderToPortPrototypeMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDeploymentElement*, *UploadablePackageElement*

cryptoProvider [CryptoProvider](#page-338-0) 0..1 ref This reference represents the mapped cryptoProvider. portPrototype [RPortPrototype](#page-341-0) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-340-0) 0..1 ref This reference represents the process required as context

<span id="page-339-1"></span>**Table A.9: CryptoProviderToPortPrototypeMapping**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *Referrable*, *UploadableDesignElement*, *UploadablePackageElement*

PositiveInteger 0..1 attr This attribute represents the ability to define the

<span id="page-339-2"></span>**Table A.10: CryptoServiceCertificate**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *Referrable*

5

340 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

certificate chain.

using a different certificate.

String 0..1 attr Server Name Indication (SNI) is needed if the IP address

to a given PortPrototype that is typed by a CryptoProviderInterface.

*Note* This meta-class represents the ability to define a mapping between a CryptoProvider on deployment level

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

4

**Table A.11: PortInterface**

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, NetworkManagementPortInterface, *Persistency Interface*, *PlatformHealthManagementInterface*, ServiceInterface, *StateManagementPortInterface*,

SymbolProps \* aggr This represents the SymbolProps used for the definition

*MultilanguageReferrable*, *PackageableElement*, *Referrable*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

that can be reported by the Process. **Stereotypes:** atpSplitable; atpUriDef

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

*Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

*Class PortInterface* (abstract)

*Aggregated by* ARPackage.element

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

namespace (ordered)

TriggerInterface

*PackageElement*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

*Aggregated by* ARPackage.element

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-340-0"></span>**Tags:** atp.recommendedPackage=Processes

*Note* This meta-class provides information required to execute the referenced Executable.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

**Table A.12: Process**

341 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

executable Executable \* ref Reference to executable that is executed in the process.

*Class* **RPortPrototype**

required Interface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-341-0"></span>*MultilanguageReferrable*, *PortPrototype*, *Referrable*

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

[PortInterface](#page-339-2) 0..1 tref The interface that this port requires.

**Table A.13: RPortPrototype**

342 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

**Stereotypes:** isOfType

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

<span id="page-342-0"></span>**B Interfaces to other Functional Clusters (informative)**

AUTOSAR decided not to standardize interfaces which are exclusively used between [Functional Clusters](#page-8-0) (on platform-level only), to allow efficient implementations,

This chapter provides informative guidelines how the interaction between [Functional](#page-8-0) [Clusters](#page-8-0) looks like, by clustering the relevant requirements of this document to describe Inter-Functional Cluster (IFC) interfaces. In addition, the standardized public interfaces which are accessible by user space applications (see chapters [8](#page-102-0) and [9\)](#page-334-0) can

The goal is to provide a clear understanding of [Functional Cluster](#page-8-0) boundaries and interaction, without specifying syntactical details. This ensures compatibility between documents specifying different [Functional Clusters](#page-8-0) and supports parallel implementation of different [Functional Clusters](#page-8-0). Details of the interfaces are up to the platform provider. Additional interfaces, parameters and return values can be

343 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

which might depend e.g. on the used Operating System.

also be used for interaction between [Functional Clusters](#page-8-0).

<span id="page-342-1"></span>**B.1 Overview**

added.

<span id="page-342-2"></span>**B.2 Interface Tables**

No content defined.

<span id="page-343-0"></span>**C Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R23-11**

<span id="page-343-2"></span>**C.1.1 Added Specification Items in R23-11**

[CRYPT\\_41016\]](#page-241-2) [\[SWS\\_CRYPT\\_41017\]](#page-127-2) [\[SWS\\_CRYPT\\_41018\]](#page-128-0)

<span id="page-343-3"></span>**C.1.2 Changed Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-343-1"></span>**C.1 Traceable item history of this document according to**

[\[SWS\\_CRYPT\\_19952\]](#page-304-2) [\[SWS\\_CRYPT\\_40986\]](#page-55-3) [\[SWS\\_CRYPT\\_40987\]](#page-177-1) [\[SWS\\_-](#page-46-4) [CRYPT\\_40988\]](#page-46-4) [\[SWS\\_CRYPT\\_40989\]](#page-46-5) [\[SWS\\_CRYPT\\_40990\]](#page-46-6) [\[SWS\\_CRYPT\\_40991\]](#page-330-3) [\[SWS\\_CRYPT\\_40992\]](#page-97-1) [\[SWS\\_CRYPT\\_40993\]](#page-97-2) [\[SWS\\_CRYPT\\_40994\]](#page-97-3) [\[SWS\\_-](#page-313-2) [CRYPT\\_40995\]](#page-313-2) [\[SWS\\_CRYPT\\_40996\]](#page-314-0) [\[SWS\\_CRYPT\\_40997\]](#page-321-2) [\[SWS\\_CRYPT\\_40998\]](#page-321-3) [\[SWS\\_CRYPT\\_40999\]](#page-322-3) [\[SWS\\_CRYPT\\_41000\]](#page-323-0) [\[SWS\\_CRYPT\\_41001\]](#page-126-0) [\[SWS\\_-](#page-126-1) [CRYPT\\_41002\]](#page-126-1) [\[SWS\\_CRYPT\\_41003\]](#page-121-1) [\[SWS\\_CRYPT\\_41004\]](#page-121-2) [\[SWS\\_CRYPT\\_41005\]](#page-150-0) [\[SWS\\_CRYPT\\_41006\]](#page-150-1) [\[SWS\\_CRYPT\\_41007\]](#page-158-2) [\[SWS\\_CRYPT\\_41008\]](#page-159-1) [\[SWS\\_-](#page-233-2) [CRYPT\\_41009\]](#page-233-2) [\[SWS\\_CRYPT\\_41010\]](#page-234-2) [\[SWS\\_CRYPT\\_41011\]](#page-238-0) [\[SWS\\_CRYPT\\_41012\]](#page-238-1) [\[SWS\\_CRYPT\\_41013\]](#page-278-2) [\[SWS\\_CRYPT\\_41014\]](#page-278-3) [\[SWS\\_CRYPT\\_41015\]](#page-241-1) [\[SWS\\_-](#page-241-2)

[\[SWS\\_CRYPT\\_01207\]](#page-54-3) [\[SWS\\_CRYPT\\_01211\]](#page-56-2) [\[SWS\\_CRYPT\\_01502\]](#page-56-1) [\[SWS\\_-](#page-57-3) [CRYPT\\_01503\]](#page-57-3) [\[SWS\\_CRYPT\\_01659\]](#page-59-1) [\[SWS\\_CRYPT\\_01807\]](#page-63-2) [\[SWS\\_CRYPT\\_02122\]](#page-64-4) [\[SWS\\_CRYPT\\_04204\]](#page-82-0) [\[SWS\\_CRYPT\\_10000\]](#page-85-2) [\[SWS\\_CRYPT\\_10003\]](#page-38-3) [\[SWS\\_-](#page-86-1) [CRYPT\\_10005\]](#page-86-1) [\[SWS\\_CRYPT\\_10099\]](#page-298-1) [\[SWS\\_CRYPT\\_10114\]](#page-308-1) [\[SWS\\_CRYPT\\_10305\]](#page-85-1) [\[SWS\\_CRYPT\\_10306\]](#page-85-3) [\[SWS\\_CRYPT\\_10811\]](#page-310-0) [\[SWS\\_CRYPT\\_20721\]](#page-142-0) [\[SWS\\_-](#page-141-0) [CRYPT\\_20722\]](#page-141-0) [\[SWS\\_CRYPT\\_20723\]](#page-142-1) [\[SWS\\_CRYPT\\_20730\]](#page-145-0) [\[SWS\\_CRYPT\\_21115\]](#page-159-0) [\[SWS\\_CRYPT\\_21116\]](#page-160-0) [\[SWS\\_CRYPT\\_21519\]](#page-171-1) [\[SWS\\_CRYPT\\_21523\]](#page-173-1) [\[SWS\\_-](#page-177-0) [CRYPT\\_22115\]](#page-177-0) [\[SWS\\_CRYPT\\_22116\]](#page-178-1) [\[SWS\\_CRYPT\\_22118\]](#page-179-0) [\[SWS\\_CRYPT\\_22215\]](#page-183-1) [\[SWS\\_CRYPT\\_22911\]](#page-187-0) [\[SWS\\_CRYPT\\_22912\]](#page-187-1) [\[SWS\\_CRYPT\\_22913\]](#page-188-0) [\[SWS\\_-](#page-185-2) [CRYPT\\_22914\]](#page-185-2) [\[SWS\\_CRYPT\\_23215\]](#page-192-0) [\[SWS\\_CRYPT\\_23618\]](#page-199-0) [\[SWS\\_CRYPT\\_23623\]](#page-204-0) [\[SWS\\_CRYPT\\_23710\]](#page-208-0) [\[SWS\\_CRYPT\\_23911\]](#page-115-0) [\[SWS\\_CRYPT\\_24018\]](#page-210-0) [\[SWS\\_-](#page-305-0) [CRYPT\\_30099\]](#page-305-0) [\[SWS\\_CRYPT\\_30202\]](#page-313-0) [\[SWS\\_CRYPT\\_30203\]](#page-313-1) [\[SWS\\_CRYPT\\_30204\]](#page-320-1) [\[SWS\\_CRYPT\\_30205\]](#page-321-1) [\[SWS\\_CRYPT\\_30206\]](#page-322-1) [\[SWS\\_CRYPT\\_30207\]](#page-322-2) [\[SWS\\_-](#page-125-2) [CRYPT\\_30208\]](#page-125-2) [\[SWS\\_CRYPT\\_30209\]](#page-125-1) [\[SWS\\_CRYPT\\_30212\]](#page-127-0) [\[SWS\\_CRYPT\\_30213\]](#page-127-1) [\[SWS\\_CRYPT\\_30214\]](#page-120-0) [\[SWS\\_CRYPT\\_30215\]](#page-121-0) [\[SWS\\_CRYPT\\_30216\]](#page-149-0) [\[SWS\\_-](#page-149-1) [CRYPT\\_30217\]](#page-149-1) [\[SWS\\_CRYPT\\_30218\]](#page-158-0) [\[SWS\\_CRYPT\\_30219\]](#page-158-1) [\[SWS\\_CRYPT\\_30220\]](#page-233-0) [\[SWS\\_CRYPT\\_30221\]](#page-233-1) [\[SWS\\_CRYPT\\_30222\]](#page-237-1) [\[SWS\\_CRYPT\\_30223\]](#page-237-2) [\[SWS\\_-](#page-240-2) [CRYPT\\_30224\]](#page-240-2) [\[SWS\\_CRYPT\\_30225\]](#page-241-0) [\[SWS\\_CRYPT\\_30226\]](#page-278-0) [\[SWS\\_CRYPT\\_30227\]](#page-278-1)

344 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[\[SWS\\_CRYPT\\_40099\]](#page-305-2) [\[SWS\\_CRYPT\\_40203\]](#page-285-2) [\[SWS\\_CRYPT\\_40216\]](#page-257-1) [\[SWS\\_-](#page-255-1) [CRYPT\\_40217\]](#page-255-1) [\[SWS\\_CRYPT\\_40218\]](#page-257-2) [\[SWS\\_CRYPT\\_40600\]](#page-251-1) [\[SWS\\_CRYPT\\_40614\]](#page-274-0) [\[SWS\\_CRYPT\\_40616\]](#page-273-0) [\[SWS\\_CRYPT\\_40617\]](#page-274-1) [\[SWS\\_CRYPT\\_40618\]](#page-276-0) [\[SWS\\_-](#page-276-1) [CRYPT\\_40619\]](#page-276-1) [\[SWS\\_CRYPT\\_40620\]](#page-272-0) [\[SWS\\_CRYPT\\_40621\]](#page-272-1) [\[SWS\\_CRYPT\\_40622\]](#page-275-0) [\[SWS\\_CRYPT\\_40628\]](#page-275-1) [\[SWS\\_CRYPT\\_40629\]](#page-265-1) [\[SWS\\_CRYPT\\_40630\]](#page-266-0) [\[SWS\\_-](#page-48-4)

[SWS\_CRYPT\_00622] [SWS\_CRYPT\_10042] [SWS\_CRYPT\_10300] [SWS\_- CRYPT\_10301] [SWS\_CRYPT\_10303] [SWS\_CRYPT\_10304] [SWS\_CRYPT\_10712] [SWS\_CRYPT\_20813] [SWS\_CRYPT\_21013] [SWS\_CRYPT\_21117] [SWS\_- CRYPT\_22117] [SWS\_CRYPT\_22216] [SWS\_CRYPT\_22713] [SWS\_CRYPT\_23216] [SWS\_CRYPT\_23514] [SWS\_CRYPT\_23617] [SWS\_CRYPT\_23619] [SWS\_- CRYPT\_23717] [SWS\_CRYPT\_24017] [SWS\_CRYPT\_40212] [SWS\_CRYPT\_40219] [SWS\_CRYPT\_40221] [SWS\_CRYPT\_40602] [SWS\_CRYPT\_40603] [SWS\_- CRYPT\_40624] [SWS\_CRYPT\_40625] [SWS\_CRYPT\_40637] [SWS\_CRYPT\_40638]

345 of 345 Document ID 883: AUTOSAR\_AP\_SWS\_Cryptography

[CRYPT\\_40944\]](#page-48-4) [\[SWS\\_CRYPT\\_40945\]](#page-49-0) [\[SWS\\_CRYPT\\_40962\]](#page-44-0)

<span id="page-344-0"></span>**C.1.3 Deleted Specification Items in R23-11**

[SWS\_CRYPT\_40639]