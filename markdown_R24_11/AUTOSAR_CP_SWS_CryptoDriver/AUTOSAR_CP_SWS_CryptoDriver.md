**Document Title** Specification of Crypto Driver

**Document Change History**

• Add KeyWrap / KeyUnwrap to CryptoPrimitiveService.

profile1.

API.

• Update Custom service and function

• List CRYPTO\_E\_KEY\_EMPTY as a return value of Csm\_RandomSeed()

• Add support for KeyWrap / KeyUnwrap

• Clarification on handling the Key state during Crypto\_KeyElementSet API

• Add support for custom service and

• Clarification of Sync/Async for APIs

• Clarification about key state after Crypto\_KeyElementSet() API.

• Clarification of key format description for

• Input and Output be optional for AEAD encrypt and decrypt in update mode

• Update CryptoDriverObject for multicore/partitions support.

• Editorial Changes

related API

SHE-Keys

5

1 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 807

• Minor corrections and editorial changes.

• Support to save and restore workspace.

• Add function to get and invalidate the

• Harmonize and extend crypto config

• Consistent custom configuration for CryptoAlgorithmFamily and Mode.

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

2 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

• Rollout of 'Runtime Errors'

• Key element handling in NVM.

• Default RNG configuration for

CryptoDriver Objects

key element

published

driver

overall key status.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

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

[7 Functional specification](#page-14-0) 15

[7.1 Pre-Configuration](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 CryptoPrimitive configuration](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [7.1.2 Cryptographic capabilities](#page-16-0) . . . . . . . . . . . . . . . . . . . . 17 [7.1.3 Available Keys](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 General Behavior](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Normal Operation](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Functional Requirements](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.2.2.1 Synchronous Job Processing](#page-22-1) . . . . . . . . . . . . . 23 [7.2.2.2 Asynchronous Job Processing](#page-22-2) . . . . . . . . . . . . 23 [7.2.3 Design Notes](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.3.1 Priority-dependent Job Queue](#page-23-1) . . . . . . . . . . . . . 24 [7.2.4 Key Management](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.5 Key Formats](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.5.1 Definition of RSA Key Material](#page-29-0) . . . . . . . . . . . . 30 [7.2.5.2 Definition of ECC Key Material](#page-31-0) . . . . . . . . . . . . 32 [7.2.5.3 Definition of SHE key material](#page-32-0) . . . . . . . . . . . . . 33 [7.2.6 Key Storage in NVM](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.2.6.1 Writing keys to NVM](#page-33-1) . . . . . . . . . . . . . . . . . . 34 [7.2.6.2 Reading Keys from NVM](#page-35-0) . . . . . . . . . . . . . . . . 36 [7.2.7 Crypto Profiles](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.2.7.1 Overview of custom service and function profiles](#page-36-1) . . 37

[7.2.7.2 Custom service and function profile 1 \(KeyM and cer-](#page-37-0)

[7.3 Error Classification](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.1 Development Errors](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46

4 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[tificate management\)](#page-37-0) . . . . . . . . . . . . . . . . . . 38

[2.1 Glossary of Terms](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code File Structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.3.2 Runtime Errors](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.3.3 Production Errors](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.3.4 Extended Production Errors](#page-45-3) . . . . . . . . . . . . . . . . . . . 46 [7.4 Error detection](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.5 Security Events](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[8 API specification](#page-47-0) 48

[9 Sequence diagrams](#page-85-0) 86

[10 Configuration specification](#page-86-0) 87

5 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[10.1 How to read this chapter](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2 Containers and configuration parameters](#page-86-2) . . . . . . . . . . . . . . . . . 87 [10.2.1 Crypto](#page-86-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2.2 CryptoGeneral](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 88

[8.1 Imported types](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2 Type definitions](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.2.1 Extension to Std\\_ReturnType](#page-48-1) . . . . . . . . . . . . . . . . . . 49 [8.2.2 Crypto\\_ConfigType](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3 Function definitions](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.1 General API](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.1.1 Crypto\\_Init](#page-49-3) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.1.2 Crypto\\_GetVersionInfo](#page-50-0) . . . . . . . . . . . . . . . . . 51 [8.3.2 Job Processing Interface](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [8.3.2.1 Crypto\\_ProcessJob](#page-51-1) . . . . . . . . . . . . . . . . . . 52 [8.3.3 Job Cancellation Interface](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [8.3.3.1 Crypto\\_CancelJob](#page-58-1) . . . . . . . . . . . . . . . . . . . 59 [8.3.4 Key Management Interface](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [8.3.4.1 Key Setting Interface](#page-60-1) . . . . . . . . . . . . . . . . . . 61 [8.3.4.2 Key Extraction Interface](#page-63-0) . . . . . . . . . . . . . . . . 64 [8.3.4.3 Key Status Interface](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [8.3.4.4 Key Copying Interface](#page-67-0) . . . . . . . . . . . . . . . . . 68 [8.3.4.5 Key Generation Interface](#page-72-0) . . . . . . . . . . . . . . . 73 [8.3.4.6 Key Derivation Interface](#page-75-0) . . . . . . . . . . . . . . . . 76 [8.3.4.7 Key Exchange Interface](#page-76-0) . . . . . . . . . . . . . . . . 77 [8.3.5 Custom Service Interface](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 [8.4 Callback notifications](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.4.1 Crypto\\_NvBlock\\_Init\\_<NvBlock>](#page-80-1) . . . . . . . . . . . . . . . . 81 [8.4.2 Crypto\\_NvBlock\\_ReadFrom\\_<NvBlock>](#page-81-0) . . . . . . . . . . . 82 [8.4.3 Crypto\\_NvBlock\\_WriteTo\\_<NvBlock>](#page-81-1) . . . . . . . . . . . . . 82 [8.4.4 Crypto\\_NvBlock\\_Callback\\_<NvBlock>](#page-82-0) . . . . . . . . . . . . . 83 [8.5 Scheduled functions](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.5.1 Crypto\\_MainFunction](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . 84 [8.6 Expected interfaces](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.6.1 Interfaces to Standard Software Modules](#page-83-3) . . . . . . . . . . . 84 [8.6.2 Mandatory interfaces](#page-83-4) . . . . . . . . . . . . . . . . . . . . . . 84 [8.6.3 Optional interfaces](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . 85

[10.2.3 CryptoDriverObjects](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.4 CryptoDriverObject](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . 93 [10.2.5 CryptoKeys](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [10.2.6 CryptoKey](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [10.2.7 CryptoKeyElements](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . 100 [10.2.8 CryptoKeyElement](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . 102 [10.2.9 CryptoKeyTypes](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.2.10 CryptoKeyType](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [10.2.11 CryptoPrimitives](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . 108 [10.2.12 CryptoPrimitive](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.2.13 CryptoPrimitiveAlgorithmFamilyCustom](#page-117-0) . . . . . . . . . . . . 118 [10.2.14 CryptoPrimitiveAlgorithmModeCustom](#page-118-0) . . . . . . . . . . . . 119 [10.2.15 CryptoNvStorage](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.2.16 CryptoNvBlock](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.3 Published Information](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 127

[A Change history of AUTOSAR traceable items](#page-127-0) 128

[lease R24-11](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [A.1.1 Added Specification Items in R24-11](#page-127-2) . . . . . . . . . . . . . . 128 [A.1.2 Changed Specification Items in R24-11](#page-127-3) . . . . . . . . . . . . 128 [A.1.3 Deleted Specification Items in R24-11](#page-127-4) . . . . . . . . . . . . . 128 [A.1.4 Added Constraints in R24-11](#page-127-5) . . . . . . . . . . . . . . . . . . 128 [A.1.5 Changed Constraints in R24-11](#page-127-6) . . . . . . . . . . . . . . . . 128 [A.1.6 Deleted Constraints in R24-11](#page-127-7) . . . . . . . . . . . . . . . . . 128

[lease R23-11](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [A.2.1 Added Specification Items in R23-11](#page-128-1) . . . . . . . . . . . . . . 129 [A.2.2 Changed Specification Items in R23-11](#page-129-0) . . . . . . . . . . . . 130 [A.2.3 Deleted Specification Items in R23-11](#page-129-1) . . . . . . . . . . . . . 130 [A.2.4 Added Constraints in R23-11](#page-129-2) . . . . . . . . . . . . . . . . . . 130 [A.2.5 Changed Constraints in R23-11](#page-129-3) . . . . . . . . . . . . . . . . 130 [A.2.6 Deleted Constraints in R23-11](#page-129-4) . . . . . . . . . . . . . . . . . 130

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-127-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-128-0)

6 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-6-0"></span>**1 Introduction and functional overview**

that is only abstracting the features supported by the hardware.

Basic Software module Crypto Driver.

an interface to the applications.

This specification specifies the functionality, API and the configuration of the AUTOSAR

The Crypto Drivers are located in the Microcontroller Abstraction Layer, which is below the Crypto Hardware Abstraction Layer (Crypto Interface [\[1\]](#page-9-3)) and the upper service layer (Crypto Service Manager [\[2\]](#page-9-4)). The Crypto Driver is a driver for a specific device,

The Crypto Drivers allow defining of different Crypto Driver Objects (i.e. AES accelerator, SW component, etc), which shall be used for concurrent requests in different buffers. For each hardware object a priority-dependent job processing shall be supported. A crypto software solution (i.e. software-based CDD) can define interfaces identical to the Crypto Drivers for interacting with the upper layers, which shall provide

7 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

CRYIF Crypto Interface CRYPTO Crypto Driver DET Default Error Tracer HSM Hardware Security Module

HW Hardware

SW Software

CDD Complex Device Driver CSM Crypto Service Manager

SHE Security Hardware Extension

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-8-0"></span>**2.1 Glossary of Terms**

**Term: Description:**

Crypto Driver Object A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can

Random Number Generator (see [\[SWS\\_Crypto\\_00225\]](#page-19-1)).

In the Crypto Driver, the key references a specific key type.

The key types are typically pre-configured by the vendor of the Crypto Driver. Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES

> It can also be used to configure the behaviour of the key management functions. Key elements from different keys have different memory area (both NV and RAM area).

previous requests of the same job and primitive. UPDATE Operation mode indicates, that the crypto primitive expects input data.

crypto primitive can finalize the calculations.

Priority The priority of a job defines the importance of it. The higher the priority (as well in value), the more

**Table 2.2: Glossary of terms used in the scope of this Document**

9 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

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

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_CryptoStack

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

10 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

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

11 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-10-1"></span>**4.1 Limitations**

n.a.

to be used.

<span id="page-11-0"></span>**5 Dependencies to other modules**

volatile way if supported by the dedicated crypto hardware.c

according to the cryptographic interface specification [\[1\]](#page-9-3).

module.

Note:

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code File Structure**

a code file Crypto\_KeyManagement.c.c

<span id="page-11-3"></span>**[SWS\_Crypto\_00003]** dIf an off-chip crypto hardware module (e.g. external HSM) is

Hint: If the Crypto Driver uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Crypto Driver

<span id="page-11-5"></span>**[SWS\_Crypto\_00116]** dThe Crypto Driver shall be able to store key material in a non-

The Crypto Drivers are called by the Crypto Interface (CRYIF), which is implemented

The Crypto Drivers access the underlying hardware and software objects, to calculate results with their cryptographic primitives. The results shall be forwarded to the CRYIF.

<span id="page-11-4"></span>**[SWS\_Crypto\_00005]** dThe code file structure shall contain a source file Crypto.c and

12 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

The code file structure is not defined within this specification completely.

used, the Crypto Driver shall use services of other MCAL drivers (e.g. SPI).c

<span id="page-12-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[4\]](#page-9-6) and [\[5\]](#page-9-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Crypto\\_91000\]](#page-49-4)

[\[SWS\\_Crypto\\_91000\]](#page-49-4)

[\[SWS\\_Crypto\\_91001\]](#page-50-1)

[\[SWS\\_Crypto\\_00254\]](#page-28-0)

[\[SWS\\_Crypto\\_00251\]](#page-36-2)

[\[SWS\\_Crypto\\_00040\]](#page-45-4)

[\[SWS\\_Crypto\\_00268\]](#page-44-1)

[\[SWS\\_Crypto\\_00013\]](#page-18-1)

[\[SWS\\_Crypto\\_00267\]](#page-43-0)

[\[SWS\\_Crypto\\_00268\]](#page-44-1)

[\[SWS\\_Crypto\\_00268\]](#page-44-1)

[\[SWS\\_Crypto\\_91000\]](#page-49-4) [\[SWS\\_Crypto\\_91016\]](#page-49-5)

[\[SWS\\_Crypto\\_00184\]](#page-27-1) [\[SWS\\_Crypto\\_00185\]](#page-29-1) [\[SWS\\_Crypto\\_00186\]](#page-30-0) [\[SWS\\_Crypto\\_00187\]](#page-30-1) [\[SWS\\_Crypto\\_00188\]](#page-30-2) [\[SWS\\_Crypto\\_00189\]](#page-31-1) [\[SWS\\_Crypto\\_00190\]](#page-31-2) [\[SWS\\_Crypto\\_00191\]](#page-31-3) [\[SWS\\_Crypto\\_00192\]](#page-32-1) [\[SWS\\_Crypto\\_00193\]](#page-32-2) [\[SWS\\_Crypto\\_00243\]](#page-34-0) [\[SWS\\_Crypto\\_00244\]](#page-34-1) [\[SWS\\_Crypto\\_00245\]](#page-34-2) [\[SWS\\_Crypto\\_00246\]](#page-35-1) [\[SWS\\_Crypto\\_00247\]](#page-35-2) [\[SWS\\_Crypto\\_00251\]](#page-36-2)

[\[SWS\\_Crypto\\_00242\]](#page-33-2) [\[SWS\\_Crypto\\_00248\]](#page-35-3) [\[SWS\\_Crypto\\_00249\]](#page-35-4) [\[SWS\\_Crypto\\_00250\]](#page-36-3)

[\[SWS\\_Crypto\\_00266\]](#page-42-0) [\[SWS\\_Crypto\\_91018\]](#page-48-2)

[\[SWS\\_Crypto\\_00248\]](#page-35-3) [\[SWS\\_Crypto\\_00249\]](#page-35-4) [\[SWS\\_Crypto\\_00250\]](#page-36-3) [\[SWS\\_Crypto\\_00251\]](#page-36-2) [\[SWS\\_Crypto\\_91023\]](#page-80-2) [\[SWS\\_Crypto\\_91024\]](#page-81-2)

[\[SWS\\_Crypto\\_00243\]](#page-34-0) [\[SWS\\_Crypto\\_00246\]](#page-35-1) [\[SWS\\_Crypto\\_91023\]](#page-80-2) [\[SWS\\_Crypto\\_91024\]](#page-81-2) [\[SWS\\_Crypto\\_91025\]](#page-81-3) [\[SWS\\_Crypto\\_91026\]](#page-82-1)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

implemented by AUTOSAR Basic Software Modules shall be void

function to read out the version information of a dedicated module

configuration structure as single

The Crypto Stack shall allow static configuration of keys used for

The Crypto Stack shall support detection of invalid keys

The CSM module shall distinguish

The configuration files of the crypto stack modules shall be readable for

The Crypto Driver module shall strictly separate error and status

The Crypto Driver shall provide access to all cryptographic algorithms

Key manager operation shall either run synchronously or asynchronously.

KeyM shall be highly configurable to support different OEM use cases

Key material shall be securely stored

5

13 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Keys shall not be used if they are

The KeyM module shall support verification of certificates based on

supported by the hardware

<span id="page-12-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-14"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-12-15"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-12"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-12-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-10"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-9"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-12-4"></span>**[SRS\_CryptoStack\_-**

**00008]**

**00061]**

**00086]**

**00094]**

**00095]**

**00098]**

**00106]**

**00111]**

**00115]**

**00117]**

**00118]**

implementation

cryptographic jobs

between error types

human beings

information

configured rules

empty or corrupted

either in NVM or CSM

4

**Table 6.1: Requirements Tracing**

14 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[\[SWS\\_Crypto\\_91026\]](#page-82-1)

[\[SWS\\_Crypto\\_00243\]](#page-34-0)

[\[SWS\\_Crypto\\_00215\]](#page-50-2)

**Requirement Description Satisfied by**

programmed correctly

*Initialization functions*

operation

<span id="page-13-1"></span>**[SWS\_BSW\_00050]** Check parameters passed to

Provide a proof that the key has been

Cleanup all key material on shutdown

<span id="page-13-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-13-0"></span>**[SRS\_CryptoStack\_-**

**00119]**

**00120]**

<span id="page-14-0"></span>**7 Functional specification**

vices.

Crypto Driver Object.

<span id="page-14-1"></span>**7.1 Pre-Configuration**

delivered with the BSWMD-file of the Crypto Driver.

**Figure 7.1: AUTOSAR Layered View with Crypto Driver Module**

The Crypto Driver module is located in the micro controller abstraction layer and is below the Crypto Interface module and Crypto Service Manager module. It implements a generic interface for synchronous and asynchronous cryptographic primitives. It also supports key storage, key configuration, and key management for cryptographic ser-

To provide cryptographic functionalities an ECU needs to integrate one unique Crypto Service Manager module and one Crypto Interface. However, the Crypto Interface can access several Crypto Drivers, each of them is configured according to the underlying

A Crypto Driver Object represents an instance of independent crypto hardware "device" (e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where jobs are able to encrypt, decrypt, sign or

The vendor of the Crypto Driver has to provide a pre-configuration for the Crypto Driver which represents the capabilities of the Crypto Driver. The pre-configuration shall be

15 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

verify data. The Crypto Driver Object is the endpoint of a crypto channel.

<span id="page-15-0"></span>**7.1.1 CryptoPrimitive configuration**

setting secondary family values.

at least checked at runtime.

(custom-)family and (custom-)mode are possible.

this CryptoPrimitiveService must be defined.c

The Crypto Driver contains one or more crypto driver objects that each supports one or more crypto primitive service. Algorithm family and mode provides details on how to operate crypto primitive services. For example, the crypto primitive service "Encrypt" supports the Family "AES" and the mode "CBC". Further refinements are required by

The CryptoPrimitive configuration of a crypto driver object defines the possible options for a crypto primitive service. From the example above, the driver can support the modes CBC or ECB for an AES algorithm. This is sometimes referred as the "capabilities" of the driver for a specific crypto primitive service. Thus, a CryptoPrimitive may configure several family and mode values if it is applicable for a crypto service primitive.

The job configuration of the CSM contains a reference to a CsmPrimitive. The corresponding Config section of this CsmPrimitive also defines the families and mode, but with multiplicity of 1, to identify uniquely what combination of family and mode shall be used for a job. At least, the associated crypto driver object must contain a CryptoPrimitive that supports the configuration. This shall be ensured on configuration level and

To support new features for a crypto service which aren't yet modelled in the specification (in the various enumerations of family and mode), custom specific algorithm families and modes can be configured in the crypto driver. The CryptoPrimitive references to these custom values to indicate what combination of crypto primitive service,

The CSM job configuration need to reference to these custom configuration items.

tiveAlgorithmFamilyCustom and CryptoPrimitiveAlgorithmModeCustom.c

<span id="page-15-1"></span>**[SWS\_Crypto\_00239]** dA crypto driver that supports algorithm families and algorithm modes beyond the pre-defined ones available in [\[ECUC\\_Crypto\\_00035\]](#page-109-1), [\[ECUC\\_Crypto\\_00036\]](#page-111-0) and/or [\[ECUC\\_Crypto\\_00037\]](#page-112-0) shall define custom specific value algorithm families and algorithm modes through the containers CryptoPrimi-

<span id="page-15-2"></span>**[SWS\_Crypto\_00240]** dThe CryptoPrimitiveAlgorithmModeCustom/CryptoPrimitiveAlgorithmModeCustomId and CryptoPrimitiveAlgorithmFamilyCustom/ Crypto-

<span id="page-15-3"></span>**[SWS\_Crypto\_00241]** dA CryptoPrimitive shall define one CryptoPrimitiveService and can define one or more items for CryptoPrimitiveAlgorithmFamily, CryptoPrimitiveAlgorithmMode, CryptoPrimitiveAlgorithmSecondaryFamily, CryptoPrimitiveAlgorithmFamilyCustomRef and CryptoPrimitiveAlgorithmModeCustomRef as long as all permutations of the multiple items can be supported. Otherwise, further CryptoPrimitive(s) for

16 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

PrimitiveAlgorithmFamilyCustomId shall use the reserved range from 128..254.c

A crypto primitive service ENCRYPT may support AES and 3DES with mode ECB and CBC in all permutations (AES-CBC, AES-ECB, 3DES-CBC and 3DES-ECB). But a crypto primitive service ENCRYPT, with support of family items for AES and RSA and mode CBC are not valid, because RSA-CBC is not reasonably supported. In this case,

The capabilities of a Crypto Driver can be divided in the two main topics: key storage and supported algorithms. The supported algorithms can be pre-configured by creating a new CryptoPrimitive container (e.g. MacGenerate). In this container the vendor can now specify that the Crypto Driver is for example only capable of doing a CMAC. In this

CryptoPrimitiveAlgorithmSecondaryFamily = CRYPTO\_ALGOMODE\_NOT\_SET

The primitive MacGenerate can then be referenced by the Crypto Driver Object to show, that it is capable of doing a CMAC. If no other primitives a pre-configured, the

If all primitives are independent from each other, a vendor would pre-configure one Crypto Driver Object for each primitive. Otherwise, there would be one Crypto Driver

The keys, which are provided by the Crypto Driver can also be pre-configured. A CryptoKey container references a specific CryptoKeyType. The CryptoKeyType provides the information which key elements are contained in a CryptoKey referencing

• if the element can be read/written with data smaller than the maximum size

17 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

• the init value after startup if the element is not already initialized

a new CryptoPrimitive for RSA shall be defined.

<span id="page-16-0"></span>**7.1.2 Cryptographic capabilities**

case, an example configuration would be:

CryptoPrimitiveService = MacGenerate

Object, which would reference all primitives.

• the maximum size of the element

<span id="page-16-1"></span>**7.1.3 Available Keys**

this CryptoKeyType.

• read/write access

CryptoPrimitiveAlgorithmFamily = CRYPTO\_ALGOFAM\_AES

CryptoPrimitiveAlgorithmMode = CRYPTO\_ALGOMODE\_CMAC

Crypto Driver Object is not able to perform e.g. an AES encryption.

The vendor also pre-configures the key elements to define:

Example:

The init value is the value, which is stored into the key element at the initialization of the crypto driver when the key element is empty. It is e.g. used for the key element with the id CRYPTO\_KE\_<Service>\_ALGORITHM. This way, the key management functions can be configured. To provide e.g. different key exchange algorithms in one Crypto Driver, the vendor can pre-configure the following containers and set the init values of the CRYPTO\_KE\_<Service>\_ALGORITHM key element to a vendor specific value:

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

18 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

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

<span id="page-18-2"></span>**[SWS\_Crypto\_00012]** dIn case several Crypto Driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be distinguished such that no two definitions with the same name are

The name shall be formatted according to [SWS\_BSW\_00102]: Crypto\_<vi>\_<ai>,

dThe Crypto Driver may support all crypto primitives that are supported by the under-

19 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CBC, the CryptoKeyType could be extended by needed elements:

• CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519

• CryptoKeyElement\_KeyExchange\_PartnerPubKey

• CryptoKeyElement\_KeyExchange\_OwnPubKey

• CryptoKeyElement\_KeyExchange\_SharedValue

The Crypto Driver can have one or more Crypto Driver Objects.

where <vi> is the vendorId and <ai> is the vendorApiInfix.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00098](#page-12-1)

CryptoKeyType\_KeyExchange\_Cipher\_combined

• CryptoKeyElement\_KeyExchange\_Base

• CryptoKeyElement\_KeyExchange\_PrivKey

underlying cryptographic primitive.

**–** ID = 1

• CryptoKeyElement\_Cipher\_IV

tomatically used as encryption key.

<span id="page-18-0"></span>**7.2 General Behavior**

generated.

<span id="page-18-1"></span>**[SWS\_Crypto\_00013]**

lying hardware object.c

A job, declared in CSM specification [\[2\]](#page-9-4), is an instance of a configured cryptographic

<span id="page-19-2"></span>**[SWS\_Crypto\_00014]** dA Crypto Driver Object shall only support processing one job

<span id="page-19-4"></span>**[SWS\_Crypto\_00117]** dA Crypto Driver with n Crypto Driver Objects shall be able to

Hint: Jobs, that are in the job queue (described in chapter [7.2.3.1\)](#page-23-1), do not count as in

<span id="page-19-5"></span>**[SWS\_Crypto\_00224]** dIf a Crypto Driver requires Random Number Generator services for internal use (e.g. [Crypto\\_KeyExchangeCalcPubVal](#page-76-1)), it shall configure the first Crypto Driver Object (object number 0) for this purpose. The configuration is

It is also possible to configure and use other Crypto Driver Objects with its own default

<span id="page-19-1"></span>**[SWS\_Crypto\_00225]** dIf a Crypto Driver Object has no default Random Number Generator but requires Random Number values, it shall use Crypto Driver Object 0 to re-

It should be noted, that this can lead to a conflict that must be arbitrated within the crypto driver and its objects. Especially, additional delays for a crypto service operation

<span id="page-19-6"></span>**[SWS\_Crypto\_00226]** dA Crypto Driver Object shall only call a default random number

<span id="page-19-3"></span>**[SWS\_Crypto\_00017]** d"START" indicates a new request of a crypto primitive, and it

"job is being processed" means that the corresponding crypto driver object is currently and actively processing this job. When a job is not finished but the crypto driver object

20 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

done in [\[ECUC\\_Crypto\\_00044\]](#page-94-0) and [\[ECUC\\_Crypto\\_00045\]](#page-94-1).c

can be expected due to the generation of random number values.

primitive.

at one time.c

processing.

process n jobs in parallel.c

Random Number Generator.

quest the Random Numbers.c

generator of its own Crypto Driver.c

shall cancel all previous requests of the same job.c

<span id="page-19-0"></span>**7.2.1 Normal Operation**

Note:

is not active with it (because, e.g., the operation "FINISH" is outstanding) this does not

To unite a single call function and a streaming approach for the crypto services, there is one interface [Crypto\\_ProcessJob](#page-51-2) with a service operation parameter (embedded in job structure parameter). This service operation is a flag field, that indicates the operation modes "START", "UPDATE" or "FINISH". It declares explicitly which operation

If the "UPDATE" flag is set, the crypto primitive expects input data. "FINISH" indicates, that after this function call, all data are fed completely and the crypto primitive can

These operations can be combined to execute multiple operations at once. Then, the

The coherent single call approach could improve the performance due to less overhead. Instead of calling the explicit API multiple times, only one call is necessary. This approach is intended to be used with small data input, which demand fast processing.

The diagram in [\[SWS\\_Crypto\\_00018\]](#page-20-0) shows the state machine of a job of this design

Active

Crypto\_Operationmode\_Start

Error E\_OK EntryPoint

Error

[error]

[error]

Update

[error]

Crypto\_Operationmode\_Update

21 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Idle

E\_OK

Finish

[successful finish]

Crypto\_Operationmode\_Finish

operations are performed in the order "START", "UPDATE", "FINISH".

without considering the transitions because of errors.

Start

Crypto\_Operationmode\_Update

stm Domain Objects

Initial

mean that this job is being processed.

Note:

will be performed.

finalize the calculations.

<span id="page-20-0"></span>**[SWS\_Crypto\_00018]** d

<span id="page-21-0"></span>**[SWS\_Crypto\_00019]** dAfter initialization the crypto driver is in "idle" state.c

shall switch to "Active" state and process the new one.c

No other job could be processed meanwhile.

the 3 modes "START", "UPDATE" and "FINISH".

<span id="page-21-1"></span>**[SWS\_Crypto\_00020]** dIf [Crypto\\_ProcessJob](#page-51-2) is called while in "Idle" or "Active" state and with the operation mode "START", the previous request shall be cancelled. That means, that all previously buffered data for this job shall be reset, and the job

Resetting a job using "START" is only possible when the job is not actively being pro-

<span id="page-21-3"></span>**[SWS\_Crypto\_00118]** dIf [Crypto\\_ProcessJob](#page-51-2) is called while the job is in state "Idle" and the "START" flag in the operation mode is not set, the function shall return

If [Crypto\\_ProcessJob](#page-51-2) is called while in "Active" state and with the operation mode "UPDATE", the crypto primitive is fed with input data. In terms of streaming of arbitrary amounts of user data multiple calls with operation mode "UPDATE" is used, to feed more input data to the previously ones. In the "Update" state, there are usually also calculations of intermediate results of cryptographic primitives. Actually, in some cases (e.g. AES Encryption in CBC mode) there is also the generation of output data. While operating with the streaming approach ("Start", "Update", "Finish") the Crypto Driver Object is waiting for further input ("Update") until the "Finish" state has been reached.

<span id="page-21-2"></span>**[SWS\_Crypto\_00023]** dIf [Crypto\\_ProcessJob](#page-51-2) is called while in "Active" state and with the operation mode "FINISH", the cryptographic calculations shall be finalized. Additional data (i.e. the MAC to be tested on a MAC verification service) shall be available at this point to process this job successfully. The results of the calculations shall be stored in the output buffers. At end of the processing the Crypto Driver shall

To process a crypto service with a single call with [Crypto\\_ProcessJob](#page-51-2) the operation mode "CRYPTO\_OPERATIONMODE\_SINGLECALL" is a disjunction (bitwise OR) of

22 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

c

Note:

cessed.

Note:

with E\_NOT\_OK.c

switch to "Idle" state.c

<span id="page-22-3"></span>**[SWS\_Crypto\_00025]** dIf an internal error occurs, the corresponding job state shall be

<span id="page-22-7"></span>**[SWS\_Crypto\_00119]** dIf an internal error occurs while processing an asynchronous job, the corresponding job state shall be set to "Idle" and all input data and intermediate results shall be discarded. Further, the callback notification shall be called with an

Note: The information whether the job shall be processed synchronously or asyn-

<span id="page-22-4"></span>**[SWS\_Crypto\_00026]** dWhen the synchronous job processing is used, the corresponding interface functions shall compute the result synchronously within the context

<span id="page-22-8"></span>**[SWS\_Crypto\_00199]** dIf the Crypto Driver has a queue and if a synchronous job is issued and the priority is greater than the highest priority available in the queue, the Crypto Driver shall disable processing new jobs from the queue until the next call of the main function has finished that follows after completion of the currently processed

Note: Channels may hold jobs of both asynchronous and synchronous processing type. If so, a synchronous job might not be accepted for processing although its job's

<span id="page-22-5"></span>**[SWS\_Crypto\_00027]** dIf the asynchronous job processing is used, the interface functions shall only hand over the necessary information to the primitive. The actual com-

<span id="page-22-6"></span>**[SWS\_Crypto\_00028]** dFor each asynchronous request the Crypto Driver shall notify CRYIF about the completion of the job by calling the CRYIF\_CallbackNotification function passing on the job information and the result of cryptographic operation.c

23 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

set to "Idle" and all input data and intermediate results shall be discarded.c

appropriate error code.c

of this function call.c

job.c

<span id="page-22-0"></span>**7.2.2 Functional Requirements**

chronously is part of the Crypto\_JobType.

<span id="page-22-1"></span>**7.2.2.1 Synchronous Job Processing**

priority is higher than those of all asynchronous jobs.

<span id="page-22-2"></span>**7.2.2.2 Asynchronous Job Processing**

putation may be kicked-off by the main function.c

The Crypto Driver provides two services: (1) the crypto services itself and (2) key

<span id="page-23-2"></span>**[SWS\_Crypto\_00029]** dOptionally, every Crypto Driver Object shall be able to line up

<span id="page-23-6"></span>**[SWS\_Crypto\_00179]** dThe Crypto Driver Object shall disable queueing when the size

<span id="page-23-3"></span>**[SWS\_Crypto\_00030]** dThe queue shall sort the jobs according to the configured jobs'

<span id="page-23-4"></span>**[SWS\_Crypto\_00031]** dIf [Crypto\\_ProcessJob](#page-51-2) is called, when the queue is empty and the Crypto Driver Object is not busy the Job shall switch to the state 'active' and

<span id="page-23-5"></span>**[SWS\_Crypto\_00032]** dIf [Crypto\\_ProcessJob](#page-51-2) is called and the queue is full, the

It has to be ensured, that the asynchronous jobs are processed fast enough to avoid

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

A Crypto Driver Object can handle different jobs with synchronous and asynchronous job processing at the same time. However, synchronous job processing and jobqueuing might not be useful. So, if synchronous job processing is chosen, the job queue will not be used, and a job will only be processed, when the Crypto Driver Ob-

24 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-23-0"></span>**7.2.3 Design Notes**

<span id="page-23-1"></span>**7.2.3.1 Priority-dependent Job Queue**

of the crypto driver queue is set to 0.c

execute the crypto primitive.c

function shall return with [CRYPTO\\_E\\_BUSY](#page-48-3).c

that the synchronous job has to wait for a long time.

jobs into a queue to process them one after the other.c

The higher the job priority value, the higher the job's priority.

management.

priority.c

Note:

Note:

asynchronous jobs.

ject is not busy.

<span id="page-24-3"></span>**[SWS\_Crypto\_00121]** dIf [Crypto\\_ProcessJob](#page-51-2) is called and the Job is in "ACTIVE" state, the [Crypto\\_ProcessJob](#page-51-2) shall check if the requested job matches the current

This implicates that only jobs with operation mode "START" shall be queued. If a job with operation mode "START" has been finished, the Crypto Driver Object is waiting for input. The callback function indicates the callee that an "UPDATE" or "FINISH" call

<span id="page-24-1"></span>**[SWS\_Crypto\_00033]** dIf [Crypto\\_ProcessJob](#page-51-2) is called with asynchronous job processing and the queue is not full, but the Crypto Driver Object is busy and if the job has the operation mode "START", the Crypto Driver Object shall put the job into the queue

<span id="page-24-2"></span>**[SWS\_Crypto\_00034]** dIf [Crypto\\_ProcessJob](#page-51-2) is called with synchronous job processing and the queue is not full, but the Crypto Driver Object is busy, the Crypto Driver Object shall not queue the job and return [CRYPTO\\_E\\_BUSY](#page-48-3). No job shall be put in any

Examples of key elements are the key material itself, an initialization vector, a seed

Each key element has a defined access right for read or write access. The access right itself is defined by enumerations with an assigned value (see [\[ECUC\\_Crypto\\_00024\]](#page-104-0) or [\[ECUC\\_Crypto\\_00027\]](#page-105-1)) in the configuration of a CryptoKeyElement. The integer values of these enumerations are chosen in a way, that the assignment of an access right to a key element also deduces further right accesses. The lower the value, the higher the access right. This allows an easy compare of the assigned value to a required right

If a key element has access rights of CRYPTO\_RA\_INTERNAL\_COPY=2, the right permission also applies to CRYPTO\_RA\_ENCRYPTED=1 and CRYPTO\_RA\_ALLOWED=0, because both rights of the assigned enumeration

<span id="page-24-4"></span>**[SWS\_Crypto\_00219]** dAccess rights shall be taken into account when direct access

25 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

values are lower and therefore are lower in the ranking of the access rights.

to key elements are required. This applies for read and write access.c

state for random number generation, or the proof of the SHE standard.

job in the Crypto Driver Object and if yes, bypass it from queueing.c

shall be performed.

and return E\_OK.c

<span id="page-24-0"></span>**7.2.4 Key Management**

access by numbers.

Example:

A key consists of one or more key elements.

queue.c

Keys or key elements can be copied using the key copy interface functions. This allows, for example, to store keys in one driver channel that provides secure key storage and to distribute them to other driver implementations that have no such capabilities. However, it is important that access rights to key elements are guarded within the copy operation

<span id="page-25-4"></span>**[SWS\_Crypto\_00220]** dA source key element must have higher or the same rights than the destination key element when key elements are copied using the key copying interfaces. A source key must have at least the rights

An internal copy operation can only be performed if the key elements are located in the

<span id="page-25-5"></span>**[SWS\_Crypto\_00221]** dJobs shall use the assigned key elements without guarding

must have access rights CRYPTO\_RA\_INTERNAL\_COPY or lower.

• If a key element is used for input using the input re-direction, the key element

If input re-direction is used for CryptoPrimitiveService ENCRYPT/DECRYPT or AEAD\_ENCRYPT/AEAD\_DECRYPT, the access rights must be set to

• If a key element is used for output re-direction, the key element must have access

• Any key element that is used to generate keys using Key Exchange operation shall have access rights of at least CRYPTO\_RA\_INTERNAL\_COPY or lower.

• For Key Derivation, the source key shall have access rights of at least CRYPTO\_RA\_INTERNAL\_COPY or lower. The destination key shall have at

<span id="page-25-2"></span>**[SWS\_Crypto\_00037]** dThe index of the different key elements from the different

<span id="page-25-0"></span><sup>1</sup>Rationale: This is to avoid using a key element as input and (another for) output for encrypt and

26 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

crypto services are defined as in imported types table [SWS\_Csm\_01022].c

<span id="page-25-3"></span>**[SWS\_Crypto\_00038]** dA key has a state which is either "valid" or "invalid".c

<span id="page-25-1"></span>successively decrypt that key which would allow to extract the secret key in plaintext at the end. <sup>2</sup>This is to avoid to deduce the source key when using weak key derivation algorithms.

.

to avoid unintended disclosure of stored keys.

Info:

c

same crypto driver object.

CRYPTO\_RA\_INTERNAL\_COPY or lower to get copied.c

the key access rights with the following exceptions:

rights CRYPTO\_WA\_INTERNAL\_COPY or lower.

least the access right of its source key or lower[2](#page-25-1)

RA\_ENCRYPTED or lower.[1](#page-25-0)

<span id="page-26-0"></span>**[SWS\_Crypto\_00039]** dIf a key is in the state "invalid", crypto services which make

Note: In case of error observed during [Crypto\\_KeyElementSet](#page-61-0) API call, the status

If a key (or key element) is currently in use by a crypto service, the state of the key has to be "valid". When the [Crypto\\_KeyElementSet](#page-61-0) is called, the key state is set to "invalid". So, the job which is currently running will probably work with an inconsistent key. It is up to the application to only change key, if currently no primitive works with

Note: The mapping of keys and key elements to SHE hardware functionality is possible without being subject to any restrictions except that read and write access through key management interfaces must be performed in encrypted form due to hardware constrains. To provide an environment for legacy software the single key used by the hardware can be placed in a key element referenced by several keys. Every key has also a unique reference to a key element containing an identifier. The driver implemented according to this specification can hence wrap existing SHE hard- and software and pass the data from the key elements to the existing SHE driver. In this use case one key element could contain a counter that could be read and written by the driver as well as the application. This counter could be used to detect if the key was overwritten. The loading of a key into the actual hardware key slot could be done immediately before the key is used, which would result in a combined loading and processing of the key, as well as a separate operation following the writing of a key into a key element. This

If a new driver is to be implemented, it would also be possible to configure keys with completely independent key elements. These independent keys can be stored in RAM and passed to the hardware key slot only when required for an operation. The number of keys stored in the driver can be independent of (and much larger than) the number of hardware key slots. This requires, of course, a handling and storing of keys in software

Storing keys permanently is done by calling [Crypto\\_KeySetValid](#page-62-0) with the configuration parameter CryptoKeyElementPersist set. As in most cases writing operation takes some time it is recommended to store key permanently using the

Different key types can have compatible key elements. In this case the keyElementId has the same value. Key elements with the same keyElementId may be regarded as

Example is the generation of a key with the Key Management Interface and usage of

27 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

would result in separate operations for loading and processing the key.

compatible. This way, the same key can be used for different services.

The key material therefore shall always have the keyElementId 1.

the same key in a primitive like MacGenerate afterwards.

use of that key, shall return with [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-48-4)c

of the key element needs to be considered as unknown.

that key (element).

with all potential drawbacks.

CRYPTO\_KEYSETVALID job interface.

A key element may not be fully written. In some cases, the size of data to be stored in the key element can vary, e.g. asymmetric key elements. The Crypto Driver shall store the actually written size of data for internal usage and for exporting the element with [Crypto\\_KeyElementGet](#page-64-0). If the key element shall allow to be not fully read or written can be configured with the parameter CryptoKeyElementAllowPartialAccess in

The key element with ID 1 is a particular key that provides the cryptographic key for the

In IETF RFC, keys are described in a specific format to provide a common and compact

To support this standard also within AUTOSAR, the following chapter describes key

This allows to provide a given key in such a format to the crypto driver, e.g. from parts of a certificate without the needs for an application to analyse the structure and to

By supporting the IETF RFC within the crypto driver, the key material can be provided

If supported, the extraction of the required key elements, such as private or public key

It is unlikely to compose such formats back to the application by the crypto driver. Thus, such a key element might only be temporarily stored and may not persisted in

dAsymmetric key material with identification is specified in accordance to RFC5958 in ASN.1 format. The key material with the format specifier CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 needs to follow this for-

28 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

"composed" format (M1M2M3), e.g. to retrieve that after reset.

the CryptoKeyElement container.

related cryptographic primitive.

way to transport them between entities.

formats that are supported by AUTOSAR.

fields, is accomplished in the driver.

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

OneAsymmetricKey ::= SEQUENCE {

KeyAlgorithm KeyAlgorithmIdentifier,

attributes\* [0] Attributes OPTIONAL,

<span id="page-27-0"></span>**7.2.5 Key Formats**

construct that data.

<span id="page-27-1"></span>**[SWS\_Crypto\_00184]**

mat specification:

version Version,

keyMaterial KeyMaterial,

as is.

...,

...

}

{ PUBLIC-KEY,

applied.

specification:

AlgorithmIdentifier:

subjectPublicKey:

The public key itself.c

{ PrivateKeyAlgorithms } }

<span id="page-28-0"></span>**[SWS\_Crypto\_00254]**

KeyMaterial ::= OCTET STRING

[[2: publicKey\* [1] PublicKey OPTIONAL ]],

The elements have the following meaning:

Version ::= INTEGER { v1(0), v2(1) } (v1, ..., v2)

KeyAlgorithmIdentifier ::= AlgorithmIdentifier

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

SubjectPublicKeyInfo ::= SEQUENCE

The elements have the following meaning:

A value that identifies the format by its object identifier (OID).

{ algorithm AlgorithmIdentifier,

subjectPublicKey BIT STRING }

\* The optional values for key attributes and the PublicKey are currently not used within the crypto driver and is listed here just for compatibility reason to RFC5958. A driver shall tolerate the provision of this information but doesn't need to evaluate its contents.

– Content varies based on the type of the key and is specified by its AlgorithmIdentifier.

– The KeyAlgorithmIdentifier defines which format specifier for KeyMaterial shall be

dPublic key material with identification is specified in accordance to RFC5280, section 4.1. The key material with the format specifier CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY needs to follow this format

29 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

AlgorithmIdentifier: A value that identifies the format by its object identifier (OID).c

<span id="page-29-0"></span>**7.2.5.1 Definition of RSA Key Material**

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

dFor CRYPTO\_KE\_FORMAT\_BIN\_ RSA\_PRIVATEKEY the parameter 'KeyMaterial OCTET STRING' for RSA private keys is defined according to IETF RFC8017 and

<span id="page-29-1"></span>**[SWS\_Crypto\_00185]**

has the following contents:

version Version,

modulus INTEGER, – n

prime1 INTEGER, – p

prime2 INTEGER, – q

KeyMaterial ::= RSAPrivateKey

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

c

• privateExponent is the private exponent d.

The fields of type RSAPrivateKey have the following meanings:

ment. It shall be 0 for this version of the document.

• version is the version number, for compatibility with future revisions of this docu-

• coefficient is the Chinese Remainder Theorem coefficient (inverse of q) mod p.

30 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

RSAPrivateKey ::= SEQUENCE {

The values for prime1, prime2, exponent1, exponent2 and coefficient are optional. If prime1 is not provided, none of the following values in the list shall be provided.

dThe RSA public key in the format CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY

dFor the RSA public key in the format CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY

Considering RFC5280, section 4.1, the SubjectPublicKeyInfo follows directly the definition described above. Thus, a key type of CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY matches SubjectPublicKeyInfo and CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY matches the subjectPublicKey

dThe algorithm identifier for RSA keys shall have the value 1.2.840.113549.1.1.1. This corresponds to the ASN.1 coded OID value "2A 86 48 86 F7 0D 01 01 01". This OID shall be provided whenever an AlgorithmIdentifier for RSA is required. In other words, when a key has the format CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 or CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY and is used for RSA, the

31 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Note:

}

c

Otherwise, the key shall be rejected.

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

The fields of type RSAPublicKey have the following meanings:

the "subjectPublicKey BIT STRING" is defined as "RSAPublicKey".

<span id="page-30-0"></span>**[SWS\_Crypto\_00186]**

is provided as follows:

modulus INTEGER, – n

<span id="page-30-1"></span>**[SWS\_Crypto\_00187]**

Explanation:

in this definition.c

<span id="page-30-2"></span>**[SWS\_Crypto\_00188]**

RSAPublicKey ::= SEQUENCE {

publicExponent INTEGER, – e

• modulus is the modulus n.

• publicExponent is the public exponent e.

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

AlgorithmIdentifier must have this value.

Note: In some cases, a NULL value is followed directly to the OID. So, a value that follows directly after this OID in the same sequence is optional and should be tolerated.c

dDue to a lack of clear and efficient standard definition for ECC keys, key material for ECC is defined as binary information in the format definition of CRYPTO\_KE\_FORMAT\_BIN\_OCTET. The length of data depends on the assigned

dPublic keys for NIST and Brainpool ECC curves are provided with their X and Y coor-

dPrivate keys for NIST and Brainpool ECC curves are provided with their X and Y

32 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

The number of bytes for the key depends on the implementation of the curve.

<span id="page-31-0"></span>**7.2.5.2 Definition of ECC Key Material**

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

The points are stored in little endian format.

NIST curve P(256) public key = X(32) | Y(32)

NIST curve P(192) public key = X(24) | Y(24)c

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

ECC Private Key = Point X | Point Y | Scalar.

The points and the scalar are stored in little endian format.

Brainpool curve P(256) = X(32) | Y(32) | SCALAR(32)c

coordinates and an additional scalar:

ECC Public Key = Point X | Point Y.

<span id="page-31-1"></span>**[SWS\_Crypto\_00189]**

curve operation.c

dinates:

Examples:

Example:

<span id="page-31-2"></span>**[SWS\_Crypto\_00190]**

<span id="page-31-3"></span>**[SWS\_Crypto\_00191]**

<span id="page-32-1"></span>**[SWS\_Crypto\_00192]**

Example:

on the curve:

Example:

ED25519 Public Key = Point X

ED25519 Public Key = X(32).c

<span id="page-32-2"></span>**[SWS\_Crypto\_00193]**

[SWS\_Csm\_01022]).

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

The point and the seed are stored in little endian format.

ED25519 Private Key = Seed K | Point X

ED25519 Private Key = Seed K(32) | X(32).c

<span id="page-32-0"></span>**7.2.5.3 Definition of SHE key material**

function but rather through key-set-valid operation).

e.g. in NV-RAM, to provide this information later on.c

The point is stored in little endian format.

dThe public key information for ED25519 contains a point on the curve:

dThe private key information for ED25519 contains a random constant and the point X

<span id="page-32-3"></span>**[SWS\_Crypto\_00255]** dIf a crypto key element is used as a secret key of a SHE hardware, then the configuration of CryptoKeyFormat/CryptoKeyElementFormat shall be set to CRYPTO\_KE\_FORMAT\_BIN\_SHEKEY. This indicates that the key element shall be presented in M1M2M3 format as specified in [\[6\]](#page-9-8). The function [Crypto\\_KeyEle](#page-61-0)[mentSet](#page-61-0) is used to load the key into the SHE hardware (not directly on a call to this

With [Crypto\\_KeyElementSet](#page-61-0), the parameter 'keyElementId' shall be set to 1. This can be taken from e.g. CRYPTO\_KE\_MAC\_KEY or CRYPTO\_KE\_CIPHER\_KEY (see

The SHE hardware provides M4M5 as the proof of the correct key processing and to confirm the operation. To extract this key information, an additional key element is needed. To read the proof after the key-set-valid operation, the function [Crypto\\_-](#page-64-0) [KeyElementGet](#page-64-0) with key element ID value '2' shall be used, e.g. with pre-defined macros CRYPTO\_KE\_MAC\_PROOF or CRYPTO\_KE\_CIPHER\_PROOF. The proof will only be available directly after a successful key-element-set followed by key-setvalid operation, e.g. within an ignition cycle. This means, the proof must not be stored,

33 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-33-0"></span>**7.2.6 Key Storage in NVM**

Important note:

and dealt with in the application.

<span id="page-33-1"></span>**7.2.6.1 Writing keys to NVM**

*Upstream requirements:* [SRS\\_CryptoStack\\_00061](#page-12-3)

synchronous call or asynchronously through the callback).c

<span id="page-33-2"></span>**[SWS\_Crypto\_00242]**

Rationale:

relation to configuration items is shown in Figure 7-2.

To allow a crypto driver to persist key elements in non-volatile memory, access to NVM is required. For this, the configuration of the crypto driver needs a reference to one or more NVM blocks. Keys with key elements that shall be persisted are to be assigned to these blocks. The elements that are to be persisted will then be written by the driver on validation and values are retrieved during initialization of the driver. The principal

**Figure 7.2: NvBlock configuration for key persistence**

The crypto driver only deals with the functional operation to store data to and read data from an NVM block. Any error handling like defects of NVM blocks must be captured

dThe storage of keys resp. their elements shall be initiated only when KEYSETVALID" is started, either by a call to [Crypto\\_KeySetValid](#page-62-0) or to [Crypto\\_ProcessJob](#page-51-2) with primitive service CRYPTO\_KEYSETVALID or CRYPTO\_KEYSETINVALID set. Thus, key element storage in NVM shall not be initiated on a call to [Crypto\\_KeyEle](#page-61-0)[mentSet](#page-61-0) or similar operation. The storage operation shall only take place if the validation was successfully finished and the operation returns E\_OK (either directly by a

Especially when key elements of a key have interdependencies to one or more other key element(s) of the same key, writing the key element immediately when it is set

34 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

has the risk, that the key itself can be inconsistent. In addition, the explicit initiation of the operation with KEYSETVALID allows the crypto driver to check the consistency and interdependency of all elements and storing will be denied if the check fails. Also, updating several elements of a key will result in a single write operation to NVM and not multiple times for each key element, which can reduce the total number of write

*Upstream requirements:* [SRS\\_CryptoStack\\_00008,](#page-12-2) [SRS\\_CryptoStack\\_00118,](#page-12-4) [SRS\\_Cryp-](#page-13-0)

dOn KEYSETVALID operation, writing the data block to NVM will be initiated by a call of the crypto driver to NvM\_SetRamBlockStatus(). This is the typical operation when the configuration CryptoNvBlock/CryptoNvBlockProcessing is set to DEFERRED.

If CryptoNvBlock/CryptoNvBlockProcessing is set to IMMEDIATE, the Crypto Driver will, besides the call to NvM\_SetRamBlockStatus(), also call NvM\_WriteBlock() immediately afterwards. This will trigger an immediate write of the NV RAM Block to

For proper operation it is recommended to set the parameter NvMBlockUseSetRam-BlockStatus and NvMSelectBlockForReadAll of the NVM to TRUE. The value NvMSelectBlockForWriteAll shall be set to TRUE if CryptoNvBlockProcessing is set to DE-

dIf a call to an NVM service (NvM\_SetRamBlockStatus() or NvM\_WriteBlock()) returns with E\_NOT\_OK, or when the callback function Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock> (see [\[SWS\\_Crypto\\_91026\]](#page-82-1)) indicates with Nvm\_RequestResultType that the block write operation has failed, the runtime error CRYPTO\_E\_RE\_NVM\_ACCESS\_FAILED shall be reported to the DET. In addition, the service call shall be requested again on the next execution of [Crypto\\_MainFunction](#page-83-5). The number of retries can be limited by the parameter

dIf a key is currently updated in NV RAM Block and has not yet been written by NVM, then this shall be reflected in the key status with CRYPTO\_KEYSTATUS\_UPDATE\_IN\_PROGRESS through the [Crypto\\_KeyGet-](#page-65-1)

35 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[toStack\\_00120](#page-13-0)

operations to NVM.

<span id="page-34-0"></span>**[SWS\_Crypto\_00243]**

non-volatile memory.c

<span id="page-34-1"></span>**[SWS\_Crypto\_00244]**

<span id="page-34-2"></span>**[SWS\_Crypto\_00245]**

[Status](#page-65-1) interface.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

CryptoNvBlock/CryptoNvBlockFailedRetries.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

Note:

FERRED.

<span id="page-35-1"></span>**[SWS\_Crypto\_00246]**

respective fields of the NvmBlockDescriptor.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00008](#page-12-2)

the previously persisted key elements for the associated Keys.c

shall be considered. Data consistency of the block may be considered.

*Upstream requirements:* [SRS\\_CryptoStack\\_00061,](#page-12-3) [SRS\\_CryptoStack\\_00117](#page-12-5)

this block shall be set with the value from the NV RAM Block data.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00061,](#page-12-3) [SRS\\_CryptoStack\\_00117](#page-12-5)

<span id="page-35-0"></span>**7.2.6.2 Reading Keys from NVM**

<span id="page-35-2"></span>**[SWS\_Crypto\_00247]**

<span id="page-35-3"></span>**[SWS\_Crypto\_00248]**

<span id="page-35-4"></span>**[SWS\_Crypto\_00249]**

Note:

key.c

Rationale:

*Upstream requirements:* [SRS\\_CryptoStack\\_00008,](#page-12-2) [SRS\\_CryptoStack\\_00118](#page-12-4)

dFor each configured CryptoNvBlock the Crypto driver shall provide a separate set of Crypto\_<vi>\_<ai>\_NvBlock\_xxx\_<NvBlock>() functions (xxx refers to Init, ReadFrom, WriteTo and Callback) (see chapter Callback notification). The short name of the CryptoNvBlock container replaces the tag <NvBlock>. The tags <vi> and <ai> are replaced as described in [\[SWS\\_Crypto\\_00012\]](#page-18-2). These functions shall be set as callbacks in the

dOn initialization of the crypto driver, the callback function Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock>() shall be called to retrieve

The format of the data within the NvBlock are local to the driver. At least, the driver needs to make sure that key elements and keys can be uniquely assigned within the NV RAM Block. Also, versioning of NV RAM Block data for future updates of the format

dOn initialization, if an NvBlock could be read successfully and the internal consistency check of the NvBlock data was successful, all key elements of the referencing keys to

dOn initialization, when reading an NvBlock for keys and the block is available but corrupted (driver internal data consistency check failed), all related keys shall be set to invalid. The length value of all associated key elements, where CryptoKeyElementPersist is set to TRUE, shall be set to 0 even if CryptoKeyElementInitValue is set for this

36 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

This shall prevent an attack where NvBlocks are manipulated to force the driver back

dIf an NvBlock has no data, respectively the NvBlock is empty, key elements of all referenced keys, where CryptoKeyElementInitValue is set, shall use this configured init

*Upstream requirements:* [SRS\\_CryptoStack\\_00008,](#page-12-2) [SRS\\_CryptoStack\\_00061,](#page-12-3) [SRS\\_Cryp-](#page-12-5)

dAfter initialization of all key elements at startup (either with default or with persisted data), the crypto driver shall check all keys and its key elements if they are valid (at least one key element has a value). If so, the corresponding key shall be set to VALID

The Crypto Driver can support vendor specific custom services and custom synchronous API functions, triggered by Csm\_CustomService and Csm\_CustomSync [\(](#page-79-1) [Crypto\\_CustomSync](#page-79-1)). In order to align the realization by different Crypto vendors for a particular use case, a mapping of parameters is required. This mapping is de-

<span id="page-36-4"></span>**[SWS\_Crypto\_00258]** dA Crypto profile shall define the mapping for the following pa-

37 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*Upstream requirements:* [SRS\\_CryptoStack\\_00061,](#page-12-3) [SRS\\_CryptoStack\\_00117](#page-12-5)

value (as if no key storage is configured for the key).c

[toStack\\_00117](#page-12-5)

<span id="page-36-1"></span>**7.2.7.1 Overview of custom service and function profiles**

fined by the definition of profiles for particular use case.

to an initial state.

<span id="page-36-3"></span>**[SWS\_Crypto\_00250]**

<span id="page-36-2"></span>**[SWS\_Crypto\_00251]**

<span id="page-36-0"></span>**7.2.7 Crypto Profiles**

rameters for Csm\_CustomService:

uint32 JobId Crypto\_OperationModeType mode uint32 targetKeyId const uint8\* inputPtr uint32 inputLength const uint8 \* secondaryInputPtr uint32 secondaryInputLength const uint8\* tertiaryInputPtr uint32 tertiaryInputLength

uint8\* outputPtr uint32\* outputLengthPtr uint8\* secondaryOutputPtr uint32\* secondaryOutputLengthPtr

Crypto\_VerifyResultType\* verifyPtr

c

state.c

<span id="page-37-2"></span>**[SWS\_Crypto\_00259]** dA Crypto profile shall define the mapping for the following pa-

<span id="page-37-0"></span>**7.2.7.2 Custom service and function profile 1 (KeyM and certificate manage-**

This profile defines how to use a custom service with the certificate management services specified for the KeyM. Using this profile enables the KeyM to forward the actual certificate processing to the Crypto Driver and its associated HSM. The Crypto profile provides a consistent mapping of the parameters from the KeyM services and functions to the Csm job configured for the custom service and to the custom synchronous API

The Crypto\_AlgorithmFamilyType is defined as CRYPTO\_ALGOFAM\_KEYM with value 0x80 and need to be configured via [\[ECUC\\_Crypto\\_00047\]](#page-118-1) CryptoPrimitiveAl-

The Crypto\_AlgorithmModeType is defined as CRYPTO\_ALGOMODE\_NOT\_SET with

The KeyM\_ServiceCertificate (ServiceId: 0x09) can be mapped by the KeyM to call

In case the data type mapped to a parameter of type unit8\* have a bigger size (e.g.

<span id="page-37-1"></span>**[SWS\_Crypto\_00260]** dEach Crypto profile shall define the mapping of the parame-

38 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

ters of Crypto\_CustomService to the using KeyM service/function.c

The ServiceInfoType is defined as CUSTOM\_SERVICE with value 0x15.

KeyM\_ServiceCertificateByCertId (ServiceId: 0x13).

uint16) the MSB should be the first byte.

rameters for Csm\_CustomSync:

uint32 keyId uint32 keyElementId uint32 targetKeyId uint32 targetKeyElementId

const uint8\* inputPtr uint32 inputLength uint8\* outputPtr uint32\* outputLengthPtr uint8\* secondaryOutputPtr uint32\* secondaryOutputLengthPtr

uint32 dispacthId = (uint32)(

**ment)**

gorithmFamilyCustomId.

value 0x00.

function [Crypto\\_CustomSync](#page-79-1).

c

uint32 dispatchId \*\*\*\* - unique id to identify the request

((ServiceInfoType << 24) & 0xFF000000) || ((CryptoPrimitiveAlgorithmFamilyCustomId << 16) & 0x00FF0000) || ((Crypto\_AlgorithmModeType << 8) & 0x0000FF00) || ((ServiceId ) & 0x000000FF))

\*\*\*\* dispatchId shall be set according to the rule:

<span id="page-38-0"></span>**[SWS\_Crypto\_00262] Crypto\_CustomService returns the actual error value of the KeyM service** dIf Crypto\_ProcessJob() is called for a job configured with service CUSTOM\_SERVICE and if CRYPTO\_E\_CUSTOM\_ERROR will be returned then secondaryOutputPtr shall contain the appropriate return value from

Note: The remaining return values relevant for service CUSTOM\_SERVICE map automatically as their enumeration values are identical, i.e. the following Crypto Driver

<span id="page-38-1"></span>**[SWS\_Crypto\_00263] Crypto\_CustomService returns the actual error value of the KeyM\_ServiceCertificate** dIf Crypto\_ProcessJob() is called for an asynchronous job configured with service CUSTOM\_SERVICE that is mapped from a KeyM API that will trigger KeyM\_ServiceCertificateCallbackNotification() and if CRYPTO\_E\_CUSTOM\_ERROR will be returned in the Crypto\_ResultType parameter, then uint8\* secondaryOutputPtr shall contain the appropriate value from

<span id="page-38-2"></span>**[SWS\_Crypto\_00264] Crypto\_CustomService returns the actual error value of the KeyM\_CertificateVerify** dIf Crypto\_ProcessJob() is called for an asynchronous job configured with service CUSTOM\_SERVICE that is mapped from a KeyM API that will trigger KeyM\_CertificateVerifyCallbackNotification() and if E\_OK or CRYPTO\_E\_CUSTOM\_ERROR will be returned in the Crypto\_ResultType parameter, then uint8\* secondaryOutputPtr shall contain the appropriate value from

Note: KeyM distinguishes between KeyM\_CertificateVerifyCallbackNotification() and KeyM\_ServiceCertificateCallbackNotification() callback functions having different data types of results, KeyM\_ResultType and KeyM\_CertificateStatusType. The configured Csm\_ApplicationCallbackNotification provides the result as a Crypto\_ResultType value. In case of an unrecoverable error, e.g. CRYPTO\_E\_BUSY, it is not possible to provide a value of KeyM\_ResultType or KeyM\_CertificateStatusType. Therefore, secondaryOutputPtr will only contain a valid result for KeyM if the Csm\_ApplicationCallbackNotification returns E\_OK or

39 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Std\_ReturnType values map directly to the according KeyM Std\_ReturnType:

Crypto\_KeyM\_ReturnType data type.c

• E\_NOT\_OK → E\_NOT\_OK

Crypto\_KeyM\_ResultType data type.c

CRYPTO\_E\_CUSTOM\_ERROR.

Mapping table for Csm\_CustomService:

• CRYPTO\_E\_BUSY → KEYM\_E\_BUSY

Crypto\_KeyM\_CertificateStatusType data type.c

• E\_OK → E\_OK

KeyM\_

CRYPTO\_

Csm\_CustomService KeyM\_ ServiceCertifi-

Crypto\_

const uint8 \* secondaryInputPtr

const uint8\* tertiaryInputPtr

uint32

uint32\* outputLengthPtr

uint8\*

Crypto\_ VerifyResultType\* verifyPtr

used

uint32 secondaryInputLength

tertiaryInputLength

secondaryOutputPtr

uint32\* secondary-OutputLengthPtr

execution onto the HSM.

mode

OperationModeType

cateByCertId

CRYPTO\_

const uint8\* inputPtr uint8 Service\*\*\* uint16

uint32

unit32

empty\*

const unit8 \* RequestData

RequestDataLength

ResponseDataLength

< sizeof(Std\_ReturnType)>

OPERATIONMODE\_ SINGLECALL

KeyM\_

service Id 0x13 0x0C 0x0D 0x0E processing type async async async async

uint32 JobId\*\*\*\*\* JobId of the referenced custom CSM job from the given certificate configuration

uint32 inputLength 1 2 0 1

uint8\* outputPtr uint8 ResponseData empty\* empty\* empty\*

<specific return value for that custom service>

VerifyCertificates

Return type Std\_ReturnType Std\_ReturnType Std\_ReturnType Std\_ReturnType

OPERATIONMODE\_ SINGLECALL

empty\* empty\* empty\* empty\*

empty\* empty\* empty\* empty\*

\* "empty": it's up to the vendor how to set the value of the parameter, but will not be

\*\*\* "Service" is the parameter KeyM\_ServiceCertificateType Service from the caller

The picture below shows the usage of the crypto driver (on HSM). Service requests from the application go to the standardized KeyM interfaces and if a crypto profile for custom processing defines the handling on HSM the crypto driver transfers the

40 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

\*\* "SvcId": is Service ID of the original KeyM API function; casted to uint32

\*\*\*\* "CertUpperId": most significant byte (MSB) of uint16 CertUpperId

\*\*\*\*\* "JobId": Referenced Csm key holds the KeyM certificate

CRYPTO\_

uint32 targetKeyId uint8 SvcId\*\* uint8 SvcId\*\* uint8 SvcId\*\* uint8 SvcId\*\*

CertUpperId\*\*\*\*

KeyM\_ VerifyCertificate

CRYPTO\_

OPERATIONMODE\_ SINGLECALL

empty\* empty\* KeyM\_CertDataType[]

empty\* empty\* NumberOfCertificates

empty\* empty\* empty\*

empty\* uint8

AUTOSAR CP R24-11

VerifyCertificateChain

OPERATIONMODE\_ SINGLECALL

NumberOfCertificates

(KeyM\_CertDataType)

certChainData

\* sizeof

**Figure 7.3**

<span id="page-40-0"></span>**[SWS\_Crypto\_00269] Mapping Crypto profile parameters to KeyM services** dEach Crypto profile shall define the mapping of the parameters of Crypto\_CustomSync to the

> KeyM\_ CertificateElement-GetByIndex

CertElementId

empty\* empty\* uint32 index empty\* empty\* empty\*

empty\* empty\* empty\* empty\* empty\* empty\*

empty\* empty\* empty\* empty\* KeyM\_

empty\* empty\* empty\* empty\* empty\* empty\*

5

41 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

service Id 0x0F 0x12 0x1B 0x1C 0x0A 0x0B

empty\* mapped keyId from

KeyM\_ CertificateElementGetCount

mapped keyId from

CertElementId

0x1580000F 0x15800012 0x1580001B 0x1580001C 0x1580000A 0x1580000B

KeyM\_ SetCertificate KeyM\_ GetCertificate

CertDataType\* CertificateDat-

aPtr

empty\* empty\*

using KeyM service/function.c

KeyM\_ CertElement-Get

sync

mapped keyElementId from

CertElementId

Return type Std\_ReturnType

Csm\_ CustomSync

processing type

uint32 dispatchId\*\*

uint32 keyElementId

uint32 targetKeyId

uint32 targetKeyElementId

uint32 inputLength

const uint8\* inputPtr

Mapping table for Csm\_CustomSync:

KeyM\_ CertGetStatus

uint32 keyId Csm keyId from the certificate's configuration where it is stored to

empty\* empty\*

empty\* empty\* empty\*

4

uint8\* CertElementDataPtr

\* "empty": it's up to the vendor how to set the value of the parameter, but will not be

\*\*\* "CountPtrArray": CountPtrArray[0] being low byte of CountPtr and CountPtrArray[1]

<span id="page-41-0"></span>**[SWS\_Crypto\_00265] Crypto\_CustomSync returns actual error value from KeyM API** dIf Csm\_CustomSync() will return CRYPTO\_E\_CUSTOM\_ERROR then secondaryOutputPtr shall contain the appropriate return value from

Note: The remaining return values relevant for service Csm\_CustomSync() map automatically as their enumeration values are identical, i.e. the following Crypto Driver

<span id="page-41-1"></span>**[SWS\_Crypto\_00261]** dThe KeyM configuration of a certificate element id defines the structure where the particular element is located in a certificate, by selecting the appropriate entry of KeyMCertificateElementOfStructure. The following table defines the mapping of the KeyMCertificateElementOfStructure value to the key element id to be

42 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Std\_ReturnType values map directly to the according KeyM Std\_ReturnType:

uint32\* CertElement-DataLengthPtr uint8\* CountPtrArray\*\*\*

uint8\* outputPtr

uint8\* secondary-OutputPtr

used

uint32\* secondaryOutput-LengthPtr

the high byte

uint32\* output-LengthPtr

uint8\* CertElementData

Std\_ReturnType

sizeof(Std\_ReturnType)

\*\* "dispatchId": see [SWS\_Crypto\_00259]

Crypto\_KeyM\_ReturnType data type.c

• E\_NOT\_OK → E\_NOT\_OK

used in the Csm\_CustomSync API.c

• CRYPTO\_E\_BUSY → KEYM\_E\_BUSY

Mapping table for KeyMCertificateElementOfStructure:

• E\_OK → E\_OK

uint32\* CertElement-DataLength

KeyM\_ CertificateStatusType\* Status

sizeof (KeyM\_ CertificateStatusType)

ID

29

30

31

32

34

other operations.

the expected value.

provide the expected value.

cannot be used for the operation.

response is pending. It runs now in asynchronous mode, response will be given through callback.

0x03 Operation request accepted,

0x04 Parameter size does not match

0x05 Parameter to function does not

0x06 Key or certificate is invalid and

key element Name key element

CRYPTO\_KE\_CERTIFICATE\_SIGNATURE\_ALGORITHM 22

CRYPTO\_KE\_CERTIFICATE\_VALIDITY\_NOT\_BEFORE 24

CRYPTO\_KE\_CERTIFICATE\_VALIDITY\_NOT\_AFTER 25

CRYPTO\_KE\_CERTIFICATE\_SUBJECT\_PUBLIC\_KEY 1

CRYPTO\_KE\_CERTIFICATE\_ISSUER\_UNIQUE\_

CRYPTO\_KE\_CERTIFICATE\_SUBJECT\_UNIQUE\_

Certificate element names and Ids

<span id="page-42-0"></span>**[SWS\_Crypto\_00266] Definition of Std\_ReturnType-extension for module Crypto**

5

43 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_KEYM\_E\_BUSY 0x02 Key management is busy with

CRYPTO\_KE\_CERTIFICATE\_SUBJECT\_ PUBLICKEYINFO\_PUBLICKEYALGORITHM

CRYPTO\_KE\_CERTIFICATE\_SUBJECT\_

CRYPTO\_KE\_CERTIFICATE\_SIGNATURE\_ALGORITHM

Certificate CRYPTO\_KE\_CERTIFICATE\_DATA 0 x

Format CRYPTO\_KE\_CERTIFICATE\_PARSING\_FORMAT 18 CertificateVersionNumber CRYPTO\_KE\_CERTIFICATE\_VERSION 20 Serial Number CRYPTO\_KE\_CERTIFICATE\_SERIALNUMBER 21

CertificateIssuerName CRYPTO\_KE\_CERTIFICATE\_ISSUER 23

CertificateSubjectName CRYPTO\_KE\_CERTIFICATE\_SUBJECT 26

Extensions CRYPTO\_KE\_CERTIFICATE\_EXTENSIONS 27 Signature CRYPTO\_KE\_CERTIFICATE\_SIGNATURE 28

RevokedCertificates CRYPTO\_KE\_CERTIFICATE\_REVOKED\_CERTIFICATES 33

IDENTIFIER

IDENTIFIER

AUTHORIZATION

\_ID

*Upstream requirements:* [SRS\\_CryptoStack\\_00095](#page-12-6)

CRYPTO\_KEYM\_E\_

CRYPTO\_KEYM\_E\_ PARAMETER\_MISMATCH

CERT\_INVALID

CRYPTO\_KEYM\_E\_KEY\_ CERT\_SIZE\_MISMATCH

CRYPTO\_KEYM\_E\_KEY\_

PENDING

KeyMCertificateElementOf-

CertificateSignatureAlgo-

CertificateValidityPeriodNot-

CertificateValidityPeriodNo-

CertificateSubjectPublicKey-Info\_SubjectPublicKey

CertificateIssuerUniqueI-

CertificateSignatureAlgorith-

CertificateSubjectPublicKey-Info\_PublicKeyAlgorithm

CertificateSubjectUniqueI-

CertificateSubjectAuthoriza-

Structure

rithm

Before

tAfter

dentifier

dentifier

tion

d

*Range*

mID

AUTOSAR CP R24-11

Mandatory

provided due to a read or permission failure.

not available, slot is empty.

Invalid Chain of Trust.

successful.

management operation.

other error codes).

Invalid Chain of Trust.

cannot be used for the operation.

key or certificate (error code could not be precised by one of the

written to designated storage.

0x01 General error occurred during key

0x02 Key or certificate is invalid and

0x03 Key or certificate could not be

0x04 General failure while updating a

0x05 Certificate verification failed -

0x07 Certificate or key write operation failed.

0x08 Key or certificate update operation failed.

0x0A The requested key or certificate is

0x09 Certificate or key could not be

0x0B Certificate verification failed -

4

*Description* Key management specific return values for use in Std\_ReturnType, as needed for mapping return

CRYPTO\_KEYM\_RT\_OK 0x00 Key management operation

values for custom service and function profile 1.

<span id="page-43-0"></span>**[SWS\_Crypto\_00267] Definition of datatype Crypto\_KeyM\_ResultType**

CRYPTO\_KEYM\_E\_KEY\_ CERT\_WRITE\_FAIL

CRYPTO\_KEYM\_E\_KEY\_ CERT\_UPDATE\_FAIL

CRYPTO\_KEYM\_E\_KEY\_ CERT\_READ\_FAIL

CRYPTO\_KEYM\_E\_KEY\_

CRYPTO\_KEYM\_E\_CERT\_ INVALID\_CHAIN\_OF\_

CRYPTO\_KEYM\_RT\_NOT\_

CRYPTO\_KEYM\_RT\_KEY\_

CRYPTO\_KEYM\_RT\_KEY\_ CERT\_WRITE\_FAIL

CRYPTO\_KEYM\_RT\_KEY\_ CERT\_UPDATE\_FAIL

*Description* Specifies the result type of an asynchronous key management function.

44 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_KEYM\_RT\_ CERT\_INVALID\_CHAIN\_

OF\_TRUST

*Available via* Crypto\_GeneralTypes.h

CERT\_INVALID

CERT\_EMPTY

TRUST

*Upstream requirements:* [SRS\\_CryptoStack\\_00106](#page-12-7)

*Available via* Crypto\_GeneralTypes.h

*Name* Crypto\_KeyM\_ResultType

OK

*Kind* Type *Derived from* uint8

c

d

c

*Range*

0x00 Certificate successfully parsed

0x02 Certificate has not been parsed so far.

0x03 Certificate parsed but not yet

0x05 Certificate verification failed -

0x06 Certificate verification failed -

0x07 Certificate verification failed -

0x08 Certificate verification failed -

0x09 Certificate verification failed -

0x0A Certificate verification failed -

0x0B Certificate verification failed -

0x04 Certificate not set.

0x01 The certificate is invalid

and verified.

validated.

(unspecified failure).

Invalid Time Period.

Invalid Signature.

Invalid Type.

Invalid Format.

Invalid Content.

Invalid Scope.

Invalid Chain of Trust.

<span id="page-44-1"></span>**[SWS\_Crypto\_00268] Definition of datatype Crypto\_KeyM\_CertificateStatusType** *Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-12-8) [SRS\\_CryptoStack\\_00111,](#page-12-9) [SRS\\_Cryp-](#page-12-10)

[toStack\\_00094](#page-12-10)

*Name* Crypto\_KeyM\_CertificateStatusType

CRYPTO\_KEYM\_ CERTIFICATE\_VALID

CRYPTO\_KEYM\_ CERTIFICATE\_INVALID

CRYPTO\_KEYM\_ CERTIFICATE\_NOT\_

CRYPTO\_KEYM\_ CERTIFICATE\_PARSED\_ NOT\_VALIDATED

CRYPTO\_KEYM\_ CERTIFICATE\_NOT\_ AVAILABLE

CRYPTO\_KEYM\_ CERTIFICATE\_VALIDITY\_

CRYPTO\_KEYM\_ CERTIFICATE\_ SIGNATURE\_FAIL

CRYPTO\_KEYM\_ CERTIFICATE\_INVALID\_ CHAIN\_OF\_TRUST

CRYPTO\_KEYM\_ CERTIFICATE\_INVALID\_

CRYPTO\_KEYM\_ CERTIFICATE\_INVALID\_

CRYPTO\_KEYM\_ CERTIFICATE\_INVALID\_

CRYPTO\_KEYM\_ CERTIFICATE\_REVOKED

*Description* Enumeration of the result type of certificate verification operations.

Section "Error Handling" of the document [\[3\]](#page-9-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

45 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

TYPE

FORMAT

CONTENT

*Available via* Crypto\_GeneralTypes.h

<span id="page-44-0"></span>**7.3 Error Classification**

BSW modules.

PERIOD\_FAIL

PARSED

*Kind* Type *Derived from* uint8

d

c

*Range*

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-45-4"></span>**[SWS\_Crypto\_00040] Definiton of development errors in module Crypto**

*Type of error Related error code Error value*

Initialization of Crypto Driver failed CRYPTO\_E\_INIT\_FAILED 0x01

Buffer is too small for operation CRYPTO\_E\_SMALL\_BUFFER 0x06

<span id="page-45-5"></span>**[SWS\_Crypto\_00194] Definiton of runtime errors in module Crypto** d

*Type of error Related error code Error value* Entropy is too low CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED 0x03 NVM access has failed CRYPTO\_E\_RE\_NVM\_ACCESS\_FAILED 0x04

46 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_E\_UNINIT 0x00

CRYPTO\_E\_PARAM\_POINTER 0x02

CRYPTO\_E\_PARAM\_HANDLE 0x04

CRYPTO\_E\_PARAM\_VALUE 0x05

the respective subsections below.

API request called before initialization of Crypto

API request called with invalid parameter (out of

API request called with invalid parameter (invalid

API request called with invalid parameter (Nullpointer without redirection).

<span id="page-45-1"></span>**7.3.2 Runtime Errors**

<span id="page-45-2"></span>**7.3.3 Production Errors**

There are no production errors.

<span id="page-45-3"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_CryptoStack\\_00086](#page-12-11)

<span id="page-45-0"></span>**7.3.1 Development Errors**

d

Driver.

range).

value).

c

c

<span id="page-46-0"></span>**7.4 Error detection**

Note:

to DET and return E\_NOT\_OK.c

<span id="page-46-1"></span>**7.5 Security Events**

[\[SWS\\_Crypto\\_00065\]](#page-53-0), [\[SWS\\_Crypto\\_00252\]](#page-53-1)).

The module does not report security events.

<span id="page-46-3"></span>**[SWS\_Crypto\_00217]** dThe crypto Driver shall check if job->cryptoKeyId and, if applicable, job->targetCryptoKeyId are in range, before it executes a job. If the check fails, the function [Crypto\\_ProcessJob](#page-51-2) shall report CRYPTO\_E\_PARAM\_HANDLE

<span id="page-46-2"></span>**[SWS\_Crypto\_00195]** dIf a Crypto Driver API is called and any buffer addressed during the operation is too small, then the operation shall not be performed. If development error detection for the Crypto Driver is enabled, then the API function shall report

For CRYPTO\_HASH, CRYPTO\_MACGENERATE and CRYPTO\_RANDOMGENERATE services, truncated results are allowed (see

47 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_E\_SMALL\_BUFFER to the DET, else return E\_NOT\_OK.c

<span id="page-47-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-47-2"></span>**[SWS\_Crypto\_00042] Definition of imported datatypes of module Crypto** d

Crypto\_GeneralTypes.h Crypto\_AlgorithmFamilyType Crypto\_GeneralTypes.h Crypto\_AlgorithmInfoType Crypto\_GeneralTypes.h Crypto\_AlgorithmModeType Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInfoType

Crypto\_GeneralTypes.h Crypto\_JobStateType Crypto\_GeneralTypes.h Crypto\_JobType

Crypto\_GeneralTypes.h Crypto\_PrimitiveInfoType Crypto\_GeneralTypes.h Crypto\_ProcessingType Crypto\_GeneralTypes.h Crypto\_ServiceInfoType Rte\_Csm\_Type.h Crypto\_KeyStatusType Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType Rte\_NvM\_Type.h NvM\_BlockIdType Rte\_NvM\_Type.h NvM\_BlockRequestType Rte\_NvM\_Type.h NvM\_InitBlockRequestType

Rte\_NvM\_Type.h NvM\_RequestResultType

48 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Std\_Types.h Std\_VersionInfoType

Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInputOutputType Crypto\_GeneralTypes.h Crypto\_JobRedirectionInfoType

<span id="page-47-1"></span>**8.1 Imported types**

Csm

NvM

c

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

<span id="page-48-0"></span>**8.2 Type definitions**

d

*Range*

<span id="page-48-1"></span>**8.2.1 Extension to Std\_ReturnType**

*Upstream requirements:* [SRS\\_CryptoStack\\_00095](#page-12-6)

<span id="page-48-10"></span>EXHAUSTED

<span id="page-48-8"></span>FAIL

<span id="page-48-9"></span>FAIL

VALID

<span id="page-48-5"></span>AVAILABLE

MISMATCH

<span id="page-48-12"></span>ERROR

*Available via* Crypto\_GeneralTypes.h

*Description* –

to debugger connection).

that has not been initialized".)

c

Note:

<span id="page-48-11"></span>CRYPTO\_E\_JOB\_ CANCELED

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_READ\_

CRYPTO\_E\_KEY\_WRITE\_

CRYPTO\_E\_KEY\_NOT\_

<span id="page-48-4"></span>CRYPTO\_E\_KEY\_NOT\_

<span id="page-48-7"></span>CRYPTO\_E\_KEY\_SIZE\_

CRYPTO\_E\_CUSTOM\_

<span id="page-48-2"></span>**[SWS\_Crypto\_91018] Definition of Std\_ReturnType-extension for module Crypto**

CRYPTO\_E\_BUSY 0x02 The service request failed

CRYPTO\_E\_KEY\_EMPTY 0x0D The service request failed

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-48-5) is meant to indicate that required key elements of a key in the context of a specific Crypto Primitive or key management function have been programmed before but at least one of these key elements cannot be accessed at the moment (for instance it is temporarily not accessible, e.g. when the key is disabled due

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6) is meant to indicate that the referred key content has not been written so far and has no default value (For example, in SHE 1.1, the error code ERC\_KEY\_EMPTY would be returned then, "if the application attempts to use a key

49 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-48-3"></span>0x04 The service request failed

0x06 The service request failed

0x07 The service request failed

0x08 The service request failed

0x09 The service request failed

0x0A The service request failed

<span id="page-48-6"></span>0x0C The service request failed

0x0E Custom processing failed.

match.

canceled.

key element.

Furthermore, it should be noted, that the Crypto Stack API uses the key element index

*Comment* The content of the configuration data structure is implementation

specific.

definition from the CSM module (see [SWS\_Csm\_00122]).

<span id="page-49-6"></span>implementation specific *Type* –

This is a list of functions provided for upper layer modules.

<span id="page-49-4"></span>**[SWS\_Crypto\_91000] Definition of API function Crypto\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-12-13) [SRS\\_BSW\\_00358,](#page-12-14) [SRS\\_BSW\\_00414](#page-12-12)

[const Crypto\\_ConfigType\\*](#page-49-6) configPtr

5

50 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*Description* Configuration data structure of CryIf module

<span id="page-49-5"></span>**[SWS\_Crypto\_91016] Definition of datatype Crypto\_ConfigType**

<span id="page-49-0"></span>**8.2.2 Crypto\_ConfigType**

d

c

d

*Elements*

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-12)

*Name* Crypto\_ConfigType

*Kind* Structure

*Available via* Crypto.h

<span id="page-49-1"></span>**8.3 Function definitions**

<span id="page-49-2"></span>**8.3.1 General API**

<span id="page-49-3"></span>**8.3.1.1 Crypto\_Init**

*Service Name* Crypto\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Syntax* void Crypto\_Init (

)

4

*Parameters (in)* configPtr Pointer to a selected configuration structure

dThe Configuration pointer configPtr shall always have a null pointer value.c

The Configuration pointer configPtr is currently not used and shall therefore be set to

<span id="page-50-5"></span>**[SWS\_Crypto\_00198]** dIf during initialization of the Crypto Driver the value of a persistent key could not be loaded, the Crypto Driver shall set the state of the corresponding

Note: After initialization of the Crypto Driver and before the application starts, the application should consider to check the state of the configured keys and to implement

<span id="page-50-4"></span>**[SWS\_Crypto\_00045]** dIf the initialization of the Crypto Driver fails, the Crypto shall

<span id="page-50-1"></span>**[SWS\_Crypto\_91001] Definition of API function Crypto\_GetVersionInfo**

<span id="page-50-3"></span>Std\_VersionInfoType\* versioninfo

5

51 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

<span id="page-50-2"></span>**[SWS\_Crypto\_00215]**

null pointer value.

key to invalid.c

d

c

*Return value* void – *Description* Initializes the Crypto Driver.

*Upstream requirements:* [SWS\\_BSW\\_00050](#page-13-1)

an appropriate handling if the key's state is invalid.

report CRYPTO\_E\_INIT\_FAILED to the DET.c

<span id="page-50-0"></span>**8.3.1.2 Crypto\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-12-15)

*Service Name* Crypto\_GetVersionInfo

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Syntax* void Crypto\_GetVersionInfo (

)

4

*Parameters (in)* versioninfo Pointer to where to store the version information of this module.

<span id="page-51-3"></span>**[SWS\_Crypto\_00047]** dIf the parameter versioninfo is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_GetVersion-](#page-50-3)

*Reentrancy* Reentrant

*Return value* void –

*Description* Returns the version information of this module.

[Info](#page-50-3) shall report CRYPTO\_E\_PARAM\_POINTER to the DET.c

<span id="page-51-4"></span>**[SWS\_Crypto\_91003] Definition of API function Crypto\_ProcessJob** d

*Parameters (in)* objectId Holds the identifier of the Crypto Driver Object.

*Parameters (inout)* job Pointer to the configuration of the job. Contains structures with

buffers.

5

52 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

job and primitive relevant information but also pointer to result

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

<span id="page-51-0"></span>**8.3.2 Job Processing Interface**

*Service Name* Crypto\_ProcessJob

)

*Sync/Async* Depends on configuration

*Syntax* Std\_ReturnType Crypto\_ProcessJob (

<span id="page-51-2"></span>uint32 objectId, Crypto\_JobType\* job

<span id="page-51-1"></span>**8.3.2.1 Crypto\_ProcessJob**

*Service ID [hex]* 0x03

*Parameters (out)* None

*Reentrancy* Reentrant

c

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypro Driver Object is busy or

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-48-4): Request failed, the key is not valid [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-48-7): Request failed, a key

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-48-8): The service request failed,

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-48-9): The service request failed

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-48-5): Request failed, at least one

[CRYPTO\\_E\\_ENTROPY\\_EXHAUSTED](#page-48-10): Request failed, the entropy

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-48-11): The service request failed because

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

[CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-48-12): Custom processing failed

because key element extraction is not allowed

4

queue is full

is exhausted

This Interface has a different behavior depending on the content of the job parameter

Depending on this configuration, other input parameters within the job need to be set, in order to call this function successfully. I.e. the MAC Generate crypto primitive requires

<span id="page-52-0"></span>**[SWS\_Crypto\_00057]** dIf the module is not initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_ProcessJob](#page-51-2) shall report

<span id="page-52-1"></span>**[SWS\_Crypto\_00058]** dIf the parameter objectId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_ProcessJob](#page-51-2)

<span id="page-52-2"></span>**[SWS\_Crypto\_00059]** dIf the parameter job is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_ProcessJob](#page-51-2) shall

<span id="page-52-3"></span>**[SWS\_Crypto\_00064]** dIf the parameter job->jobPrimitiveInfo->primitiveInfo->service

if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-51-2) [ProcessJob](#page-51-2) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_-

53 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.c

source key element

E\_NOT\_OK: Request failed

element has the wrong size

because the writing access failed

required key element is not available.

the synchronous Job has been canceled

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Performs the crypto primitive, that is configured in the job parameter.

a key, a plaintext to be used, and a buffer for the generated MAC.

CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

is not supported by the Crypto Driver Object and

*Available via* Crypto.h

(i.e. the type of crypto service).

c

NOT\_OKc

<span id="page-53-5"></span>**[SWS\_Crypto\_00202]** dIf the parameter job->jobPrimitiveInfo->primitiveInfo- >service is set to CRYPTO\_KEYDERIVE, the parameter job->targetCryptoKeyId must be in range; else the function [Crypto\\_ProcessJob](#page-51-2) shall report

<span id="page-53-0"></span>**[SWS\_Crypto\_00065]** dIf job->jobPrimitiveInfo->primitiveInfo->service is set to CRYPTO\_HASH or CRYPTO\_MACGENERATE, and the parameter job- >jobPrimitiveInputOutput->outputLengthPtr is smaller than the result length of the chosen algorithm, the most significant bits of the result shall be placed to the available buffer referenced by job->jobPrimitiveInputOutput->outputPtr as a truncated

<span id="page-53-1"></span>**[SWS\_Crypto\_00252]** dIf job->jobPrimitiveInfo->primitiveInfo->service is set to CRYPTO\_RANDOMGENERATE and the parameter job->jobPrimitiveInputOutput- >outputLengthPtr is smaller than the result length of the chosen algorithm, arbitrary bits of the result of the algorithm shall be placed to the available buffer referenced by

<span id="page-53-2"></span>**[SWS\_Crypto\_00067]** dIf the parameter job->jobPrimitiveInfo->primitiveInfo- >algorithm (with its variation in family, keyLength and mode) is not supported by the Crypto Driver Object and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_ProcessJob](#page-51-2) shall report CRYPTO\_E\_PARAM\_HANDLE

Depending of the crypto service configured in job->jobPrimitiveInfo-> primitiveInfo- >service, different parameters of job->jobPrimitiveInput are required to be set with valid values. The table in [\[SWS\\_Crypto\\_00071\]](#page-55-0) specifies which parameters are required or optional for a service in different modes. The following requirements specify the be-

<span id="page-53-3"></span>**[SWS\_Crypto\_00070]** dIf a pointer to a buffer is required as an argument, but it is a null pointer, the [Crypto\\_ProcessJob](#page-51-2) function shall report CRYPTO\_E\_PARAM\_POINTER to the DET if development error detection for the

<span id="page-53-4"></span>**[SWS\_Crypto\_00142]** dIf a length information is required for processing a service request, either as variable or pointer, but the indicated length value is zero, and if development error detection for the Crypto Driver is enabled, the [Crypto\\_ProcessJob](#page-51-2)

<span id="page-53-6"></span>**[SWS\_Crypto\_00228]** dIf job->jobPrimitiveInputOutput->mode is set to CRYPTO\_OPERATIONMODE\_SAVE\_CONTEXT or CRYPTO\_OPERATIONMODE\_RESTORE\_CONTEXT the crypto driver shall check

54 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

function report CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.c

CRYPTO\_E\_PARAM\_HANDLE to DET and return E\_NOT\_OKc

job->jobPrimitiveInputOutput->outputPtr as a truncated output.c

to the DET and return E\_NOT\_OK.c

havior if a required member is a null pointer.

Crypto Driver is enabled, and return E\_NOT\_OK.c

output.c

if CryptoPrimitive/CryptoPrimitiveSupportContext is set to TRUE. If not, the function

<span id="page-54-0"></span>**[SWS\_Crypto\_00229]** dIf job->jobPrimitiveInputOutput->mode is set to CRYPTO\_OPERATIONMODE\_SAVE\_CONTEXT the crypto driver is called, then first the length of job->outputPtr provided with job->outputLengthPtr shall be checked if all context relevant data can be stored. If not, the function shall return E\_NOT\_OK.c

<span id="page-54-1"></span>**[SWS\_Crypto\_00230]** dTo save the context the crypto driver object shall store all relevant workspace data of the currently active primitive that was modified by previously processed START and UPDATE operation and shall place them into job->outputPtr (so-called snapshot of context data). The length of the provided data shall be written to the memory where job->outputLengthPtr references to. The function shall return E\_OK

The context data shall contain all data that is needed to restore a workspace with this data, so that the crypto primitive can resume the operation at exactly this point. For example, if a MAC calculation is currently processed, all internal data of the workspace shall be provided so that subsequent update and finish operation provides the same MAC as if the job is newly setup, e.g. with a START operation, the context is restored and the same set of data is provided when the context snapshot was saved. This shall

<span id="page-54-2"></span>**[SWS\_Crypto\_00231]** dIf job->jobPrimitiveInputOutput->mode is set to CRYPTO\_OPERATIONMODE\_RESTORE\_CONTEXT when the crypto driver is called, then first job->inputLength shall be checked if the length of the provided context data is large enough for the currently active primitive. If not, the function shall return E\_NOT\_OK and shall leave the current state untouched. If enough data are provided, the data from job->inputPtr shall be extracted and copied to the right place in the current workspace. If the workspace has been successfully restored the function shall

The provision of context data to software components can have high security impacts. A thorough security analysis should be made before this feature is activated and used. At least, it bears the risk of leaking key material to a malicious caller of this function.

It is up to the crypto driver (object) to perform a consistency check or to encrypt, respectively decrypt the context data. But for security reason it is highly recommended

55 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall return E\_NOT\_OK.c

if the operation was successful.c

result in the same MAC.

return E\_ OK.c

to use encryption.

Note:

Note:

secondaryOutputLengthPtr

<span id="page-55-0"></span>**[SWS\_Crypto\_00071]** d

inputPtr / \*\*redirected

 input inputLength

secondaryInputPtr

\*: Service names are derived from Crypto\_ServiceInfoType (part of job struct)

and it can also be influenced by the parameter processing order.

C: member required for Context Save/Restore operation.

 / \*\*redirected secondaryInputLength

tertiaryInputPtr

HASH UGC UGC FC FC SUFC MACGENERATE UGC UGC FC FC SUFC MACVERIFY UGC UGC F F C F SUFC ENCRYPT UGC UGC UFC UFC SUFC DECRYPT UGC UGC UFC UFC SUFC AEADENCRYPT VGC VGC VG VG UFC UFC F F SUFC AEADDECRYPT UGC UGC VG VG F F VFC VFC F SUFC SIGNATUREGENERATE UGC UGC FC FC SUFC SIGNATUREVERIFY UGC UGC F F C C F SUFC CUSTOM ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV ZGV

\*\*: In case of input redirection the corresponding key element is used as input instead of the

\*\*\*: In case of output redirection the corresponding key element is used as output instead of

\*\*\*: Which parameter is optional or not may depend on the actual algorithm implementation

<span id="page-55-1"></span>**[SWS\_Crypto\_00072]** dAll crypto services listed in Crypto\_ServiceInfoType except of CRYPTO\_HASH, and CRYPTO\_RANDOMGENERATE require a key represented as a

56 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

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

c

the outputBuffer

key identifier.c

S: member required in Start mode. U: member required in Update mode. F: member required in Finish mode.

Z: member optional in Start mode. G: member optional in Finish mode. V: member optional in Update mode. AUTOSAR CP R24-11

verifyPtr

mode

CryIf KeyId

<span id="page-56-0"></span>**[SWS\_Crypto\_00073]** d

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

KEYWRAP Wrapped

KEYDERIVE KeyId Target

Tertiary Input

5

57 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

HASH plaintext generated

MACGENERATE plaintext generated

ENCRYPT plaintext encrypted

DECRYPT ciphertext decrypted

SIGNATUREGENERATE plaintext generated

RANDOMGENERATE Generated

Partner's Public Value

CUSTOM Input Secondary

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

Key

Output Secondary

Output

Authenticator\*\*\*\*

Secondary

generated Tag

 Output\*\*\*

Parameter \ Service\*

KEYEXCHANGE CALCPUBVAL

KEYEXCHANGE CALCSECRET

AUTOSAR CP R24-11

Target CryIf KeyId

KeyId

KeyId

Id of key to be wrapped

KeyId

KeyId

Id of key wrapping key

KeyId Target

CryIf KeyId

Id of key wrapping key

4

Output\*\*\*

Secondary

 Output\*\*\*

Tertiary Input\*\*

In this table the content of the different input and output buffers of

\*\*: In case of input redirection the corresponding key element is used as input instead of the

\*\*\*: In case of output redirection the corresponding key element is used as output instead of

If no errors are detected by the Crypto Driver, the Crypto Driver processes the crypto

<span id="page-57-0"></span>**[SWS\_Crypto\_00134]** dIf the crypto primitive requires input data, its memory location

On calling [Crypto\\_ProcessJob](#page-51-2), the length of this data is stored in job-

This applies analogously to job->jobPrimitiveInput.secondaryInputPtr and job->jobPrimitiveInput.secondaryInputLength respectively job-

job->jobPrimitiveInput.tertiaryInputLength, if they shall be used for the chosen crypto

If the input is redirected to a key element, the input buffer of the respective key element

<span id="page-57-1"></span>**[SWS\_Crypto\_00203]** dIf job->jobRedirectionInfoRef is not a NULLPTR and the configuration bit for the inputRedirection, secondaryInputRedirection and/or tertiaryInputRedirection is set within job-> jobRedirectionInfoRef->redirectionConfig, then the corresponding key element buffer located by job-> jobRedirectionInfoRef->inputKeyId+ job-> jobRedirectionInfoRef->inputKeyElementId, job-> jobRedirectionInfoRef- >secondaryInputKeyId+ job-> jobRedirectionInfoRef->secondaryInputKeyElementId,

58 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

service, configured in job, with the underlying hardware or software solutions.

Parameter \ Service\*

inputBuffer.

primitive.

has to be used.c

c

the output buffer.

KEYUNWRAP Wrapped

>jobPrimitiveInput.inputLength.

>jobPrimitiveInput.tertiaryinputPtr and

Input\*\*

Key

job.jobPrimitiveInputOutputType are specified:

\*: Service names are derived from Crypto\_ServiceInfoType.

is referred by the pointer job->jobPrimitiveInput.inputPtr.

Secondary

Authenticator\*\*\*\*

\*\*\*\*: In case the algorithm has no authentication, this parameter is optional.

 Input\*\* AUTOSAR CP R24-11

Target CryIf KeyId

Target KeyId

and/or jobRedirectionInfoRef->tertiaryInputKeyId+ job-> jobRedirectionInfoRef-

Any data provided by the input parameter of the function interface shall be ignored.c

<span id="page-58-4"></span>**[SWS\_Crypto\_00135]** dIf the crypto primitive requires a buffer for the result, its memory location is referred by the pointer job->jobPrimitiveInput.outputPtr. On calling this function, job->jobPrimitiveInput. outputLengthPtr shall contain the size of the associated buffer. When the request has finished, the actual length of the returned value shall

This applies analogously to job->jobPrimitiveInput.secondaryOutputPtr and job- >jobPrimitiveInput.secondaryOutputLengthPtr, if they shall be used for the chosen

If the output is redirected to a key element, the output buffer of the respective key

<span id="page-58-6"></span>**[SWS\_Crypto\_00204]** dIf job->jobRedirectionInfoRef is not a NULLPTR and the configuration bit for the outputRedirection and/or secondaryoutputRedirection is set within job-> jobRedirectionInfoRef->redirectionConfig, then the corresponding key element buffer located by job-> jobRedirectionInfoRef- >outputKeyId + job-> jobRedirectionInfoRef->outputKeyElementId and/or job-> jobRedirectionInfoRef->secondaryOutputKeyId + job-> jobRedirectionInfoRef- >secondaryOutputKeyElementId shall be used as output. The length of the respective

<span id="page-58-5"></span>**[SWS\_Crypto\_00141]** dIf the random generator service is chosen and the corresponding entropy, the function shall return [CRYPTO\\_E\\_ENTROPY\\_EXHAUSTED](#page-48-10). The function [Crypto\\_ProcessJob](#page-51-2) shall additionally report the runtime error

<span id="page-58-3"></span>**[SWS\_Crypto\_00122] Definition of API function Crypto\_CancelJob** d

5

59 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

key element shall be set according to the length of the output.c

CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED.c

<span id="page-58-0"></span>**8.3.3 Job Cancellation Interface**

*Service Name* Crypto\_CancelJob

*Syntax* Std\_ReturnType Crypto\_CancelJob (

)

<span id="page-58-2"></span>uint32 objectId, Crypto\_JobType\* job

<span id="page-58-1"></span>**8.3.3.1 Crypto\_CancelJob**

>tertiaryInputKeyElementId and its length shall be used.

be stored.

crypto primitive.

element has to be used instead.c

4

*Parameters (inout)* job Pointer to the configuration of the job. Contains structures with

*Description* This interface removes the provided job from the queue and cancels the processing of the job if

<span id="page-59-0"></span>**[SWS\_Crypto\_00123]** dIf development error detection for the Crypto Driver is enabled: The function [Crypto\\_CancelJob](#page-58-2) shall raise the error CRYPTO\_E\_UNINIT and re-

<span id="page-59-1"></span>**[SWS\_Crypto\_00124]** dIf development error detection for the Crypto Driver is enabled: The function [Crypto\\_CancelJob](#page-58-2) shall raise the error CRYPTO\_E\_PARAM\_HANDLE

<span id="page-59-2"></span>**[SWS\_Crypto\_00125]** dIf development error detection for the Crypto Driver is enabled: The function [Crypto\\_CancelJob](#page-58-2) shall raise the error CRYPTO\_E\_PARAM\_POINTER and return E\_NOT\_OK if the parameter job is a

<span id="page-59-4"></span>**[SWS\_Crypto\_00214]** dIf no errors are detected by Crypto Driver and the driver does currently not process this job, the service [Crypto\\_CancelJob](#page-58-2) shall return E\_OK with-

<span id="page-59-3"></span>**[SWS\_Crypto\_00143]** dIf no errors are detected by Crypto Driver and the driver is able to cancel the job immediately, the service [Crypto\\_CancelJob](#page-58-2) shall remove the job from the queue and cancel the job in the hardware. If the cancellation is successful

Especially hardware implementations may not support a cancelation. If [Crypto\\_-](#page-58-2) [CancelJob](#page-58-2) is called and immediate cancelation is not possible at least all results and notifications of the job shall be suppressed. The caller can be sure, that there will be

60 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

job and primitive relevant information.

E\_NOT\_OK: Request failed, job couldn't be removed.

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-48-11): The job has been cancelled but is still processed. No results will be returned to the application.

*Parameters (in)* objectId Holds the identifier of the Crypto Driver Object.

*Return value* Std\_ReturnType E\_OK: Request successful, job has been removed.

*Service ID [hex]* 0x0e

*Parameters (out)* None

*Available via* Crypto.h

c

null pointer.c

Note:

out any processing.c

*Sync/Async* Synchronous

*Reentrancy* Reentrant but not for same Crypto Driver Object

possible.

turn E\_NOT\_OK if the module is not yet initialized.c

and return E\_NOT\_OK if the parameter objectId is out or range.c

E\_OK shall be returned, otherwise it shall return E\_NOT\_OK.c

no (intermediate) results by callback or synchronous result value.

<span id="page-60-2"></span>**[SWS\_Crypto\_00183]** dIf no errors are detected by Crypto Driver and the driver is not able to cancel the job (e.g. due to hardware limitations), the service [Crypto\\_-](#page-58-2)

[\[SWS\\_Crypto\\_00183\]](#page-60-2) should not have any effect on the job processing in the Crypto Driver. The processing should be completed as any other regular job. The CSM guar-

If the actual key element to be modified is directly mapped to flash memory, there could be a bigger delay when calling the key management functions (synchronous operation)

<span id="page-60-3"></span>**[SWS\_Crypto\_00145]** dIf the underlying crypto hardware does not allow execution of key management functions at the same time as processing a job, the key management functions shall wait while the current job is executed and start the processing of the key

It has to be ensured, that the jobs are processed fast enough to avoid that the key

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

<span id="page-60-4"></span>**[SWS\_Crypto\_00223]** dThe crypto driver shall only perform this operation if CryptoKeyElement/CryptoKeyElementWriteAccess is set to CRYPTO\_WA\_ALLOWED or

Note: If the key element references a SHE-key, it is recommended to set CryptoKeyElementWriteAccess to CRYPTO\_WA\_ENCRYPTED. The key itself must be provided as

61 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[CancelJob](#page-58-2) shall return [CRYPTO\\_E\\_JOB\\_CANCELED](#page-48-11).c

<span id="page-60-0"></span>**8.3.4 Key Management Interface**

management function afterwards.c

<span id="page-60-1"></span>**8.3.4.1 Key Setting Interface**

CRYPTO\_WA\_ENCRYPTED.c

SHE-keys in the format M1M2M3.

**8.3.4.1.1 Crypto\_KeyElementSet**

management function has to wait for a long time.

antees that the result buffer pointer is valid until the job is finished.

Note:

Note:

Note:

jobs.

<span id="page-61-4"></span>**[SWS\_Crypto\_91004] Definition of API function Crypto\_KeyElementSet** d

cryptoKeyId Holds the identifier of the key whose key element shall be set. keyElementId Holds the identifier of the key element which shall be set. keyPtr Holds the pointer to the key data which shall be set as key

element.

keyLength Contains the length of the key element in bytes.

access was denied

This service works synchronously. However, it is possible that the underlying key material is resident in the flash memory. Hence it may take some time to execute this

<span id="page-61-1"></span>**[SWS\_Crypto\_00075]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-61-0)

<span id="page-61-2"></span>**[SWS\_Crypto\_00076]** dIf cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-61-0) shall

<span id="page-61-3"></span>**[SWS\_Crypto\_00077]** dIf parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-61-0)

62 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-48-9):Request failed because write

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-48-5): Request failed, the requested key element of the requested key is not available [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-48-7): Request failed, key element

size does not match size of provided data

*Service Name* Crypto\_KeyElementSet

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c

Note:

function.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType Crypto\_KeyElementSet (

<span id="page-61-0"></span>uint32 cryptoKeyId, uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Sets the given key element bytes to the key identified by cryptoKeyId.

shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

<span id="page-62-1"></span>**[SWS\_Crypto\_00078]** dIf the parameter keyPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-61-0)

<span id="page-62-2"></span>**[SWS\_Crypto\_00079]** dIf keyLength is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementSet](#page-61-0) shall report

<span id="page-62-3"></span>**[SWS\_Crypto\_00146]** dIf keyLength is smaller than the size of the key element, and the key element is not configured to allow partial access, the function [Crypto\\_-](#page-61-0)

shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.c

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.c

[KeyElementSet](#page-61-0) shall return [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-48-7).c

<span id="page-62-6"></span>**[SWS\_Crypto\_91014] Definition of API function Crypto\_KeySetValid** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key which shall be set to valid.

<span id="page-62-4"></span>**[SWS\_Crypto\_00196]** dIf the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeySetValid](#page-62-0) shall report

<span id="page-62-5"></span>**[SWS\_Crypto\_00197]** dIf parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeySetValid](#page-62-0)

If no errors are detected by Crypto Driver, the service [Crypto\\_KeySetValid](#page-62-0) sets the

63 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypro Driver Object is busy

**8.3.4.1.2 Crypto\_KeySetValid**

*Service Name* Crypto\_KeySetValid

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

key cryptoKeyId to "valid".

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType Crypto\_KeySetValid (

<span id="page-62-0"></span>uint32 cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

*Description* Sets the key state of the key identified by cryptoKeyId to valid.

**8.3.4.1.3 Crypto\_KeySetInvalid**

*Service Name* Crypto\_KeySetInvalid

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

report CRYPTO\_E\_UNINIT to the DET.c

<span id="page-63-0"></span>**8.3.4.2 Key Extraction Interface**

**8.3.4.2.1 Crypto\_KeyElementGet**

CRYPTO\_RA\_ENCRYPTED.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-63-1"></span>)

*Syntax* Std\_ReturnType Crypto\_KeySetInvalid ( uint32 cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET.c

*Description* Sets invalid for the status of the key identified by cryptoKeyId.

<span id="page-63-6"></span>**[SWS\_Crypto\_91020] Definition of API function Crypto\_KeySetInvalid** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key for which the status shall be set to invalid.

<span id="page-63-3"></span>**[SWS\_Crypto\_00236]** dIf the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeySetInvalid](#page-63-1) shall

<span id="page-63-4"></span>**[SWS\_Crypto\_00237]** dIf parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeySetInvalid](#page-63-1)

<span id="page-63-5"></span>**[SWS\_Crypto\_00238]** dIf no errors are detected by Crypto Driver, the service

<span id="page-63-2"></span>**[SWS\_Crypto\_00222]** dThe crypto driver shall only perform this operation if CryptoKeyElement/CryptoKeyElementReadAccess is set to CRYPTO\_RA\_ALLOWED or

64 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[Crypto\\_KeySetInvalid](#page-63-1) sets the status of key cryptoKeyId to invalid.c

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypro Driver Object is busy

Note: Reading keys from SHE hardware is not possible, except if it is a SHE RAM-Key. In this case, reading the SHE key will provide M1M2M3. The key element should be

cryptoKeyId Holds the identifier of the key whose key element shall be

E\_NOT\_OK: Request failed

access was denied

source key element

store the key element in the memory location pointed by the result pointer. Note: If the actual key element is directly mapped to flash memory, there could be a bigger delay when calling this

keyElementId Holds the identifier of the key element which shall be returned.

data that has been stored shall be stored.

information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount of

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-48-5): Request failed, the requested key element of the requested key is not available [CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-48-8): Request failed because read

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

returned.

*Parameters (inout)* resultLengthPtr Holds a pointer to a memory location in which the length

*Parameters (out)* resultPtr Holds the pointer of the buffer for the returned key element

*Description* This interface shall be used to get a key element of the key identified by the cryptoKeyId and

<span id="page-64-1"></span>**[SWS\_Crypto\_00085]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementGet](#page-64-0) shall

<span id="page-64-2"></span>**[SWS\_Crypto\_00086]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyEle](#page-64-0)[mentGet](#page-64-0) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_-

65 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-64-3"></span>**[SWS\_Crypto\_91006] Definition of API function Crypto\_KeyElementGet** d

set to CRYPTO\_RA\_ENCRYPTED in this case.

*Syntax* Std\_ReturnType Crypto\_KeyElementGet (

<span id="page-64-0"></span>uint32 cryptoKeyId, uint32 keyElementId, uint8\* resultPtr, uint32\* resultLengthPtr

*Return value* Std\_ReturnType E\_OK: Request successful

function (synchronous operation).

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

*Service Name* Crypto\_KeyElementGet

*Service ID [hex]* 0x06

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* Crypto.h

c

OK.c

)

<span id="page-65-2"></span>**[SWS\_Crypto\_00087]** dIf the parameter keyElementId is not contained in the respective key type and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementGet](#page-64-0) shall report CRYPTO\_E\_PARAM\_HANDLE to the

<span id="page-65-3"></span>**[SWS\_Crypto\_00088]** dIf the parameter resultPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementGet](#page-64-0)

<span id="page-65-4"></span>**[SWS\_Crypto\_00089]** dIf the parameter resultLengthPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-64-0) [KeyElementGet](#page-64-0) shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return

<span id="page-65-5"></span>**[SWS\_Crypto\_00090]** dIf the value, which is pointed by resultLengthPtr is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-64-0) [KeyElementGet](#page-64-0) shall report CRYPTO\_E\_PARAM\_VALUE to the DET and return

If no errors are detected by Crypto Driver, the service [Crypto\\_KeyElementGet](#page-64-0) retrieves the value of the key element and store it in the buffer, which is pointed by the

<span id="page-65-6"></span>**[SWS\_Crypto\_00092]** dThe pointer resultPtr holds the memory location, where the data of the key element shall be stored. On calling this function, resultLengthPtr shall contain the size of the buffer provided by resultPtr. When the request has finished, the

<span id="page-65-7"></span>**[SWS\_Crypto\_91019] Definition of API function Crypto\_KeyGetStatus** d

Crypto\_KeyStatusType\* keyStatusPtr

5

66 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

actual length of the returned value shall be stored.c

*Syntax* Std\_ReturnType Crypto\_KeyGetStatus (

<span id="page-65-1"></span>uint32 cryptoKeyId,

<span id="page-65-0"></span>**8.3.4.3 Key Status Interface**

**8.3.4.3.1 Crypto\_KeyGetStatus**

*Service Name* Crypto\_KeyGetStatus

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

)

shall report CRYPTO\_E\_PARAM\_POINTER the DET and return E\_NOT\_OK.c

DET and return E\_NOT\_OK.c

E\_NOT\_OK.c

E\_NOT\_OK.c

resultPtr.

4

*Parameters (in)* cryptoKeyId Holds the identifier of the key for which the key state shall be returned.

*Parameters (out)* keyStatusPtr Contains the pointer to the data where the status of the key shall be stored.

<span id="page-66-0"></span>**[SWS\_Crypto\_00232]** dIf the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGetStatus](#page-65-1) shall

<span id="page-66-1"></span>**[SWS\_Crypto\_00233]** dIf parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGetStatus](#page-65-1)

<span id="page-66-2"></span>**[SWS\_Crypto\_00234]** dIf the parameter keyPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGetStatus](#page-65-1)

<span id="page-66-3"></span>**[SWS\_Crypto\_00235]** dIf no errors are detected by the Crypto Driver, the status of the key shall be placed into keyStatusPtr. If the key is in valid state, the value CRYPTO\_KEYSTATUS\_VALID shall be reported. If the key is currently not valid, the

67 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.c

E\_NOT\_OK: Request failed

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Returns the key state of the key identified by cryptoKeyId.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

status CRYPTO\_KEYSTATUS\_INVALID shall be reported.c

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* Crypto.h

c

<span id="page-67-0"></span>**8.3.4.4 Key Copying Interface**

**8.3.4.4.1 Crypto\_KeyElementCopy**

*Service Name* Crypto\_KeyElementCopy

<span id="page-67-1"></span>)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

function (synchronous operation)

shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Crypto\_KeyElementCopy ( uint32 cryptoKeyId, uint32 keyElementId, uint32 targetCryptoKeyId, uint32 targetKeyElementId

<span id="page-67-2"></span>**[SWS\_Crypto\_00148] Definition of API function Crypto\_KeyElementCopy** d

cryptoKeyId Holds the identifier of the key whose key element shall be the

targetCryptoKeyId Holds the identifier of the key whose key element shall be the

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

E\_NOT\_OK: Request failed

available

*Description* Copies a key element to another key element in the same crypto driver. Note: If the actual key

<span id="page-67-3"></span>**[SWS\_Crypto\_00149]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementCopy](#page-67-1)

<span id="page-67-4"></span>**[SWS\_Crypto\_00150]** dIf cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementCopy](#page-67-1) shall

68 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

extract key element

write key element

source key element

sizes are not compatible

element is directly mapped to flash memory, there could be a bigger delay when calling this

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-48-5): Request failed, the requested key element of at least one requested key is not

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-48-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-48-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-48-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

keyElementId Holds the identifier of the key element which shall be the source

source element.

for the copy operation.

destination element.

<span id="page-68-1"></span>**[SWS\_Crypto\_00151]** dIf targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementCopy](#page-67-1)

<span id="page-68-2"></span>**[SWS\_Crypto\_00152]** dIf parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElement-](#page-67-1)[Copy](#page-67-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

<span id="page-68-3"></span>**[SWS\_Crypto\_00153]** dIf parameter targetKeyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-67-1) [KeyElementCopy](#page-67-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return

<span id="page-68-4"></span>**[SWS\_Crypto\_00154]** dIf no errors are detected by the Crypto Driver, the function shall copy the key element referenced by keyElementId in the key referenced by cryptoKeyId to the key element referenced by targetKeyElementId in the key referenced by

<span id="page-68-5"></span>**[SWS\_Crypto\_91015] Definition of API function Crypto\_KeyElementCopyPartial**

cryptoKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

keyElementSourceOffset This is the offset of the of the source key element indicating the start index of the copy operation. keyElementTargetOffset This is the offset of the of the target key element indicating the start index of the copy operation.

source element.

for the copy operation.

keyElementCopyLength Specifies the number of bytes that shall be copied.

5

69 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

E\_NOT\_OK.c

d

targetCryptoKeyId.c

**8.3.4.4.2 Crypto\_KeyElementCopyPartial**

*Service Name* Crypto\_KeyElementCopyPartial

)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Service ID [hex]* 0x13

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Crypto\_KeyElementCopyPartial ( uint32 cryptoKeyId, uint32 keyElementId,

> <span id="page-68-0"></span>uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength, uint32 targetCryptoKeyId, uint32 targetKeyElementId

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

4

available

*Description* Copies a key element to another key element in the same crypto driver. The keyElementSource

<span id="page-69-0"></span>**[SWS\_Crypto\_00205]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElement-](#page-68-0)[CopyPartial](#page-68-0) shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

<span id="page-69-1"></span>**[SWS\_Crypto\_00206]** dIf cryptoKeyId, keyElementId , targetKeyElementId or targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementCopyPartial](#page-68-0) shall report

<span id="page-69-2"></span>**[SWS\_Crypto\_00207]** dIf the total length of the key element specified with keyElementId of the key referenced by cryptoKeyId is smaller than keyElementSourceOffset + keyElementCopyLength [Crypto\\_KeyElementCopyPartial](#page-68-0) shall return [CRYPTO\\_-](#page-48-7)

<span id="page-69-3"></span>**[SWS\_Crypto\_00208]** dIf the maximum available buffer of the key element specified with targetKeyElementId of the key referenced by targetCryptoKeyId is smaller than keyElementTargetOffset + keyElementCopyLength, the function [Crypto\\_KeyEle-](#page-68-0)

<span id="page-69-4"></span>**[SWS\_Crypto\_00209]** dIf no errors are detected by the Crypto Driver, the function [Crypto\\_KeyElementCopyPartial](#page-68-0) shall copy a part of the key element referenced

70 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

[mentCopyPartial](#page-68-0) shall return [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-48-7).c

delay when calling this function (synchronous operation).

extract key element

write key element

source key element

destination. The offset of the target key is also specified with this function.

sizes are not compatible

Offset and keyElementCopyLength allows to copy just a part of the source key element into the

Note: If the actual key element is directly mapped to flash memory, there could be a bigger

*Return value* Std\_ReturnType E\_OK: Request successful

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

[E\\_KEY\\_SIZE\\_MISMATCH](#page-48-7).c

c

targetCryptoKeyId Holds the identifier of the key whose key element shall be the

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-48-5): Request failed, the requested key element of at least one requested key is not

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-48-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-48-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-48-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

destination element. targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

by keyElementId of the key referenced by cryptoKeyId with the offset of keyElementSourceOffset and with the length specified by keyElementCopyLength to the key element referenced by targetKeyElementId of the key referenced by targetCryp-

<span id="page-70-2"></span>**[SWS\_Crypto\_00210]** dIf the current length of the target key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), the key element

<span id="page-70-3"></span>**[SWS\_Crypto\_00211]** dIf the current length of the target key element is lower than (keyElementTargetOffset + keyElementCopyLength) and the maximum length of the key element is greater or equal than (keyElementTargetOffset + keyElementCopy-Length), then the source data shall be copied into the target key element and the

cryptoKeyId Holds the identifier of the key whose key element shall be the

targetCryptoKeyId Holds the identifier of the key whose key element shall be the

E\_NOT\_OK: Request failed

of the requested keys is not available

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-48-5): Request failed, at least one

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-48-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-48-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-48-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

source element.

destination element.

extract key element

write key element

source key element

5

71 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

sizes are not compatible

length shall be set to (keyElementTargetOffset + keyElementCopyLength).c

<span id="page-70-1"></span>**[SWS\_Crypto\_00155] Definition of API function Crypto\_KeyCopy** d

<span id="page-70-0"></span>uint32 cryptoKeyId, uint32 targetCryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

toKeyId.c

length remains unchanged.c

**8.3.4.4.3 Crypto\_KeyCopy**

*Service Name* Crypto\_KeyCopy

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Crypto\_KeyCopy (

*Reentrancy* Reentrant but not for the same cryptoKeyId

)

4 *Description* Copies a key with all its elements to another key in the same crypto driver. Note: If the actual

<span id="page-71-1"></span>**[SWS\_Crypto\_00156]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyCopy](#page-70-0) shall

<span id="page-71-2"></span>**[SWS\_Crypto\_00157]** dIf cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyCopy](#page-70-0) shall report

<span id="page-71-3"></span>**[SWS\_Crypto\_00158]** dIf targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyCopy](#page-70-0) shall report

<span id="page-71-4"></span>**[SWS\_Crypto\_00159]** dIf no errors are detected by the Crypto Driver, the function shall copy all key elements in the key referenced by cryptoKeyId to the key the key

<span id="page-71-5"></span>**[SWS\_Crypto\_00160] Definition of API function Crypto\_KeyElementIdsGet** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key whose available element ids shall be exported.

*Parameters (inout)* keyElementIdsLengthPtr Holds a pointer to the memory location in which the number of

5

72 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

of key elements shall be stored.

key elements in the given key is stored. On calling this function, this parameter shall contain the size of the buffer provided by key ElementIdsPtr. When the request has finished, the actual number

function (synchronous operation)

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

*Available via* Crypto.h

referenced by targetCryptoKeyId.c

**8.3.4.4.4 Crypto\_KeyElementIdsGet**

*Service Name* Crypto\_KeyElementIdsGet

<span id="page-71-0"></span>)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Service ID [hex]* 0x11

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Crypto\_KeyElementIdsGet ( uint32 cryptoKeyId, uint32\* keyElementIdsPtr, uint32\* keyElementIdsLengthPtr

c

key element is directly mapped to flash memory, there could be a bigger delay when calling this

4

<span id="page-72-3"></span>**[SWS\_Crypto\_00161]** dIf the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElemen-](#page-71-0)

<span id="page-72-4"></span>**[SWS\_Crypto\_00162]** dIf cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyElementIdsGet](#page-71-0) shall

If no errors are detected by the Crypto Driver, the function stores all ids of the key elements available in the key identified by cryptoKeyId to an array provided by keyElementIdsPtr. It also stores the number of elements to the value, which is pointed by

This function is needed by the CRYIF when a whole key should be copied from one

<span id="page-72-2"></span>**[SWS\_Crypto\_91013] Definition of API function Crypto\_RandomSeed** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key for which a new seed shall be

generated. 5

73 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[tIdsGet](#page-71-0) shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

Crypto Driver to another Crypto Driver by the CRYIF.

*Syntax* Std\_ReturnType Crypto\_RandomSeed (

*Reentrancy* Reentrant but not for the same cryptoKeyId

<span id="page-72-1"></span>uint32 cryptoKeyId, const uint8\* seedPtr, uint32 seedLength

elements shall be stored.

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy

*Parameters (out)* keyElementIdsPtr Contains the pointer to the array where the ids of the key

*Description* Used to retrieve information which key elements are available in a given key.

*Return value* Std\_ReturnType E\_OK: Request successful

*Available via* Crypto.h

keyElementIdsLengthPtr.

<span id="page-72-0"></span>**8.3.4.5 Key Generation Interface**

**8.3.4.5.1 Crypto\_RandomSeed**

*Service Name* Crypto\_RandomSeed

*Service ID [hex]* 0x0d

*Sync/Async* Synchronous

)

Note:

c

4

*Return value* Std\_ReturnType E\_OK: Request successful

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.c

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c

feed the seed. seedLength Contains the length of the seed in bytes.

seedPtr Holds a pointer to the memory location which contains the data to

the key identified by cryIfKeyId is "invalid".

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-48-4): Request failed, the key state of

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

E\_NOT\_OK: Request failed

source key element

Furthermore, this function can be used to update the seed state with new entropy

*Description* This function generates the internal seed state using the provided entropy source.

<span id="page-73-0"></span>**[SWS\_Crypto\_00128]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_RandomSeed](#page-72-1) shall

<span id="page-73-1"></span>**[SWS\_Crypto\_00129]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_Random-](#page-72-1)[Seed](#page-72-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

<span id="page-73-2"></span>**[SWS\_Crypto\_00130]** dIf the parameter seedPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_RandomSeed](#page-72-1)

<span id="page-73-3"></span>**[SWS\_Crypto\_00131]** dIf seedLength is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_RandomSeed](#page-72-1) shall report

If no errors are detected by Crypto Driver, the service [Crypto\\_RandomSeed](#page-72-1) feeds the given key with a seed state derived from the entropy source. The internal state of the

74 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

random generator is stored in the key element CRYPTO\_KE\_RANDOM\_SEED.

shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.c

**8.3.4.5.2 Crypto\_KeyGenerate**

*Service Name* Crypto\_KeyGenerate

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType Crypto\_KeyGenerate (

*Reentrancy* Reentrant but not for the same cryptoKeyId

<span id="page-74-0"></span>uint32 cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Generates new key material store it in the key identified by cryptoKeyId.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

[Crypto\\_KeyGenerate](#page-74-0) generates the corresponding key.c

<span id="page-74-4"></span>**[SWS\_Crypto\_91007] Definition of API function Crypto\_KeyGenerate** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key which is to be updated with the

generated value.

E\_NOT\_OK: Request failed

the key identified by cryIfKeyId is "invalid".

source key element

<span id="page-74-1"></span>**[SWS\_Crypto\_00094]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGenerate](#page-74-0) shall

<span id="page-74-2"></span>**[SWS\_Crypto\_00095]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyGen](#page-74-0)[erate](#page-74-0) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.c

<span id="page-74-3"></span>**[SWS\_Crypto\_00165]** dIf no errors are detected by Crypto Driver, the service

75 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-48-4): Request failed, the key state of

<span id="page-75-0"></span>**8.3.4.6 Key Derivation Interface**

*Service Name* Crypto\_KeyDerive

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

c

OK.c

OK.c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Crypto\_KeyDerive (

*Reentrancy* Reentrant but not for the same cryptoKeyId

)

<span id="page-75-1"></span>uint32 cryptoKeyId, uint32 targetCryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

<span id="page-75-5"></span>**[SWS\_Crypto\_91008] Definition of API function Crypto\_KeyDerive** d

*Parameters (in)* cryptoKeyId Holds the identifier of the key which is used for key derivation.

key.

*Description* Derives a new key by using the key elements in the given key identified by the cryptoKeyId. The

<span id="page-75-2"></span>**[SWS\_Crypto\_00097]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyDerive](#page-75-1) shall report

<span id="page-75-3"></span>**[SWS\_Crypto\_00098]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_Key-](#page-75-1)[Derive](#page-75-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_-

<span id="page-75-4"></span>**[SWS\_Crypto\_00180]** dIf the parameter targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_Key-](#page-75-1)[Derive](#page-75-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_-

76 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

given in the key element CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

targetCryptoKeyId Holds the identifier of the key which is used to store the derived

the key identified by cryIfKeyId is "invalid".

given key contains the key elements for the password, salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId. The number of iterations is

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-48-4): Request failed, the key state of

E\_NOT\_OK: Request failed

source key element

**8.3.4.6.1 Crypto\_KeyDerive**

<span id="page-76-3"></span>**[SWS\_Crypto\_00166]** dIf no errors are detected by Crypto Driver, the service [Crypto\\_KeyDerive](#page-75-1) derives a key element with the aid of a salt and a password.c

The key derivation service needs a salt and password to derivate a new key. The salt and the password therefore are stored as key elements in the key referred by

<span id="page-76-4"></span>**[SWS\_Crypto\_91009] Definition of API function Crypto\_KeyExchangeCalcPub**

*Parameters (in)* cryptoKeyId Holds the identifier of the key which shall be used for the key

*Parameters (inout)* publicValueLengthPtr Holds a pointer to the memory location in which the public value

*Parameters (out)* publicValuePtr Contains the pointer to the data where the public value shall be stored.

*Description* Calculates the public value for the key exchange and stores the public key in the memory

<span id="page-76-2"></span>**[SWS\_Crypto\_00103]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled: The function [Crypto\\_KeyExchangeCal-](#page-76-1)

77 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[cPubVal](#page-76-1) shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

location pointed by the public value pointer.

<span id="page-76-1"></span>exchange protocol.

returned value shall be stored.

E\_NOT\_OK: Request failed

the key identified by cryIfKeyId is "invalid".

source key element

length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by public ValuePtr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-48-4): Request failed, the key state of

cryptoKeyId.

**Val** d

<span id="page-76-0"></span>**8.3.4.7 Key Exchange Interface**

**8.3.4.7.1 Crypto\_KeyExchangeCalcPubVal**

*Service Name* Crypto\_KeyExchangeCalcPubVal

)

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Service ID [hex]* 0x09

*Sync/Async* Synchronous

*Available via* Crypto.h

c

*Syntax* Std\_ReturnType Crypto\_KeyExchangeCalcPubVal ( uint32 cryptoKeyId, uint8\* publicValuePtr, uint32\* publicValueLengthPtr

<span id="page-77-1"></span>**[SWS\_Crypto\_00104]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyEx](#page-76-1)[changeCalcPubVal](#page-76-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and re-

<span id="page-77-2"></span>**[SWS\_Crypto\_00105]** dIf the parameter publicValuePtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyEx](#page-76-1)[changeCalcPubVal](#page-76-1) shall report CRYPTO\_E\_PARAM\_POINTER to the DET and re-

<span id="page-77-3"></span>**[SWS\_Crypto\_00106]** dIf the parameter pubValueLengthPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-76-1) [KeyExchangeCalcPubVal](#page-76-1) shall report CRYPTO\_E\_PARAM\_POINTER to the DET

<span id="page-77-4"></span>**[SWS\_Crypto\_00107]** dIf the value, which is pointed by pubValueLengthPtr is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-76-1) [KeyExchangeCalcPubVal](#page-76-1) shall report CRYPTO\_E\_PARAM\_VALUE to the DET and

<span id="page-77-6"></span>**[SWS\_Crypto\_00167]** dIf no errors are detected by Crypto Driver, the service [Crypto\\_KeyExchangeCalcPubVal](#page-76-1) calculates the public value of the current job for

<span id="page-77-5"></span>**[SWS\_Crypto\_00109]** dThe pointer publicValuePtr holds the memory location, where the data of the public value shall be stored. On calling this function, publicValueLength-Ptr shall contain the size of the buffer provided by publicValuePtr. When the request

<span id="page-77-7"></span>**[SWS\_Crypto\_91010] Definition of API function Crypto\_KeyExchangeCalcSecret**

<span id="page-77-0"></span>5

78 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

has finished, the actual length of the returned value shall be stored.c

*Syntax* Std\_ReturnType Crypto\_KeyExchangeCalcSecret ( uint32 cryptoKeyId,

**8.3.4.7.2 Crypto\_KeyExchangeCalcSecret**

*Service Name* Crypto\_KeyExchangeCalcSecret

)

*Service ID [hex]* 0x0a

turn E\_NOT\_OK.c

turn E\_NOT\_OK.c

and return E\_NOT\_OK.c

return E\_NOT\_OK.c

the key exchange.c

d

4

cryptoKeyId Holds the identifier of the key which shall be used for the key

partnerPublicValuePtr Holds the pointer to the memory location which contains the partner's public value.

partnerPublicValueLength Contains the length of the partner's public value in bytes.

E\_NOT\_OK: Request failed

the key identified by cryIfKeyId is "invalid".

by the cryptoKeyId and the partner public key. The shared secret key is stored as a key element

source key element

*Description* Calculates the shared secret key for the key exchange with the key material of the key identified

<span id="page-78-0"></span>**[SWS\_Crypto\_00111]** dIf the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyExchangeCalc-](#page-77-0)

<span id="page-78-1"></span>**[SWS\_Crypto\_00112]** dIf the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyEx](#page-77-0)[changeCalcSecret](#page-77-0) shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and re-

<span id="page-78-2"></span>**[SWS\_Crypto\_00113]** dIf the parameter partnerPublicValuePtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_-](#page-77-0) [KeyExchangeCalcSecret](#page-77-0) shall report CRYPTO\_E\_PARAM\_POINTER to the DET

<span id="page-78-3"></span>**[SWS\_Crypto\_00115]** dIf partnerPublicValueLength is zero and if development error detection for the Crypto Driver is enabled, the function [Crypto\\_KeyExchangeCalc-](#page-77-0)[Secret](#page-77-0) shall report CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.c

If no errors are detected by Crypto, the service [Crypto\\_KeyExchangeCalcSecret](#page-77-0) calculated the shared secret key for the key exchange and store it as key element in

79 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[Secret](#page-77-0) shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.c

[CRYPTO\\_E\\_BUSY](#page-48-3): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-48-6): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-48-4): Request failed, the key state of

exchange protocol.

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto.h

turn E\_NOT\_OKc

cryptoKeyId.

and return E\_NOT\_OK.c

*Parameters (in)*

c

*Reentrancy* Reentrant but not for the same cryptoKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

in the same key.

<span id="page-79-0"></span>**8.3.5 Custom Service Interface**

*Service Name* Crypto\_CustomSync

)

*Service ID [hex]* 0x1a

*Parameters (inout)* None

*Available via* Crypto.h

return E\_NOT\_OK.c

*Parameters (in)*

*Parameters (out)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Crypto\_CustomSync (

<span id="page-79-1"></span>uint32 dispatchId, uint32 keyId, uint32 keyElementId, uint32 targetKeyId, uint32 targetKeyElementId, const uint8\* inputPtr, uint32 inputLength, uint8\* outputPtr, uint32\* outputLengthPtr, uint8\* secondaryOutputPtr, uint32\* secondaryOutputLengthPtr

keyId key Id

targetKeyId – targetKeyElementId –

secondaryOutputLength

*Return value* Std\_ReturnType E\_OK: Request successful

Ptr

detection for the Crypto Driver is enabled,

ment error detection for the Crypto Driver is enabled,

keyElementId key element Id

inputPtr Pointer to the input data.

outputPtr Pointer to the output data.

*Description* Requests the execution of a function that is specified by the given dispatch id.

inputLength Contains the input length in bytes.

outputLengthPtr Contains the output length in bytes. secondaryOutputPtr Pointer to the secondary output data.

is still busy

<span id="page-79-2"></span>**[SWS\_Crypto\_00256]** dIf the module is not yet initialized and if development error

the function [Crypto\\_CustomSync](#page-79-1) shall report CRYPTO\_E\_UNINIT to the DET and

<span id="page-79-3"></span>**[SWS\_Crypto\_00257]** dIf the parameter cryptoKeyId is out of range and if develop-

80 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Contains the secondary output length in bytes.

[CRYPTO\\_E\\_BUSY](#page-48-3): The service request failed because the service

[CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-48-12): Custom processing failed

E\_NOT\_OK: Request failed

<span id="page-79-4"></span>**[SWS\_Crypto\_91027] Definition of API function Crypto\_CustomSync** d

dispatchId unique id to identify the request

the function [Crypto\\_CustomSync](#page-79-1) shall report CRYPTO\_E\_PARAM\_HANDLE to the

<span id="page-80-2"></span>**[SWS\_Crypto\_91023] Definition of callback function Crypto\_<vi>\_<ai>\_NvBlock\_**

NvM\_InitBlockRequestType initBlockRequest

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

unsuccessfully

The resulting function name shall be set to the container associated with the NvmBlock Descriptor:{CryptoNvBlock/CryptoNvBlockDescriptorRef}/NvmInitBlockCallback}/NvmInitBlock

*Description* This function will be called by NVM. The crypto driver has the task to initialize the NVRAM block.

81 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

any other: callback function has been processed

*Upstream requirements:* [SRS\\_CryptoStack\\_00117,](#page-12-5) [SRS\\_CryptoStack\\_00118](#page-12-4)

*Syntax* Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_Init\_<NvBlock> (

DET and return E\_NOT\_OK.c

**Init\_<NvBlock>**

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* Crypto\_cfg.h

d

c

<span id="page-80-0"></span>**8.4 Callback notifications**

<span id="page-80-1"></span>**8.4.1 Crypto\_NvBlock\_Init\_<NvBlock>**

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_Init\_<NvBlock>

*Parameters (in)* initBlockRequest The request type

CallbackFnc

)

<span id="page-81-0"></span>**8.4.2 Crypto\_NvBlock\_ReadFrom\_<NvBlock>**

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock>

)

Callback

<span id="page-81-1"></span>**8.4.3 Crypto\_NvBlock\_WriteTo\_<NvBlock>**

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-12-4)

)

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_WriteTo\_<NvBlock>

void\* NvmBuffer

**ReadFrom\_<NvBlock>**

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* Crypto\_cfg.h

**WriteTo\_<NvBlock>**

*Service ID [hex]* 0x18

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

d

<span id="page-81-2"></span>**[SWS\_Crypto\_91024] Definition of callback function Crypto\_<vi>\_<ai>\_NvBlock\_**

*Upstream requirements:* [SRS\\_CryptoStack\\_00117,](#page-12-5) [SRS\\_CryptoStack\\_00118](#page-12-4)

const void\* NvmBuffer

*Syntax* Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock> (

*Parameters (in)* NvmBuffer The address of the buffer where the data can be read from.

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully any

*Description* This function is called by NVM to let the crypto driver copy the key data from the mirror of the NVM ram block to an internal RAM buffer of the crypto driver.

<span id="page-81-3"></span>**[SWS\_Crypto\_91025] Definition of callback function Crypto\_<vi>\_<ai>\_NvBlock\_**

5

82 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*Syntax* Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_WriteTo\_<NvBlock> (

The resulting function name shall be set to the container associated with the NvmBlock Descriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} / NvMReadRamBlockFromNv

other: callback function has been processed unsuccessfully

other: callback function has been processed unsuccessfully

4 *Parameters (out)* NvmBuffer The address of the buffer where the data shall be written to *Return value* Std\_ReturnType E\_OK: callback function has been processed successfully any

*Description* This function is called by NVM to let the crypto driver copy the internal key element data to a mirror of the NVM ram block shortly before the data are written to NVM.

<span id="page-82-1"></span>**[SWS\_Crypto\_91026] Definition of API function Crypto\_<vi>\_<ai>\_NvBlock\_Call-**

block job

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully any

*Description* This function is called from NVM to notify the crypto driver that an asynchronous single block

83 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*Upstream requirements:* [SRS\\_CryptoStack\\_00118,](#page-12-4) [SRS\\_CryptoStack\\_00119](#page-13-2)

*Syntax* Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock> ( NvM\_BlockRequestType BlockRequest, NvM\_RequestResultType JobResult

*Available via* Crypto\_cfg.h

**back\_<NvBlock>**

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* Crypto\_cfg.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-82-0"></span>**8.4.4 Crypto\_NvBlock\_Callback\_<NvBlock>**

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock>

request has been finished.

SingleBlockCallbackFnc

)

c

d

c

The resulting function name shall be set to the container associated with the NvmBlock Descriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} / NvMWriteRamBlockToNvCallback

BlockRequest The request type (read, write, ... etc.) of the previous processed

other: callback function has been processed unsuccessfully

JobResult The request result of the previous processed block job.

The resulting function name shall be set to the container associated with the NvmBlock Descriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} /NvmSingleBlockCallback}/Nvm

<span id="page-83-0"></span>**8.5 Scheduled functions**

*Service Name* Crypto\_MainFunction

*Service ID [hex]* 0x0c

c

*Available via* SchM\_Crypto.h

<span id="page-83-2"></span>**8.6 Expected interfaces**

development error notification.c

<span id="page-83-4"></span>**8.6.2 Mandatory interfaces**

There are no mandatory interfaces.

the module.

**Crypto** d

c

*Syntax* void Crypto\_MainFunction ( void )

The [Crypto\\_MainFunction](#page-83-5) is necessary for asynchronous job processing. For syn-

<span id="page-83-7"></span>**[SWS\_Crypto\_91012] Definition of scheduled function Crypto\_MainFunction** d

*Description* If asynchronous job processing is configured and there are job queues, the function is called

<span id="page-83-6"></span>**[SWS\_Crypto\_00126]** dThe Crypto Driver shall use an AUTOSAR DET module for

This section defines all interfaces, which are required to fulfill the core functionality of

<span id="page-83-8"></span>**[SWS\_Crypto\_91028] Definition of mandatory interfaces required by module**

84 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

chronous job processing providing the main function is optional.

<span id="page-83-5"></span>cyclically to process queued jobs.

In this chapter all interfaces required from other modules are listed.

<span id="page-83-3"></span>**8.6.1 Interfaces to Standard Software Modules**

*API Function Header File Description*

<span id="page-83-1"></span>**8.5.1 Crypto\_MainFunction**

permanent RAM block or the status of the explicit

synchronization of a NVRAM block.

corresponding NV block.

<span id="page-84-0"></span>**8.6.3 Optional interfaces**

of the module.

**Crypto** d

c

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-84-1"></span>**[SWS\_Crypto\_91017] Definition of optional interfaces requested by module**

Det\_ReportError Det.h Service to report development errors. NvM\_SetRamBlockStatus NvM.h Service for setting the RAM block status of a

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

85 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

*API Function Header File Description*

<span id="page-85-0"></span>**9 Sequence diagrams**

86 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

n/a

<span id="page-86-0"></span>**10 Configuration specification**

<span id="page-86-1"></span>**10.1 How to read this chapter**

**Module Name** Crypto

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

[CryptoDriverObjects](#page-91-1) 1 Container for CRYPTO Objects

[CryptoKeyElements](#page-99-1) 0..1 Container for Crypto key elements [CryptoKeyTypes](#page-105-2) 0..1 Container for CRYPTO key types [CryptoKeys](#page-96-1) 0..1 Container for CRYPTO keys

[CryptoGeneral](#page-88-0) 1 Container for common configuration options

<span id="page-86-4"></span>5

87 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Crypto.

start from zero.

<span id="page-86-3"></span>**10.2.1 Crypto**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-86-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-86-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-9-5).

The following chapters summarize all configuration parameters. The detailed meanings

Note: The Ids in the configuration containers shall be consecutive, gapless and shall

intend to leave Chapter [10.1](#page-86-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-126-0) specifies published information of the module Crypto.

<span id="page-86-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_Crypto\_00001] Definition of EcucModuleDef Crypto** d

**Description** Configuration of the Crypto (CryptoDriver) module

of the parameters describe Chapter [7](#page-14-0) and Chapter [8.](#page-47-0)

4

[CryptoNvStorage](#page-124-2) 0..1 Container of NV block storage. Contains a collection of all NV

+container

+container

+container

+container

+container

storage blocks used for key storage.

CryptoGeneral: EcucParamConfContainerDef

CryptoDriverObjects: EcucParamConfContainerDef

CryptoKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElements: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyTypes: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoNvStorage: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

**Figure 10.1**

**[ECUC\_Crypto\_00002] Definition of EcucParamConfContainerDef CryptoGeneral**

88 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

+container

**Container Name Multiplicity Scope / Dependency**

Crypto: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

[CryptoPrimitives](#page-107-1) 0..\* Container for CRYPTO primitives

**Included Containers**

<span id="page-87-0"></span>**10.2.2 CryptoGeneral**

d

c

**Container Name** CryptoGeneral **Parent Container** [Crypto](#page-86-4)

**Parameter Name** CryptoDevErrorDetect **Parent Container** [CryptoGeneral](#page-88-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**tect** d

**Description** Container for common configuration options

<span id="page-88-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[CryptoDevErrorDetect](#page-88-1) 1 [\[ECUC\\_Crypto\\_00006\]](#page-88-2) [CryptoInstanceId](#page-89-0) 1 [\[ECUC\\_Crypto\\_00040\]](#page-89-1) [CryptoMainFunctionPeriod](#page-89-2) 0..1 [\[ECUC\\_Crypto\\_00038\]](#page-89-3) [CryptoVersionInfoApi](#page-89-4) 1 [\[ECUC\\_Crypto\\_00007\]](#page-89-5) [CryptoEcucPartitionRef](#page-90-0) 0..\* [\[ECUC\\_Crypto\\_00042\]](#page-90-1)

<span id="page-88-2"></span>**[ECUC\_Crypto\_00006] Definition of EcucBooleanParamDef CryptoDevErrorDe-**

**Description** Switches the development error detection and notification on or off. true: detection and

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

89 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-88-1"></span>notification is enabled. false: detection and notification is disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

<span id="page-89-1"></span>**[ECUC\_Crypto\_00040] Definition of EcucIntegerParamDef CryptoInstanceId** d

**Description** Instance ID of the crypto driver. This ID is used to discern several crypto drivers in case more than one driver is used in the same ECU.

<span id="page-89-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function Crypto\_MainFunction in seconds.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-89-5"></span>**[ECUC\_Crypto\_00007] Definition of EcucBooleanParamDef CryptoVersionInfo**

**Description** Pre-processor switch to enable and disable availability of the API Crypto\_GetVersion

<span id="page-89-4"></span>5

90 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Info() is not available.

Info(). True: API Crypto\_GetVersionInfo() is available False: API Crypto\_GetVersion

<span id="page-89-3"></span>**[ECUC\_Crypto\_00038] Definition of EcucFloatParamDef CryptoMainFunctionPe-**

<span id="page-89-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CryptoInstanceId **Parent Container** [CryptoGeneral](#page-88-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Api** d

**riod** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CryptoMainFunctionPeriod

**Parent Container** [CryptoGeneral](#page-88-0)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** –

**Scope / Dependency** scope: local

**Parameter Name** CryptoVersionInfoApi **Parent Container** [CryptoGeneral](#page-88-0)

**Multiplicity** 1

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-90-1"></span>**[ECUC\_Crypto\_00042] Definition of EcucReferenceDef CryptoEcucPartitionRef**

**Description** Maps the Crypto driver to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

tition mappings which are not supported by the implementation.c

<span id="page-90-2"></span>**[SWS\_Crypto\_00212]** dThe Crypto Driver module shall reject configurations with par-

91 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-90-0"></span>available in this partition.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** false

**Scope / Dependency** scope: local

**Parameter Name** CryptoEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [CryptoGeneral](#page-88-0)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CryptoGeneral: EcucParamConfContainerDef

<span id="page-91-0"></span>**10.2.3 CryptoDriverObjects**

**Parent Container** [Crypto](#page-86-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Container Name** CryptoDriverObjects

**Description** Container for CRYPTO Objects

**Container Name Multiplicity Scope / Dependency**

[CryptoDriverObject](#page-92-1) 0..\* Configuration of a CryptoDriverObject

**Objects** d

CryptoDevErrorDetect: EcucBooleanParamDef defaultValue = false

CryptoVersionInfoApi: EcucBooleanParamDef defaultValue = false CryptoMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+reference

CryptoInstanceId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

CryptoEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.2**

**[ECUC\_Crypto\_00003] Definition of EcucParamConfContainerDef CryptoDriver**

<span id="page-91-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

92 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoDriverObjects: EcucParamConfContainerDef

CryptoDriverObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-92-0"></span>**10.2.4 CryptoDriverObject**

**Container Name** CryptoDriverObject **Parent Container** [CryptoDriverObjects](#page-91-1)

**Description** Configuration of a CryptoDriverObject

**Object** d

**Configuration Parameters**

+subContainer

CryptoDriverObjectId: EcucIntegerParamDef

CryptoPrimitiveRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoDefaultRandomPrimitiveRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> CryptoQueueSize: EcucIntegerParamDef

CryptoDriverObjectEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoDefaultRandomKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-92-1"></span>**Figure 10.3**

**[ECUC\_Crypto\_00008] Definition of EcucParamConfContainerDef CryptoDriver**

93 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

min = 0 max = 4294967295

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

+parameter

+reference

+reference

+reference

+reference

**Included Parameters**

**No Included Containers**

**Parameter Name** CryptoDriverObjectId **Parent Container** [CryptoDriverObject](#page-92-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Parameter Name** CryptoQueueSize **Parent Container** [CryptoDriverObject](#page-92-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** –

Object.

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-93-0"></span>primitives.

c

d

c

**Parameter Name Multiplicity ECUC ID**

[CryptoDriverObjectId](#page-93-0) 1 [\[ECUC\\_Crypto\\_00009\]](#page-93-1) [CryptoQueueSize](#page-93-2) 1 [\[ECUC\\_Crypto\\_00019\]](#page-93-3) [CryptoDefaultRandomKeyRef](#page-94-2) 0..1 [\[ECUC\\_Crypto\\_00045\]](#page-94-1) [CryptoDefaultRandomPrimitiveRef](#page-94-3) 0..1 [\[ECUC\\_Crypto\\_00044\]](#page-94-0) [CryptoDriverObjectEcucPartitionRef](#page-95-0) 0..1 [\[ECUC\\_Crypto\\_00043\]](#page-95-1) [CryptoPrimitiveRef](#page-95-2) 1..\* [\[ECUC\\_Crypto\\_00018\]](#page-95-3)

<span id="page-93-1"></span>**[ECUC\_Crypto\_00009] Definition of EcucIntegerParamDef CryptoDriverObjectId**

**Description** Identifier of the Crypto Driver Object. The Crypto Driver Object offers different crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-93-3"></span>**[ECUC\_Crypto\_00019] Definition of EcucIntegerParamDef CryptoQueueSize** d

**Description** Size of the queue in the Crypto Driver. Defines the maximum number of jobs in the

5

94 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-93-2"></span>Crypto Driver Object queue. If it is set to 0, queueing is disabled in the Crypto Driver

4

<span id="page-94-1"></span>**[ECUC\_Crypto\_00045] Definition of EcucReferenceDef CryptoDefaultRandom**

**Description** This is a reference to the CryptoKey that is used by the CryptoDefaultRandomPrimitive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

PrimitiveRef requires a seed value.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-94-0"></span>**[ECUC\_Crypto\_00044] Definition of EcucReferenceDef CryptoDefaultRandom**

**Description** This is a reference to a primitive that configures a default random number generator. If

5

95 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

do not provide this information).

<span id="page-94-2"></span>Ref. The key contains key elements that are necessary to seed the random number

This element shall only be set if the primitive referenced by CryptoDefaultRandom

<span id="page-94-3"></span>a crypto driver object needs to perform a crypto primitive that requires a random number generator, but the configuration of this primitive does not provide parameter for a random number generator, then this default random number generator shall be used (i.e. the elements of algorithm family, secondary algorithm family and algorithm mode

Example: The crypto driver shall generate a signature based on elliptic curve but the primitive for signature generation lacks information about a random number generator.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CryptoDefaultRandomKeyRef

generator.

**Parent Container** [CryptoDriverObject](#page-92-1)

**Type** Reference to [CryptoKey](#page-97-1)

**Parameter Name** CryptoDefaultRandomPrimitiveRef

**Type** Reference to [CryptoPrimitive](#page-109-2)

**Parent Container** [CryptoDriverObject](#page-92-1)

**Multiplicity** 0..1

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**PrimitiveRef** d

**Value Configuration Class**

c

c

**KeyRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

<span id="page-95-1"></span>**[ECUC\_Crypto\_00043] Definition of EcucReferenceDef CryptoDriverObjectEcuc**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-95-0"></span>referenced is a subset of the ECUC partitions where the Crypto driver is mapped to.

**Description** Maps a crypto driver object to zero or one ECUC partition. The ECUC partition

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-95-3"></span>**[ECUC\_Crypto\_00018] Definition of EcucReferenceDef CryptoPrimitiveRef** d

<span id="page-95-2"></span>the crypto service that shall be used.

**Link time** –

**Post-build time** –

**Link time** –

5

96 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Value Configuration Class Pre-compile time** X All Variants

**Description** Refers to primitive in the CRYPTO. The CryptoPrimitive is a pre-configured container of

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CryptoDriverObjectEcucPartitionRef

**Parent Container** [CryptoDriverObject](#page-92-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CryptoPrimitiveRef **Parent Container** [CryptoDriverObject](#page-92-1)

**Type** Reference to [CryptoPrimitive](#page-109-2)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**PartitionRef** d

c

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

<span id="page-96-2"></span>**[SWS\_Crypto\_CONSTR\_00002]** dThe ECUC partitions referenced by [Crypto-](#page-95-0)[DriverObjectEcucPartitionRef](#page-95-0) shall be a subset of the ECUC partitions ref-

<span id="page-96-3"></span>**[SWS\_Crypto\_CONSTR\_00003]** dIf the [CryptoDriverObjectEcucPartition-](#page-95-0)[Ref](#page-95-0) shall be configured for an HSM it shall be mapped to 0 or 1 ECUC partitions

<span id="page-96-4"></span>**[SWS\_Crypto\_CONSTR\_00004]** dIf [CryptoEcucPartitionRef](#page-90-0) references one or more ECUC partitions, [CryptoDriverObjectEcucPartitionRef](#page-95-0) shall have a multiplicity of greater than zero and reference one or several of these ECUC partitions

**[ECUC\_Crypto\_00004] Definition of EcucParamConfContainerDef CryptoKeys** d

97 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Post-build time** –

**Scope / Dependency** scope: local

erenced by [CryptoEcucPartitionRef](#page-90-0).c

c

only.c

as well.c

<span id="page-96-0"></span>**10.2.5 CryptoKeys**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

<span id="page-96-1"></span>**Container Name** CryptoKeys **Parent Container** [Crypto](#page-86-4)

**Description** Container for CRYPTO keys

**Container Name Multiplicity Scope / Dependency** [CryptoKey](#page-97-1) 1..\* Configuration of a CryptoKey

CryptoKeyType: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

CryptoNvBlock: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-97-0"></span>**10.2.6 CryptoKey**

**Container Name** CryptoKey **Parent Container** [CryptoKeys](#page-96-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** Configuration of a CryptoKey

CryptoKeyId: EcucIntegerParamDef

CryptoKeyTypeRef: EcucReferenceDef

CryptoKeyNvBlockRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4**

**[ECUC\_Crypto\_00011] Definition of EcucParamConfContainerDef CryptoKey** d

**Link time** –

**Post-build time** –

[CryptoKeyId](#page-98-0) 1 [\[ECUC\\_Crypto\\_00012\]](#page-98-1) [CryptoKeyNvBlockRef](#page-98-2) 0..1 [\[ECUC\\_Crypto\\_00059\]](#page-98-3) [CryptoKeyTypeRef](#page-98-4) 1 [\[ECUC\\_Crypto\\_00020\]](#page-98-5)

98 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Parameter Name Multiplicity ECUC ID**

<span id="page-97-1"></span>**Pre-compile time** X All Variants

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

+reference

+reference

<span id="page-98-1"></span>**[ECUC\_Crypto\_00012] Definition of EcucIntegerParamDef CryptoKeyId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-98-3"></span>**[ECUC\_Crypto\_00059] Definition of EcucReferenceDef CryptoKeyNvBlockRef** d

**Description** Reference to the NV block where the persistent key elements of this key shall be stored

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-98-5"></span>**[ECUC\_Crypto\_00020] Definition of EcucReferenceDef CryptoKeyTypeRef** d

**Description** Refers to a pointer in the CRYPTOto a CryptoKeyType. The CryptoKeyType provides

5

99 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-98-4"></span>the information which key elements are contained in a CryptoKey.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-98-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CryptoKeyId **Parent Container** [CryptoKey](#page-97-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Parent Container** [CryptoKey](#page-97-1)

**Scope / Dependency** scope: local

**Parameter Name** CryptoKeyTypeRef

**Type** Reference to [CryptoKeyType](#page-106-1)

**Parent Container** [CryptoKey](#page-97-1)

**Multiplicity** 1

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CryptoKeyNvBlockRef

**Type** Reference to [CryptoNvBlock](#page-125-0)

<span id="page-98-2"></span>to.

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Description** Identifier of the CRYPTO Key

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-99-1"></span>**Post-build time** –

**[ECUC\_Crypto\_00005] Definition of EcucParamConfContainerDef CryptoKeyEl-**

100 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-99-0"></span>**10.2.7 CryptoKeyElements**

**Parent Container** [Crypto](#page-86-4)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Container Name** CryptoKeyElements

**Description** Container for Crypto key elements

**Container Name Multiplicity Scope / Dependency**

[CryptoKeyElement](#page-101-1) 1..\* Configuration of a CryptoKeyElement

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**ements** d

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

+parameter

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

+literal

+literal

+literal

+parameter

+literal

+literal

+literal

+literal

CryptoKeyElementAllowPartialAccess: EcucBooleanParamDef

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PRIVATEKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_PKCS8: EcucEnumerationLiteralDef

**Figure 10.5**

101 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

+parameter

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

<span id="page-101-0"></span>**10.2.8 CryptoKeyElement**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**AllowPartialAccess** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

c

c

<span id="page-101-1"></span>**Container Name** CryptoKeyElement **Parent Container** [CryptoKeyElements](#page-99-1)

**Description** Configuration of a CryptoKeyElement

**Parameter Name** CryptoKeyElementAllowPartialAccess

**Parent Container** [CryptoKeyElement](#page-101-1)

**Type** EcucBooleanParamDef

**Parameter Name Multiplicity ECUC ID**

[CryptoKeyElementAllowPartialAccess](#page-101-2) 1 [\[ECUC\\_Crypto\\_00025\]](#page-101-3) [CryptoKeyElementFormat](#page-102-0) 1 [\[ECUC\\_Crypto\\_00041\]](#page-102-1) [CryptoKeyElementId](#page-102-2) 1 [\[ECUC\\_Crypto\\_00021\]](#page-102-3) [CryptoKeyElementInitValue](#page-103-0) 0..1 [\[ECUC\\_Crypto\\_00023\]](#page-103-1) [CryptoKeyElementPersist](#page-103-2) 1 [\[ECUC\\_Crypto\\_00026\]](#page-103-3) [CryptoKeyElementReadAccess](#page-104-1) 1 [\[ECUC\\_Crypto\\_00024\]](#page-104-0) [CryptoKeyElementSize](#page-104-2) 1 [\[ECUC\\_Crypto\\_00022\]](#page-104-3) [CryptoKeyElementWriteAccess](#page-105-3) 1 [\[ECUC\\_Crypto\\_00027\]](#page-105-1)

**ement** d

**[ECUC\_Crypto\_00014] Definition of EcucParamConfContainerDef CryptoKeyEl-**

<span id="page-101-3"></span>**[ECUC\_Crypto\_00025] Definition of EcucBooleanParamDef CryptoKeyElement**

**Description** Enable or disable writing and reading the key element with data smaller than the size of

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

102 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

access of the key element

<span id="page-101-2"></span>the element. True: enable partial access of the key element False: disable partial

<span id="page-102-1"></span>**[ECUC\_Crypto\_00041] Definition of EcucEnumerationParamDef CryptoKeyEle-**

**Description** Defines the format for the key element. This is the format used to provide or extract the

<span id="page-102-0"></span>0x03

0x04

0x01

0x05

0x06

0x02

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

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

<span id="page-102-2"></span>**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

103 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-102-3"></span>**[ECUC\_Crypto\_00021] Definition of EcucIntegerParamDef CryptoKeyElementId**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

RSA\_PRIVATEKEY

RSA\_PUBLICKEY

SHEKEYS

OCTET

**mentFormat** d

**Range**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

d

**Parameter Name** CryptoKeyElementFormat **Parent Container** [CryptoKeyElement](#page-101-1)

**Type** EcucEnumerationParamDef

**Parameter Name** CryptoKeyElementId **Parent Container** [CryptoKeyElement](#page-101-1)

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Identifier of the CRYPTO key element

4

<span id="page-103-1"></span>**[ECUC\_Crypto\_00023] Definition of EcucStringParamDef CryptoKeyElementInit**

**Description** Value which will be used to fill the key element during startup (i) for all non-persistent

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-103-3"></span>**[ECUC\_Crypto\_00026] Definition of EcucBooleanParamDef CryptoKeyElement**

**Description** Enable or disable persisting of the key element in non-volatile storage. True: enable

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

104 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-103-2"></span>persisting of the key element. False: disable persisting of the key element.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-103-0"></span>key elements, and (ii) for those persistent key elements that have never been written.

**Scope / Dependency** scope: local

**Parameter Name** CryptoKeyElementInitValue

**Parent Container** [CryptoKeyElement](#page-101-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

**Parameter Name** CryptoKeyElementPersist **Parent Container** [CryptoKeyElement](#page-101-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** 0 **Regular Expression** –

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

**Persist** d

**Value** d

<span id="page-104-0"></span>**[ECUC\_Crypto\_00024] Definition of EcucEnumerationParamDef CryptoKeyEle-**

**Description** Define the reading access rights of the key element through external API. CRYPTO\_

CRYPTO\_RA\_ALLOWED 0x00 CRYPTO\_RA\_DENIED 0x03 CRYPTO\_RA\_ENCRYPTED 0x01

CRYPTO\_RA\_INTERNAL\_COPY 0x02

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-104-2"></span>can be used to deduce a hierarchical access level.

<span id="page-104-3"></span>**[ECUC\_Crypto\_00022] Definition of EcucIntegerParamDef CryptoKeyElement**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

105 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-104-1"></span>RA\_DENIED = key element cannot be read from outside the Crypto Driver CRYPTO\_ RA INTERNAL\_COPY = key element can be copied to another key element in the same crypto driver. CRYPTO\_RA\_ALLOWED = key element can be read as plaintext CRYPTO\_RA\_ENCRYPTED = key element can be read encrypted. E.g. SHE

dependency: The values for the enumeration types are chosen in a way that its value

**mentReadAccess** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CryptoKeyElementSize **Parent Container** [CryptoKeyElement](#page-101-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Maximum Size size of a CRYPTO key element in bytes

**Value Configuration Class**

**Range**

c

c

**Size** d

**Parameter Name** CryptoKeyElementReadAccess

**Type** EcucEnumerationParamDef

Ram-Key export.

**Parent Container** [CryptoKeyElement](#page-101-1)

<span id="page-105-1"></span>**[ECUC\_Crypto\_00027] Definition of EcucEnumerationParamDef CryptoKeyEle-**

**Description** Define the writing access rights of the key element through external API. CRYPTO\_

CRYPTO\_WA\_ALLOWED 0x00 CRYPTO\_WA\_DENIED 0x03 CRYPTO\_WA\_ENCRYPTED 0x01

CRYPTO\_WA\_INTERNAL\_COPY 0x02

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

can be used to deduce a hierarchical access level.

**[ECUC\_Crypto\_00017] Definition of EcucParamConfContainerDef CryptoKey**

<span id="page-105-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

106 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

dependency: The values for the enumeration types are chosen in a way that its value

<span id="page-105-3"></span>WA\_DENIED = key element can not be written from outside the Crypto Driver CRYPTO\_WA INTERNAL\_COPY = key element can be filled with another key element in the same crypto driver. CRYPTO\_WA\_ALLOWED = key element can be rwritten as plaintext CRYPTO\_WA\_ENCRYPTED = key element can be written encrypted. E.g.

**mentWriteAccess** d

**Multiplicity** 1

**Multiplicity Configuration Class**

<span id="page-105-0"></span>**10.2.9 CryptoKeyTypes**

**Scope / Dependency** scope: local

**Container Name** CryptoKeyTypes

**Description** Container for CRYPTO key types

**Container Name Multiplicity Scope / Dependency**

[CryptoKeyType](#page-106-1) 1..\* Configuration of a CryptoKeyType

**Parent Container** [Crypto](#page-86-4)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Value Configuration Class**

**Range**

c

**Types** d

**Parameter Name** CryptoKeyElementWriteAccess

**Type** EcucEnumerationParamDef

SHE load key.

**Parent Container** [CryptoKeyElement](#page-101-1)

CryptoKeyElement: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

c

CryptoKeyTypes: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyType: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**Container Name** CryptoKeyType **Parent Container** [CryptoKeyTypes](#page-105-2)

**Parameter Name** CryptoKeyElementRef **Parent Container** [CryptoKeyType](#page-106-1)

**Type** Reference to [CryptoKeyElement](#page-101-1)

**Multiplicity** 1..\*

**Multiplicity Configuration Class**

**Description** Configuration of a CryptoKeyType

**Parameter Name Multiplicity ECUC ID**

<span id="page-106-2"></span>crypto key element.

**Value Configuration Class Pre-compile time** X All Variants

[CryptoKeyElementRef](#page-106-2) 1..\* [\[ECUC\\_Crypto\\_00031\]](#page-106-3)

<span id="page-106-3"></span>**[ECUC\_Crypto\_00031] Definition of EcucReferenceDef CryptoKeyElementRef** d

**Description** Refers to a pointer in the CRYPTOCrypto Key Element, which holds the data of the

**Link time** –

**Post-build time** –

**Link time** –

5

107 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

<span id="page-106-0"></span>**10.2.10 CryptoKeyType**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Type** d

c

CryptoKeyElementRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-106-1"></span>**Figure 10.6**

**[ECUC\_Crypto\_00030] Definition of EcucParamConfContainerDef CryptoKey**

+reference +destination

4

**[ECUC\_Crypto\_00032] Definition of EcucParamConfContainerDef CryptoPrimi-**

<span id="page-107-1"></span>**Pre-compile time** X All Variants

0..\* Container of custom algorithm family values. The container

0..\* Container of custom algorithm family values. The container

algorithm family type.

algorithm family type.

108 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

name serves as a symbolic name for the identifier of the custom

name serves as a symbolic name for the identifier of the custom

**Link time** –

**Post-build time** –

**Post-build time** –

**Scope / Dependency** scope: local

**Container Name** CryptoPrimitives

**Description** Container for CRYPTO primitives

**Container Name Multiplicity Scope / Dependency**

[CryptoPrimitive](#page-109-2) 0..\* Configuration of a CryptoPrimitive

**Parent Container** [Crypto](#page-86-4)

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

[CryptoPrimitiveAlgorithmFamily](#page-117-1)

[CryptoPrimitiveAlgorithmMode](#page-118-2)

**Included Containers**

[Custom](#page-117-1)

[Custom](#page-118-2)

c

<span id="page-107-0"></span>**10.2.11 CryptoPrimitives**

c

**tives** d

CRYPTO\_MACVERIFY: EcucEnumerationLiteralDef

CRYPTO\_SIGNATUREVERIFY: EcucEnumerationLiteralDef

CRYPTO\_ENCRYPT: EcucEnumerationLiteralDef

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

CRYPTO\_AEADENCRYPT: EcucEnumerationLiteralDef

CRYPTO\_HASH: EcucEnumerationLiteralDef

CRYPTO\_RANDOMGENERATE: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

CRYPTO\_SIGNATUREGENERATE: EcucEnumerationLiteralDef

CRYPTO\_KEYEXCHANGECALCSECRET: EcucEnumerationLiteralDef

CRYPTO\_KEYUNWRAP: EcucEnumerationLiteralDef

CRYPTO\_KEYEXCHANGECALCPUBVAL: EcucEnumerationLiteralDef

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveService: EcucEnumerationParamDef

> CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef

CryptoPrimitiveAlgorithmMode: EcucEnumerationParamDef

CryptoPrimitiveSupportContext: EcucBooleanParamDef

CryptoPrimitiveAlgorithmSecondaryFamily: EcucEnumerationParamDef

**Figure 10.7**

109 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = \*

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

AUTOSAR CP R24-11

CRYPTO\_MACGENERATE: EcucEnumerationLiteralDef

CRYPTO\_DECRYPT: EcucEnumerationLiteralDef

CRYPTO\_KEYSETVALID: EcucEnumerationLiteralDef

CRYPTO\_AEADDECRYPT: EcucEnumerationLiteralDef

CRYPTO\_KEYGENERATE:

CRYPTO\_KEYSETINVALID: EcucEnumerationLiteralDef

CUSTOM\_SERVICE: EcucEnumerationLiteralDef

CRYPTO\_KEYWRAP: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef CRYPTO\_KEYDERIVE:

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_RANDOMSEED: EcucEnumerationLiteralDef

<span id="page-109-0"></span>**10.2.12 CryptoPrimitive**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**AlgorithmFamily** d

c

**Range**

**Container Name** CryptoPrimitive **Parent Container** [CryptoPrimitives](#page-107-1)

**Description** Configuration of a CryptoPrimitive

**Parameter Name** CryptoPrimitiveAlgorithmFamily

**Type** EcucEnumerationParamDef

**Description** Determines the algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES –

5

110 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-109-3"></span>–

–

–

–

**Parent Container** [CryptoPrimitive](#page-109-2)

**Multiplicity** 1..\*

**tive** d

**[ECUC\_Crypto\_00033] Definition of EcucParamConfContainerDef CryptoPrimi-**

<span id="page-109-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[CryptoPrimitiveAlgorithmFamily](#page-109-3) 1..\* [\[ECUC\\_Crypto\\_00035\]](#page-109-1) [CryptoPrimitiveAlgorithmMode](#page-111-1) 1..\* [\[ECUC\\_Crypto\\_00036\]](#page-111-0) [CryptoPrimitiveAlgorithmSecondaryFamily](#page-112-1) 1..\* [\[ECUC\\_Crypto\\_00037\]](#page-112-0) [CryptoPrimitiveService](#page-113-0) 1 [\[ECUC\\_Crypto\\_00034\]](#page-113-1) [CryptoPrimitiveSupportContext](#page-114-0) 0..1 [\[ECUC\\_Crypto\\_00053\]](#page-114-1) [CryptoPrimitiveAlgorithmFamilyCustomRef](#page-115-0) 0..\* [\[ECUC\\_Crypto\\_00050\]](#page-115-1) [CryptoPrimitiveAlgorithmModeCustomRef](#page-115-2) 0..\* [\[ECUC\\_Crypto\\_00051\]](#page-115-3) [CryptoPrimitiveAlgorithmSecondaryFamilyCustomRef](#page-116-0) 0..\* [\[ECUC\\_Crypto\\_00052\]](#page-116-1)

<span id="page-109-1"></span>**[ECUC\_Crypto\_00035] Definition of EcucEnumerationParamDef CryptoPrimitive**

**Parameter Name Multiplicity ECUC ID**

4

CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_DH – CRYPTO\_ALGOFAM\_DRBG – CRYPTO\_ALGOFAM\_ECCANSI – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECCSEC – CRYPTO\_ALGOFAM\_ECDH – CRYPTO\_ALGOFAM\_ECDSA – CRYPTO\_ALGOFAM\_ED25519 – CRYPTO\_ALGOFAM\_EEA3 – CRYPTO\_ALGOFAM\_EIA3 – CRYPTO\_ALGOFAM\_FIPS186 – CRYPTO\_ALGOFAM\_HKDF – CRYPTO\_ALGOFAM\_KDFX963 – CRYPTO\_ALGOFAM\_NOT\_SET – CRYPTO\_ALGOFAM\_PADDING\_

–

–

–

–

–

–

CRYPTO\_ALGOFAM\_ BRAINPOOL

ONEWITHZEROS

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Post-Build Variant Value** false

PKCS7

RIPEMD160

CRYPTO\_ALGOFAM\_PADDING\_

CRYPTO\_ALGOFAM\_PBKDF2 – CRYPTO\_ALGOFAM\_POLY1305 –

CRYPTO\_ALGOFAM\_RNG – CRYPTO\_ALGOFAM\_RSA – CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 – CRYPTO\_ALGOFAM\_SIPHASH – CRYPTO\_ALGOFAM\_SM2 – CRYPTO\_ALGOFAM\_SM3 – CRYPTO\_ALGOFAM\_X25519 –

5

111 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

4

<span id="page-111-0"></span>**[ECUC\_Crypto\_00036] Definition of EcucEnumerationParamDef CryptoPrimitive**

<span id="page-111-1"></span>–

–

–

–

–

–

–

–

–

–

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CryptoPrimitive](#page-109-2)

**Multiplicity** 1..\*

**Parameter Name** CryptoPrimitiveAlgorithmMode

**Type** EcucEnumerationParamDef

**Description** Determines the algorithm mode used for the crypto service

ALGOMODE\_12ROUNDS

ALGOMODE\_20ROUNDS

ALGOMODE\_8ROUNDS

CRYPTO\_ALGOMODE\_ AESKEYWRAP

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_CBC – CRYPTO\_ALGOMODE\_CFB – CRYPTO\_ALGOMODE\_CMAC – CRYPTO\_ALGOMODE\_CTR –

CRYPTO\_ALGOMODE\_ECB – CRYPTO\_ALGOMODE\_GCM – CRYPTO\_ALGOMODE\_GMAC – CRYPTO\_ALGOMODE\_HMAC –

CRYPTO\_ALGOMODE\_OFB – CRYPTO\_ALGOMODE\_PXXXR – CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSAES\_

5

112 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_ALGOMODE\_ RSASSA\_PKCS1\_v1\_5

CRYPTO\_ALGOMODE\_NOT\_

CRYPTO\_

CRYPTO\_

CRYPTO\_

CTRDRBG

CUSTOM

SET

OAEP

PKCS1\_v1\_5

**Value Configuration Class**

**AlgorithmMode** d

c

**Range**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

–

<span id="page-112-1"></span>–

–

–

–

–

CRYPTO\_ALGOMODE\_ RSASSA\_PSS

CRYPTO\_ALGOMODE\_ SIPHASH\_2\_4

CRYPTO\_ALGOMODE\_ SIPHASH\_4\_8

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**AlgorithmSecondaryFamily** d

**Multiplicity** 1..\*

**Parent Container** [CryptoPrimitive](#page-109-2)

**Type** EcucEnumerationParamDef

**Parameter Name** CryptoPrimitiveAlgorithmSecondaryFamily

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range**

CRYPTO\_ALGOMODE\_XTS –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the algorithm secondary family used for the crypto service

CRYPTO\_ALGOFAM\_ BLAKE\_1\_256

CRYPTO\_ALGOFAM\_ BLAKE\_1\_512

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_256

CRYPTO\_ALGOFAM\_ BLAKE\_2s\_512

CRYPTO\_ALGOFAM\_ BRAINPOOL

CRYPTO\_ALGOFAM\_3DES – CRYPTO\_ALGOFAM\_AES –

CRYPTO\_ALGOFAM\_CHACHA – CRYPTO\_ALGOFAM\_CUSTOM – CRYPTO\_ALGOFAM\_DRBG – CRYPTO\_ALGOFAM\_ECCANSI – CRYPTO\_ALGOFAM\_ECCNIST – CRYPTO\_ALGOFAM\_ECCSEC – CRYPTO\_ALGOFAM\_ED25519 – CRYPTO\_ALGOFAM\_FIPS186 –

CRYPTO\_ALGOFAM\_NOT\_SET –

5

113 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-112-0"></span>**[ECUC\_Crypto\_00037] Definition of EcucEnumerationParamDef CryptoPrimitive**

4

–

–

–

–

–

CRYPTO\_ALGOFAM\_PADDING\_

CRYPTO\_ALGOFAM\_PADDING\_

CRYPTO\_ALGOFAM\_POLY1305 –

CRYPTO\_ALGOFAM\_RNG – CRYPTO\_ALGOFAM\_RSA – CRYPTO\_ALGOFAM\_SHA1 – CRYPTO\_ALGOFAM\_SHA2\_224 – CRYPTO\_ALGOFAM\_SHA2\_256 – CRYPTO\_ALGOFAM\_SHA2\_384 – CRYPTO\_ALGOFAM\_SHA2\_512 –

CRYPTO\_ALGOFAM\_SHA3\_224 – CRYPTO\_ALGOFAM\_SHA3\_256 – CRYPTO\_ALGOFAM\_SHA3\_384 – CRYPTO\_ALGOFAM\_SHA3\_512 – CRYPTO\_ALGOFAM\_SHAKE128 – CRYPTO\_ALGOFAM\_SHAKE256 – CRYPTO\_ALGOFAM\_SIPHASH – CRYPTO\_ALGOFAM\_X25519 –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Determines the crypto service used for defining the capabilities

<span id="page-113-1"></span>**[ECUC\_Crypto\_00034] Definition of EcucEnumerationParamDef CryptoPrimitive**

<span id="page-113-0"></span>CRYPTO\_AEADENCRYPT 0x05 5

114 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ONEWITHZEROS

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_ SHA2\_512\_224

CRYPTO\_ALGOFAM\_ SHA2\_512\_256

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CryptoPrimitiveService **Parent Container** [CryptoPrimitive](#page-109-2)

**Type** EcucEnumerationParamDef

**Range** CRYPTO\_AEADDECRYPT 0x06

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Service** d

PKCS7

RIPEMD160

4

0x0F

0x10

0x07

<span id="page-114-0"></span>workspace. Since this option is vulnerable to security, it shall only set to TRUE if

CRYPTO\_DECRYPT 0x04 CRYPTO\_ENCRYPT 0x03 CRYPTO\_HASH 0x00 CRYPTO\_KEYDERIVE 0x0E

CRYPTO\_KEYGENERATE 0x0D CRYPTO\_KEYSETINVALID 0x14 CRYPTO\_KEYSETVALID 0x13 CRYPTO\_KEYUNWRAP 0x12 CRYPTO\_KEYWRAP 0x11 CRYPTO\_MACGENERATE 0x01 CRYPTO\_MACVERIFY 0x02 CRYPTO\_RANDOMGENERATE 0x0B CRYPTO\_RANDOMSEED 0x0C

KEYEXCHANGECALCPUBVAL

KEYEXCHANGECALCSECRET

CRYPTO\_

CRYPTO\_

CRYPTO\_

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CryptoPrimitive](#page-109-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Multiplicity Configuration Class**

**Parameter Name** CryptoPrimitiveSupportContext

**Value Configuration Class**

**portContext** d

c

SIGNATUREGENERATE

CRYPTO\_SIGNATUREVERIFY 0x8 CUSTOM\_SERVICE 0x15

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-114-1"></span>**[ECUC\_Crypto\_00053] Definition of EcucBooleanParamDef CryptoPrimitiveSup-**

**Pre-compile time** X All Variants

**Description** Configures if the crypto primitive supports to store or restore context data of the

**Link time** –

**Post-build time** –

**Link time** –

5

115 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

absolutely needed.

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-115-0"></span>4

<span id="page-115-1"></span>**[ECUC\_Crypto\_00050] Definition of EcucReferenceDef CryptoPrimitiveAlgo-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference is only needed if the driver also supports custom specific features for PrimitiveAlgorithmFamily for the specific CryptoPrimitiveService.

**Post-build time** –

**Description** Reference to a customer specific algorithm family custom container

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-115-3"></span>**[ECUC\_Crypto\_00051] Definition of EcucReferenceDef CryptoPrimitiveAlgo-**

<span id="page-115-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

features for PrimitiveAlgorithmMode for the specific CryptoPrimitiveService.

**Description** Reference to a customer specific algorithm mode custom container

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** – **Scope / Dependency** dependency: This reference is only needed if the driver also supports custom specific

116 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**Scope / Dependency** scope: local

**Parent Container** [CryptoPrimitive](#page-109-2)

**Scope / Dependency** scope: local

**Parent Container** [CryptoPrimitive](#page-109-2)

**Parameter Name** CryptoPrimitiveAlgorithmFamilyCustomRef

**Parameter Name** CryptoPrimitiveAlgorithmModeCustomRef

**Type** Reference to [CryptoPrimitiveAlgorithmModeCustom](#page-118-2)

**Type** Reference to [CryptoPrimitiveAlgorithmFamilyCustom](#page-117-1)

**rithmFamilyCustomRef** d

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**rithmModeCustomRef** d

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-116-1"></span>**[ECUC\_Crypto\_00052] Definition of EcucReferenceDef CryptoPrimitiveAlgo-**

<span id="page-116-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This container is only needed if the driver also supports custom specific features for PrimitiveSecondaryAlgorithmFamily for the specific CryptoPrimitiveService.

**Parameter Name** CryptoPrimitiveAlgorithmSecondaryFamilyCustomRef

**Type** Reference to [CryptoPrimitiveAlgorithmFamilyCustom](#page-117-1)

**Description** Reference to a customer specific algorithm family custom container

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

117 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**rithmSecondaryFamilyCustomRef** d

**Parent Container** [CryptoPrimitive](#page-109-2)

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

c

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +reference

CryptoPrimitiveAlgorithmModeCustomRef: EcucReferenceDef

+reference

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-117-0"></span>**10.2.13 CryptoPrimitiveAlgorithmFamilyCustom**

**Container Name** CryptoPrimitiveAlgorithmFamilyCustom

**Parameter Name Multiplicity ECUC ID**

[CryptoPrimitiveAlgorithmFamilyCustomId](#page-118-3) 1 [\[ECUC\\_Crypto\\_00047\]](#page-118-1)

**tiveAlgorithmFamilyCustom** d

**Configuration Parameters**

**Included Parameters**

**Parent Container** [CryptoPrimitives](#page-107-1)

CryptoPrimitiveAlgorithmFamilyCustomRef: EcucReferenceDef

+destination

+reference

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +parameter

<span id="page-117-1"></span>**Figure 10.8**

**[ECUC\_Crypto\_00046] Definition of EcucParamConfContainerDef CryptoPrimi-**

**Description** Container of custom algorithm family values. The container name serves as a symbolic name for the identifier of the custom algorithm family type.

118 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

AUTOSAR CP R24-11

CryptoPrimitiveAlgorithmFamilyCustomId: EcucIntegerParamDef

> min = 128 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

CryptoPrimitiveAlgorithmModeCustomId: EcucIntegerParamDef

CryptoPrimitiveAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

+parameter

lowerMultiplicity = 0 upperMultiplicity = \*

> min = 128 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

<span id="page-118-1"></span>**[ECUC\_Crypto\_00047] Definition of EcucIntegerParamDef CryptoPrimitiveAlgo-**

<span id="page-118-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The CustomIds are used to distinguish the different custom algorithm family. Thus, every designated family shall have a unique ID that shall be fixed over

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Crypto\_00048] Definition of EcucParamConfContainerDef CryptoPrimi-**

**Description** Container of custom algorithm family values. The container name serves as a symbolic name for the identifier of the custom algorithm family type.

119 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-118-2"></span>updates and lifetime of the driver.

**No Included Containers**

**rithmFamilyCustomId** d

**Multiplicity** 1

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 128 .. 254

**Scope / Dependency** scope: local

**tiveAlgorithmModeCustom** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parent Container** [CryptoPrimitives](#page-107-1)

<span id="page-118-0"></span>**10.2.14 CryptoPrimitiveAlgorithmModeCustom**

**Container Name** CryptoPrimitiveAlgorithmModeCustom

**Parameter Name Multiplicity ECUC ID**

[CryptoPrimitiveAlgorithmModeCustomId](#page-119-0) 1 [\[ECUC\\_Crypto\\_00049\]](#page-119-1)

**Parameter Name** CryptoPrimitiveAlgorithmFamilyCustomId **Parent Container** [CryptoPrimitiveAlgorithmFamilyCustom](#page-117-1) **Description** The custom value of this algorithm family

c

c

<span id="page-119-1"></span>**[ECUC\_Crypto\_00049] Definition of EcucIntegerParamDef CryptoPrimitiveAlgo-**

<span id="page-119-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The CustomIds are used to distinguish the different custom algorithm mode. Thus, every designated mode shall have a unique ID that is fixed over updates

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

120 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

and lifetime of the driver.

**rithmModeCustomId** d

**Multiplicity** 1

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 128 .. 254

**Scope / Dependency** scope: local

**Parameter Name** CryptoPrimitiveAlgorithmModeCustomId **Parent Container** [CryptoPrimitiveAlgorithmModeCustom](#page-118-2) **Description** The custom value of this algorithm mode

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_ECB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CBC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CFB: EcucEnumerationLiteralDef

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

**Figure 10.9**

121 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_ALGOMODE\_OFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTR: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_XTS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_OAEP: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

+literal +literal

+literal +literal

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_AESKEYWRAP: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_PXXXR: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_PKCS7: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SM3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SM2: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PBKDF2: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_ECDSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_HKDF: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

+literal +literal

**Figure 10.10**

122 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_KDFX963: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef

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

+literal

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EIA3: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.11**

123 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_PKCS7: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = \*

+literal +literal

**Figure 10.12**

124 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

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

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

+destination

+literal

+literal

(from Nvm)

CRYPTO\_NV\_BLOCK\_DEFERRED: EcucEnumerationLiteralDef

CRYPTO\_NV\_BLOCK\_IMMEDIATE: EcucEnumerationLiteralDef

<span id="page-124-0"></span>**10.2.15 CryptoNvStorage**

**Container Name** CryptoNvStorage

**Parent Container** [Crypto](#page-86-4)

CryptoNvStorage: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoNvBlock: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-124-1"></span>**10.2.16 CryptoNvBlock**

**Block** d

+subContainer

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**age** d

c

**[ECUC\_Crypto\_00054] Definition of EcucParamConfContainerDef CryptoNvStor-**

**Description** Container of NV block storage. Contains a collection of all NV storage blocks used for

<span id="page-124-2"></span>key storage.

**Container Name Multiplicity Scope / Dependency**

[CryptoNvBlock](#page-125-0) 1..\* Container to configure key storage in NVM

CryptoNvBlockDescriptorRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

CryptoNvBlockProcessing: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.13**

**[ECUC\_Crypto\_00055] Definition of EcucParamConfContainerDef CryptoNv**

125 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

CryptoNvBlockFailedRetries: EcucIntegerParamDef

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+parameter

<span id="page-125-0"></span>**Container Name** CryptoNvBlock **Parent Container** [CryptoNvStorage](#page-124-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Retries** d

**Description** Container to configure key storage in NVM

**Parameter Name** CryptoNvBlockFailedRetries

**Parent Container** [CryptoNvBlock](#page-125-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**Processing** d

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** CryptoNvBlockProcessing

**Type** EcucEnumerationParamDef **Range** CRYPTO\_NV\_BLOCK\_

**Parent Container** [CryptoNvBlock](#page-125-0)

**Multiplicity** 1

**Parameter Name Multiplicity ECUC ID**

**Description** Number of retries to request an NVM service operation.

[CryptoNvBlockFailedRetries](#page-125-1) 0..1 [\[ECUC\\_Crypto\\_00057\]](#page-125-2) [CryptoNvBlockProcessing](#page-125-3) 1 [\[ECUC\\_Crypto\\_00058\]](#page-125-4) [CryptoNvBlockDescriptorRef](#page-126-1) 1 [\[ECUC\\_Crypto\\_00056\]](#page-126-2)

<span id="page-125-2"></span>**[ECUC\_Crypto\_00057] Definition of EcucIntegerParamDef CryptoNvBlockFailed**

<span id="page-125-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Selects the operation mode when an NV block shall be updated.

DEFERRED

<span id="page-125-4"></span>**[ECUC\_Crypto\_00058] Definition of EcucEnumerationParamDef CryptoNvBlock**

5

126 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-125-3"></span>0x01

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-126-2"></span>**[ECUC\_Crypto\_00056] Definition of EcucReferenceDef CryptoNvBlockDescrip-**

<span id="page-126-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW

127 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

Additional module-specific published parameters are listed below if applicable.

environment. It thus contains version and manufacturer information.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

0x02

CRYPTO\_NV\_BLOCK\_

IMMEDIATE

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CryptoNvBlockDescriptorRef

**Description** Reference to an NvM block descriptor

**Type** Symbolic name reference to NvMBlockDescriptor

**Parent Container** [CryptoNvBlock](#page-125-0)

**Scope / Dependency** scope: local

<span id="page-126-0"></span>**10.3 Published Information**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**torRef** d

<span id="page-127-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

[Crypto\\_00269\]](#page-40-0)

none

none

none

[00261\]](#page-41-1) [\[SWS\\_Crypto\\_91013\]](#page-72-2)

**TOSAR Release R24-11**

<span id="page-127-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-127-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-127-4"></span>**A.1.3 Deleted Specification Items in R24-11**

<span id="page-127-5"></span>**A.1.4 Added Constraints in R24-11**

<span id="page-127-6"></span>**A.1.5 Changed Constraints in R24-11**

<span id="page-127-7"></span>**A.1.6 Deleted Constraints in R24-11**

[SWS\_Crypto\_CONSTR\_00001]

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-127-1"></span>**A.1 Traceable item history of this document according to AU-**

[\[SWS\\_Crypto\\_00262\]](#page-38-0) [\[SWS\\_Crypto\\_00263\]](#page-38-1) [\[SWS\\_Crypto\\_00264\]](#page-38-2) [\[SWS\\_Crypto\\_-](#page-41-0) [00265\]](#page-41-0) [\[SWS\\_Crypto\\_00266\]](#page-42-0) [\[SWS\\_Crypto\\_00267\]](#page-43-0) [\[SWS\\_Crypto\\_00268\]](#page-44-1) [\[SWS\\_-](#page-40-0)

[\[ECUC\\_Crypto\\_00034\]](#page-113-1) [\[SWS\\_Crypto\\_00073\]](#page-56-0) [\[SWS\\_Crypto\\_00260\]](#page-37-1) [\[SWS\\_Crypto\\_-](#page-41-1)

128 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-128-0"></span>**A.2 Traceable item history of this document according to AU-**

[\[SWS\\_Crypto\\_00003\]](#page-11-3) [\[SWS\\_Crypto\\_00005\]](#page-11-4) [\[SWS\\_Crypto\\_00012\]](#page-18-2) [\[SWS\\_Crypto\\_-](#page-18-1) [00013\]](#page-18-1) [\[SWS\\_Crypto\\_00014\]](#page-19-2) [\[SWS\\_Crypto\\_00017\]](#page-19-3) [\[SWS\\_Crypto\\_00018\]](#page-20-0) [\[SWS\\_-](#page-21-0) [Crypto\\_00019\]](#page-21-0) [\[SWS\\_Crypto\\_00020\]](#page-21-1) [\[SWS\\_Crypto\\_00023\]](#page-21-2) [\[SWS\\_Crypto\\_00025\]](#page-22-3) [\[SWS\\_Crypto\\_00026\]](#page-22-4) [\[SWS\\_Crypto\\_00027\]](#page-22-5) [\[SWS\\_Crypto\\_00028\]](#page-22-6) [\[SWS\\_Crypto\\_-](#page-23-2) [00029\]](#page-23-2) [\[SWS\\_Crypto\\_00030\]](#page-23-3) [\[SWS\\_Crypto\\_00031\]](#page-23-4) [\[SWS\\_Crypto\\_00032\]](#page-23-5) [\[SWS\\_-](#page-24-1) [Crypto\\_00033\]](#page-24-1) [\[SWS\\_Crypto\\_00034\]](#page-24-2) [\[SWS\\_Crypto\\_00037\]](#page-25-2) [\[SWS\\_Crypto\\_00038\]](#page-25-3) [\[SWS\\_Crypto\\_00039\]](#page-26-0) [\[SWS\\_Crypto\\_00040\]](#page-45-4) [\[SWS\\_Crypto\\_00042\]](#page-47-2) [\[SWS\\_Crypto\\_-](#page-50-4) [00045\]](#page-50-4) [\[SWS\\_Crypto\\_00047\]](#page-51-3) [\[SWS\\_Crypto\\_00057\]](#page-52-0) [\[SWS\\_Crypto\\_00058\]](#page-52-1) [\[SWS\\_-](#page-52-2) [Crypto\\_00059\]](#page-52-2) [\[SWS\\_Crypto\\_00064\]](#page-52-3) [\[SWS\\_Crypto\\_00065\]](#page-53-0) [\[SWS\\_Crypto\\_00067\]](#page-53-2) [\[SWS\\_Crypto\\_00070\]](#page-53-3) [\[SWS\\_Crypto\\_00071\]](#page-55-0) [\[SWS\\_Crypto\\_00072\]](#page-55-1) [\[SWS\\_Crypto\\_-](#page-56-0) [00073\]](#page-56-0) [\[SWS\\_Crypto\\_00075\]](#page-61-1) [\[SWS\\_Crypto\\_00076\]](#page-61-2) [\[SWS\\_Crypto\\_00077\]](#page-61-3) [\[SWS\\_-](#page-62-1) [Crypto\\_00078\]](#page-62-1) [\[SWS\\_Crypto\\_00079\]](#page-62-2) [\[SWS\\_Crypto\\_00085\]](#page-64-1) [\[SWS\\_Crypto\\_00086\]](#page-64-2) [\[SWS\\_Crypto\\_00087\]](#page-65-2) [\[SWS\\_Crypto\\_00088\]](#page-65-3) [\[SWS\\_Crypto\\_00089\]](#page-65-4) [\[SWS\\_Crypto\\_-](#page-65-5) [00090\]](#page-65-5) [\[SWS\\_Crypto\\_00092\]](#page-65-6) [\[SWS\\_Crypto\\_00094\]](#page-74-1) [\[SWS\\_Crypto\\_00095\]](#page-74-2) [\[SWS\\_-](#page-75-2) [Crypto\\_00097\]](#page-75-2) [\[SWS\\_Crypto\\_00098\]](#page-75-3) [\[SWS\\_Crypto\\_00103\]](#page-76-2) [\[SWS\\_Crypto\\_00104\]](#page-77-1) [\[SWS\\_Crypto\\_00105\]](#page-77-2) [\[SWS\\_Crypto\\_00106\]](#page-77-3) [\[SWS\\_Crypto\\_00107\]](#page-77-4) [\[SWS\\_Crypto\\_-](#page-77-5) [00109\]](#page-77-5) [\[SWS\\_Crypto\\_00111\]](#page-78-0) [\[SWS\\_Crypto\\_00112\]](#page-78-1) [\[SWS\\_Crypto\\_00113\]](#page-78-2) [\[SWS\\_-](#page-78-3) [Crypto\\_00115\]](#page-78-3) [\[SWS\\_Crypto\\_00116\]](#page-11-5) [\[SWS\\_Crypto\\_00117\]](#page-19-4) [\[SWS\\_Crypto\\_00118\]](#page-21-3) [\[SWS\\_Crypto\\_00119\]](#page-22-7) [\[SWS\\_Crypto\\_00121\]](#page-24-3) [\[SWS\\_Crypto\\_00122\]](#page-58-3) [\[SWS\\_Crypto\\_-](#page-59-0) [00123\]](#page-59-0) [\[SWS\\_Crypto\\_00124\]](#page-59-1) [\[SWS\\_Crypto\\_00125\]](#page-59-2) [\[SWS\\_Crypto\\_00126\]](#page-83-6) [\[SWS\\_-](#page-73-0) [Crypto\\_00128\]](#page-73-0) [\[SWS\\_Crypto\\_00129\]](#page-73-1) [\[SWS\\_Crypto\\_00130\]](#page-73-2) [\[SWS\\_Crypto\\_00131\]](#page-73-3) [\[SWS\\_Crypto\\_00134\]](#page-57-0) [\[SWS\\_Crypto\\_00135\]](#page-58-4) [\[SWS\\_Crypto\\_00141\]](#page-58-5) [\[SWS\\_Crypto\\_-](#page-53-4) [00142\]](#page-53-4) [\[SWS\\_Crypto\\_00143\]](#page-59-3) [\[SWS\\_Crypto\\_00145\]](#page-60-3) [\[SWS\\_Crypto\\_00146\]](#page-62-3) [\[SWS\\_-](#page-67-2) [Crypto\\_00148\]](#page-67-2) [\[SWS\\_Crypto\\_00149\]](#page-67-3) [\[SWS\\_Crypto\\_00150\]](#page-67-4) [\[SWS\\_Crypto\\_00151\]](#page-68-1) [\[SWS\\_Crypto\\_00152\]](#page-68-2) [\[SWS\\_Crypto\\_00153\]](#page-68-3) [\[SWS\\_Crypto\\_00154\]](#page-68-4) [\[SWS\\_Crypto\\_-](#page-70-1) [00155\]](#page-70-1) [\[SWS\\_Crypto\\_00156\]](#page-71-1) [\[SWS\\_Crypto\\_00157\]](#page-71-2) [\[SWS\\_Crypto\\_00158\]](#page-71-3) [\[SWS\\_-](#page-71-4) [Crypto\\_00159\]](#page-71-4) [\[SWS\\_Crypto\\_00160\]](#page-71-5) [\[SWS\\_Crypto\\_00161\]](#page-72-3) [\[SWS\\_Crypto\\_00162\]](#page-72-4) [\[SWS\\_Crypto\\_00165\]](#page-74-3) [\[SWS\\_Crypto\\_00166\]](#page-76-3) [\[SWS\\_Crypto\\_00167\]](#page-77-6) [\[SWS\\_Crypto\\_-](#page-23-6) [00179\]](#page-23-6) [\[SWS\\_Crypto\\_00180\]](#page-75-4) [\[SWS\\_Crypto\\_00183\]](#page-60-2) [\[SWS\\_Crypto\\_00184\]](#page-27-1) [\[SWS\\_-](#page-29-1) [Crypto\\_00185\]](#page-29-1) [\[SWS\\_Crypto\\_00186\]](#page-30-0) [\[SWS\\_Crypto\\_00187\]](#page-30-1) [\[SWS\\_Crypto\\_00188\]](#page-30-2) [\[SWS\\_Crypto\\_00189\]](#page-31-1) [\[SWS\\_Crypto\\_00190\]](#page-31-2) [\[SWS\\_Crypto\\_00191\]](#page-31-3) [\[SWS\\_Crypto\\_-](#page-32-1) [00192\]](#page-32-1) [\[SWS\\_Crypto\\_00193\]](#page-32-2) [\[SWS\\_Crypto\\_00194\]](#page-45-5) [\[SWS\\_Crypto\\_00195\]](#page-46-2) [\[SWS\\_-](#page-62-4) [Crypto\\_00196\]](#page-62-4) [\[SWS\\_Crypto\\_00197\]](#page-62-5) [\[SWS\\_Crypto\\_00198\]](#page-50-5) [\[SWS\\_Crypto\\_00199\]](#page-22-8) [\[SWS\\_Crypto\\_00202\]](#page-53-5) [\[SWS\\_Crypto\\_00203\]](#page-57-1) [\[SWS\\_Crypto\\_00204\]](#page-58-6) [\[SWS\\_Crypto\\_-](#page-69-0) [00205\]](#page-69-0) [\[SWS\\_Crypto\\_00206\]](#page-69-1) [\[SWS\\_Crypto\\_00207\]](#page-69-2) [\[SWS\\_Crypto\\_00208\]](#page-69-3) [\[SWS\\_-](#page-69-4) [Crypto\\_00209\]](#page-69-4) [\[SWS\\_Crypto\\_00210\]](#page-70-2) [\[SWS\\_Crypto\\_00211\]](#page-70-3) [\[SWS\\_Crypto\\_00212\]](#page-90-2) [\[SWS\\_Crypto\\_00214\]](#page-59-4) [\[SWS\\_Crypto\\_00215\]](#page-50-2) [\[SWS\\_Crypto\\_00217\]](#page-46-3) [\[SWS\\_Crypto\\_-](#page-24-4) [00219\]](#page-24-4) [\[SWS\\_Crypto\\_00220\]](#page-25-4) [\[SWS\\_Crypto\\_00221\]](#page-25-5) [\[SWS\\_Crypto\\_00222\]](#page-63-2) [\[SWS\\_-](#page-60-4) [Crypto\\_00223\]](#page-60-4) [\[SWS\\_Crypto\\_00224\]](#page-19-5) [\[SWS\\_Crypto\\_00225\]](#page-19-1) [\[SWS\\_Crypto\\_00226\]](#page-19-6)

129 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

**TOSAR Release R23-11**

<span id="page-128-1"></span>**A.2.1 Added Specification Items in R23-11**

[\[SWS\\_Crypto\\_00228\]](#page-53-6) [\[SWS\\_Crypto\\_00229\]](#page-54-0) [\[SWS\\_Crypto\\_00230\]](#page-54-1) [\[SWS\\_Crypto\\_-](#page-54-2) [00231\]](#page-54-2) [\[SWS\\_Crypto\\_00232\]](#page-66-0) [\[SWS\\_Crypto\\_00233\]](#page-66-1) [\[SWS\\_Crypto\\_00234\]](#page-66-2) [\[SWS\\_-](#page-66-3) [Crypto\\_00235\]](#page-66-3) [\[SWS\\_Crypto\\_00236\]](#page-63-3) [\[SWS\\_Crypto\\_00237\]](#page-63-4) [\[SWS\\_Crypto\\_00238\]](#page-63-5) [\[SWS\\_Crypto\\_00239\]](#page-15-1) [\[SWS\\_Crypto\\_00240\]](#page-15-2) [\[SWS\\_Crypto\\_00241\]](#page-15-3) [\[SWS\\_Crypto\\_-](#page-33-2) [00242\]](#page-33-2) [\[SWS\\_Crypto\\_00243\]](#page-34-0) [\[SWS\\_Crypto\\_00244\]](#page-34-1) [\[SWS\\_Crypto\\_00245\]](#page-34-2) [\[SWS\\_-](#page-35-1) [Crypto\\_00246\]](#page-35-1) [\[SWS\\_Crypto\\_00247\]](#page-35-2) [\[SWS\\_Crypto\\_00248\]](#page-35-3) [\[SWS\\_Crypto\\_00249\]](#page-35-4) [\[SWS\\_Crypto\\_00250\]](#page-36-3) [\[SWS\\_Crypto\\_00251\]](#page-36-2) [\[SWS\\_Crypto\\_00252\]](#page-53-1) [\[SWS\\_Crypto\\_-](#page-28-0) [00254\]](#page-28-0) [\[SWS\\_Crypto\\_00255\]](#page-32-3) [\[SWS\\_Crypto\\_00256\]](#page-79-2) [\[SWS\\_Crypto\\_00257\]](#page-79-3) [\[SWS\\_-](#page-36-4) [Crypto\\_00258\]](#page-36-4) [\[SWS\\_Crypto\\_00259\]](#page-37-2) [\[SWS\\_Crypto\\_00260\]](#page-37-1) [\[SWS\\_Crypto\\_00261\]](#page-41-1) [\[SWS\\_Crypto\\_91000\]](#page-49-4) [\[SWS\\_Crypto\\_91001\]](#page-50-1) [\[SWS\\_Crypto\\_91003\]](#page-51-4) [\[SWS\\_Crypto\\_-](#page-61-4) [91004\]](#page-61-4) [\[SWS\\_Crypto\\_91006\]](#page-64-3) [\[SWS\\_Crypto\\_91007\]](#page-74-4) [\[SWS\\_Crypto\\_91008\]](#page-75-5) [\[SWS\\_-](#page-76-4) [Crypto\\_91009\]](#page-76-4) [\[SWS\\_Crypto\\_91010\]](#page-77-7) [\[SWS\\_Crypto\\_91012\]](#page-83-7) [\[SWS\\_Crypto\\_91013\]](#page-72-2) [\[SWS\\_Crypto\\_91014\]](#page-62-6) [\[SWS\\_Crypto\\_91015\]](#page-68-5) [\[SWS\\_Crypto\\_91016\]](#page-49-5) [\[SWS\\_Crypto\\_-](#page-84-1) [91017\]](#page-84-1) [\[SWS\\_Crypto\\_91018\]](#page-48-2) [\[SWS\\_Crypto\\_91019\]](#page-65-7) [\[SWS\\_Crypto\\_91020\]](#page-63-6) [\[SWS\\_-](#page-80-2) [Crypto\\_91023\]](#page-80-2) [\[SWS\\_Crypto\\_91024\]](#page-81-2) [\[SWS\\_Crypto\\_91025\]](#page-81-3) [\[SWS\\_Crypto\\_91026\]](#page-82-1)

[SWS\_Crypto\_CONSTR\_00001] [\[SWS\\_Crypto\\_CONSTR\\_00002\]](#page-96-2) [\[SWS\\_Crypto\\_-](#page-96-3)

130 of 130 Document ID 807: AUTOSAR\_CP\_SWS\_CryptoDriver

[\[SWS\\_Crypto\\_91027\]](#page-79-4) [\[SWS\\_Crypto\\_91028\]](#page-83-8)

none

none

none

none

<span id="page-129-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-129-1"></span>**A.2.3 Deleted Specification Items in R23-11**

[CONSTR\\_00003\]](#page-96-3) [\[SWS\\_Crypto\\_CONSTR\\_00004\]](#page-96-4)

<span id="page-129-2"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-129-3"></span>**A.2.5 Changed Constraints in R23-11**

<span id="page-129-4"></span>**A.2.6 Deleted Constraints in R23-11**