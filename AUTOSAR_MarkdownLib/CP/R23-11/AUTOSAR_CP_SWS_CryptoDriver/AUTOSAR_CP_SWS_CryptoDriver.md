**Document Title** Specification of Crypto Driver

**Document Change History**

• Editorial Changes

related API

SHE-Keys

• Add support for KeyWrap / KeyUnwrap

• Clarification on handling the Key state during Crypto\_KeyElementSet API

• Add support for custom service and

• Clarification of Sync/Async for APIs

• Clarification about key state after Crypto\_KeyElementSet() API.

• Clarification of key format description for

• Input and Output be optional for AEAD encrypt and decrypt in update mode

• Minor corrections and editorial changes.

• Support to save and restore workspace.

• Add function to get and invalidate the

• Harmonize and extend crypto config

• Consistent custom configuration for CryptoAlgorithmFamily and Mode.

• Key element handling in NVM.

overall key status.

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Document Identification No** 807

• Minor corrections and editorial changes.

• Cleanup of return code and DET error

• Clarifcation on Read/Write access for

• Remove certificate support functions

• Changed Document Status from Final to

• Align return values of interface functions

• Support source and destination buffers for crypto operations located in crypto

• Support key management operation in

• minor corrections, clarifications and editorial changes; For details please refer to the ChangeDocumentation

• Remove virtual key references

• Remove secure counter

asynchronous mode

• Initial Release

2 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

• Rollout of 'Runtime Errors'

• Default RNG configuration for

CryptoDriver Objects

key element

published

driver

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[7.1 Pre-Configuration](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 CryptoPrimitive configuration](#page-14-0) . . . . . . . . . . . . . . . . . . 15 [7.1.2 Cryptographic capabilities](#page-15-0) . . . . . . . . . . . . . . . . . . . . 16 [7.1.3 Available Keys](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 General Behavior](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Normal Operation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Functional Requirements](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [7.2.2.1 Synchronous Job Processing](#page-20-1) . . . . . . . . . . . . . 21 [7.2.2.2 Asynchronous Job Processing](#page-21-0) . . . . . . . . . . . . 22 [7.2.3 Design Notes](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.3.1 Priority-dependent Job Queue](#page-21-2) . . . . . . . . . . . . . 22 [7.2.4 Key Management](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.5 Key Formats](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.5.1 Definition of RSA Key Material](#page-26-0) . . . . . . . . . . . . 27 [7.2.5.2 Definition of ECC Key Material](#page-28-0) . . . . . . . . . . . . 29 [7.2.5.3 Definition of SHE key material](#page-29-0) . . . . . . . . . . . . . 30 [7.2.6 Key Storage in NVM](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.2.6.1 Writing keys to NVM](#page-30-1) . . . . . . . . . . . . . . . . . . 31 [7.2.6.2 Reading Keys from NVM](#page-32-0) . . . . . . . . . . . . . . . . 33 [7.2.7 Crypto Profiles](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.2.7.1 Overview of custom service and function profiles](#page-33-1) . . 34

[7.2.7.2 Custom service and function profile 1 \(KeyM and cer-](#page-34-0)

[7.3 Error Classification](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.3.1 Development Errors](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38

4 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[tificate management\)](#page-34-0) . . . . . . . . . . . . . . . . . . 35

[2.1 Glossary of Terms](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code File Structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.3.2 Runtime Errors](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.3.3 Transient Faults](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.3.4 Production Errors](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.3.5 Extended Production Errors](#page-38-2) . . . . . . . . . . . . . . . . . . . 39 [7.4 Error detection](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.5 Security Events](#page-38-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[8 API specification](#page-39-0) 40

[9 Sequence diagrams](#page-73-0) 74

[10 Configuration specification](#page-74-0) 75

5 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[10.1 How to read this chapter](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.2 Containers and configuration parameters](#page-74-2) . . . . . . . . . . . . . . . . . 75 [10.2.1 Crypto](#page-74-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[8.1 Imported types](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2 Type definitions](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.1 Extension to Std\\_ReturnType](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [8.2.2 Crypto\\_ConfigType](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3 Function definitions](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1 General API](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1.1 Crypto\\_Init](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1.2 Crypto\\_GetVersionInfo](#page-42-0) . . . . . . . . . . . . . . . . . 43 [8.3.2 Job Processing Interface](#page-42-1) . . . . . . . . . . . . . . . . . . . . 43 [8.3.2.1 Crypto\\_ProcessJob](#page-42-2) . . . . . . . . . . . . . . . . . . 43 [8.3.3 Job Cancellation Interface](#page-49-0) . . . . . . . . . . . . . . . . . . . 50 [8.3.3.1 Crypto\\_CancelJob](#page-49-1) . . . . . . . . . . . . . . . . . . . 50 [8.3.4 Key Management Interface](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [8.3.4.1 Key Setting Interface](#page-51-0) . . . . . . . . . . . . . . . . . . 52 [8.3.4.2 Key Extraction Interface](#page-53-0) . . . . . . . . . . . . . . . . 54 [8.3.4.3 Key Status Interface](#page-55-0) . . . . . . . . . . . . . . . . . . 56 [8.3.4.4 Key Copying Interface](#page-56-0) . . . . . . . . . . . . . . . . . 57 [8.3.4.5 Key Generation Interface](#page-62-0) . . . . . . . . . . . . . . . 63 [8.3.4.6 Key Derivation Interface](#page-63-0) . . . . . . . . . . . . . . . . 64 [8.3.4.7 Key Exchange Interface](#page-65-0) . . . . . . . . . . . . . . . . 66 [8.3.5 Custom Service Interface](#page-67-0) . . . . . . . . . . . . . . . . . . . . 68 [8.4 Callback notifications](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.1 Crypto\\_NvBlock\\_Init\\_<NvBlock>](#page-69-1) . . . . . . . . . . . . . . . . 70 [8.4.2 Crypto\\_NvBlock\\_ReadFrom\\_<NvBlock>](#page-69-2) . . . . . . . . . . . 70 [8.4.3 Crypto\\_NvBlock\\_WriteTo\\_<NvBlock>](#page-70-0) . . . . . . . . . . . . . 71 [8.4.4 Crypto\\_NvBlock\\_Callback\\_<NvBlock>](#page-70-1) . . . . . . . . . . . . . 71 [8.5 Scheduled functions](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.5.1 Crypto\\_MainFunction](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . 72 [8.6 Expected interfaces](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.6.1 Interfaces to Standard Software Modules](#page-71-3) . . . . . . . . . . . 72 [8.6.2 Mandatory interfaces](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [8.6.3 Optional interfaces](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . 73

[10.2.2 CryptoGeneral](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.2.3 CryptoDriverObjects](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . 79 [10.2.4 CryptoDriverObject](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . 80 [10.2.5 CryptoKeys](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.2.6 CryptoKey](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.2.7 CryptoKeyElements](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . 85 [10.2.8 CryptoKeyElement](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.9 CryptoKeyTypes](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.2.10 CryptoKeyType](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.11 CryptoPrimitives](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.12 CryptoPrimitive](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.2.13 CryptoPrimitiveAlgorithmFamilyCustom](#page-101-0) . . . . . . . . . . . . 102 [10.2.14 CryptoPrimitiveAlgorithmModeCustom](#page-101-1) . . . . . . . . . . . . 102 [10.2.15 CryptoNvStorage](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . 107 [10.2.16 CryptoNvBlock](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [10.3 Published Information](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 109

6 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-6-0"></span>**1 Introduction and functional overview**

that is only abstracting the features supported by the hardware.

Basic Software module Crypto Driver.

an interface to the applications.

This specification specifies the functionality, API and the configuration of the AUTOSAR

The Crypto Drivers are located in the Microcontroller Abstraction Layer, which is below the Crypto Hardware Abstraction Layer (Crypto Interface [\[1\]](#page-9-3)) and the upper service layer (Crypto Service Manager [\[2\]](#page-9-4)). The Crypto Driver is a driver for a specific device,

The Crypto Drivers allow defining of different Crypto Driver Objects (i.e. AES accelerator, SW component, etc), which shall be used for concurrent requests in different buffers. For each hardware object a priority-dependent job processing shall be supported. A crypto software solution (i.e. software-based CDD) can define interfaces identical to the Crypto Drivers for interacting with the upper layers, which shall provide

7 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

CRYIF Crypto Interface CRYPTO Crypto Driver DET Default Error Tracer HSM Hardware Security Module

HW Hardware

SW Software

CDD Complex Device Driver CSM Crypto Service Manager

SHE Security Hardware Extension

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-8-0"></span>**2.1 Glossary of Terms**

**Term: Description:**

Crypto Driver Object A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can

Random Number Generator (see [\[SWS\\_Crypto\\_00225\]](#page-18-1)).

In the Crypto Driver, the key references a specific key type.

The key types are typically pre-configured by the vendor of the Crypto Driver. Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES

> It can also be used to configure the behaviour of the key management functions. Key elements from different keys have different memory area (both NV and RAM area).

previous requests of the same job and primitive. UPDATE Operation mode indicates, that the crypto primitive expects input data.

crypto primitive can finalize the calculations.

Priority The priority of a job defines the importance of it. The higher the priority (as well in value), the more

**Table 2.2: Glossary of terms used in the scope of this Document**

9 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Service A 'Service' shall be understood as defined in the TR\_Glossary document: A service is a type of

between the provider of the capability and the potential clients.

Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithmfamily' (e.g. AES, MD5, RSA, ...), and a 'algorithmmode' (e.g.

An operation of a crypto primitive declares what part of the crypto primitive shall be performed.

START Operation mode indicates a new request of a crypto primitive, and it shall cancel all

FINISH Operation mode indicates, that after this part all data are fed completely and the

It is also possible to perform more than one operation at once by concatenating the corresponding

immediate the job will be executed. The priority of a cryptographic job is part of the configuration.

operation that has a published specification of interface and behavior, involving a contract

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific

Job A 'Job' is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive and a

Crypto Primitive 'Primitive' is an instance of a configured cryptographic algorithm realized in a Crypto Driver

There are three different operation modes:

bits of the operation mode argument.

Driver are independent of each other.

performed at the same time).

Key A Key can be referenced by a job in the Csm.

encryption.

Key Type A key type consists of references to key elements.

Crypto Driver Object.

reference channel.

ECB, CBC, ...).

Operation

offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive can be

The only exception of independency between Crypto Driver Object is the usage of a default

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-3"></span>[1] Specification of Crypto Interface

AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-9-4"></span>[2] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SRS\_CryptoStack

External related documents include following:

• IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-9-8"></span>[6] Specification of Secure Hardware Extensions

AUTOSAR\_FO\_TR\_SecureHardwareExtensions

considered as additional and required specification for Crypto Driver.

• ISO/IEC 10118-3:2018 Part 3: Dedicated hash-functions (SM3)

- Part 3: Discrete logarithm based mechanisms (SM2)

**–** ZUC Specification, Version 1.6, 28th June 2011

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-9-5), which is also valid for Crypto Driver. Thus, the specification SWS BSW General shall be

• ISO/IEC 14888-3:2018 IT Security techniques - Digital signatures with appendix

• Specification of the 3GPP Confidentiality and Integrity Algorithms 128-EEA3 &

• IETF RFC 3394 Advanced Encryption Standard (AES) Key Wrap Algorithm, 2002

10 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**–** 128-EEA3 and 128-EIA3 Specification, Version 1.7, 30th Dec 2011

<span id="page-9-7"></span>[5] Requirements on Crypto Stack

<span id="page-9-2"></span>**3.2 Related specification**

128-EIA3:

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-9-5"></span>[3] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

The Crypto Driver can be used for all domain applications when security features are

11 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-10-1"></span>**4.1 Limitations**

n.a.

to be used.

<span id="page-11-0"></span>**5 Dependencies to other modules**

volatile way if supported by the dedicated crypto hardware.c*()*

according to the cryptographic interface specification [\[1\]](#page-9-3).

module.

Note:

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code File Structure**

a code file Crypto\_KeyManagement.c.c*()*

**[SWS\_Crypto\_00003]** dIf an off-chip crypto hardware module (e.g. external HSM) is

Hint: If the Crypto Driver uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Crypto Driver

**[SWS\_Crypto\_00116]** dThe Crypto Driver shall be able to store key material in a non-

The Crypto Drivers are called by the Crypto Interface (CRYIF), which is implemented

The Crypto Drivers access the underlying hardware and software objects, to calculate results with their cryptographic primitives. The results shall be forwarded to the CRYIF.

**[SWS\_Crypto\_00005]** dThe code file structure shall contain a source file Crypto.c and

12 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

The code file structure is not defined within this specification completely.

used, the Crypto Driver shall use services of other MCAL drivers (e.g. SPI).c*()*

<span id="page-12-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[4\]](#page-9-6) and [\[5\]](#page-9-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Crypto\\_91000\]](#page-41-4)

[\[SWS\\_Crypto\\_91000\]](#page-41-4)

[\[SWS\\_Crypto\\_91001\]](#page-42-3)

[\[SWS\\_Crypto\\_00254\]](#page-26-2)

[\[SWS\\_Crypto\\_00251\]](#page-32-2)

[\[SWS\\_Crypto\\_00040\]](#page-37-3)

[\[SWS\\_Crypto\\_91018\]](#page-40-2)

[\[SWS\\_Crypto\\_00013\]](#page-17-1)

[\[SWS\\_Crypto\\_91026\]](#page-70-3)

[\[SWS\\_Crypto\\_00243\]](#page-31-0)

[\[SWS\\_Crypto\\_00215\]](#page-41-6)

[\[SWS\\_Crypto\\_91000\]](#page-41-4) [\[SWS\\_Crypto\\_91016\]](#page-41-5)

[\[SWS\\_Crypto\\_00184\]](#page-25-1) [\[SWS\\_Crypto\\_00185\]](#page-26-1) [\[SWS\\_Crypto\\_00186\]](#page-27-0) [\[SWS\\_Crypto\\_00187\]](#page-28-1) [\[SWS\\_Crypto\\_00188\]](#page-28-2) [\[SWS\\_Crypto\\_00189\]](#page-28-3) [\[SWS\\_Crypto\\_00190\]](#page-28-4) [\[SWS\\_Crypto\\_00191\]](#page-29-1) [\[SWS\\_Crypto\\_00192\]](#page-29-2) [\[SWS\\_Crypto\\_00193\]](#page-29-3) [\[SWS\\_Crypto\\_00243\]](#page-31-0) [\[SWS\\_Crypto\\_00244\]](#page-31-1) [\[SWS\\_Crypto\\_00245\]](#page-31-2) [\[SWS\\_Crypto\\_00246\]](#page-31-3) [\[SWS\\_Crypto\\_00247\]](#page-32-1) [\[SWS\\_Crypto\\_00251\]](#page-32-2)

[\[SWS\\_Crypto\\_00242\]](#page-30-2) [\[SWS\\_Crypto\\_00248\]](#page-32-3) [\[SWS\\_Crypto\\_00249\]](#page-32-4) [\[SWS\\_Crypto\\_00250\]](#page-32-5)

[\[SWS\\_Crypto\\_00248\]](#page-32-3) [\[SWS\\_Crypto\\_00249\]](#page-32-4) [\[SWS\\_Crypto\\_00250\]](#page-32-5) [\[SWS\\_Crypto\\_00251\]](#page-32-2) [\[SWS\\_Crypto\\_91023\]](#page-69-3) [\[SWS\\_Crypto\\_91024\]](#page-69-4)

[\[SWS\\_Crypto\\_00243\]](#page-31-0) [\[SWS\\_Crypto\\_00246\]](#page-31-3) [\[SWS\\_Crypto\\_91023\]](#page-69-3) [\[SWS\\_Crypto\\_91024\]](#page-69-4) [\[SWS\\_Crypto\\_91025\]](#page-70-2) [\[SWS\\_Crypto\\_91026\]](#page-70-3)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

implemented by AUTOSAR Basic Software Modules shall be void

function to read out the version information of a dedicated module

configuration structure as single

The Crypto Stack shall allow static configuration of keys used for

The Crypto Stack shall support detection of invalid keys

The CSM module shall distinguish

The Crypto Driver module shall strictly separate error and status

The Crypto Driver shall provide access to all cryptographic algorithms

Keys shall not be used if they are

Key material shall be securely stored

Provide a proof that the key has been

Cleanup all key material on shutdown

**Table 6.1: RequirementsTracing**

13 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

supported by the hardware

empty or corrupted

either in NVM or CSM

programmed correctly

*Initialization functions*

operation

<span id="page-12-12"></span>**[SWS\_BSW\_00050]** Check parameters passed to

<span id="page-12-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-12-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-9"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-12-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-4"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-14"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-5"></span>**[SRS\_CryptoStack\_-**

**00008]**

**00061]**

**00086]**

**00095]**

**00098]**

**00117]**

**00118]**

**00119]**

**00120]**

implementation

cryptographic jobs

between error types

information

<span id="page-13-0"></span>**7 Functional specification**

vices.

Crypto Driver Object.

<span id="page-13-1"></span>**7.1 Pre-Configuration**

delivered with the BSWMD-file of the Crypto Driver.

**Figure 7.1: AUTOSAR Layered View with Crypto Driver Module**

The Crypto Driver module is located in the micro controller abstraction layer and is below the Crypto Interface module and Crypto Service Manager module. It implements a generic interface for synchronous and asynchronous cryptographic primitives. It also supports key storage, key configuration, and key management for cryptographic ser-

To provide cryptographic functionalities an ECU needs to integrate one unique Crypto Service Manager module and one Crypto Interface. However, the Crypto Interface can access several Crypto Drivers, each of them is configured according to the underlying

A Crypto Driver Object represents an instance of independent crypto hardware "device" (e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where jobs are able to encrypt, decrypt, sign or

The vendor of the Crypto Driver has to provide a pre-configuration for the Crypto Driver which represents the capabilities of the Crypto Driver. The pre-configuration shall be

14 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

verify data. The Crypto Driver Object is the endpoint of a crypto channel.

<span id="page-14-0"></span>**7.1.1 CryptoPrimitive configuration**

setting secondary family values.

at least checked at runtime.

*()*

Example:

(custom-)family and (custom-)mode are possible.

this CryptoPrimitiveService must be defined.c*()*

The Crypto Driver contains one or more crypto driver objects that each supports one or more crypto primitive service. Algorithm family and mode provides details on how to operate crypto primitive services. For example, the crypto primitive service "Encrypt" supports the Family "AES" and the mode "CBC". Further refinements are required by

The CryptoPrimitive configuration of a crypto driver object defines the possible options for a crypto primitive service. From the example above, the driver can support the modes CBC or ECB for an AES algorithm. This is sometimes referred as the "capabilities" of the driver for a specific crypto primitive service. Thus, a CryptoPrimitive may configure several family and mode values if it is applicable for a crypto service primitive.

The job configuration of the CSM contains a reference to a CsmPrimitive. The corresponding Config section of this CsmPrimitive also defines the families and mode, but with multiplicity of 1, to identify uniquely what combination of family and mode shall be used for a job. At least, the associated crypto driver object must contain a CryptoPrimitive that supports the configuration. This shall be ensured on configuration level and

To support new features for a crypto service which aren't yet modelled in the specification (in the various enumerations of family and mode), custom specific algorithm families and modes can be configured in the crypto driver. The CryptoPrimitive references to these custom values to indicate what combination of crypto primitive service,

The CSM job configuration need to reference to these custom configuration items.

tiveAlgorithmFamilyCustom and CryptoPrimitiveAlgorithmModeCustom.c*()*

**[SWS\_Crypto\_00239]** dA crypto driver that supports algorithm families and algorithm modes beyond the pre-defined ones available in [\[ECUC\\_Crypto\\_00035\]](#page-94-1), [\[ECUC\\_Crypto\\_00036\]](#page-95-0) and/or [\[ECUC\\_Crypto\\_00037\]](#page-96-0) shall define custom specific value algorithm families and algorithm modes through the containers CryptoPrimi-

**[SWS\_Crypto\_00240]** dThe CryptoPrimitiveAlgorithmModeCustom/CryptoPrimitiveAlgorithmModeCustomId and CryptoPrimitiveAlgorithmFamilyCustom/ Crypto-PrimitiveAlgorithmFamilyCustomId shall use the reserved range from 128..254.c

**[SWS\_Crypto\_00241]** dA CryptoPrimitive shall define one CryptoPrimitiveService and can define one or more items for CryptoPrimitiveAlgorithmFamily, CryptoPrimitiveAlgorithmMode, CryptoPrimitiveAlgorithmSecondaryFamily, CryptoPrimitiveAlgorithmFamilyCustomRef and CryptoPrimitiveAlgorithmModeCustomRef as long as all permutations of the multiple items can be supported. Otherwise, further CryptoPrimitive(s) for

15 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

A crypto primitive service ENCRYPT may support AES and 3DES with mode ECB and CBC in all permutations (AES-CBC, AES-ECB, 3DES-CBC and 3DES-ECB). But a crypto primitive service ENCRYPT, with support of family items for AES and RSA and mode CBC are not valid, because RSA-CBC is not reasonably supported. In this case,

The capabilities of a Crypto Driver can be divided in the two main topics: key storage and supported algorithms. The supported algorithms can be pre-configured by creating a new CryptoPrimitive container (e.g. MacGenerate). In this container the vendor can now specify that the Crypto Driver is for example only capable of doing a CMAC. In this

CryptoPrimitiveAlgorithmSecondaryFamily = CRYPTO\_ALGOMODE\_NOT\_SET

The primitive MacGenerate can then be referenced by the Crypto Driver Object to show, that it is capable of doing a CMAC. If no other primitives a pre-configured, the

If all primitives are independent from each other, a vendor would pre-configure one Crypto Driver Object for each primitive. Otherwise, there would be one Crypto Driver

The keys, which are provided by the Crypto Driver can also be pre-configured. A CryptoKey container references a specific CryptoKeyType. The CryptoKeyType provides the information which key elements are contained in a CryptoKey referencing

• if the element can be read/written with data smaller than the maximum size

The init value is the value, which is stored into the key element at the initialization of the crypto driver when the key element is empty. It is e.g. used for the key element with the

16 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

• the init value after startup if the element is not already initialized

a new CryptoPrimitive for RSA shall be defined.

<span id="page-15-0"></span>**7.1.2 Cryptographic capabilities**

case, an example configuration would be:

CryptoPrimitiveService = MacGenerate

Object, which would reference all primitives.

• the maximum size of the element

<span id="page-15-1"></span>**7.1.3 Available Keys**

this CryptoKeyType.

• read/write access

CryptoPrimitiveAlgorithmFamily = CRYPTO\_ALGOFAM\_AES

CryptoPrimitiveAlgorithmMode = CRYPTO\_ALGOMODE\_CMAC

Crypto Driver Object is not able to perform e.g. an AES encryption.

The vendor also pre-configures the key elements to define:

id CRYPTO\_KE\_<Service>\_ALGORITHM. This way, the key management functions can be configured. To provide e.g. different key exchange algorithms in one Crypto Driver, the vendor can pre-configure the following containers and set the init values of the CRYPTO\_KE\_<Service>\_ALGORITHM key element to a vendor specific value:

CryptoKeyElement\_KeyExchange\_Algorithm\_RSA

CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519

• CryptoKeyElement\_KeyExchange\_Algorithm\_RSA

• CryptoKeyElement\_KeyExchange\_PartnerPubKey

• CryptoKeyElement\_KeyExchange\_OwnPubKey

• CryptoKeyElement\_KeyExchange\_SharedValue

• CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519

• CryptoKeyElement\_KeyExchange\_PartnerPubKey

• CryptoKeyElement\_KeyExchange\_OwnPubKey

• CryptoKeyElement\_KeyExchange\_SharedValue

17 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

• CryptoKeyElement\_KeyExchange\_Base

• CryptoKeyElement\_KeyExchange\_PrivKey

• CryptoKeyElement\_KeyExchange\_Base

CryptoKeyType\_KeyExchange\_Ed25519

• CryptoKeyElement\_KeyExchange\_PrivKey

• ID = 11

• Size = 1

• ID = 11

• Size = 1

• Init value = 0x00

• Init value = 0x01

• Read Access = RA\_NONE

• Write Access = WA\_NONE

• Read Access = RA\_NONE

• Write Access = WA\_NONE

CryptoKeyType\_KeyExchange\_RSA

When a key exchange should be performed with a CryptoKey of type CryptoKey-Type\_KeyExchange\_Ed25519, the Crypto Driver knows with the value stored in the key element CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM that Ed25519 shall be used as

If a key should be used in more than one primitive e.g. KeyExchange and AES-Encrypt-

Note that CryptoKeyElement\_KeyExchange\_SharedValue has the id set to 1. When calling the encrypt service with a key of CryptoKeyType CryptoKey-Type\_KeyExchange\_Cipher\_combined, the shared value of the key exchange is au-

<span id="page-17-2"></span>**[SWS\_Crypto\_00012]** dIn case several Crypto Driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be distinguished such that no two definitions with the same name are

The name shall be formatted according to [SWS\_BSW\_00102]: Crypto\_<vi>\_<ai>,

<span id="page-17-1"></span>**[SWS\_Crypto\_00013]** dThe Crypto Driver may support all crypto primitives that are

A job, declared in CSM specification [\[2\]](#page-9-4), is an instance of a configured cryptographic

**[SWS\_Crypto\_00014]** dA Crypto Driver Object shall only support processing one job

18 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

supported by the underlying hardware object.c*[\(SRS\\_CryptoStack\\_00098\)](#page-12-1)*

CBC, the CryptoKeyType could be extended by needed elements:

• CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519

• CryptoKeyElement\_KeyExchange\_PartnerPubKey

• CryptoKeyElement\_KeyExchange\_OwnPubKey

• CryptoKeyElement\_KeyExchange\_SharedValue

The Crypto Driver can have one or more Crypto Driver Objects.

where <vi> is the vendorId and <ai> is the vendorApiInfix.c*()*

CryptoKeyType\_KeyExchange\_Cipher\_combined

• CryptoKeyElement\_KeyExchange\_Base

• CryptoKeyElement\_KeyExchange\_PrivKey

underlying cryptographic primitive.

**–** ID = 1

• CryptoKeyElement\_Cipher\_IV

tomatically used as encryption key.

<span id="page-17-0"></span>**7.2 General Behavior**

generated.

primitive.

at one time.c*()*

**[SWS\_Crypto\_00117]** dA Crypto Driver with n Crypto Driver Objects shall be able to

Hint: Jobs, that are in the job queue (described in chapter [7.2.3.1\)](#page-21-2), do not count as in

**[SWS\_Crypto\_00224]** dIf a Crypto Driver requires Random Number Generator services for internal use (e.g. [Crypto\\_KeyExchangeCalcPubVal](#page-65-1)), it shall configure the first Crypto Driver Object (object number 0) for this purpose. The configuration is

It is also possible to configure and use other Crypto Driver Objects with its own default

<span id="page-18-1"></span>**[SWS\_Crypto\_00225]** dIf a Crypto Driver Object has no default Random Number Generator but requires Random Number values, it shall use Crypto Driver Object 0 to re-

It should be noted, that this can lead to a conflict that must be arbitrated within the crypto driver and its objects. Especially, additional delays for a crypto service operation

**[SWS\_Crypto\_00226]** dA Crypto Driver Object shall only call a default random number

**[SWS\_Crypto\_00017]** d"START" indicates a new request of a crypto primitive, and it

"job is being processed" means that the corresponding crypto driver object is currently and actively processing this job. When a job is not finished but the crypto driver object is not active with it (because, e.g., the operation "FINISH" is outstanding) this does not

To unite a single call function and a streaming approach for the crypto services, there is one interface [Crypto\\_ProcessJob](#page-42-4) with a service operation parameter (embedded in job structure parameter). This service operation is a flag field, that indicates the operation modes "START", "UPDATE" or "FINISH". It declares explicitly which operation

If the "UPDATE" flag is set, the crypto primitive expects input data. "FINISH" indicates, that after this function call, all data are fed completely and the crypto primitive can

19 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

done in [\[ECUC\\_Crypto\\_00044\]](#page-81-0) and [\[ECUC\\_Crypto\\_00045\]](#page-80-0).c*()*

can be expected due to the generation of random number values.

process n jobs in parallel.c*()*

Random Number Generator.

quest the Random Numbers.c*()*

generator of its own Crypto Driver.c*()*

mean that this job is being processed.

shall cancel all previous requests of the same job.c*()*

<span id="page-18-0"></span>**7.2.1 Normal Operation**

Note:

Note:

will be performed.

finalize the calculations.

processing.

These operations can be combined to execute multiple operations at once. Then, the

The coherent single call approach could improve the performance due to less overhead. Instead of calling the explicit API multiple times, only one call is necessary. This approach is intended to be used with small data input, which demand fast processing.

The diagram in [\[SWS\\_Crypto\\_00018\]](#page-19-0) shows the state machine of a job of this design

Active

Crypto\_Operationmode\_Start

Error E\_OK EntryPoint

Error

[error] [error]

Update

Crypto\_Operationmode\_Update

**[SWS\_Crypto\_00019]** dAfter initialization the crypto driver is in "idle" state.c*()*

**[SWS\_Crypto\_00020]** dIf [Crypto\\_ProcessJob](#page-42-4) is called while in "Idle" or "Active" state and with the operation mode "START", the previous request shall be cancelled. That means, that all previously buffered data for this job shall be reset, and the job

Resetting a job using "START" is only possible when the job is not actively being pro-

20 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[error]

Idle

E\_OK

Finish

[successful finish]

Crypto\_Operationmode\_Finish

operations are performed in the order "START", "UPDATE", "FINISH".

without considering the transitions because of errors.

Start

Crypto\_Operationmode\_Update

shall switch to "Active" state and process the new one.c*()*

stm Domain Objects

Initial

<span id="page-19-0"></span>**[SWS\_Crypto\_00018]** d

c*()*

Note:

cessed.

**[SWS\_Crypto\_00118]** dIf [Crypto\\_ProcessJob](#page-42-4) is called while the job is in state "Idle" and the "START" flag in the operation mode is not set, the function shall return with

If [Crypto\\_ProcessJob](#page-42-4) is called while in "Active" state and with the operation mode "UPDATE", the crypto primitive is fed with input data. In terms of streaming of arbitrary amounts of user data multiple calls with operation mode "UPDATE" is used, to feed more input data to the previously ones. In the "Update" state, there are usually also calculations of intermediate results of cryptographic primitives. Actually, in some cases (e.g. AES Encryption in CBC mode) there is also the generation of output data. While operating with the streaming approach ("Start", "Update", "Finish") the Crypto Driver Object is waiting for further input ("Update") until the "Finish" state has been reached.

**[SWS\_Crypto\_00023]** dIf [Crypto\\_ProcessJob](#page-42-4) is called while in "Active" state and with the operation mode "FINISH", the cryptographic calculations shall be finalized. Additional data (i.e. the MAC to be tested on a MAC verification service) shall be available at this point to process this job successfully. The results of the calculations shall be stored in the output buffers. At end of the processing the Crypto Driver shall

To process a crypto service with a single call with [Crypto\\_ProcessJob](#page-42-4) the operation mode "CRYPTO\_OPERATIONMODE\_SINGLECALL" is a disjunction (bitwise OR) of

**[SWS\_Crypto\_00025]** dIf an internal error occurs, the corresponding job state shall be

**[SWS\_Crypto\_00119]** dIf an internal error occurs while processing an asynchronous job, the corresponding job state shall be set to "Idle" and all input data and intermediate results shall be discarded. Further, the callback notification shall be called with an

Note: The information whether the job shall be processed synchronously or asyn-

**[SWS\_Crypto\_00026]** dWhen the synchronous job processing is used, the corresponding interface functions shall compute the result synchronously within the context

21 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

set to "Idle" and all input data and intermediate results shall be discarded.c*()*

E\_NOT\_OK.c*()*

switch to "Idle" state.c*()*

appropriate error code.c*()*

of this function call.c*()*

<span id="page-20-0"></span>**7.2.2 Functional Requirements**

chronously is part of the Crypto\_JobType.

<span id="page-20-1"></span>**7.2.2.1 Synchronous Job Processing**

No other job could be processed meanwhile.

the 3 modes "START", "UPDATE" and "FINISH".

Note:

**[SWS\_Crypto\_00199]** dIf the Crypto Driver has a queue and if a synchronous job is issued and the priority is greater than the highest priority available in the queue, the Crypto Driver shall disable processing new jobs from the queue until the next call of the main function has finished that follows after completion of the currently processed

Note: Channels may hold jobs of both asynchronous and synchronous processing type. If so, a synchronous job might not be accepted for processing although its job's

**[SWS\_Crypto\_00027]** dIf the asynchronous job processing is used, the interface functions shall only hand over the necessary information to the primitive. The actual com-

**[SWS\_Crypto\_00028]** dFor each asynchronous request the Crypto Driver shall notify CRYIF about the completion of the job by calling the CRYIF\_CallbackNotification function passing on the job information and the result of cryptographic operation.c*()*

The Crypto Driver provides two services: (1) the crypto services itself and (2) key

**[SWS\_Crypto\_00029]** dOptionally, every Crypto Driver Object shall be able to line up

**[SWS\_Crypto\_00179]** dThe Crypto Driver Object shall disable queueing when the size

**[SWS\_Crypto\_00030]** dThe queue shall sort the jobs according to the configured jobs'

**[SWS\_Crypto\_00031]** dIf [Crypto\\_ProcessJob](#page-42-4) is called, when the queue is empty and the Crypto Driver Object is not busy the Job shall switch to the state 'active' and

**[SWS\_Crypto\_00032]** dIf [Crypto\\_ProcessJob](#page-42-4) is called and the queue is full, the

22 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

priority is higher than those of all asynchronous jobs.

putation may be kicked-off by the main function.c*()*

<span id="page-21-0"></span>**7.2.2.2 Asynchronous Job Processing**

<span id="page-21-2"></span>**7.2.3.1 Priority-dependent Job Queue**

of the crypto driver queue is set to 0.c*()*

function shall return with [CRYPTO\\_E\\_BUSY](#page-40-3).c*()*

execute the crypto primitive.c*()*

jobs into a queue to process them one after the other.c*()*

The higher the job priority value, the higher the job's priority.

<span id="page-21-1"></span>**7.2.3 Design Notes**

management.

priority.c*()*

Note:

job.c*()*

It has to be ensured, that the asynchronous jobs are processed fast enough to avoid

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

A Crypto Driver Object can handle different jobs with synchronous and asynchronous job processing at the same time. However, synchronous job processing and jobqueuing might not be useful. So, if synchronous job processing is chosen, the job queue will not be used, and a job will only be processed, when the Crypto Driver Ob-

**[SWS\_Crypto\_00121]** dIf [Crypto\\_ProcessJob](#page-42-4) is called and the Job is in "ACTIVE" state, the [Crypto\\_ProcessJob](#page-42-4) shall check if the requested job matches the current

This implicates that only jobs with operation mode "START" shall be queued. If a job with operation mode "START" has been finished, the Crypto Driver Object is waiting for input. The callback function indicates the callee that an "UPDATE" or "FINISH" call

**[SWS\_Crypto\_00033]** dIf [Crypto\\_ProcessJob](#page-42-4) is called with asynchronous job processing and the queue is not full, but the Crypto Driver Object is busy and if the job has the operation mode "START", the Crypto Driver Object shall put the job into the queue

**[SWS\_Crypto\_00034]** dIf [Crypto\\_ProcessJob](#page-42-4) is called with synchronous job processing and the queue is not full, but the Crypto Driver Object is busy, the Crypto Driver Object shall not queue the job and return [CRYPTO\\_E\\_BUSY](#page-40-3). No job shall be put in any

Examples of key elements are the key material itself, an initialization vector, a seed

Each key element has a defined access right for read or write access. The access right itself is defined by enumerations with an assigned value (see [\[ECUC\\_Crypto\\_00024\]](#page-89-0) or [\[ECUC\\_Crypto\\_00027\]](#page-90-1)) in the configuration of a CryptoKeyElement. The integer values of these enumerations are chosen in a way, that the assignment of an access right to a key element also deduces further right accesses. The lower the value, the higher the access right. This allows an easy compare of the assigned value to a required right

23 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

state for random number generation, or the proof of the SHE standard.

job in the Crypto Driver Object and if yes, bypass it from queueing.c*()*

that the synchronous job has to wait for a long time.

asynchronous jobs.

ject is not busy.

shall be performed.

and return E\_OK.c*()*

<span id="page-22-0"></span>**7.2.4 Key Management**

access by numbers.

Example:

A key consists of one or more key elements.

queue.c*()*

Note:

If a key element has access rights of CRYPTO\_RA\_INTERNAL\_COPY=2, the right permission also applies to CRYPTO\_RA\_ENCRYPTED=1 and CRYPTO\_RA\_ALLOWED=0, because both rights of the assigned enumeration

**[SWS\_Crypto\_00219]** dAccess rights shall be taken into account when direct access

Keys or key elements can be copied using the key copy interface functions. This allows, for example, to store keys in one driver channel that provides secure key storage and to distribute them to other driver implementations that have no such capabilities. However, it is important that access rights to key elements are guarded within the copy operation

**[SWS\_Crypto\_00220]** dA source key element must have higher or the same rights than the destination key element when key elements are copied using the key copying interfaces. A source key must have at least the rights

An internal copy operation can only be performed if the key elements are located in the

**[SWS\_Crypto\_00221]** dJobs shall use the assigned key elements without guarding

must have access rights CRYPTO\_RA\_INTERNAL\_COPY or lower.

• If a key element is used for input using the input re-direction, the key element

If input re-direction is used for CryptoPrimitiveService ENCRYPT/DECRYPT or AEAD\_ENCRYPT/AEAD\_DECRYPT, the access rights must be set to

• If a key element is used for output re-direction, the key element must have access

• Any key element that is used to generate keys using Key Exchange operation shall have access rights of at least CRYPTO\_RA\_INTERNAL\_COPY or lower.

• For Key Derivation, the source key shall have access rights of at least CRYPTO\_RA\_INTERNAL\_COPY or lower. The destination key shall have at

**[SWS\_Crypto\_00037]** dThe index of the different key elements from the different

<span id="page-23-0"></span><sup>1</sup>Rationale: This is to avoid using a key element as input and (another for) output for encrypt and

24 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

crypto services are defined as in imported types table [SWS\_Csm\_01022].c*()*

<span id="page-23-1"></span>successively decrypt that key which would allow to extract the secret key in plaintext at the end. <sup>2</sup>This is to avoid to deduce the source key when using weak key derivation algorithms.

.

values are lower and therefore are lower in the ranking of the access rights.

to key elements are required. This applies for read and write access.c*()*

to avoid unintended disclosure of stored keys.

Info:

c*()*

same crypto driver object.

CRYPTO\_RA\_INTERNAL\_COPY or lower to get copied.c*()*

rights CRYPTO\_WA\_INTERNAL\_COPY or lower.

least the access right of its source key or lower[2](#page-23-1)

the key access rights with the following exceptions:

RA\_ENCRYPTED or lower.[1](#page-23-0)

**[SWS\_Crypto\_00038]** dA key has a state which is either "valid" or "invalid".c*()*

use of that key, shall return with [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-40-4)c*()*

of the key element needs to be considered as unknown.

that key (element).

with all potential drawbacks.

CRYPTO\_KEYSETVALID job interface.

**[SWS\_Crypto\_00039]** dIf a key is in the state "invalid", crypto services which make

Note: In case of error observed during [Crypto\\_KeyElementSet](#page-51-1) API call, the status

If a key (or key element) is currently in use by a crypto service, the state of the key has to be "valid". When the [Crypto\\_KeyElementSet](#page-51-1) is called, the key state is set to "invalid". So, the job which is currently running will probably work with an inconsistent key. It is up to the application to only change key, if currently no primitive works with

Note: The mapping of keys and key elements to SHE hardware functionality is possible without being subject to any restrictions except that read and write access through key management interfaces must be performed in encrypted form due to hardware constrains. To provide an environment for legacy software the single key used by the hardware can be placed in a key element referenced by several keys. Every key has also a unique reference to a key element containing an identifier. The driver implemented according to this specification can hence wrap existing SHE hard- and software and pass the data from the key elements to the existing SHE driver. In this use case one key element could contain a counter that could be read and written by the driver as well as the application. This counter could be used to detect if the key was overwritten. The loading of a key into the actual hardware key slot could be done immediately before the key is used, which would result in a combined loading and processing of the key, as well as a separate operation following the writing of a key into a key element. This

If a new driver is to be implemented, it would also be possible to configure keys with completely independent key elements. These independent keys can be stored in RAM and passed to the hardware key slot only when required for an operation. The number of keys stored in the driver can be independent of (and much larger than) the number of hardware key slots. This requires, of course, a handling and storing of keys in software

Storing keys permanently is done by calling [Crypto\\_KeySetValid](#page-52-0) with the configuration parameter CryptoKeyElementPersist set. As in most cases writing operation takes some time it is recommended to store key permanently using the

Different key types can have compatible key elements. In this case the keyElementId has the same value. Key elements with the same keyElementId may be regarded as

Example is the generation of a key with the Key Management Interface and usage of

25 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

would result in separate operations for loading and processing the key.

compatible. This way, the same key can be used for different services.

The key material therefore shall always have the keyElementId 1.

the same key in a primitive like MacGenerate afterwards.

A key element may not be fully written. In some cases, the size of data to be stored in the key element can vary, e.g. asymmetric key elements. The Crypto Driver shall store the actually written size of data for internal usage and for exporting the element with [Crypto\\_KeyElementGet](#page-54-0). If the key element shall allow to be not fully read or written can be configured with the parameter CryptoKeyElementAllowPartialAccess in

The key element with ID 1 is a particular key that provides the cryptographic key for the

In IETF RFC, keys are described in a specific format to provide a common and compact

To support this standard also within AUTOSAR, the following chapter describes key

This allows to provide a given key in such a format to the crypto driver, e.g. from parts of a certificate without the needs for an application to analyse the structure and to

By supporting the IETF RFC within the crypto driver, the key material can be provided

If supported, the extraction of the required key elements, such as private or public key

It is unlikely to compose such formats back to the application by the crypto driver. Thus, such a key element might only be temporarily stored and may not persisted in

<span id="page-25-1"></span>**[SWS\_Crypto\_00184]** dAsymmetric key material with identification is specified in accordance to RFC5958 in ASN.1 format. The key material with the format specifier CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 needs to follow this for-

26 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

"composed" format (M1M2M3), e.g. to retrieve that after reset.

the CryptoKeyElement container.

related cryptographic primitive.

way to transport them between entities.

formats that are supported by AUTOSAR.

fields, is accomplished in the driver.

OneAsymmetricKey ::= SEQUENCE {

KeyAlgorithm KeyAlgorithmIdentifier,

attributes\* [0] Attributes OPTIONAL,

[[2: publicKey\* [1] PublicKey OPTIONAL ]],

<span id="page-25-0"></span>**7.2.5 Key Formats**

construct that data.

mat specification:

version Version,

...,

...

keyMaterial KeyMaterial,

as is.

\* The optional values for key attributes and the PublicKey are currently not used within the crypto driver and is listed here just for compatibility reason to RFC5958. A driver shall tolerate the provision of this information but doesn't need to evaluate its contents.

– Content varies based on the type of the key and is specified by its AlgorithmIdentifier.

– The KeyAlgorithmIdentifier defines which format specifier for KeyMaterial shall be

AlgorithmIdentifier: A value that identifies the format by its object identifier (OID).c

<span id="page-26-2"></span>**[SWS\_Crypto\_00254]** dPublic key material with identification is specified in accordance to RFC5280, section 4.1. The key material with the format specifier CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY needs to follow this format speci-

<span id="page-26-1"></span>**[SWS\_Crypto\_00185]** dFor CRYPTO\_KE\_FORMAT\_BIN\_ RSA\_PRIVATEKEY the parameter 'KeyMaterial OCTET STRING' for RSA private keys is defined according

27 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

}

{ PUBLIC-KEY,

applied.

fication:

{ PrivateKeyAlgorithms } }

*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

SubjectPublicKeyInfo ::= SEQUENCE

The elements have the following meaning:

The public key itself.c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

to IETF RFC8017 and has the following contents:

<span id="page-26-0"></span>**7.2.5.1 Definition of RSA Key Material**

KeyMaterial ::= RSAPrivateKey

A value that identifies the format by its object identifier (OID).

{ algorithm AlgorithmIdentifier,

subjectPublicKey BIT STRING }

AlgorithmIdentifier:

subjectPublicKey:

KeyMaterial ::= OCTET STRING

The elements have the following meaning:

Version ::= INTEGER { v1(0), v2(1) } (v1, ..., v2)

KeyAlgorithmIdentifier ::= AlgorithmIdentifier

RSAPrivateKey ::= SEQUENCE {

publicExponent INTEGER, – e

privateExponent INTEGER, – d

exponent1 INTEGER, – d mod (p-1)

exponent2 INTEGER, – d mod (q-1)

• modulus is the modulus n.

coefficient INTEGER – (inverse of q) mod p }

Version ::= INTEGER { two-prime(0), multi(1) }

• publicExponent is the public exponent e.

• prime1 is the prime factor p of n.

• prime2 is the prime factor q of n.

• exponent1 is d mod (p-1).

• exponent2 is d mod (q-1).

Otherwise, the key shall be rejected.

RSAPublicKey ::= SEQUENCE {

modulus INTEGER, – n

c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

Note:

• privateExponent is the private exponent d.

The fields of type RSAPrivateKey have the following meanings:

ment. It shall be 0 for this version of the document.

• version is the version number, for compatibility with future revisions of this docu-

• coefficient is the Chinese Remainder Theorem coefficient (inverse of q) mod p.

The values for prime1, prime2, exponent1, exponent2 and coefficient are optional. If prime1 is not provided, none of the following values in the list shall be provided.

<span id="page-27-0"></span>**[SWS\_Crypto\_00186]** dThe RSA public key in the format

28 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY is provided as follows:

version Version,

modulus INTEGER, – n

prime1 INTEGER, – p

prime2 INTEGER, – q

publicExponent INTEGER, – e

• modulus is the modulus n.

STRING" is defined as "RSAPublicKey".

in this definition.c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

mIdentifier must have this value.

<span id="page-28-0"></span>**7.2.5.2 Definition of ECC Key Material**

curve operation.c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

The points are stored in little endian format.

*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

with their X and Y coordinates:

ECC Public Key = Point X | Point Y.

c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

Explanation:

• publicExponent is the public exponent e.

The fields of type RSAPublicKey have the following meanings:

<span id="page-28-1"></span>**[SWS\_Crypto\_00187]** dFor the RSA public key in the format CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY the "subjectPublicKey BIT

Considering RFC5280, section 4.1, the SubjectPublicKeyInfo follows directly the definition described above. Thus, a key type of CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY matches SubjectPublicKeyInfo and CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY matches the subjectPublicKey

<span id="page-28-2"></span>**[SWS\_Crypto\_00188]** dThe algorithm identifier for RSA keys shall have the value 1.2.840.113549.1.1.1. This corresponds to the ASN.1 coded OID value "2A 86 48 86 F7 0D 01 01 01". This OID shall be provided whenever an AlgorithmIdentifier for RSA is required. In other words, when a key has the format CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 or CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY and is used for RSA, the Algorith-

Note: In some cases, a NULL value is followed directly to the OID. So, a value that follows directly after this OID in the same sequence is optional and should be tolerated.c

<span id="page-28-3"></span>**[SWS\_Crypto\_00189]** dDue to a lack of clear and efficient standard definition for ECC keys, key material for ECC is defined as binary information in the format definition of CRYPTO\_KE\_FORMAT\_BIN\_OCTET. The length of data depends on the assigned

<span id="page-28-4"></span>**[SWS\_Crypto\_00190]** dPublic keys for NIST and Brainpool ECC curves are provided

29 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

The number of bytes for the key depends on the implementation of the curve.

}

Examples:

Example:

the curve:

Example:

Example:

[SWS\_Csm\_01022]).

ED25519 Public Key = Point X

The point is stored in little endian format.

constant and the point X on the curve:

ED25519 Private Key = Seed K | Point X

<span id="page-29-0"></span>**7.2.5.3 Definition of SHE key material**

function but rather through key-set-valid operation).

NIST curve P(256) public key = X(32) | Y(32)

ECC Private Key = Point X | Point Y | Scalar.

with their X and Y coordinates and an additional scalar:

The points and the scalar are stored in little endian format.

ED25519 Public Key = X(32).c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

The point and the seed are stored in little endian format.

ED25519 Private Key = Seed K(32) | X(32).c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

NIST curve P(192) public key = X(24) | Y(24)c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

<span id="page-29-1"></span>**[SWS\_Crypto\_00191]** dPrivate keys for NIST and Brainpool ECC curves are provided

Brainpool curve P(256) = X(32) | Y(32) | SCALAR(32)c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

<span id="page-29-2"></span>**[SWS\_Crypto\_00192]** dThe public key information for ED25519 contains a point on

<span id="page-29-3"></span>**[SWS\_Crypto\_00193]** dThe private key information for ED25519 contains a random

**[SWS\_Crypto\_00255]** dIf a crypto key element is used as a secret key of a SHE hardware, then the configuration of CryptoKeyFormat/CryptoKeyElementFormat shall be set to CRYPTO\_KE\_FORMAT\_BIN\_SHEKEY. This indicates that the key element shall be presented in M1M2M3 format as specified in [\[6\]](#page-9-8). The function [Crypto\\_KeyEle](#page-51-1)[mentSet](#page-51-1) is used to load the key into the SHE hardware (not directly on a call to this

With [Crypto\\_KeyElementSet](#page-51-1), the parameter 'keyElementId' shall be set to 1. This can be taken from e.g. CRYPTO\_KE\_MAC\_KEY or CRYPTO\_KE\_CIPHER\_KEY (see

The SHE hardware provides M4M5 as the proof of the correct key processing and to confirm the operation. To extract this key information, an additional key element is

30 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

needed. To read the proof after the key-set-valid operation, the function [Crypto\\_-](#page-54-0) [KeyElementGet](#page-54-0) with key element ID value '2' shall be used, e.g. with pre-defined macros CRYPTO\_KE\_MAC\_PROOF or CRYPTO\_KE\_CIPHER\_PROOF. The proof will only be available directly after a successful key-element-set followed by key-setvalid operation, e.g. within an ignition cycle. This means, the proof must not be stored,

To allow a crypto driver to persist key elements in non-volatile memory, access to NVM is required. For this, the configuration of the crypto driver needs a reference to one or more NVM blocks. Keys with key elements that shall be persisted are to be assigned to these blocks. The elements that are to be persisted will then be written by the driver on validation and values are retrieved during initialization of the driver. The principal

**Figure 7.2: NvBlock configuration for key persistence**

The crypto driver only deals with the functional operation to store data to and read data from an NVM block. Any error handling like defects of NVM blocks must be captured

<span id="page-30-2"></span>**[SWS\_Crypto\_00242]** dThe storage of keys resp. their elements shall be initiated only when KEYSETVALID" is started, either by a call to [Crypto\\_KeySet-](#page-52-0)[Valid](#page-52-0) or to [Crypto\\_ProcessJob](#page-42-4) with primitive service CRYPTO\_KEYSETVALID or CRYPTO\_KEYSETINVALID set. Thus, key element storage in NVM shall not be initiated on a call to [Crypto\\_KeyElementSet](#page-51-1) or similar operation. The storage operation shall only take place if the validation was successfully finished and the operation

31 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

e.g. in NV-RAM, to provide this information later on.c*()*

relation to configuration items is shown in Figure 7-2.

<span id="page-30-0"></span>**7.2.6 Key Storage in NVM**

Important note:

and dealt with in the application.

<span id="page-30-1"></span>**7.2.6.1 Writing keys to NVM**

returns E\_OK (either directly by a synchronous call or asynchronously through the

Especially when key elements of a key have interdependencies to one or more other key element(s) of the same key, writing the key element immediately when it is set has the risk, that the key itself can be inconsistent. In addition, the explicit initiation of the operation with KEYSETVALID allows the crypto driver to check the consistency and interdependency of all elements and storing will be denied if the check fails. Also, updating several elements of a key will result in a single write operation to NVM and not multiple times for each key element, which can reduce the total number of write

<span id="page-31-0"></span>**[SWS\_Crypto\_00243]** dOn KEYSETVALID operation, writing the data block to NVM will be initiated by a call of the crypto driver to NvM\_SetRamBlockStatus(). This is the typical operation when the configuration CryptoNvBlock/CryptoNvBlockProcessing is

If CryptoNvBlock/CryptoNvBlockProcessing is set to IMMEDIATE, the Crypto Driver will, besides the call to NvM\_SetRamBlockStatus(), also call NvM\_WriteBlock() immediately afterwards. This will trigger an immediate write of the NV RAM Block to non-volatile memory.c*[\(SRS\\_CryptoStack\\_00008,](#page-12-2) [SRS\\_CryptoStack\\_00118,](#page-12-4) [SRS\\_-](#page-12-5)*

For proper operation it is recommended to set the parameter NvMBlockUseSetRam-BlockStatus and NvMSelectBlockForReadAll of the NVM to TRUE. The value NvMSelectBlockForWriteAll shall be set to TRUE if CryptoNvBlockProcessing is set to DE-

<span id="page-31-1"></span>**[SWS\_Crypto\_00244]** dIf a call to an NVM service (NvM\_SetRamBlockStatus() or NvM\_WriteBlock()) returns with E\_NOT\_OK, or when the callback function Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock> (see [\[SWS\\_Crypto\\_91026\]](#page-70-3)) indicates with Nvm\_RequestResultType that the block write operation has failed, the runtime error CRYPTO\_E\_RE\_NVM\_ACCESS\_FAILED shall be reported to the DET. In addition, the service call shall be requested again on the next execution of [Crypto\\_-](#page-71-4) [MainFunction](#page-71-4). The number of retries can be limited by the parameter CryptoN-

<span id="page-31-2"></span>**[SWS\_Crypto\_00245]** dIf a key is currently updated in NV RAM Block and has not yet been written by NVM, then this shall be reflected in the key status with CRYPTO\_KEYSTATUS\_UPDATE\_IN\_PROGRESS through the [Crypto\\_KeyGet-](#page-55-1)

<span id="page-31-3"></span>**[SWS\_Crypto\_00246]** dFor each configured CryptoNvBlock the Crypto driver shall provide a separate set of Crypto\_<vi>\_<ai>\_NvBlock\_xxx\_<NvBlock>() functions (xxx refers to Init, ReadFrom, WriteTo and Callback) (see chapter Callback notification). The short name of the CryptoNvBlock container replaces the tag <NvBlock>. The tags

32 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

vBlock/CryptoNvBlockFailedRetries.c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

[Status](#page-55-1) interface.c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

callback).c*[\(SRS\\_CryptoStack\\_00061\)](#page-12-3)*

Rationale:

operations to NVM.

set to DEFERRED.

*[CryptoStack\\_00120\)](#page-12-5)*

Note:

FERRED.

<vi> and <ai> are replaced as described in [\[SWS\\_Crypto\\_00012\]](#page-17-2). These functions shall be set as callbacks in the respective fields of the NvmBlockDescriptor.c*[\(SRS\\_-](#page-12-2)*

<span id="page-32-1"></span>**[SWS\_Crypto\_00247]** dOn initialization of the crypto driver, the callback function Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock>() shall be called to retrieve the previously persisted key elements for the associated Keys.c*[\(SRS\\_CryptoStack\\_00008\)](#page-12-2)*

The format of the data within the NvBlock are local to the driver. At least, the driver needs to make sure that key elements and keys can be uniquely assigned within the NV RAM Block. Also, versioning of NV RAM Block data for future updates of the format

<span id="page-32-3"></span>**[SWS\_Crypto\_00248]** dOn initialization, if an NvBlock could be read successfully and the internal consistency check of the NvBlock data was successful, all key elements of the referencing keys to this block shall be set with the value from the NV RAM Block

<span id="page-32-4"></span>**[SWS\_Crypto\_00249]** dOn initialization, when reading an NvBlock for keys and the block is available but corrupted (driver internal data consistency check failed), all related keys shall be set to invalid. The length value of all associated key elements, where CryptoKeyElementPersist is set to TRUE, shall be set to 0 even if CryptoKeyElementInitValue is set for this key.c*[\(SRS\\_CryptoStack\\_00061,](#page-12-3) [SRS\\_CryptoStack\\_00117\)](#page-12-6)*

This shall prevent an attack where NvBlocks are manipulated to force the driver back

<span id="page-32-5"></span>**[SWS\_Crypto\_00250]** dIf an NvBlock has no data, respectively the NvBlock is empty, key elements of all referenced keys, where CryptoKeyElementInitValue is set, shall use this configured init value (as if no key storage is configured for the key).c*[\(SRS\\_-](#page-12-3)*

<span id="page-32-2"></span>**[SWS\_Crypto\_00251]** dAfter initialization of all key elements at startup (either with default or with persisted data), the crypto driver shall check all keys and its key elements if they are valid (at least one key element has a value). If so, the corresponding key shall be set to VALID state.c*[\(SRS\\_CryptoStack\\_00008,](#page-12-2) [SRS\\_CryptoStack\\_00061,](#page-12-3)*

33 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall be considered. Data consistency of the block may be considered.

data.c*[\(SRS\\_CryptoStack\\_00061,](#page-12-3) [SRS\\_CryptoStack\\_00117\)](#page-12-6)*

*[CryptoStack\\_00061,](#page-12-3) [SRS\\_CryptoStack\\_00117\)](#page-12-6)*

*[CryptoStack\\_00008,](#page-12-2) [SRS\\_CryptoStack\\_00118\)](#page-12-4)*

<span id="page-32-0"></span>**7.2.6.2 Reading Keys from NVM**

Note:

Rationale:

to an initial state.

*[SRS\\_CryptoStack\\_00117\)](#page-12-6)*

<span id="page-33-0"></span>**7.2.7 Crypto Profiles**

rameters for Csm\_CustomService:

uint32 JobId Crypto\_OperationModeType mode uint32 targetKeyId const uint8\* inputPtr uint32 inputLength const uint8 \* secondaryInputPtr uint32 secondaryInputLength const uint8\* tertiaryInputPtr uint32 tertiaryInputLength

uint8\* outputPtr uint32\* outputLengthPtr uint8\* secondaryOutputPtr uint32\* secondaryOutputLengthPtr

Crypto\_VerifyResultType\* verifyPtr

rameters for Csm\_CustomSync:

uint32 keyId uint32 keyElementId uint32 targetKeyId uint32 targetKeyElementId

const uint8\* inputPtr uint32 inputLength uint8\* outputPtr uint32\* outputLengthPtr uint8\* secondaryOutputPtr uint32\* secondaryOutputLengthPtr

uint32 dispacthId = (uint32)(

c*()*

c*()*

<span id="page-33-1"></span>**7.2.7.1 Overview of custom service and function profiles**

fined by the definition of profiles for particular use case.

uint32 dispatchId \*\*\*\* - unique id to identify the request

((ServiceInfoType << 24) & 0xFF000000) || ((CryptoPrimitiveAlgorithmFamilyCustomId << 16) & 0x00FF0000) || ((Crypto\_AlgorithmModeType << 8) & 0x0000FF00) || ((ServiceId ) & 0x000000FF))

\*\*\*\* dispatchId shall be set according to the rule:

The Crypto Driver can support vendor specific custom services and custom synchronous API functions, triggered by Csm\_CustomService and Csm\_CustomSync [\(](#page-67-1) [Crypto\\_CustomSync](#page-67-1)). In order to align the realization by different Crypto vendors for a particular use case, a mapping of parameters is required. This mapping is de-

**[SWS\_Crypto\_00258]** dA Crypto profile shall define the mapping for the following pa-

<span id="page-33-2"></span>**[SWS\_Crypto\_00259]** dA Crypto profile shall define the mapping for the following pa-

34 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-34-0"></span>**7.2.7.2 Custom service and function profile 1 (KeyM and certificate manage-**

This profile defines how to use a custom service with the certificate management services specified for the KeyM. Using this profile enables the KeyM to forward the actual certificate processing to the Crypto Driver and its associated HSM. The Crypto profile provides a consistent mapping of the parameters from the KeyM services and functions to the Csm job configured for the custom service and to the custom synchronous API

The Crypto\_AlgorithmFamilyType is defined as CRYPTO\_ALGOFAM\_KEYM with value 0x80 and need to be configured via [\[ECUC\\_Crypto\\_00047\]](#page-101-2) CryptoPrimitiveAl-

The Crypto\_AlgorithmModeType is defined as CRYPTO\_ALGOMODE\_NOT\_SET with

The KeyM\_ServiceCertificate (ServiceId: 0x09) can be mapped by the KeyM to call

In case the data type mapped to a parameter of type unit8\* have a bigger size (e.g.

**[SWS\_Crypto\_00260]** dEach Crypto profile shall define the mapping of the parameters

The ServiceInfoType is defined as CUSTOM\_SERVICE with value 0x15.

KeyM\_ServiceCertificateByCertId (ServiceId: 0x13).

of [Crypto\\_CustomSync](#page-67-1) to the using KeyM service/function.c*()*

service Id 0x13 0x0C 0x0D 0x0E processing type async async async async

KeyM\_

uint32 JobId JobId of the referenced custom CSM job from the given certificate configuration

uint32 inputLength 1 2 0 1

Return type Std\_ReturnType Std\_ReturnType Std\_ReturnType Std\_ReturnType

VerifyCertificates

uint32 targetKeyId uint8 SvcId\*\* uint8 SvcId\*\* uint8 SvcId\*\* uint8 SvcId\*\* const uint8\* inputPtr uint8 Service\*\*\* uint16 CertUpperId empty\* uint8

empty\* empty\* empty\* empty\*

empty\* empty\* empty\* empty\*

5

35 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

KeyM\_ VerifyCertificate

empty\* empty\* KeyM\_CertDataType[]

empty\* empty\* NumberOfCertificates

KeyM\_

VerifyCertificateChain

NumberOfCertificates

(KeyM\_CertDataType)

certChainData

\* sizeof

uint16) the MSB should be the first byte.

Mapping table for Csm\_CustomService:

cateByCertId

const unit8 \* RequestData

RequestDataLength

uint32

Csm\_CustomService KeyM\_ ServiceCertifi-

**ment)**

gorithmFamilyCustomId.

value 0x00.

Crypto\_

const uint8 \* secondaryInputPtr

const uint8\* tertiaryInputPtr

uint32 secondaryInputLength

mode

OperationModeType

function [Crypto\\_CustomSync](#page-67-1).

4

\* "empty": it's up to the vendor how to set the value of the parameter, but will not be

\*\*\* "Service" is the parameter KeyM\_ServiceCertificateType Service from the caller

The picture below shows the usage of the crypto driver (on HSM). Service requests from the application go to the standardized KeyM interfaces and if a crypto profile for custom processing defines the handling on HSM the crypto driver transfers the

**Figure 7.3**

5

36 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

service Id 0x0F 0x12 0x1B 0x1C 0x0A 0x0B

\*\* "SvcId": is Service ID of the original KeyM API function; casted to uint32

uint8\* outputPtr uint8 ResponseData empty\* empty\* empty\*

<specific return value for that custom service>

empty\* empty\* empty\* empty\*

empty\* empty\* empty\*

uint32

uint32\* outputLengthPtr

uint8\*

Crypto\_ VerifyResultType\* verifyPtr

used

tertiaryInputLength

secondaryOutputPtr

uint32\* secondary-OutputLengthPtr

execution onto the HSM.

Mapping table for Csm\_CustomSync:

sync

Return type Std\_ReturnType

processing type

unit32

empty\*

ResponseDataLength

< sizeof(Std\_ReturnType)>

empty\* empty\*

empty\* empty\*

empty\* empty\* empty\*

ID

KeyM\_ SetCertificate

4

KeyM\_ CertificateElement-GetByIndex

CertElementId

empty\* empty\* uint32 index empty\* empty\* empty\*

empty\* empty\* empty\* empty\* empty\* empty\*

empty\* empty\* empty\* empty\* KeyM\_

empty\* empty\* empty\* empty\* empty\* empty\*

uint16\* CountPtr

uint8\* CertElementDataPtr

uint32\* CertElement-DataLengthPtr

Crypto Service key element Name key element

Format CRYPTO\_KE\_CERTIFICATE\_PARSING\_FORMAT 18 Version CRYPTO\_KE\_CERTIFICATE\_VERSION 20 Serial Number CRYPTO\_KE\_CERTIFICATE\_SERIALNUMBER 21 Signature Algorithm CRYPTO\_KE\_CERTIFICATE\_SIGNATURE\_ALGORITHM 22 Issuer CRYPTO\_KE\_CERTIFICATE\_ISSUER 23 Validity start CRYPTO\_KE\_CERTIFICATE\_VALIDITY\_NOT\_BEFORE 24 Validity end CRYPTO\_KE\_CERTIFICATE\_VALIDITY\_NOT\_AFTER 25 Subject CRYPTO\_KE\_CERTIFICATE\_SUBJECT 26 Subject Public Key CRYPTO\_KE\_CERTIFICATE\_SUBJECT\_PUBLIC\_KEY 1

Certificate CRYPTO\_KE\_CERTIFICATE\_DATA 0 x

5

37 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

uint32 keyId keyId of the referenced key used in the custom CSM job from the given certificate configuration

empty\* mapped keyId from

KeyM\_ CertificateElementGetCount

mapped keyId from

CertElementId

0x1580000F 0x15800012 0x1580001B 0x1580001C 0x1580000A 0x1580000B

Csm\_ CustomSync

uint32 dispatchId\*\*\*\*

uint32 keyElementId

uint32 targetKeyId

uint32 targetKeyElementId

uint32 inputLength

uint8\* outputPtr

uint8\* secondary-OutputPtr

uint32\* secondaryOutput-LengthPtr

uint32\* output-LengthPtr

const uint8\* inputPtr

KeyM\_ CertElement-Get

mapped keyId from

CertElementId

uint8\* CertElementData

Std\_ReturnType

sizeof(Std\_ReturnType)

\*\*\*\* dispatchId: see [\[SWS\\_Crypto\\_00259\]](#page-33-2)

uint32\* CertElement-DataLength

**[SWS\_Crypto\_00261]** d

Certificate Parsing

KeyM\_ CertGetStatus

KeyM\_ CertificateStatusType\* Status

sizeof (KeyM\_ CertificateStatusType)

AUTOSAR CP R23-11

KeyM\_ GetCertificate

CertDataType\* CertificateDat-

Mandatory

aPtr

4

Certificate element names and Ids

Section "Error Handling" of the document [\[3\]](#page-9-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-37-3"></span>**[SWS\_Crypto\_00040] Definiton of development errors in module Crypto** d

Initialization of Crypto Driver failed CRYPTO\_E\_INIT\_FAILED 0x01

Buffer is too small for operation CRYPTO\_E\_SMALL\_BUFFER 0x06

**[SWS\_Crypto\_00194] Definiton of runtime errors in module Crypto** d

*Type of error Related error code Error value* Entropy is too low CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED 0x03 NVM access has failed CRYPTO\_E\_RE\_NVM\_ACCESS\_FAILED 0x04

38 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*Type of error Related error code Error value*

CRYPTO\_E\_UNINIT 0x00

CRYPTO\_E\_PARAM\_POINTER 0x02

CRYPTO\_E\_PARAM\_HANDLE 0x04

CRYPTO\_E\_PARAM\_VALUE 0x05

Extensions CRYPTO\_KE\_CERTIFICATE\_EXTENSIONS 27 Signature CRYPTO\_KE\_CERTIFICATE\_SIGNATURE 28

c*()*

BSW modules.

Driver.

range).

value).

c*()*

<span id="page-37-0"></span>**7.3 Error Classification**

the respective subsections below.

API request called before initialization of Crypto

API request called with invalid parameter (out of

API request called with invalid parameter (invalid

API request called with invalid parameter (Nullpointer without redirection).

c*[\(SRS\\_CryptoStack\\_00086\)](#page-12-7)*

<span id="page-37-2"></span>**7.3.2 Runtime Errors**

<span id="page-37-1"></span>**7.3.1 Development Errors**

<span id="page-38-0"></span>**7.3.3 Transient Faults**

There are no transient faults.

<span id="page-38-1"></span>**7.3.4 Production Errors**

<span id="page-38-3"></span>**7.4 Error detection**

<span id="page-38-4"></span>**7.5 Security Events**

Note:

to DET and return E\_NOT\_OK.c*()*

[\[SWS\\_Crypto\\_00065\]](#page-44-0), [\[SWS\\_Crypto\\_00252\]](#page-44-1)).

The module does not report security events.

There are no production errors.

<span id="page-38-2"></span>**7.3.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_Crypto\_00217]** dThe crypto Driver shall check if job->cryptoKeyId and, if applicable, job->targetCryptoKeyId are in range, before it executes a job. If the check fails, the function [Crypto\\_ProcessJob](#page-42-4) shall report CRYPTO\_E\_PARAM\_HANDLE

**[SWS\_Crypto\_00195]** dIf a Crypto Driver API is called and any buffer addressed during the operation is too small, then the operation shall not be performed. If development error detection for the Crypto Driver is enabled, then the API function shall report

For CRYPTO\_HASH, CRYPTO\_MACGENERATE and CRYPTO\_RANDOMGENERATE services, truncated results are allowed (see

39 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_E\_SMALL\_BUFFER to the DET, else return E\_NOT\_OK.c*()*

<span id="page-39-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

**[SWS\_Crypto\_00042] Definition of imported datatypes of module Crypto** d

Crypto\_GeneralTypes.h Crypto\_AlgorithmFamilyType Crypto\_GeneralTypes.h Crypto\_AlgorithmInfoType Crypto\_GeneralTypes.h Crypto\_AlgorithmModeType Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInfoType

Crypto\_GeneralTypes.h Crypto\_JobStateType Crypto\_GeneralTypes.h Crypto\_JobType

Crypto\_GeneralTypes.h Crypto\_PrimitiveInfoType Crypto\_GeneralTypes.h Crypto\_ProcessingType Crypto\_GeneralTypes.h Crypto\_ServiceInfoType Rte\_Csm\_Type.h Crypto\_KeyStatusType Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType Rte\_NvM\_Type.h NvM\_BlockIdType Rte\_NvM\_Type.h NvM\_BlockRequestType Rte\_NvM\_Type.h NvM\_InitBlockRequestType

Rte\_NvM\_Type.h NvM\_RequestResultType

40 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Std\_Types.h Std\_VersionInfoType

Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInputOutputType Crypto\_GeneralTypes.h Crypto\_JobRedirectionInfoType

<span id="page-39-1"></span>**8.1 Imported types**

Csm

NvM

c*()*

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

<span id="page-40-0"></span>**8.2 Type definitions**

d

*Range*

<span id="page-40-1"></span>**8.2.1 Extension to Std\_ReturnType**

<span id="page-40-10"></span>CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_READ\_

CRYPTO\_E\_KEY\_WRITE\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

CRYPTO\_E\_CUSTOM\_

definition from the CSM module (see [SWS\_Csm\_00122]).

EXHAUSTED

<span id="page-40-8"></span>FAIL

<span id="page-40-9"></span>FAIL

<span id="page-40-4"></span>VALID

<span id="page-40-5"></span>AVAILABLE

<span id="page-40-7"></span>MISMATCH

<span id="page-40-12"></span>ERROR

*Available via* Crypto\_GeneralTypes.h

c*[\(SRS\\_CryptoStack\\_00095\)](#page-12-8)* Note:

*Description* –

to debugger connection).

that has not been initialized".)

<span id="page-40-11"></span>CRYPTO\_E\_JOB\_ CANCELED

<span id="page-40-2"></span>**[SWS\_Crypto\_91018] Definition of Std\_ReturnType-extension for module Crypto**

CRYPTO\_E\_BUSY 0x02 The service request failed

CRYPTO\_E\_KEY\_EMPTY 0x0D The service request failed

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-40-5) is meant to indicate that required key elements of a key in the context of a specific Crypto Primitive or key management function have been programmed before but at least one of these key elements cannot be accessed at the moment (for instance it is temporarily not accessible, e.g. when the key is disabled due

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6) is meant to indicate that the referred key content has not been written so far and has no default value (For example, in SHE 1.1, the error code ERC\_KEY\_EMPTY would be returned then, "if the application attempts to use a key

Furthermore, it should be noted, that the Crypto Stack API uses the key element index

41 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-40-3"></span>0x04 The service request failed

0x06 The service request failed

0x07 The service request failed

0x08 The service request failed

0x09 The service request failed

0x0A The service request failed

<span id="page-40-6"></span>0x0C The service request failed

0x0E Custom processing failed.

match.

canceled.

key element.

<span id="page-41-0"></span>**8.2.2 Crypto\_ConfigType**

*Kind* Structure

*Available via* Crypto.h

<span id="page-41-1"></span>**8.3 Function definitions**

c*[\(SRS\\_BSW\\_00414\)](#page-12-9)*

<span id="page-41-2"></span>**8.3.1 General API**

<span id="page-41-3"></span>**8.3.1.1 Crypto\_Init**

*Service Name* Crypto\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

null pointer value.

pointer value.c*[\(SWS\\_BSW\\_00050\)](#page-12-12)*

*Syntax* void Crypto\_Init (

)

*Return value* void – *Description* Initializes the Crypto Driver.

*Elements*

*Name* Crypto\_ConfigType

<span id="page-41-5"></span>**[SWS\_Crypto\_91016] Definition of datatype Crypto\_ConfigType** d

specific.

*Comment* The content of the configuration data structure is implementation

<span id="page-41-7"></span>implementation specific *Type* –

This is a list of functions provided for upper layer modules.

<span id="page-41-4"></span>**[SWS\_Crypto\_91000] Definition of API function Crypto\_Init** d

[const Crypto\\_ConfigType\\*](#page-41-7) configPtr

<span id="page-41-6"></span>**[SWS\_Crypto\_00215]** dThe Configuration pointer configPtr shall always have a null

The Configuration pointer configPtr is currently not used and shall therefore be set to

42 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*Parameters (in)* configPtr Pointer to a selected configuration structure

c*[\(SRS\\_BSW\\_00101,](#page-12-10) [SRS\\_BSW\\_00358,](#page-12-11) [SRS\\_BSW\\_00414\)](#page-12-9)*

*Description* Configuration data structure of CryIf module

**[SWS\_Crypto\_00198]** dIf during initialization of the Crypto Driver the value of a persistent key could not be loaded, the Crypto Driver shall set the state of the corresponding

Note: After initialization of the Crypto Driver and before the application starts, the application should consider to check the state of the configured keys and to implement

**[SWS\_Crypto\_00045]** dIf the initialization of the Crypto Driver fails, the Crypto shall

<span id="page-42-3"></span>**[SWS\_Crypto\_91001] Definition of API function Crypto\_GetVersionInfo** d

<span id="page-42-5"></span>Std\_VersionInfoType\* versioninfo

*Parameters (in)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Crypto\_00047]** dIf the parameter versioninfo is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_GetVersion-](#page-42-5)

5

43 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

an appropriate handling if the key's state is invalid.

report CRYPTO\_E\_INIT\_FAILED to the DET.c*()*

*Syntax* void Crypto\_GetVersionInfo (

)

*Return value* void –

*Description* Returns the version information of this module.

*Syntax* Std\_ReturnType Crypto\_ProcessJob (

<span id="page-42-4"></span>uint32 objectId, Crypto\_JobType\* job

[Info](#page-42-5) shall report CRYPTO\_E\_PARAM\_POINTER to the DET.c*()*

**[SWS\_Crypto\_91003] Definition of API function Crypto\_ProcessJob** d

<span id="page-42-0"></span>**8.3.1.2 Crypto\_GetVersionInfo**

*Service Name* Crypto\_GetVersionInfo

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

<span id="page-42-1"></span>**8.3.2 Job Processing Interface**

*Service Name* Crypto\_ProcessJob

)

<span id="page-42-2"></span>**8.3.2.1 Crypto\_ProcessJob**

c*[\(SRS\\_BSW\\_00407\)](#page-12-13)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

key to invalid.c*()*

job and primitive relevant information but also pointer to result

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypro Driver Object is busy or

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-40-4): Request failed, the key is not valid [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-40-7): Request failed, a key

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-40-8): The service request failed,

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-40-9): The service request failed

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-40-5): Request failed, at least one

[CRYPTO\\_E\\_ENTROPY\\_EXHAUSTED](#page-40-10): Request failed, the entropy

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-40-11): The service request failed because

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

[CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-40-12): Custom processing failed

because key element extraction is not allowed

4

*Parameters (inout)* job Pointer to the configuration of the job. Contains structures with

buffers.

queue is full

is exhausted

c*()* This Interface has a different behavior depending on the content of the job param-

Depending on this configuration, other input parameters within the job need to be set, in order to call this function successfully. I.e. the MAC Generate crypto primitive requires

**[SWS\_Crypto\_00057]** dIf the module is not initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_ProcessJob](#page-42-4) shall report

**[SWS\_Crypto\_00058]** dIf the parameter objectId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_ProcessJob](#page-42-4)

**[SWS\_Crypto\_00059]** dIf the parameter job is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_ProcessJob](#page-42-4) shall

**[SWS\_Crypto\_00064]** dIf the parameter job->jobPrimitiveInfo->primitiveInfo->service

if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-42-4) [ProcessJob](#page-42-4) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_-

44 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.c*()*

source key element

E\_NOT\_OK: Request failed

element has the wrong size

because the writing access failed

required key element is not available.

the synchronous Job has been canceled

*Parameters (in)* objectId Holds the identifier of the Crypto Driver Object.

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Performs the crypto primitive, that is configured in the job parameter.

a key, a plaintext to be used, and a buffer for the generated MAC.

CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

is not supported by the Crypto Driver Object and

NOT\_OKc*()*

*Service ID [hex]* 0x03

*Parameters (out)* None

*Available via* Crypto.h

eter (i.e. the type of crypto service).

*Reentrancy* Reentrant

*Sync/Async* Depends on configuration

**[SWS\_Crypto\_00202]** dIf the parameter job->jobPrimitiveInfo->primitiveInfo- >service is set to CRYPTO\_KEYDERIVE, the parameter job->targetCryptoKeyId must be in range; else the function [Crypto\\_ProcessJob](#page-42-4) shall report

<span id="page-44-0"></span>**[SWS\_Crypto\_00065]** dIf job->jobPrimitiveInfo->primitiveInfo->service is set to CRYPTO\_HASH or CRYPTO\_MACGENERATE, and the parameter job- >jobPrimitiveInputOutput->outputLengthPtr is smaller than the result length of the chosen algorithm, the most significant bits of the result shall be placed to the available buffer referenced by job->jobPrimitiveInputOutput->outputPtr as a truncated

<span id="page-44-1"></span>**[SWS\_Crypto\_00252]** dIf job->jobPrimitiveInfo->primitiveInfo->service is set to CRYPTO\_RANDOMGENERATE and the parameter job->jobPrimitiveInputOutput- >outputLengthPtr is smaller than the result length of the chosen algorithm, arbitrary bits of the result of the algorithm shall be placed to the available buffer referenced by

**[SWS\_Crypto\_00067]** dIf the parameter job->jobPrimitiveInfo->primitiveInfo- >algorithm (with its variation in family, keyLength and mode) is not supported by the Crypto Driver Object and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_ProcessJob](#page-42-4) shall report CRYPTO\_E\_PARAM\_HANDLE

Depending of the crypto service configured in job->jobPrimitiveInfo-> primitiveInfo- >service, different parameters of job->jobPrimitiveInput are required to be set with valid values. The table in [\[SWS\\_Crypto\\_00071\]](#page-46-0) specifies which parameters are required or optional for a service in different modes. The following requirements specify the be-

**[SWS\_Crypto\_00070]** dIf a pointer to a buffer is required as an argument, but it is a null pointer, the [Crypto\\_ProcessJob](#page-42-4) function shall report CRYPTO\_E\_PARAM\_POINTER to the DET if development error detection for the

**[SWS\_Crypto\_00142]** dIf a length information is required for processing a service request, either as variable or pointer, but the indicated length value is zero, and if development error detection for the Crypto Driver is enabled, the [Crypto\\_ProcessJob](#page-42-4) function report CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.c*()*

**[SWS\_Crypto\_00228]** dIf job->jobPrimitiveInputOutput->mode is set to CRYPTO\_OPERATIONMODE\_SAVE\_CONTEXT or CRYPTO\_OPERATIONMODE\_RESTORE\_CONTEXT the crypto driver shall check if CryptoPrimitive/CryptoPrimitiveSupportContext is set to TRUE. If not, the function

**[SWS\_Crypto\_00229]** dIf job->jobPrimitiveInputOutput->mode is set to CRYPTO\_OPERATIONMODE\_SAVE\_CONTEXT the crypto driver is called, then first the length of job->outputPtr provided with job->outputLengthPtr shall be checked if all context relevant data can be stored. If not, the function shall return E\_NOT\_OK.c*()*

45 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_E\_PARAM\_HANDLE to DET and return E\_NOT\_OKc*()*

job->jobPrimitiveInputOutput->outputPtr as a truncated output.c*()*

to the DET and return E\_NOT\_OK.c*()*

shall return E\_NOT\_OK.c*()*

havior if a required member is a null pointer.

Crypto Driver is enabled, and return E\_NOT\_OK.c*()*

output.c*()*

**[SWS\_Crypto\_00230]** dTo save the context the crypto driver object shall store all relevant workspace data of the currently active primitive that was modified by previously processed START and UPDATE operation and shall place them into job->outputPtr (so-called snapshot of context data). The length of the provided data shall be written to the memory where job->outputLengthPtr references to. The function shall return E\_OK

The context data shall contain all data that is needed to restore a workspace with this data, so that the crypto primitive can resume the operation at exactly this point. For example, if a MAC calculation is currently processed, all internal data of the workspace shall be provided so that subsequent update and finish operation provides the same MAC as if the job is newly setup, e.g. with a START operation, the context is restored and the same set of data is provided when the context snapshot was saved. This shall

**[SWS\_Crypto\_00231]** dIf job->jobPrimitiveInputOutput->mode is set to CRYPTO\_OPERATIONMODE\_RESTORE\_CONTEXT when the crypto driver is called, then first job->inputLength shall be checked if the length of the provided context data is large enough for the currently active primitive. If not, the function shall return E\_NOT\_OK and shall leave the current state untouched. If enough data are provided, the data from job->inputPtr shall be extracted and copied to the right place in the current workspace. If the workspace has been successfully restored the function shall

The provision of context data to software components can have high security impacts. A thorough security analysis should be made before this feature is activated and used. At least, it bears the risk of leaking key material to a malicious caller of this function.

It is up to the crypto driver (object) to perform a consistency check or to encrypt, respectively decrypt the context data. But for security reason it is highly recommended

46 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

if the operation was successful.c*()*

result in the same MAC.

return E\_ OK.c*()*

to use encryption.

Note:

Note:

secondaryOutputLengthPtr

<span id="page-46-0"></span>**[SWS\_Crypto\_00071]** d

inputPtr / \*\*redirected

 input inputLength

secondaryInputPtr

RANDOMGENERATE FC FC

and it can also be influenced by the parameter processing order.

C: member required for Context Save/Restore operation.

\*: Service names are derived from Crypto\_ServiceInfoType (part of job struct)

 / \*\*redirected secondaryInputLength

tertiaryInputPtr

HASH UGC UGC FC FC SUFC MACGENERATE UGC UGC FC FC SUFC MACVERIFY UGC UGC F F C F SUFC ENCRYPT UGC UGC UFC UFC SUFC DECRYPT UGC UGC UFC UFC SUFC AEADENCRYPT VGC VGC VG VG UFC UFC F F SUFC AEADDECRYPT UGC UGC VG VG F F VFC VFC F SUFC SIGNATUREGENERATE UGC UGC FC FC SUFC SIGNATUREVERIFY UGC UGC F F C C F SUFC

CUSTOM ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV

\*\*: In case of input redirection the corresponding key element is used as input instead of the

\*\*\*: In case of output redirection the corresponding key element is used as output instead of

\*\*\*: Which parameter is optional or not may depend on the actual algorithm implementation

**[SWS\_Crypto\_00072]** dAll crypto services listed in Crypto\_ServiceInfoType except of CRYPTO\_HASH, and CRYPTO\_RANDOMGENERATE require a key represented as a

47 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

 / \*\*redirected

 input tertiaryInputLength

outputPtr

 /

\*\*\*redirected

 output outputLengthPtr

secondaryOutputPtr/

\*\*\*redirected

 output

 input

Member \ Service\*

inputBuffer.

c*()*

the outputBuffer

key identifier.c*()*

S: member required in Start mode. U: member required in Update mode. F: member required in Finish mode.

Z: member optional in Start mode. G: member optional in Finish mode. V: member optional in Update mode. AUTOSAR CP R23-11

verifyPtr

mode

CryIf KeyId

**[SWS\_Crypto\_00073]** d

Input\*\*

MACVERIFY plaintext MAC to be

AEADENCRYPT plaintext associated

AEADDECRYPT ciphertext associated

SIGNATUREVERIFY plaintext signature

Secondary

verified

Data

Data

to be verified

RANDOMSEED Seed KeyId KEYGENERATE KeyId

KEYSETVALID KeyId KEYSETINVALID KeyId

Input

KEYDERIVE KeyId Target

Tertiary Input

In this table the content of the different input and output buffers of

\*\*: In case of input redirection the corresponding key element is used as input instead of the

\*\*\*: In case of output redirection the corresponding key element is used as output instead of

48 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

HASH plaintext generated

MACGENERATE plaintext generated

ENCRYPT plaintext encrypted

DECRYPT ciphertext decrypted

SIGNATUREGENERATE plaintext generated

RANDOMGENERATE Generated

Partner's Public Value

CUSTOM Input Secondary

job.jobPrimitiveInputOutputType are specified:

\*: Service names are derived from Crypto\_ServiceInfoType.

 Input\*\* Tertiary Input\*\*

Tag to be verified

Output\*\*\*

hash

MAC

ciphertext

plaintext

encrypted ciphertext

decrypted Plaintext

signature

random

Public Value

Output Secondary

Output

Secondary

generated Tag

 Output\*\*\*

Parameter \ Service\*

KEYEXCHANGE CALCPUBVAL

KEYEXCHANGE CALCSECRET

inputBuffer.

c*()*

the output buffer

AUTOSAR CP R23-11

Target CryIf KeyId

KeyId

KeyId

KeyId

KeyId

KeyId Target

If no errors are detected by the Crypto Driver, the Crypto Driver processes the crypto

**[SWS\_Crypto\_00134]** dIf the crypto primitive requires input data, its memory location

On calling [Crypto\\_ProcessJob](#page-42-4), the length of this data is stored in job-

This applies analogously to job->jobPrimitiveInput.secondaryInputPtr and job->jobPrimitiveInput.secondaryInputLength respectively job-

job->jobPrimitiveInput.tertiaryInputLength, if they shall be used for the chosen crypto

If the input is redirected to a key element, the input buffer of the respective key element

**[SWS\_Crypto\_00203]** dIf job->jobRedirectionInfoRef is not a NULLPTR and the configuration bit for the inputRedirection, secondaryInputRedirection and/or tertiaryInputRedirection is set within job-> jobRedirectionInfoRef->redirectionConfig, then the corresponding key element buffer located by job-> jobRedirectionInfoRef->inputKeyId+ job-> jobRedirectionInfoRef->inputKeyElementId, job-> jobRedirectionInfoRef- >secondaryInputKeyId+ job-> jobRedirectionInfoRef->secondaryInputKeyElementId, and/or jobRedirectionInfoRef->tertiaryInputKeyId+ job-> jobRedirectionInfoRef-

Any data provided by the input parameter of the function interface shall be ignored.c*()*

**[SWS\_Crypto\_00135]** dIf the crypto primitive requires a buffer for the result, its memory location is referred by the pointer job->jobPrimitiveInput.outputPtr. On calling this function, job->jobPrimitiveInput. outputLengthPtr shall contain the size of the associated buffer. When the request has finished, the actual length of the returned value shall

This applies analogously to job->jobPrimitiveInput.secondaryOutputPtr and job- >jobPrimitiveInput.secondaryOutputLengthPtr, if they shall be used for the chosen

If the output is redirected to a key element, the output buffer of the respective key

**[SWS\_Crypto\_00204]** dIf job->jobRedirectionInfoRef is not a NULLPTR and the configuration bit for the outputRedirection and/or secondaryoutputRedirection is set within job-> jobRedirectionInfoRef->redirectionConfig, then the corresponding key element buffer located by job-> jobRedirectionInfoRef- >outputKeyId + job-> jobRedirectionInfoRef->outputKeyElementId and/or job-> jobRedirectionInfoRef->secondaryOutputKeyId + job-> jobRedirectionInfoRef- >secondaryOutputKeyElementId shall be used as output. The length of the respective

49 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

key element shall be set according to the length of the output.c*()*

service, configured in job, with the underlying hardware or software solutions.

is referred by the pointer job->jobPrimitiveInput.inputPtr.

>tertiaryInputKeyElementId and its length shall be used.

>jobPrimitiveInput.inputLength.

primitive.

be stored.

crypto primitive.

element has to be used instead.c*()*

has to be used.c*()*

>jobPrimitiveInput.tertiaryinputPtr and

**[SWS\_Crypto\_00141]** dIf the random generator service is chosen and the corresponding entropy, the function shall return [CRYPTO\\_E\\_ENTROPY\\_EXHAUSTED](#page-40-10). The function [Crypto\\_ProcessJob](#page-42-4) shall additionally report the runtime error

**[SWS\_Crypto\_00122] Definition of API function Crypto\_CancelJob** d

*Parameters (in)* objectId Holds the identifier of the Crypto Driver Object.

*Return value* Std\_ReturnType E\_OK: Request successful, job has been removed.

*Parameters (inout)* job Pointer to the configuration of the job. Contains structures with

*Description* This interface removes the provided job from the queue and cancels the processing of the job if

**[SWS\_Crypto\_00123]** dIf development error detection for the Crypto Driver is enabled: The function [Crypto\\_CancelJob](#page-49-2) shall raise the error CRYPTO\_E\_UNINIT and re-

**[SWS\_Crypto\_00124]** dIf development error detection for the Crypto Driver is enabled: The function [Crypto\\_CancelJob](#page-49-2) shall raise the error CRYPTO\_E\_PARAM\_HANDLE

**[SWS\_Crypto\_00125]** dIf development error detection for the Crypto Driver is enabled: The function [Crypto\\_CancelJob](#page-49-2) shall raise the error CRYPTO\_E\_PARAM\_POINTER and return E\_NOT\_OK if the parameter job is a

**[SWS\_Crypto\_00214]** dIf no errors are detected by Crypto Driver and the driver does currently not process this job, the service [Crypto\\_CancelJob](#page-49-2) shall return E\_OK with-

50 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

job and primitive relevant information.

E\_NOT\_OK: Request failed, job couldn't be removed.

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-40-11): The job has been cancelled but is still processed. No results will be returned to the application.

CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED.c*()*

*Syntax* Std\_ReturnType Crypto\_CancelJob (

*Reentrancy* Reentrant but not for same Crypto Driver Object

possible.

turn E\_NOT\_OK if the module is not yet initialized.c*()*

and return E\_NOT\_OK if the parameter objectId is out or range.c*()*

)

<span id="page-49-2"></span>uint32 objectId, Crypto\_JobType\* job

<span id="page-49-0"></span>**8.3.3 Job Cancellation Interface**

*Service Name* Crypto\_CancelJob

<span id="page-49-1"></span>**8.3.3.1 Crypto\_CancelJob**

*Service ID [hex]* 0x0e

*Parameters (out)* None

*Available via* Crypto.h

c*()*

null pointer.c*()*

out any processing.c*()*

*Sync/Async* Synchronous

**[SWS\_Crypto\_00143]** dIf no errors are detected by Crypto Driver and the driver is able to cancel the job immediately, the service [Crypto\\_CancelJob](#page-49-2) shall remove the job from the queue and cancel the job in the hardware. If the cancellation is successful

Especially hardware implementations may not support a cancelation. If [Crypto\\_-](#page-49-2) [CancelJob](#page-49-2) is called and immediate cancelation is not possible at least all results and notifications of the job shall be suppressed. The caller can be sure, that there will be

<span id="page-50-1"></span>**[SWS\_Crypto\_00183]** dIf no errors are detected by Crypto Driver and the driver is not able to cancel the job (e.g. due to hardware limitations), the service [Crypto\\_-](#page-49-2)

[\[SWS\\_Crypto\\_00183\]](#page-50-1) should not have any effect on the job processing in the Crypto Driver. The processing should be completed as any other regular job. The CSM guar-

If the actual key element to be modified is directly mapped to flash memory, there could be a bigger delay when calling the key management functions (synchronous operation)

**[SWS\_Crypto\_00145]** dIf the underlying crypto hardware does not allow execution of key management functions at the same time as processing a job, the key management functions shall wait while the current job is executed and start the processing of the key

It has to be ensured, that the jobs are processed fast enough to avoid that the key

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

51 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

E\_OK shall be returned, otherwise it shall return E\_NOT\_OK.c*()*

no (intermediate) results by callback or synchronous result value.

antees that the result buffer pointer is valid until the job is finished.

[CancelJob](#page-49-2) shall return [CRYPTO\\_E\\_JOB\\_CANCELED](#page-40-11).c*()*

<span id="page-50-0"></span>**8.3.4 Key Management Interface**

management function afterwards.c*()*

management function has to wait for a long time.

Note:

Note:

Note:

Note:

jobs.

<span id="page-51-0"></span>**8.3.4.1 Key Setting Interface**

CRYPTO\_WA\_ENCRYPTED.c*()*

SHE-keys in the format M1M2M3.

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c*()* Note:

function.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Crypto\_KeyElementSet

)

*Syntax* Std\_ReturnType Crypto\_KeyElementSet (

<span id="page-51-1"></span>uint32 cryptoKeyId, uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Sets the given key element bytes to the key identified by cryptoKeyId.

shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

**8.3.4.1.1 Crypto\_KeyElementSet**

**[SWS\_Crypto\_00223]** dThe crypto driver shall only perform this operation if CryptoKeyElement/CryptoKeyElementWriteAccess is set to CRYPTO\_WA\_ALLOWED or

Note: If the key element references a SHE-key, it is recommended to set CryptoKeyElementWriteAccess to CRYPTO\_WA\_ENCRYPTED. The key itself must be provided as

> cryptoKeyId Holds the identifier of the key whose key element shall be set. keyElementId Holds the identifier of the key element which shall be set. keyPtr Holds the pointer to the key data which shall be set as key

> > element.

keyLength Contains the length of the key element in bytes.

access was denied

This service works synchronously. However, it is possible that the underlying key material is resident in the flash memory. Hence it may take some time to execute this

**[SWS\_Crypto\_00075]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-51-1)

52 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-40-9):Request failed because write

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-40-5): Request failed, the requested key element of the requested key is not available [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-40-7): Request failed, key element

size does not match size of provided data

**[SWS\_Crypto\_91004] Definition of API function Crypto\_KeyElementSet** d

**[SWS\_Crypto\_00076]** dIf cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-51-1) shall

**[SWS\_Crypto\_00077]** dIf parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-51-1)

**[SWS\_Crypto\_00078]** dIf the parameter keyPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-51-1) shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.c*()*

**[SWS\_Crypto\_00079]** dIf keyLength is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-51-1) shall report

**[SWS\_Crypto\_00146]** dIf keyLength is smaller than the size of the key element, and the key element is not configured to allow partial access, the function [Crypto\\_-](#page-51-1)

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.c*()*

[KeyElementSet](#page-51-1) shall return [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-40-7).c*()*

**[SWS\_Crypto\_91014] Definition of API function Crypto\_KeySetValid** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key which shall be set to valid.

**[SWS\_Crypto\_00196]** dIf the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeySetValid](#page-52-0) shall report

**[SWS\_Crypto\_00197]** dIf parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeySetValid](#page-52-0)

53 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypro Driver Object is busy

**8.3.4.1.2 Crypto\_KeySetValid**

*Service Name* Crypto\_KeySetValid

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType Crypto\_KeySetValid (

<span id="page-52-0"></span>uint32 cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

*Description* Sets the key state of the key identified by cryptoKeyId to valid.

If no errors are detected by Crypto Driver, the service [Crypto\\_KeySetValid](#page-52-0) sets the

*Parameters (in)* cryptoKeyId Holds the identifier of the key for which the status shall be set to invalid.

**[SWS\_Crypto\_00236]** dIf the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeySetInvalid](#page-53-1) shall

**[SWS\_Crypto\_00237]** dIf parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeySetInvalid](#page-53-1)

**[SWS\_Crypto\_00238]** dIf no errors are detected by Crypto Driver, the service

**[SWS\_Crypto\_00222]** dThe crypto driver shall only perform this operation if CryptoKeyElement/CryptoKeyElementReadAccess is set to CRYPTO\_RA\_ALLOWED or

Note: Reading keys from SHE hardware is not possible, except if it is a SHE RAM-Key. In this case, reading the SHE key will provide M1M2M3. The key element should be

54 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[Crypto\\_KeySetInvalid](#page-53-1) sets the status of key cryptoKeyId to invalid.c*()*

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypro Driver Object is busy

**[SWS\_Crypto\_91020] Definition of API function Crypto\_KeySetInvalid** d

key cryptoKeyId to "valid".

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**8.3.4.1.3 Crypto\_KeySetInvalid**

*Service Name* Crypto\_KeySetInvalid

<span id="page-53-1"></span>)

report CRYPTO\_E\_UNINIT to the DET.c*()*

<span id="page-53-0"></span>**8.3.4.2 Key Extraction Interface**

**8.3.4.2.1 Crypto\_KeyElementGet**

set to CRYPTO\_RA\_ENCRYPTED in this case.

CRYPTO\_RA\_ENCRYPTED.c*()*

*Syntax* Std\_ReturnType Crypto\_KeySetInvalid ( uint32 cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET.c*()*

*Description* Sets invalid for the status of the key identified by cryptoKeyId.

**[SWS\_Crypto\_91006] Definition of API function Crypto\_KeyElementGet** d

cryptoKeyId Holds the identifier of the key whose key element shall be

E\_NOT\_OK: Request failed

access was denied

source key element

store the key element in the memory location pointed by the result pointer. Note: If the actual key element is directly mapped to flash memory, there could be a bigger delay when calling this

keyElementId Holds the identifier of the key element which shall be returned.

data that has been stored shall be stored.

information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount of

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-40-5): Request failed, the requested key element of the requested key is not available [CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-40-8): Request failed because read

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

returned.

*Parameters (inout)* resultLengthPtr Holds a pointer to a memory location in which the length

*Parameters (out)* resultPtr Holds the pointer of the buffer for the returned key element

*Description* This interface shall be used to get a key element of the key identified by the cryptoKeyId and

**[SWS\_Crypto\_00085]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementGet](#page-54-0) shall

**[SWS\_Crypto\_00086]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementGet](#page-54-0)

**[SWS\_Crypto\_00087]** dIf the parameter keyElementId is not contained in the respective key type and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementGet](#page-54-0) shall report CRYPTO\_E\_PARAM\_HANDLE to the

**[SWS\_Crypto\_00088]** dIf the parameter resultPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementGet](#page-54-0)

55 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_POINTER the DET and return E\_NOT\_OK.c*()*

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

*Service Name* Crypto\_KeyElementGet

*Service ID [hex]* 0x06

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Crypto.h

DET and return E\_NOT\_OK.c*()*

c*()*

)

*Syntax* Std\_ReturnType Crypto\_KeyElementGet (

<span id="page-54-0"></span>uint32 cryptoKeyId, uint32 keyElementId, uint8\* resultPtr, uint32\* resultLengthPtr

*Return value* Std\_ReturnType E\_OK: Request successful

function (synchronous operation).

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

**[SWS\_Crypto\_00089]** dIf the parameter resultLengthPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-54-0) [KeyElementGet](#page-54-0) shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return

**[SWS\_Crypto\_00090]** dIf the value, which is pointed by resultLengthPtr is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-54-0) [KeyElementGet](#page-54-0) shall report CRYPTO\_E\_PARAM\_VALUE to the DET and return

If no errors are detected by Crypto Driver, the service [Crypto\\_KeyElementGet](#page-54-0) retrieves the value of the key element and store it in the buffer, which is pointed by the

**[SWS\_Crypto\_00092]** dThe pointer resultPtr holds the memory location, where the data of the key element shall be stored. On calling this function, resultLengthPtr shall contain the size of the buffer provided by resultPtr. When the request has finished, the

**[SWS\_Crypto\_91019] Definition of API function Crypto\_KeyGetStatus** d

Crypto\_KeyStatusType\* keyStatusPtr

*Parameters (in)* cryptoKeyId Holds the identifier of the key for which the key state shall be returned.

*Parameters (out)* keyStatusPtr Contains the pointer to the data where the status of the key shall be stored.

**[SWS\_Crypto\_00232]** dIf the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGetStatus](#page-55-1) shall

56 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

E\_NOT\_OK: Request failed

actual length of the returned value shall be stored.c*()*

*Syntax* Std\_ReturnType Crypto\_KeyGetStatus (

<span id="page-55-1"></span>uint32 cryptoKeyId,

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Returns the key state of the key identified by cryptoKeyId.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

<span id="page-55-0"></span>**8.3.4.3 Key Status Interface**

**8.3.4.3.1 Crypto\_KeyGetStatus**

*Service Name* Crypto\_KeyGetStatus

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* Crypto.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

E\_NOT\_OK.c*()*

E\_NOT\_OK.c*()*

resultPtr.

**[SWS\_Crypto\_00233]** dIf parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGetStatus](#page-55-1)

**[SWS\_Crypto\_00234]** dIf the parameter keyPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGetStatus](#page-55-1) shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.c*()*

**[SWS\_Crypto\_00235]** dIf no errors are detected by the Crypto Driver, the status of the key shall be placed into keyStatusPtr. If the key is in valid state, the value CRYPTO\_KEYSTATUS\_VALID shall be reported. If the key is currently not valid, the

**[SWS\_Crypto\_00148] Definition of API function Crypto\_KeyElementCopy** d

cryptoKeyId Holds the identifier of the key whose key element shall be the

targetCryptoKeyId Holds the identifier of the key whose key element shall be the

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

keyElementId Holds the identifier of the key element which shall be the source

source element.

for the copy operation.

destination element.

5

57 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

status CRYPTO\_KEYSTATUS\_INVALID shall be reported.c*()*

*Syntax* Std\_ReturnType Crypto\_KeyElementCopy ( uint32 cryptoKeyId, uint32 keyElementId, uint32 targetCryptoKeyId, uint32 targetKeyElementId

<span id="page-56-0"></span>**8.3.4.4 Key Copying Interface**

**8.3.4.4.1 Crypto\_KeyElementCopy**

*Service Name* Crypto\_KeyElementCopy

<span id="page-56-1"></span>)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

4

available

*Description* Copies a key element to another key element in the same crypto driver. Note: If the actual key

**[SWS\_Crypto\_00149]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementCopy](#page-56-1)

**[SWS\_Crypto\_00150]** dIf cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementCopy](#page-56-1) shall

**[SWS\_Crypto\_00151]** dIf targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementCopy](#page-56-1)

**[SWS\_Crypto\_00152]** dIf parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElement-](#page-56-1)[Copy](#page-56-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

**[SWS\_Crypto\_00153]** dIf parameter targetKeyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-56-1) [KeyElementCopy](#page-56-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return

**[SWS\_Crypto\_00154]** dIf no errors are detected by the Crypto Driver, the function shall copy the key element referenced by keyElementId in the key referenced by cryptoKeyId to the key element referenced by targetKeyElementId in the key referenced by

58 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

extract key element

write key element

source key element

sizes are not compatible

element is directly mapped to flash memory, there could be a bigger delay when calling this

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-40-5): Request failed, the requested key element of at least one requested key is not

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-40-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-40-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-40-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

*Return value* Std\_ReturnType E\_OK: Request successful

function (synchronous operation)

shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

*Available via* Crypto.h

c*()*

*()*

E\_NOT\_OK.c*()*

targetCryptoKeyId.c*()*

**8.3.4.4.2 Crypto\_KeyElementCopyPartial**

*Service Name* Crypto\_KeyElementCopyPartial

)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c*()*

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Crypto\_KeyElementCopyPartial ( uint32 cryptoKeyId, uint32 keyElementId,

> <span id="page-58-0"></span>uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength, uint32 targetCryptoKeyId, uint32 targetKeyElementId

d

**[SWS\_Crypto\_91015] Definition of API function Crypto\_KeyElementCopyPartial**

cryptoKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

keyElementSourceOffset This is the offset of the of the source key element indicating the start index of the copy operation. keyElementTargetOffset This is the offset of the of the target key element indicating the start index of the copy operation.

targetCryptoKeyId Holds the identifier of the key whose key element shall be the

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

E\_NOT\_OK: Request failed

available

*Description* Copies a key element to another key element in the same crypto driver. The keyElementSource

59 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

delay when calling this function (synchronous operation).

extract key element

write key element

source key element

destination. The offset of the target key is also specified with this function.

sizes are not compatible

Offset and keyElementCopyLength allows to copy just a part of the source key element into the

Note: If the actual key element is directly mapped to flash memory, there could be a bigger

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-40-5): Request failed, the requested key element of at least one requested key is not

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-40-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-40-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-40-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

source element.

for the copy operation.

keyElementCopyLength Specifies the number of bytes that shall be copied.

destination element.

**[SWS\_Crypto\_00205]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElement-](#page-58-0)[CopyPartial](#page-58-0) shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

**[SWS\_Crypto\_00206]** dIf cryptoKeyId, keyElementId , targetKeyElementId or targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementCopyPartial](#page-58-0) shall report

**[SWS\_Crypto\_00207]** dIf the total length of the key element specified with keyElementId of the key referenced by cryptoKeyId is smaller than keyElementSourceOffset + keyElementCopyLength [Crypto\\_KeyElementCopyPartial](#page-58-0) shall return [CRYPTO\\_-](#page-40-7)

**[SWS\_Crypto\_00208]** dIf the maximum available buffer of the key element specified with targetKeyElementId of the key referenced by targetCryptoKeyId is smaller than keyElementTargetOffset + keyElementCopyLength, the function [Crypto\\_KeyEle-](#page-58-0)

**[SWS\_Crypto\_00209]** dIf no errors are detected by the Crypto Driver, the function [Crypto\\_KeyElementCopyPartial](#page-58-0) shall copy a part of the key element referenced by keyElementId of the key referenced by cryptoKeyId with the offset of keyElementSourceOffset and with the length specified by keyElementCopyLength to the key element referenced by targetKeyElementId of the key referenced by targetCryp-

**[SWS\_Crypto\_00210]** dIf the current length of the target key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), the key element

**[SWS\_Crypto\_00211]** dIf the current length of the target key element is lower than (keyElementTargetOffset + keyElementCopyLength) and the maximum length of the key element is greater or equal than (keyElementTargetOffset + keyElementCopy-Length), then the source data shall be copied into the target key element and the

5

60 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

length shall be set to (keyElementTargetOffset + keyElementCopyLength).c*()*

**[SWS\_Crypto\_00155] Definition of API function Crypto\_KeyCopy** d

<span id="page-59-0"></span>uint32 cryptoKeyId, uint32 targetCryptoKeyId

CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

[mentCopyPartial](#page-58-0) shall return [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-40-7).c*()*

*()*

[E\\_KEY\\_SIZE\\_MISMATCH](#page-40-7).c*()*

length remains unchanged.c*()*

**8.3.4.4.3 Crypto\_KeyCopy**

*Service ID [hex]* 0x10

*Service Name* Crypto\_KeyCopy

*Syntax* Std\_ReturnType Crypto\_KeyCopy (

)

toKeyId.c*()*

4

source element.

destination element.

extract key element

write key element

source key element

*Description* Copies a key with all its elements to another key in the same crypto driver. Note: If the actual

**[SWS\_Crypto\_00156]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyCopy](#page-59-0) shall

**[SWS\_Crypto\_00157]** dIf cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyCopy](#page-59-0) shall report

**[SWS\_Crypto\_00158]** dIf targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyCopy](#page-59-0) shall report

**[SWS\_Crypto\_00159]** dIf no errors are detected by the Crypto Driver, the function shall copy all key elements in the key referenced by cryptoKeyId to the key the key

61 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

sizes are not compatible

cryptoKeyId Holds the identifier of the key whose key element shall be the

targetCryptoKeyId Holds the identifier of the key whose key element shall be the

E\_NOT\_OK: Request failed

of the requested keys is not available

key element is directly mapped to flash memory, there could be a bigger delay when calling this

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-40-5): Request failed, at least one

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-40-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-40-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-40-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

referenced by targetCryptoKeyId.c*()*

c*()*

*Parameters (in)*

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

function (synchronous operation)

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

key elements in the given key is stored. On calling this function, this parameter shall contain the size of the buffer provided by key ElementIdsPtr. When the request has finished, the actual number

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy

**8.3.4.4.4 Crypto\_KeyElementIdsGet**

*Service Name* Crypto\_KeyElementIdsGet

<span id="page-61-0"></span>)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Service ID [hex]* 0x11

*Sync/Async* Synchronous

*Available via* Crypto.h

keyElementIdsLengthPtr.

c*()*

Note:

*Syntax* Std\_ReturnType Crypto\_KeyElementIdsGet ( uint32 cryptoKeyId, uint32\* keyElementIdsPtr, uint32\* keyElementIdsLengthPtr

*Return value* Std\_ReturnType E\_OK: Request successful

Crypto Driver to another Crypto Driver by the CRYIF.

**[SWS\_Crypto\_00160] Definition of API function Crypto\_KeyElementIdsGet** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key whose available element ids shall be exported.

*Parameters (inout)* keyElementIdsLengthPtr Holds a pointer to the memory location in which the number of

*Parameters (out)* keyElementIdsPtr Contains the pointer to the array where the ids of the key

**[SWS\_Crypto\_00161]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElemen-](#page-61-0)

**[SWS\_Crypto\_00162]** dIf cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementIdsGet](#page-61-0) shall

If no errors are detected by the Crypto Driver, the function stores all ids of the key elements available in the key identified by cryptoKeyId to an array provided by keyElementIdsPtr. It also stores the number of elements to the value, which is pointed by

This function is needed by the CRYIF when a whole key should be copied from one

62 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[tIdsGet](#page-61-0) shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

*Description* Used to retrieve information which key elements are available in a given key.

of key elements shall be stored.

elements shall be stored.

E\_NOT\_OK: Request failed

<span id="page-62-0"></span>**8.3.4.5 Key Generation Interface**

**8.3.4.5.1 Crypto\_RandomSeed**

*Service Name* Crypto\_RandomSeed

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType Crypto\_RandomSeed (

*Reentrancy* Reentrant, but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.c*()*

<span id="page-62-1"></span>uint32 cryptoKeyId, const uint8\* seedPtr, uint32 seedLength

**[SWS\_Crypto\_91013] Definition of API function Crypto\_RandomSeed** d

cryptoKeyId Holds the identifier of the key for which a new seed shall be

E\_NOT\_OK: Request failed

Furthermore, this function can be used to update the seed state with new entropy

seedPtr Holds a pointer to the memory location which contains the data to

the key identified by cryIfKeyId is "invalid".

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-40-4): Request failed, the key state of

generated.

seedLength Contains the length of the seed in bytes.

*Description* This function generates the internal seed state using the provided entropy source.

**[SWS\_Crypto\_00128]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_RandomSeed](#page-62-1) shall

**[SWS\_Crypto\_00129]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_RandomSeed](#page-62-1)

**[SWS\_Crypto\_00130]** dIf the parameter seedPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_RandomSeed](#page-62-1) shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.c*()*

**[SWS\_Crypto\_00131]** dIf seedLength is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_RandomSeed](#page-62-1) shall report

If no errors are detected by Crypto Driver, the service [Crypto\\_RandomSeed](#page-62-1) feeds the given key with a seed state derived from the entropy source. The internal state of the

63 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

random generator is stored in the key element CRYPTO\_KE\_RANDOM\_SEED.

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

feed the seed.

**8.3.4.5.2 Crypto\_KeyGenerate**

*Service Name* Crypto\_KeyGenerate

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

<span id="page-63-0"></span>**8.3.4.6 Key Derivation Interface**

*Service Name* Crypto\_KeyDerive

*Service ID [hex]* 0x08

*Syntax* Std\_ReturnType Crypto\_KeyDerive (

)

<span id="page-63-2"></span>uint32 cryptoKeyId, uint32 targetCryptoKeyId

**8.3.4.6.1 Crypto\_KeyDerive**

c*()*

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType Crypto\_KeyGenerate (

*Reentrancy* Reentrant but not for the same cryptoKeyId

<span id="page-63-1"></span>uint32 cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Generates new key material store it in the key identified by cryptoKeyId.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

[Crypto\\_KeyGenerate](#page-63-1) generates the corresponding key.c*()*

**[SWS\_Crypto\_91007] Definition of API function Crypto\_KeyGenerate** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key which is to be updated with the

generated value.

E\_NOT\_OK: Request failed

the key identified by cryIfKeyId is "invalid".

source key element

**[SWS\_Crypto\_00094]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGenerate](#page-63-1) shall

**[SWS\_Crypto\_00095]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGenerate](#page-63-1)

**[SWS\_Crypto\_00165]** dIf no errors are detected by Crypto Driver, the service

5

64 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

**[SWS\_Crypto\_91008] Definition of API function Crypto\_KeyDerive** d

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-40-4): Request failed, the key state of

4

*Parameters (in)* cryptoKeyId Holds the identifier of the key which is used for key derivation.

key.

*Description* Derives a new key by using the key elements in the given key identified by the cryptoKeyId. The

**[SWS\_Crypto\_00097]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyDerive](#page-63-2) shall report

**[SWS\_Crypto\_00098]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyDerive](#page-63-2) shall

**[SWS\_Crypto\_00180]** dIf the parameter targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_Key-](#page-63-2)[Derive](#page-63-2) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_-

**[SWS\_Crypto\_00166]** dIf no errors are detected by Crypto Driver, the service [Crypto\\_KeyDerive](#page-63-2) derives a key element with the aid of a salt and a password.c

The key derivation service needs a salt and password to derivate a new key. The salt and the password therefore are stored as key elements in the key referred by

65 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c*()*

given in the key element CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

targetCryptoKeyId Holds the identifier of the key which is used to store the derived

the key identified by cryIfKeyId is "invalid".

given key contains the key elements for the password, salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId. The number of iterations is

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-40-4): Request failed, the key state of

E\_NOT\_OK: Request failed

source key element

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c*()*

OK.c*()*

cryptoKeyId.

*()*

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

<span id="page-65-0"></span>**8.3.4.7 Key Exchange Interface**

**Val** d

**8.3.4.7.1 Crypto\_KeyExchangeCalcPubVal**

*Service Name* Crypto\_KeyExchangeCalcPubVal

)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Service ID [hex]* 0x09

*Sync/Async* Synchronous

*Available via* Crypto.h

c*()*

NOT\_OK.c*()*

turn E\_NOT\_OK.c*()*

*Syntax* Std\_ReturnType Crypto\_KeyExchangeCalcPubVal ( uint32 cryptoKeyId, uint8\* publicValuePtr, uint32\* publicValueLengthPtr

**[SWS\_Crypto\_91009] Definition of API function Crypto\_KeyExchangeCalcPub**

*Parameters (in)* cryptoKeyId Holds the identifier of the key which shall be used for the key

*Parameters (inout)* publicValueLengthPtr Holds a pointer to the memory location in which the public value

*Parameters (out)* publicValuePtr Contains the pointer to the data where the public value shall be stored.

*Description* Calculates the public value for the key exchange and stores the public key in the memory

**[SWS\_Crypto\_00103]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled: The function [Crypto\\_KeyExchangeCal-](#page-65-1)

**[SWS\_Crypto\_00104]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyExchange-](#page-65-1)[CalcPubVal](#page-65-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_-

**[SWS\_Crypto\_00105]** dIf the parameter publicValuePtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyEx](#page-65-1)[changeCalcPubVal](#page-65-1) shall report CRYPTO\_E\_PARAM\_POINTER to the DET and re-

66 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[cPubVal](#page-65-1) shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

location pointed by the public value pointer.

<span id="page-65-1"></span>exchange protocol.

returned value shall be stored.

E\_NOT\_OK: Request failed

the key identified by cryIfKeyId is "invalid".

source key element

length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by public ValuePtr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-40-4): Request failed, the key state of

**[SWS\_Crypto\_00106]** dIf the parameter pubValueLengthPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-65-1) [KeyExchangeCalcPubVal](#page-65-1) shall report CRYPTO\_E\_PARAM\_POINTER to the DET

**[SWS\_Crypto\_00107]** dIf the value, which is pointed by pubValueLengthPtr is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-65-1) [KeyExchangeCalcPubVal](#page-65-1) shall report CRYPTO\_E\_PARAM\_VALUE to the DET and

**[SWS\_Crypto\_00167]** dIf no errors are detected by Crypto Driver, the service [Crypto\\_KeyExchangeCalcPubVal](#page-65-1) calculates the public value of the current job for

**[SWS\_Crypto\_00109]** dThe pointer publicValuePtr holds the memory location, where the data of the public value shall be stored. On calling this function, publicValueLength-Ptr shall contain the size of the buffer provided by publicValuePtr. When the request

**[SWS\_Crypto\_91010] Definition of API function Crypto\_KeyExchangeCalcSecret**

cryptoKeyId Holds the identifier of the key which shall be used for the key

partnerPublicValuePtr Holds the pointer to the memory location which contains the partner's public value.

partnerPublicValueLength Contains the length of the partner's public value in bytes.

E\_NOT\_OK: Request failed

the key identified by cryIfKeyId is "invalid".

source key element

5

67 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[CRYPTO\\_E\\_BUSY](#page-40-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-40-6): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-40-4): Request failed, the key state of

exchange protocol.

<span id="page-66-0"></span>const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

has finished, the actual length of the returned value shall be stored.c*()*

*Syntax* Std\_ReturnType Crypto\_KeyExchangeCalcSecret ( uint32 cryptoKeyId,

**8.3.4.7.2 Crypto\_KeyExchangeCalcSecret**

*Service Name* Crypto\_KeyExchangeCalcSecret

)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

and return E\_NOT\_OK.c*()*

return E\_NOT\_OK.c*()*

the key exchange.c*()*

d

4 *Description* Calculates the shared secret key for the key exchange with the key material of the key identified

**[SWS\_Crypto\_00111]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyExchangeCalc-](#page-66-0)

**[SWS\_Crypto\_00112]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyExchange-](#page-66-0)[CalcSecret](#page-66-0) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_-

**[SWS\_Crypto\_00113]** dIf the parameter partnerPublicValuePtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-66-0) [KeyExchangeCalcSecret](#page-66-0) shall report CRYPTO\_E\_PARAM\_POINTER to the DET

**[SWS\_Crypto\_00115]** dIf partnerPublicValueLength is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyExchangeCalc-](#page-66-0)[Secret](#page-66-0) shall report CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.c

If no errors are detected by Crypto, the service [Crypto\\_KeyExchangeCalcSecret](#page-66-0) calculated the shared secret key for the key exchange and store it as key element in

5

68 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**[SWS\_Crypto\_91027] Definition of API function Crypto\_CustomSync** d

[Secret](#page-66-0) shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c*()*

in the same key.

*Available via* Crypto.h

and return E\_NOT\_OK.c*()*

<span id="page-67-0"></span>**8.3.5 Custom Service Interface**

*Service Name* Crypto\_CustomSync

)

*Service ID [hex]* 0x1a

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Crypto\_CustomSync (

<span id="page-67-1"></span>uint32 dispatchId, uint32 keyId, uint32 keyElementId, uint32 targetKeyId, uint32 targetKeyElementId, const uint8\* inputPtr, uint32 inputLength, uint8\* outputPtr, uint32\* outputLengthPtr, uint8\* secondaryOutputPtr, uint32\* secondaryOutputLengthPtr

c*()*

NOT\_OKc*()*

*()*

cryptoKeyId.

by the cryptoKeyId and the partner public key. The shared secret key is stored as a key element

4

dispatchId unique id to identify the request

keyId key Id

targetKeyId – targetKeyElementId –

secondaryOutputLength

*Return value* Std\_ReturnType E\_OK: Request successful

Ptr

detection for the Crypto Driver is enabled,

error detection for the Crypto Driver is enabled,

keyElementId key element Id

inputPtr Pointer to the input data.

outputPtr Pointer to the output data.

*Description* Requests the execution of a function that is specified by the given dispatch id.

inputLength Contains the input length in bytes.

outputLengthPtr Contains the output length in bytes. secondaryOutputPtr Pointer to the secondary output data.

is still busy

**[SWS\_Crypto\_00256]** dIf the module is not yet initialized and if development error

the function [Crypto\\_CustomSync](#page-67-1) shall report CRYPTO\_E\_UNINIT to the DET and

**[SWS\_Crypto\_00257]** dIf the parameter cryptoKeyId is out of range and if development

the function [Crypto\\_CustomSync](#page-67-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the

69 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Contains the secondary output length in bytes.

[CRYPTO\\_E\\_BUSY](#page-40-3): The service request failed because the service

[CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-40-12): Custom processing failed

E\_NOT\_OK: Request failed

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* Crypto.h

return E\_NOT\_OK.c*()*

DET and return E\_NOT\_OK.c*()*

*Parameters (in)*

*Parameters (out)*

c*()*

<span id="page-69-0"></span>**8.4 Callback notifications**

**Init\_<NvBlock>** d

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* Crypto\_cfg.h

**ReadFrom\_<NvBlock>** d

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-69-1"></span>**8.4.1 Crypto\_NvBlock\_Init\_<NvBlock>**

)

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_Init\_<NvBlock>

*Parameters (in)* initBlockRequest The request type

CallbackFnc

<span id="page-69-2"></span>**8.4.2 Crypto\_NvBlock\_ReadFrom\_<NvBlock>**

)

c*[\(SRS\\_CryptoStack\\_00117,](#page-12-6) [SRS\\_CryptoStack\\_00118\)](#page-12-4)*

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock>

const void\* NvmBuffer

<span id="page-69-3"></span>**[SWS\_Crypto\_91023] Definition of callback function Crypto\_<vi>\_<ai>\_NvBlock\_**

NvM\_InitBlockRequestType initBlockRequest

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

unsuccessfully

The resulting function name shall be set to the container associated with the NvmBlock Descriptor:{CryptoNvBlock/CryptoNvBlockDescriptorRef}/NvmInitBlockCallback}/NvmInitBlock

*Description* This function will be called by NVM. The crypto driver has the task to initialize the NVRAM block.

<span id="page-69-4"></span>**[SWS\_Crypto\_91024] Definition of callback function Crypto\_<vi>\_<ai>\_NvBlock\_**

*Syntax* Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock> (

*Parameters (in)* NvmBuffer The address of the buffer where the data can be read from.

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully any

5

70 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

any other: callback function has been processed

other: callback function has been processed unsuccessfully

*Syntax* Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_Init\_<NvBlock> (

4 *Description* This function is called by NVM to let the crypto driver copy the key data from the mirror of the NVM ram block to an internal RAM buffer of the crypto driver.

<span id="page-70-2"></span>**[SWS\_Crypto\_91025] Definition of callback function Crypto\_<vi>\_<ai>\_NvBlock\_**

*Syntax* Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_WriteTo\_<NvBlock> (

*Parameters (out)* NvmBuffer The address of the buffer where the data shall be written to *Return value* Std\_ReturnType E\_OK: callback function has been processed successfully any

*Description* This function is called by NVM to let the crypto driver copy the internal key element data to a mirror of the NVM ram block shortly before the data are written to NVM.

<span id="page-70-3"></span>**[SWS\_Crypto\_91026] Definition of API function Crypto\_<vi>\_<ai>\_NvBlock\_Call-**

5

71 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*Syntax* Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock> ( NvM\_BlockRequestType BlockRequest, NvM\_RequestResultType JobResult

The resulting function name shall be set to the container associated with the NvmBlock Descriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} / NvMWriteRamBlockToNvCallback

other: callback function has been processed unsuccessfully

Callback

<span id="page-70-0"></span>**8.4.3 Crypto\_NvBlock\_WriteTo\_<NvBlock>**

)

c*[\(SRS\\_CryptoStack\\_00117,](#page-12-6) [SRS\\_CryptoStack\\_00118\)](#page-12-4)*

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_WriteTo\_<NvBlock>

void\* NvmBuffer

*Available via* Crypto\_cfg.h

**WriteTo\_<NvBlock>** d

*Service ID [hex]* 0x18

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* Crypto\_cfg.h

<span id="page-70-1"></span>**8.4.4 Crypto\_NvBlock\_Callback\_<NvBlock>**

)

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock>

c*[\(SRS\\_CryptoStack\\_00118\)](#page-12-4)*

**back\_<NvBlock>** d

*Service ID [hex]* 0x19

*Sync/Async* Synchronous

The resulting function name shall be set to the container associated with the NvmBlock Descriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} / NvMReadRamBlockFromNv

4

block job

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully any

*Description* This function is called from NVM to notify the crypto driver that an asynchronous single block

The [Crypto\\_MainFunction](#page-71-4) is necessary for asynchronous job processing. For syn-

**[SWS\_Crypto\_91012] Definition of scheduled function Crypto\_MainFunction** d

*Description* If asynchronous job processing is configured and there are job queues, the function is called

**[SWS\_Crypto\_00126]** dThe Crypto Driver shall use an AUTOSAR DET module for

72 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

request has been finished.

SingleBlockCallbackFnc

c*[\(SRS\\_CryptoStack\\_00118,](#page-12-4) [SRS\\_CryptoStack\\_00119\)](#page-12-14)*

chronous job processing providing the main function is optional.

<span id="page-71-4"></span>cyclically to process queued jobs.

In this chapter all interfaces required from other modules are listed.

<span id="page-71-3"></span>**8.6.1 Interfaces to Standard Software Modules**

BlockRequest The request type (read, write, ... etc.) of the previous processed

other: callback function has been processed unsuccessfully

JobResult The request result of the previous processed block job.

The resulting function name shall be set to the container associated with the NvmBlock Descriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} /NvmSingleBlockCallback}/Nvm

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto\_cfg.h

<span id="page-71-0"></span>**8.5 Scheduled functions**

*Service Name* Crypto\_MainFunction

*Service ID [hex]* 0x0c

c*()*

*Available via* SchM\_Crypto.h

<span id="page-71-2"></span>**8.6 Expected interfaces**

development error notification.c*()*

*Syntax* void Crypto\_MainFunction ( void )

<span id="page-71-1"></span>**8.5.1 Crypto\_MainFunction**

*Parameters (in)*

permanent RAM block or the status of the explicit

synchronization of a NVRAM block.

corresponding NV block.

<span id="page-72-0"></span>**8.6.2 Mandatory interfaces**

There are no mandatory interfaces.

<span id="page-72-1"></span>**8.6.3 Optional interfaces**

the module.

of the module.

c*()*

c*()*

This section defines all interfaces, which are required to fulfill the core functionality of

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_Crypto\_91017] Definition of optional interfaces in module Crypto** d

Det\_ReportError Det.h Service to report development errors. NvM\_SetRamBlockStatus NvM.h Service for setting the RAM block status of a

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

73 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**[SWS\_Crypto\_91028] Definition of mandatory interfaces in module Crypto** d

*API Function Header File Description*

*API Function Header File Description*

<span id="page-73-0"></span>**9 Sequence diagrams**

74 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

n/a

<span id="page-74-0"></span>**10 Configuration specification**

<span id="page-74-1"></span>**10.1 How to read this chapter**

Crypto.

start from zero.

<span id="page-74-3"></span>**10.2.1 Crypto**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-74-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-74-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-9-5).

The following chapters summarize all configuration parameters. The detailed meanings

Note: The Ids in the configuration containers shall be consecutive, gapless and shall

intend to leave Chapter [10.1](#page-74-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-108-0) specifies published information of the module Crypto.

<span id="page-74-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the Crypto (CryptoDriver) module

of the parameters describe Chapter [7](#page-13-0) and Chapter [8.](#page-39-0)

**SWS Item [ECUC\_Crypto\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

[CryptoDriverObjects](#page-78-1) 1 Container for CRYPTO Objects

[CryptoKeyElements](#page-84-1) 0..1 Container for Crypto key elements [CryptoKeyTypes](#page-90-2) 0..1 Container for CRYPTO key types [CryptoKeys](#page-82-1) 0..1 Container for CRYPTO keys

[CryptoPrimitives](#page-91-2) 0..\* Container for CRYPTO primitives

[CryptoGeneral](#page-75-1) 1 Container for common configuration options

[CryptoNvStorage](#page-106-2) 0..1 Container of NV block storage. Contains a collection of all NV

75 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

storage blocks used for key storage.

<span id="page-74-4"></span>**Module Name** Crypto

**Post-Build Variant Support** false

CryptoGeneral: EcucParamConfContainerDef

CryptoDriverObjects: EcucParamConfContainerDef

CryptoKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElements: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+container

+container

+container

+container

+container

+container

<span id="page-75-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off. true: detection and

5

76 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

notification is enabled. false: detection and notification is disabled

**Figure 10.1**

CryptoKeyTypes: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoNvStorage: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Crypto: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-75-0"></span>**10.2.2 CryptoGeneral**

**SWS Item [ECUC\_Crypto\_00002]**

**SWS Item [ECUC\_Crypto\_00006] Parameter Name** CryptoDevErrorDetect **Parent Container** [CryptoGeneral](#page-75-1)

**Description** Container for common configuration options

**Container Name** CryptoGeneral **Parent Container** [Crypto](#page-74-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function Crypto\_MainFunction in seconds.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

77 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Description** Instance ID of the crypto driver. This ID is used to discern several crypto drivers in case more than one driver is used in the same ECU.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CryptoGeneral](#page-75-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Crypto\_00007] Parameter Name** CryptoVersionInfoApi **Parent Container** [CryptoGeneral](#page-75-1)

**SWS Item [ECUC\_Crypto\_00038] Parameter Name** CryptoMainFunctionPeriod

**SWS Item [ECUC\_Crypto\_00040] Parameter Name** CryptoInstanceId **Parent Container** [CryptoGeneral](#page-75-1)

**Type** EcucIntegerParamDef

**Type** EcucBooleanParamDef

4 **Description** Pre-processor switch to enable and disable availability of the API Crypto\_GetVersion

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the Crypto driver to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Crypto\_00212]** dThe Crypto Driver module shall reject configurations with par-

**[SWS\_Crypto\_CONSTR\_00001]** dThe Crypto Driver module will operate as an independent instance in each of the partitions, means the called API will only target the

78 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Info() is not available.

of the partitions.

tition mappings which are not supported by the implementation.c*()*

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

**Parent Container** [CryptoGeneral](#page-75-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

partition it is called in.c*()*

**SWS Item [ECUC\_Crypto\_00042] Parameter Name** CryptoEcucPartitionRef

**Type** Reference to EcucPartition

**Type** EcucBooleanParamDef

Info(). True: API Crypto\_GetVersionInfo() is available False: API Crypto\_GetVersion

<span id="page-77-0"></span>available in this partition. The module will operate as an independent instance in each

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CryptoGeneral: EcucParamConfContainerDef

<span id="page-78-0"></span>**10.2.3 CryptoDriverObjects**

**Parent Container** [Crypto](#page-74-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Crypto\_00003] Container Name** CryptoDriverObjects

**Description** Container for CRYPTO Objects

**Container Name Multiplicity Scope / Dependency**

[CryptoDriverObject](#page-79-1) 0..\* Configuration of a CryptoDriverObject

CryptoDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+reference

CryptoVersionInfoApi: EcucBooleanParamDef defaultValue = false CryptoMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

CryptoInstanceId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

CryptoEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.2**

<span id="page-78-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

79 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoDriverObjects: EcucParamConfContainerDef

CryptoDriverObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-79-0"></span>**10.2.4 CryptoDriverObject**

**Multiplicity** 1

**Configuration Parameters**

**SWS Item [ECUC\_Crypto\_00008] Container Name** CryptoDriverObject **Parent Container** [CryptoDriverObjects](#page-78-1)

**SWS Item [ECUC\_Crypto\_00009] Parameter Name** CryptoDriverObjectId **Parent Container** [CryptoDriverObject](#page-79-1)

**Description** Configuration of a CryptoDriverObject

primitives.

+subContainer

CryptoDriverObjectId: EcucIntegerParamDef

CryptoPrimitiveRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoDefaultRandomPrimitiveRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> CryptoQueueSize: EcucIntegerParamDef

CryptoDriverObjectEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoDefaultRandomKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-79-1"></span>**Figure 10.3**

**Description** Identifier of the Crypto Driver Object. The Crypto Driver Object offers different crypto

5

80 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

+reference +destination

min = 0 max = 4294967295

+parameter

+reference

+reference

+parameter

+reference

min = 0 max = 4294967295 symbolicNameValue = true

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Size of the queue in the Crypto Driver. Defines the maximum number of jobs in the

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-80-0"></span>**Post-build time** –

PrimitiveRef requires a seed value.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

81 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Description** This is a reference to the CryptoKey that is used by the CryptoDefaultRandomPrimitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Crypto Driver Object queue. If it is set to 0, queueing is disabled in the Crypto Driver

Ref. The key contains key elements that are necessary to seed the random number

This element shall only be set if the primitive referenced by CryptoDefaultRandom

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00045] Parameter Name** CryptoDefaultRandomKeyRef

**Type** Reference to [CryptoKey](#page-83-1)

**Parent Container** [CryptoDriverObject](#page-79-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00019] Parameter Name** CryptoQueueSize **Parent Container** [CryptoDriverObject](#page-79-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

Object.

generator.

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00044]**

**Parent Container** [CryptoDriverObject](#page-79-1)

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Crypto\_00018] Parameter Name** CryptoPrimitiveRef **Parent Container** [CryptoDriverObject](#page-79-1)

**Type** Reference to [CryptoPrimitive](#page-94-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00043]**

**Type** Reference to EcucPartition

**Parent Container** [CryptoDriverObject](#page-79-1)

**Parameter Name** CryptoDriverObjectEcucPartitionRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CryptoDefaultRandomPrimitiveRef

**Type** Reference to [CryptoPrimitive](#page-94-2)

**Description** This is a reference to a primitive that configures a default random number generator. If

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

do not provide this information).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps a crypto driver object to zero or one ECUC partition. The ECUC partition

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

the crypto service that shall be used.

**Link time** –

5

82 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Description** Refers to primitive in the CRYPTO. The CryptoPrimitive is a pre-configured container of

<span id="page-81-0"></span>a crypto driver object needs to perform a crypto primitive that requires a random number generator, but the configuration of this primitive does not provide parameter for a random number generator, then this default random number generator shall be used (i.e. the elements of algorithm family, secondary algorithm family and algorithm mode

Example: The crypto driver shall generate a signature based on elliptic curve but the primitive for signature generation lacks information about a random number generator.

<span id="page-81-1"></span>referenced is a subset of the ECUC partitions where the Crypto driver is mapped to.

4

**[SWS\_Crypto\_CONSTR\_00002]** dThe ECUC partitions referenced by [Crypto-](#page-81-1)[DriverObjectEcucPartitionRef](#page-81-1) shall be a subset of the ECUC partitions ref-

**[SWS\_Crypto\_CONSTR\_00003]** dIf the [CryptoDriverObjectEcucPartition-](#page-81-1)[Ref](#page-81-1) shall be configured for an HSM it shall be mapped to 0 or 1 ECUC partitions

**[SWS\_Crypto\_CONSTR\_00004]** dIf [CryptoEcucPartitionRef](#page-77-0) references one or more ECUC partitions, [CryptoDriverObjectEcucPartitionRef](#page-81-1) shall have a multiplicity of greater than zero and reference one or several of these ECUC partitions

83 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

only.c*()*

as well.c*()*

<span id="page-82-0"></span>**10.2.5 CryptoKeys**

**Configuration Parameters**

**Included Containers**

**Scope / Dependency** scope: local

erenced by [CryptoEcucPartitionRef](#page-77-0).c*()*

**SWS Item [ECUC\_Crypto\_00004]**

**Description** Container for CRYPTO keys

**Container Name Multiplicity Scope / Dependency** [CryptoKey](#page-83-1) 1..\* Configuration of a CryptoKey

<span id="page-82-1"></span>**Container Name** CryptoKeys **Parent Container** [Crypto](#page-74-4)

CryptoKeyType: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

CryptoNvBlock: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**SWS Item [ECUC\_Crypto\_00011]**

**SWS Item [ECUC\_Crypto\_00012]**

**Description** Identifier of the CRYPTO Key

**Parameter Name** CryptoKeyId **Parent Container** [CryptoKey](#page-83-1)

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Description** Configuration of a CryptoKey

**Container Name** CryptoKey **Parent Container** [CryptoKeys](#page-82-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+subContainer

<span id="page-83-0"></span>**10.2.6 CryptoKey**

CryptoKeyId: EcucIntegerParamDef

CryptoKeyTypeRef: EcucReferenceDef

CryptoKeyNvBlockRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4**

+reference +destination

<span id="page-83-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

84 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

min = 0 max = 4294967295 symbolicNameValue = true

+reference

+parameter

4

**Description** Reference to the NV block where the persistent key elements of this key shall be stored

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Refers to a pointer in the CRYPTOto a CryptoKeyType. The CryptoKeyType provides

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-84-1"></span>5

85 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

the information which key elements are contained in a CryptoKey.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CryptoKey](#page-83-1)

**Scope / Dependency** scope: local

**Parent Container** [CryptoKey](#page-83-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-84-0"></span>**10.2.7 CryptoKeyElements**

**Parent Container** [Crypto](#page-74-4)

**SWS Item [ECUC\_Crypto\_00005] Container Name** CryptoKeyElements

**SWS Item [ECUC\_Crypto\_00020] Parameter Name** CryptoKeyTypeRef

**Type** Reference to [CryptoKeyType](#page-91-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00059] Parameter Name** CryptoKeyNvBlockRef

**Type** Reference to [CryptoNvBlock](#page-106-3)

to.

**Pre-compile time** X All Variants

4

86 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Description** Container for Crypto key elements

**Container Name Multiplicity Scope / Dependency**

[CryptoKeyElement](#page-87-1) 1..\* Configuration of a CryptoKeyElement

**Configuration Parameters**

**Included Containers**

CryptoKeyElementSize: EcucIntegerParamDef

CRYPTO\_RA\_DENIED: EcucEnumerationLiteralDef

CRYPTO\_RA\_INTERNAL\_COPY: EcucEnumerationLiteralDef

CRYPTO\_RA\_ALLOWED: EcucEnumerationLiteralDef

CRYPTO\_RA\_ENCRYPTED: EcucEnumerationLiteralDef

EcucBooleanParamDef defaultValue = false

EcucEnumerationLiteralDef CRYPTO\_WA\_INTERNAL\_COPY: EcucEnumerationLiteralDef CRYPTO\_WA\_ALLOWED: EcucEnumerationLiteralDef CRYPTO\_WA\_ENCRYPTED: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PUBLICKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_OCTET: EcucEnumerationLiteralDef

min = 1 max = 4294967295

CryptoKeyElements: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CryptoKeyElementId: EcucIntegerParamDef

CryptoKeyElementInitValue: EcucStringParamDef defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

> CryptoKeyElementReadAccess: EcucEnumerationParamDef

> CryptoKeyElementWriteAccess:

defaultValue = false CryptoKeyElementPersist:

EcucEnumerationParamDef CRYPTO\_WA\_DENIED:

+literal

+literal

+literal

+parameter

+literal

+literal

+literal

+literal

+literal

+parameter

+literal

+literal

CryptoKeyElementAllowPartialAccess: EcucBooleanParamDef

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PRIVATEKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_PKCS8: EcucEnumerationLiteralDef

**Figure 10.5**

87 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

min = 0 max = 4294967295 symbolicNameValue = true

CryptoKeyElement: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CryptoKeyElementFormat: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+literal

+literal

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-87-0"></span>**10.2.8 CryptoKeyElement**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Range**

**SWS Item [ECUC\_Crypto\_00041] Parameter Name** CryptoKeyElementFormat **Parent Container** [CryptoKeyElement](#page-87-1)

**Type** EcucEnumerationParamDef

**Configuration Parameters**

**SWS Item [ECUC\_Crypto\_00014] Container Name** CryptoKeyElement **Parent Container** [CryptoKeyElements](#page-84-1)

**SWS Item [ECUC\_Crypto\_00025]**

**Type** EcucBooleanParamDef

**Parent Container** [CryptoKeyElement](#page-87-1)

**Description** Configuration of a CryptoKeyElement

**Parameter Name** CryptoKeyElementAllowPartialAccess

**Description** Enable or disable writing and reading the key element with data smaller than the size of

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

key data from the driver.

CRYPTO\_KE\_FORMAT\_BIN\_ IDENT\_PRIVATEKEY\_PKCS8

CRYPTO\_KE\_FORMAT\_BIN\_ IDENT\_PUBLICKEY

CRYPTO\_KE\_FORMAT\_BIN\_

CRYPTO\_KE\_FORMAT\_BIN\_

CRYPTO\_KE\_FORMAT\_BIN\_

CRYPTO\_KE\_FORMAT\_BIN\_

**Link time** –

**Post-build time** –

**Link time** –

5

88 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

RSA\_PRIVATEKEY

RSA\_PUBLICKEY

**Value Configuration Class Pre-compile time** X All Variants

SHEKEYS

OCTET

**Description** Defines the format for the key element. This is the format used to provide or extract the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

access of the key element

<span id="page-87-1"></span>the element. True: enable partial access of the key element False: disable partial

0x03

0x04

0x01

0x05

0x06

0x02

**Pre-compile time** X All Variants

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Value which will be used to fill the key element during startup (i) for all non-persistent

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enable or disable persisting of the key element in non-volatile storage. True: enable

5

89 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

persisting of the key element. False: disable persisting of the key element.

key elements, and (ii) for those persistent key elements that have never been written.

**Scope / Dependency**

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00021] Parameter Name** CryptoKeyElementId **Parent Container** [CryptoKeyElement](#page-87-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** 0 **Regular Expression** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00023] Parameter Name** CryptoKeyElementInitValue

**Parent Container** [CryptoKeyElement](#page-87-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**SWS Item [ECUC\_Crypto\_00026] Parameter Name** CryptoKeyElementPersist **Parent Container** [CryptoKeyElement](#page-87-1)

**Type** EcucBooleanParamDef

**Description** Identifier of the CRYPTO key element

4

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

<span id="page-89-0"></span>**Post-build time** –

**Description** Define the reading access rights of the key element through external API. CRYPTO\_

CRYPTO\_RA\_ALLOWED 0x00 CRYPTO\_RA\_DENIED 0x03 CRYPTO\_RA\_ENCRYPTED 0x01

CRYPTO\_RA\_INTERNAL\_COPY 0x02

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

90 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

can be used to deduce a hierarchical access level.

Ram-Key export.

**Description** Maximum Size size of a CRYPTO key element in bytes

RA\_DENIED = key element cannot be read from outside the Crypto Driver CRYPTO\_ RA INTERNAL\_COPY = key element can be copied to another key element in the same crypto driver. CRYPTO\_RA\_ALLOWED = key element can be read as plaintext CRYPTO\_RA\_ENCRYPTED = key element can be read encrypted. E.g. SHE

dependency: The values for the enumeration types are chosen in a way that its value

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00022] Parameter Name** CryptoKeyElementSize **Parent Container** [CryptoKeyElement](#page-87-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Crypto\_00024] Parameter Name** CryptoKeyElementReadAccess

**Type** EcucEnumerationParamDef

**Parent Container** [CryptoKeyElement](#page-87-1)

4

**Description** Define the writing access rights of the key element through external API. CRYPTO\_

CRYPTO\_WA\_ALLOWED 0x00 CRYPTO\_WA\_DENIED 0x03 CRYPTO\_WA\_ENCRYPTED 0x01

CRYPTO\_WA\_INTERNAL\_COPY 0x02

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-90-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

91 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

can be used to deduce a hierarchical access level.

dependency: The values for the enumeration types are chosen in a way that its value

SHE load key.

<span id="page-90-1"></span>WA\_DENIED = key element can not be written from outside the Crypto Driver CRYPTO\_WA INTERNAL\_COPY = key element can be filled with another key element in the same crypto driver. CRYPTO\_WA\_ALLOWED = key element can be rwritten as plaintext CRYPTO\_WA\_ENCRYPTED = key element can be written encrypted. E.g.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Crypto\_00017] Container Name** CryptoKeyTypes

**Description** Container for CRYPTO key types

**Container Name Multiplicity Scope / Dependency**

[CryptoKeyType](#page-91-3) 1..\* Configuration of a CryptoKeyType

**Value Configuration Class**

**No Included Containers**

<span id="page-90-0"></span>**10.2.9 CryptoKeyTypes**

**Parent Container** [Crypto](#page-74-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Range**

**SWS Item [ECUC\_Crypto\_00027] Parameter Name** CryptoKeyElementWriteAccess

**Type** EcucEnumerationParamDef

**Parent Container** [CryptoKeyElement](#page-87-1)

CryptoKeyElement: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoKeyTypes: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyType: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**SWS Item [ECUC\_Crypto\_00030]**

**SWS Item [ECUC\_Crypto\_00031] Parameter Name** CryptoKeyElementRef **Parent Container** [CryptoKeyType](#page-91-3)

**Description** Configuration of a CryptoKeyType

**Type** Reference to [CryptoKeyElement](#page-87-1)

**Container Name** CryptoKeyType **Parent Container** [CryptoKeyTypes](#page-90-2)

+subContainer

<span id="page-91-0"></span>**10.2.10 CryptoKeyType**

**Configuration Parameters**

**Multiplicity** 1..\*

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Crypto\_00032] Container Name** CryptoPrimitives

**Description** Container for CRYPTO primitives

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-91-2"></span>5

92 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-91-1"></span>**10.2.11 CryptoPrimitives**

**Parent Container** [Crypto](#page-74-4)

CryptoKeyElementRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-91-3"></span>**Figure 10.6**

**Description** Refers to a pointer in the CRYPTOCrypto Key Element, which holds the data of the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

crypto key element.

+reference +destination

4

0..\* Container of custom algorithm family values. The container

0..\* Container of custom algorithm family values. The container

algorithm family type.

algorithm family type.

93 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

name serves as a symbolic name for the identifier of the custom

name serves as a symbolic name for the identifier of the custom

**Link time** – **Post-build time** –

**Container Name Multiplicity Scope / Dependency**

[CryptoPrimitive](#page-94-2) 0..\* Configuration of a CryptoPrimitive

**Configuration Parameters**

[CryptoPrimitiveAlgorithmFamily](#page-101-3)

[CryptoPrimitiveAlgorithmMode](#page-101-4)

**Included Containers**

[Custom](#page-101-3)

[Custom](#page-101-4)

CRYPTO\_MACVERIFY: EcucEnumerationLiteralDef

CRYPTO\_SIGNATUREVERIFY: EcucEnumerationLiteralDef

CRYPTO\_ENCRYPT: EcucEnumerationLiteralDef

CRYPTO\_AEADENCRYPT: EcucEnumerationLiteralDef

CRYPTO\_HASH: EcucEnumerationLiteralDef

CRYPTO\_RANDOMGENERATE: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

CRYPTO\_SIGNATUREGENERATE: EcucEnumerationLiteralDef

CRYPTO\_KEYEXCHANGECALCSECRET: EcucEnumerationLiteralDef

CRYPTO\_KEYEXCHANGECALCPUBVAL: EcucEnumerationLiteralDef

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveService: EcucEnumerationParamDef

> CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef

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

CryptoPrimitiveAlgorithmMode: EcucEnumerationParamDef

CryptoPrimitiveSupportContext: EcucBooleanParamDef

CryptoPrimitiveAlgorithmSecondaryFamily: EcucEnumerationParamDef

**Figure 10.7**

94 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = \*

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = \*

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

AUTOSAR CP R23-11

CRYPTO\_MACGENERATE: EcucEnumerationLiteralDef

CRYPTO\_DECRYPT: EcucEnumerationLiteralDef

CRYPTO\_KEYSETVALID: EcucEnumerationLiteralDef

CRYPTO\_RANDOMSEED: EcucEnumerationLiteralDef

CRYPTO\_AEADDECRYPT: EcucEnumerationLiteralDef

CRYPTO\_KEYGENERATE:

CRYPTO\_KEYSETINVALID: EcucEnumerationLiteralDef

CUSTOM\_SERVICE: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef CRYPTO\_KEYDERIVE:

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

<span id="page-94-0"></span>**10.2.12 CryptoPrimitive**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_Crypto\_00033]**

**SWS Item [ECUC\_Crypto\_00035] Parameter Name** CryptoPrimitiveAlgorithmFamily

**Type** EcucEnumerationParamDef

**Parent Container** [CryptoPrimitive](#page-94-2)

**Multiplicity** 1..\*

**Description** Configuration of a CryptoPrimitive

<span id="page-94-2"></span>**Pre-compile time** X All Variants

–

–

–

–

–

–

**Link time** –

<span id="page-94-1"></span>**Post-build time** –

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES –

CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_DH – CRYPTO\_ALGOFAM\_DRBG – CRYPTO\_ALGOFAM\_ECCANSI – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECCSEC – CRYPTO\_ALGOFAM\_ECDH – CRYPTO\_ALGOFAM\_ECDSA – CRYPTO\_ALGOFAM\_ED25519 – CRYPTO\_ALGOFAM\_EEA3 – CRYPTO\_ALGOFAM\_EIA3 – CRYPTO\_ALGOFAM\_FIPS186 – CRYPTO\_ALGOFAM\_HKDF – CRYPTO\_ALGOFAM\_KDFX963 – CRYPTO\_ALGOFAM\_NOT\_SET –

CRYPTO\_ALGOFAM\_PADDING\_

5

95 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

ONEWITHZEROS

**Description** Determines the algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_ BRAINPOOL

**Container Name** CryptoPrimitive **Parent Container** [CryptoPrimitives](#page-91-2)

4

–

–

–

–

CRYPTO\_ALGOFAM\_PADDING\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CryptoPrimitive](#page-94-2)

**Multiplicity** 1..\*

**SWS Item [ECUC\_Crypto\_00036] Parameter Name** CryptoPrimitiveAlgorithmMode

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

CRYPTO\_ALGOFAM\_PBKDF2 – CRYPTO\_ALGOFAM\_POLY1305 –

CRYPTO\_ALGOFAM\_RNG – CRYPTO\_ALGOFAM\_RSA – CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 – CRYPTO\_ALGOFAM\_SIPHASH – CRYPTO\_ALGOFAM\_SM2 – CRYPTO\_ALGOFAM\_SM3 – CRYPTO\_ALGOFAM\_X25519 –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-95-0"></span>**Post-build time** –

**Description** Determines the algorithm mode used for the crypto service

ALGOMODE\_12ROUNDS

ALGOMODE\_20ROUNDS

5

96 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_

CRYPTO\_

**Range** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

PKCS7

RIPEMD160

4

–

–

–

–

–

–

–

–

–

–

–

CRYPTO\_

CTRDRBG

CUSTOM

SET

OAEP

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CryptoPrimitive](#page-94-2)

**Multiplicity** 1..\*

**SWS Item [ECUC\_Crypto\_00037]**

**Type** EcucEnumerationParamDef

**Parameter Name** CryptoPrimitiveAlgorithmSecondaryFamily

**Range** CRYPTO\_ALGOFAM\_3DES –

**Multiplicity Configuration Class**

**Value Configuration Class**

PKCS1\_v1\_5

ALGOMODE\_8ROUNDS

CRYPTO\_ALGOMODE\_ AESKEYWRAP

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_CBC – CRYPTO\_ALGOMODE\_CFB – CRYPTO\_ALGOMODE\_CMAC – CRYPTO\_ALGOMODE\_CTR –

CRYPTO\_ALGOMODE\_ECB – CRYPTO\_ALGOMODE\_GCM – CRYPTO\_ALGOMODE\_GMAC – CRYPTO\_ALGOMODE\_HMAC –

CRYPTO\_ALGOMODE\_OFB – CRYPTO\_ALGOMODE\_PXXXR – CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_ RSASSA\_PKCS1\_v1\_5

CRYPTO\_ALGOMODE\_ RSASSA\_PSS

CRYPTO\_ALGOMODE\_ SIPHASH\_2\_4

CRYPTO\_ALGOMODE\_ SIPHASH\_4\_8

CRYPTO\_ALGOMODE\_XTS –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-96-0"></span>**Post-build time** –

**Description** Determines the algorithm secondary family used for the crypto service

5

97 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_NOT\_

4

–

–

–

–

–

–

–

–

–

–

CRYPTO\_ALGOFAM\_AES –

CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_DRBG – CRYPTO\_ALGOFAM\_ECCANSI – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECCSEC – CRYPTO\_ALGOFAM\_ED25519 – CRYPTO\_ALGOFAM\_FIPS186 – CRYPTO\_ALGOFAM\_NOT\_SET – CRYPTO\_ALGOFAM\_PADDING\_

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_ BRAINPOOL

ONEWITHZEROS

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

PKCS7

RIPEMD160

CRYPTO\_ALGOFAM\_PADDING\_

CRYPTO\_ALGOFAM\_POLY1305 –

CRYPTO\_ALGOFAM\_RNG – CRYPTO\_ALGOFAM\_RSA – CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 – CRYPTO\_ALGOFAM\_SIPHASH – CRYPTO\_ALGOFAM\_X25519 –

**Link time** –

**Post-build time** –

5

98 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

CRYPTO\_AEADDECRYPT 0x06 CRYPTO\_AEADENCRYPT 0x05 CRYPTO\_DECRYPT 0x04 CRYPTO\_ENCRYPT 0x03 CRYPTO\_HASH 0x00 CRYPTO\_KEYDERIVE 0x0E

0x0F

0x10

0x07

workspace. Since this option is vulnerable to security, it shall only set to TRUE if

KEYEXCHANGECALCPUBVAL

KEYEXCHANGECALCSECRET

CRYPTO\_KEYGENERATE 0x0D CRYPTO\_KEYSETINVALID 0x14 CRYPTO\_KEYSETVALID 0x13 CRYPTO\_MACGENERATE 0x01 CRYPTO\_MACVERIFY 0x02 CRYPTO\_RANDOMGENERATE 0x0B CRYPTO\_RANDOMSEED 0x0C

CRYPTO\_SIGNATUREVERIFY 0x8

CUSTOM\_SERVICE 0x15

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Configures if the crypto primitive supports to store or restore context data of the

5

99 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

absolutely needed.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Determines the crypto service used for defining the capabilities

CRYPTO\_

CRYPTO\_

CRYPTO\_

SIGNATUREGENERATE

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CryptoPrimitive](#page-94-2)

**Multiplicity** 0..1

**SWS Item [ECUC\_Crypto\_00053] Parameter Name** CryptoPrimitiveSupportContext

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Crypto\_00034] Parameter Name** CryptoPrimitiveService **Parent Container** [CryptoPrimitive](#page-94-2)

**Type** EcucEnumerationParamDef

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a customer specific algorithm mode custom container

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** – **Scope / Dependency** dependency: This reference is only needed if the driver also supports custom specific

**Description** Reference to a customer specific algorithm family custom container

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

features for PrimitiveAlgorithmMode for the specific CryptoPrimitiveService.

dependency: This reference is only needed if the driver also supports custom specific features for PrimitiveAlgorithmFamily for the specific CryptoPrimitiveService.

**Type** EcucBooleanParamDef

**Default value** false

**Scope / Dependency** scope: local

**Parent Container** [CryptoPrimitive](#page-94-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Crypto\_00051]**

**SWS Item [ECUC\_Crypto\_00052]**

**Parent Container** [CryptoPrimitive](#page-94-2)

**Multiplicity** 0..\*

**Parent Container** [CryptoPrimitive](#page-94-2)

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CryptoPrimitiveAlgorithmModeCustomRef

**Type** Reference to [CryptoPrimitiveAlgorithmModeCustom](#page-101-4)

**Parameter Name** CryptoPrimitiveAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

5

100 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00050]**

**Parameter Name** CryptoPrimitiveAlgorithmFamilyCustomRef

**Type** Reference to [CryptoPrimitiveAlgorithmFamilyCustom](#page-101-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

+subContainer +parameter

lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmFamilyCustomRef: EcucReferenceDef

+destination

+reference

CryptoPrimitiveAlgorithmModeCustomRef: EcucReferenceDef

+reference

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This container is only needed if the driver also supports custom specific features for PrimitiveSecondaryAlgorithmFamily for the specific CryptoPrimitiveService.

**Type** Reference to [CryptoPrimitiveAlgorithmFamilyCustom](#page-101-3)

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R23-11

CryptoPrimitiveAlgorithmFamilyCustomId: EcucIntegerParamDef

> min = 128 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

CryptoPrimitiveAlgorithmModeCustomId: EcucIntegerParamDef

CryptoPrimitiveAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+destination

min = 128 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

**Figure 10.8**

101 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-101-0"></span>**10.2.13 CryptoPrimitiveAlgorithmFamilyCustom**

**Container Name** CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name** CryptoPrimitiveAlgorithmFamilyCustomId **Parent Container** [CryptoPrimitiveAlgorithmFamilyCustom](#page-101-3) **Description** The custom value of this algorithm family

**Description** Container of custom algorithm family values. The container name serves as a symbolic name for the identifier of the custom algorithm family type.

<span id="page-101-3"></span><span id="page-101-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The CustomIds are used to distinguish the different custom algorithm family. Thus, every designated family shall have a unique ID that shall be fixed over

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Container of custom algorithm family values. The container name serves as a symbolic name for the identifier of the custom algorithm family type.

<span id="page-101-4"></span>5

102 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

updates and lifetime of the driver.

**SWS Item [ECUC\_Crypto\_00046]**

**SWS Item [ECUC\_Crypto\_00047]**

**Parent Container** [CryptoPrimitives](#page-91-2)

**Configuration Parameters**

**Multiplicity** 1

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Range** 128 .. 254

**Scope / Dependency** scope: local

<span id="page-101-1"></span>**10.2.14 CryptoPrimitiveAlgorithmModeCustom**

**Container Name** CryptoPrimitiveAlgorithmModeCustom

**Parameter Name** CryptoPrimitiveAlgorithmModeCustomId **Parent Container** [CryptoPrimitiveAlgorithmModeCustom](#page-101-4) **Description** The custom value of this algorithm mode

**SWS Item [ECUC\_Crypto\_00048]**

**SWS Item [ECUC\_Crypto\_00049]**

**Parent Container** [CryptoPrimitives](#page-91-2)

CRYPTO\_ALGOMODE\_AESKEYWRAP: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_PXXXR: EcucEnumerationLiteralDef

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

and lifetime of the driver.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CryptoPrimitiveAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

+literal +literal

dependency: The CustomIds are used to distinguish the different custom algorithm mode. Thus, every designated mode shall have a unique ID that is fixed over updates

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 10.9**

103 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_ECB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CBC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_OFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTR: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_XTS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_OAEP: EcucEnumerationLiteralDef

**Range** 128 .. 254

**Scope / Dependency** scope: local

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

CRYPTO\_ALGOFAM\_PADDING\_PKCS7: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SM3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SM2: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PBKDF2: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECDSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_HKDF: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

+literal +literal

+literal +literal

**Figure 10.10**

104 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_KDFX963: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EIA3: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.11**

105 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

+literal +literal

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef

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

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_PKCS7: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS: EcucEnumerationLiteralDef

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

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

**Figure 10.12**

106 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

+destination

+literal

+literal

(from Nvm)

CRYPTO\_NV\_BLOCK\_DEFERRED: EcucEnumerationLiteralDef

CRYPTO\_NV\_BLOCK\_IMMEDIATE: EcucEnumerationLiteralDef

<span id="page-106-0"></span>**10.2.15 CryptoNvStorage**

**Parent Container** [Crypto](#page-74-4)

CryptoNvStorage: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoNvBlock: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-106-1"></span>**10.2.16 CryptoNvBlock**

**Configuration Parameters**

**SWS Item [ECUC\_Crypto\_00055]**

**Container Name** CryptoNvBlock **Parent Container** [CryptoNvStorage](#page-106-2)

+subContainer

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Crypto\_00054] Container Name** CryptoNvStorage

<span id="page-106-2"></span>key storage.

**Container Name Multiplicity Scope / Dependency**

+parameter

**Description** Container to configure key storage in NVM

+parameter

+reference

[CryptoNvBlock](#page-106-3) 1..\* Container to configure key storage in NVM

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

CryptoNvBlockDescriptorRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

CryptoNvBlockProcessing: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-106-3"></span>**Figure 10.13**

107 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CryptoNvBlockFailedRetries: EcucIntegerParamDef

**Description** Container of NV block storage. Contains a collection of all NV storage blocks used for

**SWS Item [ECUC\_Crypto\_00057] Parameter Name** CryptoNvBlockFailedRetries

**Type** EcucIntegerParamDef

**Description** Number of retries to request an NVM service operation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

0x02

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Selects the operation mode when an NV block shall be updated.

CRYPTO\_NV\_BLOCK\_

CRYPTO\_NV\_BLOCK\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

108 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

DEFERRED **Range** 0x01

IMMEDIATE

**Parent Container** [CryptoNvBlock](#page-106-3)

**Multiplicity** 0..1

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [CryptoNvBlock](#page-106-3)

**Scope / Dependency** scope: local

**Parent Container** [CryptoNvBlock](#page-106-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Crypto\_00056] Parameter Name** CryptoNvBlockDescriptorRef

**Description** Reference to an NvM block descriptor

**Type** Symbolic name reference to NvMBlockDescriptor

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Crypto\_00058] Parameter Name** CryptoNvBlockProcessing

**Type** EcucEnumerationParamDef

<span id="page-108-0"></span>**10.3 Published Information**

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW

109 of 109 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Additional module-specific published parameters are listed below if applicable.

environment. It thus contains version and manufacturer information.