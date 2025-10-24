• Add CRYPTO\_E\_KEY\_EMPTY as a return value for CryIf\_RandomSeed API

• Changed pubValueLengthPtr into

• Removed CRYPTO\_E\_QUEUE\_FULL

• Added CRYPTO\_CUSTOM service

to CRYIF\_E\_PARAM\_HANDLE

CryIf\_RandomSeed() are always

• Improve structure of error handling

• Improve flexibility of crypto stack for

• Clarifications on requirements, API and

• Updated CRYPTO\_E\_PARAM\_HANDLE

• Removed return values after reporting

• Minor changes

• Minor changes

Det errors

synchronous

multi core

5

1 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

publicValueLengthPtr

from SWS\_CryIf\_91003

• CryIf\_KeyGenerate() and

configuration parameters

• Add functionality for key status

**Document Title** Specification of Crypto Interface

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 806

4

• Minor changes

published

driver.

• Clarify key ID handling

• Remove secure counter

asynchronous mode

• Initial Release

2 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

• Remove certificate handling

• Cleanup of DET and return errors

• Changed Document Status from Final to

• Align return values of interface functions.

• Support source and destination buffers for crypto operations located in crypto

• Support key management operation in

• minor corrections, clarifications and editorial changes; For details please refer to the ChangeDocumentation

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

3 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-15-0) 16

4 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

[8.1 Imported types](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2 Type definitions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.2.1 Extension to Std\\_ReturnType](#page-16-1) . . . . . . . . . . . . . . . . . . . 17 [8.2.2 CryIf\\_ConfigType](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3 Function definitions](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.1 General API](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.2 Job Processing Interface](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [8.3.2.1 Dispatch Key IDs](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [8.3.3 Job Cancellation Interface](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [8.3.4 Key Management Interface](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [8.3.4.1 Key Setting Interface](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [8.3.4.2 Key Status Interface](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [8.3.4.3 Key Extraction Interface](#page-27-0) . . . . . . . . . . . . . . . . . 28 [8.3.4.4 Key Copying Interface](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [8.3.4.5 Key Generation Interface](#page-34-0) . . . . . . . . . . . . . . . . 35 [8.3.4.6 Key Derivation Interface](#page-37-0) . . . . . . . . . . . . . . . . . 38

[7.1 Multicore](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 Error Classification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.1 Development Errors](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.2 Runtime Errors](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.3 Production Errors](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.4 Extended Production Errors](#page-13-4) . . . . . . . . . . . . . . . . . . . . 14 [7.3 Error detection](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Security Events](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.3.5 Custom Service Interface](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [8.4 Callback notifications](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5 Expected interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.5.1 Mandatory interfaces](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.5.2 Optional interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45

[9 Sequence diagrams](#page-46-0) 47

[10 Configuration specification](#page-47-0) 48

5 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

[10.1 How to read this chapter](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2 Containers and configuration parameters](#page-47-2) . . . . . . . . . . . . . . . . . . 48 [10.2.1 Variants](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.2 CryIf](#page-47-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.3 CryIfGeneral](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.4 CryIfChannel](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.5 CryIfKey](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.3 Published Information](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

<span id="page-5-0"></span>**1 Introduction and functional overview**

upper service layer. An AUTOSAR Layered View can be found in [7.1.](#page-12-2)

Basic Software Module Crypto Interface (CRYIF).

This specification specifies the functionality, API and the configuration of the AUTOSAR

The Crypto Interface module is located between the low level Crypto solutions (Crypto Driver [\[1\]](#page-8-3) and SW-based CDD) and the upper service layer (Crypto Service Manager [\[2\]](#page-8-4)). It represents the interface to the services of the Crypto Driver(s) for the

The Crypto Interface module provides a unique interface to manage different Crypto HW and SW solutions like HSM, SHE or SW-based CDD. Thus, multiple underlying internal and external Crypto HW as well as SW solutions can be utilized by the Crypto Service Manager module based on a mapping scheme maintained by Crypto Interface.

6 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

CRYIF Crypto Interface CRYPTO Crypto Driver DET Default Error Tracer HSM Hardware Security Module

HW Hardware

SW Software

*Terms: Description:*

Operation

CDD Complex Device Driver CSM Crypto Service Manager

SHE Security Hardware Extension

Key A Key can be referenced by a job in the Csm.

Key Type A key type consists of references to key elements.

AES encryption.

specific Crypto Driver Object.

Crypto Primitive A crypto primitive is an instance of a configured cryptographic algorithm.

performed. There are three different operations:

corresponding bits of the operation mode argument. Primitive A 'Primitive' is an instance of a configured cryptographic algorithm realized in a Crypto

5

7 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

'algorithmmode' (e.g. ECB, CBC, ...).

and a reference channel.

face module that are not included in the [\[3,](#page-8-5) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the Crypto Inter-

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Crypto Driver Object A Crypto Driver Object is an instance of a crypto module (hardware or software), which is able to perform one or more different crypto operations.

In the Crypto Driver, the key references a specific key type.

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a

Job A 'Job' is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive

The key types are typically pre-configured by the vendor of the Crypto Driver.

It can also be used to configure the behavior of the key management functions. Key elements from different keys have different memory area (both NV and RAM area).

An operation of a crypto primitive declares what part of the crypto primitive shall be

data.

START Operation indicates a new request of a crypto primitive,

UPDATE Operation indicates, that the crypto primitive expect input

FINISH Operation indicates, that after this part all data are fed

calculations.

It is also possible to perform more than one operation at once by concatenating the

Driver Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithm family' (e.g. AES, MD5, RSA, ...), and a

and it shall cancel all previous requests.

completely and the crypto primitive can finalize the

corresponding function. Usually, the caller is informed via a callback function when the job has been finished.

corresponding function. When the function returns, a result

4

Priority The priority of a job defines the importance of it. The higher the priority (as well in value),

Service A 'Service' shall be understood as defined in the TR\_Glossary document: A service is a

8 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

Indicates the kind of job processing.

the more immediate the job will be executed. The priority of a cryptographic job is part of the

Asynchronous The job is not processed immediately when calling a

Synchronous The job is processed immediately when calling a

will be available.

contract between the provider of the capability and the potential clients.

type of operation that has a published specification of interface and behavior, involving a

*Terms: Description:*

Processing

configuration.

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_CP\_SWS\_CryptoDriver

<span id="page-8-4"></span>[2] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_CryptoStack

General], which is also valid for Crypto Interface.

quired specification for Crypto Interface.

<span id="page-8-8"></span>[6] Requirements on Crypto Stack

<span id="page-8-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-8-6"></span>[4] General Specification of Basic Software Modules

<span id="page-8-7"></span>[5] General Requirements on Basic Software Modules

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-8-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-8-3"></span>[1] Specification of Crypto Driver

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-5"></span>[3] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

The Crypto Interface is specifically designed to operate with one or multiple underlying Crypto Drivers. Several Crypto Driver modules covering different HW processing units or cores are represented by just one generic interface as specified in the Crypto Driver

Any software based Crypto Driver shall be implemented as a CDD represented by the

The Crypto Interface can be used for all domain applications when security features

10 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-9-1"></span>**4.1 Limitations**

specification [\[1\]](#page-8-3).

are to be used.

same interface above.

<span id="page-10-0"></span>**5 Dependencies to other modules**

its service requests to the underlying Crypto Drivers.c

be defined within this specification completely.c

source file CryIf.c, that contains the entire CRYIF code.c

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**5.1.1 Code file structure**

**[SWS\_CryIf\_00001] CryIf as an Interface BSW module** dThe Crypto Interface (CRYIF) shall be able to be called by the Crypto Service Manager (CSM), and forward

**[SWS\_CryIf\_00002] Access to the underlying Crypto Drivers** dThe CRYIF shall be able to access the underlying Crypto Drivers to calculate results with their cryptographic services. These results shall be returned back to the CSM by the CRYIF.c

**[SWS\_CryIf\_00003] File Structure is not defined** dThe code file structure shall not

**[SWS\_CryIf\_00004] Only one source file** dThe code file structure shall contain one

11 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-11-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

function to read out the version information of a dedicated module

configuration structure as single

The Crypto Interface shall report detected development errors to the

The CSM module shall distinguish

The Crypto Driver module shall strictly separate error and status

between error types

*Initialization functions*

information

<span id="page-11-6"></span>**[SWS\_BSW\_00050]** Check parameters passed to

<span id="page-11-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-11-4"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-11-9"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-11-10"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-11-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-11-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-11-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-11-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-11-2"></span>**[SRS\_CryptoStack\_-**

**00086]**

**00095]**

**00034]**

have parameters

implementation

Default Error Tracer

The following tables reference the requirements specified in [\[5\]](#page-8-7) as well as [\[6\]](#page-8-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_CryIf\\_91000\]](#page-17-3)

[\[SWS\\_CryIf\\_91000\]](#page-17-3)

[\[SWS\\_CryIf\\_91013\]](#page-42-1)

[\[SWS\\_CryIf\\_91013\]](#page-42-1)

[\[SWS\\_CryIf\\_91001\]](#page-18-1)

[\[SWS\\_CryIf\\_91000\]](#page-17-3)

[\[SWS\\_CryIf\\_00009\]](#page-13-5)

[\[SWS\\_CryIf\\_91020\]](#page-16-2)

[\[SWS\\_CryIf\\_91019\]](#page-17-4)

**Table 6.1: Requirements Tracing**

12 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

[\[SWS\\_CryIf\\_00014\]](#page-18-2) [\[SWS\\_CryIf\\_00017\]](#page-18-3) [\[SWS\\_CryIf\\_00027\]](#page-19-0) [\[SWS\\_CryIf\\_00028\]](#page-20-1) [\[SWS\\_CryIf\\_00029\]](#page-20-2) [\[SWS\\_CryIf\\_00049\]](#page-23-2) [\[SWS\\_CryIf\\_00050\]](#page-23-3) [\[SWS\\_CryIf\\_00052\]](#page-24-0) [\[SWS\\_CryIf\\_00053\]](#page-24-1) [\[SWS\\_CryIf\\_00056\]](#page-24-2) [\[SWS\\_CryIf\\_00057\]](#page-25-0) [\[SWS\\_CryIf\\_00059\]](#page-27-1) [\[SWS\\_CryIf\\_00060\]](#page-28-0) [\[SWS\\_CryIf\\_00062\]](#page-28-1) [\[SWS\\_CryIf\\_00063\]](#page-28-2) [\[SWS\\_CryIf\\_00064\]](#page-28-3) [\[SWS\\_CryIf\\_00068\]](#page-35-0) [\[SWS\\_CryIf\\_00069\]](#page-35-1) [\[SWS\\_CryIf\\_00070\]](#page-35-2) [\[SWS\\_CryIf\\_00071\]](#page-35-3) [\[SWS\\_CryIf\\_00073\]](#page-36-0) [\[SWS\\_CryIf\\_00074\]](#page-36-1) [\[SWS\\_CryIf\\_00076\]](#page-37-1) [\[SWS\\_CryIf\\_00077\]](#page-37-2) [\[SWS\\_CryIf\\_00082\]](#page-39-0) [\[SWS\\_CryIf\\_00083\]](#page-39-1) [\[SWS\\_CryIf\\_00084\]](#page-39-2) [\[SWS\\_CryIf\\_00085\]](#page-39-3) [\[SWS\\_CryIf\\_00086\]](#page-39-4) [\[SWS\\_CryIf\\_00090\]](#page-40-0) [\[SWS\\_CryIf\\_00091\]](#page-40-1) [\[SWS\\_CryIf\\_00092\]](#page-41-1) [\[SWS\\_CryIf\\_00094\]](#page-41-2) [\[SWS\\_CryIf\\_00107\]](#page-43-2) [\[SWS\\_CryIf\\_00108\]](#page-43-3) [\[SWS\\_CryIf\\_00110\]](#page-29-1) [\[SWS\\_CryIf\\_00111\]](#page-30-0) [\[SWS\\_CryIf\\_00112\]](#page-30-1) [\[SWS\\_CryIf\\_00113\]](#page-30-2) [\[SWS\\_CryIf\\_00115\]](#page-30-3) [\[SWS\\_CryIf\\_00116\]](#page-33-0) [\[SWS\\_CryIf\\_00117\]](#page-33-1) [\[SWS\\_CryIf\\_00118\]](#page-33-2) [\[SWS\\_CryIf\\_00119\]](#page-33-3) [\[SWS\\_CryIf\\_00121\]](#page-34-1) [\[SWS\\_CryIf\\_00122\]](#page-38-0) [\[SWS\\_CryIf\\_00129\]](#page-22-0) [\[SWS\\_CryIf\\_00130\]](#page-22-1) [\[SWS\\_CryIf\\_00131\]](#page-22-2) [\[SWS\\_CryIf\\_00139\]](#page-32-0)

<span id="page-12-0"></span>**7 Functional specification**

process multiple crypto tasks at the same time.

<span id="page-12-1"></span>**7.1 Multicore**

The Crypto Interface is located between the Crypto Service Manager and the underlying crypto drivers and is the unique interface to access cryptographic operations for all upper layers (BSW). The Crypto Interface is also the only user of the crypto drivers and provides a unique interface to manage different crypto hardware and software solutions. The Abstraction Layer encapsulates different mechanisms of hardware and software access, so the Crypto Interface implementation is independent from the un-

Also it ensures the concurrent access to crypto services to enable the possibility to

<span id="page-12-2"></span>**Figure 7.1: AUTOSAR Layered View with Crypto-Interface)**

In a setup with a distributed CSM and Crypto drivers assigned to different partitions, the CryIf APIs will be used in different partitions. Nevertheless, CryIf shall stay a pure forwarding component and not care about execution contexts anyway, means it simply

**[SWS\_CryIf\_00144] API Calling from any partition** dThe CryIf module shall apply

**[SWS\_CryIf\_00145] Context of call forwarding** dThe CryIf module shall forward a

13 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

appropriate mechanisms to allow calls of its APIs from any partition.c

forwards a request in the context of the original caller.

call in the context of the original caller.c

derlying Crypto Drivers which can be realized in hardware or software.

<span id="page-13-0"></span>**7.2 Error Classification**

the respective subsections below.

API request called before initialisation of CRYIF

API request called with invalid parameter (null

API request called with invalid parameter (out of

API request called with invalid parameter (invalid

Source key element size does not match the

target key elements size.

<span id="page-13-2"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-13-3"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-13-4"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_CryptoStack\\_00086](#page-11-1)

<span id="page-13-1"></span>**7.2.1 Development Errors**

BSW modules.

d

module.

pointer).

range).

value).

c

Section "Error Handling" of the document [\[4\]](#page-8-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-13-5"></span>**[SWS\_CryIf\_00009] Definiton of development errors in module CryIf**

*Type of error Related error code Error value*

14 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

Initialisation of CRYIF module failed. CRYIF\_E\_INIT\_FAILED 0x01

<span id="page-13-9"></span>CRYIF\_E\_UNINIT 0x00

<span id="page-13-8"></span><span id="page-13-7"></span>CRYIF\_E\_PARAM\_POINTER 0x02

<span id="page-13-6"></span>CRYIF\_E\_PARAM\_HANDLE 0x03

<span id="page-13-10"></span>CRYIF\_E\_PARAM\_VALUE 0x04

<span id="page-13-11"></span>CRYIF\_E\_KEY\_SIZE\_MISMATCH 0x05

This chapter describes general error detection that applies to more than one specific

**[SWS\_CryIf\_00141] cryIfKeyId and targetCryIfKeyId paramters of jobPrimitiveInputOutput: Report CRYIF\_E\_PARAM\_HANDLE error** dIf the parameter job->jobPrimitiveInfo->primitiveInfo->service is either set to CRYPTO\_KEYSETVALID, CRYPTO\_KEYSETINVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE, CRYPTO\_KEYDERIVE, CRYPTO\_KEYEXCHANGECALCPUBVAL, CRYPTO\_KEYEXCHANGECALCSECRET or CRYPTO\_CUSTOM, the parameters job->jobPrimitiveInputOutput->cryIfKeyId and, if applicable, job- >jobPrimitiveInputOutput->targetCryIfKeyId shall be checked if it is in valid range.

If keys are out of range it shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to DET in develop-

**[SWS\_CryIf\_00143] cryIfKeyId paramter of jobPrimitiveInfo: Report CRYIF\_E\_PARAM\_HANDLE error** dIf a job is called and the parameter job->jobPrimitiveInfo->primitiveInfo->service is either set to CRYPTO\_MACGENERATE, CRYPTO\_MACVERIFY, CRYPTO\_ENCRYPT, CRYPTO\_DECRYPT, CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT, CRYPTO\_RANDOMGENERATE, CRYPTO\_SIGNATUREGENERATE, CRYPTO\_SIGNATUREVERIFY or CRYPTO\_CUSTOM, the parameter job-

If keys are out of range it shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to DET in develop-

15 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

>jobPrimitiveInfo->cryIfKeyId shall be checked if it is in valid range.

<span id="page-14-0"></span>**7.3 Error detection**

ment mode, otherwise return E\_NOT\_OK.c

ment mode, otherwise return E\_NOT\_OK.c

The module does not report security events.

<span id="page-14-1"></span>**7.4 Security Events**

functions.

<span id="page-15-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

from the CSM module (see [SWS\_Csm\_01022]).

**[SWS\_CryIf\_91023] Definition of imported datatypes of module CryIf** d

Crypto\_GeneralTypes.h Crypto\_JobStateType Crypto\_GeneralTypes.h Crypto\_JobType

Rte\_Csm\_Type.h Crypto\_ResultType

Std\_Types.h Std\_VersionInfoType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

It should be noted, that the Crypto Stack API uses the key element index definition

16 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

Crypto\_GeneralTypes.h Crypto\_PrimitiveInfoType Crypto\_GeneralTypes.h Crypto\_ProcessingType Crypto\_GeneralTypes.h Crypto\_ServiceInfoType Rte\_Csm\_Type.h Crypto\_KeyStatusType Rte\_Csm\_Type.h Crypto\_OperationModeType

Crypto\_GeneralTypes.h Crypto\_AlgorithmFamilyType Crypto\_GeneralTypes.h Crypto\_AlgorithmInfoType Crypto\_GeneralTypes.h Crypto\_AlgorithmModeType Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInfoType

Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInputOutputType Crypto\_GeneralTypes.h Crypto\_JobRedirectionInfoType

<span id="page-15-1"></span>**8.1 Imported types**

Csm

c

<span id="page-16-0"></span>**8.2 Type definitions**

d

*Range*

<span id="page-16-1"></span>**8.2.1 Extension to Std\_ReturnType**

*Upstream requirements:* [SRS\\_CryptoStack\\_00095](#page-11-2)

<span id="page-16-11"></span>EXHAUSTED

<span id="page-16-8"></span>FAIL

<span id="page-16-9"></span>FAIL

VALID

<span id="page-16-3"></span>AVAILABLE

MISMATCH

<span id="page-16-12"></span>ERROR

nection or parameters are wrong).

use a key that has not been initialized".)

*Available via* Crypto\_GeneralTypes.h

*Description* –

c

Notes:

<span id="page-16-10"></span>CRYPTO\_E\_JOB\_ CANCELED

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_READ\_

CRYPTO\_E\_KEY\_WRITE\_

CRYPTO\_E\_KEY\_NOT\_

<span id="page-16-6"></span>CRYPTO\_E\_KEY\_NOT\_

<span id="page-16-7"></span>CRYPTO\_E\_KEY\_SIZE\_

CRYPTO\_E\_CUSTOM\_

<span id="page-16-2"></span>**[SWS\_CryIf\_91020] Definition of Std\_ReturnType-extension for module CryIf**

CRYPTO\_E\_BUSY 0x02 The service request failed

CRYPTO\_E\_KEY\_EMPTY 0x0D The service request failed

• [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-16-3) is meant to indicate that the key has been programmed before but cannot be accessed at the moment (for instance it is temporarily not accessible, e.g. when the key is disabled due to debugger con-

• [CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4) is meant to indicate that the referred key content has not been written so far and has no default value (For example, in SHE 1.1, the error code ERC\_KEY\_EMPTY would be returned then, "if the application attempts to

17 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-16-5"></span>0x04 The service request failed

0x06 The service request failed

0x07 The service request failed

0x08 The service request failed

0x09 The service request failed

0x0A The service request failed

<span id="page-16-4"></span>0x0C The service request failed

0x0E Custom processing failed.

match.

canceled.

key element.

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

<span id="page-17-0"></span>**8.2.2 CryIf\_ConfigType**

*Name* CryIf\_ConfigType

<span id="page-17-1"></span>**8.3 Function definitions**

*Service Name* CryIf\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CryIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CryIf\_Init (

<span id="page-17-6"></span>)

*Description* Initializes the CRYIF module.

*Upstream requirements:* [SWS\\_BSW\\_00050](#page-11-6)

*Kind* Structure

*Available via* CryIf.h

<span id="page-17-2"></span>**8.3.1 General API**

*Elements*

c

d

c

**[SWS\_CryIf\_91118] Definition of datatype CryIf\_ConfigType** d

*Comment* The content of the configuration data structure is implementation

specific.

<span id="page-17-5"></span>implementation specific *Type* –

<span id="page-17-3"></span>**[SWS\_CryIf\_91000] Definition of API function CryIf\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-11-3) [SRS\\_BSW\\_00358,](#page-11-4) [SRS\\_BSW\\_00414](#page-11-5)

<span id="page-17-7"></span>[const CryIf\\_ConfigType\\*](#page-17-5) configPtr

*Parameters (in)* configPtr Pointer to a selected configuration structure

dThe Configuration pointer [configPtr](#page-17-6) shall always have a null pointer value.c

18 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-17-4"></span>**[SWS\_CryIf\_91019] Configuration Pointer is always null**

*Description* Configuration data structure of CryIf module

The Configuration pointer [configPtr](#page-17-6) is currently not used and shall therefore be set

dIf the initialization of the CRYIF module fails, the CRYIF shall report [CRYIF\\_E\\_-](#page-13-7)

**[SWS\_CryIf\_00015] Module Initialization Process** dThe service [CryIf\\_Init](#page-17-7) shall initialize the global variables and data structures of the CRYIF including flags and

<span id="page-18-1"></span>**[SWS\_CryIf\_91001] Definition of API function CryIf\_GetVersionInfo**

<span id="page-18-4"></span>Std\_VersionInfoType\* versioninfo

*Parameters (in)* versioninfo Pointer to where to store the version information of this module.

<span id="page-18-3"></span>**[SWS\_CryIf\_00017] CryIf\_GetVersionInfo API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_GetVersionInfo](#page-18-4) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the DET if the

To unite a single call function and a streaming approach for the crypto services, there is one interface [CryIf\\_ProcessJob](#page-19-1). Its job parameter [job](#page-19-2) contains a Crypto\_-

19 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-18-2"></span>**[SWS\_CryIf\_00014] Report CRYIF\_E\_INIT\_FAILED error**

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-11-8)

*Syntax* void CryIf\_GetVersionInfo (

<span id="page-18-5"></span>)

*Return value* void –

**CRYIF\_E\_PARAM\_POINTER error**

<span id="page-18-0"></span>**8.3.2 Job Processing Interface**

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

parameter [versioninfo](#page-18-5) is a null pointer.c

*Description* Returns the version information of this module.

*Service Name* CryIf\_GetVersionInfo

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

to null pointer value.

buffers.c

d

c

[INIT\\_FAILED](#page-13-7) to the DET.c

OperationModeType flag field (job->jobPrimitiveInputOutput.mode), which can be set as "START", "UPDATE", "FINISH" or combination of them. It declares explicitly what operation shall be performed. These operation modes can be mixed, and execute

To process a crypto service with a single call with Crypto\_ProcessJob the operation

mode is a disjunction of the 3 modes "START|UPDATE|FINISH".

<span id="page-19-1"></span>uint32 channelId, Crypto\_JobType\* job

*Return value* Std\_ReturnType E\_OK: Request successful

*Syntax* Std\_ReturnType CryIf\_ProcessJob (

<span id="page-19-2"></span>)

*Sync/Async* Depends on configuration

**[SWS\_CryIf\_91003] Definition of API function CryIf\_ProcessJob** d

*Parameters (in)* channelId Holds the identifier of the crypto channel.

*Parameters (inout)* job Pointer to the configuration of the job. Contains structures with

user and primitive relevant information.

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypro Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-16-6): Request failed, the key is not valid [CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-16-7): Request failed, a key

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-16-8): The service request failed,

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-16-9): The service request failed

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-16-3): The service request failed

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-16-10): The service request failed because

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

[CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-16-12): Remote processing failed

because key element extraction is not allowed

E\_NOT\_OK: Request failed

element has the wrong size

because the writing access failed

because the key is not available

source key element

*Description* This interface dispatches the received jobs to the configured crypto driver object.

<span id="page-19-0"></span>**[SWS\_CryIf\_00027] CryIf\_ProcessJob API: Report CRYIF\_E\_UNINIT error**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Pro](#page-19-1)[cessJob](#page-19-1) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not yet initialized.c

20 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

the synchronous Job has been canceled

[CRYPTO\\_E\\_ENTROPY\\_EXHAUSTED](#page-16-11)

multiple operations at once.

*Service Name* CryIf\_ProcessJob

*Service ID [hex]* 0x03

*Parameters (out)* None

*Available via* CryIf.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

c

*Reentrancy* Reentrant

<span id="page-20-1"></span>**[SWS\_CryIf\_00028] CryIf\_ProcessJob API: Report CRYIF\_E\_PARAM\_HANDLE**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Pro](#page-19-1)[cessJob](#page-19-1) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parameter chan-

<span id="page-20-2"></span>**[SWS\_CryIf\_00029] CryIf\_ProcessJob API: Report CRYIF\_E\_PARAM\_POINTER**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Pro](#page-19-1)[cessJob](#page-19-1) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the DET if the parameter job is a

**[SWS\_CryIf\_00044] CryIf\_ProcessJob API: Forward crypto job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_ProcessJob](#page-19-1) shall call Crypto\_<vi>\_<ai>\_ProcessJob for the driver configuration mapped to the service and

**[SWS\_CryIf\_00136] Job precessing redirection** dIf job processing redirection is used for a job, the crypto interface need to adapt the incoming crypto interface key references and key element references to the corresponding key references and key

**[SWS\_CryIf\_00133] Set the jobPrimitiveInputOutput's cryptoKeyId with the key ID of the corresponding crypto driver** dIf the parameter job- >jobPrimitiveInfo->primitiveInfo->service is either set to CRYPTO\_KEYSETVALID, CRYPTO\_KEYSETINVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE, CRYPTO\_KEYDERIVE, CRYPTO\_KEYEXCHANGECALCPUBVAL, CRYPTO\_KEYEXCHANGECALCSECRET or CRYPTO\_CUSTOM, the parameters job->jobPrimitiveInputOutput->cryIfKeyId and, if applicable, job- >jobPrimitiveInputOutput->targetCryIfKeyId have to be checked if it is in a valid

If so, CryIf shall set job->cryptoKeyId with the key ID of the crypto driver that corresponds to job->jobPrimitiveInputOutput->cryIfKeyId, and, if applicable, job- >targetCryptoKeyId with the key ID of the crypto driver that corresponds to job-

21 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

element references of the respective values of the crypto driver.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

**error**

**error**

null pointer.c

nelId is out or range.c

pass on the return value.c

<span id="page-20-0"></span>**8.3.2.1 Dispatch Key IDs**

>jobPrimitiveInputOutput->targetCryIfKeyId..c

range.

**[SWS\_CryIf\_00134] Job cryIfKeyId must be in range** dIf the parameter job- >jobPrimitiveInfo->primitiveInfo->service is either set to CRYPTO\_KEYSETVALID, CRYPTO\_KEYSETINVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE, CRYPTO\_KEYDERIVE, CRYPTO\_KEYEXCHANGECALCPUBVAL, CRYPTO\_KEYEXCHANGECALCSECRET or CRYPTO\_CUSTOM, the parameter job->cryIfKeyId must be in range; else the function [CryIf\\_ProcessJob](#page-19-1) shall

**[SWS\_CryIf\_00135] Job cryIfTargetKeyId must be in range** dIf the parameter job- >jobPrimitiveInfo->primitiveInfo->service is set to CRYPTO\_KEYDERIVE, the parameter job->cryIfTargetKeyId must be in range; else the function [CryIf\\_ProcessJob](#page-19-1)

**[SWS\_CryIf\_00142] Set the jobPrimitiveInfo's cryptoKeyId with the key ID of the corresponding crypto driver** dIf a job is called and the parameter job->jobPrimitiveInfo->primitiveInfo->service is either set to CRYPTO\_MACGENERATE, CRYPTO\_MACVERIFY, CRYPTO\_ENCRYPT, CRYPTO\_DECRYPT, CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT, CRYPTO\_RANDOMGENERATE, CRYPTO\_SIGNATUREGENERATE or CRYPTO\_SIGNATUREVERIFY, the parameter job->jobPrimitiveInfo->cryIfKeyId

If so, CryIf shall set job->cryptoKeyId with the key ID of the crypto driver that corre-

**[SWS\_CryIf\_91014] Definition of API function CryIf\_CancelJob** d

*Parameters (in)* channelId Holds the identifier of the crypto channel.

*Return value* Std\_ReturnType E\_OK: Request successful, job has been removed

*Parameters (inout)* job Pointer to the configuration of the job. Contains structures with

5

22 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

user and primitive relevant information.

[CRYPTO\\_E\\_JOB\\_CANCELED](#page-16-10)

E\_NOT\_OK: Request failed, job couldn't be removed

report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to DET.c

shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to DET.c

have to be checked if it is in a valid range.

<span id="page-21-0"></span>**8.3.3 Job Cancellation Interface**

*Service Name* CryIf\_CancelJob

*Service ID [hex]* 0x0e

*Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

sponds to job->jobPrimitiveInfo->cryIfKeyId.c

*Syntax* Std\_ReturnType CryIf\_CancelJob (

<span id="page-21-3"></span><span id="page-21-2"></span>)

<span id="page-21-1"></span>uint32 channelId, Crypto\_JobType\* job

4 *Description* This interface dispatches the job cancellation function to the configured crypto driver object.

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Can](#page-21-1)[celJob](#page-21-1) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not yet initialized.c

<span id="page-22-1"></span>**[SWS\_CryIf\_00130] CryIf\_CancelJob API: Report CRYIF\_E\_PARAM\_HANDLE er-**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Can](#page-21-1)[celJob](#page-21-1) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parameter [chan-](#page-21-2)

<span id="page-22-2"></span>**[SWS\_CryIf\_00131] CryIf\_CancelJob API: Report CRYIF\_E\_PARAM\_POINTER er-**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Can](#page-21-1)[celJob](#page-21-1) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the DET if the parameter [job](#page-21-3) is a

**[SWS\_CryIf\_00132] CryIf\_CancelJob API: Forward job cancel to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_CancelJob](#page-21-1) shall call Crypto\_<vi>\_<ai>\_CancelJob for the driver configuration mapped to the service and

23 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-22-0"></span>**[SWS\_CryIf\_00129] CryIf\_CancelJob API: Report CRYIF\_E\_UNINIT error**

*Available via* CryIf.h

[nelId](#page-21-2) is out of range.c

pass on the return value.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

c

**ror**

**ror**

null pointer.c

<span id="page-23-0"></span>**8.3.4 Key Management Interface**

*Service Name* CryIf\_KeyElementSet

)

*Syntax* Std\_ReturnType CryIf\_KeyElementSet (

<span id="page-23-4"></span>uint32 cryIfKeyId, uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

*Return value* Std\_ReturnType E\_OK: Request successful

**[SWS\_CryIf\_91004] Definition of API function CryIf\_KeyElementSet** d

<span id="page-23-6"></span><span id="page-23-5"></span>cryIfKeyId Holds the identifier of the key whose key element shall be set. keyElementId Holds the identifier of the key element which shall be set. keyPtr Holds the pointer to the key data which shall be set as key

element.

<span id="page-23-7"></span>keyLength Contains the length of the key element in bytes.

access was denied

key is not available

*Description* This function shall dispatch the set key element function to the configured crypto driver object.

<span id="page-23-2"></span>**[SWS\_CryIf\_00049] CryIf\_KeyElementSet API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyElementSet](#page-23-4) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is

<span id="page-23-3"></span>**[SWS\_CryIf\_00050] CryIf\_KeyElementSet API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyElementSet](#page-23-4) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the pa-

24 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

E\_NOT\_OK: Request failed

size does not match size of provided data

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-16-9):Request failed because write

[CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-16-3): Request failed because the

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-16-7): Request failed, key element

<span id="page-23-1"></span>**8.3.4.1 Key Setting Interface**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

not yet initialized.c

**CRYIF\_E\_PARAM\_POINTER error**

**CRYIF\_E\_PARAM\_HANDLE error**

rameter [cryIfKeyId](#page-23-5) is out of range.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-24-0"></span>**[SWS\_CryIf\_00052] CryIf\_KeyElementSet API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyElementSet](#page-23-4) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the DET if the

<span id="page-24-1"></span>**[SWS\_CryIf\_00053] CryIf\_KeyElementSet API: Report CRYIF\_E\_PARAM\_VALUE**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_-](#page-23-4) [KeyElementSet](#page-23-4) shall report [CRYIF\\_E\\_PARAM\\_VALUE](#page-13-10) to the DET if [keyLength](#page-23-7) is

**[SWS\_CryIf\_00055] CryIf\_KeyElementSet API: Forward key job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_KeyElementSet](#page-23-4) shall call Crypto\_<vi>\_<ai>\_KeyElementSet for the driver configuration mapped to the ser-

*Parameters (in)* cryIfKeyId Holds the identifier of the key whose key elements shall be set to valid.

*Description* This function shall dispatch the set key valid function to the configured crypto driver object.

<span id="page-24-2"></span>**[SWS\_CryIf\_00056] CryIf\_KeySetValid API: Report CRYIF\_E\_UNINIT error**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeySetValid](#page-24-3) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not

25 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypro Driver Object is busy

**[SWS\_CryIf\_91005] Definition of API function CryIf\_KeySetValid** d

**CRYIF\_E\_PARAM\_POINTER error**

parameter [keyPtr](#page-23-6) is a null pointer.c

vice and pass on the return value.c

*Service Name* CryIf\_KeySetValid

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

c

yet initialized.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-24-4"></span>)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Syntax* Std\_ReturnType CryIf\_KeySetValid (

<span id="page-24-3"></span>uint32 cryIfKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

**error**

zero.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

<span id="page-25-0"></span>**[SWS\_CryIf\_00057] CryIf\_KeySetValid API: Report CRYIF\_E\_PARAM\_HANDLE**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeySetValid](#page-24-3) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the pa-

**[SWS\_CryIf\_00058] CryIf\_KeySetValid API: Forward key job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_KeySetValid](#page-24-3) shall call Crypto\_<vi>\_<ai>\_KeySetValid for the driver configuration mapped to the service and

*Parameters (in)* cryIfKeyId Holds the identifier of the key for which the status shall be set to invalid.

**[SWS\_CryIf\_00150] CryIf\_KeySetInvalid API: Report CRYIF\_E\_UNINIT error** dIf development error detection for the CryIf module is enabled, the function [CryIf\\_-](#page-25-1) [KeySetInvalid](#page-25-1) shall report the error [CRYIF\\_E\\_UNINIT](#page-13-9) if the module is not yet ini-

**[SWS\_CryIf\_00151] CryIf\_KeySetInvalid API: Report CRYIF\_E\_PARAM\_HANDLE error** dIf development error detection for the CryIf module is enabled, the function [CryIf\\_KeySetInvalid](#page-25-1) shall report the error [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) if the pa-

**[SWS\_CryIf\_00152] CryIf\_KeySetInvalid API: Forward key job to the mapped driver** dIf no errors are detected by CryIf, the service [CryIf\\_KeySetInvalid](#page-25-1) shall

26 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

E\_NOT\_OK: Request failed

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypro Driver Object is busy

**[SWS\_CryIf\_91021] Definition of API function CryIf\_KeySetInvalid** d

*Syntax* Std\_ReturnType CryIf\_KeySetInvalid ( uint32 cryIfKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Sets invalid for the status of the key identified by cryIfKeyId.

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

rameter [cryIfKeyId](#page-24-4) is out of range.c

*Service Name* CryIf\_KeySetInvalid

<span id="page-25-2"></span><span id="page-25-1"></span>)

pass on the return value.c

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

rameter [cryIfKeyId](#page-25-2) is out of range.c

c

tialized.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**error**

call Crypto\_<vi>\_<ai>\_KeySetInvalid for the driver configuration mapped to the service

**[SWS\_CryIf\_91012] Definition of API function CryIf\_KeyGetStatus** d

Crypto\_KeyStatusType\* keyStatusPtr

*Parameters (in)* cryIfKeyId Holds the identifier of the key for which the key state shall be returned.

*Parameters (out)* keyStatusPtr Contains the pointer to the data where the status of the key shall be stored.

**[SWS\_CryIf\_00146] CryIf\_KeyGetStatus API: Report CRYIF\_E\_UNINIT error** dIf development error detection for the CryIf module is enabled, the function [CryIf\\_-](#page-26-1) [KeyGetStatus](#page-26-1) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not yet

**[SWS\_CryIf\_00147] CryIf\_KeyGetStatus API: Report CRYIF\_E\_PARAM\_HANDLE error** dIf development error detection for the CryIf module is enabled, the function [CryIf\\_KeyGetStatus](#page-26-1) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the pa-

**[SWS\_CryIf\_00148] CryIf\_KeyGetStatus API: Report CRYIF\_E\_PARAM\_POINTER error** dIf development error detection for the CryIf module is enabled, the function [CryIf\\_KeyGetStatus](#page-26-1) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the DET if the pa-

**[SWS\_CryIf\_00149] CryIf\_KeyGetStatus API: Forward key job to the mapped driver** dIf no errors are detected by CryIf, the service [CryIf\\_KeyGetStatus](#page-26-1) shall

27 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-26-3"></span>E\_NOT\_OK: Request failed

and pass on the return value.c

<span id="page-26-0"></span>**8.3.4.2 Key Status Interface**

*Service Name* CryIf\_KeyGetStatus

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Available via* CryIf.h

rameter [cryIfKeyId](#page-26-2) is out of range.c

rameter [keyStatusPtr](#page-26-3) is a null pointer.c

c

initialized.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-26-2"></span>)

*Syntax* Std\_ReturnType CryIf\_KeyGetStatus (

<span id="page-26-1"></span>uint32 cryIfKeyId,

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* Returns the key state of the key identified by cryIfKeyId.

call Crypto\_<vi>\_<ai>\_KeyGetStatus for the driver configuration mapped to the ser-

<span id="page-27-3"></span>cryIfKeyId Holds the identifier of the key whose key element shall be

E\_NOT\_OK: Request failed

access was denied

source key element

*Description* This function shall dispatch the get key element function to the configured crypto driver object.

<span id="page-27-1"></span>**[SWS\_CryIf\_00059] CryIf\_KeyElementGet API: Report CRYIF\_E\_UNINIT error**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyElementGet](#page-27-2) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is

28 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-27-5"></span>keyElementId Holds the identifier of the key element which shall be returned.

<span id="page-27-4"></span>data that has been stored shall be stored.

requested key element is not available

information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount of

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-16-3): Request failed, the

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-16-8): Request failed because read

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

returned.

*Parameters (inout)* resultLengthPtr Holds a pointer to a memory location in which the length

*Parameters (out)* resultPtr Holds the pointer of the buffer for the returned key element

**[SWS\_CryIf\_91006] Definition of API function CryIf\_KeyElementGet** d

vice and pass on the return valuec

<span id="page-27-0"></span>**8.3.4.3 Key Extraction Interface**

*Service Name* CryIf\_KeyElementGet

*Service ID [hex]* 0x06

*Available via* CryIf.h

not yet initialized.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType CryIf\_KeyElementGet (

<span id="page-27-2"></span>uint32 cryIfKeyId, uint32 keyElementId, uint8\* resultPtr, uint32\* resultLengthPtr

*Return value* Std\_ReturnType E\_OK: Request successful

<span id="page-28-0"></span>**[SWS\_CryIf\_00060] CryIf\_KeyElementGet API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyElementGet](#page-27-2) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the pa-

<span id="page-28-1"></span>**[SWS\_CryIf\_00062] CryIf\_KeyElementGet API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyElementGet](#page-27-2) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the DET if the

<span id="page-28-2"></span>**[SWS\_CryIf\_00063] CryIf\_KeyElementGet API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyElementGet](#page-27-2) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the DET if the

<span id="page-28-3"></span>**[SWS\_CryIf\_00064] CryIf\_KeyElementGet API: Report CRYIF\_E\_PARAM\_VALUE**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyElementGet](#page-27-2) shall report [CRYIF\\_E\\_PARAM\\_VALUE](#page-13-10) to the DET if the

**[SWS\_CryIf\_00065] CryIf\_KeyElementGet API: Forward key job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_KeyElementGet](#page-27-2) shall call Crypto\_<vi>\_<ai>\_KeyElementGet for the driver configuration mapped to the ser-

29 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**CRYIF\_E\_PARAM\_HANDLE error**

rameter [cryIfKeyId](#page-27-3) is out of range.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

**CRYIF\_E\_PARAM\_POINTER error for resultPtr** *Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

**CRYIF\_E\_PARAM\_POINTER error for resultLengthPtr**

parameter [resultPtr](#page-27-4) is a null pointer.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

vice and pass on the return value.c

value, which is pointed by [resultLengthPtr](#page-27-5), is zero.c

**error**

parameter [resultLengthPtr](#page-27-5) is a null pointer.c

<span id="page-29-0"></span>**8.3.4.4 Key Copying Interface**

*Service Name* CryIf\_KeyElementCopy

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

c

initialized.c

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-29-2"></span>)

*Reentrancy* Reentrant, but not for the same cryIfKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Description* This function shall copy a key elements from one key to a target key.

*Syntax* Std\_ReturnType CryIf\_KeyElementCopy ( uint32 cryIfKeyId, uint32 keyElementId, uint32 targetCryIfKeyId, uint32 targetKeyElementId

**[SWS\_CryIf\_91015] Definition of API function CryIf\_KeyElementCopy** d

<span id="page-29-3"></span>cryIfKeyId Holds the identifier of the key whose key element shall be the

targetCryIfKeyId Holds the identifier of the key whose key element shall be the

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

E\_NOT\_OK: Request failed

extract key element

write key element

source key element

<span id="page-29-1"></span>**[SWS\_CryIf\_00110] CryIf\_KeyElementCopy API: Report CRYIF\_E\_UNINIT error**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_-](#page-29-2) [KeyElementCopy](#page-29-2) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not yet

30 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

sizes are not compatible

requested key element is not available

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-16-3): Request failed, the

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-16-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-16-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-16-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

keyElementId Holds the identifier of the key element which shall be the source

source element.

<span id="page-29-4"></span>for the copy operation.

destination element.

<span id="page-30-0"></span>**[SWS\_CryIf\_00111] CryIf\_KeyElementCopy API: Report**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_-](#page-29-2) [KeyElementCopy](#page-29-2) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parameter

<span id="page-30-1"></span>**[SWS\_CryIf\_00112] CryIf\_KeyElementCopy API: Report**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_-](#page-29-2) [KeyElementCopy](#page-29-2) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parameter

<span id="page-30-2"></span>**[SWS\_CryIf\_00113] CryIf\_KeyElementCopy API: Forward key job to the mapped driver in case of cryIfKeyId and targetCryIfKeyId are located in the same Crypto**

dIf no errors are detected by CRYIF and the cryIfKeyId and targetCryIfKeyId are located in the same Crypto Driver, the service [CryIf\\_KeyElementCopy](#page-29-2) shall call Crypto\_<vi>\_<ai>\_KeyElementCopy for the driver configuration mapped to the service

**[SWS\_CryIf\_00114] CryIf\_KeyElementCopy API: Forward key job to the mapped driver in case of cryIfKeyId and targetCryIfKeyId are located in the different Crypto Driver** dIf no errors are detected by CRYIF and the cryIfKeyId and targetCryIfKeyId are located in different Crypto Drivers, the service [CryIf\\_-](#page-29-2) [KeyElementCopy](#page-29-2) shall copy the provided key element by getting the element with Crypto\_<vi>\_<ai>\_KeyElementGet and setting the target key element via

<span id="page-30-3"></span>**[SWS\_CryIf\_00115] CryIf\_KeyElementCopy API: Report**

dIf development error detection for the CRYIF is enabled: If requested key element of [cryIfKeyId](#page-29-3) is available in [targetCryIfKeyId](#page-29-4), and if the source element size does not match the target key elements size, [CryIf\\_KeyElementCopy](#page-29-2) shall report

31 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**CRYIF\_E\_PARAM\_HANDLE error for cryIfKeyId parameter**

**CRYIF\_E\_PARAM\_HANDLE error for targetCryIfKeyId parameter**

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

[targetCryIfKeyId](#page-29-4) is out of range.c

and pass on the return value.c

Crypto\_<vi>\_<ai>\_KeyElementSet.c

**CRYIF\_E\_KEY\_SIZE\_MISMATCH error**

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

[CRYIF\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-13-11) to the DET.c

**Driver**

[cryIfKeyId](#page-29-3) is out of range.c

**[SWS\_CryIf\_91018] Definition of API function CryIf\_KeyElementCopyPartial** d

<span id="page-31-1"></span>cryIfKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

keyElementSourceOffset This is the offset of the source key element indicating the start index of the copy operation. keyElementTargetOffset This is the offset of the target key element indicating the start index of the copy operation. keyElementCopyLength Specifies the number of bytes that shall be copied.

targetCryIfKeyId Holds the identifier of the key whose key element shall be the

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

E\_NOT\_OK: Request failed

extract key element

write key element

source key element

*Description* Copies a key element to another key element. The keyElementOffsets and keyElementCopy

**[SWS\_CryIf\_00137] CryIf\_KeyElementCopyPartial API: Report CRYIF\_E\_UNINIT error** dIf the Crypto Interface is not yet initialized and if development error detection for the Crypto Interface is enabled, the function [CryIf\\_KeyElementCopyPartial](#page-31-0) shall

**[SWS\_CryIf\_00138] CryIf\_KeyElementCopyPartial API: Report CRYIF\_E\_PARAM\_HANDLE error** dIf [cryIfKeyId](#page-31-1) or [targetCryIfKeyId](#page-31-2) is

32 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

sizes are not compatible

Length allows to copy just parts of the source key element into the destination key element.

requested key element is not available

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-16-3): Request failed, the

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-16-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-16-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-16-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

source element.

for the copy operation.

<span id="page-31-2"></span>destination element.

*Service Name* CryIf\_KeyElementCopyPartial

)

*Reentrancy* Reentrant but not for the same cryIfKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET.c

c

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CryIf\_KeyElementCopyPartial ( uint32 cryIfKeyId, uint32 keyElementId,

> <span id="page-31-0"></span>uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength, uint32 targetCryIfKeyId, uint32 targetKeyElementId

out of range and if development error detection for the Crypto Interface is enabled, the function [CryIf\\_KeyElementCopyPartial](#page-31-0) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6)

<span id="page-32-0"></span>**[SWS\_CryIf\_00139] CryIf\_KeyElementCopyPartial API: Forward key job to the mapped driver in case of cryIfKeyId and targetCryIfKeyId are located in the same**

dIf no errors are detected by CRYIF and the [cryIfKeyId](#page-31-1) and [targetCryIfKeyId](#page-31-2) are located in the same Crypto Driver, the service [CryIf\\_KeyElementCopyPar](#page-31-0)[tial](#page-31-0) shall call Crypto\_<vi>\_<ai>\_KeyElementCopyPartial for the driver configuration

**[SWS\_CryIf\_00140] CryIf\_KeyElementCopyPartial API: Forward key job to the mapped driver in case of cryIfKeyId and targetCryIfKeyId are located in the different Crypto Driver** dIf no errors are detected by CRYIF and the [cryIfKeyId](#page-31-1) and [targetCryIfKeyId](#page-31-2) are located in different Crypto Drivers, the service [CryIf\\_-](#page-31-0) [KeyElementCopyPartial](#page-31-0) shall copy the provided key element by getting the element with Crypto\_<vi>\_<ai>\_KeyElementGet, copy the partial data to its destination

<span id="page-32-2"></span>cryIfKeyId Holds the identifier of the key whose key element shall be the

targetCryIfKeyId Holds the identifier of the key whose key element shall be the

<span id="page-32-3"></span>source element.

5

33 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

destination element.

and setting the target key element via Crypto\_<vi>\_<ai>\_KeyElementSet.c

**[SWS\_CryIf\_91016] Definition of API function CryIf\_KeyCopy** d

<span id="page-32-1"></span>uint32 cryIfKeyId, uint32 targetCryIfKeyId

to the DET.c

**Crypto Driver**

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Service Name* CryIf\_KeyCopy

*Sync/Async* Synchronous

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Syntax* Std\_ReturnType CryIf\_KeyCopy (

*Reentrancy* Reentrant but not for the same cryIfKeyId

)

mapped to the service and pass on the return value.c

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_NOT\\_AVAILABLE](#page-16-3): Request failed, the

[CRYPTO\\_E\\_KEY\\_READ\\_FAIL](#page-16-8): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_WRITE\\_FAIL](#page-16-9): Request failed, not allowed to

[CRYPTO\\_E\\_KEY\\_SIZE\\_MISMATCH](#page-16-7): Request failed, key element

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

4

E\_NOT\_OK: Request failed

extract key element

write key element

source key element

sizes are not compatible

requested key element is not available

*Return value* Std\_ReturnType E\_OK: Request successful

*Available via* CryIf.h

**for cryIfKeyId parameter**

**for targetCryIfKeyId parameter**

[IfKeyId](#page-32-3) is out of range.c

pass on the return value.c

is out of range.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

c

*Description* This function shall copy all key elements from the source key to a target key.

<span id="page-33-0"></span>**[SWS\_CryIf\_00116] CryIf\_KeyCopy API: Report CRYIF\_E\_UNINIT error**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Key-](#page-32-1)[Copy](#page-32-1) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not yet initialized.c

<span id="page-33-1"></span>**[SWS\_CryIf\_00117] CryIf\_KeyCopy API: Report CRYIF\_E\_PARAM\_HANDLE error**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Key-](#page-32-1)[Copy](#page-32-1) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parameter [cryIfKeyId](#page-32-2)

<span id="page-33-2"></span>**[SWS\_CryIf\_00118] CryIf\_KeyCopy API: Report CRYIF\_E\_PARAM\_HANDLE error**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Key-](#page-32-1)[Copy](#page-32-1) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parameter [targetCry-](#page-32-3)

<span id="page-33-3"></span>**[SWS\_CryIf\_00119] CryIf\_KeyCopy API: Forward key job to the mapped driver in case of cryIfKeyId and targetCryIfKeyId are located in the same Crypto Driver**

dIf no errors are detected by CRYIF and the [cryIfKeyId](#page-32-2) and [targetCryIfKeyId](#page-32-3) are located in the same Crypto Driver, the service [CryIf\\_KeyCopy](#page-32-1) shall call Crypto\_<vi>\_<ai>\_KeyCopy for the driver configuration mapped to the service and

34 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**[SWS\_CryIf\_00120] CryIf\_KeyCopy API: Forward key job to the mapped driver in case of cryIfKeyId and targetCryIfKeyId are located in the different Crypto Driver** dIf no errors are detected by CRYIF and the [cryIfKeyId](#page-32-2) and [targetCry-](#page-32-3)[IfKeyId](#page-32-3) are located in different Crypto Drivers, the service [CryIf\\_KeyCopy](#page-32-1) shall transfer the key elements of the source key to the target key. First, a list of key elements from [cryIfKeyId](#page-32-2) and [targetCryIfKeyId](#page-32-3) shall be read using the function Crypto\_<vi>\_<ai>\_KeyElementdsIdGet. All key elements from this list that are identical to each other shall be copied by reading each key element of [cryIfKeyId](#page-32-2) with Crypto\_<vi>\_<ai>\_KeyElementGet and setting the target key element of [targetCry-](#page-32-3)

<span id="page-34-1"></span>**[SWS\_CryIf\_00121] CryIf\_KeyCopy API: Report CRYIF\_E\_KEY\_SIZE\_MISMATCH**

dIf development error detection for the CRYIF is enabled: For all key elements of [cryIfKeyId](#page-32-2) that are available in [targetCryIfKeyId](#page-32-3), if the source element size does not match the target key elements size, [CryIf\\_KeyCopy](#page-32-1) shall report [CRYIF\\_-](#page-13-11)

<span id="page-34-3"></span>cryIfKeyId Holds the identifier of the key for which a new seed shall be

E\_NOT\_OK: Request failed

source key element

5

35 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-34-4"></span>seedPtr Holds a pointer to the memory location which contains the data to

the key identified by cryptoKeyId is "invalid".

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-16-6): Request failed, the key state of

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

generated.

<span id="page-34-5"></span>seedLength Contains the length of the seed in bytes.

feed the seed.

**[SWS\_CryIf\_91007] Definition of API function CryIf\_RandomSeed** d

[IfKeyId](#page-32-3) via Crypto\_<vi>\_<ai>\_KeyElementSet.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

[E\\_KEY\\_SIZE\\_MISMATCH](#page-13-11) to the DET.c

<span id="page-34-0"></span>**8.3.4.5 Key Generation Interface**

*Service Name* CryIf\_RandomSeed

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType CryIf\_RandomSeed (

<span id="page-34-2"></span>uint32 cryIfKeyId, const uint8\* seedPtr, uint32 seedLength

*Return value* Std\_ReturnType E\_OK: Request successful

**error**

4 *Description* This function shall dispatch the random seed function to the configured crypto driver object.

<span id="page-35-0"></span>**[SWS\_CryIf\_00068] CryIf\_RandomSeed API: Report CRYIF\_E\_UNINIT error**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Ran](#page-34-2)[domSeed](#page-34-2) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not yet initialized.c

<span id="page-35-1"></span>**[SWS\_CryIf\_00069] CryIf\_RandomSeed API: Report CRYIF\_E\_PARAM\_HANDLE**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Ran](#page-34-2)[domSeed](#page-34-2) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parameter [cry-](#page-34-3)

<span id="page-35-2"></span>**[SWS\_CryIf\_00070] CryIf\_RandomSeed API: Report CRYIF\_E\_PARAM\_POINTER**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_-](#page-34-2) [RandomSeed](#page-34-2) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the DET if the parameter

<span id="page-35-3"></span>**[SWS\_CryIf\_00071] CryIf\_RandomSeed API: Report CRYIF\_E\_PARAM\_VALUE**

dIf development error detection for the CRYIF is enabled: The function [CryIf\\_Ran](#page-34-2)[domSeed](#page-34-2) shall report [CRYIF\\_E\\_PARAM\\_VALUE](#page-13-10) to the DET if [seedLength](#page-34-5) is zero.c

**[SWS\_CryIf\_00072] CryIf\_RandomSeed API: Forward random seed job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_RandomSeed](#page-34-2) shall call Crypto\_<vi>\_<ai>\_RandomSeed for the driver configuration mapped to the

36 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

*Available via* CryIf.h

[IfKeyId](#page-34-3) is out of range.c

[seedPtr](#page-34-4) is a null pointer.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

service and pass on the return value.c

c

**error**

**error**

**error**

**[SWS\_CryIf\_91008] Definition of API function CryIf\_KeyGenerate** d

*Parameters (in)* cryIfKeyId Holds the identifier of the key which is to be updated with the

*Description* This function shall dispatch the key generate function to the configured crypto driver object.

<span id="page-36-0"></span>**[SWS\_CryIf\_00073] CryIf\_KeyGenerate API: Report CRYIF\_E\_UNINIT error**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyGenerate](#page-36-2) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not

<span id="page-36-1"></span>**[SWS\_CryIf\_00074] CryIf\_KeyGenerate API: Report CRYIF\_E\_PARAM\_HANDLE**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyGenerate](#page-36-2) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the pa-

**[SWS\_CryIf\_00075] CryIf\_KeyGenerate API: Forward key job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_KeyGenerate](#page-36-2) shall call Crypto\_<vi>\_<ai>\_KeyGenerate for the driver configuration mapped to the service

37 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

generated value.

E\_NOT\_OK: Request failed

source key element

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-16-6): Request failed, the key state of

the key identified by cryptoKeyId is "invalid".

*Service Name* CryIf\_KeyGenerate

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

c

yet initialized.c

**error**

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-36-3"></span>)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

rameter [cryIfKeyId](#page-36-3) is out of range.c

and pass on the return value.c

*Syntax* Std\_ReturnType CryIf\_KeyGenerate (

<span id="page-36-2"></span>uint32 cryIfKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

<span id="page-37-0"></span>**8.3.4.6 Key Derivation Interface**

*Service Name* CryIf\_KeyDerive

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

**ror for cryIfKeyId parameter**

ter [cryIfKeyId](#page-37-4) is out of range.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

c

yet initialized.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType CryIf\_KeyDerive (

)

**[SWS\_CryIf\_91009] Definition of API function CryIf\_KeyDerive** d

*Parameters (in)* cryIfKeyId Holds the identifier of the key which is used for key derivation.

<span id="page-37-5"></span>key.

*Description* This function shall dispatch the key derive function to the configured crypto driver object.

<span id="page-37-1"></span>**[SWS\_CryIf\_00076] CryIf\_KeyDerive API: Report CRYIF\_E\_UNINIT error**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyDerive](#page-37-3) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the module is not

<span id="page-37-2"></span>**[SWS\_CryIf\_00077] CryIf\_KeyDerive API: Report CRYIF\_E\_PARAM\_HANDLE er-**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyDerive](#page-37-3) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parame-

38 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-37-4"></span>targetCryIfKeyId Holds the identifier of the key which is used to store the derived

[CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-16-6): Request failed, the key state of

[CRYPTO\\_E\\_BUSY](#page-16-5): Crypto Driver Object has returned

the key identified by cryptoKeyId is "invalid".

E\_NOT\_OK: Request failed

source key element

[CRYPTO\\_E\\_BUSY](#page-16-5).

<span id="page-37-3"></span>uint32 cryIfKeyId, uint32 targetCryIfKeyId

*Return value* Std\_ReturnType E\_OK: Request successful

<span id="page-38-0"></span>**[SWS\_CryIf\_00122] CryIf\_KeyDerive API: Report CRYIF\_E\_PARAM\_HANDLE er-**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyDerive](#page-37-3) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the DET if the parame-

**[SWS\_CryIf\_00081] CryIf\_KeyDerive API: Forward key job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_KeyDerive](#page-37-3) shall call Crypto\_<vi>\_<ai>\_KeyDerive for the driver configuration mapped to the service and

The key derivation service needs a salt and password to derivate a new key. The salt and the password therefore are stored as key elements in the key referred by

**[SWS\_CryIf\_91010] Definition of API function CryIf\_KeyExchangeCalcPubVal** d

*Parameters (in)* cryIfKeyId Holds the identifier of the key which shall be used for the key

*Parameters (inout)* publicValueLengthPtr Holds a pointer to the memory location in which the public value

*Parameters (out)* publicValuePtr Contains the pointer to the data where the public value shall be stored.

*Description* This function shall dispatch the key exchange public value calculation function to the configured

39 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-38-4"></span><span id="page-38-1"></span>exchange protocol.

<span id="page-38-3"></span>returned value shall be stored.

E\_NOT\_OK: Request failed

source key element

length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by public ValuePtr. When the request has finished, the actual length of the

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-16-6): Request failed, the key state of

the key identified by cryptoKeyId is "invalid".

**ror for targetCryIfKeyId parameter**

pass on the return value.c

*Service ID [hex]* 0x0a

*Available via* CryIf.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

[cryIfKeyId](#page-37-4).

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

ter [targetCryIfKeyId](#page-37-5) is out of range.c

*Service Name* CryIf\_KeyExchangeCalcPubVal

<span id="page-38-2"></span>)

*Syntax* Std\_ReturnType CryIf\_KeyExchangeCalcPubVal ( uint32 cryIfKeyId, uint8\* publicValuePtr, uint32\* publicValueLengthPtr

*Return value* Std\_ReturnType E\_OK: Request successful

crypto driver object.

<span id="page-39-0"></span>**[SWS\_CryIf\_00082] CryIf\_KeyExchangeCalcPubVal API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcPubVal](#page-38-1) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the

<span id="page-39-1"></span>**[SWS\_CryIf\_00083] CryIf\_KeyExchangeCalcPubVal API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcPubVal](#page-38-1) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the

<span id="page-39-2"></span>**[SWS\_CryIf\_00084] CryIf\_KeyExchangeCalcPubVal API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcPubVal](#page-38-1) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the

<span id="page-39-3"></span>**[SWS\_CryIf\_00085] CryIf\_KeyExchangeCalcPubVal API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcPubVal](#page-38-1) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the

<span id="page-39-4"></span>**[SWS\_CryIf\_00086] CryIf\_KeyExchangeCalcPubVal API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcPubVal](#page-38-1) shall report [CRYIF\\_E\\_PARAM\\_VALUE](#page-13-10) to the DET

**[SWS\_CryIf\_00087] CryIf\_KeyExchangeCalcPubVal API: Forward key job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_KeyEx](#page-38-1)[changeCalcPubVal](#page-38-1) shall call Crypto\_<vi>\_<ai>\_KeyExchangeCalcPubVal for the

40 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**CRYIF\_E\_UNINIT error**

module is not yet initialized.c

**CRYIF\_E\_PARAM\_HANDLE error**

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

**CRYIF\_E\_PARAM\_VALUE error**

DET if the parameter [cryIfKeyId](#page-38-2) is out of range.c

**CRYIF\_E\_PARAM\_POINTER error for publicValuePtr**

DET if the parameter [publicValuePtr](#page-38-3) is a null pointer.c

**CRYIF\_E\_PARAM\_POINTER error for publicValueLengthPtr**

DET if the parameter [publicValueLengthPtr](#page-38-4) is a null pointer.c

if the value, which is pointed by [publicValueLengthPtr](#page-38-4), is zero.c

driver configuration mapped to the service and pass on the return value.c

**[SWS\_CryIf\_91011] Definition of API function CryIf\_KeyExchangeCalcSecret** d

<span id="page-40-3"></span>cryIfKeyId Holds the identifier of the key which shall be used for the key

partnerPublicValuePtr Holds the pointer to the memory location which contains the partner's public value.

partnerPublicValueLength Contains the length of the partner's public value in bytes.

E\_NOT\_OK: Request failed

the key identified by cryIfKeyId is "invalid".

source key element

*Description* This function shall dispatch the key exchange common shared secret calculation function to the

<span id="page-40-0"></span>**[SWS\_CryIf\_00090] CryIf\_KeyExchangeCalcSecret API: Report CRYIF\_E\_UNINIT**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcSecret](#page-40-2) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the

<span id="page-40-1"></span>**[SWS\_CryIf\_00091] CryIf\_KeyExchangeCalcSecret API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcSecret](#page-40-2) shall report [CRYIF\\_E\\_PARAM\\_HANDLE](#page-13-6) to the

41 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

[CRYPTO\\_E\\_BUSY](#page-16-5): Request failed, Crypto Driver Object is busy [CRYPTO\\_E\\_KEY\\_EMPTY](#page-16-4): Request failed because of uninitialized

[CRYPTO\\_E\\_KEY\\_NOT\\_VALID](#page-16-6): Request failed, the key state of

<span id="page-40-5"></span><span id="page-40-4"></span>exchange protocol.

<span id="page-40-2"></span>const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

*Service Name* CryIf\_KeyExchangeCalcSecret

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* CryIf.h

module is not yet initialized.c

**CRYIF\_E\_PARAM\_HANDLE error**

c

**error**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType CryIf\_KeyExchangeCalcSecret ( uint32 cryIfKeyId,

*Return value* Std\_ReturnType E\_OK: Request successful

configured crypto driver object.

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

DET if the parameter [cryIfKeyId](#page-40-3) is out of range.c

<span id="page-41-1"></span>**[SWS\_CryIf\_00092] CryIf\_KeyExchangeCalcSecret API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcSecret](#page-40-2) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the

<span id="page-41-2"></span>**[SWS\_CryIf\_00094] CryIf\_KeyExchangeCalcSecret API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_KeyExchangeCalcSecret](#page-40-2) shall report [CRYIF\\_E\\_PARAM\\_VALUE](#page-13-10) to the DET

**[SWS\_CryIf\_00095] CryIf\_KeyExchangeCalcSecret API: Forward key job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_KeyEx](#page-40-2)[changeCalcSecret](#page-40-2) shall call Crypto\_<vi>\_<ai>\_KeyExchangeCalcSecret for the

driver configuration mapped to the service and pass on the return value.c

**[SWS\_CryIf\_91022] Definition of API function CryIf\_CustomSync** d

dispatchId unique id to identify the request

keyElementId key element id

targetKeyId Holds the target key id

keyId key Id of the key the certificate is stored

5

42 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

DET if the parameter [partnerPublicValuePtr](#page-40-4) is a null pointer.c

**CRYIF\_E\_PARAM\_POINTER error**

**CRYIF\_E\_PARAM\_VALUE error**

<span id="page-41-0"></span>**8.3.5 Custom Service Interface**

*Service Name* CryIf\_CustomSync

*Syntax* Std\_ReturnType CryIf\_CustomSync (

)

*Service ID [hex]* 0x15

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-41-3"></span>uint32 dispatchId, uint32 keyId, uint32 keyElementId, uint32 targetKeyId, uint32 targetKeyElementId, const uint8\* inputPtr, uint32 inputLength, uint8\* outputPtr, uint32\* outputLengthPtr, uint8\* secondaryOutputPtr, uint32\* secondaryOutputLengthPtr

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

if [partnerPublicValueLength](#page-40-5) is zero.c

4

inputLength Contains the input length in bytes.

outputLengthPtr Contains the output length in bytes. secondaryOutputPtr Pointer to the secondary output data.

is still busy

**[SWS\_CryIf\_91002] CryIf\_CustomSync API: Forward CustomSync job to the mapped driver** dIf no errors are detected by CRYIF, the service [CryIf\\_CustomSync](#page-41-3) shall call Crypto\_CustomSync for the driver configuration mapped to the service and

<span id="page-42-1"></span>**[SWS\_CryIf\_91013] Definition of API function CryIf\_CallbackNotification**

Contains the secondary output length in bytes.

[CRYPTO\\_E\\_BUSY](#page-16-5): The service request failed because the service

[CRYPTO\\_E\\_CUSTOM\\_ERROR](#page-16-12): Custom processing failed

E\_NOT\_OK: Request failed

<span id="page-42-3"></span>job Points to the completed job's information structure. It contains a callbackID to identify which job is finished.

result Contains the result of the cryptographic operation.

5

43 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

inputPtr Pointer to the input data.

outputPtr Pointer to the output data.

*Description* Requests the execution of a function that is specified by the given dispatch id.

targetKeyElementId –

secondaryOutputLength

*Return value* Std\_ReturnType E\_OK: Request successful

Ptr

*Parameters (inout)* None

*Available via* CryIf.h

pass on the return value.c

<span id="page-42-0"></span>**8.4 Callback notifications**

*Service Name* CryIf\_CallbackNotification

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

This is a list of functions provided for other modules.

*Syntax* void CryIf\_CallbackNotification (

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-11-9) [SRS\\_BSW\\_00360](#page-11-10)

<span id="page-42-2"></span>Crypto\_JobType\* job, Crypto\_ResultType result

*Parameters (out)*

c

d

4

<span id="page-43-2"></span>**[SWS\_CryIf\_00107] CryIf\_CallbackNotification API: Report CRYIF\_E\_UNINITR er-**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_CallbackNotification](#page-42-2) shall report [CRYIF\\_E\\_UNINIT](#page-13-9) to the DET if the

<span id="page-43-3"></span>**[SWS\_CryIf\_00108] CryIf\_CallbackNotification API: Report**

dIf development error detection for the CRYIF module is enabled: The function [CryIf\\_CallbackNotification](#page-42-2) shall report [CRYIF\\_E\\_PARAM\\_POINTER](#page-13-8) to the

**[SWS\_CryIf\_00109] Forward CryIf CallbackNotification to Csm** dIf no errors are detected by CRYIF, the service [CryIf\\_CallbackNotification](#page-42-2) shall call Csm\_-

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_CryIf\_91100] Definition of mandatory interfaces required by module CryIf**

44 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

*Description* Notifies the CRYIF about the completion of the request with the result of the cryptographic

*Parameters (out)* None

*Available via* CryIf.h

module is not yet initialized.c

**CRYIF\_E\_PARAM\_POINTER error**

<span id="page-43-0"></span>**8.5 Expected interfaces**

<span id="page-43-1"></span>**8.5.1 Mandatory interfaces**

ality of the module.

There are no mandatory interfaces.

d

c

**ror**

*Return value* void --

operation.

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00034](#page-11-7)

DET if the parameter [job](#page-42-3) is a null pointer.c

CallbackNotification and pass on the result.c

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

queue and cancels the processing of the job if

the same crypto driver. Note: If the actual key element is directly mapped to flash memory, there could be a bigger delay when calling this function

given key identified by the cryptoKeyId. The given key contains the key elements for the password, salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId. The number of iterations is given in the key element CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

same crypto driver. Note: If the actual key element is directly mapped to flash memory, there could be a bigger delay when calling this function (synchronous

same crypto driver. The keyElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset of the target key is also specified with this

Note: If the actual key element is directly mapped to flash memory, there could be a bigger delay when calling this function (synchronous operation).

the key identified by the cryptoKeyId and store the key element in the memory location pointed by the result pointer. Note: If the actual key element is directly mapped to flash memory, there could be a bigger delay when calling this function (synchronous

specified by the given dispatch id.

(synchronous operation)

c

<span id="page-44-0"></span>**8.5.2 Optional interfaces**

of the module.

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_CryIf\_91101] Definition of optional interfaces requested by module CryIf** d

Crypto\_CancelJob Crypto.h This interface removes the provided job from the

Crypto\_KeyCopy Crypto.h Copies a key with all its elements to another key in

Crypto\_KeyDerive Crypto.h Derives a new key by using the key elements in the

Crypto\_KeyElementCopy Crypto.h Copies a key element to another key element in the

Crypto\_KeyElementCopyPartial Crypto.h Copies a key element to another key element in the

Crypto\_KeyElementGet Crypto.h This interface shall be used to get a key element of

Crypto\_KeyElementIdsGet Crypto.h Used to retrieve information which key elements are

5

45 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

Crypto\_KeyElementSet Crypto.h Sets the given key element bytes to the key

Crypto\_CustomSync Crypto.h Requests the execution of a function that is

possible.

operation)

function.

operation).

available in a given key.

identified by cryptoKeyId.

*API Function Header File Description*

and stores the public key in the memory location

exchange with the key material of the key identified by the cryptoKeyId and the partner public key. The shared secret key is stored as a key element in the

the provided entropy source. Furthermore, this function can be used to update the seed state with

function is used by the underlying layer (CRYIF).

been configured then this callout shall be called.

pointed by the public value pointer.

same key.

KeyId.

cryptoKeyId.

Id to valid.

new entropy

the job parameter.

identified by cryptoKeyId.

4

Crypto\_KeyExchangeCalcPubVal Crypto.h Calculates the public value for the key exchange

Crypto\_KeyExchangeCalcSecret Crypto.h Calculates the shared secret key for the key

Crypto\_KeyGenerate Crypto.h Generates new key material store it in the key

Crypto\_KeyGetStatus Crypto.h Returns the key state of the key identified by crypto

Crypto\_KeySetValid Crypto.h Sets the key state of the key identified by cryptoKey

Crypto\_ProcessJob Crypto.h Performs the crypto primitive, that is configured in

Csm\_CallbackNotification Csm.h Notifies the CSM that a job has finished. This

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

46 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

Det\_ReportError Det.h Service to report development errors.

c

Crypto\_RandomSeed Crypto.h This function generates the internal seed state using

Crypto\_KeySetInvalid Crypto.h Sets invalid for the status of the key identified by

*API Function Header File Description*

<span id="page-46-0"></span>**9 Sequence diagrams**

47 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

N/A.

<span id="page-47-0"></span>**10 Configuration specification**

<span id="page-47-1"></span>**10.1 How to read this chapter**

CryIf.

start from zero.

<span id="page-47-3"></span>**10.2.1 Variants**

<span id="page-47-4"></span>**10.2.2 CryIf**

**Included Containers**

<span id="page-47-5"></span>**Module Name** CryIf

**Post-Build Variant Support** false

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-47-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-47-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[4\]](#page-8-6).

The following chapters summarize all configuration parameters. The detailed meanings

**Note:** The Ids in the configuration containers shall be consecutive, gapless and shall

intend to leave Chapter [10.1](#page-47-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-52-0) specifies published information of the module CryIf.

<span id="page-47-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-12-0) and Chapter [8.](#page-15-0)

For details refer to the chapter 10.1.2 "Variants" in [\[4\]](#page-8-6).

**[ECUC\_CryIf\_00001] Definition of EcucModuleDef CryIf** d

**Description** Configuration of the Crypto Interface.

**Container Name Multiplicity Scope / Dependency**

[CryIfChannel](#page-49-1) 0..\* Container for incorporation of CryIfChannel. [CryIfGeneral](#page-48-1) 1 Container for incorporation of CryIfGeneral. [CryIfKey](#page-51-0) 0..\* Container for incorporation of CryIfKey.

48 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

CryIf: EcucModuleDef

CryIfGeneral: EcucParamConfContainerDef

<span id="page-48-1"></span>**Figure 10.1: Crypto Interface Overview**

**[ECUC\_CryIf\_00009] Definition of EcucParamConfContainerDef CryIfGeneral** d

<span id="page-48-3"></span>**[ECUC\_CryIf\_00010] Definition of EcucBooleanParamDef CryIfDevErrorDetect** d

**Description** Switches the development error detection and notification on or off. true: detection and

49 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-48-2"></span>notification is enabled. false: detection and notification is disabled.

+container

lowerMultiplicity = 0 upperMultiplicity = 1

+container

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Description** Container for incorporation of CryIfGeneral.

**Parameter Name Multiplicity ECUC ID**

[CryIfDevErrorDetect](#page-48-2) 1 [\[ECUC\\_CryIf\\_00010\]](#page-48-3) [CryIfVersionInfoApi](#page-49-2) 1 [\[ECUC\\_CryIf\\_00011\]](#page-49-3)

c

<span id="page-48-0"></span>**10.2.3 CryIfGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** CryIfGeneral **Parent Container** [CryIf](#page-47-5)

**Parameter Name** CryIfDevErrorDetect **Parent Container** [CryIfGeneral](#page-48-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Scope / Dependency** scope: local

<span id="page-49-3"></span>**[ECUC\_CryIf\_00011] Definition of EcucBooleanParamDef CryIfVersionInfoApi** d

**Description** Pre-processor switch to enable and disable availability of the API CryIf\_GetVersion

EcucParamConfContainerDef CryIfDevErrorDetect:

<span id="page-49-1"></span>**Figure 10.2: CryIf general configuration overview**

**[ECUC\_CryIf\_00002] Definition of EcucParamConfContainerDef CryIfChannel** d

50 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

+parameter

+parameter

is not available.

CryIfGeneral:

<span id="page-49-2"></span>Info(). True: API CryIf\_GetVersionInfo() is available False: API CryIf\_GetVersionInfo()

EcucBooleanParamDef defaultValue = false

CryIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

**Parameter Name** CryIfVersionInfoApi **Parent Container** [CryIfGeneral](#page-48-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

<span id="page-49-0"></span>**10.2.4 CryIfChannel**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** CryIfChannel

**Description** Container for incorporation of CryIfChannel.

**Parameter Name Multiplicity ECUC ID**

[CryIfChannelId](#page-50-1) 1 [\[ECUC\\_CryIf\\_00004\]](#page-50-2) [CryIfDriverObjectRef](#page-50-3) 1 [\[ECUC\\_CryIf\\_00005\]](#page-50-4)

**Parent Container** [CryIf](#page-47-5)

c

**Default value** false **Scope / Dependency** scope: local

CryptoDriverObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-50-2"></span>**[ECUC\_CryIf\_00004] Definition of EcucIntegerParamDef CryIfChannelId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-50-1"></span>connected to.

**Type** Symbolic name reference to CryptoDriverObject

+parameter

**Description** Identifier of the crypto channel. Specifies to which crypto channel the CSM queue is

<span id="page-50-4"></span>**[ECUC\_CryIf\_00005] Definition of EcucReferenceDef CryIfDriverObjectRef** d

**Description** This parameter refers to a Crypto Driver Object. Specifies to which Crypto Driver Object the crypto channel is connected to

> CryIfDriverObjectRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

**Figure 10.3: CryIf channel configuration overview**

**[ECUC\_CryIf\_00003] Definition of EcucParamConfContainerDef CryIfKey** d

51 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-50-3"></span>CryIfChannelId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

**Parameter Name** CryIfChannelId **Parent Container** [CryIfChannel](#page-49-1)

**Range** 0 .. 4294967295

**Parameter Name** CryIfDriverObjectRef **Parent Container** [CryIfChannel](#page-49-1)

> CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false **Scope / Dependency** scope: local

c

c

<span id="page-50-0"></span>**10.2.5 CryIfKey**

<span id="page-51-0"></span>**Container Name** CryIfKey **Parent Container** [CryIf](#page-47-5)

<span id="page-51-1"></span>**Parameter Name** CryIfKeyId **Parent Container** [CryIfKey](#page-51-0)

**Range** 0 .. 4294967295

**Parameter Name** CryIfKeyRef **Parent Container** [CryIfKey](#page-51-0)

**Multiplicity** 1

**Post-Build Variant Value** false **Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false **Scope / Dependency** scope: local

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**Description** Container for incorporation of CryIfKey.

**Parameter Name Multiplicity ECUC ID**

[CryIfKeyId](#page-51-1) 1 [\[ECUC\\_CryIf\\_00007\]](#page-51-2) [CryIfKeyRef](#page-51-3) 1 [\[ECUC\\_CryIf\\_00008\]](#page-51-4)

<span id="page-51-2"></span>**[ECUC\_CryIf\_00007] Definition of EcucIntegerParamDef CryIfKeyId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-51-4"></span>**[ECUC\_CryIf\_00008] Definition of EcucReferenceDef CryIfKeyRef** d

<span id="page-51-3"></span>CryIf key is mapped to.

**Type** Symbolic name reference to CryptoKey

**Description** This parameter refers to the crypto driver key. Specifies to which crypto driver key the

52 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**Description** Identifier of the CryIf key. Specifies to which CryIf key the CSM key is mapped to.

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-52-0"></span>**10.3 Published Information**

CryIfKeyId: EcucIntegerParamDef

CryIfKeyRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.4: CryIf key configuration overview**

53 of 53 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

+reference +destination

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

For details refer to the chapter 10.3 "Published Information" in [\[4\]](#page-8-6).