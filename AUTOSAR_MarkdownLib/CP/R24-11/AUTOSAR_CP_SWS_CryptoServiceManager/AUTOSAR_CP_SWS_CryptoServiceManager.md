• Add configuration, cryptographic primitives and schemes for AES

• Add CRYPTO\_E\_KEY\_EMPTY error for

CsmJobRandomSeed service interface

• Add CRYPTO\_E\_CUSTOM\_ERROR error for reporting custom processing

• Remove inconsistency in parameter types and const type modifier

KeyWrap and KeyUnwrap [Csm\\_JobKeyWrap\(\)](#page-74-0) [Csm\\_JobKeyUnwrap\(\)](#page-75-0)

[Csm\\_RandomSeed\(\)](#page-65-0) and

• Add AES Key Wrap support

• Remove key location check in

failure

• Editorial changes

[Csm\\_KeyCopy\(\)](#page-62-0)

• Editorial changes

5

1 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Document Title** Specification of Crypto Service Manager

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 402

• New Feature: Addition of the [CsmCustom](#page-117-0) service for vendor customized security services.

[CsmCustom](#page-117-0) services)

• Harmonize definition of

CryptoDrv and Csm

• Editorial changes

crypto stack

• Editorial changes

[KeySetInvalid](#page-90-1)

• Support of Multicore

• Editorial changes

names.

5

2 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

• Removal of certificate functionality (moved to KeyM and replaced by

CRYPTO\_ALGOMODE between

• Added key format description in CSM/Crypto Driver for SHE-keys

• Added Clarification on seeding and generation of random numbers in the

• removed superfluous parameter keyId in CsmJobXXX interface operations

• New feature: Save and Restore Context

for running crypto operation

• Updated Algorithm Families

• New feature: [KeyGetStatus](#page-90-0) and

• Removing inconsistency in parameter

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

• Bringing return values of all services and

• added functionality and description of

• Changed Document Status from Final to

• Callback notification modified

interfaces to one line

elliptic curves

• Editorial changes

• Client-Server-Interfaces Csm<Service>\_{Config}

• corrected CS interfaces

• removal of references to CryptoAbstractionLibrary

• Error fixing and consistency

• Introduced crypto job concept

and Crypto Driver (Crypto)

• Changed return type from

• Error fixing and consistency

API functions

improvements

5

3 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

interfaces

• Introduced key management concept

• Removed Cry\_XXX functions from the Csm and introduced two new layers in the crypto stack: Crypto Interface (CryIf)

[Csm\\_ReturnType](#page-37-0) to Std\_Types in all

• Debugging support marked as obsolete

• Added detailed description of RTE

• Added definition for asymmetric key

published

formats

improvements

• Editorial changes

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

• Obsolete configuration elements

• Error fixing and consistency

• Error fixing and consistency

• Error fixing and consistency

• Removed chapter(s) on change

compression/decompression added

• Services for key update added (Concept

• Services for symmetric key generation added (Concept 'CSM extension')

• Service state machine changed to cope with terminated users by releasing of

4

removed

improvements

• Editorial changes

improvements

• Editorial changes

improvements

• Editorial changes

documentation

'CSM extension')

locked resources

Interfaces

services

Administration • Initial release

4 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

• Production errors restructured

• Complete API specifications

• Fixed issues with AUTOSAR Port

• Complete Configuration parameters

• Add support for secure key storage

• Integration of support for key transport

• Introduction of new DET error (checking of the null pointer in getversion info).

• Services for

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-18-0) 19

[7.1 Basic Architecture Guidelines](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 General Behavior](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Normal Operation](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.1.1 Configuration](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1.2 Synchronous Job Processing](#page-23-0) . . . . . . . . . . . . . 24 [7.2.1.3 Asynchronous Job Processing](#page-23-1) . . . . . . . . . . . . 24 [7.2.2 Design Notes](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2.1 CSM module startup](#page-24-1) . . . . . . . . . . . . . . . . . . 25 [7.2.2.2 Crypto Services](#page-24-2) . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2.3 Key Management](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [7.2.2.4 Redirection of Input and/or Output of Crypto Jobs](#page-31-0) . . 32 [7.2.2.5 Job context interface](#page-32-0) . . . . . . . . . . . . . . . . . . 33

[7.3 Error Classification](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.3.1 Development Errors](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.3.2 Runtime Errors](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.3 Production Errors](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.4 Extended Production Errors](#page-34-2) . . . . . . . . . . . . . . . . . . . 35 [7.4 Error Detection](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.5 Multicore](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.6 Security Events](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[8 API specification](#page-36-0) 37

6 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[8.1 Imported types](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2 Type definitions](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3 Function definitions](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.1 General Interface](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.2 Hash Interface](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 Security Implications](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[8.3.3 MAC Interface](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.4 CipherInterface](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52

[8.3.6 Signature Interface](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.7 Random Interface](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.8 Key Management Interface](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [8.3.8.1 Key Setting Interface](#page-58-0) . . . . . . . . . . . . . . . . . . 59 [8.3.8.2 Key Status Interface](#page-60-0) . . . . . . . . . . . . . . . . . . 61 [8.3.8.3 Key Extraction Interface](#page-60-1) . . . . . . . . . . . . . . . . 61 [8.3.8.4 Key Copying Interface](#page-61-0) . . . . . . . . . . . . . . . . . 62 [8.3.8.5 Key Generation Interface](#page-65-1) . . . . . . . . . . . . . . . 66 [8.3.8.6 Key Derivation Interface](#page-67-0) . . . . . . . . . . . . . . . . 68 [8.3.8.7 Key Exchange Interface](#page-68-0) . . . . . . . . . . . . . . . . 69 [8.3.9 Cryptographic Primitives and Schemes](#page-70-0) . . . . . . . . . . . . 71 [8.3.10 Context Save and Restore](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [8.3.11 Job Cancellation Interface](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 [8.3.12 Custom Interface](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.3.12.1 Custom Service Interface](#page-79-1) . . . . . . . . . . . . . . . 80 [8.3.12.2 Custom Sync Interface](#page-80-0) . . . . . . . . . . . . . . . . . 81

[face](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[8.3.5 Authenticated Encryption with Associated Data \(AEAD\) Inter-](#page-52-0)

[8.4 Callback notifications](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.5 Scheduled functions](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.6 Expected interfaces](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.1 Mandatory interfaces](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.2 Optional interfaces](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.6.3 Configurable interfaces](#page-83-1) . . . . . . . . . . . . . . . . . . . . . 84 [8.7 Service Interfaces](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.7.1 Client-Server-Interfaces](#page-85-0) . . . . . . . . . . . . . . . . . . . . . 86 [8.7.2 Client-Server Interfaces \(DATA\\_REFERENCES\)](#page-103-0) . . . . . . . 104 [8.7.3 Client-Server-Interfaces \(Key Management\)](#page-119-0) . . . . . . . . . . 120 [8.7.4 Client-Server-Interfaces \(Context Service\)](#page-129-0) . . . . . . . . . . 130 [8.7.5 Client-Server-Interface Callbacks](#page-130-0) . . . . . . . . . . . . . . . 131 [8.7.6 Implementation Data Types](#page-130-1) . . . . . . . . . . . . . . . . . . . 131 [8.7.7 Ports](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143

[9 Sequence diagrams](#page-145-0) 146

[10 Configuration specification](#page-147-0) 148

7 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[9.1 Asynchronous Calls](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [9.2 Synchronous Calls](#page-145-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146

[10.1 How to read this chapter](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [10.2 Containers and configuration parameters](#page-147-2) . . . . . . . . . . . . . . . . . 148 [10.2.1 Csm](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [10.2.2 CsmGeneral](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2.3 CsmMainFunction](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.2.4 CsmJobs](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154 [10.2.5 CsmJob](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 155

[10.2.6 CsmKeys](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [10.2.7 CsmKey](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [10.2.8 CsmQueues](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [10.2.9 CsmQueue](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.2.10 CsmInOutRedirections](#page-165-0) . . . . . . . . . . . . . . . . . . . . . 166 [10.2.11 CsmInOutRedirection](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . 167 [10.2.12 CsmPrimitives](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 173 [10.2.13 CsmHash](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [10.2.14 CsmHashConfig](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . 176 [10.2.15 CsmMacGenerate](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . 182 [10.2.16 CsmMacGenerateConfig](#page-182-0) . . . . . . . . . . . . . . . . . . . . 183 [10.2.17 CsmMacVerify](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 190 [10.2.18 CsmMacVerifyConfig](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . 191 [10.2.19 CsmEncrypt](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 198 [10.2.20 CsmEncryptConfig](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . 200 [10.2.21 CsmDecrypt](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 207 [10.2.22 CsmDecryptConfig](#page-209-0) . . . . . . . . . . . . . . . . . . . . . . . 210 [10.2.23 CsmAEADEncrypt](#page-215-0) . . . . . . . . . . . . . . . . . . . . . . . . 216 [10.2.24 CsmAEADEncryptConfig](#page-217-0) . . . . . . . . . . . . . . . . . . . . 218 [10.2.25 CsmAEADDecrypt](#page-225-0) . . . . . . . . . . . . . . . . . . . . . . . . 226 [10.2.26 CsmAEADDecryptConfig](#page-227-0) . . . . . . . . . . . . . . . . . . . . 228 [10.2.27 CsmSignatureGenerate](#page-235-0) . . . . . . . . . . . . . . . . . . . . . 236 [10.2.28 CsmSignatureGenerateConfig](#page-237-0) . . . . . . . . . . . . . . . . . 238 [10.2.29 CsmSignatureVerify](#page-243-0) . . . . . . . . . . . . . . . . . . . . . . . 244 [10.2.30 CsmSignatureVerifyConfig](#page-244-0) . . . . . . . . . . . . . . . . . . . 245 [10.2.31 CsmRandomGenerate](#page-251-0) . . . . . . . . . . . . . . . . . . . . . 252 [10.2.32 CsmRandomGenerateConfig](#page-253-0) . . . . . . . . . . . . . . . . . . 254 [10.2.33 CsmCustom](#page-258-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 259 [10.2.34 CsmCustomConfig](#page-259-0) . . . . . . . . . . . . . . . . . . . . . . . . 260 [10.2.35 CsmJobKeySetValid](#page-266-0) . . . . . . . . . . . . . . . . . . . . . . . 267 [10.2.36 CsmJobKeySetValidConfig](#page-267-0) . . . . . . . . . . . . . . . . . . . 268 [10.2.37 CsmJobKeySetInvalid](#page-271-0) . . . . . . . . . . . . . . . . . . . . . . 272 [10.2.38 CsmJobKeySetInvalidConfig](#page-272-0) . . . . . . . . . . . . . . . . . . 273 [10.2.39 CsmJobRandomSeed](#page-276-0) . . . . . . . . . . . . . . . . . . . . . . 277 [10.2.40 CsmJobRandomSeedConfig](#page-279-0) . . . . . . . . . . . . . . . . . . 280 [10.2.41 CsmJobKeyDerive](#page-284-0) . . . . . . . . . . . . . . . . . . . . . . . . 285 [10.2.42 CsmJobKeyDeriveConfig](#page-286-0) . . . . . . . . . . . . . . . . . . . . 287 [10.2.43 CsmJobKeyGenerate](#page-291-0) . . . . . . . . . . . . . . . . . . . . . . 292 [10.2.44 CsmJobKeyGenerateConfig](#page-292-0) . . . . . . . . . . . . . . . . . . 293 [10.2.45 CsmJobKeyExchangeCalcPubVal](#page-296-0) . . . . . . . . . . . . . . . 297 [10.2.46 CsmJobKeyExchangeCalcPubValConfig](#page-297-0) . . . . . . . . . . . 298 [10.2.47 CsmJobKeyExchangeCalcSecret](#page-301-0) . . . . . . . . . . . . . . . 302 [10.2.48 CsmJobKeyExchangeCalcSecretConfig](#page-302-0) . . . . . . . . . . . . 303 [10.2.49 CsmCallbacks](#page-305-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 306 [10.2.50 CsmCallback](#page-306-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 307 [10.2.51 CsmJobKeyWrap](#page-308-0) . . . . . . . . . . . . . . . . . . . . . . . . 309

8 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[10.2.52 CsmJobKeyWrapConfig](#page-309-0) . . . . . . . . . . . . . . . . . . . . . 310 [10.2.53 CsmJobKeyUnwrap](#page-313-0) . . . . . . . . . . . . . . . . . . . . . . . 314 [10.2.54 CsmJobKeyUnwrapConfig](#page-314-0) . . . . . . . . . . . . . . . . . . . 315 [10.3 Published Information](#page-318-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 319

9 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-9-0"></span>**1 Introduction and functional overview**

sented in the CSM Requirements Specification [\[1\]](#page-12-3).

asynchronous processing of the CSM services.

layers to access these functionalities.

tunity for future extensions.

This specification specifies the functionality, API and the configuration of the software module Crypto Service Manager (CSM) to satisfy the top-level requirements repre-

The CSM shall provide synchronous or asynchronous services to enable a unique access to basic cryptographic functionalities for all software modules. The CSM shall provide an abstraction layer, which offers a standardized interface to higher software

The functionality required by a software module can be different to the functionality required by other software modules. For this reason, there shall be the possibility to configure and initialize the services provided by the CSM individually for each software module. This configuration comprises as well the selection of synchronous or

The construction of the CSM module follows a generic approach. Wherever a detailed specification of structures and interfaces would limit the scope of the usability of the CSM, interfaces and structures are defined in a generic way. This provides an oppor-

10 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

*Abbreviation / Acronym: Description:*

HW Hardware

SW Software

*Terms: Description:*

Operation

CDD Complex Device Driver CSM Crypto Service Manager CRYIF Crypto Interface [\[3\]](#page-12-5) CRYPTO Crypto Driver [\[4\]](#page-12-6) DET Default Error Tracer [\[5\]](#page-12-7) HSM Hardware Security Module

SHE Security Hardware Extension

Key A Key can be referenced by a job in the Csm.

Key Type A key type consists of refers to key elements.

AES encryption.

and a reference channel.

(e.g. ECB, CBC, etc).

specific Crypto Driver Object.

The glossary below includes acronyms and abbreviations relevant to the Crypto Ser-

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Crypto Driver Object A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object

In the Crypto Driver, the key refers a specific key type.

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for

Job A Job is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a

performed. There are three different operations:

Primitive A primitive is an instance of a configured cryptographic algorithm realized in a Crypto Driver

one Crypto Driver are independent of each other.

can be performed at the same time)

can offer different crypto primitives in hardware or software. The Crypto Driver Objects of

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive

The key types are typically pre-configured by the vendor of the Crypto Driver.

It can also be used to configure the behaviour oft he key management functions. Key elements from different keys have different memory area (both NV and RAM area).

Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithmfamily' (e.g. AES, MD5, RSA, etc.), and a 'algorithmmode'

START Operation indicates a new request of a crypto primitive, it

UPDATE Operation indicates, that the crypto primitive expect input

shall cancel all previous requests perform necessary initializations and checks if the crypto primitive can be

data. An update operation may provide intermediate

An operation of a crypto primitive declares what part of the crypto primitive shall be

processed.

results.

5

11 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

vice Manager module that are not included in the [\[2,](#page-12-4) AUTOSAR glossary].

AEAD Authenticated Encryption with Associated Data

completely and the crypto primitive can finalize the calculations. A finish operation may provide final results.

corresponding function. Usually, the caller is informed via a callback function when the job has been finished.

corresponding function. When the function returns, a result

4

corresponding bits of the operation\_mode argument. Priority The priority of a job defines the importance of it. The higher the priority (as well in value),

Service A service shall be understand as defined in the FO\_TR\_Glossary document: A service is a

12 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Indicates the kind of job processing.

configuration.

FINISH Operation indicates, that after this part all data are fed

the more immediate the job will be executed. The priority of a cryptographic job is part of the

It is also possible to perform more than one operation at once by concatenating the

Asynchronous The job is not processed immediately when calling a

Synchronous The job is processed immediately when calling a

will be available.

contract between the provider of the capability and the potential clients.

type of operation that has a published specification of interface and behavior, involving a

*Terms: Description:*

Processing

<span id="page-12-0"></span>**3 Related documentation**

<span id="page-12-3"></span>[1] Requirements on Crypto Stack

<span id="page-12-4"></span>[2] Glossary

AUTOSAR\_CP\_RS\_CryptoStack

AUTOSAR\_CP\_SWS\_CryptoInterface

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-12-8"></span>[6] General Specification of Basic Software Modules

<span id="page-12-9"></span>[7] General Requirements on Basic Software Modules

General], which is also valid for Crypto Service Manager.

quired specification for Crypto Service Manager.

<span id="page-12-10"></span>[8] IETF RFC 5639 – Elliptic Curve Cryptography (ECC) Brainpool Standard Curves

AUTOSAR provides a General Specification on Basic Software modules [\[6,](#page-12-8) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-12-11"></span>[9] IETF RFC 6637 – Elliptic Curve Cryptography (ECC) in OpenPGP, 2012

AUTOSAR\_CP\_SWS\_CryptoDriver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

and Curve Generation, 2010

<span id="page-12-2"></span>**3.2 Related specification**

<span id="page-12-7"></span>[5] Specification of Default Error Tracer

AUTOSAR\_FO\_TR\_Glossary

<span id="page-12-5"></span>[3] Specification of Crypto Interface

<span id="page-12-6"></span>[4] Specification of Crypto Driver

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

ules; access protection is not target of the CSM.

<span id="page-13-3"></span>**4.3 Security Implications**

Some type definitions of CSM start with the Prefix "CRYPTO\_" which will violate [SRS\_- BSW\_00305]. This will be harmonized in release 4.3.1. Nevertheless due to the con-

There is no user management in place, which prevents non-authorized access on any of CSM's services. This means, that if any access protection is needed such must be implemented by the application and the served (by CSM) cryptographic library mod-

14 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

straint [constr\_1050] part 1 the ports are still consider to be compatible.

<span id="page-13-1"></span>**4.1 Limitations**

n.a.

<span id="page-14-0"></span>**5 Dependencies to other modules**

mented according to the cryptographic interface specification.c

Drivers (CRYPTO) to calculate the result of a cryptographic service.c

dThe CSM shall be able to access the cryptographic interface (CRYIF), which is imple-

dThe CSM module shall use the interfaces of the CRYIF with the underlying Crypto

The incorporated cryptographic library modules or hardware extensions of the Crypto Driver provide the cryptographic routines, e.g. SHA-1, RSA, AES, Diffie-Hellman key-

15 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00082](#page-16-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00082](#page-16-0)

<span id="page-14-1"></span>**[SWS\_Csm\_00001]**

<span id="page-14-2"></span>**[SWS\_Csm\_00506]**

exchange, etc.

<span id="page-15-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[7\]](#page-12-9) and [\[1\]](#page-12-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Csm\\_00646\]](#page-47-1)

[\[SWS\\_Csm\\_00646\]](#page-47-1)

[\[SWS\\_Csm\\_00479\]](#page-82-2)

[\[SWS\\_Csm\\_00705\]](#page-47-2)

[\[SWS\\_Csm\\_00646\]](#page-47-1)

[\[SWS\\_Csm\\_00479\]](#page-82-2)

[\[SWS\\_Csm\\_01085\]](#page-37-1)

[\[SWS\\_Csm\\_00022\]](#page-21-1)

[\[SWS\\_Csm\\_00959\]](#page-60-2)

[\[SWS\\_Csm\\_00959\]](#page-60-2)

[\[SWS\\_Csm\\_01543\]](#page-57-1)

[\[SWS\\_Csm\\_00951\]](#page-30-0) [\[SWS\\_Csm\\_00953\]](#page-30-1) [\[SWS\\_Csm\\_01012\]](#page-43-0) [\[SWS\\_Csm\\_01092\]](#page-31-1)

[\[SWS\\_Csm\\_00984\]](#page-51-1) [\[SWS\\_Csm\\_00989\]](#page-52-1)

[\[SWS\\_Csm\\_00970\]](#page-81-2) [\[SWS\\_Csm\\_00971\]](#page-84-1)

[\[SWS\\_Csm\\_00970\]](#page-81-2) [\[SWS\\_Csm\\_00971\]](#page-84-1)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

function to read out the version information of a dedicated module

configuration structure as single

processing functions for read/receive and write/transmit data path

The Crypto Stack shall allow static configuration of keys used for

The Crypto Stack shall support reentrancy for all crypto services

The Crypto Stack shall conceal symmetric keys from the users of

The Crypto Stack shall conceal asymmetric private keys from the users of Crypto services

The Crypto Stack shall identify random number generation as a cryptographic primitive which can be

The Crypto Stack shall identify symmetric encryption/decryption as a cryptographic primitive which can be

5

16 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

requested to a driver

requested to a driver

<span id="page-15-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-15-5"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-15-12"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-15-13"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-15-14"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

implementation

<span id="page-15-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-6"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-15-15"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-15-3"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

cryptographic jobs

crypto services

<span id="page-15-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-15-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-15-10"></span>**[SRS\_CryptoStack\_-**

<span id="page-15-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-15-9"></span>**[SRS\_CryptoStack\_-**

<span id="page-15-8"></span>**[SRS\_CryptoStack\_-**

**00008]**

**00009]**

**00010]**

**00011]**

**00019]**

**00020]**

have parameters

[\[SWS\\_Csm\\_00984\]](#page-51-1) [\[SWS\\_Csm\\_00989\]](#page-52-1)

[\[SWS\\_Csm\\_00992\]](#page-55-0) [\[SWS\\_Csm\\_00996\]](#page-56-1)

[\[SWS\\_Csm\\_00966\]](#page-69-0) [\[SWS\\_Csm\\_00967\]](#page-70-1)

[\[SWS\\_Csm\\_00001\]](#page-14-1) [\[SWS\\_Csm\\_00032\]](#page-22-1)

[\[SWS\\_Csm\\_01089\]](#page-34-4) [\[SWS\\_Csm\\_91004\]](#page-33-2)

[\[SWS\\_Csm\\_01088\]](#page-35-2) [\[SWS\\_Csm\\_01091\]](#page-35-3)

[\[SWS\\_Csm\\_00802\]](#page-134-0) [\[SWS\\_Csm\\_00803\]](#page-134-1) [\[SWS\\_Csm\\_00902\]](#page-103-1) [\[SWS\\_Csm\\_00903\]](#page-100-0) [\[SWS\\_Csm\\_00912\]](#page-133-0) [\[SWS\\_Csm\\_00922\]](#page-137-0) [\[SWS\\_Csm\\_00923\]](#page-138-0) [\[SWS\\_Csm\\_00927\]](#page-134-2) [\[SWS\\_Csm\\_00928\]](#page-130-2) [\[SWS\\_Csm\\_00930\]](#page-140-0) [\[SWS\\_Csm\\_00934\]](#page-144-0) [\[SWS\\_Csm\\_00935\]](#page-133-1) [\[SWS\\_Csm\\_00936\]](#page-93-0) [\[SWS\\_Csm\\_00943\]](#page-101-0) [\[SWS\\_Csm\\_00946\]](#page-91-0) [\[SWS\\_Csm\\_00947\]](#page-94-0) [\[SWS\\_Csm\\_01042\]](#page-142-1) [\[SWS\\_Csm\\_01074\]](#page-138-1) [\[SWS\\_Csm\\_01075\]](#page-138-2) [\[SWS\\_Csm\\_01077\]](#page-139-0) [\[SWS\\_Csm\\_01078\]](#page-139-1) [\[SWS\\_Csm\\_01079\]](#page-140-1) [\[SWS\\_Csm\\_01083\]](#page-139-2) [\[SWS\\_Csm\\_01905\]](#page-85-1) [\[SWS\\_Csm\\_01906\]](#page-96-0) [\[SWS\\_Csm\\_01910\]](#page-97-0) [\[SWS\\_Csm\\_01915\]](#page-98-0) [\[SWS\\_Csm\\_01920\]](#page-133-2) [\[SWS\\_Csm\\_01921\]](#page-135-0) [\[SWS\\_Csm\\_01922\]](#page-135-1) [\[SWS\\_Csm\\_01923\]](#page-135-2) [\[SWS\\_Csm\\_01924\]](#page-136-0) [\[SWS\\_Csm\\_01925\]](#page-136-1) [\[SWS\\_Csm\\_01926\]](#page-137-1)

5

[\[SWS\\_Csm\\_00982\]](#page-49-1)

[\[SWS\\_Csm\\_00980\]](#page-48-1)

[\[SWS\\_Csm\\_00955\]](#page-66-0)

[\[SWS\\_Csm\\_00955\]](#page-66-0)

[\[SWS\\_Csm\\_00959\]](#page-60-2)

[\[SWS\\_Csm\\_00506\]](#page-14-2)

[\[SWS\\_Csm\\_01039\]](#page-21-2)

4

**Requirement Description Satisfied by**

be requested to a driver

requested to a driver

driver

driver

asymmetric keys

symmetric keys

mechanisms

mechanisms

selected

selected services

between error types

Default Error Tracer

The Crypto Stack shall identify asymmetric encryption/decryption as a cryptographic primitive which can

The Crypto Stack shall identify asymmetric signature generation/ verification as a cryptographic primitive which can be requested to a

The Crypto Stack shall identify MAC generation/verification as a cryptographic primitive which can be

The Crypto Stack shall identify hash calculation as a cryptographic primitive which can be requested to a

The Crypto Stack shall provide an interface for the generation of

The Crypto Stack shall provide an interface for the generation of

The Crypto Stack shall provide an interface for key exchange

The Crypto Stack shall provide an interface for key wrapping/extraction

The CSM module specification shall specify the interface and behavior of the callback function, if the

asynchronous job processing mode is

The CSM module shall use the streaming approach for some

The CSM module shall distinguish

The CSM shall provide an interface to

5

17 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

The CSM module shall report detected development errors to the

be accessible via the RTE

<span id="page-16-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-4"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-9"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-10"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-12"></span>**[SRS\_CryptoStack\_-**

**00021]**

**00022]**

**00023]**

**00024]**

**00026]**

**00027]**

**00028]**

**00029]**

**00082]**

**00084]**

**00086]**

**00087]**

**00090]**

4

[\[SWS\\_Csm\\_01927\]](#page-137-2) [\[SWS\\_Csm\\_01928\]](#page-136-2) [\[SWS\\_Csm\\_09000\]](#page-92-0) [\[SWS\\_Csm\\_91023\]](#page-142-2) [\[SWS\\_Csm\\_91045\]](#page-140-2) [\[SWS\\_Csm\\_91046\]](#page-141-0) [\[SWS\\_Csm\\_91051\]](#page-103-2) [\[SWS\\_Csm\\_91052\]](#page-105-0) [\[SWS\\_Csm\\_91053\]](#page-106-0) [\[SWS\\_Csm\\_91054\]](#page-107-0) [\[SWS\\_Csm\\_91055\]](#page-109-0) [\[SWS\\_Csm\\_91056\]](#page-110-0) [\[SWS\\_Csm\\_91057\]](#page-112-0) [\[SWS\\_Csm\\_91058\]](#page-113-0) [\[SWS\\_Csm\\_91059\]](#page-115-0) [\[SWS\\_Csm\\_91060\]](#page-116-0) [\[SWS\\_Csm\\_91062\]](#page-143-0) [\[SWS\\_Csm\\_91105\]](#page-144-1)

[\[SWS\\_Csm\\_00934\]](#page-144-0) [\[SWS\\_Csm\\_01042\]](#page-142-1) [\[SWS\\_Csm\\_91023\]](#page-142-2) [\[SWS\\_Csm\\_91062\]](#page-143-0)

[\[SWS\\_Csm\\_91043\]](#page-36-3) [\[SWS\\_Csm\\_91044\]](#page-132-0)

[\[SWS\\_Csm\\_91112\]](#page-143-1)

[\[SWS\\_Csm\\_91112\]](#page-143-1)

[\[SWS\\_Csm\\_00956\]](#page-67-1)

[\[SWS\\_Csm\\_00186\]](#page-47-3)

4

Synchronous Job Processing [\[SWS\\_Csm\\_01049\]](#page-46-1)

Asynchronous Job Processing [\[SWS\\_Csm\\_01049\]](#page-46-1)

**Table 6.1: Requirements Tracing**

18 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Requirement Description Satisfied by**

The CSM shall provide one Provide–Port for each configuration

information

symmetric keys

*Initialization functions*

<span id="page-17-3"></span>**[SWS\_BSW\_00050]** Check parameters passed to

The Crypto Driver module shall strictly separate error and status

The Crypto Stack shall provide an interface for the derivation of

<span id="page-17-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-4"></span>**[SRS\_CryptoStack\_-**

**00091]**

**00095]**

**00100]**

**00101]**

**00103]**

<span id="page-18-0"></span>**7 Functional specification**

<span id="page-18-1"></span>**7.1 Basic Architecture Guidelines**

following sections.

over the CRYIF.

<span id="page-18-2"></span>**Figure 7.1: AUTOSAR Layered View with CSM**

The starting point for the description of the design of the CSM module is the AUTOSAR Layered Software Architecture (see Figure [7.1\)](#page-18-2). The description of the CSM module architecture on the basis of the AUTOSAR layered software architecture shall help to understand the specification of interfaces and functionalities of the CSM module in the

The architecture of AUTOSAR consists of several layers which can be seen in Figure [7.1.](#page-18-2) The Service Layer is the highest layer of the Basic Software. Its task is to provide basic services for application and basic software modules, i.e. it offers the most relevant functionalities for application software and basic software modules.

CSM is a service that provides cryptography functionality, based on a crypto driver which relies on a software library or on a hardware module. Also, mixed setups with multiple crypto drivers are possible. The CSM accesses the different CryptoDrivers

The CSM, as a service layer, provides the interface for SW-C or BSW for cryptographic operations. The main task of the CSM is to schedule and prioritize services and to call the crypto interface (CryIf) for further operation. The CryIf schedules the requests to the crypto driver and its crypto driver object that was statically assigned to this service.

19 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

The CSM uses a static configuration of primitives ([CsmPrimitives](#page-173-0)) to define a cryptographic operation. Such a primitive is then assigned to a job configuration ([CsmJob](#page-154-1)) that determines further attributes like priority, asynchronous or synchronous execution and what key shall be used for the operation. It should be noted that the key is always

The separation of the keys and primitives allows to separate the API for the cryptographic operation and the key management. This allows to let an application concentrate on the required cryptographic operation like MAC calculation and verification

The API of the CSM can roughly be divided into two categories: a direct API (mainly for key management) and a job-based API (mainly for cryptographic operations) (see

based API is configured in the job configuration and its associated CsmPrimitive. Job-based API functions will ignore API parameters that have an equivalent in the [Crypto\\_JobType](#page-40-0) job structure. The direct API has a direct correspondence of the functions in the CryIf and the Crypto Driver. These functions can only be called synchronously. The CSM will pass the parameters from the application directly to the corresponding CryIf function call. The job-based API uses a job structure, the [Crypto\\_-](#page-40-0) [JobType](#page-40-0), that contains static and dynamic parameters and references to structures to provide all necessary information to the crypto driver to perform that job (see Figure [7.3\)](#page-20-1). Every service that uses a job will use this structure. All necessary parameter for a service will be packed into the elements of the structure by the CSM and will then

<span id="page-19-0"></span>**Figure 7.2: API call tree for CSM, CryIf and Crypto. Divided into job-based API and Direct**

<span id="page-19-1"></span><sup>1</sup>Historically, there are a few functions with direct synchronous API and a job based API, because the

20 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

need for asynchronous execution was recognized afterwards.

. The Direct API is configured through key elements, whereas the job-

located in the crypto driver itself and the CSM uses only a reference to it.

whereas a key manager provides the keys during a configuration setup.

call the CryIf and this, in turn, will call the configured Crypto Driver.

Figure [7.2\)](#page-19-0)

**API**

[1](#page-19-1)

A job can run synchronously or asynchronously depending on the static configuration. The parameters for crypto service info, crypto algorithm family and mode determine

<span id="page-20-1"></span>**Figure 7.3: Structure of [Crypto\\_JobType](#page-40-0) (Job) and its dependencies**

**[SWS\_Csm\_00942]** dIf any of the SWS items Csm[CsmPrimitives]AlgorithmFamily, Csm[CsmPrimitives]AlgorithmMode and/or Csm[CsmPrimitives]Secondary AlgorithmFamily in the container Csm[CsmPrimitives]Config is set to CRYPTO\_ALGOFAM\_CUSTOM (0xFF) resp. CRYPTO\_ALGOMODE\_CUSTOM (0xFF), then the value of the reference to CryptoPrimitiveAlgorithmFamilyCustom/ CryptoPrimitiveAlgorithmFamilyCustomId and/or CryptoPrimitiveAlgorithmModeCustom/CryptoPrimitiveAlgorithmModeCustomId defined in the Crypto Driver shall be set to either of the fields [family](#page-45-0), [mode](#page-45-1) and/or [sec](#page-45-2)[ondaryFamily](#page-45-2) in [Crypto\\_AlgorithmInfoType](#page-45-3) (instead of the "CUSTOM" value

**[SWS\_Csm\_00941]** dA job is an instance of a configurated cryptographic primitive.c

21 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

0xff itself).c

<span id="page-20-0"></span>**7.2 General Behavior**

the exact cryptographic algorithm that shall be performed in the crypto driver.

**[SWS\_Csm\_00016]** dFor each job just one instance shall be processed by CSM at a

<span id="page-21-3"></span>**[SWS\_Csm\_00017]** dIf a service of the CSM module is requested and the corresponding job is in "ACTIVE" state, the job request shall call CryIf\_ProcessJob and pass

**[SWS\_Csm\_00018]** dIf a service of the CSM module is requested, and the CSM job needs to be queued and the queue is full, the job request shall be rejected with the

**[SWS\_Csm\_00019]** dIf an asynchronous interface is configured, the CSM module shall provide a main function [Csm\\_MainFunction](#page-82-3) which is called cyclically to con-

dTo unite a single call function and the streaming approach for the crypto services, there is the mode parameter, which determines the operation mode. This service operation is a flag field, indicating the operation mode "START", "UPDATE" or "FINISH". It declares explicitly what operation shall be performed. These operation modes can

The diagram in [SWS\_Crypto\_00018] (in [\[4\]](#page-12-6)) shows the state machine of a job of this

**Note:** The actual transaction of the states is made in the layer, which works with these

**[SWS\_Csm\_01033]** dThe CSM crypto services shall support to process multiple op-

22 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

time.c

<span id="page-21-1"></span>**[SWS\_Csm\_00022]**

on the return value.c

return value [CRYPTO\\_E\\_BUSY](#page-36-4).c

<span id="page-21-0"></span>**7.2.1 Normal Operation**

states, i.e. in the Crypto Driver.

eration mode inputs with a single call.c

<span id="page-21-2"></span>**[SWS\_Csm\_01039]**

design.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00009](#page-15-1)

trol processing of the jobs via a state machine.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00084](#page-16-1)

be mixed, and execute multiple operations at once.

dThe CSM module shall allow parallel processing of different jobs.c

**[SWS\_Csm\_01045]** dIf the [CRYPTO\\_OPERATIONMODE\\_START](#page-131-0) and [CRYPTO\\_OPER-](#page-131-1)[ATIONMODE\\_FINISH](#page-131-1) bits are set and the [CRYPTO\\_OPERATIONMODE\\_UPDATE](#page-131-2) is not

**Note:** The coherent single call approach could improve the performance due to less overhead. Instead of calling the explicit API multiple times, only one call is necessary. This approach is intended to be used with small data input, which demand fast

While operating with the streaming approach ("Start", "Update", "Finish") the dedicated Crypto Driver Object is waiting for further input ("Update") until the "Finish" state has been reached. No other job could be processed on this Crypto Driver instance mean-

**[SWS\_Csm\_91005]** dEach crypto primitive configuration shall be realized as a con-

**[SWS\_Csm\_91006]** dEach job primitive configuration shall be realized as a constant

**[SWS\_Csm\_00028]** dIt shall be possible to create several configurations for each cryp-

**[SWS\_Csm\_00029]** dWhen creating a primitive configuration, it shall be possible to configure all available and allowed schemes from the underlying Crypto Driver Object.c

dIf the asynchronous interface is chosen, each job primitive configuration shall contain

23 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

set, the Csm\_<Service> function shall return with E\_NOT\_OK.c

stant structure of type [Crypto\\_PrimitiveInfoType](#page-46-2).c

structure of type [Crypto\\_JobPrimitiveInfoType](#page-43-1).c

**Note:** One configuration per job per primitive is possible.

*Upstream requirements:* [SRS\\_CryptoStack\\_00082](#page-16-0)

processing.

<span id="page-22-0"></span>**7.2.1.1 Configuration**

tographic primitive.c

<span id="page-22-1"></span>**[SWS\_Csm\_00032]**

a callback function.c

while.

<span id="page-23-0"></span>**7.2.1.2 Synchronous Job Processing**

completion of the currently processed job.c

fast processing of synchronous jobs.

<span id="page-23-1"></span>**7.2.1.3 Asynchronous Job Processing**

priority is higher than those of all asynchronous jobs.

ules.c

jobs.

ules.c

primitive configuration.c

**[SWS\_Csm\_00035]** dWhen the synchronous interface is used, the interface functions shall immediately compute the result with the help of the underlying Crypto Stack mod-

**[SWS\_Csm\_00037]** dIf a synchronous job is issued and the priority is greater than the highest priority available in the queue, the CSM shall disable processing new jobs from the queue until the next call of the main function has finished that follows after

**Note:** Channels may hold jobs of both asynchronous and synchronous processing type. If so, a synchronous job might not be accepted for processing although its job's

**Note:** As the underlying Crypto Driver can have its own queue, it can not always be ensured that the highest priority job provided by the application is processed next.

**[SWS\_Csm\_91007]** dIf a synchronous job is issued and the priority is less than the

**Note:** By pausing calls to the CSM main function with e.g. critical sections during calling the synchronous jobs, it can be ensured, that synchronous jobs can be processed in a row without having to wait for asynchronous jobs in between if they have a high enough priority. Also consider disabling queueing in the Crypto Driver Object to ensure

If the loading of asynchronous jobs from the queue shall not be paused by synchronous jobs, the priorities of the synchronous jobs have to be smaller than the asynchronous

**[SWS\_Csm\_00036]** dIf the asynchronous interface is used, the interface functions shall only hand over the necessary information to the underlying Crypto Stack mod-

**[SWS\_Csm\_00039]** dThe users of the CSM shall be notified when a requested cryptographic service has been processed by calling the callback function from the job

24 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

highest priority available in the queue, the CSM shall return [CRYPTO\\_E\\_BUSY](#page-36-4).c

<span id="page-24-0"></span>**7.2.2 Design Notes**

2. key management.

The CSM provides two services:

<span id="page-24-1"></span>**7.2.2.1 CSM module startup**

propriate entity (e.g. BswM).

<span id="page-24-2"></span>**7.2.2.2 Crypto Services**

tations.c

tations.c

not provide an operation mode.c

**7.2.2.2.1 Usage of the CSM crypto services**

time, to feed the job's crypto primitive with input data.c

1. the crypto services itself and

The [Csm\\_Init](#page-47-4) request shall not be responsible to trigger the initialization of the underlying CRYIF. It is assumed, that the underlying CRYIF will be initialized by any ap-

Software components, which are using the CSM module, shall be responsible for checking global error and status information resulting from the CSM module startup.

**[SWS\_Csm\_00734]** dCSM crypto services shall provide a Csm\_<Service> API.c

**[SWS\_Csm\_00924]** dThe application shall be able to call Csm\_<Service> with the operation mode [CRYPTO\\_OPERATIONMODE\\_START](#page-131-0) to initialize cryptographic compu-

**[SWS\_Csm\_00925]** dThe application shall be able to call Csm\_<Service> with the operation mode [CRYPTO\\_OPERATIONMODE\\_UPDATE](#page-131-2) arbitrary often, but at least one

**[SWS\_Csm\_01046]** dThe application shall be able to call Csm\_<Service> with the operation mode [CRYPTO\\_OPERATIONMODE\\_FINISH](#page-131-1) to finalize cryptographic compu-

**[SWS\_Csm\_01055]** dOnly the service operations HASH, MACGENERATE, MACVER-IFY, ENCRYPT, DECRYPT, AEAD\_ENCRYPT, AEAD\_DECRYPT, SIGNATUREGEN-ERATE, SIGNATUREVERIFY shall support the operation mode START, UPDATE and FINISH as specified from the API. For all other service operations, the CSM shall set the operation mode to [CRYPTO\\_OPERATIONMODE\\_SINGLECALL](#page-131-3), even if the API does

25 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Note:** The Csm\_<Service> will call the CryIf\_ProcessJob with a pointer to [Crypto\\_JobType](#page-40-0), where all the necessary information are stored to process the job.

Part of this [Crypto\\_JobType](#page-40-0) is a [Crypto\\_JobPrimitiveInputOutputType](#page-42-0), where all the information about the input and output parameters depending of the service are stored. A definition of the mapping from the API parameters of Csm\_ <Service> to the parameters of [Crypto\\_JobPrimitiveInputOutputType](#page-42-0), can

**[SWS\_Csm\_01093]** dIf the CSM issues either the service [CRYPTO\\_MACGENER-](#page-43-2)[ATE](#page-43-2), [CRYPTO\\_MACVERIFY](#page-43-3), [CRYPTO\\_ENCRYPT](#page-43-4), [CRYPTO\\_DECRYPT](#page-44-0), [CRYPTO\\_AEAD-](#page-44-1)[ENCRYPT](#page-44-1), [CRYPTO\\_AEADDECRYPT](#page-44-2), [CRYPTO\\_RANDOMGENERATE](#page-44-3), [CRYPTO\\_SIGNA-](#page-44-4)[TUREGENERATE](#page-44-4) or [CRYPTO\\_SIGNATUREVERIFY](#page-44-5) to the Crypto Interface, it needs to make sure that the element [jobPrimitiveInfo](#page-41-0)->[cryIfKeyId](#page-43-5) in the job structure

**Note:** The CryIf is responsible to transform this ID to the corresponding key ID of the

**[SWS\_Csm\_01094]** dIf one of the primitive services [CRYPTO\\_KEYSETVALID](#page-44-6), [CRYPTO\\_KEYSETINVALID](#page-44-7), [CRYPTO\\_RANDOMSEED](#page-44-8), [CRYPTO\\_KEYGENERATE](#page-44-9), [CRYPTO\\_KEYDERIVE](#page-44-10), [CRYPTO\\_KEYEXCHANGECALCPUBVAL](#page-44-11), [CRYPTO\\_KEYEX-](#page-44-12)[CHANGECALCSECRET](#page-44-12) or [CRYPTO\\_CUSTOM\\_SERVICE](#page-44-13) are to be executed, the CSM shall fill in the elements of the structure [Crypto\\_JobType](#page-40-0)->[jobPrimitiveIn](#page-41-1)[putOutput](#page-41-1)->[cryIfKeyId](#page-42-1) and, if applicable, [Crypto\\_JobType](#page-40-0)->[jobPrimi](#page-41-1)[tiveInputOutput](#page-41-1)->[targetCryIfKeyId](#page-43-6) with the corresponding CryIf key ID.c

**Note:** The CryIf is responsible to transform these IDs to the corresponding key IDs of

The CSM may have several queues, where the jobs are lining up depending on their priority, to process multiple cryptographic requests. The path from a CSM queue via the CryIf to a Crypto Driver Object is called a *channel*. Each queue of the CSM is mapped to one channel to access the crypto primitives of the Crypto Driver Object.

To optimize the hardware usage of the Crypto Driver Object, there is optionally a queue

A Crypto Driver Object represents an instance of an independent crypto "device" (hardware or software, e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Ob-

26 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

be found in [SWS\_Crypto\_00073] of the Crypto Driver specification.

of [Crypto\\_JobType](#page-40-0) references to the assigned key of this job.c

respective crypto driver.

the respective crypto driver.

The size of the queue is configurable.

**7.2.2.2.2 Queuing**

in Crypto Driver, too.

ject is a piece of software, e.g. for RSA calculations where users are able to encrypt,

<span id="page-26-0"></span>**Figure 7.4: AUTOSAR Layered View with channels**

Figure [7.4](#page-26-0) illustrates an AUTOSAR Layered View with channels. In this example, there is a HSM with two Crypto Driver Objects (HW-AES and HW-RSA), each of them has an own channel. Each channel is connected to a CSM queue and a Crypto Driver Object

In this case, both Crypto Driver Objects are processing a crypto job (AES-high and RSA) each, while the queue of the Crypto Driver Object contains one more job (AESlow). If the HW-AES of the HSM finished the AES-high job, AES-low job will be pro-

Other scenarios with the same setup (without jobs in process or in queues) can be derived as follows: It will be assumed, that a new job of an application calls RSA.

• If the Crypto Driver Object of the RSA is not busy, the job will be processed

• If the Crypto Driver Object of the RSA is busy, but the queue of the Crypto Driver Object is not full, the job will be listed into that queue in order of its priority. As soon as the Crypto Driver Object is free, the job with the highest priority from the

• If the Crypto Driver Object of the RSA is busy and the queue of the Crypto Driver Object is full, the job will be stored in the CSM queue in order of its priority.

27 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Crypto Driver Object queue will be executed.

decrypt, sign or verify data.

queue.

cessed as next one.

immediately.

• If the Crypto Driver Object of the RSA is busy and the queue of the Crypto Driver

• If the Crypto Driver Object of the RSA is active, the job is already started in the Crypto Driver and is waiting for either more data to process or the finish

**[SWS\_Csm\_00940]** dIt shall be possible to queue CSM jobs in configured [CsmQueues](#page-162-1)

**[SWS\_Csm\_00944]** dThe [CsmQueues](#page-162-1) shall sort the jobs according to the configured

**[SWS\_Csm\_91072]** dA service operation shall only be added to the queue if the data consistency of the job structure can be guaranteed. This shall be particularly considered when services with the same jobID are added to the queue (e.g. with subsequent calls to [Csm\\_SignatureVerify](#page-56-2) and [Csm\\_SaveContextJob](#page-76-1)). If this cannot be guar-

**[SWS\_Csm\_91073]** dIf services with the same JobID can be added to the queue, then the order of execution of these services shall correspond to the order if incoming

**[SWS\_Csm\_91074]** dThe Csm\_<Service> function shall behave as shown in dia-

28 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Note:** The higher the job priority value, the higher the job's priority.

anteed, the service operation shall return with [CRYPTO\\_E\\_BUSY](#page-36-4).c

<span id="page-27-0"></span>**[SWS\_Csm\_01041]** dThe Csm\_<Service> function behavior.c

services operation requests ("First-In-First-Out").c

gram [\[SWS\\_Csm\\_01041\]](#page-27-0).c

Object as well as the CSM queue are full, the CSM rejects the request.

command.

in the CSM.c

job's priority.c

JOB = ACTIVE?

> Csm queue empty?

> > [no]

retVAL = CryIf\_ProcessJob()

[yes]

[yes]

Return BUSY Return

[no]

JOB = SYNC? [no]

**Figure 7.5: Csm\_<Service> Function Behavior**

Synchronous job processing and queuing might not be useful. So, if synchronous job processing is chosen, the queue sizes should be "0". However, it is also possible to

If the job has the state "active" the CSM shall assume, that the mapped cryptographic driver instance is currently processing this job and the caller wants to continue with the operation (e.g. feeding more data using "update"). The plausibility check has to be

**[SWS\_Csm\_00950]** dServices belonging to the key management shall provide the

29 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_00954]** dA key consists of one or more key elements.c

use channels (including queues) with synchronous and asynchronous jobs.

The queued jobs can be passed to the CRYIF in the [Csm\\_MainFunction](#page-82-3).

[yes]

[no]

queue? retVal = BUSY

[no]

Is the job priority higher than the highest in the

[yes]

[yes]

performed in the cryptographic driver instance.

<span id="page-28-0"></span>**7.2.2.3 Key Management**

Csm\_<Service> function, only.c

retVal = CryIf\_ProcessJob()

AUTOSAR CP R24-11

CSM queue full?

Enqueue job CSM queue

[no]

Crypto\_E\_BUSY

[yes]

Examples of key elements are the key material itself, an initialization vector, a seed for

Keys, i.e. the corresponding key IDs have symbolic names given by the configuration. The Crypto Stack API uses the following key element index definition from the CSM

**Key element: Key element Name: Key element**

Key Material CRYPTO\_KE\_MAC\_KEY 1 Proof (SHE) CRYPTO\_KE\_MAC\_PROOF 2

Seed CRYPTO\_KE\_KEYGENERATE\_SEED 16

ECC curve type CRYPTO\_KE\_SIGNATURE\_CURVETYPE 29

Algorithm CRYPTO\_KE\_RANDOM\_ALGORITHM 4 Key Material CRYPTO\_KE\_CIPHER\_KEY 1 Proof (SHE) CRYPTO\_KE\_CIPHER\_PROOF 2 Init Vector CRYPTO\_KE\_CIPHER\_IV 5

nd Key Material CRYPTO\_KE\_CIPHER\_2NDKEY 7 Base CRYPTO\_KE\_KEYEXCHANGE\_BASE 8 Private Key CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY 9 Own Public Key CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY 10 Shared Value CRYPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE 1 Algorithm CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM 12

ECC curve type CRYPTO\_KE\_KEYEXCHANGE\_CURVETYPE 29 Password CRYPTO\_KE\_KEYDERIVATION\_PASSWORD 1 Salt CRYPTO\_KE\_KEYDERIVATION\_SALT 13 Iterations CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS 14 Algorithm CRYPTO\_KE\_KEYDERIVATION\_ALGORITHM 15

<span id="page-29-1"></span>ECC curve type CRYPTO\_KE\_KEYDERIVATION\_CURVETYPE 29 Key Material CRYPTO\_KE\_KEYGENERATE\_KEY 1 Seed CRYPTO\_KE\_KEYGENERATE\_SEED 16 Algorithm CRYPTO\_KE\_KEYGENERATE\_ALGORITHM 17

<span id="page-29-2"></span>ECC curve type CRYPTO\_KE\_KEYGENERATE\_CURVETYPE 29

Header Information CRYPTO\_KE\_KEYWRAP\_HEADER 2

Key Wrap / Key CRYPTO\_KE\_KEYWRAP\_KEY 1

The key elements indices of [\[SWS\\_Csm\\_01022\]](#page-29-0) can be extended by the vendor.

30 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Signature Key Material CRYPTO\_KE\_SIGNATURE\_KEY 1

Random Seed State CRYPTO\_KE\_RANDOM\_SEED\_STATE 3

random number generation, or the proof of the SHE standard.

module:

**Crypto Service:**

MAC

Cipher/AEAD

Key Exchange

Key Derivation

Key Generate

Unwrap

c

2

key

Key to be wrapped / Unwrapped

<span id="page-29-0"></span>**[SWS\_Csm\_01022]** d

AUTOSAR CP R24-11

<span id="page-29-10"></span><span id="page-29-9"></span><span id="page-29-8"></span><span id="page-29-7"></span><span id="page-29-6"></span><span id="page-29-5"></span><span id="page-29-4"></span><span id="page-29-3"></span>**ID:**

for 1 ≤ i ≤ xLen. The octet is then

.

identification. The data is provided in binary form, not, e.g.

identification. The data is provided in binary form, not, e.g.

key material is provided in binary form, not, e.g. as a

key material is provided in binary form, not, e.g. as a

<span id="page-30-0"></span>**[SWS\_Csm\_00951]**

with the crypto driver.c

<span id="page-30-1"></span>**[SWS\_Csm\_00953]**

into his factors:

X = X1X2..XxLen

c

See [\[SWS\\_Csm\\_01096\]](#page-30-2).

part of the ASN.1 description.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-15-2)

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-15-2)

Let the Octet Xi have the integer value xxLen−<sup>i</sup>

<span id="page-30-2"></span>**[SWS\_Csm\_01096] Available key formats** d

dThe following key formats are available:

dFor each key element that contains cryptographic key material, the format of the provided key shall be specified in the configuration used for data exchange, e.g. for [Csm\\_KeyElementGet](#page-60-3) or [Csm\\_KeyElementSet](#page-58-1). The key formats supported by a specific crypto driver are part of the pre-configuration information that comes along

A binary Octet is the integer representation in base 256. A large value can be splitted

x = xxLen−<sup>1</sup> ∗ 256xLen−<sup>1</sup> + xxLen−<sup>2</sup> ∗ 256xLen−<sup>2</sup> + . . . + x<sup>1</sup> ∗ 256 + x<sup>0</sup> where 0 ≤ x<sup>i</sup> < 256

Rationale: An asymmetric key can either be provided with or without identification. The identification is used to uniquely identify the key itself that is provided, so that the key parser can check if the key material is appropriate or not. Without identification, the key material must correspond to the format that is specified for this key. Following IETF standards, the identification of a key is provided as an object identifier (OID) as

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS Combined input/output keys for SHE operation (M1+M2+M3)

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_PKCS8 Private key material in ASN.1 coded form (BER coding) with

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY Public key material in ASN.1 coded form (BER coding) with

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PRIVATEKEY Private key material in ASN.1 coded form (BER coding). The

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PUBLICKEY Public key material in ASN.1 coded form (BER coding). The

31 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

and (M4+M5).

as a BASE64 string.

as a BASE64 string.

BASE64 string.

BASE64 string.

CRYPTO\_KE\_FORMAT\_BIN\_OCTET Key provided as octet value in binary form<sup>1</sup>

**[SWS\_Csm\_00952]** dVendor specific keyElementIds should start 1000 to avoid inter-

**Note:** The key elements CRYPTO\_KE\_[...]\_ALGORITHM are used to configure the behavior of the key management functions, because they are independent of jobs and

dIf a cryptographic primitive uses elliptic curve algorithm but the concrete curve parameter cannot sufficiently specified by its algorithm families and its algorithm mode, an additional key element of type CRYPTO\_KE\_xxxxx\_CURVETYPE shall be used to provide the required information. This information is set at runtime through the key element interface. The data of the key element shall be set with its object identifier

ferences with future extended versions of the Crypto Stack.c

<sup>1</sup> const uint8 \* EccKey = { 0x12, 0x23, 0x34, ... };

<sup>7</sup> const uint8 \* EccType = { 1, 3, 36, 3, 3, 2, 8, 1, 1 };

<span id="page-31-0"></span>**7.2.2.4 Redirection of Input and/or Output of Crypto Jobs**

<sup>8</sup> //OID definition of ECC Brainpool 160 P1

<sup>4</sup> // {iso(1) identified-organization(3) teletrust(36) algorithm(3) signatureAlgorithm(3) ecSign(2) ecStdCurvesAndGeneration(8)

<sup>10</sup> Csm\_KeyElementSet(MyEccKeyId, CRYPTO\_KE\_SIGNATURE\_KEY, EccKey, sizeof(

<sup>11</sup> Csm\_KeyElementSet(MyEccKeyId, CRYPTO\_KE\_SIGNATURE\_CURVETYPE, EccType,

**Listing 7.1: Definition for an ECC Brainpool 160 P1 key used for signature generation.**

**[SWS\_Csm\_91013]** dThe input and/or output data of a job can be re-directed to a key element. Which input and output value to which key and its key element is re-directed shall be statically configured at compile time and shall not be changed at runtime.c

**[SWS\_Csm\_91014]** dIf an input or output value of a job is re-directed to a key element [\(](#page-157-0) [CsmInOutRedirectionRef](#page-157-0) [\[ECUC\\_Csm\\_00262\]](#page-166-1) is existing) and the corresponding input or output length value is not set to 0, the job shall not be processed and E\_NOT\_-

32 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

therefore can not be configured like a primitive.

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-15-2)

follows the format defined in [\[8\]](#page-12-10) and [\[9\]](#page-12-11).c

<sup>2</sup> // The required key value. <sup>3</sup> // According to RFC5639:

ellipticCurve(1)} <sup>5</sup> brainpoolP160r1(1)

sizeof(EccType));

OK shall be returned.c

<sup>12</sup> Csm\_KeySetValid(MyEccKeyId);

EccKey));

6

9

<span id="page-31-1"></span>**[SWS\_Csm\_01092]**

**[SWS\_Csm\_91015]** dIf input or output redirection is not used for a job (no [CsmInOutRedirectionRef](#page-157-0) [\[ECUC\\_Csm\\_00262\]](#page-166-1) is existing), [jobRedirection-](#page-41-2)[InfoRef](#page-41-2) shall be set to NULL\_PTR. If redirection is used ([CsmInOutRedirection-](#page-157-0)[Ref](#page-157-0) [\[ECUC\\_Csm\\_00262\]](#page-166-1) is existing) the [jobRedirectionInfoRef](#page-41-2) shall point to a

**[SWS\_Csm\_91016]** dThe structure [Crypto\\_JobRedirectionInfoType](#page-44-14) contains information which key elements shall be used for redirection. A bit field called [redi](#page-44-15)[rectionConfig](#page-44-15) is provided that indicates which input and/or output value is redi-

The value of [redirectionConfig](#page-44-15) is a bit coded value that is used to indicate, which of the input and output buffers are redirected. If the least significant bit (Bit #0 or 0x01) of [redirectionConfig](#page-44-15) is set the primary input key and its element is redirected and the value of [inputKeyId](#page-44-16) and [inputKeyElementId](#page-44-17) must indicate the element that is used for input buffer instead of the inputPtr and its length. If Bit #1 is set, the secondaryInputBuffer is redirected to the secondary input key is set and the key and key elements must be set, and Bit #2 is used for the tertiary input key. Bit #3 is reserved

If Bit #4 is set the outputPtr is redirected to the output key element of the output key. Bit #5 indicates the redirection of the secondary output buffer to the secondary key and its key element. If a bit is set to 0 the input or output shall not be redirected to the

Example: A value of [redirectionConfig](#page-44-15) of "00110001" indicates that the input should be gathered from the inputKeyElement of [inputKeyId](#page-44-16) and that the output buffer and secondary output buffer shall be redirected to the outputKeyElement of [outputKeyId](#page-45-4) and secondaryOutputKeyElement of [secondaryOutputKeyId](#page-45-5).c

The job context interface allows to save or restore the context data of the workspace for a specific crypto service from the crypto driver. This allows to store all dynamically created data within a crypto driver so that it can later be restored to continue this

Key element data are not affected. This means, that key elements are not part of the context data and must be set or read by the key element interface separately if

**[SWS\_Csm\_91069]** dIn addition to the standard error detection, on a call to [Csm\\_-](#page-76-1) [SaveContextJob](#page-76-1) or [Csm\\_RestoreContextJob](#page-77-0) the CSM shall check if the related job is currently active. If so, the operation shall continue as specified. Otherwise (the

33 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

operation at the exact point where the context snapshot was taken.

structure of [Crypto\\_JobRedirectionInfoType](#page-44-14).c

rected.

for future use.

necessary.

associated Key Element.

<span id="page-32-0"></span>**7.2.2.5 Job context interface**

job is in [CRYPTO\\_JOBSTATE\\_IDLE](#page-41-3) state), the function shall immediately return with

**[SWS\_Csm\_91070]** dOn a call to [Csm\\_SaveContextJob](#page-76-1) or [Csm\\_RestoreContex](#page-77-0)[tJob](#page-77-0) the CSM shall check if the related job is currently actively processing data, means the CSM has scheduled an operation related to this job to the driver and is waiting for

**[SWS\_Csm\_91071]** dOn a call to [Csm\\_RestoreContextJob](#page-77-0)() or [Csm\\_SaveCon](#page-76-1)[textJob](#page-76-1) the CSM shall check if the job references to either of the CsmPrimitive [CsmHash](#page-174-1), [CsmEncrypt](#page-198-0), [CsmAEADEncrypt](#page-217-1), [CsmAEADDecrypt](#page-227-1), [CsmDecrypt](#page-208-0), [Csm-](#page-182-1)[MacGenerate](#page-182-1), [CsmMacVerify](#page-190-1), [CsmSignatureGenerate](#page-236-0) or [CsmSignatureVer](#page-244-1)[ify](#page-244-1). If so, the operation shall continue as specified. Otherwise, the operation shall not be performed and [CSM\\_E\\_SERVICE\\_TYPE](#page-34-5) shall be reported to the DET when

Section "Error Handling" of the document [\[6\]](#page-12-8) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-33-2"></span>**[SWS\_Csm\_91004] Definiton of development errors in module Csm**

*Type of error Related error code Error value*

Csm Configuration ID out of range CSM\_E\_PARAM\_HANDLE 0x04

Initialization of CSM module failed CSM\_E\_INIT\_FAILED 0x07 API request called with invalid processing mode CSM\_E\_PROCESSING\_MODE 0x08

<span id="page-33-7"></span><span id="page-33-6"></span><span id="page-33-5"></span>5

34 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-33-4"></span>CSM\_E\_PARAM\_POINTER 0x01

<span id="page-33-3"></span>CSM\_E\_UNINIT 0x05

a response. In this case, the function shall immediately return with E\_NOT\_OK.c

E\_NOT\_OK.c

[CsmDevErrorDetect](#page-149-1) is true.c

<span id="page-33-0"></span>**7.3 Error Classification**

the respective subsections below.

*Upstream requirements:* [SRS\\_CryptoStack\\_00086](#page-16-2)

<span id="page-33-1"></span>**7.3.1 Development Errors**

API request called with invalid parameter

API request called before initialization of CSM

BSW modules.

d

(Nullpointer)

module

<span id="page-34-6"></span><span id="page-34-5"></span>CSM\_E\_SERVICE\_TYPE 0x09

4 *Type of error Related error code Error value*

*Type of error Related error code Error value* Queue overrun CSM\_E\_QUEUE\_FULL 0x01

**[SWS\_Csm\_91008]** dWhile the CSM is not initialized and any function of the CSM API is called, except of [Csm\\_Init](#page-47-4) and [Csm\\_GetVersionInfo](#page-47-5), the operation shall not be performed and [CSM\\_E\\_UNINIT](#page-33-3) shall be reported to the DET when [CsmDevErrorDe-](#page-149-1)

**[SWS\_Csm\_91009]** dIf a pointer to null is passed to an API function and the corresponding input or output data are not re-directed to a key element, the operation shall not be performed and [CSM\\_E\\_PARAM\\_POINTER](#page-33-4) shall be reported to the DET when

35 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-34-4"></span>**[SWS\_Csm\_01089] Definiton of runtime errors in module Csm**

*Upstream requirements:* [SRS\\_CryptoStack\\_00086](#page-16-2)

Mismatch between the called API request and the

service type of the job

<span id="page-34-0"></span>**7.3.2 Runtime Errors**

<span id="page-34-1"></span>**7.3.3 Production Errors**

<span id="page-34-3"></span>**7.4 Error Detection**

[CsmDevErrorDetect](#page-149-1) is true.c

[tect](#page-149-1) is true.c

There are no production errors.

<span id="page-34-2"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

c

d

c

**[SWS\_Csm\_91011]** dIf a CSM API with a ID handle in its interface is called and the ID handle is out of range, the operation shall not be performed and [CSM\\_E\\_PARAM\\_-](#page-33-5)

dIf a CSM API with a job handle (called jobId) in its interface is called and the [Crypto\\_ServiceInfoType](#page-43-7) of the job does not match the requested service, the operation shall not be performed and [CSM\\_E\\_SERVICE\\_TYPE](#page-34-5) shall be reported to the

dIf a CSM job needs to be queued and the queue is full, the runtime error [CSM\\_E\\_-](#page-34-6)

In case the Crypto-Stack is distributed across several partitions, Csm shall allow calls

**[SWS\_Csm\_91065]** d[CsmQueue](#page-163-1)s shall be handled within the MainFunction, which is

**Note:** In case the a CsmJob is not processed inside MainFunction context at all (Synchronous interfacing), the MainFunction assignment (via the respective [CsmQueue](#page-163-1))

**[SWS\_Csm\_91066]** dThe Csm module shall apply appropriate mechanisms to allow

36 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

calls of Csm\_<Service> API from partitions its [CsmJob](#page-154-1)s are assigned to.c

**Note:** The indication of a queue overrun is logged as runtime error.

[HANDLE](#page-33-5) shall be reported to the DET when [CsmDevErrorDetect](#page-149-1) is true.c

<span id="page-35-3"></span>**[SWS\_Csm\_01091]**

<span id="page-35-2"></span>**[SWS\_Csm\_01088]**

<span id="page-35-0"></span>**7.5 Multicore**

<span id="page-35-1"></span>**7.6 Security Events**

*Upstream requirements:* [SRS\\_CryptoStack\\_00087](#page-16-3)

DET when [CsmDevErrorDetect](#page-149-1) is true.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00087](#page-16-3)

[QUEUE\\_FULL](#page-34-6) shall be reported to the DET.c

of its <service> APIs in different partitions.

referenced via [CsmQueueMainFunctionRef](#page-164-0).c

The module does not report security events.

defines the partition, where the [CsmJob](#page-154-1) is assigned to.

<span id="page-36-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

*Upstream requirements:* [SRS\\_CryptoStack\\_00095](#page-17-0)

<span id="page-36-8"></span>EXHAUSTED

<span id="page-36-11"></span>FAIL

<span id="page-36-9"></span>FAIL

VALID

<span id="page-36-10"></span>AVAILABLE

MISMATCH

<span id="page-36-13"></span>ERROR

<span id="page-36-12"></span>CRYPTO\_E\_JOB\_ CANCELED

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_READ\_

CRYPTO\_E\_KEY\_WRITE\_

CRYPTO\_E\_KEY\_NOT\_

<span id="page-36-5"></span>CRYPTO\_E\_KEY\_NOT\_

<span id="page-36-6"></span>CRYPTO\_E\_KEY\_SIZE\_

CRYPTO\_E\_CUSTOM\_

**[SWS\_Csm\_00068] Definition of imported datatypes of module Csm** d

Std\_Types.h Std\_VersionInfoType

<span id="page-36-3"></span>**[SWS\_Csm\_91043] Definition of Std\_ReturnType-extension for module Csm**

CRYPTO\_E\_BUSY 0x02 The service request failed

CRYPTO\_E\_KEY\_EMPTY 0x0D The service request failed

5

37 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-36-4"></span>0x04 The service request failed

0x06 The service request failed

0x07 The service request failed

0x08 The service request failed

0x09 The service request failed

0x0A The service request failed

<span id="page-36-7"></span>0x0C The service request failed

0x0E Custom processing failed.

match.

canceled.

key element.

<span id="page-36-1"></span>**8.1 Imported types**

<span id="page-36-2"></span>**8.2 Type definitions**

c

d

*Range*

AUTOSAR CP R24-11

because the service is still busy

because read access was denied

because the writing access failed

because at least one required key element is not available.

because the key is invalid.

because the Job has been

because the key size does not

because of uninitialized source

because the entropy of the random number generator is

exhausted

4

*Comment* The content of the configuration data structure is implementation

<span id="page-37-2"></span>0x00 Algorithm family is not set

0x02 SHA2-224 hash

0x03 SHA2-256 hash

0x04 SHA2-384 hash

0x05 SHA2-512 hash

0x06 SHA2-512/224 hash

0x07 SHA2-512/256 hash

0x08 SHA3-224 hash

0x09 SHA3-256 hash

0x0a SHA3-384 hash

0x0b SHA3-512 hash

5

38 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

specific.

**[SWS\_Csm\_01047] Definition of datatype Crypto\_AlgorithmFamilyType** d

CRYPTO\_ALGOFAM\_SHA1 0x01 SHA1 hash

<span id="page-37-1"></span>**[SWS\_Csm\_01085] Definition of datatype Csm\_ConfigType**

<span id="page-37-3"></span>implementation specific *Type* –

CRYPTO\_ALGOFAM\_NOT\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

*Description* Configuration data structure of Csm module

*Name* Crypto\_AlgorithmFamilyType

SET

SHA2\_224

<span id="page-37-4"></span>SHA2\_256

SHA2\_384

SHA2\_512

SHA3\_224

SHA3\_256

SHA3\_384

SHA3\_512

<span id="page-37-0"></span>*Description* –

c

d

c

*Range*

*Elements*

*Available via* Crypto\_GeneralTypes.h

*Upstream requirements:* [SRS\\_BSW\\_00438](#page-15-3)

*Name* Csm\_ConfigType *Kind* Structure

*Available via* Csm.h

*Kind* Enumeration

4

CRYPTO\_ALGOFAM\_3DES 0x13 3DES cipher CRYPTO\_ALGOFAM\_AES 0x14 AES cipher

CRYPTO\_ALGOFAM\_RSA 0x16 RSA cipher

CRYPTO\_ALGOFAM\_DH 0x26 Diffie-Hellman

CRYPTO\_ALGOFAM\_SM2 0x27 SM2 elliptic curve algorithm CRYPTO\_ALGOFAM\_EEA3 0x28 Stream cipher based on [x01]

CRYPTO\_ALGOFAM\_EIA3 0x2A Authentication algorithm [x01]

5

39 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_SM3 0x29 Chinese hash algorithm based on [x02]

CRYPTO\_ALGOFAM\_RNG 0x1b Random Number Generator

0x1c SipHash

0x0c SHAKE128 hash

0x0d SHAKE256 hash

0x0f BLAKE-1-256 hash

0x10 BLAKE-1-512 hash

0x11 BLAKE-2s-256 hash

0x12 BLAKE-2s-512 hash

<span id="page-38-1"></span><span id="page-38-0"></span>0x15 ChaCha cipher

0x17 ED22519 elliptic curve

0x18 Brainpool elliptic curve

0x19 NIST ECC elliptic curves

0x1e Elliptic curve according to ANSI X9.62

0x20 Random number generator according to NIST

0x21 Random number generator according to FIPS

0x23 Cipher padding mode. Fill/verify data with 0,

0x24 Password-Based Key Derivation Function 2

but first bit after the data is 1. Eg. "DATA" &

0x1f Elliptic curve according to SECG

SP800-90A

0x22 Cipher padding according to PKCS.7

0x80 & 0x00...

<span id="page-38-3"></span>0x25 ANSI X9.63 Public Key Cryptography

0x2B HMAC-based extract-and-expand key derivation function

0x2C Elliptic-curve Digital Signatures

186.

0x0e RIPEMD hash

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ BRAINPOOL

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ PADDING\_PKCS7

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CHACHA

<span id="page-38-2"></span>ED25519

ECCNIST

SIPHASH

ECCANSI

ECCSEC

DRBG

FIPS186

PADDING\_ ONEWITHZEROS

PBKDF2

KDFX963

HKDF

ECDSA

SHAKE128

SHAKE256

RIPEMD160

0x2D MAC calculation algorithm

0x2F Elliptic-curve Diffie Hellman

0xff Custom algorithm family

<span id="page-39-0"></span>0x00 Algorithm key is not set

0x01 Blockmode: Electronic Code Book

0x02 Blockmode: Cipher Block Chaining

0x03 Blockmode: Cipher Feedback Mode

0x04 Blockmode: Output Feedback Mode

0x06 Blockmode: Galois/Counter Mode

0x07 XEX Tweakable Block Cipher with Ciphertext

0x08 RSA Optimal Asymmetric Encryption Padding

0x09 RSA encryption/decryption with PKCS#1 v1.5

0x05 Blockmode: Counter Modex

Stealing

padding

0x0c 8 rounds (e.g. ChaCha8)

0x0d 12 rounds (e.g. ChaCha12)

0x0e 20 rounds (e.g. ChaCha20)

0x0f Hashed-based MAC

0x10 Cipher-based MAC

0x11 Galois MAC

5

40 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

0x0a RSA Probabilistic Signature Scheme

0x0b RSA signature with PKCS#1 v1.5

0x2E Elliptic curve X25519 for ECDH

4

**[SWS\_Csm\_01048] Definition of datatype Crypto\_AlgorithmModeType** d

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ RSAES\_OAEP

CRYPTO\_ALGOMODE\_ RSAES\_PKCS1\_v1\_5

CRYPTO\_ALGOMODE\_ RSASSA\_PSS

CRYPTO\_ALGOMODE\_ RSASSA\_PKCS1\_v1\_5

ALGOMODE\_8ROUNDS

ALGOMODE\_12ROUNDS

ALGOMODE\_20ROUNDS

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_

CRYPTO\_

CRYPTO\_

HMAC

CMAC

GMAC

POLY1305

X25519

ECDH

CUSTOM

*Description* Enumeration of the algorithm family.

*Available via* Crypto\_GeneralTypes.h

*Name* Crypto\_AlgorithmModeType

NOT\_SET

ECB

CBC

CFB

OFB

CTR

GCM

XTS

*Kind* Enumeration

c

*Range*

0x12 Counter-based Deterministic Random Bit

Generator

0x16 AES Key Wrap (RFC 3394)

0xff Custom algorithm mode

0x13 Siphash-2-4

0x14 Siphash-4-8

0x15 ANSI R1 Curve

4

**[SWS\_Csm\_91024] Definition of datatype Crypto\_InputOutputRedirectionConfig**

0x01 –

0x02 –

0x04 –

0x10 –

0x20 –

*Description* Defines which of the input/output parameters are re-directed to a key element. The values can be

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ SIPHASH\_2\_4

CRYPTO\_ALGOMODE\_ SIPHASH\_4\_8

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ AESKEYWRAP

CRYPTO\_ALGOMODE\_

CTRDRBG

PXXXR1

CUSTOM

*Description* Enumeration of the algorithm mode

*Name* Crypto\_InputOutputRedirectionConfigType

INPUT

INPUT

OUTPUT

OUTPUT

*Available via* Crypto\_GeneralTypes.h

*Name* Crypto\_JobType *Kind* Structure

<span id="page-40-0"></span>jobId

jobState

CRYPTO\_REDIRECT\_ CONFIG\_PRIMARY\_INPUT

CRYPTO\_REDIRECT\_ CONFIG\_SECONDARY\_

CRYPTO\_REDIRECT\_ CONFIG\_TERTIARY\_

CRYPTO\_REDIRECT\_ CONFIG\_PRIMARY\_

CRYPTO\_REDIRECT\_ CONFIG\_SECONDARY\_

combined to define a bit field.

**[SWS\_Csm\_01013] Definition of datatype Crypto\_JobType** d

*Type* uint32

*Comment* Identifier for the job structure.

5

41 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Available via* Crypto\_GeneralTypes.h

*Kind* Enumeration

c

**Type** d

*Range*

c

*Elements*

4

*Type* [Crypto\\_JobStateType](#page-41-4)

jobPrimitiveInputOutput

jobPrimitiveInfo

cryptoKeyId

jobPriority

*Available via* Crypto\_GeneralTypes.h

*Name* Crypto\_JobStateType

*Kind* Enumeration

c

*Range*

c

targetCryptoKeyId

CRYPTO\_JOBSTATE\_

ACTIVE

*Description* Enumeration of the current job state.

*Available via* Crypto\_GeneralTypes.h

jobRedirectionInfoRef

*Type* uint32

*Type* uint32

*Type* const uint32

**[SWS\_Csm\_01028] Definition of datatype Crypto\_JobStateType** d

*Comment* Determines the current job state.

*Type* [Crypto\\_JobPrimitiveInputOutputType](#page-42-0)

*Type* [const Crypto\\_JobPrimitiveInfoType\\*](#page-43-1)

*Type* [Crypto\\_JobRedirectionInfoType\\*](#page-44-14)

Crypto Interface.

*Description* Structure which contains further information, which depends on the job and the crypto primitive.

42 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

by the Crypto Interface.

<span id="page-41-1"></span><span id="page-41-0"></span>and the crypto primitive.

*Comment* Structure containing input and output information depending on the job

*Comment* Pointer to a structure containing further information which depends on

*Comment* Pointer to a structure containing further information on the usage of keys as input and output for jobs.

*Comment* Identifier of the Crypto Driver key. The identifier shall be written by the

*Comment* Target identifier of the Crypto Driver key. The identifier shall be written

*Comment* Specifies the importance of the job (the higher, the more important).

CRYPTO\_JOBSTATE\_IDLE 0x00 Job is in the state "idle". This state is reached

finished.

<span id="page-41-4"></span><span id="page-41-3"></span>0x01 Job is in the state "active". There was already

"start" operation finishes.

after Csm\_Init() or when the "Finish" state is

some input or there are intermediate results. This state is reached, when the "update" or

<span id="page-41-2"></span>the job and the crypto primitive.

**[SWS\_Csm\_01009] Definition of datatype Crypto\_JobPrimitiveInputOutputType**

*Name* Crypto\_JobPrimitiveInputOutputType

<span id="page-42-0"></span>inputPtr

inputLength

secondaryInputPtr

secondaryInputLength

tertiaryInputPtr

tertiaryInputLength

outputPtr

verifyPtr

mode

<span id="page-42-1"></span>cryIfKeyId

outputLengthPtr

secondaryOutputPtr

*Type* const uint8\*

*Type* const uint8\*

*Type* const uint8\*

*Type* uint32

*Type* uint8\*

*Type* uint32\*

*Type* uint8\*

secondaryOutputLengthPtr *Type* uint32\*

*Type* uint32

*Type* uint32

*Comment* Pointer to the input data.

*Comment* Contains the input length in bytes.

requested service.

*Comment* Contains the tertiary input length in bytes.

*Comment* Pointer to the output data.

bytes.

*Comment* Pointer to the secondary output data.

length in bytes.

*Type* [Crypto\\_VerifyResultType\\*](#page-131-4)

Type

*Type* [Crypto\\_OperationModeType](#page-130-3)

*Comment* Pointer to the secondary input data (for MacVerify, SignatureVerify).

*Comment* Contains the secondary input length in bits or bytes, depending on the

*Comment* Pointer to the tertiary input data (for MacVerify, SignatureVerify).

*Comment* Holds a pointer to a memory location containing the output length in

*Comment* Holds a pointer to a memory location containing the secondary output

*Comment* Output pointer to a memory location holding a Crypto\_VerifyResult

*Comment* Indicator of the mode(s)/operation(s) to be performed

5

43 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Kind* Structure

d

*Elements*

4

*Description* Structure which contains input and output information depending on the job and the crypto

<span id="page-43-0"></span>**[SWS\_Csm\_01012] Definition of datatype Crypto\_JobPrimitiveInfoType**

*Type* [const Crypto\\_PrimitiveInfoType\\*](#page-46-2)

*Comment* Identifier of the CryIf key.

*Type* [Crypto\\_ProcessingType](#page-46-3)

**[SWS\_Csm\_01031] Definition of datatype Crypto\_ServiceInfoType** d

primitives

*Description* Structure which contains further information, which depends on the job and the crypto primitive.

<span id="page-43-7"></span>CRYPTO\_HASH 0x00 Hash Service

<span id="page-43-4"></span>CRYPTO\_ENCRYPT 0x03 Encrypt Service 5

44 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-43-3"></span><span id="page-43-2"></span>CRYPTO\_MACGENERATE 0x01 MacGenerate Service CRYPTO\_MACVERIFY 0x02 MacVerify Service

*Comment* Holds the CryIf key id for key operation services.

*Comment* Holds the target CryIf key id for key operation services.

*Comment* Internal identifier of the callback function, to be called by Csm, if the

*Comment* Pointer to a structure containing further configuration of the crypto

<span id="page-43-1"></span>configured service is finished.

*Comment* Determines the synchronous or asynchronous behavior.

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

<span id="page-43-6"></span>targetCryIfKeyId

primitive.

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-15-2)

callbackId

primitiveInfo

<span id="page-43-5"></span>cryIfKeyId

*Available via* Crypto\_GeneralTypes.h

*Name* Crypto\_ServiceInfoType

*Kind* Enumeration

processingType

*Name* Crypto\_JobPrimitiveInfoType

*Kind* Structure

*Available via* Crypto\_GeneralTypes.h

c

d

c

*Range*

*Elements*

<span id="page-44-4"></span><span id="page-44-2"></span><span id="page-44-1"></span><span id="page-44-0"></span>0x07 SignatureGenerate Service

<span id="page-44-5"></span>0x08 SignatureVerify Service

<span id="page-44-9"></span><span id="page-44-8"></span><span id="page-44-3"></span>0x0B RandomGenerate Service

<span id="page-44-10"></span>0x0F KeyExchangeCalcPubVal Service

<span id="page-44-6"></span>0x10 KeyExchangeCalcSecret Service

<span id="page-44-7"></span>0x15 Custom service job

*Comment* Bit structure which indicates which buffer shall be redirected to a key

*Comment* Identifier of the key which shall be used as input

5

45 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Identifier of the key element which shall be used as input

*Comment* Identifier of the key which shall be used as secondary input

<span id="page-44-17"></span>be used and combined with unary OR operation.

<span id="page-44-15"></span><span id="page-44-14"></span>element. Values from Crypto\_InputOutputRedirectionConfigType can

4 CRYPTO\_DECRYPT 0x04 Decrypt Service CRYPTO\_AEADENCRYPT 0x05 AEADEncrypt Service CRYPTO\_AEADDECRYPT 0x06 AEADDecrypt Service

CRYPTO\_RANDOMSEED 0x0C RandomSeed Service CRYPTO\_KEYGENERATE 0x0D KeyGenerate Service CRYPTO\_KEYDERIVE 0x0E KeyDerive Service

CRYPTO\_KEYSETVALID 0x13 KeySetValid Service CRYPTO\_KEYSETINVALID 0x14 KeySetInvalid Service

CRYPTO\_KEYWRAP 0x16 KeyWrap Service CRYPTO\_KEYUNWRAP 0x17 KeyUnwrap Service

**[SWS\_Csm\_91026] Definition of datatype Crypto\_JobRedirectionInfoType** d

CRYPTO\_

CRYPTO\_

CRYPTO\_

<span id="page-44-11"></span>CALCPUBVAL

<span id="page-44-12"></span>CALCSECRET

<span id="page-44-13"></span>SERVICE

*Description* Enumeration of the kind of the service.

*Name* Crypto\_JobRedirectionInfoType

redirectionConfig

<span id="page-44-16"></span>inputKeyId

inputKeyElementId

secondaryInputKeyId

*Type* uint8

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

secondaryInputKeyElementId

*Kind* Structure

*Available via* Crypto\_GeneralTypes.h

c

*Elements*

CRYPTO\_CUSTOM\_

SIGNATUREGENERATE

SIGNATUREVERIFY

RANDOMGENERATE

CRYPTO\_KEYEXCHANGE-

CRYPTO\_KEYEXCHANGE-

4

tertiaryInputKeyId

<span id="page-45-4"></span>outputKeyId

outputKeyElementId

<span id="page-45-5"></span>secondaryOutputKeyId

key elements.

*Available via* Crypto\_GeneralTypes.h

*Name* Crypto\_AlgorithmInfoType

<span id="page-45-3"></span><span id="page-45-0"></span>family

<span id="page-45-2"></span>secondaryFamily

*Type* uint32

keyLength

<span id="page-45-1"></span>mode

*Kind* Structure

c

*Elements*

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

secondaryOutputKeyElementId *Type* uint32

tertiaryInputKeyElementId *Type* uint32

*Comment* Identifier of the key element which shall be used as secondary input

*Comment* Identifier of the key element which shall be used as tertiary input

*Comment* Identifier of the key which shall be used as tertiary input

*Comment* Identifier of the key which shall be used as output

*Description* Structure which holds the identifiers of the keys and key elements which shall be used as input

**[SWS\_Csm\_01008] Definition of datatype Crypto\_AlgorithmInfoType** d

*Type* [Crypto\\_AlgorithmFamilyType](#page-37-2) *Comment* The family of the algorithm

*Type* [Crypto\\_AlgorithmFamilyType](#page-37-2)

*Type* [Crypto\\_AlgorithmModeType](#page-39-0)

fields. AUTOSAR shall only allow valid combinations.

*Comment* The secondary family of the algorithm

*Comment* The key length in bits to be used with that algorithm

*Comment* The operation mode to be used with that algorithm

*Description* Structure which determines the exact algorithm. Note, not every algorithm needs to specify all

5

46 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Identifier of the key element which shall be used as output

*Comment* Identifier of the key which shall be used as secondary output

*Comment* Identifier of the key element which shall be used as secondary output

and output for a job and a bit structure which indicates which buffers shall be redirected to those

<span id="page-46-3"></span>0x01 Synchronous job processing

4

<span id="page-46-1"></span>**[SWS\_Csm\_01049] Definition of datatype Crypto\_ProcessingType** *Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-17-1) [SRS\\_CryptoStack\\_00101](#page-17-2)

*Range* 0x00 Asynchronous job processing

**[SWS\_Csm\_01011] Definition of datatype Crypto\_PrimitiveInfoType** d

*Type* [const Crypto\\_ServiceInfoType](#page-43-7)

*Type* [const Crypto\\_AlgorithmInfoType](#page-45-3)

*Description* Structure which contains basic information about the crypto primitive.

*Comment* Contains the enum of the used service, e.g. Encrypt

*Comment* Contains the information of the used algorithm

**[SWS\_Csm\_00478]** dAll functions need not to be reentrant. For behavior in case of a

47 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Available via* Crypto\_GeneralTypes.h

*Name* Crypto\_ProcessingType

*Available via* Crypto\_GeneralTypes.h

*Name* Crypto\_PrimitiveInfoType

*Available via* Crypto\_GeneralTypes.h

<span id="page-46-0"></span>**8.3 Function definitions**

reentrant call see [\[SWS\\_Csm\\_00017\]](#page-21-3).c

<span id="page-46-2"></span>service

algorithm

*Kind* Structure

ASYNC

SYNC

*Description* Enumeration of the processing type.

CRYPTO\_PROCESSING\_

CRYPTO\_PROCESSING\_

*Kind* Enumeration

c

d

c

c

*Elements*

<span id="page-47-0"></span>**8.3.1 General Interface**

*Service Name* Csm\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Csm.h

<span id="page-47-3"></span>**[SWS\_Csm\_00186]**

null pointer value.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Csm\_Init (

<span id="page-47-6"></span>)

per partition.

*Upstream requirements:* [SWS\\_BSW\\_00050](#page-17-3)

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-15-7)

*Syntax* void Csm\_GetVersionInfo (

)

*Service Name* Csm\_GetVersionInfo

*Service ID [hex]* 0x3b

*Sync/Async* Synchronous

d

c

d

<span id="page-47-1"></span>**[SWS\_Csm\_00646] Definition of API function Csm\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-15-4) [SRS\\_BSW\\_00358,](#page-15-5) [SRS\\_BSW\\_00414](#page-15-6)

<span id="page-47-4"></span>[const Csm\\_ConfigType\\*](#page-37-3) configPtr

*Parameters (in)* configPtr Pointer to a selected configuration structure

*Description* Initializes the CSM module. In configurations, in which Csm is assigned to more than one

dThe Configuration pointer [configPtr](#page-47-6) shall always have a null pointer value.c

The Configuration pointer [configPtr](#page-47-6) is currently not used and shall therefore be set

**[SWS\_Csm\_00659]** dIf the initialization of the CSM module fails, the CSM shall report

5

48 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[CSM\\_E\\_INIT\\_FAILED](#page-33-6) to the DET when [CsmDevErrorDetect](#page-149-1) is true.c

<span id="page-47-2"></span>**[SWS\_Csm\_00705] Definition of API function Csm\_GetVersionInfo**

<span id="page-47-5"></span>Std\_VersionInfoType\* versioninfo

partition (i.e. Csm\_MainFunctions are mapped to partitions), Csm may provide one init function

4

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

A cryptographic hash function is a deterministic procedure that takes an arbitrary block of data and returns a fixed-size bit string, the hash value, such that an accidental or intentional change to the data will change the hash value. Main properties of hash functions are that it is infeasible to find a message that has a given hash or to find two

*Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* Csm.h

<span id="page-48-0"></span>**8.3.2 Hash Interface**

different messages with the same hash.

*Service Name* Csm\_Hash

*Service ID [hex]* 0x5d

*Parameters (in)*

*Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_CryptoStack\\_00024](#page-16-4)

*Syntax* Std\_ReturnType Csm\_Hash (

)

*Sync/Async* Depends on configuration

<span id="page-48-1"></span>**[SWS\_Csm\_00980] Definition of API function Csm\_Hash**

<span id="page-48-2"></span>uint32 jobId,

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr, uint32\* resultLengthPtr

[Crypto\\_OperationModeType](#page-130-3) mode,

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perfom.

truncated hash result.

computed.

*Parameters (inout)* resultLengthPtr Holds a pointer to the memory location in which the output length

5

49 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dataLength Contains the number of bytes to be hashed.

dataPtr Contains the pointer to the data for which the hash shall be

in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be stored. If the provided length information is smaller than the total length of the hash result, the resultPtr will contain the

c

d

*Description* Returns the version information of this module.

4 *Parameters (out)* resultPtr Contains the pointer to the data where the hash value shall be stored.

A message authentication code (MAC) is a short piece of information used to authenticate a message. A MAC algorithm accepts as input a secret key and an arbitrary-length message to be authenticated, and outputs a MAC. The MAC value protects both a message's data integrity as well as its authenticity, by allowing verifiers (who also possess

E\_NOT\_OK: Request failed

*Return value* Std\_ReturnType E\_OK: Request successful

the secret key) to detect any changes to the message content.

*Upstream requirements:* [SRS\\_CryptoStack\\_00022](#page-16-5)

)

*Sync/Async* Depends on configuration

*Syntax* Std\_ReturnType Csm\_MacGenerate ( uint32 jobId,

*Service Name* Csm\_MacGenerate

*Service ID [hex]* 0x60

*Parameters (in)*

*Reentrancy* Reentrant

<span id="page-49-1"></span>**[SWS\_Csm\_00982] Definition of API function Csm\_MacGenerate**

<span id="page-49-2"></span>[Crypto\\_OperationModeType](#page-130-3) mode,

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perfom.

truncated MAC result.

computed.

*Parameters (inout)* macLengthPtr Holds a pointer to the memory location in which the output length

*Parameters (out)* macPtr Contains the pointer to the data where the MAC shall be stored. 5

50 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dataLength Contains the number of bytes to be hashed.

dataPtr Contains the pointer to the data for which the MAC shall be

in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by macPtr. When the request has finished, the actual length of the returned MAC shall be stored. If the provided length information is smaller than the total length of the MAC result, the macPtr will contain the

const uint8\* dataPtr, uint32 dataLength, uint8\* macPtr, uint32\* macLengthPtr

*Available via* Csm.h

<span id="page-49-0"></span>**8.3.3 MAC Interface**

c

d

*Description* Uses the given data to perform the hash calculation and stores the hash.

4

"invalid"

*Description* Uses the given data to perform a MAC generation and stores the MAC in the memory location

E\_NOT\_OK: Request failed

element has the wrong size

source key element

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perfom.

verified. macPtr Holds a pointer to the MAC to be verified.

*Parameters (out)* verifyPtr Holds a pointer to the memory location, which will hold the result

"invalid"

51 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* Verifies the given MAC by comparing if the MAC is generated with the given data.

macLength Contains the MAC length in BITS to be verified.

of the MAC verification.

E\_NOT\_OK: Request failed

element has the wrong size

source key element

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, a key

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

dataPtr Holds a pointer to the data for which the MAC shall be verified. dataLength Contains the number of data bytes for which the MAC shall be

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, a key

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

*Return value* Std\_ReturnType E\_OK: Request successful

pointed to by the MAC pointer.

**[SWS\_Csm\_01050] Definition of API function Csm\_MacVerify** d

const uint8\* dataPtr, uint32 dataLength, const uint8\* macPtr, uint32 macLength,

[Crypto\\_OperationModeType](#page-130-3) mode,

[Crypto\\_VerifyResultType\\*](#page-131-4) verifyPtr

*Available via* Csm.h

*Service Name* Csm\_MacVerify

*Service ID [hex]* 0x61

*Parameters (inout)* None

*Available via* Csm.h

c

*Parameters (in)*

*Reentrancy* Reentrant

*Syntax* Std\_ReturnType Csm\_MacVerify (

)

*Sync/Async* Depends on configuration

<span id="page-50-0"></span>uint32 jobId,

*Return value* Std\_ReturnType E\_OK: Request successful

c

The cipher interfaces can be used for symmetrical and asymmentrical encryption or decryption. Furthermore, it is also possible to use these interfaces for compression

> <span id="page-51-2"></span>jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perfom. dataPtr Contains the pointer to the data to be encrypted.

> > returned value shall be stored.

E\_NOT\_OK: Request failed

element has the wrong size

source key element

information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by result Ptr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, a key

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

dataLength Contains the number of bytes to encrypt. *Parameters (inout)* resultLengthPtr Holds a pointer to the memory location in which the output length

*Parameters (out)* resultPtr Contains the pointer to the data where the encrypted data shall be stored.

"invalid"

*Description* Encrypts the given data and store the ciphertext in the memory location pointed by the result

In the case of block ciphers, it shall be possible to pass a [dataLength](#page-51-2) which is not a multiple of the corresponding block size. The underlying Crypto Driver is responsible

52 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-51-1"></span>**[SWS\_Csm\_00984] Definition of API function Csm\_Encrypt**

*Upstream requirements:* [SRS\\_CryptoStack\\_00020,](#page-15-8) [SRS\\_CryptoStack\\_00021](#page-16-6)

[Crypto\\_OperationModeType](#page-130-3) mode,

<span id="page-51-0"></span>**8.3.4 CipherInterface**

d

and decompression, respectively.

*Service Name* Csm\_Encrypt

*Service ID [hex]* 0x5e

*Parameters (in)*

*Reentrancy* Reentrant

*Syntax* Std\_ReturnType Csm\_Encrypt (

)

*Sync/Async* Depends on configuration

<span id="page-51-3"></span>uint32 jobId,

*Return value* Std\_ReturnType E\_OK: Request successful

pointer.

*Available via* Csm.h

for handling these input data.

c

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr, uint32\* resultLengthPtr

<span id="page-52-1"></span>**[SWS\_Csm\_00989] Definition of API function Csm\_Decrypt**

d

*Service Name* Csm\_Decrypt

*Service ID [hex]* 0x5f

*Parameters (in)*

*Reentrancy* Reentrant

*Available via* Csm.h

c

*Syntax* Std\_ReturnType Csm\_Decrypt (

)

*Sync/Async* Depends on configuration

<span id="page-52-2"></span>uint32 jobId,

*Return value* Std\_ReturnType E\_OK: Request successful

pointed by the result pointer.

which also allows integrity checks (e.g. AES-GCM).

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr, uint32\* resultLengthPtr

*Upstream requirements:* [SRS\\_CryptoStack\\_00020,](#page-15-8) [SRS\\_CryptoStack\\_00021](#page-16-6)

[Crypto\\_OperationModeType](#page-130-3) mode,

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perfom. dataPtr Contains the pointer to the data to be decrypted.

returned value shall be stored.

data shall be stored.

E\_NOT\_OK: Request failed

element has the wrong size

source key element

information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by result Ptr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, a key

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

dataLength Contains the number of bytes to decrypt. *Parameters (inout)* resultLengthPtr Holds a pointer to the memory location in which the output length

*Parameters (out)* resultPtr Contains the pointer to the memory location where the decrypted

"invalid"

*Description* Decrypts the given encrypted data and store the decrypted plaintext in the memory location

<span id="page-52-0"></span>**8.3.5 Authenticated Encryption with Associated Data (AEAD) Interface**

AEAD (also known as Authenticated Encryption) is a block cipher mode of operation

53 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_01023] Definition of API function Csm\_AEADEncrypt** d

<span id="page-53-0"></span>[Crypto\\_OperationModeType](#page-130-3) mode, const uint8\* plaintextPtr, uint32 plaintextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength, uint8\* ciphertextPtr, uint32\* ciphertextLengthPtr,

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perfom. plaintextPtr Contains the pointer to the data to be encrypted. plaintextLength Contains the number of bytes to encrypt. associatedDataPtr Contains the pointer to the associated data.

associatedDataLength Contains the number of bytes of the associated data.

ciphertextLengthPtr Holds a pointer to the memory location in which the output length

tagLengthPtr Holds a pointer to the memory location in which the output length

returned value shall be stored.

returned value shall be stored. ciphertextPtr Contains the pointer to the data where the encrypted data shall

tagPtr Contains the pointer to the data where the Tag shall be stored.

E\_NOT\_OK: Request failed

element has the wrong size

source key element

be stored.

"invalid"

*Description* Uses the given input data to perform a AEAD encryption and stores the ciphertext and the MAC in the memory locations pointed by the ciphertext pointer and Tag pointer.

54 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

in bytes of the ciphertext is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the actual length of the

in bytes of the Tag is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, a key

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

*Service Name* Csm\_AEADEncrypt

*Syntax* Std\_ReturnType Csm\_AEADEncrypt ( uint32 jobId,

)

*Sync/Async* Depends on configuration

*Service ID [hex]* 0x62

*Parameters (in)*

*Parameters (inout)*

*Parameters (out)*

c

*Available via* Csm.h

*Reentrancy* Reentrant

uint8\* tagPtr, uint32\* tagLengthPtr

*Return value* Std\_ReturnType E\_OK: Request successful

**[SWS\_Csm\_01026] Definition of API function Csm\_AEADDecrypt** d

<span id="page-54-1"></span>[Crypto\\_OperationModeType](#page-130-3) mode, const uint8\* ciphertextPtr, uint32 ciphertextLength, const uint8\* associatedDataPtr, uint32 associatedDataLength,

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perfom. ciphertextPtr Contains the pointer to the data to be decrypted. ciphertextLength Contains the number of bytes to decrypt. associatedDataPtr Contains the pointer to the associated data. associatedDataLength Contains the length in bytes of the associated data. tagPtr Contains the pointer to the Tag to be verified.

tagLength Contains the length in bytes of the Tag to be verified.

verifyPtr Contains the pointer to the result of the verification.

E\_NOT\_OK: Request failed

element has the wrong size

source key element

returned value shall be stored. plaintextPtr Contains the pointer to the data where the decrypted data shall

in bytes of the paintext is stored. On calling this function, this parameter shall contain the size of the buffer provided by plaintext Ptr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, a key

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

*Parameters (inout)* plaintextLengthPtr Holds a pointer to the memory location in which the output length

be stored.

"invalid"

*Description* Uses the given data to perform an AEAD encryption and stores the ciphertext and the MAC in the memory locations pointed by the ciphertext pointer and Tag pointer.

A digital signature is a type of asymmetric cryptography. Digital signatures are equiva-

55 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

const uint8\* tagPtr, uint32 tagLength, uint8\* plaintextPtr, uint32\* plaintextLengthPtr, [Crypto\\_VerifyResultType\\*](#page-131-4) verifyPtr

*Return value* Std\_ReturnType E\_OK: Request successful

lent to traditional handwritten signatures in many respects.

*Service Name* Csm\_AEADDecrypt

*Syntax* Std\_ReturnType Csm\_AEADDecrypt ( uint32 jobId,

)

*Sync/Async* Depends on configuration

*Service ID [hex]* 0x63

*Parameters (in)*

*Parameters (out)*

c

*Available via* Csm.h

<span id="page-54-0"></span>**8.3.6 Signature Interface**

*Reentrancy* Reentrant

Digital signatures can be used to authenticate the source of messages as well as to prove integrity of signed messages. If a message is digitally signed, any change in the message after signature will invalidate the signature. Furthermore, there is no efficient way to modify a message and its signature to produce a new message with a valid

<span id="page-55-0"></span>**[SWS\_Csm\_00992] Definition of API function Csm\_SignatureGenerate**

<span id="page-55-1"></span>[Crypto\\_OperationModeType](#page-130-3) mode,

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perform. dataPtr Contains the pointer to the data to be signed.

returned value shall be stored.

E\_NOT\_OK: Request failed

element has the wrong size

source key element

in bytes of the signature is stored. On calling this function, this parameter shall contain the size of the buffer provided by result Ptr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, a key

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

dataLength Contains the number of bytes to sign. *Parameters (inout)* signatureLengthPtr Holds a pointer to the memory location in which the output length

*Parameters (out)* signaturePtr Contains the pointer to the data where the signature shall be stored.

*Description* Uses the given data to perform the signature calculation and stores the signature in the

memory location pointed by the result pointer.

"invalid"

56 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

const uint8\* dataPtr, uint32 dataLength, uint8\* signaturePtr, uint32\* signatureLengthPtr

*Return value* Std\_ReturnType E\_OK: Request successful

*Upstream requirements:* [SRS\\_CryptoStack\\_00023](#page-16-7)

*Syntax* Std\_ReturnType Csm\_SignatureGenerate ( uint32 jobId,

*Service Name* Csm\_SignatureGenerate

)

*Sync/Async* Depends on configuration

*Service ID [hex]* 0x76

*Parameters (in)*

*Reentrancy* Reentrant

*Available via* Csm.h

c

signature.

d

<span id="page-56-1"></span>**[SWS\_Csm\_00996] Definition of API function Csm\_SignatureVerify**

<span id="page-56-2"></span>[Crypto\\_OperationModeType](#page-130-3) mode,

[Crypto\\_VerifyResultType\\*](#page-131-4) verifyPtr

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perfom. dataPtr Contains the pointer to the data to be verified.

of the signature verification.

E\_NOT\_OK: Request failed

element has the wrong size

source key element

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, a key

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

dataLength Contains the number of data bytes.

signatureLength Contains the signature length in bytes.

*Parameters (out)* verifyPtr Holds a pointer to the memory location, which will hold the result

"invalid"

The random interface provides generation of random numbers. A random number can be generated either by a physical device (true random number generator), or by computational algorithms (pseudo random number generator). The randomness of pseudo random number generators can be increased by an appropriate selection of

**Note:** How the random generators are seeded is project specific and out of scope of this specification. If applicable, proper seeding actions shall be done prior to request

57 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* Verifies the given signature by checking if it was generated with the given data.

signaturePtr Holds a pointer to the signature to be verified.

const uint8\* signaturePtr, uint32 signatureLength,

const uint8\* dataPtr, uint32 dataLength,

*Return value* Std\_ReturnType E\_OK: Request successful

*Upstream requirements:* [SRS\\_CryptoStack\\_00023](#page-16-7)

*Syntax* Std\_ReturnType Csm\_SignatureVerify ( uint32 jobId,

*Service Name* Csm\_SignatureVerify

)

*Sync/Async* Depends on configuration

*Service ID [hex]* 0x64

*Parameters (inout)* None

*Available via* Csm.h

<span id="page-56-0"></span>**8.3.7 Random Interface**

any random numbers.

c

the seed.

*Parameters (in)*

*Reentrancy* Reentrant

d

in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned random number shall be stored. If the provided length information is smaller than the total length of the random number result, the

resultPtr will contain the truncated random number.

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_ENTROPY\\_EXHAUSTED](#page-36-8): Request failed, entropy of

of the random number generation.

random number generator is exhausted

E\_NOT\_OK: Request failed

An ECU-centralized generation of entropy is recommended, to seed random number generators. Especially if no true random number generator (TRNG) in hardware is

<span id="page-57-1"></span>**[SWS\_Csm\_01543] Definition of API function Csm\_RandomGenerate**

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

*Parameters (inout)* resultLengthPtr Holds a pointer to the memory location in which the result length

*Parameters (out)* resultPtr Holds a pointer to the memory location which will hold the result

*Description* Generate a random number and stores it in the memory location pointed by the result pointer.

To generate a random number, no streaming approach is necessary. The interface [Csm\\_RandomGenerate](#page-57-2) can be called arbitrarily often to generate multiple random

**[SWS\_Csm\_01054]** dThe operation mode of the [Csm\\_RandomGenerate](#page-57-2) function call

The following interfaces are used for key management. Basically, a key contains of one ore more key elements. A key element can be part of multiple keys. For example, this

58 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

available for generation of random numbers.

*Upstream requirements:* [SRS\\_CryptoStack\\_00019](#page-15-9)

*Syntax* Std\_ReturnType Csm\_RandomGenerate ( uint32 jobId, uint8\* resultPtr, uint32\* resultLengthPtr

*Return value* Std\_ReturnType E\_OK: Request successful

shall be set to [CRYPTO\\_OPERATIONMODE\\_SINGLECALL](#page-131-3).c

*Service Name* Csm\_RandomGenerate

*Service ID [hex]* 0x72

*Reentrancy* Reentrant

*Available via* Csm.h

<span id="page-57-0"></span>**8.3.8 Key Management Interface**

<span id="page-57-2"></span>)

*Sync/Async* Depends on configuration

d

c

numbers.

allows to derive a key element from a password with one keyId, and to use this derived

**Note:** If the actual key element to be modified is directly mapped to flash memory, there could be a bigger delay when calling the key management functions (synchronous

**[SWS\_Csm\_00974]** dIf a key management function is called, the CSM shall disable

keyId Holds the identifier of the key for which a new material shall be

keyElementPtr Holds the pointer to the key element bytes to be processed.

E\_NOT\_OK: Request failed

size does not match size of provided data

access was denied

key is not available

**Note:** In case of error observed during [Csm\\_KeyElementSet](#page-58-1) API call, the status of the key element needs to be considered as unknown. The application could explicitly

59 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-36-9):Request failed because write

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-36-10): Request failed because the

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, key element

keyElementId Holds the identifier of the key element to be written.

keyElementLength Contains the number of key element bytes.

set.

processing new jobs from the queue until the next call of the main function.c

**[SWS\_Csm\_00957] Definition of API function Csm\_KeyElementSet** d

key element for encryption with another keyId.

<span id="page-58-0"></span>**8.3.8.1 Key Setting Interface**

*Service Name* Csm\_KeyElementSet

*Service ID [hex]* 0x78

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-58-1"></span>)

*Syntax* Std\_ReturnType Csm\_KeyElementSet ( uint32 keyId, uint32 keyElementId, const uint8\* keyElementPtr, uint32 keyElementLength

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Sets the given key element bytes to the key identified by keyId.

check the key content status by calling [Csm\\_KeyGetStatus](#page-60-4).

operation)

**[SWS\_Csm\_01002]** dIf no errors are detected by Csm, the service [Csm\\_KeyEle-](#page-58-1)

*Parameters (in)* keyId Holds the identifier of the key for which a new material shall be validated.

**[SWS\_Csm\_01003]** dIf no errors are detected by Csm, the service [Csm\\_KeySet-](#page-59-0)

**[SWS\_Csm\_91075] Definition of API function Csm\_KeySetInvalid** d

*Parameters (in)* keyId Holds the identifier of the key which shall be invalidated.

*Description* Sets the key status to invalid. The key cannot be used any longer for cryptographic operations

**[SWS\_Csm\_91050]** dIf no errors are detected by Csm, the service [Csm\\_KeySet-](#page-59-1)

60 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

E\_NOT\_OK: Request failed

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypro Driver Object is busy

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypro Driver Object is busy

**[SWS\_Csm\_00958] Definition of API function Csm\_KeySetValid** d

[mentSet](#page-58-1) shall call CryIf\_KeyElementSet.c

*Syntax* Std\_ReturnType Csm\_KeySetValid ( uint32 keyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Sets the key state of the key identified by keyId to valid.

<span id="page-59-0"></span>)

[Valid](#page-59-0) shall call CryIf\_KeySetValid.c

<span id="page-59-1"></span>)

[Invalid](#page-59-1) shall call CryIf\_KeySetInvalid.c

*Syntax* Std\_ReturnType Csm\_KeySetInvalid ( uint32 keyId

*Return value* Std\_ReturnType E\_OK: Request successful

until it has been set to valid state again.

*Service Name* Csm\_KeySetInvalid

*Service ID [hex]* 0x85

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Csm\_KeySetValid

*Service ID [hex]* 0x67

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-60-0"></span>**8.3.8.2 Key Status Interface**

*Service Name* Csm\_KeyGetStatus

*Service ID [hex]* 0x83

*Parameters (inout)* None

*Available via* Csm.h

[tus](#page-60-4) shall call CryIf\_KeyGetStatus.c

<span id="page-60-1"></span>**8.3.8.3 Key Extraction Interface**

*Service Name* Csm\_KeyElementGet

*Service ID [hex]* 0x68

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

c

d

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType Csm\_KeyGetStatus ( uint32 keyId,

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Returns the key state of the key identified by keyId.

**[SWS\_Csm\_91047] Definition of API function Csm\_KeyGetStatus** d

<span id="page-60-4"></span>[Crypto\\_KeyStatusType\\*](#page-141-1) keyStatusPtr

*Parameters (in)* keyId Holds the identifier of the key for which the key state shall be returned.

*Parameters (out)* keyStatusPtr Contains the pointer to the data where the status of the key shall be stored.

**[SWS\_Csm\_91048]** dIf no errors are detected by Csm, the service [Csm\\_KeyGetSta-](#page-60-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00010,](#page-15-10) [SRS\\_CryptoStack\\_00011,](#page-15-11) [SRS\\_Cryp-](#page-16-8)

5

61 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-60-2"></span>**[SWS\_Csm\_00959] Definition of API function Csm\_KeyElementGet**

<span id="page-60-3"></span>[toStack\\_00029](#page-16-8)

*Syntax* Std\_ReturnType Csm\_KeyElementGet ( uint32 keyId, uint32 keyElementId, uint8\* keyElementPtr, uint32\* keyElementLengthPtr

E\_NOT\_OK: Request failed

length in bytes is stored. On calling this function, this parameter shall contain the buffer length in bytes of the keyElementPtr. When the request has finished, the actual size of the written input

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-36-10): Request failed, the

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-36-11): Request failed because read

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

4

*Parameters (inout)* keyElementLengthPtr Holds a pointer to the memory location in which the output buffer

*Parameters (out)* keyElementPtr Holds the pointer to the memory location where the key element

*Description* Retrieves the key element bytes from a specific key element of the key identified by the keyId

**[SWS\_Csm\_01004]** dIf no errors are detected by Csm, the service [Csm\\_KeyEle-](#page-60-3)

The underlying Crypto Driver has to decide if and how the key element bytes are ex-

<span id="page-61-1"></span>keyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

source element.

5

62 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

for the copy operation.

**[SWS\_Csm\_00969] Definition of API function Csm\_KeyElementCopy** d

*Return value* Std\_ReturnType E\_OK: Request successful

*Parameters (in)*

*Available via* Csm.h

<span id="page-61-0"></span>**8.3.8.4 Key Copying Interface**

*Service Name* Csm\_KeyElementCopy

*Service ID [hex]* 0x71

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-61-2"></span>)

*Reentrancy* Reentrant but not for the same keyId

*Syntax* Std\_ReturnType Csm\_KeyElementCopy ( uint32 keyId, uint32 keyElementId, uint32 targetKeyId, uint32 targetKeyElementId

[mentGet](#page-60-3) shall call CryIf\_KeyElementGet.c

c

tracted.

extracted.

keyId Holds the identifier of the key from which a key element shall be

keyElementId Holds the identifier of the key element to be extracted.

bytes shall be stored.

E\_NOT\_OK: Request failed

requested key element is not available

shall be copied to.

access was denied

source key element

and stores the key element in the memory location pointed by the key pointer.

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-36-10): Request failed, the

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-36-11): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-36-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

4

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* This function shall copy a key elements from one key to a target key.

shall call CryIf\_KeyElementCopy and pass on the return value.c

**[SWS\_Csm\_01034] Definition of API function Csm\_KeyCopy** d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

*Service Name* Csm\_KeyCopy

*Sync/Async* Synchronous

*Service ID [hex]* 0x73

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Syntax* Std\_ReturnType Csm\_KeyCopy (

)

*Reentrancy* Reentrant but not for same keyId

<span id="page-62-0"></span>uint32 keyId, uint32 targetKeyId

c

<span id="page-62-1"></span>targetKeyId Holds the identifier of the key whose key element shall be the

E\_NOT\_OK: Request failed

extract key element

write key element

source key element

**[SWS\_Csm\_01032]** dIf no errors are detected by Csm and the [keyId](#page-61-1) and [tar](#page-62-1)[getKeyId](#page-62-1) are located in different Crypto Drivers, the service [Csm\\_KeyElementCopy](#page-61-2)

sizes are not compatible

keyId Holds the identifier of the key whose key element shall be the

targetKeyId Holds the identifier of the key whose key element shall be the

source element.

5

63 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

destination element.

requested key element is not available

destination element. targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-36-10): Request failed, the

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-36-11): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-36-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

4

E\_NOT\_OK: Request failed

extract key element

write key element

source key element

**[SWS\_Csm\_01035]** dIf no errors are detected by Csm, the service [Csm\\_KeyCopy](#page-62-0)

**Note:** Because there are no checks by Csm and CryIf intended related to key elements

• sizes of target key elements are greater or equal to the sizes of the corresponding

• access rights of source and target key elements are allowing a copy between different Crypto drivers via Crypto\_KeyElementGet and Crypto\_KeyEle-

inconsistent states of target keys are possible in case of an inappropriate configuration. Those inconsistencies have to be identified during development, and should be

**[SWS\_Csm\_91025] Definition of API function Csm\_KeyElementCopyPartial** d

*Parameters (in)* keyId Holds the identifier of the key whose key element shall be the

5

64 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

source element for copy operation.

<span id="page-63-0"></span>uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength,

sizes are not compatible

requested key element is not available

*Return value* Std\_ReturnType E\_OK: Request successful

shall call CryIf\_KeyCopy and pass on the return value.c

*Available via* Csm.h

during [Csm\\_KeyCopy](#page-62-0) (e.g.

mentGet)

addressed by configuration.

*Service ID [hex]* 0x79

*Sync/Async* Synchronous

*Service Name* Csm\_KeyElementCopyPartial

)

*Reentrancy* Reentrant, but not for the same keyId

*Syntax* Std\_ReturnType Csm\_KeyElementCopyPartial ( uint32 keyId, uint32 keyElementId,

> uint32 targetKeyId, uint32 targetKeyElementId

source key elements

c

*Description* This function shall copy all key elements from the source key to a target key.

4

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

[TargetOffset](#page-64-0) properly.

source data.c

[Length](#page-64-1)).c

mentCopyPartial and pass on the return value.c

c

*Return value* Std\_ReturnType E\_OK: Request successful

keyElementId Holds the identifier of the key element which shall be the source

keyElementSourceOffset This is the offset of the source key element indicating the start index of the copy operation. keyElementTargetOffset This is the offset of the destination key element indicating the start index of the copy operation.

targetKeyId Holds the identifier of the key whose key element shall be the

E\_NOT\_OK: Request failed

extract key element

write key element

source key element

destination. The offset into the target key is also specified with this function.

*Description* Copies a key element to another key element in the same crypto driver. The keyElementSource

**Note:** A Concatenation of partial keys into one key element is possible by calling [Csm\\_KeyElementCopyPartial](#page-63-0) multiple times and adjusting [keyElement-](#page-64-0)

**[SWS\_Csm\_91019]** dIf no errors are detected by Csm shall call CryIf\_KeyEle-

**[SWS\_Csm\_91020]** dIf the current length of the target key element is greater or equal than ([keyElementTargetOffset](#page-64-0) + [keyElementCopyLength](#page-64-1)), the key element length remains unchanged and the target data is overwritten with the contents of the

**[SWS\_Csm\_91021]** dIf the current length of the target key element is lower than [\(](#page-64-0) [keyElementTargetOffset](#page-64-0) + [keyElementCopyLength](#page-64-1)) and the maximum length of the key element is greater or equal than ([keyElementTargetOffset](#page-64-0) + [keyEle](#page-64-1)[mentCopyLength](#page-64-1)), then the source data shall be copied into the target key element and the length shall be set to ([keyElementTargetOffset](#page-64-0) + [keyElementCopy-](#page-64-1)

65 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

sizes are not compatible

requested key element is not available

Offset and keyElementCopyLength allows to copy just a part of the source key element into the

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-36-10): Request failed, the

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-36-11): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-36-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

<span id="page-64-1"></span><span id="page-64-0"></span>for the copy operation.

keyElementCopyLength Specifies the number of bytes that shall be copied.

destination element. targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

**[SWS\_Csm\_91022]** dIf the maximum length of the target key element is lower than [\(](#page-64-0) [keyElementTargetOffset](#page-64-0) + [keyElementCopyLength](#page-64-1)) then the copy operation shall not be performed and the function shall return with the error code [CRYPTO\\_E\\_-](#page-36-6)

The key generation interface is used to generate a key into the key element [CRYPTO\\_-](#page-29-1) [KE\\_KEYGENERATE\\_KEY](#page-29-1) according to the algorithm defined in the key element

The key will be generated from the random value that is located in the key element

The random value can be generated, for example, with the function [Csm\\_Random-](#page-57-2)[Generate](#page-57-2) and must be stored in [CRYPTO\\_KE\\_KEYGENERATE\\_SEED](#page-29-3) before the key

It is important to check the quality of the randomness and its entropy of the seed, which depends on the used hardware, and software of a stack. The randomness has a major

The key element with the id=[CRYPTO\\_KE\\_KEYGENERATE\\_ALGORITHM](#page-29-2) contains a type from [Crypto\\_AlgorithmFamilyType](#page-37-2), e.g. [CRYPTO\\_ALGOFAM\\_AES](#page-38-0), [CRYPTO\\_AL-](#page-38-1)[GOFAM\\_RSA](#page-38-1) or [CRYPTO\\_ALGOFAM\\_ED25519](#page-38-2), that allows to generate an adequate key.

As a counter example, the algorithm family type [CRYPTO\\_ALGOFAM\\_SHA2\\_256](#page-37-4) is not

For the key element [CRYPTO\\_KE\\_KEYGENERATE\\_KEY](#page-29-1) the key element configuration item CryptoKeyElement/CryptoKeyElementFormat indicates the format of the

*Parameters (in)* keyId Holds the identifier of the key for which a new seed shall be

generated. 5

66 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

adequate because it provides no hint what key shall be generated.

**[SWS\_Csm\_01051] Definition of API function Csm\_RandomSeed** d

[KEY\\_SIZE\\_MISMATCH](#page-36-6).c

<span id="page-65-1"></span>**8.3.8.5 Key Generation Interface**

[CRYPTO\\_KE\\_KEYGENERATE\\_SEED](#page-29-3).

*Service Name* Csm\_RandomSeed

*Service ID [hex]* 0x69

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Csm\_RandomSeed (

)

*Reentrancy* Reentrant but not for same keyId

<span id="page-65-0"></span>uint32 keyId,

const uint8\* seedPtr, uint32 seedLength

generation is triggered.

generated key.

[CRYPTO\\_KE\\_KEYGENERATE\\_ALGORITHM](#page-29-2).

impact on the quality of the generated key material.

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

4

"invalid"

**[SWS\_Csm\_01052]** dIf no errors are detected by Csm, the service [Csm\\_RandomSeed](#page-65-0)

*Parameters (in)* keyId Holds the identifier of the key for which a new material shall be generated.

"invalid"

**[SWS\_Csm\_01005]** dIf no errors are detected by Csm, the service [Csm\\_KeyGener-](#page-66-1)

67 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

E\_NOT\_OK: Request failed

source key element

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

*Description* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

<span id="page-66-0"></span>**[SWS\_Csm\_00955] Definition of API function Csm\_KeyGenerate** *Upstream requirements:* [SRS\\_CryptoStack\\_00026,](#page-16-9) [SRS\\_CryptoStack\\_00027](#page-16-10)

*Return value* Std\_ReturnType E\_OK: Request successful

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

shall call CryIf\_RandomSeed.c

*Service Name* Csm\_KeyGenerate

*Service ID [hex]* 0x6a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

[ate](#page-66-1) shall call CryIf\_KeyGenerate.c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Csm\_KeyGenerate ( uint32 keyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Generates new key material and store it in the key identified by keyId.

<span id="page-66-1"></span>)

*Reentrancy* Reentrant but not for same keyId

c

d

c

feed the seed. seedLength Contains the length of the seed in bytes.

seedPtr Holds a pointer to the memory location which contains the data to

E\_NOT\_OK: Request failed

source key element

In cryptography, a key derivation function (or KDF) is a function, which derives one or more secret keys from a secret value and/or other known information such as a

Specification of input keys that are protected by hardware means can be achieved by

*Parameters (in)* keyId Holds the identifier of the key which is used for key derivation.

key.

targetKeyId Holds the identifier of the key which is used to store the derived

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-36-11): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-36-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

E\_NOT\_OK: Request failed

extract key element

write key element

sizes are not compatible

key contains the key elements for the password and salt. The derived key is stored in the key

source key element

"invalid"

*Description* Derives a new key by using the key elements in the given key identified by the keyId. The given

element with the id 1 of the key identified by targetCryptoKeyId.

**[SWS\_Csm\_01018]** dIf no errors are detected by Csm, the service [Csm\\_KeyDerive](#page-67-2)

**[SWS\_Csm\_01019]** dIf the number of iterations for the key derivation is needed by the Crypto Driver, it shall be stored in the key element [CRYPTO\\_KE\\_KEYDERIVATION\\_-](#page-29-4)

68 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-67-1"></span>**[SWS\_Csm\_00956] Definition of API function Csm\_KeyDerive**

<span id="page-67-0"></span>**8.3.8.6 Key Derivation Interface**

passphrase or cryptographic key.

*Service Name* Csm\_KeyDerive

*Service ID [hex]* 0x6b

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

shall call CryIf\_KeyDerive.c

[ITERATIONS](#page-29-4).c

c

*Sync/Async* Synchronous

d

using the [Csm\\_KeyDerive](#page-67-2) interface.

*Upstream requirements:* [SRS\\_CryptoStack\\_00103](#page-17-4)

*Syntax* Std\_ReturnType Csm\_KeyDerive (

)

*Reentrancy* Reentrant, but not for same keyId

<span id="page-67-2"></span>uint32 keyId, uint32 targetKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

Two users that each have a private secret can use a key exchange protocol to obtain a common secret, e.g. a key for a symmetric-key algorithm, without telling each other their private secret and without any listener being able to obtain the common secret or

The functions [Csm\\_KeyExchangeCalcPubVal](#page-69-1) / [Csm\\_JobKeyExchangeCalcPub-](#page-73-0)[Val](#page-73-0) and [Csm\\_KeyExchangeCalcSecret](#page-70-2) / [Csm\\_JobKeyExchangeCalcSecret](#page-74-1)

This allows two partners, Alice and Bob, to generate private and public key material, to exchange public parts so that both parties can generate at the end a common shared secret. This shared secret can further be used, e.g. for symmetric data operation such

The public and private key material can either be based on prime based large number

The CSM key exchange functions require a key with key elements according to [\[SWS\\_Csm\\_01022\]](#page-29-0), in the line of Crypto Service "Key Exchange". The key elements [CRYPTO\\_KE\\_KEYEXCHANGE\\_BASE](#page-29-5), [CRYPTO\\_KE\\_KEYEXCHANGE\\_PRIVKEY](#page-29-6) and [CRYPTO\\_KE\\_KEYEXCHANGE\\_OWNPUBKEY](#page-29-7) are used to hold the public/private key

These values can either be pre-defined and set by [Csm\\_KeyElementSet](#page-58-1) followed by [Csm\\_KeySetValid](#page-59-0) or generated. For example, these key values can be generated by [Csm\\_KeyGenerate](#page-66-1) and then copied with [Csm\\_KeyElementCopy](#page-61-2) to the correspond-

In a first step, Alice will call [Csm\\_KeyExchangeCalcPubVal](#page-69-1) / [Csm\\_JobKeyEx](#page-73-0)[changeCalcPubVal](#page-73-0) and send the results to Bob (exchanged data may need to be

It should be noted, that if [Csm\\_KeyExchangeCalcPubVal](#page-69-1) is called but no valid key material exists (key is not valid or essential key elements have length=0), the function

If needed, Bob will put received key material from Alice into the corresponding key elements. He will also call [Csm\\_KeyExchangeCalcPubVal](#page-69-1) to generate his shared value that needs to be sent to Alice. Afterwards, Bob can call [Csm\\_KeyExchangeCalcSe](#page-70-2)[cret](#page-70-2) to generate the common secret. This value will be placed into the key element

When Alice receives the public value from Bob, it will call [Csm\\_KeyExchangeCalcSe](#page-70-2)[cret](#page-70-2) and provides the value from Bob in the parameter of the function. The common shared secret will be generated by this function into the key element [CRYPTO\\_KE\\_-](#page-29-8)

Depending on the algorithm, Bob needs to send key material to Alice to allow her to

69 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

as it is used with RSA or on elliptic curve (so-called elliptic-curve diffie-hellman).

<span id="page-68-0"></span>**8.3.8.7 Key Exchange Interface**

as data encryption or MAC generation.

are used to support Diffie-Hellman (DH) key exchange.

ing key elements, followed by a call to [Csm\\_KeySetValid](#page-59-0).

shall generate the necessary key material and continue as normal.

signed and/or encrypted depending on the protocol).

[CRYPTO\\_KE\\_KEYEXCHANGE\\_SHAREDVALUE](#page-29-8).

[KEYEXCHANGE\\_SHAREDVALUE](#page-29-8).

generate the common shared secret.

their private secrets.

material.

DH(E) ECDH(E)

The key element [CRYPTO\\_KE\\_KEYEXCHANGE\\_ALGORITHM](#page-29-9) specifies the Diffie-Hellman algorithm. The key element value is of type [Crypto\\_AlgorithmFamily-](#page-37-2)[Type](#page-37-2), for example [CRYPTO\\_ALGOFAM\\_DH](#page-38-3) (for modulo based DH) or [CRYPTO\\_ALGO-](#page-38-2)

Additional elliptic curve parameter can be specified with the additional key element

[CRYPTO\\_KE\\_KEYEXCHANGE\\_BASE](#page-29-5) Modulo Generator point [CRYPTO\\_KE\\_KEYEXCHANGE\\_PRIVKEY](#page-29-6) Local exponent Private key [CRYPTO\\_KE\\_KEYEXCHANGE\\_OWNPUBKEY](#page-29-7) Generator Public key

<span id="page-69-0"></span>**[SWS\_Csm\_00966] Definition of API function Csm\_KeyExchangeCalcPubVal**

*Parameters (in)* keyId Holds the identifier of the key which shall be used for the key

*Parameters (inout)* publicValueLengthPtr Holds a pointer to the memory location in which the public value

*Parameters (out)* publicValuePtr Contains the pointer to the data where the public value shall be stored.

"invalid"

*Description* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

**[SWS\_Csm\_01020]** dIf no errors are detected by Csm, the service [Csm\\_KeyEx-](#page-69-1)

70 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[changeCalcPubVal](#page-69-1) shall call CryIf\_KeyExchangeCalcPubVal.c

exchange protocol.

returned value shall be stored.

E\_NOT\_OK: Request failed

source key element

length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by public ValuePtr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

[FAM\\_ED25519](#page-38-2) (for ECDH(E)).

d

c

[CRYPTO\\_KE\\_KEYEXCHANGE\\_CURVETYPE](#page-29-10).

*Upstream requirements:* [SRS\\_CryptoStack\\_00028](#page-16-11)

*Service Name* Csm\_KeyExchangeCalcPubVal

)

*Reentrancy* Reentrant but not for same keyId

*Service ID [hex]* 0x6c

*Available via* Csm.h

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Csm\_KeyExchangeCalcPubVal ( uint32 keyId,

*Return value* Std\_ReturnType E\_OK: Request successful

<span id="page-69-1"></span>uint8\* publicValuePtr, uint32\* publicValueLengthPtr

The other key elements have the following meaning:

<span id="page-70-1"></span>**[SWS\_Csm\_00967] Definition of API function Csm\_KeyExchangeCalcSecret**

<span id="page-70-2"></span>const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

keyId Holds the identifier of the key which shall be used for the key

partnerPublicValuePtr Holds the pointer to the memory location which contains the partner's public value.

partnerPublicValueLength Contains the length of the partner's public value in bytes.

E\_NOT\_OK: Request failed

by the keyId and the partner public key. The shared secret key is stored as a key element in the

source key element

"invalid"

*Description* Calculates the shared secret key for the key exchange with the key material of the key identified

**[SWS\_Csm\_01006]** dIf no errors are detected by Csm, the service [Csm\\_KeyEx-](#page-70-2)

<span id="page-70-3"></span>5

71 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[changeCalcSecret](#page-70-2) shall call CryIf\_KeyExchangeCalcSecret.c

**[SWS\_Csm\_91027] Definition of API function Csm\_JobKeySetValid** d

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

exchange protocol.

*Upstream requirements:* [SRS\\_CryptoStack\\_00028](#page-16-11)

*Syntax* Std\_ReturnType Csm\_KeyExchangeCalcSecret ( uint32 keyId,

*Return value* Std\_ReturnType E\_OK: Request successful

same key.

<span id="page-70-0"></span>**8.3.9 Cryptographic Primitives and Schemes**

*Syntax* Std\_ReturnType Csm\_JobKeySetValid ( uint32 jobId

*Service Name* Csm\_JobKeySetValid

*Service ID [hex]* 0x7a

)

*Sync/Async* Depends on configuration

*Service Name* Csm\_KeyExchangeCalcSecret

)

*Reentrancy* Reentrant but not for same keyId

*Service ID [hex]* 0x6d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

*Parameters (in)*

*Sync/Async* Synchronous

d

c

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypro Driver Object is busy

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, Crypro Driver Object is busy

4

E\_NOT\_OK: Request failed

E\_NOT\_OK: Request failed

jobId Holds the identifier of the job using the CSM service.

feed the seed.

seedLength Contains the length of the seed in bytes.

5

72 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

seedPtr Holds a pointer to the memory location which contains the data to

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

*Description* Stores the key if necessary and sets the key state of the key identified by keyId to valid.

**[SWS\_Csm\_91002] Definition of API function Csm\_JobKeySetInvalid** d

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

*Description* Sets the key status to invalid. The key cannot be used any longer for cryptographic operations

*Return value* Std\_ReturnType E\_OK: Request successful

*Syntax* Std\_ReturnType Csm\_JobKeySetInvalid ( uint32 jobId

*Return value* Std\_ReturnType E\_OK: Request successful

until it has been set to valid state again.

**[SWS\_Csm\_91028] Definition of API function Csm\_JobRandomSeed** d

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

*Service ID [hex]* 0x84

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

*Service ID [hex]* 0x7b

*Parameters (inout)* None

*Parameters (in)*

*Reentrancy* Reentrant

*Reentrancy* Reentrant

*Service Name* Csm\_JobKeySetInvalid

<span id="page-71-0"></span>)

*Sync/Async* Depends on configuration

*Service Name* Csm\_JobRandomSeed

)

*Sync/Async* Depends on configuration

*Syntax* Std\_ReturnType Csm\_JobRandomSeed ( uint32 jobId,

> <span id="page-71-1"></span>const uint8\* seedPtr, uint32 seedLength

c

c

4

"invalid"

*Description* Provides a new seed for the specified key that is used for an associated random number

**[SWS\_Csm\_91029] Definition of API function Csm\_JobKeyGenerate** d

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

E\_NOT\_OK: Request failed

E\_NOT\_OK: Request failed

targetKeyId Holds the identifier of the key which is used to store the derived

source key element

"invalid"

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

source key element

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

*Return value* Std\_ReturnType E\_OK: Request successful

generator.

*Syntax* Std\_ReturnType Csm\_JobKeyGenerate ( uint32 jobId

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Generates new key material and stores it in the key identified by keyId.

**[SWS\_Csm\_91030] Definition of API function Csm\_JobKeyDerive** d

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

key. 5

73 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Parameters (out)* None

*Available via* Csm.h

*Service ID [hex]* 0x7c

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

*Service ID [hex]* 0x7d

*Reentrancy* Reentrant

*Service Name* Csm\_JobKeyDerive

<span id="page-72-1"></span>)

*Sync/Async* Depends on configuration

*Syntax* Std\_ReturnType Csm\_JobKeyDerive ( uint32 jobId, uint32 targetKeyId

*Reentrancy* Reentrant

*Service Name* Csm\_JobKeyGenerate

<span id="page-72-0"></span>)

*Sync/Async* Depends on configuration

c

c

4

E\_NOT\_OK: Request failed

extract key element

write key element

sizes are not compatible

key contains the key elements for the password and salt. The derived key is stored in the key

source key element

"invalid"

*Description* Derives a new key by using the key elements in the given key identified by the keyId. The given

element with the id 1 of the key identified by targetCryptoKeyId.

**[SWS\_Csm\_91031] Definition of API function Csm\_JobKeyExchangeCalcPubVal**

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-36-11): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-36-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by public ValuePtr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

returned value shall be stored.

E\_NOT\_OK: Request failed

source key element

*Return value* Std\_ReturnType E\_OK: Request successful

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

*Service ID [hex]* 0x7e

*Reentrancy* Reentrant

*Available via* Csm.h

*Service Name* Csm\_JobKeyExchangeCalcPubVal

)

*Sync/Async* Depends on configuration

*Syntax* Std\_ReturnType Csm\_JobKeyExchangeCalcPubVal ( uint32 jobId,

*Return value* Std\_ReturnType E\_OK: Request successful

<span id="page-73-0"></span>uint8\* publicValuePtr, uint32\* publicValueLengthPtr

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

*Parameters (inout)* publicValueLengthPtr Holds a pointer to the memory location in which the public value

*Parameters (out)* publicValuePtr Contains the pointer to the data where the public value shall be stored.

"invalid"

*Description* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

74 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

c

d

c

**[SWS\_Csm\_91032] Definition of API function Csm\_JobKeyExchangeCalcSecret**

jobId Holds the identifier of the job using the CSM service. partnerPublicValuePtr Holds the pointer to the memory location which contains the partner's public value.

partnerPublicValueLength Contains the length of the partner's public value in bytes.

E\_NOT\_OK: Request failed

by the keyId and the partner public key. The shared secret key is stored as a key element in the

source key element

"invalid"

*Description* Calculates the shared secret key for the key exchange with the key material of the key identified

**[SWS\_Csm\_91115] Definition of API function Csm\_JobKeyWrap** d

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

*Parameters (inout)* ciphertextLengthPtr Contains the length in bytes of the wrapped key.

*Parameters (out)* ciphertextPtr References the data of the wrapped key.

sourceKeyId Holds the identifier of the key to be wrapped.

authenticatorPtr References the data of the authenticator. 5

75 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

authenticatorLengthPtr Contains the length in bytes of the authenticator.

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

<span id="page-74-1"></span>const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

*Service Name* Csm\_JobKeyExchangeCalcSecret

)

*Sync/Async* Depends on configuration

*Service ID [hex]* 0x7f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

*Service ID [hex]* 0x89

*Reentrancy* Reentrant

*Service Name* Csm\_JobKeyWrap

*Parameters (in)*

*Reentrancy* Reentrant

*Syntax* Std\_ReturnType Csm\_JobKeyExchangeCalcSecret ( uint32 jobId,

*Return value* Std\_ReturnType E\_OK: Request successful

same key.

*Syntax* Std\_ReturnType Csm\_JobKeyWrap (

)

*Sync/Async* Depends on configuration

<span id="page-74-0"></span>uint32 jobId, uint32 sourceKeyId, uint8\* ciphertextPtr, uint32\* ciphertextLengthPtr, uint8\* authenticatorPtr, uint32\* authenticatorLengthPtr

d

c

4

"invalid"

*Description* Wraps the plaintext key given by sourceKeyId (in the key element with the id 1) with the key

authenticatorLengthPtr shall be set to zero.

**[SWS\_Csm\_91111] Definition of API function Csm\_JobKeyUnwrap** d

<span id="page-75-0"></span>const uint8\* ciphertextPtr, uint32 ciphertextLength, const uint8\* authenticatorPtr, uint32 authenticatorLength, [Crypto\\_VerifyResultType\\*](#page-131-4) verifyPtr

*Available via* Csm.h

*Service ID [hex]* 0x8A

*Parameters (inout)* None

*Parameters (in)*

*Reentrancy* Reentrant

*Service Name* Csm\_JobKeyUnwrap

)

*Sync/Async* Depends on configuration

*Syntax* Std\_ReturnType Csm\_JobKeyUnwrap ( uint32 jobId, uint32 targetKeyId,

c

E\_NOT\_OK: Request failed

extract key element

source key element

jobId Holds the identifier of the job using the CSM service.

authenticatorLength Contains the length in bytes of the authenticator.

written. ciphertextPtr References the data of the wrapped key. ciphertextLength Contains the length in bytes of the wrapped key. authenticatorPtr References the data of the authenticator.

5

76 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Parameters (out)* verifyPtr Contains the pointer to the result of the verification.

targetKeyId Holds the identifier of the slot where the plaintext key shall be

been canceled.

sizes are not compatible

wrapping key associated with the jobId. The wrapped key will be written to ciphertextPtr. If the algorithm does provide an authenticator this will be written to authenticatorPtr. If the algorithm has no authenticator or the algorithm has an authenticator and no authentication shall be done,

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-36-11): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-36-7): Request failed because of uninitialized

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-36-12): Request failed because the job has

*Return value* Std\_ReturnType E\_OK: Request successful

4

"invalid"

*Description* Unwraps the wrapped key given by the ciphertextPtr with the key wrapping key associated with

verifyPtr will be set to CRYPTO\_E\_VER\_OK.

**[SWS\_Csm\_91063] Definition of API function Csm\_SaveContextJob** d

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

*Return value* Std\_ReturnType E\_OK: Context data successfully provided.

*Parameters (inout)* contextBufferLengthPtr Pointer to the buffer, where the length value is located. As input

*Parameters (out)* contextBufferPtr Pointer to the buffer in the application where the context data

valid.

*Description* The Crypto Driver stores the internal context of the respective crypto operation to the context

**[SWS\_Csm\_91067]** dIf [Csm\\_SaveContextJob](#page-76-1) is called and the job is active, CSM shall put [contextBufferPtr](#page-76-2) to

77 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-76-2"></span>shall be stored to.

<span id="page-76-1"></span>uint8\* contextBufferPtr, uint32\* contextBufferLengthPtr

E\_NOT\_OK: Request failed

sizes are not compatible

the jobId. The unwrapped key will be written to targetKeyId in the element with the Id 1. If an authentication shall be done, the authenticator shall be referenced with authenticatorPtr. If the algorithm has no authenticator or the algorithm has an authenticator and no authentication shall be done, authenticatorLengthPtr shall be set to zero. If the algorithm has no authentication,

write key element

been canceled.

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-36-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-36-5): Request failed, the key's state is

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-36-6): Request failed, key element

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-36-12): Request failed because the job has

data it provides the maximum length of data available in context BufferPtr. As output data it provides the actual length of data located in contextBufferPtr (or 0 in case of a failure)

E\_NOT\_OK: Context data could not be provided; values are not

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy

*Return value* Std\_ReturnType E\_OK: Request successful

*Available via* Csm.h

<span id="page-76-0"></span>**8.3.10 Context Save and Restore**

*Service Name* Csm\_SaveContextJob

*Service ID [hex]* 0x86

*Reentrancy* Reentrant

*Available via* Csm.h

c

)

Buffer.

*Sync/Async* Depends on configuration

*Syntax* Std\_ReturnType Csm\_SaveContextJob ( uint32 jobId,

c

job.PrimitiveInputOutput.outputPtr and contextOutputLength-Ptr into job.PrimitiveInputOutput.outputLengthPtr, set job- >jobPrimitiveInputOutput->mode to [CRYPTO\\_OPERATIONMODE\\_SAVE\\_-](#page-131-5) [CONTEXT](#page-131-5) and call CryIf\_ProcessJob with the corresponding channelId of this job and a pointer to the job itself. Any return value from this function call shall be

jobId Holds the identifier of the job where context shall be requested

contextBufferLength Provides the length of context data that are located in context

contextBufferPtr Pointer to the buffer, where the context data are located that shall

state so that further crypto operation of this crypto service will continue at the exact point when

E\_NOT\_OK: Context data could not be restored. [CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy

**[SWS\_Csm\_91064] Definition of API function Csm\_RestoreContextJob** d

<span id="page-77-1"></span>from.

<span id="page-77-2"></span>be restored.

BufferPtr.

*Description* The Crypto Driver extracts the context data from the contextBuffer and restores the internal

**[SWS\_Csm\_91068]** dIf [Csm\\_RestoreContextJob](#page-77-0) is called and the job is active, CSM shall put [contextBufferPtr](#page-77-1) into job.PrimitiveInputOutput.inputPtr and [contextBufferLength](#page-77-2) into job.PrimitiveInputOutput.inputLength, set job->jobPrimitiveInputOutput->mode to [CRYPTO\\_OPERATIONMODE\\_RE-](#page-131-6)[STORE\\_CONTEXT](#page-131-6) and call CryIf\_ProcessJob with the corresponding channelId of this job and a pointer to the job itself. Any return value from this function call shall

78 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-77-0"></span>const uint8\* contextBufferPtr, uint32 contextBufferLength

*Return value* Std\_ReturnType E\_OK: Context data successfully restored.

the context was taken.

provided back to the application.c

*Service ID [hex]* 0x87

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

be provided back to the application.c

*Parameters (in)*

c

*Reentrancy* Reentrant

*Service Name* Csm\_RestoreContextJob

)

*Sync/Async* Depends on configuration

*Syntax* Std\_ReturnType Csm\_RestoreContextJob ( uint32 jobId,

<span id="page-78-0"></span>**8.3.11 Job Cancellation Interface**

*Service Name* Csm\_CancelJob

*Service ID [hex]* 0x6f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Csm.h

c

[CANCELED](#page-36-12).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Csm\_CancelJob ( uint32 job,

)

**[SWS\_Csm\_00968] Definition of API function Csm\_CancelJob** d

<span id="page-78-1"></span>[Crypto\\_OperationModeType](#page-130-3) mode

*Parameters (in)* job Holds the identifier of the job to be canceled

*Description* Cancels the job processing from asynchronous or streaming jobs.

E\_NOT\_OK if the [Csm\\_CancelJob](#page-78-1) is called for a synchronous job.c

of the job's closing callback shall be [CRYPTO\\_E\\_JOB\\_CANCELED](#page-36-12).c

driver could potentially still write to the output buffer(s).

CryIf\_CancelJob to cancel a potential job in the driver.c

mode Not used, just for interface compatibility provided.

potentially from crypto driver hardware.

notified via a negative job's closing callback.

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-36-12): Immediate cancelation not possible. The cancelation will be done at next suitable processing step and

E\_NOT\_OK: Request failed

*Return value* Std\_ReturnType E\_OK: Request successful. Job removed from any queue and

**[SWS\_Csm\_01086]** dIf development error detection for the CSM is enabled: The function [Csm\\_CancelJob](#page-78-1) shall raise the error [CSM\\_E\\_PROCESSING\\_MODE](#page-33-7) and return

**[SWS\_Csm\_01021]** dThe Csm shall remove the job from its own queue or call

**[SWS\_Csm\_01030]** dIn case the CryIf\_CancelJob returns E\_OK, the job's closing callback CallbackNotification shall be called with a result value of [CRYPTO\\_E\\_JOB\\_-](#page-36-12)

**[SWS\_Csm\_01087]** dIn case the CryIf\_CancelJob returns [CRYPTO\\_E\\_JOB\\_CAN-](#page-36-12)[CELED](#page-36-12) (i.e. the job was not instantly cancled) the CSM shall postpone the call of the job's closing callback until the next call of [Csm\\_CallbackNotification](#page-81-3). The result

**Note:** In case the crypto driver does not support an instant cancelation of the job, the application need to wait for the job's closing callback to free the buffers. The crypto

79 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-79-0"></span>**8.3.12 Custom Interface**

<span id="page-79-1"></span>**8.3.12.1 Custom Service Interface**

*Service Name* Csm\_CustomService

)

*Sync/Async* Depends on configuration *Reentrancy* Reentrant for different jobId

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Parameters (in)*

*Parameters (out)*

*Syntax* Std\_ReturnType Csm\_CustomService ( uint32 jobId,

Security related services that are not supported by the existing CSM service interfaces can be realized by the custom service. The purpose of this service is not specified and can be customized by a vendor. It is recommended to align the settings of a particular custom service in a Crypto Driver profile (see SWS Crypto Driver [\[4\]](#page-12-6), Chapter 7.5.2).

**[SWS\_Csm\_91107] Definition of API function Csm\_CustomService** d

<span id="page-79-2"></span>[Crypto\\_OperationModeType](#page-130-3) mode,

const uint8\* secondaryInputPtr, uint32 secondaryInputLength, const uint8\* tertiaryInputPtr, uint32 tertiaryInputLength,

jobId ID of the job which is dispatched for custom processing

targetKeyId Holds the target key id for the custom job

secondaryInputLength Contains the secondary input length in bytes.

tertiaryInputLength Contains the tertiary input length in bytes.

inputLength Contains the input length in bytes. secondaryInputPtr Pointer to the secondary input data.

tertiaryInputPtr Pointer to the tertiary input data.

outputLengthPtr Contains the output length in bytes. secondaryOutputPtr Pointer to the secondary output data.

verifyPtr Pointer to the verification result

5

80 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

outputPtr Pointer to the output data.

secondaryOutputLength

*Return value* Std\_ReturnType E\_OK: Request successful

Ptr

inputPtr Pointer to the input data.

mode Indicates which operation mode(s) to perform for the custom Job

Contains the secondary output length in bytes.

[CRYPTO\\_E\\_BUSY](#page-36-4): Request failed, service is still busy [CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-36-13): Custom processing failed.

E\_NOT\_OK: Request failed

uint32 targetKeyId, const uint8\* inputPtr, uint32 inputLength,

uint8\* outputPtr, uint32\* outputLengthPtr, uint8\* secondaryOutputPtr, uint32\* secondaryOutputLengthPtr, [Crypto\\_VerifyResultType\\*](#page-131-4) verifyPtr

4

*Description* Dispatches security related jobs for custom execution in a secure environment

**[SWS\_Csm\_91108] Definition of API function Csm\_CustomSync** d

dispatchId unique id to identify the request

keyElementId key element id

targetKeyElementId –

secondaryOutputLength

*Return value* Std\_ReturnType E\_OK: Request successful

Ptr

targetKeyId Holds the target key id

inputPtr Pointer to the input data.

outputPtr Pointer to the output data.

*Description* Requests the execution of a function that is specified by the given dispatch id.

inputLength Contains the input length in bytes.

outputLengthPtr Contains the output length in bytes. secondaryOutputPtr Pointer to the secondary output data.

is still busy

81 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Contains the secondary output length in bytes.

[CRYPTO\\_E\\_BUSY](#page-36-4): The service request failed because the service

[CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-36-13): Custom processing failed

E\_NOT\_OK: Request failed

keyId key Id of the key the certificate is stored

<span id="page-80-1"></span>uint32 dispatchId, uint32 keyId, uint32 keyElementId, uint32 targetKeyId, uint32 targetKeyElementId, const uint8\* inputPtr, uint32 inputLength, uint8\* outputPtr, uint32\* outputLengthPtr, uint8\* secondaryOutputPtr, uint32\* secondaryOutputLengthPtr

*Available via* Csm.h

<span id="page-80-0"></span>**8.3.12.2 Custom Sync Interface**

*Service Name* Csm\_CustomSync

*Syntax* Std\_ReturnType Csm\_CustomSync (

)

*Service ID [hex]* 0x88

*Parameters (inout)* None

*Available via* Csm.h

*Parameters (in)*

*Parameters (out)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

**[SWS\_Csm\_91110]** dIf no errors are detected by Csm, the service [Csm\\_CustomSync](#page-80-1)

<span id="page-81-2"></span>**[SWS\_Csm\_00970] Definition of API function Csm\_CallbackNotification**

shall call CryIf\_CustomSync.c

<span id="page-81-0"></span>**8.4 Callback notifications**

*Service Name* Csm\_CallbackNotification

*Service ID [hex]* 0x70

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Csm.h

the configured callback function.c

<span id="page-81-1"></span>**8.5 Scheduled functions**

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

d

c

This is a list of functions provided for other modules.

*Syntax* void Csm\_CallbackNotification (

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-15-12) [SRS\\_BSW\\_00360](#page-15-13)

<span id="page-81-3"></span>[Crypto\\_JobType\\*](#page-40-0) job, [Crypto\\_ResultType](#page-132-1) result

*Parameters (in)* job Holds a pointer to the job, which has finished.

result Contains the result of the cryptographic operation.

*Description* Notifies the CSM that a job has finished. This function is used by the underlying layer (CRYIF).

**[SWS\_Csm\_01044]** dIf the [CRYPTO\\_OPERATIONMODE\\_FINISH](#page-131-1) bit is set in job- >jobPrimitiveInputOutput.mode, the [Csm\\_CallbackNotification](#page-81-3) shall call

**[SWS\_Csm\_91017]** dIf the [CRYPTO\\_OPERATIONMODE\\_FINISH](#page-131-1) bit is set in job->jobPrimitiveInputOutput.mode and [CsmProcessingMode](#page-157-1) is set to [CRYPTO\\_PROCESSING\\_ASYNC](#page-157-2) and [CsmJobInterfaceUsePort](#page-155-0) is set to [CRYPTO\\_-](#page-155-1)

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

82 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[USE\\_PORT\\_OPTIMIZED](#page-155-1), the CSM shall trigger CallbackNotification service.c

function to the configured crypto driver object.

keyElementOffsets and keyElementCopyLength allows to copy just parts of the source key element

function to the configured crypto driver object.

function to the configured crypto driver object.

source key to a target key.

into the destination key element.

key to a target key.

<span id="page-82-2"></span>**[SWS\_Csm\_00479] Definition of scheduled function Csm\_MainFunction**

*Description* API to be called cyclically to process the requested jobs. The Csm\_MainFunction shall check

**Note:** This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_Csm\_91100] Definition of mandatory interfaces required by module Csm**

CryIf\_CancelJob CryIf.h This interface dispatches the job cancellation

CryIf\_KeyCopy CryIf.h This function shall copy all key elements from the

CryIf\_KeyElementCopy CryIf.h This function shall copy a key elements from one

CryIf\_KeyElementCopyPartial CryIf.h Copies a key element to another key element. The

CryIf\_KeyElementGet CryIf.h This function shall dispatch the get key element

CryIf\_KeyElementSet CryIf.h This function shall dispatch the set key element

5

83 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-82-3"></span>the queues for jobs to pass to the underlying CRYIF. Per configured CsmMainFunction instance one Csm\_MainFunction\_<shortName> shall be implemented. Hereby <shortName> is the short name of the CsmMainFunction configuration container in the ECU configuration.

*Upstream requirements:* [SRS\\_BSW\\_00373,](#page-15-14) [SRS\\_BSW\\_00432](#page-15-15)

*Service Name* Csm\_MainFunction

*Service ID [hex]* 0x01

*Available via* SchM\_Csm.h

<span id="page-82-0"></span>**8.6 Expected interfaces**

<span id="page-82-1"></span>**8.6.1 Mandatory interfaces**

ality of the module.

*Syntax* void Csm\_MainFunction ( void )

d

c

d

common shared secret calculation function to the

function to the configured crypto driver object.

function to the configured crypto driver object.

been configured then this callout shall be called.

to the configured crypto driver object.

configured crypto driver object.

configured crypto driver object.

4

CryIf\_KeySetValid CryIf.h This function shall dispatch the set key valid function

CryIf\_ProcessJob CryIf.h This interface dispatches the received jobs to the

CryIf\_RandomSeed CryIf.h This function shall dispatch the random seed

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_Csm\_91101] Definition of optional interfaces requested by module Csm** d

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

84 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Det\_ReportError Det.h Service to report development errors.

CryIf\_KeyExchangeCalcSecret CryIf.h This function shall dispatch the key exchange

CryIf\_KeyGenerate CryIf.h This function shall dispatch the key generate

*API Function Header File Description*

*API Function Header File Description*

c

c

<span id="page-83-0"></span>**8.6.2 Optional interfaces**

<span id="page-83-1"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

of the module.

<span id="page-84-1"></span>**[SWS\_Csm\_00971] Definition of configurable interface <Csm\_ApplicationCall-**

result Contains the result of the cryptographic operation.

function name itself is derived from "{CsmJob/CsmJobPrimitiveCallbackRef}/CsmCallback

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-15-12) [SRS\\_BSW\\_00360](#page-15-13)

*Syntax* void <Csm\_ApplicationCallbackNotification> ( uint32 jobId,

<span id="page-84-2"></span>[Crypto\\_ResultType](#page-132-1) result

*Parameters (in)* jobId JobID of the operation that caused the callback

*Description* CSM notifies the application that a job has finished. The function name is configurable. The

**[SWS\_Csm\_01090]** d[<Csm\\_ApplicationCallbackNotification>](#page-84-2) shall be called once at the end when an asynchronous job's call has been finished, i.e. the given operation mode has been completely processed, the job has been aborted due to an error or the the job has been cancelled. Thus, if a job's call processed multiple operation modes, i.e. [CRYPTO\\_OPERATIONMODE\\_STREAMSTART](#page-131-7) or [CRYPTO\\_OP-](#page-131-3)[ERATIONMODE\\_SINGLECALL](#page-131-3), [<Csm\\_ApplicationCallbackNotification>](#page-84-2) is

**[SWS\_Csm\_01095]** dThe CSM shall call the application callback function if the following condition is met: ({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} == CRYPTO\_PROCESSING\_ASYN) && (CsmJob/CsmJobInterfaceUsePort ==

For the service interface the callback service shall be called if the asynchronous processing is configured: ({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} == CRYPTO\_PROCESSING\_ASYN) && (CsmJob/CsmJobInterfaceUsePort !=

This chapter is an addition to the specification of the Csm module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding

85 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_USE\_FNC) && (CsmJob/CsmJobPrimitiveCallbackRef != 0)

*Service Name* <Csm\_ApplicationCallbackNotification>

)

Func".

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Csm.h

called only once.c

CRYPTO\_USE\_FNC)c

<span id="page-84-0"></span>**8.7 Service Interfaces**

**backNotification>**

d

c

<span id="page-85-4"></span><span id="page-85-3"></span>The service request failed because read access was

The service request failed because write access was

The service request failed because the key is not

<span id="page-85-8"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because of uninitialized source key

Request failed, the key is not valid.

basic software module, this chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the RTE between application software and the Csm

<span id="page-85-1"></span>**[SWS\_Csm\_01905] Definition of ClientServerInterface CsmKeyManage-**

module.

**ment\_{Key}**

*Possible Errors*

d

<span id="page-85-0"></span>**8.7.1 Client-Server-Interfaces**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Comment* Interface to execute the key management functions.

*Variation* ({ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE)

6 CRYPTO\_E\_KEY\_ READ\_FAIL

7 CRYPTO\_E\_KEY\_ WRITE\_FAIL

8 CRYPTO\_E\_KEY\_NOT\_ AVAILABLE

<span id="page-85-10"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

*Comment* This function shall copy all key elements from the source key to a target key.

element.

5

86 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-85-9"></span>13 CRYPTO\_E\_KEY\_ EMPTY

<span id="page-85-11"></span>Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

<span id="page-85-2"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

<span id="page-85-5"></span>denied.

<span id="page-85-6"></span>denied.

<span id="page-85-7"></span>available.

element

*Comment* Holds the identifier of the key whose key element shall be the destination

*Name* CsmKeyManagement\_{Key}

*IsService* true

*Operation* KeyCopy

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_KeyCopy](#page-62-0)

targetKeyId

*Type* uint32 *Direction* IN

*Variation* –

4

*Comment* Derives a new key by using the key elements in the given key. The given key contains the key

elements for the password and salt. The derived key is stored in the key element with the id 1 of

*Comment* Holds the identifier of the key which is used to store the derived key.

*Comment* Holds the identifier of the key element which shall be the source for the copy

*Comment* Holds the identifier of the key whose key element shall be the destination

*Comment* Holds the identifier of the key element which shall be the destination for the

*Possible Errors* [E\\_OK](#page-85-2)

*Operation* KeyDerive

*Variation* –

*Possible Errors* [E\\_OK](#page-85-2)

*Variation* –

*Parameters*

*Operation* KeyElementCopy

*Mapped to API* [Csm\\_KeyElementCopy](#page-61-2)

*Parameters*

*Mapped to API* [Csm\\_KeyDerive](#page-67-2)

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

targetKeyId

*Type* uint32 *Direction* IN

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-85-5) [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-85-6) [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-85-10) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-85-8)

*Comment* This function shall copy a key elements from one key to a target key

operation.

element.

copy operation.

5

87 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

*Variation* –

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

keyElementId

*Type* uint32 *Direction* IN

*Variation* – targetKeyId

*Variation* – targetKeyElementId *Type* uint32 *Direction* IN

*Variation* –

*Type* uint32 *Direction* IN

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-85-5) [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-85-6) [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-85-7) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-85-8)

the key identified by targetCryptoKeyId.

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

4

*Comment* This function shall copy parts of a a key elements from one key to parts of a target key element

*Comment* Holds the identifier of the key element which shall be the source for the copy

*Comment* This is the offset of the source key element indicating the start index of the

*Comment* This is the offset of the destination key element indicating the start index of the

*Comment* Holds the identifier of the key whose key element shall be the destination

*Comment* Holds the identifier of the key element which shall be the destination for the

*Possible Errors* [E\\_OK](#page-85-2)

*Variation* –

*Parameters*

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

of a target key.

keyElementId

*Type* uint32 *Direction* IN

*Variation* – keyElementSourceOffset *Type* uint32 *Direction* IN

*Variation* – keyElementTargetOffset *Type* uint32 *Direction* IN

*Variation* – keyElementCopyLength *Type* uint32 *Direction* IN

*Variation* – targetKeyId

*Variation* – targetKeyElementId *Type* uint32 *Direction* IN

*Variation* –

*Type* uint32 *Direction* IN

element.

copy operation.

5

88 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

operation.

copy operation.

copy operation.

*Comment* Specifies the number of bytes that shall be copied.

*Operation* KeyElementCopyPartial

*Mapped to API* [Csm\\_KeyElementCopyPartial](#page-63-0)

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-85-5) [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-85-6) [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-85-7) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-85-8)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

4

*Comment* Retrieves the key element bytes from a specific key element of the key and stores the key

*Comment* Holds the identifier of the key element to be read.

*Comment* Holds the data to the key element bytes to be written.

*Comment* Contains the number of key element bytes.

*Comment* Holds the identifier of the key element to be written.

*Comment* Holds the data to the key element bytes to be processed.

5

89 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* [Csm\\_KeyDataType\\_{Crypto}](#page-132-2)

*Type* [Csm\\_KeyDataType\\_{Crypto}](#page-132-2)

*Possible Errors* [E\\_OK](#page-85-2)

*Operation* KeyElementGet

*Variation* –

*Possible Errors* [E\\_OK](#page-85-2)

*Variation* –

*Parameters*

*Operation* KeyElementSet

*Mapped to API* [Csm\\_KeyElementSet](#page-58-1)

*Parameters*

*Mapped to API* [Csm\\_KeyElementGet](#page-60-3)

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

keyElementId

*Type* uint32 *Direction* IN

*Variation* – keyElement

*Direction* OUT

*Variation* – keyElementLength *Type* uint32 *Direction* INOUT

*Variation* –

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-85-5) [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-85-7)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

*Comment* Sets the given key element bytes to the key.

keyElementId

*Type* uint32 *Direction* IN

*Variation* – keyElement

*Direction* IN

*Variation* –

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-85-5) [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-85-6) [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-85-7) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-85-8)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

element in the provided buffer.

4

*Comment* Contains the number of key element bytes.

*Comment* Calculates the public value of the current user for the key exchange and stores the public key in

*Comment* Contains the pointer to the memory location where the public value shall be

*Comment* Holds a pointer to the memory location in which the public value length in bytes

by the keyId and the partner public key. The shared secret key is stored as a key element in the

*Comment* Holds the pointer to the memory location containing the partner's public value

actual length of the returned value shall be stored.

*Comment* Calculates the shared secret key for the key exchange with the key material of the key identified

5

90 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the

keyElementLength *Type* uint32 *Direction* IN

*Variation* –

the provided buffer

*Direction* OUT

*Variation* – publicValueLength *Type* uint32 *Direction* INOUT

*Variation* –

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-85-10) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

*Type* [Csm\\_KeyDataType\\_{Crypto}](#page-132-2)

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

same key.

partnerPublicValue

*Direction* IN

*Variation* – partnerPublicValueLength *Type* uint32

*Direction* IN

*Mapped to API* [Csm\\_KeyExchangeCalcSecret](#page-70-2)

*Operation* KeyExchangeCalcSecret

publicValue

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-85-6) [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-85-7) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-85-8)

*Type* [Csm\\_KeyDataType\\_{Crypto}](#page-132-2)

stored.

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

*Operation* KeyExchangeCalcPubVal

*Mapped to API* [Csm\\_KeyExchangeCalcPubVal](#page-69-1)

*Possible Errors* [E\\_OK](#page-85-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-2)

*Variation* –

*Parameters*

*Parameters*

4 *Comment* Contains the number of bytes of the partner pulic value

*Variation* –

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-85-10) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

<span id="page-90-0"></span>[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-85-10) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

*Type* [Crypto\\_KeyStatusType](#page-141-1)

*Comment* Holds the status of the key referenced by the port.

*Comment* Returns the key state of the key identified by keyId.

*Direction* OUT

*Variation* –

*Comment* Operation to set the status of the key to invalid.

<span id="page-90-1"></span>[E\\_NOT\\_OK](#page-85-3)

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

*Comment* Sets the given key element bytes to the key.

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

*Comment* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

5

91 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Generates new key material and store it in the key identified by keyId.

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

keyStatusPtr

*Possible Errors* [E\\_OK](#page-85-2)

*Operation* KeyGenerate

*Operation* KeyGetStatus

*Mapped to API* [Csm\\_KeyGetStatus](#page-60-4)

*Variation* – *Possible Errors* [E\\_OK](#page-85-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-2)

*Variation* – *Possible Errors* [E\\_OK](#page-85-2)

*Variation* – *Possible Errors* [E\\_OK](#page-85-2)

*Variation* –

*Operation* KeySetInvalid

*Operation* KeySetValid

*Mapped to API* [Csm\\_KeySetValid](#page-59-0)

*Operation* RandomSeed

*Mapped to API* [Csm\\_RandomSeed](#page-65-0)

*Mapped to API* [Csm\\_KeySetInvalid](#page-59-1)

*Parameters*

*Mapped to API* [Csm\\_KeyGenerate](#page-66-1)

4

*Comment* Holds the data which shall be used for the random seed initialization.

*Type* [Csm\\_KeyDataType\\_{Crypto}](#page-132-2)

*Comment* Contains the length of the seed in bytes.

<span id="page-91-0"></span>**[SWS\_Csm\_00946] Definition of ClientServerInterface CsmHash\_{PrimitiveCfg}**

<span id="page-91-2"></span><span id="page-91-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-91-4"></span>PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

<span id="page-91-3"></span>2 CRYPTO\_E\_BUSY Request failed, service is still busy.

seed

*Parameters*

c

d

*Possible Errors* [E\\_OK](#page-85-2)

*IsService* true

*Operation* Hash

*Variation* –

*Mapped to API* [Csm\\_Hash](#page-48-2)

*Possible Errors*

*Parameters*

*Direction* IN

*Variation* – seedLength

*Variation* –

[E\\_NOT\\_OK](#page-85-3) [CRYPTO\\_E\\_BUSY](#page-85-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmHash\_{PrimitiveCfg}

*Type* uint32 *Direction* IN

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-85-10) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-85-9)

*Comment* Synchronous processing interface to execute the hash calculation.

*Type* [Csm\\_HashDataType\\_{Crypto}](#page-133-3)

*Comment* Contains the data to be hashed.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be hashed.

5

92 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Comment* Streaming approach of the hash calculation.

*Direction* IN

*Type* uint32 *Direction* IN

*Variation* –

dataLength

result

data

4

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the hash.

<span id="page-92-0"></span>**[SWS\_Csm\_09000] Definition of ClientServerInterface CsmMacGener-**

<span id="page-92-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the memory location

*Comment* Contains the data from which a MAC shall be generated of.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME} 5

93 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* [Csm\\_MacGenerateDataType\\_{Crypto}](#page-133-5)

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

element

<span id="page-92-7"></span><span id="page-92-3"></span><span id="page-92-2"></span>Request failed, the key is not valid.

<span id="page-92-5"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because of uninitialized source key

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Type* [Csm\\_HashResultType\\_{Crypto}](#page-133-4)

*Comment* Contains the data of the hash.

*Direction* OUT

*Type* uint32 *Direction* INOUT

*Variation* –

[E\\_NOT\\_OK](#page-91-2) [CRYPTO\\_E\\_BUSY](#page-91-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmMacGenerate\_{PrimitiveCfg}

*Comment* Synchronous processing interface to execute the MAC generation.

<span id="page-92-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

<span id="page-92-6"></span>13 CRYPTO\_E\_KEY\_ EMPTY

pointed to by the MAC pointer.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Possible Errors* [E\\_OK](#page-91-1)

**ate\_{PrimitiveCfg}**

*IsService* true

*Operation* MacGenerate

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_MacGenerate](#page-49-2)

data

*Direction* IN

*Possible Errors*

c

d

resultLength

4

*Type* [Csm\\_MacGenerateResultType\\_{Crypto}](#page-134-3)

*Comment* Contains the length in bytes of the MAC.

<span id="page-93-0"></span>**[SWS\_Csm\_00936] Definition of ClientServerInterface CsmMacVerify\_{Primitive**

<span id="page-93-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

94 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-93-7"></span>PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

element

<span id="page-93-3"></span><span id="page-93-2"></span>Request failed, the key is not valid.

<span id="page-93-5"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because of uninitialized source key

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the data of the MAC.

*Comment* Contains the length in bytes of the data from which a MAC shall be generated

dataLength

*Type* uint32 *Direction* IN

*Variation* –

*Direction* OUT

*Type* uint32 *Direction* INOUT

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-92-4) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-92-5)

*Comment* Synchronous processing interface to execute the MAC verification.

<span id="page-93-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

<span id="page-93-6"></span>13 CRYPTO\_E\_KEY\_ EMPTY

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-92-6)

*Variation* –

[E\\_NOT\\_OK](#page-92-2) [CRYPTO\\_E\\_BUSY](#page-92-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmMacVerify\_{PrimitiveCfg}

mac

macLength

*Possible Errors* [E\\_OK](#page-92-1)

*IsService* true

*Possible Errors*

c

**Cfg}**

d

of.

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the memory location

*Comment* Contains the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data for whichs MAC shall be verified.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in BITS of the MAC to be verified.

<span id="page-94-0"></span>**[SWS\_Csm\_00947] Definition of ClientServerInterface CsmEncrypt\_{Primitive**

95 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* [Csm\\_MacVerifyDataType\\_{Crypto}](#page-134-4)

*Type* [Csm\\_MacVerifyCompareType\\_{Crypto}](#page-134-5)

*Comment* Contains the MAC to be verified.

*Type* [Crypto\\_VerifyResultType](#page-131-4)

*Comment* Contains the verification result.

pointed to by the MAC pointer.

*Operation* MacVerify

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_MacVerify](#page-50-0)

data

*Direction* IN

*Type* uint32 *Direction* IN

*Variation* –

*Direction* IN

*Type* uint32 *Direction* IN

*Variation* –

*Direction* OUT

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-93-4) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-93-5)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-93-6)

*Variation* –

[E\\_NOT\\_OK](#page-93-2) [CRYPTO\\_E\\_BUSY](#page-93-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

macLength

verify

*Possible Errors* [E\\_OK](#page-93-1)

c

**Cfg}**

d

dataLength

mac

<span id="page-95-2"></span><span id="page-95-1"></span>Request failed, the key is not valid.

<span id="page-95-4"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because of uninitialized source key

*Name* CsmEncrypt\_{PrimitiveCfg}

*IsService* true

*Operation* Encrypt

*Variation* –

*Possible Errors* [E\\_OK](#page-95-0)

c

*Parameters*

*Mapped to API* [Csm\\_Encrypt](#page-51-3)

*Possible Errors*

*Comment* Synchronous processing interface to execute the encryption.

<span id="page-95-3"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

<span id="page-95-5"></span>13 CRYPTO\_E\_KEY\_ EMPTY

pointer.

data

*Direction* IN

*Type* uint32 *Direction* IN

*Variation* –

*Direction* OUT

*Type* uint32 *Direction* INOUT

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-95-3) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-95-4)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-95-5)

*Variation* –

[E\\_NOT\\_OK](#page-95-1) [CRYPTO\\_E\\_BUSY](#page-95-2)

resultLength

dataLength

result

<span id="page-95-6"></span>PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

element

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

<span id="page-95-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* Encrypts the given data and store the ciphertext in the memory location pointed by the result

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be encrypted.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the cipher.

96 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* [Csm\\_EncryptDataType\\_{Crypto}](#page-135-3)

*Comment* Contains the data to be encrypted.

*Type* [Csm\\_EncryptResultType\\_{Crypto}](#page-135-4)

*Comment* Contains the data of the cipher.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<span id="page-96-0"></span>**[SWS\_Csm\_01906] Definition of ClientServerInterface CsmDecrypt\_{Primitive**

<span id="page-96-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-96-7"></span>PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

element

<span id="page-96-3"></span><span id="page-96-2"></span>Request failed, the key is not valid.

<span id="page-96-5"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because of uninitialized source key

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Comment* Synchronous processing interface to execute the decryption.

<span id="page-96-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

*Type* [Csm\\_DecryptDataType\\_{Crypto}](#page-135-5)

*Comment* Contains the data to be decrypted.

*Type* [Csm\\_DecryptResultType\\_{Crypto}](#page-136-3)

*Comment* Contains the data of the decrypted plaintext. *Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be decrypted.

*Comment* Contains the length in bytes of the decrypted plaintext.

5

97 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-96-6"></span>13 CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the decryption.

data

*Direction* IN

*Type* uint32 *Direction* IN

*Variation* –

*Direction* OUT

*Type* uint32 *Direction* INOUT

*Variation* –

resultLength

dataLength

result

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Name* CsmDecrypt\_{PrimitiveCfg}

*IsService* true

*Operation* Decrypt

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_Decrypt](#page-52-2)

*Possible Errors*

**Cfg}**

d

4

<span id="page-97-0"></span>**[SWS\_Csm\_01910] Definition of ClientServerInterface CsmAEADEn-**

<span id="page-97-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Type* [Csm\\_AEADEncryptPlaintextType\\_{Crypto}](#page-136-4)

*Comment* Contains the plaintext to be encrypted with AEAD. *Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* [Csm\\_AEADEncryptAssociatedDataType\\_{Crypto}](#page-136-5) 5

98 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

element

*Comment* This element Contains the length in bytes of the plaintext to be encrypted with

<span id="page-97-7"></span><span id="page-97-3"></span><span id="page-97-2"></span>Request failed, the key is not valid.

<span id="page-97-5"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because of uninitialized source key

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Possible Errors* [E\\_OK](#page-96-1)

**crypt\_{PrimitiveCfg}**

*IsService* true

*Operation* AEADEncrypt

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_AEADEncrypt](#page-53-0)

*Possible Errors*

c

d

[E\\_NOT\\_OK](#page-96-2) [CRYPTO\\_E\\_BUSY](#page-96-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmAEADEncrypt\_{PrimitiveCfg}

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-96-4) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-96-5)

*Comment* Synchronous processing interface to execute the AEAD encryption.

<span id="page-97-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

AEAD.

<span id="page-97-6"></span>13 CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the AEAD encryption.

*Direction* IN

plaintextLength *Type* uint32 *Direction* IN

*Variation* – associatedData

plaintext

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-96-6)

4

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the header.

*Type* [Csm\\_AEADEncryptCiphertextType\\_{Crypto}](#page-137-3)

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the Tag.

<span id="page-98-0"></span>**[SWS\_Csm\_01915] Definition of ClientServerInterface CsmAEADDe-**

99 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the data of the AEAD cipher.

*Comment* Contains the data of the AEAD cipher.

*Type* [Csm\\_AEADEncryptTagType\\_{Crypto}](#page-137-4)

*Comment* Contains the data of the Tag.

authentication).

*Comment* Contains the data of the header (that is not part of the encryption but

*Direction* IN

associatedDataLength *Type* uint32 *Direction* IN

*Variation* – ciphertext

*Direction* OUT

ciphertextLength *Type* uint32 *Direction* INOUT

*Variation* –

*Direction* OUT

*Type* uint32 *Direction* INOUT

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-97-4) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-97-5)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-97-6)

*Variation* –

[E\\_NOT\\_OK](#page-97-2) [CRYPTO\\_E\\_BUSY](#page-97-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

tag

tagLength

*Possible Errors* [E\\_OK](#page-97-1)

**crypt\_{PrimitiveCfg}**

c

d

<span id="page-99-6"></span><span id="page-99-2"></span><span id="page-99-1"></span>Request failed, the key is not valid.

<span id="page-99-4"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because of uninitialized source key

*Name* CsmAEADDecrypt\_{PrimitiveCfg}

*IsService* true

*Operation* AEADDecrypt

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_AEADDecrypt](#page-54-1)

*Possible Errors*

*Comment* Synchronous processing interface to execute the AEAD decryption.

<span id="page-99-3"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

<span id="page-99-5"></span>13 CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the AEAD decryption.

*Direction* IN

ciphertextLength *Type* uint32 *Direction* IN

*Variation* – associatedData

*Direction* IN

associatedDataLength *Type* uint32 *Direction* IN

*Variation* –

*Direction* IN

tagLength

tag

ciphertext

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

element

*Comment* Contains the length in bytes of the ciphertext to be decrypted with AEAD.

*Comment* Contains the data of the header (that is not part of the encryption but

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

<span id="page-99-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Type* [Csm\\_AEADDecryptCiphertextType\\_{Crypto}](#page-137-5)

*Comment* Contains the ciphertext to be decrypted with AEAD. *Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* [Csm\\_AEADDecryptAssociatedDataType\\_{Crypto}](#page-138-3)

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the header.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

5

100 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

authentication) .

*Type* [Csm\\_AEADDecryptTagType\\_{Crypto}](#page-138-4)

*Comment* Contains the data of the Tag.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

4

*Comment* Contains the length in BITS of the data of the Tag.

*Comment* Contains the data of the decrypted AEAD plaintext. *Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the decrypted AEAD plaintext.

*Type* [Csm\\_AEADDecryptPlaintextType\\_{Crypto}](#page-138-5)

*Type* uint32 *Direction* IN

*Variation* –

*Direction* OUT

plaintextLength *Type* uint32 *Direction* INOUT

*Variation* –

*Direction* OUT

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-99-3) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-99-4)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-99-5)

*Comment* Synchronous processing interface to generate a signature.

9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Variation* –

[E\\_NOT\\_OK](#page-99-1) [CRYPTO\\_E\\_BUSY](#page-99-2)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmSignatureGenerate\_{PrimitiveCfg}

*Type* [Crypto\\_VerifyResultType](#page-131-4)

*Comment* Contains the verification result.

<span id="page-100-0"></span>**[SWS\_Csm\_00903] Definition of ClientServerInterface CsmSignatureGener-**

<span id="page-100-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-100-5"></span><span id="page-100-4"></span>5

101 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

<span id="page-100-6"></span><span id="page-100-3"></span><span id="page-100-2"></span>Request failed, the key is not valid.

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

verify

*Possible Errors* [E\\_OK](#page-99-0)

**ate\_{PrimitiveCfg}**

*IsService* true

*Possible Errors*

c

d

plaintext

Request failed because of uninitialized source key

<span id="page-101-1"></span>4

*Type* [Csm\\_SignatureGenerateDataType\\_{Crypto}](#page-139-3)

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* [Csm\\_SignatureGenerateResultType\\_{Crypto}](#page-139-4)

*Comment* Contains the length in bytes of the signature.

<span id="page-101-0"></span>**[SWS\_Csm\_00943] Definition of ClientServerInterface CsmSignatureVer-**

<span id="page-101-2"></span>5

102 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the data from which the signature shall be generated.

*Comment* Contains the length in bytes of the data from which the signature shall be

element

13 CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the signature generation.

*Direction* IN

*Type* uint32 *Direction* IN

*Variation* – signature

*Direction* OUT

signatureLength *Type* uint32 *Direction* INOUT

*Variation* –

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-100-4) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-100-5)

*Comment* Synchronous processing interface to execute the signature verification.

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-101-1)

[E\\_NOT\\_OK](#page-100-2) [CRYPTO\\_E\\_BUSY](#page-100-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmSignatureVerify\_{PrimitiveCfg}

generated.

*Comment* Contains the signature.

dataLength

*Operation* SignatureGenerate

*Variation* –

*Possible Errors* [E\\_OK](#page-100-1)

**ify\_{PrimitiveCfg}**

*IsService* true

c

d

*Parameters*

*Mapped to API* [Csm\\_SignatureGenerate](#page-55-1)

data

<span id="page-102-2"></span>Request failed, the key is not valid.

<span id="page-102-4"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because of uninitialized source key

<span id="page-102-1"></span><span id="page-102-0"></span>4

0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Type* [Csm\\_SignatureVerifyDataType\\_{Crypto}](#page-139-5)

*Type* [Csm\\_SignatureVerifyCompareType\\_{Crypto}](#page-140-3)

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

103 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the signature to be verified.

*Comment* Contains the signature to be verified.

*Type* [Crypto\\_VerifyResultType](#page-131-4)

*Comment* Contains the verification result.

*Comment* Contains the data for whichs signature shall be verified. *Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

element

*Comment* Contains the length in bytes of the data for whichs signature shall be verified.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Possible Errors*

*Operation* SignatureVerify

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_SignatureVerify](#page-56-2)

*Comment* Interface to verify a signature.

data

*Direction* IN

*Type* uint32 *Direction* IN

*Variation* – signature

*Direction* IN

signatureLength *Type* uint32 *Direction* IN

*Variation* –

*Direction* OUT

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-102-3) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-102-4)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-102-5)

*Variation* –

[E\\_NOT\\_OK](#page-102-1) [CRYPTO\\_E\\_BUSY](#page-102-2)

verify

*Possible Errors* [E\\_OK](#page-102-0)

c

dataLength

<span id="page-102-3"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

<span id="page-102-5"></span>13 CRYPTO\_E\_KEY\_ EMPTY

<span id="page-103-7"></span><span id="page-103-5"></span><span id="page-103-4"></span>Request failed, entropy of random number generator

<span id="page-103-1"></span>**[SWS\_Csm\_00902] Definition of ClientServerInterface CsmRandomGener-**

<span id="page-103-3"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Type* [Csm\\_RandomGenerateResultType\\_{Crypto}](#page-140-4)

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of random number.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

<span id="page-103-6"></span>is exhausted.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* Synchronous processing interface to execute the random number generation.

4 CRYPTO\_E\_ENTROPY\_ EXHAUSTED

*Comment* Synchronous processing interface to execute the random number generation.

*Comment* Contains the random number

[CRYPTO\\_E\\_ENTROPY\\_EXHAUSTED](#page-103-6)

<span id="page-103-2"></span>**[SWS\_Csm\_91051] Definition of ClientServerInterface CsmHash**

104 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**ate\_{PrimitiveCfg}**

*IsService* true

*Variation* –

*Possible Errors* [E\\_OK](#page-103-3)

*Operation* RandomGenerate

*Mapped to API* [Csm\\_RandomGenerate](#page-57-2)

result

*Direction* OUT

*Type* uint32 *Direction* INOUT

<span id="page-103-0"></span>**8.7.2 Client-Server Interfaces (DATA\_REFERENCES)**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Variation* –

[E\\_NOT\\_OK](#page-103-4) [CRYPTO\\_E\\_BUSY](#page-103-5)

resultLength

*Possible Errors*

*Parameters*

c

d

d

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmRandomGenerate\_{PrimitiveCfg}

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<span id="page-104-3"></span><span id="page-104-2"></span><span id="page-104-1"></span>Request failed because the job has been canceled.

*Name* CsmHash

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* – *Possible Errors* [E\\_OK](#page-104-0)

*Operation* Hash

*Variation* –

*Possible Errors* [E\\_OK](#page-104-0)

c

*Parameters*

*Mapped to API* [Csm\\_Hash](#page-48-2)

*IsService* true

*Possible Errors*

*Comment* Asynchronous processing interface to execute the hash calculation.

<span id="page-104-4"></span><span id="page-104-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

[E\\_NOT\\_OK](#page-104-1)

*Comment* Utilize the random seed service.

dataPtr

12 CRYPTO\_E\_JOB\_ CANCELED

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-104-2)

*Type* ConstVoidPtr

*Comment* References the data to be hashed.

*Comment* References the data of the hash.

*Comment* Contains the length in bytes of the hash.

105 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the data to be hashed.

*Direction* IN

*Variation* – dataLength

*Variation* –

*Variation* – resultLengthPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-104-1) [CRYPTO\\_E\\_BUSY](#page-104-3)

resultPtr

*Type* uint32 *Direction* IN

*Type* VoidPtr *Direction* IN

*Type* [Csm\\_LengthPtr](#page-140-5)

<span id="page-105-4"></span><span id="page-105-2"></span>Request failed, the key is not valid.

<span id="page-105-6"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-105-3"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

<span id="page-105-0"></span>**[SWS\_Csm\_91052] Definition of ClientServerInterface CsmMacGenerate**

<span id="page-105-8"></span><span id="page-105-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the memory location

*Comment* References the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data from which a MAC shall be generated

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

element

*Comment* Asynchronous processing interface to execute the MAC generation.

<span id="page-105-5"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-105-7"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-105-3)

pointed to by the MAC pointer.

*Type* ConstVoidPtr

*Direction* IN

*Variation* – dataLength

*Variation* –

*Variation* –

*Type* VoidPtr *Direction* IN

macPtr

*Type* uint32 *Direction* IN

of.

*Comment* References the data of the MAC.

5

106 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[E\\_NOT\\_OK](#page-105-2)

dataPtr

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmMacGenerate

*IsService* true

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* MacGenerate

*Mapped to API* [Csm\\_MacGenerate](#page-49-2)

*Variation* – *Possible Errors* [E\\_OK](#page-105-1)

*Variation* –

*Parameters*

*Possible Errors*

d

4

*Comment* Contains the length in bytes of the MAC.

macLengthPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-105-2) [CRYPTO\\_E\\_BUSY](#page-105-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmMacVerify

*IsService* true

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* MacVerify

*Mapped to API* [Csm\\_MacVerify](#page-50-0)

*Variation* – *Possible Errors* [E\\_OK](#page-106-1)

*Variation* –

*Possible Errors*

*Possible Errors* [E\\_OK](#page-105-1)

c

d

*Type* [Csm\\_LengthPtr](#page-140-5)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-105-5) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-105-6)

<span id="page-106-0"></span>**[SWS\_Csm\_91053] Definition of ClientServerInterface CsmMacVerify**

<span id="page-106-8"></span><span id="page-106-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the memory location

5

107 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

element

<span id="page-106-4"></span><span id="page-106-2"></span>Request failed, the key is not valid.

<span id="page-106-6"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-106-3"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

*Comment* Asynchronous processing interface to execute the MAC verification.

<span id="page-106-5"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-106-7"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-106-3)

pointed to by the MAC pointer.

[E\\_NOT\\_OK](#page-106-2)

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-105-7)

4

*Comment* References the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data for whichs MAC shall be verified.

dataPtr

*Parameters*

*Type* ConstVoidPtr

*Direction* IN

*Variation* – dataLength

*Variation* –

*Direction* IN

*Variation* – macLength

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-106-2) [CRYPTO\\_E\\_BUSY](#page-106-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

verifyPtr

*Possible Errors* [E\\_OK](#page-106-1)

*Name* CsmEncrypt

*IsService* true

*Possible Errors*

c

d

*Type* uint32 *Direction* IN

*Type* [Csm\\_VerifyResultPtr](#page-141-2)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-106-5) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-106-6)

*Comment* Asynchronous processing interface to execute the encryption.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-106-7)

*Comment* Contains the verification result.

<span id="page-107-0"></span>**[SWS\_Csm\_91054] Definition of ClientServerInterface CsmEncrypt**

<span id="page-107-4"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-107-3"></span><span id="page-107-2"></span><span id="page-107-1"></span>5

108 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

macPtr

*Type* uint32 *Direction* IN

*Type* ConstVoidPtr

*Comment* References the MAC to be verified.

*Comment* Contains the length in BITS of the MAC to be verified.

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-108-0"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

Request failed, the key is not valid.

element

<span id="page-108-2"></span><span id="page-108-1"></span>4

*Comment* Encrypts the given data and stores the ciphertext in the memory location pointed by the result

*Comment* References the data to be encrypted.

*Comment* References the data of the cipher.

*Comment* Contains the length in bytes of the cipher.

109 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the data to be encrypted.

9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-108-3"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-108-0)

*Type* ConstVoidPtr

*Direction* IN

*Variation* – dataLength

*Variation* –

*Variation* – resultLengthPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-107-2) [CRYPTO\\_E\\_BUSY](#page-107-3)

resultPtr

*Type* uint32 *Direction* IN

*Type* VoidPtr *Direction* IN

*Type* [Csm\\_LengthPtr](#page-140-5)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-108-1) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-108-2)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-108-3)

[E\\_NOT\\_OK](#page-107-2)

pointer.

dataPtr

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* – *Possible Errors* [E\\_OK](#page-107-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-107-1)

c

*Parameters*

*Operation* Encrypt

*Mapped to API* [Csm\\_Encrypt](#page-51-3)

<span id="page-109-4"></span><span id="page-109-2"></span>Request failed, the key is not valid.

<span id="page-109-6"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-109-3"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

<span id="page-109-0"></span>**[SWS\_Csm\_91055] Definition of ClientServerInterface CsmDecrypt**

<span id="page-109-8"></span><span id="page-109-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* Decrypts the given data and stores the plaintext in the memory location pointed by the result

*Comment* References the data to be decrypted.

*Comment* Contains the length in bytes of the data to be decrypted.

*Comment* References the data of the decrypted plaintext.

5

110 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

element

*Comment* Asynchronous processing interface to execute the decryption.

<span id="page-109-5"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-109-7"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-109-3)

*Type* ConstVoidPtr

[E\\_NOT\\_OK](#page-109-2)

Buffer pointer.

*Direction* IN

*Variation* – dataLength

*Variation* –

*Variation* –

resultPtr

*Type* uint32 *Direction* IN

*Type* VoidPtr *Direction* IN

dataPtr

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmDecrypt

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* – *Possible Errors* [E\\_OK](#page-109-1)

*Variation* –

*Parameters*

*Operation* Decrypt

*Mapped to API* [Csm\\_Decrypt](#page-52-2)

*IsService* true

*Possible Errors*

d

4

*Comment* Contains the length in bytes of the decrypted plaintext.

resultLengthPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-109-2) [CRYPTO\\_E\\_BUSY](#page-109-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmAEADEncrypt

*Operation* AEADEncrypt

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_AEADEncrypt](#page-53-0)

*IsService* true

*Possible Errors*

*Possible Errors* [E\\_OK](#page-109-1)

c

d

*Type* [Csm\\_LengthPtr](#page-140-5)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-109-5) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-109-6)

<span id="page-110-0"></span>**[SWS\_Csm\_91056] Definition of ClientServerInterface CsmAEADEncrypt**

<span id="page-110-8"></span><span id="page-110-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* References the plaintext to be encrypted with AEAD.

5

111 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

element

<span id="page-110-3"></span><span id="page-110-2"></span>Request failed, the key is not valid.

<span id="page-110-5"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-110-7"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

*Comment* Asynchronous processing interface to execute the AEAD encryption.

<span id="page-110-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-110-6"></span>13 CRYPTO\_E\_KEY\_ EMPTY

*Type* ConstVoidPtr

*Comment* Streaming approach of the AEAD encryption.

plaintextPtr

*Direction* IN

*Variation* – plaintextLength *Type* uint32

*Direction* IN

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-109-7)

4

*Comment* Contains the length in bytes of the data of the header.

*Comment* Contains the length in bytes of the data of the AEAD cipher.

*Comment* Contains the length in bytes of the data of the Tag.

112 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* References the data of the AEAD cipher.

*Comment* References the data of the Tag.

AEAD.

authentication).

*Type* ConstVoidPtr

*Variation* – associatedDataPtr

*Direction* IN

*Variation* – associatedDataLength *Type* uint32 *Direction* IN

*Variation* – ciphertextPtr

*Variation* – ciphertextLengthPtr

*Direction* IN

*Variation* –

*Variation* – tagLengthPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-110-2) [CRYPTO\\_E\\_BUSY](#page-110-3)

[E\\_NOT\\_OK](#page-110-2)

*Possible Errors* [E\\_OK](#page-110-1)

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* – *Possible Errors* [E\\_OK](#page-110-1)

c

*Type* VoidPtr *Direction* IN

tagPtr

*Type* VoidPtr *Direction* IN

*Type* [Csm\\_LengthPtr](#page-140-5)

*Type* [Csm\\_LengthPtr](#page-140-5)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-110-4) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-110-5)

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-110-7)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-110-6)

*Comment* This element Contains the length in bytes of the plaintext to be encrypted with

*Comment* References the data of the header (that is not part of the encryption but

<span id="page-112-3"></span><span id="page-112-2"></span>Request failed, the key is not valid.

<span id="page-112-5"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-112-7"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

<span id="page-112-0"></span>**[SWS\_Csm\_91057] Definition of ClientServerInterface CsmAEADDecrypt**

<span id="page-112-8"></span><span id="page-112-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* References the ciphertext to be decrypted with AEAD.

*Comment* Contains the length in bytes of the data of the header.

5

113 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

element

*Comment* Contains the length in bytes of the ciphertext to be decrypted with AEAD.

*Comment* References the data of the header (that is not part of the encryption but

*Comment* Asynchronous processing interface to execute the AEAD decryption.

<span id="page-112-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-112-6"></span>13 CRYPTO\_E\_KEY\_ EMPTY

*Type* ConstVoidPtr

*Comment* Streaming approach of the AEAD decryption.

ciphertextPtr

*Direction* IN

*Variation* – ciphertextLength *Type* uint32 *Direction* IN

*Variation* – associatedDataPtr

*Direction* IN

*Variation* – associatedDataLength *Type* uint32 *Direction* IN

*Variation* –

*Type* ConstVoidPtr

tagPtr

*Type* ConstVoidPtr

authentication).

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmAEADDecrypt

*Operation* AEADDecrypt

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_AEADDecrypt](#page-54-1)

*IsService* true

*Possible Errors*

d

4

*Comment* Contains the length in BITS of the data of the Tag.

*Comment* References the data of the decrypted AEAD plaintext.

*Comment* Contains the length in bytes of the data of the decrypted AEAD plaintext.

*Comment* References the data of the Tag.

*Direction* IN

*Variation* – tagLength

*Variation* – plaintextPtr

*Variation* – plaintextLengthPtr

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-112-2) [CRYPTO\\_E\\_BUSY](#page-112-3)

[E\\_NOT\\_OK](#page-112-2)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

verifyPtr

*Possible Errors* [E\\_OK](#page-112-1)

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* – *Possible Errors* [E\\_OK](#page-112-1)

c

d

*Type* uint32 *Direction* IN

*Type* VoidPtr *Direction* IN

*Type* [Csm\\_LengthPtr](#page-140-5)

*Type* [Csm\\_VerifyResultPtr](#page-141-2)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-112-4) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-112-5)

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-112-7)

<span id="page-113-0"></span>**[SWS\_Csm\_91058] Definition of ClientServerInterface CsmSignatureGenerate**

114 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-112-6)

*Comment* Contains the verification result.

<span id="page-114-3"></span><span id="page-114-1"></span>Request failed, the key is not valid.

<span id="page-114-5"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-114-2"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

*Name* CsmSignatureGenerate

*IsService* true

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* SignatureGenerate

*Mapped to API* [Csm\\_SignatureGenerate](#page-55-1)

*Variation* – *Possible Errors* [E\\_OK](#page-114-0)

*Variation* –

*Parameters*

*Possible Errors*

*Comment* Asynchronous processing interface to generate a signature.

<span id="page-114-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-114-6"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-114-2)

*Type* ConstVoidPtr

*Direction* IN

*Variation* – dataLength

*Variation* –

*Variation* – resultLengthPtr

*Direction* IN

*Type* VoidPtr *Direction* IN

resultPtr

*Type* uint32 *Direction* IN

generated.

*Comment* References the signature.

*Comment* Contains the length in bytes of the signature. 5

115 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* [Csm\\_LengthPtr](#page-140-5)

[E\\_NOT\\_OK](#page-114-1)

*Comment* Operation to generate a signature.

dataPtr

<span id="page-114-7"></span><span id="page-114-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

element

*Comment* References the data from which the signature shall be generated.

*Comment* Contains the length in bytes of the data from which the signature shall be

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

4

<span id="page-115-0"></span>**[SWS\_Csm\_91059] Definition of ClientServerInterface CsmSignatureVerify**

<span id="page-115-8"></span><span id="page-115-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* References the data for which signature shall be verified.

5

116 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

element

<span id="page-115-4"></span><span id="page-115-2"></span>Request failed, the key is not valid.

<span id="page-115-6"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-115-3"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

*Comment* Asynchronous processing interface to execute the signature verification.

<span id="page-115-5"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-115-7"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-115-3)

*Type* ConstVoidPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-115-2)

*Comment* Operation to verify a signature.

dataPtr

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Variation* –

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-114-4) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-114-5)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-114-6)

[E\\_NOT\\_OK](#page-114-1) [CRYPTO\\_E\\_BUSY](#page-114-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmSignatureVerify

*IsService* true

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* SignatureVerify

*Mapped to API* [Csm\\_SignatureVerify](#page-56-2)

*Variation* – *Possible Errors* [E\\_OK](#page-115-1)

*Variation* –

*Parameters*

*Possible Errors*

*Possible Errors* [E\\_OK](#page-114-0)

c

d

4

*Comment* References the signature to be verified.

*Comment* Contains the length in bytes of the signature to be verified.

*Comment* Contains the length in bytes of the data for which signature shall be verified.

dataLength

*Type* uint32 *Direction* IN

*Type* ConstVoidPtr

*Variation* – comparePtr

*Direction* IN

*Variation* – compareLength *Type* uint32 *Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-115-2) [CRYPTO\\_E\\_BUSY](#page-115-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* CsmRandomGenerate

*IsService* true

*Possible Errors*

*Type* [Csm\\_VerifyResultPtr](#page-141-2)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-115-5) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-115-6)

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-115-7)

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

4 CRYPTO\_E\_ENTROPY\_ EXHAUSTED

12 CRYPTO\_E\_JOB\_ CANCELED

*Comment* Contains the verification result.

<span id="page-116-0"></span>**[SWS\_Csm\_91060] Definition of ClientServerInterface CsmRandomGenerate**

<span id="page-116-6"></span><span id="page-116-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

117 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

<span id="page-116-5"></span>is exhausted.

<span id="page-116-4"></span><span id="page-116-2"></span>Request failed, entropy of random number generator

<span id="page-116-3"></span>Request failed because the job has been canceled.

*Comment* Asynchronous processing interface to execute the random number generation.

verifyPtr

*Possible Errors* [E\\_OK](#page-115-1)

c

d

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* RandomGenerate

*Mapped to API* [Csm\\_RandomGenerate](#page-57-2)

[E\\_NOT\\_OK](#page-116-2)

pointer.

resultPtr

*Type* VoidPtr *Direction* IN

*Type* [Csm\\_LengthPtr](#page-140-5)

[CRYPTO\\_E\\_ENTROPY\\_EXHAUSTED](#page-116-5)

**[SWS\_Csm\_91109] Definition of ClientServerInterface CsmCustom** d

<span id="page-117-1"></span><span id="page-117-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

5

118 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

–

<span id="page-117-4"></span><span id="page-117-3"></span><span id="page-117-2"></span>Request failed because the job has been canceled.

*Comment* Asynchronous processing interface to execute custom crypto operation.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-117-5"></span>14 CRYPTO\_E\_CUSTOM\_ ERROR

*Variation* – resultLengthPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-116-2) [CRYPTO\\_E\\_BUSY](#page-116-4)

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-116-3)

*Comment* Generates a random number and stores it in the memory location pointed by the resultBuffer

*Comment* Contains the length in bytes of the data of random number.

*Comment* References the random number.

*Variation* – *Possible Errors* [E\\_OK](#page-116-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-116-1)

*Name* CsmCustom

*Operation* CancelJob *Comment* Cancels the Job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* –

*IsService* true

*Possible Errors*

*Parameters*

c

4

*Possible Errors* [E\\_OK](#page-117-1)

*Variation* –

*Parameters*

*Operation* CustomService

*Mapped to API* [Csm\\_CustomService](#page-79-2)

[E\\_NOT\\_OK](#page-117-2)

*Comment* Operation to execute custom crypto job.

targetKeyId

inputPtr

*Type* uint32 *Direction* IN *Comment* – *Variation* –

*Type* ConstVoidPtr

*Direction* IN *Comment* – *Variation* – inputLength

*Type* uint32 *Direction* IN *Comment* – *Variation* – secondaryInputPtr

*Type* ConstVoidPtr

*Type* ConstVoidPtr

*Direction* IN *Comment* – *Variation* – tertiaryInputLength *Type* uint32 *Direction* IN *Comment* – *Variation* –

outputPtr

*Type* VoidPtr *Direction* IN

5

119 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* –

*Direction* IN *Comment* – *Variation* – secondaryInputLength *Type* uint32 *Direction* IN *Comment* – *Variation* – tertiaryInputPtr

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-117-3)

4

*Variation* – outputLengthPtr *Type* uint32\* *Direction* IN *Comment* – *Variation* – secondaryOutputPtr *Type* VoidPtr *Direction* IN *Comment* – *Variation* –

secondaryOutputLengthPtr *Type* uint32\* *Direction* IN *Comment* – *Variation* –

*Type* [Crypto\\_VerifyResultType\\*](#page-131-4)

**[SWS\_Csm\_91035] Definition of ClientServerInterface CsmJobKeySetValid** d

<span id="page-119-5"></span><span id="page-119-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

120 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

<span id="page-119-4"></span><span id="page-119-3"></span><span id="page-119-2"></span>Request failed because the job has been canceled.

verifyPtr

*Possible Errors* [E\\_OK](#page-117-1)

c

*Direction* IN *Comment* – *Variation* –

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-117-3) [CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-117-5)

[E\\_NOT\\_OK](#page-117-2) [CRYPTO\\_E\\_BUSY](#page-117-4)

<span id="page-119-0"></span>**8.7.3 Client-Server-Interfaces (Key Management)**

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

12 CRYPTO\_E\_JOB\_ CANCELED

*Name* CsmJobKeySetValid *Comment* Interface to set a key valid.

*IsService* true

*Possible Errors*

<span id="page-120-3"></span><span id="page-120-2"></span><span id="page-120-1"></span>Request failed because the job has been canceled.

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* KeySetValid

*Comment* Operation to set a key valid. *Mapped to API* [Csm\\_JobKeySetValid](#page-70-3)

*Name* CsmJobKeySetInvalid

[E\\_NOT\\_OK](#page-119-2)

[E\\_NOT\\_OK](#page-119-2) [CRYPTO\\_E\\_BUSY](#page-119-4)

*Comment* Interface to set the status of the key to invalid.

[E\\_NOT\\_OK](#page-120-1)

*Comment* Operation to set the status of the key to invalid.

[E\\_NOT\\_OK](#page-120-1) [CRYPTO\\_E\\_BUSY](#page-120-3)

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

12 CRYPTO\_E\_JOB\_ CANCELED

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-120-2)

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-119-3)

**[SWS\_Csm\_91003] Definition of ClientServerInterface CsmJobKeySetInvalid** d

<span id="page-120-4"></span><span id="page-120-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

**[SWS\_Csm\_91036] Definition of ClientServerInterface CsmJobRandomSeed** d

121 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Variation* – *Possible Errors* [E\\_OK](#page-119-1)

*Variation* – *Possible Errors* [E\\_OK](#page-119-1)

*IsService* true

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* KeySetInvalid

*Mapped to API* [Csm\\_JobKeySetInvalid](#page-71-0)

*Variation* – *Possible Errors* [E\\_OK](#page-120-0)

*Variation* – *Possible Errors* [E\\_OK](#page-120-0)

c

*Possible Errors*

c

<span id="page-121-3"></span><span id="page-121-1"></span>Request failed, the key is not valid.

<span id="page-121-2"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

*Name* CsmJobRandomSeed

*IsService* true

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* RandomSeed

*Variation* – *Possible Errors* [E\\_OK](#page-121-0)

*Variation* –

*Possible Errors* [E\\_OK](#page-121-0)

*Parameters*

c

*Possible Errors*

*Comment* Interface to random seed operation.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<span id="page-121-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-121-5"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-121-2)

*Type* ConstVoidPtr

*Direction* IN

*Variation* – seedLength

*Variation* –

[E\\_NOT\\_OK](#page-121-1) [CRYPTO\\_E\\_BUSY](#page-121-3)

*Type* uint32 *Direction* IN

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-121-4) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-121-5)

[E\\_NOT\\_OK](#page-121-1)

*Comment* Utilize the random seed service. *Mapped to API* [Csm\\_JobRandomSeed](#page-71-1)

seedPtr

<span id="page-121-6"></span><span id="page-121-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

element

*Comment* Holds the data which shall be used for the random seed initialization.

*Comment* Contains the length of the seed in bytes.

**[SWS\_Csm\_91037] Definition of ClientServerInterface CsmJobKeyGenerate** d

122 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-122-3"></span><span id="page-122-1"></span>Request failed, the key is not valid.

<span id="page-122-2"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

<span id="page-122-8"></span><span id="page-122-7"></span>The service request failed because read access was

The service request failed because write access was

Request failed, the key is not valid.

*Name* CsmJobKeyGenerate

*IsService* true

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* KeyGenerate

*Mapped to API* [Csm\\_JobKeyGenerate](#page-72-0)

*Name* CsmJobKeyDerive

*IsService* true

*Possible Errors*

*Comment* Interface to execute key derive.

*Variation* – *Possible Errors* [E\\_OK](#page-122-0)

*Variation* – *Possible Errors* [E\\_OK](#page-122-0)

c

*Possible Errors*

*Comment* Interface to execute key generation.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<span id="page-122-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-122-5"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-122-2)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-122-4) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-122-5)

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

6 CRYPTO\_E\_KEY\_ READ\_FAIL

7 CRYPTO\_E\_KEY\_ WRITE\_FAIL

9 CRYPTO\_E\_KEY\_NOT\_ VALID

*Comment* Generates new key material and stores it in the key identified by keyId.

**[SWS\_Csm\_91038] Definition of ClientServerInterface CsmJobKeyDerive** d

<span id="page-122-12"></span><span id="page-122-6"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-122-11"></span><span id="page-122-10"></span>5

123 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

<span id="page-122-9"></span>denied.

denied.

[E\\_NOT\\_OK](#page-122-1)

[E\\_NOT\\_OK](#page-122-1) [CRYPTO\\_E\\_BUSY](#page-122-3)

<span id="page-122-13"></span><span id="page-122-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

element

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Request failed because the job has been canceled.

Request failed because of uninitialized source key

<span id="page-123-1"></span><span id="page-123-0"></span>4

*Comment* Derives a new key by using the key elements in the given key. The given key contains the key

**[SWS\_Csm\_91039] Definition of ClientServerInterface CsmJobKeyExchange**

0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-123-6"></span><span id="page-123-5"></span><span id="page-123-4"></span><span id="page-123-3"></span>5

124 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

element

elements for the password and salt. The derived key is stored in the key element with the id 1 of

*Comment* Holds the identifier of the key which is used to store the derived key.

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-123-2"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-123-0)

the key identified by targetCryptoKeyId.

[E\\_NOT\\_OK](#page-122-7)

targetKeyId

*Type* uint32 *Direction* IN

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-122-9) [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-122-10) [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-122-11) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-123-1)

*Comment* Interface to execute calculation of the public value for key exchange.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-123-2)

*Variation* –

[E\\_NOT\\_OK](#page-122-7) [CRYPTO\\_E\\_BUSY](#page-122-8)

*Name* CsmJobKeyExchangeCalcPubVal

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Operation* KeyDerive

*Mapped to API* [Csm\\_JobKeyDerive](#page-72-1)

*Variation* – *Possible Errors* [E\\_OK](#page-122-6)

*Variation* –

*Possible Errors* [E\\_OK](#page-122-6)

*Parameters*

c

**CalcPubVal** d

*Possible Errors*

*IsService* true

Request failed because the job has been canceled.

Request failed because of uninitialized source key

Request failed, the key is not valid.

element

*Comment* Contains the pointer to the memory location where the public value shall be

*Comment* Holds a pointer to the memory location in which the public value length in bytes

actual length of the returned value shall be stored.

**[SWS\_Csm\_91040] Definition of ClientServerInterface CsmJobKeyExchange**

<span id="page-124-3"></span>5

125 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the

<span id="page-124-1"></span><span id="page-124-0"></span>4

*Comment* Calculates the public value of the current user for the key exchange and stores the public key in

9 CRYPTO\_E\_KEY\_NOT\_ VALID

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-124-2"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-124-0)

[E\\_NOT\\_OK](#page-123-4)

the provided buffer.

*Type* VoidPtr *Direction* IN

stored.

*Type* [Csm\\_LengthPtr](#page-140-5)

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-124-1) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-124-2)

*Comment* Interface to execute calculation of shared secret for key exchange.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

publicValuePtr

*Variation* – publicValueLengthPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-123-4) [CRYPTO\\_E\\_BUSY](#page-123-5)

*Name* CsmJobKeyExchangeCalcSecret

*Operation* KeyExchangeCalcPubVal

*Mapped to API* [Csm\\_JobKeyExchangeCalcPubVal](#page-73-0)

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* – *Possible Errors* [E\\_OK](#page-123-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-123-3)

*IsService* true

*Parameters*

c

**CalcSecret** d

<span id="page-125-2"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

<span id="page-125-3"></span><span id="page-125-1"></span>Request failed, the key is not valid.

<span id="page-125-0"></span>4 0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

*Comment* Calculates the shared secret key for the key exchange with the key material of the key identified

*Comment* Contains the number of bytes of the partner public value.

<span id="page-125-4"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-125-5"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-125-2)

[E\\_NOT\\_OK](#page-125-1)

same key. *Mapped to API* [Csm\\_JobKeyExchangeCalcSecret](#page-74-1)

partnerPublicValuePtr

*Direction* IN

*Variation* – partnerPublicValueLength *Type* uint32 *Direction* IN

*Variation* –

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-125-4) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-125-5)

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

**[SWS\_Csm\_91113] Definition of ClientServerInterface CsmJobKeyWrap** d

<span id="page-125-6"></span>5

126 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[E\\_NOT\\_OK](#page-125-1) [CRYPTO\\_E\\_BUSY](#page-125-3)

*Type* [Csm\\_KeyDataType\\_{Crypto}](#page-132-2)

*Operation* KeyExchangeCalcSecret

*Possible Errors*

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* – *Possible Errors* [E\\_OK](#page-125-0)

*Variation* –

*Possible Errors* [E\\_OK](#page-125-0)

*Name* CsmJobKeyWrap

*IsService* true

*Comment* Interface to execute key wrap.

*Parameters*

c

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

element

by the keyId and the partner public key. The shared secret key is stored as a key element in the

*Comment* Holds the pointer to the memory location containing the partner's public value.

<span id="page-126-3"></span><span id="page-126-1"></span>The service request failed because read access was

<span id="page-126-6"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-126-2"></span>Request failed because the job has been canceled.

Request failed because of uninitialized source key

Request failed, the key is not valid.

<span id="page-126-0"></span>4 0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

6 CRYPTO\_E\_KEY\_ READ\_FAIL

*Possible Errors*

*Operation* CancelJob

*Operation* KeyWrap

*Mapped to API* [Csm\\_JobKeyWrap](#page-74-0)

*Mapped to API* [Csm\\_CancelJob](#page-78-1)

[E\\_NOT\\_OK](#page-126-1)

sourceKeyId

*Type* uint32 *Direction* IN

*Type* VoidPtr *Direction* IN

*Type* [Csm\\_LengthPtr](#page-140-5)

*Variation* – ciphertextPtr

*Variation* – ciphertextLengthPtr

*Direction* IN

*Variation* – authenticatorPtr *Type* VoidPtr

*Direction* IN

*Comment* –

*Variation* – *Possible Errors* [E\\_OK](#page-126-0)

*Variation* –

*Parameters*

12 CRYPTO\_E\_JOB\_ CANCELED

<span id="page-126-7"></span>13 CRYPTO\_E\_KEY\_ EMPTY

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-126-2)

authenticatorLengthPtr shall be set to zero.

*Comment* Wraps the plaintext key given by sourceKeyId (in the key element with the id 1) with the key

*Comment* Holds the identifier of the key to be wrapped.

*Comment* References the data of the wrapped key.

*Comment* Contains the length in bytes of the wrapped key.

5

127 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-126-5"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

<span id="page-126-4"></span>denied.

element

wrapping key associated with the jobId. The wrapped key will be written to ciphertextPtr. If the algorithm does provide an authenticator this will be written to authenticatorPtr. If the algorithm has no authenticator or the algorithm has an authenticator and no authentication shall be done,

<span id="page-127-3"></span><span id="page-127-1"></span>The service request failed because write access was

<span id="page-127-6"></span>Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

<span id="page-127-2"></span>Request failed because the job has been canceled.

Request failed, the key is not valid.

4 *Comment* Contains the pointer to the data of the authenticator.

*Comment* Contains the length in bytes of the authenticator.

**[SWS\_Csm\_91114] Definition of ClientServerInterface CsmJobKeyUnwrap** d

<span id="page-127-7"></span><span id="page-127-0"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

128 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

<span id="page-127-4"></span>denied.

*Variation* – authenticatorLengthPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-126-1) [CRYPTO\\_E\\_BUSY](#page-126-3)

*Possible Errors* [E\\_OK](#page-126-0)

*Name* CsmJobKeyUnwrap

*IsService* true

*Operation* CancelJob *Comment* Cancels the job. *Mapped to API* [Csm\\_CancelJob](#page-78-1)

*Variation* – *Possible Errors* [E\\_OK](#page-127-0)

*Possible Errors*

*Comment* Interface to execute key unwrap.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

7 CRYPTO\_E\_KEY\_ WRITE\_FAIL

12 CRYPTO\_E\_JOB\_ CANCELED

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-127-2)

[E\\_NOT\\_OK](#page-127-1)

<span id="page-127-5"></span>9 CRYPTO\_E\_KEY\_NOT\_ VALID

10 CRYPTO\_E\_KEY\_SIZE\_ MISMATCH

c

*Type* [Csm\\_LengthPtr](#page-140-5)

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-126-4) [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-126-5) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-126-6) [CRYPTO\\_E\\_JOB\\_CANCELED](#page-126-2) [CRYPTO\\_E\\_KEY\\_EMPTY](#page-126-7)

*Comment* Unwraps the wrapped key given by the ciphertextPtr with the key wrapping key associated with

verifyPtr will be set to CRYPTO\_E\_VER\_OK.

*Comment* References the data of the wrapped key.

*Comment* Contains the length in bytes of the wrapped key.

*Comment* Contains the pointer to the data of the authenticator.

*Comment* Contains the length in bytes of the authenticator.

129 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

the jobId. The unwrapped key will be written to targetKeyId in the element with the Id 1. If an authentication shall be done, the authenticator shall be referenced with authenticatorPtr. If the algorithm has no authenticator or the algorithm has an authenticator and no authentication shall be done, authenticatorLengthPtr shall be set to zero. If the algorithm has no authentication,

*Comment* Holds the identifier of the slot where the plaintext key shall be written.

*Operation* KeyUnwrap

*Variation* –

*Parameters*

*Mapped to API* [Csm\\_JobKeyUnwrap](#page-75-0)

targetKeyId

*Type* uint32 *Direction* IN

*Type* ConstVoidPtr

*Variation* – ciphertextPtr

*Direction* IN

*Variation* – ciphertextLength *Type* uint32 *Direction* IN

*Variation* – authenticatorPtr

*Direction* IN

*Variation* – authenticatorLength *Type* uint32 *Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-127-1) [CRYPTO\\_E\\_BUSY](#page-127-3)

*Type* [Csm\\_VerifyResultPtr](#page-141-2)

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-127-4) [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-127-5) [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-127-6) [CRYPTO\\_E\\_JOB\\_CANCELED](#page-127-2)

*Comment* Contains the verification result.

verifyPtr

*Possible Errors* [E\\_OK](#page-127-0)

c

*Type* ConstVoidPtr

<span id="page-129-0"></span>**8.7.4 Client-Server-Interfaces (Context Service)**

*Name* CsmContextService\_{Job} *Comment* Interface to context data operation

*Operation* RestoreContextJob *Comment* Restore the job context. *Mapped to API* [Csm\\_RestoreContextJob](#page-77-0)

<span id="page-129-4"></span>PORT

contextBuffer

*Direction* IN

*Variation* – contextBufferLength *Type* uint32 *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-129-2) [CRYPTO\\_E\\_BUSY](#page-129-3)

*Comment* Save the job context to the provided buffer.

contextBufferPtr *Type* VoidPtr *Direction* IN

*Variation* – contextBufferLengthPtr *Type* uint32 *Direction* IN

*Variation* –

*Type* ConstVoidPtr

**vice\_{Job}** d

*Possible Errors*

*Parameters*

*IsService* true

*Variation* –

*Possible Errors* [E\\_OK](#page-129-1)

*Variation* –

*Parameters*

*Operation* SaveContextJob

*Mapped to API* [Csm\\_SaveContextJob](#page-76-1)

**[SWS\_Csm\_91106] Definition of ClientServerInterface CsmContextSer-**

*Variation* {ecuc(Csm/CsmJobs/CsmJob. CsmJobServiceInterfaceContextUsePort)} == CRYPTO\_USE\_

<span id="page-129-2"></span><span id="page-129-1"></span>0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-129-3"></span>2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* Provides the buffer for the context as [DATA\_REFERENCE].

*Comment* Provides the buffer for the context as [DATA\_REFERENCE].

5

130 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the context buffer as [DATA\_REFERENCE].

*Comment* Contains the length in bytes of the context buffer.

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

4

<span id="page-130-2"></span>**[SWS\_Csm\_00928] Definition of ClientServerInterface CallbackNotification**

*Possible Errors* [E\\_OK](#page-129-1)

c

d

[E\\_NOT\\_OK](#page-129-2) [CRYPTO\\_E\\_BUSY](#page-129-3)

<span id="page-130-0"></span>**8.7.5 Client-Server-Interface Callbacks**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Comment* Interface for the callback notification.

*Possible Errors* – – –

*Comment* Notifies the application with a return value that the job has finished.

*Type* [Crypto\\_ResultType](#page-132-1)

*Comment* Return value that shall be returned to the application

**[SWS\_Csm\_01029] Definition of ImplementationDataType Crypto\_Operation**

<span id="page-130-3"></span>5

131 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Name* CallbackNotification

*Operation* CallbackNotification

*Mapped to API* [Csm\\_CallbackNotification](#page-81-3)

<span id="page-130-1"></span>**8.7.6 Implementation Data Types**

*Name* Crypto\_OperationModeType

<span id="page-130-4"></span>result

*Direction* IN

*Variation* –

*IsService* true *Variation* –

*Variation* –

*Possible Errors* –

*Parameters*

**ModeType** d

*Kind* Type *Derived from* uint8

c

<span id="page-131-0"></span>0x01 Operation Mode is "Start". The

0x02 Operation Mode is "Update".

deleted.

results.

<span id="page-131-7"></span>0x03 Operation Mode is "Stream Start".

<span id="page-131-1"></span>0x04 Operation Mode is "Finish". The

0x07 Operation Mode is "Single Call".

0x08 Operation mode is "Save

<span id="page-131-6"></span>0x10 Operation mode is "Restore

"Finish".

workspace.

4

*Description* Enumeration which operation shall be performed. This enumeration is constructed from a bit mask, where the first bit indicates "Start", the second "Update" and the third "Finish".

**[SWS\_Csm\_01024] Definition of ImplementationDataType Crypto\_VerifyResult**

132 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-131-4"></span>CRYPTO\_E\_VER\_OK 0x00 The result of the verification is

CRYPTO\_E\_VER\_NOT\_OK 0x01 The result of the verification is

CRYPTO\_

*Range*

CRYPTO\_

<span id="page-131-2"></span>UPDATE

CRYPTO\_

CRYPTO\_

CRYPTO\_

CRYPTO\_

<span id="page-131-5"></span>CONTEXT

CRYPTO\_

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_Csm\_Type.h

c

**Type** d

*Range*

c

*Available via* Rte\_Csm\_Type.h

*Name* Crypto\_VerifyResultType

OPERATIONMODE\_

OPERATIONMODE\_ STREAMSTART

<span id="page-131-3"></span>OPERATIONMODE\_ SINGLECALL

OPERATIONMODE\_ RESTORE\_CONTEXT

OPERATIONMODE\_FINISH

OPERATIONMODE\_SAVE\_

*Description* Enumeration of the result type of verification operations.

OPERATIONMODE\_START

AUTOSAR CP R24-11

job's state shall be reset, i.e. previous input data and intermediate results shall be

Used to calculate intermediate

Mixture of "Start" and "Update".

calculations shall be finalized.

Mixture of "Start", "Update" and

workspace context". Context data shall be provided by the crypto driver to the application.

workspace context". Application provides the context data that was previously stored and the crypto driver shall restore the internal

"true", i.e. the two compared elements are identical. This return code shall be given as value "0"

"false", i.e. the two compared elements are not identical. This return code shall be given as

value "1".

Used for streaming.

**[SWS\_Csm\_00828] Definition of ImplementationDataType Csm\_KeyData**

*Size* max({ecuc(Csm/CsmKeys/CsmKey/CsmKeyRef->CryIfKey/CryIfKeyRef->CryptoKey/CryptoKey

<span id="page-132-0"></span>**[SWS\_Csm\_91044] Definition of ImplementationDataType Crypto\_ResultType**

<span id="page-132-2"></span>TypeRef->CryptoKeyType/CryptoKeyElementRef->CryptoKeyElement/CryptoKeyElementSize)

<span id="page-132-1"></span>E\_OK 0x00 The service request is successful. E\_NOT\_OK 0x01 The service request failed. CRYPTO\_E\_BUSY 0x02 The service request failed

0x04 The service request failed

0x06 The service request failed

0x07 The service request failed

0x08 The service request failed

0x09 The service request failed

0x0A The service request failed

0x0C The service request failed

0x0E Custom processing failed.

CRYPTO\_E\_KEY\_EMPTY 0x0D The service request failed

133 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

match.

canceled.

key element.

**Type\_{Crypto}** d

c

d

*Range*

*Name* Csm\_KeyDataType\_{Crypto}

*Available via* Rte\_Csm\_Type.h

*Name* Crypto\_ResultType

*Kind* Type *Derived from* uint8

Elements

*Upstream requirements:* [SRS\\_CryptoStack\\_00095](#page-17-0)

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_READ\_

CRYPTO\_E\_KEY\_WRITE\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

CRYPTO\_E\_CUSTOM\_

*Description* Return for Std\_ReturnType for Cryptostack.

EXHAUSTED

FAIL

FAIL

VALID

AVAILABLE

MISMATCH

ERROR

*Variation* –

c

*Available via* Rte\_Csm\_Type.h

CRYPTO\_E\_JOB\_ CANCELED

*Kind* Array *Element type* uint8

*Variation* Crypto = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

*Description* Array long enough to store any key element of the considered key

AUTOSAR CP R24-11

because the service is still busy

because read access was denied

because the writing access failed

because the key is not available

because the key is invalid.

because the Job has been

because the key size does not

because of uninitialized source

because the entropy of the random number generator is

exhausted

<span id="page-133-2"></span>**[SWS\_Csm\_01920] Definition of ImplementationDataType Csm\_HashData**

*Size* {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashDataMaxLength} Elements

<span id="page-133-0"></span>**[SWS\_Csm\_00912] Definition of ImplementationDataType Csm\_HashResult**

*Size* {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashResultLength} Elements

<span id="page-133-1"></span>**[SWS\_Csm\_00935] Definition of ImplementationDataType Csm\_MacGenerate**

*Size* {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/CsmMacGenerateDataMax

134 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type\_{Crypto}**

**Type\_{Crypto}**

d

c

d

c

d

c

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data which shall be hashed.

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data of the hash. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_MacGenerateDataType\_{Crypto}

<span id="page-133-5"></span>Length} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data from which a MAC shall be generated.

*Variation* Crypto={ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

<span id="page-133-4"></span>*Name* Csm\_HashResultType\_{Crypto}

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

**DataType\_{Crypto}**

<span id="page-133-3"></span>*Name* Csm\_HashDataType\_{Crypto}

*Available via* Rte\_Csm\_Type.h

<span id="page-134-2"></span>**[SWS\_Csm\_00927] Definition of ImplementationDataType Csm\_MacGenerateRe-**

*Size* {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/CsmMacGenerateResult

<span id="page-134-0"></span>**[SWS\_Csm\_00802] Definition of ImplementationDataType Csm\_MacVerifyData**

*Size* {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/CsmMacVerifyDataMaxLength}

<span id="page-134-1"></span>**[SWS\_Csm\_00803] Definition of ImplementationDataType Csm\_MacVerifyCom-**

*Size* {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/CsmMacVerifyCompareLength}/8

135 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**sultType\_{Crypto}**

d

c

d

c

d

c

**Type\_{Crypto}**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

<span id="page-134-3"></span>*Name* Csm\_MacGenerateResultType\_{Crypto}

Length} Elements *Description* Array long enough to store the data of the MAC. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_MacVerifyDataType\_{Crypto}

<span id="page-134-4"></span>Elements

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_MacVerifyCompareType\_{Crypto}

<span id="page-134-5"></span>Elements

*Available via* Rte\_Csm\_Type.h

*Kind* Array *Element type* uint8

*Description* Array long enough to store a MAC to be verified. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Available via* Rte\_Csm\_Type.h

**pareType\_{Crypto}**

*Kind* Array *Element type* uint8

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the data for whichs MAC shall be verified.

*Available via* Rte\_Csm\_Type.h

*Kind* Array *Element type* uint8

<span id="page-135-0"></span>**[SWS\_Csm\_01921] Definition of ImplementationDataType Csm\_EncryptData**

*Size* {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptDataMaxLength} Elements

<span id="page-135-1"></span>**[SWS\_Csm\_01922] Definition of ImplementationDataType Csm\_EncryptResult**

*Size* {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptResultMaxLength}

<span id="page-135-2"></span>**[SWS\_Csm\_01923] Definition of ImplementationDataType Csm\_DecryptData**

*Size* {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/CsmDecryptDataMaxLength}

136 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type\_{Crypto}**

**Type\_{Crypto}**

**Type\_{Crypto}**

d

c

d

c

d

c

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_EncryptResultType\_{Crypto}

<span id="page-135-4"></span>Elements

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_DecryptDataType\_{Crypto}

<span id="page-135-5"></span>Elements

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data to be decrypted. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the data of the cipher. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the data to be encrypted. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

<span id="page-135-3"></span>*Name* Csm\_EncryptDataType\_{Crypto}

*Available via* Rte\_Csm\_Type.h

<span id="page-136-0"></span>**[SWS\_Csm\_01924] Definition of ImplementationDataType Csm\_DecryptResult**

*Size* {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/CsmDecryptResultMaxLength}

<span id="page-136-1"></span>**[SWS\_Csm\_01925] Definition of ImplementationDataType Csm\_AEADEncrypt**

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/CsmAEADEncrypt

<span id="page-136-2"></span>**[SWS\_Csm\_01928] Definition of ImplementationDataType Csm\_AEADEncrypt**

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/CsmAEADEncrypt

137 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type\_{Crypto}**

d

c

d

c

d

c

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Kind* Array *Element type* uint8

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the data of the decrypted plaintext.

*Name* Csm\_DecryptResultType\_{Crypto}

<span id="page-136-3"></span>Elements

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_AEADEncryptPlaintextType\_{Crypto}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_AEADEncryptAssociatedDataType\_{Crypto} *Kind* Array *Element type* uint8

*Description* Array long enough to store the data of the header. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

<span id="page-136-5"></span>AssociatedDataMaxLength} Elements

*Kind* Array *Element type* uint8

<span id="page-136-4"></span>PlaintextMaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the plaintext to be encrypted with AEAD.

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

**AssociatedDataType\_{Crypto}**

*Available via* Rte\_Csm\_Type.h

**PlaintextType\_{Crypto}**

<span id="page-137-2"></span>**[SWS\_Csm\_01927] Definition of ImplementationDataType Csm\_AEADEncryptCi-**

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/CsmAEADEncrypt

<span id="page-137-1"></span>**[SWS\_Csm\_01926] Definition of ImplementationDataType Csm\_AEADEncrypt**

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/CsmAEADEncryptTag

<span id="page-137-0"></span>**[SWS\_Csm\_00922] Definition of ImplementationDataType Csm\_AEADDecryptCi-**

*Size* {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecryptCiphertextMaxLength}

138 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**phertextType\_{Crypto}**

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

**phertextType\_{Crypto}**

**TagType\_{Crypto}**

d

c

d

c

d

c

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_AEADEncryptCiphertextType\_{Crypto}

*Description* Array long enough to store the data of the cipher. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_AEADEncryptTagType\_{Crypto}

Length)} Elements *Description* Array long enough to store the data of the Tag. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_AEADDecryptCiphertextType\_{Crypto}

<span id="page-137-5"></span>Elements

*Available via* Rte\_Csm\_Type.h

*Kind* Array *Element type* uint8

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the ciphertext to be decrypted with AEAD.

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

<span id="page-137-4"></span><span id="page-137-3"></span>CiphertextMaxLength} Elements

<span id="page-138-0"></span>**[SWS\_Csm\_00923] Definition of ImplementationDataType Csm\_AEADDecrypt**

*Size* {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecryptAssociatedDataMax

<span id="page-138-1"></span>**[SWS\_Csm\_01074] Definition of ImplementationDataType Csm\_AEADDecrypt**

*Size* (({ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecryptTag

<span id="page-138-2"></span>**[SWS\_Csm\_01075] Definition of ImplementationDataType Csm\_AEADDecrypt**

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecrypt

139 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**AssociatedDataType\_{Crypto}**

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

**PlaintextType\_{Crypto}**

**TagType\_{Crypto}**

d

c

d

c

d

c

<span id="page-138-3"></span>*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_AEADDecryptAssociatedDataType\_{Crypto} *Kind* Array *Element type* uint8

Length} Elements *Description* Array long enough to store the data of the header. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

<span id="page-138-4"></span>*Name* Csm\_AEADDecryptTagType\_{Crypto}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

<span id="page-138-5"></span>*Name* Csm\_AEADDecryptPlaintextType\_{Crypto}

*Kind* Array *Element type* uint8

PlaintextMaxLength} Elements *Description* Array long enough to store the data of the plaintext. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Kind* Array *Element type* uint8

Length)}+7)/8) Elements *Description* Array long enough to store the data of the Tag. *Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

<span id="page-139-2"></span>**[SWS\_Csm\_01083] Definition of ImplementationDataType Csm\_SignatureGener-**

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/CsmSignature

<span id="page-139-0"></span>**[SWS\_Csm\_01077] Definition of ImplementationDataType Csm\_SignatureGener-**

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/CsmSignature

<span id="page-139-1"></span>**[SWS\_Csm\_01078] Definition of ImplementationDataType Csm\_SignatureVerify**

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/CsmSignatureVerify

140 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* Array long enough to store the data from which the signature shall be generated.

**ateDataType\_{Crypto}**

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

**DataType\_{Crypto}**

**ateResultType\_{Crypto}**

d

c

d

c

d

c

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_SignatureGenerateDataType\_{Crypto}

*Kind* Array *Element type* uint8

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_SignatureVerifyDataType\_{Crypto}

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data for whichs signature shall be verified.

<span id="page-139-5"></span>DataMaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_SignatureGenerateResultType\_{Crypto}

*Kind* Array *Element type* uint8

GenerateResultLength} Elements *Description* Array long enough to store the signature and its length. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

<span id="page-139-4"></span><span id="page-139-3"></span>GenerateDataMaxLength} Elements

<span id="page-140-1"></span>**[SWS\_Csm\_01079] Definition of ImplementationDataType Csm\_SignatureVerify**

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/CsmSignatureVerify

<span id="page-140-0"></span>**[SWS\_Csm\_00930] Definition of ImplementationDataType Csm\_RandomGener-**

*Size* {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/CsmRandomGenerateConfig/CsmRandom

<span id="page-140-2"></span>**[SWS\_Csm\_91045] Definition of ImplementationDataType Csm\_LengthPtr**

*Description* ImplementationDataType of category DATA\_REFERENCE with the pointer target uint32 to be

141 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-140-5"></span>able to return asynchronously the length.

**CompareType\_{Crypto}**

*Available via* Rte\_Csm\_Type.h

*Available via* Rte\_Csm\_Type.h

*Name* Csm\_LengthPtr

*Available via* Rte\_Csm\_Type.h

*Kind* Pointer *Type* uint32\*

*Variation* –

**ateResultType\_{Crypto}**

d

c

d

c

d

c

<span id="page-140-3"></span>*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

<span id="page-140-4"></span>*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Name* Csm\_RandomGenerateResultType\_{Crypto}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Kind* Array *Element type* uint8

GenerateResultLength) Elements *Description* Array long enough to store the data of the random number. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_SignatureVerifyCompareType\_{Crypto}

*Kind* Array *Element type* uint8

CompareLength} Elements *Description* Array long enough to store a signature to be verified. *Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

<span id="page-141-1"></span>0x00 The status of the key is invalid (for

0x01 The status of the key is valid (for

0x02 Indicates that the NV RAM Block

called).

SetValid).

by NVM.

example after Csm\_KeyElement Set the Csm\_KeySetValid was not

that is assigned to this key are currently being updated. The update operation is in progress and has not yet been completed

example the status was successfully set by the Csm\_Key

<span id="page-141-0"></span>**[SWS\_Csm\_91046] Definition of ImplementationDataType Csm\_VerifyResultPtr**

*Description* ImplementationDataType of category DATA\_REFERENCE with the pointer target Crypto\_Verify ResultType to be able to return asynchronously the verify result.

**[SWS\_Csm\_91102] Definition of ImplementationDataType Crypto\_KeyStatus**

142 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

<span id="page-141-2"></span>*Name* Csm\_VerifyResultPtr

*Available via* Rte\_Csm\_Type.h

*Name* Crypto\_KeyStatusType

CRYPTO\_KEYSTATUS\_

CRYPTO\_KEYSTATUS\_

CRYPTO\_KEYSTATUS\_ UPDATE\_IN\_PROGRESS

INVALID

VALID

*Description* Enumeration for key status.

*Available via* Rte\_Csm\_Type.h

*Type* [Crypto\\_VerifyResultType\\*](#page-131-4)

*Kind* Pointer

*Variation* –

*Kind* Type *Derived from* uint8

*Variation* –

d

c

**Type** d

*Range*

c

[Cfg},](#page-92-7) [CsmMacVerify\\_{PrimitiveCfg},](#page-93-7) [CsmEncrypt\\_{](#page-95-6) [PrimitiveCfg},](#page-95-6) [CsmDecrypt\\_{PrimitiveCfg},](#page-96-7) [CsmAEAD](#page-97-7) [Encrypt\\_{PrimitiveCfg},](#page-97-7) [CsmAEADDecrypt\\_{Primitive](#page-99-6) [Cfg},](#page-99-6) [CsmSignatureGenerate\\_{PrimitiveCfg},](#page-100-6) [Csm](#page-101-2) [SignatureVerify\\_{PrimitiveCfg},](#page-101-2) [CsmRandomGenerate\\_{](#page-103-7)

<span id="page-142-1"></span>**[SWS\_Csm\_01042] Definition of Port CsmKey\_{Key} provided by module Csm**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-16-12) [SRS\\_CryptoStack\\_00091](#page-17-5)

*Kind* ProvidedPort *Interface* [CsmKeyManagement\\_{Key}](#page-85-11)

*Argument Value(s) Value* {ecuc(Csm/CsmKeys/CsmKey/CsmKeyId)} *Variation* {ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE

*Description* Port related to a specific cryptographic key to execute the key management functions

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-16-12) [SRS\\_CryptoStack\\_00091](#page-17-5)

<span id="page-142-2"></span>**[SWS\_Csm\_91023] Definition of Port CsmJob\_{Job} provided by module Csm**

*Kind* ProvidedPort *Interface* [CsmHash\\_{PrimitiveCfg},](#page-91-4) [CsmMacGenerate\\_{Primitive](#page-92-7)

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic calculations

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

*Value* CRYPTO\_OPERATIONMODE\_SINGLECALL *Variation* ({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_PORT) && ({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef)} != NULL) Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

143 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* [Crypto\\_OperationModeType](#page-130-3)

[PrimitiveCfg}](#page-103-7)

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->CsmPrimitives/\*.SHORT-NAME)}

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

<span id="page-142-0"></span>**8.7.7 Ports**

*Name* CsmKey\_{Key}

*Name* CsmJob\_{Job}

synchronously.

synchronously.

*Type* uint32

*Port Defined Type* uint32

d

c

d

c

*Port Defined Argument Value(s)*

[Verify,](#page-106-8) [CsmEncrypt,](#page-107-4) [CsmDecrypt,](#page-109-8) [CsmAEADEncrypt,](#page-110-8) [CsmAEADDecrypt,](#page-112-8) [CsmSignatureGenerate,](#page-114-7) [Csm](#page-115-8)

[Wrap,](#page-125-6) [CsmRandomGenerate,](#page-116-6) [CsmJobKeyDerive,](#page-122-12) [Csm](#page-123-6) [JobKeyExchangeCalcPubVal,](#page-123-6) [CsmJobKeyExchangeCalc](#page-124-3) [Secret,](#page-124-3) [CsmJobKeyGenerate,](#page-122-13) [CsmJobKeySetValid,](#page-119-5) [Csm](#page-121-6)

<span id="page-143-0"></span>**[SWS\_Csm\_91062] Definition of Port CsmJob\_{Job} provided by module Csm**

*Kind* ProvidedPort *Interface* [CsmCustom,](#page-117-0) [CsmHash,](#page-104-4) [CsmMacGenerate,](#page-105-8) [CsmMac](#page-106-8)

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic calculations

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

*Value* CRYPTO\_OPERATIONMODE\_SINGLECALL *Variation* ({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_PORT\_

<span id="page-143-1"></span>**[SWS\_Csm\_91112] Definition of Port CsmJob\_{Job} provided by module Csm**

*Kind* ProvidedPort *Interface* [CsmJobKeySetInvalid,](#page-120-4) [CsmJobKeyUnwrap,](#page-127-7) [CsmJobKey](#page-125-6)

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic calculations

144 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

synchronously or asynchronously (no Operation Mode).

*Variation* ({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_PORT\_

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

*Argument Value(s) Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

[JobRandomSeed](#page-121-6)

*Type* [Crypto\\_OperationModeType](#page-130-3)

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-16-12) [SRS\\_CryptoStack\\_00091](#page-17-5)

[SignatureVerify](#page-115-8)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-16-12) [SRS\\_CryptoStack\\_00091](#page-17-5)

synchronously or asynchronously. *Type* uint32

OPTIMIZED)

d

c

d

c

*Port Defined Argument Value(s)*

*Name* CsmJob\_{Job}

*Name* CsmJob\_{Job}

*Port Defined Type* uint32

OPTIMIZED)

<span id="page-144-0"></span>**[SWS\_Csm\_00934] Definition of Port CallbackNotification\_{Job} required by**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-16-12) [SRS\\_CryptoStack\\_00091](#page-17-5)

*Variation* ({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)}==CRYPTO\_PROCESSING\_

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

*Kind* ProvidedPort *Interface* [CsmContextService\\_{Job}](#page-129-4)

*Argument Value(s) Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

ASYN)&&(CsmJob/CsmJobInterfaceUsePort!=CRYPTO\_USE\_FNC)

<span id="page-144-1"></span>**[SWS\_Csm\_91105] Definition of Port CsmContext\_{Job} provided by module**

*Variation* {ecuc(Csm/CsmJobs/CsmJob. CsmJobServiceInterfaceContextUsePort)} == CRYPTO\_USE\_

145 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Job={ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

*Kind* RequiredPort *Interface* [CallbackNotification](#page-130-4)

**module Csm**

*Name* CallbackNotification\_{Job}

*Description* Port for the callback notification.

*Upstream requirements:* [SRS\\_CryptoStack\\_00090](#page-16-12)

*Description* Port related to context data operation.

*Port Defined Type* uint32

PORT

*Name* CsmContext\_{Job}

d

c

d

c

**Csm**

«module» :Crypto

callback with result

Crypto\_ProcessJob(Std\_ReturnType, uint32, Crypto\_JobType\*\*)

return()

<Service>()

The following sequence diagrams concentrate on the interaction between the CSM

The following diagram (Sequence diagram for asynchronous call) shows a sample sequence of function calls for a request performed asynchronously. The result of the asynchronous function can be accessed after an asynchronous notification (invocation

<Service>()

return()

callback with result

**Figure 9.1: Sequence Diagram for Asynchronous Call with Callback**

The following diagram (Sequence diagram for synchronous calls) shows a sample sequence of function calls with the scheduler for a request performed synchronously.

146 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

«module» :CryIf

module and software components respectively the ECU state manager.

:Csm

<span id="page-145-0"></span>**9 Sequence diagrams**

<span id="page-145-1"></span>**9.1 Asynchronous Calls**

of the configured callback function).

<span id="page-145-2"></span>**9.2 Synchronous Calls**

Application «module»

<Service>()

return()

callback with result

«module» :Crypto

return with result()

<Service>()

«module» :Csm

return with result()

<Service>()

:Application

«module» :CryIf

<Service>()

return with result()

**Figure 9.2: Sequence Diagram for Synchronous Call**

147 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-147-0"></span>**10 Configuration specification**

<span id="page-147-1"></span>**10.1 How to read this chapter**

Csm.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-147-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-147-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[6\]](#page-12-8).

The following chapters summarize all configuration parameters. The detailed meanings

148 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

intend to leave Chapter [10.1](#page-147-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-318-0) specifies published information of the module Csm.

<span id="page-147-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-18-0) and Chapter [8.](#page-36-0)

CsmGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmCallbacks: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MainFunction. For each partition, where the Csm module shall be instantiated, at least one MainFunction instance needs to be

+container

<span id="page-148-1"></span>**Figure 10.1: Crypto Service Manager Layout**

**[ECUC\_Csm\_00818] Definition of EcucModuleDef Csm** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Csm (CryptoServiceManager) module.

[CsmCallbacks](#page-305-1) 0..1 Container for callback function configurations [CsmGeneral](#page-149-2) 1 Container for common configuration options. [CsmInOutRedirections](#page-166-2) 0..1 Configuration for CSM redirection configurations

[CsmMainFunction](#page-151-0) 0..\* Each element of this container defines one instance of Csm\_

configured.

149 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[CsmJobs](#page-154-2) 0..1 Container for configuration of CSM jobs. [CsmKeys](#page-160-1) 0..1 Container for CSM key configurations.

[CsmPrimitives](#page-173-0) 0..\* Container for configuration of CsmPrimitives [CsmQueues](#page-162-1) 0..1 Container for CSM queue configurations

**Module Name** Csm

**Post-Build Variant Support** false

**Included Containers**

c

**Supported Config Variants** VARIANT-PRE-COMPILE

+container

+container

+container

+container

+container

+container

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-148-0"></span>**10.2.1 Csm**

Csm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmDevErrorDetect: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

CsmVersionInfoApi: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.2: Crypto Service Manager General Layout**

**[ECUC\_Csm\_00002] Definition of EcucParamConfContainerDef CsmGeneral** d

**Link time** –

**Post-build time** –

<span id="page-149-3"></span>**[ECUC\_Csm\_00001] Definition of EcucBooleanParamDef CsmDevErrorDetect** d

<span id="page-149-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

150 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-149-2"></span>**Pre-compile time** X All Variants

+parameter

<span id="page-149-0"></span>**10.2.2 CsmGeneral**

**Container Name** CsmGeneral **Parent Container** [Csm](#page-148-1)

**Parameter Name** CsmDevErrorDetect **Parent Container** [CsmGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

CsmGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Description** Container for common configuration options.

**Parameter Name Multiplicity ECUC ID**

[CsmDevErrorDetect](#page-149-1) 1 [\[ECUC\\_Csm\\_00001\]](#page-149-3) [CsmVersionInfoApi](#page-150-1) 1 [\[ECUC\\_Csm\\_00003\]](#page-150-2)

**Description** Switches the development error detection and notification on or off.

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

4

<span id="page-150-2"></span>**[ECUC\_Csm\_00003] Definition of EcucBooleanParamDef CsmVersionInfoApi** d

**Description** Pre-processor switch to enable and disable availability of the API Csm\_GetVersion

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

CsmMainFunctionPeriod: EcucFloatParamDef

CsmMainFunctionPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.3: Crypto Service Manager MainFunction Layout**

151 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+reference +destination

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

is not available.

<span id="page-150-1"></span>Info(). True: API Csm\_GetVersionInfo() is available. False: API Csm\_GetVersionInfo()

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** CsmVersionInfoApi **Parent Container** [CsmGeneral](#page-149-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

Csm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

<span id="page-150-0"></span>**10.2.3 CsmMainFunction**

c

c

**[ECUC\_Csm\_00279] Definition of EcucParamConfContainerDef CsmMainFunc-**

**Description** Each element of this container defines one instance of Csm\_MainFunction. For each

<span id="page-151-2"></span>**[ECUC\_Csm\_00113] Definition of EcucFloatParamDef CsmMainFunctionPeriod** d

<span id="page-151-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

instance needs to be configured.

[CsmMainFunctionPeriod](#page-151-1) 0..1 [\[ECUC\\_Csm\\_00113\]](#page-151-2) [CsmMainFunctionPartitionRef](#page-151-3) 1 [\[ECUC\\_Csm\\_00280\]](#page-151-4)

**Description** Specifies the period of main function Csm\_MainFunction in seconds.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-151-4"></span>**[ECUC\_Csm\_00280] Definition of EcucReferenceDef CsmMainFunctionPartition**

<span id="page-151-3"></span>5

152 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to EcucPartition, where the according CsmMainFunction instance is

**Parameter Name Multiplicity ECUC ID**

<span id="page-151-0"></span>partition, where the Csm module shall be instantiated, at least one MainFunction

**tion** d

c

c

**Ref** d

**Container Name** CsmMainFunction

**Parameter Name** CsmMainFunctionPeriod **Parent Container** [CsmMainFunction](#page-151-0)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmMainFunctionPartitionRef

assigned to.

**Parent Container** [CsmMainFunction](#page-151-0)

**Parent Container** [Csm](#page-148-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

4

153 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Type** Reference to EcucPartition

<span id="page-153-0"></span>**10.2.4 CsmJobs**

+subContainer

CsmJobs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmJobId: EcucIntegerParamDef

CsmJobPriority: EcucIntegerParamDef

CsmJobInterfaceUsePort: EcucEnumerationParamDef lowerMultiplicity = 1

upperMultiplicity = 1 CRYPTO\_USE\_FNC:

+literal

+literal

+destination

+destination

+destination

+reference +destination

+literal

CsmJobPrimitiveRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobQueueRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

+reference

+parameter

+parameter

+reference

CsmJobKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmInOutRedirectionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmProcessingMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobServiceInterfaceContextUsePort: EcucEnumerationParamDef defaultValue = CRYPTO\_USE\_FNC

**Figure 10.4: CsmJobs Layout**

154 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobPrimitiveCallbackRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucEnumerationLiteralDef CRYPTO\_USE\_PORT: EcucEnumerationLiteralDef

CRYPTO\_USE\_PORT\_OPTIMIZED: EcucEnumerationLiteralDef

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

+parameter

+parameter

min = 0 max = 4294967295 AUTOSAR CP R24-11

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CRYPTO\_PROCESSING\_ASYNC: EcucEnumerationLiteralDef

CRYPTO\_PROCESSING\_SYNC: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

+literal

CRYPTO\_USE\_FNC: EcucEnumerationLiteralDef

CRYPTO\_USE\_PORT: EcucEnumerationLiteralDef

serves as a symbolic name for the identifier of a job

**[ECUC\_Csm\_00112] Definition of EcucParamConfContainerDef CsmJobs** d

**Link time** –

**Post-build time** –

[CsmJob](#page-154-1) 1..\* Container for configuration of CSM job. The container name

**[ECUC\_Csm\_00118] Definition of EcucParamConfContainerDef CsmJob** d

**Description** Container for configuration of CSM job. The container name serves as a symbolic name for the identifier of a job configuration.

**Link time** –

**Post-build time** –

155 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmJobId](#page-155-2) 1 [\[ECUC\\_Csm\\_00119\]](#page-155-3) [CsmJobInterfaceUsePort](#page-155-0) 1 [\[ECUC\\_Csm\\_00275\]](#page-155-4) [CsmJobPriority](#page-156-0) 1 [\[ECUC\\_Csm\\_00120\]](#page-156-1) [CsmJobServiceInterfaceContextUsePort](#page-156-2) 0..1 [\[ECUC\\_Csm\\_00327\]](#page-156-3) [CsmProcessingMode](#page-157-1) 1 [\[ECUC\\_Csm\\_00276\]](#page-157-3) [CsmInOutRedirectionRef](#page-157-0) 0..1 [\[ECUC\\_Csm\\_00263\]](#page-157-4) [CsmJobKeyRef](#page-157-5) 1 [\[ECUC\\_Csm\\_00126\]](#page-157-6) [CsmJobPrimitiveCallbackRef](#page-158-0) 0..1 [\[ECUC\\_Csm\\_00123\]](#page-158-1) [CsmJobPrimitiveRef](#page-158-2) 1 [\[ECUC\\_Csm\\_00122\]](#page-158-3) [CsmJobQueueRef](#page-159-1) 1 [\[ECUC\\_Csm\\_00125\]](#page-159-2)

<span id="page-154-1"></span>**Pre-compile time** X All Variants

<span id="page-154-2"></span>**Pre-compile time** X All Variants

configuration.

**Container Name** CsmJobs **Parent Container** [Csm](#page-148-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

<span id="page-154-0"></span>**10.2.5 CsmJob**

**Container Name** CsmJob **Parent Container** [CsmJobs](#page-154-2)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** Container for configuration of CSM jobs.

**Container Name Multiplicity Scope / Dependency**

<span id="page-155-3"></span>**[ECUC\_Csm\_00119] Definition of EcucIntegerParamDef CsmJobId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-155-4"></span>**[ECUC\_Csm\_00275] Definition of EcucEnumerationParamDef CsmJobInterface**

CRYPTO\_USE\_FNC Port is not used. CRYPTO\_USE\_PORT Port is used.

**Pre-compile time** X All Variants

<span id="page-155-0"></span>DATA\_REFERENCE is used.

CRYPTO\_USE\_PORT\_

**Link time** –

**Post-build time** –

156 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-155-1"></span>OPTIMIZED

<span id="page-155-2"></span>and gapless.

**Description** Identifier of the CSM job. The set of actually configured identifiers shall be consecutive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

c

c

**UsePort** d

**Range**

c

**Parameter Name** CsmJobId **Parent Container** [CsmJob](#page-154-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Parent Container** [CsmJob](#page-154-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** CsmJobInterfaceUsePort

**Type** EcucEnumerationParamDef

**Description** Does the job need RTE interfaces?

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-156-1"></span>**[ECUC\_Csm\_00120] Definition of EcucIntegerParamDef CsmJobPriority** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-156-3"></span>**[ECUC\_Csm\_00327] Definition of EcucEnumerationParamDef CsmJobServiceIn-**

<span id="page-156-4"></span><span id="page-156-2"></span>CRYPTO\_USE\_PORT Port is used for this operation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

157 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-156-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Priority of the job. The higher the value, the higher the job's priority.

**Parameter Name** CsmJobPriority **Parent Container** [CsmJob](#page-154-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmJobServiceInterfaceContextUsePort

**Type** EcucEnumerationParamDef

**Default value** [CRYPTO\\_USE\\_FNC](#page-156-4)

**Scope / Dependency** scope: local

**Description** Does the job need RTE interfaces for context operations

**Range** CRYPTO\_USE\_FNC Port is not used.

**Multiplicity Configuration Class**

**terfaceContextUsePort** d

**Parent Container** [CsmJob](#page-154-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

<span id="page-157-3"></span>**[ECUC\_Csm\_00276] Definition of EcucEnumerationParamDef CsmProcessing**

**Description** Determines how the interface shall be used for that job. Synchronous processing

CRYPTO\_PROCESSING\_SYNC –

**Link time** –

<span id="page-157-0"></span>**Post-build time** –

<span id="page-157-4"></span>**[ECUC\_Csm\_00263] Definition of EcucReferenceDef CsmInOutRedirectionRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-157-6"></span>**[ECUC\_Csm\_00126] Definition of EcucReferenceDef CsmJobKeyRef** d

<span id="page-157-5"></span>to use a CsmKey for different jobs

**Description** This parameter refers to the key which shall be used for the CsmPrimitive. It's possible

5

158 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-157-2"></span>CRYPTO\_PROCESSING\_

ASYNC **Range** –

**Description** This parameter refers to the used redirection.

**Type** Reference to [CsmInOutRedirection](#page-166-3)

job. The caller will be notified by the corresponding callback.

**Pre-compile time** X All Variants

<span id="page-157-1"></span>returns with the result while asynchronous processing returns without processing the

**Mode** d

c

c

**Parameter Name** CsmProcessingMode

**Type** EcucEnumerationParamDef

**Parent Container** [CsmJob](#page-154-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmJob](#page-154-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmJobKeyRef **Parent Container** [CsmJob](#page-154-1)

**Type** Reference to [CsmKey](#page-160-2)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmInOutRedirectionRef

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-158-1"></span>**[ECUC\_Csm\_00123] Definition of EcucReferenceDef CsmJobPrimitiveCallback**

**Description** This parameter refers to the used CsmCallback. The referred CsmCallback is called when the crypto job has been finished.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-158-3"></span>**[ECUC\_Csm\_00122] Definition of EcucReferenceDef CsmJobPrimitiveRef** d

**Description** This parameter refers to the used CsmPrimitive. Different jobs may refer to one Csm

**Link time** –

**Post-build time** –

5

159 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

cryptographic routine.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-158-2"></span>Primitive. The referred CsmPrimitive provides detailed information on the actual

<span id="page-158-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

key (e.g. for Hash calculation).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: A dummy key shall be referenced if the CsmPrimitive doesn't require a

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmJob](#page-154-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmJobPrimitiveRef

**Type** Reference to [CsmPrimitives](#page-173-0)

**Parent Container** [CsmJob](#page-154-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmJobPrimitiveCallbackRef

**Type** Reference to [CsmCallback](#page-306-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

CsmKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeyUsePort: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 4294967295

+destination

+parameter

+reference

+parameter

4

**Link time** – **Post-build time** –

<span id="page-159-2"></span>**[ECUC\_Csm\_00125] Definition of EcucReferenceDef CsmJobQueueRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.5: Crypto Service Manager Keys Layout**

160 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+subContainer

**Description** This parameter refers to the queue. The queue is used if the underlying crypto driver

<span id="page-159-1"></span>object is busy. The queue refers also to the channel which is used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** CsmJobQueueRef

**Type** Reference to [CsmQueue](#page-163-1)

**Parent Container** [CsmJob](#page-154-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-159-0"></span>**10.2.6 CsmKeys**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

c

c

<span id="page-160-1"></span>serves as a symbolic name for the identifier of a key

**[ECUC\_Csm\_00005] Definition of EcucParamConfContainerDef CsmKeys** d

[CsmKey](#page-160-2) 0..\* Container for configuration of a CSM key. The container name

**[ECUC\_Csm\_00014] Definition of EcucParamConfContainerDef CsmKey** d

**Parameter Name Multiplicity ECUC ID**

[CsmKeyId](#page-160-3) 1 [\[ECUC\\_Csm\\_00015\]](#page-160-4) [CsmKeyUsePort](#page-161-0) 1 [\[ECUC\\_Csm\\_00127\]](#page-161-1) [CsmKeyRef](#page-161-2) 1 [\[ECUC\\_Csm\\_00016\]](#page-161-3)

<span id="page-160-4"></span>**[ECUC\_Csm\_00015] Definition of EcucIntegerParamDef CsmKeyId** d

<span id="page-160-3"></span>and gapless.

**Description** Identifier of the CsmKey. The set of actually configured identifiers shall be consecutive

5

161 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Container for configuration of a CSM key. The container name serves as a symbolic name for the identifier of a key configuration.

<span id="page-160-2"></span>configuration.

**Container Name** CsmKeys **Parent Container** [Csm](#page-148-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

<span id="page-160-0"></span>**10.2.7 CsmKey**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** CsmKey **Parent Container** [CsmKeys](#page-160-1)

**Parameter Name** CsmKeyId **Parent Container** [CsmKey](#page-160-2)

**Multiplicity** 1

c

**Description** Container for CSM key configurations.

**Container Name Multiplicity Scope / Dependency**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-161-1"></span>**[ECUC\_Csm\_00127] Definition of EcucBooleanParamDef CsmKeyUsePort** d

**Description** Does the key need RTE interfaces? True: RTE interfaces used for this key False: No

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-161-0"></span>RTE interfaces used for this key

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter refers to the used CryIfKey. The underlying CryIfKey refers to a specific

**Pre-compile time** X All Variants

<span id="page-161-3"></span>**[ECUC\_Csm\_00016] Definition of EcucReferenceDef CsmKeyRef** d

<span id="page-161-2"></span>CryptoKey in the Crypto Driver.

**Link time** –

**Post-build time** –

5

162 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Parameter Name** CsmKeyUsePort

**Type** EcucBooleanParamDef

**Parent Container** [CsmKey](#page-160-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmKeyRef **Parent Container** [CsmKey](#page-160-2)

**Type** Symbolic name reference to CryIfKey

**Multiplicity** 1

**Multiplicity Configuration Class**

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

CsmChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CsmQueueSize: EcucIntegerParamDef min = 1 max = 4294967295

CsmMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CsmQueueMainFunctionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

+reference

4

**Link time** –

**Post-build time** –

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-162-1"></span>**Figure 10.6: Crypto Service Manager Queues Layout**

**[ECUC\_Csm\_00007] Definition of EcucParamConfContainerDef CsmQueues** d

163 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+subContainer

**Value Configuration Class**

<span id="page-162-0"></span>**10.2.8 CsmQueues**

c

**Scope / Dependency** scope: local

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** CsmQueues **Parent Container** [Csm](#page-148-1)

**Configuration Parameters**

**No Included Parameters**

**Description** Container for CSM queue configurations

**Pre-compile time** X All Variants

tasks: 1. queue jobs which cannot be processed since the underlying hardware is busy and 2. refer to channel which shall

**Included Containers**

<span id="page-163-0"></span>**10.2.9 CsmQueue**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** CsmQueue **Parent Container** [CsmQueues](#page-162-1)

**Parameter Name** CsmQueueSize **Parent Container** [CsmQueue](#page-163-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

c

**Container Name Multiplicity Scope / Dependency**

[CsmQueue](#page-163-1) 1..\* Container for configuration of a CSM queue. A queue has two

**[ECUC\_Csm\_00032] Definition of EcucParamConfContainerDef CsmQueue** d

**Description** Container for configuration of a CSM queue. A queue has two tasks: 1. queue jobs

channel which shall be used

[CsmQueueSize](#page-163-2) 1 [\[ECUC\\_Csm\\_00034\]](#page-163-3) [CsmChannelRef](#page-164-1) 1 [\[ECUC\\_Csm\\_00033\]](#page-164-2) [CsmQueueMainFunctionRef](#page-164-0) 1 [\[ECUC\\_Csm\\_00281\]](#page-164-3)

<span id="page-163-3"></span>**[ECUC\_Csm\_00034] Definition of EcucIntegerParamDef CsmQueueSize** d

**Link time** –

**Post-build time** –

5

164 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Size of the CsmQueue. If jobs cannot be processed by the underlying hardware since

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

job will be rejected.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-163-1"></span>which cannot be processed since the underlying hardware is busy and 2. refer to

<span id="page-163-2"></span>the hardware is busy, the jobs stay in the prioritized queue. If the queue is full, the next

be used

4

<span id="page-164-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

<span id="page-164-2"></span>**[ECUC\_Csm\_00033] Definition of EcucReferenceDef CsmChannelRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-164-3"></span>**[ECUC\_Csm\_00281] Definition of EcucReferenceDef CsmQueueMainFunction**

**Description** Reference to CsmMainFunction, where the according CsmQueue is assigned to.

**Link time** –

**Post-build time** –

165 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-164-0"></span>**Pre-compile time** X All Variants

**Description** Refers to the underlying Crypto Interface channel.

**Type** Symbolic name reference to CryIfChannel

**Scope / Dependency** scope: local

**Parameter Name** CsmChannelRef **Parent Container** [CsmQueue](#page-163-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmQueue](#page-163-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** CsmQueueMainFunctionRef

**Type** Reference to [CsmMainFunction](#page-151-0)

c

c

c

**Ref** d

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+destination

+destination

<span id="page-165-0"></span>**10.2.10 CsmInOutRedirections**

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CsmInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSecondaryInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmTertiaryInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmOutputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSecondaryOutputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInputKeyElementId: EcucIntegerParamDef

CsmSecondaryInputKeyElementId: EcucIntegerParamDef

CsmTertiaryInputKeyElementId: EcucIntegerParamDef

CsmOutputKeyElementId: EcucIntegerParamDef

CsmSecondaryOutputKeyElementId: EcucIntegerParamDef

**Figure 10.7: Csm In/Out Redirections Layout**

166 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+reference

+reference

+reference

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-166-3"></span><span id="page-166-2"></span>let a CSM job use a specific key element as input or/and output.

<span id="page-166-1"></span>**[ECUC\_Csm\_00262] Definition of EcucParamConfContainerDef CsmInOutRedi-**

[CsmInOutRedirection](#page-166-3) 1..\* Container for configuration of a CSM redirection. A redirection

**[ECUC\_Csm\_00264] Definition of EcucParamConfContainerDef CsmInOutRedi-**

**Description** Container for configuration of a CSM redirection. A redirection let a CSM job use a specific key element as input or/and output.

167 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmInputKeyElementId](#page-167-0) 0..1 [\[ECUC\\_Csm\\_00266\]](#page-167-1) [CsmOutputKeyElementId](#page-167-2) 0..1 [\[ECUC\\_Csm\\_00272\]](#page-167-3) [CsmSecondaryInputKeyElementId](#page-168-0) 0..1 [\[ECUC\\_Csm\\_00269\]](#page-168-1) [CsmSecondaryOutputKeyElementId](#page-168-2) 0..1 [\[ECUC\\_Csm\\_00274\]](#page-168-3) [CsmTertiaryInputKeyElementId](#page-169-0) 0..1 [\[ECUC\\_Csm\\_00270\]](#page-169-1) [CsmInputKeyRef](#page-169-2) 0..1 [\[ECUC\\_Csm\\_00265\]](#page-169-3) [CsmOutputKeyRef](#page-169-4) 0..1 [\[ECUC\\_Csm\\_00271\]](#page-169-5) [CsmSecondaryInputKeyRef](#page-170-0) 0..1 [\[ECUC\\_Csm\\_00267\]](#page-170-1) [CsmSecondaryOutputKeyRef](#page-170-2) 0..1 [\[ECUC\\_Csm\\_00273\]](#page-170-3) [CsmTertiaryInputKeyRef](#page-171-0) 0..1 [\[ECUC\\_Csm\\_00268\]](#page-171-1)

**rections** d

**Container Name** CsmInOutRedirections

**Description** Configuration for CSM redirection configurations

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [Csm](#page-148-1)

<span id="page-166-0"></span>**10.2.11 CsmInOutRedirection**

**Container Name** CsmInOutRedirection **Parent Container** [CsmInOutRedirections](#page-166-2)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**rection** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-167-1"></span>**[ECUC\_Csm\_00266] Definition of EcucIntegerParamDef CsmInputKeyElementId**

<span id="page-167-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-167-2"></span>**Post-build time** –

<span id="page-167-3"></span>**[ECUC\_Csm\_00272] Definition of EcucIntegerParamDef CsmOutputKeyElement**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

168 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

d

c

**Id** d

c

**Parameter Name** CsmInputKeyElementId **Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmOutputKeyElementId **Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Identifier of the key element used as output.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Identifier of the key element used as input

<span id="page-168-1"></span>**[ECUC\_Csm\_00269] Definition of EcucIntegerParamDef CsmSecondaryInputKey**

<span id="page-168-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-168-2"></span>**Post-build time** –

<span id="page-168-3"></span>**[ECUC\_Csm\_00274] Definition of EcucIntegerParamDef CsmSecondaryOutput**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

169 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmSecondaryInputKeyElementId

**Description** Identifier of the key element used as secondary input.

**Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmSecondaryOutputKeyElementId

**Description** Identifier of the key element used as secondary output.

**Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**KeyElementId** d

c

c

**ElementId** d

<span id="page-169-1"></span>**[ECUC\_Csm\_00270] Definition of EcucIntegerParamDef CsmTertiaryInputKeyEl-**

<span id="page-169-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-169-2"></span>**Post-build time** –

<span id="page-169-3"></span>**[ECUC\_Csm\_00265] Definition of EcucReferenceDef CsmInputKeyRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-169-5"></span>**[ECUC\_Csm\_00271] Definition of EcucReferenceDef CsmOutputKeyRef** d

<span id="page-169-4"></span>5

170 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** This parameter refers to the key used as input.

**Description** This parameter refers to the key used as output.

**ementId** d

**Parameter Name** CsmTertiaryInputKeyElementId

**Description** Identifier of the key element used as tertiary input.

**Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmInputKeyRef **Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** Reference to [CsmKey](#page-160-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmOutputKeyRef **Parent Container** [CsmInOutRedirection](#page-166-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-170-1"></span>**[ECUC\_Csm\_00267] Definition of EcucReferenceDef CsmSecondaryInputKeyRef**

<span id="page-170-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-170-3"></span>**[ECUC\_Csm\_00273] Definition of EcucReferenceDef CsmSecondaryOutputKey**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-170-2"></span>5

171 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Reference to [CsmKey](#page-160-2)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** CsmSecondaryOutputKeyRef **Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** Reference to [CsmKey](#page-160-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmSecondaryInputKeyRef **Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** Reference to [CsmKey](#page-160-2)

**Description** This parameter refers to the key used as secondary input.

**Description** This parameter refers to the key used as secondary output.

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Ref** d

4

<span id="page-171-1"></span>**[ECUC\_Csm\_00268] Definition of EcucReferenceDef CsmTertiaryInputKeyRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

172 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** –

<span id="page-171-0"></span>**Post-build time** –

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmTertiaryInputKeyRef **Parent Container** [CsmInOutRedirection](#page-166-3)

**Type** Reference to [CsmKey](#page-160-2)

**Description** This parameter refers to the key used as tertiary input.

**Pre-compile time** X All Variants

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmEncrypt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

CsmJobKeySetValid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeySetInvalid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef lowerMultiplicity = 0

CsmJobKeyExchangeCalcPubVal: EcucParamConfContainerDef lowerMultiplicity = 0

CsmJobKeyWrap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyUnwrap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-172-0"></span>**10.2.12 CsmPrimitives**

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmHash: EcucParamConfContainerDef lowerMultiplicity = 0

CsmMacVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmDecrypt: EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmRandomGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobRandomSeed: EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.8: CsmPrimitives Layout**

**[ECUC\_Csm\_00006] Definition of EcucParamConfContainerDef CsmPrimitives** d

173 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

upperMultiplicity = 1 CsmMacGenerate:

upperMultiplicity = 1 CsmAEADEncrypt:

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

CsmAEADDecrypt: upperMultiplicity = 1

upperMultiplicity = 1 CsmSignatureGenerate:

CsmSignatureVerify: upperMultiplicity = 1

upperMultiplicity = 1 CsmJobKeyDerive:

upperMultiplicity = 1 CsmJobKeyGenerate:

+subContainer

+subContainer

+subContainer

+subContainer

upperMultiplicity = 1 CsmJobKeyExchangeCalcSecret:

<span id="page-173-0"></span>**Container Name** CsmPrimitives

**Description** Container for configuration of CsmPrimitives

**Container Name Multiplicity Scope / Dependency**

[CsmAEADDecrypt](#page-227-1) 0..1 Configuration of AEAD decryption primitives [CsmAEADEncrypt](#page-217-1) 0..1 Configuration of AEAD encryption primitives

[CsmDecrypt](#page-208-0) 0..1 Configurations of Decryption primitives [CsmEncrypt](#page-198-0) 0..1 Configurations of Encryption primitives [CsmHash](#page-174-1) 0..1 Container for Hash Configurations [CsmJobKeyDerive](#page-286-1) 0..1 Configurations of KeyDerive primitives

[CsmJobKeyGenerate](#page-292-1) 0..1 Configurations of KeyGenerate primitives [CsmJobKeySetInvalid](#page-271-1) 0..1 Configurations of KeySetInvalid primitives [CsmJobKeySetValid](#page-266-1) 0..1 Configurations of KeySetValid primitives [CsmJobKeyUnwrap](#page-314-1) 0..1 Configurations of KeyUnWrap primitives [CsmJobKeyWrap](#page-309-1) 0..1 Configurations of KeyWrap primitives [CsmJobRandomSeed](#page-279-1) 0..1 Configurations of RandomSeed primitives [CsmMacGenerate](#page-182-1) 0..1 Configurations of MacGenerate primitives [CsmMacVerify](#page-190-1) 0..1 Configurations of MacVerify primitives

[CsmRandomGenerate](#page-252-0) 0..1 Configurations of RandomGenerate primitives [CsmSignatureGenerate](#page-236-0) 0..1 Configurations of SignatureGenerate primitives [CsmSignatureVerify](#page-244-1) 0..1 Configurations of SignatureVerify primitives

174 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[CsmCustom](#page-259-1) 0..1 Container for configuration of a CSM custom crypto primitive.

[CsmJobKeyExchangeCalcPubVal](#page-297-1) 0..1 Configurations of KeyExchangeCalcPubVal primitives [CsmJobKeyExchangeCalcSecret](#page-302-1) 0..1 Configurations of KeyExchangeCalcSecret primitives

**Parent Container** [Csm](#page-148-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

<span id="page-174-0"></span>**10.2.13 CsmHash**

+subContainer

CsmHash: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmHashConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmHashAlgorithmFamily: EcucEnumerationParamDef

+parameter +literal

CsmHashAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmHashAlgorithmFamilyCustomRef: EcucReferenceDef

CsmHashAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmHashDataMaxLength: EcucIntegerParamDef

CsmHashAlgorithmModeCustomRef: EcucReferenceDef

+reference +destination

CsmHashResultLength: EcucIntegerParamDef

CsmHashAlgorithmMode: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOMODE\_NOT\_SET

<span id="page-174-1"></span>**Figure 10.9: CsmHash Layout**

175 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[ECUC\_Csm\_00021] Definition of EcucParamConfContainerDef CsmHash** d

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Description** Container for Hash Configurations

**Container Name** CsmHash **Parent Container** [CsmPrimitives](#page-173-0)

**Configuration Parameters**

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

serves as a symbolic name for the identifier of a key

**No Included Parameters**

<span id="page-175-0"></span>**10.2.14 CsmHashConfig**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**rithmFamily** d

c

**Container Name** CsmHashConfig **Parent Container** [CsmHash](#page-174-1)

<span id="page-175-2"></span>**Parameter Name** CsmHashAlgorithmFamily

**Parent Container** [CsmHashConfig](#page-175-1)

**Container Name Multiplicity Scope / Dependency**

[CsmHashConfig](#page-175-1) 1 Container for configuration of a CSM hash. The container name

**[ECUC\_Csm\_00036] Definition of EcucParamConfContainerDef CsmHashConfig**

**Description** Container for configuration of a CSM hash. The container name serves as a symbolic name for the identifier of a key configuration.

<span id="page-175-3"></span>**[ECUC\_Csm\_00038] Definition of EcucEnumerationParamDef CsmHashAlgo-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm. 5

176 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmHashAlgorithmFamily](#page-175-2) 1 [\[ECUC\\_Csm\\_00038\]](#page-175-3) [CsmHashAlgorithmMode](#page-176-0) 1 [\[ECUC\\_Csm\\_00131\]](#page-176-1) [CsmHashAlgorithmSecondaryFamily](#page-177-0) 1 [\[ECUC\\_Csm\\_00181\]](#page-177-1) [CsmHashDataMaxLength](#page-178-0) 0..1 [\[ECUC\\_Csm\\_00040\]](#page-178-1) [CsmHashResultLength](#page-178-2) 0..1 [\[ECUC\\_Csm\\_00130\]](#page-178-3) [CsmHashAlgorithmFamilyCustomRef](#page-179-0) 0..1 [\[ECUC\\_Csm\\_00282\]](#page-179-1) [CsmHashAlgorithmModeCustomRef](#page-179-2) 0..1 [\[ECUC\\_Csm\\_00284\]](#page-179-3) [CsmHashAlgorithmSecondaryFamilyCustomRef](#page-179-4) 0..1 [\[ECUC\\_Csm\\_00283\]](#page-179-5)

<span id="page-175-1"></span>configuration.

**Included Containers**

c

d

4

–

–

–

–

–

–

–

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

RIPEMD160

CRYPTO\_ALGOFAM\_CUSTOM –

CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 –

CRYPTO\_ALGOFAM\_SM3 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the algorithm mode used for the crypto service

<span id="page-176-1"></span>**[ECUC\_Csm\_00131] Definition of EcucEnumerationParamDef CsmHashAlgo-**

<span id="page-176-0"></span>5

177 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmHashAlgorithmMode

**Parent Container** [CsmHashConfig](#page-175-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**rithmMode** d

**Range**

**Type** EcucEnumerationParamDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-177-3"></span><span id="page-177-0"></span>CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

178 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-177-1"></span>**[ECUC\_Csm\_00181] Definition of EcucEnumerationParamDef CsmHashAlgo-**

CUSTOM **Range** –

<span id="page-177-2"></span>SET

**Default value** [CRYPTO\\_ALGOMODE\\_NOT\\_SET](#page-177-2)

**Parameter Name** CsmHashAlgorithmSecondaryFamily

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Default value** [CRYPTO\\_ALGOFAM\\_NOT\\_SET](#page-177-3)

**Type** EcucEnumerationParamDef

**Description** Determines the algorithm family used for the crypto service

**Type** EcucEnumerationParamDef

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmHashConfig](#page-175-1)

**Multiplicity Configuration Class**

**rithmSecondaryFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

<span id="page-178-1"></span>**[ECUC\_Csm\_00040] Definition of EcucIntegerParamDef CsmHashDataMax**

**Description** Size of the input data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-178-3"></span>**[ECUC\_Csm\_00130] Definition of EcucIntegerParamDef CsmHashResultLength**

**Description** Size of the result data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

179 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

as CRYPTO\_USE\_PORT.

as CRYPTO\_USE\_PORT.

<span id="page-178-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-178-2"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Length** d

**Parameter Name** CsmHashDataMaxLength

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parent Container** [CsmHashConfig](#page-175-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmHashResultLength **Parent Container** [CsmHashConfig](#page-175-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

<span id="page-179-1"></span>**[ECUC\_Csm\_00282] Definition of EcucReferenceDef CsmHashAlgorithmFamily**

<span id="page-179-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if CsmHashAlgorithmFamily is set to

dependency: This reference shall only be present if CsmHashAlgorithmMode is set to

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-179-3"></span>**[ECUC\_Csm\_00284] Definition of EcucReferenceDef CsmHashAlgorithmMode**

<span id="page-179-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_CUSTOM.

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-179-4"></span>CRYPTO\_ALGOMODE\_CUSTOM.

**Parameter Name** CsmHashAlgorithmSecondaryFamilyCustomRef

<span id="page-179-5"></span>**[ECUC\_Csm\_00283] Definition of EcucReferenceDef CsmHashAlgorithmSec-**

180 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family container in the Crypto Driver 5

**Parameter Name** CsmHashAlgorithmFamilyCustomRef

**Parameter Name** CsmHashAlgorithmModeCustomRef

**Parent Container** [CsmHashConfig](#page-175-1)

**Scope / Dependency** scope: local

**Parent Container** [CsmHashConfig](#page-175-1)

**Scope / Dependency** scope: local

**ondaryFamilyCustomRef** d

**Parent Container** [CsmHashConfig](#page-175-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**CustomRef** d

**CustomRef** d

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmHashSecondaryAlgorithm

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

181 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-181-0"></span>**10.2.15 CsmMacGenerate**

CsmMacGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CsmMacGenerateAlgorithmKeyLength: EcucIntegerParamDef

CsmMacGenerateDataMaxLength: EcucIntegerParamDef

CsmMacGenerateAlgorithmMode: EcucEnumerationParamDef

CsmMacGenerateResultLength: EcucIntegerParamDef

**Figure 10.10: CsmMacGenerate Layout**

**[ECUC\_Csm\_00022] Definition of EcucParamConfContainerDef CsmMacGener-**

182 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmMacGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmMacGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmMacGenerateAlgorithmModeCustomRef: EcucReferenceDef

CsmMacGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmMacGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

min = 1 max = 4294967295

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**ate** d

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

<span id="page-182-1"></span>The container name serves as a symbolic name for the identifier

**Container Name** CsmMacGenerate **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-182-0"></span>**10.2.16 CsmMacGenerateConfig**

**Container Name** CsmMacGenerateConfig **Parent Container** [CsmMacGenerate](#page-182-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**ateConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Configurations of MacGenerate primitives

**Container Name Multiplicity Scope / Dependency**

[CsmMacGenerateConfig](#page-182-2) 1 Container for configuration of a CSM mac generation interface.

**[ECUC\_Csm\_00041] Definition of EcucParamConfContainerDef CsmMacGener-**

**Description** Container for configuration of a CSM mac generation interface. The container name

183 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmMacGenerateAlgorithmFamily](#page-183-0) 1 [\[ECUC\\_Csm\\_00188\]](#page-183-1) [CsmMacGenerateAlgorithmKeyLength](#page-184-0) 1 [\[ECUC\\_Csm\\_00044\]](#page-184-1) [CsmMacGenerateAlgorithmMode](#page-184-2) 1 [\[ECUC\\_Csm\\_00189\]](#page-184-3) [CsmMacGenerateAlgorithmSecondaryFamily](#page-185-0) 1 [\[ECUC\\_Csm\\_00134\]](#page-185-1) [CsmMacGenerateDataMaxLength](#page-185-2) 0..1 [\[ECUC\\_Csm\\_00137\]](#page-185-3) [CsmMacGenerateResultLength](#page-186-0) 0..1 [\[ECUC\\_Csm\\_00138\]](#page-186-1) [CsmMacGenerateAlgorithmFamilyCustomRef](#page-186-2) 0..1 [\[ECUC\\_Csm\\_00285\]](#page-186-3) [CsmMacGenerateAlgorithmModeCustomRef](#page-187-0) 0..1 [\[ECUC\\_Csm\\_00286\]](#page-187-1) [CsmMacGenerateAlgorithmSecondaryFamilyCustomRef](#page-187-2) 0..1 [\[ECUC\\_Csm\\_00287\]](#page-187-3)

of a MAC generation interface.

<span id="page-182-2"></span>serves as a symbolic name for the identifier of a MAC generation interface.

<span id="page-183-1"></span>**[ECUC\_Csm\_00188] Definition of EcucEnumerationParamDef CsmMacGenerate**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

<span id="page-183-0"></span>–

–

–

–

–

–

–

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES –

CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_EEA3 – CRYPTO\_ALGOFAM\_EIA3 – CRYPTO\_ALGOFAM\_POLY1305 –

CRYPTO\_ALGOFAM\_RNG – CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 – CRYPTO\_ALGOFAM\_SIPHASH –

CRYPTO\_ALGOFAM\_SM3 –

**Link time** –

**Post-build time** –

5

184 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

RIPEMD160

**AlgorithmFamily** d

**Range**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** CsmMacGenerateAlgorithmFamily

**Parent Container** [CsmMacGenerateConfig](#page-182-2)

**Type** EcucEnumerationParamDef

<span id="page-184-0"></span>4

<span id="page-184-1"></span>**[ECUC\_Csm\_00044] Definition of EcucIntegerParamDef CsmMacGenerateAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

CRYPTO\_ALGOMODE\_CMAC –

CRYPTO\_ALGOMODE\_GMAC – CRYPTO\_ALGOMODE\_HMAC –

5

185 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_NOT\_

<span id="page-184-2"></span>–

–

–

–

<span id="page-184-3"></span>**[ECUC\_Csm\_00189] Definition of EcucEnumerationParamDef CsmMacGenerate**

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** CsmMacGenerateAlgorithmKeyLength

**Parent Container** [CsmMacGenerateConfig](#page-182-2) **Description** Size of the MAC key in bytes

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

c

c

**Range**

**rithmKeyLength** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmMacGenerateAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ SIPHASH\_2\_4

CTRDRBG

CUSTOM

SET

**Parent Container** [CsmMacGenerateConfig](#page-182-2)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**AlgorithmMode** d

**Multiplicity** 1

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the secondary algorithm family used for the crypto service

<span id="page-185-4"></span><span id="page-185-0"></span>CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-185-3"></span>**[ECUC\_Csm\_00137] Definition of EcucIntegerParamDef CsmMacGenerateData**

**Description** Size of the input data buffer for the synchronous RTE service interface if this primitive

<span id="page-185-2"></span>5

186 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

length parameter for buffer size calculation.

is referenced by a Csm job. It may also be possible that other BSW modules use the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-185-1"></span>**[ECUC\_Csm\_00134] Definition of EcucEnumerationParamDef CsmMacGenerate**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

CRYPTO\_ALGOMODE\_ SIPHASH\_4\_8

**Parameter Name** CsmMacGenerateAlgorithmSecondaryFamily

**Parent Container** [CsmMacGenerateConfig](#page-182-2)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Default value** [CRYPTO\\_ALGOFAM\\_NOT\\_SET](#page-185-4)

**Parameter Name** CsmMacGenerateDataMaxLength

**Parent Container** [CsmMacGenerateConfig](#page-182-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**AlgorithmSecondaryFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**MaxLength** d

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-186-1"></span>**[ECUC\_Csm\_00138] Definition of EcucIntegerParamDef CsmMacGenerateResult**

**Description** Size of the result data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-186-3"></span>**[ECUC\_Csm\_00285] Definition of EcucReferenceDef CsmMacGenerateAlgorithm**

<span id="page-186-2"></span>5

187 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

as CRYPTO\_USE\_PORT.

**Description** Reference to a customer specific algorithm family custom container

**Parameter Name** CsmMacGenerateAlgorithmFamilyCustomRef

**Parent Container** [CsmMacGenerateConfig](#page-182-2)

as CRYPTO\_USE\_PORT.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-186-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**FamilyCustomRef** d

**Multiplicity** 0..1

**Parameter Name** CsmMacGenerateResultLength **Parent Container** [CsmMacGenerateConfig](#page-182-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Length** d

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmMacGenerateAlgorithmFamily

dependency: This reference shall only be present if CsmMacGenerateAlgorithmMode

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**ModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**SecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Parent Container** [CsmMacGenerateConfig](#page-182-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Parameter Name** CsmMacGenerateAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-187-3"></span>**[ECUC\_Csm\_00287] Definition of EcucReferenceDef CsmMacGenerateAlgorithm**

**Pre-compile time** X All Variants

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-187-2"></span>5

188 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name** CsmMacGenerateAlgorithmSecondaryFamilyCustomRef

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [CsmMacGenerateConfig](#page-182-2)

<span id="page-187-1"></span>**[ECUC\_Csm\_00286] Definition of EcucReferenceDef CsmMacGenerateAlgorithm**

<span id="page-187-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

189 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

dependency: This parameter shall only be present if CsmMacGenerateSecondary

**Post-build time** –

**Scope / Dependency** scope: local

c

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-189-0"></span>**10.2.17 CsmMacVerify**

CsmMacVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacVerifyConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CsmMacVerifyAlgorithmFamily: EcucEnumerationParamDef

CsmMacVerifyAlgorithmFamilyCustomRef: EcucReferenceDef

CsmMacVerifyAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmMacVerifyDataMaxLength: EcucIntegerParamDef

> CsmMacVerifyCompareLength: EcucIntegerParamDef

CsmMacVerifyAlgorithmKeyLength: EcucIntegerParamDef

CsmMacVerifyAlgorithmMode: EcucEnumerationParamDef

**Figure 10.11: CsmMacVerify Layout**

**[ECUC\_Csm\_00023] Definition of EcucParamConfContainerDef CsmMacVerify** d

190 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmMacVerifyAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmMacVerifyAlgorithmModeCustomRef: EcucReferenceDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+reference

+reference

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

<span id="page-190-1"></span>The container name serves as a symbolic name for the identifier

**Container Name** CsmMacVerify **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-190-0"></span>**10.2.18 CsmMacVerifyConfig**

**Container Name** CsmMacVerifyConfig **Parent Container** [CsmMacVerify](#page-190-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** Configurations of MacVerify primitives

**Container Name Multiplicity Scope / Dependency**

[CsmMacVerifyConfig](#page-190-2) 1 Container for configuration of a CSM MAC verification interface.

**[ECUC\_Csm\_00049] Definition of EcucParamConfContainerDef CsmMacVerify**

**Description** Container for configuration of a CSM MAC verification interface. The container name

191 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmMacVerifyAlgorithmFamily](#page-191-0) 1 [\[ECUC\\_Csm\\_00051\]](#page-191-1) [CsmMacVerifyAlgorithmKeyLength](#page-192-0) 1 [\[ECUC\\_Csm\\_00193\]](#page-192-1) [CsmMacVerifyAlgorithmMode](#page-192-2) 1 [\[ECUC\\_Csm\\_00195\]](#page-192-3) [CsmMacVerifyAlgorithmSecondaryFamily](#page-193-0) 1 [\[ECUC\\_Csm\\_00140\]](#page-193-1) [CsmMacVerifyCompareLength](#page-193-2) 0..1 [\[ECUC\\_Csm\\_00142\]](#page-193-3) [CsmMacVerifyDataMaxLength](#page-194-0) 0..1 [\[ECUC\\_Csm\\_00056\]](#page-194-1) [CsmMacVerifyAlgorithmFamilyCustomRef](#page-194-2) 0..1 [\[ECUC\\_Csm\\_00288\]](#page-194-3) [CsmMacVerifyAlgorithmModeCustomRef](#page-195-0) 0..1 [\[ECUC\\_Csm\\_00289\]](#page-195-1) [CsmMacVerifyAlgorithmSecondaryFamilyCustomRef](#page-195-2) 0..1 [\[ECUC\\_Csm\\_00290\]](#page-195-3)

of a MAC generation interface

<span id="page-190-2"></span>serves as a symbolic name for the identifier of a MAC generation interface

<span id="page-191-1"></span>**[ECUC\_Csm\_00051] Definition of EcucEnumerationParamDef CsmMacVerifyAl-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

<span id="page-191-0"></span>–

–

–

–

–

–

–

–

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES –

CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_EEA3 – CRYPTO\_ALGOFAM\_EIA3 – CRYPTO\_ALGOFAM\_POLY1305 –

CRYPTO\_ALGOFAM\_RNG – CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 – CRYPTO\_ALGOFAM\_SIPHASH – CRYPTO\_ALGOFAM\_SM3 –

**Link time** –

**Post-build time** –

5

192 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

CRYPTO\_ALGOMODE\_

**Value Configuration Class Pre-compile time** X All Variants

CUSTOM

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

RIPEMD160

**gorithmFamily** d

**Range**

**Parameter Name** CsmMacVerifyAlgorithmFamily

**Type** EcucEnumerationParamDef

**Parent Container** [CsmMacVerifyConfig](#page-190-2)

**Multiplicity** 1

<span id="page-192-0"></span>4

<span id="page-192-1"></span>**[ECUC\_Csm\_00193] Definition of EcucIntegerParamDef CsmMacVerifyAlgorithm**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

CRYPTO\_ALGOMODE\_CMAC –

CRYPTO\_ALGOMODE\_GMAC – CRYPTO\_ALGOMODE\_HMAC –

5

193 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_NOT\_

<span id="page-192-2"></span>–

–

–

–

–

<span id="page-192-3"></span>**[ECUC\_Csm\_00195] Definition of EcucEnumerationParamDef CsmMacVerifyAl-**

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** CsmMacVerifyAlgorithmKeyLength

**Parent Container** [CsmMacVerifyConfig](#page-190-2) **Description** Size of the MAC key in bytes

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**Parameter Name** CsmMacVerifyAlgorithmMode

**Type** EcucEnumerationParamDef

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ SIPHASH\_2\_4

CRYPTO\_ALGOMODE\_ SIPHASH\_4\_8

CTRDRBG

CUSTOM

SET

**Parent Container** [CsmMacVerifyConfig](#page-190-2)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**gorithmMode** d

**Range**

c

c

**KeyLength** d

4

<span id="page-193-1"></span>**[ECUC\_Csm\_00140] Definition of EcucEnumerationParamDef CsmMacVerifyAl-**

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the secondary algorithm family used for the crypto service

<span id="page-193-4"></span><span id="page-193-0"></span>CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-193-3"></span>**[ECUC\_Csm\_00142] Definition of EcucIntegerParamDef CsmMacVerifyCompare**

**Description** Size of the input MAC buffer in BITS for the synchronous RTE service interface if this

**Multiplicity Configuration Class Pre-compile time** X All Variants

use the length parameter for buffer size calculation.

5

194 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-193-2"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CsmMacVerifyConfig](#page-190-2)

**Type** EcucEnumerationParamDef

**Parameter Name** CsmMacVerifyAlgorithmSecondaryFamily

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Default value** [CRYPTO\\_ALGOFAM\\_NOT\\_SET](#page-193-4)

**Parameter Name** CsmMacVerifyCompareLength

**Parent Container** [CsmMacVerifyConfig](#page-190-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**gorithmSecondaryFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**Length** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

<span id="page-194-1"></span>**[ECUC\_Csm\_00056] Definition of EcucIntegerParamDef CsmMacVerifyDataMax**

**Description** Size of the input data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-194-3"></span>**[ECUC\_Csm\_00288] Definition of EcucReferenceDef CsmMacVerifyAlgorithm**

as CRYPTO\_USE\_PORT.

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

<span id="page-194-2"></span>5

195 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Parameter Name** CsmMacVerifyAlgorithmFamilyCustomRef

**Parent Container** [CsmMacVerifyConfig](#page-190-2)

**Multiplicity** 0..1

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-194-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

as CRYPTO\_USE\_PORT.

**Value Configuration Class**

c

c

**Length** d

**Scope / Dependency** scope: local

**Parameter Name** CsmMacVerifyDataMaxLength

**Parent Container** [CsmMacVerifyConfig](#page-190-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**FamilyCustomRef** d

4

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmMacVerifyAlgorithmFamily is

**Post-build time** –

**Link time** –

**Post-build time** –

set to CRYPTO\_ALGOFAM\_CUSTOM.

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

set to CRYPTO\_ALGOMODE\_CUSTOM.

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-195-2"></span>5

196 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name** CsmMacVerifyAlgorithmSecondaryFamilyCustomRef

<span id="page-195-3"></span>**[ECUC\_Csm\_00290] Definition of EcucReferenceDef CsmMacVerifyAlgorithm**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-195-1"></span>**[ECUC\_Csm\_00289] Definition of EcucReferenceDef CsmMacVerifyAlgorithm**

<span id="page-195-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmMacVerifyAlgorithmMode is

**Value Configuration Class**

**ModeCustomRef** d

c

c

**Scope / Dependency** scope: local

**Parameter Name** CsmMacVerifyAlgorithmModeCustomRef

**Parent Container** [CsmMacVerifyConfig](#page-190-2)

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**SecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CsmMacVerifyConfig](#page-190-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

dependency: This reference shall only be present if CsmMacVerifySecondaryAlgorithm

4

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

197 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Scope / Dependency** scope: local

c

<span id="page-197-0"></span>**10.2.19 CsmEncrypt**

CsmEncryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmEncryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmEncryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmEncryptAlgorithmMode: EcucEnumerationParamDef

CsmEncryptAlgorithmModeCustomRef: EcucReferenceDef

CsmEncryptAlgorithmKeyLength: EcucIntegerParamDef

CsmEncryptDataMaxLength: EcucIntegerParamDef

**Figure 10.12: CsmEncrypt Layout**

198 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmEncryptResultMaxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal +literal

+literal

lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CsmEncryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef (from CryptoDrv)

**Configuration Parameters**

**Container Name** CsmEncrypt **Parent Container** [CsmPrimitives](#page-173-0)

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

<span id="page-198-0"></span>+literal

**Description** Configurations of Encryption primitives

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef (from CryptoDrv)

CsmEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

+literal +literal

**Figure 10.13: CsmEncryptAlgorithmSecondaryFamily Layout**

**[ECUC\_Csm\_00024] Definition of EcucParamConfContainerDef CsmEncrypt** d

199 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef (from CryptoDrv)

container name serves as a symbolic name for the identifier of

**No Included Parameters**

<span id="page-199-0"></span>**10.2.20 CsmEncryptConfig**

**Container Name** CsmEncryptConfig **Parent Container** [CsmEncrypt](#page-198-0)

**Container Name Multiplicity Scope / Dependency**

[CsmEncryptConfig](#page-199-1) 1 Container for configuration of a CSM encryption interface. The

**[ECUC\_Csm\_00057] Definition of EcucParamConfContainerDef CsmEncrypt**

**Description** Container for configuration of a CSM encryption interface. The container name serves

200 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmEncryptAlgorithmFamily](#page-200-0) 1 [\[ECUC\\_Csm\\_00182\]](#page-200-1) [CsmEncryptAlgorithmKeyLength](#page-200-2) 1 [\[ECUC\\_Csm\\_00191\]](#page-200-3) [CsmEncryptAlgorithmMode](#page-201-0) 1 [\[ECUC\\_Csm\\_00060\]](#page-201-1) [CsmEncryptAlgorithmSecondaryFamily](#page-201-2) 1 [\[ECUC\\_Csm\\_00144\]](#page-201-3) [CsmEncryptDataMaxLength](#page-202-0) 0..1 [\[ECUC\\_Csm\\_00146\]](#page-202-1) [CsmEncryptResultMaxLength](#page-203-0) 0..1 [\[ECUC\\_Csm\\_00147\]](#page-203-1) [CsmEncryptAlgorithmFamilyCustomRef](#page-203-2) 0..1 [\[ECUC\\_Csm\\_00291\]](#page-203-3) [CsmEncryptAlgorithmModeCustomRef](#page-204-0) 0..1 [\[ECUC\\_Csm\\_00292\]](#page-204-1) [CsmEncryptAlgorithmSecondaryFamilyCustomRef](#page-204-2) 0..1 [\[ECUC\\_Csm\\_00293\]](#page-204-3)

<span id="page-199-1"></span>as a symbolic name for the identifier of an encryption interface.

an encryption interface.

**Included Containers**

c

**Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-200-1"></span>**[ECUC\_Csm\_00182] Definition of EcucEnumerationParamDef CsmEncryptAlgo-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> <span id="page-200-0"></span>CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES – CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_EEA3 –

> CRYPTO\_ALGOFAM\_RSA –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-200-2"></span>**Post-build time** –

<span id="page-200-3"></span>**[ECUC\_Csm\_00191] Definition of EcucIntegerParamDef CsmEncryptAlgorithm**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

201 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**rithmFamily** d

**Range**

c

c

**KeyLength** d

**Parameter Name** CsmEncryptAlgorithmFamily

**Type** EcucEnumerationParamDef

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmEncryptAlgorithmKeyLength

**Description** Size of the encryption key in bytes

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-201-1"></span>**[ECUC\_Csm\_00060] Definition of EcucEnumerationParamDef CsmEncryptAlgo-**

<span id="page-201-0"></span>–

–

–

–

–

–

–

<span id="page-201-2"></span>–

**rithmMode** d

**Range**

**Parameter Name** CsmEncryptAlgorithmMode

**Type** EcucEnumerationParamDef

**Description** Determines the algorithm mode used for the crypto service

ALGOMODE\_12ROUNDS

ALGOMODE\_20ROUNDS

ALGOMODE\_8ROUNDS

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_CBC – CRYPTO\_ALGOMODE\_CFB – CRYPTO\_ALGOMODE\_CTR –

CRYPTO\_ALGOMODE\_ECB –

CRYPTO\_ALGOMODE\_OFB – CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_XTS –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-201-3"></span>**[ECUC\_Csm\_00144] Definition of EcucEnumerationParamDef CsmEncryptAlgo-**

5

202 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_NOT\_

CRYPTO\_

CRYPTO\_

CRYPTO\_

CUSTOM

SET

OAEP

**Parameter Name** CsmEncryptAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service

BLAKE\_1\_256

PKCS1\_v1\_5

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Type** EcucEnumerationParamDef **Range** CRYPTO\_ALGOFAM\_

**Multiplicity Configuration Class**

**rithmSecondaryFamily** d

**Multiplicity** 1

**Value Configuration Class**

c

4

–

–

–

<span id="page-202-2"></span>–

–

–

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Default value** [CRYPTO\\_ALGOFAM\\_NOT\\_SET](#page-202-2)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmEncryptDataMaxLength

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Length** d

RIPEMD160

CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-202-1"></span>**[ECUC\_Csm\_00146] Definition of EcucIntegerParamDef CsmEncryptDataMax**

**Description** Size of the input plaintext buffer for the synchronous RTE service interface if this

use the length parameter for buffer size calculation.

<span id="page-202-0"></span>5

203 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

primitive is referenced by a Csm job. It may also be possible that other BSW modules

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-203-1"></span>**[ECUC\_Csm\_00147] Definition of EcucIntegerParamDef CsmEncryptResultMax**

**Description** Size of the result data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-203-3"></span>**[ECUC\_Csm\_00291] Definition of EcucReferenceDef CsmEncryptAlgorithmFam-**

<span id="page-203-2"></span>5

204 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

as CRYPTO\_USE\_PORT.

**Description** Reference to a customer specific algorithm family custom container

**Parameter Name** CsmEncryptAlgorithmFamilyCustomRef

as CRYPTO\_USE\_PORT."

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-203-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmEncryptResultMaxLength

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**ilyCustomRef** d

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Length** d

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if CsmEncryptAlgorithmFamily is set

dependency: This reference shall only be present if CsmEncryptAlgorithmMode is set

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CsmEncryptAlgorithmModeCustomRef

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**ondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Parent Container** [CsmEncryptConfig](#page-199-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**ModeCustomRef** d

c

c

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

to CRYPTO\_ALGOFAM\_CUSTOM.

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

to CRYPTO\_ALGOMODE\_CUSTOM.

**Parameter Name** CsmEncryptAlgorithmSecondaryFamilyCustomRef

<span id="page-204-3"></span>**[ECUC\_Csm\_00293] Definition of EcucReferenceDef CsmEncryptAlgorithmSec-**

**Pre-compile time** X All Variants

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-204-2"></span>5

205 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-204-1"></span>**[ECUC\_Csm\_00292] Definition of EcucReferenceDef CsmEncryptAlgorithm**

<span id="page-204-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

206 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This parameter shall only be present if CsmEncryptSecondaryAlgorithm

**Post-build time** –

**Scope / Dependency** scope: local

c

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

+destination

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

<span id="page-206-0"></span>**10.2.21 CsmDecrypt**

CsmDecryptAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+literal

+literal

+literal

CsmDecryptAlgorithmKeyLength: EcucIntegerParamDef

CsmDecryptDataMaxLength: EcucIntegerParamDef

CsmDecryptResultMaxLength: EcucIntegerParamDef

CsmDecryptAlgorithmModeCustomRef: EcucReferenceDef

CsmDecryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmDecryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

+destination +reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> CsmDecryptAlgorithmMode: EcucEnumerationParamDef

**Figure 10.14: CsmDecrypt Layout**

207 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

--

 -

-

 

 

min = 1 max = 4294967295

+parameter

+parameter

+parameter

+reference

+reference

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmDecryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CsmDecryptConfig: EcucParamConfContainerDef

CsmDecryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

**Figure 10.15: CsmDecryptAlgorithmSecondaryFamily Layout**

208 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef (from CryptoDrv)

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_RSAES\_OAEP: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

<span id="page-208-0"></span>**Figure 10.16: CsmDecryptAlgorithmMode Layout**

**[ECUC\_Csm\_00025] Definition of EcucParamConfContainerDef CsmDecrypt** d

209 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Container Name** CsmDecrypt **Parent Container** [CsmPrimitives](#page-173-0)

**Configuration Parameters**

**No Included Parameters**

**Description** Configurations of Decryption primitives

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_CBC: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_CFB: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_ECB: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_CTR: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_XTS: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_OFB: EcucEnumerationLiteralDef (from CryptoDrv)

CsmDecryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmDecryptAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

container name serves as a symbolic name for the identifier of

**Included Containers**

<span id="page-209-0"></span>**10.2.22 CsmDecryptConfig**

**Container Name** CsmDecryptConfig **Parent Container** [CsmDecrypt](#page-208-0)

**Parameter Name** CsmDecryptAlgorithmFamily

**Type** EcucEnumerationParamDef

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Multiplicity** 1

c

**Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**rithmFamily** d

c

**Container Name Multiplicity Scope / Dependency**

[CsmDecryptConfig](#page-209-1) 1 Container for configuration of a CSM decryption interface. The

**[ECUC\_Csm\_00064] Definition of EcucParamConfContainerDef CsmDecrypt**

**Description** Container for configuration of a CSM decryption interface. The container name serves

<span id="page-209-3"></span>**[ECUC\_Csm\_00066] Definition of EcucEnumerationParamDef CsmDecryptAlgo-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

<span id="page-209-2"></span>5

210 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmDecryptAlgorithmFamily](#page-209-2) 1 [\[ECUC\\_Csm\\_00066\]](#page-209-3) [CsmDecryptAlgorithmKeyLength](#page-210-0) 1 [\[ECUC\\_Csm\\_00067\]](#page-210-1) [CsmDecryptAlgorithmMode](#page-210-2) 1 [\[ECUC\\_Csm\\_00068\]](#page-210-3) [CsmDecryptAlgorithmSecondaryFamily](#page-211-0) 1 [\[ECUC\\_Csm\\_00149\]](#page-211-1) [CsmDecryptDataMaxLength](#page-212-0) 0..1 [\[ECUC\\_Csm\\_00154\]](#page-212-1) [CsmDecryptResultMaxLength](#page-213-0) 0..1 [\[ECUC\\_Csm\\_00155\]](#page-213-1) [CsmDecryptAlgorithmFamilyCustomRef](#page-213-2) 0..1 [\[ECUC\\_Csm\\_00294\]](#page-213-3) [CsmDecryptAlgorithmModeCustomRef](#page-214-0) 0..1 [\[ECUC\\_Csm\\_00295\]](#page-214-1) [CsmDecryptAlgorithmSecondaryFamilyCustomRef](#page-214-2) 0..1 [\[ECUC\\_Csm\\_00296\]](#page-214-3)

<span id="page-209-1"></span>as a symbolic name for the identifier of an decryption interface.

an decryption interface.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES – CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_EEA3 –

CRYPTO\_ALGOFAM\_RSA –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-210-0"></span>**Post-build time** –

<span id="page-210-1"></span>**[ECUC\_Csm\_00067] Definition of EcucIntegerParamDef CsmDecryptAlgorithm**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the algorithm mode used for the crypto service

<span id="page-210-3"></span>**[ECUC\_Csm\_00068] Definition of EcucEnumerationParamDef CsmDecryptAlgo-**

<span id="page-210-2"></span>5

211 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Range**

c

c

**rithmMode** d

**KeyLength** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmDecryptAlgorithmKeyLength

**Description** Size of the encryption key in bytes

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmDecryptAlgorithmMode

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

4

–

–

–

–

–

–

<span id="page-211-0"></span>–

–

–

–

**Type** EcucEnumerationParamDef

**Range**

CRYPTO\_

CRYPTO\_

CRYPTO\_

CUSTOM

OAEP

**Parameter Name** CsmDecryptAlgorithmSecondaryFamily

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**rithmSecondaryFamily** d

**Multiplicity** 1

**Value Configuration Class**

c

**Range**

PKCS1\_v1\_5

ALGOMODE\_12ROUNDS

ALGOMODE\_20ROUNDS

ALGOMODE\_8ROUNDS

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_CBC – CRYPTO\_ALGOMODE\_CFB – CRYPTO\_ALGOMODE\_CTR –

CRYPTO\_ALGOMODE\_ECB – CRYPTO\_ALGOMODE\_OFB – CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_XTS –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_CUSTOM –

CRYPTO\_ALGOFAM\_NOT\_SET –

<span id="page-211-2"></span>5

212 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-211-1"></span>**[ECUC\_Csm\_00149] Definition of EcucEnumerationParamDef CsmDecryptAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-212-1"></span>**[ECUC\_Csm\_00154] Definition of EcucIntegerParamDef CsmDecryptDataMax**

**Description** Size of the input ciphertext buffer for the synchronous RTE service interface if this

**Link time** –

**Post-build time** –

**Link time** –

5

213 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

<span id="page-212-0"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

–

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Default value** [CRYPTO\\_ALGOFAM\\_NOT\\_SET](#page-211-2)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmDecryptDataMaxLength

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Length** d

RIPEMD160

4

<span id="page-213-1"></span>**[ECUC\_Csm\_00155] Definition of EcucIntegerParamDef CsmDecryptResultMax**

**Description** Size of the result data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-213-3"></span>**[ECUC\_Csm\_00294] Definition of EcucReferenceDef CsmDecryptAlgorithmFam-**

<span id="page-213-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

as CRYPTO\_USE\_PORT.

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

214 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmDecryptAlgorithmFamilyCustomRef

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-213-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Post-build time** –

as CRYPTO\_USE\_PORT.

**Scope / Dependency** scope: local

**Parameter Name** CsmDecryptResultMaxLength

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**ilyCustomRef** d

c

c

**Length** d

dependency: This reference shall only be present if CsmDecryptAlgorithmFamily is set

dependency: This reference shall only be present if CsmDecryptAlgorithmMode is set

dependency: This reference shall only be present if CsmDecryptSecondaryAlgorithm

<span id="page-214-0"></span>4

<span id="page-214-1"></span>**[ECUC\_Csm\_00295] Definition of EcucReferenceDef CsmDecryptAlgorithm**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

to CRYPTO\_ALGOFAM\_CUSTOM.

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

to CRYPTO\_ALGOMODE\_CUSTOM.

**Parameter Name** CsmDecryptAlgorithmSecondaryFamilyCustomRef

<span id="page-214-3"></span>**[ECUC\_Csm\_00296] Definition of EcucReferenceDef CsmDecryptAlgorithmSec-**

<span id="page-214-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

215 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Scope / Dependency** scope: local

**Parameter Name** CsmDecryptAlgorithmModeCustomRef

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**ondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CsmDecryptConfig](#page-209-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

**ModeCustomRef** d

<span id="page-215-0"></span>**10.2.23 CsmAEADEncrypt**

CsmAEADEncryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CsmAEADEncrypt: EcucParamConfContainerDef lowerMultiplicity = 0

> CsmAEADEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef

> CsmAEADEncryptAlgorithmMode: EcucEnumerationParamDef

CsmAEADEncryptKeyRef: EcucReferenceDef

CsmAEADEncryptPlaintextMaxLength: EcucIntegerParamDef

CsmAEADEncryptAssociatedDataMaxLength: EcucIntegerParamDef

CsmAEADEncryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmAEADEncryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmAEADEncryptAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10.17: CsmAEADEncrypt Layout**

216 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmAEADEncryptAlgorithmKeyLength: EcucIntegerParamDef

EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

min = 1 max = 4294967295

upperMultiplicity = 1 CsmAEADEncryptQueueRef:

+reference

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CsmKey: EcucParamConfContainerDef

 

 -

CsmAEADEncryptCiphertextMaxLength: EcucIntegerParamDef

> CsmAEADEncryptTagLength: EcucIntegerParamDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

--

+destination

+parameter

+destination

+destination

+destination

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

 

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CsmQueue: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

 

--

+literal

+literal

+literal

+literal

+destination

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

**Figure 10.19: CsmAEADEncryptAlgorithmMode Layout**

**[ECUC\_Csm\_00026] Definition of EcucParamConfContainerDef CsmAEADEn-**

217 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

**Figure 10.18: CsmAEADEncryptAlgorithmFamily Layout**

+literal

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef (from CryptoDrv)

CsmAEADEncryptConfig: EcucParamConfContainerDef

CsmAEADEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADEncryptConfig: EcucParamConfContainerDef

CsmAEADEncryptAlgorithmMode: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

**crypt** d

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-217-1"></span>container name serves as a symbolic name for the identifier of

**Container Name** CsmAEADEncrypt **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-217-0"></span>**10.2.24 CsmAEADEncryptConfig**

**Container Name** CsmAEADEncryptConfig **Parent Container** [CsmAEADEncrypt](#page-217-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**cryptConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Configuration of AEAD encryption primitives

**Container Name Multiplicity Scope / Dependency**

[CsmAEADEncryptConfig](#page-217-2) 1 Container for configuration of a CSM encryption interface. The

**[ECUC\_Csm\_00072] Definition of EcucParamConfContainerDef CsmAEADEn-**

**Description** Container for configuration of a CSM encryption interface. The container name serves

218 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmAEADEncryptAlgorithmFamily](#page-218-0) 1 [\[ECUC\\_Csm\\_00074\]](#page-218-1) [CsmAEADEncryptAlgorithmKeyLength](#page-218-2) 1 [\[ECUC\\_Csm\\_00075\]](#page-218-3) [CsmAEADEncryptAlgorithmMode](#page-219-0) 1 [\[ECUC\\_Csm\\_00076\]](#page-219-1) [CsmAEADEncryptAlgorithmSecondaryFamily](#page-219-2) 1 [\[ECUC\\_Csm\\_00278\]](#page-219-3) [CsmAEADEncryptAssociatedDataMaxLength](#page-220-0) 0..1 [\[ECUC\\_Csm\\_00159\]](#page-220-1) [CsmAEADEncryptCiphertextMaxLength](#page-220-2) 0..1 [\[ECUC\\_Csm\\_00160\]](#page-220-3) [CsmAEADEncryptPlaintextMaxLength](#page-221-0) 0..1 [\[ECUC\\_Csm\\_00158\]](#page-221-1) [CsmAEADEncryptTagLength](#page-221-2) 0..1 [\[ECUC\\_Csm\\_00161\]](#page-221-3) [CsmAEADEncryptAlgorithmFamilyCustomRef](#page-222-0) 0..1 [\[ECUC\\_Csm\\_00297\]](#page-222-1) [CsmAEADEncryptAlgorithmModeCustomRef](#page-222-2) 0..1 [\[ECUC\\_Csm\\_00298\]](#page-222-3) [CsmAEADEncryptAlgorithmSecondaryFamilyCustomRef](#page-222-4) 0..1 [\[ECUC\\_Csm\\_00299\]](#page-222-5) [CsmAEADEncryptKeyRef](#page-223-0) 1 [\[ECUC\\_Csm\\_00157\]](#page-223-1) [CsmAEADEncryptQueueRef](#page-223-2) 1 [\[ECUC\\_Csm\\_00156\]](#page-223-3)

<span id="page-217-2"></span>as a symbolic name for the identifier of an encryption interface.

an encryption interface.

<span id="page-218-1"></span>**[ECUC\_Csm\_00074] Definition of EcucEnumerationParamDef CsmAEADEncrypt**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> <span id="page-218-0"></span>CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES – CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM –

> CRYPTO\_ALGOFAM\_EEA3 –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-218-2"></span>**Post-build time** –

<span id="page-218-3"></span>**[ECUC\_Csm\_00075] Definition of EcucIntegerParamDef CsmAEADEncryptAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

219 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**AlgorithmFamily** d

**Range**

c

c

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmAEADEncryptAlgorithmKeyLength

**Description** Size of the AEAD encryption key in bytes

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

**rithmKeyLength** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmAEADEncryptAlgorithmFamily

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** EcucEnumerationParamDef

<span id="page-219-1"></span>**[ECUC\_Csm\_00076] Definition of EcucEnumerationParamDef CsmAEADEncrypt**

<span id="page-219-0"></span>–

–

–

–

**AlgorithmMode** d

**Range**

c

**Range**

c

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**AlgorithmSecondaryFamily** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmAEADEncryptAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

ALGOMODE\_12ROUNDS

ALGOMODE\_20ROUNDS

ALGOMODE\_8ROUNDS

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_GCM –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-219-2"></span>CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_POLY1305 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

220 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-219-3"></span>**[ECUC\_Csm\_00278] Definition of EcucEnumerationParamDef CsmAEADEncrypt**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_

CRYPTO\_

CRYPTO\_

CUSTOM

**Parameter Name** CsmAEADEncryptAlgorithmSecondaryFamily

**Description** Defines the secondary family used for the crypto service

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** EcucEnumerationParamDef

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** EcucEnumerationParamDef

<span id="page-220-1"></span>**[ECUC\_Csm\_00159] Definition of EcucIntegerParamDef CsmAEADEncryptAsso-**

**Description** Size of the input associated data buffer for the synchronous RTE service interface if

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-220-3"></span>**[ECUC\_Csm\_00160] Definition of EcucIntegerParamDef CsmAEADEncryptCi-**

**Description** Size of the output ciphertext buffer for the synchronous RTE service interface if this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

221 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

as CRYPTO\_USE\_PORT.

use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

as CRYPTO\_USE\_PORT.

**Parameter Name** CsmAEADEncryptCiphertextMaxLength

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-220-0"></span>this primitive is referenced by a Csm job. It may also be possible that other BSW

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-220-2"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Parameter Name** CsmAEADEncryptAssociatedDataMaxLength

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**ciatedDataMaxLength** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**phertextMaxLength** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-221-1"></span>**[ECUC\_Csm\_00158] Definition of EcucIntegerParamDef CsmAEADEncryptPlain-**

**Description** Size of the input plaintext buffer for the synchronous RTE service interface if this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-221-3"></span>**[ECUC\_Csm\_00161] Definition of EcucIntegerParamDef CsmAEADEncryptTag**

**Description** Size of the output tag length buffer for the synchronous RTE service interface if this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

222 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

as CRYPTO\_USE\_PORT.

use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

as CRYPTO\_USE\_PORT.

use the length parameter for buffer size calculation

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-221-0"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-221-2"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Parameter Name** CsmAEADEncryptPlaintextMaxLength

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmAEADEncryptTagLength **Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Length** d

**textMaxLength** d

<span id="page-222-1"></span>**[ECUC\_Csm\_00297] Definition of EcucReferenceDef CsmAEADEncryptAlgo-**

<span id="page-222-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmAEADEncryptAlgorithmFamily

dependency: This reference shall only be present if CsmAEADEncryptAlgorithmMode

**Parameter Name** CsmAEADEncryptAlgorithmFamilyCustomRef

**Parameter Name** CsmAEADEncryptAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-222-4"></span>is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-222-5"></span>**[ECUC\_Csm\_00299] Definition of EcucReferenceDef CsmAEADEncryptAlgo-**

223 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family container in the Crypto Driver 5

**Parameter Name** CsmAEADEncryptAlgorithmSecondaryFamilyCustomRef

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-222-3"></span>**[ECUC\_Csm\_00298] Definition of EcucReferenceDef CsmAEADEncryptAlgo-**

<span id="page-222-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**rithmSecondaryFamilyCustomRef** d

**Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-223-0"></span>AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-223-1"></span>**[ECUC\_Csm\_00157] Definition of EcucReferenceDef CsmAEADEncryptKeyRef** d

**Description** This parameter refers to the key used for that encryption primitive.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter refers to the queue used for that encryption primitive.

**Link time** –

**Post-build time** –

**Link time** –

5

224 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-223-3"></span>**[ECUC\_Csm\_00156] Definition of EcucReferenceDef CsmAEADEncryptQueue**

<span id="page-223-2"></span>**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmAEADEncryptSecondary

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Post-Build Variant Value** false

**Parameter Name** CsmAEADEncryptQueueRef **Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** Reference to [CsmQueue](#page-163-1)

**Parameter Name** CsmAEADEncryptKeyRef **Parent Container** [CsmAEADEncryptConfig](#page-217-2)

**Type** Reference to [CsmKey](#page-160-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

4

225 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Post-build time** –

**Scope / Dependency** scope: local

c

 
-

--

+literal

+literal

+literal

+literal

+destination

<span id="page-225-0"></span>**10.2.25 CsmAEADDecrypt**

+parameter

+parameter

CsmAEADDecryptQueueRef: EcucReferenceDef

CsmAEADDecryptAlgorithmKeyLength: EcucIntegerParamDef

CsmAEADDecryptAlgorithmMode: EcucEnumerationParamDef

CsmAEADDecryptKeyRef: EcucReferenceDef

CsmAEADDecryptCiphertextMaxLength: EcucIntegerParamDef

> CsmAEADDecryptTagLength: EcucIntegerParamDef

CsmAEADDecryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmAEADDecryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmAEADDecryptAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10.20: CsmAEADDecrypt Layout**

226 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmAEADDecryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADDecryptAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+reference

+reference

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 1 max = 4294967295

CsmAEADDecryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R24-11

 

CsmQueue: EcucParamConfContainerDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CsmKey: EcucParamConfContainerDef

CsmAEADDecryptAssociatedDataMaxLength: EcucIntegerParamDef

CsmAEADDecryptPlaintextMaxLength: EcucIntegerParamDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

--

 
-

+destination

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

lowerMultiplicity = 1 upperMultiplicity = \*

 

 -

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 10.22: CsmAEADDecryptAlgorithmMode Layout**

**[ECUC\_Csm\_00027] Definition of EcucParamConfContainerDef CsmAEADDe-**

227 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

**Figure 10.21: CsmAEADDecryptAlgorithmFamily Layout**

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef (from CryptoDrv)

CsmAEADDecryptConfig: EcucParamConfContainerDef

CsmAEADDecryptAlgorithmFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

CsmAEADDecryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmAEADDecryptAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**crypt** d

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-227-1"></span>container name serves as a symbolic name for the identifier of

**Container Name** CsmAEADDecrypt **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-227-0"></span>**10.2.26 CsmAEADDecryptConfig**

**Container Name** CsmAEADDecryptConfig **Parent Container** [CsmAEADDecrypt](#page-227-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**cryptConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Configuration of AEAD decryption primitives

**Container Name Multiplicity Scope / Dependency**

[CsmAEADDecryptConfig](#page-227-2) 1 Container for configuration of a CSM decryption interface. The

**[ECUC\_Csm\_00080] Definition of EcucParamConfContainerDef CsmAEADDe-**

**Description** Container for configuration of a CSM decryption interface. The container name serves

228 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmAEADDecryptAlgorithmFamily](#page-228-0) 1 [\[ECUC\\_Csm\\_00082\]](#page-228-1) [CsmAEADDecryptAlgorithmKeyLength](#page-228-2) 1 [\[ECUC\\_Csm\\_00083\]](#page-228-3) [CsmAEADDecryptAlgorithmMode](#page-229-0) 1 [\[ECUC\\_Csm\\_00084\]](#page-229-1) [CsmAEADDecryptAlgorithmSecondaryFamily](#page-229-2) 1 [\[ECUC\\_Csm\\_00277\]](#page-229-3) [CsmAEADDecryptAssociatedDataMaxLength](#page-230-0) 0..1 [\[ECUC\\_Csm\\_00163\]](#page-230-1) [CsmAEADDecryptCiphertextMaxLength](#page-230-2) 0..1 [\[ECUC\\_Csm\\_00162\]](#page-230-3) [CsmAEADDecryptPlaintextMaxLength](#page-231-0) 0..1 [\[ECUC\\_Csm\\_00165\]](#page-231-1) [CsmAEADDecryptTagLength](#page-231-2) 0..1 [\[ECUC\\_Csm\\_00164\]](#page-231-3) [CsmAEADDecryptAlgorithmFamilyCustomRef](#page-232-0) 0..1 [\[ECUC\\_Csm\\_00300\]](#page-232-1) [CsmAEADDecryptAlgorithmModeCustomRef](#page-232-2) 0..1 [\[ECUC\\_Csm\\_00301\]](#page-232-3) [CsmAEADDecryptAlgorithmSecondaryFamilyCustomRef](#page-232-4) 0..1 [\[ECUC\\_Csm\\_00302\]](#page-232-5) [CsmAEADDecryptKeyRef](#page-233-0) 1 [\[ECUC\\_Csm\\_00086\]](#page-233-1) [CsmAEADDecryptQueueRef](#page-233-2) 1 [\[ECUC\\_Csm\\_00081\]](#page-233-3)

<span id="page-227-2"></span>as a symbolic name for the identifier of an decryption interface.

an decryption interface.

<span id="page-228-1"></span>**[ECUC\_Csm\_00082] Definition of EcucEnumerationParamDef CsmAEADDecrypt**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> <span id="page-228-0"></span>CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES – CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM –

> CRYPTO\_ALGOFAM\_EEA3 –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-228-2"></span>**Post-build time** –

<span id="page-228-3"></span>**[ECUC\_Csm\_00083] Definition of EcucIntegerParamDef CsmAEADDecryptAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

229 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**AlgorithmFamily** d

**Range**

c

c

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmAEADDecryptAlgorithmKeyLength

**Description** Size of the AEAD decryption key in bytes

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

**rithmKeyLength** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmAEADDecryptAlgorithmFamily

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** EcucEnumerationParamDef

<span id="page-229-1"></span>**[ECUC\_Csm\_00084] Definition of EcucEnumerationParamDef CsmAEADDecrypt**

<span id="page-229-0"></span>–

–

–

–

**AlgorithmMode** d

**Range**

c

**Range**

c

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**AlgorithmSecondaryFamily** d

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmAEADDecryptAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

ALGOMODE\_12ROUNDS

ALGOMODE\_20ROUNDS

ALGOMODE\_8ROUNDS

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_GCM –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-229-2"></span>CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_POLY1305 –

**Link time** –

**Post-build time** –

230 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

<span id="page-229-3"></span>**[ECUC\_Csm\_00277] Definition of EcucEnumerationParamDef CsmAEADDecrypt**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_

CRYPTO\_

CRYPTO\_

CUSTOM

**Parameter Name** CsmAEADDecryptAlgorithmSecondaryFamily

**Description** Defines the secondary family used for the crypto service

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** EcucEnumerationParamDef

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** EcucEnumerationParamDef

<span id="page-230-1"></span>**[ECUC\_Csm\_00163] Definition of EcucIntegerParamDef CsmAEADDecryptAsso-**

**Description** Size of the input associated data buffer for the synchronous RTE service interface if

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-230-3"></span>**[ECUC\_Csm\_00162] Definition of EcucIntegerParamDef CsmAEADDecryptCi-**

**Description** Size of the input ciphertext buffer for the synchronous RTE service interface if this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

231 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

as CRYPTO\_USE\_PORT

use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

as CRYPTO\_USE\_PORT.

**Parameter Name** CsmAEADDecryptCiphertextMaxLength

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-230-0"></span>this primitive is referenced by a Csm job. It may also be possible that other BSW

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-230-2"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Parameter Name** CsmAEADDecryptAssociatedDataMaxLength

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**ciatedDataMaxLength** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**phertextMaxLength** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-231-1"></span>**[ECUC\_Csm\_00165] Definition of EcucIntegerParamDef CsmAEADDecryptPlain-**

**Description** Size of the output plaintext buffer for the synchronous RTE service interface if this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-231-3"></span>**[ECUC\_Csm\_00164] Definition of EcucIntegerParamDef CsmAEADDecryptTag**

**Description** Size of the input tag buffer in BITS for the synchronous RTE service interface if this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

232 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

as CRYPTO\_USE\_PORT.

use the length parameter for buffer size calculation."

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

as CRYPTO\_USE\_PORT.

use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-231-0"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-231-2"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Parameter Name** CsmAEADDecryptPlaintextMaxLength

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmAEADDecryptTagLength **Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Length** d

**textMaxLength** d

<span id="page-232-1"></span>**[ECUC\_Csm\_00300] Definition of EcucReferenceDef CsmAEADDecryptAlgo-**

<span id="page-232-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmAEADDecryptAlgorithmFamily

dependency: This reference shall only be present if CsmAEADDecryptAlgorithmMode

**Parameter Name** CsmAEADDecryptAlgorithmFamilyCustomRef

**Parameter Name** CsmAEADDecryptAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-232-4"></span>is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-232-5"></span>**[ECUC\_Csm\_00302] Definition of EcucReferenceDef CsmAEADDecryptAlgo-**

233 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family container in the Crypto Driver 5

**Parameter Name** CsmAEADDecryptAlgorithmSecondaryFamilyCustomRef

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-232-3"></span>**[ECUC\_Csm\_00301] Definition of EcucReferenceDef CsmAEADDecryptAlgo-**

<span id="page-232-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**rithmSecondaryFamilyCustomRef** d

**Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-233-0"></span>AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-233-1"></span>**[ECUC\_Csm\_00086] Definition of EcucReferenceDef CsmAEADDecryptKeyRef** d

**Description** This parameter refers to the key used for that decryption primitive.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter refers to the queue used for that decryption primitive.

**Link time** –

**Post-build time** –

**Link time** –

5

234 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-233-3"></span>**[ECUC\_Csm\_00081] Definition of EcucReferenceDef CsmAEADDecryptQueue**

<span id="page-233-2"></span>**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmAEADDecryptSecondary

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Post-Build Variant Value** false

**Parameter Name** CsmAEADDecryptQueueRef **Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** Reference to [CsmQueue](#page-163-1)

**Parameter Name** CsmAEADDecryptKeyRef **Parent Container** [CsmAEADDecryptConfig](#page-227-2)

**Type** Reference to [CsmKey](#page-160-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

4

235 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Post-build time** –

**Scope / Dependency** scope: local

c

<span id="page-235-0"></span>**10.2.27 CsmSignatureGenerate**

+parameter

+parameter

+reference

+reference

+reference

+parameter

CsmSignatureGenerateAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmSignatureGenerateDataMaxLength: EcucIntegerParamDef

**Figure 10.23: CsmSignatureGenerate Layout**

236 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

CsmSignatureGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmSignatureGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmSignatureGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmSignatureGenerateAlgorithmModeCustomRef: EcucReferenceDef

CsmSignatureGenerateAlgorithmFamily: EcucEnumerationParamDef

 
----

 

+literal

+literal

+parameter

+destination

+destination

+destination

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

--

CsmSignatureGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSignatureGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

CsmSignatureGenerateKeyLength: EcucIntegerParamDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CsmSignatureGenerateResultLength: EcucIntegerParamDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

+parameter

min = 1 max = 4294967295

CRYPTO\_ALGOFAM\_ECDSA: EcucEnumerationLiteralDef (from CryptoDrv)

interface. The container name serves as a symbolic name for

the identifier of signature generation interface.

<span id="page-236-0"></span>+literal

**Figure 10.24: CsmSignatureGenerateAlgorithmFamily Layout**

**[ECUC\_Csm\_00028] Definition of EcucParamConfContainerDef CsmSignature**

[CsmSignatureGenerateConfig](#page-237-1) 1 Container for configuration of a CSM signature generation

237 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_SM2: EcucEnumerationLiteralDef (from CryptoDrv)

CsmSignatureGenerateAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Container Name** CsmSignatureGenerate

**Description** Configurations of SignatureGenerate primitives

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [CsmPrimitives](#page-173-0)

**Generate** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

CsmSignatureGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-237-0"></span>**10.2.28 CsmSignatureGenerateConfig**

**Container Name** CsmSignatureGenerateConfig **Parent Container** [CsmSignatureGenerate](#page-236-0)

[CsmSignatureGenerateAlgorithmSecondaryFamilyCustom](#page-242-0)

**Parameter Name** CsmSignatureGenerateAlgorithmFamily

**Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

**Type** EcucEnumerationParamDef

**GenerateConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**GenerateAlgorithmFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

[Ref](#page-242-0)

c

**Range**

**[ECUC\_Csm\_00087] Definition of EcucParamConfContainerDef CsmSignature**

**Description** Container for configuration of a CSM signature generation interface. The container

<span id="page-237-3"></span>**[ECUC\_Csm\_00089] Definition of EcucEnumerationParamDef CsmSignature**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECDSA – CRYPTO\_ALGOFAM\_ED25519 – CRYPTO\_ALGOFAM\_RSA –

> CRYPTO\_ALGOFAM\_SM2 –

5

238 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-237-2"></span>–

CRYPTO\_ALGOFAM\_ BRAINPOOL

**Parameter Name Multiplicity ECUC ID**

[CsmSignatureGenerateAlgorithmFamily](#page-237-2) 1 [\[ECUC\\_Csm\\_00089\]](#page-237-3) [CsmSignatureGenerateAlgorithmMode](#page-238-0) 1 [\[ECUC\\_Csm\\_00091\]](#page-238-1) [CsmSignatureGenerateAlgorithmSecondaryFamily](#page-238-2) 1 [\[ECUC\\_Csm\\_00183\]](#page-238-3) [CsmSignatureGenerateDataMaxLength](#page-239-0) 0..1 [\[ECUC\\_Csm\\_00169\]](#page-239-1) [CsmSignatureGenerateKeyLength](#page-240-0) 1 [\[ECUC\\_Csm\\_00090\]](#page-240-1) [CsmSignatureGenerateResultLength](#page-240-2) 0..1 [\[ECUC\\_Csm\\_00170\]](#page-240-3) [CsmSignatureGenerateAlgorithmFamilyCustomRef](#page-241-0) 0..1 [\[ECUC\\_Csm\\_00303\]](#page-241-1) [CsmSignatureGenerateAlgorithmModeCustomRef](#page-241-2) 0..1 [\[ECUC\\_Csm\\_00304\]](#page-241-3)

<span id="page-237-1"></span>name serves as a symbolic name for the identifier of signature generation interface.

0..1 [\[ECUC\\_Csm\\_00305\]](#page-242-1)

4

<span id="page-238-1"></span>**[ECUC\_Csm\_00091] Definition of EcucEnumerationParamDef CsmSignature**

<span id="page-238-0"></span>–

–

–

–

<span id="page-238-2"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CsmSignatureGenerateAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ RSASSA\_PKCS1\_v1\_5

CRYPTO\_ALGOMODE\_ RSASSA\_PSS

CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-238-3"></span>**[ECUC\_Csm\_00183] Definition of EcucEnumerationParamDef CsmSignature**

5

239 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CUSTOM

SET

**Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

**Type** EcucEnumerationParamDef

**GenerateAlgorithmMode** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**GenerateAlgorithmSecondaryFamily** d

**Multiplicity** 1

**Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

**Type** EcucEnumerationParamDef **Range** CRYPTO\_ALGOFAM\_

**Parameter Name** CsmSignatureGenerateAlgorithmSecondaryFamily

BLAKE\_1\_256

**Description** Determines the algorithm mode used for the crypto service

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

**Range**

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

–

–

–

<span id="page-239-2"></span>–

–

–

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Default value** [CRYPTO\\_ALGOFAM\\_NOT\\_SET](#page-239-2)

**Parameter Name** CsmSignatureGenerateDataMaxLength

**Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**DataMaxLength** d

c

RIPEMD160

CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-239-1"></span>**[ECUC\_Csm\_00169] Definition of EcucIntegerParamDef CsmSignatureGenerate**

**Description** Size of the input data buffer for the synchronous RTE service interface if this primitive

<span id="page-239-0"></span>5

240 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

length parameter for buffer size calculation.

is referenced by a Csm job. It may also be possible that other BSW modules use the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-240-1"></span>**[ECUC\_Csm\_00090] Definition of EcucIntegerParamDef CsmSignatureGenerate**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-240-3"></span>**[ECUC\_Csm\_00170] Definition of EcucIntegerParamDef CsmSignatureGenerate**

**Description** Size of the result data buffer for the synchronous RTE service interface if this primitive

<span id="page-240-2"></span>5

241 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

length parameter for buffer size calculation.

is referenced by a Csm job. It may also be possible that other BSW modules use the

<span id="page-240-0"></span>as CRYPTO\_USE\_PORT.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

**ResultLength** d

**Parameter Name** CsmSignatureGenerateKeyLength **Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** Size of the signature generate key in bytes

**Parameter Name** CsmSignatureGenerateResultLength **Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**KeyLength** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-241-1"></span>**[ECUC\_Csm\_00303] Definition of EcucReferenceDef CsmSignatureGenerateAl-**

<span id="page-241-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

as CRYPTO\_USE\_PORT.

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-241-3"></span>**[ECUC\_Csm\_00304] Definition of EcucReferenceDef CsmSignatureGenerateAl-**

**Pre-compile time** X All Variants

**Parameter Name** CsmSignatureGenerateAlgorithmFamilyCustomRef

**Parameter Name** CsmSignatureGenerateAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-241-2"></span>5

242 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

**Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

dependency: This reference shall only be present if CsmSignatureGenerateAlgorithm

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**gorithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**gorithmModeCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-242-0"></span>4

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-242-1"></span>**[ECUC\_Csm\_00305] Definition of EcucReferenceDef CsmSignatureGenerateAl-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

243 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** CsmSignatureGenerateAlgorithmSecondaryFamilyCustomRef

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

dependency: This reference shall only be present if CsmSignatureGenerateAlgorithm

dependency: This reference shall only be present if CsmSignatureGenerateSecondary

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**gorithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CsmSignatureGenerateConfig](#page-237-1)

c

c

+literal

+literal

+destination

+destination

<span id="page-243-0"></span>**10.2.29 CsmSignatureVerify**

CsmSignatureVerifyAlgorithmFamily: EcucEnumerationParamDef

 

CsmSignatureVerifyAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmSignatureVerifyAlgorithmFamilyCustomRef: EcucReferenceDef

CsmSignatureVerifyAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmSignatureVerifyAlgorithmMode: EcucEnumerationParamDef

CsmSignatureVerifyAlgorithmModeCustomRef: EcucReferenceDef

+reference +destination

CsmSignatureVerifyDataMaxLength: EcucIntegerParamDef

CsmSignatureVerifyKeyLength: EcucIntegerParamDef

CsmSignatureVerifyCompareLength: EcucIntegerParamDef

**Figure 10.25: CsmSignatureVerify Layout**

244 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

 
 --

--

+parameter

+reference

+parameter

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CsmSignatureVerifyConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CsmSignatureVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SM2: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_ECDSA: EcucEnumerationLiteralDef (from CryptoDrv)

interface. The container name serves as a symbolic name for

the identifier of signature verification interface.

<span id="page-244-1"></span>+literal

**Figure 10.26: CsmSignatureVerifyAlgorithmFamily Layout**

**[ECUC\_Csm\_00029] Definition of EcucParamConfContainerDef CsmSignature**

[CsmSignatureVerifyConfig](#page-245-0) 1 Container for configuration of a CSM signature verification

**[ECUC\_Csm\_00094] Definition of EcucParamConfContainerDef CsmSignature**

245 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef (from CryptoDrv)

CsmSignatureVerifyConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Container Name** CsmSignatureVerify **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-244-0"></span>**10.2.30 CsmSignatureVerifyConfig**

**Description** Configurations of SignatureVerify primitives

**Container Name Multiplicity Scope / Dependency**

**Verify** d

c

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**VerifyConfig** d

CsmSignatureVerifyAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Container Name** CsmSignatureVerifyConfig **Parent Container** [CsmSignatureVerify](#page-244-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ifyAlgorithmFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmSignatureVerifyAlgorithmFamily

**Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

**Type** EcucEnumerationParamDef

c

**Range**

**Description** Container for configuration of a CSM signature verification interface. The container

<span id="page-245-2"></span>**[ECUC\_Csm\_00096] Definition of EcucEnumerationParamDef CsmSignatureVer-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECDSA – CRYPTO\_ALGOFAM\_ED25519 – CRYPTO\_ALGOFAM\_RSA –

> CRYPTO\_ALGOFAM\_SM2 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

246 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-245-1"></span>–

CRYPTO\_ALGOFAM\_ BRAINPOOL

**Parameter Name Multiplicity ECUC ID**

[CsmSignatureVerifyAlgorithmFamily](#page-245-1) 1 [\[ECUC\\_Csm\\_00096\]](#page-245-2) [CsmSignatureVerifyAlgorithmMode](#page-246-0) 1 [\[ECUC\\_Csm\\_00098\]](#page-246-1) [CsmSignatureVerifyAlgorithmSecondaryFamily](#page-246-2) 1 [\[ECUC\\_Csm\\_00172\]](#page-246-3) [CsmSignatureVerifyCompareLength](#page-247-0) 0..1 [\[ECUC\\_Csm\\_00176\]](#page-247-1) [CsmSignatureVerifyDataMaxLength](#page-248-0) 0..1 [\[ECUC\\_Csm\\_00175\]](#page-248-1) [CsmSignatureVerifyKeyLength](#page-248-2) 1 [\[ECUC\\_Csm\\_00192\]](#page-248-3) [CsmSignatureVerifyAlgorithmFamilyCustomRef](#page-249-0) 0..1 [\[ECUC\\_Csm\\_00306\]](#page-249-1) [CsmSignatureVerifyAlgorithmModeCustomRef](#page-249-2) 0..1 [\[ECUC\\_Csm\\_00307\]](#page-249-3) [CsmSignatureVerifyAlgorithmSecondaryFamilyCustomRef](#page-250-0) 0..1 [\[ECUC\\_Csm\\_00308\]](#page-250-1)

<span id="page-245-0"></span>name serves as a symbolic name for the identifier of signature verification interface.

4

<span id="page-246-1"></span>**[ECUC\_Csm\_00098] Definition of EcucEnumerationParamDef CsmSignatureVer-**

<span id="page-246-0"></span>–

–

–

–

<span id="page-246-2"></span>–

–

–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** CsmSignatureVerifyAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ RSASSA\_PKCS1\_v1\_5

CRYPTO\_ALGOMODE\_ RSASSA\_PSS

CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-246-3"></span>**[ECUC\_Csm\_00172] Definition of EcucEnumerationParamDef CsmSignatureVer-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

5

247 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CUSTOM

**Parameter Name** CsmSignatureVerifyAlgorithmSecondaryFamily

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

SET

**Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

**Type** EcucEnumerationParamDef

**ifyAlgorithmMode** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**ifyAlgorithmSecondaryFamily** d

**Multiplicity** 1

**Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range**

c

**Range**

4

CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-247-1"></span>**[ECUC\_Csm\_00176] Definition of EcucIntegerParamDef CsmSignatureVerify**

**Description** Size of the input signature buffer for the synchronous RTE service interface if this

**Link time** –

**Post-build time** –

5

248 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

<span id="page-247-0"></span>primitive is referenced by a Csm job. It may also be possible that other BSW modules

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

–

–

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmSignatureVerifyCompareLength

**Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

**CompareLength** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

c

RIPEMD160

4

<span id="page-248-1"></span>**[ECUC\_Csm\_00175] Definition of EcucIntegerParamDef CsmSignatureVerifyData**

**Description** Size of the input data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-248-3"></span>**[ECUC\_Csm\_00192] Definition of EcucIntegerParamDef CsmSignatureVerifyKey**

as CRYPTO\_USE\_PORT.

**Link time** –

**Post-build time** –

as CRYPTO\_USE\_PORT.

**Value Configuration Class**

c

c

**Length** d

**MaxLength** d

**Scope / Dependency** scope: local

**Parameter Name** CsmSignatureVerifyDataMaxLength

**Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Parameter Name** CsmSignatureVerifyKeyLength **Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** Size of the signature verify key in bytes

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-248-2"></span>5

249 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

<span id="page-248-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

4

<span id="page-249-1"></span>**[ECUC\_Csm\_00306] Definition of EcucReferenceDef CsmSignatureVerifyAlgo-**

<span id="page-249-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmSignatureVerifyAlgorithm

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** CsmSignatureVerifyAlgorithmFamilyCustomRef

**Parameter Name** CsmSignatureVerifyAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

is set to CRYPTO\_ALGOMODE\_CUSTOM.

250 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-249-3"></span>**[ECUC\_Csm\_00307] Definition of EcucReferenceDef CsmSignatureVerifyAlgo-**

<span id="page-249-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmSignatureVerifyAlgorithmMode

**Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

**Value Configuration Class**

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

<span id="page-250-1"></span>**[ECUC\_Csm\_00308] Definition of EcucReferenceDef CsmSignatureVerifyAlgo-**

<span id="page-250-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

251 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmSignatureVerifySecondary

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name** CsmSignatureVerifyAlgorithmSecondaryFamilyCustomRef

**rithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parent Container** [CsmSignatureVerifyConfig](#page-245-0)

<span id="page-251-0"></span>**10.2.31 CsmRandomGenerate**

CsmRandomGenerateAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmRandomGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> CsmRandomGenerateResultLength: EcucIntegerParamDef

**Figure 10.27: CsmRandomGenerate Layout**

252 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmRandomGenerateAlgorithmMode: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmModeCustomRef: EcucReferenceDef

CsmRandomGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+parameter

CsmRandomGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmRandomGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

 -

 

--

+literal

+literal

+literal

+literal

+literal

+destination

+destination

+destination

+literal

+literal

 
 ---

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef (from CryptoDrv)

container name serves as a symbolic name for the identifier of a

random generator configuration.

<span id="page-252-0"></span>+literal

**Figure 10.28: CsmRandomGenerateAlgorithmMode Layout**

**[ECUC\_Csm\_00031] Definition of EcucParamConfContainerDef CsmRandom**

[CsmRandomGenerateConfig](#page-253-1) 1 Container for configuration of a CSM random generator. The

253 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+literal

+literal

CsmRandomGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmRandomGenerateAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Container Name** CsmRandomGenerate **Parent Container** [CsmPrimitives](#page-173-0)

**Description** Configurations of RandomGenerate primitives

**Container Name Multiplicity Scope / Dependency**

**Generate** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

<span id="page-253-0"></span>**10.2.32 CsmRandomGenerateConfig**

[CsmRandomGenerateAlgorithmSecondaryFamilyCustom](#page-257-0)

**Parameter Name** CsmRandomGenerateAlgorithmFamily

**Parent Container** [CsmRandomGenerateConfig](#page-253-1)

**Type** EcucEnumerationParamDef

**Container Name** CsmRandomGenerateConfig **Parent Container** [CsmRandomGenerate](#page-252-0)

**GenerateConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**erateAlgorithmFamily** d

**Multiplicity** 1

[Ref](#page-257-0)

c

**Range**

**[ECUC\_Csm\_00103] Definition of EcucParamConfContainerDef CsmRandom**

**Description** Container for configuration of a CSM random generator. The container name serves as

<span id="page-253-3"></span>**[ECUC\_Csm\_00105] Definition of EcucEnumerationParamDef CsmRandomGen-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

<span id="page-253-2"></span>–

–

–

–

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES –

CRYPTO\_ALGOFAM\_CHACHA –

CRYPTO\_ALGOFAM\_CUSTOM –

5

254 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

**Parameter Name Multiplicity ECUC ID**

[CsmRandomGenerateAlgorithmFamily](#page-253-2) 1 [\[ECUC\\_Csm\\_00105\]](#page-253-3) [CsmRandomGenerateAlgorithmMode](#page-254-0) 1 [\[ECUC\\_Csm\\_00107\]](#page-254-1) [CsmRandomGenerateAlgorithmSecondaryFamily](#page-255-0) 1 [\[ECUC\\_Csm\\_00178\]](#page-255-1) [CsmRandomGenerateResultLength](#page-255-2) 0..1 [\[ECUC\\_Csm\\_00106\]](#page-255-3) [CsmRandomGenerateAlgorithmFamilyCustomRef](#page-256-0) 0..1 [\[ECUC\\_Csm\\_00309\]](#page-256-1) [CsmRandomGenerateAlgorithmModeCustomRef](#page-256-2) 0..1 [\[ECUC\\_Csm\\_00310\]](#page-256-3)

<span id="page-253-1"></span>a symbolic name for the identifier of a random generator configuration.

0..1 [\[ECUC\\_Csm\\_00311\]](#page-257-1)

4

–

–

–

CRYPTO\_ALGOFAM\_EEA3 –

CRYPTO\_ALGOFAM\_RNG – CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 – CRYPTO\_ALGOFAM\_SM3 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-254-1"></span>**[ECUC\_Csm\_00107] Definition of EcucEnumerationParamDef CsmRandomGen-**

<span id="page-254-0"></span>–

–

–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmRandomGenerateAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_GMAC – CRYPTO\_ALGOMODE\_HMAC –

5

255 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_NOT\_

CTRDRBG

CUSTOM

SET

**Parent Container** [CsmRandomGenerateConfig](#page-253-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**erateAlgorithmMode** d

**Multiplicity** 1

c

**Range**

RIPEMD160

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

CRYPTO\_ALGOMODE\_ SIPHASH\_2\_4

CRYPTO\_ALGOMODE\_ SIPHASH\_4\_8

**Parameter Name** CsmRandomGenerateAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-255-0"></span>CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-255-3"></span>**[ECUC\_Csm\_00106] Definition of EcucIntegerParamDef CsmRandomGenerate**

**Description** Size of the result data buffer for the synchronous RTE service interface if this primitive

<span id="page-255-2"></span>5

256 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

length parameter for buffer size calculation

is referenced by a Csm job. It may also be possible that other BSW modules use the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-255-1"></span>**[ECUC\_Csm\_00178] Definition of EcucEnumerationParamDef CsmRandomGen-**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**erateAlgorithmSecondaryFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**ResultLength** d

**Parent Container** [CsmRandomGenerateConfig](#page-253-1)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Parameter Name** CsmRandomGenerateResultLength **Parent Container** [CsmRandomGenerateConfig](#page-253-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-256-1"></span>**[ECUC\_Csm\_00309] Definition of EcucReferenceDef CsmRandomGenerateAlgo-**

<span id="page-256-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmRandomGenerateAlgorithm

as CRYPTO\_USE\_PORT.

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-256-3"></span>**[ECUC\_Csm\_00310] Definition of EcucReferenceDef CsmRandomGenerateAlgo-**

**Pre-compile time** X All Variants

**Parameter Name** CsmRandomGenerateAlgorithmFamilyCustomRef

**Parameter Name** CsmRandomGenerateAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

<span id="page-256-2"></span>5

257 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmRandomGenerateConfig](#page-253-1)

**Parent Container** [CsmRandomGenerateConfig](#page-253-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is configured

**Range** 1 .. 4294967295

**Scope / Dependency** scope: local

**Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

<span id="page-257-0"></span>4

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-257-1"></span>**[ECUC\_Csm\_00311] Definition of EcucReferenceDef CsmRandomGenerateAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

258 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** CsmRandomGenerateAlgorithmSecondaryFamilyCustomRef

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**rithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CsmRandomGenerateConfig](#page-253-1)

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmRandomGenerateAlgorithm

dependency: This reference shall only be present if CsmRandomGenerateSecondary

<span id="page-258-0"></span>**10.2.33 CsmCustom**

CsmCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmCustomConfig: EcucParamConfContainerDef

+subContainer

CsmCustomAlgorithmFamily: EcucEnumerationParamDef

CsmCustomAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmCustomAlgorithmFamilyCustomRef: EcucReferenceDef

CsmCustomAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmCustomAlgorithmMode: EcucEnumerationParamDef

CsmCustomAlgorithmModeCustomRef: EcucReferenceDef

> CsmCustomInputMaxLength: EcucIntegerParamDef

CsmCustomSecondaryOutputMaxLength: EcucIntegerParamDef

CsmCustomTertiaryInputMaxLength: EcucIntegerParamDef

**Figure 10.29: CsmCustom Layout**

259 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1

+parameter

+reference

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP R24-11

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

EcucEnumerationLiteralDef

(from CryptoDrv)

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

(from CryptoDrv)

CsmCustomSecondaryInputMaxLength: EcucIntegerParamDef

> CsmCustomOutputMaxLength: EcucIntegerParamDef

CsmCustomTargetKeyMaxLength: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

upperMultiplicity = 1 CRYPTO\_ALGOMODE\_NOT\_SET:

+destination

+destination

+literal

+destination

+literal

**[ECUC\_Csm\_00342] Definition of EcucParamConfContainerDef CsmCustom** d

[CsmCustomConfig](#page-259-2) 1 Container for custom primitive configuration configuration

<span id="page-259-2"></span><span id="page-259-1"></span>parameters

**[ECUC\_Csm\_00343] Definition of EcucParamConfContainerDef CsmCustom**

260 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Container for custom primitive configuration configuration parameters

[CsmCustomAlgorithmFamily](#page-260-0) 1 [\[ECUC\\_Csm\\_00344\]](#page-260-1) [CsmCustomAlgorithmMode](#page-260-2) 1 [\[ECUC\\_Csm\\_00346\]](#page-260-3) [CsmCustomAlgorithmSecondaryFamily](#page-261-0) 1 [\[ECUC\\_Csm\\_00348\]](#page-261-1) [CsmCustomInputMaxLength](#page-261-2) 1 [\[ECUC\\_Csm\\_00350\]](#page-261-3) [CsmCustomOutputMaxLength](#page-262-0) 1 [\[ECUC\\_Csm\\_00353\]](#page-262-1) [CsmCustomSecondaryInputMaxLength](#page-262-2) 1 [\[ECUC\\_Csm\\_00351\]](#page-262-3) [CsmCustomSecondaryOutputMaxLength](#page-263-0) 1 [\[ECUC\\_Csm\\_00354\]](#page-263-1) [CsmCustomTargetKeyMaxLength](#page-263-2) 1 [\[ECUC\\_Csm\\_00355\]](#page-263-3) [CsmCustomTertiaryInputMaxLength](#page-264-0) 1 [\[ECUC\\_Csm\\_00352\]](#page-264-1) [CsmCustomAlgorithmFamilyCustomRef](#page-264-2) 1 [\[ECUC\\_Csm\\_00345\]](#page-264-3) [CsmCustomAlgorithmModeCustomRef](#page-264-4) 1 [\[ECUC\\_Csm\\_00347\]](#page-264-5) [CsmCustomAlgorithmSecondaryFamilyCustomRef](#page-265-0) 1 [\[ECUC\\_Csm\\_00349\]](#page-265-1)

**Parameter Name Multiplicity ECUC ID**

**Description** Container for configuration of a CSM custom crypto primitive.

**Container Name Multiplicity Scope / Dependency**

**Container Name** CsmCustom **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-259-0"></span>**10.2.34 CsmCustomConfig**

**Container Name** CsmCustomConfig **Parent Container** [CsmCustom](#page-259-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Config** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-260-1"></span>**[ECUC\_Csm\_00344] Definition of EcucEnumerationParamDef CsmCustomAlgo-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

<span id="page-260-0"></span>CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

261 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CUSTOM **Range** –

SET

<span id="page-260-3"></span>**[ECUC\_Csm\_00346] Definition of EcucEnumerationParamDef CsmCustomAlgo-**

<span id="page-260-2"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**rithmFamily** d

**Parameter Name** CsmCustomAlgorithmFamily

**Type** EcucEnumerationParamDef

**Parameter Name** CsmCustomAlgorithmMode

**Type** EcucEnumerationParamDef

**Parent Container** [CsmCustomConfig](#page-259-2)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Parent Container** [CsmCustomConfig](#page-259-2)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**rithmMode** d

<span id="page-261-1"></span>**[ECUC\_Csm\_00348] Definition of EcucEnumerationParamDef CsmCustomAlgo-**

<span id="page-261-0"></span>CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-261-3"></span>**[ECUC\_Csm\_00350] Definition of EcucIntegerParamDef CsmCustomInputMax**

**Description** Size of the input data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

262 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-261-2"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**rithmSecondaryFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Length** d

**Parameter Name** CsmCustomAlgorithmSecondaryFamily

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Description** Determines the algorithm mode used for the crypto service

**Parent Container** [CsmCustomConfig](#page-259-2)

**Type** EcucEnumerationParamDef

**Parameter Name** CsmCustomInputMaxLength

**Parent Container** [CsmCustomConfig](#page-259-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-262-1"></span>**[ECUC\_Csm\_00353] Definition of EcucIntegerParamDef CsmCustomOutputMax**

**Description** Size of the result data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-262-3"></span>**[ECUC\_Csm\_00351] Definition of EcucIntegerParamDef CsmCustomSecondary**

**Description** Size of the input data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

263 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-262-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

<span id="page-262-2"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

**Length** d

**Parameter Name** CsmCustomOutputMaxLength

**Parent Container** [CsmCustomConfig](#page-259-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmCustomConfig](#page-259-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmCustomSecondaryInputMaxLength

**Multiplicity Configuration Class**

**Value Configuration Class**

**InputMaxLength** d

c

c

<span id="page-263-1"></span>**[ECUC\_Csm\_00354] Definition of EcucIntegerParamDef CsmCustomSecondary**

**Description** Size of the result data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-263-2"></span>**Post-build time** –

<span id="page-263-3"></span>**[ECUC\_Csm\_00355] Definition of EcucIntegerParamDef CsmCustomTargetKey**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

264 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-263-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

**Parameter Name** CsmCustomSecondaryOutputMaxLength

**Parent Container** [CsmCustomConfig](#page-259-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**OutputMaxLength** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmCustomTargetKeyMaxLength

**Parent Container** [CsmCustomConfig](#page-259-2) **Description** Size of the Key in bytes

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**MaxLength** d

c

c

<span id="page-264-1"></span>**[ECUC\_Csm\_00352] Definition of EcucIntegerParamDef CsmCustomTertiaryIn-**

**Description** Size of the input data buffer for the synchronous RTE service interface if this primitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

length parameter for buffer size calculation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a customer specific algorithm family custom container

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a customer specific algorithm mode custom container

<span id="page-264-5"></span>**[ECUC\_Csm\_00347] Definition of EcucReferenceDef CsmCustomAlgorithmMode**

<span id="page-264-4"></span>5

265 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type** Reference to CryptoPrimitiveAlgorithmFamilyCustom

<span id="page-264-3"></span>**[ECUC\_Csm\_00345] Definition of EcucReferenceDef CsmCustomAlgorithmFam-**

<span id="page-264-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-264-0"></span>is referenced by a Csm job. It may also be possible that other BSW modules use the

**putMaxLength** d

**Parameter Name** CsmCustomTertiaryInputMaxLength

**Parameter Name** CsmCustomAlgorithmFamilyCustomRef

**Parameter Name** CsmCustomAlgorithmModeCustomRef

**Parent Container** [CsmCustomConfig](#page-259-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CsmCustomConfig](#page-259-2)

**Scope / Dependency** scope: local

**Parent Container** [CsmCustomConfig](#page-259-2)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**CustomRef** d

**Multiplicity Configuration Class**

**Value Configuration Class**

**ilyCustomRef** d

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-265-1"></span>**[ECUC\_Csm\_00349] Definition of EcucReferenceDef CsmCustomAlgorithmSec-**

<span id="page-265-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

266 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Reference to CryptoPrimitiveAlgorithmModeCustom

**Parameter Name** CsmCustomAlgorithmSecondaryFamilyCustomRef

**Type** Reference to CryptoPrimitiveAlgorithmFamilyCustom

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parent Container** [CsmCustomConfig](#page-259-2)

**Scope / Dependency** scope: local

**ondaryFamilyCustomRef** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

CsmJobKeySetValidAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeySetValidAlgorithmSecondaryFamily: EcucEnumerationParamDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+destination

+literal

+literal

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

**Container Name** CsmJobKeySetValid **Parent Container** [CsmPrimitives](#page-173-0)

**Description** Configurations of KeySetValid primitives

+parameter

+parameter

+parameter

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

> CsmJobKeySetValidAlgorithmMode: EcucEnumerationParamDef

CsmJobKeySetValidAlgorithmFamilyCustomRef: EcucReferenceDef

+reference +destination

CsmJobKeySetValidAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

+reference +destination

CsmJobKeySetValidAlgorithmModeCustomRef: EcucReferenceDef

<span id="page-266-1"></span>**Figure 10.30: CsmJobKeySetValid Layout**

**[ECUC\_Csm\_00196] Definition of EcucParamConfContainerDef CsmJobKeySet**

267 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-266-0"></span>**10.2.35 CsmJobKeySetValid**

CsmJobKeySetValid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeySetValidConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

**Valid** d

**Configuration Parameters**

AUTOSAR CP R24-11

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

(from CryptoDrv) CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from CryptoDrv)

container name serves as a symbolic name for the identifier of a

**No Included Parameters**

**Container Name Multiplicity Scope / Dependency**

<span id="page-267-0"></span>**10.2.36 CsmJobKeySetValidConfig**

**Container Name** CsmJobKeySetValidConfig **Parent Container** [CsmJobKeySetValid](#page-266-1)

[CsmJobKeySetValidConfig](#page-267-1) 1 Container for configuration of a CSM key set valid operation. The

**[ECUC\_Csm\_00204] Definition of EcucParamConfContainerDef CsmJobKeySet**

**Description** Container for configuration of a CSM key set valid operation. The container name

<span id="page-267-3"></span>**[ECUC\_Csm\_00328] Definition of EcucEnumerationParamDef CsmJobKeySet**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

<span id="page-267-2"></span>5

268 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmJobKeySetValidAlgorithmFamily](#page-267-2) 1 [\[ECUC\\_Csm\\_00328\]](#page-267-3) [CsmJobKeySetValidAlgorithmMode](#page-268-0) 1 [\[ECUC\\_Csm\\_00329\]](#page-268-1) [CsmJobKeySetValidAlgorithmSecondaryFamily](#page-268-2) 1 [\[ECUC\\_Csm\\_00340\]](#page-268-3) [CsmJobKeySetValidAlgorithmFamilyCustomRef](#page-269-0) 0..1 [\[ECUC\\_Csm\\_00330\]](#page-269-1) [CsmJobKeySetValidAlgorithmModeCustomRef](#page-269-2) 0..1 [\[ECUC\\_Csm\\_00331\]](#page-269-3) [CsmJobKeySetValidAlgorithmSecondaryFamilyCustomRef](#page-270-0) 0..1 [\[ECUC\\_Csm\\_00332\]](#page-270-1)

<span id="page-267-1"></span>serves as a symbolic name for the identifier of a key configuration.

key configuration.

**Included Containers**

**ValidConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ValidAlgorithmFamily** d

**Multiplicity** 1

**Parameter Name** CsmJobKeySetValidAlgorithmFamily

**Parent Container** [CsmJobKeySetValidConfig](#page-267-1)

**Type** EcucEnumerationParamDef

c

c

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-268-1"></span>**[ECUC\_Csm\_00329] Definition of EcucEnumerationParamDef CsmJobKeySet**

<span id="page-268-0"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Parameter Name** CsmJobKeySetValidAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service.

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the secondary algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

<span id="page-268-2"></span>5

269 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-268-3"></span>**[ECUC\_Csm\_00340] Definition of EcucEnumerationParamDef CsmJobKeySet**

CUSTOM **Range** –

**Parameter Name** CsmJobKeySetValidAlgorithmSecondaryFamily

SET

**Parent Container** [CsmJobKeySetValidConfig](#page-267-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**ValidAlgorithmMode** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**ValidAlgorithmSecondaryFamily** d

**Multiplicity** 1

**Parent Container** [CsmJobKeySetValidConfig](#page-267-1)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Value Configuration Class**

c

c

4

<span id="page-269-1"></span>**[ECUC\_Csm\_00330] Definition of EcucReferenceDef CsmJobKeySetValidAlgo-**

<span id="page-269-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeySetValidAlgorithm

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** CsmJobKeySetValidAlgorithmFamilyCustomRef

**Parameter Name** CsmJobKeySetValidAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

270 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmJobKeySetValidConfig](#page-267-1)

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-269-3"></span>**[ECUC\_Csm\_00331] Definition of EcucReferenceDef CsmJobKeySetValidAlgo-**

<span id="page-269-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeySetValidAlgorithm

**Parent Container** [CsmJobKeySetValidConfig](#page-267-1)

**Value Configuration Class**

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

<span id="page-270-1"></span>**[ECUC\_Csm\_00332] Definition of EcucReferenceDef CsmJobKeySetValidAlgo-**

<span id="page-270-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

271 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmJobKeySetValidSecondary

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name** CsmJobKeySetValidAlgorithmSecondaryFamilyCustomRef

**rithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parent Container** [CsmJobKeySetValidConfig](#page-267-1)

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

+destination

+destination

+literal

+literal

+literal

+literal

<span id="page-271-0"></span>**10.2.37 CsmJobKeySetInvalid**

CsmJobKeySetInvalid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeySetInvalidConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

**Invalid** d

**Configuration Parameters**

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

> CsmJobKeySetInvalidAlgorithmMode: EcucEnumerationParamDef

CsmJobKeySetInvalidAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeySetInvalidAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeySetInvalidAlgorithmModeCustomRef: EcucReferenceDef

+reference +destination

<span id="page-271-1"></span>**Figure 10.31: CsmJobKeySetInvalid Layout**

**[ECUC\_Csm\_00333] Definition of EcucParamConfContainerDef CsmJobKeySet**

272 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+reference

**Container Name** CsmJobKeySetInvalid **Parent Container** [CsmPrimitives](#page-173-0)

**Description** Configurations of KeySetInvalid primitives

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

+literal

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CsmJobKeySetInvalidAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeySetInvalidAlgorithmSecondaryFamily: EcucEnumerationParamDef

AUTOSAR CP R24-11

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

(from CryptoDrv) CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from CryptoDrv)

**No Included Parameters**

**Container Name Multiplicity Scope / Dependency**

<span id="page-272-0"></span>**10.2.38 CsmJobKeySetInvalidConfig**

[CsmJobKeySetInvalidAlgorithmSecondaryFamilyCustom](#page-275-0)

**Parameter Name** CsmJobKeySetInvalidAlgorithmFamily

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Parent Container** [CsmJobKeySetInvalidConfig](#page-272-1)

**Type** EcucEnumerationParamDef

**Container Name** CsmJobKeySetInvalidConfig **Parent Container** [CsmJobKeySetInvalid](#page-271-1)

[CsmJobKeySetInvalidConfig](#page-272-1) 1 Container for configuration of a CSM key set invalid operation.

**[ECUC\_Csm\_00334] Definition of EcucParamConfContainerDef CsmJobKeySet**

<span id="page-272-3"></span>**[ECUC\_Csm\_00335] Definition of EcucEnumerationParamDef CsmJobKeySetIn-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_NOT\_SET –

<span id="page-272-2"></span>5

273 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-272-1"></span>0..1 [\[ECUC\\_Csm\\_00338\]](#page-275-1)

**Description** Container for configuration of a CSM key set invalid operation.

**Parameter Name Multiplicity ECUC ID**

[CsmJobKeySetInvalidAlgorithmFamily](#page-272-2) 1 [\[ECUC\\_Csm\\_00335\]](#page-272-3) [CsmJobKeySetInvalidAlgorithmMode](#page-273-0) 1 [\[ECUC\\_Csm\\_00336\]](#page-273-1) [CsmJobKeySetInvalidAlgorithmSecondaryFamily](#page-273-2) 1 [\[ECUC\\_Csm\\_00341\]](#page-273-3) [CsmJobKeySetInvalidAlgorithmFamilyCustomRef](#page-274-0) 0..1 [\[ECUC\\_Csm\\_00337\]](#page-274-1) [CsmJobKeySetInvalidAlgorithmModeCustomRef](#page-274-2) 0..1 [\[ECUC\\_Csm\\_00339\]](#page-274-3)

**Included Containers**

**InvalidConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**validAlgorithmFamily** d

**Multiplicity** 1

[Ref](#page-275-0)

c

c

4

<span id="page-273-1"></span>**[ECUC\_Csm\_00336] Definition of EcucEnumerationParamDef CsmJobKeySetIn-**

<span id="page-273-0"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CsmJobKeySetInvalidAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service.

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the secondary algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

<span id="page-273-2"></span>5

274 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-273-3"></span>**[ECUC\_Csm\_00341] Definition of EcucEnumerationParamDef CsmJobKeySetIn-**

CUSTOM **Range** –

**Parameter Name** CsmJobKeySetInvalidAlgorithmSecondaryFamily

SET

**Parent Container** [CsmJobKeySetInvalidConfig](#page-272-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**validAlgorithmMode** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**validAlgorithmSecondaryFamily** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Parent Container** [CsmJobKeySetInvalidConfig](#page-272-1)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Value Configuration Class**

c

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-274-0"></span>4

<span id="page-274-1"></span>**[ECUC\_Csm\_00337] Definition of EcucReferenceDef CsmJobKeySetInvalidAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeySetInvalidAlgorithm

dependency: This reference shall only be present if CsmJobKeySetInvalidAlgorithm

**Link time** – **Post-build time** –

**Parameter Name** CsmJobKeySetInvalidAlgorithmFamilyCustomRef

**Parameter Name** CsmJobKeySetInvalidAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

275 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmJobKeySetInvalidConfig](#page-272-1)

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-274-3"></span>**[ECUC\_Csm\_00339] Definition of EcucReferenceDef CsmJobKeySetInvalidAlgo-**

<span id="page-274-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [CsmJobKeySetInvalidConfig](#page-272-1)

**Scope / Dependency** scope: local

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-275-1"></span>**[ECUC\_Csm\_00338] Definition of EcucReferenceDef CsmJobKeySetInvalidAlgo-**

<span id="page-275-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

SecondaryFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

276 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmJobKeySetInvalidAlgorithm

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** CsmJobKeySetInvalidAlgorithmSecondaryFamilyCustomRef

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**rithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parent Container** [CsmJobKeySetInvalidConfig](#page-272-1)

<span id="page-276-0"></span>**10.2.39 CsmJobRandomSeed**

CsmJobRandomSeedAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> CsmJobRandomSeedAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobRandomSeedAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobRandomSeedAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10.32: CsmJobRandomSeed Layout**

277 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CsmJobRandomSeedAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CsmJobRandomSeed: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobRandomSeedConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

CRYPTO\_ALGOMODE\_CMAC: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+destination

+destination

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef (from CryptoDrv)

(from CryptoDrv) CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from CryptoDrv)

CsmJobRandomSeedConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobRandomSeedAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef (from CryptoDrv)

> CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef (from CryptoDrv)

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_SM3: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

**Figure 10.33: CsmJobRandomSeedAlgorithmFamily Layout**

278 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CsmJobRandomSeedConfig: EcucParamConfContainerDef

CsmJobRandomSeedAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef (from CryptoDrv)

> CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 10.34: CsmJobRandomSeedAlgorithmSecondaryFamily Layout**

279 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef (from CryptoDrv)

<span id="page-279-1"></span>The container name serves as a symbolic name for the identifier

**[ECUC\_Csm\_00197] Definition of EcucParamConfContainerDef CsmJobRandom**

[CsmJobRandomSeedConfig](#page-279-2) 1 Container for configuration of a CSM Ramdom Seed operation.

**[ECUC\_Csm\_00261] Definition of EcucParamConfContainerDef CsmJobRandom**

**Description** Container for configuration of a CSM random seed operation. The container name

280 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmJobRandomSeedAlgorithmFamily](#page-280-0) 1 [\[ECUC\\_Csm\\_00206\]](#page-280-1) [CsmJobRandomSeedAlgorithmMode](#page-281-0) 1 [\[ECUC\\_Csm\\_00208\]](#page-281-1) [CsmJobRandomSeedAlgorithmSecondaryFamily](#page-281-2) 1 [\[ECUC\\_Csm\\_00210\]](#page-281-3) [CsmJobRandomSeedAlgorithmFamilyCustomRef](#page-282-0) 0..1 [\[ECUC\\_Csm\\_00312\]](#page-282-1) [CsmJobRandomSeedAlgorithmModeCustomRef](#page-283-0) 0..1 [\[ECUC\\_Csm\\_00313\]](#page-283-1)

of a random seed configuration.

<span id="page-279-2"></span>serves as a symbolic name for the identifier of a random seed configuration.

0..1 [\[ECUC\\_Csm\\_00314\]](#page-283-3)

**Seed** d

c

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**SeedConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[Ref](#page-283-2)

c

**Container Name** CsmJobRandomSeed **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-279-0"></span>**10.2.40 CsmJobRandomSeedConfig**

[CsmJobRandomSeedAlgorithmSecondaryFamilyCustom](#page-283-2)

**Container Name** CsmJobRandomSeedConfig **Parent Container** [CsmJobRandomSeed](#page-279-1)

**Description** Configurations of RandomSeed primitives

**Container Name Multiplicity Scope / Dependency**

<span id="page-280-1"></span>**[ECUC\_Csm\_00206] Definition of EcucEnumerationParamDef CsmJobRandom**

**SeedAlgorithmFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Parameter Name** CsmJobRandomSeedAlgorithmFamily

**Description** Determines the algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

RIPEMD160

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES –

CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_DRBG – CRYPTO\_ALGOFAM\_EEA3 – CRYPTO\_ALGOFAM\_FIPS186 –

CRYPTO\_ALGOFAM\_RNG – CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 –

CRYPTO\_ALGOFAM\_SM3 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

281 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-280-0"></span>–

–

–

–

–

–

–

**Parent Container** [CsmJobRandomSeedConfig](#page-279-2)

**Type** EcucEnumerationParamDef

4

<span id="page-281-1"></span>**[ECUC\_Csm\_00208] Definition of EcucEnumerationParamDef CsmJobRandom**

CRYPTO\_ALGOMODE\_CMAC –

CRYPTO\_ALGOMODE\_GMAC – CRYPTO\_ALGOMODE\_HMAC –

**Link time** –

**Post-build time** –

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES –

5

282 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-281-3"></span>**[ECUC\_Csm\_00210] Definition of EcucEnumerationParamDef CsmJobRandom**

CRYPTO\_ALGOMODE\_NOT\_

<span id="page-281-0"></span>–

–

–

–

–

<span id="page-281-2"></span>–

–

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** CsmJobRandomSeedAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ SIPHASH\_2\_4

CRYPTO\_ALGOMODE\_ SIPHASH\_4\_8

CTRDRBG

CUSTOM

SET

**Parameter Name** CsmJobRandomSeedAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

**Parent Container** [CsmJobRandomSeedConfig](#page-279-2)

**Type** EcucEnumerationParamDef

**SeedAlgorithmMode** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SeedAlgorithmSecondaryFamily** d

**Multiplicity** 1

**Parent Container** [CsmJobRandomSeedConfig](#page-279-2)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

c

**Range**

c

**Range**

4

CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 –

**Link time** –

**Post-build time** –

**Parameter Name** CsmJobRandomSeedAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-282-0"></span>5

283 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmJobRandomSeedConfig](#page-279-2)

<span id="page-282-1"></span>**[ECUC\_Csm\_00312] Definition of EcucReferenceDef CsmJobRandomSeedAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

–

–

–

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Post-Build Variant Value** false

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

RIPEMD160

<span id="page-283-0"></span>4

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-283-1"></span>**[ECUC\_Csm\_00313] Definition of EcucReferenceDef CsmJobRandomSeedAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CsmJobRandomSeedAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-283-3"></span>**[ECUC\_Csm\_00314] Definition of EcucReferenceDef CsmJobRandomSeedAlgo-**

<span id="page-283-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

284 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** CsmJobRandomSeedAlgorithmSecondaryFamilyCustomRef

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parent Container** [CsmJobRandomSeedConfig](#page-279-2)

dependency: This reference shall only be present if CsmJobRandomSeedAlgorithm

dependency: This parameter shall only be present if CsmJobRandomSeedAlgorithm

dependency: This parameter shall only be present if CsmJobRandomSeedSecondary

**Scope / Dependency** scope: local

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**rithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CsmJobRandomSeedConfig](#page-279-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-284-0"></span>**10.2.41 CsmJobKeyDerive**

CsmJobKeyDeriveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyDeriveAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyDeriveAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyDeriveAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

+reference +destination

CsmJobKeyDeriveAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10.35: CsmJobKeyDerive Layout**

285 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CsmJobKeyDerive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyDeriveConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_KDFX963: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_CMAC: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef (from CryptoDrv)

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

(from CryptoDrv) CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from CryptoDrv)

CRYPTO\_ALGOFAM\_PBKDF2: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_HKDF: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

CsmJobKeyDeriveConfig: EcucParamConfContainerDef

CsmJobKeyDeriveAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

+parameter

+literal +literal

+literal +literal

**Figure 10.36: CsmJobKeyDeriveAlgorithmSecondaryFamily Layout**

**[ECUC\_Csm\_00198] Definition of EcucParamConfContainerDef CsmJobKeyDe-**

286 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef (from CryptoDrv)

**rive** d

+literal

+literal

+literal

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef (from CryptoDrv)

<span id="page-286-1"></span>container name serves as a symbolic name for the identifier of a

**Container Name** CsmJobKeyDerive **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-286-0"></span>**10.2.42 CsmJobKeyDeriveConfig**

**Container Name** CsmJobKeyDeriveConfig **Parent Container** [CsmJobKeyDerive](#page-286-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**riveConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Configurations of KeyDerive primitives

**Container Name Multiplicity Scope / Dependency**

[CsmJobKeyDeriveConfig](#page-286-2) 1 Container for configuration of a CSM key derive operation. The

**[ECUC\_Csm\_00213] Definition of EcucParamConfContainerDef CsmJobKeyDe-**

**Description** Container for configuration of a CSM key derive operation. The container name serves

287 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmJobKeyDeriveAlgorithmFamily](#page-287-0) 1 [\[ECUC\\_Csm\\_00215\]](#page-287-1) [CsmJobKeyDeriveAlgorithmMode](#page-287-2) 1 [\[ECUC\\_Csm\\_00216\]](#page-287-3) [CsmJobKeyDeriveAlgorithmSecondaryFamily](#page-288-0) 1 [\[ECUC\\_Csm\\_00218\]](#page-288-1) [CsmJobKeyDeriveAlgorithmFamilyCustomRef](#page-289-0) 0..1 [\[ECUC\\_Csm\\_00315\]](#page-289-1) [CsmJobKeyDeriveAlgorithmModeCustomRef](#page-289-2) 0..1 [\[ECUC\\_Csm\\_00316\]](#page-289-3) [CsmJobKeyDeriveAlgorithmSecondaryFamilyCustomRef](#page-289-4) 0..1 [\[ECUC\\_Csm\\_00317\]](#page-289-5)

<span id="page-286-2"></span>as a symbolic name for the identifier of a key derive configuration.

key derive configuration.

<span id="page-287-1"></span>**[ECUC\_Csm\_00215] Definition of EcucEnumerationParamDef CsmJobKeyDerive**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> <span id="page-287-0"></span>CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_HKDF – CRYPTO\_ALGOFAM\_KDFX963 –

> CRYPTO\_ALGOFAM\_PBKDF2 –

**Link time** –

**Post-build time** –

CRYPTO\_ALGOMODE\_CMAC –

CRYPTO\_ALGOMODE\_GMAC – CRYPTO\_ALGOMODE\_HMAC –

**Link time** –

**Post-build time** –

288 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_NOT\_

<span id="page-287-2"></span>–

–

–

–

–

**Pre-compile time** X All Variants

<span id="page-287-3"></span>**[ECUC\_Csm\_00216] Definition of EcucEnumerationParamDef CsmJobKeyDerive**

**Pre-compile time** X All Variants

**AlgorithmFamily** d

**Range**

c

**Range**

c

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**AlgorithmMode** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** CsmJobKeyDeriveAlgorithmFamily

**Parent Container** [CsmJobKeyDeriveConfig](#page-286-2)

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeyDeriveAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_ SIPHASH\_2\_4

CRYPTO\_ALGOMODE\_ SIPHASH\_4\_8

CTRDRBG

CUSTOM

SET

**Parent Container** [CsmJobKeyDeriveConfig](#page-286-2)

**Type** EcucEnumerationParamDef

<span id="page-288-1"></span>**[ECUC\_Csm\_00218] Definition of EcucEnumerationParamDef CsmJobKeyDerive**

<span id="page-288-0"></span>–

–

–

–

<span id="page-288-2"></span>–

–

–

**AlgorithmSecondaryFamily** d

**Multiplicity** 1

**Range**

**Parameter Name** CsmJobKeyDeriveAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Default value** [CRYPTO\\_ALGOFAM\\_NOT\\_SET](#page-288-2)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

RIPEMD160

CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 –

CRYPTO\_ALGOFAM\_SHAKE256 –

**Link time** –

**Post-build time** –

289 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Parent Container** [CsmJobKeyDeriveConfig](#page-286-2)

**Type** EcucEnumerationParamDef

<span id="page-289-1"></span>**[ECUC\_Csm\_00315] Definition of EcucReferenceDef CsmJobKeyDeriveAlgo-**

<span id="page-289-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyDeriveAlgorithmFamily

**Parameter Name** CsmJobKeyDeriveAlgorithmFamilyCustomRef

**Parameter Name** CsmJobKeyDeriveAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Parameter Name** CsmJobKeyDeriveAlgorithmSecondaryFamilyCustomRef

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** – **Scope / Dependency** dependency: This reference shall only be present if CsmJobKeyDeriveAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-289-5"></span>**[ECUC\_Csm\_00317] Definition of EcucReferenceDef CsmJobKeyDeriveAlgo-**

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

<span id="page-289-4"></span>5

290 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parent Container** [CsmJobKeyDeriveConfig](#page-286-2)

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-289-3"></span>**[ECUC\_Csm\_00316] Definition of EcucReferenceDef CsmJobKeyDeriveAlgo-**

<span id="page-289-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [CsmJobKeyDeriveConfig](#page-286-2)

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..1

**rithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Parent Container** [CsmJobKeyDeriveConfig](#page-286-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

291 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmJobKeyDeriveSecondary

<span id="page-291-0"></span>**10.2.43 CsmJobKeyGenerate**

+parameter

+parameter

+reference

+reference

+reference

**erate** d

+parameter

CsmJobKeyGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyGenerateAlgorithmMode: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOMODE\_NOT\_SET

CsmJobKeyGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeyGenerateAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10.37: CsmJobKeyGenerate Layout**

**[ECUC\_Csm\_00199] Definition of EcucParamConfContainerDef CsmJobKeyGen-**

292 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobKeyGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+destination

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

(from CryptoDrv) CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

(from CryptoDrv) CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

(from CryptoDrv)

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef (from CryptoDrv)

<span id="page-292-1"></span>The container name serves as a symbolic name for the identifier

**Container Name** CsmJobKeyGenerate **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-292-0"></span>**10.2.44 CsmJobKeyGenerateConfig**

[CsmJobKeyGenerateAlgorithmSecondaryFamilyCustom](#page-295-0)

**Container Name** CsmJobKeyGenerateConfig **Parent Container** [CsmJobKeyGenerate](#page-292-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**erateConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[Ref](#page-295-0)

c

c

**Description** Configurations of KeyGenerate primitives

**Container Name Multiplicity Scope / Dependency**

[CsmJobKeyGenerateConfig](#page-292-2) 1 Container for configuration of a CSM key generate operation.

**[ECUC\_Csm\_00220] Definition of EcucParamConfContainerDef CsmJobKeyGen-**

**Description** Container for configuration of a CSM key generate operation. The container name

293 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmJobKeyGenerateAlgorithmFamily](#page-293-0) 1 [\[ECUC\\_Csm\\_00222\]](#page-293-1) [CsmJobKeyGenerateAlgorithmMode](#page-293-2) 1 [\[ECUC\\_Csm\\_00223\]](#page-293-3) [CsmJobKeyGenerateAlgorithmSecondaryFamily](#page-294-0) 1 [\[ECUC\\_Csm\\_00225\]](#page-294-1) [CsmJobKeyGenerateAlgorithmFamilyCustomRef](#page-294-2) 0..1 [\[ECUC\\_Csm\\_00318\]](#page-294-3) [CsmJobKeyGenerateAlgorithmModeCustomRef](#page-294-4) 0..1 [\[ECUC\\_Csm\\_00319\]](#page-294-5)

of a key generate configuration.

<span id="page-292-2"></span>serves as a symbolic name for the identifier of a key generate configuration.

0..1 [\[ECUC\\_Csm\\_00320\]](#page-295-1)

<span id="page-293-1"></span>**[ECUC\_Csm\_00222] Definition of EcucEnumerationParamDef CsmJobKeyGen-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> <span id="page-293-0"></span>CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_ECCANSI – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECCSEC – CRYPTO\_ALGOFAM\_ECDH – CRYPTO\_ALGOFAM\_ED25519 –

> CRYPTO\_ALGOFAM\_X25519 –

**Link time** –

**Post-build time** –

<span id="page-293-3"></span>**[ECUC\_Csm\_00223] Definition of EcucEnumerationParamDef CsmJobKeyGen-**

<span id="page-293-2"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**erateAlgorithmFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmJobKeyGenerateAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

<span id="page-293-4"></span>CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

294 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CUSTOM **Range** –

SET

**Default value** [CRYPTO\\_ALGOMODE\\_NOT\\_SET](#page-293-4)

**Parent Container** [CsmJobKeyGenerateConfig](#page-292-2)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**erateAlgorithmMode** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

c

c

**Parameter Name** CsmJobKeyGenerateAlgorithmFamily

**Parent Container** [CsmJobKeyGenerateConfig](#page-292-2)

**Type** EcucEnumerationParamDef

<span id="page-294-1"></span>**[ECUC\_Csm\_00225] Definition of EcucEnumerationParamDef CsmJobKeyGen-**

**erateAlgorithmSecondaryFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Parent Container** [CsmJobKeyGenerateConfig](#page-292-2)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Default value** [CRYPTO\\_ALGOFAM\\_NOT\\_SET](#page-294-6)

**Parameter Name** CsmJobKeyGenerateAlgorithmSecondaryFamily

**Parameter Name** CsmJobKeyGenerateAlgorithmFamilyCustomRef

**Parameter Name** CsmJobKeyGenerateAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Parent Container** [CsmJobKeyGenerateConfig](#page-292-2)

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-294-5"></span>**[ECUC\_Csm\_00319] Definition of EcucReferenceDef CsmJobKeyGenerateAlgo-**

<span id="page-294-4"></span>5

295 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmJobKeyGenerateConfig](#page-292-2)

**Description** Determines the algorithm family used for the crypto service.

<span id="page-294-6"></span><span id="page-294-0"></span>CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

<span id="page-294-3"></span>**[ECUC\_Csm\_00318] Definition of EcucReferenceDef CsmJobKeyGenerateAlgo-**

<span id="page-294-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyGenerateAlgorithm

**Pre-compile time** X All Variants

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyGenerateAlgorithm

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**rithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CsmJobKeyGenerateConfig](#page-292-2)

**Value Configuration Class**

c

c

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-295-1"></span>**[ECUC\_Csm\_00320] Definition of EcucReferenceDef CsmJobKeyGenerateAlgo-**

<span id="page-295-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

296 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmJobKeyGenerateSecondary

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name** CsmJobKeyGenerateAlgorithmSecondaryFamilyCustomRef

<span id="page-296-0"></span>**10.2.45 CsmJobKeyExchangeCalcPubVal**

CsmJobKeyExchangeCalcPubValAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyExchangeCalcPubValAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10.38: CsmJobKeyExchangeCalcPubVal Layout**

297 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+reference +destination

CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyExchangeCalcPubVal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyExchangeCalcPubValConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef (from CryptoDrv)

(from CryptoDrv) CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef (from CryptoDrv)

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

(from CryptoDrv)

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from CryptoDrv)

1 Container for configuration of a CSM JobKeyExchangeCalcPub

identifier of a key configuration.

name serves as a symbolic name for the identifier of a key configuration.

<span id="page-297-2"></span>1 [\[ECUC\\_Csm\\_00231\]](#page-298-5)

0..1 [\[ECUC\\_Csm\\_00321\]](#page-299-1)

0..1 [\[ECUC\\_Csm\\_00322\]](#page-299-3)

0..1 [\[ECUC\\_Csm\\_00323\]](#page-300-1)

<span id="page-297-1"></span>Val. The container name serves as a symbolic name for the

**[ECUC\_Csm\_00200] Definition of EcucParamConfContainerDef CsmJobKeyEx-**

**[ECUC\_Csm\_00226] Definition of EcucParamConfContainerDef CsmJobKeyEx-**

**Description** Container for configuration of a CSM JobKeyExchangeCalcPubVal. The container

298 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**changeCalcPubVal** d

**Configuration Parameters**

**No Included Parameters**

[CsmJobKeyExchangeCalcPubVal](#page-297-2)

**changeCalcPubValConfig** d

[CsmJobKeyExchangeCalcPubValAlgorithmSecondary](#page-298-4)

[CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustom](#page-299-0)

[CsmJobKeyExchangeCalcPubValAlgorithmModeCustom](#page-299-2)

[CsmJobKeyExchangeCalcPubValAlgorithmSecondary](#page-300-0)

**Configuration Parameters**

**Included Parameters**

[Family](#page-298-4)

[Ref](#page-299-0)

[Ref](#page-299-2)

c

[FamilyCustomRef](#page-300-0)

**No Included Containers**

**Included Containers**

[Config](#page-297-2)

c

**Container Name** CsmJobKeyExchangeCalcPubVal

**Description** Configurations of KeyExchangeCalcPubVal primitives

**Container Name Multiplicity Scope / Dependency**

<span id="page-297-0"></span>**10.2.46 CsmJobKeyExchangeCalcPubValConfig**

**Container Name** CsmJobKeyExchangeCalcPubValConfig **Parent Container** [CsmJobKeyExchangeCalcPubVal](#page-297-1)

**Parameter Name Multiplicity ECUC ID**

[CsmJobKeyExchangeCalcPubValAlgorithmFamily](#page-298-0) 1 [\[ECUC\\_Csm\\_00227\]](#page-298-1) [CsmJobKeyExchangeCalcPubValAlgorithmMode](#page-298-2) 1 [\[ECUC\\_Csm\\_00229\]](#page-298-3)

**Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-298-1"></span>**[ECUC\_Csm\_00227] Definition of EcucEnumerationParamDef CsmJobKeyEx-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> <span id="page-298-0"></span>CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_DH – CRYPTO\_ALGOFAM\_ECDH –

> CRYPTO\_ALGOFAM\_RSA –

**Link time** –

**Post-build time** –

<span id="page-298-3"></span>**[ECUC\_Csm\_00229] Definition of EcucEnumerationParamDef CsmJobKeyEx-**

<span id="page-298-2"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**changeCalcPubValAlgorithmFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**changeCalcPubValAlgorithmMode** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Range**

c

c

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmFamily

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmMode

CUSTOM **Range** –

SET

**changeCalcPubValAlgorithmSecondaryFamily** d

**Parent Container** [CsmJobKeyExchangeCalcPubValConfig](#page-297-2)

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

<span id="page-298-5"></span>**[ECUC\_Csm\_00231] Definition of EcucEnumerationParamDef CsmJobKeyEx-**

<span id="page-298-4"></span>5

299 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmJobKeyExchangeCalcPubValConfig](#page-297-2)

**Type** EcucEnumerationParamDef

**Parent Container** [CsmJobKeyExchangeCalcPubValConfig](#page-297-2)

**Type** EcucEnumerationParamDef

4

CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_ECCANSI – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECCSEC – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_X25519 –

**Link time** –

**Post-build time** –

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parent Container** [CsmJobKeyExchangeCalcPubValConfig](#page-297-2)

<span id="page-299-1"></span>**[ECUC\_Csm\_00321] Definition of EcucReferenceDef CsmJobKeyExchangeCalc**

<span id="page-299-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-299-3"></span>**[ECUC\_Csm\_00322] Definition of EcucReferenceDef CsmJobKeyExchangeCalc**

<span id="page-299-2"></span>5

300 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmModeCustomRef

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Parent Container** [CsmJobKeyExchangeCalcPubValConfig](#page-297-2)

dependency: This reference shall only be present if CsmJobKeyExchangeCalcPubVal

**Pre-compile time** X All Variants

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**PubValAlgorithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**PubValAlgorithmModeCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Range**

c

c

**Type** EcucEnumerationParamDef

4

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-300-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-300-1"></span>**[ECUC\_Csm\_00323] Definition of EcucReferenceDef CsmJobKeyExchangeCalc**

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamilyCustomRef

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

301 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This parameter shall only be present if CsmJobKeyExchangeCalcPubVal

dependency: This reference shall only be present if CsmJobKeyExchangeCalcPubVal

SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**PubValAlgorithmSecondaryFamilyCustomRef** d

**Parent Container** [CsmJobKeyExchangeCalcPubValConfig](#page-297-2)

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

<span id="page-301-0"></span>**10.2.47 CsmJobKeyExchangeCalcSecret**

CsmJobKeyExchangeCalcSecretAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyExchangeCalcSecretAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10.39: CsmJobKeyExchangeCalcSecret Layout**

302 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyExchangeCalcSecret: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyExchangeCalcSecretConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

(from CryptoDrv) CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef (from CryptoDrv)

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

(from CryptoDrv)

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

+literal

+literal

(from CryptoDrv)

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef (from CryptoDrv)

**[ECUC\_Csm\_00201] Definition of EcucParamConfContainerDef CsmJobKeyEx-**

**[ECUC\_Csm\_00234] Definition of EcucParamConfContainerDef CsmJobKeyEx-**

**Description** Container for configuration of a CSM JobKeyExchangeCalcSecret. The container

303 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

1 Container for configuration of a CSM JobKeyExchangeCalc

<span id="page-302-2"></span>name serves as a symbolic name for the identifier of a JobKeyExchangeCalcSecret

1 [\[ECUC\\_Csm\\_00239\]](#page-303-5)

0..1 [\[ECUC\\_Csm\\_00324\]](#page-304-1)

0..1 [\[ECUC\\_Csm\\_00325\]](#page-304-3)

0..1 [\[ECUC\\_Csm\\_00326\]](#page-305-3)

<span id="page-302-1"></span>Secret. The container name serves as a symbolic name for the identifier of a JobKeyExchangeCalcSecret configuration.

**changeCalcSecret** d

**Configuration Parameters**

**No Included Parameters**

[CsmJobKeyExchangeCalcSecret](#page-302-2)

**changeCalcSecretConfig** d

[CsmJobKeyExchangeCalcSecretAlgorithmSecondary](#page-303-4)

[CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustom](#page-304-0)

[CsmJobKeyExchangeCalcSecretAlgorithmModeCustom](#page-304-2)

[CsmJobKeyExchangeCalcSecretAlgorithmSecondary](#page-305-2)

**Configuration Parameters**

**Included Parameters**

[Family](#page-303-4)

[Ref](#page-304-0)

[Ref](#page-304-2)

c

[FamilyCustomRef](#page-305-2)

**No Included Containers**

**Included Containers**

[Config](#page-302-2)

c

**Container Name** CsmJobKeyExchangeCalcSecret

**Description** Configurations of KeyExchangeCalcSecret primitives

**Container Name Multiplicity Scope / Dependency**

<span id="page-302-0"></span>**10.2.48 CsmJobKeyExchangeCalcSecretConfig**

**Container Name** CsmJobKeyExchangeCalcSecretConfig **Parent Container** [CsmJobKeyExchangeCalcSecret](#page-302-1)

configuration.

**Parameter Name Multiplicity ECUC ID**

[CsmJobKeyExchangeCalcSecretAlgorithmFamily](#page-303-0) 1 [\[ECUC\\_Csm\\_00235\]](#page-303-1) [CsmJobKeyExchangeCalcSecretAlgorithmMode](#page-303-2) 1 [\[ECUC\\_Csm\\_00237\]](#page-303-3)

**Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-303-1"></span>**[ECUC\_Csm\_00235] Definition of EcucEnumerationParamDef CsmJobKeyEx-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> <span id="page-303-0"></span>CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_DH – CRYPTO\_ALGOFAM\_ECDH –

> CRYPTO\_ALGOFAM\_RSA –

**Link time** –

**Post-build time** –

<span id="page-303-3"></span>**[ECUC\_Csm\_00237] Definition of EcucEnumerationParamDef CsmJobKeyEx-**

<span id="page-303-2"></span>–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**changeCalcSecretAlgorithmFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**changeCalcSecretAlgorithmMode** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Range**

c

c

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmFamily

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmMode

CUSTOM **Range** –

SET

**changeCalcSecretAlgorithmSecondaryFamily** d

**Parent Container** [CsmJobKeyExchangeCalcSecretConfig](#page-302-2)

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

CRYPTO\_ALGOMODE\_NOT\_

**Link time** –

**Post-build time** –

<span id="page-303-5"></span>**[ECUC\_Csm\_00239] Definition of EcucEnumerationParamDef CsmJobKeyEx-**

<span id="page-303-4"></span>5

304 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmJobKeyExchangeCalcSecretConfig](#page-302-2)

**Type** EcucEnumerationParamDef

**Parent Container** [CsmJobKeyExchangeCalcSecretConfig](#page-302-2)

**Type** EcucEnumerationParamDef

4

CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_ECCANSI – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECCSEC – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_X25519 –

**Link time** –

**Post-build time** –

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parent Container** [CsmJobKeyExchangeCalcSecretConfig](#page-302-2)

<span id="page-304-1"></span>**[ECUC\_Csm\_00324] Definition of EcucReferenceDef CsmJobKeyExchangeCalc**

<span id="page-304-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-304-3"></span>**[ECUC\_Csm\_00325] Definition of EcucReferenceDef CsmJobKeyExchangeCalc**

<span id="page-304-2"></span>5

305 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmModeCustomRef

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Parent Container** [CsmJobKeyExchangeCalcSecretConfig](#page-302-2)

dependency: This reference shall only be present if CsmJobKeyExchangeCalcSecret

**Pre-compile time** X All Variants

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SecretAlgorithmFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**SecretAlgorithmModeCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Range**

c

c

**Type** EcucEnumerationParamDef

4

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-305-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-305-1"></span>**Figure 10.40: CsmCallbacks Layout**

**[ECUC\_Csm\_00008] Definition of EcucParamConfContainerDef CsmCallbacks** d

306 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+subContainer +parameter

<span id="page-305-3"></span>**[ECUC\_Csm\_00326] Definition of EcucReferenceDef CsmJobKeyExchangeCalc**

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamilyCustomRef

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: This reference shall only be present if CsmJobKeyExchangeCalcSecret

dependency: This reference shall only be present if CsmJobKeyExchangeCalcSecret

CsmCallbackFunc: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Scope / Dependency** scope: local

CsmCallbacks: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** CsmCallbacks

**Description** Container for callback function configurations

**Parent Container** [Csm](#page-148-1)

**Configuration Parameters**

**Multiplicity Configuration Class**

<span id="page-305-0"></span>**10.2.49 CsmCallbacks**

**Value Configuration Class**

**SecretAlgorithmSecondaryFamilyCustomRef** d

**Parent Container** [CsmJobKeyExchangeCalcSecretConfig](#page-302-2)

**No Included Parameters**

<span id="page-306-0"></span>**10.2.50 CsmCallback**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** CsmCallback **Parent Container** [CsmCallbacks](#page-305-1)

**Parameter Name** CsmCallbackFunc **Parent Container** [CsmCallback](#page-306-1)

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Container Name Multiplicity Scope / Dependency**

**Description** Container for configuration of a callback function

**Parameter Name Multiplicity ECUC ID**

[CsmCallbackFunc](#page-306-2) 1 [\[ECUC\\_Csm\\_00110\]](#page-306-3)

[CsmCallback](#page-306-1) 0..\* Container for configuration of a callback function

**[ECUC\_Csm\_00109] Definition of EcucParamConfContainerDef CsmCallback** d

**Link time** –

**Post-build time** –

<span id="page-306-3"></span>**[ECUC\_Csm\_00110] Definition of EcucFunctionNameDef CsmCallbackFunc** d

**Description** Callback function to be called if an asynchronous operation has finished. The

**Link time** –

**Post-build time** –

5

307 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-306-2"></span>corresponding job has to be configured to be processed asynchronously.

**Pre-compile time** X All Variants

<span id="page-306-1"></span>**Pre-compile time** X All Variants

**Included Containers**

c

4

308 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

c

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

(from CryptoDrv)

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_AESKEYWRAP: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+destination

+destination

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from CryptoDrv)

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from CryptoDrv)

<span id="page-308-0"></span>**10.2.51 CsmJobKeyWrap**

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmJobKeyWrap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyWrapAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyWrapAlgorithmKeyLength: EcucIntegerParamDef

CsmJobKeyWrapAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyWrapAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyWrapAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyWrapAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10.41: CsmJobKeyWrap Layout**

**[ECUC\_Csm\_00356] Definition of EcucParamConfContainerDef CsmJobKey**

309 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobKeyWrapAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+reference

CsmJobKeyWrapConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

**Wrap** d

+subContainer

<span id="page-309-1"></span>container name serves as a symbolic name for the identifier of a

**Container Name** CsmJobKeyWrap **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-309-0"></span>**10.2.52 CsmJobKeyWrapConfig**

**Container Name** CsmJobKeyWrapConfig **Parent Container** [CsmJobKeyWrap](#page-309-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**WrapConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Configurations of KeyWrap primitives

**Container Name Multiplicity Scope / Dependency**

[CsmJobKeyWrapConfig](#page-309-2) 1 Container for configuration of a CSM key wrap operation. The

**[ECUC\_Csm\_00358] Definition of EcucParamConfContainerDef CsmJobKey**

**Description** Container for configuration of a CSM key wrap operation. The container name serves

310 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmJobKeyWrapAlgorithmFamily](#page-310-0) 1 [\[ECUC\\_Csm\\_00359\]](#page-310-1) [CsmJobKeyWrapAlgorithmKeyLength](#page-310-2) 1 [\[ECUC\\_Csm\\_00360\]](#page-310-3) [CsmJobKeyWrapAlgorithmMode](#page-310-4) 1 [\[ECUC\\_Csm\\_00361\]](#page-310-5) [CsmJobKeyWrapAlgorithmSecondaryFamily](#page-311-0) 1 [\[ECUC\\_Csm\\_00362\]](#page-311-1) [CsmJobKeyWrapAlgorithmFamilyCustomRef](#page-311-2) 0..1 [\[ECUC\\_Csm\\_00363\]](#page-311-3) [CsmJobKeyWrapAlgorithmModeCustomRef](#page-312-0) 0..1 [\[ECUC\\_Csm\\_00365\]](#page-312-1) [CsmJobKeyWrapAlgorithmSecondaryFamilyCustomRef](#page-312-2) 0..1 [\[ECUC\\_Csm\\_00364\]](#page-312-3)

<span id="page-309-2"></span>as a symbolic name for the identifier of a key wrap configuration.

key wrap configuration.

<span id="page-310-1"></span>**[ECUC\_Csm\_00359] Definition of EcucEnumerationParamDef CsmJobKeyWrap**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

<span id="page-310-0"></span>CRYPTO\_ALGOFAM\_CUSTOM –

**Link time** –

<span id="page-310-2"></span>**Post-build time** –

<span id="page-310-3"></span>**[ECUC\_Csm\_00360] Definition of EcucIntegerParamDef CsmJobKeyWrapAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-310-5"></span>**[ECUC\_Csm\_00361] Definition of EcucEnumerationParamDef CsmJobKeyWrap**

<span id="page-310-4"></span>5

311 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**AlgorithmFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**rithmKeyLength** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmJobKeyWrapAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service.

**Parent Container** [CsmJobKeyWrapConfig](#page-309-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**AlgorithmMode** d

c

c

**Parameter Name** CsmJobKeyWrapAlgorithmFamily

**Parent Container** [CsmJobKeyWrapConfig](#page-309-2)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_ALGOFAM\_AES –

**Parameter Name** CsmJobKeyWrapAlgorithmKeyLength

**Description** Size of the key encryption key in bytes

**Parent Container** [CsmJobKeyWrapConfig](#page-309-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

4

**Pre-compile time** X All Variants

<span id="page-311-0"></span>–

CRYPTO\_ALGOMODE\_ AESKEYWRAP

CRYPTO\_ALGOMODE\_

**Link time** –

**Post-build time** –

CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

<span id="page-311-3"></span>**[ECUC\_Csm\_00363] Definition of EcucReferenceDef CsmJobKeyWrapAlgorithm**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-311-1"></span>**[ECUC\_Csm\_00362] Definition of EcucEnumerationParamDef CsmJobKeyWrap**

**Multiplicity** 1

**Post-Build Variant Value** false

**AlgorithmSecondaryFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**FamilyCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Type** EcucEnumerationParamDef

**Range** –

CUSTOM

**Parameter Name** CsmJobKeyWrapAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

**Parent Container** [CsmJobKeyWrapConfig](#page-309-2)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Parameter Name** CsmJobKeyWrapAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-311-2"></span>5

312 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmJobKeyWrapConfig](#page-309-2)

<span id="page-312-0"></span>4

<span id="page-312-1"></span>**[ECUC\_Csm\_00365] Definition of EcucReferenceDef CsmJobKeyWrapAlgorithm**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

is set to CRYPTO\_ALGOFAM\_CUSTOM.

dependency: This reference shall only be present if CsmJobKeyWrapAlgorithmFamily

dependency: This reference shall only be present if CsmJobKeyWrapAlgorithmMode is

**Scope / Dependency** scope: local

**Parameter Name** CsmJobKeyWrapAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

set to CRYPTO\_ALGOMODE\_CUSTOM.

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name** CsmJobKeyWrapAlgorithmSecondaryFamilyCustomRef

<span id="page-312-3"></span>**[ECUC\_Csm\_00364] Definition of EcucReferenceDef CsmJobKeyWrapAlgorithm**

<span id="page-312-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

313 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmJobKeyWrapSecondary

**Parent Container** [CsmJobKeyWrapConfig](#page-309-2)

c

c

c

**ModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**SecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CsmJobKeyWrapConfig](#page-309-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

(from CryptoDrv)

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef (from CryptoDrv)

CRYPTO\_ALGOMODE\_AESKEYWRAP: EcucEnumerationLiteralDef (from CryptoDrv) CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef (from CryptoDrv)

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from CryptoDrv)

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+destination

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from CryptoDrv)

<span id="page-313-0"></span>**10.2.53 CsmJobKeyUnwrap**

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmJobKeyUnwrap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyUnwrapConfig: EcucParamConfContainerDef lowerMultiplicity = 1

+subContainer

**wrap** d

+subContainer

upperMultiplicity = 1 CsmJobKeyUnwrapAlgorithmSecondaryFamily:

+parameter

+parameter

EcucEnumerationParamDef

CsmJobKeyUnwrapAlgorithmKeyLength: EcucIntegerParamDef

CsmJobKeyUnwrapAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyUnwrapAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyUnwrapAlgorithmModeCustomRef: EcucReferenceDef

CsmJobKeyUnwrapAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

**Figure 10.42: CsmJobKeyUnwrap Layout**

**[ECUC\_Csm\_00357] Definition of EcucParamConfContainerDef CsmJobKeyUn-**

314 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CsmJobKeyUnwrapAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+reference

+reference

+reference

<span id="page-314-1"></span>container name serves as a symbolic name for the identifier of a

**Container Name** CsmJobKeyUnwrap **Parent Container** [CsmPrimitives](#page-173-0)

<span id="page-314-0"></span>**10.2.54 CsmJobKeyUnwrapConfig**

**Container Name** CsmJobKeyUnwrapConfig **Parent Container** [CsmJobKeyUnwrap](#page-314-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**wrapConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Configurations of KeyUnWrap primitives

**Container Name Multiplicity Scope / Dependency**

[CsmJobKeyUnwrapConfig](#page-314-2) 1 Container for configuration of a CSM key unwrap operation. The

**[ECUC\_Csm\_00367] Definition of EcucParamConfContainerDef CsmJobKeyUn-**

**Description** Container for configuration of a CSM key unwrap operation. The container name

315 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name Multiplicity ECUC ID**

[CsmJobKeyUnwrapAlgorithmFamily](#page-315-0) 1 [\[ECUC\\_Csm\\_00370\]](#page-315-1) [CsmJobKeyUnwrapAlgorithmKeyLength](#page-315-2) 1 [\[ECUC\\_Csm\\_00371\]](#page-315-3) [CsmJobKeyUnwrapAlgorithmMode](#page-315-4) 1 [\[ECUC\\_Csm\\_00372\]](#page-315-5) [CsmJobKeyUnwrapAlgorithmSecondaryFamily](#page-316-0) 1 [\[ECUC\\_Csm\\_00369\]](#page-316-1) [CsmJobKeyUnwrapAlgorithmFamilyCustomRef](#page-316-2) 0..1 [\[ECUC\\_Csm\\_00373\]](#page-316-3) [CsmJobKeyUnwrapAlgorithmModeCustomRef](#page-317-0) 0..1 [\[ECUC\\_Csm\\_00375\]](#page-317-1) [CsmJobKeyUnwrapAlgorithmSecondaryFamilyCustomRef](#page-317-2) 0..1 [\[ECUC\\_Csm\\_00374\]](#page-317-3)

key unwrap configuration.

<span id="page-314-2"></span>serves as a symbolic name for the identifier of a key unwrap configuration.

<span id="page-315-1"></span>**[ECUC\_Csm\_00370] Definition of EcucEnumerationParamDef CsmJobKeyUn-**

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

<span id="page-315-0"></span>CRYPTO\_ALGOFAM\_CUSTOM –

**Link time** –

<span id="page-315-2"></span>**Post-build time** –

<span id="page-315-3"></span>**[ECUC\_Csm\_00371] Definition of EcucIntegerParamDef CsmJobKeyUnwrapAl-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-315-5"></span>**[ECUC\_Csm\_00372] Definition of EcucEnumerationParamDef CsmJobKeyUn-**

<span id="page-315-4"></span>5

316 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**wrapAlgorithmFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**gorithmKeyLength** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**wrapAlgorithmMode** d

c

c

**Parameter Name** CsmJobKeyUnwrapAlgorithmFamily

**Range** CRYPTO\_ALGOFAM\_AES –

**Parameter Name** CsmJobKeyUnwrapAlgorithmKeyLength

**Description** Size of the key encryption key in bytes

**Parameter Name** CsmJobKeyUnwrapAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service.

**Parent Container** [CsmJobKeyUnwrapConfig](#page-314-2)

**Parent Container** [CsmJobKeyUnwrapConfig](#page-314-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parent Container** [CsmJobKeyUnwrapConfig](#page-314-2)

**Type** EcucEnumerationParamDef

4

**Pre-compile time** X All Variants

<span id="page-316-0"></span>–

CRYPTO\_ALGOMODE\_ AESKEYWRAP

CRYPTO\_ALGOMODE\_

**Link time** –

**Post-build time** –

CRYPTO\_ALGOFAM\_NOT\_SET –

**Link time** –

**Post-build time** –

<span id="page-316-3"></span>**[ECUC\_Csm\_00373] Definition of EcucReferenceDef CsmJobKeyUnwrapAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-316-1"></span>**[ECUC\_Csm\_00369] Definition of EcucEnumerationParamDef CsmJobKeyUn-**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**wrapAlgorithmSecondaryFamily** d

**Multiplicity** 1

**Post-Build Variant Value** false

**rithmFamilyCustomRef** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [CsmJobKeyUnwrapConfig](#page-314-2)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_ALGOFAM\_CUSTOM –

**Parameter Name** CsmJobKeyUnwrapAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-316-2"></span>5

317 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** [CsmJobKeyUnwrapConfig](#page-314-2)

**Value Configuration Class**

c

c

**Type** EcucEnumerationParamDef

**Range** –

CUSTOM

**Parameter Name** CsmJobKeyUnwrapAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

<span id="page-317-0"></span>4

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

<span id="page-317-1"></span>**[ECUC\_Csm\_00375] Definition of EcucReferenceDef CsmJobKeyUnwrapAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyUnwrapAlgorithmMode

**Parameter Name** CsmJobKeyUnwrapAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

is set to CRYPTO\_ALGOMODE\_CUSTOM.

<span id="page-317-3"></span>**[ECUC\_Csm\_00374] Definition of EcucReferenceDef CsmJobKeyUnwrapAlgo-**

<span id="page-317-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

318 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmJobKeyUnwrapSecondary

**Description** Reference to a customer specific algorithm family container in the Crypto Driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name** CsmJobKeyUnwrapAlgorithmSecondaryFamilyCustomRef

**Parent Container** [CsmJobKeyUnwrapConfig](#page-314-2)

dependency: This reference shall only be present if CsmJobKeyUnwrapAlgorithm

**Scope / Dependency** scope: local

**rithmModeCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**rithmSecondaryFamilyCustomRef** d

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CsmJobKeyUnwrapConfig](#page-314-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-318-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[6\]](#page-12-8).

319 of 319 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager